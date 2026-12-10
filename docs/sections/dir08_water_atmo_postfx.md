# 方向 8：流体/水体/大气/后处理全套底层架构反编译报告（RAGE 9 / GTA VI, RDNA2 ISA）

本节对 RAGE 9 引擎中涉及**稀疏河流纹理编解码与三次样条细节差分（RiverSimPacket）**、**半沉水面近平面与 Tile 分类（water_underwater_mask）**、**Froxel 体积雾光源重要性采样（scattering_transmittance_system）**、**高度场雷击选点（vfx_lightningStrike）**、**双边网格曝光统计（BilateralGrid）**、**实体遮罩与感知色差时域抗锯齿（TAA2）**以及**带参考色域压缩、ICtCp 色度增强与 PQ Shaper 的 ACES 3D LUT 烘焙（postfx_aces）**共 12 个 RDNA2 计算着色器（合计 5,333 条指令，0 bad words，120B 嵌入式常量池）进行 100% 逐条反编译与数学常量级还原。

## 全局着色器清单与技术特征总览

| # | 着色器名称 | Wave | 指令数 | 代码尺寸 | 常量池 | 核心技术与算法亮点 |
|---|---|---:|---:|---:|---:|---|
| 1 | `RiverSimPacket:CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally_39035791` | 64 | 167 | 944B | 0B | 32-texel 水平位图打包 + `v_or3_b32` 块内形态学膨胀 + 跨 Word 左右 Halo 边界扩展 |
| 2 | `RiverSimPacket:CS_WaterTextureCodecGPU_FillBuckets_cebcf168` | 64 | 59 | 308B | 0B | 16x16 Tile 视距 256 桶直方图（`min(dist,2)*127.5`）+ LDS 原子统计 + 257 槽无分支尾哨兵写出 |
| 3 | `RiverSimPacket:CS_SparseTexture_Decompress_Float4_Red_8cc31aca` | 64 | 58 | 292B | 0B | 32 像素宽稀疏流池 + `[X:10 \| Y:10 \| Val:12]` 打包解压 + 单波 64 步长 RMW 更新 `.r` |
| 4 | `RiverSimPacket:CS_HighDetailDeltas_UnpackPatchCubics_5f4272c4` | 64 | 87 | 452B | 0B | 4x4 Patch 双层量化解码（10-bit 局部范围 + 8-bit 系数）+ Wave64 免屏障 LDS 4x4 三次样条基乘 |
| 5 | `water_underwater_mask:CS_NearPlane_e90a4734` | 32 | 90 | 512B | 0B | `SQ_IMG_RSRC` 硬件描述符直读尺寸 + 44B FP16/FP32 三棱柱 5 平面 IEEE-754 符号位 AND 求交（`128/255` vs `129/255`） |
| 6 | `water_underwater_mask:CS_NearPlaneTileClassification_16496727` | 32 | 99 | 560B | 0B | 基于 Bucket #2 跨界半沉 Tile 列表的间接逐像素近平面水体三棱柱分类 |
| 7 | `water_underwater_mask:CS_ClassifyTiles_ea3c29aa` | 32 | 290 | 1,520B | 0B | 16x16 Tile 粗 Z 剔除 + 2D 凸三棱柱 8 角点覆盖测试 + 5 区间 Z 分层 + 64B 步长 3 桶原子分流 |
| 8 | `scattering_transmittance_system:CS_GenerateLightImportanceSampleVolume_fa145260` | 64 | 381 | 2,092B | 0B | 指数 Froxel 深度 `9.677419*(2^(5z/256)-1)` + 384-bit 簇光位图 + 7 次聚光多项式 + 1 主光 + 4 光 CDF 打包 |
| 9 | `vfx_lightningStrike:CS_Lightning_PointSelection_404c97e4` | 64 | 193 | 992B | 0B | 候选高度场点 4 元素串行 ArgMin + 单 Wave64 无 `s_barrier` 懒加载 LDS 64->1 树形归约 |
| 10 | `BilateralGrid:CS_ComputeLuminanceBilateralGrid_fd055897` | 64 | 463 | 2,660B | 0B | 屏幕 2D 渐变与椭圆暗角预补偿 + 32 层对数亮度线性 Splatting + 私有 8KB 16+16 定点（x512）LDS 无争用累加 |
| 11 | `TAA2:CS_TAA2_Resolve_dcad0c81` | 32 | 1,252 | 7,296B | 72B | 10x10 LDS 缓存 + 逆色调 YCoCg + CIELAB H-K 视觉亮度 9-bit 防闪烁 + 5-tap Catmull-Rom + EntityMask `(m&23)==16` + R9G9B9E5 手写打包 |
| 12 | `postfx_aces:CS_BakeACESWithGamutCompressLUT_PQShaper_f65c9ea6` | 64 | 2,294 | 12,912B | 48B | ST.2084 PQ Shaper + ACES 1.3 Power 色域压缩 + RRT Glow/RedMod/C5(48B 常量池) + 参数化 ODT C9 双模式 + BT.2100 ICtCp 色度增强 + 4 路显示编码 |

---

## 一、RiverSimPacket：GPU 稀疏河流纹理编解码器与三次样条细节差分

RAGE 9 的大规模河流与流动水体物理模拟采用**全 GPU 稀疏分块编码管线**：先将模拟网格活跃度水平压缩成 32-bit 位掩码并做 1-texel 形态学膨胀，再按到相机/焦点的距离分 256 桶做 LOD 预算分配，随后以紧凑稀疏流（32 像素宽 2D 纹理池）解压低频单通道场，并以双层量化 4x4 三次样条 Patch 还原高频水面细节差分。

### 1.1 `RiverSimPacket:CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally_39035791_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `167 insns` | `944B` (`0x168..0x518`) | 常量池 `0B`
- **推测线程组**：`[numthreads(1, 32, 1)]`（`v14 = (GroupID.y << 5) + ThreadID.y`，`baseX = GroupID.x << 5`；每线程横向打包 32 个相邻 texel 为 1 个 `uint32`）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` | `0x000` (byte `0`) | `t71` | `dw=8` (2D Tex) | `Texture2D<float> g_SrcActivityTex`（源河流活跃度/水深场） |
| UAV | `s4` | `0x008` (byte `32`) | `u12` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_DstActivityBitmaskTex`（32:1 水平位掩码） |
| CBV | `s4` | `0x010` (byte `64`) | `b6` | `dw=4` | `RiverSimCodecCB`（offset `72` / `0x48`: `uint g_SimGridWidth`） |

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: RiverSimPacket:CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally_39035791_Wrapped
cbuffer RiverSimCodecCB : register(b6)
{
    uint _pad0[18];        // [0x00..0x44]
    uint g_SimGridWidth;   // [0x48] (byte 72) 原始河流模拟网格宽度; activityWidth = g_SimGridWidth >> 3
};

Texture2D<float>   g_SrcActivityTex        : register(t71);
RWTexture2D<uint>  g_DstActivityBitmaskTex : register(u12);

[numthreads(1, 32, 1)]
void CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally(
    uint3 groupId       : SV_GroupID,
    uint3 groupThreadId : SV_GroupThreadID)
{
    // [0x0004..0x0044] 计算 2D 坐标与基址
    uint y     = (groupId.y << 5) + groupThreadId.y; // v14
    uint baseX = (groupId.x << 5);                   // s50
    uint mask  = 0u;                                 // v1

    // [0x0048..0x031c] 2 轮 x 16 像素展开循环：读取 32 个水平连续 texel 并打包入 32-bit 位图
    [unroll(2)]
    for (uint i = 0; i < 32; i += 16)
    {
        // 每轮分两波各 8 个 image_load 并行发射，交错 s_waitcnt vmcnt(6..0) 隐藏访存延迟
        // [0x0048..0x01e4] 前 8 个像素 (i + 0 .. i + 7)
        // [0x01e8..0x0314] 后 8 个像素 (i + 8 .. i + 15)
        [unroll(16)]
        for (uint k = 0; k < 16; ++k)
        {
            float val = g_SrcActivityTex.Load(int3(baseX + i + k, y, 0));
            uint  bit = (val > 0.0f) ? 1u : 0u;
            // RDNA2 v_lshl_or_b32: mask |= (bit << (i + k))
            mask |= (bit << (i + k));
        }
    }

    // [0x0320..0x0330] 块内 1-bit 水平形态学膨胀：单条 v_or3_b32 实现左右各扩展 1 像素
    mask = (mask << 1) | mask | (mask >> 1);

    // [0x0328..0x0358] 跨 Word 左边界 Halo 膨胀：若 baseX != 0，采样左侧相邻像素注入 bit 0
    if (baseX != 0u)
    {
        float leftVal = g_SrcActivityTex.Load(int3(baseX - 1, y, 0));
        uint  leftBit = (leftVal > 0.0f) ? 1u : 0u;
        mask |= leftBit;
    }

    // [0x035c..0x0390] 跨 Word 右边界 Halo 膨胀：activityWidth = g_SimGridWidth >> 3
    uint activityWidth = g_SimGridWidth >> 3;
    if ((baseX + 32u) != activityWidth)
    {
        float rightVal = g_SrcActivityTex.Load(int3(baseX + 32, y, 0));
        uint  rightBit = (rightVal > 0.0f) ? 1u : 0u;
        mask |= (rightBit << 31);
    }

    // [0x0394..0x03ac] 写出水平压缩并膨胀后的 32-bit 掩码
    g_DstActivityBitmaskTex[uint2(groupId.x, y)] = mask;
}
```

#### RDNA2 指令级黑科技剖析
- **Wave 级 8+8 流水化纹理预取**：在 `[0x0064..0x0114]` 和 `[0x01e8..0x023c]` 中，编译器将 16 次 `image_load` 拆成两批连续发射，并在 `[0x0120..0x01e0]`、`[0x026c..0x02e8]` 使用递减的 `s_waitcnt vmcnt(6/5/4/3/2/0)` 精准在首个结果返回时即开始位组装，把 `VALU` 打包延时完全掩藏在 `VMEM` 响应期内。
- **三操作数位指令极致压缩**：全程使用 RDNA2 专属 `v_lshl_or_b32` 一步完成 `mask |= (bit << k)`，并在 `[0x032c]` 用单条 `v_or3_b32 v1, v2, v1, v3` 完成 32 像素的并行 1D 形态学膨胀。

---

### 1.2 `RiverSimPacket:CS_WaterTextureCodecGPU_FillBuckets_cebcf168_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `59 insns` | `308B` (`0x168..0x29c`) | 常量池 `0B`
- **线程组**：`[numthreads(16, 16, 1)]`（256 线程/组，覆盖 16x16 个活动单元格；LDS 分配 257 个 `uint32` = `1,028B`）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` | `0x000` (byte `0`) | `t74` | `dw=8` (2D Tex) | `Texture2D<uint> g_ActivityBitmaskTex`（1.1 节输出的 32:1 位图） |
| UAV | `s4` | `0x008` (byte `32`) | `u12` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_DstTileDistanceBucketsTex`（每行 1 个 Tile 的 256 距离桶计数 + 尾槽） |
| CBV | `s4` | `0x010` (byte `64`) | `b6` | `dw=4` | `RiverSimCodecCB`（offset `72..87`: `uint g_SimGridWidth; float2 g_FocusUV; uint _pad;`） |

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: RiverSimPacket:CS_WaterTextureCodecGPU_FillBuckets_cebcf168_Wrapped
cbuffer RiverSimCodecCB : register(b6)
{
    uint   _pad0[18];       // [0x00..0x44]
    uint   g_SimGridWidth;  // [0x48] s16
    float2 g_FocusUV;       // [0x4C..0x50] s17, s18 (归一化 UV 空间中的相机/焦点参考中心)
    uint   _pad1;           // [0x54] s19
};

Texture2D<uint>   g_ActivityBitmaskTex        : register(t74);
RWTexture2D<uint> g_DstTileDistanceBucketsTex : register(u12);

groupshared uint gs_Buckets[257]; // [0..255] 共 256 距离桶 + [256] 尾哨兵 0 槽

[numthreads(16, 16, 1)]
void CS_WaterTextureCodecGPU_FillBuckets(
    uint3 groupId       : SV_GroupID,
    uint3 groupThreadId : SV_GroupThreadID)
{
    // [0x000c..0x004c] 计算 Tile 内线性索引并清空 257 个 LDS 桶（相邻线程幂等覆盖无分支清零末尾槽 256）
    uint localIdx = (groupThreadId.y << 4) + groupThreadId.x; // v8 in [0..255]
    uint globalX  = (groupId.x << 4) + groupThreadId.x;       // v0
    uint globalY  = (groupId.y << 4) + groupThreadId.y;       // v6

    gs_Buckets[localIdx]     = 0u; // ds_write2_b32 offset0:0, offset1:1
    gs_Buckets[localIdx + 1] = 0u;
    GroupMemoryBarrierWithGroupSync(); // [0x004c] s_barrier

    // [0x0054] 读取当前单元格所在的 32-bit 压缩活跃度位掩码
    uint bitmaskWord = g_ActivityBitmaskTex.Load(int3(globalX >> 5, globalY, 0));

    // [0x0078..0x00a4] 从 CBV 读取网格尺寸并计算当前 16x16 Tile 的线性行号
    // activityWidth = g_SimGridWidth / 8; tilesPerRow = activityWidth / 16 = g_SimGridWidth >> 7
    uint  activityWidth = g_SimGridWidth >> 3;           // [0x008c]
    float invActWidth   = rcp((float)activityWidth);     // [0x009c]
    uint  tilesPerRow   = g_SimGridWidth >> 7;           // [0x0094]
    uint  tileRowIdx    = groupId.y * tilesPerRow + groupId.x; // [0x0098..0x00a4] v10

    // [0x00a8..0x00d4] 计算当前单元格中心到焦点的归一化欧氏距离，并量化到 256 个桶 [0..255]
    float2 cellUV = (float2(globalX, globalY) + 0.5f) * invActWidth;
    float2 delta  = cellUV - g_FocusUV;
    float  dist   = sqrt(dot(delta, delta));
    // 0x42ff0000 = 127.5f -> min(2.0, dist) * 127.5 in [0.0, 255.0]
    uint bucketIdx = (uint)(min(2.0f, dist) * 127.5f);

    // [0x00dc..0x00f0] 提取当前像素活跃位 (0 或 1) 并原子累加进对应距离桶
    uint isActive = (bitmaskWord >> (globalX & 31u)) & 1u; // v_bfe_u32
    InterlockedAdd(gs_Buckets[bucketIdx], isActive);       // ds_add_u32
    GroupMemoryBarrierWithGroupSync(); // [0x00f0] s_barrier

    // [0x00f4..0x0130] 将直方图写出至目标 2D 纹理的 tileRowIdx 行（同样无分支写出第 256 号 0 槽）
    uint val0 = gs_Buckets[localIdx];
    uint val1 = gs_Buckets[localIdx + 1];
    g_DstTileDistanceBucketsTex[uint2(localIdx,     tileRowIdx)] = val0;
    g_DstTileDistanceBucketsTex[uint2(localIdx + 1, tileRowIdx)] = val1;
}
```

#### RDNA2 指令级黑科技剖析
- **无分支 257 槽直方图清零与回写**：256 个线程对 `gs_Buckets[localIdx]` 与 `gs_Buckets[localIdx + 1]` 均使用单条双字指令 `ds_write2_b32 offset1:1`（`[0x0040]`）和 `ds_read2_b32 offset1:1`（`[0x00f4]`）。虽然内部槽位 `1..255` 被相邻线程幂等覆盖两次，但彻底省去了 `if (localIdx == 255)` 的控制流分支，直接将第 `256` 号尾哨兵（用于后续 Exclusive Prefix Sum 的总和位）一起置零并写出。
- **距离分桶驱动的动态河流 LOD 分配**：将归一化 UV 距离 `[0.0, 2.0]` 线性离散到 256 个桶（步长 $1/127.5$），每个 16x16 Tile 单独占输出纹理的一行，后续归约即可快速求得“距离阈值 $D_{\text{cutoff}}$”，确保近景河流优先获得高精度稀疏物理模拟槽位。

---

### 1.3 `RiverSimPacket:CS_SparseTexture_Decompress_Float4_Red_8cc31aca_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `58 insns` | `292B` (`0x168..0x28c`) | 常量池 `0B`
- **线程组**：`[numthreads(8, 8, 1)]`（单组 64 线程，使用步长 64 的 Grid-Stride 循环处理整个压缩流）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| UAV | `s4` | `0x000` (byte `0`) | `u23` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_CompressedStreamTex`（宽 32 像素的稀疏流池，`[0,0]` 存元素总数） |
| UAV | `s4` | `0x008` (byte `32`) | `u24` | `dw=8` (2D Tex) | `RWTexture2D<float4> g_DstFloat4Tex`（目标水体属性纹理，仅就地更新 `.r` 通道） |
| CBV | `s4` | `0x010` (byte `64`) | `b9` | `dw=4` | `SparseDecompressCB`（offset `0..19`: `int2 dstOrigin; int dstSize; float dequantScale; float prevWeight;`） |

#### 32-bit 压缩条目位域结构（精确验证）
- `bits [31:22]` (10 bit): `localX = packed >> 22` (`0..1023`) —— `[0x0084] v_lshrrev_b32 v1, 22, v3`
- `bits [21:12]` (10 bit): `localY = (packed >> 12) & 0x3FF` (`0..1023`) —— `[0x0098] v_bfe_u32 v4, v3, 12, 10`
- `bits [11:0]` (12 bit): `quantVal = packed & 0xFFF` (`0..4095`) —— `[0x00d0] v_and_b32 v3, 0xfff, v3`
- 反量化常量：`0x39800801 = 0.000244200259f = 1.0f / 4095.0f` —— `[0x00dc]`

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: RiverSimPacket:CS_SparseTexture_Decompress_Float4_Red_8cc31aca_Wrapped
cbuffer SparseDecompressCB : register(b9)
{
    int   g_DstOriginX;   // [0x00] s4
    int   g_DstOriginY;   // [0x04] s5
    int   g_DstSize;      // [0x08] s6 (目标正方形纹理边长)
    float g_DequantScale; // [0x0C] s24 (12-bit 归一化值的物理量程缩放)
    float g_PrevWeight;   // [0x10] s25 (旧 .r 通道保留/叠加权重)
};

RWTexture2D<uint>   g_CompressedStreamTex : register(u23);
RWTexture2D<float4> g_DstFloat4Tex        : register(u24);

[numthreads(8, 8, 1)]
void CS_SparseTexture_Decompress_Float4_Red(uint3 groupThreadId : SV_GroupThreadID)
{
    // [0x0014..0x0030] 线程线性索引 0..63，从压缩流 [0,0] 读取有效元素总数
    uint idx   = (groupThreadId.y << 3) + groupThreadId.x; // v0
    uint count = g_CompressedStreamTex[uint2(0, 0)];       // [0x0020] a16 load at (0,0)

    // [0x0060..0x011c] 步长 64 循环遍历所有压缩条目
    while (idx < count)
    {
        // [0x0068..0x0080] 跳过 [0,0] header，从宽 32 像素的 2D 池读取条目
        uint streamIdx = idx + 1u;
        uint packed    = g_CompressedStreamTex[uint2(streamIdx & 31u, streamIdx >> 5)];

        // [0x0084..0x00c4] 解包 10-bit 局部坐标并检查目标窗口边界 [0, g_DstSize)^2
        int dstX = g_DstOriginX + (int)(packed >> 22);
        int dstY = g_DstOriginY + (int)((packed >> 12) & 0x3FFu);

        if (dstX >= 0 && dstX < g_DstSize && dstY >= 0 && dstY < g_DstSize)
        {
            // [0x00c8..0x00fc] RMW 仅更新目标 Float4 纹理的 .r 通道，保留 .gba
            float4 cur    = g_DstFloat4Tex[int2(dstX, dstY)];
            float  raw12  = (float)(packed & 0xFFFu);
            // 0x39800801 = 1.0f / 4095.0f = 0.000244200259f
            float  newRed = (raw12 * (1.0f / 4095.0f)) * g_DequantScale + g_PrevWeight * cur.r;
            g_DstFloat4Tex[int2(dstX, dstY)] = float4(newRed, cur.g, cur.b, cur.a);
        }

        idx += 64u; // [0x010c]
    }
}
```

#### RDNA2 指令级黑科技剖析
- **单 Word 三合一紧凑编码**：将 1024x1024 局部空间内的 `(X, Y)` 坐标与 12-bit 物理量压缩在单个 32-bit `uint` 中（每活跃水体像素仅占 4 字节），并复用 32 像素宽的 2D 纹理作为稀疏流容器以规避硬件对 1D 纹理宽度的限制。
- **`a16` 短地址加载**：`[0x0020]` 读取 `(0,0)` 头部计数时使用 `image_load ... a16`，将 2D 坐标 `(0, 0)` 打包入单个 32-bit VGPR `v2`，节省 1 个 VGPR。

---

### 1.4 `RiverSimPacket:CS_HighDetailDeltas_UnpackPatchCubics_5f4272c4_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `87 insns` | `452B` (`0x168..0x32c`) | 常量池 `0B`
- **线程组**：`[numthreads(4, 4, 1)]`（16 线程/组，完整落于单个 Wave64 内；每个 `GroupID.x` 解压 1 个 4x4 活跃 Patch）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` | `0x000` (byte `0`) | `t75` | `dw=8` (2D Tex) | `Texture2D<uint> g_ActivePatchIndicesTex`（第 `GroupID.x` 个活跃 Patch 的稀疏池槽号） |
| UAV | `s4` | `0x008` (byte `32`) | `u18` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_ActivePatchCountTex`（`[0,0]` 处存活跃 Patch 总数） |
| UAV | `s4` | `0x010` (byte `64`) | `u15` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_PatchMinMaxTex`（每 Patch 1 个 20-bit 局部范围 `[localMin10:10 \| localMax10:10]`） |
| UAV | `s4` | `0x018` (byte `96`) | `u17` | `dw=8` (2D Tex) | `RWTexture2D<float> g_DstPatchDeltaTex`（解压后的 4x4 细节差分，按行扁平化存于 `x in [0..15], y=GroupID.x`） |
| UAV | `s4` | `0x020` (byte `128`) | `u14` | `dw=8` (2D Tex) | `RWTexture2D<uint4> g_PatchCoeffsTex`（每 Patch 16 字节 = 4x4 个 8-bit 量化三次样条控制系数） |
| CBV | `s4` | `0x028` (byte `160`) | `b7` | `dw=4` | `PatchCubicsCB`（offset `0x40..0x7F`: `float4 g_CubicBasisRows[4]`；offset `0x84..0x8B`: `float g_GlobalMin, g_GlobalMax`） |

#### 精确量化位域与系数还原公式
- **第一层量化（10-bit 局部包络，来自 `g_PatchMinMaxTex`）**：
  - `localMin10 = (packedRange >> 10) & 0x3FF` (`[0x00c4] s_bfe_u32 s3, s6, 0xa000a`)
  - `localMax10 = packedRange & 0x3FF` (`[0x00cc] s_and_b32 s6, s6, 0x3ff`)
  - 反量化系数：`0x3a802008 = 0.000977517106f = 1.0f / 1023.0f`
  - $\text{patchMin} = g_{\min} + \frac{\text{localMin10}}{1023} \cdot (g_{\max} - g_{\min})$
  - $\text{patchSpan} = \frac{\text{localMax10} - \text{localMin10}}{1023} \cdot (g_{\max} - g_{\min})$
- **第二层量化（8-bit 控制系数，来自 `g_PatchCoeffsTex` 的 4x4 字节矩阵）**：
  - 按行 `y = tid.y` 选出 `uint4` 中的第 `y` 个 `uint32` word（`[0x00bc..0x0114]`）
  - 按列 `x = tid.x` 计算位偏移 `bitShift = (x * 8) & 24`（即 `0, 8, 16, 24`，`[0x0050, 0x00f4]`），提取 `uint8` 字节并乘 `0x3b808081 = 0.00392156886f = 1.0f / 255.0f`：
  - $C[y][x] = \text{patchMin} + \frac{\text{byteVal}}{255} \cdot \text{patchSpan}$
- **横向 4 点三次样条基矩阵乘法（`[0x0164..0x01b8]`）**：
  - `buffer_load_dwordx4` 以索引 `4 + tid.x` 从 CBV `b7` 读取 4x4 基矩阵的第 `tid.x` 行 `B[tid.x] = g_CubicBasis[4 + tid.x]`（字节偏移 `0x40 + tid.x * 16`），与当前行 `LDS[tid.y][0..3]` 做 4 分量点积：
  - $\text{Delta}[y][x] = \sum_{k=0}^{3} B[x][k] \cdot C[y][k]$

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: RiverSimPacket:CS_HighDetailDeltas_UnpackPatchCubics_5f4272c4_Wrapped
cbuffer PatchCubicsCB : register(b7)
{
    float4 g_ReservedRows[4];   // [0x00..0x3F] idx 0..3
    float4 g_CubicBasisRows[4]; // [0x40..0x7F] idx 4..7 (三次样条/多项式求值基矩阵行向量)
    uint   _pad0;               // [0x80]
    float  g_GlobalMin;         // [0x84] s0
    float  g_GlobalMax;         // [0x88] s1
};

Texture2D<uint>    g_ActivePatchIndicesTex : register(t75);
RWTexture2D<uint>  g_ActivePatchCountTex   : register(u18);
RWTexture2D<uint>  g_PatchMinMaxTex        : register(u15);
RWTexture2D<float> g_DstPatchDeltaTex      : register(u17);
RWTexture2D<uint4> g_PatchCoeffsTex        : register(u14);

groupshared float gs_PatchCoeffs[4][4]; // 64 bytes

[numthreads(4, 4, 1)]
void CS_HighDetailDeltas_UnpackPatchCubics(
    uint3 groupId       : SV_GroupID,
    uint3 groupThreadId : SV_GroupThreadID)
{
    // [0x0024..0x0038] 校验当前 GroupID.x 是否在活跃 Patch 数量内
    uint activeCount = g_ActivePatchCountTex[uint2(0, 0)];
    if (groupId.x >= activeCount)
        return;

    // [0x003c..0x0090] 读取活跃 Patch 槽号并映射至 32 像素宽稀疏池坐标（+1 跳过 header）
    uint patchSlot = g_ActivePatchIndicesTex.Load(int3(groupId.x, 0, 0));
    uint poolIdx   = patchSlot + 1u;
    uint2 poolXY   = uint2(poolIdx & 31u, poolIdx >> 5);

    // [0x0094..0x00b8] 加载局部范围 (uint) 与 4x4 控制系数 (uint4 = 16x uint8)
    uint  packedRange  = g_PatchMinMaxTex[poolXY];
    uint4 packedCoeffs = g_PatchCoeffsTex[poolXY];

    // [0x00bc..0x014c] 双层反量化：先从 10-bit 还原局部 [min, span]，再从 8-bit 还原控制系数
    float localMin10 = (float)((packedRange >> 10) & 0x3FFu);
    float localMax10 = (float)(packedRange & 0x3FFu);
    float globalSpan = g_GlobalMax - g_GlobalMin;
    // 0x3a802008 = 1.0f / 1023.0f
    float patchMin   = g_GlobalMin + (localMin10 * (1.0f / 1023.0f)) * globalSpan;
    float patchSpan  = ((localMax10 - localMin10) * (1.0f / 1023.0f)) * globalSpan;

    uint rowWord = 0u;
    uint y = groupThreadId.y & 31u;
    if (y == 0u) rowWord |= packedCoeffs.x;
    if (y == 1u) rowWord |= packedCoeffs.y;
    if (y == 2u) rowWord |= packedCoeffs.z;
    if (y == 3u) rowWord |= packedCoeffs.w;

    uint  bitShift = (groupThreadId.x * 8u) & 24u;
    float coeff8   = (float)((rowWord >> bitShift) & 0xFFu); // v_cvt_f32_ubyte0
    // 0x3b808081 = 1.0f / 255.0f
    float coeff    = patchMin + coeff8 * (patchSpan * (1.0f / 255.0f));

    gs_PatchCoeffs[groupThreadId.y][groupThreadId.x] = coeff;
    // 注意：仅 16 线程共处同一 Wave64，硬件锁步，无需 s_barrier，仅需 s_waitcnt lgkmcnt(0) ([0x0158])

    // [0x0164..0x01c0] 读取三次样条基向量并与当前行 4 个控制系数做点积，写出扁平化 16 元素行
    float4 basis  = g_CubicBasisRows[groupThreadId.x]; // CBV idx = 4 + tid.x
    float4 rowVal = float4(
        gs_PatchCoeffs[groupThreadId.y][0],
        gs_PatchCoeffs[groupThreadId.y][1],
        gs_PatchCoeffs[groupThreadId.y][2],
        gs_PatchCoeffs[groupThreadId.y][3]);

    float unpackedDelta = dot(basis, rowVal);
    uint  flatCol       = (groupThreadId.y << 2) + groupThreadId.x;
    g_DstPatchDeltaTex[uint2(flatCol, groupId.x)] = unpackedDelta;
}
```

#### RDNA2 指令级黑科技剖析
- **Wave64 内部免屏障同步**：整个线程组仅 4x4 = 16 线程，必然属于单个 Wave64；编译器精准识别出跨线程 LDS 依赖无需发射 `s_barrier`，在 `[0x0158]` 仅用 `s_waitcnt lgkmcnt(0)` 确保 16 路 `ds_write_b32` 落盘，紧接着两条 `ds_read2_b32`（`[0x0188, 0x0190]`）零等待读取整行 4 个 float。
- **硬件字节转浮点 `v_cvt_f32_ubyte0`**：在 `[0x0138]` 无需对右移后的 `rowWord` 再做 `& 0xFF` 掩码，直接用 `v_cvt_f32_ubyte0` 自动截取低 8 位并转为单精度浮点。

---

## 二、water_underwater_mask：半沉水面近平面与 Tile 分类管线

![图 9 · 44 B Compute 水面三棱柱与半沉水面遮罩闭环](../figures/fig09_water_44b_prism_and_underwater_mask.svg)

为了在镜头**半沉于水面（Half-Submerged Camera）**时精确切分屏幕像素的水上与水下渲染状态（避免近平面裁切撕裂与水下雾/焦散错误），RAGE 9 将水体表面离散为一组 **44 字节紧凑三维水体三棱柱（Water Surface Prisms）**，先在 16x16 Tile 粒度分类为 **Bucket #0（纯水上）**、**Bucket #1（纯水下）** 和 **Bucket #2（跨界半沉）**，再仅对跨界半沉 Tile 逐像素求解近平面交集。

### 公共数据结构：44-Byte `WaterPrism`（`srv reg=88, stride=44`）

Buffer 第 `0` 号元素（offset `0..43`）存储全局水体元数据 Header，第 `1..numPrisms` 号元素（字节偏移 `i * 44`）存储每个水体三棱柱的 5 个半空间平面（3D 顶面 + 3D 底面 + 3 条 2D XY 凸边），其中所有平面法线均打包为 **FP16**，供 RDNA2 `v_fma_mix_f32` 直接混合精度求值：

```hlsl
struct WaterPrismHeader // Element 0 (bytes 0..43)
{
    uint  numPrisms;      // offset 0x00: 水体三棱柱总数
    uint  _pad0;          // offset 0x04
    float midWaterZ_High; // offset 0x08: 中层高度阈值上界（安全纯水下区上界）
    float globalMinZ;     // offset 0x0C: 全局最低水体 Z
    float globalMaxZ;     // offset 0x10: 全局最高水体 Z
    uint  _pad1;          // offset 0x14
    float midWaterZ_Low;  // offset 0x18: 中层高度阈值下界（安全纯水下区下界）
    uint  _pad2[4];       // offset 0x1C..0x2B
};

struct WaterPrismPacked // Element i = 1..numPrisms (44 bytes = 11 dwords)
{
    half2 nx_bot_top; // +0x00 (s0): .x(lo)=botPlane.nx, .y(hi)=topPlane.nx
    half2 ny_bot_top; // +0x04 (s1): .x(lo)=botPlane.ny, .y(hi)=topPlane.ny
    half2 nz_bot_top; // +0x08 (s2): .x(lo)=botPlane.nz, .y(hi)=topPlane.nz
    float topPlaneD;  // +0x0C (s3): dot(topNormal, P) + topPlaneD < 0
    float botPlaneD;  // +0x10 (s4): dot(botNormal, P) + botPlaneD < 0
    half2 edge0_ny_nx;// +0x14 (s5): .x(lo)=e0.ny, .y(hi)=e0.nx
    float edge0_d;    // +0x18 (s6): e0.nx*x + e0.ny*y + e0.d < 0
    half2 edge1_ny_nx;// +0x1C (s7): .x(lo)=e1.ny, .y(hi)=e1.nx
    float edge1_d;    // +0x20 (s8): e1.nx*x + e1.ny*y + e1.d < 0
    half2 edge2_ny_nx;// +0x24 (s9): .x(lo)=e2.ny, .y(hi)=e2.nx
    float edge2_d;    // +0x28 (s10): e2.nx*x + e2.ny*y + e2.d < 0
};
```

> **编码基准值**：输出掩码采用 UNORM8 有符号朝向计数基准：**`0x3f008081 = 0.501960814f = 128.0f / 255.0f`（`0x80`，零偏移 = 水上）** 与 **`0x3f018182 = 0.505882382f = 129.0f / 255.0f`（`0x81`，`+1` = 水下）**。后续光栅化水面正背面三角形时在此 `0x80` 基准上执行 `±1/255` 计数叠加即可完整判定任意深度像素是否在闭合水体内部。

---

### 2.1 `water_underwater_mask:CS_NearPlane_e90a4734_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `90 insns` | `512B` (`0x168..0x368`) | 常量池 `0B`
- **线程组**：`[numthreads(16, 16, 1)]`（直接 2D 网格派发）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t88` | `stride=44, dw=4` | `StructuredBuffer<WaterPrismPacked> g_WaterPrisms`（元素 0 为 Header） |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u8` | `dw=8` (2D Tex) | `RWTexture2D<unorm float> g_DstNearPlaneMaskTex`（`128/255` 水上，`129/255` 水下） |
| CBV | `s5` (slot 1) | `0x010` (byte `64`) | `b16` | `dw=4` | `TileDispatchCB`（offset `0..7`: `uint2 g_TileOffsetXY`） |
| CBV | `s5` (slot 1) | `0x018` (byte `96`) | `b15` | `dw=4` | `CameraNearPlaneCB`（offset `0..63`: 3x4 射线基矩阵 + `float3 camPos` + `float nearClip`） |

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: water_underwater_mask:CS_NearPlane_e90a4734_Wrapped
cbuffer TileDispatchCB : register(b16)
{
    uint2 g_TileOffsetXY; // [0x00..0x04] s0, s1
};

cbuffer CameraNearPlaneCB : register(b15)
{
    float4 g_RayBasisX;   // [0x00..0x0C] s0..s3: ray.x = s0*ndcX + s1*ndcY + s2
    float4 g_RayBasisY;   // [0x10..0x1C] s4..s7: ray.y = s4*ndcX + s5*ndcY + s6
    float4 g_RayBasisZ;   // [0x20..0x2C] s8..s11: ray.z = s8*ndcX + s9*ndcY + s10
    float3 g_CameraPos;   // [0x30..0x38] s12..s14
    float  g_NearClipDist;// [0x3C]       s15
};

StructuredBuffer<WaterPrismPacked> g_WaterPrisms         : register(t88);
RWTexture2D<unorm float>           g_DstNearPlaneMaskTex : register(u8);

[numthreads(16, 16, 1)]
void CS_NearPlane(uint3 groupId : SV_GroupID, uint3 groupThreadId : SV_GroupThreadID)
{
    // [0x000c..0x0064] 计算屏幕像素坐标，默认值为 128/255 (水上)
    uint2 pixelXY = ((g_TileOffsetXY + groupId.xy) << 4) + groupThreadId.xy;
    float outMask = 128.0f / 255.0f; // 0x3f008081 = 0.501960814f

    uint numPrisms = g_WaterPrisms[0].numPrisms;
    if (numPrisms != 0u)
    {
        // [0x0070..0x00b8] 直接从 UAV SQ_IMG_RSRC 硬件描述符 s[17:19] 位解包当前 Mip 宽高
        uint texW, texH;
        g_DstNearPlaneMaskTex.GetDimensions(texW, texH);

        // [0x00c8..0x0118] 重建当前像素对应的相机近平面世界坐标 P
        float2 uv  = float2(pixelXY) / float2(texW, texH);
        float  ndcX = uv.x *  2.0f - 1.0f;
        float  ndcY = uv.y * -2.0f + 1.0f;

        float3 rayDir = float3(
            g_RayBasisX.x * ndcX + g_RayBasisX.y * ndcY + g_RayBasisX.z,
            g_RayBasisY.x * ndcX + g_RayBasisY.y * ndcY + g_RayBasisY.z,
            g_RayBasisZ.x * ndcX + g_RayBasisZ.y * ndcY + g_RayBasisZ.z);
        float3 P = g_CameraPos + g_NearClipDist * rayDir; // v2, v3, v4

        // [0x0128..0x01e4] 遍历全部 1..numPrisms 个水体三棱柱，命中任意一个立即 Early-Exit
        for (uint i = 1; i <= numPrisms; ++i)
        {
            WaterPrismPacked prism = g_WaterPrisms[i];

            // [0x0148..0x01b4] 使用 v_fma_mix_f32 (FP16法线 x FP32坐标 + FP32偏移) 计算 5 个平面有符号距离
            float dTop = (float)prism.nx_bot_top.y * P.x + (float)prism.ny_bot_top.y * P.y
                       + (float)prism.nz_bot_top.y * P.z + prism.topPlaneD;
            float dBot = (float)prism.nx_bot_top.x * P.x + (float)prism.ny_bot_top.x * P.y
                       + (float)prism.nz_bot_top.x * P.z + prism.botPlaneD;
            float e0   = (float)prism.edge0_ny_nx.y * P.x + (float)prism.edge0_ny_nx.x * P.y + prism.edge0_d;
            float e1   = (float)prism.edge1_ny_nx.y * P.x + (float)prism.edge1_ny_nx.x * P.y + prism.edge1_d;
            float e2   = (float)prism.edge2_ny_nx.y * P.x + (float)prism.edge2_ny_nx.x * P.y + prism.edge2_d;

            // [0x0194..0x01bc] IEEE-754 符号位联合按位与：全部 5 个距离均严格为负 <-> bit31 为 1
            uint signAnd = asuint(dTop) & asuint(dBot) & asuint(e0) & asuint(e1) & asuint(e2);
            if ((int)signAnd < 0)
            {
                outMask = 129.0f / 255.0f; // 0x3f018182 = 0.505882382f (水下)
                break; // [0x01c8..0x01d8] Wave 内逐通道剔除，全员命中时整波提前退出
            }
        }
    }

    // [0x01e8..0x01fc] 写出近平面初始水下掩码
    g_DstNearPlaneMaskTex[pixelXY] = outMask;
}
```

#### RDNA2 指令级黑科技剖析
- **IEEE-754 符号位 5 平面无分支求交**：`[0x0194..0x01bc]` 将 5 个平面有符号距离直接视作 `uint32` 执行 4 次 `v_and_b32`，再用单条 `v_cmpx_gt_i32 0, v5` 检测 bit 31 是否为 `1`。由于 IEEE-754 负数 bit 31 为 `1`、正数与 `+0.0` 为 `0`，五值按位与的符号位为 `1` 等价于五平面同时满足 `< 0`，彻底消除了 4 次浮点比较与 4 次 SALU 掩码运算。
- **混合精度 `v_fma_mix_f32` 带宽腰斩**：将每对 3D 顶底平面法线和 2D 边法线打包为 FP16（每三棱柱仅 44B），计算时直接由硬件在 FMA 管线内零周期升精度到 FP32，不产生任何额外的 `v_cvt_f32_f16` 指令。
- **硬件纹理描述符位直读**：`[0x0070..0x00b0]` 直接从 `SQ_IMG_RSRC` (`s[17:19]`) 提取 `width`、`height` 与 `baseMip`，零内存延迟获得 `GetDimensions()`。

---

### 2.2 `water_underwater_mask:CS_NearPlaneTileClassification_16496727_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `99 insns` | `560B` (`0x168..0x398`) | 常量池 `0B`
- **线程组**：`[numthreads(16, 16, 1)]`（由 `CS_ClassifyTiles` 生成的间接派发参数驱动，仅处理 Bucket #2 跨界半沉 Tile）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t88` | `stride=44, dw=4` | `StructuredBuffer<WaterPrismPacked> g_WaterPrisms` |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u10` | `stride=4, dw=4` | `RWBuffer<uint> g_TileBucketListBuf`（`CS_ClassifyTiles` 写出的 3 桶 Tile 坐标表） |
| UAV | `s5` (slot 1) | `0x010` (byte `64`) | `u8` | `dw=8` (2D Tex) | `RWTexture2D<unorm float> g_DstNearPlaneMaskTex` |
| CBV | `s5` (slot 1) | `0x018` (byte `96`) | `b16` | `dw=4` | `ClassifyCB`（offset `24` / `0x18`: `uint g_BucketCapacityStride`） |
| CBV | `s5` (slot 1) | `0x020` (byte `128`) | `b15` | `dw=4` | `CameraNearPlaneCB`（同 2.1 节） |

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: water_underwater_mask:CS_NearPlaneTileClassification_16496727_Wrapped
cbuffer ClassifyCB : register(b16)
{
    uint _pad0[6];               // [0x00..0x14]
    uint g_BucketCapacityStride; // [0x18] s7: 每个分类桶在 g_TileBucketListBuf 中的容量步长
};

RWBuffer<uint> g_TileBucketListBuf : register(u10);

[numthreads(16, 16, 1)]
void CS_NearPlaneTileClassification(
    uint3 groupId       : SV_GroupID,
    uint3 groupThreadId : SV_GroupThreadID)
{
    // [0x0040..0x0088] 索引 Bucket #2（跨界半沉 Tile 桶：offset = 2 * g_BucketCapacityStride + GroupID.x）
    uint bucket2Base = g_BucketCapacityStride << 1; // [0x0040] * 2
    uint packedTile  = g_TileBucketListBuf[bucket2Base + groupId.x]; // [0x005c] buffer_load_format_x
    uint tileX       = packedTile & 0xFFFFu;        // [0x006c..0x0078] (packedTile << 4) & 0xFFFF0
    uint tileY       = (packedTile >> 16) & 0xFFFFu;// [0x0070] s_bfe_u32

    uint2 pixelXY = uint2(tileX, tileY) * 16u + groupThreadId.xy;

    // [0x0090..0x022c] 其余逻辑与 CS_NearPlane ([0x0060..0x01fc]) 逐指令完全同构：
    // 重建近平面世界坐标 P -> 遍历 WaterPrism 1..numPrisms -> 5 平面 FP16/FP32 符号位 AND 求交
    // 命中写 129/255 (0x3f018182)，未命中写 128/255 (0x3f008081)
    g_DstNearPlaneMaskTex[pixelXY] = EvaluateNearPlaneWaterPrisms(pixelXY);
}
```

---

### 2.3 `water_underwater_mask:CS_ClassifyTiles_ea3c29aa_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `290 insns` | `1,520B` (`0x168..0x758`) | 常量池 `0B`
- **线程组**：`[numthreads(32, 1, 1)]`（每线程分类 1 个 16x16 屏幕 Tile）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t88` | `stride=44, dw=4` | `StructuredBuffer<WaterPrismPacked> g_WaterPrisms`（含 Header Z 区间阈值） |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u9` | `stride=1, dw=4` | `RWByteAddressBuffer g_BucketCountersBuf`（3 个桶计数器，按 64B 步长对齐） |
| UAV | `s5` (slot 1) | `0x010` (byte `64`) | `u10` | `stride=4, dw=4` | `RWBuffer<uint> g_TileBucketListBuf`（打包输出 `(tileY << 16) \| tileX`） |
| CBV | `s5` (slot 1) | `0x018` (byte `96`) | `b16` | `dw=4` | `ClassifyCB`（offset `0..31`: `tileStartXY, numTilesXY, screenWH, bucketStride, skip2DCheck`） |
| CBV | `s5` (slot 1) | `0x020` (byte `128`) | `b15` | `dw=4` | `CameraNearPlaneCB`（同 2.1 节） |

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: water_underwater_mask:CS_ClassifyTiles_ea3c29aa_Wrapped
cbuffer ClassifyCB : register(b16)
{
    uint2 g_TileStartXY;          // [0x00..0x04] s0, s1
    uint2 g_NumTilesXY;           // [0x08..0x0C] s2, s3
    uint2 g_ScreenWH;             // [0x10..0x14] s20, s21
    uint  g_BucketCapacityStride; // [0x18]       s22
    uint  g_Skip2DPrismCheck;     // [0x1C]       s23 (非 0 时跳过 2D XY 覆盖测试，假定全覆盖)
};

StructuredBuffer<WaterPrismPacked> g_WaterPrisms       : register(t88);
RWByteAddressBuffer                g_BucketCountersBuf : register(u9);
RWBuffer<uint>                     g_TileBucketListBuf : register(u10);

[numthreads(32, 1, 1)]
void CS_ClassifyTiles(uint3 dispatchThreadId : SV_DispatchThreadID)
{
    // [0x000c..0x0034] 越界剔除
    uint tid = dispatchThreadId.x;
    if (tid >= g_NumTilesXY.x * g_NumTilesXY.y)
        return;

    // [0x0038..0x00e0] 无硬件整除的精确无符号除法：计算 2D Tile 坐标
    uint tileY = tid / g_NumTilesXY.x + g_TileStartXY.y; // v1
    uint tileX = tid % g_NumTilesXY.x + g_TileStartXY.x; // v0

    // [0x00e8..0x0140] 计算 16x16 Tile 四个像素角点 (x*16, x*16+15) x (y*16, y*16+15) 的 NDC 坐标
    float2 uvMin = float2(tileX * 16u,      tileY * 16u)      / float2(g_ScreenWH);
    float2 uvMax = float2(tileX * 16u + 15, tileY * 16u + 15) / float2(g_ScreenWH);
    float  ndcX0 = uvMin.x *  2.0f - 1.0f, ndcX1 = uvMax.x *  2.0f - 1.0f;
    float  ndcY0 = uvMin.y * -2.0f + 1.0f, ndcY1 = uvMax.y * -2.0f + 1.0f;

    // [0x0144..0x01bc] 阶段 1：仅求 4 角点世界坐标 Z，得 [tileMinZ, tileMaxZ]
    float z00 = g_CameraPos.z + g_NearClipDist * (g_RayBasisZ.x * ndcX0 + g_RayBasisZ.y * ndcY0 + g_RayBasisZ.z);
    float z10 = g_CameraPos.z + g_NearClipDist * (g_RayBasisZ.x * ndcX1 + g_RayBasisZ.y * ndcY0 + g_RayBasisZ.z);
    float z01 = g_CameraPos.z + g_NearClipDist * (g_RayBasisZ.x * ndcX0 + g_RayBasisZ.y * ndcY1 + g_RayBasisZ.z);
    float z11 = g_CameraPos.z + g_NearClipDist * (g_RayBasisZ.x * ndcX1 + g_RayBasisZ.y * ndcY1 + g_RayBasisZ.z);
    float tileMinZ = min(min(z00, z10), min(z01, z11)); // v2
    float tileMaxZ = max(max(z00, z10), max(z01, z11)); // v3

    // [0x01bc..0x01d8] 粗 Z 剔除：与全局水体高度范围 [globalMinZ, globalMaxZ] 不相交 -> 直接判 Bucket #0 (纯水上)
    float globalMinZ = g_WaterPrisms[0].globalMinZ; // s20 (offset 12)
    float globalMaxZ = g_WaterPrisms[0].globalMaxZ; // s21 (offset 16)
    uint  bucketId   = 0u;                          // v8: 0=纯水上, 1=纯水下, 2=跨界半沉

    if (!(tileMinZ > globalMaxZ || tileMaxZ < globalMinZ))
    {
        bool allCornersInside  = true;  // v10 = -1
        bool allCornersOutside = false; // v8  = 0

        // [0x01e4..0x04ec] 阶段 2：若未跳过 2D 测试，计算 Tile 世界 XY AABB 并检验角点是否落入水体 2D 凸域
        if (g_Skip2DPrismCheck == 0u)
        {
            // 计算 4 角点世界坐标 X, Y -> [minX, maxX], [minY, maxY]
            float2 minXY, maxXY;
            ComputeTileNearPlaneWorldXYBounds(ndcX0, ndcX1, ndcY0, ndcY1, minXY, maxXY);
            uint numPrisms = g_WaterPrisms[0].numPrisms;

            bool allIn  = true; // v19
            bool allOut = true; // v9
            // [0x0310..0x04d4] 循环遍历 AABB 8 角点（编译器消除了 Z 后仍保持 4x2=8 次迭代）
            for (uint c = 0; c < 8; ++c)
            {
                float px = (c & 1u) ? maxXY.x : minXY.x;
                float py = ((c >> 1) & 1u) ? maxXY.y : minXY.y;

                bool insideAny = false;
                for (uint i = 1; i <= numPrisms; ++i)
                {
                    // [0x0348..0x03c8] 仅加载 3 条 2D 边 (offset +20, +36)，符号位 AND 判内
                    WaterPrismPacked p = g_WaterPrisms[i];
                    float e0 = (float)p.edge0_ny_nx.y * px + (float)p.edge0_ny_nx.x * py + p.edge0_d;
                    float e1 = (float)p.edge1_ny_nx.y * px + (float)p.edge1_ny_nx.x * py + p.edge1_d;
                    float e2 = (float)p.edge2_ny_nx.y * px + (float)p.edge2_ny_nx.x * py + p.edge2_d;
                    if ((int)(asuint(e0) & asuint(e1) & asuint(e2)) < 0)
                    {
                        insideAny = true;
                        break;
                    }
                }
                allIn  = allIn  &&  insideAny;
                allOut = allOut && !insideAny;
            }
            allCornersInside  = allIn;
            allCornersOutside = allOut;
        }

        // [0x04f0..0x05ac] 阶段 3：5 区间 Z 分层判定
        if (allCornersInside)
        {
            float midHigh = g_WaterPrisms[0].midWaterZ_High; // offset 8
            float midLow  = g_WaterPrisms[0].midWaterZ_Low;  // offset 24

            // 将 tileMaxZ 与 tileMinZ 分别归入 5 个独热高度带 {1, 2, 4, 8, 16}：
            // > globalMaxZ -> zone=1 (纯水上 bucket 0)
            // (midHigh, globalMaxZ] -> zone=2 (波浪/水面跨界带 bucket 2)
            // (midLow,  midHigh]    -> zone=4 (安全纯水下带 bucket 1)
            // (globalMinZ, midLow]  -> zone=8 (水底跨界带 bucket 2)
            // <= globalMinZ         -> zone=16 (水底以下纯水上/无水 bucket 0)
            uint zoneMax = 1u, singleZoneBucket = 0u;
            if (tileMaxZ <= globalMaxZ)
            {
                zoneMax = 2u; singleZoneBucket = 2u;
                if (tileMaxZ <= midHigh)
                {
                    zoneMax          = (tileMaxZ > midLow) ? 4u : ((tileMaxZ > globalMinZ) ? 8u : 16u);
                    singleZoneBucket = (tileMaxZ > midLow) ? 1u : ((tileMaxZ > globalMinZ) ? 2u : 0u);
                }
            }

            uint zoneMin = 2u;
            if (tileMinZ <= midHigh)
            {
                zoneMin = (tileMinZ > midLow) ? 4u : ((tileMinZ > globalMinZ) ? 8u : 16u);
            }
            // 若 tileMinZ 与 tileMaxZ 落入同一高度带则采用其纯分类，否则跨带强制归入 Bucket #2
            bucketId = (zoneMax == zoneMin) ? singleZoneBucket : 2u;
        }
        else
        {
            // [0x059c..0x05a8] 全在 2D 投影外 -> Bucket #0；部分在内部分在外 -> Bucket #2
            bucketId = allCornersOutside ? 0u : 2u;
        }
    }

    // [0x05ac..0x05ec] 阶段 4：按 64 字节步长原子递增桶计数（可直接兼任 DispatchIndirectArgs.x）并写入 Tile 列表
    uint slotIdx;
    g_BucketCountersBuf.InterlockedAdd(bucketId << 6, 1u, slotIdx); // [0x05c8] buffer_atomic_add glc
    uint packedXY = (tileY << 16) | tileX;
    g_TileBucketListBuf[bucketId * g_BucketCapacityStride + slotIdx] = packedXY;
}
```

#### RDNA2 指令级黑科技剖析
- **64B 缓存行对齐的原子计数器**：`[0x05b4]` 将 `bucketId` 左移 6 位（乘 64 字节）作为 `buffer_atomic_add` 偏移。这既完全消除了 3 个桶计数器之间的 L1/L2 Cache Line False Sharing，又让每个计数器天然对齐为独立的间接派发参数槽。
- **两级剔除延迟计算 XY**：仅当 Tile 的 4 角点 `Z` 范围与全局水体高度带 `[globalMinZ, globalMaxZ]` 相交时，才进入 `L_01ec` 计算 X/Y 世界坐标与 2D 凸多边形求交，绝大多数天空和地面 Tile 在 110 条指令内直接快速归桶退出。

---

## 三、scattering_transmittance_system：Froxel 体积雾光源重要性采样

### 3.1 `scattering_transmittance_system:CS_GenerateLightImportanceSampleVolume_fa145260_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `381 insns` | `2,092B` (`0x168..0x994`) | 常量池 `0B`
- **线程组**：`[numthreads(4, 4, 4)]`（每线程构建 1 个 3D Froxel 的光源重要性采样表）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` (slot 0) | `0x018` (byte `96`) | `t46` | `stride=4, dw=4` | `Buffer<half> g_GlobalDepthRangeBuf`（索引 `0x400=1024` 处存 FP16 全局深度上限） |
| SRV | `s4` (slot 0) | `0x048` (byte `0x120`) | `t13` | `stride=2048, dw=4` | `StructuredBuffer g_ClusterGridParams`（offset `0x510`: `numClusterY, numClusterZ, tileSizePx`） |
| SRV | `s4` (slot 0) | `0x050` (byte `0x140`) | `t47` | `stride=512, dw=4` | `StructuredBuffer<ClusterLight> g_LightArrayBuf`（含位置、FP16 半径倒数平方、FP16 聚光方向与锥角参数） |
| SRV | `s4` (slot 0) | `0x060` (byte `0x180`) | `t55` | `stride=16, dw=4` | `StructuredBuffer<float4> g_LightIntensityBuf`（offset `12`: `.w` 通道存光源等效亮度/权重） |
| SRV | `s4` (slot 0) | `0x070` (byte `0x1c0`) | `t44` | `stride=4, dw=4` | `Buffer<uint> g_ClusterLightBitmaskBuf`（每 Cluster 占 13 dword：1 header + 12x32=384-bit 光源掩码） |
| SRV | `s4` (slot 0) | `0x1b0` (byte `0x6c0`) | `t45` | `dw=8` (2D Tex) | `Texture2D<float2> g_TileDepthBoundsTex`（`.g` 通道存每 Cluster Tile 最大深度） |
| CBV | `s4` (slot 0) | `0x328` (byte `0xca0`) | `b11` | `dw=4` | `VolumetricFogCB`（offset `0x9c0`: `float2 g_InvFroxelDimXY`） |
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t16` | `stride=288, dw=4` | `StructuredBuffer g_CameraFrustumCB`（offset `16..55`: 相机射线基向量；offset `52`: `minDepth`; `68..75`: `screenSizeXY`） |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u44` | `dw=8` (3D Tex) | `RWTexture3D<unorm float4> g_DstLightCDFAndHeroTex`（`.xyz` = 4 槽归一化 CDF[0..2]，`.w` = `heroLightId / 255.0`） |
| UAV | `s5` (slot 1) | `0x010` (byte `64`) | `u47` | `dw=8` (3D Tex) | `RWTexture3D<uint4> g_DstLightIndicesTex`（次强 4 盏随机重要性采样光源的 8-bit ID，空槽为 `255`） |

#### 精确数学模型（全部常量核验）
1. **Froxel 指数切片深度公式（`[0x008c..0x00d8]`）**：
   $$z_{\text{linear}}(k) = \frac{300}{31}\left(2^{\frac{5}{256} k} - 1\right) \approx 9.67741871 \cdot \left(2^{0.01953125 \cdot k} - 1\right)$$
   - `0x3ca00000 = 0.01953125f = 5.0f / 256.0f`
   - `0x411ad6b5 = 9.67741871f = 300.0f / 31.0f`（覆盖 5 个倍频程，$k=256$ 时精准映射到 $300.0\text{ m}$）
2. **点光/聚光灯辐射权重估计（`[0x0320..0x0438]`）**：
   - 距离窗口衰减：
     $$A_{\text{dist}} = \frac{\operatorname{saturate}(1 - d^2 \cdot r_{\text{inv}}^2)}{\max(d^2,\ 0.01)}$$
   - 聚光灯类型判定：`((asuint(spotData) & 0xC0000000u) == 0x40000000u)`（汇编中利用内联常量 `-2.0f` 和 `2.0f` 的 IEEE-754 位模式等价表达 `0xC0000000` 和 `0x40000000`！）
   - 聚光灯 7 次光滑角度衰减多项式（`[0x03e8..0x0424]`）：
     $$t = \operatorname{saturate}\left(\langle -\hat{L}, \hat{D}_{\text{spot}}\rangle \cdot c_{\text{scale}} + c_{\text{bias}}\right)$$
     $$A_{\text{spot}}(t) = t^2 - t^3 + 3t^5 - 2t^7 + 0.01$$
     （边界值 $A_{\text{spot}}(0) = 0.01$ 防止零 PDF 导致无偏采样除零，$A_{\text{spot}}(1) = 1.01$；总权重 $W = A_{\text{dist}} \cdot A_{\text{spot}} \cdot I_{\text{light}}$）
3. **1 盏确定性主光源 + 4 盏随机重要性采样光源分离架构（`[0x042c..0x04f8]` & `[0x07c8..0x0828]`）**：
   - 实时维护 **Top-1 Hero Light** `(heroW, heroId)` 与 **Top 2..5 Pool** `(poolW[0..3], poolId[0..3])`。每当新光源到来：先与 `heroW` 比较，胜者占领 `hero`，败者（`min(w_new, heroW)`）再挑战 `poolW[0..3]` 中最弱的一槽！
   - 最终将 `heroId` 编码为 `heroId / 255.0f`（`0x3b808081`）藏入 CDF 纹理的 `.w` 通道，将 `poolW[0..3]` 归一化构造 3 分割点 CDF 存入 `.xyz`，将 `poolId[0..3]` 存入另一张 `RGBA8_UINT` 3D 纹理。

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: scattering_transmittance_system:CS_GenerateLightImportanceSampleVolume_fa145260_Wrapped
[numthreads(4, 4, 4)]
void CS_GenerateLightImportanceSampleVolume(uint3 dispatchThreadId : SV_DispatchThreadID)
{
    uint3 froxelId = dispatchThreadId; // v0, v1, v2

    // [0x008c..0x00d8] 指数 Froxel 深度切片: 9.677419 * (2^(0.01953125 * z) - 1)
    float linearDepth = 9.67741871f * (exp2(0.01953125f * (float)froxelId.z) - 1.0f); // v20

    // [0x00dc..0x0244] 计算所属 3D Light Cluster 索引
    float2 uv      = (float2(froxelId.xy) + 0.5f) * g_InvFroxelDimXY;
    uint2  pixelXY = uint2(uv * g_ScreenSizeXY);
    uint2  tileXY  = pixelXY / g_ClusterTileSizePx; // [0x00e4..0x0198] 软件无符号除法

    float  tileMaxD  = g_TileDepthBoundsTex.Load(int3(tileXY, 0)).g;
    float  globalCap = (float)g_GlobalDepthRangeBuf[1024]; // half -> float
    float  clampedD  = median3(tileMaxD, g_CameraMinDepth, globalCap); // [0x0214] v_med3_f32
    uint   clusterZ  = min(g_NumClusterZ - 1u,
                           (uint)(saturate(linearDepth / clampedD) * (float)g_NumClusterZ));
    uint   clusterIdx = (tileXY.x * g_NumClusterY + tileXY.y) * g_NumClusterZ + clusterZ;

    // [0x01e0..0x0284] 重建 Froxel 中心在相机相对世界空间中的坐标 P
    float2 ndc = float2(uv.x * 2.0f - 1.0f, uv.y * -2.0f + 1.0f);
    float3 P   = linearDepth * float3(
        g_CamBasisX.x * ndc.x + g_CamBasisX.y * ndc.y + g_CamBasisX.z,
        g_CamBasisY.x * ndc.x + g_CamBasisY.y * ndc.y + g_CamBasisY.z,
        g_CamBasisZ.x * ndc.x + g_CamBasisZ.y * ndc.y + g_CamBasisZ.z);

    // 初始化：1 盏 Hero 主光 + 4 盏随机重要性采样光
    float heroW = 0.0f;           uint heroId = 255u;         // v16, v5
    float poolW[4] = {0,0,0,0};   uint poolId[4] = {255,255,255,255}; // (v8,v11),(v10,v9),(v3,v7),(v6,v4)

    // [0x025c..0x07c4] 遍历该 Cluster 的 12 个 uint32 光源位掩码（stride=13, +1 跳过 header，每次 2 字展开）
    uint maskBase = clusterIdx * 13u + 1u;
    for (uint wordIdx = 0; wordIdx < 12; ++wordIdx)
    {
        uint mask = g_ClusterLightBitmaskBuf[maskBase + wordIdx];
        while (mask != 0u)
        {
            uint bit     = firstbitlow(mask); // [0x02c0] v_ffbl_b32
            mask        ^= (1u << bit);       // [0x02ec] 清掉已处理位
            uint lightId = (wordIdx << 5) + bit;

            // [0x02d0..0x0318] 去重且只接受 ID < 256 的光源（8-bit 索引约束）
            if (lightId >= 256u || lightId == heroId ||
                lightId == poolId[0] || lightId == poolId[1] ||
                lightId == poolId[2] || lightId == poolId[3])
                continue;

            // [0x0320..0x0384] 加载光源位置、FP16 衰减半径与亮度表
            ClusterLight L = g_LightArrayBuf[lightId];
            float3 toLight = L.pos - P;
            float  distSq  = dot(toLight, toLight);
            float  atten   = saturate(1.0f - distSq * (float)L.invRadiusSq) / max(distSq, 0.01f);

            // [0x0384..0x0428] 聚光灯 (bits[31:30] == 0b01) 额外施加 7 次光滑锥角衰减
            if ((L.flagsAndDirZ & 0xC0000000u) == 0x40000000u)
            {
                float3 spotDir = normalize(float3(L.spotDirXY, L.spotDirZ));
                float  cosAng  = dot(-toLight * rsqrt(distSq), spotDir);
                float  t       = saturate(cosAng * (float)L.spotCosScale + (float)L.spotCosBias);
                float  t2      = t * t;
                float  poly    = (t - t2) + (t2 * t2) * (3.0f - 2.0f * t2);
                atten         *= (poly * t + 0.01f);
            }

            float intensity = g_LightIntensityBuf[L.propIdx & 0x1FFu].w;
            float w         = atten * intensity;

            // [0x042c..0x04f8] Top-1 Hero 替换 + 败者进入 Top 2..5 最小槽竞争
            float candW  = min(w, heroW);
            uint  candId = (w > heroW) ? heroId : lightId;
            heroId       = (w > heroW) ? lightId : heroId;
            heroW        = max(w, heroW);

            // 找出 4 槽中的最小权重槽
            uint  minIdx = (poolW[1] < poolW[0]) ? 1u : 0u;
            float minVal = min(poolW[0], poolW[1]);
            if (poolW[2] < minVal) { minVal = poolW[2]; minIdx = 2u; }
            if (poolW[3] < minVal) { minVal = poolW[3]; minIdx = 3u; }

            if (candW > minVal)
            {
                poolW[minIdx]  = candW;
                poolId[minIdx] = candId;
            }
        }
    }

    // [0x07c8..0x0828] 写出次强 4 光 ID 体积纹理 与 3-Split 归一化 CDF + Hero ID 体积纹理
    g_DstLightIndicesTex[froxelId] = uint4(poolId[0], poolId[1], poolId[2], poolId[3]);

    float  w01  = poolW[0] + poolW[1];
    float  wSum = w01 + poolW[2] + poolW[3];
    float3 cdf  = float3(0.0f, 0.0f, 0.0f);
    if (wSum > 0.0f)
    {
        float invSum = rcp(wSum);
        cdf = float3(poolW[0] * invSum, w01 * invSum, (w01 + poolW[2]) * invSum);
    }
    g_DstLightCDFAndHeroTex[froxelId] = float4(cdf, (float)heroId * (1.0f / 255.0f));
}
```

#### RDNA2 指令级黑科技剖析
- **浮点内联常量伪装整数掩码**：`[0x0384..0x0388]` 中 `v_and_b32 v30, -2.0, v23` 与 `v_cmpx_eq_u32 2.0, v30` 巧妙借用了 IEEE-754 `-2.0f = 0xC0000000` 和 `2.0f = 0x40000000` 这两个 RDNA2 单周期内联字面量，避免了 64-bit VOP3/literal32 指令编码膨胀，精准提取最高 2-bit 光源类型标志。
- **零浪费 8 字节 Froxel 光源采样表**：把必采的 Hero Light ID 压缩进 CDF 纹理原本恒为 `1.0` 的第 4 通道（`.w`），使得每个 Froxel 仅耗费两张 `RGBA8` 3D 纹理就能提供 **1 确定性 + 4 重要性采样** 的 5 光源评估能力。

---

## 四、vfx_lightningStrike：高度场雷击落点选择

### 4.1 `vfx_lightningStrike:CS_Lightning_PointSelection_404c97e4_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `193 insns` | `992B` (`0x168..0x548`) | 常量池 `0B`
- **线程组**：`[numthreads(64, 1, 1)]`（单 Wave64；每组处理 1 次雷击的最多 `64 x 4 = 256` 个候选点）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` | `0x000` (byte `0`) | `t290` | `stride=16, dw=4` | `StructuredBuffer<float4> g_CandidatePoints`（`.xyz` = 世界落点，`.w` = 代价评分，有效值 `[0, FLT_MAX)`，负值无效） |
| UAV | `s4` | `0x008` (byte `32`) | `u21` | `stride=16, dw=4` | `RWStructuredBuffer<float4> g_DstSelectedPoints`（每雷击实例 `GroupID.x` 写出全局最优 `float4(pos, score)`） |
| CBV | `s4` | `0x010` (byte `64`) | `b26` | `dw=4` | `LightningStrikeCB`（offset `68` / `0x44`: `uint g_GridDim`，单次雷击候选数 = `g_GridDim * g_GridDim`） |

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: vfx_lightningStrike:CS_Lightning_PointSelection_404c97e4_Wrapped
cbuffer LightningStrikeCB : register(b26)
{
    uint _pad0[17];  // [0x00..0x40]
    uint g_GridDim;  // [0x44] (byte 68) 候选高度场搜索网格边长（最大 16 -> 256 点）
};

StructuredBuffer<float4>   g_CandidatePoints   : register(t290);
RWStructuredBuffer<float4> g_DstSelectedPoints : register(u21);

groupshared float4 gs_BestPoint[64]; // 1,024 bytes

[numthreads(64, 1, 1)]
void CS_Lightning_PointSelection(
    uint3 groupId       : SV_GroupID,
    uint3 groupThreadId : SV_GroupThreadID)
{
    uint tid         = groupThreadId.x;               // v0 in [0..63]
    uint numPerGroup = g_GridDim * g_GridDim;         // [0x004c] s12
    uint baseIdx     = groupId.x * numPerGroup;       // [0x0050] s3

    // [0x000c..0x018c] 阶段 1：每线程串行扫描 4 个连续高度场候选点 [tid*4 .. tid*4+3]，执行有效 ArgMin
    float4 best = float4(asfloat(0x7fc00000u), asfloat(0x7fc00000u),
                         asfloat(0x7fc00000u), asfloat(0x7f7fffffu)); // (qNaN, qNaN, qNaN, FLT_MAX)
    uint startLocal = tid << 2;

    [unroll(4)]
    for (uint k = 0; k < 4; ++k)
    {
        uint localIdx = startLocal | k;
        if (localIdx < numPerGroup)
        {
            float4 cand = g_CandidatePoints[baseIdx + localIdx];
            // 仅接受 score >= 0 且小于当前最优 score 的候选点（负值代表被遮挡或无效高度点）
            if (cand.w >= 0.0f && cand.w < best.w)
                best = cand;
        }
    }

    // [0x0190..0x01a8] 写入片上 LDS
    gs_BestPoint[tid] = best;

    // [0x01ac..0x036c] 阶段 2：单 Wave64 无 s_barrier 懒加载树形 ArgMin 归约 (32 -> 16 -> 8 -> 4 -> 2)
    [unroll]
    for (uint stride = 32; stride >= 2; stride >>= 1)
    {
        // 依靠 Wave64 锁步 + s_waitcnt lgkmcnt(0) 同步，无需硬件 barrier
        if (tid < stride)
        {
            float scoreA = gs_BestPoint[tid].w;
            float scoreB = gs_BestPoint[tid + stride].w;
            // 仅当右侧更优时才加载其 .xyz 并覆写左侧，节省 75% 无用 LDS 带宽
            if (scoreA > scoreB)
            {
                float3 posB = gs_BestPoint[tid + stride].xyz;
                gs_BestPoint[tid] = float4(posB, scoreB);
            }
        }
    }

    // [0x0370..0x03dc] 阶段 3：0 号线程做最后 2->1 决胜并写出结果
    if (tid == 0u)
    {
        float4 p0 = gs_BestPoint[0];
        float  w1 = gs_BestPoint[1].w;
        float4 winner = (p0.w <= w1) ? p0 : float4(gs_BestPoint[1].xyz, w1);
        g_DstSelectedPoints[groupId.x] = winner;
    }
}
```

#### RDNA2 指令级黑科技剖析
- **零屏障 Wave64 规约 + 懒加载 `.xyz`**：64 线程全部处于单个 Wave64 内锁步推进，整套 6 级规约树（32->16->8->4->2->1）**零 `s_barrier` 指令**，每次迭代仅先读 4 字节 `.w` 分数比较，只有真正发生更优替换的 Lane 才读取其余 12 字节 `.xyz` 坐标并回写，极大降低了 LDS 端口压力。
- **位或索引生成**：`[0x00ac, 0x00f8, 0x0144]` 利用 `startLocal = tid << 2` 低两位恒为 0 的性质，用 `v_or_b32 {1,2,3}, v1` 替代整数加法。

---

## 五、BilateralGrid：双边网格自动曝光统计

### 5.1 `BilateralGrid:CS_ComputeLuminanceBilateralGrid_fd055897_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `463 insns` | `2,660B` (`0x168..0xbcc`) | 常量池 `0B`
- **线程组**：`[numthreads(8, 8, 1)]`（单 Wave64，每组跨步 `8 x 8` 扫描屏幕上 **`64 x 64`** 像素块；片上 LDS 分配 **`64 x 32 = 2,048` 个 `uint32` = `8 KB`** 线程私有直方图）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| Sampler | `s0` (slot 6) | `0x000` | `s3` | immediate (`0x92, 0xc00000, 0x14500000, 0`) | 硬件内联双线性 Clamp-to-Edge 采样器 |
| SRV | `s4` (slot 0) | `0x020` (byte `0x80`) | `t72` | `stride=16, dw=4` | `StructuredBuffer<float4> g_ExposureBuf`（offset `0`: 当前曝光缩放系数 `s30`） |
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t74` | `dw=8` (2D Tex) | `Texture2D<float4> g_AutoExposureMetaTex`（`[4,0].gb` = `[minLum, maxLum]`，`[2,0].rgb` = 垂直渐变控制点，`[3,0].rgb` = 水平渐变控制点） |
| SRV | `s5` (slot 1) | `0x008` (byte `32`) | `t75` | `dw=8` (2D Tex) | `Texture2D<float3> g_SceneColorTex`（主场景 HDR 色彩纹理） |
| SRV | `s5` (slot 1) | `0x010` (byte `64`) | `t76` | `dw=8` (2D Tex) | `Texture2D<float3> g_BlendOverlayColorTex`（可选椭圆渐晕/叠加源纹理） |
| UAV | `s5` (slot 1) | `0x018` (byte `96`) | `u6` | `dw=8` (3D Tex) | `RWTexture3D<float2> g_DstBilateralGrid3D`（尺寸 `gridW x gridH x 32`，每体素存 `(sumLogLum, sumWeight)`） |
| CBV | `s5` (slot 1) | `0x020` (byte `128`) | `b5` | `dw=4` | `BilateralGridCB`（256B：垂直/水平 3 段屏幕渐变参数、旋转椭圆渐晕矩阵、分辨率与倒数） |

#### 核心亮度分箱与 16+16 定点 LDS 累加公式（精确验算）
1. **Rec.709 亮度计算与动态曝光窗钳制（`[0x0508..0x0544]`）**：
   $$L = 0.2125 \cdot (E \cdot R) + 0.7154 \cdot (E \cdot G) + 0.0721 \cdot (E \cdot B)$$
   （精确 hex 常数：`0x3e59999a = 0.2125f`, `0x3f372474 = 0.7154f`, `0x3d93a92a = 0.0721f`）
   $$L_c = \operatorname{clamp}(L,\ L_{\min},\ L_{\max})$$
2. **对数亮度归一化与 32 层双桶线性 Splatting（`[0x0530..0x05fc]`）**：
   - 防零极小值 $\epsilon = 10^{-8}$ (`0x322bcc77 = 9.99999994e-9f`，注：反汇编注释误标为 f16，实为标准 FP32 `1e-8f`)：
   $$\ell_{\min} = \log_2(L_{\min} + \epsilon), \quad \ell_{\max} = \log_2(L_{\max} + \epsilon), \quad \Delta\ell = \max(\ell_{\max} - \ell_{\min},\ \epsilon)$$
   $$u = \frac{\log_2(L_c + \epsilon) - \ell_{\min}}{\Delta\ell}, \quad z = \operatorname{saturate}(u) \cdot 31.0$$
   - 沿亮度 Z 轴做线性帐篷核双桶（Tent Filter）分配至 `bin0 = min(31, uint(z))` 与 `bin1 = min(31, bin0 + 1)`，权重分别为 `w0 = 1 - frac(z)` 与 `w1 = frac(z)`。
3. **线程私有 8KB LDS 与无溢出 16+16 定点打包（`[0x0574..0x05fc]`）**：
   - 每个线程独占 32 个 `uint32`（基址 `((tid.x << 3) + tid.y) << 7` 字节），彻底零原子争用！
   - 将每个像素对桶 `b` 的贡献按 **512 倍（`0x44000000 = 512.0f`）** 定点量化并打包入单个 `uint32`：
     $$\text{packed} = \Big(\lfloor 512 \cdot u \cdot w \rfloor \ll 16\Big) \;\Big|\; \Big(\lfloor 512 \cdot w \rfloor \ \&\ \text{0xFFFF}\Big)$$
   - 因为单线程最多遍历 `8 x 8 = 64` 像素，最大权重和与最大加权亮度均满足 $64 \times 512 = 32768 < 65535$，**数学上严格保证低 16 位永不向高 16 位进位**！
4. **64->1 归约与还原真实对数亮度（`[0x0624..0x0a58]`）**：
   - 仅前 32 线程活跃（每线程负责 1 个亮度层 `bin in [0..31]`），通过 `ds_read2st64_b32` 跨 64 线程汇总，再由 `v_cvt_f32_u32_sdwa` 硬件拆解高/低 16 位并乘 `0x3b000000 = 1/512 = 0.001953125f`，还原真实加权对数亮度：
     $$\text{accumLogLum} = \sum_{k=0}^{63} \left(\hat{U}_k + \hat{W}_k \cdot \ell_{\min} \cdot \Delta\ell^{-1}\right) \cdot \Delta\ell = \sum_i w_i \log_2(L_i + 10^{-8})$$

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: BilateralGrid:CS_ComputeLuminanceBilateralGrid_fd055897_Wrapped
groupshared uint gs_ThreadHist[64][32]; // 8,192 bytes: 64 线程各自独占 32 桶 (高16位=u*w*512, 低16位=w*512)

[numthreads(8, 8, 1)]
void CS_ComputeLuminanceBilateralGrid(
    uint3 groupId       : SV_GroupID,
    uint3 groupThreadId : SV_GroupThreadID)
{
    // [0x003c..0x0128] 清零当前线程私有 32 个直方图桶（16 条 ds_write2_b32）
    uint privSlot = (groupThreadId.x << 3) + groupThreadId.y; // v4 >> 7
    [unroll] for (uint b = 0; b < 32; ++b) gs_ThreadHist[privSlot][b] = 0u;

    // [0x008c, 0x0150..0x0158] 加载动态曝光窗 [minLum, maxLum] 并加 eps = 1e-8f (0x322bcc77)
    float2 lumBounds = g_AutoExposureMetaTex.Load(int3(4, 0, 0)).gb;
    float  minLumEps = lumBounds.x + 1e-8f;
    float  maxLumEps = lumBounds.y + 1e-8f;
    float  logMin    = log2(minLumEps);
    float  logRange  = max(log2(maxLumEps) - logMin, 1e-8f);
    float  invRange  = rcp(logRange);

    uint baseX = (groupId.x << 6) + groupThreadId.x; // 64x64 块起点
    uint baseY = (groupId.y << 6) + groupThreadId.y;

    // [0x0160..0x0620] 8x8 双重步进循环（步长 8），覆盖 64x64 屏幕 Tile
    for (uint dy = 0; dy < 64; dy += 8)
    {
        uint py = baseY + dy;
        for (uint dx = 0; dx < 64; dx += 8)
        {
            uint px = baseX + dx;
            if (px >= g_ImageWidth || py >= g_ImageHeight)
                continue;

            float2 uv = (float2(px, py) + 0.5f) * g_InvImageSize;

            // [0x01c8..0x0420] 采样场景 HDR 颜色，并乘以可分离 V x H 三控制点屏幕渐变调色权重
            float3 sceneRGB = g_SceneColorTex.SampleLevel(g_LinearClampSamp, uv, 0.0f).rgb;
            float3 gradV    = Eval3PointScreenGradientV(g_AutoExposureMetaTex.Load(int3(2,0,0)).rgb, uv.y);
            float3 gradH    = Eval3PointScreenGradientH(g_AutoExposureMetaTex.Load(int3(3,0,0)).rgb, uv.x);
            float3 color    = sceneRGB * gradV * gradH;

            // [0x0424..0x0504] 若启用叠加混合 (g_BlendBase != 0)，计算旋转椭圆 exp2 渐晕遮罩并与 t76 混合
            if (g_BlendBase != 0.0f)
            {
                float vigMask = 0.0f;
                if (g_VignetteStrength != 0.0f)
                {
                    float2 d  = uv - g_VignetteCenter;
                    float2 rd = mul(g_VignetteRotScale2x2, d);
                    float  r2 = max(0.0f, g_VignetteFalloff * (dot(rd, rd) - g_VignetteInnerR2));
                    // [0x046c..0x04ac] 分段 exp2 渐晕曲线 (0x3f7f8034 = 0.99805f ≈ 1 - 2^-9)
                    float curve = (r2 < 1.0f)
                                ? (1.0f - exp2(-10.0f * r2))
                                : (0.99805f + ((r2 > 1.0f) ? exp2(10.0f * (r2 - 2.0f)) : 0.0f));
                    vigMask = g_VignetteStrength * curve;
                }
                float  blendT  = saturate(saturate(vigMask) * g_BlendScale + g_BlendBase);
                float3 altRGB  = g_BlendOverlayColorTex.SampleLevel(g_LinearClampSamp, uv, 0.0f).rgb;
                color = lerp(color, altRGB, blendT);
            }

            // [0x0508..0x057c] 曝光缩放 -> Rec.709 亮度 -> 动态窗钳制 -> 归一化 log2 亮度 -> 32 层坐标
            float3 expRGB = color * g_ExposureBuf[0].x;
            float  lum    = 0.2125f * expRGB.r + 0.7154f * expRGB.g + 0.0721f * expRGB.b;
            lum           = clamp(lum, lumBounds.x, lumBounds.y);
            float  u      = (log2(lum + 1e-8f) - logMin) * invRange;
            float  binF   = saturate(u) * 31.0f;

            // [0x0584..0x0604] 双桶线性 Splatting：16+16 定点 (x512) 累加至线程私有 LDS
            uint  bin0 = min(31u, (uint)binF);
            uint  bin1 = min(31u, bin0 + 1u);
            float w1   = frac(binF);
            float w0   = 1.0f - w1;

            uint pack0 = ((uint)(u * 512.0f * w0) << 16) | ((uint)(512.0f * w0) & 0xFFFFu);
            uint pack1 = ((uint)(u * 512.0f * w1) << 16) | ((uint)(512.0f * w1) & 0xFFFFu);
            gs_ThreadHist[privSlot][bin0] += pack0;
            gs_ThreadHist[privSlot][bin1] += pack1;
        }
    }

    // [0x0624..0x0a60] Wave64 免 barrier 规约：前 32 线程各汇总 1 个亮度层 (bin = 0..31) 跨全部 64 线程
    uint bin = (groupThreadId.y << 3) + groupThreadId.x;
    if (bin < 32u)
    {
        float sumWeight = 0.0f; // v0
        float sumLogLum = 0.0f; // v1

        // [0x0660..0x0a34] 4 轮 x 16 线程展开 (利用 ds_read2st64_b32 256B 跨步读取)
        for (uint t = 0; t < 64; ++t)
        {
            uint  packed  = gs_ThreadHist[t][bin];
            float w       = (float)(packed & 0xFFFFu) * (1.0f / 512.0f); // 0x3b000000
            float uSum    = (float)(packed >> 16)     * (1.0f / 512.0f);
            sumWeight    += w;
            // 还原真实加权对数亮度: (uSum + w * logMin * invRange) * logRange = uSum * logRange + w * logMin
            sumLogLum    += (uSum + (w * logMin) * invRange) * logRange;
        }

        // [0x0a38..0x0a58] 写出 3D 双边网格体素: (.r = sumLogLum, .g = sumWeight)
        g_DstBilateralGrid3D[uint3(groupId.xy, bin)] = float4(sumLogLum, sumWeight, sumLogLum, sumLogLum);
    }
}
```

#### RDNA2 指令级黑科技剖析
- **私有化 LDS 消除原子碰撞 + `ds_read2st64_b32` 跨步转置**：每个线程独占 `32 * 4B = 128B` 私有直方图，写入阶段零竞争；规约转置阶段恰好相隔 2 个线程为 `256B = 64 dwords`，精准匹配 RDNA2 `ds_read2st64_b32` 指令（`offset0/offset1` 以 64 dword 为单位寻址），一次读出相隔 8 个线程的两个同 bin 桶！
- **SDWA 零拆包定点解码**：`[0x06b8..0x0a30]` 全程使用 `v_cvt_f32_u32_sdwa ... src0_sel:WORD_0 / WORD_1` 直接把打包 `uint32` 的低 16 位与高 16 位零移位转为浮点，省掉 128 条 `v_and_b32` 和 `v_lshrrev_b32`。

---

## 六、TAA2：实体遮罩与 CIELAB 视觉感知抗闪烁时域解析

![图 12 · 编译器 85× 克隆奇观与 TAA2 视觉感知抗鬼影机制](../figures/fig12_shadows_water_clone_and_taa2.svg)

### 6.1 `TAA2:CS_TAA2_Resolve_dcad0c81_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `1,252 insns` | `7,296B` (`0x168..0x1de8`) | **嵌入式常量池 `72B`**
- **线程组**：`[numthreads(8, 8, 1)]`（`v2 = (GroupID.x << 3) + v0`, `v3 = (GroupID.y << 3) + v1`；片上 LDS 缓存 **`10 x 10 = 100`** 像素 Tile，共 `2,656B`）

##### 72B 嵌入式常量池完整解析（`+0x0000..+0x0047`）
该 72 字节（18 个 dword）并非浮点滤波核，而是标准的 **3x3 邻域整型偏移表 `static const int2 kOffsets3x3[9]`**（编译器在展开 3x3 循环时已将其常量折叠为 LDS 静态偏移，仅在二进制尾段保留了原常量池定义）：
```c
// +0000..+0044 (18 dwords = 9 x int2):
{ (-1,-1), (-1, 0), (-1,+1), ( 0,-1), ( 0, 0), ( 0,+1), (+1,-1), (+1, 0), (+1,+1) }
```

##### 资源绑定表（28 项完整映射）

| 类型 | 根表 SGPR | 表偏移 (汇编字节偏移) | 寄存器槽 | 描述符 / 步长 | 语义推断 |
|---|---|---:|---:|---:|---|
| Sampler | `s0` | slot 1 / slot 6 | `s0 / s3` | immediate | 点采样 / 双线性 Clamp 采样器 |
| SRV | `s4` (slot 0) | `0x020` (`0x80`) | `t90` | `stride=16` | `g_CurrExposureBuf`（`[0]=exp`, `[1]=invExp`） |
| SRV | `s4` (slot 0) | `0x038` (`0xe0`) | `t91` | `stride=16` | `g_PrevExposureRatioBuf`（`[0]=prevToCurrExposureRatio`） |
| SRV | `s4` (slot 0) | `0x058` (`0x160`) | `t118` | `dw=8` (2D Tex) | **`g_EntityMaskTex`**（`.g` 通道存 EntityMask / GBuffer 表面位标志，`& 23 == 16` 触发严苛视差阈值） |
| SRV | `s5` (slot 1) | `0x000` (`0x00`) | `t16` | `stride=288` | `g_CameraParamsBuf`（深度线性化参数 `s8, s9` + 相机射线基向量 `s10..s18`） |
| SRV | `s5` (slot 1) | `0x008` (`0x20`) | `t145` | `dw=8` (2D Tex) | `g_AuxReprojFlagTex`（`.g` 通道 bit 7 控制辅助缓冲是否使用重投影 UV） |
| SRV | `s5` (slot 1) | `0x010` (`0x40`) | `t141` | `dw=8` (2D Tex) | `g_AuxHistory4ChPackedTex`（4 通道 4-bit/8-bit 打包辅助历史缓冲） |
| SRV | `s5` (slot 1) | `0x018` (`0x60`) | `t135` | `dw=8` (2D Tex) | `g_PrevStabilityTex`（上一帧 H-K 感知防闪烁稳定历史） |
| SRV | `s5` (slot 1) | `0x020` (`0x80`) | `t130` | `dw=8` (2D Tex) | `g_DepthTex`（Reversed-Z 深度缓冲，预载入 10x10 LDS `[0..399]`） |
| SRV | `s5` (slot 1) | `0x028` (`0xa0`) | `t136` | `dw=8` (2D Tex) | `g_TaaMaskTex`（`.r`=置信度调制, `.b`=强制收紧权重, `.a`=禁止速度扩张标记） |
| SRV | `s5` (slot 1) | `0x030` (`0xc0`) | `t142` | `dw=8` (2D Tex) | `g_AuxCurr2ChTex`（当前帧 2 通道辅助缓冲，5-tap 十字钳制） |
| SRV | `s5` (slot 1) | `0x038` (`0xe0`) | `t129` | `dw=8` (2D Tex) | `g_CurrColorTex`（当前帧 HDR RGBA 输入，预载入 10x10 LDS `[400..1999]`） |
| SRV | `s5` (slot 1) | `0x040` (`0x100`) | `t144` | `dw=8` (2D Tex) | `g_AuxHistory2ChPackedTex`（2 通道 4-bit/8-bit 打包辅助历史缓冲） |
| SRV | `s5` (slot 1) | `0x048` (`0x120`) | `t146` | `dw=8` (2D Tex) | `g_ExposureAdaptTex`（`[0,0].r` 用于动态调整 Karis 逆色调映射压缩系数） |
| SRV | `s5` (slot 1) | `0x050` (`0x140`) | `t133` | `dw=8` (2D Tex) | `g_MotionVectorTex`（2D 屏幕运动向量 `.rg`） |
| SRV | `s5` (slot 1) | `0x058` (`0x160`) | `t128` | `dw=8` (2D Tex) | `g_ReactiveDisocclusionTex`（2x2 `gather4` 反应式透明/特效防鬼影遮罩） |
| SRV | `s5` (slot 1) | `0x060` (`0x180`) | `t139` | `dw=8` (2D Tex) | `g_AuxCurr4ChTex`（当前帧 4 通道辅助缓冲，5-tap 十字钳制） |
| SRV | `s5` (slot 1) | `0x068` (`0x1a0`) | `t137` | `dw=8` (2D Tex) | `g_HistoryConfidenceTex`（单通道局部历史置信度图） |
| SRV | `s5` (slot 1) | `0x070` (`0x1c0`) | `t131` | `dw=8` (2D Tex) | `g_HistoryColorTex`（上一帧 HDR 历史色，执行 5-tap Catmull-Rom 采样） |
| UAV | `s5` (slot 1) | `0x078..0x0a0` (`0x1e0..0x280`) | `u17, u19, u10, u13, u11, u12` | `dw=8` (2D Tex) | `u11(0x1e0)`=Aux4Ch 输出, `u12(0x200)`=Aux2Ch 输出, `u19(0x220)`=FP16/RGBA 历史输出, `u10(0x240)`=稳定性历史输出, `u13(0x260)`=**R9G9B9E5 压缩历史输出**, `u17(0x280)`=主解析输出 |
| CBV | `s5` (slot 1) | `0x0a8 / 0x0b0` (`0x2a0 / 0x2c0`) | `b0 / b18` | `dw=4` | `b0`: `prevViewProj` (`0x1a0`) 与 `prevViewProjNoJitter` (`0x160`); `b18`: 分辨率、9-tap 权重、TAA 混合阈值、打包开关 |

#### 核心算法拆解（6 大模块精确常数）
1. **10x10 LDS 预加载 + 逆色调映射 YCoCg + CIELAB H-K 感知亮度 $L^{**}$（`[0x009c..0x047c]`）**：
   - **色彩空间**：先乘曝光 `s48`，转标准 **YCoCg**（`Y = 0.25R+0.5G+0.25B`, `Co = 0.5(R-B)`, `Cg = -0.25R+0.5G-0.25B`），再施加可逆 **Reinhard/Karis 压缩** `c' = c / (1 + Y * tonemapScale)`，其中 `tonemapScale = s69 * exposureAdapt + s70`（最终解析后以 `1 / (1 - Y' * tonemapScale)` 精确逆解压还原 HDR 能量！）。
   - **CIELAB + Helmholtz-Kohlrausch (H-K) 感知亮度 $L^{**}$**：
     - 线性 RGB $\to$ CIE XYZ (D65) 矩阵：`[0.4124564, 0.3575761, 0.1804375; 0.2126729, 0.7151522, 0.0721750; 0.0193339, 0.1191920, 0.9503041]`，白点倒数 `1/0.95047 = 1.052189` (`0x3f86ae1d`), `1/1.08883 = 0.9184424` (`0x3f6b1f0a`)。
     - 标准分段 $f(t)$（阈值 `0.008856`，线性段 `7.787*t + 16/116`，幂律段 $t^{1/3}$），算 $L^* = 116 f(Y) - 16$, $a^* = 500(f(X)-f(Y))$, $b^* = 200(f(Y)-f(Z))$, $C^* = \sqrt{{a^*}^2+{b^*}^2}$, $h^\circ = \text{atan2}(b^*, a^*) \in [0^\circ, 360^\circ)$。
     - **H-K 感知亮度修正**（模拟高饱和色在人眼中显得更亮，防止高饱和霓虹灯/车尾灯闪烁）：
       $$L^{**} = 0.01 \cdot \left(L^* + \max(0,\ 2.9 - 2.9 f(Y)) \cdot C^* \cdot \left(0.085 + 0.116 \cdot \left|\sin\left(\frac{h^\circ - 90^\circ}{2}\right)\right|\right)\right)$$
2. **3x3 Reversed-Z 最浅深度速度扩张（`[0x0650..0x08fc]`）**：在 3x3 `ldsDepth` 取最大深度点采样速度，死区 `|v| <= 0.01` 归零；若 `g_TaaMaskTex.a > 0` 或扩张速度模长大于阈值 `|s2|` 则回退到中心像素速度。
3. **5-tap Catmull-Rom 历史重投影采样（`[0x0bcc..0x0e08]`）**：经典 5-tap 双三次卷积（省去 4 个角点并除以 5-tap 权重总和归一化），采样 `g_HistoryColorTex` 后乘帧间曝光比 `s1` 转至当前帧压缩 YCoCg 空间。
4. **EntityMask 实体遮罩 + 视差分析 + 反应式遮罩驱动的动态 Variance Clipping $\gamma$（`[0x0e3c..0x1264]`）**：
   - 将当前像素重建至世界空间并分别投到 `prevViewProj` 与 `prevViewProjNoJitter`，在 **1440p (2560x1440) 标准化像素坐标系**（`0x45200000 = 2560f`, `0x44b40000 = 1440f`）中度量静态相机速度与动态运动视差 `motionDiff`。
   - **EntityMask 精确判定（`[0x1064..0x10d8]`）**：读取 `g_EntityMaskTex[px, py].g`，检验 **`(entityMask & 23u) == 16u`**（即 `bit 4 == 1` 且 `bits [2:0] == 0`）：
     - 若命中该动态实体/角色/植被掩码：视差敏感阈值从 **`5.0 px`** 骤降至 **`0.1 px`**（`0x40a00000` vs `0x3dcccccd`），极轻微运动差异即可将 Variance Clipping 系数 $\gamma$ 从 `2.0 / 2.5` 迅速收紧至 `0.5 / 1.0`！
   - 叠加 `g_ReactiveDisocclusionTex` 2x2 `gather4` 最大值 `x 10.0`、`g_TaaMaskTex.b`、深度近距因子 `saturate(1 - depth / 15.0)` 和速度因子，最后对 `histYCoCg` 相对 3x3 均值 `meanYCoCg` 与半边长 `s18 * sigma * gamma + 1e-8` 做**精确射线-AABB 交点钳制（Variance Clipping）**。
5. **9-bit CIELAB H-K 局部拓扑模式防闪烁锁（`[0x1278..0x1628]`）**：
   - 以 3x3 $L^{**}$ 的归一化差值 `|L_i - L_c| / (max9 - min9) <= 0.75` 构建 9-bit 邻域连通掩码 `M`，排除 6 种平坦/块状模式（单点 `0x010`、四个 2x2 象限块 `0x036, 0x01B, 0x0D8, 0x1B0`、全连通 `0x1EF`）。仅当命中亚像素细线/网格/棋盘格等高危闪烁拓扑时激活 `thinFeatureFlag`，结合历史稳定性 `g_PrevStabilityTex`（衰减上限 `0.95`）将混合权重拉升至 `0.98 * s19 * confidence`，锁稳高频细节。
6. **手写 IEEE-754 -> `R9G9B9E5_SHAREDEXP` 打包写出（`[0x1b8c..0x1c28]`）**：当启用紧凑历史格式 (`s14 != 0`) 时，先钳制到 `[0, 65408.0]`（`0x477f8000`），通过浮点加法自动对齐尾数，零查找表打包出标准 DXGI `R9G9B9E5` 共享指数 32-bit 像素！

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: TAA2:CS_TAA2_Resolve_dcad0c81_Wrapped
groupshared float  gs_Depth[100];      // [0..399]    10x10 原始深度
groupshared float4 gs_YCoCgA[100];     // [400..1999] 10x10 Karis 压缩 YCoCg + Alpha
groupshared float  gs_LightnessHK[100];// [2000..2399] 10x10 CIELAB H-K 视觉感知亮度 L**

float3 RGBToYCoCg(float3 rgb)
{
    return float3(
         0.25f * rgb.r + 0.5f * rgb.g + 0.25f * rgb.b,
         0.50f * rgb.r                - 0.50f * rgb.b,
        -0.25f * rgb.r + 0.5f * rgb.g - 0.25f * rgb.b);
}

float3 YCoCgToRGB(float3 ycocg)
{
    return float3(
        ycocg.x + ycocg.y - ycocg.z,
        ycocg.x           + ycocg.z,
        ycocg.x - ycocg.y - ycocg.z);
}

// [0x0188..0x0444] 计算 CIELAB + Helmholtz-Kohlrausch (H-K) 视觉感知亮度 L** / 100
float ComputePerceptualLightnessHK(float3 linRGB)
{
    float3 xyz = float3(
        dot(linRGB, float3(0.4124564f, 0.3575761f, 0.1804375f)),
        dot(linRGB, float3(0.2126729f, 0.7151522f, 0.0721750f)),
        dot(linRGB, float3(0.0193339f, 0.1191920f, 0.9503041f)));
    float3 n = xyz * float3(1.052189f, 1.0f, 0.9184424f); // 除以 D65 白点 (0.95047, 1.0, 1.08883)
    float3 f = (n > 0.008856f) ? pow(abs(n), 1.0f / 3.0f) : (7.787f * n + 16.0f / 116.0f);

    float Lstar = 116.0f * f.y - 16.0f;
    float astar = 500.0f * (f.x - f.y);
    float bstar = 200.0f * (f.y - f.z);
    float Cstar = sqrt(astar * astar + bstar * bstar);
    float hueDeg = degrees(atan2(bstar, astar));
    if (hueDeg < 0.0f) hueDeg += 360.0f;

    // Nayatani / Fairchild-Pirrotta H-K 亮度修正
    float kH = 0.085f + 0.116f * abs(sin(radians((hueDeg - 90.0f) * 0.5f)));
    float kL = max(0.0f, 2.9f - 2.9f * f.y);
    return (Lstar + kL * Cstar * kH) * 0.01f;
}

// [0x1b94..0x1c14] IEEE-754 -> DXGI_FORMAT_R9G9B9E5_SHAREDEXP 无分支打包
uint PackRGB9E5(float3 rgb)
{
    rgb = clamp(rgb, 0.0f, 65408.0f); // 0x477f8000 = 511/512 * 2^16
    float maxC = max(max(rgb.r, rgb.g), max(rgb.b, 1.52587891e-5f)); // 2^-16
    // 加上 0x07804000 提取共享指数 (+15 bias + 1/2 rounding)，利用 FP32 加法右移对齐 9-bit 尾数
    uint  sharedExpBits = (asuint(maxC) + 0x07804000u) & 0x7F800000u;
    float alignBias     = asfloat(sharedExpBits);
    uint  r9 = asuint(rgb.r + alignBias) & 0x1FFu;
    uint  g9 = asuint(rgb.g + alignBias) & 0x1FFu;
    uint  b9 = asuint(rgb.b + alignBias) & 0x1FFu;
    uint  e5 = (sharedExpBits << 4) + 0x10000000u; // 编码至 bits[31:27]
    return e5 | (b9 << 18) | (g9 << 9) | r9;
}

[numthreads(8, 8, 1)]
void CS_TAA2_Resolve(uint3 groupId : SV_GroupID, uint3 gtid : SV_GroupThreadID)
{
    uint2 pixXY = (groupId.xy << 3) + gtid.xy;
    uint  flatId = (gtid.y << 3) + gtid.x;

    // [0x003c..0x0094] 计算自适应 Karis 色调压缩缩放因子
    float exposureAdapt = g_ExposureAdaptTex.Load(int3(0, 0, 0)).r;
    float tonemapScale  = g_TonemapScaleA * exposureAdapt + g_TonemapScaleB; // v4

    // [0x009c..0x04d4] 阶段 1：64 线程两轮加载 10x10 邻域深度、压缩 YCoCg 与 H-K 亮度入 LDS
    int2 tileBase = int2(groupId.xy << 3) - 1;
    for (uint idx = flatId; idx < 100u; idx += 64u)
    {
        uint ty = idx / 10u, tx = idx % 10u;
        int2 srcXY = tileBase + int2(tx, ty);
        float4 rawRGBA = max(0.0f, g_CurrColorTex.Load(int3(srcXY, 0)) * g_CurrExposureBuf[0].x);
        float  depth   = g_DepthTex.Load(int3(srcXY, 0)).r;

        float3 ycocg = RGBToYCoCg(rawRGBA.rgb);
        float  invW  = rcp(1.0f + ycocg.x * tonemapScale);
        uint   slot  = tx * 10u + ty; // 列优先存储

        gs_Depth[slot]       = depth;
        gs_YCoCgA[slot]      = float4(ycocg * invW, rawRGBA.a);
        gs_LightnessHK[slot] = ComputePerceptualLightnessHK(rawRGBA.rgb * tonemapScale);
    }
    GroupMemoryBarrierWithGroupSync(); // [0x04d4]

    // [0x04d8..0x08fc] 阶段 2：读取 3x3 LDS 邻域 + 最浅 Reversed-Z 速度扩张 + 中心速度校验
    float2 currUV = (float2(pixXY) + 0.5f) * g_InvOutputSize;
    int2   closestXY;
    float  maxDepth3x3;
    FindClosestReversedZIn3x3LDS(gtid.xy, closestXY, maxDepth3x3);

    float2 velDilated = g_MotionVectorTex.Load(int3(closestXY, 0)).rg;
    velDilated *= (abs(velDilated.x) > 0.01f || abs(velDilated.y) > 0.01f) ? 1.0f : 0.0f;

    float2 velCenter = g_MotionVectorTex.Load(int3(int2(currUV * g_InputSize), 0)).rg;
    velCenter *= (abs(velCenter.x) > 0.01f || abs(velCenter.y) > 0.01f) ? 1.0f : 0.0f;

    float3 taaMask = g_TaaMaskTex.SampleLevel(g_LinearClampSamp, currUV, 0.0f).rba; // dmask:0xd
    bool   useCenterVel = (taaMask.z > 0.0f) || (length(velDilated * g_InvInputSize) > abs(g_MaxDilateVel));
    float2 motionVec    = useCenterVel ? velCenter : velDilated;
    float  chosenDepth  = useCenterVel ? centerDepth : maxDepth3x3;

    // [0x08d8..0x0be0] 阶段 3：3x3 YCoCg 均值 m1、标准差 sigma、Min/Max 与 9-tap 滤波色 cFiltered
    float3 m1, sigma, cMin, cMax, cFiltered;
    float  filteredAlpha;
    Compute3x3YCoCgMomentsAndFilter(gtid.xy, m1, sigma, cMin, cMax, cFiltered, filteredAlpha);

    // [0x0b88..0x0e08] 阶段 4：5-tap Catmull-Rom 重投影采样历史颜色并转换至当前曝光压缩 YCoCg
    float2 prevUV    = currUV + motionVec * g_InvInputSize;
    bool   inBounds  = all(prevUV >= 0.0f) && all(prevUV <= 1.0f);
    float4 histRGBA  = max(0.0f, SampleCatmullRom5Tap(g_HistoryColorTex, prevUV, g_HistorySize));
    float3 histYCoCg = RGBToYCoCg(histRGBA.rgb * g_PrevExposureRatioBuf[0].x);
    histYCoCg       *= rcp(1.0f + histYCoCg.x * tonemapScale);

    // [0x0e3c..0x11c4] 阶段 5：多层防鬼影置信度与自适应 Variance Clipping 缩放系数 gamma
    float gamma = useCenterVel ? 1.0f : (((g_TaaFlags >> 2) & 1u) ? 2.5f : 2.0f);
    float localConf = g_HistoryConfidenceTex.SampleLevel(g_LinearClampSamp, float2(chosenPixXY) * g_InvInputSize, 0.0f).r;
    float colorDiff = saturate(4.0f * length(abs(histYCoCg - cFiltered) * exposureAdapt));
    float confidence = (1.0f - 0.5f * taaMask.x * colorDiff) * localConf;

    // 重建世界坐标并计算 1440p 归一化动态视差 motionDiff 与相机速度 camSpeed
    float  linearZ    = g_ProjZScale / ((g_ProjZBias + 1.0f) - chosenDepth);
    float  motionDiff = ComputeReprojDiscrepancy1440p(currUV, prevUV, linearZ, g_PrevViewProj);
    float  camSpeed   = ComputeCameraSpeed1440p(currUV, linearZ, g_PrevViewProjNoJitter);

    // [0x1064..0x10f0] EntityMask 实体遮罩：匹配 (mask & 23) == 16 时视差容差从 5.0px 锐减至 0.1px
    uint  entityMask = g_EntityMaskTex.Load(int3(int2(currUV * g_InputSize), 0)).g;
    float diffThresh = ((entityMask & 23u) == 16u) ? 0.1f : 5.0f;
    float diffFactor = max(saturate(motionDiff / diffThresh), saturate(camSpeed * 0.05f));
    gamma = lerp(gamma, useCenterVel ? 0.5f : 1.0f, diffFactor);

    // [0x10f8..0x11c4] 2x2 Gather4 反应式遮罩 + taaMask.b + 深度/速度因子进一步收紧 gamma
    float4 react4 = g_ReactiveDisocclusionTex.GatherRed(g_LinearClampSamp, currUV);
    float  react  = saturate(max(max(react4.x, react4.y), max(react4.z, react4.w)) * 10.0f);
    gamma = lerp(gamma, 0.5f, react);
    gamma = lerp(gamma, min(g_MaxGammaMasked, gamma), taaMask.y);
    gamma = lerp(gamma, 0.25f, saturate(length(camVelPx) * (useCenterVel ? 1.0f : 0.0f)));
    float nearWeight = saturate(1.0f - linearZ * (1.0f / 15.0f)); // 0x3d888889 = 1/15
    gamma = lerp(gamma, 0.25f, saturate(length(motionVec * float2(2560,1440) * g_InvInputSize) * 0.01f) * nearWeight);

    // [0x11c8..0x1264] 射线-AABB Variance Clipping 钳制历史色
    float3 extent   = g_VarianceScale * sigma * gamma + 1e-8f;
    float3 delta    = histYCoCg - m1;
    float3 unit     = abs(delta) / extent;
    float  maxUnit  = max(unit.x, max(unit.y, unit.z));
    float3 histClip = (maxUnit > 1.0f) ? (m1 + delta * rcp(maxUnit)) : histYCoCg;

    // [0x1268..0x1634] 阶段 6：9-bit CIELAB H-K 拓扑抗闪烁检测（仅静止/微动且启用稳定器时运行）
    float stabilityOut = 0.0f, antiFlickerLock = 0.0f;
    if (g_EnableAntiFlicker && ShouldRunAntiFlickerWave(velCenter, centerDepth))
    {
        float prevStab = g_PrevStabilityTex.SampleLevel(g_LinearClampSamp, currUV + velCenter * g_InvInputSize, 0.0f).r;
        float rangeL, stdL;
        uint  topoMask = Build9BitLightnessTopologyMask(gtid.xy, rangeL, stdL); // |Li - Lc|/range <= 0.75
        // 排除单点(0x10)、四个 2x2 块(0x36, 0x1B, 0xD8, 0x1B0)与全连通(0x1EF)
        bool isThinFeature = (!useCenterVel) &&
            (topoMask != 0x010u) && ((topoMask & 0x036u) != 0x036u) &&
            ((topoMask & 0x01Bu) != 0x01Bu) && ((topoMask & 0x0D8u) != 0x0D8u) &&
            ((topoMask & 0x1B0u) != 0x1B0u) && ((topoMask & 0x1EFu) != 0x1EFu);
        float curStab = lerp(saturate(3.0f * stdL) * (isThinFeature ? 1.0f : 0.0f),
                             prevStab, clamp(confidence, 0.0f, 0.95f));
        float suppress = max(max(centerSpeedClamped, camMovedFlag), max(taaMask.x > 0, max(react > 0, taaMask.y * 10)));
        stabilityOut   = saturate((1.0f - suppress) * (histRGBA.a + 1.0f / 3.0f)) * curStab;
        antiFlickerLock = (stabilityOut > 0.1f) ? 1.0f : 0.0f;
    }

    // [0x1638..0x16e0] 阶段 7：最终历史混合权重计算与混合
    float3 outYCoCg = m1;
    if (inBounds)
    {
        float3 baseCurr = lerp(m1, cFiltered, g_FilterWeight * confidence);
        float  relaxT   = max(g_RelaxBase, antiFlickerLock) * confidence * saturate(1.0f - 2.0f * motionDiff);
        float3 histUse  = lerp(histClip, histYCoCg, relaxT);

        float  depthFac = saturate(1.0f - chosenDepth * 500.0f);
        float  speedFac = saturate(1.0f - length(motionVec * float2(2560,1440) * g_InvInputSize) * 10.0f);
        float  blendMax = lerp(g_MinBlend, g_MaxBlend, depthFac * speedFac);
        blendMax        = lerp(blendMax, 0.98f * g_FilterWeight * confidence, antiFlickerLock);
        float  alpha    = clamp(g_FilterWeight * confidence, 0.0f, blendMax);
        outYCoCg        = lerp(baseCurr, histUse, alpha);
    }

    // [0x16e4..0x1734] 阶段 8：逆 Karis 解压 + 逆 YCoCg + 逆曝光还原 HDR 线性 RGB
    float  invUnmap = rcp(1.0f - outYCoCg.x * tonemapScale);
    float3 finalRGB = YCoCgToRGB(outYCoCg) * invUnmap * g_CurrExposureBuf[0].y;

    // [0x1740..0x1b48] 阶段 9：次级 4-Channel 与 2-Channel 辅助缓冲同步时域解析（4-bit/8-bit 解包 + 5-tap 十字钳制）
    float4 aux4Out = ResolveAux4ChannelBuffer(currUV, prevUV, g_AuxReprojFlagTex, g_AuxHistory4ChPackedTex, g_AuxCurr4ChTex);
    float2 aux2Out = ResolveAux2ChannelBuffer(currUV, prevUV, g_AuxReprojFlagTex, g_AuxHistory2ChPackedTex, g_AuxCurr2ChTex);

    // [0x1b48..0x1c78] 阶段 10：多目标写出（主输出 + 稳定性图 + R9G9B9E5/FP16 历史 + 辅助缓冲）
    g_DstResolvedTex[pixXY] = float4(finalRGB, filteredAlpha); // u17 (0x280)
    if (g_EnableAntiFlicker)
        g_DstStabilityTex[pixXY] = stabilityOut;               // u10 (0x240)
    if (g_UseRGB9E5History)
        g_DstHistoryRGB9E5Tex[pixXY] = PackRGB9E5(finalRGB);   // u13 (0x260)
    else
        g_DstHistoryFloatTex[pixXY]  = float4(finalRGB, historyAge); // u19 (0x220)
    g_DstAux4ChTex[pixXY] = aux4Out;                           // u11 (0x1e0)
    g_DstAux2ChTex[pixXY] = float4(aux2Out, aux2Out.x, aux2Out.x); // u12 (0x200)
}
```

#### RDNA2 指令级黑科技剖析
- **CIELAB H-K 感知亮度引入实时 TAA**：常规引擎 TAA 仅在 YCoCg 或 Rec.709 Luma 上做抗闪烁，容易对高饱和度红/蓝霓虹细线误判。RAGE 9 在 10x10 LDS 预加载阶段直接用内联 9 阶 minimax `atan2` 与 H-K 修正算出了真实视觉感知亮度 $L^{**}$，再用 9-bit 拓扑位掩码精确分离细线结构与普通边缘。
- **单 Pass 多重历史同步解析**：将 4 通道和 2 通道 GBuffer/照明辅助历史（支持 4x4-bit `/15.0` 和 8-bit `/255.0` 两种解码路径，由符号位 `s_cmp_lt_i32 s9/s48, 0` 动态切换）顺带搭车在主 TAA2 Resolve 中完成重投影与 5-tap 十字钳制，直接复用同一套运动向量与速度扩张结果，节省两次全屏 Pass 带宽。
- **无分支 `R9G9B9E5` 手写硬件级打包**：`[0x1bd0..0x1c14]` 利用 IEEE-754 浮点加法天然的“指数对齐移位+舍入”硬件电路，仅用 13 条 VALU 指令即完成标准 `R9G9B9E5_SHAREDEXP` 压缩，使 HDR 历史缓冲带宽直接减半（32 bpp vs 64 bpp）。

---

## 七、postfx_aces：ACES 1.3 色域压缩 + RRT + 参数化 ODT + ICtCp 色度调节 + PQ Shaper 3D LUT 烘焙

### 7.1 `postfx_aces:CS_BakeACESWithGamutCompressLUT_PQShaper_f65c9ea6_Wrapped`

#### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `2,294 insns` | `12,912B` (`0x168..0x33d8`) | **嵌入式常量池 `48B`**
- **线程组**：`[numthreads(16, 16, 1)]`（`x = (GroupID.x << 4) + ThreadID.x`, `y = (GroupID.y << 4) + ThreadID.y`, `z = GroupID.z`）

| 类型 | 根表 SGPR | 表偏移 (汇编字节偏移) | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t72` | `stride=376, dw=4` | `StructuredBuffer<AcesOdtParams> g_OdtParams`（完整 376B 参数表，含 ODT C9 样条、显示矩阵、ICtCp 参数、编码模式开关） |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u6` | `dw=8` (3D Tex) | `RWTexture3D<float4> g_DstLut3D`（烘焙完成的 3D 色彩查找表，`.a = 1.0`） |
| CBV | `s5` (slot 1) | `0x010` (byte `64`) | `b5` | `dw=4` | `AcesBakeCB`（offset `0..43`: `invLutSizeMinus1`, `shaperScale/Bias`, **ACES Gamut Compress `lim_rgb, thr_rgb, pwr`**） |

#### 全部精确数学常数表（100% 汇编级核验）

##### 1. 48B 嵌入式常量池：ACES RRT Segmented Spline C5 精确系数（`+0x0000..+0x002F`）
通过 `s_getpc_b64` 相对偏移访问：`+0x0000..+0x0017` 为低半段 `coefsLow[6]`，`+0x0018..+0x002F` 为高半段 `coefsHigh[6]`，与 AMPAS ACES 官方 `RRT_PARAMS`（`segmented_spline_c5`）逐比特吻合：
- `coefsLow[6]` (`+0x00..+0x14`):
  - `0xc0800000 = -4.0f`
  - `0xc0800000 = -4.0f`
  - `0xc04a1275 = -3.15737653f`
  - `0xbef872b0 = -0.485249996f`
  - `0x3fec827f =  1.84773242f`
  - `0x3fec827f =  1.84773242f`
- `coefsHigh[6]` (`+0x18..+0x2C`):
  - `0xbf37f2c7 = -0.718548238f`
  - `0x40052f9b =  2.08103061f`
  - `0x406ac28c =  3.66812420f`
  - `0x40800000 =  4.0f`
  - `0x40800000 =  4.0f`
  - `0x40800000 =  4.0f`
- **C5 节点与斜率域常量（`[0x08e4..0x09d4]`）**：
  - `HALF_MIN` = `0x38800000` = $2^{-14} = 6.10351562 \times 10^{-5}$
  - `log10(2)` = `0x3e9a209b` = $0.30103001$；`log2(10)` = `0x40549a78` = $3.32192802$
  - `minPoint.x` = $\log_{10}(0.18 \cdot 2^{-15})$ = `0xc0a85360` = $-5.26017761$（输出钳制 $-4.0 \Rightarrow 10^{-4}$）
  - `midPoint.x` = $\log_{10}(0.18)$ = `0xbf3ea676` = $-0.744727492$
  - `maxPoint.x` = $\log_{10}(0.18 \cdot 2^{+18})$ = `0x40958fdf` = $+4.67381239$（输出钳制 $+4.0 \Rightarrow 10^{+4}$）
  - 低段节点步进：`1/5 stops` = `0x3e4ccccc` = $0.2$，偏移 $-\log_2(0.18 \cdot 2^{-15})/5$ = `0x405faa94` = $3.49478626$
  - 高段节点步进：`1/6 stops` = `0x3e2aaaaa` = $1/6$，偏移 $-\log_2(0.18)/6$ = `0x3ed31bd9` = $0.412321836$
  - ODT C9 区间因子：`7 * log10(2)` = `0x4006dc88` = $2.10721016$（确认 ODT 为 8 节点 / 7 区间 Segmented Spline C9！）

##### 2. SMPTE ST.2084 / ITU-R BT.2100 PQ Shaper & OETF 精确常数
| 符号 | 精确有理数 | 汇编 Hex | 浮点值 | 出现位置 |
|---|---|---|---|---|
| $m_1$ | $2610 / 16384$ | `0x3e232000` | `0.159301758f` | `[0x2838]`, `[0x3118]` |
| $1/m_1$ | $16384 / 2610$ | `0x40c8e06b` | `6.27739477f` | `[0x0118]`, `[0x2b88]` |
| $m_2$ | $2523 / 32$ | `0x429db000` | `78.84375f` | `[0x2954]`, `[0x31a8]` |
| $1/m_2$ | $32 / 2523$ | `0x3c4fcdac` | `0.0126833133f` | `[0x008c]`, `[0x2af8]` |
| $c_1$ | $3424 / 4096$ | `0x3f560000` / `0xbf560000` | `±0.8359375f` | `[0x00bc]`, `[0x2724]`, `[0x30ec]` |
| $c_2$ | $2413 / 128$ | `0x4196d000` | `18.8515625f` | `[0x0028]`, `[0x2880]`, `[0x3148]` |
| $c_3$ | $2392 / 128$ | `0x41958000` / `0xc1958000` | `±18.6875f` | `[0x00ac]`, `[0x2870]`, `[0x313c]` |
| $L_{\text{peak}}$ / $L_{\text{peak}}^{-1}$ | $10000$ / $10^{-4}$ | `0x461c4000` / `0x38d1b717` | `10000.0f` / `0.0001f` | `[0x013c]`, `[0x27fc]`, `[0x30f4]` |

##### 3. 全管线 12 个精确 3x3 色彩空间矩阵（均经矩阵乘法逆验证，误差 $< 5 \times 10^{-6}$）
1. **`Rec709_to_XYZ_D65`** (`[0x0170..0x01cc]`):
   `[0.412390888, 0.357584298, 0.180480838; 0.212639064, 0.715168595, 0.072192334; 0.019330820, 0.119194724, 0.950532317]`
2. **`D65_to_D60_CAT`** (`[0x01d4..0x0214]`):
   `[1.01303005, 0.006105310, -0.014971000; 0.007698230, 0.998165011, -0.005032030; -0.002841310, 0.004685160, 0.924507022]`
3. **`XYZ_D60_to_AP0`** (`[0x021c..0x0258]`):
   `[1.04981101, 0.0, -0.00009748; -0.495902956, 1.37331295, 0.098240033; 4e-8, 0.0, 0.991252124]`
4. **`AP0_to_AP1`** (`[0x0260..0x02a0]`, `[0x0828..0x0868]`, `[0x0d88..0x0dc8]`):
   `[1.4514395, -0.236510813, -0.214928553; -0.076553881, 1.17623007, -0.099675939; 0.008316130, -0.006032450, 0.997716248]`
5. **`AP1_to_AP0`** (`[0x049c..0x04dc]`, `[0x0d38..0x0d80]`):
   `[0.695452154, 0.140678689, 0.163869053; 0.044794612, 0.859670937, 0.095534317; -0.005525870, 0.004025210, 1.00150073]`
6. **`RRT_SAT_MAT` (`sat = 0.96`)** (`[0x0894..0x08d4]`):
   `[0.970889151, 0.026963282, 0.002147582; 0.010889155, 0.986963272, 0.002147582; 0.010889155, 0.026963282, 0.962147534]`
7. **`AP1_D60_to_Rec2020_D65`** (`[0x2704..0x2754]`):
   `[1.02582479, -0.020053189, -0.005771560; -0.002234370, 1.00458646, -0.002352130; -0.005013350, -0.025290070, 1.03030348]`
8. **`(100/48) * Rec2020_to_LMS_BT2100`** (`[0x275c..0x27d0]`):
   `[0.858561158, 1.09151196, 0.133260086; 0.347391754, 1.50095618, 0.234985337; 0.050354000, 0.157165527, 1.87581372]`（行和精确为 $100/48 = 2.0833333$）
9. **BT.2100 `LMS' <-> ICtCp`** (`[0x2990..0x29e0]` & `[0x2ab0..0x2ae0]`):
   - 正变换：`I = 0.5 L' + 0.5 M'`, `Ct = 1.61376953 L' - 3.32348633 M' + 1.70971680 S'`, `Cp = 4.37817383 L' - 4.24560547 M' - 0.13256836 S'`
   - 逆变换：`L' = I + 0.00860904 Ct + 0.11102963 Cp`, `M' = I - 0.00860904 Ct - 0.11102963 Cp`, `S' = I + 0.56003135 Ct - 0.32062718 Cp`
10. **`10000 * LMS_to_Rec2020_BT2100`** (`[0x2ba8..0x2bec]`) 与 **`0.48 * Rec2020_D65_to_AP1_D60`** (`[0x2bf4..0x2c34]`): 严格与 (7)(8) 互逆（乘积等于 $I_3$，误差 $< 1.5 \times 10^{-7}$）！
11. **`AP1_to_XYZ_D60`** (`[0x2c68..0x2cb0]`, `[0x2dc8..0x2e08]`) 与 **`XYZ_D60_to_AP1`** (`[0x2d10..0x2d54]`)，以及 **`D60_to_D65_CAT`** (`[0x2e14..0x2e54]`)。
12. **`XYZ_D65_to_Rec709`** (`[0x3080..0x30c0]`，用于 Windows scRGB 80-nit 线性输出)：
    `[3.24096942, -1.53738296, -0.498610765; -0.969243884, 1.87596786, 0.041555099; 0.055630021, -0.20397684, 1.05697131]`

##### 4. `AcesOdtParams`（SRV `t72`, 376B）完整内存布局反推
| 字节偏移 | 字段类型 | 语义 |
|---|---|---|
| `0x00..0x27` | `float coefsLow[10]` | ODT Segmented Spline C9 低段 10 系数（7 区间二次 B-Spline） |
| `0x28..0x4F` | `float coefsHigh[10]` | ODT Segmented Spline C9 高段 10 系数 |
| `0x50..0x67` | `float2 minPt, midPt, maxPt` | ODT C9 样条端点（`min=(80,84)`, `mid=(88,92)`, `max=(96,100)`） |
| `0x68, 0x6C` | `float slopeLow, slopeHigh` | ODT C9 超出 `minPt/maxPt` 后的对数外推斜率 |
| `0xC4..0xE4` | `float3x3 xyzToDisplayMat` | 目标显示色域转换矩阵（sRGB / P3-D65 / Rec.2020） |
| `0xE8..0x108` | `float3x3 displayToXyzMat` | 显示色域回 XYZ 矩阵（用于 `mode == 2` scRGB 路径） |
| `0x10C, 0x110` | `float minLum, maxLum` | ODT 输出绝对亮度下限与峰值亮度（cd/m^2） |
| `0x11C` | `float lumBlendWeight` | 亮度保持 ODT vs 逐通道 ODT 混合系数（当 `useLumBlendOdt != 0`） |
| `0x120` | `float dimSurroundGamma` | Dim Surround 暗室补偿指数（ACES 标准 `0.9811`） |
| `0x124, 0x128` | `float oetfGamma, oetfOffset` | `moncurve_r` 显示 OETF 伽马与线性段偏移 |
| `0x12C` | `uint outputEncodingMode` | `0`=纯 Gamma, `1`=分段 `moncurve_r` (sRGB/709), `2`=scRGB (80 nits), `3`=HDR10 PQ, `>3`=直通 |
| `0x130, 0x134, 0x138` | `uint applyD60toD65; float odtSat; uint applyDimSurround;` | ODT 色适应开关、饱和度系数、暗室补偿开关 |
| `0x13C, 0x140, 0x144` | `uint useLumBlendOdt; float rrtRedModWeight; float rrtGlowWeight;` | 混合 ODT 开关与 RRT Sweeteners 艺术权重 |
| `0x14C` | `float ictcpChromaBoost` | ICtCp 感知色度增强总强度（`<= 0` 直接跳过整个 ICtCp 模块） |
| `0x150..0x16F` | `float2 satWin, lowLumWin, highLumWin; float refWhite, refMinIFrac;` | ICtCp 饱和度保护窗 `[s0,s1]`、低/高 `log2` 亮度窗 `[s2,s3]/[s4,s5]`、参考白 `s6` 与分母下限系数 `s7` |

#### 完整 HLSL 伪代码（带 PC 溯源）

```hlsl
// Shader: postfx_aces:CS_BakeACESWithGamutCompressLUT_PQShaper_f65c9ea6_Wrapped
cbuffer AcesBakeCB : register(b5)
{
    float  g_InvLutSizeMinus1; // [0x00] s24
    uint   _pad0;              // [0x04] s25
    float  g_ShaperScale;      // [0x08] s26
    float  g_ShaperBias;       // [0x0C] s27
    float3 g_GamutLimRGB;      // [0x10..0x18] s28, s29, s30 (ACES 1.3 参考值: 1.147, 1.264, 1.312)
    float  g_GamutThrR;        // [0x1C] s31 (参考值: 0.815)
    float  g_GamutThrG;        // [0x20] s0  (参考值: 0.803)
    float  g_GamutThrB;        // [0x24] s1  (参考值: 0.880)
    float  g_GamutPower;       // [0x28] s2  (参考值: 1.2)
};

// [0x0080..0x014c] ST.2084 PQ EOTF (V in [0,1] -> nits in [0, 10000])
float3 PQ_EOTF(float3 V)
{
    static const float INV_M1 = 16384.0f / 2610.0f; // 0x40c8e06b = 6.27739477f
    static const float INV_M2 = 32.0f    / 2523.0f; // 0x3c4fcdac = 0.0126833133f
    static const float C1     = 3424.0f  / 4096.0f; // 0x3f560000 = 0.8359375f
    static const float C2     = 2413.0f  / 128.0f;  // 0x4196d000 = 18.8515625f
    static const float C3     = 2392.0f  / 128.0f;  // 0x41958000 = 18.6875f
    float3 N = pow(V, INV_M2);
    return 10000.0f * pow(max(0.0f, N - C1) / (C2 - C3 * N), INV_M1);
}

// [0x27fc..0x298c] / [0x30e0..0x31c8] ST.2084 PQ OETF (nits -> [0,1])
float3 PQ_OETF(float3 nits)
{
    static const float M1 = 2610.0f / 16384.0f; // 0x3e232000 = 0.159301758f
    static const float M2 = 2523.0f / 32.0f;    // 0x429db000 = 78.84375f
    static const float C1 = 3424.0f / 4096.0f;
    static const float C2 = 2413.0f / 128.0f;
    static const float C3 = 2392.0f / 128.0f;
    float3 Ym1 = pow(max(0.0f, nits) * 0.0001f, M1);
    return pow((C1 + C2 * Ym1) / (1.0f + C3 * Ym1), M2);
}

// [0x02d8..0x0480] ACES 1.3 官方 Reference Gamut Compression Power 算子
float CompressChannelPower(float dist, float lim, float thr, float pwr)
{
    if (dist < thr) return dist;
    float span  = lim - thr;
    float s     = span / pow(pow((1.0f - thr) / span, -pwr) - 1.0f, rcp(pwr));
    float d     = dist - thr;
    return thr + d / pow(1.0f + pow(d / s, pwr), rcp(pwr));
}

// [0x0974..0x0994] 均匀二次 B-Spline 求值 (M = [[0.5,-1,0.5],[-1,1,0],[0.5,0.5,0]])
float EvalQuadBSpline(float c0, float c1, float c2, float t)
{
    float a = 0.5f * c0 - c1 + 0.5f * c2;
    float b = c1 - c0;
    float c = 0.5f * c0 + 0.5f * c1;
    return c + t * b + (t * t) * a;
}

// [0x08d0..0x0d34] ACES RRT Segmented Spline C5（读取 48B 嵌入式常量池）
float SegmentedSplineC5_Fwd(float x)
{
    static const float kCoefsLow[6]  = { -4.0f, -4.0f, -3.15737653f, -0.485249996f, 1.84773242f, 1.84773242f };
    static const float kCoefsHigh[6] = { -0.718548238f, 2.08103061f, 3.66812420f, 4.0f, 4.0f, 4.0f };
    float log2x = log2((x > 0.0f) ? x : 6.10351562e-5f);
    float logx  = log2x * 0.30103001f;
    float logy;
    if (logx <= -5.26017761f)       logy = -4.0f;
    else if (logx < -0.744727492f) {
        float u = log2x * 0.2f + 3.49478626f; int j = (int)u;
        logy = EvalQuadBSpline(kCoefsLow[j], kCoefsLow[j+1], kCoefsLow[j+2], u - j);
    } else if (logx < 4.67381239f) {
        float u = log2x * (1.0f/6.0f) + 0.412321836f; int j = (int)u;
        logy = EvalQuadBSpline(kCoefsHigh[j], kCoefsHigh[j+1], kCoefsHigh[j+2], u - j);
    } else                          logy = 4.0f;
    return exp2(3.32192802f * logy); // 10^logy
}

// [0x0e08..0x1174] 参数化 ODT Segmented Spline C9（7 区间二次 B-Spline + 端点斜率外推）
float SegmentedSplineC9_Fwd(float x, AcesOdtParams P)
{
    float log2x = log2((x > 0.0f) ? x : 6.10351562e-5f);
    float logx  = log2x * 0.30103001f;
    float lMin  = log2(P.minPt.x) * 0.30103001f;
    float lMid  = log2(P.midPt.x) * 0.30103001f;
    float lMax  = log2(P.maxPt.x) * 0.30103001f;
    float logy;
    if (logx <= lMin) {
        logy = P.slopeLow * (logx - lMin) + log10(P.minPt.y);
    } else if (logx < lMid) {
        float u = 7.0f * (logx - lMin) / (lMid - lMin); int j = (int)u;
        logy = EvalQuadBSpline(P.coefsLow[j], P.coefsLow[j+1], P.coefsLow[j+2], u - j);
    } else if (logx < lMax) {
        float u = 7.0f * (logx - lMid) / (lMax - lMid); int j = (int)u;
        logy = EvalQuadBSpline(P.coefsHigh[j], P.coefsHigh[j+1], P.coefsHigh[j+2], u - j);
    } else {
        logy = P.slopeHigh * (logx - lMax) + log10(P.maxPt.y);
    }
    return exp2(3.32192802f * logy);
}

[numthreads(16, 16, 1)]
void CS_BakeACESWithGamutCompressLUT_PQShaper(uint3 dtid : SV_DispatchThreadID)
{
    // [0x000c..0x016c] 阶段 1：LUT 坐标 -> PQ EOTF -> 解 Shaper 缩放偏移得线性 Rec.709 (D65)
    float3 lutUVW = float3(dtid) * g_InvLutSizeMinus1;
    float3 lin709 = (PQ_EOTF(lutUVW) - g_ShaperBias) / g_ShaperScale;

    // [0x0170..0x02a0] 阶段 2：Rec.709(D65) -> XYZ(D65) -> XYZ(D60) -> AP0 -> AP1
    float3 ap1 = mul(kAP0_to_AP1, mul(kXYZ_D60_to_AP0, mul(kD65_to_D60, mul(kRec709_to_XYZ, lin709))));

    // [0x02a8..0x0498] 阶段 3：ACES 1.3 Reference Gamut Compression（在 AP1 空间中）
    float  ach  = max(ap1.r, max(ap1.g, ap1.b));
    float3 dist = (ach != 0.0f) ? ((ach - ap1) / abs(ach)) : 0.0f;
    dist.r = CompressChannelPower(dist.r, g_GamutLimRGB.r, g_GamutThrR, g_GamutPower);
    dist.g = CompressChannelPower(dist.g, g_GamutLimRGB.g, g_GamutThrG, g_GamutPower);
    dist.b = CompressChannelPower(dist.b, g_GamutLimRGB.b, g_GamutThrB, g_GamutPower);
    ap1    = ach - dist * abs(ach);

    // [0x049c..0x0824] 阶段 4：AP1 -> AP0 + RRT Glow Module (s42) + RRT Red Modifier (0.27 * s41)
    float3 aces = mul(kAP1_to_AP0, ap1);
    float  sat  = (max(aces.r, max(aces.g, aces.b)) - min(aces.r, min(aces.g, aces.b)))
                / max(max(aces.r, max(aces.g, aces.b)), 0.01f);
    float  yc   = (aces.r + aces.g + aces.b + 1.75f * sqrt(aces.r*(aces.r-aces.b) + aces.g*(aces.g-aces.r) + aces.b*(aces.b-aces.g))) / 3.0f;
    float  sGlow = 0.025f * (1.0f + SigmoidShaper((sat - 0.4f) * 5.0f));
    float  glow  = (yc <= 0.05333333f) ? sGlow : ((yc >= 0.16f) ? 0.0f : sGlow * (0.08f / yc - 0.5f));
    aces *= (1.0f + glow * g_OdtParams[0].rrtGlowWeight);

    // Red Modifier：色相角 [-67.5, +67.5] 4 段三次 B-Spline，Pivot = 0.03，强度 = 0.27 * rrtRedModWeight
    float  hueWeight = EvalRedModifierCubicBSpline(RGBToHueDeg(aces));
    aces.r += (0.27f * g_OdtParams[0].rrtRedModWeight) * sat * hueWeight * (0.03f - aces.r);
    aces    = max(0.0f, aces);

    // [0x0828..0x0dc8] 阶段 5 & 6：AP0 -> AP1 -> Clamp HALF_MAX -> RRT_SAT(0.96) -> RRT C5 -> AP1
    float3 rrtIn   = mul(kRRT_SatMat096, clamp(mul(kAP0_to_AP1, aces), 0.0f, 65504.0f));
    float3 ocesAP1 = float3(
        SegmentedSplineC5_Fwd(rrtIn.r),
        SegmentedSplineC5_Fwd(rrtIn.g),
        SegmentedSplineC5_Fwd(rrtIn.b));
    // [0x0d38..0x0dc8] 经 AP1 -> AP0 -> AP1 过渡到 ODT 输入

    // [0x0dd0..0x26e4] 阶段 7：参数化 ODT Segmented Spline C9（双模式）
    AcesOdtParams P = g_OdtParams[0];
    float3 odtAP1;
    if (P.useLumBlendOdt != 0u)
    {
        float  Y_in  = dot(ocesAP1, float3(0.272228718f, 0.674081683f, 0.053689521f));
        float  ratio = SegmentedSplineC9_Fwd(Y_in, P) / Y_in;
        float3 perCh = float3(SegmentedSplineC9_Fwd(ocesAP1.r, P),
                              SegmentedSplineC9_Fwd(ocesAP1.g, P),
                              SegmentedSplineC9_Fwd(ocesAP1.b, P));
        odtAP1 = max(P.minLum, lerp(perCh, ocesAP1 * ratio, P.lumBlendWeight));
    }
    else
    {
        odtAP1 = float3(SegmentedSplineC9_Fwd(ocesAP1.r, P),
                        SegmentedSplineC9_Fwd(ocesAP1.g, P),
                        SegmentedSplineC9_Fwd(ocesAP1.b, P));
    }

    // [0x26e8..0x2c3c] 阶段 8：Rockstar ICtCp 感知色度调节（带低/高亮度窗与高饱和度保护）
    if (P.ictcpChromaBoost > 0.0f)
    {
        float3 rec2020 = mul(kAP1_D60_to_Rec2020_D65, odtAP1);
        float3 lmsPQ   = PQ_OETF(mul(kRec2020_to_LMS_Scaled100Over48, rec2020));
        float  I  =  0.5f        * lmsPQ.x + 0.5f        * lmsPQ.y;
        float  Ct =  1.61376953f * lmsPQ.x - 3.32348633f * lmsPQ.y + 1.70971680f * lmsPQ.z;
        float  Cp =  4.37817383f * lmsPQ.x - 4.24560547f * lmsPQ.y - 0.13256836f * lmsPQ.z;

        float  I_ref  = ComputeRefWhiteICtCpI(P.refWhite);
        float  Y_ap1  = max(1e-8f, dot(odtAP1, float3(0.272228718f, 0.674081683f, 0.053689521f)));
        float  logY   = log2(Y_ap1 / P.refWhite);
        float  tLow   = smoothstep(P.lowLumWin.x,  P.lowLumWin.y,  logY);
        float  tHigh  = 1.0f - smoothstep(P.highLumWin.x, P.highLumWin.y, logY);
        float  tSat   = 1.0f - smoothstep(P.satWin.x, P.satWin.y,
                                          sqrt(Ct*Ct + Cp*Cp) / max(I, max(P.refMinIFrac * I_ref, 0.0001f)));
        float  cScale = 1.0f + P.ictcpChromaBoost * (tLow * tHigh) * tSat;
        Ct *= cScale; Cp *= cScale;

        float3 lmsPQ2 = saturate(float3(
            I + 0.00860904f * Ct + 0.11102963f * Cp,
            I - 0.00860904f * Ct - 0.11102963f * Cp,
            I + 0.56003135f * Ct - 0.32062718f * Cp));
        float3 rec2020Out = mul(kLMS_to_Rec2020_x10000, PQ_EOTF(lmsPQ2) * 0.0001f);
        odtAP1 = mul(kRec2020_D65_to_AP1_D60_x048, rec2020Out);
    }

    // [0x2c3c..0x2e8c] 阶段 9：ODT 归一化 -> 可选 Dim Surround -> ODT_SAT -> AP1->XYZ -> 可选 D60->D65 -> Display RGB
    float3 linCV = (odtAP1 - P.minLum) / (P.maxLum - P.minLum);
    if (P.applyDimSurround != 0u)
    {
        float3 xyz = mul(kAP1_to_XYZ_D60, linCV);
        float  sum = max(1e-10f, xyz.x + xyz.y + xyz.z);
        float  x = xyz.x / sum, y = max(1e-10f, xyz.y / sum);
        float  Y = pow(max(0.0f, xyz.y), P.dimSurroundGamma);
        linCV = mul(kXYZ_D60_to_AP1, float3(Y * x / y, Y, Y * (1.0f - x - y) / y));
    }
    float  ySat  = dot(linCV, float3(0.272228718f, 0.674081683f, 0.053689521f));
    linCV        = lerp(ySat.xxx, linCV, P.odtSat);
    float3 xyzD  = mul(kAP1_to_XYZ_D60, linCV);
    if (P.applyD60toD65 != 0u)
        xyzD = mul(kD60_to_D65, xyzD);
    float3 dispRGB = mul(P.xyzToDisplayMat, xyzD);

    // [0x2e70..0x3268] 阶段 10：4 路显示编码 (Gamma / moncurve_r / scRGB 80-nit / HDR10 PQ)
    float3 outRGB = dispRGB;
    if (P.outputEncodingMode == 0u)
    {
        outRGB = pow(max(0.0f, saturate(dispRGB)), rcp(P.oetfGamma));
    }
    else if (P.outputEncodingMode == 1u)
    {
        // ACES 官方 moncurve_r(x, gamma, offs)
        outRGB = MoncurveR(saturate(dispRGB), P.oetfGamma, P.oetfOffset);
    }
    else if (P.outputEncodingMode == 2u)
    {
        // Windows scRGB HDR 线性输出：反归一化至绝对尼特 -> XYZ -> Rec.709 / min(80.0, maxLum)
        float3 nits = max(0.0f, dispRGB * (P.maxLum - P.minLum) + P.minLum);
        outRGB = mul(kXYZ_D65_to_Rec709, mul(P.displayToXyzMat, nits)) / min(80.0f, P.maxLum);
    }
    else if (P.outputEncodingMode == 3u)
    {
        // HDR10 ST.2084 PQ 输出（直接对绝对尼特做 PQ OETF）
        outRGB = PQ_OETF(dispRGB);
    }

    g_DstLut3D[dtid] = float4(outRGB, 1.0f);
}
```

#### RDNA2 指令级黑科技剖析
- **PC-Relative 常量池索引 RRT C5 样条**：`[0x0934..0x0968]` 利用 `s_getpc_b64` + 64-bit 字节偏移 `v_lshlrev_b64` + `global_load_dwordx3` 一次从指令流尾端的 48B 常量池读出 3 个相邻 B-Spline 控制点 `(c[j], c[j+1], c[j+2])`，直接省去额外 SRV 绑定并充分利用标量/常量缓存。
- **全色管一体化 3D LUT 离线/逐帧烘焙**：将高达 2,294 条指令的完整影院级 ACES 1.3（含 PQ Shaper、Power 参考色域压缩、RRT Glow/RedMod/C5、双模式 ODT C9、BT.2100 ICtCp 色度保护增强、Dim Surround 及 4 种 SDR/scRGB/HDR10 输出编码）全部一次性烘焙进一张低分辨率 3D LUT（典型 $32^3$ 或 $48^3$），使得主渲染后处理像素着色器仅需一次硬件三线性 3D 采样即享有完整好莱坞 DI 级色彩科学管线。

---

## 八、方向 8 跨模块系统级架构总结

纵观这 12 个 RDNA2 计算着色器，RAGE 9 在流体、水体、大气与后处理四大子系统上呈现出高度统一的次世代硬件协同设计范式：
1. **极致数据压缩与硬件混合精度算子**：从河流模拟的 `10+10+12` 稀疏条目与 `10+8` 双层量化三次样条、半沉水面的 `44B` FP16 法线三棱柱（`v_fma_mix_f32` + IEEE-754 bit 31 五平面 AND）、Froxel 光源的 8 字节双 `RGBA8`（1 Hero + 4 CDF）、BilateralGrid 的 `16+16` 无溢出定点 LDS，到 TAA2 的手写 `R9G9B9E5` 共享指数打包，每一处带宽热点都被精确压榨到 bit 级极限。
2. **Wave 级无屏障规约与 Tile 分桶稀疏派发**：充分利用 RDNA2 Wave32/Wave64 锁步特性（`CS_HighDetailDeltas_UnpackPatchCubics`、`CS_Lightning_PointSelection`、`CS_ComputeLuminanceBilateralGrid` 均实现了零 `s_barrier` LDS 同步），并通过 `CS_ClassifyTiles` 的 64B 对齐 3 桶分流将逐像素昂贵计算严格局限在跨界半沉 Tile。
3. **视觉感知科学深度介入底层着色器**：无论是 TAA2 中为了抑制高饱和细线闪烁而引入的 **CIELAB + Helmholtz-Kohlrausch (H-K) 视觉亮度与 9-bit 拓扑检测**、还是 ACES 3D LUT 烘焙器中结合 **ACES 1.3 Power 参考色域压缩 + 亮度混合 ODT C9 + BT.2100 ICtCp 感知色度窗口增强**，都体现出 RAGE 9 已将高动态范围（HDR）与人眼感知色度学深度植入渲染管线的最底层。
