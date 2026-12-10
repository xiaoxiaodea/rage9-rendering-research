# 方向 1：RAGE 9 (GTA VI) 几何剔除、Hi-Z 深度金字塔与 Mesh Shader 曲面细分融合 (MSTS/MST_DS)

本章节对 RAGE 9 (GTA VI) 实机 RDNA2 汇编转储（目录 `dir01_geometry/`，全部 5 个着色器、共 4,134 条指令、0 条无法解码指令）进行逐条指令级反编译与 HLSL 伪代码还原。所有结构字节偏移、位域掩码、IEEE-754 常量、RDNA2 描述符位域和 LDS 布局均严格来源于汇编实测追踪。

---

## 0. 管线全景架构与跨着色器共享数据契约

![图 2 · 零 Amplification Shader 几何管线与 16 B Meshlet 布局](../figures/fig02_meshlet_cull_and_16b_packing.svg)

这 5 个着色器首尾相接，完整呈现了 RAGE 9 基于 **Reversed-Z（近平面 = 1.0，远平面 = 0.0）** 的 GPU-Driven 几何前端与 **MSTS（Mesh Shader Tessellation System）两段式软件曲面细分框架**：

```text
[全分辨率深度图 t73]
   |
   +--> (1) depth_pyramid:CS_InitDepthPyramid2x2 (CS, Wave64, 91 insns)
   |        4x image_sample_lz -> 0-LDS ds_swizzle + v_readlane(32) 一次写出 Mip 0..3 (u6,u7,u8,u9)
   |
   +--> (2) depth_pyramid:CS_DepthPyramid4 (CS, Wave64, 86 insns)
   |        1x image_gather4_lz -> 0-LDS 同样一次写出后续 4 级 Mip (Mip 4..7 等)
   |
   v
[上一帧 2 的幂 Hi-Z 深度金字塔 t78]
   |
   +--> (3) meshlet_culling:CS_BatchCullMeshlets_Prev (CS, Wave64, 2,111 insns)
            按 24B BatchJob 驱动 -> 32m 整数扇区大世界相对坐标 -> 稀疏骨骼 Popcount 重映射
            -> 16B Meshlet 包围球 + 18-bit 八面体法线锥解码 -> 4 平面视锥 -> 自适应 4x4 Hi-Z
            -> 原子计数追加到可见列表 u9[(instIdx << 16) | meshletIdx]
   |
   v
[MSTS 两段式软件曲面细分管线 (取代传统硬件 HS/Tess/DS)]
   |
   +--> (4) cable:MSTS_VS_PNTri (CS, Wave64, 732 insns)   [Stage 1: VS + HS + LUT 分桶发射]
   |        动态 5 流顶点拉取 -> 双频正弦风摆 + 亚像素抗锯齿膨胀 -> 13.5KB SoA LDS 缓存
   |        -> 三角形边长/距离细分因子 -> 查 512KB MSTS_TessLUT (t67)
   |        -> 按 3 个容量档位 (Tier 0/1/2: 4/8/16 线程/子块) 原子写入全局 Work Queue (u7) 与 6-DWORD 计数槽 (u6)
   |
   +--> (5) MST_DS_PNTri_Cascade (MS, Wave64x2=128T, 1,114 insns)  [Stage 2: 硬件 Mesh Shader DS]
            消费 6-DWORD 计数槽 (t68) 自动判定 Tier (4/8/16T) -> 前 3 线程协作加载/变形原三角形存 LDS
            -> 10 控制点 Cubic PN-Triangles 构造 -> Fractional-Odd (v_ffbh_u32) + 10-bit 域拓扑解码
            -> 三次 Bernstein 曲面求值 + Cascade 投影 + 12-bit 图元流解包
            -> MSG_GS_ALLOC_REQ + 0x80000000 Null-Prim 掩码 + exp prim / exp pos0 / exp param0
```

### 0.1 跨着色器实测共享二进制格式汇总

以下 4 个核心二进制格式由着色器 (3)、(4)、(5) 交叉印证，逐字节闭合：

#### (A) Meshlet Buffer (`t66` / Bindless `ResourceHeap[dw0[23:0]]`) 完整布局

| 段序号 | 字节偏移表达式 | 元素大小 | 内容与位域定义 |
| :--- | :--- | :--- | :--- |
| Header | `0x00 .. 0x0B` | 12B (3x uint32) | `hdr0[16:0]` = `meshletCount` (上限 131,071)；`hdr0[28:17]` = 12-bit 单刚体骨骼索引；`hdr0[29]` = `SingleRigidBoneFlag`；`hdr1` = 图元区 DWORD 计数；`hdr2` = 顶点重映射区 `uint16` 计数 |
| Descriptors | `12 + meshletIdx * 16` | 16B / Meshlet | 见下表（4 个 DWORD 紧凑打包拓扑+包围球+法线锥） |
| Primitives | `((hdr0 & 0x1ffff) * 16 \| 12) + primIdx * 4` | 4B / Triangle | `i0 = dw[6:0]` (7b)，`i1 = dw[13:7]` (7b)，`i2 = dw[20:14]` (7b) |
| VertRemap | `PrimBase + hdr1 * 4 + vertLocalIdx * 2` | 2B (`uint16`) | Meshlet 局部顶点号 `[0..127]` 映射到原始 Vertex Buffer 的 16-bit 顶点索引 |
| RigidBoneIdx | `VertRemapBase + hdr2 * 2 + meshletIdx * 2` | 2B (`int16`) | 仅 `IsSkinnedJob && !SingleRigidBoneFlag` 存在；`< 0`（如 `-1`）表示多骨骼软蒙皮，剔除阶段保守放行 |

**16-Byte Meshlet Descriptor 精确位域图**：

| DWORD | 字节偏移 | 位区间 | 宽度 | 字段语义与实测解码公式 |
| :--- | :--- | :--- | :--- | :--- |
| `dw0` | `+0x00` | `[6:0]` | 7b | `vertCount - 1` (`vertCount = (dw0 & 0x7f) + 1`) |
| `dw0` | `+0x00` | `[13:7]` | 7b | `primCount - 1` (`primCount = bfe(dw0, 7, 7) + 1`) |
| `dw0` | `+0x00` | `[14]` | 1b | `vertRemapStart` 的第 16 位 (`(dw0 << 2) & 0x10000`) |
| `dw0` | `+0x00` | `[15]` | 1b | `primStart` 的第 16 位 (`(dw0 << 1) & 0x10000`) |
| `dw0` | `+0x00` | `[31:16]` | 16b | `half localSphereRadius`（FP16，直接由 `v_fma_mix_f32` 与最大轴缩放相乘） |
| `dw1` | `+0x04` | `[15:0]` | 16b | `vertRemapStart[15:0]`（与 `dw0[14]` 组成 17-bit `uint16` 索引起点） |
| `dw1` | `+0x04` | `[31:16]` | 16b | `primStart[15:0]`（与 `dw0[15]` 组成 17-bit `uint32` 图元起点） |
| `dw2` | `+0x08` | `[11:0]` | 12b | `qx`：包围球中心 X 量化值 `[0..4095]` |
| `dw2` | `+0x08` | `[23:12]` | 12b | `qy`：包围球中心 Y 量化值 `[0..4095]` |
| `dw2` | `+0x08` | `[27:24]` | 4b | 保留/本批着色器未读取 |
| `dw2` | `+0x08` | `[31:28]` | 4b | `exp4`：指数步长控制码，`extent = float(1u << (exp4 + 7))`（范围 `128.0 .. 4,194,304.0`），坐标解码为 `(q * (2.0/4095.0) * extent) - extent` |
| `dw3` | `+0x0C` | `[11:0]` | 12b | `qz`：包围球中心 Z 量化值 `[0..4095]` |
| `dw3` | `+0x0C` | `[13:12]` | 2b | 保留/未读取 |
| `dw3` | `+0x0C` | `[31:14]` | **18b** | **实测为 18-bit 八面体法线锥**（若全 0 则不可背面剔除）：`[19:14]` 6b `octX`，`[25:20]` 6b `octY`，`[31:26]` 6b `coneCutoffQ`；三者统一用 `q * (2.0/63.0) - 1.0` (`0x3d020821`) 映射到 `[-1, 1]` |

#### (B) MSTS 32-bit Sub-Patch Work Item (`u7`) 与 6-DWORD 计数槽 (`u6` / `t68`)

- **Work Item (`uint32`) 精确打包**：
  - `bits[31:27]` (5b)：`meshletRelIdx`（组内相对 Meshlet 索引，消费端加 `cb501[0] >> 16` 还原全局 `meshletIdx`）
  - `bits[26:20]` (7b)：`primLocalId`（Meshlet 内三角形索引 `0..127`）
  - `bits[19:18]` (2b)：`modeFlags`（`0b01` = 启用 Fractional-Odd 细分；`0b10` = 1x1x1 未细分直通模式；`0b00` = 退化零因子）
  - `bits[17:0]` (18b)：`subPatchDwordOff = (lutSubPatchByteAddr - 0x80000) >> 2`（指向 `t67` 512KB 表头之后的拓扑压缩流）
- **Per-Batch 6-DWORD 计数/偏移槽 (`u6[batchId*6 + 0..5]` / `t68[base + 0..5]`)**：
  - `+0`：Tier 0（4 线程/子块，32 子块/128T 组）写入游标 / 累计计数 `c0`
  - `+1`：Tier 1（8 线程/子块，16 子块/128T 组）写入游标 / 累计计数 `c01`（Tier 1 实际数量 = `c01 - c0`）
  - `+2`：Tier 2（16 线程/子块，8 子块/128T 组）写入游标 / 累计计数 `c012`（Tier 2 实际数量 = `c012 - c01`）
  - `+3 / +4 / +5`：Tier 0 / Tier 1 / Tier 2 在全局队列 `u7` 中的起始索引偏移（`MST_DS` 在间接派发时直接读取）

---

## 1. `depth_pyramid:CS_InitDepthPyramid2x2_e4231698_Wrapped`

![图 13 · 零 LDS 四级 Hi-Z 规约与 MSTS 曲面细分原理](../figures/fig13_hiz_swizzle_and_msts_pntri.svg)

### 1.1 元信息与 Root Signature / Resource 槽位映射

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `depth_pyramid:CS_InitDepthPyramid2x2_e4231698_Wrapped` |
| 管线阶段 / Wave / 线程组 | `CS` / `Wave64` / `[numthreads(8, 8, 1)]`（由 `v0 = s10*8 + GTid.x`, `v1 = s11*8 + GTid.y` 及 `SWAP,8` / `SWAP,1` 实证） |
| 代码区间 / 指令数 / 常量池 | `0x168..0x358` (496B) / `91` 条指令 / `0` 坏字 / `0B` 常量池 |
| 系统 SGPR / VGPR | `s10 = TGID.x`，`s11 = TGID.y`，`v0 = GTid.x`，`v1 = GTid.y` |

| Root 槽位 | 类型 | SGPR | `tbl_off` (dw -> byte) | 寄存器编号 | 维度 / DW | 实测语义 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 1 | `immediate_sampler` | 内联构造 `s[24:27]` | `0x000` | `s0` | 4 dw | `W0=0x92, W1=0xc00000, W2=bitrev32(40)=0x14000000, W3=0`：XYZ 均为 `CLAMP_LAST_TEXEL`，`POINT/POINT/MIP_POINT`，`MAX_LOD=12.0`，`MIP_POINT_PRECLAMP=1` |
| slot 1 | `srv` (table) | `s5` (`s[20:21]`) | `0x008` -> `+0x20 (32)` | `t73` | 8 dw (2D) | 源全分辨率深度纹理 `SrcDepthTex` (`SQ_RSRC_IMG_2D`) |
| slot 1 | `uav` (table) | `s5` (`s[20:21]`) | `0x018` -> `+0x60 (96)` | `u6` | 8 dw (2D) | 输出 Hi-Z **Mip 0**（8x8 全写，坐标 `(DTid.x, DTid.y)`） |
| slot 1 | `uav` (table) | `s5` (`s[20:21]`) | `0x028` -> `+0xA0 (160)` | `u7` | 8 dw (2D) | 输出 Hi-Z **Mip 1**（4x4 写，条件 `(lane & 9)==0`，坐标 `DTid >> 1`） |
| slot 1 | `uav` (table) | `s5` (`s[20:21]`) | `0x010` -> `+0x40 (64)` | `u8` | 8 dw (2D) | 输出 Hi-Z **Mip 2**（2x2 写，条件 `(lane & 27)==0`，坐标 `DTid >> 2`） |
| slot 1 | `uav` (table) | `s5` (`s[20:21]`) | `0x020` -> `+0x80 (128)` | `u9` | 8 dw (2D) | 输出 Hi-Z **Mip 3**（1x1 写，条件 `lane==0`，坐标 `DTid >> 3`） |
| slot 2 | `cbv` (root constants) | `s6..s9` | `0x000` | `cb500` | 4 dw | `s6,s7 = dstStepUV.xy`（典型为 `2.0 / SrcSize` 或 `1.0 / Mip0Size`）；`s8,s9 = srcTexelSize.xy`（`1.0 / SrcSize`） |

### 1.2 HLSL / 伪代码还原

```hlsl
// Root Constants cb500 (s6..s9)
// float2 DstStepUV;    // s6, s7 (例如 2.0 / SrcDims 或 1.0 / Mip0Dims)
// float2 SrcTexelSize; // s8, s9 (1.0 / SrcDims)

[numthreads(8, 8, 1)]
void CS_InitDepthPyramid2x2(uint3 GTid : SV_GroupThreadID, uint3 Gid : SV_GroupID)
{
    // [0x0000..0x007C] 计算全局像素坐标、内联拼装 Point-Clamp Sampler 描述符，并计算 2x2 采样 UV
    uint2 dtid = (Gid.xy << 3) + GTid.xy;                       // 000c..0014: v_lshl_add_u32
    float2 baseUV = float2(dtid) * DstStepUV;                   // 0030..0044: v_mul_legacy_f32

    // 4 个采样点分别位于 baseUV + (0.5, 0.5), (1.5, 0.5), (0.5, 1.5), (1.5, 1.5) * SrcTexelSize
    // 实测常量: 0.5 (inline), 0x3fc00000 = 1.5f
    float2 uv0 = baseUV + 0.5f * SrcTexelSize;                  // 0050..0058: v_fma_f32
    float2 uv1 = baseUV + 1.5f * SrcTexelSize;                  // 0060..006c: v_fmac_f32 (0x3fc00000=1.5f)

    // [0x0080..0x00B8] 4 次 Point-Clamp SampleLevel(0) 并取 Reversed-Z 保守最小值 (最远深度)
    float d00 = SrcDepthTex.SampleLevel(PointClampSampler, float2(uv0.x, uv0.y), 0).r; // 0080
    float d10 = SrcDepthTex.SampleLevel(PointClampSampler, float2(uv1.x, uv0.y), 0).r; // 0088
    float d01 = SrcDepthTex.SampleLevel(PointClampSampler, float2(uv0.x, uv1.y), 0).r; // 0094
    float d11 = SrcDepthTex.SampleLevel(PointClampSampler, float2(uv1.x, uv1.y), 0).r; // 00a0

    float min0 = min(min(d00, d10), min(d01, d11));             // 00a8..00b4: v_min_f32 + v_min3_f32

    // [0x00BC..0x00D8] 写出 Mip 0 (u6, 表偏移 0x60)，同时提前发起跨行 Y-bit0 交换 (lane ^ 8)
    OutMip0[dtid] = min0.xxxx;                                  // 00c4..00d0: image_store dmask:0xf unorm
    float peerY1 = WaveSwizzleXor(min0, 8);                     // 00bc: ds_swizzle_b32 SWAP,8

    // [0x00DC..0x0134] 2x2 归约 (XOR 8 -> XOR 1) 并写出 Mip 1 (u7, 表偏移 0xA0)
    float min1 = min(min0, peerY1);                             // 00dc
    uint laneId = WaveGetLaneIndex();                           // 00e0,00f0: v_mbcnt_lo + v_mbcnt_hi
    float peerX1 = WaveSwizzleXor(min1, 1);                     // 00e8: ds_swizzle_b32 SWAP,1
    min1 = min(min1, peerX1);                                   // 0100

    // 0x09 = 0b001001 => (GTid.x & 1) == 0 && (GTid.y & 1) == 0，仅 16 个 lane 写出
    if ((laneId & 9u) == 0u)                                    // 00f8,0104..0108
    {
        OutMip1[dtid >> 1] = min1.xxxx;                         // 010c..012c: s_load(0xa0) + image_store
    }

    // [0x0134..0x0190] 4x4 归约 (XOR 16 -> XOR 2) 并写出 Mip 2 (u8, 表偏移 0x40)
    float peerY2 = WaveSwizzleXor(min1, 16);                    // 0138: ds_swizzle_b32 SWAP,16
    float min2 = min(min1, peerY2);                             // 014c
    float peerX2 = WaveSwizzleXor(min2, 2);                     // 0150: ds_swizzle_b32 SWAP,2
    min2 = min(min2, peerX2);                                   // 015c

    // 0x1B = 27 = 0b011011 => (GTid.x & 3) == 0 && (GTid.y & 3) == 0，仅 4 个 lane 写出
    if ((laneId & 27u) == 0u)                                   // 0140,0160..0164
    {
        OutMip2[dtid >> 2] = min2.xxxx;                         // 0168..0188: s_load(0x40) + image_store
    }

    // [0x0190..0x01EC] 8x8 归约 (半波内 XOR 4 + 跨半波 readlane 32) 并写出 Mip 3 (u9, 表偏移 0x80)
    float peerX4 = WaveSwizzleXor(min2, 4);                     // 0194: ds_swizzle_b32 SWAP,4
    float min3_half = min(min2, peerX4);                        // 01a0
    float lowerHalfMin = WaveReadLaneAt(min3_half, 32);         // 01a4: v_readlane_b32 s8, v3, 32

    if (laneId == 0u)                                           // 01ac..01b8
    {
        float min3 = min(min3_half, lowerHalfMin);              // 01c8: v_min_f32 v2, s8, v3
        OutMip3[dtid >> 3] = min3.xxxx;                         // 01c0..01e4: s_load(0x80) + image_store
    }
}
```

### 1.3 RDNA2 底层指令级非常规技巧解析

1. **0-LDS、0-Barrier 全寄存器 4 级波内归约**：8x8 = 64 线程恰好装满一个 Wave64。前 5 步降采样全靠 `ds_swizzle_b32 offset:swizzle(SWAP, k)`（`k = 8, 1, 16, 2, 4`）通过硬件 LDS Crossbar 直接在 VGPR 间交换数据，无需分配任何 LDS 内存，也不需要发射 `s_barrier`。
2. **突破 `ds_swizzle_b32` 32-Lane 半波上限的 `v_readlane_b32(..., 32)`**：RDNA2 的 `ds_swizzle_b32` 仅在 `[0..31]` 和 `[32..63]` 两个 32-lane 半波内部工作，无法表达 `SWAP, 32`。在完成 `SWAP, 4` 后，上半 8x4 区域的最小值已汇聚到 `lane 0`，下半 8x4 的最小值已汇聚到 `lane 32`。编译器直接用一条 `v_readlane_b32 s8, v3, 32` 跨半波把 lane 32 搬入标量寄存器 `s8`，再让 `lane 0` 执行 `v_min_f32 v2, s8, v3`，单指令解决 Wave64 跨半波归约。
3. **`s_brev_b32 s26, 40` 单字指令编码 32-bit Sampler 描述符常量**：立即数 `0x14000000`（`MIP_POINT_PRECLAMP=1 | MIP_FILTER=POINT`）正常需 8 字节 `s_mov_b32 reg, literal`；因 `bitrev32(0x14000000) = 40` 恰好落在 RDNA2 6-bit inline 整数 `[0..64]` 范围内，编译器使用 4 字节指令 `s_brev_b32 s26, 40` 合成常量，节省 4B 指令缓存。
4. **交错延迟隐藏 (`vmcnt(2)` 与 `ds_swizzle` 提前发射)**：`00a8: s_waitcnt vmcnt(2)` 不等全部 4 次纹理采样返回，只要前 2 次采样到达就立即算 `min(v6, v5)`；`00bc: ds_swizzle_b32` 抢在 `00d0: image_store` 之前发出，用标量内存写延迟掩盖 Crossbar 延迟。
5. **为何 `InitDepthPyramid2x2` 使用 4 次 `SampleLevel` 而非 1 次 `Gather4`**：当全分辨率深度图（如 1920x1080 / 2560x1440）向 2 的幂尺寸的 Hi-Z Mip 0（如 512x512 / 1024x512）降采样时，`DstStepUV` (`s6, s7`) 与 `2 * SrcTexelSize` (`2 * s8, 2 * s9`) 并不成严格 2:1，独立的 `(DstStepUV * dtid + {0.5, 1.5} * SrcTexelSize)` 采样方式可灵活处理非 2 的幂源图重采样。

---

## 2. `depth_pyramid:CS_DepthPyramid4_e4231698_Wrapped`

### 2.1 元信息与 Root Signature / Resource 槽位映射

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `depth_pyramid:CS_DepthPyramid4_e4231698_Wrapped` |
| 管线阶段 / Wave / 线程组 | `CS` / `Wave64` / `[numthreads(8, 8, 1)]` |
| 代码区间 / 指令数 / 常量池 | `0x168..0x318` (432B) / `86` 条指令 / `0` 坏字 / `0B` 常量池 |
| 资源表映射 | 与 `CS_InitDepthPyramid2x2` **100% 相同**：`t73 (+0x20)` 为输入上一级 Hi-Z 纹理（如 Mip 3），`u6 (+0x60)`、`u7 (+0xA0)`、`u8 (+0x40)`、`u9 (+0x80)` 依次为输出后续 4 级 Mip（如 Mip 4..7）；`cb500` 仅使用 `s6, s7`（`InvOutMip0Size = 1.0 / DestMip0Size`），未使用 `s8, s9` |

### 2.2 HLSL / 伪代码还原

```hlsl
// Root Constants cb500: 仅读取 s6, s7 (InvDestMip0Size.xy = 1.0 / DestMip0Dims)
[numthreads(8, 8, 1)]
void CS_DepthPyramid4(uint3 GTid : SV_GroupThreadID, uint3 Gid : SV_GroupID)
{
    // [0x0000..0x0050] 计算目标像素中心 UV (精确落在源 Mip 2x2 纹素四邻域的交界中心)
    uint2 dtid = (Gid.xy << 3) + GTid.xy;                       // 000c..0014
    float2 uv = (float2(dtid) + 0.5f) * InvDestMip0Size;        // 0030..004c: v_add_f32(0.5) + v_mul_legacy_f32

    // [0x0054..0x0078] 单次硬件 GatherRed 取回 2x2 四个源深度值并求最小
    // Sampler 描述符同 InitDepthPyramid2x2: 0x92, 0xc00000, bitrev32(40), 0
    float4 g = SrcHiZMipTex.GatherRed(PointClampSampler, uv);   // 0054: image_gather4_lz dmask:0x1
    float min0 = min(min(g.x, g.y), min(g.z, g.w));             // 0070..0074: v_min_f32(v4,v5) + v_min3_f32(v2,v3,v4)

    // [0x007C..0x01AC] 后续 4 级归约与写出流程与 CS_InitDepthPyramid2x2 逐指令同构：
    //   007c..0098: OutMip0[dtid]      = min0.xxxx (u6, +0x60)
    //   009c..00f4: SWAP 8 -> SWAP 1, if ((lane & 9) == 0)  OutMip1[dtid >> 1] = min1.xxxx (u7, +0xA0)
    //   00f4..0150: SWAP 16 -> SWAP 2, if ((lane & 27) == 0) OutMip2[dtid >> 2] = min2.xxxx (u8, +0x40)
    //   0150..01ac: SWAP 4 -> v_readlane_b32(32), if (lane == 0) OutMip3[dtid >> 3] = min3.xxxx (u9, +0x80)
}
```

### 2.3 RDNA2 底层指令级非常规技巧解析

1. **严格 2 的幂级联下的 `image_gather4_lz` 降耗 4 倍 TA 吞吐**：因为 `CS_InitDepthPyramid2x2` 已将深度图规范化到 2 的幂尺寸（见下一节 `BatchCullMeshlets_Prev` 中 `exp2(floor(log2(ViewportSize * 0.5)))` 的铁证），从 Mip 3 -> Mip 4..7 的每一次 2:1 降采样，`(dtid + 0.5) / DestMip0Size` 恰好精准命中源纹理 4 个纹素的交点，仅需 1 条 `image_gather4_lz` 即可替代 4 条 `image_sample_lz`，减少 75% 纹理地址单元开销，总指令数压至 86 条。
2. **UAV 标量描述符加载与 `image_gather4_lz` 的重叠调度**：`0054` 发出 `image_gather4_lz` 后，紧接着在 `0060` 才用 `s_load_dwordx8` 加载 `u6` 描述符并保存 `exec` 到 `s[8:9]`，将 SMEM 描述符加载完全隐藏在 VMEM 纹理采样延迟之内。

---

## 3. `meshlet_culling:CS_BatchCullMeshlets_Prev_445ed429_Wrapped`

### 3.1 元信息与 Root Signature / Resource 槽位映射

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `meshlet_culling:CS_BatchCullMeshlets_Prev_445ed429_Wrapped` |
| 管线阶段 / Wave / 线程组 | `CS` / `Wave64` / `[numthreads(64, 1, 1)]`（每组处理 1 个 24B `BatchJob` 内的最多 64 个 Meshlet） |
| 代码区间 / 指令数 / 常量池 | `0x168..0x2ae0` (10,616B) / `2,111` 条指令 / `0` 坏字 / `0B` 常量池 |
| 系统 SGPR / VGPR | `s8 = TGID.x`（`BatchJobIndex`），`v0 = GTid.x`（`0..63`） |

| Root 槽位 | 类型 | SGPR | `tbl_off` (dw -> byte) | 寄存器编号 | Stride / DW | 实测语义 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 10 | `immediate_sampler` | 内联构造 `s[20:23]`/`s[56:59]` | `0x000` | `s14` | 4 dw | `W0=0x1b6, W1=0xc00000, W2=0x18500000, W3=0`：XYZ 均为 **`CLAMP_BORDER` + `TRANS_BLACK (0.0)`**，`LINEAR/LINEAR/MIP_LINEAR`，`MAX_LOD=12.0` |
| slot 0 | `srv` (table) | `s4` (`s[4:5]`, `s5=0`) | `0x000` -> `+0x00 (0)` | `t16` | 288B / 4 dw | `ViewportData`：实测 `+0x44 (68)` = `float ViewportWidth`，`+0x48 (72)` = `float ViewportHeight`（与 MSTS 着色器 `t17` 完全一致） |
| slot 0 | `srv` (table) | `s4` | `0x008` -> `+0x20 (32)` | `t77` | 456B / 4 dw | `CullParams` 核心剔除上下文结构（完整字节偏移表见下） |
| slot 0 | `srv` (table) | `s4` | `0x010` -> `+0x40 (64)` | `t78` | 4B / 8 dw | `PrevHiZTex`（上一帧 Reversed-Z Min 深度金字塔，2D Image） |
| slot 0 | `uav` (table) | `s4` | `0x018` -> `+0x60 (96)` | `u9` | 4B / 4 dw | `VisibleMeshletList`：`RWBuffer<uint>`，元素为 `(instanceIdx << 16) \| meshletIdx` |
| slot 0 | `uav` (table) | `s4` | `0x020` -> `+0x80 (128)` | `u8` | 1B / 4 dw | `VisibleCounterBuffer`：`RWByteAddressBuffer`，按桶原子自增计数 |
| slot 1 | `cbv` (root constants) | `s5..s6` | `0x000` | `cb501` | 2 dw | `s5` (移入 `s10`)：`counterStride = s5 & 0x3ffffff`；`s6`：全局 `MegaBuffer` 在 Bindless Heap 中的描述符索引 (`s6 << 5`) |
| slot 0 | `resource_heap` | `s7` (`s[32:33]`) | `0x000` | Bindless Heap | 32B / slot | 全局 Bindless 描述符堆基址（低 4GB 指针，`s33=0`） |

#### 实测 `CullParams` (`t77`, stride = 456B) 字节布局表

| 字节偏移 | 大小 | 类型 | 实测用途与引用 PC |
| :--- | :--- | :--- | :--- |
| `+0x00` | 4B | `uint32` | `BatchJobBaseByteOffset`（在 `MegaBuffer` 中的起始字节偏移，`0048`） |
| `+0x04` | 4B | `uint32` | `DirectMatrixTableBaseByteOffset`（紧凑 48B 矩阵表基址，`0118`） |
| `+0x0C..0x4B` | 64B | `float4x4` | `CurViewMatrix`（相机相对视图矩阵，仅使用前 3 列，`0850..0868`） |
| `+0x4C..0x8B` | 64B | `float4x4` | `CurProjMatrix`（用于实时提取左右上下 4 个 Gribb-Hartmann 视锥平面，`0824..0848`） |
| `+0x8C..0xCB` | 64B | `float4x4` | `PrevViewProjMatrix`（上一帧相机相对投影矩阵，用于 Hi-Z 8 角点重投影，`0a50`） |
| `+0xCC..0xD7` | 12B | `float3` | `CamLocalPos`（相机在当前 32m 扇区内的局部坐标，`01b4`） |
| `+0xD8..0xDB` | 4B | `int16x2` | `PackedCamSectorXY`：`[15:0]=CamSectorX`, `[31:16]=CamSectorY`（有符号 16 位扇区号，`01d4, 01ec`） |
| `+0xDC..0xE7` | 12B | `float3` | `OrthoViewDir`（正交模式下的法线锥测试方向，`1160`） |
| `+0xE8..0xF3` | 12B | `float3` | `PerspectiveCamPos`（透视模式下的相机偏移坐标，`07d0`） |

#### 实测 24-Byte `BatchJob` 结构布局（位于 `MegaBuffer[BatchJobBase + TGID.x * 24]`）

| 偏移 | 字段 | 位域拆解与语义 |
| :--- | :--- | :--- |
| `+0x00` | `dw0` | `[23:0]` = `MeshletBufferHeapIndex`（`<< 5` 查 Bindless Heap）；`[24]` = `ConeCullEnable`；`[25]` = `FrustumCullEnable`；`[26]` = `HiZCullEnable`；`[27]` = `IsOrthoConeTest` |
| `+0x04` | `dw1` | `[23:0]` = `TransformBase`（`bit30=1` 时为 48B 索引，`bit30=0` 时为 16B 对齐字节偏移）；`[29:24]` = `TransformStride / 4`；`[30]` = `IsDirectMatrixMode`；`[31]` = `HasExplicitSectorOffset`（为 1 时从 `instAddr + 0x64` 读显式 32m 扇区号） |
| `+0x08` | `dw2` | 当非蒙皮 (`dw4[31]==0`)：`[23:0]` = `IndirTableBase >> 4`，`[29:24]` = `IndirElemStride / 4`，`[31:30]` = 索引位宽掩码码字 (`0->0xff, 1->0xffff, 2->0xffffff, 3->0xffffffff`)。<br>当蒙皮 (`dw4[31]==1`)：`[23:0]` = `BonePaletteBase >> 4`，`[31:24]` = `BoneBaseOffset[7:0]` |
| `+0x0C` | `dw3` | `[15:0]` = `StartMeshletIndex`；`[31:16]` = `InstanceIndex` |
| `+0x10` | `dw4` | `[19:0]` = `OutputListBaseOffset`；`[29:20]` = `CounterBucketIndex` (10b)；`[31]` = `IsSkinnedJob` |
| `+0x14` | `dw5` | 仅当 `dw4[31]==1` 时读取：`[23:0]` = `SparseBoneRemapBase >> 4`；`[31:24]` = `BoneBaseOffset[15:8]` |

### 3.2 HLSL / 伪代码还原

> **重要实机编译发现**：本着色器 2,111 条指令中，**Frustum 剔除被编译器内联克隆了 2 份**（各 105 条指令，`[0x0814..0x0A28]` 与 `[0x1FCC..0x21E0]`，仅 `v3`/`v15` 寄存器编号互换），**Prev-Frame Hi-Z 剔除被完整克隆了 4 份**（各 350 条指令，`[0x0A50..0x113C]`、`[0x11B4..0x18A0]`、`[0x18BC..0x1FA8]`、`[0x2208..0x28F4]`，0 条指令差异）。以下将公共子过程封装并标注全部对应 PC 区间。

```hlsl
// 3x4 变换矩阵存储布局 (48B, 3 个 float4 行):
// row0 = (AxisX.x, AxisX.y, AxisX.z, Pos.x)
// row1 = (AxisY.x, AxisY.y, AxisY.z, Pos.y)
// row2 = (AxisZ.x, AxisZ.y, AxisZ.z, Pos.z)

bool FrustumCull4Planes(float3 worldCenter, float worldRadius)
{
    // [0x0814..0x0A30] (副本 1) / [0x1FCC..0x21E8] (副本 2)
    if (!(worldRadius > 0.0f)) return false;                    // 081c: v_cmpx_lt_f32 0, v1

    // 将球心变换到相机相对 View Space (CurViewMatrix @ CullParams+0x0C..0x4B)
    float3 viewPos = mul(float4(worldCenter, 1.0f), CurViewMatrix).xyz; // 0894..08ec

    // 从 CurProjMatrix (@ CullParams+0x4C..0x8B) 提取 4 个 Gribb-Hartmann 平面 (Col3 +/- Col0/Col1)
    float4 col0 = float4(P[0][0], P[1][0], P[2][0], P[3][0]);
    float4 col1 = float4(P[0][1], P[1][1], P[2][1], P[3][1]);
    float4 col3 = float4(P[0][3], P[1][3], P[2][3], P[3][3]);

    // 实机特征: 对完整 float4 (含 w/d 分量) 做 rsqrt(dot(p,p)) 归一化, 而非仅 length(p.xyz)
    float4 planes[4] = {
        normalize(col3 + col0), // Left   [0x0870..0x0904]
        normalize(col3 - col0), // Right  [0x0908..0x0968]
        normalize(col3 - col1), // Top    [0x096C..0x09CC]
        normalize(col3 + col1)  // Bottom [0x09D0..0x0A28]
    };

    [unroll]
    for (int i = 0; i < 4; ++i)
    {
        if (dot(float4(viewPos, 1.0f), planes[i]) < -worldRadius)
            return false; // 每平面带 s_cbranch_execz 短路
    }
    return true;
}

bool PrevFrameHiZCull(float3 worldCenter, float worldRadius)
{
    // [0x0A50..0x1144] (副本1) / [0x11B4..0x18A8] (副本2) / [0x18BC..0x1FB0] (副本3) / [0x2208..0x28FC] (副本4)
    float3 bmin = worldCenter - worldRadius;                    // 0a58,0a60,0a6c
    float3 bmax = worldCenter + worldRadius;                    // 0a5c,0a68,0a64

    // === 阶段 1 [0x0A74..0x0C00]: 仅投影 8 角点的 Clip Z 和 W，早筛近平面穿插 ===
    float maxNdcZ = -1.0f;
    float clipW[8];
    // 8 角点 (bmin/bmax 组合) 乘 PrevViewProjMatrix (@ CullParams+0x8C..0xCB)
    for (int c = 0; c < 8; ++c)
    {
        float3 p = Corner(bmin, bmax, c);
        float z = dot(float4(p, 1.0f), PrevVP_Col2);
        float w = dot(float4(p, 1.0f), PrevVP_Col3);
        clipW[c] = w;
        // Reversed-Z: 若 z > w (位于近平面前方或相机后方 w<=0), 钳位为 1.0
        float ndcZ = (z <= w) ? (z * rcp(w)) : 1.0f;            // 0b20..0bec
        maxNdcZ = max(maxNdcZ, ndcZ);
    }
    if (!(maxNdcZ < 1.0f))                                      // 0bfc..0c00: v_cmpx_gt_f32 1.0, maxNdcZ
        return true; // 触碰近平面，直接判可见，跳过全部 XY 投影与纹理采样

    // === 阶段 2 [0x0C04..0x0E68]: 复用 clipW 投影 8 角点 XY 并选择自适应 4x4/2x2 Mip ===
    float2 ndcMin = float2( 1.0f,  1.0f);
    float2 ndcMax = float2(-1.0f, -1.0f);
    for (int c = 0; c < 8; ++c)
    {
        float3 p = Corner(bmin, bmax, c);
        float invW = rcp(clipW[c]);
        float2 ndc = float2(dot(float4(p,1), PrevVP_Col0), dot(float4(p,1), PrevVP_Col1)) * invW;
        ndcMin = min(ndcMin, ndc);                              // 0d50..0df0: v_min3_f32(..., 1.0, ...)
        ndcMax = max(ndcMax, ndc);                              // 0d64..0dfc: v_max3_f32(..., -1.0, ...)
    }

    // NDC [-1,1] -> Screen UV [0,1] (Y 翻转)
    float uMin = ndcMin.x *  0.5f + 0.5f, uMax = ndcMax.x *  0.5f + 0.5f; // 0e10,0e18
    float vMin = ndcMax.y * -0.5f + 0.5f, vMax = ndcMin.y * -0.5f + 0.5f; // 0de8,0e08

    // 读取全分辨率视口尺寸 (t16 + 0x44)，推算 2 的幂 Hi-Z Mip0 尺寸:
    // hiz0 = exp2(floor(log2(ViewportSize * 0.5)))
    float2 vpSize = ViewportData.ViewportSize;                  // 0ca4: s_buffer_load_dwordx2 +68
    float2 hiz0 = exp2(floor(log2(vpSize * 0.5f)));             // 0d44..0e20

    float pxMin = floor(uMin * hiz0.x), pxMax = ceil(uMax * hiz0.x); // 0e24..0e38
    float pyMin = floor(vMin * hiz0.y), pyMax = ceil(vMax * hiz0.y); // 0e2c..0e40

    float span    = max(pxMax - pxMin, pyMax - pyMin);          // 0e44..0e4c
    float mipBase = max(0.0f, ceil(log2(span)) - 1.0f);         // 0e50..0e5c (2x2 覆盖 Mip)
    float mip     = max(0.0f, mipBase - 1.0f);                  // 0e60..0e64 (优先尝试更精细 1 级的 4x4 Mip)

    // [0x0E68..0x0F08] 计算该 Mip 下的整型纹素跨度 (dx, dy)，若跨边界超过 4 则回退到 mipBase
    float scale = exp2(-mip);
    int tx0 = (int)floor(pxMin * scale), tx1 = (int)ceil(pxMax * scale);
    int ty0 = (int)floor(pyMin * scale), ty1 = (int)ceil(pyMax * scale);
    int dx = tx1 - tx0, dy = ty1 - ty0;

    if (dx > 4 || dy > 4)                                       // 0ea8..0f08
    {
        mip = mipBase;
        scale = exp2(-mip);
        tx0 = (int)floor(pxMin * scale); tx1 = (int)ceil(pxMax * scale);
        ty0 = (int)floor(pyMin * scale); ty1 = (int)ceil(pyMax * scale);
        dx = tx1 - tx0; dy = ty1 - ty0;
    }

    // === 阶段 3 [0x0F0C..0x1144]: 按需发射 1~4 次 Gather4 (最多 4x4=16 纹素精确边界掩码 Min) ===
    float2 invMipDims = rcp(floor(hiz0 * scale));               // 0f0c..0f44
    float2 uv0 = (float2(tx0, ty0) + 0.5f) * invMipDims;        // 0f1c..0f54
    float hizMinZ = 1.0f;

    // 4 个 2x2 象限按 (dx, dy) 条件发射；Sampler 为 CLAMP_BORDER (0.0)，越界返回 0.0 保守放行
    // Gather4 通道映射: W=(0,0), Z=(1,0), Y=(1,1), X=(0,1)
    if (dx > 0 && dy > 0)                                       // 0f58..0fc4: image_gather4_l (offset 0,0)
    {
        float4 g = PrevHiZTex.GatherRed(BorderZeroSampler, uv0, mip);
        float z00 = g.w;
        float z10 = (dx > 1)            ? g.z : 1.0f;
        float z11 = (dx > 1 && dy > 1)  ? g.y : 1.0f;
        float z01 = (dy > 1)            ? g.x : 1.0f;
        hizMinZ = min(hizMinZ, min(min(z01, z11), min(z10, z00)));
    }
    if (dx > 2 && dy > 0)                                       // 0fc8..1044: image_gather4_l_o (offset +2,0 -> v14=0x002)
    {
        float4 g = PrevHiZTex.GatherRed(BorderZeroSampler, uv0, int2(2, 0), mip);
        float z20 = g.w;
        float z30 = (dx > 3)            ? g.z : hizMinZ;
        float z31 = (dx > 3 && dy > 1)  ? g.y : hizMinZ;
        float z21 = (dy > 1)            ? g.x : hizMinZ;
        hizMinZ = min(hizMinZ, min(min(z21, z31), min(z30, z20)));
    }
    if (dx > 0 && dy > 2)                                       // 1048..10c0: image_gather4_l_o (offset 0,+2 -> v14=0x200)
    {
        float4 g = PrevHiZTex.GatherRed(BorderZeroSampler, uv0, int2(0, 2), mip);
        float z02 = g.w;
        float z12 = (dx > 1)            ? g.z : hizMinZ;
        float z13 = (dx > 1 && dy > 3)  ? g.y : hizMinZ;
        float z03 = (dy > 3)            ? g.x : hizMinZ;
        hizMinZ = min(hizMinZ, min(min(z03, z13), min(z12, z02)));
    }
    if (dx > 2 && dy > 2)                                       // 10c4..1134: image_gather4_l_o (offset +2,+2 -> v14=0x202)
    {
        float4 g = PrevHiZTex.GatherRed(BorderZeroSampler, uv0, int2(2, 2), mip);
        float z22 = g.w;
        float z32 = (dx > 3)            ? g.z : hizMinZ;
        float z33 = (dx > 3 && dy > 3)  ? g.y : hizMinZ;
        float z23 = (dy > 3)            ? g.x : hizMinZ;
        hizMinZ = min(hizMinZ, min(min(z23, z33), min(z32, z22)));
    }

    // Reversed-Z 可见判定: 包围盒最近深度 maxNdcZ >= Hi-Z 最远深度 hizMinZ
    return (maxNdcZ >= hizMinZ);                                // 1138..113c
}

[numthreads(64, 1, 1)]
void CS_BatchCullMeshlets_Prev(uint GTid : SV_GroupThreadID, uint Gid : SV_GroupID)
{
    // [0x0000..0x0114] 读取 24B BatchJob 并解码非蒙皮/蒙皮元数据
    ByteAddressBuffer MegaBuf = ResourceHeap[cb501_MegaBufHeapIdx]; // 002c..0034
    uint jobAddr = CullParams.BatchJobBaseByteOffset + Gid * 24u;   // 0030,0054
    uint dw0 = MegaBuf.Load(jobAddr + 0);
    uint dw1 = MegaBuf.Load(jobAddr + 4);
    uint dw2 = MegaBuf.Load(jobAddr + 8);
    uint dw3 = MegaBuf.Load(jobAddr + 12);
    uint dw4 = MegaBuf.Load(jobAddr + 16);

    bool isSkinned = ((int)dw4 < 0);                            // 0074: s_cmp_gt_i32 s35, -1
    uint indirElemStride = 0, indirMask = 0;
    uint bonePaletteBase = (dw2 & 0xffffffu) << 4;              // 0094,0104
    uint sparseBoneBase = 0, boneBaseOff = 0;
    if (!isSkinned)                                             // 009c..00b0
    {
        indirElemStride = ((dw2 >> 24) & 0x3fu) * 4u;           // s16 = (dw2 >> 22) & 0xfc
        // RDNA2 位宽掩码免查表生成: dw2[31:30] -> 0xff / 0xffff / 0xffffff / 0xffffffff
        indirMask = 0xffffffffu >> (24u & ~(dw2 >> 27));        // 009c,00a4,00ac
    }
    else                                                        // 00b4..00e4
    {
        uint dw5 = MegaBuf.Load(jobAddr + 20);
        sparseBoneBase = (dw5 & 0xffffffu) << 4;
        boneBaseOff    = ((dw5 >> 24) << 8) | (dw2 >> 24);      // 16-bit 拼接骨骼基准偏移
    }

    uint meshletHeapIdx  = dw0 & 0xffffffu;
    uint cullFlags       = dw0 >> 24;                           // b0=Cone, b1=Frustum, b2=HiZ, b3=Ortho
    uint instanceIdx     = dw3 >> 16;
    uint meshletIdx      = (dw3 & 0xffffu) + GTid;
    uint outListBase     = dw4 & 0xfffffu;
    uint counterBucket   = (dw4 >> 20) & 0x3ffu;

    // [0x0110..0x02BC] 加载 3x4 实例世界矩阵并转换到 32m 整数扇区 Camera-Relative 坐标
    float4 M0, M1, M2;
    if ((dw1 >> 30) & 1u)                                       // 0118..017c: 紧凑 48B 矩阵表直读 (已相机相对)
    {
        uint mAddr = CullParams.DirectMatrixTableBaseByteOffset + (dw1 & 0xffffffu) * 48u;
        LoadMatrix3x4(MegaBuf, mAddr, M0, M1, M2);
    }
    else                                                        // 0180..02bc: 步进实例表 + 32m 大世界防抖转换
    {
        uint resolvedInst = instanceIdx;
        if (indirElemStride != 0u)                              // 0180..01a0: 可选实例间接表
            resolvedInst = MegaBuf.Load(bonePaletteBase + instanceIdx * indirElemStride) & indirMask;

        uint instStride = ((dw1 >> 24) & 0x3fu) * 4u;
        uint instAddr   = ((dw1 & 0xffffffu) << 4) + resolvedInst * instStride;
        LoadMatrix3x4(MegaBuf, instAddr, M0, M1, M2);

        // 相机局部位置与 16-bit 有符号扇区坐标 (CullParams+0xCC..0xDB)
        int camSecX = (int16)(CullParams.PackedCamSectorXY & 0xffff);
        int camSecY = (int16)(CullParams.PackedCamSectorXY >> 16);
        M0.w -= CullParams.CamLocalPos.x;
        M1.w -= CullParams.CamLocalPos.y;
        M2.w -= CullParams.CamLocalPos.z;

        if (((dw1 >> 31) & 1u) == 0u)                           // 01fc..024c: 世界坐标自动按 32m 切分扇区
        {
            // 实测常量: 0x3d000000 = 0.03125f (1/32), 0xc2000000 = -32f, 0x42000000 = 32f
            float secX = trunc(origTx * 0.03125f);
            float secY = trunc(origTy * 0.03125f);
            M0.w = (M0.w - 32.0f * secX) + 32.0f * (secX - float(camSecX));
            M1.w = (M1.w - 32.0f * secY) + 32.0f * (secY - float(camSecY));
        }
        else                                                    // 0250..028c: 读取对象 +0x64 处显式扇区号
        {
            uint packedObjSec = MegaBuf.Load(instAddr + 0x64);
            int objSecX = (int16)(packedObjSec & 0xffff);
            int objSecY = (int16)(packedObjSec >> 16);
            M0.w += float((objSecX - camSecX) << 5);            // * 32.0m
            M1.w += float((objSecY - camSecY) << 5);
        }
    }

    // [0x02C0..0x0320] 越界检查，读取 Meshlet Descriptor dw0 (高 16 位为 FP16 半径)
    ByteAddressBuffer MeshletBuf = ResourceHeap[meshletHeapIdx];
    uint hdr0 = MeshletBuf.Load(0);
    if (meshletIdx >= (hdr0 & 0x1ffffu)) return;                // 02f8..0304

    uint descAddr = 12u + meshletIdx * 16u;
    uint descDw0  = MeshletBuf.Load(descAddr + 0);              // 0314

    // [0x0324..0x0594] 蒙皮分支: 单刚体骨骼矩阵拼接 / 多骨骼软蒙皮直接跳过剔除发射
    bool forceEmitSoftSkinned = false;
    if (isSkinned)
    {
        int boneIdx;
        if (hdr0 & 0x20000000u)                                 // 0330,0394: 全网格单刚体骨骼标志
            boneIdx = (int)((hdr0 >> 17) & 0xfffu);
        else                                                    // 0340..0390: 读尾部每 Meshlet int16 骨骼号
        {
            uint hdr1 = MeshletBuf.Load(4), hdr2 = MeshletBuf.Load(8);
            uint boneTableBase = ((hdr0 & 0x1ffffu) * 16u | 12u) + hdr1 * 4u + hdr2 * 2u;
            boneIdx = LoadInt16Unaligned(MeshletBuf, boneTableBase + meshletIdx * 2u);
        }

        if (boneIdx < 0)                                        // 03a8..03ac: 多骨骼软蒙皮 (-1)
            forceEmitSoftSkinned = true;
        else
        {
            uint bIdx = (uint)boneIdx;
            if (sparseBoneBase != 0u && sparseBoneBase != 0xffffffffu) // 03cc..0434: 16-bit 稀疏位图 + Popcount 重映射
            {
                uint gIdx = bIdx + boneBaseOff;
                uint entry = MegaBuf.Load(sparseBoneBase + ((gIdx >> 4) & 0xffu) * 4u);
                uint bit = 1u << (gIdx & 15u);
                uint highBits = gIdx & 0xfffff000u;
                if ((entry & 0xffffu) & bit)
                {
                    uint prefix = entry >> 16;
                    uint rank = countbits((entry & 0xffffu) & (bit - 1u));
                    bIdx = highBits | (prefix + rank + 1u);
                }
                else bIdx = highBits;                           // 未激活骨骼映射至槽 0 (单位矩阵)
            }
            // [0x0438..0x0530] 加载 48B 骨骼矩阵并与实例矩阵 M 做 3x4 * 3x4 合成
            float4 B0, B1, B2;
            LoadMatrix3x4(MegaBuf, bonePaletteBase + bIdx * 48u, B0, B1, B2);
            MulMatrix3x4(B0, B1, B2, M0, M1, M2);
        }
    }

    if (forceEmitSoftSkinned)                                   // 0534..0594: 软蒙皮无条件原子发射并退出
    {
        uint slot;
        VisibleCounterBuffer.InterlockedAdd(counterBucket * (cb501_CounterStride & 0x3ffffffu), 1u, slot);
        VisibleMeshletList[outListBase + slot] = (instanceIdx << 16) | meshletIdx;
        return;
    }

    // [0x059C..0x05AC] 若 Cone/Frustum/HiZ 三个开关全为 0，直接跳过解码与剔除
    bool visible = true;
    if ((cullFlags & 0x7u) != 0u)
    {
        // [0x05B0..0x0678] 读取 descDw2, descDw3，解码 18-bit 八面体法线锥
        uint descDw2 = MeshletBuf.Load(descAddr + 8);
        uint descDw3 = MeshletBuf.Load(descAddr + 12);

        bool hasCone = false;
        float3 localConeAxis = 0;
        float coneCutoff = 0;
        if ((descDw3 >> 14) != 0u)                              // 05d4..05dc: 高 18 位全 0 表示不可剔除
        {
            // 实测常量: 0x3d020821 = 2.0f / 63.0f = 0.0317460336f
            float ox = float((descDw3 >> 14) & 63u) * 0.0317460336f - 1.0f;
            float oy = float((descDw3 >> 20) & 63u) * 0.0317460336f - 1.0f;
            float oz = 1.0f - abs(ox) - abs(oy);
            float t  = saturate(-oz);                           // 0620: v_max_f32_e64 -oz, -oz clamp
            float nx = ox + (ox >= 0.0f ? -t : t);
            float ny = oy + (oy >= 0.0f ? -t : t);
            localConeAxis = normalize(float3(nx, ny, oz));
            coneCutoff    = float(descDw3 >> 26) * 0.0317460336f - 1.0f; // = -sin(halfAngle)
            hasCone = true;
        }

        // [0x067C..0x074C] 解码 12x3-bit + 4-bit 指数包围球中心与 FP16 半径
        uint exp4 = descDw2 >> 28;
        float extent = float(1u << (exp4 + 7u));                // 0694,06ac,06c8: 2^(exp4+7) in [128 .. 4194304]
        // 实测常量: 0x3a000801 = 2.0f / 4095.0f = 0.0004884005175f
        float step = extent * 0.0004884005175f;                 // 06dc
        float3 localCenter = float3(
            float(descDw2 & 0xfffu),
            float((descDw2 >> 12) & 0xfffu),
            float(descDw3 & 0xfffu)
        ) * step - extent;                                      // 06f4..0704

        float3 worldCenter = localCenter.x * M0.xyz + localCenter.y * M1.xyz + localCenter.z * M2.xyz + float3(M0.w, M1.w, M2.w);
        float maxScale = max(max(length(M0.xyz), length(M1.xyz)), length(M2.xyz)); // 0688..0728
        // 073c: v_fma_mix_f32 单指令完成 f16_to_f32(descDw0 >> 16) * maxScale
        float worldRadius = maxScale * f16tof32(descDw0 >> 16);

        // [0x0750..0x2918] 三级剔除状态机 (Cone -> Frustum -> Prev-Frame Hi-Z)
        if (visible && (cullFlags & 1u) && hasCone)             // 0774..0810 / 1160..1188
        {
            float3 worldAxis = normalize(localConeAxis.x * M0.xyz + localConeAxis.y * M1.xyz + localConeAxis.z * M2.xyz);
            if ((cullFlags & 8u) == 0u)                         // 透视背面锥测试 [0x07D0..0x0810]
            {
                float3 toCenter = worldCenter - CullParams.PerspectiveCamPos;
                visible = dot(toCenter, worldAxis) < (worldRadius - coneCutoff * length(toCenter));
            }
            else                                                // 正交背面锥测试 [0x1160..0x1180]
            {
                visible = dot(CullParams.OrthoViewDir, worldAxis) > coneCutoff;
            }
        }
        if (visible && (cullFlags & 2u))                        // 视锥 4 平面测试
            visible = FrustumCull4Planes(worldCenter, worldRadius);
        if (visible && (cullFlags & 4u))                        // 上一帧 4x4 Hi-Z 遮挡测试
            visible = PrevFrameHiZCull(worldCenter, worldRadius);
    }

    // [0x2918..0x2974] 存活 Meshlet 原子计数并追加到可见队列
    if (visible)
    {
        uint slot;
        VisibleCounterBuffer.InterlockedAdd(counterBucket * (cb501_CounterStride & 0x3ffffffu), 1u, slot);
        VisibleMeshletList[outListBase + slot] = (instanceIdx << 16) | meshletIdx;
    }
}
```

### 3.3 RDNA2 底层指令级非常规技巧解析

1. **`v_fma_mix_f32 v1, v20, v1, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]` 零开销 FP16 半径解包**：`op_sel_hi:[0,1,0]` 指定源操作数 1 为 FP16、`op_sel:[0,1,0]` 选取 `v1[31:16]`，一条单周期指令同时完成 FP16 抽取、FP16->FP32 转换与 `maxScale * radius` 乘法，完全省去移位与 `v_cvt_f32_f16`。
2. **`v_and_b32_sdwa ... src0_sel:WORD_0` + `v_bcnt_u32_b32` 稀疏骨骼表 Popcount 重映射 (`0404..0430`)**：利用 RDNA2 SDWA 子字选择器直接截取 32-bit 表项低 16 位位图（无需先掩码 `0xffff`），搭配 `v_bcnt_u32_b32` 硬件种群计数指令 5 条指令完成 `O(1)` 稀疏骨骼索引压缩查找。
3. **`CLAMP_BORDER` + `TRANS_BLACK (0.0)` 的 Reversed-Z 越界安全设计 (`0f60..0f74`)**：Hi-Z 采样器故意采用 `CLAMP_BORDER` 配合边框色 `0.0`（而非 `CLAMP_LAST_TEXEL`）。在 Reversed-Z 中，`0.0` 代表无穷远深度，当包围盒投影越出屏幕边界采到 Border 时，`min(hiz, 0.0) == 0.0` 自动使 `maxNdcZ >= 0.0` 恒成立，以零分支代价保证屏幕边缘物体绝不被误剔除。
4. **两阶段延迟 XY 投影 + 自适应 4x4/2x2 `image_gather4_l_o`**：先算 8 角点 `(z, w)` 过滤近平面穿插体，仅存活 lane 再复用已算好的 8 个 `clipW` 计算 XY；Mip 选择先试探比 2x2 更细 1 级的 4x4 级别（面积精度提高 4 倍），仅在跨界导致 `dx > 4 || dy > 4` 时回退；4 个 2x2 象限利用 RDNA2 即时纹素偏移编码 `v14 = 0x002 / 0x200 / 0x202`（`bits[5:0]=off_x, bits[13:8]=off_y`）按需发射，未覆盖象限被 `s_cbranch_execz` 整体跳过。
5. **无分支位宽掩码公式 `0xffffffff >> (24 & ~(dw2 >> 27))` (`009c..00ac`)**：3 条 SALU 指令把 2-bit 索引字节宽度码字 `0/1/2/3` 直接映射为 `0xff / 0xffff / 0xffffff / 0xffffffff`，零查表、零分支。
6. **实机尾复制膨胀现象**：由于 3 个动态 `cullFlags` 位采用嵌套分支结构，LLVM 对 `FrustumCull` 复制 2 份、`HiZCull` 复制 4 份（共占 1,610 / 2,111 条指令，占比 76.3%），以增大 I-Cache 体积换取了每条分支路径完全无二次标志判断的直通执行流。

---

## 4. `cable:MSTS_VS_PNTri_403d452f_Wrapped`

### 4.1 元信息与 Root Signature / Resource 槽位映射

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `cable:MSTS_VS_PNTri_403d452f_Wrapped` |
| 管线阶段 / Wave / 线程组 | `CS` / `Wave64` / `[numthreads(64, 1, 1)]`（Phase A 每线程 1 顶点，Phase B 每线程 1 三角形；每组处理 1 个 Meshlet） |
| 代码区间 / 指令数 / 常量池 | `0x168..0x10c4` (3,932B) / `732` 条指令 / `0` 坏字 / `0B` 常量池 |
| LDS 实测布局与总量 | **13,824 字节 (`0x3600`, 13.5 KB)**，按 128 顶点 SoA 数组排布（详见 4.3 节） |
| 系统 SGPR / VGPR | `s13 = TGID.x`（组内相对 Meshlet 号，`meshletIdx = cb502[1] + s13`），`v0 = GTid.x` |

| Root 槽位 | 类型 | SGPR | `tbl_off` (dw -> byte) | 寄存器编号 | Stride | 实测语义与访问字节偏移 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 0 | `srv` (table) | `s4` | `0x068` -> `+0x1A0` | `t67` | 1B | **`MSTS_TessLUT`**：`0x00000..0x7FFFF` 为双 256KB 细分方案查找表（`bit16=1` 对应本 Shader 使用的后半 256KB），`0x80000+` 为变长 Sub-Patch 拓扑压缩流 |
| slot 0 | `srv` (table) | `s4` | `0x0F8` -> `+0x3E0` | `t214` | 8B | `MaterialWindFlagTable`：按 `(t8[matId*48] >> 16) * 8` 读 float，为 `0.0` 时跳过风摆 |
| slot 0 | `srv` (table) | `s4` | `0x190` -> `+0x640` | `t13` | 2044B | `GlobalTessSettings`：`+0x368` = `float2(tessScale, maxTessFactor)`，`+0x3B0` = `float3 WorldOriginOffset` |
| slot 0 | `srv` (table) | `s4` | `0x1B8` -> `+0x6E0` | `t14` | 2048B | `GlobalFrameCableParams`：`+0xCC`=`pixelWidthScale`，`+0xD0`=`radiusScale`，`+0xD4`=`opacityScale`，`+0xD8`=`alphaScale`，`+0xDC..0xEB`=`CurWind(phaseXY,ampXY)`，`+0x11C..0x12B`=`PrevWind(phaseXY,ampXY)` |
| slot 0 | `srv` (table) | `s4` | `0x2C8` -> `+0xB20` | `t8` | 48B | `MaterialTable`：按 `t10[0x14] * 48` 索引，高 16 位为风摆表索引 |
| slot 0 | `uav` (table) | `s4` | `0x5D0` -> `+0x1740` | `u7` | 4B | **`MSTS_WorkQueue`** (`RWBuffer<uint>`)：写入 32-bit Sub-Patch Work Item |
| slot 0 | `uav` (table) | `s4` | `0x5D8` -> `+0x1760` | `u6` | 4B | **`MSTS_TierCounters`** (`RWBuffer<uint>`)：每 Batch 占 6 DWORD (`batchId * 6 + tier`) |
| slot 1 | `srv` (table) | `s5` (`s14`) | `0x000` -> `+0x00` | `t10` | 68B | `DrawMetadata`：`+0x14 (20)` = `uint32 materialId` |
| slot 1 | `srv` (table) | `s5` (`s14`) | `0x008` -> `+0x20` | `t66` | 1B | `MeshletBuffer`（12B 头 + 16B 描述符 + 图元区 + 顶点重映射区） |
| slot 1 | `srv` (table) | `s5` (`s14`) | `0x010` -> `+0x40` | `t17` | 288B | `ViewportData`：`+0x48 (72)` = `float ViewportHeight` |
| slot 1 | `srv` (table) | `s5` (`s14`) | `0x018` -> `+0x60` | `t3` | 64B | `InstanceTransforms`：`+0x00..0x3F` = `CurWorld4x4`，`+0x40..0x7F` = `PrevWorld4x4` |
| slot 1 | `cbv` (table) | `s5` (`s14`) | `0x020` -> `+0x80` | `cb0` | - | `ViewConstants`：`+0x54`=`curProjScaleY`，`+0xA0..0xAC`=`CamForward`，`+0xC0..0xCC`=`CamPos`，`+0x134`=`prevProjScaleY` |
| slot 1 | `cbv` (table) | `s5` (`s14`) | `0x028` -> `+0xA0` | `cb25` | - | `FadeConstants`：`+0x00` = `float fadeDistance` |
| slot 2 | `cbv` (table) | `s6` | `0x000` -> `+0x00` | `cb4` | - | `CableMatParams` (64B)：`+0x00`=`radiusMult`，`+0x04`=`alphaMult`，`+0x08`=`windStrength`，`+0x10..0x1B`=`colorA`，`+0x20..0x2B`=`colorB`，`+0x30`=`uvVScale`，`+0x34..0x3B`=`matParamXY` |
| slot 3 | `srv` (root desc) | `s7..s8` | `0x000` | `t1` | 1B | `RawVertexBuffer`（64-bit 虚拟地址在 Shader 内合成 `SQ_BUF_RSRC`：`W1 \|= 0x10000`, `W2 = -1`, `W3 = 0x11014fac`；头部 `+0x00..0x13` 存 5 条属性流描述符） |
| slot 4 | `cbv` (root const) | `s9..s11` | `0x000` | `cb502` | 3 dw | `s9` = `packedQueueConfig`（`[7:0]=batchId`, `[12:8]=log2MaxBatches`, `[19:14]=tier0CapShift`, `[25:20]=tier1CapShift`, `[31:26]=tier2CapShift`）；`s10` = `startMeshletIndex` |

### 4.2 HLSL / 伪代码还原

```hlsl
// [0x07BC..0x089C] 13.5KB SoA 共享内存布局 (支持最大 128 顶点/Meshlet)
groupshared float4 gs_PrevPos[128];     // LDS 0x0000..0x07FF (stride 16)
groupshared float2 gs_UV[128];          // LDS 0x0800..0x0BFF (stride 8)
groupshared float2 gs_EdgeParam[128];   // LDS 0x0C00..0x0FFF (stride 8)
groupshared float3 gs_Tangent[128];     // LDS 0x1000..0x15FF (stride 12)
groupshared float3 gs_Normal[128];      // LDS 0x1600..0x1BFF (stride 12)
groupshared float3 gs_Side[128];        // LDS 0x1C00..0x21FF (stride 12)
groupshared float2 gs_MatParam[128];    // LDS 0x2200..0x25FF (stride 8)
groupshared float4 gs_ColorAlpha[128];  // LDS 0x2600..0x2DFF (stride 16)
groupshared float4 gs_CurPosRad[128];   // LDS 0x2E00..0x35FF (stride 16) -> Phase B 唯一读取的数组!

// 通用顶点流地址解码 [0x0144..0x0298]:
// desc[3:0] = FormatEnum (6=RGBA8_UNORM, 7=RGB10A2_UNORM), desc[8:5]*4 = Stride, desc[31:9]*4 = BaseOff
uint CalcStreamAddr(uint desc, uint vertIdx) { return ((desc >> 3) & 60u) * vertIdx + ((desc >> 7) & 0x1fffffcu); }

// 双层正弦悬链线风摆 [0x0394..0x0414] (当前帧) & [0x0544..0x05C4] (上一帧)
// 实测常量: 0.15915494 = 1.0 / (2 * PI), RDNA2 v_sin_f32 以 [0,1] 为一周期
void ApplyCableWindSway(inout float3 pos, float2 windPhaseIn, float windAmp, float windStr, float4 wp)
{
    float2 ph = windPhaseIn + wp.xy;
    ph = ph - trunc(ph);
    float2 ang = (windStr * wp.zw) * sin(2.0f * PI * ph);       // 03b8..03d4
    float2 sway = sin(ang);                                     // 03d8..03fc: v_mul(0.15915494) + frac + v_sin_f32
    pos.x += sway.x * windAmp;                                  // 040c
    pos.y += sway.y * windAmp;                                  // 0404
    pos.z += (sway.x * sway.x + sway.y * sway.y) * windAmp;     // 0400,0408,0410: 二次抛物线 Z 抬升保持绳长
}

[numthreads(64, 1, 1)]
void cable_MSTS_VS_PNTri(uint GTid : SV_GroupThreadID, uint Gid : SV_GroupID)
{
    // [0x0000..0x00A4] 加载 Meshlet 头与 8B 拓扑描述符 (dw0, dw1)
    uint meshletIdx = cb502_StartMeshletIdx + Gid;              // 001c
    uint hdr0 = MeshletBuf.Load(0), hdr1 = MeshletBuf.Load(4);  // 0064
    uint descDw0 = MeshletBuf.Load(12u + meshletIdx * 16u);     // 005c
    uint descDw1 = MeshletBuf.Load(16u + meshletIdx * 16u);

    uint vertCount = (descDw0 & 0x7fu) + 1u;                    // 0070,0094
    uint primCount = ((descDw0 >> 7) & 0x7fu) + 1u;             // 0088,08b0
    uint primBase  = ((hdr0 & 0x1ffffu) << 4) | 12u;            // 0078,0080,009c
    uint primStart = ((descDw0 << 1) & 0x10000u) | (descDw1 >> 16);

    // =========================================================================
    // Phase A [0x00A0..0x08A4]: 顶点拉取 + Cable 风摆 + 亚像素抗锯齿膨胀 -> 写入 LDS
    // =========================================================================
    if (GTid < vertCount)
    {
        // [0x00A8..0x0180] 读取 uint16 顶点重映射索引
        uint vertRemapStart = ((descDw0 << 2) & 0x10000u) | (descDw1 & 0xffffu);
        uint vertIdx = LoadUint16Unaligned(MeshletBuf, primBase + hdr1 * 4u + (vertRemapStart + GTid) * 2u);

        // [0x00FC..0x02B4] 按 RawVertexBuffer 头部 5 个流描述符动态拉取 5 条属性流
        uint sdPos = RawVB.Load(0), sdCol = RawVB.Load(4), sdTan = RawVB.Load(8), sdRad = RawVB.Load(12), sdUV = RawVB.Load(16);
        float3 inPos = RawVB.Load3(CalcStreamAddr(sdPos, vertIdx));
        float3 inTan = ((sdTan & 15u) == 7u) ? LoadRGB10A2Unorm(RawVB, CalcStreamAddr(sdTan, vertIdx))
                                             : RawVB.Load3(CalcStreamAddr(sdTan, vertIdx));
        float4 inCol = ((sdCol & 15u) == 6u) ? LoadRGBA8Unorm(RawVB, CalcStreamAddr(sdCol, vertIdx))
                                             : float4(RawVB.Load2(CalcStreamAddr(sdCol, vertIdx)), 0, RawVB.Load(CalcStreamAddr(sdCol, vertIdx) + 12));
        float2 inRadWind = RawVB.Load2(CalcStreamAddr(sdRad, vertIdx)); // x = signedRadius, y = windAmp
        float2 inUV      = RawVB.Load2(CalcStreamAddr(sdUV,  vertIdx));

        // [0x029C..0x038C] 当前帧世界变换、切线归一化、半径/符号拆解
        float3 curPos = mul(float4(inPos, 1.0f), CurWorld4x4).xyz;
        float3 localTan = normalize(inTan);
        float3 curTan = mul(localTan, (float3x3)CurWorld4x4);
        float  physRadius = cb4.radiusMult * t14.radiusScale * abs(inRadWind.x); // 031c,0374
        float  sideSign   = (inRadWind.x > 0.0f) ? 1.0f : -1.0f;                 // 0370,0384

        uint windFlagIdx = t8[t10.materialId].packed >> 16;
        bool enableWind  = (t214[windFlagIdx].flag != 0.0f);                     // 02b8,02f0

        // [0x0390..0x0414] 当前帧风摆变形
        if (enableWind)
            ApplyCableWindSway(curPos, inCol.xy, inRadWind.y, cb4.windStrength, t14.CurWind);

        // [0x0414..0x053C] 当前帧亚像素屏幕空间自适应膨胀 (同时变换上一帧 PrevWorld)
        float3 prevPos = mul(float4(inPos, 1.0f), PrevWorld4x4).xyz;
        float3 prevTan = mul(localTan, (float3x3)PrevWorld4x4);

        float3 curSide = normalize(cross(curPos, curTan));      // 0428..0504: 垂直于视线与电缆切线
        // 实测常量: 0x3c23d70a = 0.01f, 0x322bcc77 = 1e-8f
        float  curDepth = max(0.01f, -dot(curPos, cb0.CamForward));
        float  curPxPerMeter = (t14.pixelWidthScale * cb0.curProjScaleY) / curDepth;
        float  curRadPx = physRadius * curPxPerMeter;
        float  curExpand = (curRadPx + 0.5f * saturate(curRadPx)) / max(curPxPerMeter, 1e-8f); // 04ec..0524
        curPos += curSide * (curExpand * sideSign);             // 052c..053c

        // [0x0540..0x05C4] 上一帧风摆变形 (供 TAA / Motion Vector)
        if (enableWind)
            ApplyCableWindSway(prevPos, inCol.xy, inRadWind.y, cb4.windStrength, t14.PrevWind);

        // [0x05C4..0x0830] 上一帧膨胀 + 距离淡出 Coverage Alpha + 重建朝向相机的法线
        float3 prevSide = normalize(cross(prevPos, prevTan));
        float  prevDepth = max(0.01f, -dot(prevPos, cb0.CamForward));
        float  prevPxPerMeter = (t14.pixelWidthScale * cb0.prevProjScaleY) / prevDepth;
        float  prevRadPx = physRadius * prevPxPerMeter;
        float  prevExpand = (prevRadPx + 0.5f * saturate(prevRadPx)) / max(prevPxPerMeter, 1e-8f);
        prevPos += prevSide * (prevExpand * sideSign);          // 07b8,0820,0824

        // 距离淡出: 1 - smoothstep(0.1 * fadeDist, 0.75 * fadeDist, length(curPos))
        // 实测常量: 0xbdcccccd = -0.1f, 0x3f266666 = 0.65f, 0x40400000 = 3.0f
        float fadeT = saturate((length(curPos) - 0.1f * cb25.fadeDistance) / (0.65f * cb25.fadeDistance));
        float smoothFade = 1.0f - fadeT * fadeT * (3.0f - 2.0f * fadeT);        // 0710..0730
        float curDepthPost = -dot(curPos, cb0.CamForward);
        float minPixelRad = curDepthPost / (t17.ViewportHeight * cb0.curProjScaleY);
        float coverage = physRadius / max(minPixelRad, physRadius);             // 06c8,06fc,071c,0758
        float finalAlpha = max(0.5f * smoothFade, t14.alphaScale * max(cb4.alphaMult * t14.opacityScale * smoothFade, coverage));

        float3 curSidePost = normalize(cross(curPos, curTan));
        float3 curNormal   = normalize(cross(curSidePost, curTan));             // 06cc..0830
        float3 vertColor   = lerp(cb4.colorA, cb4.colorB, inCol.w);             // 07a8..07cc
        float2 outUV       = float2((inRadWind.x / abs(inRadWind.x)) * inUV.x, cb4.uvVScale * inUV.y);

        // [0x0834..0x089C] 写出全部 9 个 SoA LDS 数组 (共 13.5KB)
        gs_PrevPos[GTid]    = float4(prevPos, 1.0f);
        gs_UV[GTid]         = outUV;
        gs_EdgeParam[GTid]  = float2(prevRadPx * sideSign, prevRadPx);
        gs_Tangent[GTid]    = curTan;
        gs_Normal[GTid]     = curNormal;
        gs_Side[GTid]       = curSidePost;
        gs_MatParam[GTid]   = cb4.matParamXY;
        gs_ColorAlpha[GTid] = float4(vertColor, finalAlpha);
        gs_CurPosRad[GTid]  = float4(curPos, physRadius);
    }

    GroupMemoryBarrierWithGroupSync();                          // 08a8..08ac: s_waitcnt lgkmcnt(0) + s_barrier

    // =========================================================================
    // Phase B [0x08B0..0x0F58]: 每三角形计算细分因子 -> 查 512KB LUT -> 原子发射至 3-Tier 队列
    // =========================================================================
    if (GTid >= primCount) return;                              // 08b8..08bc

    // [0x08C0..0x09A8] 解包 3x7-bit 三角形索引，仅从 LDS 0x2E00 读取 3 个顶点位置
    uint primPacked = MeshletBuf.Load(primBase + (primStart + GTid) * 4u);
    uint i0 = primPacked & 0x7fu;
    uint i1 = (primPacked >> 7) & 0x7fu;
    uint i2 = (primPacked >> 14) & 0x7fu;
    float3 P0 = gs_CurPosRad[i0].xyz, P1 = gs_CurPosRad[i1].xyz, P2 = gs_CurPosRad[i2].xyz;

    // [0x09AC..0x0B94] 基于边长 / 中点到相机距离计算 3 条边细分因子与内部因子
    // 实测常量: 0x3d2aaaab = 1.0f / 24.0f = 0.041666668f
    float3 originDelta = CurWorld4x4[3].xyz - t13.WorldOriginOffset;            // 0920..0930
    float  tessScale   = t13.tessScale;                                         // +0x368
    float  maxTess     = t13.maxTessFactor;                                     // +0x36C

    // 边顺序严格与 MST_DS 对齐: Edge0=(P0,P2), Edge1=(P0,P1), Edge2=(P1,P2)
    float3 mid0 = mul((P2 + P0) * 0.5f, (float3x3)CurWorld4x4) + originDelta - cb0.CamPos;
    float3 mid1 = mul((P1 + P0) * 0.5f, (float3x3)CurWorld4x4) + originDelta - cb0.CamPos;
    float3 mid2 = mul((P2 + P1) * 0.5f, (float3x3)CurWorld4x4) + originDelta - cb0.CamPos;

    float tf0 = clamp((length(P0 - P2) * rsqrt(dot(mid0, mid0))) * 0.041666668f * tessScale, 1.0f, maxTess);
    float tf1 = clamp((length(P0 - P1) * rsqrt(dot(mid1, mid1))) * 0.041666668f * tessScale, 1.0f, maxTess);
    float tf2 = clamp((length(P1 - P2) * rsqrt(dot(mid2, mid2))) * 0.041666668f * tessScale, 1.0f, maxTess);
    float tfIn = max(max(tf0, tf1), tf2);

    if (!(tf0 > 0 || tf1 > 0 || tf2 > 0 || tfIn > 0)) return;   // 0b7c..0bb8

    // [0x0BBC..0x0CA8] 细分阈值判定与 modeFlags (bits[19:18]) 编码
    // 实测常量: 0x427c0000 = 63.0f, 0x3f8020c5 = 1.001f
    float c0 = 0, c1 = 0, c2 = 0, cIn = 0;
    uint modeFlags = 0;
    if (tf0 > 0 && tf1 > 0 && tf2 > 0)
    {
        float e0 = clamp(tf0, 1.0f, 63.0f), e1 = clamp(tf1, 1.0f, 63.0f), e2 = clamp(tf2, 1.0f, 63.0f);
        bool anySubdiv = (e0 > 1.001f) || (e1 > 1.001f) || (e2 > 1.001f) || (tfIn > 1.001f);
        c0  = anySubdiv ? e0 : 1.0f;
        c1  = anySubdiv ? e1 : 1.0f;
        c2  = anySubdiv ? e2 : 1.0f;
        cIn = clamp(anySubdiv ? tfIn : 1.0f, anySubdiv ? 1.001f : 1.0f, 63.0f);
        modeFlags = anySubdiv ? 1u : 0u;
        if (c0 == 1.0f && c1 == 1.0f && c2 == 1.0f && cIn == 1.0f)
            modeFlags |= 2u;                                    // 0c84..0c9c: 全 1.0 设直通位 bit1 (modeFlags=2)
    }

    // [0x0CAC..0x0D60] 构造 17-bit LUT 查找键 (0x10000 | 4x4-bit ceil) 并读取 MSTS_TessLUT (t67)
    uint lutKey = 0x10000u
                | ((uint)ceil(c0) << 12) | ((uint)ceil(c1) << 8)
                | ((uint)ceil(c2) <<  4) |  (uint)ceil(cIn);
    uint lutEntry = MSTS_TessLUT.Load((lutKey & 0x1ffffu) * 4u);// 0d20..0d34 (落在 0x40000..0x7FFFC)

    uint subPatchListOff =  lutEntry        & 0x7fffffu;        // 23b: 子块地址数组在 t67 中的字节偏移
    uint mainCount       = (lutEntry >> 23) & 0x1fu;            //  5b: 主桶子块数量 (0..31)
    uint mainTier        = (lutEntry >> 28) & 0x3u;             //  2b: 主桶档位 (0=4T, 1=8T, 2=16T)
    uint tailTier        =  lutEntry >> 30;                     //  2b: 尾块档位 (0/1/2, 3=无尾块)

    // [0x0D60..0x0E80] 主桶原子预约槽位并循环写入 Main Sub-Patch Work Items (含分区边界保护)
    uint batchId    =  cb502_QueueCfg        & 0xffu;
    uint maxBatches = 1u << ((cb502_QueueCfg >> 8) & 0x1fu);
    uint t0Shift    = (cb502_QueueCfg >> 14) & 0x3fu;
    uint t1Shift    = (cb502_QueueCfg >> 20) & 0x3fu;
    uint t2Shift    =  cb502_QueueCfg >> 26;

    uint mainSlot;
    MSTS_TierCounters.InterlockedAdd(batchId * 6u + mainTier, mainCount, mainSlot); // 0d68
    uint mainLimit = CalcTierPartitionEnd(batchId + 1u, mainTier, maxBatches, t0Shift, t1Shift, t2Shift); // 0d78..0dd4

    uint headerBits = (((Gid << 7) | GTid) << 20) | (modeFlags << 18); // 0dfc..0e14
    if (mainSlot < mainLimit)
    {
        uint emitN = min(mainCount, mainLimit - mainSlot);      // 0de8..0df0
        for (uint k = 0; k < emitN; ++k)                        // 0e28..0e7c
        {
            uint subAddr = MSTS_TessLUT.Load(subPatchListOff + k * 4u);
            // 0e48..0e54: (subAddr - 0x80000) >> 2 压缩为 18-bit dword 索引
            uint workItem = headerBits | ((subAddr - 0x80000u) >> 2);
            MSTS_WorkQueue[mainSlot + k] = workItem;            // 0e68
        }
    }

    // [0x0E80..0x0F58] 可选尾块发射 (tailTier != 3，把最后一个非满载子块放进更小的 Tier 以减少线程浪费)
    if (tailTier != 3u)
    {
        uint tailSlot;
        MSTS_TierCounters.InterlockedAdd(batchId * 6u + tailTier, 1u, tailSlot);    // 0e9c
        uint tailLimit = CalcTierPartitionEnd(batchId + 1u, tailTier, maxBatches, t0Shift, t1Shift, t2Shift);
        if (tailSlot < tailLimit)                               // 0f00..0f50
        {
            uint tailSubAddr = MSTS_TessLUT.Load(subPatchListOff + mainCount * 4u);
            MSTS_WorkQueue[tailSlot] = headerBits | ((tailSubAddr - 0x80000u) >> 2);
        }
    }
}
```

### 4.3 RDNA2 底层指令级非常规技巧解析

1. **`ds_write2st64_b32 v40, v22, v49 offset1:6` 跨 SoA 数组合并双写 (`089c`)**：`gs_Normal[128]` 位于 `0x1600`（步长 12B），`gs_Side[128]` 位于 `0x1C00`，两者间距恰好为 `0x600 = 1536B = 6 * 64 dwords`。编译器识别出这一精确间距，将 `gs_Normal[GTid].z` (`0x1608 + 12*v0`) 与 `gs_Side[GTid].z` (`0x1C08 + 12*v0`) 合并进单条 `ds_write2st64_b32` 指令完成。
2. **动态合成 4GB Raw Buffer 描述符 (`00a8..00e4`)**：Root Descriptor slot 3 仅传入 64-bit 虚拟地址 `s[7:8]`，Shader 用 4 条标量指令在寄存器内拼装 `SQ_BUF_RSRC`：`s_bitset1_b32 s17, 16`（设 `STRIDE=1`）、`s18 = -1`（4GB 范围）、`s19 = 0x11014fac`（`DST_SEL=RGBA, FORMAT=0x14, OOB_SELECT=1`），随后对同一缓冲区混合使用 `buffer_load_dwordx3` 与硬件解包 `tbuffer_load_format_xyz [BUF_FMT_2_10_10_10_UNORM]` / `tbuffer_load_format_xyzw [BUF_FMT_8_8_8_8_UNORM]`，零指令成本完成定点压缩顶点格式转换。
3. **`v_cmpx_gt_i32 0, v4` 复用原始 `lutEntry` 符号位区分 `tailTier == 1` 与 `tailTier == 2` (`0ed0`)**：进入 `tailTier != 3 && tailTier != 0` 分支后，`tailTier = lutEntry >> 30` 只可能是 `1 (0b01)` 或 `2 (0b10)`，二者恰好由 `lutEntry` 的最高位 `bit 31` 决定。LLVM 不去比较 `v5 > 1`，而是直接对 `v4` (`lutEntry`) 做有符号 `0 < (int32)v4`，省掉额外比较操作数。
4. **实机死存储特征（11.5KB LDS 只写不读）**：Phase A 把完整的 9 个顶点属性数组（13.5KB）写入 LDS，但 Phase B 仅读取 `0x2E00` 处的 `gs_CurPosRad.xyz`（2KB）。这是因为 RAGE 9 的 `cable` 顶点着色逻辑以统一 `VSOutput` 结构封装在 `MSTS_VS_PNTri` 模板中，跨 `s_barrier` 的 LDS 写入未被 LLVM DCE 消除。

---

## 5. `MST_DS_PNTri_Cascade_6356dad1_Wrapped`

### 5.1 元信息与 Root Signature / Resource 槽位映射

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `MST_DS_PNTri_Cascade_6356dad1_Wrapped` |
| 管线阶段 / Wave / 线程组 | **`MS` (RDNA2 硬件 Mesh Shader)** / `Wave64 x 2 = 128 threads`（`v0 = ((s3 >> 24) & 0xf) * 64 + laneId`） |
| 代码区间 / 指令数 / 常量池 | `0x588..0x1bbc` (5,684B) / `1,114` 条指令 / `0` 坏字 / `16B` 常量池（`+0000: 0x00000001 x 4`，指令流未通过 PC 相对寻址直接引用，为编译器对齐/保留池） |
| LDS 实测布局与总量 | **3,072 字节 (`0x0C00`, 3.0 KB)**：`0x000..0x5FF` 存 `prevPos`（最大 32 子块 x 3 顶点 x 16B = 1.5KB），`0x600..0xBFF` 存 `curPos + coverage`（1.5KB） |
| 系统 SGPR / VGPR | `s3[27:24] = waveIdInTG (0/1)`，`v5` 含 `MeshGroupID << 7`（`s20 = readfirstlane(v5) >> 7`） |

| Root 槽位 | 类型 | SGPR | `tbl_off` (dw -> byte) | 寄存器编号 | Stride | 实测语义（与 `cable_MSTS_VS` 共用槽位并新增 Cascade 特化字段） |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 0 | `srv` (table) | `s16` | `0x068` -> `+0x1A0` | `t67` | 1B | `MSTS_TessLUT`（在 `0x80000+` 处读取 10-bit/顶点域拓扑流与 12-bit/图元索引流） |
| slot 0 | `srv` (table) | `s16` | `0x0D0` -> `+0x340` | `t68` | 4B | **`MSTS_TierCounters_SRV`**（只读视图，读取 6-DWORD 计数器与起始偏移驱动 3-Tier 合并派发） |
| slot 0 | `srv` (table) | `s16` | `0x0F8` -> `+0x3E0` | `t214` | 8B | `MaterialWindFlagTable` |
| slot 0 | `srv` (table) | `s16` | `0x190` -> `+0x640` | `t13` | 2044B | `GlobalTessSettings`（`+0x368` = `float2(tessScale, maxTess)`，`+0x3B0` = `WorldOriginOffset`） |
| slot 0 | `srv` (table) | `s16` | `0x1B8` -> `+0x6E0` | `t14` | 2048B | `GlobalFrameCableParams`（除 `+0xCC/+0xD0/+0xDC/+0x11C` 外，额外读取 **`+0xF4`=`cascadeSideScale`，`+0xF8`=`cascadeWindScale`**） |
| slot 0 | `srv` (table) | `s16` | `0x2C8` -> `+0xB20` | `t8` | 48B | `MaterialTable` |
| slot 0 | `uav` (table) | `s16` | `0x5D0` -> `+0x1740` | `u7` | 4B | `MSTS_WorkQueue`（消费 Stage 1 写入的 32-bit Sub-Patch Work Items） |
| slot 1 | `srv`/`cbv` | `s17` (`s48`) | `0x000..0x020` | `t10,t66,t17,t3,cb0` | - | 同 Stage 1；`cb0` 额外在 **`+0x160..0x19F`** 存 64B **`CascadeViewProjMatrix`** |
| slot 2 | `cbv` (table) | `s18` | `0x000` | `cb4` | - | `CableMatParams`（阴影变体仅读前 16B：`radiusMult`, `alphaMult`, `windStrength`） |
| slot 3 | `srv` (root desc) | `s19..s20` | `0x000` | `t1` | 1B | `RawVertexBuffer`（同样动态拼装 `W1 \|= 0x10000`, `W2 = -1`, `W3 = 0x11014fac`，仅拉取前 4 流） |
| slot 4 | `cbv` (root const) | `s21..s22` | `0x000` | `cb501` | 2 dw | `s21[15:0]` = `counterBaseIdx`（`batchId * 6`）；`s21[31:16]` = `startMeshletIndex` |

### 5.2 HLSL / 伪代码还原

```hlsl
groupshared float4 gs_PatchPrevPos[32 * 3];     // LDS 0x000..0x5FF (每子块 3 顶点 = 48B)
groupshared float4 gs_PatchCurPosCov[32 * 3];   // LDS 0x600..0xBFF (每子块 3 顶点 = 48B)

// [0x0E74..0x1044] Direct3D Fractional-Odd 规范裂点索引计算 (v_ffbh_u32 二分清最高位)
uint ComputeFractionalOddSplit(float halfTess)
{
    float c = ceil(halfTess), f = floor(halfTess);
    if (c == f)   return (uint)c + 1u;                          // 整数半细分，无裂点
    if (f == 1.0) return 0u;                                    // tf in (1, 3) 裂点位于 0
    uint k = (uint)f - 1u;
    if (k != 0u)
    {
        uint hiBit = 31u - firstbithigh(k);                     // 0edc..0ee8: v_ffbh_u32
        k &= ~(1u << hiBit);                                    // 0ef0..0efc: 清除最高置位 bit
    }
    return (k << 1) | 1u;                                       // 0f04: v_lshl_or_b32
}

// [0x11C8..0x121C] & [0x1284..0x12A8] Fractional-Odd 1D 参数求值
float EvalFractionalOdd(uint ptIdx, uint splitPt, float halfTess, float invFloorDenom, float invCeilDenom)
{
    // 11dc: v_subrev_co_ci_u32 无分支借位减: p_lo = ptIdx - (ptIdx > splitPt ? 1 : 0)
    uint p_lo = ptIdx - ((int)ptIdx > (int)splitPt ? 1u : 0u);
    float t_lo = float(p_lo)  * invFloorDenom;                  // invFloorDenom = 1 / (2*floor(ht) - 1)
    float t_hi = float(ptIdx) * invCeilDenom;                   // invCeilDenom  = 1 / (2*ceil(ht)  - 1)
    return lerp(t_lo, t_hi, frac(halfTess));                    // 1208..1210
}

[outputtopology("triangle")]
[numthreads(128, 1, 1)]
void MST_DS_PNTri_Cascade(
    uint flatTid : SV_GroupIndex,                               // 0024..005c: (waveIdInTG << 6) | laneId
    uint meshGroupId : SV_GroupID,                              // 002c,004c: readfirstlane(v5) >> 7
    out vertices CascadeVertexOut verts[128],
    out indices uint3 prims[128])
{
    // =========================================================================
    // Phase 0 [0x0050..0x01C8]: 单次 DispatchIndirect 自动路由 3-Tier 打包档位
    // =========================================================================
    uint base = cb501_Reg0 & 0xffffu;
    uint c0   = MSTS_TierCounters[base + 0];
    uint c01  = MSTS_TierCounters[base + 1];
    uint grp0 = (c0 + 31u) >> 5;                                // Tier 0: 32 patches/group (4T/patch)
    uint grp1 = ((c01 - c0) + 15u) >> 4;                        // Tier 1: 16 patches/group (8T/patch)

    uint tierShift, localGrp, tierStart, tierEnd;
    if (meshGroupId < grp0)                                     // 00f0..0110: Tier 0 (s56 = 2)
    {
        tierShift = 2u; localGrp = meshGroupId;
        tierStart = MSTS_TierCounters[base + 3];
        tierEnd   = tierStart + c0;
    }
    else if (meshGroupId < grp0 + grp1)                         // 0158..017c: Tier 1 (s56 = 3)
    {
        tierShift = 3u; localGrp = meshGroupId - grp0;
        tierStart = MSTS_TierCounters[base + 4];
        tierEnd   = tierStart + (c01 - c0);
    }
    else                                                        // 0114..0154: Tier 2 (s56 = 4)
    {
        tierShift = 4u; localGrp = meshGroupId - (grp0 + grp1);
        tierStart = MSTS_TierCounters[base + 5];
        tierEnd   = tierStart + (MSTS_TierCounters[base + 2] - c01);
    }

    // [0x0180..0x01C8] s_xor_b32 s2, s56, 7 计算 7 - tierShift (= 5/4/3)
    uint groupBaseItem = (localGrp << (tierShift ^ 7u)) + tierStart;
    uint activePatches = min(tierEnd - groupBaseItem, 128u >> tierShift);
    uint patchLocalIdx = flatTid >> tierShift;                  // 组内子块号 (0..31 / 0..15 / 0..7)
    uint subTid        = flatTid & ((1u << tierShift) - 1u);    // 子块内线程序号 (0..3 / 0..7 / 0..15)

    uint subPatchVertAddr = 0, subPatchPrimAddr = 0, modeFlags = 0;

    // =========================================================================
    // Phase 1 [0x01CC..0x08C4]: 读取 WorkItem；仅每子块前 3 线程加载/变形原三角形存 LDS
    // =========================================================================
    if (patchLocalIdx < activePatches)
    {
        uint workItem = MSTS_WorkQueue[groupBaseItem + patchLocalIdx];
        subPatchVertAddr = 0x80000u + ((workItem & 0x3ffffu) << 2);
        // 顶点区 10-bit/顶点 -> 字节长度 = (10 << tierShift) >> 3 (= 5B / 10B / 20B)
        subPatchPrimAddr = subPatchVertAddr + ((10u << tierShift) >> 3);
        modeFlags        = (workItem >> 18) & 3u;

        if (subTid < 3u)                                        // 0218..021c: 每子块仅 3 线程干活!
        {
            uint meshletIdx  = (workItem >> 27) + (cb501_Reg0 >> 16);
            uint primByteOff = (workItem >> 18) & 0x1fcu;       // ((workItem >> 20) & 0x7f) * 4

            // [0x0268..0x0358] 查 Meshlet 图元 -> 取第 subTid (0/1/2) 个顶点 -> 查 uint16 重映射表
            uint primPacked = MeshletBuf.Load(primBase + (primStart * 4u) + primByteOff);
            uint localV = (subTid == 0) ? (primPacked & 0x7fu)
                        : (subTid == 1) ? ((primPacked >> 7) & 0x7fu)
                                        : ((primPacked >> 14) & 0x7fu);
            uint vertIdx = LoadUint16Unaligned(MeshletBuf, vertRemapBase + localV * 2u);

            // [0x0358..0x08BC] 拉取前 4 条流 (Pos/WindPhase/Tan/RadWind) 并执行 Cascade 特化 Cable 变形
            // 与 Stage 1 的三处阴影特化差异:
            //   1) 风摆结果乘 t14.cascadeWindScale (+0xF8) [05ac,05b0,0788,078c]
            //   2) 物理半径钳位上限 0x3ca3d70a = 0.02f [061c]
            //   3) 偏移符号缩至 +/-0.9f (0x3f666666 / 0xbf666666) 且侧向乘 t14.cascadeSideScale (+0xF4) [0618..0658]
            float3 curPos, prevPos;
            float  coverage;
            ComputeCascadeCableVertex(vertIdx, curPos, prevPos, coverage);

            uint slot = patchLocalIdx * 3u + subTid;            // 0378,0390,07c4
            gs_PatchPrevPos[slot]   = float4(prevPos, 1.0f);    // 08ac,08bc: LDS 0x000 + slot*16
            gs_PatchCurPosCov[slot] = float4(curPos, coverage); // 08a0,08b4: LDS 0x600 + slot*16
        }
    }

    GroupMemoryBarrierWithGroupSync();                          // 08c8..08cc

    // =========================================================================
    // Phase 2 [0x08D0..0x1518]: PN-Triangles 控制点构造 + Fractional-Odd 域解码 + 评估 + 图元打包
    // =========================================================================
    uint outCount = activePatches << tierShift;                 // 08d0: 顶点数 == 图元数 (<= 128)
    float4 outClipPos;
    float4 outPrevPos;
    uint   outPrimPacked = 0;

    if (patchLocalIdx < activePatches)
    {
        // [0x0900..0x0958] 读回原三角形 3 顶点 P0, P1, P2
        float3 P0 = gs_PatchCurPosCov[patchLocalIdx * 3 + 0].xyz;
        float3 P1 = gs_PatchCurPosCov[patchLocalIdx * 3 + 1].xyz;
        float3 P2 = gs_PatchCurPosCov[patchLocalIdx * 3 + 2].xyz;

        // [0x0974..0x0CBC] 10 控制点 Cubic PN-Triangles (Vlachos 2001) 构造
        // 实机惊人真相: Cascade 变体未缓存平滑顶点法线，直接传入 N = cross(P0 - P1, P0 - P2) (未归一化面法线)!
        // 尽管代数上 dot(Pj - Pi, N) == 0，IEEE-754 编译器未作静态消去，实机完整执行了全部 6 组投影与中心点计算。
        float3 N = cross(P0 - P1, P0 - P2);                     // 0974..0a20: v30, v31, v32
        // 保存 3 * b_ij 以省去除 3 (后续 Bernstein 项直接乘 u^2*v 而非 3*u^2*v)
        float3 b012_x3 = 2*P2 + P0 - dot(P0 - P2, N) * N;       // v23,v24,v26
        float3 b021_x3 = 2*P0 + P2 - dot(P2 - P0, N) * N;       // v14,v15,v16
        float3 b210_x3 = 2*P1 + P2 - dot(P2 - P1, N) * N;       // v17,v18,v20
        float3 b120_x3 = 2*P2 + P1 - dot(P1 - P2, N) * N;       // v19,v21,v22
        float3 b102_x3 = 2*P0 + P1 - dot(P1 - P0, N) * N;       // v25,v27,v28
        float3 b201_x3 = 2*P1 + P0 - dot(P0 - P1, N) * N;       // v29,v30,v31

        // 中心控制点 b111 = E + 0.5 * (E - V)
        // 实测常量: 0x3eaaaaab = 1/3, 0x3d638e39 = 1/18 (= 1/(6*3), 恰好抵消未除 3!)
        float3 V    = (P0 + P1 + P2) * (1.0f / 3.0f);
        float3 E    = (b210_x3 + b120_x3 + b012_x3 + b021_x3 + b102_x3 + b201_x3) * (1.0f / 18.0f);
        float3 b111 = E + 0.5f * (E - V);                       // 0bb8..0cbc: v32, v33, v39

        // [0x0B64..0x0DC4] 重算 3 条边细分因子 (公式与 Stage 1 逐位一致: * 0x3d2aaaab * tessScale)
        float tf0 = CalcEdgeTess(P0, P2);                       // Edge 0 (P0-P2) -> v50
        float tf1 = CalcEdgeTess(P0, P1);                       // Edge 1 (P0-P1) -> v49
        float tf2 = CalcEdgeTess(P1, P2);                       // Edge 2 (P1-P2) -> v48

        // 预读取上一帧 3 顶点 (LDS 0x000) 供线性重心插值
        float4 prevP0 = gs_PatchPrevPos[patchLocalIdx * 3 + 0];
        float4 prevP1 = gs_PatchPrevPos[patchLocalIdx * 3 + 1];
        float4 prevP2 = gs_PatchPrevPos[patchLocalIdx * 3 + 2];

        // [0x0DF4..0x132C] 计算当前子顶点重心坐标 (u -> P1, v -> P2, w = 1 - u - v -> P0)
        float u, v;
        if ((modeFlags & 2u) == 0u)                             // 启用 Fractional-Odd 细分
        {
            bool subActive = (modeFlags & 1u) != 0u;
            float ht0 = subActive ? (clamp(tf0, 1.0f, 63.0f) * 0.5f + 0.5f) : 1.0f;
            float ht1 = subActive ? (clamp(tf1, 1.0f, 63.0f) * 0.5f + 0.5f) : 1.0f;
            float ht2 = subActive ? (clamp(tf2, 1.0f, 63.0f) * 0.5f + 0.5f) : 1.0f;
            float tfI = clamp(subActive ? max(max(tf0, tf1), tf2) : 1.0f, subActive ? 1.001f : 1.0f, 63.0f);
            float htI = (tfI + 1.0f) * 0.5f;

            uint sp[4] = { ComputeFractionalOddSplit(ht0), ComputeFractionalOddSplit(ht1),
                           ComputeFractionalOddSplit(ht2), ComputeFractionalOddSplit(htI) };
            float ht[4] = { ht0, ht1, ht2, htI };
            float invF[4] = { rcp(2*floor(ht0)-1), rcp(2*floor(ht1)-1), rcp(2*floor(ht2)-1), rcp(2*floor(htI)-1) };
            float invC[4] = { rcp(2*ceil(ht0)-1),  rcp(2*ceil(ht1)-1),  rcp(2*ceil(ht2)-1),  rcp(2*ceil(htI)-1)  };

            // [0x1048..0x1168] 从 t67 按 10-bit 步长跨 DWORD 无对齐读取当前顶点拓扑编码
            uint code10 = LoadBitsUnaligned(MSTS_TessLUT, subPatchVertAddr, subTid * 10u, 10u);
            uint ring   =  code10       & 7u;                   // bits[2:0] 环号 (0=外边界, >0=内同心环)
            uint ptIdx  = (code10 >> 3) & 15u;                  // bits[6:3] 边/环上点序号 (0..8)
            uint rev    = (code10 >> 7) & 1u;                   // bit[7]    镜像翻转 (1 - t)
            uint sector = (code10 >> 8) & 3u;                   // bits[9:8] 边/扇区号 (0/1/2, 3=中心点)

            uint effEdge = (ring == 0u) ? sector : 3u;          // 外边用对应边因子, 内环统一用内部因子
            float t = 0.5f;
            if (ptIdx < 9u)                                     // 1168..121c
            {
                t = EvalFractionalOdd(ptIdx, sp[effEdge], ht[effEdge], invF[effEdge], invC[effEdge]);
                if (rev == 1u) t = 1.0f - t;
            }

            if (ring == 0u)                                     // 1228..1260: 外边界三条边
            {
                if      (sector == 0u) { u = 0.0f; v = t;        } // Edge (P0, P2)
                else if (sector == 1u) { u = t;    v = 0.0f;     } // Edge (P0, P1)
                else                   { u = t;    v = 1.0f - t; } // Edge (P1, P2)
            }
            else if (sector == 3u)                              // 126c..1280: 三角形几何质心
            {
                u = 1.0f / 3.0f; v = 1.0f / 3.0f;               // 0x3eaaaaab
            }
            else                                                // 1284..1304: 内部同心环投影
            {
                // 实测常量: 0x3f2aaaab = 2/3, 0xbeaaaaab = -1/3, 0x3eaaaaab = 1/3
                float r = EvalFractionalOdd(ring, sp[3], ht[3], invF[3], invC[3]);
                if      (sector == 0u) { u = (2.0f/3.0f)*r;    v = t - (1.0f/3.0f)*r;        }
                else if (sector == 1u) { u = t - (1.0f/3.0f)*r; v = (2.0f/3.0f)*r;           }
                else                   { u = t - (1.0f/3.0f)*r; v = 1.0f - t - (1.0f/3.0f)*r; }
            }
        }
        else                                                    // [0x1308..0x132C] 1x1x1 未细分直通模式
        {
            u = (subTid == 1u) ? 1.0f : 0.0f;
            v = (subTid == 0u) ? 1.0f : 0.0f;                   // subTid=0->P2, 1->P1, 2->P0
        }

        // [0x1330..0x14D0] 10 项三次 Bernstein 曲面求值 + CascadeViewProj 投影 + 上一帧线性插值
        // 实测常量: 0x40c00000 = 6.0f
        float w = 1.0f - u - v;
        float3 surfPos = (u*u*u)*P1 + (v*v*v)*P2 + (w*w*w)*P0
                       + (u*u*v)*b210_x3 + (v*v*u)*b120_x3
                       + (v*v*w)*b012_x3 + (u*u*w)*b201_x3
                       + (w*w*u)*b102_x3 + (w*w*v)*b021_x3
                       + (6.0f * u * v * w) * b111;

        outClipPos = mul(float4(surfPos, 1.0f), cb0.CascadeViewProjMatrix);     // 1488..14d0 (@ cb0+0x160)
        outPrevPos = u * prevP1 + v * prevP2 + w * prevP0;                      // 1404..14c0

        // [0x1338..0x1514] 从 t67 按 12-bit 步长解包 3x4-bit 局部三角形索引并打包为 RDNA2 3x10-bit
        uint prim12 = LoadBitsUnaligned(MSTS_TessLUT, subPatchPrimAddr, subTid * 12u, 12u);
        uint vBase  = patchLocalIdx << tierShift;
        uint k0 = ( prim12       & 15u) + vBase;
        uint k1 = ((prim12 >> 4) & 15u) + vBase;
        uint k2 = ((prim12 >> 8) & 15u) + vBase;
        outPrimPacked = k0 | (k1 << 10) | (k2 << 20);           // 14fc..1510
    }

    // =========================================================================
    // Phase 3 [0x1518..0x1630]: RDNA2 硬件 NGG/Mesh Shader 输出协议
    // =========================================================================
    // 异常/空组保护: 若 outCount == 0 || outCount > 128，申请 (1 vert, 1 prim) 并输出 Null-Prim (0x80000000)
    bool invalidOrEmpty = (outCount == 0u) || (outCount > 128u);
    uint allocCount = invalidOrEmpty ? 1u : outCount;

    if (flatTid == 0u)                                          // 1564..15a0
    {
        // m0 = (primCount << 12) | vertCount -> s_sendmsg(MSG_GS_ALLOC_REQ)
        SetMeshOutputCounts(allocCount, allocCount);            // 156c..157c
        if (invalidOrEmpty)
        {
            // 158c..1598: v_bfrev_b32(1) = 0x80000000 (Null-Prim bit 31)
            EmitDummyVertexAndNullPrim();
        }
    }
    GroupMemoryBarrierWithGroupSync();                          // 15a8

    if (!invalidOrEmpty && flatTid < outCount)
    {
        // [0x15AC..0x1604] 越界图元拦截: 任一顶点索引 >= outCount (LUT 填充槽位) 即置 bit 31 = 1 丢弃!
        uint i0 =  outPrimPacked        & 0x3ffu;
        uint i1 = (outPrimPacked >> 10) & 0x3ffu;
        uint i2 = (outPrimPacked >> 20) & 0x3ffu;
        uint hwPrim = (i0 >= outCount || i1 >= outCount || i2 >= outCount) ? 0x80000000u : outPrimPacked;
        ExportPrim(hwPrim);                                     // 15fc: exp prim v1, off, off, off done
    }

    if (!invalidOrEmpty && flatTid < outCount)                  // 160c..162c
    {
        ExportPos0(outClipPos);                                 // 161c: exp pos0 v9, v10, v11, v12 done
        ExportParam0(outPrevPos);                               // 1624: exp param0 v5, v6, v7, v8
    }
}
```

### 5.3 RDNA2 底层指令级非常规技巧解析

1. **单指令 `s_xor_b32 s2, s56, 7` 代替减法计算 3-Tier 每组子块容量 (`0188`)**：因线程组固定 128 线程 (`2^7`)，`tierShift (s56)` 取值 `{2, 3, 4}`，`7 - s56` 在 3-bit 无符号范围内恒等于 `s56 ^ 7` (`5, 4, 3`，对应 `32, 16, 8` 子块/组)，一条单周期位异或完成幂次补码。
2. **双 64-bit 跨 DWORD 非对齐变长比特流解包（10-bit 顶点流 + 12-bit 图元流）**：Sub-Patch 压缩表紧致存储，Tier 0/1/2 顶点区长度分别为 `5B / 10B / 20B`（`s_lshl_b32 s2, 10, s56; s_lshr_b32 s2, s2, 3`），导致图元区起始地址不按 4 字节对齐。着色器用 `buffer_load_dwordx2` 一次取回跨界 64 bits，再用 `bitPos & 30`（或 `& 28`）和 `(-bitPos) & 30` 做双移位拼接（并用 `v_cndmask` 防止移位量 = 32 时的硬件取模回绕 bug！见 `111c..1134` 和 `1458..14e0`）。
3. **无分支 `v_subrev_co_ci_u32` 借位减实现 Fractional-Odd 分裂偏移 (`11dc`, `1290`)**：直接把 `v_cmp_gt_i32` 产生的 64-bit 掩码当作进位/借位输入 `C_in` 喂给 `v_subrev_co_ci_u32 v53, s[2:3], 0, v64, s[4:5]`，单指令算出 `v64 - 0 - (v64 > splitPt)`，取代条件选择。
4. **`v_rcp_iflag_f32` 用于整数奇数倒数 (`10b8..1148`)**：计算 `1 / (2*f - 1)` 和 `1 / (2*c - 1)` 时采用 `v_rcp_iflag_f32`（整型除法的浮点倒数指令，自动避免常规 `v_rcp_f32` 在分母为 0 时触发异常标志且保证整除精度要求）。
5. **RDNA2 NGG/Mesh Shader 硬件分配与空图元/越界图元防御 (`1518..162c`)**：
   - `m0 = (primCount << 12) | vertCount` 后紧跟 `s_sendmsg sendmsg(MSG_GS_ALLOC_REQ)`，仅 `flatTid == 0` 执行；
   - 当 `outCount == 0 || outCount > 128` 时仍强制申请 `1 vert + 1 prim`，用 `v_bfrev_b32 v1, 1`（4 字节指令构造 `0x80000000`）发射 1 个带 Null-Primitive 标志（bit 31 = 1）的空图元与 `exp pos0 off... done`，满足 RDNA2 NGG 硬件要求每组必须完成一次 `MSG_GS_ALLOC_REQ` + `done` 导出以防管线死锁；
   - 正常路径在 `exp prim` 前检查 3 个 10-bit 顶点号是否越界（LUT 尾部的无效填充三角形通常编码超出有效顶点数），一旦命中立即整条替换为 `0x80000000`，由硬件图元装配器直接丢弃而不产生退化三角形光栅化开销。
6. **实机架构真相：阴影级联下的未消去 PN-Triangles 面法线**：`MST_DS_PNTri_Cascade` 复用了引擎统一的 10 控制点三次 Bézier PN-Triangles 框架，但在无平滑顶点法线的电缆阴影变体中传入了未归一化的三角形面法线 `N = cross(P0 - P1, P0 - P2)`，由于 IEEE-754 浮点语义禁止编译器化简 `dot(P1 - P0, cross(P0 - P1, P0 - P2))` 为 0，实机仍完整执行了 6 组控制点投影和 10 项三次多项式求值。
