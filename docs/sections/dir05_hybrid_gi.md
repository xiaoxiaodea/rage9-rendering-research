# 方向 5：四级混合全局光照 GI（RAGE 9 / GTA VI RDNA2 汇编逐条反编译与架构还原）

本节对 RAGE 9 混合全局光照（Hybrid GI）管线的 6 个核心 RDNA2 Compute Shader（合计 **7,558 条指令** + **32 字节常量池**，0 条坏词）进行逐条 ISA 反编译与 HLSL 伪代码还原，覆盖四级混合 GI 的完整闭环：

1. **世界空间多级联辐照度缓存（World Irradiance Cache）防穿墙检测与信号传播**：
   - `indirect_light_probes:CS_IrradianceCache_InsideGeometryCheck_84728ffd_Wrapped`（72 条指令，Wave32，100% 逐条还原）
   - `indirect_light_probes:CS_IrradianceCache_PropagateProbeShadingSignal_fb055c42_Wrapped`（75 条指令，Wave64，100% 逐条还原）
2. **Wave32 共享栈 32-bit 紧凑硬件 BVH 漫反射射线收集（Deferred Gather）与双级联探针激活**：
   - `indirect_diffuse_lighting:CS_DeferredGather_Shared_Wave32_93b27ba0_Wrapped`（1,565 条指令，Wave32）
3. **屏幕空间探针全屏最终汇聚（Final Gather）与 4 位功能开关全量对比**：
   - `indirect_diffuse_lighting:CS_FinalGather_0_0_0_0_a1d0fa7d_Wrapped`（1,624 条指令，Wave32）
   - `indirect_diffuse_lighting:CS_FinalGather_1_1_1_1_a1d0fa7d_Wrapped`（2,808 条指令 + 32B 常量池，Wave32）
4. **屏幕空间探针时域解析与高频高能量反射焦散（Reflective Caustics）保留滤波**：
   - `indirect_diffuse_lighting:CS_ScreenProbes_TemporalResolve_ReflectiveCaustics_a911b49c_Wrapped`（1,414 条指令，Wave32）

---

## 5.0 架构总览：RAGE 9 四级混合全局光照数据流

![图 5 · 四级混合全局光照（GI）空间层级与防穿墙机制](../figures/fig05_hybrid_gi_4tier_probes.svg)

由 6 个着色器交叉引用的寄存器槽位、常量缓冲区偏移（例如 `cbv_3[0x00..0x0f]` 与 `cbv_3[0x10..0x1f]`）及位压缩协议可严格确证，RAGE 9 的漫反射/镜面间接光照采用**四级混合层次结构**：

- **第 1 级（高频近场直接追踪 / Direct-Traced Deferred Gather）**：`CS_DeferredGather_Shared_Wave32` 在 `cbv_3[0..15]` 分辨率下发射短距射线（最大距离由当前辐照度缓存级联体素边长的 $2\sqrt{3}$ 倍截断），使用 RDNA2 `image_bvh_intersect_ray` + **LDS 共享 TLAS 栈（1 KB）+ 每通道无 Bank 冲突 BLAS 环形栈（1 KB）+ 无栈父指针回退**，将命中几何压缩为 12 字节（3 DWORD）延迟着色载荷（`uav reg=44`）。其延迟着色产出（`srv_376` 辐照度、`srv_370` 深度、`srv_378` 法线）可在 `FinalGather` 中经 4-tap Shirley-Chiu 同心圆盘双边上采样直接覆盖粗糙探针结果。
- **第 2 级（屏幕空间探针 Screen Probes — L2 SH + 8x8 八面体辐照度图集）**：`CS_FinalGather` 按 16x16 屏幕瓦片（支持全分辨率 8 组/瓦片与棋盘格 4 组/瓦片双模式）间接派发，对每个像素在自适应蓝噪声抖动坐标下执行最多 3 轮（2x2 网格 + X 回退 + Y 回退）多深度层探针搜索，利用 **Efraimidis-Spirakis `k=4` 无放回加权蓄水池采样（A-Res, `u^(1/w)`）** 选出最多 4 个屏幕探针，在分段平方根压缩空间融合 **56 字节 FP16 打包的 L2 球谐函数**（可选开启 5-tap Bent Normal 球冠卷积 L2 SH 与 Burley 次表面散射背光透射），并对镜面/清漆/反射焦散通道采样 **8x8 Clarberg 等面积八面体探针图集**。
- **第 3 级（世界空间多级联辐照度缓存 World Irradiance Cache）**：短距射线未命中或命中二次反弹点（沿射线回退 0.25m 防穿墙）时，在 `CS_DeferredGather_Shared_Wave32` 中遍历 2x2x2 周边体素角点，按 `-rayDir` 最大点积激活对应级联探针；`CS_IrradianceCache_InsideGeometryCheck` 基于 7-bit 射线总数与高位背面命中计数（`> 1/16 = 6.25%` 背面阈值及 `> 1/2 = 50%` 次级阈值）更新虚拟表（Virtual Table）32-bit 索引与状态位；`CS_IrradianceCache_PropagateProbeShadingSignal` 在 3D 级联体纹理中执行信号同步。
- **第 4 级（远场高度场/树冠遮蔽与天空反弹回退）**：在 `CS_FinalGather` 中采样世界地面高度图（`srv_153`）与树冠/植被高度图（`srv_154`）计算树冠下间接光染色与室内外渐变，结合远景世界辐照度图（`srv_286`）与室内人工环境补光兜底。
- **时域解析与反射焦散抗模糊**：`CS_ScreenProbes_TemporalResolve_ReflectiveCaustics` 对四条并行通路采取差异化策略——主漫反射 GI 采用分段线性/平方根压缩 + 16 帧动态上限；镜面 GI 采用 Karis Rec.709 亮度色调映射 + **视角视差衰减因子 `saturate((dot(curV, prevV) - 0.995) * 200)`（5.73 度视角变化即彻底重置历史）**；**反射焦散通道在 Karis 色调映射与视角视差衰减之上，额外引入 2x2 零能量历史纹素剔除与非零重归一化机制**，彻底杜绝稀疏高频高亮焦散被周围黑色历史纹素稀释模糊。

---

## 5.1 `CS_IrradianceCache_InsideGeometryCheck`（100% 逐条还原）

### 5.1.1 着色器元信息与资源绑定表

| 属性 | 数值 |
| :--- | :--- |
| 着色器名 | `indirect_light_probes:CS_IrradianceCache_InsideGeometryCheck_84728ffd_Wrapped` |
| 阶段 / Wave / 线程组 | CS / Wave32 / `[numthreads(32, 1, 1)]`（`tid = s10 * 32 + v0`） |
| 代码区间 / 指令数 / 坏词 / 常量池 | `0x168..0x2fc`（404B）/ 72 条 / 0 / 0B |

| 描述符偏移（`s5` 表字节偏移） | `tbl_off` (DW) | 类型 | 寄存器 | Stride / DW | 汇编用途确证 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `s5 + 0x000` (`null`) | `0x000` | SRV | `t339` | 4B / 4 | `Buffer<uint2>` 活跃探针分派列表：`x = (cascadeIdx << 29) \| cellIdx[27:0]`，`y = physicalProbeIdx` |
| `s5 + 0x020` (`32`) | `0x008` | SRV | `t379` | 4B / 4 | `Buffer<uint>` 间接计数器缓冲，读取 `[13]` 作为本帧待检探针总数 `activeProbeCount` |
| `s5 + 0x040` (`64`) | `0x010` | SRV | `t381` | 4B / 4 | `Buffer<uint>` 每物理探针次级命中计数 `secondaryInvalidCount[probeIdx]`（用于 `> 50%` 阈值判定） |
| `s5 + 0x060` (`96`) | `0x018` | SRV | `t376` | 4B / 4 | `Buffer<uint>` 每物理探针有效采样/收敛计数 `sampleCount[probeIdx]`（阈值 `> 31` 即 `>= 32`） |
| `s5 + 0x080` (`0x80`) | `0x020` | SRV | `t380` | 4B / 4 | `Buffer<uint>` 打包射线统计字：`bits[6:0] = totalRays (0..127)`，`bits[31:7] = backfaceHitCount` |
| `s5 + 0x0a0` (`0xa0`) | `0x028` | SRV | `t373` | 4B / 4 | `Buffer<uint>` 每物理探针 12-bit 辅助载荷 `probeAux12[probeIdx]`（打包写入虚表 `bits[28:17]`） |
| `s5 + 0x0c0` (`0xc0`) | `0x030` | UAV | `u54` | 4B / 4 | `RWBuffer<uint>` 辐照度缓存**虚拟表（Virtual Table）**，索引 `cascadeIdx * cellsPerCascade + cellIdx` |
| `s5 + 0x0e0` (`0xe0`) | `0x038` | CBV | `b3` | 0 / 4 | 常量缓冲，偏移 `20`（`0x14`）为单级联体素总数 `cellsPerCascade` |

### 5.1.2 核心防穿墙判定机制与虚拟表 32-bit 布局

实测汇编彻底揭示：**`InsideGeometryCheck` 不发射新射线，也不读取体素或深度缓冲**，而是直接消费前序探针追踪阶段原子累加的射线统计缓冲区，完成双阈值穿墙分类与虚拟表原子覆写/标志保留：

1. **射线统计打包字解包（`[0x00c4..0x00fc]`）**：
   - 从 `t380[probeIdx]` 读取 `packedRayStats`：
     - `backfaceHits = packedRayStats >> 7`（高 25 位，对应追踪期 `InterlockedAdd(t380[probe], 1u + (isBackface ? 128u : 0u))`）。
     - `totalRays = packedRayStats - (backfaceHits << 7) = packedRayStats & 0x7Fu`（低 7 位，最大支持 127 条射线）。
2. **双比例穿墙/失效阈值（`[0x00f8..0x0124]`）**：
   - **条件 1（背面命中比例 > 6.25%，置位 Bit 29）**：`isInsideBackface = (backfaceHits > (totalRays >> 4))`。注意使用整数右移 4 位（`totalRays / 16`）且为严格大于 `>`——例如 64 条射线时 `64 >> 4 = 4`，需 `backfaceHits >= 5`（>= 7.8%）；32 条射线时需 `>= 3`；16 条射线时需 `>= 2`。
   - **条件 2（次级无效/近距命中比例 > 50%，置位 Bit 31）**：`isOverHalfInvalid = (t381[probeIdx] > (totalRays >> 1))`。当超过半数射线命中次级失效条件（如极短距卡墙/无效命中计数 `t381`）时触发。
3. **虚拟表条目 `u54[vtIndex]` 完整 32-bit 位域布局**：
   - `bits[16:0]`（17 bits，掩码 `0x0001FFFF`）：物理探针池索引 `probeIdx`（上限 131,072 个物理探针）。
   - `bits[28:17]`（12 bits，掩码 `0x1FFE0000`）：仅当 `t376[probeIdx] > 31`（累计样本 >= 32）时填入 `(t373[probeIdx] & 0xFFFu) << 17`，否则清零。
   - `bit[29]`（`0x20000000`）：背面命中超 6.25% 标志（`1u << 29`，明确判定探针陷于几何内部）。
   - `bit[30]`（`0x40000000`，汇编内联浮点常量 `2.0`）：**历史有效/已初始化标志**！若双阈值均未触发（`else` 分支 `[0x0160..0x0188]`），执行读-改-写仅保留旧虚拟表条目的 Bit 30（`oldVT & 0x40000000u`）并清零 Bit 29 与 Bit 31；若任一阈值触发（`if` 分支 `[0x0128..0x0158]`），直接覆盖写入而不读取旧值，**强制清除 Bit 30**，使该探针退出有效插值集！
   - `bit[31]`（`0x80000000`）：次级计数超 50% 标志（`4u << 29`）。

### 5.1.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// indirect_light_probes:CS_IrradianceCache_InsideGeometryCheck_84728ffd_Wrapped
// [numthreads(32, 1, 1)], Wave32
[numthreads(32, 1, 1)]
void CS_IrradianceCache_InsideGeometryCheck(uint3 groupId : SV_GroupID, uint3 gtid : SV_GroupThreadID)
{
    // [0x0000..0x0034] 计算全局线程 ID 并对照间接计数器 t379[13] 做越界剔除
    uint tid = (groupId.x << 5) + gtid.x;                    // [0x0018] v_lshl_add_u32
    uint activeProbeCount = g_DispatchCounters_t379[13];     // [0x000c, 0x0024]
    if (tid >= activeProbeCount)                             // [0x0030..0x0034] v_cmpx_gt_u32 v1, v0
        return;

    // [0x0038..0x0054] 读取活跃探针描述符 (vtCoordPacked, physicalProbeIdx)
    uint2 probeDesc = g_ActiveProbeList_t339[tid];           // [0x004c] buffer_load_format_xy
    uint vtCoordPacked = probeDesc.x;                        // v0
    uint probeIdx      = probeDesc.y;                        // v1

    // [0x0058..0x0094] 并发读取该物理探针的 4 项统计/载荷缓冲
    uint packedRayStats   = g_ProbeRayStats_t380[probeIdx];  // [0x0074] v2
    uint probeAuxPayload  = g_ProbeAux12_t373[probeIdx];     // [0x007c] v3
    uint sampleCount      = g_ProbeSampleCnt_t376[probeIdx]; // [0x0084] v4
    uint secondaryCnt     = g_ProbeSecondary_t381[probeIdx]; // [0x008c] v5

    // [0x0098..0x00b8] 解析级联编号 (bits[31:29]) 与级联内体素索引 (bits[27:0])，计算虚拟表线性地址
    uint cascadeIdx      = vtCoordPacked >> 29;              // [0x00a8] v8 (0..7)
    uint cellIdx         = vtCoordPacked & 0x0FFFFFFFu;      // [0x00ac] v0 (bit28 masked)
    uint cellsPerCascade = cb3_CellsPerCascade;              // [0x00b8] cb3[20]
    uint vtIndex         = cascadeIdx * cellsPerCascade + cellIdx; // [0x00ec, 0x010c]

    // [0x00c0..0x0100] 解包射线计数、组装低 29 位虚拟表载荷
    uint backfaceHits = packedRayStats >> 7;                 // [0x00c4] v6
    uint totalRays    = packedRayStats - (backfaceHits << 7);// [0x00d8, 0x00e4] = packedRayStats & 0x7F
    uint auxField     = (probeAuxPayload << 17) & 0x1FFE0000u; // [0x00cc, 0x00dc] 12-bit payload
    auxField          = (sampleCount > 31u) ? auxField : 0u; // [0x00d4, 0x00f4] >= 32 才启用
    uint baseEntry    = (probeIdx & 0x1FFFFu) | auxField;    // [0x0100] v_and_or_b32

    // [0x00f8..0x0124] 双比例穿墙与失效检测
    bool condBackface  = (backfaceHits > (totalRays >> 4));  // [0x00f8, 0x0110] > 6.25% (1/16)
    bool condSecondary = (secondaryCnt > (totalRays >> 1));  // [0x00fc, 0x011c] > 50.0% (1/2)

    if (condBackface || condSecondary)                       // [0x0124..0x012c]
    {
        // [0x0130..0x0158] 判定陷入几何内部/失效：置位 bit29 和/或 bit31，并清零 bit30
        uint topFlags = (condBackface ? 1u : 0u) | (condSecondary ? 4u : 0u); // [0x0130..0x0140]
        uint outEntry = (topFlags << 29) | baseEntry;        // [0x0144] v_lshl_or_b32
        g_VirtualTable_u54[vtIndex] = outEntry;              // [0x0158] buffer_store_format_xyzw
    }
    else                                                     // [0x0160..0x0164] s_andn2_b32 exec_lo
    {
        // [0x0168..0x0188] 探针正常：保留原虚表条目 bit30 (0x40000000)，清除 bit29 & bit31
        uint oldEntry = g_VirtualTable_u54[vtIndex];         // [0x0168] buffer_load_format_x
        uint outEntry = (oldEntry & 0x40000000u) | baseEntry;// [0x0174] v_and_or_b32 v1, v2, 2.0, v1
        g_VirtualTable_u54[vtIndex] = outEntry;              // [0x0188] buffer_store_format_xyzw
    }
}
```

### 5.1.4 RDNA2 指令级黑科技剖析

- **内联浮点字面量伪装位掩码（`[0x0174]`）**：`v_and_or_b32 v1, v2, 2.0, v1` 直接利用 IEEE-754 单精度浮点数 `2.0f` 的二进制表示 `0x40000000`（Bit 30）作为内联常数编码在 VOP3 操作数内，相比携带 32-bit 立即数字面量节省 4 字节指令空间并保持单周期吞吐。
- **复合移位按位或融合（`[0x0100]`, `[0x0144]`）**：`v_and_or_b32` 与 `v_lshl_or_b32` 单指令完成 `(a & mask) | b` 与 `(a << 29) | b` 的位域打包。
- **交错延迟隐藏（`[0x00c0..0x0114]`）**：4 路 `buffer_load_format_x` 连续发射后，使用细粒度 `s_waitcnt vmcnt(3) -> vmcnt(2) -> vmcnt(1) -> vmcnt(0)` 流水线化拆解已先返回的 `v2, v3, v4`，最后才等待 `v5`（`t381`）用于 `condSecondary` 比较，完全隐藏内存访问延迟。

---

## 5.2 `CS_IrradianceCache_PropagateProbeShadingSignal`（100% 逐条还原）

### 5.2.1 着色器元信息与资源绑定表

| 属性 | 数值 |
| :--- | :--- |
| 着色器名 | `indirect_light_probes:CS_IrradianceCache_PropagateProbeShadingSignal_fb055c42_Wrapped` |
| 阶段 / Wave / 线程组 | CS / **Wave64** / `[numthreads(4, 4, 4)]`（`xyz = (s6, s7, s8) * 4 + v[0:2]`） |
| 代码区间 / 指令数 / 坏词 / 常量池 | `0x168..0x2d8`（368B）/ 75 条 / 0 / 0B |

| 描述符偏移（`s5` 表字节偏移） | `tbl_off` (DW) | 类型 | 寄存器 | Stride / DW | 汇编用途确证 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `s5 + 0x000` (`null`) | `0x000` | SRV | `t390` | 4B / 8 | `Texture3D<float/uint>` 输入 3D 级联探针着色信号体纹理（多级联沿 Z 轴堆叠） |
| `s5 + 0x020` (`32`) | `0x008` | UAV | `u40` | 4B / 8 | `RWTexture3D<float/uint>` 输出 3D 级联探针着色信号体纹理 |
| `s5 + 0x040` (`64`) | `0x010` | CBV | `b3` | 0 / 4 | 常量缓冲，偏移 `0x1f0..0x1ff` 读取 `int4 cb_VolumeDims`（`s12=dimX, s13=dimY, s14=dimZ`） |

### 5.2.2 实测汇编核心发现（颠覆纯按函数名猜测的结论）

逐条反编译 75 条指令后，得到了一个极其关键的实证发现：

1. **零邻域传播循环——本编译变体实际为单点 3D 体纹理直传拷贝**：整个着色器从头至尾**仅有 1 条 `image_load`（`[0x0144]`，采样坐标 `v[0:2]` 即 `DTid.xyz` 自身）和 1 条 `image_store`（`[0x0164]`，写回 `v[0:2]`）**。既没有 6-邻域/26-邻域迭代循环，也没有位图或哈希表寻址，也没有权重衰减阈值。说明在该版本管线配置下，信号传播半径被折叠为 0（仅执行 Ping-Pong 3D 信号体复制，或为多 Pass 传播内核的零偏移直通编译变体）。
2. **残留级联 Z 切片边界保护与逻辑运算符反转（`[0x0084..0x0134]`）**：
   - 着色器仍完整保留了防止跨级联边界采样的 Z 轴切片计算：假定每个级联沿 Z 轴厚度等于 `dimX`（即多级联 `dimX x dimY x dimX` 立方体沿 Z 堆叠），通过 29 条指令的软件 32 位有符号整数除法计算当前级联索引 `cascade = DTid.z / dimX`（`[0x0084..0x0104]`），并求得当前级联 Z 范围 `[lo, hi) = [cascade * dimX, (cascade + 1) * dimX)`。
   - **但编译器生成的边界谓词存在明确的逻辑反转**：
     - `[0x011c]`：`s[0:1] = (v2 < lo)`
     - `[0x0124]`：`vcc = (v2 >= hi)`
     - `[0x0128]`：`s[0:1] = s[0:1] & vcc` -> `(z < lo) && (z >= hi)`
     - `[0x012c]`：`s[0:1] = ~s[0:1]` -> **`!(z < lo && z >= hi)` 等价于 `(z >= lo || z < hi)`**！
   - 对比 `[0x003c..0x0060]` 处的三维外边界检查使用了 `s_or_b64` + `s_xor_b64 -1`（对应 `x < dimX && y < dimY && z < dimZ`），此处却使用了 `s_and_b64` + `s_xor_b64 -1`，说明原始 HLSL 辅助函数极大概率将 `&&` 误写为了 `||`（`coord.z >= zMin || coord.z < zMax`）。正因有符号整数在 `dimX < 0` 时 `z < lo && z >= hi` 可能同时为真，LLVM 无法将这组恒真检查优化消除，从而被迫保留了完整的 29 指令软件 `sdiv` 序列。

### 5.2.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// indirect_light_probes:CS_IrradianceCache_PropagateProbeShadingSignal_fb055c42_Wrapped
// [numthreads(4, 4, 4)], Wave64
[numthreads(4, 4, 4)]
void CS_IrradianceCache_PropagateProbeShadingSignal(uint3 groupId : SV_GroupID, uint3 gtid : SV_GroupThreadID)
{
    // [0x0000..0x0024] 计算 3D 体素坐标 (4x4x4 = 64 线程/波前)
    int3 dtid = int3((groupId.x << 2) + gtid.x,
                     (groupId.y << 2) + gtid.y,
                     (groupId.z << 2) + gtid.z);

    // [0x0014, 0x002c..0x0064] 加载 3D 体尺寸 cb3[0x1f0..0x1fc] 并执行有符号越界剔除
    int3 volDims = cb3_ShadingSignalVolumeDims.xyz;          // [0x0030] s[12:14]
    if (dtid.x >= volDims.x || dtid.y >= volDims.y || dtid.z >= volDims.z) // [0x003c..0x0064]
        return;

    // [0x0068..0x0080] 预取输出 UAV 描述符，初始化输出值为 0
    uint signal = 0u;                                        // [0x0074] v3 = 0
    if ((dtid.x | dtid.y) >= 0)                              // [0x0070, 0x007c..0x0080]
    {
        // [0x0084..0x0104] 软件 32-bit 有符号整数除法：cascadeIdx = dtid.z / volDims.x
        // 通过 v_rcp_iflag_f32 + 1 轮 Newton-Raphson + 2 次余数修正实现精确截断 sdiv
        int cascadeIdx = dtid.z / volDims.x;                 // [0x0084..0x0104] v4

        // [0x0108..0x0134] 级联 Z 切片边界检查（源码实测为逻辑或 ||，仅当 volDims.x < 0 时可失败）
        int zMin = cascadeIdx * volDims.x;                   // [0x010c] v4
        int zMax = (cascadeIdx + 1) * volDims.x;             // [0x0108, 0x0114] v5
        if (dtid.z >= zMin || dtid.z < zMax)                 // [0x011c..0x0134] !(z < zMin && z >= zMax)
        {
            // [0x0138..0x0144] 零偏移读取同坐标 3D 输入信号
            signal = g_InputShadingSignal_t390.Load(int4(dtid, 0)).x; // [0x0144] image_load 3D
        }
    }

    // [0x014c..0x0164] 写回 3D 输出信号体纹理
    g_OutputShadingSignal_u40[dtid] = signal;                // [0x0164] image_store 3D dmask:0xf
}
```

### 5.2.4 RDNA2 指令级黑科技剖析

- **Wave64 下混合标量-向量软件除法（`[0x0084..0x0104]`）**：因为除数 `volDims.x`（`s12`）是全波前一致的标量，编译器先用单条 `v_rcp_iflag_f32` 求浮点倒数，乘以 `0x4f7ffffe`（$2^{32}-256$）转整数后立即用 `v_readfirstlane_b32 s13, v6` 提升回标量寄存器，并在 SALU 上完成整轮 Newton-Raphson 精化（`s_mul_i32` / `s_mul_hi_u32` / `s_add_i32`），使 64 个通道共享同一标量倒数，避免 64 路向量重复运算。
- **有符号绝对值与符号恢复无分支技巧**：使用 `(x + (x >> 31)) ^ (x >> 31)` 求 `abs(x)`，除法结束后用 `(q ^ sign) - sign` 恢复商符号，全程零分支。

---

## 5.3 `CS_DeferredGather_Shared_Wave32`（32-bit 紧凑内联 BVH + Wave32 共享栈漫反射收集）

### 5.3.1 着色器元信息与资源绑定表

| 属性 | 数值 |
| :--- | :--- |
| 着色器名 | `indirect_diffuse_lighting:CS_DeferredGather_Shared_Wave32_93b27ba0_Wrapped` |
| 阶段 / Wave / 线程组 | CS / Wave32 / `[numthreads(8, 4, 1)]`（`xy = (s8*8 + v0, s9*4 + v1)`） |
| 代码区间 / 指令数 / 坏词 / 常量池 | `0x168..0x20f0`（8,072B）/ 1,565 条 / 0 / 0B |
| LDS 共享内存布局 | **2,048 字节**：`[0..1023]`（256 DW）为 Wave32 共享 TLAS 栈（128 对 `{nodePtr, laneMask}`）；`[1024..2047]`（256 DW）为 32 通道 × 8 层无 Bank 冲突 BLAS 环形栈 |

| 描述符偏移（字节） | `tbl_off` | 类型 | 寄存器 | Stride / DW | 汇编用途确证 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `s4 + 0x380` | `0x0e0` | SRV | `t12` | 2044B / 4 | 辐照度缓存双级联配置表（级联 1：`0x4b0/0x50c/0x72c/0x408/0x41c`；级联 2：`0x634/0x690/0x730/0x58c`） |
| `s4 + 0xac0` | `0x2b0` | SRV | `t59` | 4B / 8 | `Texture2D<float>` 主场景深度缓冲（`cb3[0x144] & 1 == 0` 时选用） |
| `s4 + 0xbc0` | `0x2f0` | SRV | `t60` | 4B / 8 | `Texture2D<float>` 备用/带符号深度缓冲（`cb3[0x144] & 1 != 0` 时选用并清除符号位 `& 0x7fffffff`） |
| `s4 + 0xec0` | `0x3b0` | UAV | `u9` | 4B / 4 | `RWBuffer<uint>` 一级世界辐照度缓存探针激活信号表（射线**未命中**时写入 `cb3[0x74]`） |
| `s5 + 0x020` | `0x008` | SRV | `t355` | 4B / 4 | **TLAS 顶层加速结构缓冲**（基址右移 8 位拼装 RDNA2 BVH 描述符，`base + 48` 处存放根节点指针） |
| `s5 + 0x040` | `0x010` | SRV | `t16` | 288B / 4 | 相机视图参数表（`[8..15]` 线性深度系数；`[16..55]` 逆视图投影射线基矩阵；`[68..83]` 深度图尺寸与倒数） |
| `s5 + 0x060` | `0x018` | SRV | `t331` | 4B / 8 | `Texture2D<uint>` 射线方向贴图（打包 `f16x2` Clarberg 等面积八面体编码；`0xFFFFFFFF` 表示无射线） |
| `s5 + 0x080` | `0x020` | SRV | `t374` | 4B / 8 | `Texture2D<float>` 每像素射线起点偏移距离 `rayOriginBias` |
| `s5 + 0x0a0` | `0x028` | UAV | `u10` | 4B / 4 | `RWBuffer<uint>` 二级（命中反弹点）辐照度缓存探针激活信号表（射线**命中**时写入常数 `64`） |
| `s5 + 0x0c0` | `0x030` | UAV | `u44` | 4B / 4 | `RWBuffer<uint>` **延迟命中载荷缓冲（每像素 3 DWORD / 12 字节）**，索引 `((y*W+x)*3) + {0,1,2}` |
| `s5 + 0x100` | `0x040` | CBV | `b3` | 0 / 4 | 常量缓冲：`[0..15]` 追踪派发尺寸 `(W,H,1/W,1/H)`；`[0x74]` 激活标记；`[0x78]` 最大迭代数；`[0xa0]` 射线倍率；`[0xa4]` 级联外最大距离；`[0x144]` 深度源开关 |

### 5.3.2 核心算法剖析：Wave32 共享 TLAS 栈 + 每通道无冲突 BLAS 环形栈

1. **Clarberg 等面积八面体解码与级联自适应截断距离（`[0x0198..0x04a4]`）**：
   - 使用 `v_fma_mix_f32` 直接从 32-bit `t331` 中拆解两个 FP16 坐标并映射到 `[-1, 1]`，通过 Clarberg 等面积逆映射（`r = 1 - |1 - |u| - |v||`，`phi = (pi/4) * ((|v| - |u|) / r + 1)`，`z = copysign(1 - r^2, d)`）恢复高精度单位射线方向，并按 `t374` 偏置射线起点。
   - 遍历 `t12` 辐照度缓存级联 AABB（偏移 `0x4b0 / 0x50c`，数量 `t12[0x72c]`）找到包含射线起点的最精细级联 `c`：
     - 位于级联内时，设定最大追踪距离 **`tMax = 3.4641016f * cb3[0xa0] * (cascadeExtent[c] / cascadeGridRes)`**（其中 `0x405db3d7 = 3.4641016 = 2 * sqrt(3)`，即两倍体素空间对角线，实现近场光追与世界辐照度缓存的无缝交接）；
     - 位于全部级联外时，回退至 `tMax = cb3[0xa4]`。
   - 执行 4 轮 `v_cmp_class_f32`（`0x3` 检 NaN、`0x204` 检 $\pm\infty$）清洗 `rayOrigin` 与 `rayDir`，杜绝硬件 BVH 盒求交产生异常死循环。

2. **Wave32 共享 TLAS 遍历与波前多数投票排序（`[0x06e0..0x0cc8]`）**：
   - 整个 Wave32 共享**单一标量节点指针 `s51`** 与 **32-bit 活跃通道掩码 `s23`**。
   - 对非实例节点（`(s51 & 7) != 6`），构造 4-DWORD RDNA2 BVH 描述符 `s[0:3] = { TLAS_base >> 8, 0x80000000 (box_sort_en), 0xFFFFFFFF, 0x890003FF }` 并调用 32-bit 紧凑指令 `image_bvh_intersect_ray`，每通道在 `v[28:31]` 返回按由近到远排序的最多 4 个命中子节点指针。
   - **波前多数投票字典序打分（`[0x0a30..0x0cc8]`）**：读取当前 BVH4 内部节点的 4 个规范子节点 `s[56:59]`，对每个子节点 `c` 统计将其排在第 0、1、2、3 顺位的通道数 `N0, N1, N2, N3`（使用标量 `s_bcnt1_i32_b32`），打包成 32 进制权重：
     $$\text{score}(c) = ((N_0 \cdot 32 + N_1) \cdot 32 + N_2) \cdot 32 + N_3, \quad \text{key}(c) = (\text{score}(c) \ll 3) \mid \text{slot}$$
   - 同时将 `(c, hitLaneMask)` 暂存在 **VGPR 跨通道便签 `v11[0..7]`**（`v_writelane_b32` / `v_readlane_b32`）。得分最高的子节点立即成为下一拍 `s51`（零 LDS 访存），其余 3 个子节点键放入 `v11[12..14]`，仅在下一拍确实向下深入且 `key >= 8`（至少 1 条射线命中）时，按由远及近顺序通过 `ds_write2_b32` 压入共享 LDS 栈 `[0..1023]`（上限 128 对）。

3. **实例变换与每通道无 Bank 冲突 BLAS 环形栈 + 无栈父指针回退（`[0x0920..0x11f4]`）**：
   - 当 `(s51 & 7) == 6`（TLAS 实例节点）时，若 `s58 < 0`（Bit 31 置位）走**纯平移快速路径（`L_0cf0`）**，否则加载 3x4 仿射矩阵变换射线至物体空间。
   - 每通道 BLAS 栈位于 **LDS `[1024..2047]`**，栈指针初始 `v38 = laneId * 4 - 128`，每次压栈步进 `+128` 字节并对 `0x3FC` 取模——每条通道独占 8 个 4B 槽且相邻通道严格错开 1 个 LDS Bank（**0 Bank Conflict**）。
   - 弹出节点时使用原子交换 `ds_wrxchg_rtn_b32 v40, addr, -1 offset:1024`。当环形栈因深度超过 8 层而回绕覆盖、弹出 `-1` 时，自动切换为 **BLAS 父指针数组无栈回溯（`[0x1120..0x1188]`）**，从 `blasBase + ((lastNode >> 3) - parentOffset) * 4` 向上爬树，并在重新进入父盒节点时对比 `v39 != v40` 跳过已访问子节点（`[0x0f60..0x0fd8]`），兼具极低 LDS 占用与无限树深正确性。
   - 三角形求交支持 `nodeType == 0` 双三角对（检查侧带字节 `v27` Bit 7 自动串联 `v40 | 1`），通过 `t_hit = t_num / t_den`、`baryU = u_num / t_den`、`baryV = v_num / t_den` 及 `s21` 实例面剔除标志更新最近命中，并在每次步进后对比 `v20 >= cb3[0x78]` 执行每射线最大迭代预算截断。

4. **双级联辐照度缓存按需激活与 12 字节延迟命中载荷（`[0x143c..0x1f84]`）**：
   - **未命中路径（`[0x1444..0x1938]`）**：以射线起点查找一级辐照度缓存级联，遍历其所在体素的 8 个角点（2x2x2），选出与 `-rayDir` 点积最大的单一角点，将 `cb3[0x74]` 写入 `u9`。
   - **命中路径（`[0x1938..0x1e98]`）**：将命中点沿 `-rayDir` **回退 0.25 米**（`hitPos - 0.25f * rayDir`，防止贴墙漏光/采样到墙内探针），查找二级级联（偏移 `0x634/0x690`，尺寸 `0x58c`），同样选出 2x2x2 中最朝向 `-rayDir` 的角点写入常数 `64` 至 `u10`。
   - **12 字节紧凑延迟命中载荷（`[0x1e98..0x1f84]`，写入 `u44`）**：
     - `DW0`：`bits[14:0] = f16(hitDist) & 0x7FFF` | `bits[26:16] = uint(baryV * 2047)` | `bits[31:27] = 0x1F`（`0xF8000000`）
     - `DW1`：`bits[9:0] = geomIndex & 0x3FF`（超时哨兵 `0x3FF`） | `bits[31:17] = instanceID << 17`
     - `DW2`：`bits[10:0] = uint(baryU * 2047)` | `bits[27:11] = (primIndex & 0x1FFFF) << 11` | `bit[30] = isFrontFace`（`2.0f`） | `bit[31] = isHit`（`0x80000000`）

### 5.3.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// indirect_diffuse_lighting:CS_DeferredGather_Shared_Wave32_93b27ba0_Wrapped
// [numthreads(8, 4, 1)], Wave32
groupshared uint2 g_SharedTLASStack[128]; // LDS [0..1023]: (nodePtr, activeLaneMask)
groupshared uint  g_LaneBLASStack[8][32]; // LDS [1024..2047]: bank-conflict-free 8-entry ring per lane

[numthreads(8, 4, 1)]
void CS_DeferredGather_Shared_Wave32(uint3 groupId : SV_GroupID, uint3 gtid : SV_GroupThreadID)
{
    // [0x0000..0x0054] 线程坐标与追踪派发分辨率裁剪
    uint2 pix = uint2((groupId.x << 3) + gtid.x, (groupId.y << 2) + gtid.y);
    float4 dispatchRect = cb3_TraceRect; // [0x0030] (W, H, 1/W, 1/H)
    if (float(pix.x) >= dispatchRect.x || float(pix.y) >= dispatchRect.y) return;

    // [0x0058..0x0160] 映射到深度图坐标，重建视线方向并按 cb3[0x144]&1 选读主/副深度
    float2 uv = (float2(pix) + 0.5f) * dispatchRect.zw;
    int2 depthPix = int2(uv * g_ViewParams_t16.depthSize.xy);
    float2 ndc = float2((float(depthPix.x) + 0.5f) * (2.0f * g_ViewParams_t16.invDepthSize.x) - 1.0f,
                        1.0f - (float(depthPix.y) + 0.5f) * (2.0f * g_ViewParams_t16.invDepthSize.y));
    float3 viewRay = mul_ndc_to_world_ray(ndc, g_ViewParams_t16); // [0x00f4..0x011c]
    float rawDepth = ((cb3_Flags_144 & 1u) == 0u)
        ? g_PrimaryDepth_t59.Load(int3(depthPix, 0)).x            // [0x0130]
        : asfloat(asuint(g_AltDepth_t60.Load(int3(depthPix, 0)).x) & 0x7FFFFFFFu); // [0x0148..0x0154]

    // [0x0160..0x0194] 读取打包射线方向；0xFFFFFFFF 直接跳至 L_1e98 写出默认未命中包
    uint packedRayDir = g_RayDirTex_t331.Load(int3(pix, 0)).x;
    uint outGeomIdx = 0xFFFFFFFFu, outInstIdx = 0xFFFFFFFFu, outPrimIdx = 0xFFFFFFFFu;
    uint outIsFrontFace = 0u, outIsHit = 0u;
    float outBaryU = 0.0f, outBaryV = 0.0f, outHitDist = -1.0f;

    if (packedRayDir != 0xFFFFFFFFu)
    {
        // [0x0198..0x02ec] 线性深度 -> 相机相对位置 + Clarberg 等面积八面体解码 -> 偏置射线起点
        float linearZ = g_ViewParams_t16.projA / ((g_ViewParams_t16.projB + 1.0f) - rawDepth);
        float3 surfacePos = viewRay * linearZ;
        float2 oct = f16tof32(uint2(packedRayDir & 0xFFFFu, packedRayDir >> 16)) * 2.0f - 1.0f;
        float d = 1.0f - abs(oct.x) - abs(oct.y);
        float r = 1.0f - abs(d);
        float phi = (r != 0.0f) ? (0.7853982f * ((abs(oct.y) - abs(oct.x)) / r + 1.0f)) : 0.0f;
        float scale = r * sqrt(2.0f - r * r);
        float3 rayDir = float3(copysign(cos(phi), oct.x) * scale,
                               copysign(sin(phi), oct.y) * scale,
                               copysign(1.0f - r * r, d));
        float rayBias = g_RayBiasTex_t374.Load(int3(pix, 0)).x;  // [0x023c]
        float3 rayOrig = surfacePos + rayBias * rayDir;          // [0x02d4..0x02e4]

        // [0x02ec..0x04a4] 查找最精细一级辐照度缓存级联并确定截断距离 tMax
        uint cascade = 0u;
        float3 cUVW = 0.0f;
        for (uint c = 0u; ; ++c) {
            cUVW = world_to_cascade_ndc(rayOrig, g_ICParams_t12, c); // [0x02f0..0x0350]
            cascade = c;
            if (max(abs(cUVW.x), max(abs(cUVW.y), abs(cUVW.z))) <= 1.0f || c >= g_ICParams_t12.numCascades1 - 1u)
                break;
        }
        float3 c01 = cUVW * 0.5f + 0.5f;
        float tMax = (any(c01 < 0.0f) || any(c01 > 1.0f))
            ? cb3_FallbackMaxT_a4                                // [0x0408, 0x0444]
            : (3.4641016f * cb3_MaxTScale_a0) * (g_ICParams_t12.cascadeExtent[cascade] / float(g_ICParams_t12.gridRes1));

        // [0x04a8..0x05ec] NaN / Inf 防护（4 组 v_cmp_class_f32）
        if (all(isfinite(rayOrig)) && all(isfinite(rayDir)))
        {
            // [0x05f0..0x06dc] 加载 TLAS 根节点并初始化 Wave32 共享栈遍历状态
            float curT = (tMax >= 0.0f) ? tMax : 10000.0f;       // [0x0608..0x0610]
            float3 traceOrig = rayOrig + 0.0001f * rayDir;       // [0x06ac..0x06c0] tMin=1e-4 内嵌
            float3 invDir = rcp(rayDir);
            uint laneId = WaveGetLaneIndex();                    // [0x06c8] v_mbcnt_lo_u32_b32
            uint laneBit = 1u << laneId;
            uint sNode = LoadTLASRootNode(g_TLAS_t355);          // [0x064c] base + 48
            uint sActiveMask = WaveActiveBallot(true).x;         // s48: 未超时活跃射线掩码
            uint sNodeMask = sActiveMask;                        // s23: 当前 TLAS 节点活跃掩码
            int  sStackPtr = 0;                                  // s50: 共享栈指针 (DW 计数, <= 256)
            uint steps = 0u, maxSteps = cb3_MaxSteps_78;
            uint hitTriNode = 0u, hitInstNode = 0u, hitFaceCode = 0u;
            float hitU = 0.0f, hitV = 0.0f;

            // [L_06e0..L_1260] Wave32 共享 TLAS + 每通道 BLAS 主遍历循环
            while (int(sNode) > 0)
            {
                uint nodeType = sNode & 7u;
                steps += 1u;
                uint4 bvhHits = uint4(0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu);
                if (nodeType != 6u && (sNodeMask & laneBit) != 0u) {
                    // [0x0720..0x0748] RDNA2 硬件 BVH4 盒求交（box_sort_en = 1）
                    bvhHits = image_bvh_intersect_ray(g_TLAS_t355, sNode, curT, traceOrig, rayDir, invDir);
                }
                // [0x07b8..0x0900] 将上一拍留在 VGPR 便签 v11[12..14] 中的未访问兄弟节点按优先级压入共享 LDS 栈

                if (nodeType != 6u) {
                    // [L_0a30..0x0cc8] 对 4 个规范子节点按 Wave32 顺位多数投票评分
                    // score(c) = (((popcnt(hit0==c)*32 + popcnt(hit1==c))*32 + popcnt(hit2==c))*32 + popcnt(hit3==c))
                    // 最高分节点直接赋给 (sNode, sNodeMask)，其余 3 个存入 VGPR 便签等待按需入栈
                    PickHighestPriorityTLASChild(bvhHits, sNode, sNodeMask);
                    if (sNodeMask != 0u) continue;
                } else {
                    // [0x0928..L_11e4] TLAS 实例节点：变换至 BLAS 物体空间，执行每通道 8 层环形 LDS 栈遍历
                    if (InstanceVisible(sNode, sNodeMask)) {
                        float3 objOrig, objDir, objInvDir;
                        TransformRayToBLAS(sNode, traceOrig, rayDir, invDir, objOrig, objDir, objInvDir); // [0x09b8..0x0a2c / L_0cf0]
                        uint blasNode = blasRootNode;
                        uint lastNode = blasRootNode;
                        int  ringPtr = int(laneId * 4u) - 128;   // 步长 128B 无 Bank 冲突
                        // [L_0dc0..0x11bc] 每通道 BLAS 循环
                        while (int(blasNode) > 0 && steps < maxSteps) {
                            uint4 res = image_bvh_intersect_ray(blasBase, blasNode, curT, objOrig, objDir, objInvDir);
                            steps += 1u;
                            if ((blasNode & 6u) == 4u) {         // Box16 / Box32
                                // 排序 4 子节点、跳过无栈回溯已访子树，压入 LDS [1024..2047] 环形栈
                                AdvanceBLASBox(res, blasNode, lastNode, ringPtr);
                            } else if ((blasNode & 7u) != 7u) {  // Triangle 节点 (支持 triPair 串联)
                                float invDen = rcp(asfloat(res.y));
                                float tHit = asfloat(res.x) * invDen;
                                if (PassFaceCull(res.y, instFlags) && tHit >= 0.0f && tHit < curT) {
                                    curT = tHit;
                                    hitU = asfloat(res.z) * invDen;
                                    hitV = asfloat(res.w) * invDen;
                                    hitTriNode = blasNode;
                                    hitInstNode = sNode;
                                    hitFaceCode = ((invDen > 0.0f) ? 0xFEu : 0xFFu) ^ flipBit;
                                }
                                blasNode = HasPairedTri(blasNode) ? (blasNode | 1u) : 0xFFFFFFFFu;
                            }
                            if (int(blasNode) <= 0) {
                                // [0x10d8..0x1188] ds_wrxchg_rtn_b32 弹栈；若读到 -1 则通过 BLAS 父指针数组回溯
                                blasNode = PopBLASRingOrParentPointer(ringPtr, lastNode, blasBase);
                            }
                        }
                        if (steps >= maxSteps) sActiveMask &= ~laneBit; // [0x11c4..0x11e0]
                    }
                }
                // [L_11f8..L_1260] 从共享 LDS 栈 [0..1023] 弹出下一个与 sActiveMask 有交集的 TLAS 节点
                PopSharedTLASStack(sStackPtr, sActiveMask, sNode, sNodeMask);
            }

            // [L_1278..L_143c] 提取命中元数据（超时则 geomIdx = 0x3FF）
            if (steps >= maxSteps || hitTriNode != 0u) {
                outIsHit = 1u;
                outGeomIdx = (steps >= maxSteps) ? 0x3FFu : LoadBLASGeomIndex(hitInstNode, hitTriNode);
                if (steps < maxSteps) {
                    outInstIdx = LoadTLASInstanceID(hitInstNode) & 0xFFFFu; // +0x70
                    outPrimIdx = LoadBLASPrimIndex(hitInstNode, hitTriNode);
                    outHitDist = curT + 0.0001f;                 // 补回 tMin
                    outIsFrontFace = (hitFaceCode == 0xFEu) ? 1u : 0u;
                }
                outBaryU = hitU; outBaryV = hitV;
            }
        }

        // [L_143c..L_1938] 未命中：在起点处查找一级级联 2x2x2 中最朝向 -rayDir 的角点，写 u9 = cb3[0x74]
        if (outIsHit == 0u) {
            int probeLinear = SelectBest2x2x2Corner(surfacePos, -rayDir, g_ICParams_t12, /*tier=*/1);
            if (probeLinear >= 0) g_Tier1ProbeSignal_u9[probeLinear] = cb3_Tier1Signal_74;
        }
        // [L_1938..L_1e98] 命中：沿射线回退 0.25m 防穿墙，在二级级联 2x2x2 中最朝向 -rayDir 角点写 u10 = 64
        else {
            float3 hitPos = rayOrig + outHitDist * rayDir;
            float3 queryPos = hitPos - 0.25f * rayDir;           // [0x1970..0x1980] 25cm 回退
            int probeLinear = SelectBest2x2x2Corner(queryPos, -rayDir, g_ICParams_t12, /*tier=*/2);
            if (probeLinear >= 0) g_Tier2ProbeSignal_u10[probeLinear] = 64u;
            outHitDist = length(surfacePos - hitPos);            // [0x1e7c..0x1e94]
        }
    }

    // [L_1e98..L_1f84] 压缩为 3 DWORD 延迟命中包写入 u44
    uint baseIdx = uint((float(pix.y) * dispatchRect.x + float(pix.x)) * 3.0f);
    uint dw0 = (f32tof16(outHitDist) & 0x7FFFu) | (uint(outBaryV * 2047.0f) << 16) | 0xF8000000u;
    uint dw1 = (outGeomIdx & 0x3FFu) | (outInstIdx << 17);
    uint dw2 = uint(outBaryU * 2047.0f) | ((outPrimIdx << 11) & 0x0FFFF800u)
             | (outIsFrontFace ? 0x40000000u : 0u) | (outIsHit ? 0x80000000u : 0u);
    g_DeferredHitBuf_u44[baseIdx + 0u] = dw0;
    g_DeferredHitBuf_u44[baseIdx + 1u] = dw1;
    g_DeferredHitBuf_u44[baseIdx + 2u] = dw2;
}
```

### 5.3.4 RDNA2 指令级黑科技剖析

- **双层混合 LDS 栈与 VGPR 通道便签**：TLAS 层高度相干，由全波前共享 1 KB LDS 栈 + `v_writelane_b32/v_readlane_b32`（`v11` 充当 16 字节标量小栈，消除浅层压栈开销）；进入 BLAS 后各射线发散，自动切换为 32 通道 × 8 层步长 128 字节的零 Bank 冲突环形栈，并通过 `ds_wrxchg_rtn_b32(..., -1)` 单指令实现弹出兼哨兵清零，无缝触发父指针无栈回溯。
- **`s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0`（`[0x1ec0]`）**：在 `v_cvt_f16_f32` 打包命中距离前显式将 RDNA2 `HW_REG_MODE` 的 FP16 舍入模式置为 RNE（Round-to-Nearest-Even），随后利用 `v_cvt_u32_f32_sdwa ... dst_sel:WORD_1` 一条指令完成 `baryV * 2047` 转整数并左移 16 位装入高半字。

---

## 5.4 `CS_ScreenProbes_TemporalResolve_ReflectiveCaustics`（时域解析与反射焦散保留）

### 5.4.1 着色器元信息与资源绑定表

| 属性 | 数值 |
| :--- | :--- |
| 着色器名 | `indirect_diffuse_lighting:CS_ScreenProbes_TemporalResolve_ReflectiveCaustics_a911b49c_Wrapped` |
| 阶段 / Wave / 线程组 | CS / Wave32 / `[numthreads(8, 4, 1)]`（`xy = (s6*8 + v0, s7*4 + v1)`） |
| 代码区间 / 指令数 / 坏词 / 常量池 | `0x168..0x1f4c`（7,652B）/ 1,414 条 / 0 / 0B |

| 表 / 偏移（字节） | 类型 | 寄存器 | Stride / DW | 汇编用途确证 |
| :--- | :--- | :--- | :--- | :--- |
| `s4 + 0x2e0` | SRV | `t92` | 16B / 4 | 当前帧曝光参数：`[0] = invPreExposure`，`[4] = preExposure` |
| `s4 + 0x4c0` | SRV | `t93` | 16B / 4 | 上一帧到当前帧曝光校正比：`[0] = prevToCurExposureRatio` |
| `s4 + 0x700` | SRV | `t146` | 4B / 8 | 16x16 瓦片跳过掩码（由 `cb11[0x9d8..0x9dc]` 开关门控） |
| `s4 + 0x740` | SRV | `t213` | 4B / 8 | GBuffer 表面分类标志（提取 `surfaceClass` 0..3，防动态/角色/植被间历史串色） |
| `s4 + 0x820` | SRV | `t214` | 4B / 8 | 2D 运动矢量贴图（`image_sample_lz` 点采样，`prevUV = curUV + mvScale * mv`） |
| `s4 + 0xa00` | SRV | `t66` | 4B / 8 | 1x1 自动曝光亮度因子贴图（配合 `cb16[0x90]` 驱动 Karis 色调映射） |
| `s4 + 0xac0` | SRV | `t59` | 4B / 8 | 主场景原始深度缓冲（`depth == 0` 判定天空并清零全部输出） |
| `s4 + 0xf00 / 0xf60` | CBV | `b16 / b11` | 0 / 4 | `b16[0x90]` Karis 曝光缩放，`b16[0x2a0]` 镜面/焦散 RGB9E5 打包开关；`b11[0x9d8]` 瓦片掩码使能 |
| `s5 + 0x000` | SRV | `t16` | 288B / 4 | 相机视图参数（`[8..47]` 线性深度与世界位置重建；`[56]` 远平面深度；`[76..83]` MV 缩放） |
| `s5 + 0x020 / 0x080 / 0x1c0` | SRV | `t369/t368/t371` | 4B / 8 | 上帧历史几何：`t369` 带符号线性深度，`t368` 历史元数据（帧数/可见度/分类），`t371` 历史八面体法线 |
| `s5 + 0x040 / 0x0c0 / 0x100` | SRV | `t397/t366/t246` | 4B / 8 | 当前帧 GBuffer：`t397` 12+12b 法线，`t366` FinalGather 8-bit 质量/可见度/回退掩码，`t246` 镜面(bit2)/焦散(bit3) 掩码 |
| `s5 + 0x0e0` | SRV | `t372` | 4B / 8 | 空间深度-置信度辅助贴图（G=深度，R=置信度，双边滤波后 4 次方抑制边缘鬼影） |
| `s5 + 0x1e0 / 0x120` | SRV | `t365 / t367` | 4B / 8 | 当前帧 / 上一帧 **主漫反射 GI** |
| `s5 + 0x160 / 0x0a0` | SRV | `t376 / t377` | 4B / 8 | 当前帧 / 上一帧 **镜面/光泽 GI（Bit 2 门控）** |
| `s5 + 0x060 / 0x1a0` | SRV | `t378 / t379` | 4B / 8 | 当前帧 / 上一帧 **实时反射焦散 Reflective Caustics（Bit 3 门控）** |
| `s5 + 0x180 / 0x140` | SRV | `t395 / t396` | 4B / 8 | 当前帧 / 上一帧 半分辨率 6-5-5 打包辅助贴图 |
| `s5 + 0x200..0x340` | UAV | `u37..u34` | 4B / 8 | 输出：`u32/u36` 漫反射(RGB9E5/FP)，`u33/u39/u41` 镜面，`u35/u40` **反射焦散**，`u37/u38/u31` 新历史几何，`u34` 半分 6-5-5 |
| `s5 + 0x360 / 0x380` | CBV | `b0 / b3` | 0 / 4 | `b0[0x1a0]` 上帧 ViewProj 矩阵；`b3` 分辨率、深度敏感度(`0x7c`/`0x108`)、最大帧数(`0x84`/`0x88`)、上帧逆矩阵(`0x150`) |

### 5.4.2 如何精准区分并保留高频高能量“反射焦散（Reflective Caustics）”？

实测汇编（`[0x1290..0x1408]`、`[0x1744..0x1b48]`）揭示了 RAGE 9 防止高频高亮反射焦散被时域均值滤波糊掉的 **五重核心机制与精确常数**：

1. **硬件级标志位分离通路（`t246` Bit 2 vs Bit 3，`[0x11d4..0x11e8]`, `[0x1744..0x1750]`）**：
   - `t246`（GBuffer/RT 标志贴图）将**镜面 GI（Bit 2 = `0x4`）**与**反射焦散（Bit 3 = `0x8`）**彻底分离为独立输出通道，且 Bit 2 标志被编码进历史线性深度 `u37` 的**符号位**（`hasSpecBit ? -linearDepth : +linearDepth`，`[0x1398..0x13a8]`）；未置位 Bit 3 的像素直接输出 0 至焦散通道（`[0x1750..0x1800]`），防止非焦散区域引入噪声。
2. **动态/静态物体双级联深度容差与 4-Tap 双边几何剔除（`[0x0588..0x0d74]`）**：
   - 用上帧视图投影矩阵 `cb0[0x1a0]` 计算刚性相机重投影 UV，与运动矢量重投影 `prevUV` 求差得 `motionDiscrepancy`；当 `saturate(motionDiscrepancy * 999.9999f) > 0.5f`（动态物体）时切换为动态深度敏感度 `cb3[0x108]`，否则用静态敏感度 `cb3[0x7c]`。
   - 2x2 双线性历史采样的每一抽头必须同时通过：**表面类别一致（`histClass == curClass`）**、**法线夹角 `dot(curN, prevN) >= 0.75f`（`0x3f400000`，即 <= 41.41 度）**、以及相对深度误差门控。空间辅助置信度 `t372.x`（仅接受相对深度差 `< 0.05f` 即 `0x3d4ccccd` 的邻域）取 **4 次方（`v24^4`）**，并乘以可见度变化斜坡 `saturate((|curVis - histVis| - cb[0xbc]) / (cb[0xb8] - cb[0xbc]))`，将动态历史帧数上限钳制在 `min(cb_maxFrames, min(accumFrames, int(max(1, 16.0 * v24 * spatialQuality * cb3[0x1e8]))))`（`0x41800000 = 16.0f`），算出基础历史权重 `alpha = 1.0 - 1.0 / effectiveFrames`。
3. **极严苛的视角视差历史衰减因子（`viewParallaxFactor`，`[0x12bc..0x1408]`）**：
   - 分别归一化当前像素视线向量 `curV` 与由上帧逆矩阵 `cb3[0x150..0x17f]` 重建的上帧视线向量 `prevV`，计算：
     $$\text{viewParallaxFactor} = \text{saturate}\!\left((\text{dot}(\mathbf{V}_{\text{cur}}, \mathbf{V}_{\text{prev}}) - 0.995) \times 200.0002\right)$$
     其中 `0xbf7eb852 = -0.995f`，`0x4348000d = 200.0002f`（$= 1 / 0.005$）。**因为 $\arccos(0.995) = 5.73^\circ$，视角稍微变化即线性压低历史权重至 0**！
   - 最终焦散混合权重为 **`w_caustic = alpha * (cb3[0x1e8] * spatialQuality) * viewParallaxFactor`**（`[0x19f4..0x19f8]`），相比漫反射 GI 的 `alpha` 额外叠乘了两道衰减，使高频焦散在相机移动时零拖尾。
4. **零能量历史抽头剔除与非零重归一化（核心防稀释黑科技，`[0x188c..0x19e8]`）**：
   - 反射焦散在空间上呈极稀疏的亮纹/光斑，若直接对 2x2 双线性历史抽头加权平均，亮斑边缘会被相邻的黑色（0 能量）纹素迅速拉暗。
   - 汇编 `[0x188c..0x19e8]` 对 2x2 历史焦散 `t379` 的每一个抽头 $k \in \{0,1,2,3\}$ 计算三通道之和 `sum_k = R_k + G_k + B_k`，构造非零掩码 `nz_k = (sum_k > 0.0f) ? 1.0f : 0.0f`，**仅保留非零抽头的权重 `w_k' = w_k * nz_k` 并重新归一化 `histCaustic = sum(w_k' * hist_k) / sum(w_k')`**！
   - **若 4 个历史抽头全为 0（`histCaustic.r <= 0 && g <= 0 && b <= 0`，`[0x19bc..0x19e8]`），完全跳过时域混合**，原样保留当前帧刚出现的高能焦散尖峰，绝不与黑底平均！
5. **Karis Rec.709 亮度色调映射空间混合（防萤火虫过曝兼保色度，`[0x194c..0x1a84]`）**：
   - 不同于主漫反射 GI 使用的**分段线性/平方根压缩**（`x > 1 ? sqrt(x) : x` 与逆运算 `y > 1 ? y*y : y`，`[0x1100..0x1198]`），反射焦散与镜面 GI 使用基于实时自动曝光缩放因子 `k_exp = t66[0,0].x * cb16[0x90]` 的 **Karis Reinhard 亮度压缩**：
     $$L(\mathbf{c}) = 0.2125 R + 0.7154 G + 0.0721 B, \quad \mathcal{T}(\mathbf{c}) = \frac{\mathbf{c}}{1 + k_{\text{exp}} L(\mathbf{c})}, \quad \mathcal{T}^{-1}(\mathbf{y}) = \frac{\mathbf{y}}{1 - k_{\text{exp}} L(\mathbf{y})}$$
   - 在压缩空间内执行 `lerp(T(cur), T(hist), w_caustic)` 后精确逆变换回线性 HDR 空间，既防止极端能量焦散闪点压垮时域均值，又保留了超高动态范围（`R9G9B9E5` 最大可表达 65,408.0）下的真实色彩饱和度。

### 5.4.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// indirect_diffuse_lighting:CS_ScreenProbes_TemporalResolve_ReflectiveCaustics_a911b49c_Wrapped
// [numthreads(8, 4, 1)], Wave32
float  CompressSqrt(float x)   { return (x > 1.0f) ? sqrt(x) : x; }   // [0x1100..0x1164]
float  DecompressSqrt(float y) { return (y > 1.0f) ? (y * y) : y; }   // [0x1168..0x1198]
float  Lum709(float3 c)        { return 0.2125f * c.r + 0.7154f * c.g + 0.0721f * c.b; }
float3 KarisFwd(float3 c, float k) { return c / (1.0f + k * Lum709(c)); }
float3 KarisInv(float3 y, float k) { return y / (1.0f - k * Lum709(y)); }

[numthreads(8, 4, 1)]
void CS_ScreenProbes_TemporalResolve_ReflectiveCaustics(uint3 gid : SV_GroupID, uint3 gtid : SV_GroupThreadID)
{
    // [0x0000..0x0064] 全屏坐标与越界剔除
    uint2 pix = uint2((gid.x << 3) + gtid.x, (gid.y << 2) + gtid.y);
    float4 screenRect = cb3_ScreenRect; // cb3[16..31]
    if (float(pix.x) > screenRect.x - 1.0f || float(pix.y) > screenRect.y - 1.0f) return;

    // [0x0068..0x022c] 天空 (depth==0) 与 16x16 瓦片掩码 (t146) 提前清零退出 -> L_1cec
    float rawDepth = g_PrimaryDepth_t59.Load(int3(pix, 0)).x;
    if (rawDepth == 0.0f || IsTileMasked_t146(pix)) {
        ClearAllOutputs(pix, g_ViewParams_t16.farPlane_56);  // [0x00a8..0x0188 / L_1cec..0x1dd8]
        return;
    }

    // [0x0230..0x0448] 解包当前帧 12+12b 八面体法线、FinalGather 8-bit 辅助掩码与表面类别
    float2 curUV = saturate((float2(pix) + 0.5f) * screenRect.zw);
    float3 curN  = DecodeOct12x12(g_Normal_t397.Load(int3(pix, 0)).xyz);
    uint   fgAux = g_FinalGatherAux_t366.Load(int3(pix, 0)).x;
    float  spatialQual = float(fgAux & 15u) * (1.0f / 15.0f);        // [0x0398, 0x0404]
    uint   vis3bit     = (fgAux >> 4) & 7u;
    float  curVis      = float(vis3bit) * (1.0f / 7.0f);             // [0x0314, 0x034c]
    float  hasValidPrb = (((fgAux >> 7) & 1u) == 1u) ? 0.0f : 1.0f;  // [0x0394, 0x03fc]
    uint   matFlags    = g_MatFlags_t213.Load(int3(pix, 0)).y;
    uint   curClass    = ClassifySurface0to3(matFlags);              // [0x03e0..0x0448]
    float2 preExp      = g_PreExposure_t92[0].xy;                    // x=invPreExp, y=preExp
    float3 curDiff     = g_CurDiffuse_t365.Load(int3(pix, 0)).xyz * preExp.x;
    float  curLinZ     = ReconstructLinearDepth(rawDepth, g_ViewParams_t16);
    float3 curWorldRel = ReconstructCamRelPos(curUV, curLinZ, g_ViewParams_t16);

    // [0x044c..0x0528] 采样运动矢量并计算重投影 UV
    float2 mv = g_MotionVectors_t214.SampleLevel(s_PointClamp, curUV, 0).xy;
    float2 prevUV = curUV + g_ViewParams_t16.mvScale_76 * mv;
    float2 prevTexel = prevUV * screenRect.xy - 0.5f;
    float2 gatherUV  = (floor(prevTexel) + 1.0f) * screenRect.zw;

    float4 tapW = 0.0f;
    float  alpha = 0.0f, maxPrevZ = -0.0f;
    uint   effectiveFrames = 1u;
    float  specQualScale = cb3_SpecQualScale_1e8 * spatialQual;

    // [0x049c..L_119c] 时域重投影与主漫反射 GI 混合
    if (cb3_EnableTemporal_32 != 0u && abs(prevUV.x * 2.0f - 1.0f) < 1.0f && abs(1.0f - prevUV.y * 2.0f) < 1.0f)
    {
        // [0x0564..0x0670] Gather 4 邻域历史深度/法线/元数据，并用上帧 VP 矩阵检测动态物体运动差异
        float4 prevZ4    = abs(g_PrevDepth_t369.GatherRed(s_PointClamp, gatherUV));
        float4 prevNx4   = g_PrevNormal_t371.GatherRed(s_PointClamp, gatherUV);
        float4 prevNy4   = g_PrevNormal_t371.GatherGreen(s_PointClamp, gatherUV);
        uint4  prevMeta4 = g_PrevMeta_t368.GatherRed(s_PointClamp, gatherUV);
        maxPrevZ = max(max(prevZ4.x, prevZ4.y), max(prevZ4.z, prevZ4.w));

        float2 staticPrevUV = ProjectPrevVP(curWorldRel, cb0_PrevVP_1a0);
        float  motionDiff = length(prevUV - staticPrevUV);           // [0x05e4..0x05f8]
        float  motionDiff1000 = saturate(motionDiff * 999.9999f);
        float  depthSens = (motionDiff1000 > 0.5f) ? cb3_DynDepthSens_108 : cb3_StaticDepthSens_7c;
        float  dynNormBias = saturate(motionDiff * 250.0f) * cb3_NormalSens_8c;

        // [0x06f8..0x0d74] 4-Tap 双边历史权重计算（深度、类别、法线 dot >= 0.75、帧数累计）
        float sumW = 0.0f, sumFrames = 0.0f, sumConf = 0.0f, normMotMax = 0.0f;
        float4 prevVis4 = 0.0f;
        [unroll] for (int i = 0; i < 4; ++i) {
            if (!TapInBounds(prevTexel, i) || prevZ4[i] == 0.0f) continue;
            float dz = prevZ4[i] - curLinZ;
            float relDz = min(abs(dz), abs(dz + cb3_DepthBias_10c)) / max(1e-5f, curLinZ);
            uint  pClass = prevMeta4[i] >> 6;
            prevVis4[i] = float((prevMeta4[i] >> 4) & 3u) * (1.0f / 3.0f);
            float reject = (pClass == curClass) ? saturate(relDz * depthSens) : 1.0f;
            if (cb3_NormalSens_8c > 0.0f) {
                float3 pN = DecodeOct8x8(float2(prevNx4[i], prevNy4[i]));
                float ndp = dot(curN, pN);
                if ((curClass - 1u) < 2u) normMotMax = max(normMotMax, saturate(100.0f * (ndp + 0.01f - dynNormBias)));
                if (ndp < 0.75f) reject = 1.0f;                      // [0x0824] 0x3f400000 = 0.75f
            }
            float w = BilinearWeight(prevTexel, i) * (1.0f - reject);
            tapW[i] = w; sumW += w;
            sumFrames += w * float(prevMeta4[i] & 15u);
            sumConf   += w * (1.0f - 0.5f * saturate(64.0f * relDz) * motionDiff1000);
        }

        float histRetention = 1.0f;
        uint  accumFrames = 1u;
        if (sumW > 0.0f) {
            float invSumW = rcp(sumW);
            tapW *= invSumW;
            accumFrames   = uint(int(sumFrames * invSumW + 0.5f)) + 1u;
            histRetention = (sumConf * invSumW) * normMotMax;
        }

        // [0x0d78..0x10fc] Gather 历史漫反射 + 空间辅助置信度(4次方) + 可见度突变门控 -> 自适应帧上限
        float3 histDiff = GatherWeightedRGB(g_PrevDiffuse_t367, gatherUV, tapW) * g_PrevExpRatio_t93[0].x;
        float  spatialConf = BilateralDepthGather_t372(curUV, curLinZ, /*relThresh=*/0.05f); // [0x0e74..0x0fb0]
        float  histVis = dot(prevVis4, tapW);
        float  visDelta = saturate((abs(curVis - histVis) - cb3_VisMin_bc) / (cb3_VisMax_b8 - cb3_VisMin_bc));
        float  conf4 = pow(saturate(spatialConf), 4.0f) * histRetention;
        if (ShouldApplyVisGate(sumW, matFlags, hasValidPrb, cb3_VisGate_dc))
            conf4 *= visDelta * lerp(1.0f, curVis, cb3_VisBias_208);

        if (sumW > 0.0f) {
            int maxCap = int(max(1.0f, 16.0f * conf4 * spatialQual * cb3_SpecQualScale_1e8)); // [0x10dc..0x10f4]
            effectiveFrames = min(min(cb3_MaxFrames_84_88, uint(maxCap)), accumFrames);
        }
        alpha = 1.0f - rcp(float(effectiveFrames));

        // [0x1100..0x1198] 主漫反射 GI 分段线性/平方根压缩混合
        curDiff = float3(
            DecompressSqrt(lerp(CompressSqrt(curDiff.r), CompressSqrt(histDiff.r), alpha)),
            DecompressSqrt(lerp(CompressSqrt(curDiff.g), CompressSqrt(histDiff.g), alpha)),
            DecompressSqrt(lerp(CompressSqrt(curDiff.b), CompressSqrt(histDiff.b), alpha))
        );
    }

    // [0x11b8..0x12ac] 输出漫反射 GI（按 cb3[44] 选软件 RGB9E5 -> u32 或浮点 -> u36）
    StoreDiffuseGI(pix, curDiff * preExp.y, cb3_UseRGB9E5_44);

    // [0x1290..0x1438] 计算视角视差衰减因子 viewParallaxFactor，并写出新历史深度/法线/元数据
    uint rtFlags = g_RTFlags_t246.Load(int3(pix, 0)).y;
    bool hasSpecGI     = (((rtFlags >> 2) & 1u) == 1u);
    bool hasCausticsGI = ((rtFlags & 8u) != 0u);
    float3 prevViewDir = normalize(ReconstructPrevViewRay(prevUV, -maxPrevZ, cb3_PrevInvVP_150));
    float  viewParallaxFactor = saturate((dot(normalize(curWorldRel), prevViewDir) - 0.995f) * 200.0002f); // [0x13e8..0x1400]

    g_OutHistDepth_u37[pix]  = hasSpecGI ? -curLinZ : curLinZ;       // [0x1398..0x1424]
    g_OutHistNormal_u38[pix] = EncodeOct01(curN);                    // [0x142c]
    uint vis2bit = uint(float(vis3bit) * (3.0f / 7.0f));             // [0x12c8..0x12ec]
    g_OutHistMeta_u31[pix]   = (curClass << 6) | (vis2bit << 4) | min(15u, effectiveFrames); // [0x13dc..0x1434]

    // [0x1440..0x1740] 通路 2：镜面 GI（t246 Bit 2）—— Karis 色调映射 + viewParallaxFactor 混合
    if (hasSpecGI) {
        float3 curSpec = g_CurSpec_t376.Load(int3(pix, 0)).xyz * preExp.x;
        float  kExp = g_AutoExp_t66.Load(int3(0, 0, 0)).x * cb16_KarisScale_90;
        float3 specTM = KarisFwd(curSpec, kExp);
        if (alpha > 0.0f) {
            float3 histSpec = GatherWeightedRGB(g_PrevSpec_t377, gatherUV, tapW) * g_PrevExpRatio_t93[0].x;
            float  wSpec = alpha * specQualScale * viewParallaxFactor; // [0x15a4..0x15b4]
            specTM = lerp(specTM, KarisFwd(histSpec, kExp), wSpec);
        }
        float3 outSpec = KarisInv(specTM, kExp) * preExp.y;
        StoreSpecGI(pix, outSpec, cb16_UseRGB9E5_2a0);               // u33(RGB9E5) / u39 + u41
    }

    // [0x1744..0x1b48] 通路 3：实时反射焦散 Reflective Caustics（t246 Bit 3）
    if (!hasCausticsGI) {
        StoreCausticsGI(pix, float3(0, 0, 0), cb16_UseRGB9E5_2a0);   // u35 / u40
    } else {
        float3 curCaustic = g_CurCaustics_t378.Load(int3(pix, 0)).xyz * preExp.x;
        if (alpha > 0.0f) {
            // [0x185c..0x19e8] 2x2 零能量抽头剔除 + 非零重归一化，防止稀疏焦散被黑底平均稀释
            float4 cR = g_PrevCaustics_t379.GatherRed(s_PointClamp, gatherUV);
            float4 cG = g_PrevCaustics_t379.GatherGreen(s_PointClamp, gatherUV);
            float4 cB = g_PrevCaustics_t379.GatherBlue(s_PointClamp, gatherUV);
            float4 nzMask = float4((cR + cG + cB) > 0.0f);           // [0x188c..0x1938]
            float4 cw = tapW * nzMask;
            float  cwSum = cw.x + cw.y + cw.z + cw.w;
            float3 histCaustic = float3(dot(cR, cw), dot(cG, cw), dot(cB, cw)) * rcp(cwSum);

            float  kExp = g_AutoExp_t66.Load(int3(0, 0, 0)).x * cb16_KarisScale_90;
            float3 caustTM = KarisFwd(curCaustic, kExp);
            // 仅当存在非零历史焦散时才混合；新出现的高能焦散原样直通
            if (any(histCaustic > 0.0f)) {                           // [0x19bc..0x19e8]
                float wCaustic = alpha * specQualScale * viewParallaxFactor; // [0x19f4..0x19f8]
                caustTM = lerp(caustTM, KarisFwd(histCaustic * g_PrevExpRatio_t93[0].x, kExp), wCaustic);
            }
            curCaustic = KarisInv(caustTM, kExp);
        }
        StoreCausticsGI(pix, curCaustic * preExp.y, cb16_UseRGB9E5_2a0); // u35(RGB9E5) / u40
    }

    // [0x1b4c..0x1ce8] 通路 4：偶偶像素半分辨率 6-5-5 打包可见度/高度时域混合 -> u34
    if (((pix.x | pix.y) & 1u) == 0u) {
        float3 c655 = Unpack655(g_CurHalf655_t395.Load(int3(pix >> 1, 0)).x);
        if (all(prevUV == saturate(prevUV))) {
            float3 h655 = Unpack655(g_PrevHalf655_t396.Load(int3(uint2(round(prevTexel * 0.5f)), 0)).x);
            c655 = lerp(c655, h655, alpha);
        }
        g_OutHalf655_u34[(pix + 1u) >> 1] = Pack655(saturate(c655));
    }
}
```

### 5.4.4 RDNA2 指令级黑科技剖析

- **13 指令无分支软件 `R9G9B9E5_SHAREDEXP` 编码器（`[0x11f0..0x1278]`, `[0x166c..0x16f8]`, `[0x1aac..0x1b2c]`）**：
  不使用 `log2`/`exp2`/`ldexp`，先用 `v_med3_f32(x, 0, 65408.0)` 钳制并取 `m = max(2^-16, r, g, b)`，再通过整数加 `0x07804000` 并掩码 `0x7F800000` 构造 IEEE 浮点对齐基底 `m_f = 2^(e+15)`（含半 ULP 舍入偏置）。当硬件浮点单元执行 `m_f + r/g/b` 时，自动将各通道尾数右移舍入至低 9 位且 `[22:9]` 全零；随后 `(m_f + g) << 9` 使原 8 位指数域（`[30:23]`）恰好完整移出 32 位边界（$23 + 9 = 32$），免去 G/B 通道的 `& 0x1ff` 掩码，最后以单条 `v_lshl_add_u32(..., 4, 0x10000000)` 拼装 5 位共享指数。
- **`a16` 16-bit 纹理坐标加载（`[0x1464]`, `[0x1880]`）**：读取 1x1 自动曝光纹理 `t66[0,0]` 时启用 `a16` 修饰符，仅占用 1 个 VGPR（高/低 16 位均为 0）传递 2D 坐标，降低寄存器压力。

---

## 5.5 `CS_FinalGather_0_0_0_0` vs `CS_FinalGather_1_1_1_1`（全屏最终汇聚与 4 位功能开关逐块 Diff）

![图 17 · FinalGather 加权蓄水池采样与 16 变体开关解码](../figures/fig17_gi_finalgather_reservoir_4bits.svg)

### 5.5.1 元信息、核心差异与 32B 常量池解析

| 指标 | `CS_FinalGather_0_0_0_0` | `CS_FinalGather_1_1_1_1` | 差异分析 |
| :--- | :--- | :--- | :--- |
| 代码区间 / 体积 | `0x168..0x257c`（9,236B） | `0x168..0x3c74`（15,116B） | 增加 +5,880B（+63.7%） |
| 指令数 / 坏词 | 1,624 / 0 | 2,808 / 0 | 增加 +1,184 条指令 |
| 使用资源总数 | 31 项 | 44 项 | **精准多出 13 项资源**（0 项减少） |
| 嵌入式常量池 | 0B | **32B（8 DWORD）** | `+0000: {+1, -1, 0, 0}`, `+0010: {0, 0, +1, -1}` |

**32 字节嵌入式常量池精确溯源**：
`CS_FinalGather_1_1_1_1` 末尾的 32 字节常量池（`+0000: 0x00000001 0xffffffff 0x00000000 0x00000000`；`+0010: 0x00000000 0x00000000 0x00000001 0xffffffff`）即为 4 邻域十字滤波偏移表 `static const int kOffX[4] = {+1, -1, 0, 0}; static const int kOffY[4] = {0, 0, +1, -1};`。全文件检索证实不存在任何 `s_getpc_b64` 或 PC 相对访存，说明编译器在 `[0x1cd0..0x1d1c]` 将 Bent Normal 5-tap 十字滤波循环完全展开并常量折叠为立即数指令（`v_add_nc_u32 v20, 1, v0` / `-1, v0` / `1, v1` / `-1, v1`），同时在 ELF/二进制节区保留了该静态只读常量表。

### 5.5.2 资源绑定表（基准 31 项 + `1_1_1_1` 新增 13 项对照）

**`0_0_0_0` 与 `1_1_1_1` 共用基准资源（31 项）**：
- `s4 + 0x2e0`（SRV `t92`, stride 16）：曝光参数（`[0]=invPreExposure`, `[4]=preExposure`）
- `s4 + 0x380`（SRV `t12`, stride 2044）：GI/探针配置（`0x704` 探针网格尺寸与瓦片步长、`0x714` 8x8 图集逆尺寸、`0x744/0x74c` 远景反弹开关与幂次、`0x798..0x7c4` 树冠染色与高度偏移、`0x7e0` 室内补光色）
- `s4 + 0x3e0`（SRV `t13`, stride 2048）：世界地形/天空常量（`0x4fc` 天光色、`0x6d0..0x6ec` 世界高度图变换；`1_1_1_1` 另读 `0x5dc..0x5e4` 默认 SSS 剖面索引）
- `s4 + 0x420`（SRV `t152`, stride 56）：**屏幕探针 L2 球谐缓冲（每探针 56 字节 = 28 个 FP16，见下文布局）**
- `s4 + 0x460`（SRV `t149`, stride 12）：**屏幕探针头缓冲（每探针 12 字节）**：`DW0 = (hasNext<<31) | (py<<13) | px`，`DW1 = probeLinearZ`，`DW2 = RGB8_snorm(probeNormal)`
- `s4 + 0x5c0`（SRV `t151`, stride 4）：每探针空间收敛/质量表（`y` 分量用于计算 `u31[3:0]`）
- `s4 + 0x600`（SRV `t37`, stride 4）：128x128x8 时空蓝噪声表（索引 `(x&127) | ((y&127)<<7) | ((frame&7)<<14)`）
- `s4 + 0x680 / 0xd60`（SRV `t153 / t154`）：世界地面高度图 / 世界树冠覆盖高度图
- `s4 + 0x700`（SRV `t146`）：16x16 跳过掩码；`s4 + 0x740`（SRV `t213`）：GBuffer 材质/室内标志（Bit 3 = `isInterior`）
- `s4 + 0x9e0`（SRV `t147`）：**屏幕探针 8x8 Mipmapped Clarberg 八面体辐照度图集（供镜面/焦散三线性采样）**
- `s4 + 0xac0 / 0xbc0`（SRV `t59 / t60`）：主 / 副场景深度；`s4 + 0xb80`（SRV `t286`）：远景世界地面反弹图；`s4 + 0xf60`（CBV `b11`）：世界环境常量
- `s5 + 0x020`（SRV `t391`）：16x16 瓦片分派索引列表；`s5 + 0x060`（SRV `t16`, stride 288）：相机视图参数
- `s5 + 0x0a0`（SRV `t397`）：GBuffer 主法线(12+12b) + 7-bit 粗糙度；`s5 + 0x100`（SRV `t246`）：RT 镜面(bit2)/焦散(bit3)标志；`s5 + 0x140`（SRV `t375`）：副/清漆法线与粗糙度
- `s5 + 0x160..0x1e0`（UAV `u31/u38/u40/u36/u32`）：`u31` 8-bit 辅助掩码，`u38` 镜面 GI，`u40` 反射焦散/次镜面 GI，`u36/u32` 主漫反射 GI（FP / RGB9E5）
- `s5 + 0x220 / 0x240`（CBV `b0 / b3`）：世界相机位置(`b0[0xc0]`)、分辨率/棋盘格/层数/抖动半径等

**`CS_FinalGather_1_1_1_1` 新增的 13 项资源（精准对应 4 个功能开关）**：

| 所属特性开关 | 表 / 偏移（字节） | 类型 | 寄存器 | Stride | 汇编用途确证 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **开关 A（SSS 次表面散射 GI）** | `s4 + 0x180` | SRV | `t217` | 4B | 每像素 1-bit 阴影/透射掩码位图（`idx >> 5`, `1 << (idx & 31)`） |
| **开关 A（SSS 次表面散射 GI）** | `s4 + 0x660` | SRV | `t95` | 48B | **SSS 剖面查找表**：`+16` 散射半径 RGB（乘 `0.001` 转米），`+36/+40/+44` 厚度幂次与最小/最大厚度 |
| **开关 A（SSS 次表面散射 GI）** | `s4 + 0x8c0/9c0/be0/e20` | SRV | `t208/210/211/212` | 4B | 扩展 GBuffer：`t208.a&31` 32 类材质 ID，`t210.a` 透射率/厚度，`t211.g` 遮蔽，`t212.rgba` SSS 剖面索引与通道 |
| **开关 A（SSS 次表面散射 GI）** | `s5 + 0x080` | SRV | `t387` | 4B | **每屏幕探针背向/透射辐照度缓冲（RGB9E5 打包）**，按 4 探针加权并乘 `3/pi` 与 Burley 透射率叠加 |
| **开关 B（Bent Normal 球冠 SH）** | `s4 + 0xc80` | SRV | `t43` | 4B | 屏幕空间 **Bent Normal / GTAO 向量贴图**（执行 5-tap 十字法线门控滤波） |
| **开关 C（4-Tap 直接追踪上采样）** | `s5 + 0x0c0/0e0/120` | SRV | `t378/t370/t376` | 4B | `DeferredGather` 低分辨率产出的法线(`t378`)、深度(`t370`)、漫反射辐照度(`t376`) |
| **开关 D（半分辨 6-5-5 导出）** | `s5 + 0x000` | SRV | `t389` | 4B | 每探针 16-bit `6-5-5` 打包高度/天空可见度表 |
| **开关 D（半分辨 6-5-5 导出）** | `s5 + 0x200` | UAV | `u34` | 4B | 半分辨率输出 `6-5-5` 贴图（写入 `(x+1)>>1, (y+1)>>1`，直送 `TemporalResolve` 通路 4） |

### 5.5.3 4 个开关位（`0_0_0_0` -> `1_1_1_1`）逐块精确 Diff 结论

> **严谨性说明**：目录中仅提供了全关变体 `0_0_0_0` 与全开变体 `1_1_1_1`，因此我们能够 **100% 唯一确定 4 项完全正交的 GI 特性代码模块及其精确 PC 区间与数学公式**；至于这 4 项特性与文件名 4 个二进制位 `(b0, b1, b2, b3)` 之间的一一排列顺序，需待提取单开启变体（如 `1_0_0_0`、`0_1_0_0` 等）后方可锁定下标映射。以下按代码流出现顺序列出全部 4 项开关特性：

1. **特性开关 A — 瓦片双列表 SSS 分流 + Christensen-Burley 次表面散射背光透射 GI**：
   - **瓦片分类偏移（`1_1_1_1 [0x003c..0x0074]` vs `0_0_0_0 [0x002c..0x0040]`）**：`1_1_1_1` 在读取 `t391` 瓦片列表前，将瓦片索引加上 `numTiles16x16 = ((depthW + 15) >> 4) * ((depthH + 15) >> 4)`。这表明前置瓦片分类器将画面 16x16 瓦片分流至同一缓冲区的两段——前段为纯不透明简单瓦片（派发 `0_0_0_0` 跳过全部 SSS 逻辑），后段为含皮肤/植被/次表面材质的复杂瓦片（派发含 SSS 开关的变体）。
   - **32 类材质解包与双路径 Burley 透射（`1_1_1_1 [0x02f8..0x0ccc]`, `[0x0fb0..0x1010]`）**：读取 `t208.a * 255 & 31` 映射至 19-bit 材质功能掩码（32-case 展开树），计算 **Christensen-Burley 归一化扩散背光透射率**：
     $$T_{\text{Burley}}(d, r) = 0.25 \cdot \left(3 e^{-d / (3r)} + e^{-d / r}\right) = 0.25 \cdot e^{-d/(3r)} \cdot \left(3 + (e^{-d/(3r)})^2\right)$$
     其中利用 `-0.48089835 = -1 / (3 \ln 2)` 将 `exp` 直接转为单条 `v_exp_f32`（$2^x$）！
     - **皮肤/标准 SSS 路径（`[0x0bcc..0x0ccc]`）**：从 48B 步长的 `t95` 读取三通道散射半径 `r = 0.001 * t95[profile].rgb` 与厚度曲线 `d = lerp(t95.minD, t95.maxD, (1 - thickness)^t95.pow)`，分 R/G/B 独立求 $T_{\text{Burley}}(d, r_c)$。
     - **植被/薄片解析路径（`[0x0b50..0x0bbc]`）**：当无剖面表时，按 `t = saturate(occ * translucency)` 使用解析公式 $d = 0.2 - 0.19 \cdot \text{saturate}(2t)^2$、$r = \max(10^{-4}, 0.2 t)$ 计算单通道 Burley 透射（常量 `0x3dbb208e = 0.19/(3\ln 2)`，`0xbdc4f9d9 = -0.2/(3\ln 2)`）。
   - **4 探针背向辐照度融合（`1_1_1_1 [0x26b8..0x2934]`）**：在 `s28`（`hasSSS`）成立时，对已选出的 4 个屏幕探针（或回退探针 `v27`）读取 `t387`（RGB9E5 打包），手动解码 `scale = exp2((raw >> 27) - 24)` 与 9-bit RGB 尾数，加权平均后乘以 `T_Burley * (3 / pi) * invPreExposure`（`0x3f747643 = 0.9549295 = 3/\pi`）叠加至主漫反射 GI。

2. **特性开关 B — 5-Tap Bent Normal 滤波 + 解析球冠卷积 L2 SH + 镜面 Bent-Normal AO**：
   - **5-Tap 十字滤波（`1_1_1_1 [0x1cc4..0x1f54]` + 32B 常量池）**：读取 `t43` 的中心及 `(+1,0), (-1,0), (0,+1), (0,-1)` 共 5 个 Bent Normal，以 `w_center = 1.0`、`w_nbr = 0.8 * (dot(N, bn_nbr) > 0)` 分别平均方向与长度，重构 `bn_filt = normalize(avgVec) * avgLen`。
   - **距离自适应 AO 幂次与解析球冠 L2 SH 卷积（`1_1_1_1 [0x1f54..0x217c]`）**：
     - 当 `avgLen < 1.0` 时，按视距计算 `distT = saturate(0.05 * cb0[84] * depthH / linearZ)`，据室内外标志 `isInterior` 在 `cb3[0xe4]` 与 `cb3[0x1fc]` 中选定近场幂次并插值 `aoVis = pow(avgLen, lerp(cb3[0xe0], nearPow, distT))`；再据 `hasSSS` 选定强度 `cb3[0xdc]` / `cb3[0xf8]` 计算有效可见度 `vis = 1 + strength * (aoVis - 1)`，将法线向 `bn_filt` 偏折，令球冠半顶角余弦 $c = \text{saturate}(1 - \text{vis})$。
     - 将 Ramamoorthi-Hanrahan 固定半球 SH 系数替换为**精确解析球冠余弦积分 $\int_c^1 t P_l(t)\,dt$ 调制系数**：
       $$A_0(c) = 0.886227 (1 - c^2), \quad A_1(c) = 1.023327 (1 - c^3), \quad A_2(c) = A_2^{\text{hemi}} \cdot \big(3(1 - c^4) - 2(1 - c^2)\big)$$
       当 $c=0$（无遮蔽半球）退化为与 `0_0_0_0` 完全一致的经典系数；实测汇编另显示当 `avgLen >= 1.0` 跳过 `if` 时，`[0x1f3c]` 将 `v44` 初始化为 `-1.0f`（可能为开发版默认哨兵/全满球余弦边界情况，此时 $1-c^2=0$，实际运行时 R8G8B8A8 Bent Normal 长度通常小于 1.0）。
   - **全局联动**：在 `1_1_1_1` 中，远景反弹额外乘以 `aoVis`（`[0x2a3c]`），`u31[6:4]` 写入真实 `saturate(dot(bentN_scaled, N) / 0.85) * 7`（`[0x3088..0x3118]`，而 `0_0_0_0 [0x1b54..0x1b80]` 退化为 `dot(N, N) = 1.0`），且主镜面 GI 额外乘以距离调制镜面 AO `pow(ao, max(minPow, scale * tanh(min(10, 0.02 * linearZ))^2))`（`[0x317c..0x32e0, 0x361c..0x3628]`）。

3. **特性开关 C — `DeferredGather` 低分辨率直接追踪漫反射 GI 的 4-Tap 同心圆盘双边上采样覆盖（`1_1_1_1 [0x2afc..0x2f8c]`）**：
   - 使用 `cb3[0..7]`（跨着色器证实为 `CS_DeferredGather_Shared_Wave32` 的低分辨率追踪尺寸）计算坐标比例 `scale = traceW / screenW`。
   - 对 `(pix.x, pix.y, frameIndex)` 执行 3 轮 PCG 哈希（乘数 `0x915f77f5`、加数 `0x3c6ef35f`），结合 4 层分层采样与 `s_brev_b32` Van der Corput 异或扰动生成 4 组 `[-1, 1]^2` 坐标，经 **Shirley-Chiu 同心正方形到圆盘映射** 采样半径 <= 1 纹素内的 4 个低分辨率点。
   - 仅当采样点深度 `t370 != 0` 时累加双边权重 `w = (1 / (1 + r^2)) * saturate(1 - 10 * saturate(|dz| / max(1e-3, tapZ))) * max(1e-4, dot(curN, tapN))^2`。
   - **只要 4 个采样点中存在有效权重（`sumW > 0`，`[0x2f5c..0x2f8c]`），即用双边上采样后的直接追踪漫反射辐照度 `(sumColor / sumW) * invPreExposure` 完全覆盖粗糙的屏幕探针 SH 结果**！

4. **特性开关 D — 半分辨率 6-5-5 探针高度/天空可见度导出（`1_1_1_1 [0x3980..0x3ab4]`）**：
   - 仅在偶偶像素 `(pix.x | pix.y) & 1 == 0` 激活：读取最优探针 `bestProbe` 在 `t389` 中的 16-bit `6-5-5` 打包值，重建探针与当前像素的相机相对 Z 差值，按 `cb11[0xacc]` 归一化修正低 6 位通道 `c0' = saturate((c0 * cb11[0xacc] + (pixelZ - probeZ)) / cb11[0xacc])`，重新打包为 `6-5-5` 写入半分辨率 `u34`（位置 `(x+1)>>1, (y+1)>>1`），与 `TemporalResolve` 通路 4 完美对接。

### 5.5.4 全屏漫反射/镜面 GI 最终合成完整 HLSL 伪代码（涵盖 `0_0_0_0` 基准与 `1_1_1_1` 4 开关分支）

```hlsl
// indirect_diffuse_lighting:CS_FinalGather_{bA}_{bB}_{bC}_{bD}_a1d0fa7d_Wrapped
// [numthreads(8, 4, 1)], Wave32  (注释中同时标注 0_0_0_0 与 1_1_1_1 的精确 PC 范围)
struct ProbeSH_56B { // srv_152, stride = 56B (28 x fp16)
    half4 c0; // (L0.rgb,      L1x.r)
    half4 c1; // (L1y.rgb,     L1x.g)
    half4 c2; // (L1z.rgb,     L1x.b)
    half4 c3; // (L2_xz.rgb,   L2_x2y2.r)
    half4 c4; // (L2_yz.rgb,   L2_x2y2.g)
    half4 c5; // (L2_xy.rgb,   L2_x2y2.b)
    half4 c6; // (L2_3z2_1.rgb, pad)
};

[numthreads(8, 4, 1)]
void CS_FinalGather(uint3 gid : SV_GroupID, uint3 gtid : SV_GroupThreadID)
{
    // === 阶段 1：16x16 瓦片间接解包（支持全量 8 组/瓦片 与 棋盘格 4 组/瓦片）===
    // [0_0_0_0: 0x0000..0x00e4 | 1_1_1_1: 0x0000..0x011c]
    bool isCheckerboard = (cb3_Checkerboard_1f8 != 0u);
    uint tileIdx = gid.x >> (isCheckerboard ? 2u : 3u);
#if ENABLE_SWITCH_A_SSS
    // [1_1_1_1: 0x003c..0x0074] 复杂 SSS 瓦片位于 t391 第二段
    uint numTiles = ((uint(g_View_t16.depthW) + 15u) >> 4) * ((uint(g_View_t16.depthH) + 15u) >> 4);
    tileIdx += numTiles;
#endif
    uint tilePacked = g_TileList_t391[tileIdx];
    uint localX = ((gid.x << 3) & 8u) + gtid.x;
    uint localY = ((gid.x & (isCheckerboard ? 2u : 6u)) << 1) + gtid.y;
    uint2 pix = uint2((tilePacked & 0xFFFFu) + localX,
                      isCheckerboard ? ((tilePacked >> 16) + (localY << 1) + ((tilePacked + localX) & 1u))
                                     : ((tilePacked >> 16) + localY));
    if (float(pix.x) > cb3_ScreenW - 1.0f || float(pix.y) > cb3_ScreenH - 1.0f) return;

    // 天空 (depth==0) 与 16x16 掩码 (t146) 提前清零退出
    // [0_0_0_0: 0x00e8..0x01fc, L_23b4 | 1_1_1_1: 0x0120..0x0234, L_3ab8]
    if (g_PrimaryDepth_t59.Load(int3(pix, 0)).x == 0.0f || IsTileMasked_t146(pix)) {
        StoreDiffuseGI(pix, float3(0, 0, 0), cb3_UseRGB9E5_44); return;
    }

    // === 阶段 2：位置/法线/粗糙度重建 + 树冠高度图着色 +（开关 A）Burley SSS 透射 ===
    // [0_0_0_0: 0x0200..0x06f0 | 1_1_1_1: 0x0238..0x1010]
    float  curLinZ     = ReconstructLinearDepth(pix, cb3_Flags_144);
    float3 camRelPos   = viewRay * curLinZ;
    float3 worldPos    = camRelPos - cb0_NegCamPos_c0;
    float3 curN; float curRoughSq;
    UnpackGBufferNormalRough(g_Normal_t397.Load(int3(pix, 0)), curN, curRoughSq); // 12+12b oct, r^2>=0.001
    bool   isInterior  = (((g_MatFlags_t213.Load(int3(depthPix, 0)).y >> 3) & 1u) == 1u);

    // 树冠/植被高度图间接染色 (t153 地面高度, t154 树冠高度)
    float  groundH  = g_GroundHM_t153.SampleLevel(s_LinearClamp, hmUV, 0).x;
    float  canopyH  = g_CanopyHM_t154.SampleLevel(s_LinearClamp, hmUV, 0).x;
    float  above01  = saturate((worldPos.z - (hmMinZ + groundH * hmRangeZ) - cb_ic_7c4 - canopyH * canopyScale) / canopyScale);
    float  extFade  = max(0.0f, (isInterior ? 0.0f : 1.0f) - saturate(curLinZ * cb_ic_798 + cb_ic_79c));
    float3 canopyTint = lerp(float3(1, 1, 1), lerp(lerp(tintA, tintB, extFade), float3(1, 1, 1), above01), saturate(canopyH * canopyCov));

#if ENABLE_SWITCH_A_SSS
    // [1_1_1_1: 0x02f8..0x0ccc, 0x0fb0..0x1010] 32 类材质解包 + Christensen-Burley 透射率 T(d,r)
    bool hasSSS, isSkinSSS;
    float3 sssTrans = EvaluateBurleySSSTransmittance(depthPix, g_t208, g_t210, g_t211, g_t212, g_t217, g_SSSProfile_t95, hasSSS, isSkinSSS);
    float3 sssWeightRGB = hasSSS ? (sssTrans * 0.9549295f) : 0.0f; // * (3 / pi)
#endif

    // === 阶段 3：蓝噪声自适应抖动 + 3 轮多深度层屏幕探针 A-Res (k=4) 加权蓄水池采样 ===
    // [0_0_0_0: 0x0328..0x129c | 1_1_1_1: 0x1014..0x1cc4]
    uint   bn = g_BlueNoise_t37[(pix.x & 127u) | ((pix.y & 127u) << 7) | ((cb3_Frame_28 & 7u) << 14)];
    float3 bnF = (float3(bn & 255u, (bn >> 8) & 255u, (bn >> 16) & 255u) + 0.5f) * (1.0f / 256.0f);
    float2 jitter = (bnF.xy * 2.0f - 1.0f) * cb3_JitterScale_68;
    float  dPlaneJit = abs(dot(ReconstructJitterPos(pix, jitter) - camRelPos, curN)) / curLinZ;
    float  jitWeight = 0.25f + 0.75f * exp2(-10000.0f * dPlaneJit * dPlaneJit); // [0x07c4..0x07d0]
    float2 probeGridPos = float2(depthPix) / float(probeTileSize) + jitter * jitWeight;

    int4   selProbeIdx = int4(-1, -1, -1, -1);
    float4 selProbeW   = float4(0, 0, 0, 0);
    int    risSpecProbe = -1, fallbackProbe = -1;
    float  sumW = 0.0f, bestFallbackScore = 0.0f;

    // Pass 1: 2x2 瓦片 x maxLayers；若 sumW==0 依次执行 Pass 2 (X 邻瓦片) 与 Pass 3 (Y 邻瓦片)
    for (int pass = 0; pass < 3; ++pass) {
        if (pass > 0 && sumW > 0.0f) break;
        ForEachCandidateTileAndLayer(pass, probeGridPos, cb3_MaxLayers_1f4, probeIdx, pHdr) {
            float  wXY    = exp2(-2.88539f * dot(pTileDelta, pTileDelta)); // exp(-2 * d^2)
            float  ndp    = max(0.0f, dot(curN, pHdr.normal));
            float  dPlane = abs(dot(pHdr.camRelPos - camRelPos, curN)) / curLinZ;
            float  wPlane = exp2(-500000.0f * dPlane * dPlane);
            float  wDepth = saturate(1.0f - (4.0f / 3.0f) * abs(pHdr.linZ - curLinZ) / max(1e-5f, curLinZ));
            float  w      = wXY * (ndp * ndp) * wPlane * wDepth;

            float fbScore = max(0.5f, ndp) / (1.0f + abs(pHdr.linZ - curLinZ));
            if (fbScore > bestFallbackScore) { bestFallbackScore = fbScore; fallbackProbe = probeIdx; }
            if (w > 0.0f) {
                sumW += w;
                float u = Hash24ToFloat01(probeIdx + asuint(bnF.z)); // 3-round mul 0xc083c5
                if (u < w / sumW) risSpecProbe = probeIdx;          // 单样本 RIS 供镜面八面体采样
                float aresKey = exp2(log2(u) / w);                  // u^(1/w) Efraimidis-Spirakis A-Res
                int minSlot = ArgMin4(selProbeW);
                if (aresKey > selProbeW[minSlot]) {                 // [0x0afc..0x0b3c] 替换最小权重槽
                    selProbeIdx[minSlot] = probeIdx;
                    selProbeW[minSlot]   = w;
                }
            }
        }
    }
    int bestProbe = (risSpecProbe != -1) ? risSpecProbe : fallbackProbe;

    // === 阶段 4：（开关 B）5-Tap Bent Normal 滤波与解析球冠 L2 SH 卷积 ===
    float3 evalN = curN;
    float  cosCone = 0.0f, bentAOVis = 1.0f, bentNDotN = dot(curN, curN);
#if ENABLE_SWITCH_B_BENT_NORMAL
    // [1_1_1_1: 0x1cc4..0x209c] 5-tap 十字过滤 t43（32B 常量池偏移表）+ 距离幂次 + 球冠余弦
    float3 bnFilt = Filter5TapBentNormal_t43(pix, curN);
    float  bnLen  = length(bnFilt);
    bentAOVis = bnLen;
    if (bnLen < 1.0f) {
        float distT = saturate(0.05f * cb0_FovScale_84 * g_View_t16.depthH / curLinZ);
        float nearPow = isInterior ? cb3_BNAOInt_e4 : cb3_BNAOExt_1fc;
        bentAOVis = pow(bnLen, lerp(cb3_BNAOFar_e0, nearPow, distT));
        float str = hasSSS ? lerp(cb3_BNStr_dc, cb3_BNStrSSS_f8, saturate(2.0f * sssThickness)) : cb3_BNStr_dc;
        float vis = 1.0f + str * (bentAOVis - 1.0f);
        if (vis > 0.0f) evalN = normalize(lerp(bnFilt / bentAOVis, curN, vis));
        cosCone = saturate(1.0f - vis);
    } else {
        cosCone = -1.0f; // [1_1_1_1: 0x1f3c] 原汇编实测未遮蔽默认值
    }
    bentNDotN = dot(evalN * bnLen, curN);
#endif

    // === 阶段 5：4 屏幕探针 56B L2 SH 分段平方根融合 +（开关 A）SSS 背光 + 室内/远景反弹 ===
    // [0_0_0_0: 0x12a0..0x1a64 | 1_1_1_1: 0x20a0..0x2afc]
    float  c2 = cosCone * cosCone;
    float  l0Scale = 0.886227f * (1.0f - c2);                        // 0_0_0_0 中恒为 0.8862275
    float  l1Scale = 1.023327f * (1.0f - c2 * cosCone);              // 0_0_0_0 中恒为 1.023328
    float  l2Scale = 3.0f * (1.0f - c2 * c2) - 2.0f * (1.0f - c2);   // 0_0_0_0 中恒为 1.0

    float3 diffGI = 0.0f;
    float  wAcc = 0.0f;
    [unroll] for (int k = 0; k < 4; ++k) {
        if (selProbeW[k] > 0.0f && selProbeIdx[k] != -1) {
            float3 sh = max(0.0f, EvalConeL2SH_56B(g_ProbeSH_t152[selProbeIdx[k]], evalN, l0Scale, l1Scale, l2Scale));
            diffGI += float3(CompressSqrt(sh.r), CompressSqrt(sh.g), CompressSqrt(sh.b)) * selProbeW[k];
            wAcc   += selProbeW[k];
        }
    }
    if (wAcc > 0.0f) {
        float3 avg = diffGI / wAcc;
        diffGI = float3(DecompressSqrt(avg.r), DecompressSqrt(avg.g), DecompressSqrt(avg.b)) * (1.0f / 3.1415927f) * g_PreExp_t92[0].x;
    } else {
        float3 sh = max(0.0f, EvalConeL2SH_56B(g_ProbeSH_t152[bestProbe], evalN, l0Scale, l1Scale, l2Scale));
        diffGI = sh * (1.0f / 3.1415927f) * g_PreExp_t92[0].x;
    }

#if ENABLE_SWITCH_A_SSS
    // [1_1_1_1: 0x26b8..0x2934] 叠加 4 探针 RGB9E5 背向透射辐照度
    if (hasSSS) {
        float3 backIrrad = Gather4ProbesRGB9E5(g_ProbeBackIrrad_t387, selProbeIdx, selProbeW, bestProbe);
        diffGI += backIrrad * sssWeightRGB * g_PreExp_t92[0].x;
    }
#endif

    // 室内人工补光 + 远景世界高度/云影反弹 (t286)
    float ambFade = lerp(saturate(curLinZ * cb3_AmbA.x + cb3_AmbA.y), saturate(curLinZ * cb3_AmbB.x + cb3_AmbB.y), cb3_AmbLerp_1d8);
    if (isInterior) diffGI += cb_ic_InteriorFill_7e0 * ambFade;
    if (cb_ic_DistBounce_744 > 0.0f) {
        float hPow = pow(saturate(worldPos.z * cb3_HScale + cb3_HBias), cb_ic_74c);
        float mip = cb11_DistMip_8ac * saturate(1.0f - hPow);
        float3 bounce = g_DistantMap_t286.SampleLevel(s_LinearClamp, worldDistUV, mip).rgb;
        float  bScale = cb_ic_DistBounce_744 * ambFade * bentAOVis; // 0_0_0_0 无 bentAOVis
        diffGI += (bounce * bScale + cb11_DistAdd_b44) * g_World_t13.skyColor_4fc * NormalHeightWeight(curN.z, hPow) * RadialFalloff(worldPos.xy);
    }
    diffGI *= canopyTint;

#if ENABLE_SWITCH_C_DIRECT_UPSAMPLE
    // [1_1_1_1: 0x2afc..0x2f8c] 4-Tap Shirley-Chiu 同心圆盘双边上采样覆盖 (DeferredGather 输出 t376/t370/t378)
    float3 upCol = 0.0f; float upW = 0.0f;
    uint2 rng = PCGHash3(pix, cb3_Frame_28);
    float2 srcCenter = (float2(pix) + 0.5f) * (cb3_TraceW / cb3_ScreenW);
    for (uint s = 0u; s < 4u; ++s) {
        float2 disk = ConcentricDiskMap(StratifiedVanDerCorput(s, rng));
        int2 tc = int2(srcCenter + disk);
        if (all(tc >= 0) && tc.x < int(cb3_TraceW) && tc.y < int(cb3_TraceH)) {
            float tz = g_TraceDepth_t370.Load(int3(tc, 0)).x;
            if (tz != 0.0f) {
                float3 tn = g_TraceNormal_t378.Load(int3(tc, 0)).xyz * 2.0f - 1.0f;
                float3 tcRad = g_TraceRad_t376.Load(int3(tc, 0)).xyz;
                float w = rcp(1.0f + dot(disk, disk))
                        * saturate(1.0f - 10.0f * saturate(abs(tz - curLinZ) / max(1e-3f, tz)))
                        * pow(max(1e-4f, dot(curN, tn)), 2.0f);
                upCol += tcRad * w; upW += w;
            }
        }
    }
    if (upW > 0.0f) diffGI = (upCol / upW) * g_PreExp_t92[0].x;
#endif

    // === 阶段 6：写出漫反射 GI + 8-bit 辅助掩码 (u31) + 镜面/反射焦散 8x8 八面体探针图集采样 ===
    // [0_0_0_0: 0x1a64..0x23b0 | 1_1_1_1: 0x2f90..0x397c]
    StoreDiffuseGI(pix, diffGI * g_PreExp_t92[0].y, cb3_UseRGB9E5_44); // u32(RGB9E5) / u36

    uint probeQual = uint(pow(1.0f - float(g_ProbeMetric_t151[bestProbe].y) / 255.0f, cb3_QualPow_80) * 15.0f);
    uint bentBits  = uint(saturate(bentNDotN * (1.0f / 0.85f)) * 7.0f);
    g_OutAux_u31[pix] = probeQual | (bentBits << 4) | ((sumW == 0.0f) ? 0x80u : 0u);

    uint rtFlags = g_RTFlags_t246.Load(int3(pix, 0)).y;
    // 通路 A (Bit 2)：主镜面/清漆 8x8 探针图集三线性采样 -> u38
    if ((rtFlags & 4u) == 0u) {
        g_OutSpec_u38[pix] = 0.0f;
    } else {
        float3 specN; float specRSq;
        UnpackSpecNormalRough(g_SpecNormal_t375.Load(int3(pix, 0)), specN, specRSq);
        float3 specCol = SampleProbeAtlas8x8_Clarberg(g_ProbeAtlas_t147, bestProbe, reflect(viewDir, specN), specRSq, cb3_MipScale_104);
#if ENABLE_SWITCH_B_BENT_NORMAL
        // [1_1_1_1: 0x317c..0x32e0, 0x361c..0x3628] 距离调制镜面 Bent-Normal AO
        float t2 = pow(saturate(tanh(min(10.0f, 0.02f * curLinZ))), 2.0f);
        float sPow = isSkinSSS ? max(cb3_SpecAO_f0, cb3_SpecAO_f4 * t2) : max(cb3_SpecAO_e8, cb3_SpecAO_ec * t2);
        specCol *= pow(saturate(bentNDotN * (1.0f / 0.85f)), sPow);
#endif
        g_OutSpec_u38[pix] = float4(specCol, 0.0f);
    }

    // 通路 B (Bit 3)：反射焦散/次镜面 8x8 探针图集三线性采样 -> u40
    if (((rtFlags >> 3) & 1u) != 0u) {
        float3 caustCol = SampleProbeAtlas8x8_Clarberg(g_ProbeAtlas_t147, bestProbe, reflect(viewDir, curN), curRoughSq, cb3_MipScale_104);
        g_OutCaustics_u40[pix] = float4(caustCol, 0.0f);
    }

#if ENABLE_SWITCH_D_HALF_655
    // [1_1_1_1: 0x3980..0x3ab4] 偶偶像素半分辨率 6-5-5 探针相对高度修正导出 -> u34
    if (((pix.x | pix.y) & 1u) == 0u) {
        float3 v655 = Unpack655(g_Probe655_t389[bestProbe]);
        float  probeCamZ = ReconstructProbeCamZ(g_ProbeHdr_t149[bestProbe]);
        v655.x = saturate((v655.x * cb11_ZRange_acc + (camRelPos.z - probeCamZ)) / cb11_ZRange_acc);
        g_OutHalf655_u34[(pix + 1u) >> 1] = Pack655(v655);
    }
#endif
}
```

### 5.5.5 RDNA2 指令级黑科技剖析

- **FP16-FP32 混合 FMA 极速评估 56B L2 SH（`v_fma_mix_f32`，`0_0_0_0 [0x1394..0x1498]` / `1_1_1_1 [0x21f4..0x22d8]`）**：每探针 27 个 L2 球谐系数以半精度 FP16 紧凑打包在 56 字节内（4 次 `buffer_load_dwordx4/x2` 一次吞入），直接用 RDNA2 `v_fma_mix_f32 ... op_sel:[1,0,0] op_sel_hi:[1,0,0]` 在单周期指令内将 FP16 系数现场解包为 FP32 并与全精度球谐基函数相乘累加，省去 27 条显式 `v_cvt_f32_f16` 指令，使 4 探针 27 项球谐评估带宽减半、算力零额外损耗。
- **Duff 等人（2017）无分支正交基 + 6 阶极小极大 `atan` Clarberg 等面积八面体编码（`0_0_0_0 [0x1d88..0x1f64]`）**：为了在 8x8 极小分辨率探针图集上获得最高角分辨率与无扭曲三线性过滤，将反射向量变换入探针局部 Duff 正交基，再用 6 阶 Horner 极小极大 `v_fmaak_f32` 多项式（系数 `0x36887c4b, 0x3f22dfbe, 0x3bc9c25a, 0xbe7d450e, 0x3db4962e, 0x3d2ba368, -0.0251391`）计算 $(2/\pi)\arctan(y/x)$，映射至 8x8 图集并采用 `v_med3_f32(coord, 0.5, mipSize - 0.5)` 半纹素边界钳制防止相邻探针图块串色。
- **单周期 24-bit 乘加随机哈希（`v_mad_u32_u24`）**：在探针 A-Res 蓄水池内层循环中，用 `v_mad_u32_u24`（乘 24-bit 质数常数 `0xc083c5`）替代 32-bit 整数乘法，在 RDNA2 上获得全速率 1-cycle 吞吐，以极低代价实现无条纹的随机探针选择。

---

## 5.6 跨着色器数据耦合与常量契约总表

| 共享缓冲 / 常量偏移 | 生产者着色器 | 消费者着色器 | 实测精确数据协议 |
| :--- | :--- | :--- | :--- |
| `cb3[0x00..0x0f]` | CPU/场景常量 | `DeferredGather`, `FinalGather_1_1_1_1` | 低分辨率直接追踪缓冲尺寸 `(traceW, traceH, 1/traceW, 1/traceH)` |
| `cb3[0x10..0x1f]` | CPU/场景常量 | `FinalGather`, `TemporalResolve` | 全屏分辨率 `(screenW, screenH, 1/screenW, 1/screenH)` |
| `uav/srv` `t366` <- `u31` | `FinalGather` (`[0x1c0c]`/`[0x3134]`) | `TemporalResolve` (`[0x0274..0x0404]`) | 8-bit 打包：`[3:0]` 探针质量(0..15) \| `[6:4]` BentN 可见度(0..7) \| `[7]` 回退探针标志 |
| `t246` Bit 2 / Bit 3 | GBuffer 材质分类 | `FinalGather`, `TemporalResolve` | Bit 2 = 镜面 GI 通路（`u38` -> `t376`）；Bit 3 = **反射焦散通路**（`u40` -> `t378`） |
| `u34` <- `t395`（6-5-5） | `FinalGather_1_1_1_1` (`[0x3a98]`) | `TemporalResolve` (`[0x1ba0..0x1ce0]`) | 半分辨率 16-bit 打包：`[5:0]/63` 高度修正值 \| `[10:6]/31` \| `[15:11]/31` |
| `u54`（虚拟表 32-bit） | `InsideGeometryCheck` (`[0x0144..0x0188]`) | 世界辐照度缓存查询 | `[16:0]` 物理探针索引 \| `[28:17]` 12b 载荷(`cnt>=32`) \| `[29]` 背面>6.25% \| `[30]` 有效位保留 \| `[31]` 次级>50% |
