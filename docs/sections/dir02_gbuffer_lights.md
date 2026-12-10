# 方向 2：6-Surface FP16 压缩 G-Buffer 打包、屏幕分块深度/法线锥预计算与 512B 11 平面裁剪光源 3D 聚类

本节对 RAGE 9 (GTA VI) 延迟渲染前端与 3D 世界空间光源聚类管线中的 5 个 RDNA2 Wave64 着色器进行逐条 ISA 反编译与数学级还原（总计 4,391 条指令，0 条解码失败指令）。

> 注：经 ISA 实证，`PS_DeferredTextured` 实际执行 `exp mrt0..mrt4 compr`（5 张颜色 MRT，其中 MRT0..MRT3 为 RGBA 压缩导出，MRT4 为 RG16F 速度场），配合硬件 `Depth/Stencil` 缓冲构成 6 表面延迟几何缓冲（此外 `CS_GenerateNormalConesFirstPass` 还会读取一张贴花/叠加法线缓冲 `reg=120`）。`CS_DepthProcessing` 并非采用 32-bit 深度切片 bitmask，而是执行半分辨率最大深度导出、GI 级联体素占据标记、16x16 分块模板分类与极值深度/最近最远像素精确坐标打包，以及 32x32 粗分块潮湿/水洼原子掩码规约。`CS_ClusterLightsWorldSpaceIntensityBased` 并非使用原子计数器维护光源索引列表，而是基于 4x4x4 Morton 顺序超级单元的 Wave64 协作粗筛 + `s_ff1_i32_b32` 细筛，并通过 `v_alignbyte_b32` 字节位移实现零原子开销的稀疏 248 光源（8x32-bit）位图存储。

---

## 0. 全局管线架构与核心数据布局总览

![图 3 · 6-Surface G-Buffer 位布局与双开方 F0 精度曲线](../figures/fig03_gbuffer_6mrt_and_rtz_curve.svg)

### 0.1 G-Buffer 5-MRT + Depth/Stencil 通道编码总表（经 PS/CS 交叉验证）

| 目标表面 | 导出指令 | 通道 | 精确编码公式（来源与消费端双验证） | 用途 |
| :--- | :--- | :--- | :--- | :--- |
| **MRT0** (`reg=113`) | `exp mrt0 v0,v0,v1,v1 compr` | `.rgb` | `albedo.rgb * saturate(1.0 - metallic)` | 线性漫反射反照率（Diffuse Albedo） |
| **MRT0** | 同上 | `.a` | `hasFeature ? (5.0 / 255.0) : 0.0`（通用 5-bit ID `[0..29] / 255.0`） | 5-bit 着色模型 / 材质特性 ID（`CS_GenerateNormalConesFirstPass` 按 `uint(a*255) & 31` 解码为 30 项特性掩码表） |
| **MRT1** (`reg=114`) | `exp mrt1 v2,v2,v3,v3 compr` | `.r` | `1.0 - roughness`（已叠加菲涅尔掠射粗糙度与几何高光抗锯齿） | 光滑度（Smoothness） |
| **MRT1** | 同上 | `.gba` | 24-bit 八面体法线 `packed = (octY12 << 12) \| octX12` 拆分至三字节：`g=(p&0xFF)/255`, `b=((p>>8)&0xFF)/255`, `a=((p>>16)&0xFF)/255` | 24-bit 高精度八面体法线（`12+12 bit`，量化系数 `2047.5`，解码系数 `2/4095`） |
| **MRT2** (`reg=115`) | `exp mrt2 v4,v4,v5,v5 compr` | `.rgb` | `sqrt(1.0 - sqrt(1.0 - F0_eff.rgb))`（逆公式 `F0 = 1 - (1 - y^2)^2`） | 双端高分辨率非线性压缩高光基础反射率 `F0`（同时增强 `0.04` 电介质段与近 `1.0` 金属段精度） |
| **MRT2** | 同上 | `.a` | `hasFeature ? detailOrCavityParam : 0.5`（特定着色模型下高 4 位存 `translucency / 15`） | 材质扩展参数 / 次表面或半透强度 |
| **MRT3** (`reg=116/117`) | `exp mrt3 v6,v6,v7,v7 compr` | `.r` | `saturate(0.5 + 0.5 * copysign(sqrt(abs(h_norm)), h_norm) + IGN_dither)` | 有符号平方根压缩视角射线微位移/视差深度偏移（`0.5` 为零点） |
| **MRT3** | 同上 | `.g` | `saturate(wetness + IGN_dither)` | 表面潮湿度 / 水洼系数（`CS_DepthProcessing` 读取并结合雨水图生成 32x32 粗块潮湿掩码） |
| **MRT3** | 同上 | `.ba` | `b = (entityIdx & 0xFF) / 255.0`, `a = ((entityIdx >> 8) & 0xFF) / 255.0` | 16-bit 实体/材质覆盖表索引（直接索引 `stride=48B` 的实体表） |
| **MRT4** | `exp mrt4 v8,v8,off,off done compr vm` | `.rg` | `prevScreenPos.xy / prevScreenPos.w - SV_Position.xy + 0.5 * jitterDelta.xy` | FP16 屏幕空间速度场（Motion Vector，2 通道压缩导出） |
| **Depth/Stencil** (`reg=59/118`) | 硬件光栅化输出 | `D / S` | Reverse-Z 深度（`1.0`=近平面，`0.0`=远平面/天空）；8-bit 模板（`(S & 7) == 7` 表示天空） | 分块深度极值、天空判别、GI 探测体标记与材质分块分类 |

---

## 1. `PS_DeferredTextured_1dd8bdf5_Wrapped`（轻量/无贴图延迟几何导出变体）

### 1.1 元信息与资源绑定表

- **Stage / Wave**：Pixel Shader / Wave64
- **代码区间 / 指令数**：`0xf20..0x11fc`（732 字节），125 条指令，0 坏字，0B 常量池
- **硬件寄存器配置**：`HW_REG_MODE[3:2] = 3`（FP16/FP64 舍入模式设为 **RTZ**，用于 16-bit 属性插值）；`m0 = s17`（LDS 属性插值基址）
- **Pixel Inputs（3 组插值属性）**：
  - `v0, v1`：重心坐标 `(I, J)`；`v2, v3`：`SV_Position.xy`
  - `attr0.xyz`（`mask=15, flags=2`, FP32）：顶点漫反射基础色 `albedo.rgb`
  - `attr1.xy`（`mask=3, flags=26`, **FP16 压缩打包**）：`attr1.x.lo = N.x`, `attr1.x.hi = N.y`, `attr1.y.lo = N.z`
  - `attr2.xyw`（`mask=15, flags=2`, FP32）：上一帧裁剪/屏幕齐次坐标 `prevPos.xyw`

| 槽位 / 基址 SGPR | `tbl_off` (DW) | 字节偏移 | 寄存器号 | Stride | 描述符大小 | 语义还原与读取偏移 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Table slot 0 (`s8`) | `0x1b8` (440) | `0x6e0` | `srv reg=15` | 2048 B | 4 DW | `g_FrameGlobals`：`+0x5f0` 读取 `uint frameIndex` |
| Table slot 1 (`s9`) | `0x008` (8) | `0x020` (32) | `srv reg=11` | 68 B | 4 DW | `g_InstanceData`：`+0x14` (20) 读取 `uint entityIndex16` |
| Table slot 1 (`s9`) | `0x018` (24) | `0x060` (96) | `srv reg=18` | 288 B | 4 DW | `g_ViewData`：`+0x44` (68) 读取 `float2 jitterDelta` |

### 1.2 带 PC 溯源的完整 HLSL 伪代码

```hlsl
// PS_DeferredTextured_1dd8bdf5_Wrapped
struct GBufferOut {
    float4 mrt0 : SV_Target0;
    float4 mrt1 : SV_Target1;
    float4 mrt2 : SV_Target2;
    float4 mrt3 : SV_Target3;
    float2 mrt4 : SV_Target4;
};

GBufferOut PS_DeferredTextured_Simple(
    float4 svPos   : SV_Position,     // v2, v3
    float4 attr0   : ATTRIB0,         // .xyz = baseColor
    min16float3 attr1N : ATTRIB1,     // attr1.x.lo=N.x, attr1.x.hi=N.y, attr1.y.lo=N.z
    float4 attr2Prev   : ATTRIB2)     // .xyw = prevScreenPosHomogeneous
{
    // [0x0000..0x0048] 设置 FP16 RTZ 舍入模式并执行 16-bit 硬件法线插值
    // hwreg(HW_REG_MODE, 2, 2) = 3 (RTZ)
    half ny_h = interp_f16(attr1.x.hi); // v14
    half nx_h = interp_f16(attr1.x.lo); // v8
    half nz_h = interp_f16(attr1.y.lo); // v9

    // [0x004c..0x00d4] 加载描述符与标量缓冲区参数，同时插值 FP32 属性
    float3 baseColor = float3(attr0.x, attr0.y, attr0.z); // v16, v17, v18
    float  prevX     = attr2Prev.x;                       // v20
    float  prevY     = attr2Prev.y;                       // [0x0158..0x016c] v14
    float  invPrevW  = rcp(attr2Prev.w);                  // [0x00cc] v21

    float2 jitterDelta = g_ViewData.Load2(68);            // [0x00bc] s[4:5]
    uint   frameIndex  = g_FrameGlobals.Load(0x5f0);      // [0x00c4] s6
    uint   entityIdx   = g_InstanceData.Load(20);         // [0x00d0] s2

    // [0x005c..0x0100] 混合精度 FP16->FP32 第一次法线归一化（v_fma_mix_f32）
    float lenSq0 = float(ny_h) * float(ny_h) + float(nx_h) * float(nx_h) + float(nz_h) * float(nz_h);
    float rsq0   = rsqrt(lenSq0);
    float3 N     = float3(float(nx_h) * rsq0, float(ny_h) * rsq0, float(nz_h) * rsq0); // v8=x, v7=y, v9=z

    // [0x00d8..0x0110] 零视差偏移的编码初始化：copysign(sqrt(0), 0) * 0.5 + 0.5 = 0.5
    float parallaxEncodedBase = saturate(asfloat(bfi(0x80000000u, 0u, 0u)) * 0.5f + 0.5f); // v6 = 0.5

    // [0x0114..0x0154] G-Buffer 打包前二次精确归一化
    float rsq1 = rsqrt(dot(N, N));
    float nx = N.x * rsq1; // v13
    float ny = N.y * rsq1; // v22
    float nz = N.z * rsq1; // v9

    // [0x0120..0x0198] Jorge Jimenez 时域交错梯度噪声（Temporal IGN）抖动
    float framePhase = float((frameIndex + 19u) & 63u);                  // v19
    float2 ditherPos = svPos.xy + 5.588238f * framePhase;                // v5=x, v4=y
    float ign = frac(52.98292f * frac(0.06711056f * ditherPos.x + 0.00583715f * ditherPos.y));
    float dither = ign * (2.0f / 255.0f) - (1.0f / 255.0f);              // v1 in [-1/255, +1/255]

    // [0x0164..0x0270] 无分支 24-bit 八面体法线编码（12-bit octX + 12-bit octY -> 3 字节）
    float invL1 = rcp(abs(nx) + abs(ny) + abs(nz));                      // v11
    float px = nx * invL1;
    float py = ny * invL1;
    float foldZ = saturate(-nz * invL1);                                 // max(0, -pz)
    float octX = px + (px >= 0.0f ? foldZ : -foldZ);                     // v0 in [-1, 1]
    float octY = py + (py >= 0.0f ? foldZ : -foldZ);                     // v9 in [-1, 1]
    uint  qX   = uint(octX * 2047.5f + 2047.5f);                         // [0..4095], v0
    uint  qY   = uint(octY * 2047.5f + 2047.5f);                         // [0..4095], v2
    uint  oct24 = (qY << 12) | qX;                                       // [0x0234] 24-bit packed
    float octByte0 = float(oct24 & 0xFFu)         * (1.0f / 255.0f);     // v19 -> MRT1.g
    float octByte1 = float((oct24 >> 8)  & 0xFFu) * (1.0f / 255.0f);     // v20 -> MRT1.b
    float octByte2 = float((oct24 >> 16) & 0xFFu) * (1.0f / 255.0f);     // v21 -> MRT1.a

    // [0x01e0..0x022c] 屏幕空间速度场计算（含 TAA 抖动补偿）
    float2 velocity = float2(prevX, prevY) * invPrevW - svPos.xy + 0.5f * jitterDelta; // v11, v13

    // [0x0174..0x021c] 实体表 16-bit 索引拆分 + 抖动应用
    float entityLo = float(entityIdx & 0xFFu)        * (1.0f / 255.0f);  // v14 -> MRT3.b
    float entityHi = float((entityIdx >> 8) & 0xFFu) * (1.0f / 255.0f);  // v15 -> MRT3.a
    float mrt3_r   = saturate(parallaxEncodedBase + dither);             // [0x020c] v22
    float mrt3_g   = saturate(dither);                                   // [0x01b0] v23 (wetness=0)

    // [0x0254..0x02d8] 5-MRT FP16 压缩打包导出（v_cvt_pkrtz_f16_f32 + exp compr）
    GBufferOut o;
    o.mrt0 = float4(baseColor.rgb, 0.0f);                                // [0x025c]
    o.mrt1 = float4(0.0f, octByte0, octByte1, octByte2);                 // [0x0288]
    o.mrt2 = float4(0.0f, 0.0f, 0.0f, 0.5f);                             // [0x02a0]
    o.mrt3 = float4(mrt3_r, mrt3_g, entityLo, entityHi);                 // [0x02b8]
    o.mrt4 = velocity;                                                   // [0x02d0] done compr vm
    return o;
}
```

### 1.3 RDNA2 指令级黑科技剖析

1. **`HW_REG_MODE[3:2] = 3` (RTZ) 与 `v_interp_p1ll_f16` / `v_interp_p2_f16` 16-bit 压缩插值**：指令 `0x000c` 显式将硬件寄存器 `HW_REG_MODE` 的 `FP64/FP16` 舍入模式设为 `3`（Round Toward Zero），使 `v_interp_*_f16` 直接从打包在 LDS 单槽高低 16 位中的 `attr1.x`（`high` 与非 `high`）与 `attr1.y` 插值 3 个半精度法线分量，节省 50% 的参数缓存（Parameter Cache）带宽。
2. **`v_fma_mix_f32` 零开销混合精度内联解码**：在 `0x005c..0x0100` 中，通过 `op_sel_hi:[1,1,0]` 和 `op_sel_hi:[0,1,0]` 直接将低 16 位 FP16 源操作数与 FP32 累加器/倒数平方根融合乘加，完全省去显式 `v_cvt_f32_f16` 转换指令。
3. **恒等式化简的无分支八面体折叠**：常规八面体映射对 $p_z < 0$ 分支执行 `(1 - |p_y|) * sign(p_x)`；RAGE 9 利用 $L_1$ 归一化恒等式 $|p_x| + |p_y| + |p_z| = 1 \implies 1 - |p_y| = |p_x| - p_z$，改写为 `p.xy + signNotZero(p.xy) * saturate(-p.z)`（`0x01a8..0x01dc`），仅用 1 条带 `clamp` 的乘法、2 条 `v_cndmask_b32` 与 2 条 `v_fmac_f32` 无分支完成全象限折叠。
4. **`v_cvt_f32_ubyte{0,1,2}` 硬件字节解包**：在 `0x023c..0x0264` 中直接用单周期 `v_cvt_f32_ubyte0/1/2` 从 24-bit 打包整数 `v2` 提取 3 个字节并转为浮点，避免移位与掩码指令链。

---

## 2. `PS_DeferredTextured_05defce3_Wrapped`（全功能 PBR + 湿润水洼 + 视差 + 几何高光抗锯齿变体）

### 2.1 元信息与资源绑定表

- **Stage / Wave**：Pixel Shader / Wave64（启用 `s_wqm_b64` Whole Quad Mode 支持导数与 2x2 Quad 规约）
- **代码区间 / 指令数**：`0xf20..0x1d3c`（3,612 字节），594 条指令，0 坏字，0B 常量池
- **硬件寄存器配置**：`HW_REG_FLAT_SCR_LO = 0`, `HW_REG_FLAT_SCR_HI = 0x400`；`HW_REG_MODE[3:2] = 3`（RTZ，用于 `attr2` FP16 TBN 插值）；`m0 = s16`
- **Pixel Inputs（5 组插值属性）**：
  - `v0, v1`：重心坐标 `(I, J)`；`v2, v3`：`SV_Position.xy`；`v4`：线性视角深度 `linearDepth`
  - `attr0.w`（`flags=2`）：逐顶点 LOD/透明渐变因子 `vertexFadeAlpha`
  - `attr1.xy`（`flags=2`）：主纹理坐标 `uv0`
  - `attr2.xyzw`（`flags=26`, **7 个 FP16 分量打包**）：`attr2.x.lo=N.x, attr2.x.hi=N.y, attr2.y.lo=N.z, attr2.z.lo=T.x, attr2.z.hi=T.y, attr2.w.lo=T.z, attr2.w.hi=handednessSign`
  - `attr3.xyz`（`flags=2`）：世界空间位置（用于雨水遮挡高度图采样）
  - `attr4.xyw`（`flags=2`）：上一帧齐次屏幕位置（用于速度场）

| 槽位 / 基址 SGPR | `tbl_off` (DW) | 字节偏移 | 资源类型与编号 | Stride | 语义还原与实证偏移 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Table slot 0 (`s8`) | `0x190` (400) | `0x640` | `srv reg=21` (4 DW) | 2044 B | `g_WeatherCB`：`+0x94/+0xa0` 比较采样变换；`+0xac/+0xb8` 指数采样变换；`+0xe8` 法线朝上阈值；`+0x1d4` 指数参数 FP16；`+0x1f8` 潮湿基准 FP16；`+0x214` 标志与水洼 UV 缩放；`+0x224` 水洼钳位上下限 FP16 |
| Table slot 0 (`s8`) | `0x1b0` (432) | `0x6c0` | `srv reg=5` (4 DW) | 28 B | `g_MaterialOverrides`：`+0..+11` RGB 染色倍率；`+16` 法线强度缩放 `s92`；`+20` 实体淡出阈值 `s93` |
| Table slot 0 (`s8`) | `0x1b8` (440) | `0x6e0` | `srv reg=22` (4 DW) | 2048 B | `g_FrameGlobals`：`+0x130/+0x134` 视差高度范围；`+0x138` 距离 S 曲线 4 参数；`+0x5f0` `uint3(frameIdx, ditherOffX, ditherOffY)`；`+0x620` 全局 Specular AA 缩放；`+0x6c0` 反照率高光衰减区间 `(minLum, maxLum)` |
| Table slot 0 (`s8`) | `0x2c8` (712) | `0xb20` | `srv reg=16` (4 DW) | 48 B | `g_EntityTable`：按 `entityIdx * 48 + 32` 读 uint32，高 16 位索引 `g_MaterialOverrides` |
| Table slot 0 (`s8`) | `0x310` (784) | `0xc40` | `srv reg=219` (8 DW) | 4 B | `t_PuddleMask2D`（全局/世界空间水洼遮罩图） |
| Table slot 0 (`s8`) | `0x510` (1296) | `0x1440` | `srv reg=234` (8 DW) | 4 B | `t_RainOcclusionDepth2D`（软指数雨水遮挡高度图） |
| Table slot 0 (`s8`) | `0x518` (1304) | `0x1460` | `srv reg=233` (8 DW) | 4 B | `t_RainOcclusionPCF2D`（硬件深度比较雨水遮挡图） |
| Table slot 1 (`s9->s90`) | `0x008` (8) | `0x020` (32) | `srv reg=18` (4 DW) | 68 B | `g_InstanceData`：`+0` 室内/干燥禁湿标志 `s29`；`+12` 实例潮湿字节+bit11 模式 `s31`；`+20` 16-bit 实体索引 `s17` |
| Table slot 1 (`s9->s90`) | `0x018` (24) | `0x060` (96) | `srv reg=25` (4 DW) | 288 B | `g_ViewData`：`+16/+28/+40` 3x3 相机射线重构向量；`+68..+75` `jitterDelta.xy`；`+76..+83` `invViewport.xy` |
| Table slot 1 (`s9->s90`) | `0x028` (40) | `0x0a0` | `srv reg=0` (8 DW) | 4 B | `t_AlbedoMap` (`dmask:0x7`, RGB) |
| Table slot 1 (`s9->s90`) | `0x030` (48) | `0x0c0` | `srv reg=1` (8 DW) | 4 B | `t_NormalMap` (`dmask:0x3`, BC5 XY) |
| Table slot 1 (`s9->s90`) | `0x038` (56) | `0x0e0` | `srv reg=2` (8 DW) | 4 B | `t_MetalRoughMap` (`dmask:0x3`, R=Metallic, G=Roughness) |
| Table slot 1 (`s9->s90`) | `0x040` (64) | `0x100` | `srv reg=3` (8 DW) | 4 B | `t_DetailHeightMaskMap` (`dmask:0xc`, B=Height, A=Detail/Wear Mask) |
| Table slot 1 (`s9->s90`) | `0x048` (72) | `0x120` | `cbv reg=0` (4 DW) | 0 | `cb_CameraOrigin`：`+0xc0` 读取 `float3 refOrigin` |
| Table slot 2 (`s10`) | `0x000` (0) | `0x000` | `cbv reg=4` (4 DW) | 0 | `cb_Material`：`+0` `float4(heightScale, heightBias, minDryness, grazingRoughScale)`；`+16` `float2(f0Param, featureBase)`；`+0x70` `specAAStrength`；`+0x84` `float2(maskScale, blendStrength)`；`+0x90` `float3 srgbTint` |
| Sampler Heap (`s15->s88`) | — | `0x420/0x430/0x4b0/0x520` | 动态采样器描述符 | 16 B | 分别用于水洼图、MetalRough/Detail 图、法线图、反照率图；雨水遮挡图使用内联硬件采样器（`0x30b6` PCF / `0xb6` 线性） |

### 2.2 带 PC 溯源的完整 HLSL 伪代码

```hlsl
// PS_DeferredTextured_05defce3_Wrapped
GBufferOut PS_DeferredTextured_Full(
    float4 svPos       : SV_Position, // v2=x, v3=y, v4=linearDepth
    float  attr0Fade   : ATTRIB0_W,   // v11
    float2 uv0         : ATTRIB1,     // v19, v23
    min16float4 attr2a : ATTRIB2_LO,  // N.xyz (fp16) + T.xyz, handedness (fp16)
    float3 worldPos    : ATTRIB3,     // v18, v9, v24
    float4 prevPos     : ATTRIB4)     // v28, v27, v30
{
    // [0x0014..0x0130] WQM 激活 + 2x2 有序抖动 LOD/Alpha 剔除（4-bit LUT 0x1342）
    uint3 frameDither = g_FrameGlobals.Load3(0x5f0); // s52=frameIdx, s53=offX, s54=offY
    uint  entityIdx   = g_InstanceData.Load(20);     // s17
    uint  overrideIdx = g_EntityTable.Load(entityIdx * 48 + 32) >> 16;
    float2 matOverP   = g_MaterialOverrides.Load2(overrideIdx * 28 + 16); // s92=normScale, s93=fadeAlpha

    // floor(pos + off) % 2 -> 2x2 矩阵索引 idx in {0,1,2,3}
    int dx = int(fmod(floor(svPos.x + float(frameDither.y)), 2.0f));
    int dy = int(fmod(floor(svPos.y + float(frameDither.z)), 2.0f));
    uint ditherIdx = uint(dx + 2 * dy) & 7u;
    // 0x1342 拆为 4 个 4-bit 项：[2, 4, 3, 1]，乘以 0.2 得阈值 {0.4, 0.8, 0.6, 0.2}
    float ditherThreshold = float((0x1342u >> (ditherIdx * 4u)) & 0xFu) * 0.2f;
    float fadeAlpha = max(matOverP.y, attr0Fade);
    if (ditherThreshold > fadeAlpha) {
        discard; // [0x0120..0x0128] 全 Wave 死亡则跳至 L_0e08 执行 exp null done vm
    }

    // [0x0170..0x02c0] FP16 RTZ 舍入模式插值切空间 (N_geom, T, sign) 并构造副切线 B = cross(T, N) * sign
    // hwreg(HW_REG_MODE, 2, 2) = 3 (RTZ)
    float3 N_geom_raw = float3(attr2.x.lo, attr2.x.hi, attr2.y.lo); // v12, v7, v14
    float3 T_raw      = float3(attr2.z.lo, attr2.z.hi, attr2.w.lo); // v10, v13, v11
    float  bSign      = float(attr2.w.hi);                          // v9
    float3 B_raw      = cross(T_raw, N_geom_raw) * bSign;           // v20, v21, v22

    // [0x0280..0x031c] 由屏幕坐标与线性深度重构相机相对位置 posRelCam，并计算雨水相对位置
    float2 jitterDelta = g_ViewData.Load2(68);                      // s56, s57
    float2 invViewport = g_ViewData.Load2(76);                      // s58, s59
    float2 ndc = float2(2.0f * svPos.x * invViewport.x - 1.0f, 1.0f - 2.0f * svPos.y * invViewport.y);
    float3 viewRay = float3(
        ndc.x * g_ViewData.rayX.x + ndc.y * g_ViewData.rayX.y + g_ViewData.rayX.z,  // +16
        ndc.x * g_ViewData.rayY.x + ndc.y * g_ViewData.rayY.y + g_ViewData.rayY.z,  // +28
        ndc.x * g_ViewData.rayZ.x + ndc.y * g_ViewData.rayZ.y + g_ViewData.rayZ.z); // +40
    float3 posRelCam = viewRay * svPos.w;                           // v15=x, v17=y, v16=z
    float3 rainRel   = worldPos - cb_CameraOrigin.Load3(0xc0);      // v18=x, v5=y, v6=z

    // [0x0320..0x047c] 双模式雨水遮挡高度图查询（防室内/屋檐下淋湿）
    uint   weatherFlags = g_WeatherCB.Load(0x214);                  // s54
    float  puddleScale  = g_WeatherCB.LoadFloat(0x218);             // s55
    float  rainExposure;                                            // v18
    if ((weatherFlags & 1u) == 0u) {
        // [0x032c..0x0384] 硬件 PCF 比较采样（内联采样器 0x30b6: LESS_EQUAL + Linear）
        float3 uvw = rainRel * g_WeatherCB.Load3(0x94) + g_WeatherCB.Load3(0xa0);
        rainExposure = t_RainOcclusionPCF2D.SampleCmpLevelZero(s_InlinePCF, uvw.xy, saturate(uvw.z));
    } else {
        // [0x0388..0x047c] 软指数遮挡衰减（使用 FP16 打包参数 + exp2）
        float3 uvw = rainRel * g_WeatherCB.Load3(0xac) + g_WeatherCB.Load3(0xb8);
        float mapZ = t_RainOcclusionDepth2D.Sample(s_InlineLinear, uvw.xy).r;
        // s40/s41(+0x1d4), s11(+0x1f8) 均为 FP16 打包对
        float zMin = f16_hi(s41), zMax = f16_lo(s41);
        float eMax = f16_lo(s40), kExp = f16_hi(s40), eMin = f16_lo(s11);
        float invZRange = fix_neg_inf_to_pos(rcp(zMax - zMin));
        float invERange = fix_neg_inf_to_pos(rcp(eMax - eMin));
        float depthDelta = saturate((saturate(uvw.z) - mapZ - zMin) * invZRange);
        float expVal = exp2((-1.442695f * depthDelta) * kExp);      // exp(-depthDelta * kExp)
        rainExposure = saturate((expVal - eMin) * invERange);
    }

    // [0x0480..0x0648] 主材质纹理采样、切空间法线展开与污渍/细节双层染色混合
    float3 T_n = normalize(T_raw);
    float3 B_n = normalize(B_raw);
    float3 N_n = normalize(N_geom_raw);

    float2 metalRough = t_MetalRoughMap.Sample(s_MatMR, uv0).rg;    // v5=metallic, v6=roughness
    float2 nmXY = t_NormalMap.Sample(s_MatNorm, uv0).rg * 2.0f - 1.0f;
    float  nmZ  = sqrt(max(0.0001f, 1.0f - nmXY.x * nmXY.x - nmXY.y * nmXY.y));
    if (matOverP.x != 1.0f) { nmXY *= matOverP.x; }                 // [0x04b0, 0x0580..0x0598]
    float3 N = normalize(T_n * nmXY.x + B_n * nmXY.y + N_n * nmZ);  // v11=x, v10=y, v12=z

    float2 heightDetail = t_DetailHeightMaskMap.Sample(s_MatMR, uv0).ba; // v24=height, v25=detailMask
    float3 baseAlbedo   = t_AlbedoMap.Sample(s_MatAlb, uv0).rgb;         // v19, v20, v21

    // [0x05dc..0x0648] 细节遮罩双平滑阶梯混合系数（smoothstep = t^2*(3-2t)）
    float2 maskParams = cb_Material.Load2(0x84);                    // s58, s59
    float  invMask = 1.0f - heightDetail.y;
    float  t0 = saturate(2.0f * (0.5f - invMask * maskParams.x));
    float  tintBlendMat  = maskParams.y * (t0 * t0 * (3.0f - 2.0f * t0));      // v27
    float  baseFactor    = 1.0f - invMask * maskParams.x;
    float  t1 = saturate(2.0f * baseFactor);
    float  tintBlendOver = lerp(baseFactor, t1 * t1 * (3.0f - 2.0f * t1), maskParams.y); // v26
    float  featureParam  = saturate(cb_Material.featureBase + saturate(invMask - maskParams.x)); // v13

    // [0x0528, 0x064c..0x0718] IEC 61966-2-1 精确 sRGB -> Linear 转换（cb_Material+0x90）
    float3 srgbTint = cb_Material.Load3(0x90);
    float3 linearMatTint;
    [unroll] for (int c = 0; c < 3; ++c) {
        linearMatTint[c] = (srgbTint[c] > 0.04045f)
            ? exp2(2.4f * log2((srgbTint[c] + 0.055f) * 0.9478673f))
            : srgbTint[c] * 0.07739938f;
    }

    // [0x0750..0x0924] 视线向量、水洼/潮湿计算、掠射角粗糙度增强与距离 S 曲线
    float3 V = -normalize(posRelCam);                               // v24=x, v25=y, v23=z
    float2 puddleUV = (posRelCam.xy - cb_CameraOrigin.Load2(0xc0)) * puddleScale + 0.5f;
    float  puddleSample = t_PuddleMask2D.SampleLevel(s_Puddle, puddleUV, 0).r;
    uint   puddleClampPacked = g_WeatherCB.Load(0x224);             // s34 (2x FP16)
    float  puddleClamped = clamp(puddleSample, f16_lo(puddleClampPacked), f16_hi(puddleClampPacked));

    // [0x0794..0x091c] 潮湿度公式（法线朝上度 + 雨水遮挡 + 水洼图 + 实例干燥/潮湿覆写）
    float  upFactor = saturate((N_geom_raw.z - g_WeatherCB.LoadFloat(0xe8)) * 1.538462f); // 1/0.65
    float  wetCap   = (128.5f / 255.0f) - f16_hi(g_WeatherCB.Load(0x1f8));                // 0.5039216 - bias
    float  wetness  = rainExposure * puddleClamped * upFactor * wetCap;
    if (g_InstanceData.LoadFloat(0) > 0.0f) { wetness = 0.0f; }     // 室内/干燥实例归零
    uint   instWetWord = g_InstanceData.Load(12);                   // s31
    float  instWetVal  = float(instWetWord & 0xFFu) * (1.0f / 255.0f);
    bool   isDryOverride = ((instWetWord >> 11) & 1u) == 1u;
    float  dryMask  = max(cb_Material.minDryness, isDryOverride ? instWetVal : 0.0f);
    float  wetFloor = isDryOverride ? 0.0f : (instWetVal * wetCap);
    wetness = max(wetness, wetFloor);
    wetness = clamp(wetness - saturate(1.0f - 10.0f * wetness) * dryMask, -1.0f, 1.0f);   // v4

    // [0x0818..0x08a0] 双重染色最终反照率
    float3 overTint = g_MaterialOverrides.Load3(overrideIdx * 28 + 0);
    float3 albedo   = baseAlbedo * lerp(lerp(1.0f, overTint, tintBlendOver), linearMatTint, tintBlendMat);

    // [0x085c..0x0924, 0x0ad0] (1 - NdotV)^10 掠射粗糙度调制
    float NdotV_shaded = saturate(1.0f - dot(N, V));
    float pow10 = pow(NdotV_shaded, 10.0f);                         // x^2 -> x^4 -> x^8 -> x^10
    float roughness = metalRough.y + pow10 * (cb_Material.grazingRoughScale * metalRough.y);

    // [0x0784, 0x08e0..0x09a8] 视差深度偏移的 Schlick/Barron 广义偏置-增益距离衰减曲线
    float4 distCurve = g_FrameGlobals.Load4(0x138);                 // s8=d0, s9=d1, s10=shape, s11=pivot
    float  tDist = saturate((svPos.w - distCurve.x) * fix_neg_inf_to_pos(rcp(distCurve.y - distCurve.x)));
    float  kGain = 1.0f - sqrt(abs(distCurve.z));
    if (distCurve.z > 0.0f) { kGain = rcp(kGain); }
    float  wCurve = (tDist < distCurve.w)
        ? (distCurve.w * tDist) * rcp(kGain * (distCurve.w - tDist) + tDist)
        : 1.0f + ((1.0f - distCurve.w) * (tDist - 1.0f)) * rcp(1.000001f - tDist - kGain * (distCurve.w - tDist));
    float  hScaleMin = g_FrameGlobals.LoadFloat(0x130);
    float  hScaleMax = g_FrameGlobals.LoadFloat(0x134);
    float  hScale    = lerp(hScaleMin, hScaleMax, saturate(wCurve));
    float  heightWorld = hScale * (cb_Material.heightBias + cb_Material.heightScale * (heightDetail.x - 126.0f / 255.0f));

    // [0x09cc..0x0ac8] 2x2 Quad 辅助像素检测与着色模型 5/0 动态降级
    // 使用 v_mov_b32_dpp quad_perm:[1,0,3,2] 与 [2,3,0,1] 统计 Quad 内辅助像素数
    bool waveHasHelper = WaveAny(QuadSum(IsHelperLane() ? 1u : 0u) != 0u);
    bool hasFeature    = waveHasHelper ? (featureParam > 0.0f) : (QuadSum(featureParam) > 0.0f);

    // [0x0ac0..0x0b9c] Toksvig / Valve 几何法线方差高光抗锯齿（ds_swizzle_b32 QUAD_PERM）
    float specAA = cb_Material.LoadFloat(0x70);
    if (specAA > 0.0f) {
        float3 dNdx = ddx_coarse(N);                                // QUAD_PERM(1,1,1,1) - QUAD_PERM(0,0,0,0)
        float3 dNdy = ddy_coarse(N);                                // QUAD_PERM(2,2,2,2) - QUAD_PERM(0,0,0,0)
        float  varN = dot(dNdx, dNdx) + dot(dNdy, dNdy);
        float  globalAA = g_FrameGlobals.LoadFloat(0x620) + 1.0f;
        float  kernelRough = min(0.18f, varN * (specAA * (1.0f / (2.0f * 3.14159265f))) * globalAA);
        roughness = saturate(roughness + sqrt(kernelRough));
    }

    // [0x0b9c..0x0d60] 退出 WQM，完成视差归一化、IGN 抖动、八面体法线与 F0 双重平方根压缩
    float  NdotV_geom = max(0.17364f, dot(N_geom_raw, V));          // cos(80 deg) = 0.17364
    // 2.879521f == 1.0f / (2.0f * 0.17364f)：在最大半高 0.5*hScaleMax 与 80° 掠射角处恰好归一化至 ±1.0
    float  hNorm = heightWorld * rcp((2.879521f * NdotV_geom) * hScaleMax);
    float  parallaxEnc = saturate(0.5f + 0.5f * copysign(sqrt(abs(hNorm)), hNorm) + dither);

    float  albedoMax = max(albedo.r, max(albedo.g, albedo.b));
    float2 f0FadeRng = g_FrameGlobals.Load2(0x6c0);
    float  specFade  = saturate((albedoMax - f0FadeRng.x) * fix_neg_inf_to_pos(rcp(f0FadeRng.y - f0FadeRng.x)));
    float  dielectricF0 = saturate(cb_Material.f0Param * 0.04f + 0.04f); // [0.04, 0.08]
    float3 F0_eff    = lerp(specFade * dielectricF0, albedo, metalRough.x);
    float3 F0_enc    = sqrt(1.0f - sqrt(1.0f - F0_eff));                 // [0x0ce4..0x0db8]

    uint   oct24 = PackOctahedral24(N);                                  // [0x0bd0..0x0d90] 同简单变体
    float2 velocity = prevPos.xy * rcp(prevPos.w) - svPos.xy + 0.5f * jitterDelta;

    // [0x0d70..0x0e04] 5-MRT FP16 压缩导出
    GBufferOut o;
    o.mrt0 = float4(albedo * saturate(1.0f - metalRough.x), hasFeature ? (5.0f / 255.0f) : 0.0f);
    o.mrt1 = float4(1.0f - roughness, UnpackBytes3(oct24));
    o.mrt2 = float4(F0_enc, hasFeature ? featureParam : 0.5f);
    o.mrt3 = float4(parallaxEnc, saturate(wetness + dither), float(entityIdx & 0xFFu)/255.0f, float((entityIdx >> 8) & 0xFFu)/255.0f);
    o.mrt4 = velocity;
    return o;
}
```

### 2.3 RDNA2 指令级黑科技剖析

1. **双端非线性压缩 `F0_enc = sqrt(1 - sqrt(1 - F0))`（`0x0ce4..0x0db8`）**：
   - 其精确逆变换为 $F_0 = 1 - (1 - y^2)^2$，在光照阶段无需任何超越函数，仅需两次乘法与减法即可还原；
   - 导数 $\frac{dy}{dF_0} = \frac{1}{4 \sqrt{1-F_0}\sqrt{1-\sqrt{1-F_0}}}$ 在 $F_0 \to 0$ 与 $F_0 \to 1$ 两端同时发散，在 8-bit UNORM/FP16 存储中同时为电介质（$0.04 \mapsto 0.142$，精度提升 3.6 倍）和金属高光（近 $1.0$）提供超高量化分辨率。
2. **80° 掠射归一化系数 `2.879521f = 1 / (2 * 0.17364)` 与 `v_bfi_b32` 符号复用（`0x0ba8..0x0d60`）**：
   - 高度图以 `126/255` 为零点，最大幅值约 `0.5 * hScaleMax`，在最小允许视角余弦 `cos(80°) = 0.17364f` 下，最大射线位移恰好等于 `2.879521f * hScaleMax`；
   - 利用 `v_bfi_b32 v1, 0x80000000, v23, v5` 单条指令把原值符号位直接注入 `sqrt(|v23|)`，完成无分支 `sign(x) * sqrt(|x|)` 非线性压缩。
3. **单条 `v_bfe_u32` 实现 2x2 有序抖动表查找（`0x0108`）**：
   - 将 4 项 4-bit 抖动矩阵 `[2, 4, 3, 1]` 压缩为单个 16-bit 立即数 `0x1342`，省去常数缓冲区或纹理查找，单周期 `v_bfe_u32` 提取后乘以 `0.2f` 即得 `{0.4, 0.8, 0.6, 0.2}`。
4. **`v_cmp_class_f32(..., 0x204)` 除零负无穷矫正保护**：
   - RDNA2 浮点分类掩码 `0x204 = (1<<9) | (1<<2)` 精确匹配 `+Inf` 和 `-Inf`；配合 `v_and_b32(..., 0x7fffffff)` 清除符号位，确保当范围上下限相等发生除零时，`rcp(-0.0)` 产生的 `-Inf` 强制转为 `+Inf`，避免后续 `clamp` 误判为 `0`（用于 `0x0414`, `0x042c`, `0x0930`, `0x0c54` 共 4 处）。
5. **Quad 协同动态着色模型降级（`0x09cc..0x0ac8`）**：
   - 通过 `v_mov_b32_dpp quad_perm:[1,0,3,2]` 与 `[2,3,0,1]` 在无 LDS 开销下检测整个 2x2 Quad 的 `featureParam` 和辅助像素状态，当整块 Quad 无需特殊特性时统一降级 `MRT0.a = 0`（标准 PBR），显著减少后续分块光照中的着色模型分支发散。
6. **`ds_swizzle_b32 QUAD_PERM` 几何高光抗锯齿（`0x0ae8..0x0b94`）**：
   - 直接对世界/视图空间法线 `N.xyz` 在 2x2 Quad 内广播 lane 0/1/2 计算粗糙差分 `ddx_coarse(N)` / `ddy_coarse(N)`，套用 `min(0.18, var * scale / (2*pi))` 截断内核（Vlachos/Kaplanyan 几何高光 AA 方案）抑制远处高频法线闪烁。

---

## 3. `deferred_tiled:CS_GenerateNormalConesFirstPass_f1fb957b_Wrapped`（8x8 分块法线锥首遍生成）

### 3.1 元信息与资源绑定表

- **Stage / Wave / 线程组**：Compute Shader / Wave64 / `[numthreads(8, 8, 1)]`（64 线程恰好对应 1 个 Wave64，处理 1 个 8x8 像素块并输出 1 个法线锥纹素）
- **代码区间 / 指令数**：`0x168..0xb3c`（2,516 字节），466 条指令，0 坏字，0B 常量池，**0 字节 LDS**

| 槽位 / 基址 SGPR | `tbl_off` (DW) | 字节偏移 | 资源类型与编号 | 语义还原与读取掩码 |
| :--- | :--- | :--- | :--- | :--- |
| Table slot 0 (`s4`) | `0x1b0` (432) | `0x6c0` | `srv reg=118` (8 DW) | `t_Stencil` (`dmask:0x1`)：`(S & 7) == 7` 判定天空像素 |
| Table slot 0 (`s4`) | `0x248` (584) | `0x920` | `srv reg=113` (8 DW) | `t_GBuffer0` (`dmask:0x8`)：`.a` 存 5-bit 着色模型 ID（`uint(a*255) & 31`） |
| Table slot 0 (`s4`) | `0x2f0` (752) | `0xbc0` | `srv reg=115` (8 DW) | `t_GBuffer2` (`dmask:0x8`)：`.a` 存次表面/半透/扩展参数 |
| Table slot 0 (`s4`) | `0x368` (872) | `0xda0` | `srv reg=120` (8 DW) | `t_OverlayNormal` (`dmask:0xf`)：延迟贴花/覆盖层法线（`.rgb` UNORM 法线，`.a` 原法线保留权重） |
| Table slot 0 (`s4`) | `0x490` (1168) | `0x1240` | `srv reg=114` (8 DW) | `t_GBuffer1` (`dmask:0xe`)：`.gba` 存 24-bit 八面体法线三字节 |
| Table slot 0 (`s4`) | `0x4f0` (1264) | `0x13c0` | `srv reg=117` (8 DW) | `t_GBuffer3` (`dmask:0xf`)：仅当特性标志 `0x2400` 置位时按需读取 |
| Table slot 1 (`s5->s40`) | `0x008` (8) | `0x020` (32) | `uav reg=33` (8 DW) | `u_NormalConesMip0` (`dmask:0xf`)：写入 `float4(coneAxis.xyz, encodedHalfAngle)` 至 `groupId.xy` |

### 3.2 带 PC 溯源的完整 HLSL 伪代码

```hlsl
// deferred_tiled:CS_GenerateNormalConesFirstPass_f1fb957b_Wrapped
[numthreads(8, 8, 1)]
void CS_GenerateNormalConesFirstPass(
    uint3 groupId       : SV_GroupID,       // s6, s7
    uint3 groupThreadId : SV_GroupThreadID) // v0, v1
{
    // [0x000c..0x003c] 像素坐标与线程组线性 ID
    uint2 pixCoord = groupId.xy * 8u + groupThreadId.xy; // v8, v9
    uint  flatTid  = groupThreadId.y * 8u + groupThreadId.x; // v0

    // [0x0044..0x0138] 加载 GBuffer1.gba 并解码 24-bit 八面体法线
    float3 octBytes = t_GBuffer1.Load(int3(pixCoord, 0)).gba; // v10, v11, v12
    uint packed24 = (uint(octBytes.z * 255.0f) << 16)
                  | (uint(octBytes.y * 255.0f) << 8)
                  |  uint(octBytes.x * 255.0f);
    float2 oct = float2(packed24 & 0xFFFu, (packed24 >> 12) & 0xFFFu) * (2.0f / 4095.0f) - 1.0f;
    float  z   = 1.0f - abs(oct.x) - abs(oct.y);              // v12
    float  t   = saturate(-z);                                // v13
    oct.x += (oct.x >= 0.0f) ? -t : t;
    oct.y += (oct.y >= 0.0f) ? -t : t;
    float3 N = normalize(float3(oct.x, oct.y, z));            // v1=x, v18=y, v13=z

    // [0x005c, 0x0118..0x0184] 合并延迟贴花/覆盖层法线缓冲（reg=120）
    float4 overlay = t_OverlayNormal.Load(int3(pixCoord, 0)); // v4..v7
    if (1.0f - overlay.a > 0.0f) {
        N = normalize((overlay.rgb * 2.0f - 1.0f) + N * overlay.a);
    }

    // [0x0190..0x01e8] 天空像素判定与法线置零
    uint  stencil  = t_Stencil.Load(int3(pixCoord, 0)).r & 7u;
    float gb0Alpha = t_GBuffer0.Load(int3(pixCoord, 0)).a;
    float gb2Alpha = t_GBuffer2.Load(int3(pixCoord, 0)).a;
    bool  isSky    = (stencil == 7u);                         // 保存在 vcc 直至 0x08e0
    if (isSky) { N = float3(0.0f, 0.0f, 0.0f); }

    // [0x01bc..0x0404] 5-bit 着色模型 ID（0..29）查表展开为 19-bit 材质特性掩码 flags
    uint shadingModelId = uint(gb0Alpha * 255.0f) & 31u;      // v10
    static const uint kShadingModelFlags[32] = {
        0x00000, 0x00001, 0x00004, 0x00002, 0x00040, 0x00010, 0x00080, 0x00008, // 0..7
        0x01000, 0x00200, 0x04000, 0x08000, 0x18000, 0x00005, 0x08001, 0x18001, // 8..15
        0x00003, 0x01001, 0x0000c, 0x0002c, 0x0000a, 0x00422, 0x00622, 0x00240, // 16..23
        0x08040, 0x08200, 0x21000, 0x21010, 0x40000, 0x02020, 0x00000, 0x00000  // 24..31
    };
    uint flags = kShadingModelFlags[shadingModelId];          // v6

    // [0x0408..0x0730] 提取半透/次表面/双面受光参数 translucency，决定是否禁用背面法线锥剔除
    float translucency = gb2Alpha;
    if ((flags & 0x80u) == 0u) {
        if ((flags & 0x2400u) == 0u) {
            if ((flags & 5u) == 5u || (flags & 0x8001u) == 0x8001u
             || (flags & 3u) == 3u || (flags & 0x1001u) == 0x1001u) {
                translucency = 0.0f;
            } else if ((flags & 12u) == 12u || (flags & 10u) == 10u) {
                if (gb2Alpha > 0.0f) flags |= 0x10u;
                translucency = gb2Alpha;
            } else if ((flags & 0x8040u) == 0x8040u) {
                translucency = 0.0f;
            } else if ((flags & 0x1000u) == 0u) {
                if ((flags & 0x10u) == 0u) {
                    bool active = ((flags & 0x4201u) == 0u) && (flags != 0u) && (gb2Alpha > 0.0f);
                    translucency = active ? gb2Alpha : 0.0f;
                    if (active) flags |= 0x10u;
                } else {
                    translucency = (shadingModelId == 27u)
                        ? float((uint(gb2Alpha * 255.0f) >> 4) & 0xFu) * (1.0f / 15.0f)
                        : gb2Alpha;
                }
            } else {
                translucency = ((flags & 0x20010u) == 0x20010u)
                    ? float((uint(gb2Alpha * 255.0f) >> 4) & 0xFu) * (1.0f / 15.0f)
                    : 0.0f;
            }
        } else {
            // [0x0650..0x0704] 按需加载 GBuffer3（仅针对含 0x2000 或 0x400 标志的着色模型）
            float4 gb3 = t_GBuffer3.Load(int3(pixCoord, 0));
            if ((flags & 0x2000u) != 0u) {
                translucency = gb3.a;
                flags |= 0x10u;
            } else {
                if ((flags & 0x400u) != 0u) {
                    uint b0 = uint(gb3.r * 255.0f), b1 = uint(gb3.g * 255.0f);
                    uint id11 = ((b1 & 7u) << 8) | b0;
                    float val = ((b1 & 8u) == 0u) ? gb3.b : 0.0f;
                    flags |= (id11 != 0x7FFu && val > (5.0f / 255.0f)) ? 0x805u : 0x1u;
                }
                translucency = 0.0f;
            }
        }
    }
    // 若像素具备次表面/透射或 bit10(双面/毛发/植被) 标志，则整个 8x8 块不能做背面光源剔除
    bool needsFullSphere = (translucency > 0.0f) || (((flags >> 10) & 1u) != 0u);

    // [0x0734..0x0820] 零 LDS 的 Wave64 硬件法线均值规约（DPP8 + row_mirror + permlanex16 + readlane 32）
    float3 sumN = float3(WaveActiveSum(N.x), WaveActiveSum(N.y), WaveActiveSum(N.z)); // s10, s11, s12
    bool   isZeroSum = (sumN.x == 0.0f && sumN.y == 0.0f && sumN.z == 0.0f);          // s[2:3]
    float3 avgN = sumN * rsqrt(dot(sumN, sumN));                                      // v6, v7, v8

    // [0x0844..0x08dc] 非天空像素计算点积并规约最小余弦值 minCos（天空像素填 1.0 不扩大锥角）
    float cosAngle = isSky ? 1.0f : dot(N, avgN);                                     // v11
    float minCos   = WaveActiveMin(cosAngle);                                         // s8

    // [0x08e0..0x08fc] 统计全块是否全天空或含任一双面/半透像素
    bool allSky         = (countbits(WaveActiveBallot(!isSky)) == 0u);                // s4
    bool anyFullSphere  = (countbits(WaveActiveBallot(needsFullSphere)) != 0u);       // s0

    // [0x08fc..0x09d0] 仅 lane 0 执行反余弦多项式编码并写回 8x8 分块法线锥
    if (flatTid != 0u) return;

    float3 outAxis = (isZeroSum || allSky) ? float3(0.0f, 0.0f, 0.0f) : avgN;
    float  outAngleEnc = 1.0f; // 1.0 对应半张角 pi（全向球，禁用背面剔除）
    if (!isZeroSum && !anyFullSphere) {
        // [0x094c..0x09b4] Abramowitz-Stegun 3 阶极大极小多项式近似 acos(minCos)
        float x = abs(minCos);
        float poly = ((-0.0187293f * x + 0.0742610f) * x - 0.2121144f) * x + 1.5707288f;
        float theta = sqrt(1.0f - x) * poly;
        if (minCos < 0.0f) theta = 3.1415927f - theta;
        // 线性映射半张角 [0, pi] -> [-1, +1]（便于 Pass2+ 层级法线锥合并加法）
        outAngleEnc = (theta * 0.3183099f) * 2.0f - 1.0f;
    }
    u_NormalConesMip0[groupId.xy] = float4(outAxis, outAngleEnc);
}
```

### 3.3 RDNA2 指令级黑科技剖析

1. **零 LDS / 零 Barrier 的 10 指令 Wave64 全波规约范式（`0x0734..0x08dc`）**：
   - 将 8x8 像素块与 1 个 Wave64 严格 1:1 绑定，利用 4 步 `DPP`（`dpp8:[1,0,3,2,5,4,7,6]` -> `[2,2,0,0,6,6,4,4]` -> `[4,4,4,4,0,0,0,0]` -> `row_mirror`）完成 16-lane 行规约，再用 `v_permlanex16_b32` 合并半波（32 lane），最后 `v_readlane_b32(..., 32)` 跨半波归并到标量寄存器，全程 0 字节 LDS、0 条 `s_barrier`。
2. **`vcc` 跨 400 指令零溢出保活（`0x01c4..0x08e0`）**：
   - 编译器将天空掩码 `isSky` 放在 `vcc` 中，后续整个 30 分支 `switch` 与特性解码块（`0x01ec..0x0730`）全使用 `v_cmpx_*`（写 `exec`）和 `v_cmp_*_e64 s[...]`（写任意 SGPR 对），从而避免任何 SGPR 溢出，将 `vcc` 完整保留至末尾点积屏蔽与全天空统计。
3. **角度线性编码而非 `cos/sin` 编码（`0x094c..0x09ac`）**：
   - 本 Pass 是层级法线锥金字塔的 `FirstPass`，特意用 3 阶多项式求出半张角 $\theta = \arccos(\text{minCos}) \in [0, \pi]$ 并线性映射至 $[-1, +1]$，因为高层级合并子锥的公式为 $\theta_{\text{parent}} = \max_i(\theta_i + \arccos(\mathbf{n}_p \cdot \mathbf{n}_i))$，直接存角度避免在 $\theta \approx 0$ 或 $\pi$ 附近 `cos` 导数为零导致的严重精度损失。

---

## 4. `deferred_tiled:CS_DepthProcessing_59d77dff_Wrapped`（16x16 分块深度处理、GI 探测体标记与潮湿分类）

### 4.1 元信息与资源绑定表

- **Stage / Wave / 线程组**：Compute Shader / Wave64 / `[numthreads(8, 8, 1)]`（每线程 `image_gather4_lz` 采集 2x2 像素，1 个线程组覆盖 **16x16 全分辨率像素块**）
- **代码区间 / 指令数**：`0x168..0x15bc`（5,204 字节），901 条指令，0 坏字，0B 常量池，4 字节 LDS（仅用于末尾潮湿掩码 `ds_or_b32`）

| 槽位 / 基址 SGPR | `tbl_off` (DW) | 字节偏移 | 资源类型与编号 | 语义还原与作用 |
| :--- | :--- | :--- | :--- | :--- |
| Table slot 0 (`s4`) | `0x0b0` (176) | `0x2c0` | `srv reg=12` (4 DW, 2044B) | `g_GlobalGI`：`+0x1f8` 潮湿基准 FP16；`+0x20c` 水洼图变换与标志；`+0x408` 级联尺寸 `(dimXY, dimZ)`；`+0x4b0/+0x50c` GI 级联映射数组；`+0x72c` 级联数 |
| Table slot 0 (`s4`) | `0x1b0` (432) | `0x6c0` | `srv reg=118` (8 DW) | `t_Stencil` (`image_gather4_lz dmask:0x2`, G 通道 8-bit 模板) |
| Table slot 0 (`s4`) | `0x370` (880) | `0xdc0` | `srv reg=59` (8 DW) | `t_Depth` (`image_gather4_lz dmask:0x1`, Reverse-Z 硬件深度) |
| Table slot 0 (`s4`) | `0x3e8` (1000) | `0xfa0` | `srv reg=116` (8 DW) | `t_GBuffer3` (`image_gather4_lz dmask:0x2`, G 通道表面潮湿度) |
| Table slot 0 (`s4`) | `0x548` (1352) | `0x1520` | `uav reg=10` (4 DW) | `u_GIVoxelOccupancy`：向命中的 GI 级联 2x2x2 探测体写入 `uint4(2,2,2,2)` |
| Table slot 1 (`s5->s40`) | `0x000` (0) | `0x000` | `srv reg=16` (4 DW, 288B) | `g_ViewData`：`+16/+28/+40` 射线重构矩阵；`+56` `farPlane`（全天空块回退最大深度） |
| Table slot 1 (`s5->s40`) | `0x008` (8) | `0x020` (32) | `srv reg=204` (8 DW) | `t_DynamicPuddleMap` (`dmask:0x6`, `.gb` 通道动态水洼/湿润遮罩) |
| Table slot 1 (`s5->s40`) | `0x010` (16) | `0x040` (64) | `uav reg=36` (8 DW) | `u_TileDepthMinMax`：16x16 分块 `float4(minLinearZ, maxLinearZ, 0, 0)` |
| Table slot 1 (`s5->s40`) | `0x020` (32) | `0x080` | `uav reg=40` (8 DW) | `u_TileStencilFlags`：16x16 分块 `(orMask << 4) \| andMaskOrSky2` |
| Table slot 1 (`s5->s40`) | `0x030` (48) | `0x0c0` | `uav reg=13` (8 DW) | `u_CoarseWetnessTileFlags`：32x32 粗块潮湿/水洼掩码（`image_atomic_or`） |
| Table slot 1 (`s5->s40`) | `0x038` (56) | `0x0e0` | `uav reg=41` (8 DW) | `u_TileMaxNonSkyDepth`：16x16 分块非天空最大线性深度（全天空时写 `farPlane`） |
| Table slot 1 (`s5->s40`) | `0x040` (64) | `0x100` | `uav reg=42` (8 DW) | `u_TileMinMaxPixelCoords`：16x16 分块最近/最远非天空像素局部坐标 `(minXY16 << 16) \| maxXY16` |
| Table slot 1 (`s5->s40`) | `0x048` (72) | `0x120` | `uav reg=35` (8 DW) | `u_HalfResMaxDepth`：每线程（2x2 像素）最大线性深度输出 |
| Table slot 1 (`s5->s40`) | `0x058` (88) | `0x160` | `cbv reg=0` (4 DW) | `cb_CameraOrigin`：`+0xc0` 读取 `float2 refOriginXY` |
| Table slot 1 (`s5->s40`) | `0x060` (96) | `0x180` | `cbv reg=30` (4 DW) | `cb_DepthParams`：`float4(invFullW, invFullH, linScale, linBias)` |

### 4.2 带 PC 溯源的完整 HLSL 伪代码

```hlsl
// deferred_tiled:CS_DepthProcessing_59d77dff_Wrapped
groupshared uint gs_TileWetnessMask; // LDS 地址 0

[numthreads(8, 8, 1)]
void CS_DepthProcessing(uint3 groupId : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x000c..0x01d8] 2x2 Gather 深度与模板，线性化并输出半分辨率最大深度
    uint2 halfCoord = groupId.xy * 8u + tid.xy;          // v4, v5
    uint2 fullBase  = halfCoord * 2u;                    // v28, v29
    float4 dp       = cb_DepthParams.Load4(0);           // s0=invW, s1=invH, s2=linScale, s3=linBias
    float2 gatherUV = float2(fullBase | 1u) * dp.xy;     // v14, v15: 2x2 中心采样点

    // DX Gather 顺序：.w=(0,0), .z=(1,0), .y=(1,1), .x=(0,1)
    float4 hwZ     = t_Depth.GatherRed(s_InlinePoint, gatherUV, 0);     // v10..v13
    uint4  stencil = t_Stencil.GatherGreen(s_InlinePoint, gatherUV, 0); // v6..v9

    float  denomBias = dp.w + 1.0f;
    float4 linZ = dp.z * rcp(denomBias - hwZ);           // v24..v27 (Reverse-Z: hwZ=0 为天空/远平面)
    float  min4Z = min(min(linZ.x, linZ.y), min(linZ.z, linZ.w)); // v23
    float  max4Z = max(max(linZ.x, linZ.y), max(linZ.z, linZ.w)); // v19
    u_HalfResMaxDepth[halfCoord] = max4Z.xxxx;           // [0x01d4]

    // [0x0080..0x01b0] 棋盘格交替选取 Min/Max 深度重构相机相对位置，供 GI 级联体素标记
    float2 ndc = float2(gatherUV.x * 2.0f - 1.0f, 1.0f - gatherUV.y * 2.0f);
    float3 viewRay = ReconstructViewRay(g_ViewData, ndc);
    float3 viewDir = normalize(viewRay);                 // v32=x, v31=y, v30=z
    float  checkerZ = (((halfCoord.x ^ halfCoord.y) & 1u) == 0u) ? max4Z : min4Z;
    float3 posRelCam = viewRay * checkerZ;               // v16=x, v17=y, v18=z

    // [0x01b4..0x067c] 定位最精细 GI 级联并向相机朝向侧的 2x2x2 探测体角点写入标记 2
    uint numCascades = g_GlobalGI.Load(0x72c);
    uint cascade = 0u;
    float3 clipPos;
    bool outsideAll = false;
    while (true) {
        float4 xf = g_GlobalGI.Load4(0x4b0 + cascade * 16u); // bias.xyz, scaleXY
        float  sz = g_GlobalGI.LoadFloat(0x50c + cascade * 16u);
        clipPos = float3(posRelCam.xy * xf.w + xf.xy, posRelCam.z * sz + xf.z);
        outsideAll = (abs(clipPos.x) > 1.0f || abs(clipPos.y) > 1.0f || abs(clipPos.z) > 1.0f);
        if (!outsideAll || cascade >= numCascades - 1u) break;
        cascade++;
    }
    if (!outsideAll) {
        uint2 giDim = g_GlobalGI.Load2(0x408);           // s16=dimXY, s17=dimZ
        float3 gridF = (clipPos * 0.5f + 0.5f) * float3(giDim.x, giDim.x, giDim.y) - 0.5f;
        int3   baseI = int3(gridF);                      // (v35, v20, v21)
        [unroll] for (int dx = 0; dx <= 1; ++dx)
        [unroll] for (int dy = 0; dy <= 1; ++dy)
        [unroll] for (int dz = 0; dz <= 1; ++dz) {
            int3 cIdx = baseI + int3(dx, dy, dz);
            if (all(cIdx >= 0) && cIdx.x < int(giDim.x) && cIdx.y < int(giDim.x) && cIdx.z < int(giDim.y)) {
                float3 probeDir = normalize(float3(cIdx) - gridF);
                // 仅标记位于表面朝向相机半球内的探测体（-viewDir · probeDir > 0）
                if (saturate(dot(-viewDir, probeDir)) > 0.0f) {
                    uint linearIdx = ((cascade * giDim.x + uint(cIdx.x)) * giDim.x + uint(cIdx.y)) * giDim.y + uint(cIdx.z);
                    u_GIVoxelOccupancy[linearIdx] = uint4(2, 2, 2, 2); // [0x0438, 0x04f0, 0x05b0, 0x0660]
                }
            }
        }
    }

    // [0x0684..0x0880] 2x2 模板位分类与 16x16 分块 Wave64 OR/AND 规约
    uint or4 = 0u, and4 = 0xFFFFFFFFu;
    [unroll] for (int i = 0; i < 4; ++i) {
        uint s = stencil[i];
        uint m = (((s & 3u) == 1u) ? 1u : 0u)
               | (((s & 7u) == 7u) ? 2u : 0u)            // bit1 = Sky
               | (((s & 8u) != 0u) ? 4u : 0u)            // bit2 = Stencil bit3
               | (((s & 7u) == 3u) ? 8u : 0u);
        or4  |= m;
        // 45 = 0b101101：对天空像素在 AND 规约中保留 bit0/2/3 通配且置位 bit5(全天空标志)
        and4 &= (((s & 7u) == 7u) ? 45u : m);
    }
    uint tileOrMask  = WaveActiveBitOr(or4);             // s16
    uint tileAndMask = WaveActiveBitAnd(and4);           // s17
    bool tileAllSky  = ((tileAndMask >> 5) & 1u) != 0u;  // vcc

    // [0x0884..0x0c3c] 非天空最大深度与 (FP16(linZ) << 16) | (localX << 8) | localY 极值像素定位
    uint2 localBase = fullBase & 14u;                    // 16x16 块内偶坐标 [0..14]
    static const uint kCoordOff[4] = { 0x001, 0x101, 0x100, 0x000 }; // .x=(0,1), .y=(1,1), .z=(1,0), .w=(0,0)
    float maxNonSky4 = 0.0f;
    uint  minKey4 = 0xFFFFFFFFu, maxKey4 = 0u;
    bool  all4Sky = true;
    [unroll] for (int i = 0; i < 4; ++i) {
        if (hwZ[i] != 0.0f) {
            all4Sky = false;
            maxNonSky4 = max(maxNonSky4, linZ[i]);
            // hwreg(HW_REG_MODE, 2, 2) = 0 (FP16 RNE), v_cvt_f16_f32_sdwa dst_sel:WORD_1
            uint key = (f32tof16(linZ[i]) << 16) | (localBase.x << 8) | localBase.y | kCoordOff[i];
            minKey4 = min(minKey4, key);
            maxKey4 = max(maxKey4, key);
        }
    }
    bool noGeomInTile = (countbits(WaveActiveBallot(!all4Sky)) == 0u); // s3

    // ds_swizzle_b32 SWAP(1,2,8,16,4) + readlane 32 规约深度极值；DPP8+permlanex16 规约坐标键
    float tileMinZ       = WaveActiveMin(min4Z);
    float tileMaxZ       = WaveActiveMax(max4Z);
    float tileMaxNonSkyZ = WaveActiveMax(maxNonSky4);
    uint  tileMinKey     = WaveActiveMin(minKey4);       // s42
    uint  tileMaxKey     = WaveActiveMax(maxKey4);       // s43

    // [0x0c40..0x0d24] 仅 lane 0 写出 4 张 16x16 分块 UAV
    if (tid.x == 0u && tid.y == 0u) {
        uint tileClassFlags = (tileOrMask << 4) | (tileAllSky ? 2u : (tileAndMask & 15u));
        float outMaxNonSky  = noGeomInTile ? g_ViewData.LoadFloat(56) : tileMaxNonSkyZ;
        uint  packedCoords  = ((tileMinKey & 0xFFFFu) << 16) | (tileMaxKey & 0xFFFFu);
        u_TileDepthMinMax[groupId.xy]       = float4(tileMinZ, tileMaxZ, 0.0f, 0.0f);
        u_TileMaxNonSkyDepth[groupId.xy]    = outMaxNonSky.xxxx;
        u_TileMinMaxPixelCoords[groupId.xy] = packedCoords.xxxx;
        u_TileStencilFlags[groupId.xy]      = tileClassFlags.xxxx;
    }

    // [0x0d28..0x13d8] 2x2 潮湿/水洼表面分类（全天空 2x2 块整段跳过）
    uint wetFlags = 0u;
    if (any(hwZ > 0.0f)) {
        float4 gb3Wet = t_GBuffer3.GatherGreen(s_InlinePoint, gatherUV, 0); // v21..v24
        float  puddleMod = 0.0f;
        if ((stencil.x & 72u) == 0u) {                   // bit3 & bit6 均未置位
            float2 relXY = posRelCam.xy - cb_CameraOrigin.Load2(0xc0);
            uint4  pm = g_GlobalGI.Load4(0x20c);         // s8=scale(f16x2), s9=bias(f16x2), s10=flags
            float2 pUV = relXY * float2(f16_hi(pm.x), f16_lo(pm.x)) + float2(f16_hi(pm.y), f16_lo(pm.y));
            float2 ps  = t_DynamicPuddleMap.SampleLevel(s_InlineLinear, pUV, 0).gb;
            float  p   = saturate((ps.x - 0.1f) * 1.111111f);
            if ((stencil.x & 7u) == 4u) p *= ps.y;
            puddleMod = (((pm.z >> 12) & 1u) != 0u) ? p : 0.0f;
        }
        float invWetRng = fix_neg_inf_to_pos(rcp(0.4839216f - f16_hi(g_GlobalGI.Load(0x1f8))));
        [unroll] for (int i = 0; i < 4; ++i) {
            if (hwZ[i] > 0.0f) {
                float wPos = saturate(gb3Wet[i]);
                float w0   = saturate((wPos - 0.02f) * invWetRng);
                float wRaw = gb3Wet[i];
                float w1   = w0;
                uint  st   = stencil[i];
                if ((st & 8u) == 0u && ((st & 64u) == 0u || (st & 71u) == 67u)) {
                    float dryM = max(saturate(-gb3Wet[i]), puddleMod);
                    wRaw = clamp(wPos - saturate(1.0f - 10.0f * wPos) * dryM, -1.0f, 1.0f);
                    w1   = saturate((saturate(wRaw) - 0.02f) * invWetRng);
                }
                float dryNeg = saturate((saturate(-wRaw) - 0.02f) * 1.020408f); // 1/0.98
                if (w1 > 0.02f) wetFlags |= 1u;                                 // bit0: 含湿润像素
                if (abs(w0 - w1) > 0.001f || dryNeg > 0.02f) wetFlags |= 4u;    // bit2: 含水洼/干燥调制
            }
        }
    }

    // [0x13dc..0x1450] LDS 块内归并 + 32x32 粗分块原子 OR（2x2 个 16x16 块共享 1 个粗块纹素）
    if (tid.x == 0u && tid.y == 0u) gs_TileWetnessMask = 0u;
    InterlockedOr(gs_TileWetnessMask, wetFlags);         // ds_or_b32
    if (tid.x == 0u && tid.y == 0u) {
        InterlockedOr(u_CoarseWetnessTileFlags[halfCoord >> 4], gs_TileWetnessMask); // image_atomic_or
    }
}
```

### 4.3 RDNA2 指令级黑科技剖析

1. **利用 IEEE-754 正 FP16 单调性，以整数极值同时归并深度与像素坐标（`0x08fc..0x0c3c`）**：
   - 将每个非天空像素的线性深度通过 `v_cvt_f16_f32_sdwa ... dst_sel:WORD_1` 直接转换至高 16 位，低 16 位嵌入 `(localX << 8) | localY`（`localX, localY ∈ [0..15]`）；
   - 由于正浮点数按无符号整数比较完全保序，单次 `v_min_u32` / `v_max_u32` Wave64 规约即能以零额外指令带出整个 16x16 分块中**距离最近**与**距离最远非天空**像素的精确坐标，直接打包成 `(minXY16 << 16) | maxXY16` 供后续屏幕空间追踪/阴影/贴花采样器使用。
2. **单掩码常量 `45 (0b101101)` 融合"非天空交集"与"全天空判定"（`0x076c..0x08cc`）**：
   - 对天空像素在 AND 规约中输入 `0b101101`，使 `bit5` 仅在整块 256 像素全为天空时保持为 `1`，同时在存在非天空像素时 `bit0/2/3` 充当单位元不污染非天空像素的公共材质属性交集。
3. **棋盘格 Min/Max 交替深度驱动 GI 级联体素标记（`0x0154..0x019c`）**：
   - 相邻 2x2 块按 `(halfX ^ halfY) & 1` 交替使用最小与最大深度反推世界坐标，保证前景遮挡边缘与背景表面同时激活对应 GI 探测体，避免传统单深度降采样导致的边缘漏光或探测体闪烁。
4. **32x32 粗块零竞争聚合（`0x13dc..0x1450`）**：
   - 先用单字 LDS `ds_or_b32` 将 64 线程的潮湿/水洼掩码收束至 1 次写入，再由 lane 0 向 `halfCoord >> 4`（即 `fullCoord >> 5`，32x32 像素）执行 `image_atomic_or`，将全局显存原子操作数量降低 64 倍。

---

## 5. `tiled_lighting:CS_ClusterLightsWorldSpaceIntensityBased_07a2af12_Wrapped`（512B 11 平面裁剪光源世界空间 3D 聚类）

![图 14 · 512 B 光源 11 平面裁剪与零原子稀疏聚类](../figures/fig14_light_512b_11planes_and_cluster.svg)

### 5.1 元信息与资源绑定表

- **Stage / Wave / 线程组**：Compute Shader / Wave64 / `[numthreads(4, 4, 4)]`（64 线程 = 1 Wave64 = 1 个 **4x4x4 超级体素单元**，内部按 3D Morton 曲线重排）
- **代码区间 / 指令数**：`0x168..0x3038`（11,984 字节），2,305 条指令，0 坏字，0B 常量池，0B LDS
- **编译器尾部复制结构实证**：经指令级比对，`cascade == 0` 路径（`0x02dc..0x0e0c` + `0x17f0..0x2350`）与 `cascade != 0` 路径（`0x018c..0x02d8` + `0x0e10..0x17ec` + `0x2354..0x2eac`）的核心聚类体共 1,106 条指令完全一一等价（0 差异）；编译器仅因 `cascade != 0` 入口多出内层跳过检查（`0x0150..0x0188`），通过整段复制免除了 `cascade == 0` 路径上的 `exec` 掩码保存开销。

| 槽位 / 基址 SGPR | `tbl_off` (DW) | 字节偏移 | 资源类型与编号 | Stride | 语义还原与实证偏移 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Table slot 0 (`s4`) | `0x018` (24) | `0x060` (96) | `srv reg=158` (4 DW) | 4 B | `t_GIVoxelFlags`：3D GI 级联体素标志缓冲（bit `[28:17]` 掩码 `0x1FFE0000` 标识室内/天空遮蔽状态） |
| Table slot 0 (`s4`) | `0x0b0` (176) | `0x2c0` | `srv reg=12` (4 DW) | 2044 B | `g_GlobalClusterCB`：`+0x58c` GI 级联维度 `(dimXY, dimZ)`；`+0x5a0/+0x5f0` (1440/1520) GI 级联物理尺寸数组；`+0x640/+0x684` GI 级联变换数组；`+0x6dc` 集群中心 `origin.xyz`；`+0x6ec` (1772) `gridDim`；`+0x6f0` `numLights`；`+0x6f8` `baseExtent`；`+0x730` `numGICascades` |
| Table slot 1 (`s5->s20`) | `0x000` (0) | `0x000` | `srv reg=414` (4 DW) | **512 B** | `g_Lights512B`：主光源结构数组（按 `lightIdx << 9` 字节寻址，支持最多 11 个 32B 裁剪平面） |
| Table slot 1 (`s5->s20`) | `0x008` (8) | `0x020` (32) | `srv reg=415` (4 DW) | 4 B | `g_LightProxies`：粗筛包围体代理缓冲（每光源 2 个 `float4`：`[2*i]` 为 `(pos.xyz, signedRadius)`，`[2*i+1]` 为 `(coneDir.xyz, cosHalfAngle)`） |
| Table slot 1 (`s5->s20`) | `0x010` (16) | `0x040` (64) | `uav reg=48` (4 DW) | 4 B | `u_WorldLightClusters`：3D 世界空间集群输出缓冲（每单元占 8 个 uint32 = 32B，按 `cellIndex << 3` 寻址） |
| Table slot 1 (`s5->s20`) | `0x018` (24) | `0x060` (96) | `cbv reg=42` (4 DW) | 0 | `cb_PortalVolumes`：`+0x0000..0x0FFF` 最多 64 个 4 平面凸体（每个 64B）；`+0x1000` 头部 `{flagsAndCount, fp16BoxMinMax[6]}` |

### 5.2 经 ISA 逐偏移实证的 512 字节光源结构体布局（`srv reg=414`, `stride = 512`）

| 字节偏移 | 大小 | 字段类型与解码指令 | 语义还原与数学用途 |
| :--- | :--- | :--- | :--- |
| `+0x00..+0x0B` | 12 B | `float3 position` (`s12, s13, s14`, `0x1ab8`) | 光源世界空间位置（兼作局部空间原点） |
| `+0x0C..+0x0F` | 4 B | `hi16 = half radius` (`s8 = s15 >> 16`, `0x1af8`) | 光源衰减/裁剪球半径 `R`（低 16 位本着色器未用） |
| `+0x14..+0x17` | 4 B | `half2 direction.xy` (`s8`, `0x1a7c..0x1ae4`) | FP16 光源主轴方向 `(dx, dy)`（与 `+0x18` 低 16 位组合后归一化） |
| `+0x18..+0x1B` | 4 B | `lo16 = half direction.z`；`hi16 = uint16 flags` (`s9`, `0x1a84`) | **关键标志位域（经位掩码精确核对）**：<br>- `bit 21` (`0x00200000`)：`FLAG_EXTERIOR_ONLY`（位于室内体素盒内的单元跳过该光源）<br>- `bit 24` (`0x01000000`)：`FLAG_HAS_CLIP_PLANES`（启用动态多平面裁剪）<br>- `bit 27` (`0x08000000`)：`FLAG_INVERT_CLIP_VOLUME`（裁剪体反转模式：保留交集 vs 挖空剔除）<br>- `bits [31:30]`（掩码 `-2.0f == 0xC0000000`）：`LightType` 枚举：`0x00000000`=点光，`0x40000000`(`2.0f`)=聚光/整形光束，`0x80000000`(`-0.0f`)=胶囊/管状光 |
| `+0x1C..+0x1F` | 4 B | `lo16 = half spotAngleScale`; `hi16 = half spotAngleOffset` (`s10`) | 聚光张角参数；`cosOuter = -spotAngleOffset / spotAngleScale` (`0x1bc0..0x1bf0`) |
| `+0x2C..+0x2F` | 4 B | `hi16 = half capsuleLength` (`s1`, `0x1b10..0x1b40`) | 仅胶囊光读取：沿 `direction` 的线段长度 `L`，投影钳位至 `[-0.5L, +0.5L]` |
| `+0x3C..+0x3F` | 4 B | `bits [31:24] = uint8 numClipPlanes` (`s0 >> 24`, `0x20c4..0x20e4`) | 裁剪平面数量（`> 0` 时进入循环，结构体剩余空间最多容纳 **11** 个平面） |
| `+0x44..+0x47` | 4 B | `lo16 = half invBeamRadiusEnd`; `hi16 = half invBeamRadiusStart` (`s2`, `0x1d7c..0x1e48`) | 聚光/整形光束的径向强度包络起止倒数半径（smoothstep 插值） |
| `+0x5C..+0x5F` | 4 B | `lo16 = half beamAxialInvLength`; `hi16 = half beamAxialStart` (`s15`, `0x1d68..0x1e24`) | 聚光/整形光束的轴向过渡起点与长度倒数 |
| `+0x90..+0x1EF` | 352 B | `struct ClipPlane32B[11]`（步长 **32 字节**：`s15 << 5`, `0x20f0`） | 最多 **11 个**光源局部空间裁剪平面（`(512 - 144) / 32 = 11.5 -> 11` 槽位，`+0x90, +0xB0, ..., +0x1D0`）；本着色器读每槽前 16B `float4(nx, ny, nz, d)`（后 16B 供着色阶段羽化/混合使用） |

### 5.3 带 PC 溯源的完整 HLSL 伪代码

```hlsl
// tiled_lighting:CS_ClusterLightsWorldSpaceIntensityBased_07a2af12_Wrapped
// 辅助函数：光源束状强度包络评估（[0x1dd8..0x1e78], [0x1ea8..0x1f38], [0x1f74..0x2008] 三处展开）
float EvalBeamIntensityAtPoint(
    float3 P, float3 lightPos, float3 lightDir,
    float axialStart, float axialInvLen, float invRadStart, float invRadDelta)
{
    float3 rel   = P - lightPos;
    float  axial = dot(rel, lightDir);
    float  rad   = length(rel - axial * lightDir);
    float  u     = saturate(max(0.0f, axial - axialStart) * axialInvLen);
    float  invR  = invRadStart + invRadDelta * (u * u * (3.0f - 2.0f * u));
    float  rNorm = saturate(rad * invR);
    return 1.0f - rNorm * rNorm * (3.0f - 2.0f * rNorm);
}

[numthreads(4, 4, 4)]
void CS_ClusterLightsWorldSpaceIntensityBased(
    uint3 groupId : SV_GroupID,       // s7, s8, s9
    uint3 tid3    : SV_GroupThreadID) // v0, v1, v2
{
    // [0x0014..0x0098] 4x4x4 线程组内 3D Morton 曲线重排（lane 0 必为最小角 (0,0,0)）
    uint tid = (tid3.z << 4) | (tid3.y << 2) | tid3.x;
    uint3 cellBase = groupId * 4u;
    uint3 coordRaw = uint3(
        cellBase.x | ((tid >> 2) & 2u) | (tid & 1u),
        cellBase.y | ((tid >> 3) & 2u) | ((tid >> 1) & 1u),
        cellBase.z | ((tid >> 4) & 2u) | ((tid >> 2) & 1u));

    // [0x00a4..0x014c] 级联编号与级联内局部 Z（精确有符号除法：cascade = zRaw / gridDim, z = zRaw % gridDim）
    int  gridDim = g_GlobalClusterCB.LoadInt(1772);              // +0x6ec, s6
    uint cascade = uint(int(coordRaw.z) / gridDim);              // s7 (Wave 内均匀)
    uint3 coord  = uint3(coordRaw.x, coordRaw.y, uint(int(coordRaw.z) % gridDim));

    // [0x0150..0x0188] 外层级联内区跳过检测（cascade != 0 时生效）
    // 注：ISA 精确执行无符号比较 uint3(coord - (gridDim >> 1)) < uint((gridDim >> 2) - 3)
    if (cascade != 0u) {
        uint3 d = coord - uint(gridDim >> 1);
        uint  bound = uint((gridDim >> 2) - 3);
        if (d.x < bound && d.y < bound && d.z < bound) return;
    }

    // [0x02dc..0x03d0 / 0x018c..0x0280] 计算世界空间单元中心、半边长与 8-word 输出基址
    float3 origin     = g_GlobalClusterCB.Load3(0x6dc);          // s0, s1, s2
    float  baseExtent = g_GlobalClusterCB.LoadFloat(0x6f8);      // s3
    float  fullExtent = 2.0f * (0.03125f * baseExtent) * float(1u << (cascade & 31u));
    float  cellSize   = fullExtent / float(gridDim);             // v5
    float  halfCell   = 0.5f * cellSize;                         // s36
    float3 ndc        = ((float3(coord) + 0.5f) / float(gridDim)) * 2.0f - 1.0f;
    float3 cellCenter = ndc * (halfCell * float(gridDim)) + origin; // v4=x, v3=y, v2=z
    uint   cellWordBase = ((((cascade * uint(gridDim) + coord.x) * uint(gridDim) + coord.y) * uint(gridDim) + coord.z) << 3); // v1

    uint4 portalHdr   = cb_PortalVolumes.Load4(0x1000);          // s[16:19]
    uint  portalFlags = portalHdr.x;

    // [0x03d4..0x0bec / 0x0284..0x02d8 + 0x0e10..0x15cc] 阶段 2：GI 体素室内/室外分类（bit 16）
    uint isStrictInteriorCell = 0u;                              // v18
    if ((portalFlags & 0x10000u) != 0u) {
        // 定位包含 cellCenter 的最精细 GI 级联
        uint numGICasc = g_GlobalClusterCB.Load(0x730);
        uint giCasc = 0u;
        float3 giU;
        while (true) {
            float  sxy = g_GlobalClusterCB.LoadFloat(0x640 + giCasc * 16u);
            float4 bsz = g_GlobalClusterCB.Load4(0x684 + giCasc * 16u);
            giU = float3(cellCenter.xy * sxy + bsz.xy, cellCenter.z * bsz.w + bsz.z);
            if (max(abs(giU.x), max(abs(giU.y), abs(giU.z))) < 1.0f || giCasc >= numGICasc - 1u) break;
            giCasc++;
        }
        bool fullyFlaggedVoxels = false;
        if (giCasc != numGICasc - 1u || max(abs(giU.x), max(abs(giU.y), abs(giU.z))) < 1.0f) {
            uint2 giDim = g_GlobalClusterCB.Load2(0x58c);
            float voxXY = g_GlobalClusterCB.LoadFloat(1440u + giCasc * 16u) / float(giDim.x);
            float voxZ  = g_GlobalClusterCB.LoadFloat(1520u + giCasc * 16u) / float(giDim.y);
            if (cellSize < voxXY && cellSize < voxZ) {
                int3 baseV = int3(floor((giU * 0.5f + 0.5f) * float3(giDim.x, giDim.x, giDim.y) - 0.5f));
                uint validCnt = 0u, flaggedCnt = 0u;
                // [0x0620..0x0b40] 完全展开读取 2x2x2 共 8 个 GI 体素角点
                [unroll] for (int dx = 0; dx <= 1; ++dx)
                [unroll] for (int dy = 0; dy <= 1; ++dy)
                [unroll] for (int dz = 0; dz <= 1; ++dz) {
                    int3 p = baseV + int3(dx, dy, dz);
                    if (all(p >= 0) && p.x < int(giDim.x) && p.y < int(giDim.x) && p.z < int(giDim.y)) {
                        uint idx = ((giCasc * giDim.x + uint(p.x)) * giDim.x + uint(p.y)) * giDim.y + uint(p.z);
                        uint v = t_GIVoxelFlags[idx];
                        if (v != 0xFFFFFFFFu) {
                            validCnt++;
                            if ((v & 0x1FFE0000u) != 0u) flaggedCnt++; // bits [28:17]
                        }
                    }
                }
                // 仅当 8 个角点全部有效且全部置位 0x1FFE0000 才判定为完全受限室内体素
                fullyFlaggedVoxels = (validCnt >= 8u && flaggedCnt == validCnt && flaggedCnt != 0u);
            }
        }
        // 同时检验单元 AABB 是否完全落入头部 FP16 室内包围盒内
        if (fullyFlaggedVoxels) {
            float3 boxMin = float3(f16_lo(portalHdr.y), f16_hi(portalHdr.y), f16_lo(portalHdr.w));
            float3 boxMax = float3(f16_lo(portalHdr.z), f16_hi(portalHdr.z), f16_hi(portalHdr.w));
            if (all(cellCenter - halfCell >= boxMin) && all(cellCenter + halfCell <= boxMax)) {
                isStrictInteriorCell = 1u;
            }
        }
    }

    // [0x0bf0..0x0e0c / 0x15d0..0x17ec] 阶段 3：4 平面凸 Portal/排除体测试 -> Header Bit 7 (0x80)
    uint headerByte = 0x80u;                                     // v6
    if ((portalFlags & 0x20000u) != 0u) {
        uint numVols = portalFlags & 0xFFFFu;
        if (numVols == 0u) {
            headerByte = 0u;
        } else {
            float3 aabbMin = cellCenter - halfCell, aabbMax = cellCenter + halfCell;
            bool outsideAllVols = true;
            for (uint vIdx = 0u; vIdx < numVols; ++vIdx) {
                bool inVol = true;
                [unroll] for (uint p = 0u; p < 4u; ++p) {
                    if (inVol) {
                        float4 pl = cb_PortalVolumes.Load4((vIdx * 4u + p) * 16u);
                        float3 pv = float3(pl.x >= 0 ? aabbMax.x : aabbMin.x,
                                           pl.y >= 0 ? aabbMax.y : aabbMin.y,
                                           pl.z >= 0 ? aabbMax.z : aabbMin.z);
                        inVol = (dot(pl.xyz, pv) + pl.w > 0.0f);
                    }
                }
                if (inVol) outsideAllVols = false;
            }
            headerByte = outsideAllVols ? 0u : 0x80u;
        }
    }

    // [0x17f8..0x2268 / 0x2358..0x2dc8] 阶段 4：两级 Wave64 协作光源聚类（最多 256 盏光 = 4 批 x 64）
    uint numLights = g_GlobalClusterCB.Load(0x6f0);              // s30
    uint maxBatchedLights = min((numLights + 63u) >> 6, 4u) << 6;// s32 (上限 256)
    uint lightWords[8] = { 0, 0, 0, 0, 0, 0, 0, 0 };             // v14,v13,v12,v11,v7,v8,v9,v10

    // lane 0 单元中心 + 3*halfCell = 4x4x4 超级单元精确几何中心
    float3 superCenter = WaveReadLaneFirst(cellCenter) + 3.0f * halfCell;
    float  superHalf   = 4.0f * halfCell;                        // 2 * cellSize
    float  superRadius = 6.9282f * halfCell;                     // 4 * sqrt(3) * halfCell
    float  cellRadius  = 0.866025f * cellSize;                   // sqrt(3)/2 * cellSize (s37)

    for (uint batchBase = 0u, wordBase = 0u; batchBase < maxBatchedLights; batchBase += 64u, wordBase += 2u) {
        // --- 4A. Wave64 协作粗筛（每 lane 负责 1 盏光对比整个 4x4x4 超级单元）---
        uint   candLight = batchBase + tid;
        float4 proxy0    = g_LightProxies[candLight * 2u];       // pos.xyz, signedRadius
        bool   broadPass = false;
        if (candLight < numLights) {
            float3 d = max(0.0f, abs(superCenter - proxy0.xyz) - superHalf);
            broadPass = (dot(d, d) <= proxy0.w * proxy0.w);
        }
        // signedRadius < 0 表示该光源带有聚光圆锥代理 proxy1
        if (broadPass && proxy0.w < 0.0f) {
            float4 proxy1 = g_LightProxies[candLight * 2u + 1u]; // coneDir.xyz, cosHalfAngle
            float3 delta  = superCenter - proxy0.xyz;
            float  proj   = dot(delta, proxy1.xyz);
            float  perp   = sqrt(dot(delta, delta) - proj * proj);
            float  sinA   = sqrt(1.0f - proxy1.w * proxy1.w);
            bool   reject = (proj < -superRadius)
                         || (proj > abs(proxy0.w) + superRadius)
                         || (perp * proxy1.w - proj * sinA > superRadius);
            broadPass = !reject;
        }
        // Wave64 Ballot：将 64 盏光的粗筛结果收集到标量 64-bit 位图 s[26:27]
        uint2 ballot64 = WaveActiveBallot(broadPass).xy;

        // --- 4B. 标量位图迭代细筛（s_ff1_i32_b32 零开销跳过所有被粗筛剔除的光源）---
        [unroll] for (uint halfIdx = 0u; halfIdx < 2u; ++halfIdx) {
            uint mask = (halfIdx == 0u) ? ballot64.x : ballot64.y;
            uint outWord = 0u;
            uint wordIdx = wordBase + halfIdx;
            while (mask != 0u) {
                uint bit      = firstbitlow(mask);               // s_ff1_i32_b32
                mask         ^= (1u << bit);
                uint lightIdx = wordIdx * 32u + bit;
                uint byteOff  = lightIdx << 9;                   // 512 字节步长

                // 读取 +20..+35（dir.xyz FP16, flags, spotAngleScale/Offset）
                uint4  meta  = g_Lights512B.Load4(byteOff + 20u);
                uint   flags = meta.y;
                if ((flags & 0x200000u) != 0u && isStrictInteriorCell != 0u) continue;

                float3 lightPos  = g_Lights512B.Load3(byteOff + 0u);
                float  lightRad  = f16_hi(g_Lights512B.Load(byteOff + 12u));
                float3 lightDir  = normalize(float3(f16_lo(meta.x), f16_hi(meta.x), f16_lo(meta.y)));
                uint   lightType = flags & 0xC0000000u;

                // 胶囊光（type == 0x80000000）：求单元中心到线段最近点
                float3 sphereCenter = lightPos;
                if (lightType == 0x80000000u) {
                    float capLen = f16_hi(g_Lights512B.Load(byteOff + 44u));
                    float tProj  = clamp(dot(cellCenter - lightPos, lightDir), -0.5f * capLen, 0.5f * capLen);
                    sphereCenter = lightPos + tProj * lightDir;
                }

                float3 localMin = (cellCenter - halfCell) - lightPos;
                float3 localMax = (cellCenter + halfCell) - lightPos;
                bool   pass     = true;

                // 聚光/整形光束（type == 0x40000000）：四级递进精确裁剪（锥 + 背平面 + 圆柱 + 3点光束强度）
                if (lightType == 0x40000000u) {
                    float cosOuter = -f16_hi(meta.z) * rcp(f16_lo(meta.z));
                    float sin2Out  = 1.0f - cosOuter * cosOuter;
                    float sinOuter = sqrt(sin2Out);
                    float3 delta   = cellCenter - lightPos;
                    float  proj    = dot(delta, lightDir);
                    float  perp    = sqrt(dot(delta, delta) - proj * proj);

                    // 1) 单元外接球 vs 聚光圆锥
                    pass = (proj <= lightRad + cellRadius) && (proj >= -cellRadius)
                        && (perp * cosOuter - proj * sinOuter <= cellRadius);
                    // 2) 单元 AABB vs 顶点背面裁剪面
                    if (pass) {
                        float3 pv = float3(lightDir.x >= 0 ? localMax.x : localMin.x,
                                           lightDir.y >= 0 ? localMax.y : localMin.y,
                                           lightDir.z >= 0 ? localMax.z : localMin.z);
                        pass = (dot(lightDir, pv) > 0.0f);
                    }
                    // 3) 单元 AABB vs 聚光外接圆柱（半径 R * sinOuter）
                    if (pass) {
                        float  tAxis = dot(lightPos - cellCenter, lightDir);
                        float3 dBox  = max(0.0f, abs(delta + tAxis * lightDir) - halfCell);
                        float  dProj = dot(dBox, lightDir);
                        pass = (dot(dBox, dBox) - dProj * dProj <= lightRad * lightRad * sin2Out);
                    }
                    // 4) IntensityBased：3 点（P0, P0 + dir*cellR, P0 - dir*cellR）平滑光束包络强度测试
                    if (pass) {
                        uint  beamRadW  = g_Lights512B.Load(byteOff + 68u);
                        uint  beamAxW   = g_Lights512B.Load(byteOff + 92u);
                        float invRStart = f16_hi(beamRadW), invRDelta = f16_lo(beamRadW) - invRStart;
                        float axStart   = f16_hi(beamAxW),  axInvLen  = f16_lo(beamAxW);
                        float3 perpVec  = delta - proj * lightDir;
                        float  perpLen  = length(perpVec);
                        float3 P0       = cellCenter - (perpVec * rcp(perpLen)) * min(cellRadius, perpLen);
                        pass = (EvalBeamIntensityAtPoint(P0, lightPos, lightDir, axStart, axInvLen, invRStart, invRDelta) > 0.0f)
                            || (EvalBeamIntensityAtPoint(P0 + lightDir * cellRadius, lightPos, lightDir, axStart, axInvLen, invRStart, invRDelta) > 0.0f)
                            || (EvalBeamIntensityAtPoint(P0 - lightDir * cellRadius, lightPos, lightDir, axStart, axInvLen, invRStart, invRDelta) > 0.0f);
                    }
                }

                // 精确 AABB vs 球体测试（点光/聚光/胶囊光共用）
                if (pass) {
                    float3 d = max(0.0f, abs(cellCenter - sphereCenter) - halfCell);
                    pass = (dot(d, d) <= lightRad * lightRad);
                }

                // [0x2084..0x2198] 动态 1..11 平面裁剪体测试（支持正向交集与反转挖空两种模式）
                if (pass && ((flags >> 24) & 1u) != 0u) {
                    bool invertMode = ((flags >> 27) & 1u) != 0u;
                    uint planeCount = g_Lights512B.Load(byteOff + 60u) >> 24; // 0..11
                    bool allPass = true;
                    for (uint pi = 0u; pi < planeCount; ++pi) {
                        float4 pl = g_Lights512B.Load4(byteOff + 0x90u + pi * 32u);
                        // 正向模式选 P-Vertex；反转模式通过 XOR 选 N-Vertex 判定整块是否完全落入挖空区
                        float3 vtx = float3((pl.x >= 0) ^ invertMode ? localMax.x : localMin.x,
                                            (pl.y >= 0) ^ invertMode ? localMax.y : localMin.y,
                                            (pl.z >= 0) ^ invertMode ? localMax.z : localMin.z);
                        allPass = allPass && (dot(pl.xyz, vtx) + pl.w > 0.0f);
                    }
                    pass = invertMode ? !allPass : allPass;
                }

                if (pass) outWord |= (1u << bit);
            }
            lightWords[wordIdx] = outWord;
        }
    }

    // [0x2268..0x2350 / 0x2dc8..0x2ecc] 阶段 5：零原子开销稀疏字节移位压缩写回（v_alignbyte_b32）
    // 将 248 个光源位整体左移 8 位，腾出 Word 0 的低 8 位存储 [bit7=Portal标志 | bits6:0=非零扩展字掩码]
    uint numWordsToEmit = min(min((numLights + 31u) >> 5, 8u) + 1u, 8u);
    for (uint w = 1u; w < numWordsToEmit; ++w) {
        uint shiftedWord = (lightWords[w] << 8) | (lightWords[w - 1u] >> 24); // v_alignbyte_b32(..., 3)
        if (shiftedWord != 0u) {
            headerByte |= (1u << (w - 1u));
            u_WorldLightClusters[cellWordBase + w] = shiftedWord.xxxx;
        }
    }
    // 无条件写出 Word 0：[lights[23:0] << 8 | headerByte]
    uint word0 = headerByte | (lightWords[0] << 8);
    u_WorldLightClusters[cellWordBase] = word0.xxxx;
}
```

### 5.4 RDNA2 指令级黑科技剖析

1. **零原子开销的 1 字节 Header + 稀疏 248 光源位图（`0x2270..0x2ec4`）**：
   - 借助 RDNA2 单周期指令 `v_alignbyte_b32 dst, word[w], word[w-1], 3` 将最多 248 盏光源位图无开销左移 1 字节，把 Word 0 腾出的低 8 位编码为 `[PortalFlag(1b) | NonZeroWordMask(7b)]`；
   - 全为 0 的扩展字（`Word 1..7`）**直接跳过显存写入**；下游延迟着色器读取某体素单元时只需取 **1 个 32-bit Word 0**，立刻获得前 24 盏主光源位图、Portal 标志和后续非零字存在掩码，彻底消除传统原子计数器+二级间接索引表的竞争瓶颈与指针追逐延迟。
2. **Wave64 协作粗筛 + `s_ff1_i32_b32` 标量细筛循环（`0x18d0..0x21bc`）**：
   - 利用 4x4x4 Morton 重排让 lane 0 恒为超级单元最小角，一条 `v_readfirstlane_b32` + `3 * halfCell` 零开销获得超级单元中心；
   - 64 条 lane 并行测试 64 盏光源代理并做一次 `WaveActiveBallot` 收束至标量 `s[26:27]`，细筛循环全程由 SALU 的 `s_ff1_i32_b32` 驱动，且光源字段读取（`s_buffer_load_dwordx4`）全部走 SMEM 标量缓存广播至全 Wave64，带宽效率极高。
3. **单条 `s_xor_b64` 统一正向裁剪体与反向挖空体（`0x210c..0x2188`）**：
   - 面对 512B 结构体中最多 11 个局部空间裁剪平面，仅通过对平面法线符号掩码 `s[12:13]` 与反转标志掩码 `s[8:9]` 做一次 `s_xor_b64`，就在同一循环内无分支切换 P-Vertex（任意角点在半空间内则保留）与 N-Vertex（全部角点落入挖空区才剔除）。
4. **IEEE-754 浮点数编码位掩码与 3 点强度包络早退（`0x1ac0`, `0x1bb4`, `0x1d50..0x200c`）**：
   - 编译器用单周期内联常数 `-2.0f`（`0xC0000000`）和 `2.0f`（`0x40000000`）提取/比对 `flags[31:30]` 中的光源类型枚举，节省 32-bit 立即数编码长度；
   - 针对整形聚光/光束，先经圆锥、背平面、外接圆柱三层几何筛选，再在单元球面上最接近光轴的 3 个极值点（`P0`, `P0 ± dir * cellRadius`）上短路评估三次样条光束强度，避免狭长光束外围无效体素被误注入光照列表。
5. **外层级联跳过条件的 ISA 实证注记（`0x0150..0x0188`）**：
   - 实证 ISA 执行的是 `uint3(coord - (gridDim >> 1)) < uint((gridDim >> 2) - 3)`（未带 `abs`），精确跳过 `[gridDim/2, 3*gridDim/4 - 3)^3` 区域；由于该跳过仅在单个正象限生效且跳过前所有细胞仍受完整裁剪保护，若原意为对称跳过内层中心 `|coord - gridDim/2| < gridDim/4 - 3`，此处为保守偏多计算（不影响画面正确性，仅在外层级联其他 7 个内区象限多算少量冗余体素）。
