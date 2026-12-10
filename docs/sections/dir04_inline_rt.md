# 方向 4：纯内联 Compute 光追体系——RDNA2 汇编逐条反编译与架构全解

> 覆盖目录：`dir04_inline_rt/`（共 7 个 Compute Shader，总计 **23,833 条有效 RDNA2 ISA 指令**、**0 bad words**、**4,696 字节内嵌常量池**）。
> 全部着色器均不依赖 DXR/Vulkan Ray Tracing Pipeline（无 `RayGen`/`ClosestHit`/`AnyHit`/`Miss` Shader Table 间接调用），而是完全基于 **纯内联 Compute Shader + RDNA2 硬件加速盒/三角形求交指令（`image_bvh_intersect_ray` / `image_bvh64_intersect_ray`）** 手写构建的工业级光追管线。

---

## 0. 体系总览与核心硬件机制横向对比

![图 4 · 离线 BVH4 负偏移父指针与 2 KB 混合 LDS 栈闭环](../figures/fig04_inline_rt_lds_stack_and_bvh4.svg)

### 0.1 七大着色器管线分工总表

| 编号 | 着色器名称 | Wave | 代码范围 / 字节 | 指令数 | 常量池 | 管线角色 |
|---:|---|---:|---|---:|---:|---|
| 1 | `deferred_tiled:CS_LaserLightShadowRaytracing_c3ab3042_Wrapped` | 32 | `0x168..0xe54` (3,308B) | 640 | 0B | 激光/聚光灯纯几何内联阴影光追（Wave-Coherent TLAS + Per-Lane BLAS 范本） |
| 2 | `bvh_skinning_smh:CSGenerateHairIB_6b167b2c_Wrapped` | 64 | `0x168..0x360` (504B) | 95 | 24B | 发丝 Ribbon 动态 BVH 索引缓冲生成（`{0,1,2,1,3,2}` Quad Strip 展开） |
| 3 | `bvh_skinning:CSComputeSkinningDefault_1c34db0a_Wrapped` | 32 | `0x168..0x1dc0` (7,256B) | 1,413 | 0B | 动态 BLAS 顶点蒙皮（4/8 骨骼 LBS、稀疏位图骨骼重映射、轮胎柱面接地形变、TBN 重打包） |
| 4 | `rtdirectionalshadows:CS_DenoiseSpatialSeparableX_0e2554f4_Wrapped` | 64 | `0x168..0x690` (1,320B) | 238 | 0B | 太阳光追阴影水平可分离双边降噪（半影驱动自适应半径 + 平方根域滤波） |
| 5 | `spec:CS_RaytracingResolve_f21e9178_Wrapped` | 32 | `0x168..0x2d08` (11,168B) | 2,090 | 0B | 按材质独立编译的 V-Buffer 延迟着色解析核（4 模式射线重建 + Meshlet 解压 + Portal + 1D 调色板） |
| 6 | `sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed_ca043b62_Wrapped` | 32 | `0x168..0x65bc` (25,684B) | 5,016 | 4,608B | 镜面反射 V-Buffer 追踪核（Ray Binning 消费 + 64-bit BVH + 128 OBB 矩阵表 + SSR 混合回退 + DPP Shader Binning） |
| 7 | `rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver8RPP_0c84ea88_Wrapped` | 32 | `0x168..0x132dc` (78,196B) | 14,341 | 64B | 太阳光追阴影超级核（1/8 RPP 2x4 模式 + Blue Noise 太阳圆盘 + 3 段串联 32-bit BVH + 内联 Alpha-Test + 8 像素展开时域重投影） |

### 0.2 `image_bvh_intersect_ray` (32-bit) vs `image_bvh64_intersect_ray` (64-bit) 硬件对比

实测表明，RAGE 9 在同一代引擎内**刻意并存两套不同寻址模式的 RDNA2 硬件 BVH 指令**，根据遍历策略（Wave-Coherent Packet vs Per-Lane Independent）精确选用：

| 维度 | `image_bvh_intersect_ray`（着色器 1、7） | `image_bvh64_intersect_ray`（着色器 6） |
|---|---|---|
| **VGPR 输入布局** | **11 个 VGPR**：`[node_ptr32, ray_tmax, orig.x, orig.y, orig.z, dir.x, dir.y, dir.z, invDir.x, invDir.y, invDir.z]` | **12 个 VGPR**：`[node_addr_lo, node_addr_hi, ray_tmax, orig.x, orig.y, orig.z, dir.x, dir.y, dir.z, invDir.x, invDir.y, invDir.z]` |
| **节点地址合成方式** | 节点基址放在 **SGPR `s0`**（`bvh_base >> 8`，全 Wave 统一）；`v_node_ptr` 仅传 32-bit 相对节点指针（高 29-bit 为 64B 对齐索引，低 3-bit 为节点类型） | **`s0 = 0`**；每个 Lane 独立合成 64-bit 绝对节点指针：`((uint64(bvh_base_shr8) << 5) + node_ptr32)`（即 `bvh_base/8 + node_ptr`，硬件按 8B 粒度解码） |
| **S# 描述符 `s[0:3]`** | `s0 = bvh_base >> 8`<br>`s1 = s_brev_b32(1) = 0x80000000`（`box_sort_en = 1`）<br>`s2 = 0xFFFFFFFF`<br>`s3 = 0x890003ff` | `s0 = 0`<br>`s1 = s_brev_b32(1) = 0x80000000`（`box_sort_en = 1`）<br>`s2 = 0xFFFFFFFF`<br>`s3 = 0x890003ff` |
| **4x VGPR 返回值** | **Box 节点**（`node_type == 4` 或 `5`，即 `(node_ptr & 6) == 4`）：4 个排序后子节点指针（未命中为 `0xFFFFFFFF`）<br>**Triangle 节点**（`node_type ∈ {0,1,2,3}`）：`[t_num, t_denom, bary_u_num, bary_v_num]`（`t = t_num / t_denom`, `u = bary_u_num / t_denom`, `v = bary_v_num / t_denom`） | 完全一致：`v[dst+0..3]` 为 4 个子节点或 `[t_num, t_denom, bary_u_num, bary_v_num]` |
| **TLAS/BLAS 遍历范式** | **两级分离遍历**：外层 **Wave-Coherent TLAS Packet**（全 Wave 共享当前 TLAS 节点，LDS `0..1023B` 存 `{nodeId, laneMask}` 栈） + 内层 **Per-Lane BLAS**（同实例内全 Wave 共享 `s0 = blas_base >> 8`，LDS `1024..2047B` 为每 Lane 8-entry 环形短栈） | **单循环统一 TLAS+BLAS 遍历**：无需 Wave 同步切实例！每个 Lane 独立在 `v55`/`v53`/`v47` 维护自己的 `currentBvhBase`，64-bit 地址直接寻址任意 TLAS/BLAS；LDS `0..2047B` 全部分配为每 Lane 16-entry 环形短栈，通过高位 `bits[20:31]` 记录 `blasEntryStackDepth` 触发 BLAS->TLAS 退回 |
| **适用场景** | 高度相干的阴影射线（太阳平行光、激光束），整 Wave 几乎命中相同 TLAS 分支与实例 | 镜面反射次级射线（即使经过 Ray Binning 仍存在不同实例发散），独立 64-bit 寻址消除跨实例锁步空等 |

### 0.3 贯穿全套光追核的六大 RDNA2 指令级黑科技

1. **SDWA `sext(WORD_1)` 浮点符号位整数背面剔除**：
   在着色器 1 (`0x0ab4`)、6 (`0x10b0`/`0x2870`/`0x5298`)、7 (`0x2758` 等 6 处) 中，均使用单条指令完成背面剔除：
   ```text
   v_mul_i32_i24_sdwa v_cull, sext(v_t_denom), v_cull_mode dst_sel:DWORD src0_sel:WORD_1 src1_sel:DWORD
   ```
   IEEE-754 FP32 浮点数 `t_denom` 的符号位位于 bit 31，恰好是其高 16 位 `WORD_1` 的 bit 15。`sext(WORD_1)` 将其符号扩展为 32 位有符号整数（非负浮点映射为 `>= 0`，负浮点映射为 `< 0`），直接与 `v_cull_mode ∈ {-1, 0, +1}`（由实例 flags 与射线 cull flag 合成的 2-bit 有符号字段 `v_bfe_i32(..., 2, 2)`）做整数 24-bit 乘法：若 `cull_mode == 0`（双面）结果恒为 0 通过；若 `cull_mode == +1/-1` 则直接按符号淘汰背面，完全省去浮点比较与条件分支。
2. **LDS 环形短栈 + `ds_wrxchg_rtn_b32` 哨兵换出 + Stackless Parent-Pointer Restart**：
   所有 BLAS/统一遍历栈均在 LDS 中按 **Lane 交错布局（Stride = 128B = 32 lanes x 4B）** 避免 Bank Conflict（`slot_addr = (laneId * 4 + depth * 128) & mask`）。入栈用 `ds_write_b32` 直接覆写环形槽；弹栈用原子交换 `ds_wrxchg_rtn_b32 dst, addr, -1` 读出栈顶同时写回 `-1` 哨兵。若读出值 `<= 0`（说明曾因树深超过 8/16 层而环形回绕覆写了旧条目），立即无缝切换至 **无栈回溯（Stackless Restart）**：通过 BVH Header 偏移 `+52` (`nodeArrayOffset >> 6`) 与 `+56` (`parentArrayOffset >> 2`) 计算父指针表位置，从 `global_load_dword` 读取 `lastNode` 的父节点重新向下遍历，并在重访父节点时利用 `v_cmpx_ne_u32 lastNode, curNode` 剔除已访问子节点（将 `min3/med3/max3` 排序后的子节点槽中匹配 `lastNode` 及其之前的兄弟全部置 `-1`）。
3. **4x 子节点无分支排序与高 3-bit 优先级标签**：
   `image_bvh*_intersect_ray` 返回 4 个子节点 `[c0, c1, c2, c3]`（硬件已按距离从近到远排序，未命中为 `0xFFFFFFFF`）。着色器将槽位索引 `0,1,2,3` 编码进 `bits[30:29]`，并将有效节点的 bit 31 置位规律化（`v_lshl_or_b32` / `v_or3_b32(..., 0x60000000)` / `v_and_or_b32(..., 0x80000000)`），使得有效节点值严格小于 `0xFFFFFFFF` 且保持原始距离顺序，随后仅用 `v_min3_u32` / `v_med3_u32` / `v_max3_u32` 即可将任意缺失空洞紧缩到尾部并直接提取最近子节点作为 `nextNode`，剩余最多 3 个兄弟压入 VGPR 缓存（延迟到下一次迭代前才按非 `-1` 数量批量写入 LDS！）。
4. **Wave-Coherent TLAS Packet 遍历与 32 进制加权 Popcount 投票排序**（着色器 1、7）：
   当整个 Wave32 共同测试同一 TLAS Box 节点时，每条活跃光线在 4 个槽位 `v17..v20` 返回最多 4 个命中的子节点指针。着色器从内存加载该 Box 节点的 4 个固定子节点 ID `s0..s3`，用 `v_cmp_eq_u32` + `s_bcnt1_i32_b32` 统计每个子节点在 slot0（最近）、slot1、slot2、slot3 分别被多少条光线命中，以 32 为基数打包权重 `score = (((cnt0 * 32) + cnt1) * 32 + cnt2) * 32 + cnt3`，再用 `v_min3_u32/v_med3_u32/v_max3_u32` 排出 Wave 级全局最优访问顺序，将非空子节点及其活跃光线掩码 `{childNodeId, activeLaneMask}` 存入 `v5` 的特定 lane（用 `v_writelane_b32` 把单个 VGPR 当成 32-dword 标量寄存器溢出池！），最后用 `ds_write2_b32` / `ds_read2_b32` 维护 LDS 共享包栈。
5. **64-Orientation Quantized OBB BLAS 几何法线还原与 4,608B 常量池**（着色器 6）：
   64B 硬件压缩三角形节点（最多 4 三角形 / 5 顶点）用魔数 `0x43312210` / `0x422` / `0x10218` 无分支解出三顶点槽位，并结合 BLAS Header `+60` 中的 3x 8-bit IEEE 指数缩放与 6-bit 旋转索引查表 `4,608B` 常量池（两份完全相同的 `64 x 3x3` 正交旋转矩阵 `Rz(iz*22.5°)·Ry(iy*22.5°)·Rx(ix*22.5°)`）将压缩空间法线还原到物体空间。
6. **DPP8 + `row_mirror` + `v_permlanex16_b32` Wave32 无 LDS 归约**（着色器 6 Shader Binning 原子合并、着色器 7 半影调和平均与最小置信度归约）：
   在 Shader Binning 阶段，通过 `v_readfirstlane_b32` 瀑布循环逐桶聚合相同材质 ID 的所有 Lane，利用 5 步纯寄存器蝶形归约（`dpp8:[1,0,3,2,5,4,7,6]` -> `dpp8:[2,2,0,0,6,6,4,4]` -> `dpp8:[4,4,4,4,0,0,0,0]` -> `row_mirror` -> `v_permlanex16_b32`）求得当前 Wave 中落入该材质桶的精确像素总数，仅由 `s_ff1_i32_b32` 选出的首个活跃 Lane 发射单次 `buffer_atomic_add`，将全局原子争用降低最高 32 倍。

---

## 1. `deferred_tiled:CS_LaserLightShadowRaytracing_c3ab3042_Wrapped`

### 1.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave32`（每组 32 线程，一维线性 Dispatch `tid = groupId.x * 32 + localId.x`）
- **Code Size / Insns**: `0x168..0xe54` (3,308B) | **640 条指令** | **0 bad** | **Const Pool: 0B**
- **LDS 占用**: 2,048B（`0..1023B` 为 Wave 共享 TLAS Packet 栈，上限 128 对 `{nodeId, laneMask}`；`1024..2047B` 为 Per-Lane BLAS 环形短栈，32 lanes x 8 dwords x 4B）

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| SRV | table slot 0 | `s4` | `0x028` (`0x0a0` / 160B) | `t47` | 512B | 4 dw | 激光光源描述表（每激光 512B：`+0..12` 世界原点 `float3`、`+12` `half2` 高 16-bit 为最大射程 `tMax`、`+20..26` `half3` 方向向量） |
| SRV | table slot 1 | `s5` (`s12`) | `0x000` (`0x000` / 0B) | `t371` | 4B | 4 dw | 激光活跃位图 `Buffer<uint>`（按 `tid >> 5` 索引，测试 bit `tid & 31`） |
| SRV | table slot 1 | `s5` (`s12`) | `0x008` (`0x020` / 32B) | `t354` | 4B | 4 dw | 顶层加速结构 TLAS 指针描述符（`s[12:13] >> 8` 为 256B 对齐 TLAS 基址） |
| UAV | table slot 1 | `s5` (`s12`) | `0x010` (`0x040` / 64B) | `u48` | 8B | 4 dw | 激光阴影命中距离输出缓冲（每个激光写入 `float hitDist`，未命中写 `FLT_MAX = 0x7f7fffff`） |

### 1.2 完整 HLSL 伪代码（精确 PC 溯源）

```hlsl
// [0x0000..0x0054] 线程映射与激光活跃位图剔除
[numthreads(32, 1, 1)]
void CS_LaserLightShadowRaytracing(uint3 gtid : SV_GroupThreadID, uint3 gid : SV_GroupID)
{
    uint tid = gid.x * 32u + gtid.x;                                  // [0x000c] v_lshl_add_u32
    uint activeWord = g_LaserActiveMaskBuf[tid >> 5];                 // [0x0028..0x0040] t371
    float outHitDist = asfloat(0x7f7fffff);                           // [0x0048] FLT_MAX (未命中默认值)

    if ((activeWord & (1u << (tid & 31u))) != 0u)                     // [0x0044..0x0054]
    {
        // [0x0058..0x0154] 加载 TLAS 根节点、激光射线参数，构造归一化方向与 invDir
        uint tlasBaseShr8 = (uint)(g_TLASAddr64 >> 8);                // [0x005c..0x008c] s20 = tlasBase >> 8
        uint64_t tlasBase = uint64_t(tlasBaseShr8) << 8;              // [0x00a4]
        int rootNode = *(int*)(tlasBase + 48);                        // [0x00a8..0x00b4] TLAS Header +48: rootNodePtr

        float4 rawOriginAndTMax = g_LaserLights[tid].originAndHalfTMax; // [0x0090] t47, stride 512B
        float3 rayOrig = rawOriginAndTMax.xyz;                        // v1, v2, v3
        float rayTMax  = f16tof32(asuint(rawOriginAndTMax.w) >> 16);  // [0x00cc] v_cvt_f32_f16_sdwa WORD_1

        uint activeMaskWave = WaveBallot(rootNode > 0);               // [0x00b8..0x00c0] s29
        uint hitNodeFound = 0u;                                       // v7 (0 = 未命中)
        uint stepCount = 0u;                                          // v14 (迭代计数器，防死循环上限 0xffff)

        if (activeMaskWave != 0u)                                     // [0x00c4..0x00d4]
        {
            // [0x00d8..0x0150] 读取 half3 方向并归一化 + 计算倒数方向
            uint2 rawDirHalf = g_LaserLights[tid].dirHalfXY_Z;        // [0x00d8] offset +20
            float3 rawDir = float3(
                f16tof32(rawDirHalf.x & 0xffff),
                f16tof32(rawDirHalf.x >> 16),
                f16tof32(rawDirHalf.y & 0xffff)
            );
            float invLen = rsqrt(dot(rawDir, rawDir));                // [0x00f8..0x0124] v_fma_mix_f32
            float3 rayDir    = rawDir * invLen;                       // [0x0128..0x0138] v6, v9, v11
            float3 rayInvDir = rcp(rayDir);                           // [0x0148..0x0150] v8, v10, v12

            uint laneId = WaveGetLaneIndex();                         // [0x0140] v_mbcnt_lo_u32_b32
            uint laneBit = 1u << laneId;

            // Wave 共享状态 (保存在 SGPR + v5 溢出槽 lanes[0..7, 12..14])
            int  curTlasNode = rootNode;                              // s32
            uint curTlasBaseShr8 = tlasBaseShr8;                      // s4
            uint curWaveMask = activeMaskWave;                        // s46
            int  tlasStackPtr = 0;                                    // s31 (以 dword 计，每次压入 2 dword，上限 0x100)
            uint pendingSlots[3] = { 0, 0, 0 };                       // v5 lanes 12..14
            uint slotNodeId[4], slotMask[4];                          // v5 lanes 0..7 (每槽 2 lane: 0/1, 2/3, 4/5, 6/7)
            uint instFlagsPacked = 0u;                                // s30

            // =========================================================================
            // [0x0158..0x0ca8] 外层循环：Wave-Coherent TLAS Packet Traversal
            // =========================================================================
            while (curTlasNode > 0)                                   // [0x0758..0x0760], [0x0c88..0x0ca8]
            {
                stepCount++;                                          // [0x0168]
                uint nodeType = curTlasNode & 7u;                     // [0x0164] s6
                uint4 bvhOut = uint4(0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff);

                // [0x016c..0x01c8] 若不是 Instance 节点 (nodeType != 6)，对 curWaveMask 中活跃射线做 32-bit 硬件 Box 求交
                if (nodeType != 6u && (curWaveMask & laneBit) != 0u)
                {
                    // S# 描述符: s0=curTlasBaseShr8, s1=0x80000000(box_sort), s2=-1, s3=0x890003ff
                    bvhOut = RDNA2_BvhIntersectRay32(                 // [0x01b0] image_bvh_intersect_ray
                        curTlasBaseShr8, curTlasNode, rayTMax, rayOrig, rayDir, rayInvDir);
                }

                // [0x01d4..0x0228] 预取节点数据：若为 Instance 节点读 +48 (16B Instance Header)；若为 Box 节点读 +0 (4 个子节点 ID)
                uint64_t nodeAddr = (uint64_t(curTlasBaseShr8) << 8) + (uint64_t(curTlasNode >> 3) << 6);
                uint4 nodeData = *(uint4*)(nodeType == 6u ? (nodeAddr | 48) : nodeAddr); // [0x0228] s_load_dwordx4

                // [0x0230..0x0378] 将上一轮延迟在 v5 的最多 3 个兄弟 TLAS 节点按 max3/med3/min3 逆序压入 LDS 共享栈 (0..1023B)
                // 编码约定：值 >= 8 表示有效待压栈项，低 3 位 (0/2/4/6) 为 v5 槽位基址
                PushPendingTlasToLDS(pendingSlots, slotNodeId, slotMask, tlasStackPtr); // [0x0230..0x0378] ds_write2_b32

                if (nodeType != 6u)
                {
                    // =================================================================
                    // [0x04b8..0x0754] TLAS 内部 Box 节点：全 Wave 投票排序 4 个子节点
                    // =================================================================
                    uint4 childIds = max((int4)nodeData, 0);          // [0x04bc..0x04d4] s7, s6, s5, s2
                    uint childScore[4];
                    [unroll] for (int c = 0; c < 4; ++c)
                    {
                        uint m0 = WaveBallot(bvhOut.x == childIds[c]);
                        uint m1 = WaveBallot(bvhOut.y == childIds[c]);
                        uint m2 = WaveBallot(bvhOut.z == childIds[c]);
                        uint m3 = WaveBallot(bvhOut.w == childIds[c]);
                        slotNodeId[c] = childIds[c];
                        slotMask[c]   = m0 | m1 | m2 | m3;            // [0x04f8..0x0658] 任一槽命中该子节点的活跃掩码
                        // 32 进制加权分数：优先选在 slot0(最近) 被最多射线命中的子节点
                        uint w = (((countbits(m0) * 32u + countbits(m1)) * 32u + countbits(m2)) * 32u + countbits(m3));
                        childScore[c] = (w << 3) | ((3 - c) * 2u);    // 低 3 位携带槽位编号 (6,4,2,0)
                    }
                    // [0x06a8..0x0730] 对 4 个加权分数排序，最高分直接作为下一跳 curTlasNode，其余 3 个存入 pendingSlots
                    uint bestSlot = Sort4DescAndStorePending(childScore, pendingSlots);
                    curTlasNode = slotNodeId[bestSlot];               // [0x0738]
                    curWaveMask = slotMask[bestSlot];                 // [0x0744]
                    if (curWaveMask != 0u) continue;                  // [0x074c..0x0750] 若非空直接进入下一迭代
                }
                else
                {
                    // =================================================================
                    // [0x03a0..0x04b4, 0x0778..0x0c3c] TLAS Instance 节点 (nodeType == 6)
                    // =================================================================
                    // [0x03a4..0x03c0] 实例 Mask 检查：0xd5 = 0b11010101 (剔除不投射激光阴影的图层)
                    uint instWaveMask = ((nodeData.x & 0xd5000000u) != 0u) ? curWaveMask : 0u;
                    if (instWaveMask != 0u)
                    {
                        // nodeData.z (s2) 低 30 位为 BLAS 根节点指针 (0x3fffffff 表示空 BLAS -> -1)
                        // nodeData.z bit 31 (< 0) 表示纯平移实例，无需 3x3 旋转缩放
                        // nodeData.w (s3) 为 BLAS 256B 对齐基址 (blasBaseShr8)
                        int blasRoot = ((nodeData.z & 0x3fffffffu) == 0x3fffffffu) ? -1 : int(nodeData.z & 0x3fffffffu);
                        uint blasBaseShr8 = nodeData.w;
                        uint64_t blasBase = uint64_t(blasBaseShr8) << 8;

                        // [0x03ec..0x0434] 预加载 BLAS Header +52/+56 计算父指针表偏移 delta
                        uint blasParentDelta = (*(uint*)(blasBase + 52) >> 6) - (*(uint*)(blasBase + 56) >> 2);

                        // [0x0438..0x04b4 / 0x0778..0x079c] 将世界空间射线变换到 BLAS 局部空间
                        float3 localOrig, localDir, localInvDir;
                        float4 instRow0 = *(float4*)(nodeAddr + 64);  // [0x03e4] (tx, ty, tz, m00)
                        if (int(nodeData.z) < 0)                      // [0x0410, 0x0438 -> L_0778] 纯平移快路径
                        {
                            localOrig   = rayOrig + instRow0.xyz;
                            localDir    = rayDir;
                            localInvDir = rayInvDir;
                        }
                        else                                          // [0x0440..0x04b4] 完整 3x4 仿射矩阵变换
                        {
                            float4 instRow1 = *(float4*)(nodeAddr + 80);
                            float4 instRow2 = *(float4*)(nodeAddr + 96);
                            localOrig   = Mul3x3(instRow0.w, instRow1, instRow2, rayOrig) + instRow0.xyz;
                            localDir    = Mul3x3(instRow0.w, instRow1, instRow2, rayDir);
                            localInvDir = rcp(localDir);
                        }

                        // [0x07a0..0x0810] 从 nodeData.y (s1) 解析实例剔除标志 (bit24..25) 与不透明标志，打包进 s30
                        uint instFlags = nodeData.y >> 24;
                        instFlagsPacked = PackInstanceCullFlags(instFlags, nodeData.y);

                        // =============================================================
                        // [0x0814..0x0c18] 内层循环：Per-Lane BLAS 短栈 + 无栈回溯遍历
                        // =============================================================
                        if (blasRoot > 0 && (instWaveMask & laneBit) != 0u)
                        {
                            int curNode  = blasRoot;                  // v30
                            int lastNode = blasRoot;                  // v29 (用于 Stackless Restart 跳过已访问兄弟)
                            int ldsSp    = int(laneId * 4u) - 128;    // [0x0824] v28: LDS 环形栈指针，初始 < 0 表示空栈
                            uint3 vgprStack = uint3(0xffffffff, 0xffffffff, 0xffffffff); // v31..v33 (3-slot VGPR 缓存)
                            bool timedOut = false;

                            while (true)                              // [0x0848..0x0c04]
                            {
                                // [0x0850..0x0868] 硬件 32-bit BVH 求交 (S# s0 = blasBaseShr8)
                                uint4 res = RDNA2_BvhIntersectRay32(
                                    blasBaseShr8, curNode, rayTMax, localOrig, localDir, localInvDir);
                                stepCount++;

                                uint curType = curNode & 7u;          // v38
                                uint isBox   = (curNode & 6u) == 4u;  // v39 == 4 (类型 4 或 5 为 Box16/Box32)
                                uint triMeta = 0u;
                                int  hitLeafNode = curNode;
                                if (!isBox)                           // [0x088c..0x08bc] 叶子节点读 +48 三角形标志字
                                    triMeta = *(uint*)(blasBase + (uint64_t(curNode >> 3) << 6) + 48);

                                // [0x08c4..0x0970] 将上一轮 VGPR 缓存中的最多 3 个兄弟压入 LDS 环形短栈 (offset:1024, mask 0x3fc)
                                PushVgprCacheToRingLDS(vgprStack, ldsSp); // ds_write_b32 offset:1024 (步长 +128B)

                                if (isBox)
                                {
                                    // [0x0980..0x0a74] Box 节点：为 4 个返回子节点编码槽位优先级并紧缩排序
                                    // 若 lastNode != curNode (说明处于 Stackless Restart 上溯重访)，清除 <= lastNode 的已访问兄弟
                                    UpdateBoxChildrenAndRestartFilter(res, curNode, lastNode, vgprStack);
                                }
                                else
                                {
                                    // [0x0a78..0x0b04] Triangle 叶子节点求交判定
                                    int nextSibling = -1;
                                    if (curType != 7u)                // 7 为空/无效节点
                                    {
                                        // 若 curType==0 且 triMeta bit7==1 (多三角形压缩叶子)，将 nextSibling 设为 curNode | 1 继续测试同节点第 2 个三角形
                                        bool hasPairTri = (curType == 0u) && ((triMeta >> 7) & 1u) != 0u;
                                        nextSibling = hasPairTri ? (curNode | 1) : -1;

                                        // [0x0ab4] RDNA2 SDWA 高半字浮点符号位背面剔除技巧！
                                        int cullMode = bitfieldExtractSigned(instFlagsPacked, 2, 2);
                                        int denomHighSigned = int(int16_t(res.y >> 16)); // sext(t_denom.WORD_1)
                                        bool passCull = (denomHighSigned * cullMode) >= 0;

                                        // [0x0acc..0x0aec] 浮点 t = t_num * rcp(t_denom)，更新最近命中距离与命中节点
                                        float tHit = asfloat(res.x) * rcp(asfloat(res.y));
                                        if (passCull && tHit >= 0.0f && tHit < rayTMax)
                                        {
                                            rayTMax      = tHit;      // v4
                                            hitNodeFound = hitLeafNode; // v7
                                        }
                                    }
                                    curNode   = nextSibling;
                                    vgprStack = uint3(0xffffffff, 0xffffffff, 0xffffffff);
                                }

                                // [0x0b0c..0x0bd8] 若 curNode <= 0 且栈非空 (ldsSp >= 0)，从 LDS 环形短栈弹栈或触发 Stackless Restart
                                if (curNode <= 0 && ldsSp >= 0)
                                {
                                    // 原子读取并写入 -1 哨兵 (offset:1024)
                                    int popped = LDS_AtomicExchange(1024 + (ldsSp & 0x3fc), -1); // [0x0b38] ds_wrxchg_rtn_b32
                                    if (popped > 0)
                                    {
                                        ldsSp -= 128;                 // [0x0b50]
                                        if ((popped & 4) != 0) lastNode = popped; // [0x0b48..0x0b58]
                                        curNode = popped;
                                    }
                                    else
                                    {
                                        // [0x0b68..0x0bd0] 短栈溢出回绕命中 -1 哨兵：通过父指针表回溯父节点！
                                        if (blasParentDelta == 0u)
                                            blasParentDelta = (*(uint*)(blasBase + 52) >> 6) - (*(uint*)(blasBase + 56) >> 2);
                                        uint parentIdx = (uint(lastNode) >> 3) - blasParentDelta;
                                        curNode = *(int*)(blasBase + uint64_t(parentIdx) * 4u);
                                    }
                                }

                                // [0x0bdc..0x0c04] 退出条件：curNode < 1 或迭代超限 stepCount >= 0xffff
                                timedOut = (stepCount > 0xfffeu);
                                if (curNode < 1 || timedOut) break;
                            }
                            if (timedOut) activeMaskWave &= ~laneBit; // [0x0c1c..0x0c28] 超时射线从外层 Wave 掩码注销
                        }
                    }
                    curTlasBaseShr8 = tlasBaseShr8;                   // [0x0c20..0x0c30] 切回 TLAS 基址
                }

                // =================================================================
                // [0x0c40..0x0ca8] 从 LDS TLAS 共享栈 (0..1023B) 弹出下一个仍有活跃射线的包
                // =================================================================
                curTlasNode = -1;
                curWaveMask = 0u;
                while (tlasStackPtr >= 1)                             // [0x0c48..0x0c90]
                {
                    tlasStackPtr -= 2;
                    uint2 poppedPair = LDS_Read2(tlasStackPtr * 4u);  // [0x0c60] ds_read2_b32
                    uint masked = poppedPair.y & activeMaskWave;      // 与当前全 Wave 仍需追踪的射线求交
                    if (masked != 0u)
                    {
                        curTlasNode = int(poppedPair.x);
                        curWaveMask = masked;
                        break;
                    }
                }
            }
        }

        // [0x0cb0..0x0cd4] 命中结果加 0.04m 偏置输出；超时也强制视为命中以防漏光
        if (hitNodeFound != 0u || stepCount > 0xfffeu)
            outHitDist = rayTMax + 0.04f;                             // [0x0cc0] +0.04m 激光终点防穿插偏置
    }

    // [0x0cd4..0x0ce8] 写回输出 UAV (u48)
    g_LaserShadowDistOut[tid] = outHitDist;
}
```

### 1.3 RDNA2 指令级黑科技剖析

- **单 VGPR 当 32 槽标量寄存器溢出池**：`0x0078..0x009c`、`0x01e4..0x0210`、`0x04f0..0x0744` 将 `v5` 的不同 Lane 当作标量数组使用（lane 0/1、2/3、4/5、6/7 存 4 个 TLAS 子节点的 `{nodeId, laneMask}`，lane 12/13/14 存待压栈槽位索引），通过 `v_writelane_b32` / `v_readlane_b32` 读写，零额外 SGPR/LDS 开销。
- **动态 2-in-1 延迟压栈**：外层 TLAS 排序后并不立即写 LDS，而是把未立刻执行的 3 个兄弟暂存在 `v5[12..14]`，等下一轮发出 `image_bvh_intersect_ray` 与 `s_load_dwordx4` 后，**恰好利用访存延迟窗口**执行 `ds_write2_b32` 写入 LDS（`0x0230..0x0378`）；内层 BLAS 同理把最多 3 个兄弟暂存在 `v31..v33`，在下一轮 `image_bvh_intersect_ray` 发出后利用硬件求交延迟窗口执行 `ds_write_b32 offset:1024`（`0x08c4..0x0970`）。

---

## 2. `bvh_skinning_smh:CSGenerateHairIB_6b167b2c_Wrapped`

### 2.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave64`（每组 64 线程，`tid = groupId.x * 64 + localId.x`）
- **Code Size / Insns**: `0x168..0x360` (504B) | **95 条指令** | **0 bad** | **Const Pool: 24B**

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| SRV | table slot 0 | `s4` | `0x018` (`0x060` / 96B) | `t218` | 24B | 4 dw | 发丝网格（SMH = Strand Mesh Hair）批次描述符表（`+8`: 低 28-bit 起始索引 `firstIndex`；`+12`: 低 25-bit 索引数 `indexCount`；`+20`: 低 8-bit 每根发丝控制点数 `vertsPerStrand`） |
| UAV | table slot 1 | `s5` (`s8`) | `0x000` (`0x000` / 0B) | `u16` | 4B | 4 dw | 动态 BVH 头发索引缓冲 `RWBuffer<uint>` |
| CBV | root constants | `s6..s9` | `0x000` | `b500` | 0 | 4 dw | `s6 = batchStart`, `s7 = batchCount` |

**24B 内嵌常量池精确解码**（位于 `0x00d0 + 4 + 0x128 = 0x01fc`）：
```c
static const uint kQuadRibbonTriLut[6] = { 0u, 1u, 2u, 1u, 3u, 2u };
```
每个发丝控制点在顶点缓冲中展开为左右成对的 2 个 Ribbon 顶点（`2k` 与 `2k+1`），每相邻两段控制点组成一个 4 顶点 Quad `{2k, 2k+1, 2k+2, 2k+3}`，切分为两个三角形 `(0, 1, 2)` 与 `(1, 3, 2)`。

### 2.2 完整 HLSL 伪代码（精确 PC 溯源）

```hlsl
// [0x0000..0x01f0] 动态发丝 Ribbon 索引缓冲生成器
[numthreads(64, 1, 1)]
void CSGenerateHairIB(uint3 gtid : SV_GroupThreadID, uint3 gid : SV_GroupID)
{
    uint tid = gid.x * 64u + gtid.x;                                  // [0x000c] v_lshl_add_u32
    int batchIdx = -1;                                                // [0x001c] v1 = -1

    // [0x0024..0x009c] 线性扫描 [s6 .. s6 + s7) 批次表，用 EXEC 屏蔽法定位包含 tid 的发丝批次
    for (uint i = 0u; i < g_BatchCount; ++i)
    {
        uint curBatch = g_BatchStart + i;                             // [0x0038] s9
        uint2 rangeRaw = g_HairBatches[curBatch].firstAndCount;       // [0x004c] offset +8, stride 24B
        uint firstIdx = rangeRaw.x & 0x0fffffffu;                     // [0x0058] 28-bit 起始索引
        uint idxCount = rangeRaw.y & 0x01ffffffu;                     // [0x0060] 25-bit 索引数
        if (tid >= firstIdx && tid < (firstIdx + idxCount))           // [0x0068..0x0088]
        {
            batchIdx = int(curBatch);
            break;                                                    // 通过 s_andn2_b64 从剩余未匹配掩码 s[4:5] 中移出
        }
    }

    if (batchIdx == -1) return;                                       // [0x00a4..0x00a8]

    // [0x00b8..0x00fc] 读取该批次的起始索引与每根发丝控制点数 N
    uint batchFirstIdx   = g_HairBatches[batchIdx].firstIdx;          // [0x00b8] offset +8
    uint vertsPerStrand  = g_HairBatches[batchIdx].packedInfo & 0xffu;// [0x00c0..0x00ec] offset +20, BYTE_0
    uint localIdx        = tid - batchFirstIdx;                       // [0x00e4] v3
    uint indicesPerStrand = (vertsPerStrand - 1u) * 6u;               // [0x00fc] v7 = N*6 - 6

    // [0x0108..0x01b0] RDNA2 浮点倒数 + 牛顿修正快速无符号整数除法 (localIdx / indicesPerStrand, %)
    uint strandIdx = localIdx / indicesPerStrand;                     // v2
    uint remInStrand = localIdx % indicesPerStrand;                   // v1

    // [0x0164..0x0180] 魔数 0xaaaaaaab >> 2 计算除以 6 的商与余数
    uint segIdx = remInStrand / 6u;                                   // v3 = mul_hi(0xaaaaaaab, rem) >> 2
    uint corner = remInStrand - segIdx * 6u;                          // [0x0174..0x0180] v1

    // [0x00d0..0x00dc, 0x0188..0x01a0] s_getpc_b64 + 0x128 读取常量池 LUT
    uint localVertOffset = kQuadRibbonTriLut[corner];                 // [0x01a0] global_load_dword

    // [0x01c0..0x01e8] 写出全局顶点索引：每个控制点占 2 个 Ribbon 顶点
    uint outVertexIndex = ((strandIdx * vertsPerStrand + segIdx) << 1) + localVertOffset;
    g_HairIBOut[tid] = outVertexIndex;                                // [0x01e8] buffer_store_format_xyzw (u16)
}
```

### 2.3 RDNA2 指令级黑科技剖析

- **零开销 32-bit 无符号整数除法展开**：`0x0108..0x01b0` 利用 `v_rcp_iflag_f32` + `0x4f7ffffe`（略小于 `2^32` 保证下取整不越界）算出初始倒数估计 `q_est`，做一次 32-bit 整数牛顿迭代修正 `inv = q_est + mul_hi(q_est, (-d) * q_est)`，最后两次条件减 `d` 保证 32-bit 全域精确无误。
- **Wave64 渐进收敛批次匹配**：`0x0038..0x0094` 在一次标量加载中让整个 Wave64 同时测试同一批次，命中的 Lane 通过 `s_andn2_b64 s[4:5], s[4:5], exec` 立即退出循环，当全 Wave 64 个线程全部匹配完毕（`scc0`）立刻提前跳出，避免扫描剩余批次。

---

## 3. `bvh_skinning:CSComputeSkinningDefault_1c34db0a_Wrapped`

### 3.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave32`（每组 32 线程，`tid = groupId.x * 32 + localId.x`）
- **Code Size / Insns**: `0x168..0x1dc0` (7,256B) | **1,413 条指令** | **0 bad** | **Const Pool: 0B**

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| SRV | table slot 0 | `s4` | `0x008` (`0x020` / 32B) | `t5` | 48B | 4 dw | 全局骨骼矩阵调色板（每骨骼 3x `float4` = 48B，行主序 3x4 仿射蒙皮矩阵） |
| SRV | table slot 0 | `s4` | `0x070` (`0x1c0` / 448B) | `t117` | 176B | 4 dw | 蒙皮批次任务描述表（每项 `0xb0` = 176B，详见下方结构体） |
| SRV | table slot 0 | `s4` | `0x0b8` (`0x2e0` / 736B) | `t11` | 1B | 4 dw | 字节缓冲：稀疏骨骼重映射位图表 + 实例额外 4x3 变换矩阵 + 轮胎/柱面形变参数 |
| UAV | table slot 1 | `s5` (`s20`) | `0x038` (`0x0e0` / 224B) | `u8` | 12B | 4 dw | 动态 BVH 蒙皮顶点位置输出缓冲 `RWStructuredBuffer<float3>` |
| CBV | table slot 1 | `s5` (`s20`) | `0x040` (`0x100` / 256B) | `b9` | 0 | 4 dw | 相机/世界原点偏移量（`+0..12`: `float3 worldOffset`） |
| CBV | root constants | `s6..s9` | `0x000` | `b500` | 0 | 4 dw | `s6 = batchStart`, `s7 = batchCount`, `s8 = flags`（bit 1 启用稀疏重映射/形变）, `s9 = deformerByteOff`（`-1` 禁用） |
| Heap | resource_heap | `s10..s11` | `0x000` | Bindless | 32B/slot | 4 dw | Bindless 描述符堆（按 `handle << 5` 索引读取源顶点流、写出重打包 TBN 流） |

### 3.2 完整 HLSL 伪代码（精确 PC 溯源）

```hlsl
// 176B (0xb0) 蒙皮批次描述符 (t117) 精确内存布局：
//   +0x00: uint posOffset, posStride (12=FP32, 8=Quantized 24+24+16-bit)
//   +0x08: uint normOffset, normStride
//   +0x10: uint tanOffset,  tanStride (0 表示法线/切线打包在单 32-bit 流中)
//   +0x18: uint idx0Offset, idx0Stride (0=刚体无蒙皮, 16=u32x4, 8=u16x4, 4=u8x4)
//   +0x20: uint wt0Offset,  wt0Stride (u8x4 UNORM)
//   +0x28: uint idx1Offset, idx1Stride (非 0 表示 8-bone 蒙皮第二组 4 骨骼)
//   +0x30: uint wt1Offset,  wt1Stride
//   +0x38: uint bonePaletteBase, packedOutTbnHandleAndStride ([23:0]=outTbnHeapIdx, [31:24]=outTbnElemStride)
//   +0x40: uint firstVert, vertCount
//   +0x48: uint srcVbHeapIdx, dstVertBaseOffset ([23:0])
//   +0x60: float sparseRemapTableByteOffset (通过 ftoi 转 uint 偏移)
//   +0x74: float boneIdxBias (通过 ftoi 转 uint)
//   +0x7c: uint  postTransformByteOffset (-1 表示无后置实例矩阵)

[numthreads(32, 1, 1)]
void CSComputeSkinningDefault(uint3 gtid : SV_GroupThreadID, uint3 gid : SV_GroupID)
{
    uint tid = gid.x * 32u + gtid.x;                                  // [0x0028]
    int batchIdx = FindBatchContainingVertex(tid, g_BatchStart, g_BatchCount); // [0x003c..0x00ac]
    if (batchIdx == -1) return;                                       // [0x00b4..0x00b8]

    SkinBatchDesc b = g_SkinBatches[batchIdx];                        // [0x00c8..0x0100]
    uint localVert = tid - b.firstVert;                               // [0x0138] v21
    uint dstVert   = tid + (b.dstVertBase & 0xffffffu);               // [0x014c] v1
    uint srcVbDesc = b.srcVbHeapIdx << 5;                             // [0x0140] v18
    uint dstTbnDesc = (b.packedOutTbn & 0xffffffu) << 5;              // [0x0148] v0
    uint dstTbnStride = b.packedOutTbn >> 24;                         // [0x0144] v2
    uint sparseRemapOff = ((g_Flags & 2u) != 0u) ? uint(b.sparseRemapOffF32) : 0xffffffffu; // [0x0108..0x0160]

    // =========================================================================
    // [0x0164..0x02f0] 阶段 1：加载源顶点位置（Bindless Waterfall Loop）
    // =========================================================================
    float3 pos;
    if (b.posStride == 12u)                                           // [0x016c..0x01c4] 未压缩 FP32 位置
    {
        pos = BindlessLoadFloat3(srcVbDesc, b.posOffset + localVert * 12u);
    }
    else                                                              // [0x01c8..0x02ec] 64-bit 量化位置 + 轴重排
    {
        // 从 VB Header +96 / +112 读反量化 Bias(xyz)、SwizzleMode(w) 与 Scale(xyz)
        float4 quantBiasAndSwizzle = BindlessLoadFloat4(srcVbDesc, 96u);  // [0x01f8] v[26:29]
        float3 quantScale          = BindlessLoadFloat3(srcVbDesc, 112u); // [0x0238] v[31:33]
        uint2 rawQ = BindlessLoadUint2(srcVbDesc, b.posOffset + localVert * b.posStride); // [0x0280]
        // 解包 24-bit X (rawQ.x >> 8), 24-bit Y (perm(rawQ.y<<8, rawQ.x, 0x0c060500)), 16-bit Z (rawQ.y >> 16)
        uint qx = rawQ.x >> 8;                                        // [0x029c]
        uint qy = v_perm_b32(rawQ.y << 8, rawQ.x, 0x0c060500u);       // [0x02ac] 精准拼接 byte[0] 与 rawQ.y 低 16 位
        uint qz = rawQ.y >> 16;                                       // [0x02a0] sdwa WORD_1
        float3 p = float3(qx, qy, qz) * quantScale + quantBiasAndSwizzle.xyz;
        // 若 swizzleMode != 0 (v29 == 1 或 2)，执行循环轴置换 (x,y,z) -> (y,z,x) 或 (z,x,y)
        uint swz = asuint(quantBiasAndSwizzle.w);                     // [0x02d8..0x02ec]
        pos = (swz == 0u) ? p : ((swz == 1u) ? p.yzx : p.zxy);
    }

    // =========================================================================
    // [0x02f4..0x0694] 阶段 2：加载并解码法线 N、切线 T、副法线手性 sign
    // =========================================================================
    float3 N, T;
    float  bitanSign;
    uint packedN = BindlessLoadUint(srcVbDesc, b.normOffset + localVert * b.normStride); // [0x0338]
    if (b.tanStride == 0u)                                            // [0x0304..0x0594] 单 32-bit 打包 TBN
    {
        if (int(packedN) < 0)                                         // [0x035c..0x047c] 模式 A: Oct10 法线 + 10-bit 切线角
        {
            N = DecodeOctahedral(uint2(packedN & 0x3ffu, (packedN >> 10) & 0x3ffu) * (2.0f / 1023.0f) - 1.0f);
            float angle = float((packedN >> 20) & 0x3ffu) * (2.0f * PI / 1023.0f) - PI; // 0x3bc9422c = 2*pi/1023
            // [0x0418..0x047c] Frisvad / Duff 无分支正交基展开切线向量 T
            float3 orthoB1, orthoB2;
            BuildOrthonormalBasisDuff(N, orthoB1, orthoB2);
            T = cos(angle) * orthoB1 - sin(angle) * orthoB2;
        }
        else                                                          // [0x0480..0x057c] 模式 B: 双八面体 8+8 Oct N + 7+7 Oct T
        {
            N = DecodeOctahedral(float2(packedN & 0xffu, (packedN >> 8) & 0xffu) * (2.0f / 255.0f) - 1.0f);
            T = DecodeOctahedral(float2((packedN >> 16) & 0x7fu, (packedN >> 23) & 0x7fu) * (2.0f / 127.0f) - 1.0f);
        }
        bitanSign = (((packedN >> 30) & 1u) == 1u) ? -1.0f : 1.0f;    // [0x0584..0x0590]
    }
    else                                                              // [0x0598..0x0690] 模式 C: 独立 RGB10A2 法线与切线流
    {
        uint packedT = BindlessLoadUint(srcVbDesc, b.tanOffset + localVert * b.tanStride);
        N = Unpack10_10_10_Snorm(packedN);                            // [0x05f0..0x065c]
        T = Unpack10_10_10_Snorm(packedT);                            // [0x060c..0x0688]
        bitanSign = (packedT > 0x3fffffffu) ? 1.0f : -1.0f;           // [0x0630..0x0674]
    }

    // [0x06a4..0x06ac -> L_1a08..L_1c44] 刚体快路径 (idx0Stride == 0)：直接写出位置并重打包 TBN
    if (b.idx0Stride == 0u)
    {
        g_SkinnedPosOut[dstVert] = pos;                               // [0x1a14] u8
        uint outTbn = EncodeOct10Angle10Sign(N, T, bitanSign);        // [0x1a1c..0x1bf8]
        BindlessStoreUint(dstTbnDesc, dstVert * dstTbnStride, outTbn);// [0x1c30]
        return;
    }

    // =========================================================================
    // [0x06b0..0x0ad4] 阶段 3：读取 4/8 骨骼权重 (u8x4) 与索引 (支持 u32/u16/u8 步长)
    // =========================================================================
    uint boneBias = uint(b.boneIdxBiasF32);                           // [0x06e8] v16
    float4 w0 = UnpackU8x4Unorm(BindlessLoadUint(srcVbDesc, b.wt0Offset + localVert * b.wt0Stride));
    uint4  j0 = LoadBoneIndices(srcVbDesc, b.idx0Offset, b.idx0Stride, localVert) + boneBias; // [0x075c..0x08c0]

    bool has8Bones = (b.idx1Stride != 0u);                            // [0x08e0] s0
    float4 w1 = 0.0f;
    uint4  j1 = 0u;
    if (has8Bones)                                                    // [0x08ec..0x0ad4]
    {
        w1 = UnpackU8x4Unorm(BindlessLoadUint(srcVbDesc, b.wt1Offset + localVert * b.wt1Stride));
        j1 = LoadBoneIndices(srcVbDesc, b.idx1Offset, b.idx1Stride, localVert) + boneBias;
    }

    // =========================================================================
    // [0x0ae8..0x0e50] 阶段 4：稀疏骨骼调色板重映射（16-bit Bitmask + Popcount 压缩表）
    // =========================================================================
    if (sparseRemapOff != 0xffffffffu)                                // [0x0ae8..0x0c90, 0x0ca8..0x0e50]
    {
        // 每 16 个原始骨骼索引共享 1 个 32-bit 表项：{low16 = 存在位图, high16 = 压缩前缀基址}
        // 新索引 = (raw & 0xfffff000) | (high16 + popcnt(low16 & ((1 << (raw & 15)) - 1)) + 1)
        RemapSparseBone4(j0, sparseRemapOff);                         // t11 byte buffer
        if (has8Bones) RemapSparseBone4(j1, sparseRemapOff);
    }

    // =========================================================================
    // [0x0e54..0x1368] 阶段 5：4-Bone / 8-Bone 线性混合蒙皮矩阵累加 (LBS)
    // =========================================================================
    // 按权重逐项提前剔除 (v_cmpx_lg_f32 0, w[k])，避免为 0 权重骨骼浪费 48B 访存
    float3x4 skinMtx = g_BoneMatrices[b.bonePaletteBase + (j0.x & 0xfffu)] * w0.x;
    if (w0.y != 0.0f) skinMtx += g_BoneMatrices[b.bonePaletteBase + (j0.y & 0xfffu)] * w0.y;
    if (w0.z != 0.0f) skinMtx += g_BoneMatrices[b.bonePaletteBase + (j0.z & 0xfffu)] * w0.z;
    if (w0.w != 0.0f) skinMtx += g_BoneMatrices[b.bonePaletteBase + (j0.w & 0xfffu)] * w0.w;
    if (has8Bones)                                                    // [0x1000..0x11b0]
    {
        if (w1.x != 0.0f) skinMtx += g_BoneMatrices[b.bonePaletteBase + (j1.x & 0xfffu)] * w1.x;
        if (w1.y != 0.0f) skinMtx += g_BoneMatrices[b.bonePaletteBase + (j1.y & 0xfffu)] * w1.y;
        if (w1.z != 0.0f) skinMtx += g_BoneMatrices[b.bonePaletteBase + (j1.z & 0xfffu)] * w1.z;
        if (w1.w != 0.0f) skinMtx += g_BoneMatrices[b.bonePaletteBase + (j1.w & 0xfffu)] * w1.w;
    }

    // =========================================================================
    // [0x138c..0x1628] 阶段 6：轮胎接地扁平化 / 柱面接触形变器 (当 g_DeformerOff != -1)
    // =========================================================================
    if ((g_Flags & 2u) != 0u && sparseRemapOff == 0xffffffffu && boneBias == 0u && g_DeformerOff != 0xffffffffu)
    {
        float4 defP1 = LoadByteBufF4(t11, g_DeformerOff + 16);        // s[0:3]: (minR, maxR, bulgeMax, radialScale)
        if (defP1.y - defP1.x > 0.0f)                                 // [0x13d4..0x13e8]
        {
            // [0x13f4..0x1408] IEEE-754 位技巧快速平方根求柱面半径 r = fast_sqrt(pos.y^2 + pos.z^2)
            float rSq = pos.y * pos.y + pos.z * pos.z;
            float rApprox = asfloat((asint(rSq) >> 1) + 0x1fbd1df5);  // 0x1fbd1df5: fast IEEE sqrt 魔数
            float innerCutoff = LoadByteBufF1(t11, g_DeformerOff + 80);
            if (innerCutoff != 0.0f && rApprox >= innerCutoff)        // [0x1414..0x142c] 仅形变胎壁/胎面，不动轮毂
            {
                // 计算当前顶点的世界坐标 (skin -> instanceMatrix -> + g_WorldOffset b9)
                float3 skinnedLocal = mul(skinMtx, float4(pos, 1.0f));
                float3 worldPos = MulInstance4x3(t11, b.postTransformOff, skinnedLocal) + g_WorldOffset;
                float4 planeGround = LoadByteBufF4(t11, g_DeformerOff + 48); // s[24:27] 接地裁剪平面
                float4 planeSide   = LoadByteBufF4(t11, g_DeformerOff + 64); // s[28:31] 侧壁压缩平面
                float4 params0     = LoadByteBufF4(t11, g_DeformerOff + 0);  // s[4:7]
                float4 params2     = LoadByteBufF4(t11, g_DeformerOff + 32); // s[20:23]

                float penGround = max(0.0f, params2.x - dot(worldPos, planeGround.xyz)); // 陷入地面深度
                float penSide   = min(0.0f, planeSide.w - dot(worldPos, planeSide.xyz)); // 侧向压缩量
                // [0x154c..0x1564] 轴向(X)鼓包：胎壁受压向外膨出
                float maskR = ((defP1.y - params2.y) / defP1.w - rApprox >= 0.0f) ? 1.0f : 0.0f;
                pos.x += pos.x * (params0.w * saturate(penGround * maskR / params0.x));

                // [0x1568..0x1608] 径向(Y,Z)压扁：双 Hermite 平滑曲线 3t^2 - 2t^3 计算接地平切位移
                float pushRadial = 0.0f;
                if (penGround >= 0.0f)
                {
                    float u = saturate((rApprox * defP1.w - (defP1.y - params2.y - params2.w)) / (defP1.y - (defP1.y - params2.y - params2.w)));
                    float v = saturate(penGround / (defP1.z - params2.y));
                    float h1 = penGround + (planeGround.w - params2.x) * (u * u * (3.0f - 2.0f * u));
                    float h2 = 0.5f + 0.7f * params2.z * (v * v * (3.0f - 2.0f * v));
                    pushRadial = saturate(h1) * h2;
                }
                pos.yz += params0.yz * pushRadial + pos.yz * penSide;
            }
        }
    }

    // =========================================================================
    // [0x162c..0x17e4] 阶段 7：应用蒙皮矩阵 + 可选后置实例矩阵，变换 P / N / T
    // =========================================================================
    bool validMtx = (skinMtx[0][0] != 0.0f) && (skinMtx[1][1] != 0.0f) && (skinMtx[2][2] != 0.0f);
    float3 outPos = validMtx ? mul(skinMtx, float4(pos, 1.0f)) : float3(0, 0, 0);
    if (validMtx)
    {
        N = normalize(mul((float3x3)skinMtx, N));                     // [0x1674..0x16fc]
        T = normalize(mul((float3x3)skinMtx, T));
    }
    if (b.postTransformOff != 0xffffffffu && !appliedDeformer)        // [0x1700..0x17e4]
    {
        outPos = MulInstance4x3(t11, b.postTransformOff, outPos);
        N      = MulInstance3x3(t11, b.postTransformOff, N);
        T      = MulInstance3x3(t11, b.postTransformOff, T);
    }

    // =========================================================================
    // [0x17e8..0x1a00] 阶段 8：输出 12B 位置到 BVH UAV，并将 N/T 重编码为 32-bit Oct10+Angle10 写回
    // =========================================================================
    g_SkinnedPosOut[dstVert] = outPos;                                // [0x1808] u8 (stride 12B)

    // Octahedral 10-bit Normal + Duff 正交基反投影 + 3 阶多项式 fast_acos 算 10-bit Tangent Angle
    // bit[0:9]=OctX, bit[10:19]=OctY, bit[20:29]=TanAngle, bit[30]=bitanSign, bit[31]=1 (标识 Oct10+Angle10 格式)
    uint packedTbn = EncodeOct10Angle10Sign(N, T, bitanSign);         // [0x1810..0x19bc]
    BindlessStoreUint(dstTbnDesc, dstVert * dstTbnStride, packedTbn); // [0x19d0..0x19fc] Bindless Waterfall Store
}
```

### 3.3 RDNA2 指令级黑科技剖析

- **轮胎接触形变器的 IEEE-754 快速平方根魔数**：`0x1404..0x1408` 执行 `v_ashrrev_i32 v13, 1, v13; v_add_nc_u32 v13, 0x1fbd1df5, v13`（在 FP32 整数表示下计算 `(bits >> 1) + 0x1fbd1df5`），仅用 2 条整数 ALU 指令以约 2% 精度求出轮胎顶点柱面半径 `r = sqrt(y^2 + z^2)`，直接省去昂贵的 transcendental `v_sqrt_f32`（4 倍慢于 VALU）。
- **稀疏骨骼压缩位图重映射**：`0x0af0..0x0e50` 使用 SDWA `src0_sel:WORD_0` 截断低 16 位位图，配合 `v_bcnt_u32_b32` 硬件 `popcount` + `v_add3_u32` 三元加法，在 10 条指令内完成从全局 Skeleton 骨骼索引到局部紧凑 Drawable 调色板的 O(1) 无分支压缩重映射，大幅缩减每帧需要上传到 GPU 的蒙皮矩阵数量。

---

## 4. `rtdirectionalshadows:CS_DenoiseSpatialSeparableX_0e2554f4_Wrapped`

### 4.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave64`（`8x8` 线程组，`px = groupId.x * 8 + localId.x`, `py = groupId.y * 8 + localId.y`，启用 `s_wqm_b64` Whole Quad Mode）
- **Code Size / Insns**: `0x168..0x690` (1,320B) | **238 条指令** | **0 bad** | **Const Pool: 0B**

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| Sampler | imm slot 19 | `s0` | `0x000` | `s1` | 0 | 4 dw | 线性钳位采样器（内联立即构造 `s[8:11] = {0x92, 0xc00000, 0x18500000, 0}`） |
| SRV | table slot 0 | `s4` | `0x1a0` (`0x680` / 1664B) | `t205` | 4B | 8 dw | G-Buffer 法线贴图 `Texture2D<unorm4>`（GBA 3 字节拼 24-bit -> 12+12-bit 八面体法线） |
| SRV | table slot 1 | `s5` (`s16`) | `0x000` (`0x000` / 0B) | `t16` | 288B | 4 dw | 相机参数结构缓冲（`+8`: 线性深度缩放 `projScale`, `+12`: `projBias`, `+76`: `invScreenSize.xy`） |
| SRV | table slot 1 | `s5` (`s16`) | `0x008` (`0x020` / 32B) | `t385` | 4B | 8 dw | 8x8 Tile 归一化半影尺寸图 `Texture2D<float>`（由着色器 7 写入 `u46`，范围 `[0, 1]` 映射 `[0, 48]` 像素） |
| SRV | table slot 1 | `s5` (`s16`) | `0x010` (`0x040` / 64B) | `t366` | 4B | 8 dw | 12-bit 打包光追阴影输入 `Texture2D<uint>`（`[7:0]=round(sqrt(vis)*255)`, `[11:8]=count`） |
| SRV | table slot 1 | `s5` (`s16`) | `0x018` (`0x060` / 96B) | `t364` | 4B | 8 dw | 硬件深度缓冲 `Texture2D<float>` |
| UAV | table slot 1 | `s5` (`s16`) | `0x028` (`0x0a0` / 160B) | `u44` | 4B | 8 dw | 水平降噪后的 12-bit 打包阴影输出 `RWTexture2D<uint>` |
| CBV | table slot 1 | `s5` (`s16`) | `0x030` (`0x0c0` / 192B) | `b0` | 0 | 4 dw | 太阳方向与观察方向（`+0x80`: `float3 sunDir`, `+0xa0`: `float3 viewForward`） |

### 4.2 完整 HLSL 伪代码（精确 PC 溯源）

```hlsl
// [0x0000..0x0524] 太阳光追阴影水平可分离双边降噪 Pass X
[numthreads(8, 8, 1)]
void CS_DenoiseSpatialSeparableX(uint3 gtid : SV_GroupThreadID, uint3 gid : SV_GroupID)
{
    uint2 px = uint2(gid.x * 8u + gtid.x, gid.y * 8u + gtid.y);       // [0x0014..0x0024]
    float2 uv = (float2(px) + 0.5f) * g_Cam.invScreenSize;            // [0x002c..0x0050]
    if (any(uv < 0.0f) || any(uv >= 1.0f)) return;                    // [0x0054..0x0084]

    // [0x00bc..0x00f8] 加载 G-Buffer 法线 (GBA)、Tile 半影图、输入打包阴影
    float3 gbufNormGBA = g_GBufferNormal[px].gba;                     // [0x00bc] t205 dmask:0xe
    float  penumbraNorm = g_PenumbraMap.SampleLevel(s_LinearClamp, uv, 0); // [0x00d8] t385
    uint   centerPacked = g_ShadowIn[px];                             // [0x00f8] t366

    // [0x0108..0x01c4] 24-bit (3x8) -> 12+12-bit 八面体世界法线解码
    uint3 nb = uint3(gbufNormGBA * 255.0f);
    uint n24 = nb.x | (nb.y << 8) | (nb.z << 16);
    float2 oct = float2(n24 & 0xfffu, (n24 >> 12) & 0xfffu) * (1.0f / 4095.0f) * 2.0f - 1.0f;
    float3 N = DecodeOctahedral(oct);                                 // (v6, v4, v5)

    // [0x01c8..0x0244] 按掠射角 acos(|N·L|) 自适应缩放滤波半径
    float absNdotL = abs(dot(N, g_SunDir));                           // [0x01c8..0x01d8] b0 +0x80
    // 3 阶多项式 fast_acos(x) = sqrt(1 - x) * (1.570729 - 0.2121144*x + 0.074261*x^2 - 0.0187293*x^3)
    float angleNorm = FastAcos(absNdotL) * (2.0f / PI);               // [0x01dc..0x022c] 0x3f22f983 = 2/pi
    float maxRadius = penumbraNorm * 48.0f;                           // [0x0224] 最大核半径 48px
    // radius = lerp(maxRadius * angleNorm, maxRadius, 0.25) = maxRadius * (0.25 + 0.75 * angleNorm)
    float radius = maxRadius * (0.25f + 0.75f * angleNorm);           // [0x0234..0x0244] v10

    // [0x024c..0x0280] 半径 < 0.5 像素直接透传，跳过滤波
    if (radius < 0.5f)
    {
        g_ShadowOut[px] = centerPacked;                               // [0x0270] u44
        return;
    }

    // [0x028c..0x0354] 解码中心像素（平方根域解码 -> 线性可见度）并确定步长与深度容差
    radius = min(radius, 48.0f);                                      // [0x02a4]
    float centerSqrtVis = float(centerPacked & 0xffu) * (1.0f / 255.0f);
    float centerVis     = centerSqrtVis * centerSqrtVis;              // [0x0330] 平方还原线性阴影值
    float centerCount   = float((centerPacked >> 8) & 0xfu);          // [0x02b4..0x02d4] 4-bit 历史帧数
    float minCount      = centerCount;                                // v20

    float centerDepthRaw = g_DepthTex[px];                            // [0x02dc] t364
    float centerLinZ     = abs(g_Cam.projScale) / abs((g_Cam.projBias + 1.0f) - centerDepthRaw); // [0x031c..0x034c]

    // 掠射角深度容差：perPixelDepthTol = 0.000625 + 0.004375 * (1 - |N·V|)
    float grazing = 1.0f - abs(dot(N, g_ViewForward));                // [0x02e8..0x030c] b0 +0xa0
    float depthTolPerPx = grazing * 0.004375f + 0.000625f;            // [0x033c] v10

    // 自适应步长控制最大采样次数：<=4px 步长 1；<16px 步长 2；>=16px 步长 3 (最多左右各 16 次 tap)
    int stepSize = (radius <= 4.0f) ? 1 : ((radius < 16.0f) ? 2 : 3); // [0x02c0, 0x0320..0x0338] v23
    int iRadius  = int(ceil(radius));                                 // [0x02d0, 0x0334] v9

    float wSum     = saturate(radius);                                // [0x0304] v5 (中心权重 max(0, min(1, radius)))
    float visSum   = centerVis * wSum;                                // [0x0348] v6
    float countSum = centerCount * wSum;                              // [0x0314] v21

    // [0x0354..0x04b4] 对称水平双边滤波循环：同时采样 (x - d, y) 与 (x + d, y)
    for (int d = stepSize; d < iRadius; d += stepSize)
    {
        float depthThresh = float(d) * depthTolPerPx;                 // [0x0390] v14
        float triWeight   = saturate(radius - float(d));              // [0x0394] v8 (三角核权重)

        // 左侧样本 (px.x - d, px.y) [0x0378..0x0410]
        float leftZ = abs(g_Cam.projScale) / abs((g_Cam.projBias + 1.0f) - g_DepthTex[uint2(px.x - d, px.y)]);
        if (abs(1.0f - centerLinZ / leftZ) < depthThresh)             // [0x03b4..0x03c4] 相对线性深度停止准则
        {
            uint p = g_ShadowIn[uint2(px.x - d, px.y)];
            float sv = float(p & 0xffu) * (1.0f / 255.0f);
            float cnt = float((p >> 8) & 0xfu);
            wSum     += triWeight;
            visSum   += (sv * sv) * triWeight;
            countSum += cnt * triWeight;
            minCount  = min(minCount, cnt);
        }

        // 右侧样本 (px.x + d, px.y) [0x0414..0x04a0]
        float rightZ = abs(g_Cam.projScale) / abs((g_Cam.projBias + 1.0f) - g_DepthTex[uint2(px.x + d, px.y)]);
        if (abs(1.0f - centerLinZ / rightZ) < depthThresh)
        {
            uint p = g_ShadowIn[uint2(px.x + d, px.y)];
            float sv = float(p & 0xffu) * (1.0f / 255.0f);
            float cnt = float((p >> 8) & 0xfu);
            wSum     += triWeight;
            visSum   += (sv * sv) * triWeight;
            countSum += cnt * triWeight;
            minCount  = min(minCount, cnt);
        }
    }

    // [0x04c4..0x0518] 归一化、重新进行平方根非线性编码并打包写回 12-bit 输出
    float outVis   = (wSum > 0.0f) ? (visSum / wSum) : visSum;
    float outCount = (wSum > 0.0f) ? (countSum / wSum) : countSum;
    uint packedVis   = uint(sqrt(outVis) * 255.0f + 0.5f);            // [0x04e0..0x04fc]
    uint packedCount = (minCount != 0.0f) ? min(15u, uint(outCount + 0.5f)) : 0u; // [0x04dc..0x0500] 若邻域存在失稳像素(cnt=0)强制清零
    g_ShadowOut[px] = (packedCount << 8) | packedVis;                 // [0x0504..0x0518] u44
}
```

### 4.3 RDNA2 指令级黑科技剖析

- **平方根编码（Perceptual Gamma-2 Storage）**：阴影可见度在 8-bit 通道中以 `round(sqrt(vis) * 255)` 存储，降噪前用单周期 `v_mul_legacy_f32 v, v, v` 还原线性空间，输出前再 `v_sqrt_f32` 编码回去，显著抑制暗影半影区的 8-bit 量化色带（Banding）。
- **深度先测后采阴影（Late Shadow Fetch）**：在循环体内先执行 `image_load` 读取左右深度并验证相对深度差 `|1 - z0/z1| < depthThresh`，仅对通过深度边界测试的 Lane（`v_cmpx_lt_f32` + `s_cbranch_execz`）才发射 `g_ShadowIn` 纹理读取，在前景/背景边缘大幅节省内存带宽。

---

## 5. `spec:CS_RaytracingResolve_f21e9178_Wrapped`

![图 16 · 内联光追分桶管线与 6 字节紧凑 Surfel 位布局](../figures/fig16_rt_vbuffer_binning_and_6b_surfel.svg)

### 5.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave32`（每组 32 线程，按材质 Shader Bucket 间接调度 `s12 = groupId.x`, `s13 = groupId.y`）
- **Code Size / Insns**: `0x168..0x2d08` (11,168B) | **2,090 条指令** | **0 bad** | **Const Pool: 0B**
- **定位**: **按材质独立编译（Material-Specialized）的 V-Buffer 光追延迟着色解析核**。输入来自前序光追与 Shader Binning 产出的紧凑 3-dword V-Buffer 与按材质分桶的射线索引列表，根据材质模板完成 Meshlet 索引解压、顶点法线/UV 插值、Diffuse + Decal/Tint 1D 调色板采样、室内 Portal 房间 ID 判定，并输出 6-byte 紧凑 Surfel/Hit-Payload（用于后续 GI Probe / Specular 照明结算）。

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| SRV | table slot 0 | `s4` | `0x010` (`0x040` / 64B) | `t351` | 68B | 4 dw | 实体/模型扩展属性表（`+8`: emissive/flag、`+20`: UV 变换索引、`+36`: mip 开关、`+52`: Portal/Room 编码字） |
| SRV | table slot 0 | `s4` | `0x0c0` (`0x300` / 768B) | `t356` | 28B | 4 dw | Mode 3 通用 Probe 原点缓冲（`float3 probePos`） |
| SRV | table slot 0 | `s4` | `0x120` (`0x480` / 1152B) | `t344` | 116B | 4 dw | 材质描述符表（`0x74` = 116B/项：`+0` bucketID/flags、`+4` matFlags、`+8` shaderHash、`+12..24` IB/VB/DynNormal Heap 句柄、`+28..40` 顶点数/步长、`+44..48` 法线格式、`+52/+60/+64/+96/+108/+112` 纹理/调色板/AlphaRef/Overlay） |
| SRV | table slot 0 | `s4` | `0x178` (`0x5e0` / 1504B) | `t68` | 96B | 4 dw | 材质 2x3 UV 变换矩阵表（`+0`: U 行 `float3`, `+48`: V 行 `float3`） |
| SRV | table slot 0 | `s4` | `0x188` (`0x620` / 1568B) | `t16` | 2044B | 4 dw | 全局 Probe Grid / Froxel 级联几何配置表（`+0x3ec` Froxel 尺寸、`+0x408`/`+0x588`/`+0x58c` 网格维度与级联 AABB） |
| SRV | table slot 0 | `s4` | `0x1a0` (`0x680` / 1664B) | `t17` | 2048B | 4 dw | 全局光追渲染状态（`+0x710`: 当前编译着色器期望的 `shaderHash`） |
| SRV | table slot 0 | `s4` | `0x220` (`0x880` / 2176B) | `t314` | 8B | 4 dw | 叠加层/调色板行索引覆盖表（`< 0` 时回退材质 `+112` fp16 默认值） |
| SRV | table slot 0 | `s4` | `0x230` (`0x8c0` / 2240B) | `t354` | 20B | 4 dw | 室内/室外 Portal 分隔平面表（`+0..12`: `float3 planePos`, `+12`: 备选 RoomID, `+16`: 16+16-bit Oct 法线） |
| SRV | table slot 0 | `s4` | `0x288` (`0xa20` / 2592B) | `t23` | 1B | 4 dw | 材质参数字节表（按材质 `+64` 偏移读 Diffuse Bindless 纹理句柄，按 `+96` 偏移读 UV 矩阵索引） |
| SRV | table slot 0 | `s4` | `0x298` (`0xa60` / 2656B) | `t11` | 48B | 4 dw | 实例扩展属性 / 调色板 ID 表（`+0`: 低 16-bit 调色板表索引、`+4`: 高 16-bit UV 矩阵实例槽） |
| SRV | table slot 1 | `s5` (`s48`) | `0x000` (`0x000` / 0B) | `t343` | 4B | 4 dw | Probe 描述列表 `Buffer<uint2>`（低 28-bit 探针线性 ID、高 4-bit 级联索引，Mode 0/1 使用） |
| SRV | table slot 1 | `s5` (`s48`) | `0x018` (`0x060` / 96B) | `t334` | 4B | 4 dw | 辅助叠加命中/Decal 层缓冲 `Buffer<uint>`（低 14-bit Decal 材质 ID、bit14 有效标志、高 17-bit 局部 PrimID） |
| SRV | table slot 1 | `s5` (`s48`) | `0x020` (`0x080` / 128B) | `t346` | 64B | 4 dw | 动态实例表（`+0..48`: 3x3 世界变换矩阵, `+48`: 扩展 ID, `+52`: 基础材质 ID） |
| SRV | table slot 1 | `s5` (`s48`) | `0x030` (`0x0c0` / 192B) | `t333` | 4B | 4 dw | **主 V-Buffer 命中缓冲**（每射线 3 dwords：`word0/word1/word2`，与着色器 6 输出逐比特对应） |
| SRV | table slot 1 | `s5` (`s48`) | `0x038` (`0x0e0` / 224B) | `t339` | 4B | 4 dw | 各 Shader Bucket 射线总数 `Buffer<uint>` |
| SRV | table slot 1 | `s5` (`s48`) | `0x040` (`0x100` / 256B) | `t345` | 64B | 4 dw | 静态实例表（结构同 `t346`，按 V-Buffer `bit 29` 二选一） |
| SRV | table slot 1 | `s5` (`s48`) | `0x048` (`0x120` / 288B) | `t342` | 4B | 4 dw | 活跃 Bucket ID 映射表 `Buffer<uint>`（按 `s6 * bucketStride + groupId.y` 索引） |
| SRV | table slot 1 | `s5` (`s48`) | `0x050` (`0x140` / 320B) | `t20` | 288B | 4 dw | 相机逆视图投影基向量（Mode 2 Froxel 射线重建用） |
| SRV | table slot 1 | `s5` (`s48`) | `0x058` (`0x160` / 352B) | `t337` | 4B | 4 dw | 各 Shader Bucket 在射线列表中的起始偏移 `Buffer<uint>` |
| SRV | table slot 1 | `s5` (`s48`) | `0x060` (`0x180` / 384B) | `t341` | 4B | 4 dw | 分桶后的射线坐标列表 `Buffer<uint>`（Mode 2 为 20+12 bit，其余为 16+16 bit） |
| UAV | table slot 1 | `s5` (`s48`) | `0x088` (`0x220` / 544B) | `u30` | 4B | 4 dw | 探针有效命中计数原子累加 UAV（`buffer_atomic_add`） |
| UAV | table slot 1 | `s5` (`s48`) | `0x090` (`0x240` / 576B) | `u33` | 4B | 4 dw | Mode 3 命中距离输出 `RWBuffer<float>` |
| UAV | table slot 1 | `s5` (`s48`) | `0x098` (`0x260` / 608B) | `u29` | 4B | 4 dw | 探针最近命中距离 + RoomID 原子最小值 UAV（`buffer_atomic_umin`，高 16-bit fp16 距离 + 低 13-bit RoomID） |
| UAV | table slot 1 | `s5` (`s48`) | `0x0a0` (`0x280` / 640B) | `u28` | 4B | 4 dw | **6-Byte 紧凑 Surfel/Hit-Payload 输出缓冲**（每射线写 6 个 byte 槽 `rayLinearIdx * 6 + 0..5`） |
| UAV | table slot 1 | `s5` (`s48`) | `0x0a8` (`0x2a0` / 672B) | `u27` | 4B | 8 dw | Mode 2 Froxel 3D 距离输出纹理 `RWTexture3D<float>` |
| CBV | table slot 1 | `s5` (`s48`) | `0x0c0` (`0x300` / 768B) | `b0` | 0 | 4 dw | 帧级相机原点（`+0xc0`: `float3 worldSnapOrigin`） |
| CBV | table slot 1 | `s5` (`s48`) | `0x0c8` (`0x320` / 800B) | `b27` | 0 | 4 dw | Resolve 调度参数（`+0`: frameIdx, `+8`: jitterScale, `+16`: coneSpread, `+76`: bucketGroupStride） |
| CBV | root constants | `s6..s9` | `0x000` | `b503` | 0 | 4 dw | `s6 = targetMaterialBucketId`, `s7 = traceMode (0/1/2/3)` |
| Heap | resource / sampler | `s10 / s11` | `0x000` | Bindless | 32B / 16B | 4/8 dw | Bindless 顶点/索引/纹理描述符堆（`s10`）与采样器堆（`s11`，`+0x520` Diffuse 采样器、`+0x400` 叠加采样器） |

### 5.2 完整 HLSL 伪代码（精确 PC 溯源）

```hlsl
// [0x0000..0x00fc] 阶段 1：按 Shader Bucket 间接分派表解出当前线程负责的 (probeOrPixelId, raySubIdx)
[numthreads(32, 1, 1)]
void CS_RaytracingResolve(uint3 gtid : SV_GroupThreadID, uint3 gid : SV_GroupID)
{
    uint localRayIdx = gid.x * 32u + gtid.x;                          // [0x001c] v7
    uint bucketSlot  = g_TargetBucketId * g_ResolveCB.bucketStride + gid.y; // [0x0058..0x005c]
    uint binId       = g_ActiveBucketIds[bucketSlot];                 // [0x0068] t342
    uint binRayCount = g_BucketRayCounts[binId];                      // [0x0074] t339
    if (localRayIdx >= binRayCount) return;                           // [0x0088..0x00fc]

    uint listOffset  = g_BucketRayOffsets[binId] + localRayIdx;       // [0x00a8..0x00b4] t337
    uint packedCoord = g_BinnedRayCoords[listOffset];                 // [0x00b8] t341
    // Mode 2 (Froxel 3D) 按 20+12 bit 解包；其余模式按 16+16 bit 解包
    uint id0 = (g_TraceMode == 2u) ? (packedCoord & 0xfffffu) : (packedCoord & 0xffffu); // v0
    uint id1 = (g_TraceMode == 2u) ? (packedCoord >> 20)      : (packedCoord >> 16);     // v1

    // =========================================================================
    // [0x0118..0x0f18] 阶段 2：4 种光追模式射线原点与方向重建（消除在 V-Buffer 中存储 Ray 的开销）
    // =========================================================================
    float3 rayOrigin, rayDir;                                         // (v44, v6, v4) / (v46, v16, v42)
    uint   rayLinearIdx;                                              // v5 -> vbufBase = rayLinearIdx * 3 (v8)

    if (g_TraceMode == 0u)                                            // [0x0484..0x08ec] 3D World Probe Grid (N x N 等面积八面体)
    {
        uint2 probeInfo = g_ProbeList[id0];                           // [0x0488] t343
        uint cascadeIdx = (probeInfo.x >> 28) & 7u;
        uint cellLinear = probeInfo.x & 0x0fffffffu;
        // 通过牛顿修正除法分解 3D 网格坐标 (gx, gy, gz)，结合级联中心/范围算出 probe 世界原点
        rayOrigin = DecodeCascadeProbeOrigin(cellLinear, cascadeIdx, g_ProbeGridCB);
        // 24-bit 空间 Hash 抖动 + Equal-Area Octahedral 映射重建 rayDir
        rayDir    = DecodeOctEqualAreaDir(id1, g_ProbeGridCB.octRes, Hash24(floor(rayOrigin - g_SnapOrigin - 0.25f), id1));
        rayLinearIdx = probeInfo.y * (octRes * octRes) + (id1_y * octRes + id1_x);
    }
    else if (g_TraceMode == 1u)                                       // [0x0130..0x0480] 8x8 Tile Radiance Cache (64 方向/探针)
    {
        uint2 probeInfo = g_ProbeList[id0];
        rayOrigin    = DecodeCascadeProbeOrigin(probeInfo.x & 0x0fffffffu, (probeInfo.x >> 28) & 7u, g_ProbeGridCB);
        rayDir       = DecodeOctEqualAreaDir(uint2(id1 & 7u, id1 >> 3), 8u, Hash24(...));
        rayLinearIdx = probeInfo.y * 64u + id1;
    }
    else if (g_TraceMode == 2u)                                       // [0x0ce4..0x0e8c] 3D Froxel Volumetric Grid
    {
        uint3 froxel = uint3(id0 & 0x3ffu, id0 >> 10, id1 & 0x3ffu);  // [0x0d00..0x0d8c]
        float linZ   = g_ProbeGridCB.froxelNear * (exp2((froxel.z + 0.5f) * g_ProbeGridCB.froxelExpScale) - 1.0f);
        rayOrigin    = ReconstructFrustumRay(froxel.xy, g_CamBasis) * linZ; // [0x0ddc..0x0e80]
        // Interleaved Gradient Noise (52.98292 * frac(0.06711056*x + 0.00583715*y)) 选 16-bin 球面 Hammersley 方向
        uint bin = uint(IGN(froxel.xy + 5.588238f * ((frameIdx + id1) & 63u)) * 16.0f);
        rayDir       = HammersleySphere16(bin, reversebits(bin));     // [0x0de8..0x0e88]
        rayLinearIdx = (froxel.x * dimY + froxel.y) * dimZ + froxel.z;
    }
    else                                                              // [0x0e90..0x0f18] Mode 3: 64-ray 通用探针列表
    {
        rayOrigin    = g_GenericProbes[id0].xyz;                      // [0x0ed0] t356
        rayDir       = HammersleySphere64(id1, reversebits(id1));     // [0x0e9c..0x0f08]
        rayLinearIdx = id0 * 64u + id1;
    }

    // =========================================================================
    // [0x08f0..0x0ab8] 阶段 3：解码 3-dword V-Buffer 并校验本核专属 Shader Hash 与 Bucket ID
    // =========================================================================
    uint vbufBase = rayLinearIdx * 3u;
    uint w0 = g_VBuffer[vbufBase + 0u];                               // [0x0924] t333
    uint w1 = g_VBuffer[vbufBase + 1u];                               // [0x091c]
    uint w2 = g_VBuffer[vbufBase + 2u];                               // [0x0914]

    if ((int)w2 >= 0) return;                                         // [0x0978, 0x09d8] bit 31 == 0 表示 Miss
    float hitT      = f16tof32(w0 & 0x7fffu);                         // [0x0964..0x0998] v3
    float baryV     = float((w0 >> 16) & 0x7ffu) * (1.0f / 2047.0f);  // [0x093c..0x09ac] v14 (0x3a001002)
    float baryU     = float(w2 & 0x7ffu)         * (1.0f / 2047.0f);  // [0x0948..0x09a4] v8
    float baryW     = 1.0f - baryU - baryV;                           // [0x0acc..0x0ad8] v29
    uint  primId    = (w2 >> 11) & 0x1ffffu;                          // [0x0ac0..0x0ad0] (实际 <<2 得字节偏移)
    uint  geomOff   = w1 & 0x3ffu;                                    // [0x0988] v11
    uint  instId    = w1 >> 17;                                       // [0x0984] v15
    bool  isDynInst = ((w2 >> 29) & 1u) != 0u;                        // [0x0930..0x096c]
    bool  flipNorm  = ((w2 >> 30) & 1u) != 0u;                        // [0x0934..0x0970]

    // 从动态 (t346) 或静态 (t345) 实例表读 3x3 旋转矩阵、扩展 ID 与基础材质索引
    InstanceRecord inst = isDynInst ? g_DynInstances[instId] : g_StaticInstances[instId]; // [0x09bc..0x0a4c]
    uint matIdx = ((inst.baseMatId & 0xffffffu) + geomOff) & 0x3fffu; // [0x09ec..0x0a68]
    // Wave 一致性核验 (v_readfirstlane_b32)：因经过 Shader Binning，整 Wave 命中相同材质 Shader！
    MaterialDesc mat = g_Materials[WaveReadLaneFirst(matIdx)];        // [0x0a64..0x0a98] t344, stride 116B
    if (mat.shaderHash != g_ExpectedShaderHash || (mat.headerFlags >> 22) != g_TargetBucketId)
        return;                                                       // [0x0a9c..0x0ab8] 严格守卫

    // =========================================================================
    // [0x0abc..0x0c88] 阶段 4：Bindless Meshlet 压缩索引缓冲解压 -> (i0, i1, i2)
    // =========================================================================
    // Meshlet IB 布局：
    //   +0: uint numMeshlets, uint primTableDwords
    //   +12: MeshletDesc[numMeshlets] (每项 16B: {baseIdxHiBit, baseVertOff})
    //   +12 + numMeshlets*16: packedPrim[primId] -> {meshletIdx:15, v0_local:7, v1_local:7, v2_local:7}
    //   +12 + numMeshlets*16 + primTableDwords*4: u16 局部顶点索引池
    uint3 triIdx = UnpackMeshletTriangleIndices(g_BindlessHeap[mat.ibHandle], primId); // [0x0ae0..0x0c84] (v28, v27, v26)

    // =========================================================================
    // [0x0c8c..0x1894] 阶段 5：三顶点法线解压（支持动态蒙皮法线缓冲）与重心插值 + 世界变换
    // =========================================================================
    // 支持 3 种法线格式 (mat.normFmt: 0=RGB10A2, 2=Oct10/Oct8 自适应, 1=默认(0,0,1))
    // 若 mat.dynNormHeapIdx != 0 (s18 != 0)，从着色器 3 蒙皮写出的动态 TBN 缓冲加载！
    float3 n0 = LoadVertexNormal(mat, triIdx.x);                      // [0x0c8c..0x11bc]
    float3 n1 = LoadVertexNormal(mat, triIdx.y);                      // [0x11c0..0x14cc]
    float3 n2 = LoadVertexNormal(mat, triIdx.z);                      // [0x14d0..0x17dc]
    float3 localN = normalize(n0 * baryW + n1 * baryU + n2 * baryV);  // [0x17e0..0x1848]
    float3 worldN = normalize(mul(inst.rot3x3, localN));              // [0x184c..0x1894] (v17, v23, v13)

    // =========================================================================
    // [0x1898..0x1b94] 阶段 6：三顶点 UV 解压（FP32 或 16x16 SNORM * uvScale）、Ray-Cone MIP LOD 与纹理采样
    // =========================================================================
    // 从 VB Header +12 解码 uvFormat(bit0..3: 2=FP32, 其余=BUF_FMT_16_16_SNORM*Header[+124]), uvStride, uvBaseOff
    float2 uv0 = LoadVertexUV(vbDesc, triIdx.x);                      // [0x1898..0x18c8]
    float2 uv1 = LoadVertexUV(vbDesc, triIdx.y);                      // [0x18d4..0x1910]
    float2 uv2 = LoadVertexUV(vbDesc, triIdx.z);                      // [0x191c..0x1958]
    float2 uv  = uv0 * baryW + uv1 * baryU + uv2 * baryV;             // [0x18cc..0x1980]

    // [0x19e8..0x1a44] Ray-Cone MIP 级别计算：lod = min(maxMip, max(0, log2(2*hitT*coneSpread) + 7) - log2(|N·D|))
    float mipLod = 0.0f;
    if (extObj.enableMipLod == 0u)
    {
        float maxMip = max(0.0f, float(mat.flags >> 28) - 5.0f);
        mipLod = min(maxMip, max(0.0f, log2(hitT * g_ResolveCB.coneSpread * 2.0f) + 7.0f) - log2(abs(dot(worldN, rayDir))));
    }

    // [0x1a58..0x1ae0] 可选 2x3 UV 仿射矩阵变换 (t68, stride 96B)
    float2 sampleUV = ApplyOptionalUVMatrix(uv, mat.uvMtxIdx, extObj.uvMtxInst, t68);
    // [0x1b2c] Bindless 2D Diffuse 纹理显式 LOD 采样 (s[56:59] = sampler_heap + 0x520)
    float4 albedo = g_BindlessTex[diffuseTexHandle].SampleLevel(g_BindlessSampler[0x520], sampleUV, mipLod);
    float3 outRgb = max(albedo.rgb, 0.0f);                            // [0x1b80..0x1b90]

    // =========================================================================
    // [0x1b98..0x1d28] 阶段 7：室内/室外 Portal 平面分类与 Room/Light-Link ID 判定
    // =========================================================================
    float3 hitPos = rayOrigin + rayDir * hitT;                        // [0x1a64..0x1a70]
    uint roomId = 0x1ffdu;                                            // 默认室外/无效 Room ID
    if (needRoomId)
    {
        roomId = extObj.roomPortalWord & 0x1fffu;                     // 13-bit 主 RoomID
        if (int(extObj.roomPortalWord) < 0)
        {
            uint portalIdx = (extObj.roomPortalWord >> 13) & 0x7ffu;
            if (portalIdx != 0x7ffu)                                  // [0x1bc0..0x1d08]
            {
                PortalPlane p = g_Portals[portalIdx];                 // [0x1bf0..0x1c00] t354 (20B)
                float3 pNorm  = DecodeOct16x16(p.packedOctNorm);      // [0x1c38..0x1cdc]
                // 将命中点沿反射射线回退 min(len(hitPos)*0.03125, 1)*0.05m 防边界抖动，判断位于 Portal 哪一侧
                float3 probePt = hitPos - rayDir * (saturate(length(hitPos) * 0.03125f) * 0.05f);
                if (dot(normalize(p.pos - probePt), pNorm) <= 0.0f)
                    roomId = p.altRoomId & 0x1fffu;
            }
        }
    }

    // =========================================================================
    // [0x1d60..0x27c4] 阶段 8：叠加层/Decal 纹理 + 1D Color Palette Tint LUT 混合
    // =========================================================================
    // 若 geomOff != 0x3ff 且辅助缓冲 t334[rayLinearIdx] 标记了叠加图元 (bit 14 == 1) 且该叠加材质支持 Tint
    if (geomOff != 0x3ffu)
    {
        uint overlayWord = g_OverlayHitBuf[rayLinearIdx];             // [0x1d78] t334
        if (((overlayWord >> 14) & 1u) != 0u)
        {
            uint ovMatId = overlayWord & 0x3fffu;
            if ((g_Materials[ovMatId].headerFlags & 0x10000u) != 0u)  // [0x1df0] sdwa WORD_1 bit0
            {
                // 解压叠加层 Meshlet 三角形 (i0, i1, i2) [0x1e30..0x20bc]
                // 算三顶点均值 UV = (uv0 + uv1 + uv2) / 3 [0x20d0..0x2414], 采样叠加贴图 (image_sample_lz)
                // 读三顶点顶点色 byte2 (v_cvt_f32_ubyte2) 索引 1D 调色板纹理 (image_load dim:1D) 取 3 顶点均值
                // 最终 outRgb = outRgb * overlayTex.rgb * mean(palette1D[vcol.b]) [0x2784..0x27c0]
                outRgb *= EvaluateOverlayAnd1DPaletteTint(ovMatId, overlayWord >> 15);
            }
        }
    }

    // =========================================================================
    // [0x27d0..0x2b94] 阶段 9：原子探针统计 + 6-Byte 紧凑 Hit-Surface Payload 写出
    // =========================================================================
    float signedHitT = (isEmissiveOrSpecial != 0u) ? hitT : -hitT;    // [0x27e0]
    // Mode 2 额外写 RWTexture3D<float> (u27) [0x28e4]；Mode 3 额外写 RWBuffer<float> (u33) [0x2920]
    // Mode 0/1 若命中有效 RoomID：对探针级联表执行 buffer_atomic_umin (高 16b=f16(hitT), 低 13b=roomId, u29) 与 buffer_atomic_add (+1, u30)
    if (g_TraceMode < 2u && roomId != 0u && roomId != 0x1ffdu && (roomId & 0x1ffeu) != 0x1ffeu)
    {
        if (isPrimarySurface) InterlockedMin(g_ProbeMinDistRoom[probeSlot], (f32tof16(signedHitT) << 16) | roomId); // [0x29a4]
        InterlockedAdd(g_ProbeHitCount[probeSlot], 1u);               // [0x29c4]
    }

    // [0x29d0..0x2b94] 将世界法线 (翻面后) 编码为 5+5-bit Octahedral，Albedo 编码为 5-5-5-1 RGB555
    // 每条射线写出 6 个连续字节 (u28, base = outIdx * 6):
    //   byte0: { octN.x[1:0] (bits 6..7), alphaRejectFlag (bit 2) }
    //   byte1: { octN.y[4:0] (bits 3..7), octN.x[4:2] (bits 0..2) }
    //   byte2: { rgb555_R[4:0] (bits 0..4), rgb555_G[2:0] (bits 5..7) }
    //   byte3: { rgb555_G[4:3] (bits 0..1), rgb555_B[4:0] (bits 2..6), specialFlag (bit 7) }
    //   byte4: { roomId[5:0] (bits 0..5), highHitFlag (bit 6) }
    //   byte5: { roomId[12:6] (bits 0..6), materialFlag (bit 7) }
    StorePacked6ByteSurfelPayload(g_SurfelPayloadOut, outIdx * 6u, outRgb, worldN * (flipNorm ? 1.0f : -1.0f), roomId, flags);
}
```

### 5.3 RDNA2 指令级黑科技剖析

- **波前一致性零发散材质解码**：因为前序阶段已经按材质进行了 Shader Binning，进入本核的整条 Wave32 保证命中同一着色器变体，因此在读取 Meshlet Header（`0x0afc`）、UV 格式（`0x17ec`）、纹理句柄（`0x19c8`）时全部走 **标量单元（SMEM `s_buffer_load`）**，仅在极少数跨材质叠加层（`0x1e30..0x2780`）才回退到 Bindless Waterfall Loop。
- **硬件 RDNA2 纹理描述符反向自省（Descriptor Introspection）**：`0x25f8..0x2688` 直接对 Bindless 1D 调色板纹理的 8-dword `T#` 描述符原始 bit 做 `v_alignbit_b32 v13, s14, s13, 30`（提取 `T#.WIDTH` 低位与高位拼接 + 1）和 `s_bfe_u32 s8, s15, 0x4000c`（提取 `T#.BASE_LEVEL`），不消耗任何额外 Constant Buffer 即在着色器内实时算出了 1D 调色板贴图的真实宽度与行切片步长！

---

## 6. `sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed_ca043b62_Wrapped`

### 6.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave32`（每组 32 线程，每个 Workgroup 直接消费一个经 Ray Binning 排好序的相干光线桶 `gid.x = s12`）
- **Code Size / Insns**: `0x168..0x65bc` (25,684B) | **5,016 条指令** | **0 bad** | **Const Pool: 4,608B**
- **LDS 占用**: 2,048B（全部分配为 Per-Lane 16-entry 环形短栈：`32 lanes x 16 dwords x 4B = 2,048B`，按 `offset & 0x7fc`、步长 `+0x80` 交错寻址，无 Bank Conflict）

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| Sampler | imm slot 3 / 22 | `s0` | `0x000` | `s0 / s7` | 0 | 4 dw | 内联立即点采样/线性钳位采样器 |
| SRV | table slot 0 | `s4` | `0x008` (`0x020` / 32B) | `t346` | 68B | 4 dw | 模型/实体元信息表（`+24`: 延迟反馈 ID） |
| SRV | table slot 0 | `s4` | `0x090` (`0x240` / 576B) | `t339` | 116B | 4 dw | 材质描述符表（同着色器 5，用于内联 Alpha-Test、材质类别与 R9G9B9E5 色彩解包） |
| SRV | table slot 0 | `s4` | `0x0a0` (`0x280` / 640B) | `t347` | 4B | 4 dw | 水面/特殊反射高度表（`half` 高度值，用于 Probe 唤醒与水面高度回退） |
| SRV | table slot 0 | `s4` | `0x0c8` (`0x320` / 800B) | `t12` | 2044B | 4 dw | Radiance Probe 级联包围盒与网格参数（`+0x58c` 维度、`+0x634/+0x690` 级联变换、`+0x730` 级联数） |
| SRV | table slot 0 | `s4` | `0x0e0` (`0x380` / 896B) | `t13` | 2048B | 4 dw | 远景/水面全局覆盖参数（`+0x370`） |
| SRV | table slot 0 | `s4` | `0x210` (`0x840` / 2112B) | `t212` | 4B | 8 dw | 屏幕空间 Motion Vector 贴图（Mixed SSR 反投影校验用） |
| SRV | table slot 0 | `s4` | `0x260` (`0x980` / 2432B) | `t102` | 4B | 8 dw | 辅助/透明层深度贴图（SSR 回退深度对比） |
| SRV | table slot 0 | `s4` | `0x2f0` (`0xbc0` / 3008B) | `t59` | 4B | 8 dw | 当前帧主场景深度贴图（SSR 4-tap `image_gather4_lz` 深度一致性验证） |
| SRV | table slot 0 | `s4` | `0x3e8` (`0xfa0` / 4000B) | `t101` | 4B | 8 dw | 水面/副深度贴图 |
| CBV | table slot 0 | `s4` | `0x408` (`0x1020` / 4128B) | `b17` | 0 | 4 dw | 镜面反射光追配置 CB（分 Pass 尺寸、抖动偏移、`+0x1ac` 最大遍历步数、`+0x268` AlphaTest 开关位、`+0x2c4` 预算、`+0x2f0` SSR 桶 ID、`+0x2fc` SSR 概率） |
| CBV | table slot 0 | `s4` | `0x420` (`0x1080` / 4224B) | `b12` | 0 | 4 dw | 水面回退高度常数（`+0x930`, `+0xb14`） |
| SRV | table slot 1 | `s5` (`s56`) | `0x010` (`0x040` / 64B) | `t405` | 4B | 4 dw | **Ray Binning 桶头表**（`[26:0] = binStartOffset`, `[31:27] = rayCount ∈ [1..32]`） |
| SRV | table slot 1 | `s5` (`s56`) | `0x018` (`0x060` / 96B) | `t408` | 4B | 4 dw | **Ray Binning 像素坐标列表**（`px = word & 0xffff`, `py = word >> 16`） |
| SRV | table slot 1 | `s5` (`s56`) | `0x020` (`0x080` / 128B) | `t354` | 4B | 4 dw | 主反射 64-bit TLAS 基址描述符 |
| SRV | table slot 1 | `s5` (`s56`) | `0x028` (`0x0a0` / 160B) | `t340` | 64B | 4 dw | 实例元信息表 |
| SRV | table slot 1 | `s5` (`s56`) | `0x030` (`0x0c0` / 192B) | `t16` | 288B | 4 dw | 相机视图射线基向量与屏幕分辨率参数 |
| SRV | table slot 1 | `s5` (`s56`) | `0x038` (`0x0e0` / 224B) | `t356` | 4B | 4 dw | 次级 64-bit 体积/遮挡校验 TLAS 基址描述符（第 3 处 `image_bvh64_intersect_ray`） |
| SRV | table slot 1 | `s5` (`s56`) | `0x040` (`0x100` / 256B) | `t396` | 4B | 8 dw | 上一帧线性深度贴图（用于 SSR Motion Reprojection disocclusion 检测） |
| SRV | table slot 1 | `s5` (`s56`) | `0x048` (`0x120` / 288B) | `t410` | 4B | 8 dw | G-Buffer 法线贴图（SSR 背面朝向校验） |
| SRV | table slot 1 | `s5` (`s56`) | `0x050` (`0x140` / 320B) | `t331` | 4B | 8 dw | 当前像素线性深度输入 |
| UAV | table slot 1 | `s5` (`s56`) | `0x058` (`0x160` / 352B) | `u42` | 4B | 4 dw | **Shader Binning 次级材质桶直方图计数器**（`buffer_atomic_add`） |
| UAV | table slot 1 | `s5` (`s56`) | `0x060` (`0x180` / 384B) | `u10` | 4B | 4 dw | Radiance Cache Probe 按需唤醒标记缓冲（写 `64`） |
| UAV | table slot 1 | `s5` (`s56`) | `0x068` (`0x1a0` / 416B) | `u50` | 8B | 4 dw | 实体按需反馈/流式加载请求表 |
| UAV | table slot 1 | `s5` (`s56`) | `0x070` (`0x1c0` / 448B) | `u43` | 4B | 4 dw | 辅助叠加层/水体命中标记输出缓冲 |
| UAV | table slot 1 | `s5` (`s56`) | `0x078` (`0x1e0` / 480B) | `u40` | 4B | 4 dw | **Shader Binning 主材质桶直方图计数器**（`buffer_atomic_add`） |
| UAV | table slot 1 | `s5` (`s56`) | `0x080` (`0x200` / 512B) | `u41` | 4B | 4 dw | **3-dword V-Buffer 输出缓冲**（与着色器 5 逐比特咬合） |
| UAV | table slot 1 | `s5` (`s56`) | `0x088` (`0x220` / 544B) | `u38` | 4B | 8 dw | 签名 R9G9B9E5 HDR 自发光/顶点色直写反射纹理 |
| UAV | table slot 1 | `s5` (`s56`) | `0x090` (`0x240` / 576B) | `u32` | 4B | 8 dw | 反射命中距离贴图（`R` 通道更新 `hitT`，保留 `GBA`） |
| UAV | table slot 1 | `s5` (`s56`) | `0x098` (`0x260` / 608B) | `u36` | 4B | 8 dw | **每像素 Shader Bucket ID 贴图**（16-bit Bucket ID，`0x8000` 区分主/次桶） |
| UAV | table slot 1 | `s5` (`s56`) | `0x0a0` (`0x280` / 640B) | `u37` | 4B | 8 dw | 当前像素镜面反射输入 G-Buffer 打包法线与标记（`[0x00c8]` 读入） |
| CBV | table slot 1 | `s5` (`s56`) | `0x0a8` (`0x2a0` / 672B) | `b0` | 0 | 4 dw | 相机 ViewProj 矩阵（`+0x160`: `float4x4`）与基准高度（`+0xc8`） |
| CBV | root constants | `s6..s9` | `0x000` | `b500` | 0 | 4 dw | `s6 = reflectionPassMode (0/1/2)`, `s8 = enableSecondaryBucket`, `s9 = enableSSRCheck` |

### 6.2 4,608B 常量池完整解密：两份 64-Orientation OBB BLAS 正交旋转矩阵表

经过逐字节解析与正交性数学验算（最大正交误差 `1.91e-7`，全部 128 个矩阵 `det == +1.000000`，且前 2,304B 与后 2,304B 逐比特完全一致）：

- **总大小**: `4,608 bytes = 1,152 float32 = 2 x 64 x (3x3 float32 matrix)`
- **两处 `s_getpc_b64` 引用站点**:
  - `0x2144`: `PC + 4 + 0x4c10 = 0x6d58` -> 指向常量池后半段 `+0x0900`（`Mat[64..127]`），服务于 `s6 == 2` 追踪分支后的几何法线还原；
  - `0x3800`: `PC + 4 + 0x2c54 = 0x6458` -> 指向常量池前半段 `+0x0000`（`Mat[0..63]`），服务于 `s6 == 0/1` 主追踪分支后的几何法线还原。
- **精确生成公式**（与实测常量池全表误差仅 `9.55e-8`，即 1 ULP FP32 精度）：
  对于 6-bit 旋转索引 `rotIdx = (blasHeaderWord60 >> 24) & 0x3f`（范围 `0..63`），分解为 `ix = rotIdx & 3`, `iy = (rotIdx >> 2) & 3`, `iz = (rotIdx >> 4) & 3`，步长 `22.5° = pi / 8`：
  $$M[\text{rotIdx}] = R_z\!\left(i_z \cdot \frac{\pi}{8}\right) \cdot R_y\!\left(i_y \cdot \frac{\pi}{8}\right) \cdot R_x\!\left(i_x \cdot \frac{\pi}{8}\right)$$
- **工程用途**: RAGE 9 的 BLAS 在构建期会对每个网格寻找最优 OBB 朝向（从 64 个离散欧拉角朝向中择优）并施加 2 的幂次各向异性缩放（3x 8-bit 指数编码在 `blasHeaderWord60[23:0]` 中），以最大化压缩包围盒紧致度与减少光线穿空。当追踪核从 64B 硬件压缩三角形节点直接反算几何面法线时，先按 `2^(254 - exp_c - 127)` 反缩放三顶点再求叉积，随后用 `rotIdx` 查此 64 矩阵表将局部几何法线旋回标准物体空间。

### 6.3 全部 3 处 `image_bvh64_intersect_ray` 站点与完整 HLSL 伪代码

| 站点 PC | 所在阶段 | 输入 VGPRs（12 个） | 输出 VGPRs | 遍历功能 |
|---|---|---|---|---|
| `0x0d84` | `L_0b18..L_1cf4` (`s6 == 2`) | `[v59,v60, v31, v35,v36,v44, v45,v47,v53, v61,v62,v63]` | `v[59:62]` | 次级/简化通道 64-bit 统一 TLAS+BLAS 遍历 + 内联 Alpha-Test（固定阈值 `0.1f`） |
| `0x2544` | `L_22d8..L_33ac` (`s6 == 0/1`) | `[v57,v58, v31, v34,v35,v43, v44,v45,v52, v59,v60,v61]` | `v[57:60]` | 主镜面反射 64-bit 统一 TLAS+BLAS 遍历 + 内联 Alpha-Test（材质自定义 `alphaRef`）+ 透明/水体次命中追踪 |
| `0x4f74` | `L_4d00..L_5484` (近距离 `< 500m`) | `[v55,v56, v12, v36,v38,v45, v33,v37,v40, v57,v58,v59]` | `v[55:58]` | 第二加速结构 (`t356`) 64-bit 遮挡/水面体积校验追踪（同时记录正面与背面最近命中距离 `v12, v13`） |

```hlsl
// [0x0000..0x6440] 镜面反射 V-Buffer + Ray Binning + Mixed SSR + Shader Binning 核心伪代码
[numthreads(32, 1, 1)]
void CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed(uint3 gtid : SV_GroupThreadID, uint3 gid : SV_GroupID)
{
    // =========================================================================
    // [0x001c..0x00a4] 阶段 1：消费 Ray Binning 队列（每组 <= 32 条高度相干光线）
    // =========================================================================
    uint binHeader = WaveReadLaneFirst(g_RayBinHeaders[gid.x]);       // [0x0034..0x0040] t405
    uint rayCount  = binHeader >> 27;                                 // 5-bit 计数
    uint binStart  = binHeader & 0x07ffffffu;                         // 27-bit 偏移
    uint2 px = uint2(0, 0);
    uint primaryBucketId = 0xffffu, secondaryBucketId = 0xffffu;      // v14, v15

    if (gtid.x < rayCount)
    {
        uint packedPx = g_RayBinPixelCoords[binStart + gtid.x];       // [0x0074] t408
        px = uint2(packedPx & 0xffffu, packedPx >> 16);

        // =====================================================================
        // [0x00a8..0x066c] 阶段 2：读取 G-Buffer 法线/深度，生成镜面反射射线与安全校验
        // =====================================================================
        uint gbufPacked = g_ReflInputNormFlags[px];                   // [0x00c8] u37
        // 若渲染分辨率 != G-Buffer 分辨率，用 PCG/LCG 哈希 (0x19660d, 0x3c6ef35f) 选 2x2 抖动子像素 [0x0154..0x0240]
        uint2 fullPx = ComputeJitteredGBufferCoord(px, g_PassMode, g_ReflCB);

        // 若 gbufPacked != -1 且满足镜面追踪标志位 [0x0258..0x0294]
        if (gbufPacked != 0xffffffffu && ((gbufPacked >> 29) & 1u) == 0u && ((gbufPacked >> 31) & 1u) != 0u)
        {
            float linZ = g_LinearDepthTex[px];                        // [0x031c] t331
            float3 N = DecodeOct12x12(gbufPacked & 0xfffu, (gbufPacked >> 12) & 0xfffu); // [0x02a8..0x0464]
            float3 viewRay = ReconstructViewRay(fullPx, g_CamBasis);  // [0x03a4..0x0414]
            float3 V = -normalize(viewRay);
            float3 R = reflect(-V, N);                                // [0x0494..0x04bc] (v0, v7, v9)
            float3 worldPos = viewRay * linZ;
            float3 rayOrig  = worldPos - worldPos * 0.0005f;          // [0x04f8..0x0510] 相对原点防自相交偏移

            // [0x0534..0x05a0] 计算按深度缩放的最大 Alpha-Test 次数预算 v22 与开关 v41
            uint alphaBudget = ComputeDepthScaledAlphaBudget(linZ, g_PassMode, g_ReflCB);
            bool enableAlphaTest = (alphaBudget > 0u) && ((gbufPacked >> 27) & 1u) != 0u && IsAlphaTestEnabledForPass(g_PassMode);
            uint rayMask = (g_PassMode == 2u) ? 0xc5u : 0xd5u;        // [0x0378, 0x0418]

            // [0x0608..0x07d0 / 0x08bc..0x0a1c] 严格 NaN (class 3) & Inf (class 0x204) 过滤，防止非法射线死循环
            if (IsFiniteVec3(rayOrig) && IsFiniteVec3(R))
            {
                // =============================================================
                // [0x07d4..0x1cf4 (s6==2) / 0x0a20..0x33ac (s6==0/1)]
                // 阶段 3：64-bit 统一单循环 TLAS+BLAS 遍历 + 16-entry LDS 环形短栈 + 内联 Alpha-Test
                // =============================================================
                uint64_t tlasBase = g_MainTLASAddr & 0x000000ffffffff00ULL;
                uint tlasBaseShr8 = uint(tlasBase >> 8);
                uint curBvhBaseShr8 = tlasBaseShr8;                   // v55/v53 (Per-Lane 独立基址！)
                int  curNode = *(int*)(tlasBase + 48);                // v58/v56
                int  lastNode = curNode;                              // v54/v46
                // LDS 短栈指针 v29/v27: 低 11 位 (mask 0x7fc) 为 16-entry 环形槽 (stride 128B)，高 12 位 [31:20] 存 blasStackDepth
                uint stackState = WaveGetLaneIndex() * 4u;
                LDS_Write(stackState, -1);                            // [0x08a8 / 0x0af8] 压入栈底哨兵
                uint3 vgprCache = uint3(0xffffffff, 0xffffffff, 0xffffffff);
                float hitT = 10000.0f;                                // v31 (最大反射距离 10km)
                uint  curInstNode = 0u, hitInstNode = 0u, hitTriNode = 0u;
                float2 hitBary = 0.0f;
                uint  hitFrontFlag = 0u;

                for (uint iter = 0u; iter < g_ReflCB.maxTraversalIters; ++iter)
                {
                    // [0x0b24..0x0cd0 / 0x22e4..0x2490] 若 curNode <= 0，弹栈 / BLAS->TLAS 退出 / Stackless Restart
                    if (curNode < 1)
                    {
                        uint popSlot = stackState & 0x7fc;
                        int popped = LDS_AtomicExchange(popSlot, -1); // [0x0b40 / 0x2300] ds_wrxchg_rtn_b32
                        uint curDepth = (stackState >> 7) & 0xfffu;
                        if (popped > 0)
                        {
                            uint blasDepth = stackState >> 20;
                            stackState -= 128u;
                            if (curDepth == blasDepth)                // 弹回到 BLAS 入口深度 -> 恢复世界空间 TLAS 射线！
                            {
                                stackState &= 0x7ffffu;
                                curBvhBaseShr8 = tlasBaseShr8;
                                curOrig = rayOrig; curDir = R; curInstNode = 0u;
                            }
                            if ((popped & 4) != 0) lastNode = popped;
                            curNode = popped;
                        }
                        else if (curDepth != 0u)
                        {
                            // 短栈回绕溢出：查当前 BVH 父指针表上溯；若退穿 BLAS 根则读 TLAS 实例父节点 (+0x74) 恢复 TLAS！
                            curNode = StacklessRestartParentOrExitBlas(curBvhBaseShr8, tlasBase, curInstNode, lastNode, stackState);
                        }
                        else break;                                   // 整棵树遍历结束
                    }

                    // [0x0d40..0x0d84 / 0x2500..0x2544] 硬件 64-bit BVH 求交！
                    // 64-bit 节点指针 = (uint64(curBvhBaseShr8) << 5) + curNode；S# s0=0, s1=0x80000000, s2=-1, s3=0x890003ff
                    uint64_t nodePtr64 = (uint64_t(curBvhBaseShr8) << 5) + uint64_t(curNode);
                    uint4 bvhOut = RDNA2_Bvh64IntersectRay(nodePtr64, hitT, curOrig, curDir, rcp(curDir));

                    // [0x0e04..0x0eb0 / 0x25c4..0x2670] 将上一轮 VGPR 3-slot 兄弟写入 LDS 环形短栈 (mask 0x7fc)
                    PushVgprCacheToRingLDS16(vgprCache, stackState);

                    uint nodeType = curNode & 7u;
                    if ((curNode & 6u) == 6u && nodeType != 7u)       // [0x0eb8..0x107c / 0x2678..0x283c] Instance 节点 (type == 6)
                    {
                        uint4 instHdr = LoadInstHeader(tlasBase, curNode);
                        if ((instHdr.x & (rayMask << 24)) != 0u)
                        {
                            // 记录 blasStackDepth 到 stackState[31:20]，将射线变换到 BLAS 局部空间，切换 curBvhBaseShr8 = instHdr.w
                            EnterBlasInstance64(tlasBase, curNode, instHdr, rayOrig, R, curOrig, curDir, curBvhBaseShr8, curNode, stackState);
                        }
                        else curNode = -1;
                    }
                    else if (nodeType < 4u)                           // [0x1088..0x1bbc / 0x2848..0x3274] Triangle 叶子节点
                    {
                        // [0x10b0 / 0x2870] SDWA sext(WORD_1) 符号位背面剔除 + 浮点 t 判定
                        if (PassSDWACullAndRange(bvhOut, curInstFlags, hitT))
                        {
                            bool acceptHit = true;
                            if (!isOpaqueTriangle)
                            {
                                // [0x1144..0x1b80 / 0x2904..0x3238] 按材质 flags 分流：
                                //   0x1000 / 0x800 / 0x3c000 / 0x20000 / 0x200 分别处理水面/玻璃/贴花/折射记录
                                //   对 Alpha-Test 材质且 alphaTestedCount < alphaBudget：
                                //     现场解压 Meshlet 压缩 IB -> 读 3 顶点 UV (FP32 或 16x16 SNORM) -> 重心插值
                                //     -> 通过 T# 描述符自省 (v_alignbit_b32 + s_bfe_u32) 算纹理最小边长 -> Ray-Cone MIP LOD
                                //     -> Bindless Waterfall image_sample_l (dmask:0x8 只采 Alpha) 与阈值 (0.1f 或 mat.alphaRef) 对比！
                                acceptHit = InlineAlphaTestAndSpecialFilter(...);
                            }
                            if (acceptHit)
                            {
                                hitT = t; hitBary = float2(u, v); hitInstNode = curInstNode; hitTriNode = curNode; hitFrontFlag = frontFlag;
                            }
                        }
                        curNode = hasSecondTriInCompressedLeaf ? (curNode | 1) : -1;
                        vgprCache = uint3(0xffffffff, 0xffffffff, 0xffffffff);
                    }
                    else if ((curNode & 14u) == 4u)                   // [0x1bd8..0x1cd8 / 0x3290..0x3390] Box 内部节点
                    {
                        UpdateBoxChildrenAndRestartFilter(bvhOut, curNode, lastNode, vgprCache);
                    }
                }

                // =============================================================
                // [0x1d7c..0x22cc (s6==2) / 0x3438..0x3a20 (s6==0/1)]
                // 阶段 4：64B 压缩三角形节点顶点解包 + 4,608B 64-OBB 旋转矩阵表几何法线还原！
                // =============================================================
                if (hasValidHit)
                {
                    uint64_t blasBase = uint64_t(LoadBlasBaseShr8(tlasBase, hitInstNode)) << 8;
                    uint blasQuantRotWord = *(uint*)(blasBase + 60);  // [0x1f1c / 0x35d8]
                    uint64_t triNodeAddr  = blasBase + (uint64_t(hitTriNode >> 3) << 6);
                    uint triPackMeta = *(uint*)(triNodeAddr + 60);    // 4-byte 共享顶点轮换描述符
                    // [0x1f30..0x1fb4] 魔数 0x43312210 / 0x422 / 0x10218 解出 5 顶点池中的 3 个顶点槽位 (0..4)
                    uint3 vSlots = DecodeRDNA2CompressedTriSlots(hitTriNode & 7u, (triPackMeta >> ((hitTriNode & 7u) * 8u)) & 0xffu);
                    float3 p0 = *(float3*)(triNodeAddr + vSlots.x * 12u);
                    float3 p1 = *(float3*)(triNodeAddr + vSlots.y * 12u);
                    float3 p2 = *(float3*)(triNodeAddr + vSlots.z * 12u);
                    // [0x2010..0x2084] 若存在 24-bit 指数缩放 (blasQuantRotWord > 0xffffff)，还原各向异性 2^k 缩放
                    if (blasQuantRotWord > 0xffffffu)
                    {
                        uint3 invExp = (0xfefefe - (blasQuantRotWord & 0xffffffu));
                        float3 scale = float3(asfloat((invExp << 23) & 0x7f800000u),
                                              asfloat((invExp << 15) & 0x7f800000u),
                                              asfloat((invExp << 7)  & 0x7f800000u));
                        p0 *= scale; p1 *= scale; p2 *= scale;
                    }
                    float3 geoN = normalize(cross(normalize(p1 - p0), normalize(p2 - p0)));
                    // [0x212c..0x21d4 / 0x37e8..0x3894] 6-bit rotIdx 查 4,608B 常量池 64x3x3 正交旋转矩阵！
                    uint rotIdx = (blasQuantRotWord >> 24) & 0x3fu;
                    if (rotIdx != 0u) geoN = mul(kObbRotationTable64[rotIdx], geoN);
                    // 乘实例 ObjectToWorld 3x3 并按正面/背面翻转
                    worldGeoN = mul(instObjToWorld3x3, geoN) * ((hitFrontFlag == 0xfeu) ? 1.0f : -1.0f);
                }
            }
        }

        // =====================================================================
        // [0x3a20..0x3f2c & 0x4720..0x4c24] 阶段 5：Cascaded Radiance Probe Grid 按需唤醒
        // =====================================================================
        // 若命中水面或命中有效表面，查找所在世界空间 Probe Cascade 层，扫描 2x2x2=8 个邻近探针，
        // 挑选夹角余弦最大的一个，向 u10 写入 64 标记下一帧激活更新。
        ActivateBestRadianceProbeIn2x2x2(hitPos, R, g_ProbeCascades, g_ProbeActiveUAV);

        // =====================================================================
        // [0x3f84..0x4590] 阶段 6：Mixed SSR（屏幕空间反射混合回退校验）
        // =====================================================================
        bool useScreenSpaceFallback = false;                          // v22
        if (hasValidHit && g_EnableSSRCheck)
        {
            float4 clipPos = mul(g_ViewProj, float4(hitPos, 1.0f));
            float2 ssrUV   = clipPos.xy / clipPos.w * float2(0.5f, -0.5f) + 0.5f;
            // 1) 屏幕边界 + 24-bit 哈希随机概率门控
            // 2) image_gather4_lz 采当前场景深度 (t59)，验证 |hitClipZ - min4(sceneZ)| < 0.1 * sceneZ
            // 3) image_load 采屏幕法线 (t410) 解 12+12 Oct，验证 dot(N_screen, -R) > 0
            // 4) Motion Vector (t212) 反投影上一帧深度 (t396) 4-tap gather，验证相对深度差 < 0.125 (无 disocclusion)
            // 5) 验证 dot(worldGeoN, V) >= 0.1
            useScreenSpaceFallback = ValidateMixedSSRFallback(hitPos, ssrUV, clipPos.w, R, V, worldGeoN);
        }

        // =====================================================================
        // [0x4c28..0x5524] 阶段 7：次级 64-bit 体积/遮挡 BVH 校验 (第 3 个 image_bvh64_intersect_ray)
        // =====================================================================
        // 当走 RT 路径且主深度 < 500m 时，向辅助加速结构 t356 发射一条 64-bit 光线，
        // 追踪正面/背面最近距离 (frontT, backT) 并与 hitT 做容差区间比较，设置 V-Buffer 特殊遮蔽标志 bit28。
        uint secondaryOcclFlag = (useScreenSpaceFallback == false && linZ < 500.0f)
            ? TraceSecondaryOcclusionBVH64(g_SecondaryTLASAddr, rayOrig, R, hitT) : 0u;

        // =====================================================================
        // [0x5528..0x5d4c] 阶段 8：R9G9B9E5 Signed HDR 自发光/顶点色快速直写 (u38)
        // =====================================================================
        // 当 g_PassMode == 0 且满足材质 flags (0x130 == 0)，解压材质默认色或 Meshlet/线性 IB 的 3 顶点
        // Signed R9G9B9E5 (每通道 1b sign + 8b mantissa，高 5b 共享指数 2^(exp-24))，重心插值并重打包写 u38。

        // =====================================================================
        // [0x5d54..0x60ec] 阶段 9：写出命中距离贴图 (u32) 与 3-dword V-Buffer (u41)
        // =====================================================================
        g_HitDistTex[px].r = hitT;                                    // [0x5d64..0x5d70] 保留 GBA
        if (!useScreenSpaceFallback)                                  // [0x5ddc..0x5efc]
        {
            // 与着色器 5 (CS_RaytracingResolve) 逐比特一致的 3-dword V-Buffer 布局：
            //   w0 = f32tof16(hitT)[14:0] | (flag<<15) | (uint(baryV*2047)<<16) | (waterId<<27)
            //   w1 = (geomOff & 0x3ff) | ((extra & 0x7f)<<10) | (instId<<17)
            //   w2 = uint(baryU*2047) | ((primId & 0x1ffff)<<11) | (secOccl<<28) | (isDyn<<29) | (front<<30) | (isHit<<31)
            g_VBufferOut[pixLinear * 3 + 0] = w0;
            g_VBufferOut[pixLinear * 3 + 1] = w1;
            g_VBufferOut[pixLinear * 3 + 2] = w2;
            g_OverlayHitOut[pixLinear]      = overlayHitWord;         // u43
        }
        else                                                          // [0x5f04..0x60e8] Mixed SSR 快速回退槽
        {
            g_VBufferOut[pixLinear * 3 + 0] = asuint(ssrDepthOrHeight);
            g_VBufferOut[pixLinear * 3 + 1] = 0u;
            primaryBucketId = g_ReflCB.ssrResolveBucketId;            // [0x60a4] 路由到专属 SSR Resolve 桶
        }

        // [0x60f0..0x6170] 写出每像素 16-bit Shader Bucket ID (u36，次级桶置 0x8000)
        StorePixelShaderBucketId(g_BucketIdTex, px, primaryBucketId, secondaryBucketId);
    }

    // =========================================================================
    // [0x6178..0x6440] 阶段 10：Wave32 DPP8 + Permlanex16 Shader Binning 归约与单次原子计数！
    // =========================================================================
    // 轮次 1 (L_6198..L_62dc)：聚合 secondaryBucketId (v15) -> u42
    // 轮次 2 (L_62f8..L_643c)：聚合 primaryBucketId   (v14) -> u40
    WaveCoalescedShaderBinHistogramAdd(secondaryBucketId, g_SecondaryBinCounters);
    WaveCoalescedShaderBinHistogramAdd(primaryBucketId,   g_PrimaryBinCounters);
}
```

### 6.4 RDNA2 指令级黑科技剖析

- **64B 硬件压缩四三角形叶子无分支拓扑解码**（`0x1f30..0x1fb4`）：
  用 3 个硬编码位表常量完成 RDNA2 64B `TRIANGLE_NODE`（5 顶点共享 4 三角形）的顶点解码：
  - `0x43312210` & `0x422` 解出基础三顶点索引：
    - `tri 0 -> (0, 1, 2)`、`tri 1 -> (1, 3, 2)`、`tri 2 -> (2, 3, 4)`、`tri 3 -> (2, 4, 0)`；
  - 魔数 `0x10218` 根据节点 `+60` 字节中的旋转码将 3 个顶点旋转至与硬件 `(u, v)` 重心坐标严格对齐的顺序。
- **Signed R9G9B9E5 HDR 编解码**（`0x5594..0x5d34`）：
  区别于标准无符号 `DXGI_FORMAT_R9G9B9E5_SHAREDEXP`，RAGE 9 将每个 9-bit 尾数的最低位（bit 0 / bit 9 / bit 18）用作独立符号位（`v_cndmask 1.0, -1.0`），高 8 位（`& 0x1fe`）为尾数，高 5 位（`>> 27`）为共享指数 `2^(exp - 24)`；编码时（`0x5cdc..0x5d2c`）用 `max3(1.525879e-5, |r|, |g|, |b|) + 0x07804000` 直接在 IEEE-754 位域上提取共享对齐指数并执行浮点加法自动完成尾数右移舍入，仅用 25 条 VALU 完成整套有符号 HDR 压缩！
- **5 步纯寄存器 Wave32 归约合并原子加**（`0x61ec..0x62b4` 与 `0x634c..0x6414`）：
  `dpp8:[1,0,3,2,5,4,7,6]` -> `dpp8:[2,2,0,0,6,6,4,4]` -> `dpp8:[4,4,4,4,0,0,0,0]` -> `row_mirror` -> `v_permlanex16_b32`，再用 `s_ff1_i32_b32` 只让每个唯一材质桶的最低 Lane 发射 `buffer_atomic_add`，零 LDS 占用、零 Barrier！

---

## 7. `rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver8RPP_0c84ea88_Wrapped`

### 7.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave32`（`8x4 = 32` 线程组，启用 `s_wqm_b32` Whole Quad Mode；每个线程负责一个 **2x4 像素子块 = 8 像素**，整个 Wave32 覆盖 **16x16 屏幕像素**，对应 **2x2 个 8x8 Tile**，故名 `OneOver8RPP`）
- **Code Size / Insns**: `0x168..0x132dc` (78,196B) | **14,341 条指令** | **0 bad** | **Const Pool: 64B**
- **LDS 占用**: 2,048B（`0..1023B` 为 Wave-Coherent TLAS Packet 共享栈；`1024..2047B` 为 Per-Lane 8-entry BLAS 环形短栈，共 48 条 `ds_*` 指令分属 6 组 TLAS+BLAS 遍历）
- **为何膨胀至 14,341 条指令（精确剖析）**:
  1. **天空替代路径完整代码复制（x2 膨胀）**：入口 `0x01bc` 检查本帧 1/8 RPP 选中像素的深度是否为 `0.0`（天空）。上半场 (`0x01c4..0x9a5c`, ~7,400 行) 在 2x2 Quad 内搜寻最前景非天空替代像素 `(v30, v31)` 并执行全流程；下半场 (`0x9a68..0x1315c`, ~7,300 行) 对非天空主像素 `(v1, v6)` 执行完全等价的全流程。编译器将主逻辑完整内联复制了两份。
  2. **三段式 32-bit BVH 串联追踪（每半场 6 次 `image_bvh_intersect_ray`，共 12 次）**：每条路径串行展开 **Pass 1 主 TLAS** -> **Pass 2 近距离薄片背面穿透重发射** -> **Pass 3 远景/副 TLAS**，每次均完整内联 Wave-Coherent TLAS Packet + Per-Lane BLAS 短栈 + 世界空间投影 Alpha-Test 循环。
  3. **8 像素全展开时域重投影（每半场 8 份，共 16 份展开块）**：每像素均完整展开 4-tap 历史阴影 `image_gather4_lz` + 4-tap 历史深度 `image_gather4_lz` + 4 点世界空间切平面垂直距离检验 + 2x2 Quad-DPP 空间 Fallback（单半场占 `0x5950..0x9968` 约 16KB 机器码）。

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| Sampler | imm slots 3,18,19,21 | `s0` | `0x000` | `s0,s4,s1,s7` | 0 | 4 dw | 内联构造点采样 / 线性钳位 / Gather 采样器 |
| SRV | table slot 0 | `s4` | `0x008` (`0x020` / 32B) | `t347` | 68B | 4 dw | 实例 Alpha-Test 扩展表（`+48`: Bindless 树叶 Alpha 纹理句柄, `+60`: 高 16b 投影矩阵基址） |
| SRV | table slot 0 | `s4` | `0x018` (`0x060` / 96B) | `t64` | 32B | 4 dw | 实体/角色皮肤 SSS 跳过表（`+24` bit20） |
| SRV | table slot 0 | `s4` | `0x028` (`0x0a0` / 160B) | `t213` | 4B | 4 dw | 每像素皮肤/毛发掩码位图（按 `linearPx >> 5` 索引） |
| SRV | table slot 0 | `s4` | `0x040` (`0x100` / 256B) | `t340` | 116B | 4 dw | 材质描述符表（`+0` flags/type, `+4` bit5 AlphaTest, `+8` shaderHash, `+84` alphaRef, `+88` R9G9B9E5 透射色） |
| SRV | table slot 0 | `s4` | `0x048` (`0x120` / 288B) | `t12` | 2044B | 4 dw | 云影衰减参数（`+0x244`: `cloudMin, cloudBias`） |
| SRV | table slot 0 | `s4` | `0x050` (`0x140` / 320B) | `t13` | 2048B | 4 dw | 全局渲染参数（`+0x134` 偏置系数、`+0x5dc..0x5fc` SSS/3x3 抖动种子、`+0x710` shaderHash） |
| SRV | table slot 0 | `s4` | `0x078` (`0x1e0` / 480B) | `t214` | 32B | 4 dw | 角色/微表面局部切线基表（`+0..12`, `+12..24`，11-bit ID 索引） |
| SRV | table slot 0 | `s4` | `0x090` (`0x240` / 576B) | `t37` | 4B | 4 dw | **128x128x8 3D Blue Noise 缓冲**（`idx = (x&127) \| ((y&127)<<7) \| ((frame&7)<<14)`，3x u8） |
| SRV | table slot 0 | `s4` | `0x098` (`0x260` / 608B) | `t7` | 48B | 4 dw | 角色实例属性表（`+12` 高 16b 查 `t64`） |
| SRV | table slot 0 | `s4` | `0x0a0` (`0x280` / 640B) | `t93` | 48B | 4 dw | 次表面散射（SSS）阴影法线退缩曲线表（`+36/+40/+44`: 指数插值参数） |
| SRV | table slot 0 | `s4` | `0x0a8` (`0x2a0` / 672B) | `t351` | 32B | 4 dw | **世界空间 2x4 UV 投影矩阵表**（32B/项，内联树叶 Alpha-Test 直接将 `hitPos` 投影为 `(u,v)`！） |
| SRV | table slot 0 | `s4` | `0x0b0..0x1d8` | `t217,t209,t204,t206,t211,t33,t60,t207,t205,t208,t49` | 4B | 8 dw | 全套 G-Buffer（法线 `t205`、材质 ID `t204`、深度/模板 `t209/t60`、微细节/植被/SSS `t206/t207/t208/t211`、体积云阴影图 `t33`、湿润/云遮蔽 `t49`、细节法线噪声 `t217`） |
| CBV | table slot 0 | `s4` | `0x210 / 0x230` | `b5 / b33` | 0 | 4 dw | 植被风场/微法线 CB (`b5`) 与时域阴影配置 CB (`b33`: `+0x00` 上帧逆投影、`+0xb0..0xdc` 太阳角半径/帧索引/半影缩放) |
| SRV | table slot 1 | `s5` (`s80`) | `0x000` (`0x000` / 0B) | `t10` | 340B | 4 dw | 太阳光阴影核心参数（`+0x110`: 太阳方向向量） |
| SRV | table slot 1 | `s5` (`s80`) | `0x008` (`0x020` / 32B) | `t356` | 4B | 4 dw | **副 TLAS 基址描述符**（Pass 3 使用，远景/动态代理） |
| SRV | table slot 1 | `s5` (`s80`) | `0x010` (`0x040` / 64B) | `t355` | 4B | 4 dw | **主 TLAS 基址描述符**（Pass 1 & Pass 2 使用） |
| SRV | table slot 1 | `s5` (`s80`) | `0x018` (`0x060` / 96B) | `t16` | 288B | 4 dw | 当前帧相机参数（深度线性化系数、视图基向量、屏幕尺寸与倒数） |
| SRV | table slot 1 | `s5` (`s80`) | `0x028..0x040` | `t366,t364,t365,t363` | 4B | 8 dw | 时域历史输入：上帧 12-bit 阴影 `t366`、当前深度 `t364`、上帧深度 `t365`、Motion Vector `t363` |
| UAV | table slot 1 | `s5` (`s80`) | `0x048` (`0x120` / 288B) | `u46` | 4B | 8 dw | **8x8 Tile 归一化半影图输出**（`penumbra / 48.0f`，供着色器 4 `CS_DenoiseSpatialSeparableX` 消费！） |
| UAV | table slot 1 | `s5` (`s80`) | `0x050` (`0x140` / 320B) | `u45` | 4B | 8 dw | **8x8 Tile 状态标志图**（读上帧+写本帧：bit7 全黑、bit5 全亮、bit4 复杂边缘、bit1 有命中） |
| UAV | table slot 1 | `s5` (`s80`) | `0x058` (`0x160` / 352B) | `u44` | 4B | 8 dw | **全分辨率 12-bit 打包阴影输出**（8 像素全写，`[7:0]=sqrt(vis)*255`, `[11:8]=count`，供着色器 4 消费！） |
| CBV | table slot 1 | `s5` (`s80`) | `0x068 / 0x078` | `b18 / b17` | 0 | 4 dw | 太阳光影投影矩阵 (`b18`: `+0x210` 云影投影矩阵) 与太阳正交基 (`b17`: `+0xd0` 太阳盘 Tangent/Bitangent) |
| Heap | resource_heap | `s6..s7` | `0x000` | Bindless | 32B/slot | 4/8 dw | Bindless 树叶 Alpha 贴图与 R9G9B9E5 透射顶点色缓冲堆 |

### 7.2 64B 常量池与 12 处 `image_bvh_intersect_ray` 站点全景地图

**64B 内嵌常量池精确解码**（位于 `0x0078 + 4 + 0x130fc = 0x13178`）：
```c
// 2x4 像素子块内 8 个子像素的 1/8 RPP 低差异轮询顺序：
static const uint2 kOneOver8Pattern[8] = {
    {0, 0}, {0, 2}, {1, 1}, {1, 3},   // 半周期 0..3: 稀疏棋盘格覆盖
    {0, 1}, {0, 3}, {1, 0}, {1, 2}    // 半周期 4..7: 互补像素填满 2x4 块
};
```

**全部 12 处 `image_bvh_intersect_ray`（32-bit，11 VGPR）分布表**：

| 序号 | PC | 所属分支 | 追踪轮次 | 层级 | 使用 TLAS | 核心特征 |
|---:|---|---|---|---|---|---|
| 1 | `0x1de8` | 上半场（2x2 非天空替补） | Pass 1 主追踪 | TLAS | `t355` | Wave-Coherent TLAS Packet + `ds_write2_b32` 共享栈 |
| 2 | `0x24f8` | 上半场 | Pass 1 主追踪 | BLAS | `t355` | Per-Lane 8-entry 环形短栈 + `0x29fc` `image_sample_lz d16` 树叶 Alpha-Test |
| 3 | `0x2e88` | 上半场 | Pass 2 薄片背面穿透 | TLAS | `t355` | 仅当 `hitT < 0.4m && isBackface && matBit13` 触发，原点前推 `hitT + 0.001m` |
| 4 | `0x35c4` | 上半场 | Pass 2 薄片背面穿透 | BLAS | `t355` | 同 Pass 1 BLAS + `0x3a8c` `d16` 树叶 Alpha-Test |
| 5 | `0x3e08` | 上半场 | Pass 3 副 TLAS 补漏 | TLAS | `t356` | 仅当 Pass 1/2 未命中（`v51 == 0`）时触发，附加 rayFlags `\| 0x204` |
| 6 | `0x455c` | 上半场 | Pass 3 副 TLAS 补漏 | BLAS | `t356` | 同 Pass 1 BLAS + `0x4a7c` `d16` 树叶 Alpha-Test |
| 7 | `0xb568` | 下半场（主像素非天空） | Pass 1 主追踪 | TLAS | `t355` | 与 #1 逻辑完全镜像，输入为主像素 `(v1, v6)` |
| 8 | `0xbc80` | 下半场 | Pass 1 主追踪 | BLAS | `t355` | 与 #2 逻辑完全镜像 |
| 9 | `0xc618` | 下半场 | Pass 2 薄片背面穿透 | TLAS | `t355` | 与 #3 逻辑完全镜像 |
| 10 | `0xcd54` | 下半场 | Pass 2 薄片背面穿透 | BLAS | `t355` | 与 #4 逻辑完全镜像 |
| 11 | `0xd598` | 下半场 | Pass 3 副 TLAS 补漏 | TLAS | `t356` | 与 #5 逻辑完全镜像 |
| 12 | `0xdcfc` | 下半场 | Pass 3 副 TLAS 补漏 | BLAS | `t356` | 与 #6 逻辑完全镜像 |

### 7.3 完整 HLSL 伪代码（精确 PC 溯源）

```hlsl
// [0x0000..0x1315c] 太阳光追阴影超级核（1/8 RPP + Blue Noise + 3-Pass 32-bit BVH + 内联 Alpha-Test + 8px 时域重投影）
[numthreads(8, 4, 1)]
void CS_RTShadowTrace32TemporalHQ_OneOver8RPP(uint3 gtid : SV_GroupThreadID, uint3 gid : SV_GroupID)
{
    // =========================================================================
    // [0x0024..0x029c] 阶段 1：2x4 子块坐标映射、Tile 状态读取、1/8 RPP 选点与天空替代
    // =========================================================================
    uint2 subBlock = uint2(gid.x * 8u + gtid.x, gid.y * 4u + gtid.y); // 每线程负责 2x4 像素块
    uint2 tileCoord = uint2(subBlock.x >> 2, subBlock.y >> 1);        // 8x8 像素 Tile 坐标 (v4, v5)
    uint  prevTileFlags = g_TileFlagsTex[tileCoord];                  // [0x0070] u45

    // 若上帧 Tile 存在命中 (bit 1 == 1) 则冻结帧偏移为 0 稳定阴影边缘；否则加 g_FrameIdx 轮转 8 个子像素
    uint frameShift = ((prevTileFlags & 2u) == 0u) ? g_ShadowCB.frameIdx : 0u; // [0x009c..0x00a8]
    uint patIdx     = (gtid.y * 8u + gtid.x + frameShift) & 7u;       // [0x00b0..0x00b8]
    uint2 blockOrigin = uint2(subBlock.x << 1, subBlock.y << 2);      // 2x4 左上角全分辨率像素坐标
    uint2 primaryPx   = blockOrigin + kOneOver8Pattern[patIdx];       // [0x00d0..0x00e0] 查 64B 常量池
    if (any(primaryPx >= g_ScreenSize)) return;                       // [0x00f4..0x012c]

    float rawDepth = g_DepthTex[primaryPx];                           // [0x0154] t364
    // 若 primaryPx 为天空 (rawDepth == 0.0)，走上半场 [0x01c4..0x9a5c]：在所在 2x2 Quad 中选最大深度 (最近前景)
    // 的非天空像素作为 tracePx；若 2x2 全是天空则直接将 u45[tileCoord] 写 0 返回 [0x028c]。
    // 否则走下半场 [0x9a68..0x1315c]：直接以 tracePx = primaryPx 执行完全相同管线。
    uint2 tracePx = (rawDepth == 0.0f) ? FindClosestNonSkyIn2x2(primaryPx) : primaryPx;
    if (tracePx.x == 0xffffffffu) { g_TileFlagsTex[tileCoord] = 0u; return; }

    // 预展开剩余 7 个子像素坐标 otherPx[0..6] = blockOrigin + kOneOver8Pattern[(patIdx + 1..7) & 7] [0x02b0..0x048c]
    uint2 otherPx[7];
    [unroll] for (int k = 0; k < 7; ++k) otherPx[k] = blockOrigin + kOneOver8Pattern[(patIdx + k + 1u) & 7u];

    // =========================================================================
    // [0x04a0..0x0dd0] 阶段 2：运动失稳检测 + 云影 Beer-Lambert 透射 + 128x128x8 Blue Noise 太阳圆盘抖动
    // =========================================================================
    // 1) [0x04a0..0x0678] 对动态物体 (stencil bit) 用 Motion Vector 反投影判断全 Wave 运动失稳人数 (>16 置 v32=1)
    uint waveHighMotion = CheckWaveMotionInstability(tracePx);

    // 2) [0x0860..0x09ec] 采样体积云阴影图 (t33, image_sample_l)，计算 Beer-Lambert 透射率 exp(-tau)
    //    并按云层遮蔽线性插值太阳角半径 sunRadius (多云时软化太阳半影)
    float3 cloudSample = SampleCloudShadowMap(worldPos, g_CloudProjMtx, t33); // [0x092c]
    float  cloudTrans  = saturate(exp2(-1.442695f * clamp(cloudSample.y * cloudZ - cloudSample.x, 0.0f, cloudSample.z)) + cloudBias);
    float  sunRadius   = lerp(g_ShadowCB.sunRadiusMin, g_ShadowCB.sunRadiusMax, cloudTrans);

    // 3) [0x09f0..0x0b78] 采样 128x128x8 3D Blue Noise 缓冲 (t37)，Shirley-Chiu 同心圆盘映射生成抖动太阳射线方向
    uint bnIdx = (tracePx.x & 0x7fu) | ((tracePx.y & 0x7fu) << 7) | ((frameShift & 7u) << 14);
    uint bnRaw = g_BlueNoise3D[bnIdx];                                // [0x0a34]
    float2 uDisk = float2(((bnRaw & 0xffu) + 0.5f) / 128.0f - 1.0f,
                          (((bnRaw >> 8) & 0xffu) + 0.5f) / 128.0f - 1.0f);
    float2 diskPt = ShirleyChiuConcentricDisk(uDisk) * sqrt(1.0f - sunRadius * sunRadius); // [0x0a78..0x0b30]
    float3 sunRayDir = normalize(-g_SunDir * sqrt(1.0f - dot(diskPt, diskPt))
                                 + g_SunTangent * diskPt.x + g_SunBitangent * diskPt.y); // [0x0b50..0x0ba4]

    // =========================================================================
    // [0x0bb0..0x1c54] 阶段 3：28 类 G-Buffer 材质路由、屏幕深度导数几何法线、SSS 偏置与 3x3 抖动距离掩码
    // =========================================================================
    // 1) [0x0bb8..0x0dd0] 28 分支 switch-case (gbufMatType 0..29) 解码材质属性位掩码 v44 (皮肤/毛发/植被/车漆等)
    // 2) [0x0e10..0x10d0] 读相邻像素深度 (tracePx ± 1) 重建世界坐标并做叉积得屏幕空间几何法线 N_geo，防法线贴图自阴影
    // 3) [0x1390..0x18dc] 对皮肤/毛发/植被 (v44 & 0x2400) 读局部切线基 t214 + 噪声图 t217 混合法线并查 SSS 偏置曲线 t93
    // 4) [0x1924..0x1968] 若全 Wave 32 线程均背向太阳 (N·L <= 0 且非透射材质)，直接跳过全部光追 (jump L_5634)！
    // 5) [0x1a34..0x1b38] 超出距离阈值 s12 时，使用 3x3 Bayer 抖动表魔数 0x18476352 ({2,5,3,6,7,4,8,1}*0.1) 决定是否附加远景剔除位 0x80
    float3 rayOrig = ApplyNormalAndSSSBias(worldPos, N_geo, N_shade, linZ, matFlags);
    uint   rayMask = ComputeDistanceDitheredRayMask(tracePx, linZ, matFlags); // v42 (基础 16 或 32，远景可或 0x80)
    float  rayTMin = ComputeAdaptiveTMin(linZ, absNdotL);             // [0x1c60..0x1cf0] v55 (含 140m 远距平滑 Hermite)

    // =========================================================================
    // [0x1d40..0x4ca8] 阶段 4：三段式 32-bit 内联 BVH 遍历 + 世界空间投影 Alpha-Test 循环
    // =========================================================================
    // Pass 1 [0x1d90..0x2c24]: 追踪主 TLAS (t355, tMax=4096m)，算法同着色器 1 (Wave TLAS Packet + Per-Lane BLAS 短栈)
    //   核心差异——内联 Alpha-Test 透明叶片判定 [0x27e4..0x2a50]:
    //     若三角形非不透明且 (mat.flags1 & 32) != 0:
    //       float3 hitWPos = rayOrig + tHit * sunRayDir;
    //       从实例表 t347 (+48 纹理句柄, +60 投影矩阵基址) 与投影矩阵表 t351 (32B = float4 rowU, float4 rowV) 读出：
    //         float2 alphaUV = float2(dot(rowU, float4(hitWPos, 1)), dot(rowV, float4(hitWPos, 1)));
    //       Bindless 采样：image_sample_lz v78, [u, v], tLeaf, sLinearClamp dmask:0x3 d16  // [0x29fc] FP16x2 打包进单 VGPR!
    //       float alpha = f16tof32(v78 >> 16);                           // [0x2a0c] v_cvt_f32_f16_sdwa WORD_1
    //       if (alpha >= mat.alphaRef) -> 确认遮挡 (设置 v81=0 立即终止该 Lane 的 Any-Hit 阴影遍历！)
    //       else -> 透明穿透，继续遍历其余节点！
    ShadowHit hit = TraceShadowBVH32_WithPlanarAlphaTest(g_MainTLAS, rayOrig, sunRayDir, rayTMin, 4096.0f, rayMask);

    // Pass 2 [0x2d28..0x3cc0]: 近距离薄片背面穿透重发射
    if (hit.valid && hit.isBackface && hit.t < 0.4f && (g_Materials[hit.matId].flags0 & (1u << 13)) != 0u)
    {
        // 从命中点沿光线前推 1mm 重新追踪同一 TLAS，避免双面树叶/薄布料产生错误自阴影
        hit = TraceShadowBVH32_WithPlanarAlphaTest(g_MainTLAS, rayOrig + sunRayDir * (hit.t + 0.001f), sunRayDir, 0.0f, 4096.0f, rayMask);
    }

    // Pass 3 [0x3cdc..0x4ca8]: 副 TLAS 补漏追踪（仅当 Pass 1/2 未命中时执行）
    if (!hit.valid)
    {
        hit = TraceShadowBVH32_WithPlanarAlphaTest(g_SecondaryTLAS, rayOrig, sunRayDir, rayTMin, 4096.0f, rayMask | 0x204u);
    }

    // =========================================================================
    // [0x4cb0..0x5928] 阶段 5：命中透射色软化 + 物理半影宽计算 + Wave 调和平均 + 2x2 Quad-DPP 广播
    // =========================================================================
    float rayVis = hit.valid ? 0.0f : 1.0f;                           // v42
    // [0x4e68..0x5608] 若命中半透明/特殊透射材质 (shaderHash == g_ExpectedHash)，解压 IB + 读 3 顶点 Signed R9G9B9E5
    // 计算透射衰减长度，调整半影/可见度阈值
    float penumbraWidth = max(0.05f, hit.t * tan(sunRadius));         // [0x5634..0x5680] v46, v47

    // [0x57f0..0x5878] 利用 WQM 2x2 Quad-DPP 在 4 个相邻线程间零 LDS 互换 (rayVis, signedDepth, occlFlag)
    //   quad_perm:[1,0,3,2] (水平邻居), quad_perm:[2,3,0,1] (垂直邻居), quad_perm:[3,2,1,0] (对角邻居)
    //   供后续 7 个未发射线像素在时域重投影失败时做空间深度加权插值回退！
    float4 quadVis   = QuadExchangeDPP(rayVis);
    float4 quadDepth = QuadExchangeDPP(signedLinZ);

    // [0x58c4..0x5924] Wave32 DPP8 + Permlanex16 调和平均归约计算 Tile 代表半影宽度：
    //   tilePenumbra = hitCount / sum(1.0 / (penumbraWidth / pixelWorldFootprint))
    float tilePenumbraPx = WaveHarmonicMeanPenumbraDPP(penumbraWidth / pixelWorldSize, hit.valid);

    // =========================================================================
    // [0x5928..0x9a5c] 阶段 6：8 像素全展开时域重投影、平面深度校验、Quad Fallback 与 12-bit 打包输出
    // =========================================================================
    // --- 像素 0 (主追踪像素 tracePx) [0x5948..0x5f64] ---
    // 1) 采 Motion Vector (t363) 算上一帧 UV，对上帧 12-bit 阴影 (t366) 与上帧深度 (t365) 执行 4-tap image_gather4_lz
    // 2) 将 4 个上帧深度反投影至世界空间，算到当前像素切平面的垂直距离 sqrt(|dP|^2 - (dP·N)^2) < thresh
    // 3) 通过校验的历史加权平均：newCount = min(maxCount, histCount + 1), vis = lerp(histVis, rayVis, 1/newCount)
    // 4) DPP8+Permlanex16 求整 Wave 最小历史帧数 minWaveCount [0x5e4c..0x5e9c]，用于放大不稳定区域的半影过滤半径
    // 5) 打包写出 12-bit: u44[tracePx] = (min(15, round(newCount)) << 8) | round(sqrt(vis) * 255) [0x5f64]

    // --- 像素 1..7 (7 个未发射线子像素 otherPx[0..6]) [0x5f70..0x9968] ---
    [unroll] for (int k = 0; k < 7; ++k)
    {
        // a) 若当前 Tile 确认处于全黑或全亮平稳区且深度差 < 2% 且同模板标志，直接复用主像素值 [0x5ff8..0x6074]
        // b) 否则读 Motion Vector + 4-tap gather 上帧阴影 (t366) 与上帧深度 (t365) 做切平面距离校验重投影
        // c) 若 4 个历史 tap 全部因 disocclusion 被拒绝：回退至阶段 5 通过 Quad-DPP 换好的 2x2 邻域主追踪像素，
        //    按相对深度差 |1 - z/quadZ| < 0.025 (2.5%) 做深度加权融合 [0x9784..0x988c]！
        // d) 打包写出 12-bit 阴影到 u44[otherPx[k]]
    }

    // =========================================================================
    // [0x9978..0x9a5c / 0x13078..0x13154] 阶段 7：写出 8x8 Tile 状态标志图 (u45) 与归一化半影图 (u46)
    // =========================================================================
    // Tile 标志位：bit7 (0x80)=全黑阴影, bit5 (0x20)=全亮无阴影, bit4 (0x10)=复杂边缘, bit1 (0x02)=有遮挡命中
    g_TileFlagsTex[tileCoord] = tileFlagsOut;                         // [0x9a28 / 0x1312c] u45
    // 归一化半影 (除以 48.0f = * 0x3caaaaab，若 Tile 均匀一致写 0.0f 让着色器 4 early-out！)
    g_PenumbraMapOut[tileCoord] = isUniformTile ? 0.0f : (tilePenumbraPx * (1.0f / 48.0f)); // [0x9a54 / 0x13154] u46
}
```

### 7.4 RDNA2 指令级黑科技剖析

- **免索引缓冲的世界空间投影 Alpha-Test + `d16` 半精度采样**：相比着色器 6（反射核，需解压 Meshlet IB + 读 3 顶点 UV + 算 MIP LOD 才能做 Alpha-Test），阴影核对树叶/植被阴影做了极致特化：直接在 BLAS 实例扩展表里存一张 32B 的 `2x4` 世界空间平面投影矩阵（`t351`），命中三角形后 6 条 `v_fma_f32` 直接算出 `(u, v)`，随后用 `image_sample_lz ... dmask:0x3 d16` 把返回的 `RG` 双通道打包成 **单个 32-bit VGPR（2x FP16）** 降低寄存器压力（在 88+ VGPR 的 14K 超级核里每省 1 个 VGPR 都直接决定 Occupancy！），再用 `v_cvt_f32_f16_sdwa ... src0_sel:WORD_1` 单周期拆出高 16 位 Alpha 值完成测试。
- **Quad-DPP 零 LDS 跨像素复用（1/8 RPP 空间补洞）**：因为开启了 `s_wqm_b32`（Whole Quad Mode），每个 `2x2` 相邻线程对应屏幕上相邻的 4 个 `2x4` 像素块。在追踪完本帧 1/8 RPP 主像素后，着色器不通过 LDS，直接用 3 组 `v_mov_b32_dpp quad_perm:[1,0,3,2]/[2,3,0,1]/[3,2,1,0]` 将 4 个邻近追踪结果广播给 Quad 内所有线程；后面 7 个未发射线像素一旦遇到运动揭露（Disocclusion），立刻零延迟用这 4 个寄存器里的邻域追踪值按 `2.5%` 深度阈值加权补洞。
- **Tile 级调和平均半影直连可分离降噪器**：`0x58c4..0x5924` 对有效命中距离算 `1 / mean(1 / penumbra)` 调和平均（优先保留近距离接触硬阴影，防止远距离遮挡物把接触阴影糊掉），乘 `1/48`（`0x3caaaaab`）写入 `u46`；同时对全黑/全亮一致的 Tile 直接写 `0.0`，让后续着色器 4 (`CS_DenoiseSpatialSeparableX`) 命中 `radius < 0.5` 快路径直接透传，实现端到端带宽与算力双重省电。

---

## 8. 端到端数据流闭环验证

7 个着色器共同组成了 RAGE 9 完整的三大纯内联 Compute 光追子系统，数据结构在汇编比特级完全严丝合缝：

1. **动态加速结构前置准备子系统（着色器 2 + 3）**：
   - `CSGenerateHairIB`（2）将发丝控制点按 `{0,1,2,1,3,2}` 展开为双顶点 Ribbon 索引缓冲；
   - `CSComputeSkinningDefault`（3）通过 Bindless Heap 读取量化/FP32 顶点与 3 种 TBN 格式，完成 4/8 骨骼 LBS、16-bit 位图稀疏骨骼重映射、轮胎柱面接地形变，写出 12B FP32 位置供动态 BLAS 重建，并将蒙皮后法线重编码为 32-bit `Oct10+Angle10` 写回 Bindless 缓冲（直接被着色器 5 的 `mat.dynNormHeapIdx != 0` 路径消费！）。
2. **镜面反射与辐射缓存 V-Buffer 光追子系统（着色器 6 -> 着色器 5）**：
   - `CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed`（6）消费 Ray Binning 相干队列，以 64-bit `image_bvh64_intersect_ray` + 16-entry LDS 环形短栈 + 4,608B 64-OBB 旋转矩阵表 + Mixed SSR 校验追踪反射，写出 3-dword V-Buffer（`u41`）并以 Wave-DPP 归约写入 Shader Binning 材质直方图（`u40/u42`）；
   - `CS_RaytracingResolve`（5）按材质分桶调度，逐比特对应解码 3-dword V-Buffer、解压 Meshlet 压缩 IB、读取着色器 3 产出的动态法线、处理 Portal RoomID 与 1D 调色板叠加层，输出 6-Byte 紧凑 Surfel Payload。
3. **太阳光与激光内联光追阴影子系统（着色器 1 + 着色器 7 -> 着色器 4）**：
   - `CS_LaserLightShadowRaytracing`（1）与 `CS_RTShadowTrace32TemporalHQ_OneOver8RPP`（7）共享同一套 RDNA2 32-bit `image_bvh_intersect_ray` 两级引擎（Wave-Coherent TLAS Packet 投票栈 + Per-Lane 8-entry BLAS 短栈 + Stackless Parent-Pointer Restart + SDWA `sext(WORD_1)` 背面剔除）；
   - 着色器 7 将 1/8 RPP 追踪、内联平面投影 `d16` 树叶 Alpha-Test 与 8 像素时域重投影打包为 12-bit 平方根编码阴影（`u44`）和 1/48 归一化调和半影图（`u46`），无缝送入着色器 4 `CS_DenoiseSpatialSeparableX` 进行自适应步长双边空间降噪。
