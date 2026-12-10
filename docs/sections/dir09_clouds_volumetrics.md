# 方向 9：体积云、多散射缓存、时间分片密度阴影与分级局域光体积散射（`scattering_transmittance_system`）

本章节对 RAGE 9（GTA VI）大气散射与透射子系统 `scattering_transmittance_system` 中的全部 7 个 RDNA2 Compute Shader 进行了逐条汇编反编译与数学还原（合计 12,696 条指令、0 条未解码坏指令、588 字节嵌入式常量池）。7 个核完整覆盖了从宏观行星体积云场生成、时间分片多散射缓存、线性化体积云密度阴影图、世界空间/视锥分簇雾体构建、全分辨率棋盘时空重建与远景海面/卷云解析合成、分级局域光双区间体积步进，直至屏幕空间热浪折射与多尺度漫反射内散射后处理的端到端管线。

---

## 9.1 全局管线拓扑与公共底层机制

![图 19 · 体积云物理散射 LUT 与聚光灯双区间体积步进](../figures/fig19_clouds_mie_glory_and_dsm.svg)

### 9.1.1 七大计算核总览

| 序号 | Shader 名称 | Wave / 线程组 | 指令数 | 常量池 | 核心职责 |
| :--- | :--- | :--- | ---: | ---: | :--- |
| 1 | `CS_CloudDensityField_3821bb39` | Wave64 / `4x4x4` | 351 | 32B | 2D 云图 + 高度剖面 LUT 生成 4 通道 3D 云密度场，并对每通道独立执行 5-tap 对角均值平滑 |
| 2 | `CS_CloudMultiScatteringCache_TimeSliced_bc6ea203` | Wave64 / `4x4x4` | 1,433 | 0B | `2x2x2` 时间分片 3D 多散射体素缓存：8 方向 Hammersley 球面射线步进 + Wave64 无屏障 LDS 归约 + 16 源云内闪电散射 |
| 3 | `CS_DensityShadowMapTimeSlice2x2_7a7c304b` | Wave32 / `8x8` | 459 | 0B | `2x2` 时间分片 2D 云密度阴影图：沿太阳光步进并压缩为 3 参数分段线性光学厚度剖面 `(z_front*sigma_bar, sigma_bar, tau_max)` |
| 4 | `CS_WorldSpaceFogVolumeClusters_044ebe89` | Wave64 / `4x4x4` | 467 | 0B | 世界空间 3D 雾体簇剔除（最多 64 个雾体）：锥台变形盒 8 顶点 3 轴 SAT 与二次求根反变换椭球判定，输出双 32-bit 掩码 |
| 5 | `CS_ApplyDiffusionInScattering_HeatHaze_4d282595` | Wave64 / `8x8` | 568 | 0B | 4 通道深度门控热浪折射（球面角多图层扰动 + TAA 运动矢量补偿 + 5-tap Catmull-Rom 重采样）与蓝噪声双尺度扩散内散射合成 |
| 6 | `CS_ReconstructRaymarch_High_66f3d2a0` | Wave32 / `8x8` | 3,158 | 432B | 半分辨率 Raymarch 全分辨率重建：2KB LDS 瓦片缓存 + 17+8 奇偶棋盘双边滤波 + 5-tap 深度/透射率感知 Catmull-Rom 时域重投影 + 天空卷云双瓣 HG + 远景海面 SH/Beckmann-Smith BRDF |
| 7 | `CS_GatherRaymarchedLocalLightsClassified0_0f05597d` | Wave32 / `8x4` | 6,260 | 124B | 间接瓦片 Wave32 局域光体积步进：384 光源 DPP 波前归约、4 类光源解析求交（聚光双区间）、10 点自适应步数、160 雾体簇 + 8 相位 3D 噪声、2D/Cube 阴影与投影贴图、Girard 球面超角面光源、`1/9` 稀疏 68 层 3D Froxel 回写 |

### 9.1.2 核间数据流与共享常量缓冲区契约

```text
[2D 云覆盖图 reg280/281 + 剖面 LUT reg296]
       |
       v  (Shader 1: CS_CloudDensityField)
[3D 云密度场 UAV reg44 -> SRV reg288 (s4+0x340)]
       +---------------------------------------+
       |                                       |
       v  (Shader 2: TimeSliced 2x2x2)         v  (Shader 3: TimeSlice 2x2)
[3D 多散射缓存 UAV reg45..48]            [2D 云密度阴影图 UAV reg20 -> SRV reg33 (s4+0x800)]
       |                                       |
       |                                       +-------------------+
       v                                                           v
[半分辨率体积步进 (外部核) + Shader 7: 局域光体积散射 + 运动矢量] ---> [Shader 6: 全分辨率时空重建 & 天空/海面解析合成]
       ^                                                           |
       | (s4+0x740 3D 32x6 视锥雾体簇 & s4+0xc80 FogVolumeCB)      v
[Shader 4: 世界空间雾体簇 (FogVolumeCB+0x5a20, 64 卷)]       [Shader 5: 扩散内散射 + 屏幕空间热浪折射 -> 最终 HDR]
```

跨 7 个核反复出现的共享根表槽位（`slot=0` 存于 `s4`，`slot=1` 存于 `s5`；描述符偏移 `byte_off = tbl_off * 4`）：
- `CB[s4+0xca0]`（`reg=11`）：大气/云/体积全局主常量缓冲区。其中 `0x350` 为云散射系数 RGB、`0x3b0` 为云消光系数 RGB、`0x3e0..0x3f0` 为行星云层底高/顶高/倒厚度/世界 UV 缩放、`0x7b0..0x7cf` 与 `0x960` 为双频 3D Worley 噪声风移与频率、`0x918` 为行星半径、`0x950..0x95f` 为云边缘重映射参数、`0x96c` 为渲染特性标志位（`bit 5 = 32` 控制是否绕过软件 `R9G9B9E5` 压缩直接写浮点 UAV）、`0xba0/0xc10/0xc80/0xcf0` 为 4 层云甲板结构数组（步长 `0x70 = 112B`）。
- `CB[s4+0xc80]`（`reg=12`）：雾体全局常量缓冲区。前 `0x0020..0x5a1f` 存放 160 个相机视锥雾体（`160 * 144B = 0x5a00`），供 Shader 7 的 32x6 视锥雾体簇读取；`0x5a20` 为世界空间雾体头部，`0x5a30` 起存放最多 64 个世界空间持久雾体（步长同样为 `9 * 16B = 144B`），供 Shader 4 剔除。
- `SRV[s4+0x0c0]`（`reg=90`, stride 16B）：预曝光倍率缓冲区（`+0x00` 逆预曝光、`+0x04` 或 `+0x0c` 预曝光乘子、`+0x08` 环境光/缓存缩放因子）。
- `SRV[s4+0x100]`（`reg=12`, stride 2044B）与 `SRV[s4+0x120]`（`reg=13`, stride 2048B）：每帧场景/天气/相机全局结构缓冲（例如 `s4+0x100` 的 `0x240/0x250` 存放指数 Froxel Z 分布参数，`0x258` 存放行星中心 XY；`s4+0x120` 的 `0x5f0` 存放帧序号，`0x6d0` 为云阴影最小裁剪高度，`0x6dc` 为地雾最大高度）。

### 9.1.3 立即采样器描述符与无指令软件 `R9G9B9E5_SHAREDEXP` 编码

所有 7 个核均以内联 SGPR 常量直接构造 RDNA2 `SQ_IMG_SAMP_WORD0..3`（`MAX_LOD = 12.0` 对应 `WORD1 = 0x00c00000`）：

| `WORD0` | `WORD2` | 寻址模式 `(X, Y, Z)` | 滤波 `(Mag, Min, Mip)` | 比较模式 | 典型用途 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `0x0000` | `0x14500000` | `WRAP, WRAP, WRAP` | `LINEAR, LINEAR, POINT` | `NEVER` | 2D 云图、热浪噪声、3D 噪声（`lz`） |
| `0x0092` | `0x14500000` | `CLAMP_EDGE` x3 | `LINEAR, LINEAR, POINT` | `NEVER` | 云剖面 LUT、Mie 相函数 LUT、1D 透射 LUT、Catmull-Rom |
| `0x0180` | `0x14500000` | `WRAP, WRAP, CLAMP_BORDER` | `LINEAR, LINEAR, POINT` | `NEVER` | 3D 云密度场与 3D 多散射缓存（水平平铺、高度截零） |
| `0x0000` | `0x18500000` | `WRAP, WRAP, WRAP` | `LINEAR, LINEAR, LINEAR` | `NEVER` | 3D 侵蚀噪声带显式 LOD（`image_sample_l`）、天空反射 |
| `0x0092` | `0x18500000` | `CLAMP_EDGE` x3 | `LINEAR, LINEAR, LINEAR` | `NEVER` | 3D Froxel、投影 Cookie/IES、2D 卷云 |
| `0x01b6` | `0x18500000` | `CLAMP_BORDER` x3 | `LINEAR, LINEAR, LINEAR` | `NEVER` | 聚光投影 Cookie 4-tap 边界清零、地雾高度图 |
| `0x0092` | `0x14000000` (`s_brev_b32 40`) | `CLAMP_EDGE` x3 | `POINT, POINT, POINT` | `NEVER` | `image_gather4_lz` 深度与历史透射率采样 |
| `0x3092` | `0x18500000` | `CLAMP_EDGE` x3 | `LINEAR, LINEAR, LINEAR` | `LEQUAL` | 局域光 2D/CubeArray PCF 硬件比较阴影（`image_sample_c_lz`） |

在 Shader 2（`[0x1e18..0x1f60]`）、Shader 5（`[0x0c54..0x0ce4]`）和 Shader 6（`[0x432c..0x44e4]`）中，当 `CB[s4+0xca0][0x96c] & 32 == 0` 时，均使用同一套 13 指令无分支浮点对齐技巧将线性 HDR RGB 打包为 `DXGI_FORMAT_R9G9B9E5_SHAREDEXP`（利用 IEEE-754 加法自动对阶并舍入至低 9 位尾数，左移 9/18 位时高位指数自然移出 32 位边界）：

```hlsl
// [Shader 2: 0x1e54..0x1f40] / [Shader 5: 0x0c54..0x0ce0] / [Shader 6: 0x432c..0x44c4]
uint PackRGB9E5_RAGE9(float3 rgb) {
    float3 c = clamp(rgb, 0.0f, 65408.0f);                 // 0x477f8000 = 511 * 2^7
    float m  = max(max(1.5258789e-5f, c.r), max(c.g, c.b));// 0x37800000 = 2^-16
    uint eBiasU = (asuint(m) + 0x07804000u) & 0x7f800000u; // 指数 +15 并加 1<<14 舍入
    float eBiasF = asfloat(eBiasU);
    uint r = asuint(c.r + eBiasF) & 0x1ffu;
    uint g = asuint(c.g + eBiasF) << 9u;                   // bit[22:9] 全 0, bit[31:23] 移出
    uint e = (eBiasU << 4u) + 0x10000000u;                 // 0x10000000 = s_brev_b32(8) = 2<<27
    uint b = (asuint(c.b + eBiasF) << 18u) | e;
    return b | g | r;
}
```

---

## 9.2 Shader 1：`CS_CloudDensityField_3821bb39_Wrapped`

- **文件与规模**：351 条指令（`0x0000..0x0788`），Wave64，`4x4x4` 线程组（`v0=(s6<<2)+tid.x`, `v1=(s7<<2)+tid.y`, `v2=(s8<<2)+tid.z`，`[0x0020..0x0030]`），32B 嵌入式常量池。
- **资源绑定**：
  - `SRV[s4+0x880]`（`reg=280`, `s[20:27]`）：2D 云层主覆盖图 RGBA（通道 0/1 合并低云、通道 2 中云、通道 3 低半区高云）。
  - `SRV[s4+0x760]`（`reg=281`, `s[72:79]`）：2D 云层扩展覆盖图 R（高半区第 4 通道云）。
  - `SRV[s4+0x7c0]`（`reg=296`, `s[4:11]`）：2D 高度剖面 LUT `(coverage, h_norm) -> RGBA`。
  - `CB[s4+0xca0]`（`reg=11`, `s[36:39]`）：`0x8e4..0x8ef` 为 3D 目标分辨率 `uint3(W, H, D)`；`0xb18..0xb1f` 为高度剪切斜率 `float2(shearX, shearY)`；`0xbc4, 0xc34, 0xca4, 0xd14`（步长 `0x70 = 112B`）为 4 个云层通道各自的水平模糊半径 `blurRadius[0..3]`。
  - `UAV[s5+0x000]`（`reg=44`, `s[12:19]`）：3D 云密度场输出纹理（`dmask:0xf`）。

### 9.2.1 32 字节嵌入式常量池精确解码

在 `[0x0264..0x0270]` 通过 `s_getpc_b64 s[40:41]; s_add_u32 s40, s40, 0x528` 定位常量池基址 `0x0268 + 0x528 = 0x0790`（紧接 `0x0788: s_endpgm` 之后）。全 8 个 DWORD 为 4 组 `int2` 对角采样偏移：

| 偏移 | 原始 HEX | 解码类型与数值 (`int2`) | 几何含义 |
| :--- | :--- | :--- | :--- |
| `+0x00..+0x07` | `0x00000001, 0x00000001` | `(+1, +1)` | 右上对角邻域 |
| `+0x08..+0x0f` | `0xffffffff, 0x00000001` | `(-1, +1)` | 左上对角邻域 |
| `+0x10..+0x17` | `0xffffffff, 0xffffffff` | `(-1, -1)` | 左下对角邻域 |
| `+0x18..+0x1f` | `0x00000001, 0xffffffff` | `(+1, -1)` | 右下对角邻域 |

### 9.2.2 算法流程与完整伪代码还原

1. **体素中心 UV 与风切变偏移（`[0x0048..0x00c0]`）**：计算归一化体素坐标 `h = (z + 0.5) / D`（`v23`）以及带高度斜切（cloud shear）的 2D 采样坐标 `uv = ((x+0.5)/W, (y+0.5)/H) + shearXY * h`（`v4, v5`）。
2. **5 通道云图到 4 通道高度剖面 LUT 映射（`[0x00c4..0x0238]`）**：采样主覆盖图 `c0 = saturate(tex2D(map0, uv))` 与扩展图 `c1 = saturate(tex2D(map1, uv).r)`。利用 LUT 映射出 4 个密度通道：
   - 通道 0（`v8`）：若 `c0.r > 0 || c0.g > 0`，取 `max(LUT(c0.r, h).r, LUT(c0.g, h).g)`，实现两类低层云（如积云与层云）的取大融合；
   - 通道 1（`v10`）：若 `c0.b > 0`，取 `LUT(c0.b, h).b`；
   - 通道 2/3（`v11, v12`）：以 `h < 0.5`（`[0x019c]`）将 LUT 的 `.a` 通道按高度一分为二——下半区（`h < 0.5`）用 `c0.a` 填充通道 2 且通道 3 置 0；上半区（`h >= 0.5`）用 `c1.r` 填充通道 3 且通道 2 置 0。
3. **逐通道条件 5-tap 对角盒式平滑（`[0x023c..0x0768]`）**：外循环 `ch = 0..3`（`s57`），读取 `blurRadius[ch]`（`0xbc4 + ch * 0x70`）。若 `blurRadius[ch] <= 0` 则直接跳过（`[0x0298..0x02a0]`）；否则展开 2 次内循环（`s58 = 0, 2`，每次同时采样 `cpool[s58]` 与 `cpool[s58+1]` 两个对角偏移），以步长 `(dx, dy) * blurRadius[ch] * (1/W, 1/H)` 重复上述 5-to-4 LUT 评估并仅累加到当前通道 `ch`，最后乘以 `0.2f`（`0x3e4ccccd`，即 `1/5`，`[0x0738]`）完成中心 + 4 对角 5 点均值滤波，写入 3D UAV（`[0x077c]`）。

```hlsl
// [0x0000..0x0784] CS_CloudDensityField (4x4x4, Wave64)
static const int2 kDiagOffsets[4] = { {1,1}, {-1,1}, {-1,-1}, {1,-1} }; // cpool +0x00..+0x1f

float4 EvalCloudProfile4(float2 uv, float h) { // [0x00c4..0x0238] & [0x0328..0x04a0]
    float4 m0 = saturate(TexCloudMap0.SampleLevel(SampWrapLin, uv, 0)); // s4+0x880
    float  m1 = saturate(TexCloudMap1.SampleLevel(SampWrapLin, uv, 0).r); // s4+0x760
    float4 outD = 0;
    if (m0.r > 0 || m0.g > 0) { // [0x0104..0x015c]
        float a = TexProfileLUT.SampleLevel(SampClampLin, float2(m0.r, h), 0).r; // s4+0x7c0
        float b = TexProfileLUT.SampleLevel(SampClampLin, float2(m0.g, h), 0).g;
        outD.x = max(a, b);
    }
    if (m0.b > 0)               // [0x0168..0x0198]
        outD.y = TexProfileLUT.SampleLevel(SampClampLin, float2(m0.b, h), 0).b;
    if (h < 0.5f) {             // [0x019c..0x01ec]
        if (m0.a > 0) outD.z = TexProfileLUT.SampleLevel(SampClampLin, float2(m0.a, h), 0).a;
    } else {                    // [0x01ec..0x0238]
        if (m1   > 0) outD.w = TexProfileLUT.SampleLevel(SampClampLin, float2(m1,   h), 0).a;
    }
    return outD;
}

[numthreads(4, 4, 4)]
void CS_CloudDensityField(uint3 tid : SV_DispatchThreadID) {
    uint3 dim = CB_Atmo.CloudFieldDim;          // CB+0x8e4
    float2 shear = CB_Atmo.CloudShearXY;        // CB+0xb18
    float h = (tid.z + 0.5f) / dim.z;
    float2 invWH = 1.0f / float2(dim.xy);
    float2 uv = (tid.xy + 0.5f) * invWH + shear * h; // [0x00a8..0x00b8]
    float4 res = EvalCloudProfile4(uv, h);

    float blurR[4] = { CB_Atmo.Deck[0].BlurR, CB_Atmo.Deck[1].BlurR,
                       CB_Atmo.Deck[2].BlurR, CB_Atmo.Deck[3].BlurR }; // 0xbc4/0xc34/0xca4/0xd14
    for (uint ch = 0; ch < 4; ++ch) {           // [0x0280..0x0768]
        float r = blurR[ch];
        if (r <= 0.0f) continue;
        float acc = res[ch];
        for (uint k = 0; k < 4; ++k) {          // [0x02d0..0x0734] (2x unrolled)
            float2 suv = uv + float2(kDiagOffsets[k]) * r * invWH;
            acc += EvalCloudProfile4(suv, h)[ch];
        }
        res[ch] = acc * 0.2f;                   // [0x0738] 0x3e4ccccd = 1/5
    }
    UAV_CloudDensityField[tid] = res;           // [0x077c] s5+0x000
}
```

---

## 9.3 Shader 2：`CS_CloudMultiScatteringCache_TimeSliced_bc6ea203_Wrapped`

- **文件与规模**：1,433 条指令（`0x0000..0x1f74`），Wave64，`4x4x4` 线程组（`s6` 为 bindless heap，组索引在 `s7, s8, s9`，`[0x000c..0x0034]`），0B 常量池，768B LDS（`64 * 12B`）。
- **核心架构**：该核在 3D 多散射缓存体素网格上执行 **`2x2x2` 时间分片 + 每体素 8 方向球面多重散射积分**。一个 `4x4x4` 线程组包含 8 个 `2x2x2` 子块，每个子块的 8 个线程共享同一个当前帧待更新的体素坐标 `activeVoxel`，各自沿 1 条 Hammersley 球面射线步进求取入射辐射度，随后写入 LDS 并由唯一坐标匹配的线程对 8 方向取平均，再叠加历史帧时间混合以及最多 16 个云内闪电点光源的局部体散射，最终输出双 3D 缓存（无闪电基础多散射 + 含闪电多散射）。

### 9.3.1 逐阶段反编译细节

1. **`2x2x2` 时间分片坐标解码与空体素早退（`[0x003c..0x01b0]`）**：
   - 读取时间分片索引 `slice = CB[s4+0xca0][0x910]`（范围 `0..7`），解码为 3 位偏移 `(sx, sy, sz) = (slice >> 2, (slice >> 1) & 1, slice & 1)`（`[0x008c..0x00bc]`），与 `(tid & ~1)` 相加得到本 `2x2x2` 子块本帧要更新的目标体素 `activeVoxel = (v13, v14, v15)`。
   - 用 `activeVoxel` 采样 3D 云密度场 `SRV[s4+0x340]`（`[0x012c]`），同时用当前线程自身坐标 `tid` 采样一份（`[0x0168]`，供后续闪电阶段判断当前体素是否存在云）。若 `activeVoxel` 的 4 通道密度全为 `<= 0`，则跳过整个多散射光线步进（`[0x0178..0x01b0]`，直接跳至 `L_191c` 写 0 到 LDS）。
2. **8 方向 Hammersley 球面射线生成与行星大气层/地面求交（`[0x01b4..0x04c8]`）**：
   - 子块内方向编号 `dirIdx = ((tid.x & 1) << 2) | ((tid.y & 1) << 1) | (tid.z & 1)`（`0..7`，`[0x01bc..0x01e8]`）。
   - 球面均匀映射（Hammersley 序列）：
     $$\cos\theta = 1 - \frac{2(\text{dirIdx} + 0.5)}{N_{\text{dirs}}},\quad \phi = 2\pi \cdot \text{bitrev32}(\text{dirIdx}) \cdot 2^{-32}$$
     其中 `N_dirs = CB[s4+0xca0][0x900]`（`8`），`0x2f800000 = 2^-32`（`[0x01f0..0x0270]`，RDNA2 `v_sin_f32`/`v_cos_f32` 输入以圈数为单位，直接取 `fract(bitrev32 * 2^-32)`）。
   - 求解射线与**云顶球面**（半径 `R_planet + cloudTop`，`[0x0278..0x0324]`）及**行星地表球面**（`CB[s4+0xc60]+0x20` 处以公里为单位，乘以 `0.001` 求解后再乘 `1000.0` 还原为米，`[0x0328..0x03ec]`）的交点，将最大步进距离 `tMax` 截断在 `min(2000.0f, CB[s4+0xca0][0x808])`（`0x44fa0000 = 2000f`，`[0x0424..0x04ac]`）。
3. **2D Mie 相函数 LUT 预计算与步长划分（`[0x04cc..0x0688]`）**：
   - 计算当前方向 `dir` 与太阳方向 `sunDir = CB[s4+0xca0][0x490..0x49b]` 的夹角 `theta = acos(clamp(dot(dir, sunDir), -1, 1))`（Abramowitz-Stegun 三次多项式近似：`c0=1.570729, c1=-0.2121144, c2=0.074261, c3=-0.0187293`，`[0x056c..0x05e0]`）。
   - 构造两组 LUT 坐标采样 `SRV[s4+0x440]`（2D 实测水滴 Mie 相函数纹理）：
     - **窄角前向光晕/后向宝光柱（Glory/Corona）**：`u_narrow = (cosTheta > 0) ? 0.4375f : 0.5625f`（`7/16` 与 `9/16`），`v_narrow = saturate(acos(|cosTheta|) * (9/pi))`（`0x403758b4 = 2.864789 = 9/pi`，将 `[0°, 20°]` 与 `[160°, 180°]` 展开到完整 `[0, 1]` 纹理高度！），按 `cosTheta > 0` 分别乘以 `CB[0x470]` 或 `CB[0x474]` 增益（`[0x05fc..0x066c]`）。
     - **主散射角 / 云虹柱（Cloudbow）**：`v_wide = saturate((theta - pi/6) * (6/pi))`（`0xbf060a92 = -pi/6`, `0x3ff47645 = 6/pi`，映射 `[30°, 60°]` -> `[0, 1]`），在步进循环内结合云滴粒径参数 `u = 0.3125 * dropletParam`（`5/16`）采样（`[0x0e90..0x0ec0]`）。
   - 自适应步长：`nSteps = max(1.0, round(tMax * 0.004))`（即约每 `250m` 一步，`0x3b83126f = 0.004f`），`dt = max(1e-6, tMax / nSteps)`（`[0x0660..0x0684]`）。
4. **外层主步进循环（`[0x0848..0x16dc]`，上限 `10000` 步 `0x270f`）**：
   - 在每步中点 `p = origin + dir * min(t + 0.5*dt, tMax)` 计算行星归一化高度 `h`。
   - **4 层云甲板密度 + 双频 3D Worley 侵蚀（`[0x08f8..0x0d58]`）**：读取 3D 云场 `SRV[s4+0x340]`，非零时以 `LOD=0` 采样双频 3D 噪声 `SRV[s4+0x300]`（解包到 `[-1, +1]`），对 4 个云层甲板（`0xba0/0xc10/0xc80/0xcf0`，每层 112B，在 `[0x0688..0x07ec]` 预计算各层插值差值并暂存于 `v84` 跨 lane 寄存器！）逐层计算高度重映射、噪声侵蚀、底部渐变 `saturate(32*h)` 及软边曲线，取 4 层 `max` 得标量密度 `d`，再乘以 `CB[0x350]` 得散射 `sigma_s`、乘以 `CB[0x3b0]` 得消光 `sigma_t`。
   - **大气 1D 透射率 LUT + 上一帧多散射缓存反馈（`[0x0d8c..0x0e68]`）**：以非线性高度坐标 `u = (0.000125 * p.z)^0.25`（即 `(z / 8000m)^0.25`，`0x3903126f = 1/8000`）采样 1D 天空太阳透射 LUT `SRV[s4+0xb20]` 乘以太阳色 `CB[0x450]` 和环境缩放 `SRV[s4+0x160][0x9c]`；同时若云密度 `> 0`，直接采样**上一帧 3D 多散射缓存 `SRV[s5+0x040]`**（递归多阶散射回灌！）。
   - **内层嵌套太阳阴影步进（`[0x0f18..0x14f0]`）**：自适应步数 `nSun = int(max(4.0, 4.0 * saturate(1 - 0.0002 * tMid) * sqrt(max(T_rgb))))`（近处最多 4 步，随距离与透射率平方根平滑衰减）；采用**二次递增步长** `dist_j = 500.0 * ((j + 0.5) / nSun)^2`（`0x43fa0000 = 500f`，近密远疏覆盖 500m 阴影路径！），在阴影路径上以 **`LOD = 2.0`** 采样 3D 噪声和阴影专用密度缩放 `s84/s86/s88/s90`（每甲板 `+0x60` 槽位，区别于主路径 `+0x64` 槽位！）计算太阳透射率 `T_sun`。
   - **多阶散射近似与能量守恒解析积分（`[0x14f4..0x16dc]`）**：
     - 对 `T_sun` 做阈值平滑重映射 `tRemap = saturate((T_sun - 0.01) / 0.99)`（`0x3f814afd = 1/0.99`），并用 `lerp(0.75, 1.0, tRemap)` 调制递归缓存能量，同时通过 `CB[0x820]` 与各向同性项 `1/(4*pi) * a + (1/pi) * b`（`0x3da2f983`, `0x3ea2f983`）混合主 Mie 相函数，形成双阶散射源项 `S_in`。
     - 步进累加采用标准 Frostbite 能量守恒解析积分：`L += T * (S_in * sigma_s + emission) * (1 - exp(-sigma_t * dt)) / max(1e-6, sigma_t)`，`T *= exp(-sigma_t * dt)`，当三通道 `T <= T_min`（`CB[0x418]`）时提前退出。
5. **远场背景封闭：地表反照率与双抛物面天空反射（`[0x16e0..0x1918]`）**：
   - 将残余透射率归一化后，若射线朝下（`dir.z < 0`，`[0x1760..0x1858]`），求交至 `z = 0` 平面，采样 2D 地面反照率图 `SRV[s5+0x060]`，叠加高度衰减 `saturate(2*(0.75 - h))` 与距离雾因子 `max(0.05, saturate(tGround * s6 + s7))` 模拟云底地面反光；
   - 若射线朝上（`dir.z >= 0`，`[0x185c..0x1908]`），将方向做**双抛物面映射** `uv = 0.5 + 0.5 * dir.xy / (1 + |dir.z|)`，以 `LOD = 4.0` 采样天空环境图 `SRV[s4+0x4e0]`，贡献天空漫反射散射。
6. **Wave64 无屏障 LDS 8 方向归约与时间混合（`[0x191c..0x1c44]`）**：
   - 所有 64 个线程将 8 方向结果写入 LDS（`offset = linearTid * 12B`，`[0x1980..0x1988]`）。因整个 `4x4x4` 线程组恰好构成 1 个 Wave64，只需 `s_waitcnt lgkmcnt(0)` 无需 `s_barrier` 即可跨子块安全读取。
   - 仅当前线程坐标恰好等于 `activeVoxel` 时（`[0x199c..0x1b8c]`），读取所在 `2x2x2` 子块全部 8 个槽位求和并除以 `N_dirs`；其余 7/8 未选中体素直接加载上一帧缓存 `SRV[s5+0x040]`（`[0x1b90..0x1bc8]`）。若时间混合系数 `blend = CB[0x8f0] > 0`，再与上一帧缓存做指数移动平均（`[0x1bdc..0x1c44]`）。
7. **最多 16 源云内闪电局部散射叠加与双输出（`[0x1c48..0x1f74]`）**：
   - 读取云内闪电源计数 `nBolt = min(CB[0xa1c], 16)`（`[0x1c58..0x1c64]`），闪电数组起始于 `CB[0x550]`（`85 << 4`，每源 16B：`fp16x2(x, y)` 打包于 `s0`、`z` 于 `s1`、`invRadiusSq` 于 `s2`、`intensity` 于 `s3`）。
   - 对每个闪电源累加（`[0x1cd0..0x1d70]`）：
     ```hlsl
     float d2 = dot(voxelPos - boltPos, voxelPos - boltPos);
     float atten = saturate(1.0f - (d2 + 50.0f) * bolt.invRangeSq);
     float denom = max(0.01f, 256.0001f - 255.0001f * atten);       // 0x43800003, 0xc37f0006
     float ext   = exp2(-0.0288539f * maxCloudDens * sqrt(d2));     // -0.02 / ln(2)
     boltAccum  += (atten / denom) * ((luma(amb) + 1.0f) * bolt.intensity * maxCloudDens)
                   * 0.04270575f * ext;                             // 0x3d2eec39
     ```
   - 用 `CB[0x540]` 闪电颜色调制 `boltAccum` 叠加至基础缓存，乘以预曝光 `SRV[s4+0x0c0][0x0c]`，根据 `CB[0x96c] & 32` 选择直接写浮点 3D UAV（`s5+0x80, s5+0xc0`）或经软件 `PackRGB9E5_RAGE9` 写入压缩 3D UAV（`s5+0xa0, s5+0xe0`）。

---

## 9.4 Shader 3：`CS_DensityShadowMapTimeSlice2x2_7a7c304b_Wrapped`

- **文件与规模**：459 条指令（`0x0000..0x09f0`），Wave32，`8x8` 线程组（经 `2x2` 时间分片覆盖 `16x16` 阴影像素），0B 常量池。
- **核心算法**：生成用于远景地形/海面（Shader 6）及云层自阴影的 **2D 线性化密度阴影图（Density Shadow Map, DSM）**。

### 9.4.1 逐段反编译与完整伪代码还原

1. **`2x2` 时间分片像素定位与太阳正交基构建（`[0x0000..0x0158]`）**：
   - 从 `CB[s4+0xca0][0x40c]` 读取 `sliceIdx`（`0..3`），构造像素坐标 `px = (tid.x << 1) | (sliceIdx & 1)`、`py = (tid.y << 1) | (sliceIdx >> 1)`（`[0x0060..0x00a4]`）。
   - 用 `CB[s4+0xca0][0x440]`（`invRes`）将 `(px+0.5, py+0.5)` 映射至 `[-1, 1]^2`（`ndc = 2 * invRes * (p + 0.5) - 1`）。
   - 从 `CB[s5+0x020][0x210..0x22f]` 读取太阳阴影投影矩阵的前两轴 `axisX, axisY`，按 `invLen = rsqrt(dot(axisX, axisX))` 归一化并叠加阴影中心 `CB[s4+0xca0][0x4e0..0x4eb]`（`v19, v4, v3`）形成世界空间阴影射线起点。
2. **云顶球面求交与蓝噪声步进抖动（`[0x0158..0x02cc]`）**：
   - 以太阳方向 `sunDir = CB[s5+0x020][0x230..0x23b]` 对云顶球面（半径 `CB[0x3ec]`, `s47`）求解二次交点 `tEntry = min(t0, t1)`（`[0x0158..0x01e0]`）；若无交点（`tEntry == -1.0`）直接跳至 `L_09d4` 输出全零。
   - 前进至云顶入口点 `P = origin + sunDir * tEntry`，采样 `64x64` 2D 蓝噪声数组 `SRV[s4+0x960]`（`[0x0288]`），按太阳倾角计算基础步长 `baseStep = 300.0f - 100.0f * |sunDir.z|`（`0x43960000 = 300f`, `0xc2c80000 = -100f`，太阳越低步长越大可达 300m，天顶时缩至 200m），并回退抖动 `P -= 0.25f * baseStep * fract(bn) * sunDir`（`[0x024c..0x02cc]`）。
3. **云底球面 + 地表平面裁剪与步进积分（`[0x02d4..0x09d0]`）**：
   - 求射线与云底球面（半径 `R_planet + cloudBottom`）的交点 `tExit`，若未击中云底球则取云顶球远交点 `max(t0, t1)`；若 `sunDir.z < 0`（向下），再以最小高度平面 `zMin = SRV[s4+0x120][0x6d0]` 裁剪 `tExit = min(tExit, (P.z - zMin) / max(1e-6, -sunDir.z))`，最后限制不超过 `CB[0x44c]`（`s3`）（`[0x0368..0x03bc]`）。
   - 步数 `N = max(2, int(tExit / baseStep))`，步长 `dt = tExit / N`。循环体 `[0x0458..0x09ac]` 以 **`LOD = 2.0`** 执行与 Shader 2 完全一致的 4 层云甲板密度评估（使用阴影密度槽 `0xc00, 0xc70, 0xce0, 0xd50`），并将 3 通道消光系数 `sigma_t` 合并为标量均值 `sigma_s = 0.33 * (sigma_t.r + sigma_t.g + sigma_t.b)`（`0x3ea8f5c3 = 0.33f`）。
   - **三参数分段线性光学厚度拟合（`[0x0914..0x09cc]`）**：
     - 累积最大通道透射率 `T_max *= max3(exp(-sigma_t * dt))`，当首次满足 `T_max < 0.99`（`0x3f7d70a4`）时锁存云前沿深度 `frontDist = tEntry + step * dt`（`v8`）。
     - 一旦记录了有效前沿（`frontDist != 0`），持续累加有效步数 `hitCount += 1`（`v9`）与标量消光和 `sigmaSum += sigma_s`（`v43`），直至步数耗尽或 `T_max <= 0.01`（`0x3c23d70a`）早退。
     - 最终计算平均消光系数 `meanSigma = (hitCount > 0) ? (sigmaSum / hitCount) : sigmaSum`（`v14`），并写出 2D UAV `SRV/UAV[s5+0x000]`：
       - **`R = meanSigma * frontDist`**（线性拟合截距项）
       - **`G = meanSigma`**（线性拟合斜率项）
       - **`B = lastRayDist * lastSigma`**（最大光学厚度截断上界）
       - **`A = 0.0`**

```hlsl
// [0x0000..0x09f0] CS_DensityShadowMapTimeSlice2x2 (8x8, Wave32, 2x2 TimeSliced)
[numthreads(8, 8, 1)]
void CS_DensityShadowMapTimeSlice2x2(uint2 tid : SV_DispatchThreadID) {
    uint slice = CB_Atmo.ShadowSliceIdx;                        // CB+0x40c (0..3)
    uint2 pix  = (tid << 1) | uint2(slice & 1, slice >> 1);     // [0x0060..0x00a4]
    float2 ndc = 2.0f * CB_Atmo.DSMInvRes * (float2(pix) + 0.5f) - 1.0f; // [0x00c4..0x00d8]

    float3 origin = CB_Atmo.DSMOrigin + ndc.x * normAxisX + ndc.y * normAxisY; // [0x00e0..0x0150]
    float3 sunDir = CB_DSM.SunDir;                              // CB_s5+0x230
    float2 hitTop = RaySphereIntersect(origin, sunDir, PlanetCenter, CB_Atmo.CloudTopRadius);
    float  tEntry = min(hitTop.x, hitTop.y);
    float4 outDSM = 0;

    if (tEntry != -1.0f) {                                      // [0x01f0..0x01f4]
        float3 P = origin + sunDir * tEntry;
        float baseStep = 300.0f - 100.0f * abs(sunDir.z);       // [0x026c]
        float bn = fract(TexBlueNoise64.Load(int3(modP & 63, 0)).r); // [0x0288..0x02a8]
        P -= (0.25f * baseStep * bn) * sunDir;                  // [0x02ac..0x02cc]

        if (P.z >= SceneGlobal.CloudShadowMinZ) {               // [0x0374] s4+0x120+0x6d0
            float2 hitBot = RaySphereIntersect(P, sunDir, PlanetCenter, PlanetRadius + CloudBottom);
            float tExit = (min(hitBot.x, hitBot.y) == -1.0f) ? max(hitTop.x, hitTop.y) : min(hitBot.x, hitBot.y);
            if (sunDir.z < 0.0f)
                tExit = min(tExit, (P.z - SceneGlobal.CloudShadowMinZ) / max(1e-6f, -sunDir.z));
            tExit = min(tExit, CB_Atmo.DSMMaxTraceDist);        // [0x03bc]

            int   N  = max(2, int(tExit / baseStep));           // [0x03f8..0x03fc]
            float dt = tExit / float(N);
            float frontDist = -1.0f, T_max = 1.0f, hitCnt = 0.0f, sigmaSum = 0.0f;
            float lastDist = 0.0f, lastSigma = 0.0f;

            for (int i = 0; i < N && T_max > 0.01f; ++i) {      // [0x0458..0x09ac]
                float3 sp = P + sunDir * (i * dt);
                float3 sigmaT = EvalCloud4DeckExtinction_LOD2(sp); // [0x04c8..0x0908]
                float3 stepT  = exp2(-1.442695f * dt * sigmaT); // [0x0914..0x0934]
                float  mT     = max(stepT.r, max(stepT.g, stepT.b));
                lastSigma = 0.33f * (sigmaT.r + sigmaT.g + sigmaT.b);
                lastDist  = i * dt;
                T_max    *= mT;
                if (frontDist < 0.0f && mT < 0.99f) frontDist = tEntry + lastDist; // [0x0920..0x0974]
                if (frontDist != 0.0f) { hitCnt += 1.0f; sigmaSum += lastSigma; }  // [0x0994..0x09a0]
            }
            float meanSigma = (hitCnt > 0.0f) ? (sigmaSum / hitCnt) : sigmaSum;
            outDSM = float4(meanSigma * frontDist, meanSigma, lastDist * lastSigma, 0.0f); // [0x09b4..0x09d0]
        } else {
            outDSM = float4(tEntry, 1.0f, 10000.0f, 0.0f);      // [0x0354..0x035c]
        }
    }
    UAV_CloudDSM[pix] = outDSM;                                 // [0x09e8] s5+0x000
}
```

---

## 9.5 Shader 4：`CS_WorldSpaceFogVolumeClusters_044ebe89_Wrapped`

- **文件与规模**：467 条指令（`0x0000..0x097c`），Wave64，`4x4x4` 线程组（`[0x0010..0x0030]`），0B 常量池。
- **资源绑定**：
  - `CB[s4+0xc80]`（`reg=12`, `s[24:27]`）：雾体常量缓冲区。`0x5a20` 为 4 元组头部 `(gridDim, worldExtent, numVolumes, _)`；`0x5a30 + i * 144`（`i * 9 * 16B`）起为世界空间雾体描述数组（与 Shader 7 的相机视锥 160 雾体共享完全相同的 144B 结构！）。
  - `SRV[s5+0x000]`（`reg=128`, stride `136 = 0x88`B, `s[28:31]`）：世界空间雾体辅助 OBB/锥台正交基缓冲（`+0x00` 中心、`+0x10` 轴 0、`+0x20` 轴 1、`+0x30` 64B 局部逆矩阵及 4 个锥台变形系数 `taper[4]`）。
  - `UAV[s5+0x020]`（`reg=17`, `s[16:23]`）：3D 世界空间雾体掩码簇（Z 轴翻倍：`z*2` 存雾体 `0..31` 位掩码，`z*2+1` 存雾体 `32..63` 位掩码，最多支持 64 个世界空间雾体）。

### 9.5.1 统一锥台变形盒 / 变形椭球几何数学模型

对 Shader 4（`[0x0108..0x08e0]`）与 Shader 7（`[0x2be0..0x2cd8]`）进行联立代数推导，可精确还原 RAGE 9 雾体的双形状解析变换。设标准单位空间坐标为 $(u_x, u_y, u_z) \in [-1, 1]^3$，变形参数为 `s12, s13, s14, s15`（分别记为 $k_{xz}, k_{yz}, k_{zy}, k_{xy}$），正向映射为：

$$x = u_x (1 + k_{xy} u_y + k_{xz} u_z),\qquad y = u_y (1 + k_{yz} u_z),\qquad z = u_z (1 + k_{zy} u_y)$$

在给定体素局部坐标 $(x, y, z)$ 时，联立后两式消去 $u_z = z / (1 + k_{zy} u_y)$，恰好得到 Shader 4 `[0x0850..0x08b8]` 与 Shader 7 `[0x2c4c..0x2c98]` 中的精确一元二次方程：

$$k_{zy} u_y^2 + (1 + k_{yz} z - k_{zy} y) u_y - y = 0$$

```hlsl
// [Shader 4: 0x0850..0x08b4] & [Shader 7: 0x2c4c..0x2c98] 锥台/梯形体逆变换
float3 InverseTaperedTransform(float3 pLocal, float4 k) { // k = (k_xz, k_yz, k_zy, k_xy)
    float a = (k.z != 0.0f) ? k.z : 1e-4f;                // 0x38d1b717 防除零退化
    float b = 1.0f + k.y * pLocal.z - k.z * pLocal.y;
    float uy = (sqrt(b * b + 4.0f * pLocal.y * a) - b) / (2.0f * a);
    float uz = pLocal.z / (1.0f + k.z * uy);
    float ux = pLocal.x / (1.0f + k.w * uy + k.x * uz);
    return float3(ux, uy, uz);
}
```

### 9.5.2 完整控制流与伪代码还原

- **体素中心与半宽计算（`[0x0040..0x00bc]`）**：`voxelSize = worldExtent / gridDim`（`s46`），`halfVoxel = 0.5 * voxelSize`（`s47`），`voxelCenter = ((tid + 0.5) / gridDim - 0.5) * worldExtent`（`v4, v5, v6`）。若 `numVolumes == 0` 直接写 0 退出（`[0x0054..0x0058]`）。
- **分支 A：锥台变形盒 3 轴分离轴检测 SAT（`shapeBit != 0`，`[0x0108..0x07b4]`）**：
  - 按上述正向公式的 8 个角点组合 `(sx, sy, sz) in {-1, +1}^3`，用 `SRV[s5+0x000]+48` 的局部到世界变换矩阵计算 8 个角点相对雾体中心的偏移（`[0x0134..0x0520]`）。
  - 依次构造 3 条单位正交轴：`axis0 = normalize(srv+16)`（`[0x0134..0x0264]`）、`axis1 = normalize(srv+32)`（`[0x0588..0x05c0]`）、`axis2 = normalize(cross(axis0, axis1))`（`[0x06a8..0x06e8]`）。
  - 在每条轴上求 8 顶点的投影区间 `[minP, maxP]`，检查体素中心相对雾体中心 `d = voxelCenter - volCenter` 是否满足 `|dot(d, axis_k)| <= (maxP - minP + voxelSize) * 0.5`（`[0x0550..0x0580], [0x0684..0x06a4], [0x0790..0x07a4]`）；任一轴分离即提前通过 `v_cmpx_le` 屏蔽退出。
- **分支 B：变形椭球包含判定（`shapeBit == 0`，`[0x07b8..0x08e0]`）**：
  - 将体素中心沿连线向雾体中心收缩 `min(dist, halfVoxel)` 得到近似最近点 `P_near`，转至雾体局部空间后调用 `InverseTaperedTransform` 求 `(ux, uy, uz)`，计算半径 `r = length(u)`，若 `saturate(scaleX*(1-r)) * saturate(scaleY*(1-r)) * saturate(scaleZ*(1-r)) > 0`（即 `r < 1`）则判为相交。
- **双 32-bit 掩码位写入（`[0x08e8..0x097c]`）**：对命中的雾体 `i`，按 `bucket = i >> 5`（`0` 或 `1`）将 `1u << (i & 31)` 或入 `maskLo (v7)` 或 `maskHi (v3)`；循环结束后分别将 `maskLo` 写入 `(x, y, z*2)`、`maskHi` 写入 `(x, y, z*2+1)`。

```hlsl
// [0x0000..0x097c] CS_WorldSpaceFogVolumeClusters (4x4x4, Wave64)
[numthreads(4, 4, 4)]
void CS_WorldSpaceFogVolumeClusters(uint3 tid : SV_DispatchThreadID) {
    float4 hdr = CB_FogVol.WorldHeader;                 // CB[s4+0xc80]+0x5a20
    uint numVols = uint(hdr.z);
    uint maskLo = 0, maskHi = 0;

    if (numVols > 0) {
        float voxelSize = hdr.y / hdr.x;
        float halfVoxel = 0.5f * voxelSize;
        float3 vPos = ((float3(tid) + 0.5f) / hdr.x - 0.5f) * hdr.y; // [0x005c..0x00a4]

        for (uint i = 0; i < numVols; ++i) {            // [0x00c0..0x0934]
            uint offCB = (i * 9 + 0x5a3) << 4;          // 0x5a30 + i * 144B
            float3 volCenter = CB_FogVol.LoadFloat3(offCB);
            uint   flags     = CB_FogVol.LoadUint(offCB + 28);
            bool hit = false;

            if ((flags >> 2) & 1u) {                    // [0x00f4..0x0100] Tapered Box SAT
                FogAuxData aux = SRV_WorldFogAux[i];    // stride 136B (0x88)
                float3 corners[8] = BuildTaperedFrustum8Corners(aux); // [0x0134..0x0520]
                float3 ax0 = normalize(aux.Axis0);
                float3 d   = vPos - volCenter;
                if (SAT_TestAxis(corners, ax0, d, voxelSize)) {
                    float3 ax1 = normalize(aux.Axis1);
                    if (SAT_TestAxis(corners, ax1, d, voxelSize)) {
                        float3 ax2 = normalize(cross(ax0, ax1));
                        hit = SAT_TestAxis(corners, ax2, d, voxelSize);
                    }
                }
            } else {                                    // [0x07b8..0x08e0] Tapered Ellipsoid
                float3 toVol = volCenter - vPos;
                float  dist  = length(toVol);
                float3 pNear = vPos + (toVol / dist) * min(dist, halfVoxel) - volCenter;
                float4x4 xform = CB_FogVol.LoadFloat4x4(offCB + 0x50); // +0x5a80 + i*144
                float3 pLocal  = mul((float3x3)xform, pNear);
                float  r       = length(InverseTaperedTransform(pLocal, xform[3]));
                float  f = saturate(xform[0].w * (1-r)) * saturate(xform[1].w * (1-r))
                         * saturate(xform[2].w * (1-r));
                hit = (f > 0.0f);
            }
            if (hit) {                                  // [0x08e8..0x0928]
                if ((i >> 5) == 0) maskLo |= (1u << (i & 31));
                else               maskHi |= (1u << (i & 31));
            }
        }
    }
    UAV_WorldFogClusters[uint3(tid.xy, tid.z * 2 + 0)] = asfloat(maskLo).xxxx; // [0x0968]
    UAV_WorldFogClusters[uint3(tid.xy, tid.z * 2 + 1)] = asfloat(maskHi).xxxx; // [0x0970]
}
```

---

## 9.6 Shader 5：`CS_ApplyDiffusionInScattering_HeatHaze_4d282595_Wrapped`

- **文件与规模**：568 条指令（`0x0000..0x0cec`），Wave64，`8x8` 线程组（`v0=(s6<<3)+tid.x`, `v1=(s7<<3)+tid.y`，`[0x0018..0x0058]`），0B 常量池。开头 `s_wqm_b64 exec, exec`（`[0x0008]`）显式开启 2x2 全四元组（Whole Quad Mode），确保热浪噪声贴图与遮罩贴图能使用隐式导数 `image_sample` 进行硬件各向同性/Mip 自动选择。
- **关键资源**：
  - `SRV[s4+0x780]`（`reg=59`）：全分辨率深度图；`SRV[s4+0x8e0]`（`reg=96`）：按每 16 行压位的 2D 跳过掩码纹理（`y >> 4`, `1 << (y & 15)`，用于排除不参与热浪的天空/特定材质像素）；`SRV[s4+0x1e0]`（`reg=37`）：`128x128x8` 时域平铺 2D 蓝噪声格式化缓冲（`ubyte0/ubyte1` 打包双通道）。
  - `SRV[s5+0x020]`（`reg=342`）：4 通道热浪区域强度图；`SRV[s5+0x0c0]`（`reg=343`）：2D 双通道热浪法线/扰动贴图；`SRV[s5+0x040]`（`reg=348`）与 `SRV[s5+0x0e0]`（`reg=349`）：窄半径/宽半径预模糊扩散内散射图；`SRV[s5+0x060]`（`reg=344`）：初始扩散混合权重图；`SRV[s5+0x080]`（`reg=338`）与 `SRV[s5+0x100]`（`reg=337`）：体积半分辨率深度与深度防渗边缓冲；`SRV[s5+0x0a0]`（`reg=313`）：半分辨率场景颜色（用于 5-tap Catmull-Rom 折射重采样）。
  - `UAV[s5+0x140]`（`reg=22`）：运动矢量速度缓冲（读写修正）；`UAV[s5+0x160]`（`reg=20`）：全分辨率 HDR 场景缓冲（读写）；`UAV[s5+0x120]`（`reg=21`）与 `UAV[s5+0x180]`（`reg=29`）：半分辨率同步更新浮点 / 软件 `R9G9B9E5` UAV。

### 9.6.1 逐阶段反编译与完整伪代码还原

1. **线性深度还原与 16 行压缩跳过掩码（`[0x0070..0x0130]`）**：
   - 计算全分辨率线性深度 `linearZ = s74 / (1.0 + s75 - rawDepth)`（`CB[s4+0xca0][0x1a0..0x1af]`）。
   - 读取掩码位 `skip = (TexSkipMask[min(x, W-1), min(y>>4, H-1)] & (1u << (y & 15))) != 0`；若 `skip` 为真则直接令热浪强度 `hazeAlpha = 0`。
2. **4 通道深度门控热浪层与球面角 3 层双滚折射（`[0x0134..0x06ac]`）**：
   - 采样 4 通道热浪区域图 `m = TexHeatMask.Sample(uv)`（`[0x0164]`），对每个通道施加深度门限 `m[i] *= (linearZ > CB_Heat.DepthThresh[i])`（`[0x0180..0x01f4]`）。
   - 用通道 `m.w` 作为全局插值调制因子，将 3 个热浪层各自插值至 `CB_Heat[0xc0]` 目标值，并乘以各自 `(U, V)` 振幅得到 6 个振幅分量 `(ampU0..2, ampV0..2)`（`[0x01f8..0x026c]`）。
   - 若最大振幅 `maxAmp = max(|ampU|, |ampV|) > 1e-5`（`0x3727c5ac`，`[0x02bc]`）：
     - 由 NDC 重建世界空间视线单位向量 `V`（`[0x02d0..0x0350]`）。
     - 在指令级内联精确的**球面角投影**（`[0x0354..0x04a4]`），避免屏幕边缘相机旋转时热浪纹理发生贴屏滑动（世界锁定热浪波纹）：
       - 方位角 $\phi = \text{atan2}(V_y, V_x) / (2\pi)$：使用 4 阶有理/极小极大 `atan` 多项式（系数 `0.0208351, -0.085133, 0.180141, -0.3302995, 0.999866`，`[0x0390..0x03c4]`）及象限修正（`+/- pi`, `+/- 0.25` 圈，`0.15915494 = 1/(2*pi)`）；
       - 极角 $\theta = \text{acos}(V_z) / (2\pi)$：使用 3 阶 Abramowitz-Stegun `acos` 多项式（`-0.0187293, 0.074261, -0.2121144, 1.570729`，`[0x0434..0x04a4]`）。
     - 3 层热浪各以两组时间滚动偏移采样 2D 扰动图 `SRV[s5+0x0c0]`（共 6 次 `image_sample`，`[0x0530..0x0598]`），每层计算 `d_k = sampleA + sampleB - 1.0`（映射到 `[-1, +1]`），加权求和得屏幕折射 UV 偏移 `(du, dv)`（`v20, v19`，`[0x05b8..0x05d0]`）。
   - **TAA 运动矢量就地补偿（`[0x05d8..0x06ac]`）**：计算归一化热浪权重 `hazeAlpha = saturate((maxAmp - s2) / (s3 - s2))`（`CB[s4+0xca0][0xb60]`）。当 `hazeAlpha > 0` 时：
     - 折射 UV 偏移生效：`uv += float2(du, dv)`；
     - 读取速度缓冲 `mv = UAV_Velocity[pix]`，按折射像素偏移 `(du, dv) * res` 与动态强度 `s68 * s71 * hazeAlpha` 进行线性修正并回写 `UAV_Velocity[pix]`（`[0x0650..0x0684]`），消除热浪折射导致的 TAA 鬼影；
     - 同步提升扩散内散射权重 `diffW = max(diffW, saturate(dot(layerInt, CB_Heat[0xb0].xyz)))`（`[0x0690..0x06ac]`）。
3. **蓝噪声抖动双尺度扩散采样与 4x4 深度防漏光裁剪（`[0x06b0..0x0888]`）**：
   - 从 `128x128x8` 蓝噪声缓冲加载双字节随机数，索引 `idx = ((frame & 7) << 14) | ((y & 127) << 7) | (x & 127)`（`[0x06c0..0x070c]`），转换为 `[-0.5, +0.5]`（`0x3b800000 = 1/256`）并缩放抖动半径 `CB[0x9cc]`，同时采样宽扩散图 `SRV[s5+0x0e0]` 与窄扩散图 `SRV[s5+0x040]`（`[0x075c..0x0764]`）。
   - 对非跳过像素，以步距 `4 * invRes` 执行 **4 次 `image_gather4_lz`** 读取半分辨率深度 `SRV[s5+0x100]` 的 `4x4` 邻域最大深度（`[0x07ac..0x0854]`），还原为线性深度并与当前像素线性深度 `linearZ`、体积前景深度 `zVol`（`SRV[s5+0x080]`）比较：
     ```hlsl
     diffW *= 0.5f * saturate(min(linearZ - zVol, maxNeighborLinearZ - zVol)); // [0x0874..0x0888]
     ```
     从而在前景物体轮廓边缘精确压制高亮雾气扩散光晕，防止背景光晕向前景渗漏。
4. **分段双级扩散混合 + 5-tap Catmull-Rom 折射场景合成 + 偶像素半分辨率同步更新（`[0x088c..0x0cec]`）**：
   - 以阈值 `split = CB[s4+0xca0][0xb28]` 将 `diffW` 分为两段平滑过渡：先以 `t1 = saturate(diffW / split)` 混合窄扩散，再以 `t2 = saturate((diffW - split) / (1 - split))` 混合宽扩散（`[0x08a8..0x0934]`）。
   - 当热浪生效时（`hazeAlpha > 0 && !skip`，`[0x0938..0x0b80]`），在半分辨率场景颜色 `SRV[s5+0x0a0]` 上执行标准 **5-tap 优化双三次 Catmull-Rom 滤波**（利用 1D 权重 `w0 = -0.5*f^3 + f^2 - 0.5*f`, `w1 = 1.5*f^3 - 2.5*f^2 + 1`, `w2 = -1.5*f^3 + 2*f^2 + 0.5*f`, `w3 = 0.5*f^3 - 0.5*f^2` 合并中间两抽头为 `w12 = w1 + w2` 与偏移 `t12 = w2 / w12`，5 个十字形双线性采样替代 16 次点采样，并归一化除以 5 抽头权重和），随后与场景色按**扩散抑制因子**混合：
     $$\mathbf{C}_{\text{out}} = \mathbf{C} + \alpha_{\text{haze}} \cdot (1 - w_{\text{diff}}) \cdot (\mathbf{C}_{\text{refract}} - \mathbf{C})$$
     即扩散雾越浓处热浪扭曲越弱（`[0x0b54..0x0b80]`）。
   - 写回全分辨率 HDR UAV（`[0x0b9c]`）；若为偶行偶列像素 `(x | y) & 1 == 0`（`[0x0b90..0x0ce4]`），对半分辨率颜色执行同步的扩散 + 热浪混合，并根据 `CB[0x96c] & 32` 写出浮点 UAV (`s5+0x120`) 或经软件 `PackRGB9E5_RAGE9` 写出压缩 UAV (`s5+0x180`)。

```hlsl
// [0x0000..0x0cec] CS_ApplyDiffusionInScattering_HeatHaze (8x8, Wave64, WQM)
[numthreads(8, 8, 1)]
void CS_ApplyDiffusionInScattering_HeatHaze(uint2 pix : SV_DispatchThreadID) {
    float2 uv = (float2(pix) + 0.5f) * CB_View.InvRes;
    float linearZ = CB_Atmo.LinZNum / (1.0f + CB_Atmo.LinZBias - TexDepth[pix]); // [0x00bc..0x0110]
    bool  skip    = (TexSkipMask[min(pix.x, W-1), min(pix.y >> 4, H-1)] & (1u << (pix.y & 15))) != 0;
    float3 color  = UAV_SceneHDR[pix].rgb;
    float  diffW  = TexDiffWeight[pix].r;
    float  hazeAlpha = 0.0f;

    if (!skip) {                                                // [0x0130..0x06ac]
        float4 mask = TexHeatMask.Sample(SampClampLin, uv);
        float4 gate = float4(linearZ > CB_Heat.DepthThresh);    // [0x0180..0x01b8]
        float3 layer = lerp(CB_Heat.LayerMin + mask.xyz * gate.xyz * CB_Heat.LayerSpan,
                            CB_Heat.GlobalTarget,
                            CB_Heat.ModMin + mask.w * gate.w * CB_Heat.ModSpan);
        float3 ampU = layer * CB_Heat.ScaleU, ampV = layer * CB_Heat.ScaleV;
        float  maxAmp = max(max3(abs(ampU)), max3(abs(ampV)));
        float2 uvOff = 0.0f;
        if (maxAmp > 1e-5f) {                                   // [0x02bc..0x05d0]
            float3 viewDir = ReconstructWorldViewDir(uv);
            float2 sphUV = float2(FastAtan2_Turns(viewDir.y, viewDir.x),
                                  FastAcos_Turns(viewDir.z));   // [0x0354..0x04a4]
            for (int l = 0; l < 3; ++l) {
                float2 nA = TexHeatNoise.Sample(SampWrapLin, sphUV * CB_Heat.FreqA[l] + CB_Heat.OffA[l]).rg;
                float2 nB = TexHeatNoise.Sample(SampWrapLin, sphUV * CB_Heat.FreqB[l] + CB_Heat.OffB[l]).rg;
                uvOff += (nA + nB - 1.0f) * float2(ampU[l], ampV[l]);
            }
        }
        hazeAlpha = saturate((maxAmp - CB_Atmo.HazeMin) / (CB_Atmo.HazeMax - CB_Atmo.HazeMin));
        if (hazeAlpha > 0.0f) {                                 // [0x061c..0x06ac]
            uv += uvOff;
            float4 mv = UAV_Velocity[pix];
            float  mvBlend = SceneGlobal.HazeVelScale * CB_Heat.VelWeight * hazeAlpha;
            mv.xy = lerp(mv.xy, (mv.xy * CB_View.InvRes - uvOff) * CB_View.Res, mvBlend);
            UAV_Velocity[pix] = mv;
            diffW = max(diffW, saturate(dot(layer, CB_Heat.DiffBoost)));
        }
    }

    // [0x06b8..0x0888] 128x128x8 蓝噪声抖动双尺度扩散 + 4x4 Gather4 深度防渗边
    uint bnIdx = ((SceneGlobal.FrameIdx & 7u) << 14) | ((pix.y & 127u) << 7) | (pix.x & 127u);
    float2 jitter = ((float2(UnpackUByte01(BufBlueNoise[bnIdx])) + 0.5f) / 256.0f - 0.5f)
                    * CB_View.InvRes * CB_Atmo.DiffJitterRadius;
    float3 wideDiff  = TexDiffWide.SampleLevel(SampClampLin, uv + jitter, 0).rgb;
    float3 tightDiff = TexDiffTight.SampleLevel(SampClampLin, uv + jitter, 0).rgb;
    if (!skip) {
        float maxZ4x4 = Max4x4GatherDepth(TexHalfDepth, uv + jitter, CB_View.InvRes); // [0x07ac..0x0854]
        float maxLinZ = CB_View.LinZNum / (1.0f + CB_View.LinZBias - maxZ4x4);
        float volZ    = TexVolDepth.SampleLevel(SampClampLin, uv, 0).r;
        diffW *= 0.5f * saturate(min(linearZ - volZ, maxLinZ - volZ));
    }

    // [0x0890..0x0b80] 分段双级扩散 + 5-tap Catmull-Rom 折射场景混合
    float splt = CB_Atmo.DiffSplit;
    float t1 = saturate(diffW / splt), t2 = saturate((diffW - splt) / (1.0f - splt));
    color = lerp(lerp(color, tightDiff, t1), wideDiff, t2);
    float3 refractRGB = 0.0f;
    if (hazeAlpha > 0.0f && !skip) {
        refractRGB = max(0.0f, SampleCatmullRom5Tap(TexHalfScene, uv, CB_View.Res * 0.5f)); // [0x0940..0x0b50]
        color = lerp(color, refractRGB, hazeAlpha * (1.0f - diffW));
    }
    UAV_SceneHDR[pix] = float4(color, UAV_SceneHDR[pix].a);

    if (((pix.x | pix.y) & 1u) == 0) {                          // [0x0ba4..0x0ce4] 同步半分辨率缓冲
        uint2 hPix = pix >> 1;
        float3 hCol = lerp(lerp(TexHalfScene[hPix].rgb, tightDiff, t1), wideDiff, t2);
        if (hazeAlpha > 0.0f && !skip) hCol = lerp(hCol, refractRGB, hazeAlpha);
        if ((CB_Atmo.Flags & 32u) == 0) UAV_HalfSceneFP[hPix] = float4(hCol, 0.0f);
        else                            UAV_HalfSceneE5[hPix] = PackRGB9E5_RAGE9(hCol).xxxx;
    }
}
```

---

## 9.7 Shader 6：`CS_ReconstructRaymarch_High_66f3d2a0_Wrapped`

- **文件与规模**：3,158 条指令（`0x0000..0x453c`），Wave32，`8x8` 线程组（2x Wave32，含 2KB LDS 协作缓存与 `s_barrier`），432B 嵌入式常量池，使用 52 项资源（17 SRV + 3 CBV 于 `slot=0`，16 SRV + 9 UAV + 2 CBV 于 `slot=1`）。
- **定位与作用**：这是整套体积雾/云管线的**高质量全分辨率时空重建与远景解析合成中枢**。它接收半分辨率体积光线步进（以及 Shader 7 叠加的局域光散射与运动矢量），完成（1）LDS 瓦片共享与 25-tap 奇偶棋盘空间双边上采样及均值/方差统计，（2）次级透明层 3x3 双边上采样与 AABB 盒提取，（3）5-tap 深度/不透明度感知 `Gather4` Catmull-Rom 历史帧重投影与 `mu +/- 2*sigma` 亮度方差裁剪，（4）天空像素的高空卷云双瓣 Henyey-Greenstein 解析渲染，（5）远景地形/海面像素的云阴影 DSM 解码 + 7 层 9 系数 L2 球谐辐照度 + Beckmann-Smith 微表面高光 BRDF + 双级联地形/海洋透射合成，最终输出 6 张全分辨率 UAV（主/副/远景三路散射 + 三路透射率与历史帧龄）。

### 9.7.1 432 字节嵌入式常量池精确解码（3 张完整 LUT）

汇编在 `[0x0014]`, `[0x0434]`, `[0x0444]` 三处使用 `s_getpc_b64` 定位常量池的 3 张子表（代码末指令 `0x453c: s_endpgm`，常量池起始 PC = `0x4544`，总长 `0x1b0 = 432B = 108 DWORD`）：

| 子表 | 基址 PC / 池偏移 | 尺寸 | 类型与结构 | 精确解码内容 |
| :--- | :--- | ---: | :--- | :--- |
| **Table A** | `0x4544` (`+0x000..+0x01f`) | 32B | `int2[4]` | `{(0,0), (1,0), (1,1), (0,1)}` — 2x2 全分辨率子像素顺时针偏移 |
| **Table B0** | `0x4564` (`+0x020..+0x0a7`) | 136B | `int2[17]` | 偶帧（`parity=0`）5x5 内圈 17-tap：`(-1,-2),(1,-2),(-2,-1),(-1,-1),(0,-1),(1,-1),(2,-1),(-1,0),(0,0),(1,0),(-2,1),(-1,1),(0,1),(1,1),(2,1),(-1,2),(1,2)` |
| **Table B1** | `0x45ec` (`+0x0a8..+0x12f`) | 136B | `int2[17]` | 奇帧（`parity=1`）5x5 内圈 17-tap：`(-2,-2),(0,-2),(2,-2),(-1,-1),(0,-1),(1,-1),(-2,0),(-1,0),(0,0),(1,0),(2,0),(-1,1),(0,1),(1,1),(-2,2),(0,2),(2,2)` |
| **Table C0** | `0x4674` (`+0x130..+0x16f`) | 64B | `int2[8]` | 偶帧（`parity=0`）5x5 外圈 8-tap 回退：`(-2,-2),(0,-2),(2,-2),(-2,0),(2,0),(-2,2),(0,2),(2,2)` |
| **Table C1** | `0x46b4` (`+0x170..+0x1af`) | 64B | `int2[8]` | 奇帧（`parity=1`）5x5 外圈 8-tap 回退：`(-1,-2),(1,-2),(-2,-1),(2,-1),(-2,1),(2,1),(-1,2),(1,2)` |

验证可知 `Table B0` 与 `Table C0` 互不相交且并集恰好覆盖全部 25 个 `[-2..+2]^2` 格点（`Table B1` 与 `Table C1` 同理）：

```text
parity = 0 (I=前 17 抽头, O=后 8 抽头回退)         parity = 1 (外环 16 格奇偶棋盘翻转)
  O00  I00  O01  I01  O02                            I00  O00  I01  O01  I02
  I02  I03  I04  I05  I06                            O02  I03  I04  I05  O03
  O03  I07  I08  I09  O04                            I06  I07  I08  I09  I10
  I10  I11  I12  I13  I14                            O04  I11  I12  I13  O05
  O05  I15  O06  I16  O07                            I14  O06  I15  O07  I16
```
中心 `3x3`（9 格）始终位于前 17 抽头内；外环 16 格按 `(dx+dy)` 奇偶分为 8+8 两组，每帧在 `parity = frame & 1` 下交替优先搜索其中一半，若前 17 抽头已获得非零双边权重（或当前像素恰好匹配本帧步进子像素 `v12 == v13` 或天空深度 `v9 >= s1`），则在 `[0x0478..0x0490]` / `[0x07d0..0x07ec]` 处直接早退，省去外圈 8 抽头开销。

### 9.7.2 阶段 1–3：LDS 瓦片缓存、双层空间重建与 5-tap 深度感知 Catmull-Rom 时域重投影

1. **2KB LDS `8x8` 半分辨率光晕瓦片缓存（`[0x0178..0x0358]`）**：
   - 每个 `8x8` 全分辨率线程组覆盖 `4x4` 半分辨率中心瓦片，外扩 2 像素光环后恰为 `8x8 = 64` 个半分辨率纹素（恰好由组内 64 线程各加载 1 个，循环步进 `+64` 仅需 1 次迭代！）。
   - LDS 布局分为两个 `1024B` 区域（每纹素 `16B = float4`）：
     - `LDS[0x000..0x3ff]`：半分辨率透射率 RGB（`SRV[s5+0x040]`）+ 深度 `.g`（`SRV[s5+0x120]`）；
     - `LDS[0x400..0x7ff]`：经逆预曝光 `SRV[s4+0x0c0][0x00]` 还原的半分辨率内散射 RGB（`SRV[s5+0x160]`）+ 子像素索引 `.r`（`SRV[s5+0x120]`）。
   - `s_barrier`（`[0x0358]`）同步后进入无全局显存延迟的 17+8 空间重建循环。
2. **17+8 空间双边重建 + 均值/二阶矩方差估计（`[0x035c..0x0b50]`）**：
   - 循环 2x 展开（`[0x0468..0x0b18]`），从 LDS 读取邻域半分辨率样本，查 `Table A`（`global_load_dwordx2` `[0x05a4]`/`[0x0904]`）还原该邻域纹素实际步进的全分辨率坐标 `(nx, ny)`，计算精确全分辨率距离平方 $d^2 = (x - nx)^2 + (y - ny)^2$ 与相对深度差 $\Delta z_{\text{rel}} = |z_n - z| / z_n$：
     - **主双边上采样权重**：$w_{\text{spatial}} = 1 / (1 + d^4)$，$w_{\text{depth}} = \text{saturate}(1 - k_z \cdot \Delta z_{\text{rel}})$（`s36 = CB[0x4f8]`），加权累加 6 通道 `(inScat.rgb, trans.rgb)`（仅当非精确子像素命中 `v12 != v13` 时，`[0x062c..0x0664]`）。
     - **时间方差裁剪一/二阶矩**：对满足 `1 - 2 * relDZ > 0`（或双方均为天空 `z > farClip && z_n > farClip`）的邻域，以权重 $w_m = 1 / (1 + 2 d^2)$ 累积 `m1` 与 `m2`（`[0x066c..0x0768]`）。
     - **最大似然运动矢量选择**：读取 Shader 7 输出的体积运动矢量图 `SRV[s5+0x100]`（`dmask:0xb` = `.r, .g, .a`），以置信度 `.a` 取最大者作为像素运动矢量 `(mvX, mvY)`（`v53, v52`，`[0x05cc..0x05e0]`）；同时维护 `w_spatial / (1 + |z_n - z|)` 最大者作为零权重兜底样本（`[0x076c..0x07b0]`）。
3. **次级层 `3x3` 双边上采样与 Min/Max AABB 盒提取（`[0x0b54..0x0fb8]`）**：
   - 对次级体积层（如透明/云分层缓冲 `SRV[s5+0x1a0]` 散射与 `SRV[s5+0x060]` 透射，深度图 `SRV[s5+0x1e0]` 对比前景深度 `SRV[s5+0x0a0]`，NaN 深度钳位为 `10000.0f` `[0x0bd8..0x0be0]`），在 `dx, dy in {-1, 0, +1}` 执行 9 抽头双边加权（空间权重 $1 / (1 + \sqrt{dx^2+dy^2})^4$），同时对 `1 - 2 * relDZ > 0` 的有效邻域收集 6 通道 `min/max` 颜色盒（`v47..v36`），用于下一步次级层历史裁剪。
4. **主层 5-tap 深度 + 透射率感知 `Gather4` Catmull-Rom 历史重投影与亮度方差裁剪（`[0x0fbc..0x2d9c]`）**：
   - 计算历史帧 UV `prevUV = curUV + (mvX, mvY)`；若在 `(0, 1)^2` 内且方差权重 `v33 > 0` 且历史启用开关 `CB[0x1dc] > 0`（`[0x0fc8..0x1024]`）：
   - 计算 5-tap Catmull-Rom 权重（`[0x1028..0x11d0]`），但与普通双线性 5-tap 不同，**在每个抽头位置均手动执行深度与不透明度感知的 `image_gather4_lz` 双线性核**（4 段完全展开：`[0x1158..0x158c]`, `[0x15ec..0x19c0]`, `[0x19dc..0x1db4]`, `[0x1df0..0x21c8]`, `[0x220c..0x25dc]`）：
     - 收集 4 个历史深度 `SRV[s5+0x180]`，测试 `|z_h - z| < s37 * z_h`（`s37 = CB[0x4fc]`），若当前像素与历史像素均超过天空阈值 `s39` 也视为有效；
     - 收集 4 个历史透射率 RGB `SRV[s5+0x140]`：若某历史样本深度不匹配但三通道透射率均 `< 0.05`（`0x3d4ccccd`，即完全不透明云体遮挡了几何深度，深度不再代表云深度！），**强制恢复该历史样本有效权为 `1.0`**（`[0x12e0..0x1490]`）！这一精巧设计彻底解决了浓云遮挡前景几何边缘处的历史重投影闪烁问题；
     - 仅当 4 样本加权和 `> 0` 时，才执行 3 次 `image_gather4_lz` 采集历史内散射 RGB `SRV[s5+0x0c0]` 并按有效权重归一化。
   - **历史帧龄采集与 `mu +/- 2*sigma` 亮度方差自适应混合（`[0x2634..0x2b98]`）**：
     - 对历史 `.a` 通道（`SRV[s5+0x140]`, `dmask:0x8`）做双线性深度/不透明度感知 gather，解包历史帧数 `histFrames = min(4, ceil(1 + 3 * age) + isCurSampled)`（最多累积 4 帧，基础权重 `alpha = isCurSampled ? 1 - 1/histFrames : 1.0`）。
     - 从阶段 2 累积的 `m1, m2` 计算标准差 $\sigma = \sqrt{|m_2 - m_1^2|}$，将历史 RGB 裁剪至 $[\mu - 2\sigma, \mu + 2\sigma]$（`[0x298c..0x2b58]`）。
     - 按 Rec.709 亮度系数 `(0.2125, 0.7154, 0.0721)` 及 2 倍系数 `(0.425, 1.4308, 0.1442)` 计算裁剪前历史与均值亮度差超出 $2\sigma_{\text{luma}}$ 的程度 `reject = saturate((|luma(hist) - luma(mu)| - 2*sigma_luma) / (2*sigma_luma))`，将历史权重向 `0.2f` 收缩 `alpha = lerp(alpha, 0.2f, reject)`（`[0x2b50..0x2b98]`），实现动态光照变化时的快速响应。
   - **次级层 5-tap Catmull-Rom 历史重投影（`[0x2ba4..0x2d98]`）**：复用同一组 5-tap Catmull-Rom 坐标对次级层历史散射 `SRV[s5+0x0e0]` 与透射 `SRV[s5+0x080]` 采样（10 次 `image_sample_lz`），裁剪至阶段 3 的 3x3 Min/Max AABB 盒并按 `alpha` 混合。

### 9.7.3 阶段 4：天空高空卷云双瓣 Henyey-Greenstein 解析合成（`[0x2e40..0x3774]`）

当残余透射率 `> 0` 且 `depth > farThreshold`（`s93`）时进入远景合成：

- **天空分支触发条件（`[0x2e40..0x2e4c]`）**：`depth == 2.0 * CB[0x91c]`（天空标记深度）。
- **蓝噪声黄金比例抖动与高空球壳卷云采样（`[0x2e50..0x3114]`）**：
  - 读取 `64x64` 蓝噪声（原序与转置序各 1 次），按帧相位 `(frame & 15) * 0.618034`（黄金比例共轭 `0x3f1e377a`）推进并缩放到 `[-0.00075, +0.00075]`（`0x3ac49ba6 = 0.0015f`, `0xba449ba6 = -0.00075f`）。
  - 求解视线与高空卷云球壳（半径平方 `s38`）的交点，按仰角 `dir.z` 计算 LOD `lod = 4.0 * saturate(5.0 * (0.2 - max(0, dir.z)))`（地平线低仰角自动升至 `LOD 4` 消除走样！），从 2D 卷云纹理 `SRV[s4+0x580]` 采样高低两阶卷云特征并混合得到卷云密度平方 `v31 = dens^2`（`[0x3044..0x3114]`）。
- **双光源（太阳 + 月亮）Mie LUT + 双瓣 Henyey-Greenstein 相函数（`[0x2f4c..0x3580]`）**：
  - 分别对太阳方向 `CB[s4+0xc60][0x90..0x9b]` 与月亮方向 `CB[s4+0xc60][0xa0..0xab]` 采样与 Shader 2 相同的 2D Mie 宝光/云虹 LUT `SRV[s4+0x440]`（`[0x30c8..0x329c]`）。
  - **关键双瓣 Henyey-Greenstein 散射（`[0x32c0..0x34a8]`）**：读取各向异性因子 $g = s_{42}$，构造第二散射阶有效因子 $g_2 = \frac{2}{3} g$（`0x3f2aaaab = 0.6666667f`），同时评估两瓣 HG 相函数并按卷云光学厚度权重 `v31` 叠加：
    $$P_{\text{cirrus}}(\cos\theta) = \max\!\left(P_{\min},\; \frac{1}{4\pi}\left[\frac{1 - g^2}{(1 + g^2 - 2 g \cos\theta)^{3/2}} + d^2 \cdot \frac{1 - g_2^2}{(1 + g_2^2 - 2 g_2 \cos\theta)^{3/2}}\right]\right)$$
    （太阳与月亮各算一份，`0x3da2f983 = 1/(4*pi)`，`0x3faaaaab = 4/3 = 2*(2/3)`！）。
  - 结合 1D 高空透射 LUT `SRV[s4+0xb20]`（`u = (0.000125 * h)^0.25`）和环境光，以标准能量守恒公式将卷云散射与透射率合成到像素结果（`[0x34c0..0x3580]`）。
- **地平线二次大气层/高层薄雾叠加（`[0x3584..0x3774]`）**：利用同一双光源 Mie LUT + 第二套权重（`CB[0x2b0]`）叠加仰角幂律光学厚度 $\tau_{\text{horizon}} = s_0 \cdot (1 - \max(0, V_z))^{s_1}$（`[0x3654..0x36cc]`），相函数下限保护 `max(0.1, HG_single)`（`0x3dcccccd = 0.1f`）。

### 9.7.4 阶段 5：远景地形/海面像素解析渲染（云 DSM + L2 球谐 + Beckmann-Smith 微表面高光，`[0x3778..0x4298]`）

对 `depth > s93 && depth != skyDepth` 的远景地表/海洋像素（`L_3778`）：

1. **云密度阴影图 DSM 解码（`[0x37f0..0x3934]`）**：
   - 将世界坐标通过 `CB[s5+0x320][0x210..0x23f]` 投影至 2D 云密度阴影图 UV 与阴影深度 `shadowZ`；若在 `[0, 1]^2` 内，采样 Shader 3 生成的 `SRV[s4+0x800]`（`LOD = 1.0`）并按边界 `smoothstep(0.9, 1.0)` 淡出：
     $$\tau_{\text{cloud}} = \text{clamp}(\text{DSM}.g \cdot z_{\text{shadow}} - \text{DSM}.r,\; 0,\; \text{DSM}.b),\qquad T_{\text{sun}} = \text{lerp}(\text{saturate}(e^{-\tau_{\text{cloud}}} + s_7),\; s_6,\; w_{\text{edge}})$$
     与 Shader 3 的三参数输出完全互逆（`[0x38fc..0x3930]`）！
2. **7 切片 2D-Array 9 系数 L2 球谐辐照度（`[0x3944..0x3c18]`）**：
   - 从 `SRV[s4+0x480]`（`SQ_RSRC_IMG_2D_ARRAY`）连续采样 7 个切片（`slice = 0..6`, 共 27 个浮点系数打包为 9 组 RGB SH 系数），以法线 `(nx, ny, nz) = (s24, s25, s26)` 计算标准 Ramamoorthi/Sloan L2 球谐卷积基函数（`[0x3a54..0x3be8]`）：
     - $L=0$: `0.8862275` ($\sqrt{\pi}/2$)
     - $L=1$: `1.023328` ($\frac{2\pi}{3}\sqrt{\frac{3}{4\pi}}$) 乘 $n_x, n_y, n_z$
     - $L=2$: `0.8580852` 乘 $n_x n_y, n_y n_z, n_z n_x$；`0.7431249 * n_z^2 - 0.2477083`；`0.4290426 * (n_x^2 - n_y^2)`
3. **Beckmann-Smith 微表面高光 BRDF + Schlick 菲涅尔（远景水体/海面反射，`[0x3ca0..0x3e64]`）**：
   - 仅当云影下直接太阳光 `T_sun > 0` 且漫射/粗糙度调制 `v33 > 0` 时执行：
   - 有效粗糙度 $\alpha = \max(0.01, \text{lerp}(r_0, 1, v_{33})^2)$，计算视角参数 $a_v = \frac{N\cdot V}{\alpha\sqrt{1-(N\cdot V)^2}}$ 与光照参数 $a_l = \frac{N\cdot L}{\alpha\sqrt{1-(N\cdot L)^2}}$。
   - 对 $a < 1.6$（`0x3fcccccd`）采用 **Walter/Heitz Smith-Beckmann 遮蔽函数有理近似**（`[0x3ce0..0x3d28]` 与 `[0x3d84..0x3dcc]`）：
     $$\Lambda(a) = \frac{0.413333 - 0.502758\,a + 0.160632\,a^2}{a\,(1.46523 + 0.812993\,a + 0.598172\,a^2)}$$
   - Beckmann 法线分布项 $D = \frac{1}{\pi \alpha^2 (N\cdot H)^4} \exp\!\left(\frac{1 - 1/(N\cdot H)^2}{\alpha^2}\right)$（`0x3fb8aa3b = +1/ln(2)`，`[0x3d6c..0x3d7c]`）；
   - Schlick 水面菲涅尔 $F = 0.02 + 0.98 (1 - V\cdot H)^5$（`0x3ca3d70a = 0.02f`, `0x3f7ae148 = 0.98f`，水体折射率 $n=1.333$ 对应 $F_0 = 0.02$！`[0x3ddc..0x3e24]`）；
   - 组合为完整微表面反射项 $F \cdot D / \max(10^{-4}, 4 (N\cdot V)(N\cdot L)(1 + \Lambda(a_v) + \Lambda(a_l)))$ 乘以太阳入射光。
4. **环境反射 BRDF LUT + 双抛物面天空 + 双级联地形/水体消光合成（`[0x3e84..0x4298]`）**：
   - 采样预积分 BRDF LUT `SRV[s4+0x660]` 并按 `0.98*lut.x + 0.02*lut.y` 求环境菲涅尔（`[0x3eec..0x3f68]`），叠加双抛物面天空环境图 `SRV[s4+0x4e0]`。
   - 若标志位 `CB[0x73c] & 8` 开启（`[0x3f44..0x4110]`），采样远景双级联水体散射/吸收贴图（`s4+0x7e0/0x360/0xba0/0x2a0`），以 `smoothstep(0.8, 1.0)` 在级联边缘平滑过渡，最终以固定 `1000m` 光学深度缩放（`0xc4b4563e = -1000 / ln(2) = -1442.695f`，`[0x41a0..0x41dc]`）解析积分水下散射与水面反射。
5. **6-UAV 统一输出（`[0x42a0..0x4538]`）**：乘以预曝光 `SRV[s4+0x0c0][0x04]`，按 `CB[0x96c] & 32` 写入 3 张浮点或软件 `R9G9B9E5` 散射 UAV（`s5+0x2c0/0x240/0x280` 或 `0x2e0/0x2a0/0x220`），再将 3 张透射率 + 归一化帧龄 `(histFrames - 1) / 3.0`（`0x3eaaaaab = 1/3`）写入 `s5+0x200/0x300/0x260`。

---

## 9.8 Shader 7：`CS_GatherRaymarchedLocalLightsClassified0_0f05597d_Wrapped`

- **文件与规模**：6,260 条指令（`0x0000..0x84f4`），Wave32，`8x4` 间接瓦片线程组（单 Wave32 覆盖整个 `8x4` 瓦片，0B LDS，全部波前归约由 RDNA2 DPP 指令原生完成），124B 嵌入式常量池，41 项资源绑定（15 SRV + 2 CBV 于 `slot=0`，8 SRV + 6 UAV + 1 CBV 于 `slot=1`，9 组立即采样器，以及 `s[6:7]` bindless 纹理描述符堆用于动态读取光源投影/阴影/Cookie/IES 贴图）。
- **核心架构**：分级局域光体积散射光线步进主核（`Classified0` 表示经前置 Tile Classification 筛选出含局部体积光的活跃 `8x4` 瓦片队列）。其 6,260 条指令呈现出高度对称的双区间结构：
  - **外层控制与求交区（`[0x0000..0x15fc]`）**：间接瓦片解包 + 384 光源 DPP 标量化循环 + 4 类光源解析射线求交（生成主区间 `[v60, v61]` 与聚光灯专用的第二不连续区间 `[v47, v48]`）+ 任意自定义裁剪平面。
  - **Half 1：主区间体积步进（`[0x1600..0x4d0c]`，2,611 条指令）**：对 `[max(0, v60), v61]` 执行 10 点重要性步数估算 + 非线性步进 + 地雾/160 雾体簇/8 相位 3D 噪声 + 2D/Cube 阴影 + 4-tap Cookie/IES/Girard 面光 + 动态 HG 相函数 + 68 层 3D Froxel 稀疏回写 + 体积运动矢量累积。
  - **Half 2：次区间体积步进（`[0x4d10..0x83c8]`，2,591 条指令）**：与 Half 1 的全部 23 处显存/纹理操作 1-to-1 严格同构，仅在聚光灯双圆锥/截头体产生第二不连续相交区间 `v48 > max(0, v47)` 时激活，对 `[max(0, v47), v48]` 执行完全相同的步进与累加。
  - **写回尾声（`[0x83c8..0x84f4]`）**：1/9 稀疏像素的 Froxel Z 切片上下界 UAV 写入 + 全景/前景双层体积散射叠加写回 + 体积运动矢量/权重 UAV 写出。

### 9.8.1 124 字节嵌入式常量池精确解码（2 张完整 LUT）

汇编在 `[0x0080]`（`0x0084 + 0x8478 = 0x84fc`）以及 `[0x30a4]` / `[0x6794]`（均指向 `0x850c`）通过 `s_getpc_b64` 访问紧接 `0x84f4: s_endpgm` 之后的 124B（31 DWORD）常量池：

| 子表 | 基址 PC / 池偏移 | 尺寸 | 类型与结构 | 精确解码内容 |
| :--- | :--- | ---: | :--- | :--- |
| **Table A** | `0x84fc` (`+0x000..+0x00f`) | 16B | `int32[4]` | `{0, 2, 1, 3}` — 4 帧时域 Bayer / Van der Corput 抖动相位表：`v34 = fract(blueNoise + 0.25 * TableA[frameIdx])`（`[0x022c..0x02f0]`） |
| **Table B** | `0x850c` (`+0x010..+0x07b`) | 108B | `float3[9]` | 半单位立方体 `{0, 0.5}^3` 全 8 顶点 + 首尾无缝回绕项 `[8]=(0,0,0)`：`[0]=(0,0,0), [1]=(0.5,0,0), [2]=(0,0.5,0), [3]=(0,0,0.5), [4]=(0.5,0.5,0), [5]=(0.5,0,0.5), [6]=(0,0.5,0.5), [7]=(0.5,0.5,0.5), [8]=(0,0,0)` |

**Table B 的精妙工程设计（`[0x3084..0x31f8]` & `[0x6774..0x68e8]`）**：3D 雾效动态噪声按风速/时间相位分为 8 个整数相位 `phaseIdx = s10`（`0..7`）与小数混合因子 `phaseFrac = s11`（`[0, 1)`）。每次采样以 `s8 = phaseIdx * 3` 连续加载 `TableB[phaseIdx]`（`s8+0..2`）和 `TableB[phaseIdx + 1]`（`s8+3..5`）两个半周期 UVW 偏移，分别采样 3D 噪声 `SRV[s4+0x560]` 后按 `lerp(n0, n1, phaseFrac)` 混合；由于第 9 项 `[8]` 复制了 `[0]=(0,0,0)`，当 `phaseIdx == 7` 时 `TableB[8]` 自动无缝回绕至原点，无需任何取模或条件分支！

### 9.8.2 间接瓦片解包与 DPP 波前统一 384 光源迭代（`[0x00a8..0x03b0]`）

1. **间接 `8x4` 瓦片分发（`[0x00a8..0x015c]`）**：按 `groupID = s7` 从格式化缓冲 `SRV[s5+0x000]` 读取打包瓦片坐标 `packed`，解包为半分辨率像素基址 `x = ((packed << 3) & 0x7f8) + tid.x`、`y = (((packed >> 8) & 0xff) << 2) + tid.y`。读取子像素相位缓冲 `SRV[s5+0x080]`，映射至对应全分辨率 UV 与世界空间单位视线 `dir = (v31, v32, v33)`，并读取：
   - `v11`（`SRV[s5+0x0e0]`）：半透明/水面切分深度（若为 `-1` 即无半透明层，`s0` 标记有效）；
   - `v20`（`SRV[s5+0x0a0]`）：场景亮度参考（经 `s88` 缩放为 `v29`，用于自适应步数分母感知对比度）；
   - `v17`（`SRV[s5+0x0c0]`）：环境消光密度初值；
   - `v22`（`SRV[s4+0x960]`）：`64x64` 蓝噪声与 `TableA` 叠加生成抖动 `v34`；
   - `v21`（`SRV[s4+0x6c0]`）：该像素的最大有效雾体深度，并计算倒数 `v35 = 1 / (clamp(v21, s71, s67) - s66)` 用于索引 `32x6` 视锥雾体簇。
2. **12 桶 x 32-bit = 384 光源 Wave32 无 LDS DPP 归约（`[0x0308..0x03a8]` & `[0x83d0..0x83e0]`）**：
   - 外层循环 `bucket = s98 = 0..11`，每线程从簇光位掩码缓冲 `SRV[s5+0x020]` 加载当前像素所属 `2D` 瓦片的第 `bucket` 个 32 位光源掩码（`stride = 13`，偏移 `+1 + bucket`，`[0x0310..0x031c]`）。
   - 执行 5 指令 RDNA2 Wave32 归约（`dpp8:[1,0,3,2,5,4,7,6]` -> `[2,2,0,0,6,6,4,4]` -> `[4,4,4,4,0,0,0,0]` -> `row_mirror` -> `v_permlanex16_b32` -> `v_readlane_b32 0`，`[0x0334..0x0360]`），将全 Wave32 线程的光源位掩码按位或合并为一个标量 `s2`；随后通过 `s_ff1_i32_b32` 与 `s_xor_b32` 逐位标量化遍历所有活跃光源 ID `lightId = (bucket << 5) + bit`，使整个 `8x4` 瓦片以 100% 标量内存读取（`s_buffer_load_dwordx*`）共享 512 字节光源结构体！

### 9.8.3 512 字节局域光结构体布局与 4 类光源精确解析求交（`[0x03ac..0x15cc]`）

从 `SRV[s4+0x140]`（`reg=47`, `stride = 512 = 0x200`B，偏移 `s64 = lightId << 9`）读取的 512B 局域光布局反编译汇总如下：

| 结构体偏移 | 数据类型与位域 | 语义与引用 PC |
| :--- | :--- | :--- |
| `+0x00..+0x0b` | `float3 pos` | 光源世界坐标（`s[28:30]`，`[0x03dc]`） |
| `+0x10` (`s16`) | `bit[8:0] colorIdx`, `bit[17:9] shadowIdx`, `bit[21:18] mipScale`, `bit[31:17]` | 颜色表 `SRV[s4+0x180]` 索引（`0x1ff` 掩码）、阴影索引（`0x1ff` 表示无阴影，`[0x3490]`）、体积强度 fp16 高位编码（`[0x1764]`、`[0x3450]`） |
| `+0x14..+0x18` (`s17, s18`) | `fp16x3 dir`, `bit[31:30] lightType`, `bit[27/24/21/20/17] flags` | 单位朝向（`[0x0420..0x04b8]`）；2-bit 光源类型 `s73 = s18 >> 30`；`bit17` 跳过体积标志；`bit20/21` 雾体可见性掩码；`bit24/27` 自定义裁剪面启用与反转标志；`s17>>25` 7-bit 各向同性相函数偏置（`/127.0`，`[0x4838..0x4864]`） |
| `+0x20..+0x2f` (`s8..s11`) | `fp16x3 tangent`, `fp16x2 halfSize/coneParams`, `fp16 falloffRadius/capsuleLen` | 切向量、`s10` 聚光锥角 `cos/sin`、`s11` 低 16 位距离基准半径 / 高 16 位胶囊长度或面光半宽（`[0x0438..0x0480]`） |
| `+0x30..+0x3f` (`s16..s19`) | `u24 cookieTexIdx`, `u8 capsuleBias`, `fp16 fadeParams` | Bindless 2D/Cube Cookie 纹理索引（`[0x3820]`）与衰减曲线参数 |
| `+0x3c` | `u8 numClipPlanes (bit[31:24])` | 自定义裁剪面个数（`[0x14f0..0x15a4]`） |
| `+0x40..+0x47` | `u24 iesColorTint`, `u8 spotOriginShift`, `fp16x2 radialFade` | Cookie 染色 RGB + 聚光顶点回退偏移 + 径向平滑过渡参数（`[0x3874..0x3978]`） |
| `+0x44` | `fp16x2` | 聚光外锥切线 / 面光水平与垂直半张角（用于 Barn-Door 裁剪，`[0x0518]`, `[0x1044]`） |
| `+0x48` | `bit[15:10]` (6-bit) | 质量/步数预算权重（`0..63`，`[0x1798]`） |
| `+0x4c` | `u24 projTexIdx` | 第二 Bindless 投影/IES 纹理索引（`[0x3838..0x3844]`） |
| `+0x50..+0x5f` | `fp16x4` + `float volIntensity` + `u8 projBlend` | 体积光强度乘子 `s22`、投影贴图混合权重 `s21>>9`（`/255`） |
| `+0x60` | `u8 shadowOpacity (bit[31:24])` | 阴影不透明度（`/255`，`[0x377c]` & `[0x37bc]` 叠加应用） |
| `+0x70..+0x7f` | `fp16x8` | Cookie UV 缩放/偏移、距离平方衰减倒数 `s71`（`+0x7c` 高 16 位）、外包围半径 `v37`（`+0x7c` 低 16 位） |
| `+0x90 + i*32` | `float4 clipPlane` + `float4 softPlane` | 每组 32B 自定义裁剪面：前 16B 硬裁剪射线区间（`[0x1510..0x15cc]`），后 16B 软裁剪衰减平方 `saturate(dot(p, n) + d)^2`（`[0x33d0..0x342c]`） |
| `+0x190..+0x1bf` | `float3x4 prevLightMatrix` | 光源上一帧重投影局部矩阵（用于移动光源如车灯在体积运动矢量中生成精确拖尾/抗鬼影重投影！`[0x4a18..0x4af0]`） |

4 类光源的射线精确解析求交（`[0x04bc..0x15cc]`）：
- **Type 0（点光源，`[0x0ec0..0x0f18]`）**：标准射线-球求交，输出单区间 `[v60, v61]`。
- **Type 1（聚光灯，`[0x04c0..0x0c04]`）**：同时解析求解（a）外圆锥 + 近/远截平面（`[0x0540..0x0758]`）、（b）外包围球截断（`[0x0710..0x0758]`）、（c）当存在内/次截头圆锥或胶囊光束段时（`[0x077c..0x0b58]`），进一步求解截头圆台与圆柱交点，并通过 `[0x0b60..0x0bfc]` 的重叠判断 `|max(a0,b0) - min(a1,b1)| < 0.001` 决定合并为单区间，还是拆分为**两段不连续区间 `[v60, v61]` 与 `[v47, v48]`**（典型场景：视线横向穿透空心或带中心遮挡/双锥截头的聚光束，由此驱动 Half 1 与 Half 2 双步进路径！）。
- **Type 2（胶囊/灯管光源，`[0x0c18..0x0ebc]`）**：解析求交射线与有限长圆柱体 + 两端半球帽的最小入口与最大出口（`[0x0c84..0x0eb4]`）。
- **Type 3（矩形面光 / 挡光板 Barn-Door 光源，`[0x0f20..0x14a8]`）**：先与外球求交，再用光源正面平面裁剪掉背向半球（`[0x0fa4..0x1094]`）；当两个半张角任一 `< pi`（`0x40490fdb`）时，利用 **Rodrigues 轴角旋转公式**（`[0x10a0..0x1320]`）将光源法线绕切向量与副切向量正负旋转，现场构造 4 个斜挡光板平面并裁剪 `[v60, v61]`（`[0x1324..0x14a4]`）。
- **任意自定义硬裁剪面（`[0x14c0..0x15cc]`）**：同时收紧 `[v60, v61]` 与 `[v47, v48]`。

### 9.8.4 10 点重要性感知自适应步数与非线性采样分布（`[0x16f0..0x2788]`）

若 `CB[s4+0xca0][0x938] & 0xff` 为 0（非固定步数调试模式），Shader 7 会针对每个活跃光源的每个有效射线区间执行**基于感知亮度的动态步数估算**：

1. **基础步数上限（`[0x16f8..0x1790]`）**：结合区间起点距离 `tStart` 与长度 `segLen`：
   $$N_{\text{base}} = \max\!\left(4,\; \min\!\left(\lceil 100 \cdot \text{segLen} \rceil,\; 32 - 20\sqrt{\text{saturate}(0.2\, t_{\text{start}})}\right)\right)$$
   再乘以每光源 6-bit 质量因子 `q * (2 / 63)`（`0x3d020821 = 0.03174603f`）。
2. **10 点（`k = 0/9, 1/9, ..., 9/9`）分段衰减预积分（`[0x17a8..0x23e8]`）**：
   - 按 4 类光源分别展开 10 个采样点（`0.1111111` 至 `0.8888889` 对应 `1/9..8/9`）：点光与聚光直接全展开 10 点，胶囊光以 5x 展开循环 2 轮（`s2 = 0, 5 -> 10`，每点向灯管线段投影求最近距离），面光取线段最近点；
   - 累加距离衰减权重 `sum(r0^2 / (d_k^2 + r0^2))` 与平方窗函数 `sum(saturate(1 - (d_k^2 * invR^2)^2)^2 * saturate(10000 * d_k^2))`，乘以光源感知亮度 `dot(color, (0.2125, 0.7154, 0.0721)) * intensity * envDensity`。
3. **固定 `g = 0.8` Henyey-Greenstein 峰值评估与 4 次根步数缩放（`[0x23f0..0x2530]`）**：
   - 取区间起止两端的较大方向余弦 `c = max(|cosTheta0|, |cosTheta1|)`，代入固定 `g = 0.8` 的 HG 相函数：
     $$P_{0.8}(c) = \frac{1 - 0.8^2}{4\pi (1 + 0.8^2 - 1.6\,c)^{3/2}} = \frac{0.02864788}{(1.64 - 1.6\,c)^{3/2}}$$
     （精确对应汇编常量 `0x3ceaaef8`, `0x3fd1eb86`, `0xbfcccccd`！）。
   - 乘以估算光学散射 `(1 - exp(-envDensity * segLen)) / envDensity` 和 3D 预积分透射率 `SRV[s5+0x060]`（`[0x16d0]`），再除以当前已累积像素散射亮度 + 场景参考亮度得到相对视觉贡献比 `rel = saturate(estPeak / (accumMax + max(1e-4, sceneRef)))`，施加 `smoothstep` 后的四次方根压缩：
     $$N_{\text{steps}} = \max\!\left(2,\; \text{round}\!\left(N_{\text{base}} \cdot \big(3\cdot\text{rel}^2 - 2\cdot\text{rel}^3\big)^{1/4}\right)\right)$$
4. **聚光灯非均匀有理步进分布（`[0x2538..0x2784]`）**：对聚光灯按区间起止点到光源距离比 `r = d0 / (d0 + d1)` 计算偏置系数 `bias = 0.8 - 1.6 * r`（`[-0.8, +0.8]`，`[0x2580..0x259c]`），通过双曲有理扭曲函数 $u'(u) = \frac{u}{u + k(1-u)}$（`k = (bias > 0) ? 1/(1 - sqrt(|bias|)) : (1 - sqrt(|bias|))`）自动在靠近聚光灯尖端的高亮度梯度区域加密采样步长，在远端拉宽步长！

### 9.8.5 主步进循环内部物理管线（`[0x2630..0x4bec]`）

每步在抖动采样点 `P = dir * (t + dt * jitter)` 依次执行以下 7 个子阶段：

1. **地雾高度图 + 3D 湍流风移扰动（`[0x27bc..0x29a8]`）**：当采样点高度 `P.z < SceneGlobal.FogMaxZ`（`SRV[s4+0x120][0x6dc]`）时，按距离缩放扰动强度 `CB[0x7bc] * saturate(t * s8 + s9)` 采样 3D 湍流风移噪声 `SRV[s4+0x300]`（偏移 XY 与 Z），再采样 2D 地雾高度/密度图 `SRV[s4+0x320]`（`dmask:0x5` = `.r, .b`），按 `saturate((heightMap - P.z) / fogThickness) * densityMask` 累加地雾散射与消光。
2. **视锥 `32x6` 聚类雾体评估（最多 160 个变形盒/变形椭球，`[0x29fc..0x2fe0]`）**：
   - 将当前步进深度归一化至 32 层深度切片 `zBin = uint(32 * zNorm)`，先读取 3D 雾体簇纹理 `SRV[s4+0x740]` 的第 `6 * zBin + 5` 层作为 5-bit 粗桶掩码（经 Wave32 DPP OR 归约），再仅遍历活跃桶 `b`（`s_ff1_i32_b32` 至 `31 - s_flbit_i32_b32`）读取 `6 * zBin + b` 层的 32-bit 雾体掩码（同样 DPP 标量化遍历）。
   - 对每个命中的雾体 `id = b * 32 + bit`：读取 `CB[s4+0xc80]` 中步长 144B 的雾体结构及格式化缓冲 `SRV[s4+0x0a0]` 的散射/消光 RGB，执行与 Shader 4 完全一致的 `InverseTaperedTransform`（`[0x2c4c..0x2c98]`）；按 `shapeBit` 选择变形盒 `|ux|, |uy|, |uz|` 或变形椭球 `r = length(u)` 的三轴幂次衰减；可选采样 3D 密度噪声 `SRV[s4+0x560]`（`[0x2e00]`）；支持叠加（`blendMode == 0`）或覆盖混合（`lerp` 覆盖，`[0x2ef4..0x2f70]`），同时混合局部雾体对光源可见性的权重 `v92`（5-bit 打包 `/31.0`，`0x3d042108`）。
3. **8 相位无缝 3D 噪声密度调制（`[0x300c..0x3238]`）**：在近距衰减区 `saturate(t * s2 + s3) < 1.0` 且噪声幅度非零时，使用常量池 **Table B**（`float3[9]`）执行双相位 3D 噪声混合 `lerp(noise(uvw0), noise(uvw1), s11)`，经 `smoothstep` 重映射后调制当前步进点的散射与消光密度。
4. **软自定义裁剪面与阴影计算（`[0x3348..0x37dc]`）**：
   - 若开启软裁剪面，循环累加 `prod(saturate(dot(P - lightPos, plane.xyz) + plane.w)^2)`（`[0x33d0..0x342c]`），并可按 `bit27` 取反。
   - 若 `shadowIdx != 0x1ff`（`[0x3490..0x3788]`），从阴影描述符表 `SRV[s4+0x000]`（stride `0x88 = 136B`）判断阴影类型 `s2 & 3`：
     - **`type == 3`（2D 透视聚光阴影，`[0x34e0..0x35e8]`）**：经 4x3 投影矩阵变换，从 bindless 堆 `s[6:7]` 取出 2D 阴影纹理描述符，调用 `image_sample_c_lz`（比较器 `0x3092` = `LEQUAL`）；
     - **`type != 3`（全向点光/面光 2D-Array CubeMap 阴影，`[0x35f0..0x3748]`）**：利用 RDNA2 硬件立方体指令 `v_cubeid_f32 / v_cubema_f32 / v_cubesc_f32 / v_cubetc_f32` 计算面片索引与 UV，右移 `s2` 支持多面片打包，调用 `image_sample_c_lz`（`dim:SQ_RSRC_IMG_2D_ARRAY`）。
   - 用光源阴影不透明度 `shadowOpacity`（`+0x60` 最高字节 `/255`）做软化 `lerp(1.0, shadow, shadowOpacity)`，若总有效光照因子归零则跳过后续光照与纹理采样。
5. **4 类光源辐射度、4-tap 抗锯齿 Cookie、Bindless IES 与 Girard 球面超角面光源（`[0x37e0..0x4880]`）**：
   - **Type 1 聚光灯（`[0x38a8..0x3dcc]`）**：读取光束衰减表 `SRV[s4+0x040]`，计算聚光角平滑衰减与径向衰减；若绑定了 Cookie 贴图（`s42`），沿当前射线步长区间 `[tStart, tEnd]` 在 `(0.25*j + 0.25*jitter)`（`j=0..3`）处执行 **4-tap 超采样 2D Cookie 滤波**（`[0x3a40..0x3d24]`，消除细长聚光束穿越薄雾时的锯齿条纹！）；若绑定第二投影贴图（`s41`），按距离控制显式 Mip LOD 调用 `image_sample_l`（`[0x3d40..0x3dc8]`）。
   - **Type 0 点光源 & Type 2 胶囊光（`[0x3dd0..0x407c]`）**：计算反平方衰减与胶囊线段最近点方向，通过 RDNA2 `v_cube*` 指令从 bindless 堆采样 **CubeMap Cookie（`LOD 0`）** 与 **CubeMap 模糊投影/IES（`LOD = 40 * radius`）**。
   - **Type 3 矩形面光源（`[0x4080..0x4718]`）**：先求取矩形面法线前向判断（`[0x40a0]`）与双向 Barn-Door 平滑衰减；随后在 `[0x42bc..0x4618]` 将矩形 4 个顶点投影到单位球面，计算 4 条边界大圆的单位法向量，调用 **4 次 5 阶极小极大 `acos` 多项式**（系数 `c0=1.570796, c1=-0.2145329, c2=0.08797309, c3=-0.04513027, c4=-0.004360132, c5=0.01946747`）求取 4 个球面内角 $\theta_0..\theta_3$，代入 **Girard 球面超角定理**解析求得面光源立体角：
     $$\Omega = \max\!\left(0,\; \theta_0 + \theta_1 + \theta_2 + \theta_3 - 2\pi\right)\qquad (\text{0xc0c90fdb} = -2\pi)$$
     最后可选采样 2D 面光 Cookie 与按距离模糊的 2D 投影贴图（`[0x4620..0x4714]`）。
6. **动态每光源各向异性 Henyey-Greenstein 相函数与前景/背景双层积分（`[0x4830..0x49c8]`）**：
   - 有效相函数偏心率 $g_{\text{eff}} = g_{\text{medium}} \cdot (1 - \text{lightBias})$（`lightBias = (s17 >> 25) / 127.0`），计算标准单瓣 HG：$P(\cos\theta) = \frac{1 - g_{\text{eff}}^2}{4\pi (1 + g_{\text{eff}}^2 - 2 g_{\text{eff}} \cos\theta)^{3/2}}$。
   - 当步进跨越半透明/水面深度 `v11`（`t < v11 < t + dt`）时，在 `[0x4944..0x49c8]` 精确截断当前子步 `dt_front = v11 - t` 执行解析积分并锁存至前景散射累加器 `(v22, v21, v20)`，保证透明水面/玻璃前后两侧局域体积光的精确深度切分！
7. **稀疏 `1/9` 像素 68 层指数 3D Froxel 回写与体积运动矢量生成（`[0x49cc..0x4cd0]` & `[0x82b8..0x84f4]`）**：
   - 使用无符号除法魔数 `v_mul_hi_u32 0xaaaaaaab`（`[0x49dc..0x4a7c]` 与 `[0x83e4..0x8424]`）筛选 `x % 3 == 0 && y % 3 == 0` 的 `1/9` 稀疏像素。当当前步进贡献在阈值 `0.0001f` 以上时，按指数深度公式：
     $$z_{\text{slice}} = \text{int}\!\left(68.0 \cdot s_2 \cdot \log_2\!\left(1.0 + s_3 \cdot \text{saturate}(t / z_{\max})\right)\right)$$
     （`0x42880000 = 68f`，与 `[0x16ac..0x16c4]` 透射查表完全同构！）执行 RMW 累加写入 3D 局域光散射 Froxel UAV `UAV[s5+0x120]`，并追踪该稀疏柱的活跃最小/最大切片 `v15 / v5` 于尾声写入 `UAV[s5+0x160]` 与 `UAV[s5+0x100]`。
   - **移动光源体积运动矢量累积（`[0x4a18..0x4af0]` & `[0x4bf8..0x4cd0]`）**：每步用光源上一帧变换矩阵 `light + 0x190` 将采样点重投影到上一帧世界坐标并按散射峰值权重 `v68` 加权平均；区间结束后将加权质心乘以上一帧 ViewProj 矩阵 `CB[s5+0x1e0][0x1a0]` 得到屏幕空间体积运动矢量，连同加权深度与总权重累加写入 `UAV[s5+0x1a0]`（`[0x84e8]`）——直接喂给 Shader 6 的 `SRV[s5+0x100]` 驱动全分辨率时域重投影！

```hlsl
// [0x0000..0x84f4] CS_GatherRaymarchedLocalLightsClassified0 (8x4 Indirect Tile, Wave32)
static const int    kFramePhase4[4] = { 0, 2, 1, 3 };                     // cpool +0x000
static const float3 kNoisePhase9[9] = {                                   // cpool +0x010
    {0,0,0}, {0.5,0,0}, {0,0.5,0}, {0,0,0.5},
    {0.5,0.5,0}, {0.5,0,0.5}, {0,0.5,0.5}, {0.5,0.5,0.5}, {0,0,0}
};

void RaymarchLightInterval(Light512 L, float t0, float t1, inout AccumState S) {
    // Half 1 [0x1600..0x4d0c] / Half 2 [0x4d10..0x83c8] 完全同构
    float tStart = max(0.0f, t0);
    if (t1 <= tStart) return;
    float3 T_ray = Tex3DTrans.SampleLevel(SampClampTri, float3(uv, ExpZ(tStart)), 0).rgb;
    float  N     = EstimateAdaptiveSteps_10Pt_HG08(L, tStart, min(t1, sceneDepth), T_ray, S);
    float  bias  = (L.Type == 1) ? ComputeSpotDistBias(L, t0, t1) : 0.0f;

    float t = tStart;
    for (int step = 0; step < int(N) && t < tEnd; ++step) {
        float dt = WarpStepRational(step, N, bias) * (tEnd - tStart);     // [0x2638..0x2778]
        float3 P = rayDir * (t + dt * jitter);                            // [0x277c..0x279c]

        // 1. 地雾高度图 + 3D 湍流 + 32x6 簇 160 雾体 (InverseTaperedTransform) + 8 相位 3D 噪声
        MediumSample M = EvalGroundFog_And_160ClusteredVolumes_And_8PhaseNoise(P, t, kNoisePhase9);

        // 2. 软裁剪面 + Bindless 2D 透视阴影 / 2D-Array CubeMap 阴影
        float vis = EvalSoftClipPlanes(L, P) * EvalBindlessShadow_2D_Or_CubeArray(L, P);
        if (vis > 0.0f) {
            // 3. 4 类光源解析光照: Spot(4-tap Cookie) / Point&Capsule(Cube Cookie/IES) / Area(Girard 4*acos-2pi)
            float3 lightIrrad = EvalLightRadiance_Cookie_IES_Girard(L, P, t, t + dt) * vis;
            // 4. 动态 HG 相函数: g_eff = M.g * (1 - L.isoBias)
            float  phase = HenyeyGreenstein(dot(-rayDir, L_dir), M.g * (1.0f - L.isoBias));
            float3 inScat = lightIrrad * phase * M.sigmaS;

            if (t < transSplitZ && transSplitZ < t + dt)                  // [0x4944..0x49c8]
                AccumFrontSplit(S, inScat, M.sigmaT, T_ray, transSplitZ - t);
            float3 stepTrans = exp2(-1.442695f * dt * M.sigmaT);
            float3 dL = T_ray * inScat * (1.0f - stepTrans) / max(1e-6f, M.sigmaT);
            S.TotalInScat += dL;
            T_ray *= stepTrans;
            AccumPrevLightMotionCentroid(S, L.PrevMatrix, P, max3(dL));   // [0x4a18..0x4af0]

            if ((pix.x % 3 == 0) && (pix.y % 3 == 0) && max3(dL * thresholdScale) > 1e-4f) {
                int slice = int(68.0f * ExpZ(t));                         // [0x4b68..0x4bb8]
                UAV_FroxelLocalLight[int3(pix / 3, slice)].rgb += dL;
                S.MinSlice = min(S.MinSlice, slice); S.MaxSlice = max(S.MaxSlice, slice);
            }
        }
        t += dt;
    }
    ProjectAndAccumVolumetricMotionVector(S);                             // [0x4bf8..0x4cd0]
}

[numthreads(8, 4, 1)]
void CS_GatherRaymarchedLocalLightsClassified0(uint2 gtid : SV_GroupThreadID, uint gid : SV_GroupID) {
    uint2 pix = UnpackIndirectTile8x4(BufTileList[gid], gtid);            // [0x00a8..0x010c]
    for (uint bucket = 0; bucket < 12; ++bucket) {                        // 384 lights max
        uint waveMask = WaveActiveBitOr(BufLightBitmask[tileIdx * 13 + 1 + bucket]); // DPP8+permlanex16
        while (waveMask != 0) {
            uint bit = firstbitlow(waveMask); waveMask ^= (1u << bit);
            Light512 L = BufLights[(bucket << 5) + bit];
            float4 segs = IntersectLight4Types_And_HardClipPlanes(L, rayDir); // [t0,t1,t2,t3]
            RaymarchLightInterval(L, segs.x, segs.y, S);                  // Half 1
            RaymarchLightInterval(L, segs.z, segs.w, S);                  // Half 2 (Spot 2nd segment)
        }
    }
    if (pix.x % 3 == 0 && pix.y % 3 == 0) WriteFroxelSliceMinMax(pix / 3, S.MinSlice, S.MaxSlice);
    UAV_TotalScat[pix].rgb += preExp * S.TotalInScat;                     // [0x8498..0x84b0]
    UAV_FrontScat[pix].rgb += preExp * S.FrontInScat;                     // [0x84b8..0x84dc]
    UAV_VolMotion[pix]      = float4(S.MvXY, S.MeanDepth, S.WeightSum);   // [0x84e8]
}
```

---

## 9.9 全方向嵌入式常量池与关键数学常量总汇

### 9.9.1 588 字节嵌入式常量池汇总

| 所在 Shader | 常量池大小 | 基址 PC (`s_getpc_b64`) | 结构布局 | 核心用途 |
| :--- | ---: | :--- | :--- | :--- |
| Shader 1 (`CS_CloudDensityField`) | 32B | `0x0790` | `int2[4]` | 4 对角采样偏移 `{(1,1),(-1,1),(-1,-1),(1,-1)}`，与中心构成 5-tap (`*0.2f`) 云场通道平滑核 |
| Shader 6 (`CS_ReconstructRaymarch_High`) | 432B | `0x4544`, `0x4564`, `0x4674` | `int2[4]` + `2 x int2[17]` + `2 x int2[8]` | 2x2 子像素顺时针坐标表 + 5x5 奇偶帧棋盘分区表（中心 3x3 必采 + 外环 16 格奇偶交替 8+8 早退） |
| Shader 7 (`CS_GatherRaymarchedLocalLightsClassified0`) | 124B | `0x84fc`, `0x850c` | `int32[4]` + `float3[9]` | 4 帧时域相位 `{0,2,1,3}` + 半单位立方体 `{0,0.5}^3` 8 顶点加第 9 项 `(0,0,0)` 回绕表，用于 8 相位 3D 噪声无分支无缝混合 |

### 9.9.2 关键物理与数值常量精确溯源

| 十六进制字面量 | 精确浮点值 | 数学解析式 | 首次出现位置与物理意义 |
| :--- | :--- | :--- | :--- |
| `0xbfb8aa3b` / `0x3fb8aa3b` | `-1.442695` / `+1.442695` | $\mp 1 / \ln 2$ | Shader 2/3/6/7：将自然指数 $e^{-\tau}$ 转换为硬件 `v_exp_f32` ($2^x$) |
| `0xc4b4563e` | `-1442.695` | $-1000 / \ln 2$ | Shader 6 `[0x41a0]`：远景 1000m 海洋/地形水体 Beer-Lambert 消光 |
| `0xbcec5f03` | `-0.0288539` | $-0.02 / \ln 2$ | Shader 2 `[0x1c94]`：云内闪电衰减系数 $\sigma = 0.02\,\text{m}^{-1}$ |
| `0x3da2f983` / `0x3ea2f983` | `0.07957747` / `0.3183099` | $1/(4\pi)$ / $1/\pi$ | Shader 2/6/7：球面各向同性 / Henyey-Greenstein 归一化因子与 Lambert 归一化 |
| `0x3ceaaef8` / `0x3fd1eb86` / `0xbfcccccd` | `0.02864788` / `1.64` / `-1.6` | $\frac{1-0.8^2}{4\pi}$, $1+0.8^2$, $-2(0.8)$ | Shader 7 `[0x2494..0x24cc]`：固定 $g=0.8$ 的 HG 相函数（10 点步数估算） |
| `0x3ff47645` / `0x403758b4` / `0xbf060a92` | `1.909859` / `2.864789` / `-0.5235988` | $6/\pi$, $9/\pi$, $-\pi/6$ | Shader 2 `[0x05d4..0x0604]` & Shader 6 `[0x30ac..0x30dc]`：Mie 2D LUT 宝光 `[0°,20°]` 与云虹 `[30°,60°]` 展开映射 |
| `0x3f1e377a` | `0.618034` | $(\sqrt{5}-1)/2$ | Shader 6 `[0x2fc0]`：16 帧卷云蓝噪声黄金比例时域推进 |
| `0x3f62dfcf / 0x3f82fc67 / 0x3f5bab79` | `0.8862275 / 1.023328 / 0.8580852` | Ramamoorthi L2 SH 系数 | Shader 6 `[0x3a54..0x3b70]`：7 切片 9 系数球谐辐照度卷积 |
| `0x3ca3d70a` / `0x3f7ae148` | `0.02` / `0.98` | 水体 $F_0 = 0.02$, $1 - F_0$ | Shader 6 `[0x3de4..0x3e24]` & `[0x3f60..0x3f68]`：远景海面 Schlick 菲涅尔 |
| `0x3f1921cd..0x3ed3a062` | `0.598172..0.413333` | Walter/Heitz Beckmann $\Lambda(a)$ | Shader 6 `[0x3ce8..0x3d28]`：$a < 1.6$ Smith-Beckmann 遮蔽函数有理近似 |
| `0x3c9f7a3d..0x3fc90fdb` | 5 阶 `acos` 系数 + `-6.283185` | Girard 球面超角 $\sum\theta_i - 2\pi$ | Shader 7 `[0x4448..0x4618]`：矩形面光源解析立体角积分 |
| `0x477f8000 / 0x37800000 / 0x07804000` | `65408.0` / `2^-16` / `(15<<23)+(1<<14)` | 软件 `R9G9B9E5_SHAREDEXP` | Shader 2/5/6：13 指令无分支 IEEE-754 对阶打包 |

### 9.9.3 架构设计亮点总结

1. **三层时间分片与稀疏回写实现主机 60fps 预算下的电影级体积管线**：云多散射缓存采用 `2x2x2` 时间分片 + Wave64 无屏障 LDS 8 方向归约（每帧仅算 1/8 体素）；云密度阴影图采用 `2x2` 时间分片并压缩为 3 参数线性光学厚度剖面；局域光体积散射则通过间接 `8x4` 瓦片分类 + DPP 波前标量化遍历 + 10 点动态步数缩减 + `1/9` 稀疏像素 68 层 Froxel 回写，把 384 局域光与 160 雾体簇的实时体积步进控制在单核内完成。
2. **高度自洽的时空抗锯齿闭环**：Shader 7 专门使用光源上一帧矩阵 `light+0x190` 为移动局域光（如车灯）计算辐射加权体积运动矢量；Shader 6 结合 2KB LDS 瓦片、17+8 奇偶棋盘双边滤波、以及能识别浓云遮挡（`T < 0.05`）的 5-tap 深度/不透明度感知 `Gather4` Catmull-Rom 历史重投影消除闪烁；Shader 5 甚至在施加屏幕空间球面热浪折射后反向修正 TAA 速度缓冲，杜绝折射波纹鬼影。
3. **解析几何与物理近似的极致结合**：从 4 层云甲板双频 3D Worley 侵蚀、2D 实测 Mie 宝光/云虹 LUT + 卷云双瓣 HG (`g` 与 `2g/3`)、到锥台变形雾体的精确二次逆变换、聚光灯双不连续区间解析求交、矩形面光源 Girard 球面超角立体角以及远景海面 7 切片 L2 SH + Smith-Beckmann 高光 BRDF，整套 `scattering_transmittance_system` 在单一子系统内无缝融合了离线级辐射传输精度与 RDNA2 硬件级指令微架构优化。
