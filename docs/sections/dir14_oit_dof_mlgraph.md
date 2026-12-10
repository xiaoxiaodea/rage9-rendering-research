# 方向 14：顺序无关半透明 OIT 与折射独立降噪（alphaResolve）、TAA 遮挡与 DOFAware 管线（TAA_Utilities）、电影景深（DepthOfField）、动态稀疏镜头光晕（lens_flares）与 RAGE 9 内置 GPU 深度学习张量计算图引擎（compute_graph_ops）

本节对 RAGE 9 (GTA VI) RDNA2 ISA 汇编转储目录 `dir14_oit_dof_mlgraph/` 中的全部 **16 个 Compute Shader**（总计 **6,833 条有效指令**，0 bad words，**572 字节嵌入式常量池**）进行 100% 逐条指令反编译、常量池字节级解码与 HLSL 级伪代码还原。

## 全局总览与资产清单

| # | 模块与着色器名称 | 指令数 | 常量池 | 线程组与 LDS | 核心技术机制 |
|---|---|---:|---:|---|---|
| 1 | `alphaResolve:CS_AlphaOitResolve_40c4baa3_Wrapped` | 101 | 0B | `8x8x1`, 0B | 2-Layer Per-Pixel K-Buffer，64-bit 打包节点（3xFP16 预乘色 + RGB655 彩色透射率），Reverse-Z 无分支排序合成 |
| 2 | `alphaResolve:CS_AlphaTransmissionDenoise_2871f2e9_Wrapped` | 414 | 0B | `8x8x1` (Morton), 0B | 折射掩码快速旁路，3x3 YCoCg 1.0-sigma 方差裁剪 + 跨帧曝光归一化时域重投影降噪 |
| 3 | `alphaResolve:CS_AlphTransmissionPrefilterMip_610a2fad_Wrapped` | 544 | 0B | `16x16x1` (Morton), 112B | 单 Dispatch 生成 Mip0..Mip5（6 UAV），SPD 风格 DPP + `ds_swizzle` + LDS 归约，深度前景遮挡剔除 + Karis 亮度加权 |
| 4 | `TAA_Utilities:CS_ReconstructSurfaces_94a9c826_Wrapped` | 128 | 32B | `8x8x1`, 0B | 前向运动矢量 2x2 双线性散射深度重建，`w > 0.1` 门控 + `image_atomic_umax`（Reverse-Z 最近表面） |
| 5 | `TAA_Utilities:CS_Disocclusion_6789256b_Wrapped` | 485 | 104B | `8x8x1`, 800B | 10x10 LDS 深度与 4-bit 表面类别缓存，3x3 最前景膨胀 MV，2x2 类别兼容 + 单侧线性深度差解遮挡权重 |
| 6 | `TAA_Utilities:CS_SceneColorTemporalResolveDOFAware_ecd3fb1f_Wrapped` | 726 | 0B | `8x8x1`, 1,600B | 10x10 LDS 内联物理/艺术混合 CoC，双路统计隔离散焦像素，5-Tap Catmull-Rom，动态方差盒宽 + 软件 R9G9B9E5 编码 |
| 7 | `DepthOfField:CS_DOF2TileClassificationDownsample8x8_3a39267b_Wrapped` | 317 | 0B | `8x8x1`, 0B | 16x16 深度块 `gather4` 极值双 CoC 计算，纯 Wave64 `ds_swizzle` + `v_readlane(32)` 零 LDS 瓦片极值归约 |
| 8 | `DepthOfField:CS_MainBlur_446b3af2_Wrapped` | 1,572 | 436B | `8x8x1` (Indirect), 0B | 间接稀疏瓦片调度，三路径 Bokeh 核（动态步长/7x7 蓝噪声 Shirley-Chiu 盘 + 436B 49-Tap 三环同心圆核），变形镜头支持，三层 Scatter-as-Gather 防溢漏 |
| 9 | `lens_flares:CS_ScanMip0_bc5bc6d8_Wrapped` | 481 | 0B | `8x8x1`, 4,480B | 16x16 高亮块自顶向下四叉树细分，4 象限局部原子包围盒 + LDS 金字塔归约，按填充密度输出 1 或 1..4 个 48B `FlareQuad` |
| 10 | `lens_flares:CS_MergeQuads_152b6c40_Wrapped` | 170 | 0B | `8x8x1`, 3,328B | 网格单元 48B `FlareQuad` SoA 缓存，Wave64 硬件原子压缩 + DPP8/PrefixSum 带权间接绘制计数器分配 |
| 11 | `lens_flares:CS_GenerateNonPowerOfTwoAlongXMips_fc908f05_Wrapped` | 242 | 0B | `8x8x1`, 1,024B | 首级 13-Tap 双网格抗闪烁滤波（4x 1/8 + 9x 1/18）覆盖非 2 的幂宽高，后续 3 级 SoA LDS 2x2 金字塔（共 4 Mips） |
| 12 | `compute_graph_ops:CS_SiluOperation_250fcef7_Wrapped` | 42 | 0B | `64x1x1`, 0B | 原生 FP16 向量化 `SiLU(x) = x / (1 + exp(-max(x, -10)))`，防 FP16 上溢截断 + 硬件 `v_exp_f16(log2(e) * -x)` |
| 13 | `compute_graph_ops:CS_QuantizeU8Operation_6f4651fd_Wrapped` | 55 | 0B | `1024x1x1`, 0B | 原地安全（`s_barrier`）FP16 到 U8 仿射量化 `round(saturate((x-min)/(max-min)) * 255)`，打包为 2xU8 per U16 |
| 14 | `compute_graph_ops:CS_BiasedDotOperation_e3cfc971_Wrapped` | 170 | 0B | `64x1x1`, 128B | 512 元素/迭代双路 FP16 向量点积，精细尾部逐元素 Mask，Wave64 无屏障 LDS 树形归约 + FP16 偏置相加 |
| 15 | `compute_graph_ops:CS_NLargestU8Technique_82be7e9f_Wrapped` | 449 | 0B | `256x1x1`, 16B | 紧接直方图分位数后的 GPU Top-K U8 收集器，LDS 原子配额平局截断（Tie-Breaking），输出 `(uint16 index, uint16 value)` 对 |
| 16 | `compute_graph_ops:CS_MatMulOperation_fa9bd3f1_Wrapped` | 937 | 0B | `16x16x1`, 16,384B | `64x64x64` 全对称 FP16 LDS 分块 GEMM，`4x4` 寄存器微瓦片 + Split-K (256 步片) + `v_perm_b32` 偶奇交错打包 FMA + 原地累加写回 |

---

## 模块一：`alphaResolve` — 顺序无关半透明 OIT 与折射粗糙度预滤波/降噪管线

![图 23 · 2-Layer RGB655 彩色透射 OIT 与 49-Tap 变形散景核](../figures/fig23_oit_rgb655_and_dof_bokeh_rings.svg)

### 1.1 `alphaResolve:CS_AlphaOitResolve_40c4baa3_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0220`（101 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `0B` | 常量池 `0B`
- **资源表映射**：
  - `slot=0 (s4) + 0x4c0` (`tbl_off=0x130`, `reg=72`, stride=16): **ExposureBuffer SRV**，`[0] = invPreExposure (s4)`，`[1] = preExposure (s5)`
  - `slot=0 (s4) + 0x600` (`tbl_off=0x180`, `reg=12`, stride=2044): **GlobalFrameParams SRV**，`+0x3cc` 处为 `uint2 screenDim (s0, s1)`
  - `slot=0 (s4) + 0x1ea0` (`tbl_off=0x7a8`, `reg=16`): **OITLayerCountUAV** (`RWTexture2D<uint>`)，读当前像素层数，末尾按标志清零
  - `slot=1 (s5->s32) + 0x00` (`tbl_off=0x000`, `reg=8`, stride=128): **OITLocalParams SRV**，`+0x6c` 为 `uint bClearCountTex`
  - `slot=1 (s5->s32) + 0x20` (`tbl_off=0x008`, `reg=234`): **OITNodeDataSRV** (`Texture2D<uint4>`)，每像素 128-bit 存放 2 个 64-bit OIT 节点：`Node0 = (w0, w1)`，`Node1 = (w2, w3)`
  - `slot=1 (s5->s32) + 0x40` (`tbl_off=0x010`, `reg=235`): **OITDepthSRV** (`Texture2D<uint2>`)，每像素 2 个 32-bit 深度槽 `(depth0, depth1)`
  - `slot=1 (s5->s32) + 0x60` (`tbl_off=0x018`, `reg=21`): **SceneColorUAV** (`RWTexture2D<float4>`)，读写背景场景色（保留 `.a` 通道）

#### 核心架构拆解：定长 2-Layer K-Buffer 与 RGB655 彩色透射率节点布局

RAGE 9 的 `CS_AlphaOitResolve` 并未使用传统链表式 A-Buffer（避免高并发原子指针追逐导致的显存延迟尖峰），而是采用 **每像素定长 2 层 K-Buffer**（固定 128-bit 颜色透射率纹理 + 64-bit 深度纹理 + 32-bit 计数纹理）。

单个 **64-bit OIT 节点 `(word0, word1)`** 的精确位布局（`[0x0124..0x01e0]`）：

| 字段 | 所在字与位区间 | 数据格式 | 解码公式与用途 |
|---|---|---|---|
| `PremultColor.R` | `word0[15:0]` | IEEE FP16 | `v_fma_mix_f32(..., op_sel_hi:[0,1,0])` 直接转为 FP32 并乘 `invPreExposure` |
| `PremultColor.G` | `word0[31:16]` | IEEE FP16 | `v_fma_mix_f32(..., op_sel:[0,1,0] op_sel_hi:[0,1,0])` 转为 FP32 |
| `PremultColor.B` | `word1[15:0]` | IEEE FP16 | `v_fma_mix_f32(..., op_sel_hi:[0,1,0])` 转为 FP32 |
| `Transmittance.R` | `word1[21:16]` | `UNORM6` (0..63) | `float(bfe(w1, 16, 6)) * 0x3c820821`（精确 `1.0 / 63.0`） |
| `Transmittance.G` | `word1[26:22]` | `UNORM5` (0..31) | `float(bfe(w1, 22, 5)) * 0x3d042108`（精确 `1.0 / 31.0`） |
| `Transmittance.B` | `word1[31:27]` | `UNORM5` (0..31) | `float(w1 >> 27) * 0x3d042108`（精确 `1.0 / 31.0`） |

**深度排序与彩色合成**：
- 节点深度以 `key0 = (depth0 << 4) | 0` 和 `key1 = (depth1 << 4) | 1` 打包，在 **Reverse-Z** 坐标系中：`max(key0, key1) & 1` 选出离相机**更近（Near）**的节点，`min(key0, key1) & 15 != 0` 选出离相机**更远（Far）**的节点。
- 当 `count >= 2` 时，先按 Back-to-Front 顺序将 Far 层合成到背景 `SceneColor.rgb` 上，再将 Near 层合成到结果上；每层独立执行 **三通道彩色吸收 + 预乘自发光/散射叠加**，天然支持有色玻璃与物理色散透射。

```hlsl
// alphaResolve:CS_AlphaOitResolve_40c4baa3_Wrapped
[numthreads(8, 8, 1)]
void CS_AlphaOitResolve(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x004c] 2D 像素坐标与视口边界检查
    uint2 xy = gid.xy * 8 + tid.xy;
    uint2 screenDim = GlobalFrameParams.LoadUint2(0x3cc);
    if (xy.x >= screenDim.x || xy.y >= screenDim.y) return;

    // [0x0050..0x0070] 读取 OIT 层数，截断至 2 层；为 0 则快速退出
    uint rawCount = OITLayerCountUAV[xy];
    uint layerCount = min(2u, rawCount);
    if (layerCount == 0u) return;

    // [0x0074..0x00fc] 加载曝光缩放、两层深度、128-bit 节点数据与背景场景色
    float invExp = ExposureBuffer[0].x; // s4
    float preExp = ExposureBuffer[0].y; // s5
    uint2 depths = OITDepthSRV[xy];     // v6, v7
    float4 scene = SceneColorUAV[xy];   // v2..v5
    uint4 nodes  = OITNodeDataSRV[xy];  // v8..v11 (Node0=xy, Node1=zw)

    float3 accum = scene.rgb * invExp;  // (v7=R, v6=G, v4=B)

    // Reverse-Z 无分支排序：低 4 位嵌入槽位索引 (0 / 1)
    uint key0 = (depths.x << 4);
    uint key1 = (depths.y << 4) | 1u;
    bool nearIsSlot1 = ((max(key0, key1) & 1u) == 1u);
    uint2 nearNode = nearIsSlot1 ? nodes.zw : nodes.xy;

    // [0x0108..0x0180] 若存在 2 层，先将更远的 Far 层合成到背景上
    if (layerCount > 1u)
    {
        bool farIsSlot1 = ((min(key0, key1) & 15u) != 0u);
        uint2 farNode = farIsSlot1 ? nodes.zw : nodes.xy;

        float3 transFar = float3(
            float((farNode.y >> 16) & 0x3Fu) * (1.0f / 63.0f), // 0x3c820821
            float((farNode.y >> 22) & 0x1Fu) * (1.0f / 31.0f), // 0x3d042108
            float( farNode.y >> 27         ) * (1.0f / 31.0f)  // 0x3d042108
        );
        float3 colFar = float3(
            f16tof32(farNode.x & 0xFFFFu),
            f16tof32(farNode.x >> 16),
            f16tof32(farNode.y & 0xFFFFu)
        );
        accum = accum * transFar + invExp * colFar;
    }

    // [0x0180..0x0220] 合成最近的 Near 层，恢复预曝光并按标志清零层计数纹理
    float3 transNear = float3(
        float((nearNode.y >> 16) & 0x3Fu) * (1.0f / 63.0f),
        float((nearNode.y >> 22) & 0x1Fu) * (1.0f / 31.0f),
        float( nearNode.y >> 27         ) * (1.0f / 31.0f)
    );
    float3 colNear = float3(
        f16tof32(nearNode.x & 0xFFFFu),
        f16tof32(nearNode.x >> 16),
        f16tof32(nearNode.y & 0xFFFFu)
    );
    accum = accum * transNear + invExp * colNear;

    SceneColorUAV[xy] = float4(accum * preExp, scene.a);

    if (OITLocalParams.LoadUint(0x6c) != 0u)
    {
        OITLayerCountUAV[xy] = 0u;
    }
}
```

---

### 1.2 `alphaResolve:CS_AlphaTransmissionDenoise_2871f2e9_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x081c`（414 insns） | 线程组 `[numthreads(64, 1, 1)]`（内部 Morton Z-Order 解交织为 `8x8`） | LDS `0B` | 常量池 `0B`
- **资源表映射**：
  - `slot=0 (s4) + 0x4c0` (`reg=72`, stride=16): **CurExposureSRV** (`s42 = curInvExp`, `s43 = curPreExp`)
  - `slot=0 (s4) + 0x8e0` (`reg=73`, stride=16): **PrevExposureSRV** (`s0 = prevInvExp`)
  - `slot=1 (s5->s44) + 0x00` (`reg=244`, stride=32): **MipInfoBuffer**，按 `mipLevel * 32` 索引：`+0x00 = uint2 mipDim`, `+0x08 = float2 invMipDim`
  - `slot=1 + 0x20` (`reg=237`): **TransmissionActiveMaskSRV** (`Point Clamp 0x14000000`，为 `0` 则跳过降噪直通复制)
  - `slot=1 + 0x40` (`reg=242`): **CurrentTransmissionSRV** (`Texture2D<float3>`)
  - `slot=1 + 0x60` (`reg=245`): **MotionVectorSRV** (`mipLevel == 0` 整数加载，`mipLevel != 0` 双线性采样 `0x18500000`)
  - `slot=1 + 0x80` (`reg=241`): **HistoryTransmissionSRV** (`Bilinear Clamp 0x18500000`)
  - `slot=1 + 0xa0` (`reg=22`): **OutputDenoisedUAV** (`RWTexture2D<float4>`)
  - `slot=1 + 0xc0` (`reg=23`): **DenoiseCBV**：`+0x18 = float2 mvScale`, `+0x3c = uint flags` (`bit0`: 禁用历史混合), `+0x40 = float temporalAlpha`
  - `slot=2 (s6)` (`reg=500`, root constants): `uint mipLevel`

#### 核心算法拆解：Morton Z-Order 缓存优化 + 3x3 YCoCg 1.0-Sigma 裁剪时域降噪

1. **Morton Z-Order 线程映射 (`[0x0004..0x007c]`)**：利用位掩码 `0x5555` / `0x33333333` / `0x0f0f0f0f` 将一维 `tid` 解交织为 2D 8x8 坐标，提升 3x3 邻域访存的纹理 L1 缓存命中率。
2. **掩码稀疏旁路 (`[0x00f4..0x010c]`, `[0x07fc..0x081c]`)**：仅对存在半透明折射覆盖的像素（`MaskTex(uv) != 0`）运行完整 3x3 + 时域滤波；背景非折射像素直接拷贝原色（`alpha = 1.0`）。
3. **3x3 YCoCg 一阶/二阶矩统计 (`[0x0110..0x05c4]`)**：每个在屏幕内的邻居先乘当前帧 `curInvExp` 统一到物理线性亮度空间，再执行标准 YCoCg 变换：
   - `Y = 0.25 * R + 0.5 * G + 0.25 * B`
   - `Co = 0.5 * (R - B)`
   - `Cg = -0.25 * R + 0.5 * G - 0.25 * B`
   同步累积均值 `mean`（以及用于保底的空间均值 `sum / max(N, 1e-6)`）与方差标准差 `sigma = sqrt(abs(sumSq / N - mean^2))`。
4. **跨帧曝光匹配 + 1.0-Sigma AABB Clamping (`[0x05c8..0x07f4]`)**：历史采样点先乘 **上一帧** `prevInvExp` 抵消帧间自动曝光跳变，转入 YCoCg 后使用 `v_med3_f32` 直接裁剪至 `[mean - sigma, mean + sigma]`（裁剪系数 `gamma = 1.0`），若重投影 UV 越界则历史取 `(0, 0, 0)` 并由裁剪盒拉入有效范围；最后以 `CB[0x40]` 线性混合并逆变换回 RGB 乘 `curPreExp` 输出。

```hlsl
// alphaResolve:CS_AlphaTransmissionDenoise_2871f2e9_Wrapped
static float3 RGBToYCoCg(float3 rgb)
{
    return float3(
        0.25f * (rgb.r + rgb.b) + 0.5f * rgb.g,
        0.5f  * (rgb.r - rgb.b),
        0.5f  * rgb.g - 0.25f * rgb.r - 0.25f * rgb.b
    );
}

static float3 YCoCgToRGB(float3 ycc)
{
    float tmp = ycc.x - ycc.z;
    return float3(tmp + ycc.y, ycc.x + ycc.z, tmp - ycc.y);
}

[numthreads(64, 1, 1)]
void CS_AlphaTransmissionDenoise(uint3 gid : SV_GroupID, uint tid : SV_GroupIndex)
{
    // [0x0004..0x009c] Morton Z-Order 8x8 解码与 Mip 维度边界检查
    uint2 localXY = DeinterleaveMorton8x8(tid);
    uint2 xy = gid.xy * 8 + localXY;
    MipInfo mi = MipInfoBuffer[mipLevel];
    if (xy.x >= mi.dim.x || xy.y >= mi.dim.y) return;

    // [0x00a0..0x010c] 采样折射活性掩码；若为 0 则跳至 L_07fc 直通复制
    float2 uv = (float2(xy) + 0.5f) * mi.invDim;
    float maskVal = TransmissionActiveMaskSRV.SampleLevel(PointClamp, uv, 0);
    if (maskVal == 0.0f)
    {
        // [0x07fc..0x081c] L_07fc 旁路直通拷贝
        OutputDenoisedUAV[xy] = float4(CurrentTransmissionSRV[xy].rgb, 1.0f);
        return;
    }

    // [0x0110..0x05c4] 3x3 邻域 YCoCg 一阶矩 (m1) 与二阶矩 (m2) 累加
    float curInvExp = CurExposureSRV[0].x;
    float curPreExp = CurExposureSRV[0].y;
    float3 m1 = 0, m2 = 0;
    uint   countU = 0;
    float  countF = 0.0f;

    [unroll]
    for (int dx = -1; dx <= 1; ++dx)
    {
        [unroll]
        for (int dy = -1; dy <= 1; ++dy)
        {
            int2 p = int2(xy) + int2(dx, dy);
            if (p.x >= 0 && p.y >= 0 && uint(p.x) < mi.dim.x && uint(p.y) < mi.dim.y)
            {
                float3 ycc = RGBToYCoCg(CurrentTransmissionSRV[p].rgb * curInvExp);
                m1 += ycc;
                m2 += ycc * ycc;
                countU += 1u;
                countF += 1.0f;
            }
        }
    }

    // [0x05c8..0x05fc] 空间均值；若 CB[0x3c] bit0 置位则跳过时域混合（复位/首帧）
    float3 spatialMean = m1 / max(countF, 1e-6f);
    float3 outYCoCg = spatialMean;

    if ((DenoiseCBV.flags & 1u) == 0u)
    {
        // [0x0600..0x065c] 计算 3x3 均值与 1.0-sigma 标准差
        float invN = rcp(float(countU));
        float3 mean  = m1 * invN;
        float3 sigma = sqrt(abs(m2 * invN - mean * mean));

        // [0x065c..0x06b8] 采样运动矢量并计算重投影 UV
        float2 mv = (mipLevel != 0u)
            ? MotionVectorSRV.SampleLevel(BilinearClamp, uv, 0).xy
            : MotionVectorSRV[xy].xy;
        float2 prevUV = uv + mv * DenoiseCBV.mvScale;

        // [0x06b8..0x0778] 历史重采样（乘上一帧 invExp 对齐亮度空间）
        float3 histYCoCg = float3(0.0f, 0.0f, 0.0f);
        if (all(prevUV >= 0.0f) && all(prevUV <= 1.0f))
        {
            float prevInvExp = PrevExposureSRV[0].x;
            float3 prevRGB = HistoryTransmissionSRV.SampleLevel(BilinearClamp, prevUV, 0).rgb;
            histYCoCg = RGBToYCoCg(prevRGB * prevInvExp);
        }

        // [0x0778..0x07d0] YCoCg 1.0-sigma AABB 裁剪与指数平滑混合
        float3 clampedHist = clamp(histYCoCg, mean - sigma, mean + sigma);
        outYCoCg = lerp(spatialMean, clampedHist, DenoiseCBV.temporalAlpha);
    }

    // [0x07d0..0x07f8] 逆变换 YCoCg -> RGB 并还原当前帧预曝光
    float3 finalRGB = YCoCgToRGB(outYCoCg) * curPreExp;
    OutputDenoisedUAV[xy] = float4(finalRGB, 1.0f);
}
```

---

### 1.3 `alphaResolve:CS_AlphTransmissionPrefilterMip_610a2fad_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0b48`（544 insns） | 线程组 `[numthreads(256, 1, 1)]`（4x Wave64，Morton 解码为 `16x16`，每线程覆盖 2x2 Mip0 像素，单组覆盖 `32x32` Mip0） | LDS `112B` | 常量池 `0B`
- **资源表映射**：
  - `slot=0 (s4) + 0x4c0` (`reg=72`): **CurExposureSRV** (`s44 = invExp`, `s45 = preExp`)
  - `slot=0 (s4) + 0x13e0` (`reg=65`): **AutoExposureLumaScaleSRV**（若 `CB[56] != 0` 则读取 `(0,0)` 到 `v1` 作为 Karis 亮度分母系数）
  - `slot=1 (s5->s42) + 0x00` (`reg=243`): **RefractionSurfaceDepthPyramidSRV**（按显式 LOD `0, 1, 2, 3, 4` 采样折射表面深度）
  - `slot=1 + 0x20` (`reg=240`): **SceneColorMip0SRV**（3 次 `image_gather4_lz` 获取 2x2 RGB）
  - `slot=1 + 0x40` (`reg=236`): **OpaqueSceneDepthSRV**（`image_gather4_lz` 获取 2x2 场景深度）
  - `slot=1 + 0x60` (`reg=27`): **OutMip4UAV**（`32x32 -> 2x2`）
  - `slot=1 + 0x80` (`reg=25`): **OutMip2UAV**（`32x32 -> 8x8`）
  - `slot=1 + 0xa0` (`reg=23`): **OutMip0CopyUAV**（`32x32` 原样写回）
  - `slot=1 + 0xc0` (`reg=24`): **OutMip1UAV**（`32x32 -> 16x16`）
  - `slot=1 + 0xe0` (`reg=28`): **OutMip5UAV**（`32x32 -> 1x1`）
  - `slot=1 + 0x100` (`reg=26`): **OutMip3UAV**（`32x32 -> 4x4`）
  - `slot=1 + 0x120` (`reg=23`): **PrefilterCBV**：`+0x00 = uint2 mip1Dim`, `+0x18 = float2 invMip0Dim`, `+0x38 (56) = uint bEnableKarisWeight`

#### 核心算法拆解：深度感知前景剔除 + Karis 抗萤火虫加权 + SPD 6-Mip 单 Pass 层次归约

该 Shader 在单次 Dispatch 内完成从 Mip0 到 Mip5 的全部 6 级折射粗糙度预滤波纹理生成，并采用 `s_wqm_b64` 确保 Wave 内跨通道归约（DPP / `ds_swizzle`）无死锁：

1. **深度前景防溢漏掩码 + Karis 权重公式（Mip1..Mip5 每级共用）**：
   设该层级的折射表面深度为 `refractZ = RefractionSurfaceDepthPyramidSRV.SampleLevel(uv, mipLevel)`（`mipLevel = 0..4`）。对每个子样本 `(color_i, depth_i)`：
   - 有效掩码 `valid_i = ((refractZ == 0.0 || depth_i < refractZ) && any(color_i != 0.0)) ? 1.0 : 0.0`。在 Reverse-Z 下，`depth_i < refractZ` 严格筛选出位于折射物体**后方**的背景像素，将折射物体前方遮挡物权重清零，彻底消除前景颜色渗入玻璃/水体粗糙模糊贴图的伪影！
   - Karis 亮度权重：`luma_i = dot(color_i, float3(0.2125, 0.7154, 0.0721))`，`w_i = valid_i / (1.0 + luma_i * karisScale)`。
   - 颜色加权平均：`outColor = sum(w_i * color_i) / max(sum(w_i), 1e-4)`。
   - 深度传播：`outDepth = max_i(max(0.0, w_i * depth_i))`，向下一级 Mip 传递有效背景的最大权重调制深度。
2. **五级硬件协同归约拓扑**：
   - **Mip0 Copy (`[0x014c..0x01ec]`)**：每线程 3 次 `image_gather4_lz` 获取 2x2 像素后直接写出 4 个 Mip0 像素至 `reg=23`。
   - **Mip1 (`[0x01f4..0x04b4]`)**：每线程在寄存器内对本地 2x2 像素执行上述深度+Karis 归约，写出 `reg=24`。
   - **Mip2 (`[0x04b8..0x0620]`)**：因采用 Morton Z-Order，同一 2x2 块恰好落入相邻 4 个 lane（quad），使用 RDNA2 原生 **DPP `quad_perm:[1,0,3,2]` + `quad_perm:[2,3,0,1]`** 零 LDS 完成归约，由 `((x|y) & 1) == 0` 写出 `reg=25`。
   - **Mip3 (`[0x0624..0x07b8]`)**：使用 **`ds_swizzle_b32 SWAP,4` + `SWAP,8`** 完成 4x4 块内 2x2 归约，由 `((x|y) & 3) == 0` 写出 `reg=26`。
   - **Mip4 (`[0x07bc..0x098c]`)**：使用 **`ds_swizzle_b32 SWAP,16` + `v_readlane_b32(..., 32)`** 跨越 Wave64 上下半区归约出每个 Wave（8x8 Mip1 区域）的结果，由 `((x|y) & 7) == 0` 写出 `reg=27`，同时将 4 个 Wave 的 `(depth, rgb)` 写入 LDS（`LDS[waveIdx * 4]` 存深度，`LDS[waveIdx * 12 + 16..24]` 存 RGB）。
   - **Mip5 (`[0x0990..0x0b48]`)**：`s_barrier` 后选出 4 个代表线程（`((x|y) & 0xfe) == 0`）从 LDS 读出 4 个 Wave 的 Mip4 数据，再次利用 **DPP `quad_perm:[1,0,3,2]` + `quad_perm:[2,3,0,1]`** 完成最终 2x2 到 1x1 归约，由 `(x|y) == 0` 写出 `reg=28`。

```hlsl
// alphaResolve:CS_AlphTransmissionPrefilterMip_610a2fad_Wrapped
groupshared float gs_Mip4Depth[4];   // LDS[0x00..0x0f]
groupshared float3 gs_Mip4Color[4];  // LDS[0x10..0x3f] (stride 12B)

static float CalcKarisDepthWeight(float3 col, float z, float refZ, float karisScale)
{
    bool behindOrNoRef = (refZ == 0.0f) || (z < refZ);
    bool nonZeroCol = (col.r != 0.0f) || (col.g != 0.0f) || (col.b != 0.0f);
    float valid = (behindOrNoRef && nonZeroCol) ? 1.0f : 0.0f;
    float luma = 0.2125f * col.r + 0.7154f * col.g + 0.0721f * col.b;
    return valid * rcp(1.0f + luma * karisScale);
}

[numthreads(256, 1, 1)]
void CS_AlphTransmissionPrefilterMip(uint3 gid : SV_GroupID, uint tid : SV_GroupIndex)
{
    // [0x0004..0x0054] 启用 WQM 并读取 Karis 缩放因子
    float karisScale = (PrefilterCBV.bEnableKarisWeight != 0u)
        ? AutoExposureLumaScaleSRV[uint2(0, 0)].r : 0.0f;

    // [0x0054..0x00d4] Morton Z-Order 16x16 解码与 Mip1 边界检查
    uint2 localXY = DeinterleaveMorton16x16(tid);
    uint2 xy = gid.xy * 16 + localXY;
    if (xy.x >= PrefilterCBV.mip1Dim.x || xy.y >= PrefilterCBV.mip1Dim.y) return;

    // [0x00d8..0x01ec] Gather 2x2 Mip0 原始色并直接写出 OutMip0CopyUAV (reg=23)
    float invExp = CurExposureSRV[0].x;
    float preExp = CurExposureSRV[0].y;
    uint2 xy0 = xy * 2;
    float2 uv = (float2(xy0) + 1.0f) * PrefilterCBV.invMip0Dim;
    float4 r4 = SceneColorMip0SRV.GatherRed(PointClamp, uv);
    float4 g4 = SceneColorMip0SRV.GatherGreen(PointClamp, uv);
    float4 b4 = SceneColorMip0SRV.GatherBlue(PointClamp, uv);
    // Gather4 顺序映射: w=(0,0), z=(1,0), x=(0,1), y=(1,1)
    OutMip0CopyUAV[xy0 + uint2(0,0)] = float4(r4.w, g4.w, b4.w, 1.0f);
    OutMip0CopyUAV[xy0 + uint2(1,0)] = float4(r4.z, g4.z, b4.z, 1.0f);
    OutMip0CopyUAV[xy0 + uint2(0,1)] = float4(r4.x, g4.x, b4.x, 1.0f);
    OutMip0CopyUAV[xy0 + uint2(1,1)] = float4(r4.y, g4.y, b4.y, 1.0f);

    // [0x01f4..0x04b4] Mip1: 2x2 深度遮挡掩码 + Karis 归约 -> OutMip1UAV (reg=24)
    float refZ0 = RefractionSurfaceDepthPyramidSRV.SampleLevel(PointClamp, uv, 0);
    float4 d4 = OpaqueSceneDepthSRV.GatherRed(BilinearClamp, uv);
    float3 c[4] = {
        float3(r4.w, g4.w, b4.w) * invExp, float3(r4.z, g4.z, b4.z) * invExp,
        float3(r4.x, g4.x, b4.x) * invExp, float3(r4.y, g4.y, b4.y) * invExp
    };
    float z[4] = { d4.w, d4.z, d4.x, d4.y };
    float3 sumC = 0; float sumW = 0; float maxZ = 0;
    [unroll] for (int i = 0; i < 4; ++i) {
        float w = CalcKarisDepthWeight(c[i], z[i], refZ0, karisScale);
        sumC += w * c[i]; sumW += w; maxZ = max(maxZ, w * z[i]);
    }
    float3 curC = sumC * rcp(max(sumW, 1e-4f));
    float  curZ = maxZ;
    OutMip1UAV[xy] = float4(curC * preExp, 1.0f);

    // [0x04b8..0x0620] Mip2: DPP quad_perm 2x2 归约 -> OutMip2UAV (reg=25)
    float refZ1 = RefractionSurfaceDepthPyramidSRV.SampleLevel(PointClamp, uv, 1.0f);
    float w1 = CalcKarisDepthWeight(curC, curZ, refZ1, karisScale);
    curC = QuadReduceSum3(w1 * curC) * rcp(max(QuadReduceSum1(w1), 1e-4f));
    curZ = QuadReduceMax1(max(0.0f, w1 * curZ));
    if (((localXY.x | localXY.y) & 1u) == 0u)
        OutMip2UAV[xy >> 1] = float4(curC * preExp, 1.0f);

    // [0x0624..0x07b8] Mip3: ds_swizzle(SWAP,4 / SWAP,8) 归约 -> OutMip3UAV (reg=26)
    float refZ2 = RefractionSurfaceDepthPyramidSRV.SampleLevel(PointClamp, uv, 2.0f);
    float w2 = CalcKarisDepthWeight(curC, curZ, refZ2, karisScale);
    curC = Swizzle4x8ReduceSum3(w2 * curC) * rcp(max(Swizzle4x8ReduceSum1(w2), 1e-4f));
    curZ = Swizzle4x8ReduceMax1(max(0.0f, w2 * curZ));
    if (((localXY.x | localXY.y) & 3u) == 0u)
        OutMip3UAV[xy >> 2] = float4(curC * preExp, 1.0f);

    // [0x07bc..0x098c] Mip4: ds_swizzle(SWAP,16) + readlane(32) -> OutMip4UAV (reg=27) & LDS
    float refZ3 = RefractionSurfaceDepthPyramidSRV.SampleLevel(PointClamp, uv, 3.0f);
    float w3 = CalcKarisDepthWeight(curC, curZ, refZ3, karisScale);
    float3 s16C = Swizzle16Sum3(w3 * curC);
    float  s16W = Swizzle16Sum1(w3);
    float  s16Z = Swizzle16Max1(max(0.0f, w3 * curZ));
    // 读取 lane 32 跨半 Wave 合并
    float3 waveC = (s16C + WaveReadLaneAt(s16C, 32)) * rcp(max(s16W + WaveReadLaneAt(s16W, 32), 1e-4f));
    float  waveZ = max(s16Z, WaveReadLaneAt(s16Z, 32));
    if (((localXY.x | localXY.y) & 7u) == 0u)
    {
        uint waveIdx = ((localXY.y >> 3) << 1) | (localXY.x >> 3);
        gs_Mip4Depth[waveIdx] = waveZ;
        gs_Mip4Color[waveIdx] = waveC;
        OutMip4UAV[xy >> 3] = float4(waveC * preExp, 1.0f);
    }

    // [0x0990..0x0b48] Mip5: Barrier + 4 线程读 LDS + DPP quad_perm -> OutMip5UAV (reg=28)
    GroupMemoryBarrierWithGroupSync();
    if (((localXY.x | localXY.y) & 0xFEu) == 0u)
    {
        uint idx = (localXY.y << 1) | localXY.x;
        float  z4 = gs_Mip4Depth[idx];
        float3 c4 = gs_Mip4Color[idx];
        float refZ4 = RefractionSurfaceDepthPyramidSRV.SampleLevel(PointClamp, uv, 4.0f);
        float w4 = CalcKarisDepthWeight(c4, z4, refZ4, karisScale);
        float3 finalC = QuadReduceSum3(w4 * c4) * rcp(max(QuadReduceSum1(w4), 1e-4f));
        if ((localXY.x | localXY.y) == 0u)
            OutMip5UAV[xy >> 4] = float4(finalC * preExp, 1.0f);
    }
}
```

---

## 模块二：`TAA_Utilities` — 表面深度前向重建、解遮挡检测与 DOFAware 防散景失真时域解析

### 2.1 `TAA_Utilities:CS_ReconstructSurfaces_94a9c826_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x02ac`（128 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `0B` | 常量池 **32B（8 dwords）**
- **资源表映射 (`slot=1`, `s5->s20`)**：
  - `+0x00` (`reg=133`): **SourceDepthSRV** (`Texture2D<uint>`, `asuint(depth)`)
  - `+0x20` (`reg=132`): **MotionVectorSRV** (`Texture2D<float2>`, 单位为像素偏移)
  - `+0x40` (`reg=15`): **ReconstructedDepthUAV** (`RWTexture2D<uint>`, 支持 `image_atomic_umax`)
  - `+0x60` (`reg=22`): **CBV**：`+0x00..0x0c = float4(width, height, invW, invH)`, `+0x10 = uint bDirectCopy`

#### 32B 常量池完整解码

| 偏移 | 原始 Hex (4 dwords) | 类型与解码值 | 语义 |
|---|---|---|---|
| `+0x00` | `0x00000000 0x00000001 0x00000000 0x00000001` | `int4(0, 1, 0, 1)` | 2x2 双线性目标邻域 X 偏移数组 `dx[4]` |
| `+0x10` | `0x00000000 0x00000000 0x00000001 0x00000001` | `int4(0, 0, 1, 1)` | 2x2 双线性目标邻域 Y 偏移数组 `dy[4]` |

（编译器已在 `[0x0180..0x02a4]` 将 4 次原子散射完全展开并直接常量折叠为 `+0/+1` 指令，常量池保留原 HLSL 偏移表。）

```hlsl
// TAA_Utilities:CS_ReconstructSurfaces_94a9c826_Wrapped
[numthreads(8, 8, 1)]
void CS_ReconstructSurfaces(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0078] 加载像素运动矢量并过滤极微小抖动 (<= 0.01 px)
    uint2 xy = gid.xy * 8 + tid.xy;
    float2 mv = MotionVectorSRV[xy].xy;
    if (abs(mv.x) <= 0.01f && abs(mv.y) <= 0.01f) mv = float2(0.0f, 0.0f);

    // [0x007c..0x00cc] 过滤无效哨兵值 (-10000, -10000)、零速度与超高速 (> 0.2 UV/frame)
    float2 res    = CBV.res;    // s16, s17
    float2 invRes = CBV.invRes; // s18, s19
    float speedUV = length(mv * invRes);
    bool isInvalidSentinel = (mv.x == -10000.0f && mv.y == -10000.0f);
    if (isInvalidSentinel || speedUV == 0.0f || speedUV > 0.2f) return;

    // [0x00d0..0x011c] 读取原始深度；若直通标志置位则直接写入当前像素
    uint rawDepthBits = SourceDepthSRV[xy];
    if (CBV.bDirectCopy != 0u)
    {
        ReconstructedDepthUAV[xy] = rawDepthBits;
        return;
    }

    // [0x0120..0x02a4] 前向重投影 2x2 双线性散射：权重 > 0.1 时执行 Reverse-Z umax 原子写
    float2 prevUV = (float2(xy) + 0.5f + mv) * invRes;
    float2 fPos   = prevUV * res - 0.5f;
    int2   base   = int2(floor(fPos));
    float2 f      = frac(fPos);
    float  w[4]   = { (1-f.x)*(1-f.y), f.x*(1-f.y), (1-f.x)*f.y, f.x*f.y };
    int2   off[4] = { int2(0,0), int2(1,0), int2(0,1), int2(1,1) };

    [unroll]
    for (int i = 0; i < 4; ++i)
    {
        int2 p = base + off[i];
        if (p.x >= 0 && p.y >= 0 && float(p.x) < res.x && float(p.y) < res.y && w[i] > 0.1f)
        {
            InterlockedMax(ReconstructedDepthUAV[p], rawDepthBits);
        }
    }
}
```

---

### 2.2 `TAA_Utilities:CS_Disocclusion_6789256b_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0a24`（485 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `800B`（两块 10x10x4B 数组） | 常量池 **104B（26 dwords）**
- **资源表映射 (`slot=1`, `s5->s60`)**：
  - `+0x00` (`reg=16`, stride=288): **CameraProjSRV**，`+0x08..0x0c = float2(projA, projB)`（线性深度 `projA / ((projB + 1.0) - rawDepth)`）
  - `+0x20` (`reg=133`): **CurDepthSRV** (`dmask:0x1`)
  - `+0x40` (`reg=134`): **StencilMaterialSRV** (`dmask:0x2`, G 通道为表面类别编码)
  - `+0x60` (`reg=138`): **PrevSurfaceClassMaskSRV** (`dmask:0x1`)
  - `+0x80` (`reg=132`): **MotionVectorSRV** (`dmask:0x3`)
  - `+0xa0` (`reg=139`): **ReconstructedPrevDepthSRV** (`dmask:0x1`)
  - `+0xc0` (`reg=15`): **OutCurClassMaskUAV**（写入 3x3 位或膨胀后的 4-bit 表面类别掩码）
  - `+0xe0` (`reg=14`): **OutDisocclusionUAV**（写入 `[0, 1]` 解遮挡权重）
  - `+0x100` (`reg=22`): **CBV**：`+0x00..0x0c = float4(width, height, invW, invH)`, `+0x14 (20) = float linearDepthThreshMeters`

#### 104B 常量池完整解码

| 偏移 | 原始 Hex | 解码内容 | 语义 |
|---|---|---|---|
| `+0x00..+0x0c` | `0, 1, 0, 1` | `int4(0, 1, 0, 1)` | 2x2 双线性邻域 X 偏移 |
| `+0x10..+0x1c` | `0, 0, 1, 1` | `int4(0, 0, 1, 1)` | 2x2 双线性邻域 Y 偏移 |
| `+0x20..+0x64` | `-1,-1, -1,0, -1,1, 0,-1, 0,0, 0,1, 1,-1, 1,0, 1,1` | `int2[9]`（18 dwords） | 3x3 邻域偏移表（已在 `[0x013c..0x05ac]` 完全展开为 LDS 读取） |

#### 核心算法拆解

1. **双 10x10 LDS 瓦片预加载 (`[0x0094..0x0138]`, `[0x05fc..0x06b8]`)**：64 个线程循环 2 轮加载共 100 (`0x64`) 个像素（利用魔数 `0x66666667` 实现整数 `/ 10`）：
   - `LDS[0..399]`：按列主序 `col * 10 + row` 缓存当前深度，随后每线程在 3x3 邻域找 **Reverse-Z 最大深度（最靠近相机）** 的像素 `closestXY` 与深度 `closestDepth (v19)`。
   - `LDS[400..799]`：从 `StencilMaterialSRV.g` 提取 4-bit 表面类别码：`bit0 = ((s & 3) == 1)`, `bit2 = ((s & 7) == 2)`, `bit3 = (bit0 == 0 && bit2 == 0) ? 8 : 0`；再在 3x3 内对 9 个邻居执行按位或 (`v_or3_b32` 链) 膨胀为 `curClassMask`。
2. **2x2 表面类别兼容性 + 单侧饱和线性深度差 (`[0x06bc..0x0a20]`)**：
   - 使用 `closestXY` 处膨胀后的运动矢量（经 `|mv| <= 0.01` 死区过滤）计算重投影 `prevUV` 及其 2x2 双线性四邻点。
   - 对每个邻点先测 `(prevClassMask & curClassMask) == 0`：类别不匹配直接判定 **完全解遮挡 (`1.0`)**；若匹配，则比较线性深度差 `saturate(linearZ(closestDepth) - linearZ(prevDepth)) > CB[20]`（**单侧饱和**：仅当当前像素比历史显著更远——即背景从前景遮挡后露出——才判定解遮挡）。
   - 用 4 个双线性权重加权平均输出 `DisocclusionFactor`。

```hlsl
// TAA_Utilities:CS_Disocclusion_6789256b_Wrapped
groupshared float gs_Depth10x10[10][10]; // LDS[0..399] (列主序 x*10 + y)
groupshared uint  gs_Class10x10[100];    // LDS[400..799] (行主序 y*10 + x)

static uint DecodeSurfaceClass(uint s)
{
    uint c = ((s & 3u) == 1u ? 1u : 0u) | ((s & 7u) == 2u ? 4u : 0u);
    return (c == 0u) ? 8u : c;
}

static float LinearizeZ(float rawZ, float2 projAB)
{
    return projAB.x * rcp((projAB.y + 1.0f) - rawZ);
}

[numthreads(8, 8, 1)]
void CS_Disocclusion(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0138] 加载 10x10 深度块至 LDS[0..399]
    int2 groupBase = int2(gid.xy * 8) - 1;
    uint2 xy = gid.xy * 8 + tid.xy;
    uint flatIdx = tid.y * 8 + tid.x;
    for (uint idx = flatIdx; idx < 100u; idx += 64u)
    {
        uint ry = idx / 10u; uint rx = idx - ry * 10u;
        gs_Depth10x10[rx][ry] = CurDepthSRV[groupBase + int2(rx, ry)].r;
    }

    // [0x013c..0x05ac] 3x3 邻域搜寻最大 Reverse-Z 深度及坐标 (closestXY, closestDepth)
    float closestDepth = -FLT_MAX; // 0xff7fffff
    int2  closestXY = int2(0, 0);
    [unroll] for (int dx = -1; dx <= 1; ++dx)
    [unroll] for (int dy = -1; dy <= 1; ++dy)
    {
        int2 p = int2(xy) + int2(dx, dy);
        if (p.x >= 0 && p.y >= 0 && float(p.x) < CBV.res.x && float(p.y) < CBV.res.y)
        {
            float d = gs_Depth10x10[tid.x + dx + 1][tid.y + dy + 1];
            if (d > closestDepth) { closestDepth = d; closestXY = p; }
        }
    }

    // [0x05b8..0x05f8] 读取最前景像素运动矢量并计算重投影 prevUV
    float2 mv = MotionVectorSRV[closestXY].xy;
    if (abs(mv.x) <= 0.01f && abs(mv.y) <= 0.01f) mv = 0.0f;
    float2 prevUV = (float2(xy) + 0.5f) * CBV.invRes + mv * CBV.invRes;

    // [0x05fc..0x06b8] 加载 10x10 Stencil 并解码 4-bit 类别码至 LDS[400..799]
    for (uint idx = flatIdx; idx < 100u; idx += 64u)
    {
        uint ry = idx / 10u; uint rx = idx - ry * 10u;
        uint st = StencilMaterialSRV[groupBase + int2(rx, ry)].g;
        gs_Class10x10[idx] = DecodeSurfaceClass(st);
    }

    // [0x06bc..0x0778] 3x3 类别位掩码按位或膨胀
    uint curClassMask = 0u;
    [unroll] for (int dy = 0; dy <= 2; ++dy)
    [unroll] for (int dx = 0; dx <= 2; ++dx)
        curClassMask |= gs_Class10x10[(tid.y + dy) * 10 + (tid.x + dx)];

    // [0x0778..0x0a20] 2x2 双线性邻域类别兼容性 + 单侧线性深度差解遮挡测试
    float2 fPos = prevUV * CBV.res - 0.5f;
    int2   base = int2(floor(fPos));
    float2 f    = frac(fPos);
    float  w[4] = { (1-f.x)*(1-f.y), f.x*(1-f.y), (1-f.x)*f.y, f.x*f.y };
    int2   off[4] = { int2(0,0), int2(1,0), int2(0,1), int2(1,1) };

    float2 projAB = CameraProjSRV.LoadFloat2(8);
    float  curLinZ = LinearizeZ(closestDepth, projAB);
    float  disoccSum = 0.0f, weightSum = 0.0f;

    [unroll] for (int i = 0; i < 4; ++i)
    {
        int2 p = base + off[i];
        uint prevMask = PrevSurfaceClassMaskSRV[p].r;
        bool isDisocc = true; // 类别无交集默认判为解遮挡
        if ((prevMask & curClassMask) != 0u)
        {
            float prevRawZ = ReconstructedPrevDepthSRV[p].r;
            float deltaZ = saturate(curLinZ - LinearizeZ(prevRawZ, projAB));
            isDisocc = (deltaZ > CBV.linearDepthThreshMeters);
        }
        disoccSum += (isDisocc ? 1.0f : 0.0f) * w[i];
        weightSum += w[i];
    }

    OutCurClassMaskUAV[xy] = curClassMask;
    OutDisocclusionUAV[xy] = disoccSum * rcp(weightSum);
}
```

---

### 2.3 `TAA_Utilities:CS_SceneColorTemporalResolveDOFAware_ecd3fb1f_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0ed4`（726 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `1,600B`（`10x10` `float4`） | 常量池 `0B`
- **资源表映射**：
  - `slot=0 (s4) + 0x80` (`reg=91`): **CurExposureSRV** (`+0x00 = curInvExp`, `+0x04 = curPreExp`)
  - `slot=0 + 0xe0` (`reg=92`): **PrevExposureSRV** (`+0x00 = prevInvExp`)
  - `slot=0 + 0x240` (`reg=65`): **AutoExposureLumaScaleSRV** (`v4 = tex[0,0].r`, Reinhard/Karis 压缩系数)
  - `slot=1 (s5->s56) + 0x00` (`reg=129`, stride=48): **DOFCameraLensSRV** (`+0x04 = focalLen_mm`, `+0x08 = apertureScale`, `+0x0c = focusDist_mm`)
  - `slot=1 + 0x20` (`reg=16`, stride=288): **CameraProjSRV** (`+0x4c = float2 mvScale`)
  - `slot=1 + 0x40` (`reg=133`): **CurDepthSRV** (`Point Clamp`)
  - `slot=1 + 0x60` (`reg=131`): **HistoryColorSRV** (`Bilinear Clamp 0x14500000`, 5-Tap Catmull-Rom)
  - `slot=1 + 0x80` (`reg=132`): **MotionVectorSRV** (`Bilinear Clamp`)
  - `slot=1 + 0xa0` (`reg=135`): **DisocclusionMaskSRV** (`image_gather4_lz`, 取 2x2 最大值)
  - `slot=1 + 0xc0` (`reg=130`): **CurSceneColorSRV** (`Bilinear Clamp`)
  - `slot=1 + 0xe0` (`reg=10`): **OutFloat4UAV**（`CB22[24] == 0` 时写出）
  - `slot=1 + 0x120` (`reg=11`): **OutRGB9E5UAV**（`CB22[24] != 0` 时写出软件编码 `R9G9B9E5` uint32）
  - `slot=1 + 0x180` (`reg=18`): **DOFParamsCBV**（与 `DepthOfField` 模块完全共享布局：`+0x08 = projAB`, `+0x50 = artNearFar[4]`, `+0x90 = artMaxCoC[2]`, `+0xa8 = apertureCoeff`, `+0xb4 = cocToPx`, `+0xdc = sensorScale`, `+0xe8 = bArtisticOnly`）
  - `slot=1 + 0x1a0` (`reg=22`): **TAAParamsCBV**（`+0x00 = float4(W, H, invW, invH)`, `+0x10 = bDisableHistory`, `+0x18 = bOutputRGB9E5`）

#### 核心算法拆解：DOFAware 双路隔离统计矩 + 5-Tap Catmull-Rom + 速度/遮挡双自适应混合 + 软件 RGB9E5 打包

1. **10x10 LDS 预加载与内联物理/艺术混合 CoC 计算 (`[0x0070..0x03f8]`)**：
   - 线程组把 10x10 区域的 `(linearRGB, isOutOfFocus)` 装入 LDS。
   - **CoC 计算**：当 `focalLen < focusDist` 时，先算物理薄透镜 CoC（`z_mm = 1000 * linearZ`，`coc = 0.5 * sensorScale * cocToPx * clamp((aperture * apertureCoeff) * ((z_mm - focusDist) / z_mm) * (focalLen / (focusDist - focalLen)), -1, 1)`），再融合近景（`min`）与远景（`max`）艺术 Smoothstep CoC，最终钳位至 **`[-23.0, +23.0]` px**。
   - 判定散焦标志：`isOutOfFocus = (abs(CoC) >= 0.5) ? 1.0 : 0.0`（`03ac: v_cmp_lt_f32 |v15|, 0.5` 取反），写入 `LDS.w`。
2. **DOFAware 防散景失真双路统计核心 (`[0x03fc..0x0a08]`)**：
   - 在 3x3 邻域中对所有像素施加 Karis 权重压缩 `w_i = 1 / (1 + luma(c_i) * autoExpScale)`，压缩颜色 `c_tilde = w_i * c_i`。
   - 同时维护两套完整的 `(R, G, B, w)` 一阶矩与二阶矩：
     - **全像素组**：9 个像素无条件累加。
     - **纯散焦组**：仅乘以 `isOutOfFocus` 累加（计数为 `dofCount = sum(isOutOfFocus)`）。
   - **关键切换 (`0924: v_cmp_lt_f32 vcc, 0, v23`)**：只要 3x3 邻域内存在至少一个散焦像素（`sum(isOutOfFocus * w_i) > 0`），就立即抛弃焦内锐利像素的贡献，**完全切换为仅由散焦像素生成的均值、标准差裁剪盒与中心像素回退值**！这彻底杜绝了焦内前景高频纹理撑大焦外背景的 TAA 裁剪盒，防止下游景深散景产生闪烁和硬边鬼影。
3. **5-Tap Catmull-Rom Bicubic 历史重采样 (`[0x09d0..0x0c88]`)**：
   - 采用跳过 4 个对角采样点的 5-Tap Catmull-Rom 滤波（上、左、中、右、下 5 次双线性采样并除以 5 项权重之和），再乘 `prevInvExp` 并做一致的 Karis 压缩。
4. **速度自适应盒宽与 Disocclusion 联动混合系数 (`[0x0bc0..0x0da8]`)**：
   - `mvLen = saturate(0.1 * length(mv_px))`（速度达到 10 像素时饱和）。
   - **动态方差裁剪盒宽**：`gamma = 1.5 - 0.75 * mvLen`（静止 `1.5 sigma`，高速运动收缩至 `0.75 sigma`）。
   - **Disocclusion 2x2 最大值**：`disocc = max4(DisocclusionMaskSRV.GatherRed(uv))`。
   - **精确混合权重公式 (`[0x0d6c..0x0d94]`)**：
     `alpha = (0.95 - 0.05 * mvLen) + disocc * (-0.70 + 0.05 * mvLen)`
     - 无解遮挡 (`disocc = 0`)：静止取 `0.95` 历史权重，高速降至 `0.90`；
     - 完全解遮挡 (`disocc = 1`)：速度项正负精确抵消，恒定骤降至 **`0.25`**（75% 采纳当前帧快速收敛）。
5. **纯位操作 IEEE-754 到 R9G9B9E5_SHAREDEXP 软件编码 (`[0x0e20..0x0eb0]`)**：
   - 当 `CB22[24] != 0` 时，将反 Karis 还原并乘当前曝光后的 HDR 线性色钳位到 `[0, 65408]`，计算 `mx = max(2^-16, max(r, g, b))`，经 `scaleBits = (asuint(mx) + 0x07804000) & 0x7f800000` 一步得出带四舍五入的对齐加数 `scaleF = asfloat(scaleBits)`，直接将 `r/g/b` 与 `scaleF` 浮点相加使 9-bit 尾数精确对齐到低 9 位，打包输出 `(E5 << 27) | (B9 << 18) | (G9 << 9) | R9`。

```hlsl
// TAA_Utilities:CS_SceneColorTemporalResolveDOFAware_ecd3fb1f_Wrapped
groupshared float4 gs_Tile10x10[10][10]; // LDS[0..1599]: (linearRGB, isOutOfFocus)

static float EvalHybridCoC(float rawZ) // [0x0238..0x03a4]
{
    float focalLen  = DOFCameraLensSRV.LoadFloat(4);
    float focusDist = DOFCameraLensSRV.LoadFloat(12);
    if (focalLen >= focusDist) return 0.0f;

    float linZ = DOFParamsCBV.projA * rcp(DOFParamsCBV.projB + (1.0f - rawZ));
    float coc = 0.0f;
    if (DOFParamsCBV.bArtisticOnly == 0u)
    {
        float aperture = DOFCameraLensSRV.LoadFloat(8);
        float z_mm = 1000.0f * linZ;
        float phys = (aperture * DOFParamsCBV.apertureCoeff)
                   * ((z_mm - focusDist) * rcp(z_mm))
                   * (focalLen * rcp(focusDist - focalLen));
        coc = 0.5f * DOFParamsCBV.sensorScale * DOFParamsCBV.cocToPx * clamp(phys, -1.0f, 1.0f);
    }

    if (DOFParamsCBV.bArtisticOnly != 0u || DOFParamsCBV.artNearMaxCoC > 0.0f || DOFParamsCBV.artFarMaxCoC > 0.0f)
    {
        float art = 0.0f;
        if (linZ < DOFParamsCBV.artNearEnd)
        {
            float t = saturate((linZ - DOFParamsCBV.artNearStart) / (DOFParamsCBV.artNearEnd - DOFParamsCBV.artNearStart));
            art = DOFParamsCBV.artNearMaxCoC * (t * t * (3.0f - 2.0f * t) - 1.0f);
            coc = (DOFParamsCBV.bArtisticOnly != 0u) ? art : min(coc, art);
        }
        else if (linZ > DOFParamsCBV.artFarStart)
        {
            float t = saturate((linZ - DOFParamsCBV.artFarStart) / (DOFParamsCBV.artFarEnd - DOFParamsCBV.artFarStart));
            art = DOFParamsCBV.artFarMaxCoC * (t * t * (3.0f - 2.0f * t));
            coc = (DOFParamsCBV.bArtisticOnly != 0u) ? art : max(coc, art);
        }
    }
    return clamp(coc, -23.0f, 23.0f);
}

static uint EncodeRGB9E5(float3 rgb) // [0x0e20..0x0ea0]
{
    float3 c = clamp(rgb, 0.0f, 65408.0f); // 0x477f8000
    float mx = max(1.5258789e-5f, max(c.r, max(c.g, c.b))); // 0x37800000 = 2^-16
    uint  sharedExpBits = (asuint(mx) + 0x07804000u) & 0x7f800000u;
    float scaleF = asfloat(sharedExpBits);
    uint  expField = (sharedExpBits << 4) + 0x10000000u;
    uint  r9 = asuint(c.r + scaleF) & 0x1ffu;
    uint  g9 = asuint(c.g + scaleF);
    uint  b9 = asuint(c.b + scaleF);
    return expField | (b9 << 18) | (g9 << 9) | r9;
}

[numthreads(8, 8, 1)]
void CS_SceneColorTemporalResolveDOFAware(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x03f8] 预加载 10x10 (linearColor, isOutOfFocus) 到 LDS
    float autoExpScale = AutoExposureLumaScaleSRV[uint2(0, 0)].r;
    float curInvExp    = CurExposureSRV[0].x;
    uint2 xy = gid.xy * 8 + tid.xy;
    int2  groupOrigin = int2(gid.xy * 8) - 1;
    uint  flatIdx = tid.y * 8 + tid.x;

    for (uint idx = flatIdx; idx < 100u; idx += 64u)
    {
        uint ry = idx / 10u; uint rx = idx - ry * 10u;
        int2 p = clamp(groupOrigin + int2(rx, ry), int2(0, 0), int2(TAAParamsCBV.res) - 1);
        float2 sampleUV = (float2(p) + 0.5f) * TAAParamsCBV.invRes;
        float3 col = CurSceneColorSRV.SampleLevel(BilinearClamp, sampleUV, 0).rgb * curInvExp;
        float  coc = EvalHybridCoC(CurDepthSRV.SampleLevel(PointClamp, sampleUV, 0).r);
        float  isOOF = (abs(coc) < 0.5f) ? 0.0f : 1.0f;
        gs_Tile10x10[rx][ry] = float4(col, isOOF);
    }

    // [0x03fc..0x094c] 3x3 邻域双路统计：全像素组 vs 仅散焦像素组 (isOOF == 1)
    float4 centerRaw = gs_Tile10x10[tid.x + 1][tid.y + 1];
    float  centerW   = rcp(1.0f + dot(centerRaw.rgb, float3(0.2125f, 0.7154f, 0.0721f)) * autoExpScale);
    float4 centerAll = float4(centerRaw.rgb * centerW, centerW);
    float4 centerOOF = centerAll * centerRaw.w;

    float4 m1All = centerAll, m2All = centerAll * centerAll;
    float4 m1OOF = centerOOF, m2OOF = centerOOF * centerOOF;
    float  countOOF = centerRaw.w;
    [unroll] for (int dx = -1; dx <= 1; ++dx)
    [unroll] for (int dy = -1; dy <= 1; ++dy)
    {
        if (dx == 0 && dy == 0) continue;
        float4 sRaw = gs_Tile10x10[tid.x + 1 + dx][tid.y + 1 + dy];
        float  sW   = rcp(1.0f + dot(sRaw.rgb, float3(0.2125f, 0.7154f, 0.0721f)) * autoExpScale);
        float4 sAll = float4(sRaw.rgb * sW, sW);
        float4 sOOF = sAll * sRaw.w;
        m1All += sAll; m2All += sAll * sAll;
        m1OOF += sOOF; m2OOF += sOOF * sOOF;
        countOOF += sRaw.w;
    }

    // DOFAware 切换：若 3x3 含任何散焦像素，则全面切换至纯散焦统计矩！
    bool   useOOF  = (m1OOF.w > 0.0f);
    float4 m1      = useOOF ? m1OOF : m1All;
    float4 m2      = useOOF ? m2OOF : m2All;
    float  nCount  = useOOF ? countOOF : 9.0f;
    float4 curBase = useOOF ? centerOOF : centerAll;

    // [0x091c..0x09c8] 重投影 UV 检查；越界或禁用历史时输出 3x3 空间均值
    float2 uv = (float2(xy) + 0.5f) * TAAParamsCBV.invRes;
    float2 mv = MotionVectorSRV.SampleLevel(BilinearClamp, uv, 0).xy;
    float2 prevUV = uv + mv * CameraProjSRV.LoadFloat2(76);
    float4 resolved = m1 * rcp(nCount);

    if (all(prevUV > 0.0f) && all(prevUV < 1.0f) && TAAParamsCBV.bDisableHistory == 0u)
    {
        // [0x09cc..0x0c88] 5-Tap Catmull-Rom 采样历史色并做跨帧曝光归一化 + Karis 压缩
        float3 histRGB = SampleHistoryCatmullRom5Tap(HistoryColorSRV, prevUV, TAAParamsCBV.res) * PrevExposureSRV[0].x;
        float  histW   = rcp(1.0f + dot(histRGB, float3(0.2125f, 0.7154f, 0.0721f)) * autoExpScale);
        float4 hist    = float4(histRGB * histW, histW);

        // [0x0bc0..0x0da8] 速度自适应盒宽 + Disocclusion 2x2 max 混合
        float  mvLen  = saturate(0.1f * length(mv));
        float  gamma  = 1.5f - 0.75f * mvLen;
        float  disocc = max4(DisocclusionMaskSRV.GatherRed(PointClamp, uv));

        float  invN   = rcp(nCount);
        float4 mean   = m1 * invN;
        float4 sigma  = sqrt(abs(m2 * invN - mean * mean));
        float4 clampedHist = clamp(hist, mean - gamma * sigma, mean + gamma * sigma);

        float alpha = (0.95f - 0.05f * mvLen) + disocc * (-0.70f + 0.05f * mvLen);
        resolved = lerp(curBase, clampedHist, alpha);
    }

    // [0x0de8..0x0ed4] 逆 Karis 还原 + 当前曝光缩放 -> Float4 或 R9G9B9E5 写出
    float3 outRGB = (resolved.rgb * rcp(resolved.w)) * CurExposureSRV[0].y;
    if (TAAParamsCBV.bOutputRGB9E5 != 0u)
        OutRGB9E5UAV[xy] = EncodeRGB9E5(outRGB);
    else
        OutFloat4UAV[xy] = float4(outRGB, 0.0f);
}
```

---

## 模块三：`DepthOfField` — 电影级景深瓦片分类与三路径自适应 Bokeh 主模糊

### 3.1 `DepthOfField:CS_DOF2TileClassificationDownsample8x8_3a39267b_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x06c4`（317 insns） | 线程组 `[numthreads(8, 8, 1)]`（覆盖 `16x16` 全分辨率深度像素） | LDS `0B` | 常量池 `0B`
- **资源表映射 (`slot=1`, `s5->s4`)**：
  - `+0x00` (`reg=84`, stride=48): **DOFCameraLensSRV**（与 TAA DOFAware 同一 48B 镜头结构体）
  - `+0x20` (`reg=89`): **AuxNearCoCSRV**（`image_gather4_lz`, 附加前景/半透明 CoC）
  - `+0x40` (`reg=78`): **ExtraCoCMapSRV**（`image_sample_lz`, 4 通道附加 CoC）
  - `+0x60` (`reg=75`): **SceneDepthSRV**（`image_gather4_lz`, 2x2 原始深度）
  - `+0x80` (`reg=6`): **OutTileClassUAV** (`RWTexture2D<float4>`, 每 8x8 线程组写 1 像素)
  - `+0xa0` (`reg=8`): **DOFParamsCBV**（同 TAA DOFAware `reg=18`）
  - `+0xc0` (`reg=9`): **ViewportCBV**（`+0x10 = float2 invHalfRes`）

#### 核心算法拆解：极值双深度 CoC 边界估计 + 零 LDS 纯 Wave64 Swizzle 归约

- 每线程 `gather4` 2x2 场景深度并转为线性深度，仅取 4 点中的 **最小线性深度（最近）** 与 **最大线性深度（最远）** 分别运行完整的物理 + 艺术混合 CoC 计算（钳位 `[-23, +23]`），因 CoC 关于深度在焦平面两侧分别单调，取 `min(|cocMinZ|, |cocMaxZ|)` 与 `max(|cocMinZ|, |cocMaxZ|)` 即可快速界定 2x2 块的 CoC 上下界，同时从 `reg=78` 与 `reg=89` 汇总 `maxExtraCoC`。
- 利用单个 Wave64 精确覆盖整个 8x8 瓦片的特性，以 5 次 `ds_swizzle_b32`（`SWAP,1 -> 2 -> 8 -> 16 -> 4`）完成两个半 Wave 内归约，再经 `v_readlane_b32(..., 32)` 合并两个半 Wave，**全程 0 字节 LDS、0 次 `s_barrier`**，仅由 `(0, 0)` 线程输出 `float4(tileMaxAbsCoC, tileMaxExtraCoC, tileMinAbsCoC, 0.0)`。

```hlsl
// DepthOfField:CS_DOF2TileClassificationDownsample8x8_3a39267b_Wrapped
[numthreads(8, 8, 1)]
void CS_DOF2TileClassificationDownsample8x8(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0118] Gather 2x2 深度并线性化，求 minZ 与 maxZ
    float2 uv = float2(gid.xy * 8 + tid.xy) * ViewportCBV.invHalfRes;
    float4 rawD = SceneDepthSRV.GatherRed(PointClamp, uv);
    float4 linZ = DOFParamsCBV.projA * rcp(DOFParamsCBV.projB + (1.0f - rawD));
    float  maxZ = max(max(linZ.x, linZ.y), max(linZ.z, linZ.w));
    float  minZ = min(min(linZ.x, linZ.y), min(linZ.z, linZ.w));

    // [0x0118..0x0514] 分别对 minZ 和 maxZ 计算物理/艺术混合 CoC ([-23, +23])
    float cocNear = EvalHybridCoCFromLinearZ(minZ);
    float cocFar  = EvalHybridCoCFromLinearZ(maxZ);
    float localMinAbs = min(abs(cocNear), abs(cocFar));
    float localMaxAbs = max(abs(cocNear), abs(cocFar));

    // [0x0514..0x05c4] 采样附加 4 通道与 Gather4 辅助 CoC 求最大值
    float4 extra4 = ExtraCoCMapSRV.SampleLevel(BilinearClamp, uv, 0);
    float4 aux4   = AuxNearCoCSRV.GatherRed(PointClamp, uv);
    float  localExtraMax = max(max(max(extra4.x, extra4.y), max(extra4.z, extra4.w)),
                               max(max(aux4.x, aux4.y), max(aux4.z, aux4.w)));

    // [0x0564..0x06c4] 零 LDS 纯 Wave64 ds_swizzle (1,2,8,16,4) + readlane(32) 归约
    float tileMinAbs = Wave64SwizzleMin(localMinAbs);
    float tileMaxAbs = Wave64SwizzleMax(localMaxAbs);
    float tileExtra  = Wave64SwizzleMax(localExtraMax);

    if (tid.x == 0u && tid.y == 0u)
    {
        OutTileClassUAV[gid.xy] = float4(tileMaxAbs, tileExtra, tileMinAbs, 0.0f);
    }
}
```

---

### 3.2 `DepthOfField:CS_MainBlur_446b3af2_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x1e0c`（1,572 insns） | 线程组 `[numthreads(8, 8, 1)]`（由间接瓦片列表驱动） | LDS `0B` | 常量池 **436B（109 dwords）**
- **资源表映射**：
  - `slot=0 (s4) + 0xc0` (`reg=13`, stride=2048): **FrameCounterSRV**，`+0x5f0` 为 `uint frameIdx`（取低 3 位选 8 张蓝噪声切片）
  - `slot=0 + 0x100` (`reg=37`, stride=4): **BlueNoise3DLUT**（`8 x 128 x 128`，每元素低 2 字节为 `uint8x2` 2D 蓝噪声）
  - `slot=1 (s5->s44) + 0x40` (`reg=80`): **InputHalfResColorCoCSRV** (`Texture2D<float4>`, `.rgb` 颜色, `.a` 有符号 CoC：负=前景, 正=背景)
  - `slot=1 + 0x60` (`reg=82`): **DilatedTileMaxCoCSRV**（以 `floor(uv * res / 24.0)` 查询 24x24 像素瓦片最大 CoC `tileMaxCoC`）
  - `slot=1 + 0x80` (`reg=11`): **IndirectTileListUAV**（按 `groupID.x` 索引，低 16 位为 `tileOriginX`，高 16 位为 `tileOriginY`）
  - `slot=1 + 0xa0` (`reg=7`): **OutBlurredColorUAV** (`RWTexture2D<float4>`, `.rgb` 模糊色, `.a = 1.0`)
  - `slot=1 + 0xc0` (`reg=8`): **OutBlendFactorUAV** (`RWTexture2D<float4>`, 编码有效 CoC 权重 `1.0 + sign * saturate(absCoC)`)
  - `slot=1 + 0xe0` (`reg=8`): **DOFBlurCBV**：`+0xb8..0xc4 = int4(maxTileX, maxTileY, resW, resH)`, `+0xc8 = float cocCheckScale`, `+0xcc = float sampleRadiusScale`, `+0xe0 = float anamorphicRatioX`, `+0xf0 = float bAdaptiveGridMode`, `+0xf4 = float bRelativeTwoLayerMode`, `+0xf8 = float jitterScale`
  - `slot=1 + 0x100` (`reg=9`): **HalfResViewportCBV**：`+0x00..0x0c = float4(invW, invH, W, H)`, `+0x18..0x1c = float2(invW, invH)`

#### 436B 嵌入式常量池完全解码（PC 基址 `0x1e14`）

由 `0d30`（`+0x10f0 -> 0x1e24`, 偏移 `+0x10`）、`0d88`（`+0x1088 -> 0x1e14`, 偏移 `+0x00`）、`0f30 / 13b0 / 182c`（指向 `0x1e40`, 偏移 `+0x2c`）精确验证，436B 常量池由三张表无缝拼接而成：

1. **Table 0（`+0x00..+0x0c`, 4x `float`）— 各环档位归一化半径放大系数 `ringScaleLUT[4]`**：
   - `[0] = 1.0f`（0 环/仅中心）、`[1] = 3.0f`（1 环，把 `r=1/3` 放大到 `1.0`）、`[2] = 1.5f`（2 环，把 `r=2/3` 放大到 `1.0`）、`[3] = 1.0f`（3 环，`r=1.0` 满半径）。
2. **Table 1（`+0x10..+0x28`, 7x `uint`）— `level = clamp(floor(tileMaxCoC + 0.5), 0, 6)` 到环数映射 `ringCountLUT[7]`**：
   - `[1, 2, 3, 3, 3, 3, 4]`（即 `level=0` 仅中心；`level=1` 采 Ring1 共 9 点；`level=2..5` 采 Ring1+2 共 25 点；`level=6` 采 Ring1+2+3 共 49 点）。
3. **Table 2（`+0x2c..+0x1b0`, 49x `float2` = 98 dwords）— 离线烘焙 7x7 Shirley-Chiu 同心圆盘 49-Tap Bokeh 核**：
   （Ring 0: 1 点 `r=0`；Ring 1: 8 点 `r=1/3`，45 度步进；Ring 2: 16 点 `r=2/3`，22.5 度步进；Ring 3: 24 点 `r=1.0`，15 度步进）

| Tap | 环 | 池偏移 | X | Y | 半径 r | 极角 |
|---:|---|---|---:|---:|---:|---:|
| 0 | Ring 0 | `+0x02c` | `+0.000000` | `+0.000000` | `0.000000` | `+0.00 deg` |
| 1 | Ring 1 | `+0x034` | `-0.235702` | `-0.235702` | `0.333333` | `-135.00 deg` |
| 2 | Ring 1 | `+0x03c` | `+0.000000` | `-0.333333` | `0.333333` | `-90.00 deg` |
| 3 | Ring 1 | `+0x044` | `-0.333333` | `+0.000000` | `0.333333` | `+180.00 deg` |
| 4 | Ring 1 | `+0x04c` | `-0.000000` | `+0.333333` | `0.333333` | `+90.00 deg` |
| 5 | Ring 1 | `+0x054` | `+0.235702` | `-0.235702` | `0.333333` | `-45.00 deg` |
| 6 | Ring 1 | `+0x05c` | `-0.235702` | `+0.235702` | `0.333333` | `+135.00 deg` |
| 7 | Ring 1 | `+0x064` | `+0.333333` | `+0.000000` | `0.333333` | `+0.00 deg` |
| 8 | Ring 1 | `+0x06c` | `+0.235702` | `+0.235702` | `0.333333` | `+45.00 deg` |
| 9 | Ring 2 | `+0x074` | `+0.471405` | `-0.471404` | `0.666667` | `-45.00 deg` |
| 10 | Ring 2 | `+0x07c` | `-0.255122` | `+0.615920` | `0.666667` | `+112.50 deg` |
| 11 | Ring 2 | `+0x084` | `-0.471404` | `+0.471404` | `0.666666` | `+135.00 deg` |
| 12 | Ring 2 | `+0x08c` | `+0.615920` | `+0.255122` | `0.666667` | `+22.50 deg` |
| 13 | Ring 2 | `+0x094` | `-0.471405` | `-0.471404` | `0.666667` | `-135.00 deg` |
| 14 | Ring 2 | `+0x09c` | `-0.255122` | `-0.615920` | `0.666667` | `-112.50 deg` |
| 15 | Ring 2 | `+0x0a4` | `+0.000000` | `-0.666667` | `0.666667` | `-90.00 deg` |
| 16 | Ring 2 | `+0x0ac` | `+0.255122` | `-0.615920` | `0.666667` | `-67.50 deg` |
| 17 | Ring 2 | `+0x0b4` | `-0.615920` | `+0.255122` | `0.666667` | `+157.50 deg` |
| 18 | Ring 2 | `+0x0bc` | `+0.666667` | `+0.000000` | `0.666667` | `+0.00 deg` |
| 19 | Ring 2 | `+0x0c4` | `-0.666667` | `+0.000000` | `0.666667` | `+180.00 deg` |
| 20 | Ring 2 | `+0x0cc` | `-0.615920` | `-0.255122` | `0.666667` | `-157.50 deg` |
| 21 | Ring 2 | `+0x0d4` | `+0.615920` | `-0.255122` | `0.666667` | `-22.50 deg` |
| 22 | Ring 2 | `+0x0dc` | `-0.000000` | `+0.666667` | `0.666667` | `+90.00 deg` |
| 23 | Ring 2 | `+0x0e4` | `+0.255122` | `+0.615920` | `0.666667` | `+67.50 deg` |
| 24 | Ring 2 | `+0x0ec` | `+0.471404` | `+0.471405` | `0.666667` | `+45.00 deg` |
| 25 | Ring 3 | `+0x0f4` | `-0.965926` | `-0.258819` | `1.000000` | `-165.00 deg` |
| 26 | Ring 3 | `+0x0fc` | `+0.965926` | `-0.258819` | `1.000000` | `-15.00 deg` |
| 27 | Ring 3 | `+0x104` | `-0.707107` | `+0.707107` | `1.000000` | `+135.00 deg` |
| 28 | Ring 3 | `+0x10c` | `-0.258819` | `+0.965926` | `1.000000` | `+105.00 deg` |
| 29 | Ring 3 | `+0x114` | `+0.707107` | `-0.707107` | `1.000000` | `-45.00 deg` |
| 30 | Ring 3 | `+0x11c` | `-0.866025` | `-0.500000` | `1.000000` | `-150.00 deg` |
| 31 | Ring 3 | `+0x124` | `+0.500000` | `-0.866025` | `1.000000` | `-60.00 deg` |
| 32 | Ring 3 | `+0x12c` | `+0.258819` | `-0.965926` | `1.000000` | `-75.00 deg` |
| 33 | Ring 3 | `+0x134` | `+0.000000` | `-1.000000` | `1.000000` | `-90.00 deg` |
| 34 | Ring 3 | `+0x13c` | `+0.965926` | `+0.258819` | `1.000000` | `+15.00 deg` |
| 35 | Ring 3 | `+0x144` | `-0.866025` | `+0.500000` | `1.000000` | `+150.00 deg` |
| 36 | Ring 3 | `+0x14c` | `-0.258819` | `-0.965926` | `1.000000` | `-105.00 deg` |
| 37 | Ring 3 | `+0x154` | `-0.500000` | `-0.866025` | `1.000000` | `-120.00 deg` |
| 38 | Ring 3 | `+0x15c` | `-1.000000` | `+0.000000` | `1.000000` | `+180.00 deg` |
| 39 | Ring 3 | `+0x164` | `+0.866025` | `-0.500000` | `1.000000` | `-30.00 deg` |
| 40 | Ring 3 | `+0x16c` | `+1.000000` | `+0.000000` | `1.000000` | `+0.00 deg` |
| 41 | Ring 3 | `+0x174` | `+0.866025` | `+0.500000` | `1.000000` | `+30.00 deg` |
| 42 | Ring 3 | `+0x17c` | `-0.707107` | `-0.707107` | `1.000000` | `-135.00 deg` |
| 43 | Ring 3 | `+0x184` | `-0.500000` | `+0.866025` | `1.000000` | `+120.00 deg` |
| 44 | Ring 3 | `+0x18c` | `-0.965926` | `+0.258819` | `1.000000` | `+165.00 deg` |
| 45 | Ring 3 | `+0x194` | `-0.000000` | `+1.000000` | `1.000000` | `+90.00 deg` |
| 46 | Ring 3 | `+0x19c` | `+0.258819` | `+0.965926` | `1.000000` | `+75.00 deg` |
| 47 | Ring 3 | `+0x1a4` | `+0.500000` | `+0.866025` | `1.000000` | `+60.00 deg` |
| 48 | Ring 3 | `+0x1ac` | `+0.707107` | `+0.707107` | `1.000000` | `+45.00 deg` |

#### 核心算法拆解：Scatter-as-Gather 三层分离、变形镜头采样与边缘防溢漏

1. **三路径内核调度**：
   - **路径 A (`tileMaxCoC > 8.0 && bAdaptiveGridMode > 0`, `[0x0180..0x02f8]`, `[0x08e8..0x0bb0]`)**：自适应网格步长 `step = max(4.0, tileMaxCoC * (2.0 / 7.0))`，加上 3D 时域蓝噪声抖动后做运行时 Shirley-Chiu 同心圆盘映射，X 轴乘 `anamorphicRatioX` 生成椭圆形电影变形散景，并用 `v_rndne_f32` 对齐最近整数 texel 中心以防采样点混合污染 CoC。
   - **路径 B (`tileMaxCoC > 8.0 && bAdaptiveGridMode <= 0`, `[0x02fc..0x08e4]`)**：固定 7x7 = 49 点带蓝噪声抖动的 Shirley-Chiu 同心圆盘采样。
   - **路径 C (`tileMaxCoC <= 8.0`, `[0x0d24..0x1c68]`)**：无抖动，直接按 `ringCountLUT` 查 436B 常量池分环累积 1 / 9 / 25 / 49 点（2x 循环展开）。
2. **Scatter-as-Gather 门控与三层分离 (`Near / Mid / Far`)**：
   - 每个采样点只有满足 `abs(sampleCoC) >= cocCheckScale * length(roundedOffsetPx)` 才允许贡献（Scatter-as-Gather 核心物理判据，阻断焦内锐利像素被误卷入周边散景）。
   - 支持两种分层模式（由 `bRelativeTwoLayerMode` 控制）：
     - 标准绝对模式：`thresh = 1.0`，`|sampleCoC| <= 1` 归入 Mid（焦内层），`sampleCoC < -1` 归 Near（前景），其余归 Far（背景）。
     - **相对中心 CoC 模式**：`thresh = 2.0`，以 `centerCoC +/- 2.0` 划分 Near/Mid/Far，彻底消除重叠前景层之间的边缘渗漏。
   - 同步累加每层的面积归一化覆盖权重 `invArea = saturate(0.7071 / max(0.7071, sampleCoC^2))`（`0x3f350481 = 0.7071f`）。
3. **自后向前三层合成与双输出 (`[0x1c68..0x1e08]`)**：
   - `fgAlpha = wNear / (wNear + wMid + wFar)`；
   - 若存在远景层 (`wFar > 0`)，计算 Mid 对 Far 的覆盖率 `midAlpha = max((23*areaMid + 1e-8) / (23*(areaMid + areaNear + areaFar) + 3e-8), wMid / totalW)`，先 `lerp(farColor, midColor, midAlpha)` 再 `lerp(..., nearColor, fgAlpha)`；
   - 将合成颜色写入 `OutBlurredColorUAV`，将编码混合因子 `1.0 + sign(outCoC) * saturate(outAbsCoC)`（范围 `[0, 2]`，`<1` 前景、`=1` 焦内、`>1` 背景）写入 `OutBlendFactorUAV`。

```hlsl
// DepthOfField:CS_MainBlur_446b3af2_Wrapped
struct LayerAccum
{
    float3 nearRGB, midRGB, farRGB;
    float  wNear, wMid, wFar;
    float  cocNear, cocMid, cocFar;
    float  areaNear, areaMid, areaFar;
};

static float2 ConcentricDiskMap(float2 u) // Shirley-Chiu [0x0474..0x04e8], [0x094c..0x09c0]
{
    float r, theta;
    if (u.x * u.x > u.y * u.y) { r = u.x; theta = (PI / 4.0f) * (u.y / u.x); }
    else { r = u.y; theta = (u.y != 0.0f) ? ((PI / 2.0f) - (PI / 4.0f) * (u.x / u.y)) : 0.0f; }
    return r * float2(cos(theta), sin(theta));
}

static void AccumulateTap(inout LayerAccum acc, float4 tap, float distPx, float centerCoC, bool bRelMode)
{
    // Scatter-as-Gather 半径门控 [0x0558..0x0678], [0x1004..0x1120]
    float absCoC = abs(tap.a);
    if (absCoC < DOFBlurCBV.cocCheckScale * distPx) return;

    float thresh = bRelMode ? 2.0f : 1.0f;
    bool isMid, isNear;
    if (bRelMode) {
        isNear = (tap.a < centerCoC - thresh);
        bool isFar = (tap.a > centerCoC + thresh);
        isMid = !(isNear || isFar);
    } else {
        isMid  = (absCoC <= thresh);
        isNear = (tap.a < -1.0f);
    }

    float invArea = saturate(0.7071f * rcp(max(0.7071f, tap.a * tap.a)));
    float wM = 0.0f;
    if (isMid) {
        wM = bRelMode ? 1.0f : saturate(1.0f - (absCoC - 1.0f) * rcp(thresh - 1.0f));
        acc.cocMid  += wM * tap.a;
        acc.areaMid += invArea * wM;
    }
    float rem = saturate(1.0f - wM);
    float wN = isNear ? rem : 0.0f;
    float wF = isNear ? 0.0f : rem;
    if (isNear) { acc.areaNear += invArea * rem; acc.cocNear += rem * tap.a; }
    else        { acc.areaFar  += invArea * rem; acc.cocFar  += rem * tap.a; }

    acc.midRGB  += wM * tap.rgb; acc.wMid  += wM;
    acc.nearRGB += wN * tap.rgb; acc.wNear += wN;
    acc.farRGB  += wF * tap.rgb; acc.wFar  += wF;
}

[numthreads(8, 8, 1)]
void CS_MainBlur(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x011c] 间接瓦片坐标解码 + 采样中心点与 24x24 瓦片 maxCoC
    uint packedOrigin = IndirectTileListUAV[gid.x];
    uint2 xy = uint2(packedOrigin & 0xFFFFu, packedOrigin >> 16) + tid.xy;
    float2 uv = (float2(xy) + 0.5f) * HalfResViewportCBV.invRes;
    float4 center = InputHalfResColorCoCSRV.SampleLevel(PointClamp, uv, 0);

    int2 tileCoord = min(int2(floor(floor(uv * DOFBlurCBV.res) * (1.0f / 24.0f))), DOFBlurCBV.maxTileCoord);
    float tileMaxCoC = DilatedTileMaxCoCSRV[tileCoord].r;
    bool  bRelMode = (DOFBlurCBV.bRelativeTwoLayerMode > 0.0f);

    LayerAccum acc = (LayerAccum)0;

    if (tileMaxCoC > 8.0f)
    {
        // [0x0128..0x017c] 计算 8x128x128 时域蓝噪声索引
        uint frameSlice = (FrameCounterSRV.LoadUint(0x5f0) << 14) & 0x1C000u;
        uint2 px = uint2(uv * HalfResViewportCBV.res);
        uint bnWord = BlueNoise3DLUT[frameSlice | ((px.y & 0x7Fu) << 7) | (px.x & 0x7Fu)];
        float2 bnJitter = (float2(bnWord & 0xFFu, (bnWord >> 8) & 0xFFu) + 0.5f) * (1.0f / 256.0f) - 0.5f;

        if (DOFBlurCBV.bAdaptiveGridMode > 0.0f)
        {
            // [0x0180..0x02f8, 0x08e8..0x0bb0] 路径 A: 动态步长 (step = max(4, 2/7*maxCoC)) Shirley-Chiu 盘
            float step = max(4.0f, tileMaxCoC * (2.0f / 7.0f));
            float start = -tileMaxCoC + 0.5f * step;
            float2 jOff = bnJitter * (DOFBlurCBV.jitterScale * step);
            for (float sy = start; sy < tileMaxCoC; sy += step)
            for (float sx = start; sx < tileMaxCoC; sx += step)
            {
                float2 u = ((float2(sx, sy) + tileMaxCoC + jOff) / (2.0f * tileMaxCoC)) * 2.0f - 1.0f;
                float2 d = ConcentricDiskMap(u) * tileMaxCoC * DOFBlurCBV.sampleRadiusScale;
                d.x *= DOFBlurCBV.anamorphicRatioX;
                float2 pxOff = round(d);
                float4 tap = InputHalfResColorCoCSRV.SampleLevel(PointClamp, uv + pxOff * HalfResViewportCBV.invRes, 0);
                AccumulateTap(acc, tap, length(pxOff), center.a, bRelMode);
            }
        }
        else
        {
            // [0x02fc..0x08e4] 路径 B: 固定 7x7 抖动 Shirley-Chiu 盘
            float2 jOff = bnJitter * DOFBlurCBV.jitterScale;
            [unroll] for (int gy = 0; gy < 7; ++gy)
            [unroll] for (int gx = 0; gx < 7; ++gx)
            {
                float2 u = (float2(gx, gy) + jOff) * (1.0f / 3.0f) - 1.0f;
                float2 d = ConcentricDiskMap(u) * tileMaxCoC * DOFBlurCBV.sampleRadiusScale;
                d.x *= DOFBlurCBV.anamorphicRatioX;
                float2 pxOff = round(d * HalfResViewportCBV.invRes) * HalfResViewportCBV.res; // 见 051c..0538
                float4 tap = InputHalfResColorCoCSRV.SampleLevel(PointClamp, uv + d * HalfResViewportCBV.invRes, 0);
                AccumulateTap(acc, tap, length(pxOff), center.a, bRelMode);
            }
        }
        // [0x0bb8..0x0d20] 若 Mid 覆盖率为 0，补加中心像素保底
        if (acc.areaMid == 0.0f) AccumulateTap(acc, center, 0.0f, center.a, bRelMode);
    }
    else
    {
        // [0x0d24..0x1c68] 路径 C: 436B 常量池多环自适应核 (1 / 9 / 25 / 49 点)
        int level = clamp(int(floor(tileMaxCoC + 0.5f)), 0, 6);
        uint  ringCount = kRingCountLUT[level];         // [1, 2, 3, 3, 3, 3, 4]
        float ringScale = kRingScaleLUT[ringCount - 1]; // [1.0, 3.0, 1.5, 1.0]
        float R = tileMaxCoC * ringScale * DOFBlurCBV.sampleRadiusScale;

        AccumulateTap(acc, center, 0.0f, center.a, bRelMode); // 中心 Ring 0
        if (level >= 1) // [0x0f04..0x1368] Ring 1: kBokeh49[1..8] (8 点, 2x 展开)
        {
            for (int i = 1; i <= 8; ++i)
            {
                float2 d = kBokeh49[i] * R;
                d.x *= DOFBlurCBV.anamorphicRatioX;
                float2 pxOff = round(d);
                float4 tap = InputHalfResColorCoCSRV.SampleLevel(PointClamp, uv + pxOff * HalfResViewportCBV.invRes, 0);
                AccumulateTap(acc, tap, length(pxOff), center.a, bRelMode);
            }
        }
        if (level >= 2) // [0x1370..0x17e4] Ring 2: kBokeh49[9..24] (16 点, 2x 展开)
        {
            for (int i = 9; i <= 24; ++i)
            {
                float2 d = kBokeh49[i] * R;
                d.x *= DOFBlurCBV.anamorphicRatioX;
                float2 pxOff = round(d);
                float4 tap = InputHalfResColorCoCSRV.SampleLevel(PointClamp, uv + pxOff * HalfResViewportCBV.invRes, 0);
                AccumulateTap(acc, tap, length(pxOff), center.a, bRelMode);
            }
        }
        if (level == 6) // [0x17ec..0x1c64] Ring 3: kBokeh49[25..48] (24 点, 2x 展开)
        {
            for (int i = 25; i <= 48; ++i)
            {
                float2 d = kBokeh49[i] * R;
                d.x *= DOFBlurCBV.anamorphicRatioX;
                float2 pxOff = round(d);
                float4 tap = InputHalfResColorCoCSRV.SampleLevel(PointClamp, uv + pxOff * HalfResViewportCBV.invRes, 0);
                AccumulateTap(acc, tap, length(pxOff), center.a, bRelMode);
            }
        }
    }

    // [0x1c68..0x1e08] 三层自后向前物理合成与双纹理输出
    float totalW = acc.wNear + acc.wMid + acc.wFar;
    float fgAlpha = acc.wNear * rcp(totalW);
    float3 nearCol = acc.nearRGB * rcp(max(acc.wNear, 1e-5f));
    float  nearCoC = acc.cocNear * rcp(max(acc.wNear, 1e-5f));
    float3 midCol  = acc.midRGB  * rcp(max(acc.wMid,  1e-5f));
    float  midCoC  = acc.cocMid  * rcp(max(acc.wMid,  1e-5f));

    float3 outRGB; float outAbsCoC; float outSignedCoC;
    if (acc.wFar == 0.0f)
    {
        outRGB = lerp(midCol, nearCol, fgAlpha);
        outAbsCoC = lerp(abs(midCoC), abs(nearCoC), fgAlpha);
        outSignedCoC = lerp(midCoC, nearCoC, fgAlpha);
    }
    else
    {
        float invFar = rcp(max(acc.wFar, 1e-5f));
        float3 farCol = acc.farRGB * invFar;
        float  farCoC = acc.cocFar * invFar;
        float  midCov = (23.0f * acc.areaMid + 1e-8f)
                      * rcp(23.0f * (acc.areaMid + acc.areaNear + acc.areaFar) + 3e-8f);
        float  midAlpha = max(midCov, acc.wMid * rcp(totalW));

        float3 bgMid = lerp(farCol, midCol, midAlpha);
        float  bgMidAbs = lerp(abs(farCoC), abs(midCoC), midAlpha);
        float  bgMidSigned = lerp(farCoC, midCoC, midAlpha);

        outRGB = lerp(bgMid, nearCol, fgAlpha);
        outAbsCoC = lerp(bgMidAbs, abs(nearCoC), fgAlpha);
        outSignedCoC = lerp(bgMidSigned, nearCoC, fgAlpha);
    }

    float encodedFactor = 1.0f + ((outSignedCoC < 0.0f) ? -1.0f : 1.0f) * saturate(outAbsCoC);
    OutBlurredColorUAV[xy] = float4(outRGB, 1.0f);
    OutBlendFactorUAV[xy]  = float4(encodedFactor, encodedFactor, encodedFactor, encodedFactor);
}
```

---

## 模块四：`lens_flares` — 动态稀疏四叉树高亮光晕源提取与非 2 的幂 Mip 过滤

### 通用 48 字节 `FlareQuad` 结构体内存布局

贯穿 `CS_ScanMip0` 与 `CS_MergeQuads` 的所有 `stride=48` 缓冲区严格遵循以下 12-DWORD 布局：

```hlsl
struct FlareQuad // 48 bytes (12 dwords)
{
    uint2  originXY;        // +0x00: 全分辨率/Mip0 左上角像素坐标
    uint2  sizeWH;          // +0x08: 有效亮像素紧致包围盒宽高 (max - min + 1)
    float4 avgColorAndCnt;  // +0x10: .rgb = 平均亮色 (sumRGB / count), .w = float(brightPixelCount)
    uint4  localMinMax;     // +0x20: (minX, minY, maxX, maxY) 子象限内局部紧致边界
};
```

---

### 4.1 `lens_flares:CS_ScanMip0_bc5bc6d8_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x09c8`（481 insns） | 线程组 `[numthreads(8, 8, 1)]`（覆盖 16x16 父块） | LDS `4,480B` | 常量池 `0B`
- **资源表映射 (`slot=1`, `s5->s24`)**：
  - `+0x00` (`reg=189`): **BrightPassMip0SRV**（阈值化高亮源图，暗像素 RGB=0）
  - `+0x20` (`reg=16`, stride=48): **OutLeafQuadsUAV**
  - `+0x40` (`reg=15`, stride=48): **InParentQuadsUAV**（按 `groupID.x + CB[28]` 读取父 Quad）
  - `+0x60` (`reg=22`, stride=4): **AtomicCounterUAV**（`[1]` 为输出计数）
  - `+0x80` (`reg=21`): **ScanCBV**：`+0x00 = uint2 texDim`, `+0x10 = float2 invTexDim`, `+0x1c = uint parentBaseOffset`, `+0x24 = uint mipShift`, `+0x28 = float fillDensityThreshold`

#### LDS 精确内存布局与自适应四叉树细分算法

- `LDS[0x000..0x03f]`（64B）：4 个 8x8 子象限各自的局部紧致包围盒 `uint4(minX, minY, maxX, maxY)`，初始化为 `(8, 8, 0, 0)`。
- `LDS[0x040]`（4B）：整个 16x16 块的亮像素总数 `totalBrightCount`（`ds_add_u32` 累加）。
- `LDS[0x044..0xc43]`（3,072B）：256 个原始 RGB 像素（每像素 12B）。
- `LDS[0xc44..0x1043]`（1,024B）：8x8 级别每线程 2x2 汇总 `(sumRGB, count)`。
- `LDS[0x1044..0x1143]`（256B）与 `LDS[0x1144..0x1183]`（64B）：4x4 与 2x2 两级金字塔归约，最终 4 个槽位分别保存 4 个 8x8 子象限的 `(sumRGB, count)`。
- **自适应密度合并/细分 (`[0x05a0..0x09c8]`)**：计算覆盖率 `fillRatio = float(totalBrightCount) / 256.0`。若 `fillRatio >= fillDensityThreshold`，直接原样保留整个 16x16 父 Quad（`L_0738`）；否则按 4 个子象限非空状态申请 1..4 个输出槽，分别写出紧致裁剪后的子 `FlareQuad`。

```hlsl
// lens_flares:CS_ScanMip0_bc5bc6d8_Wrapped
groupshared uint4  gs_SubBounds[4];  // LDS[0x000..0x03f]
groupshared uint   gs_TotalBright;   // LDS[0x040]
groupshared float3 gs_Pixels[256];   // LDS[0x044..0xc43]
groupshared float4 gs_Red8x8[64];    // LDS[0xc44..0x1043]
groupshared float4 gs_Red4x4[16];    // LDS[0x1044..0x1143]
groupshared float4 gs_Red2x2[4];     // LDS[0x1144..0x1183]

[numthreads(8, 8, 1)]
void CS_ScanMip0(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x014c] 读取父级 16x16 FlareQuad，线程 (0,0) 初始化 LDS 包围盒为 (8,8,0,0)
    FlareQuad parent = InParentQuadsUAV[gid.x + ScanCBV.parentBaseOffset];
    uint2 baseXY = (parent.originXY >> (ScanCBV.mipShift & 31u)) + tid.xy * 2;
    uint2 clampedXY = min(baseXY, ScanCBV.texDim - 1u);
    float2 uv = (float2(clampedXY) + 0.5f) * ScanCBV.invTexDim;
    if (tid.x == 0u && tid.y == 0u) {
        gs_TotalBright = 0u;
        [unroll] for (int q = 0; q < 4; ++q) gs_SubBounds[q] = uint4(8, 8, 0, 0);
    }

    // [0x0150..0x039c] Gather4 采样 2x2 RGB，更新所属 8x8 子象限局部紧致包围盒
    float4 r4 = BrightPassMip0SRV.GatherRed(PointClamp, uv);
    float4 g4 = BrightPassMip0SRV.GatherGreen(PointClamp, uv);
    float4 b4 = BrightPassMip0SRV.GatherBlue(PointClamp, uv);
    uint qId = ((tid.y >> 2) << 1) | (tid.x >> 2);
    uint2 subLocal = (tid.xy & 3u) * 2;

    float3 sumC = 0; uint cnt = 0; uint4 bnd = uint4(8, 8, 0, 0);
    float3 pix[4] = { float3(r4.w,g4.w,b4.w), float3(r4.x,g4.x,b4.x),
                      float3(r4.z,g4.z,b4.z), float3(r4.y,g4.y,b4.y) };
    uint2  off[4] = { uint2(0,0), uint2(0,1), uint2(1,0), uint2(1,1) };
    [unroll] for (int i = 0; i < 4; ++i) {
        if (max(pix[i].r, max(pix[i].g, pix[i].b)) > 0.0f) {
            uint2 lp = subLocal + off[i];
            sumC += pix[i]; cnt++;
            bnd.xy = min(bnd.xy, lp); bnd.zw = max(bnd.zw, lp);
        }
    }
    InterlockedAdd(gs_TotalBright, cnt);
    InterlockedMin(gs_SubBounds[qId].x, bnd.x); InterlockedMin(gs_SubBounds[qId].y, bnd.y);
    InterlockedMax(gs_SubBounds[qId].z, bnd.z); InterlockedMax(gs_SubBounds[qId].w, bnd.w);
    gs_Red8x8[tid.y * 8 + tid.x] = float4(sumC, float(cnt));

    // [0x03a4..0x0598] LDS 两级 2x2 金字塔归约 (8x8 -> 4x4 -> 2x2)
    if (((tid.x | tid.y) & 1u) == 0u)
    {
        uint b8 = tid.y * 8u + tid.x;
        gs_Red4x4[(tid.y >> 1) * 4u + (tid.x >> 1)] =
            gs_Red8x8[b8] + gs_Red8x8[b8 + 1u] + gs_Red8x8[b8 + 8u] + gs_Red8x8[b8 + 9u];
    }
    if (((tid.x | tid.y) & 3u) == 0u)
    {
        uint b4 = (tid.y >> 1) * 4u + (tid.x >> 1);
        gs_Red2x2[(tid.y >> 2) * 2u + (tid.x >> 2)] =
            gs_Red4x4[b4] + gs_Red4x4[b4 + 1u] + gs_Red4x4[b4 + 4u] + gs_Red4x4[b4 + 5u];
    }

    // [0x05a0..0x09c8] 仅线程 (0,0) 判定填充率：保留父块或拆分为 1..4 个紧致子 Quad
    if (tid.x != 0u || tid.y != 0u) return;
    float fillRatio = float(gs_TotalBright) * (1.0f / 256.0f);
    if (fillRatio >= ScanCBV.fillDensityThreshold)
    {
        // [0x0738..0x07d4] 足够密集：直接原样输出父 Quad
        uint dstIdx; InterlockedAdd(AtomicCounterUAV[1], 1u, dstIdx);
        OutLeafQuadsUAV[dstIdx] = parent;
    }
    else
    {
        // [0x05e8..0x09c4] 稀疏区域：为每个非空 8x8 子象限输出紧致 FlareQuad
        uint nEmit = (gs_Red2x2[0].w > 0) + (gs_Red2x2[1].w > 0)
                   + (gs_Red2x2[2].w > 0) + (gs_Red2x2[3].w > 0);
        uint baseDst; InterlockedAdd(AtomicCounterUAV[1], nEmit, baseDst);
        uint cursor = 0u;
        uint2 qOff[4] = { uint2(0,0), uint2(parent.sizeWH.x>>1, 0),
                          uint2(0, parent.sizeWH.y>>1), uint2(parent.sizeWH.x>>1, parent.sizeWH.y>>1) };
        [unroll] for (int q = 0; q < 4; ++q) {
            if (gs_Red2x2[q].w > 0.0f) {
                uint4 b = gs_SubBounds[q];
                FlareQuad fq;
                fq.originXY       = parent.originXY + qOff[q] + b.xy;
                fq.sizeWH         = (b.zw - b.xy) + 1u;
                fq.avgColorAndCnt = float4(gs_Red2x2[q].rgb * rcp(gs_Red2x2[q].w), gs_Red2x2[q].w);
                fq.localMinMax    = b;
                OutLeafQuadsUAV[baseDst + cursor++] = fq;
            }
        }
    }
}
```

---

### 4.2 `lens_flares:CS_MergeQuads_152b6c40_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x03d4`（170 insns） | 线程组 `[numthreads(8, 8, 1)]`（每组处理一个屏幕网格 Cell 内最多 64 个 Quad） | LDS `3,328B` | 常量池 `0B`
- **资源表映射 (`slot=1`, `s5->s16`)**：
  - `+0x00` (`reg=19`, stride=48): **OutFinalFlareListUAV**
  - `+0x20` (`reg=30`, stride=4): **OutIndirectDrawCounterUAV**（按 `elementsPerFlare = s2` 倍增原子递增）
  - `+0x40` (`reg=16`, stride=48): **InQuadsUAV**
  - `+0x60` (`reg=17`, stride=48) & `+0x100` (`reg=18`, stride=48): **OutMergedQuadsCopyA/B UAV**
  - `+0x80` (`reg=21`, stride=4): **CellQuadCountUAV**
  - `+0xa0` (`reg=29`, stride=4): **ActiveDispatchFlagUAV**（`[1]` 写 `uint4(1,1,1,1)`）
  - `+0xc0` (`reg=28`, stride=4): **MergedQuadCounterUAV**
  - `+0xe0` (`reg=20`, stride=4): **CellQuadIndexListUAV**（每 Cell 64 槽：`cellIdx * 64 + tid`）
  - `+0x120` (`reg=21`): **MergeCBV**：`+0x34..0x40 = uint4(gridW, gridH, elementsPerFlare, ...)`

#### 核心算法拆解：SoA LDS 加载 + 双阶段 Wave64 硬件原子流压缩

- 每个 8x8 线程组处理一个空间哈希格 `(gid.x, gid.y)`，将格内最多 64 个 `FlareQuad` 按 4 个 SoA 数组载入 LDS（`0x000`: mergedFlag, `0x100`: localMinMax, `0x500`: avgColorAndCnt, `0x900`: sizeWH, `0xb00`: originXY），彻底规避 48B 结构体 stride=12 的 LDS bank conflict。
- 该编译变体中合并判定直通（`mergedFlag = 0`），随后的压缩提交采用两套高度优化的 RDNA2 Wave64 原语：
  1. **标准 Wave Balloting 原子提交 (`[0x0160..0x0270]`)**：`s_ff1_i32_b64` 选首活跃 lane，`s_bcnt1_i32_b64` 算总数并执行单次 `buffer_atomic_add`，各 lane 用 `v_mbcnt_lo/hi` 得紧凑索引，写入 CopyA/CopyB 并在 `reg=29[1]` 写入 `(1,1,1,1)`。
  2. **带权 DPP8 + `v_permlanex16_b32` 全 Wave 前缀和 (`[0x0278..0x03d4]`)**：先以 `dpp8` + `row_mirror` + `v_permlanex16` + `readlane(32)` 计算整 Wave 的图元增量 `sum(s2)` 并原子加到 `OutIndirectDrawCounterUAV[1]`（直接驱动下游 `DrawInstancedIndirect`），再以 `row_shr:1/2/4/8` + `v_permlanex16` + `readlane(31)` 计算全 Wave64 Exclusive Prefix Sum，最后除以 `s2` 换算为紧凑 Quad 索引写出至 `OutFinalFlareListUAV`。

```hlsl
// lens_flares:CS_MergeQuads_152b6c40_Wrapped
groupshared uint   gs_MergedFlag[64]; // LDS[0x000..0x0ff]
groupshared uint4  gs_LocalMM[64];    // LDS[0x100..0x4ff]
groupshared float4 gs_AvgCol[64];     // LDS[0x500..0x8ff]
groupshared uint2  gs_SizeWH[64];     // LDS[0x900..0xaff]
groupshared uint2  gs_OriginXY[64];   // LDS[0xb00..0xcff]

[numthreads(8, 8, 1)]
void CS_MergeQuads(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0074] 网格边界检查与当前 Cell 内 Quad 数量截断
    if (gid.x >= MergeCBV.gridW || gid.y >= MergeCBV.gridH) return;
    uint cellIdx = gid.y * MergeCBV.gridW + gid.x;
    uint flatTid = tid.y * 8 + tid.x;
    if (flatTid >= CellQuadCountUAV[cellIdx]) return;

    // [0x0074..0x0158] 加载 FlareQuad 到 SoA LDS，标志清零并检查存活状态
    uint qIdx = CellQuadIndexListUAV[cellIdx * 64 + flatTid];
    FlareQuad q = InQuadsUAV[qIdx];
    gs_OriginXY[flatTid]   = q.originXY;
    gs_SizeWH[flatTid]     = q.sizeWH;
    gs_AvgCol[flatTid]     = q.avgColorAndCnt;
    gs_LocalMM[flatTid]    = q.localMinMax;
    gs_MergedFlag[flatTid] = 0u;
    if (gs_MergedFlag[flatTid] != 0u) return;

    // [0x0160..0x0270] Wave 级合并原子分配写入 CopyA (reg=17) & CopyB (reg=18)
    uint waveCount = WaveActiveCountBits(true);
    uint baseIdx = 0u;
    if (WaveIsFirstLane()) InterlockedAdd(MergedQuadCounterUAV[1], waveCount, baseIdx);
    uint dstIdx = WaveReadLaneFirst(baseIdx) + WavePrefixCountBits(true);

    FlareQuad outQ = { gs_OriginXY[flatTid], gs_SizeWH[flatTid], gs_AvgCol[flatTid], gs_LocalMM[flatTid] };
    OutMergedQuadsCopyA[dstIdx] = outQ;
    ActiveDispatchFlagUAV[1] = uint4(1, 1, 1, 1);
    OutMergedQuadsCopyB[dstIdx] = outQ;

    // [0x0278..0x03d4] WaveActiveSum(elementsPerFlare) 推进间接绘制计数 + PrefixSum 写最终表
    uint elemWeight = MergeCBV.elementsPerFlare; // s2
    uint totalElems = WaveActiveSum(elemWeight);
    uint baseElem = 0u;
    if (WaveIsFirstLane()) InterlockedAdd(OutIndirectDrawCounterUAV[1], totalElems, baseElem);
    uint myElemOffset = WaveReadLaneFirst(baseElem) + WavePrefixSum(elemWeight);
    uint finalQuadIdx = uint(float(myElemOffset) * rcp(float(elemWeight)));
    OutFinalFlareListUAV[finalQuadIdx] = outQ;
}
```

---

### 4.3 `lens_flares:CS_GenerateNonPowerOfTwoAlongXMips_fc908f05_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x054c`（242 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `1,024B`（4 通道独立平面 SoA：`256B x 4`） | 常量池 `0B`
- **资源表映射 (`slot=1`, `s5->s12`)**：
  - `+0x00` (`reg=191`): **SrcTexSRV**（`Bilinear Clamp 0x14500000`）
  - `+0x80` (`reg=31`): **OutMip1UAV**（8x8）
  - `+0x60` (`reg=32`): **OutMip2UAV**（4x4）
  - `+0x20` (`reg=33`): **OutMip3UAV**（2x2）
  - `+0x40` (`reg=34`): **OutMip4UAV**（1x1）
  - `+0xa0` (`reg=22`): **MipGenCBV**：`+0x00 = float2 invDstDim`, `+0x08 = uint2 dstDim`, `+0x10 = uint numMips (1..4)`

#### 核心算法拆解：13-Tap 双网格抗闪烁滤波（非 2 的幂宽高能量守恒）+ 3 级 SoA LDS 金字塔

- **首级 13-Tap 滤波 (`[0x0068..0x02a0]`)**：当源图 X 轴（如 1920 / 3840）非 2 的幂时，简单 2x2 盒滤会产生奇数像素能量遗漏和横向闪烁。RAGE 9 在首级 Mip 展开 **13 次双线性采样**（Jorge Jimenez 13-Tap 对称滤镜）：
  - **内圈 2x2 网格（4 点，各权 `0.125 = 1/8`，合计 `0.5`）**：`(x + {0, 1}, y + {0, 1}) * invDstDim`。
  - **外圈 3x3 网格（9 点，各权 `0.05555556 = 1/18`，合计 `0.5`）**：`(x + {-0.5, +0.5, +1.5}, y + {-0.5, +0.5, +1.5}) * invDstDim`。
  - 沿 X 轴形成 5 列交错采样支撑（`-0.5, 0.0, +0.5, +1.0, +1.5`），完整包络非 2 的幂降采样窗口。
- **后续 3 级单 Pass LDS 降采样 (`[0x02ac..0x054c]`)**：用 `ds_write2st64_b32` 将 RGBA 拆入 4 块 256B 独立平面（A=`+0`, B=`+256`, G=`+512`, R=`+768`），分别在 `(tid & 9) == 0`（16 线程）、`(tid & 27) == 0`（4 线程）、`tid == 0`（1 线程）上执行 2x2 等权平均（`* 0.25`）连续生成 Mip2、Mip3、Mip4。

```hlsl
// lens_flares:CS_GenerateNonPowerOfTwoAlongXMips_fc908f05_Wrapped
groupshared float gs_A[64]; // LDS[0x000..0x0ff]
groupshared float gs_B[64]; // LDS[0x100..0x1ff]
groupshared float gs_G[64]; // LDS[0x200..0x2ff]
groupshared float gs_R[64]; // LDS[0x300..0x3ff]

[numthreads(8, 8, 1)]
void CS_GenerateNonPowerOfTwoAlongXMips(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x004c] 边界检查
    uint2 xy = gid.xy * 8 + tid.xy;
    if (xy.x >= MipGenCBV.dstDim.x || xy.y >= MipGenCBV.dstDim.y) return;

    // [0x0050..0x02a0] 13-Tap 双网格降采样 -> OutMip1UAV (reg=31)
    float2 p = float2(xy);
    float2 inv = MipGenCBV.invDstDim;
    float4 innerSum =
        SrcTexSRV.SampleLevel(BilinearClamp, (p + float2(0.0f, 0.0f)) * inv, 0) +
        SrcTexSRV.SampleLevel(BilinearClamp, (p + float2(0.0f, 1.0f)) * inv, 0) +
        SrcTexSRV.SampleLevel(BilinearClamp, (p + float2(1.0f, 0.0f)) * inv, 0) +
        SrcTexSRV.SampleLevel(BilinearClamp, (p + float2(1.0f, 1.0f)) * inv, 0);

    float4 outerSum = 0;
    [unroll] for (int oy = 0; oy < 3; ++oy)
    [unroll] for (int ox = 0; ox < 3; ++ox)
        outerSum += SrcTexSRV.SampleLevel(BilinearClamp, (p + float2(ox - 0.5f, oy - 0.5f)) * inv, 0);

    float4 c = innerSum * 0.125f + outerSum * (1.0f / 18.0f); // 0x3e000000, 0x3d638e39
    OutMip1UAV[xy] = c;
    if (MipGenCBV.numMips == 1u) return;

    // [0x02ac..0x03a8] SoA 写入 LDS；16 线程归约写出 OutMip2UAV (reg=32)
    uint flat = tid.y * 8 + tid.x;
    gs_R[flat] = c.r; gs_G[flat] = c.g; gs_B[flat] = c.b; gs_A[flat] = c.a;
    if ((flat & 9u) == 0u) // (tid.x % 2 == 0 && tid.y % 2 == 0)
    {
        float4 avg = 0.25f * (c + LoadLDS(flat+1) + LoadLDS(flat+8) + LoadLDS(flat+9));
        StoreLDS(flat, avg);
        OutMip2UAV[xy >> 1] = avg;
    }
    if (MipGenCBV.numMips == 2u) return;

    // [0x03b4..0x0494] 4 线程归约写出 OutMip3UAV (reg=33)
    if ((flat & 27u) == 0u) // (tid.x % 4 == 0 && tid.y % 4 == 0)
    {
        float4 avg = 0.25f * (c + LoadLDS(flat+2) + LoadLDS(flat+16) + LoadLDS(flat+18));
        StoreLDS(flat, avg);
        OutMip3UAV[xy >> 2] = avg;
    }
    if (MipGenCBV.numMips == 3u) return;

    // [0x04a0..0x054c] 线程 0 最终归约写出 OutMip4UAV (reg=34)
    if (flat == 0u)
    {
        float4 avg = 0.25f * (c + LoadLDS(4) + LoadLDS(32) + LoadLDS(36));
        OutMip4UAV[xy >> 3] = avg;
    }
}
```

---

## 模块五：`compute_graph_ops` — RAGE 9 内置 GPU 深度学习张量计算图引擎

![图 11 · RAGE 9 双轨 GPU 深度学习架构：面部张量引擎与 FSR4_Int8](../figures/fig11_ml_compute_graph_and_fsr4_int8.svg)

这 5 个着色器完整揭示了 RAGE 9 (GTA VI) 内置的 **原生 GPU 神经网络推理与张量计算图执行引擎（Compute Graph Engine）** 的底层张量内存布局、算子协议与 RDNA2 FP16/U8 硬件优化。

### RAGE 9 通用张量内存池与描述符约定（Unified Tensor Arena Protocol）

通过交叉比对全部 5 个算子的 CBV 加载与地址换算指令，还原出该计算图引擎统一的张量内存模型：

1. **统一 16-bit 粒度显存池（Arena Sub-Allocation）**：
   - 所有张量均通过 DX12/PS5 的 Typed `RWBuffer`（`R16_FLOAT` 标量视图、`R16G16B16A16_FLOAT` 4 向量视图或 `R16_UINT` 打包双 U8 视图）访问，硬件指令统一为 `buffer_load_format_d16_x` / `buffer_load_format_d16_xyzw` 与对应 store。
   - **16-Byte（8-Element）块基址寻址法则**：全部 5 个算子的张量偏移字段均以 **8 个 16-bit 元素（= 16 字节 = 128-bit 对齐块）** 为单位传入 CBV，并在着色器入口统一执行 `offsetBlocks << 3` 换算为 16-bit 元素偏移！
     - 访问 `half4` 视图时，计算 `((offsetBlocks << 3) + elemOffset) >> 2` 得到 64-bit 向量索引。
     - 访问 `half` / `uint16` 视图时，直接计算 `(offsetBlocks << 3) + elemOffset` 得到 16-bit 元素索引。
     - 访问 U8 量化张量时，每 **2 个 `uint8` 打包进 1 个 `uint16`**（低字节=偶数元素，高字节=奇数元素），同样完美兼容 `offsetBlocks << 3`（1 块 = 16 个 U8 元素 = 16 字节）。
2. **统一 CBV 头部布局（前 12 字节通用）**：
   - `+0x00`: `uint dstOffsetBlocks`（输出张量基址，单位 16B 块）
   - `+0x04`: `uint numBlocks8`（元素总数块数；或 `MatMul` 中的 `aOffsetBlocks`）
   - `+0x08`: `uint srcOffsetBlocks`（输入/偏置张量基址，单位 16B 块）
   - **非 8 对齐尾部精确编码**：在 `BiasedDotOperation` 与 `NLargestU8Technique` 中，实际元素总数 `N` 通过 `numBlocks8` 与 `+0x1c` 处的 `tailRem8` 组合解码：
     `totalElements = ((numBlocks8 - (tailRem8 != 0 ? 1 : 0)) << 3) | tailRem8`

---

### 5.1 `compute_graph_ops:CS_SiluOperation_250fcef7_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0110`（42 insns） | 线程组 `[numthreads(64, 1, 1)]` | LDS `0B` | 常量池 `0B`
- **资源表映射 (`slot=0`, `s4`)**：
  - `+0x00` (`reg=12`): **DstTensorUAV** (`RWBuffer<min16float4>`)
  - `+0x20` (`reg=7`): **SrcTensorUAV** (`RWBuffer<min16float4>`)
  - `+0x40` (`reg=0`): **OpCBV**：`+0x00 = dstOffsetBlocks (s0)`, `+0x04 = numBlocks8 (s1)`, `+0x08 = srcOffsetBlocks (s2)`
- **核心算法**：每线程处理 4 个 FP16 元素（总向量数 `numBlocks8 << 1`）。为防止 `exp(-x)` 在 FP16 下当 `x < -11.09` 时溢出为 `+Inf` 进而导致 `0 * NaN`，先用 `v_pk_max_f16(..., 0xc900)` 将指数项输入截断到 **`-10.0h`**，再乘以 **`0x3dc5` (`1.4423828125h = log2(e)`)** 喂入硬件 `v_exp_f16`，最终与**原始未截断的 `x`** 相乘完成全速双发 FP16 SiLU（Swish）激活。

```hlsl
// compute_graph_ops:CS_SiluOperation_250fcef7_Wrapped
[numthreads(64, 1, 1)]
void CS_SiluOperation(uint3 gid : SV_GroupID, uint tid : SV_GroupIndex)
{
    // [0x0000..0x0034] 全局 half4 索引与边界检查 (每 16B 块含 2 个 half4)
    uint vecIdx = gid.x * 64 + tid;
    if (vecIdx >= (OpCBV.numBlocks8 << 1)) return;

    // [0x0038..0x0074] 计算源/目标 half4 偏移并加载 4xFP16
    uint srcIdx = ((OpCBV.srcOffsetBlocks << 3) + (vecIdx << 2)) >> 2;
    uint dstIdx = ((OpCBV.dstOffsetBlocks << 3) + (vecIdx << 2)) >> 2;
    min16float4 x = SrcTensorUAV[srcIdx];

    // [0x0078..0x0108] 数值稳定 FP16 SiLU: x / (1 + 2^(log2(e) * -max(x, -10.0)))
    min16float4 xc   = max(x, min16float(-10.0));              // 0xc900
    min16float4 expV = exp2(-xc * min16float(1.4423828125));   // 0x3dc5 = log2(e)
    min16float4 sig  = rcp(expV + min16float(1.0));
    DstTensorUAV[dstIdx] = x * sig;
}
```

---

### 5.2 `compute_graph_ops:CS_QuantizeU8Operation_6f4651fd_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x016c`（55 insns） | 线程组 `[numthreads(1024, 1, 1)]`（16x Wave64） | LDS `0B` | 常量池 `0B`
- **资源表映射 (`slot=0`, `s4`)**：
  - `+0x00` (`reg=7`): **SrcFP16UAV** (`RWBuffer<min16float4>`)
  - `+0x20` (`reg=6`): **DstPackedU8UAV** (`RWBuffer<uint16>`, 每 U16 打包 2 个 U8)
  - `+0x40` (`reg=0`): **OpCBV**：`+0x00 = dstOffsetBlocks`, `+0x04 = numBlocks8`, `+0x08 = srcOffsetBlocks`, `+0x18 = half minVal`, `+0x1c = half maxVal`
- **核心算法与原地安全屏障**：
  - 注意 `[0x0074..0x0080]`：在加载完输入 FP16 后、执行量化写出前显式插入了一条 **`s_barrier`**！这是因为在张量计算图内存复用优化中，输入 FP16 张量与输出 U8 张量可能共享同一段显存池（In-Place 量化），1024 线程先全部读入寄存器并全组同步，防止快 Wave 覆盖慢 Wave 尚未读取的输入。
  - **非对称仿射量化公式 (`[0x0084..0x0164]`)**：
    `q = (uint(fma_f16(255.0h, saturate((x - minVal) * rcp_f16(maxVal - minVal)), 0.5h))) & 0xFF`
    （即标准仿射量化 `scale = (maxVal - minVal) / 255`，`zeroPoint = -minVal / scale`，带 `+0.5` 四舍五入与 `[0, 1]` 硬件 `clamp` 饱和）。
  - 4 个量化字节 `(q0, q1, q2, q3)` 经 `v_perm_b32` 与 `v_pk_lshlrev_b16` 打包为两个 `uint16`：`u16_0 = (q1 << 8) | q0` 与 `u16_1 = (q3 << 8) | q2`，写入连续两个 16-bit 槽。

```hlsl
// compute_graph_ops:CS_QuantizeU8Operation_6f4651fd_Wrapped
[numthreads(1024, 1, 1)]
void CS_QuantizeU8Operation(uint3 gid : SV_GroupID, uint tid : SV_GroupIndex)
{
    // [0x0000..0x0034] 全局 half4 索引与边界检查
    uint vecIdx = gid.x * 1024 + tid;
    if (vecIdx >= (OpCBV.numBlocks8 << 1)) return;

    // [0x0038..0x0080] 加载输入 FP16 并执行 GroupSync（支持 Arena 原地覆盖量化）
    uint srcIdx = ((OpCBV.srcOffsetBlocks << 3) + (vecIdx << 2)) >> 2;
    uint dstU16 = (OpCBV.dstOffsetBlocks << 3) + (vecIdx << 1);
    min16float4 x = SrcFP16UAV[srcIdx];
    GroupMemoryBarrierWithGroupSync();

    // [0x0084..0x00ec] FP16 非对称仿射线性量化到 [0, 255]
    min16float invRange = rcp(OpCBV.maxVal - OpCBV.minVal);
    min16float4 norm = saturate((x - OpCBV.minVal) * invRange);
    min16float4 qf   = norm * min16float(255.0) + min16float(0.5); // 0x5bf8 = 255.0h
    uint4 q = uint4(int4(float4(qf))) & 0xFFu;

    // [0x00f0..0x0164] 打包 4xU8 -> 2xU16 并写出
    DstPackedU8UAV[dstU16 + 0u] = uint16_t((q.y << 8) | q.x);
    DstPackedU8UAV[dstU16 + 1u] = uint16_t((q.w << 8) | q.z);
}
```

---

### 5.3 `compute_graph_ops:CS_BiasedDotOperation_e3cfc971_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x03dc`（170 insns） | 线程组 `[numthreads(64, 1, 1)]` | LDS `128B`（64 x `uint16`） | 常量池 `0B`
- **资源表映射 (`slot=0`, `s4`)**：
  - `+0x00` (`reg=9`): **VecAUAV** (`RWBuffer<min16float4>`)
  - `+0x20` (`reg=8`): **VecBUAV** (`RWBuffer<min16float4>`)
  - `+0x40` (`reg=1`): **BiasUAV** (`RWBuffer<min16float>`)
  - `+0x60` (`reg=6`): **DstScalarUAV** (`RWBuffer<min16float>`)
  - `+0x80` (`reg=0`): **OpCBV**（8 dwords）：
    `+0x00 = dstOffsetBlocks`, `+0x04 = numBlocks8`, `+0x08 = biasOffsetBlocks`, `+0x0c = vecBOffsetBlocks`, `+0x10 = vecAOffsetBlocks`, `+0x18 = numLoopIters`, `+0x1c = tailRem8`
- **核心算法**：单 Wave64 线程组以 **512 个 FP16 元素/迭代**（每线程 2 次 `half4`）双路遍历向量 `A` 与 `B`，通过精确尾部逐元素掩码（`elemIdx + k < totalElements ? 1.0h : 0.0h`）防止越界内存污染；每步累加写入 `LDS[tid]`（16-bit），循环结束后在 Wave64 内无屏障执行 6 级 `32 -> 16 -> 8 -> 4 -> 2 -> 1` 树形归约，最后由线程 0 加上标量 `Bias` 写回输出张量。

```hlsl
// compute_graph_ops:CS_BiasedDotOperation_e3cfc971_Wrapped
groupshared min16float gs_Partial[64]; // LDS[0x00..0x7f] (16-bit/slot)

static min16float4 MaskTail4(min16float4 v, uint baseElem, uint totalElems)
{
    if (baseElem + 3u < totalElems) return v;
    min16float4 m = min16float4(
        (baseElem + 0u < totalElems) ? 1.0h : 0.0h,
        (baseElem + 1u < totalElems) ? 1.0h : 0.0h,
        (baseElem + 2u < totalElems) ? 1.0h : 0.0h,
        0.0h // baseElem+3 >= totalElems 恒为 0
    );
    return v * m;
}

[numthreads(64, 1, 1)]
void CS_BiasedDotOperation(uint tid : SV_GroupIndex)
{
    // [0x0000..0x0074] 初始化 LDS 并解码精确总长度 totalElems
    min16float acc = 0.0h;
    gs_Partial[tid] = acc;
    uint totalElems = ((OpCBV.numBlocks8 - (OpCBV.tailRem8 != 0u ? 1u : 0u)) << 3) | OpCBV.tailRem8;
    uint baseA = OpCBV.vecAOffsetBlocks << 3;
    uint baseB = OpCBV.vecBOffsetBlocks << 3;

    // [0x0078..0x0280] 每迭代 512 元素 (64 线程 x 2 路 half4) 打包 FP16 点积累加
    for (uint iter = 0u; iter < OpCBV.numLoopIters; ++iter)
    {
        uint vIdx = iter * 128u + tid;
        uint e0 = vIdx * 4u;
        min16float4 b0 = MaskTail4(VecBUAV[(baseB + e0) >> 2], e0, totalElems);
        min16float4 a0 = VecAUAV[(baseA + e0) >> 2];
        min16float2 p0 = min16float2(b0.x, b0.z) * min16float2(a0.x, a0.z)
                       + min16float2(b0.y, b0.w) * min16float2(a0.y, a0.w);
        min16float s0 = p0.x + p0.y;

        uint e1 = e0 + 256u;
        min16float4 b1 = MaskTail4(VecBUAV[(baseB + e1) >> 2], e1, totalElems);
        min16float4 a1 = VecAUAV[(baseA + e1) >> 2];
        min16float2 p1 = min16float2(b1.x, b1.z) * min16float2(a1.x, a1.z)
                       + min16float2(b1.y, b1.w) * min16float2(a1.y, a1.w);
        min16float s1 = p1.x + p1.y;

        acc += s0 + s1;
        gs_Partial[tid] = acc;
    }

    // [0x0284..0x0368] 单 Wave64 锁步 LDS 树形归约 (32 -> 16 -> 8 -> 4 -> 2 -> 1)
    if (tid < 32u)
    {
        [unroll] for (uint stride = 32u; stride >= 1u; stride >>= 1)
            gs_Partial[tid] = gs_Partial[tid] + gs_Partial[tid + stride];
    }

    // [0x036c..0x03dc] 线程 0 加偏置写回标量输出
    if (tid == 0u)
    {
        min16float bias = BiasUAV[OpCBV.biasOffsetBlocks << 3];
        DstScalarUAV[OpCBV.dstOffsetBlocks << 3] = bias + gs_Partial[0];
    }
}
```

---

### 5.4 `compute_graph_ops:CS_NLargestU8Technique_82be7e9f_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0a2c`（449 insns） | 线程组 `[numthreads(256, 1, 1)]`（4x Wave64，每线程扫描 4 个 U8，每组覆盖 1,024 个 U8 元素） | LDS `16B`（4 dwords） | 常量池 `0B`
- **资源表映射 (`slot=0`, `s4`)**：
  - `+0x00` (`reg=11`): **InQuantileStateUAV**（前级 256-Bin 直方图 Pass 产出的 4xU16 状态向量）
  - `+0x20` (`reg=1`): **SrcPackedU8UAV**（每 U16 含 2 个 U8，每线程加载 2 个 U16 = 4 个 U8）
  - `+0x40` (`reg=5`): **OutStateUAV**（写回更新后的两个计数器槽 `(stateBase | 2)` 和 `(stateBase | 3)`）
  - `+0x60` (`reg=6`): **OutTopKPairsUAV**（输出紧凑的 `(uint16 elemIdx, uint16 u8Val)` 对数组）
  - `+0x80` (`reg=0`): **OpCBV**：`+0x00 = dstPairsOffsetBlocks`, `+0x04 = numBlocks8`, `+0x08 = srcU8OffsetBlocks`, `+0x14 = stateOffsetBlocks`, `+0x18 = chunkBase4`, `+0x1c = tailRem8`

#### 核心算法拆解：基于直方图分位数的 GPU Top-K 精确筛选与原子平局截断（Tie-Breaking）

在 RAGE 9 的 GPU Top-K U8 管线中，先由前级直方图/前缀和 Pass 对 U8 数组建立 256 桶计数并求出第 K 大值的分界阈值 `thresholdU8` 与该阈值允许录取的并列配额 `maxEqualQuota = K - count(> thresholdU8)`，封装为 4 个 `uint16` 状态字。`CS_NLargestU8Technique` 作为提取收集阶段，由全局线程 0 将状态载入 16 字节 LDS：

| LDS 字节偏移 | 对应状态字 | 语义与操作 |
|---|---|---|
| `LDS[0x00]` | `state.w3` | `outputWriteCursor`：输出数组写指针，每次录取通过 `ds_add_rtn_u32(LDS[0], 2)` 原子递增 2 个 U16 槽 |
| `LDS[0x04]` | `state.w2` | `equalTakenCounter`：已录取的等于阈值元素计数，遇 `val == thresholdU8` 时原子递增竞争配额 |
| `LDS[0x08]` | `state.w1` | `maxEqualQuota`：等于阈值元素的最大录取上限（只读） |
| `LDS[0x0c]` | `state.w0` | `thresholdU8`：Top-K U8 分界阈值（只读） |

- 每线程根据 `validCount = clamp(totalElems - elemBase, 0, 4)` 走完全无循环展开的 `4 / 3 / 2 / 1` 路径，逆序检查每个 U8 字节：严格大于阈值直接录取；等于阈值时原子递增 `equalTakenCounter` 且仅当旧值 `< maxEqualQuota` 时录取，从而在高度并行下**精确保证最终输出元素个数严格等于 K**，不溢出、不少录。
- `s_barrier` 后线程 0 将更新后的 `equalTakenCounter` 和 `outputWriteCursor` 写回 `OutStateUAV`，支持跨多个 1,024 元素批次续接。

```hlsl
// compute_graph_ops:CS_NLargestU8Technique_82be7e9f_Wrapped
groupshared uint gs_WriteCursor;  // LDS[0x00] = state.w3
groupshared uint gs_EqTaken;      // LDS[0x04] = state.w2
groupshared uint gs_EqQuota;      // LDS[0x08] = state.w1
groupshared uint gs_ThresholdU8;  // LDS[0x0c] = state.w0

static void TestAndEmitU8(uint elemIdx, uint u8Val, uint dstBaseU16)
{
    bool take = (u8Val > gs_ThresholdU8);
    if (u8Val == gs_ThresholdU8)
    {
        uint oldEq;
        InterlockedAdd(gs_EqTaken, 1u, oldEq);
        take = (oldEq < gs_EqQuota);
    }
    if (take)
    {
        uint pos;
        InterlockedAdd(gs_WriteCursor, 2u, pos);
        OutTopKPairsUAV[dstBaseU16 + pos + 0u] = uint16_t(elemIdx);
        OutTopKPairsUAV[dstBaseU16 + pos + 1u] = uint16_t(u8Val);
    }
}

[numthreads(256, 1, 1)]
void CS_NLargestU8Technique(uint3 gid : SV_GroupID, uint tid : SV_GroupIndex)
{
    // [0x0000..0x00a0] 全局线程 0 加载 4xU16 状态到 LDS 并同步广播
    uint globalTid = gid.x * 256 + tid;
    if (globalTid == 0u)
    {
        uint4 st = InQuantileStateUAV[(OpCBV.stateOffsetBlocks << 1) & 0x3FFFFFFEu];
        gs_ThresholdU8 = st.x; gs_EqQuota = st.y;
        gs_EqTaken     = st.z; gs_WriteCursor = st.w;
    }
    GroupMemoryBarrierWithGroupSync();

    // [0x00a4..0x0118] 计算有效元素数 (0..4) 并读取 2 个打包 U16 (4 个 U8)
    uint chunkIdx = OpCBV.chunkBase4 + globalTid;
    uint elemBase = chunkIdx * 4u;
    uint totalElems = ((OpCBV.numBlocks8 - (OpCBV.tailRem8 != 0u ? 1u : 0u)) << 3) | OpCBV.tailRem8;
    uint validCount = (elemBase < (OpCBV.numBlocks8 << 3)) ? clamp(totalElems - elemBase, 0u, 4u) : 0u;

    uint srcU16Idx = (OpCBV.srcU8OffsetBlocks << 3) + (chunkIdx << 1);
    uint pack0 = SrcPackedU8UAV[srcU16Idx + 0u];
    uint pack1 = SrcPackedU8UAV[srcU16Idx + 1u];
    uint dstBase = OpCBV.dstPairsOffsetBlocks << 3;

    // [0x011c..0x09ac] 显式展开 validCount == 4 / 3 / 2 / 1 路径（逆序提取高/低字节）
    if (validCount >= 4u) TestAndEmitU8(elemBase + 3u, (pack1 >> 8) & 0xFFu, dstBase);
    if (validCount >= 3u) TestAndEmitU8(elemBase + 2u,  pack1       & 0xFFu, dstBase);
    if (validCount >= 2u) TestAndEmitU8(elemBase + 1u, (pack0 >> 8) & 0xFFu, dstBase);
    if (validCount >= 1u) TestAndEmitU8(elemBase + 0u,  pack0       & 0xFFu, dstBase);

    // [0x09ac..0x0a2c] 同步后线程 0 写回最新平局计数与写指针
    GroupMemoryBarrierWithGroupSync();
    if (globalTid == 0u)
    {
        uint stBase = OpCBV.stateOffsetBlocks << 3;
        OutStateUAV[stBase | 2u] = uint16_t(gs_EqTaken);
        OutStateUAV[stBase | 3u] = uint16_t(gs_WriteCursor);
    }
}
```

---

### 5.5 `compute_graph_ops:CS_MatMulOperation_fa9bd3f1_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x1448`（937 insns） | 线程组 `[numthreads(16, 16, 1)]`（4x Wave64） | LDS **`16,384B` (16 KB)** | 常量池 `0B`
- **资源表映射 (`slot=0`, `s4`)**：
  - `+0x00` (`reg=1`): **MatrixAUAV** (`M x K` FP16 行主序)
  - `+0x20` (`reg=2`): **MatrixBUAV** (`K x N` FP16 行主序)
  - `+0x40` (`reg=6`): **MatrixCUAV** (`M x N` FP16 行主序，**原地累加写回 `C += A * B`**)
  - `+0x60` (`reg=9`): **OpCBV**：
    `+0x00 = cOffsetBlocks`, `+0x04 = aOffsetBlocks`, `+0x08 = bOffsetBlocks`, `+0x10 = M (s56)`, `+0x14 = K (s57)`, `+0x18 = N (s58)`, `+0x1c = kSliceIndex (s59)`

#### 核心微架构拆解：`64x64x64` 全对称 FP16 LDS 分块 + Split-K + `4x4` 寄存器微瓦片

1. **瓦片几何与 Split-K 并行切片 (`[0x0018..0x0164]`)**：
   - **输出块大小**：`BM = 64`, `BN = 64`（`row0 = gid.x * 64 + tid.y * 4`, `col0 = gid.y * 64 + tid.x * 4`）。
   - **线程寄存器微瓦片（Register Blocking）**：`16 x 16 = 256` 线程，每线程持有 **16 个独立 FP16 累加寄存器**（`v3..v10, v12, v21, v31..v36`），负责 `4 x 4` 子块。
   - **Split-K 切片**：每个 `kSliceIndex` 负责 K 维度的 **256 宽切片** `kStart = kSliceIndex * 256`, `kEnd = min(kStart + 256, K)`；外循环以 **`BK = 64`** 步进（最多 4 轮 LDS 装载）。若 `kStart >= kEnd` 直接跳至 `L_0f78` 清零累加器。
2. **16 KB 双 LDS 瓦片布局与边界零填充 (`[0x0168..0x0978]`)**：
   - **LDS Tile B (`0x0000..0x1FFF`, 8 KB)**：存放 `64 x 64` FP16（每行 128B），每线程加载 4 行 x 4 列 = 16 个元素，行越界（`k >= K`）或列越界（`col0 >= N`）时填 `0.0h`。
   - **LDS Tile A (`0x2000..0x3FFF`, 8 KB)**：存放 `64 x 64` FP16（每行 128B），每线程加载 4 行 x 4 列，且在 K 维尾部展开精确的 `min(4, K - colA) = 4 / 3 / 2 / 1` 逐元素防越界加载并零填充。
3. **2x 展开 8-K 微内核与 `v_perm_b32` 偶奇交错打包 FMA (`[0x0980..0x0f58]`)**：
   - 内循环 `s9 = 0, 2, ..., 14`（共 8 轮，每轮处理 `8` 个 K 步 = 2 组 `4-K` 子步）。
   - 每组 `4-K` 子步从 `LDS_B` 读入 4 行 x 4 列，用 `v_perm_b32(..., 0x01000504)` 和 `0x03020706` 在寄存器内零成本转置并按偶/奇索引拆成 `B_even = (B[k+0,c], B[k+2,c])` 与 `B_odd = (B[k+1,c], B[k+3,c])`；对 `LDS_A` 的 4 行同样拆为 `A_even = (A[r,k+0], A[r,k+2])` 与 `A_odd = (A[r,k+1], A[r,k+3])`。
   - 每个微瓦片元素仅需 **1 条 `v_pk_mul_f16` + 1 条 `v_pk_fma_f16` + 1 条 `v_add_f16_sdwa` + 1 条 `v_add_f16`** 即可完成 4 次 FP16 乘累加，跑满 RDNA2 双倍速率 Packed FP16 吞吐。
4. **融合偏置/Split-K 原地累加写回 (`[0x0fd0..0x1448]`)**：
   - 展开 4 行 x 4 列逐元素边界测试（`row < M && col < N`），对每个有效输出执行 `C[row, col] = C[row, col] + accum[r][c]`；这使得上层计算图只需在 MatMul 之前将 Bias 广播填进 C 即可原生实现 **Fused `C = A * B + Bias`**，同时支持串行 Split-K 切片累加。

```hlsl
// compute_graph_ops:CS_MatMulOperation_fa9bd3f1_Wrapped
groupshared uint2 gs_TileB[64][16]; // LDS[0x0000..0x1FFF]: 64x64 FP16 (每行 16 x half4 = 128B)
groupshared uint2 gs_TileA[64][16]; // LDS[0x2000..0x3FFF]: 64x64 FP16 (每行 16 x half4 = 128B)

[numthreads(16, 16, 1)]
void CS_MatMulOperation(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0164] 计算 Split-K 区间 [kStart, kEnd) 与线程 4x4 输出坐标
    uint kStart = OpCBV.kSliceIndex * 256u;
    uint kEnd   = min(kStart + 256u, OpCBV.K);
    uint row0   = gid.x * 64u + tid.y * 4u;
    uint col0   = gid.y * 64u + tid.x * 4u;
    uint baseA  = OpCBV.aOffsetBlocks << 3;
    uint baseB  = OpCBV.bOffsetBlocks << 3;

    min16float acc[4][4] = { {0,0,0,0}, {0,0,0,0}, {0,0,0,0}, {0,0,0,0} };

    // [0x0168..0x0f70] 外循环沿 K 维度按 BK = 64 分块推进
    for (uint kBase = kStart; kBase < kEnd; kBase += 64u)
    {
        // [0x0168..0x0754] 加载 64x64 Tile A (每线程 4 行 x 4 列，带 K 维 4/3/2/1 精确尾裁剪)
        uint aCol = kBase + tid.x * 4u;
        [unroll] for (uint r = 0u; r < 4u; ++r)
        {
            min16float4 vA = 0.0h;
            if ((row0 + r) < OpCBV.M && aCol < OpCBV.K)
            {
                uint rem = min(4u, OpCBV.K - aCol);
                uint idx = baseA + (row0 + r) * OpCBV.K + aCol;
                if (rem >= 1u) vA.x = MatrixAUAV[idx + 0u];
                if (rem >= 2u) vA.y = MatrixAUAV[idx + 1u];
                if (rem >= 3u) vA.z = MatrixAUAV[idx + 2u];
                if (rem >= 4u) vA.w = MatrixAUAV[idx + 3u];
            }
            gs_TileA[tid.y * 4u + r][tid.x] = PackHalf4(vA);
        }

        // [0x0758..0x0978] 加载 64x64 Tile B (每线程 4 行 x 4 列) 并同步
        uint bRow = kBase + tid.y * 4u;
        [unroll] for (uint r = 0u; r < 4u; ++r)
        {
            min16float4 vB = 0.0h;
            if ((bRow + r) < OpCBV.K && col0 < OpCBV.N)
            {
                uint idx = baseB + (bRow + r) * OpCBV.N + col0;
                vB = min16float4(MatrixBUAV[idx+0], MatrixBUAV[idx+1],
                                 MatrixBUAV[idx+2], MatrixBUAV[idx+3]);
            }
            gs_TileB[tid.y * 4u + r][tid.x] = PackHalf4(vB);
        }
        GroupMemoryBarrierWithGroupSync();

        // [0x0980..0x0f58] 内循环 8 轮 x 8-K (2x 展开 4-K Packed FP16 外积累加)
        for (uint kb = 0u; kb < 16u; kb += 2u)
        {
            [unroll] for (uint sub = 0u; sub < 2u; ++sub)
            {
                uint kOff = (kb + sub) * 4u;
                // 从 gs_TileB[kOff..kOff+3][tid.x] 读取 4x4 并按列转置为 (even, odd) 对
                min16float4 bRow0 = UnpackHalf4(gs_TileB[kOff + 0u][tid.x]);
                min16float4 bRow1 = UnpackHalf4(gs_TileB[kOff + 1u][tid.x]);
                min16float4 bRow2 = UnpackHalf4(gs_TileB[kOff + 2u][tid.x]);
                min16float4 bRow3 = UnpackHalf4(gs_TileB[kOff + 3u][tid.x]);

                [unroll] for (uint r = 0u; r < 4u; ++r)
                {
                    min16float4 a = UnpackHalf4(gs_TileA[tid.y * 4u + r][kb + sub]);
                    min16float2 aEven = min16float2(a.x, a.z);
                    min16float2 aOdd  = min16float2(a.y, a.w);
                    [unroll] for (uint c = 0u; c < 4u; ++c)
                    {
                        min16float2 bEven = min16float2(bRow0[c], bRow2[c]);
                        min16float2 bOdd  = min16float2(bRow1[c], bRow3[c]);
                        min16float2 prod  = aOdd * bOdd + aEven * bEven;
                        acc[r][c] += prod.x + prod.y;
                    }
                }
            }
        }
        GroupMemoryBarrierWithGroupSync();
    }

    // [0x0fd0..0x1448] 带严格 M/N 边界检查的原地累加写回: C[row, col] += acc
    uint baseC = OpCBV.cOffsetBlocks << 3;
    [unroll] for (uint r = 0u; r < 4u; ++r)
    {
        if ((row0 + r) < OpCBV.M && col0 < OpCBV.N)
        {
            uint rowBase = baseC + (row0 + r) * OpCBV.N + col0;
            [unroll] for (uint c = 0u; c < 4u; ++c)
            {
                if ((col0 + c) < OpCBV.N)
                {
                    MatrixCUAV[rowBase + c] = MatrixCUAV[rowBase + c] + acc[r][c];
                }
            }
        }
    }
}
```
