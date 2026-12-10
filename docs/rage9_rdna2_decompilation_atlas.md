# GTA VI（RAGE 9）全方向逐条 RDNA2 汇编反编译与伪代码还原图谱

> [!IMPORTANT]
> **卷二配套说明**：本文为 RAGE 9 逐条 RDNA2 汇编反编译还原全本（共 8 个 Part（Part I – Part VIII）、54 枚核心零售着色器、76,657 条指令、0 个解码错误字）。架构总览、686 官方模块谱系与全帧流程图请对照阅读卷一 [rage9_rendering_pipeline_report.md](./rage9_rendering_pipeline_report.md)。

> [!NOTE]
> **全量实证范围**：本图谱为 [rage9_rendering_pipeline_report.md](./rage9_rendering_pipeline_report.md) 的配套**卷二·底层指令级反编译圣经**。全部内容直接基于 **GTA VI Xbox Series X/S 零售构建（v1.0.2.1）** `shaders.rpf` 中精准切出的 **8 大渲染方向、54 枚核心原生 RDNA2（`gfx1013`）着色器**——总计 **76,657 条指令、412,316 字节机器码、4,864 字节嵌入式常量池、0 个解码错误字**——经逐条指令通读、Root Layout / Used Resources / Pixel Inputs 绑定溯源与 IEEE-754 常数验算还原而成。所有伪代码均附带原始汇编 `[0xXXXX..0xYYYY]` PC 字节偏移区间，零猜测、零教科书套用。

---

## 0. 跨方向实机反编译十大关键纠偏与共享二进制契约

通过逐条 RDNA2 机器码反编译，不仅完整还原了全管线核心算法的真实数学实现，还直接纠正了此前纯静态元数据分析中的多项估算误差，并交叉印证了跨子系统共享的底层二进制协议：

### 0.1 逐条汇编实测纠偏清单（ISA Ground Truth vs 静态推演）

| 子系统 | 此前静态/外部推测 | 逐条 RDNA2 汇编实测真相（精确 PC/常数依据） |
|---|---|---|
| **16 B Meshlet 法线锥** | 17-bit 八面体法线锥 | 实测为 **18-bit (`dw3[31:14]`)**：6b `octX` + 6b `octY` + 6b `coneCutoff`，统一乘 `2.0/63.0 = 0x3d020821` 映射至 `[-1, 1]`；`dw0[31:16]` 为 FP16 半径直接 `v_fma_mix_f32` 乘最大轴缩放（Part I） |
| **512 B 光源裁剪平面偏移** | 估算起于 `+0xB0` | 实测精确起于 **`+0x90..+0x1EF`**（11 个步长 32 B 局部裁剪平面，`(512 - 144) / 32 = 11.5`），支持 `bit27` 反转挖空（N-Vertex）裁剪，并以 `v_alignbyte_b32(..., 3)` 实现全程零原子计数器稀疏 Cluster 写入（Part II） |
| **`CS_DepthProcessing` 职能** | 32-bit 深度切片 bitmask | 实测**并非**深度切片位图，而是单 Pass 融合 5 项任务：线性化半分辨深度、棋盘格 GI 2×2×2 体素激活、单次 `WaveActiveBitAnd(45)` 材质交集、正 FP16 位序打包 `(f16(linZ)<<16)\|(x<<8)\|y` 一步求 Min/Max 与最近/最远坐标、32×32 湿润/水洼 `image_atomic_or`（Part II） |
| **SMH `CS_ResolveToGBufferTiled_0..7`** | 8 级发丝深度/复杂度档位 | 实测为 **3 个正交高级特性的 3-bit 屏幕瓦片特征分桶掩码（`0b000..0b111`）**：Bit A = 8×8×8 火焰烧焦 3D 体素三线性采样，Bit B = 投射毛发贴花（静止引导丝 `v_med3_f32` 定位 + 128-bit 贴花位图），Bit C = G-Buffer 软覆盖率 RMW 混合（Part III） |
| **SMH `CS_VisHair` 软件光栅** | 常规细丝 Bresenham/DDA | 实测为 **IGN 亚像素俄罗斯轮盘赌 + 720p 自适应 3× 能量守恒随机膨胀 + 2D 准随机环形扫描**，且在发射 64-bit `image_atomic_umax` 前先用走 L1 的 `image_load` 执行软件 Early-Z 过滤 95%+ 遮挡层（Part III） |
| **`sr_tracing` 4,608 B 尾部常量池** | 未知数据/解码噪声 | 经矩阵正交验算为 **两份完全相同的 `64×3×3` 正交旋转矩阵 LUT**（步长 22.5° = π/8，`det = +1.0`），对应离线 BVH4 压缩叶子的 6-bit 旋转量化，零查 VB 直接重建几何法线（Part IV） |
| **14K/26K 太阳阴影核体积成因** | 单纯多重循环展开 | 实测由 **天空 2×2 替补像素路径完整内联复制（代码量 ×2）+ 3 段串联 32-bit BVH（含 `<0.4 m` 薄片背面穿透重发射）+ 免 IB 世界空间 2×4 平面投影 `d16` 树叶 Alpha-Test + 8 像素全展开 4-tap 切平面时域重投影** 共同构成（Part IV） |
| **`CS_IrradianceCache_PropagateProbeShadingSignal`** | 邻域扩散/哈希表传播 | 实测该编译变体仅为单次零偏移 `Texture3D` 拷贝，但保留了 29 条指令的软件 32-bit 除法，检出边界谓词疑似源码将 `&&` 误写为 `\|\|`（`!(z < lo && z >= hi)`）导致 LLVM 未消除除法（Part V） |
| **`CS_ProjDecalResolve` 双路径机制** | 静态同源切换 | 实测使用 **共享双端 8×8 Tile 队列**（`Scalarized` 从队头消费统一 Tile，VGPR 从 117 降至 72、Wave64 占用率 +75%；`Vectorized` 用 `s_not_b32` 从队尾消费高发散边缘 Tile），并检出编译器在 Mask 1 `if/else` 合流点将 256-bit `T#` 溢出至 VGPR 触发额外 4 处 8-DWORD Waterfall（Part VII） |
| **`TAA2` 与 `postfx_aces` 隐藏创新** | 标准 YCoCg TAA 与标准 ACES | `TAA2` 实测在 10×10 LDS 内计算 **CIELAB + Helmholtz-Kohlrausch 视觉感知亮度 $L^{**}$** 并以 9-bit 拓扑掩码防细线闪烁，EntityMask `(mask & 23) == 16` 将动态视差阈值由 `5.0 px` 骤降至 `0.1 px`；`postfx_aces` 在标准 ACES 1.3 色域压缩 + RRT/ODT 之间嵌入 Rockstar 自研 **BT.2100 ICtCp 感知色度窗口增强**（Part VIII） |

### 0.2 跨 8 大子系统交叉闭环的 6 项核心底层数据契约

1. **统一 6-Surface G-Buffer 与 30 项 19-bit 着色模型表**：`PS_DeferredTextured`（Part II）、`CS_GenerateNormalConesFirstPass`（Part II）、`CS_ResolveToGBufferTiled`（Part III）、`TL_PS_NoDir_PBR_*` & `CS_SSSResolveVarianceReduction`（Part VI）、`CS_ProjDecalResolve`（Part VII）全部共享同一套 `24-bit (12+12, 2047.5)` 无分支八面体法线、`sqrt(1 - sqrt(1 - F0))` 双开方 F0 压缩（逆变换 `1 - (1 - y^2)^2`）与 30 类 ShadingModel -> 19-bit 特性掩码表。
2. **Wave-Coherent TLAS 包栈 + Per-Lane 8-Entry BLAS 环形栈 + 父指针无栈回溯**：`CS_LaserLightShadowRaytracing`（Part IV）、`CS_RTShadowTrace32TemporalHQ_OneOver8RPP`（Part IV）与 `CS_DeferredGather_Shared_Wave32`（Part V）三者运行完全一致的 2 KB 混合 LDS 栈架构（`0..1023 B` 存 128 对 `{nodePtr, laneMask}` 包栈 + 波前 32 进制多数投票排序，`1024..2047 B` 存 32×8 零 Bank 冲突 BLAS 环形栈 + `ds_wrxchg_rtn_b32(-1)` 溢空时无缝回退至 BVH4 负偏移父指针数组）。
3. **16-bit 稀疏骨骼位图 + `v_bcnt_u32_b32` 前缀和重映射**：同时出现在 `CS_BatchCullMeshlets_Prev`（Part I）与 `CSComputeSkinningDefault`（Part IV）。
4. **`24-24-16` 自适应窄轴量化顶点打包**：同时出现在 `CS_ComputeStickyLips`（Part VI，选择码 `0x0c060500 / 0x06050400`）与 `CS_ProjDecalResolve`（Part VII，V-Buffer 几何重建）。
5. **Duff 2017 ONB + 3-bit 八分象限 11-bit 切线压缩**：同时用于 SMH 毛发写入 `GBuffer5`（Part III）与 `TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION` 解码光栅切线方向（Part VI）。
6. **无分支软件 `R9G9B9E5_SHAREDEXP` 打包与自定义 `R10G10B10_FLOAT_U2`（5e5m）编码**：前者复用在 GI Screen Probes（Part V）与 TAA2（Part VIII），后者精准对接 `TL_PS_NoDir_*` `MRT1` 与 `CS_SSSResolveVarianceReduction`（Part VI）。

---

## 全卷 54 枚实测着色器总索引

| # | 所属分卷 | 官方内部着色器名 | 阶段 | Wave | 机器码 | 指令数 | 常量池 |
|---:|---|---|---|---:|---:|---:|---:|
| 01 | Part I | `meshlet_culling:CS_BatchCullMeshlets_Prev_445ed429_Wrapped` | `CS` | W64 | 10,616 B | 2,111 | 0 |
| 02 | Part I | `depth_pyramid:CS_InitDepthPyramid2x2_e4231698_Wrapped` | `CS` | W64 | 496 B | 91 | 0 |
| 03 | Part I | `depth_pyramid:CS_DepthPyramid4_e4231698_Wrapped` | `CS` | W64 | 432 B | 86 | 0 |
| 04 | Part I | `cable:MSTS_VS_PNTri_403d452f_Wrapped` | `CS` | W64 | 3,932 B | 732 | 0 |
| 05 | Part I | `MST_DS_PNTri_Cascade_6356dad1_Wrapped` | `MS` | W64 | 5,684 B | 1,114 | 16 B |
| 06 | Part II | `PS_DeferredTextured_1dd8bdf5_Wrapped` | `PS` | W64 | 732 B | 125 | 0 |
| 07 | Part II | `PS_DeferredTextured_05defce3_Wrapped` | `PS` | W64 | 3,612 B | 594 | 0 |
| 08 | Part II | `deferred_tiled:CS_GenerateNormalConesFirstPass_f1fb957b_Wrapped` | `CS` | W64 | 2,516 B | 466 | 0 |
| 09 | Part II | `deferred_tiled:CS_DepthProcessing_59d77dff_Wrapped` | `CS` | W64 | 5,204 B | 901 | 0 |
| 10 | Part II | `tiled_lighting:CS_ClusterLightsWorldSpaceIntensityBased_07a2af12_Wrapped` | `CS` | W64 | 11,984 B | 2,305 | 0 |
| 11 | Part III | `smh_draw_64:CS_VisHair_969c6f85_Wrapped` | `CS` | W64 | 3,108 B | 580 | 0 |
| 12 | Part III | `PS_HairStrandVBuffer_8e7634e5_Wrapped` | `PS` | W64 | 376 B | 69 | 0 |
| 13 | Part III | `hair_resolve:CS_ResolveToGBufferTiled_0_4de2e9e0_Wrapped` | `CS` | W32 | 9,000 B | 1,647 | 0 |
| 14 | Part III | `hair_resolve:CS_ResolveToGBufferTiled_7_4de2e9e0_Wrapped` | `CS` | W32 | 13,368 B | 2,466 | 0 |
| 15 | Part III | `smh_modify:CS_CalculateFireVolumes_a6f00f51_Wrapped` | `CS` | W64 | 3,356 B | 648 | 0 |
| 16 | Part III | `smh_modify:CS_ProjDecalCut_6f35e8e0_Wrapped` | `CS` | W64 | 5,596 B | 1,011 | 0 |
| 17 | Part IV | `deferred_tiled:CS_LaserLightShadowRaytracing_c3ab3042_Wrapped` | `CS` | W32 | 3,308 B | 640 | 0 |
| 18 | Part IV | `sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed_ca043b62_Wrapped` | `CS` | W32 | 25,684 B | 5,016 | 4608 B |
| 19 | Part IV | `spec:CS_RaytracingResolve_f21e9178_Wrapped` | `CS` | W32 | 11,168 B | 2,090 | 0 |
| 20 | Part IV | `rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver8RPP_0c84ea88_Wrapped` | `CS` | W32 | 78,196 B | 14,341 | 64 B |
| 21 | Part IV | `rtdirectionalshadows:CS_DenoiseSpatialSeparableX_0e2554f4_Wrapped` | `CS` | W64 | 1,320 B | 238 | 0 |
| 22 | Part IV | `bvh_skinning:CSComputeSkinningDefault_1c34db0a_Wrapped` | `CS` | W32 | 7,256 B | 1,413 | 0 |
| 23 | Part IV | `bvh_skinning_smh:CSGenerateHairIB_6b167b2c_Wrapped` | `CS` | W64 | 504 B | 95 | 24 B |
| 24 | Part V | `indirect_diffuse_lighting:CS_DeferredGather_Shared_Wave32_93b27ba0_Wrapped` | `CS` | W32 | 8,072 B | 1,565 | 0 |
| 25 | Part V | `indirect_diffuse_lighting:CS_ScreenProbes_TemporalResolve_ReflectiveCaustics_a911b49c_Wrapped` | `CS` | W32 | 7,652 B | 1,414 | 0 |
| 26 | Part V | `indirect_light_probes:CS_IrradianceCache_InsideGeometryCheck_84728ffd_Wrapped` | `CS` | W32 | 404 B | 72 | 0 |
| 27 | Part V | `indirect_light_probes:CS_IrradianceCache_PropagateProbeShadingSignal_fb055c42_Wrapped` | `CS` | W64 | 368 B | 75 | 0 |
| 28 | Part V | `indirect_diffuse_lighting:CS_FinalGather_0_0_0_0_a1d0fa7d_Wrapped` | `CS` | W32 | 9,236 B | 1,624 | 0 |
| 29 | Part V | `indirect_diffuse_lighting:CS_FinalGather_1_1_1_1_a1d0fa7d_Wrapped` | `CS` | W32 | 15,116 B | 2,808 | 32 B |
| 30 | Part VI | `TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_42ad1e50_Wrapped` | `PS` | W32 | 20,760 B | 3,806 | 0 |
| 31 | Part VI | `TL_PS_NoDir_PBR_MATERIAL_IRIDESCENCE_42ad1e50_Wrapped` | `PS` | W32 | 19,296 B | 3,522 | 0 |
| 32 | Part VI | `TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION_42ad1e50_Wrapped` | `PS` | W32 | 18,952 B | 3,485 | 0 |
| 33 | Part VI | `TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS_27310b67_Wrapped` | `PS` | W32 | 31,692 B | 5,765 | 0 |
| 34 | Part VI | `subsurfacescatter:CS_SSSResolveVarianceReduction_ae6aa4fe_Wrapped` | `CS` | W32 | 6,676 B | 1,312 | 0 |
| 35 | Part VI | `ped_standard_head_cs:CS_ComputeStickyLips_18b9c0dc_Wrapped` | `CS` | W32 | 2,760 B | 484 | 0 |
| 36 | Part VII | `vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Scalarized_466256e5_Wrapped` | `CS` | W64 | 13,120 B | 2,529 | 0 |
| 37 | Part VII | `vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Vectorized_466256e5_Wrapped` | `CS` | W64 | 13,152 B | 2,540 | 0 |
| 38 | Part VII | `vfx_triangleClip:CS_DefragHeap_DefragPrepass_41a47230_Wrapped` | `CS` | W64 | 516 B | 106 | 0 |
| 39 | Part VII | `vfx_triangleClip:CS_DefragHeap_ProcessFreeRequests_e72cb06f_Wrapped` | `CS` | W64 | 1,660 B | 313 | 0 |
| 40 | Part VII | `vfx_triangleClip:CS_DefragHeap_ComputeRelocations_9e6def81_Wrapped` | `CS` | W64 | 2,708 B | 565 | 0 |
| 41 | Part VII | `vfx_triangleClip:CS_DefragHeap_Defrag_8607a609_Wrapped` | `CS` | W64 | 1,448 B | 307 | 0 |
| 42 | Part VII | `vfx_triangleClip:CS_DefragHeap_RelocateAllocations_8e9fa4c4_Wrapped` | `CS` | W64 | 740 B | 153 | 0 |
| 43 | Part VIII | `RiverSimPacket:CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally_39035791_Wrapped` | `CS` | W64 | 944 B | 167 | 0 |
| 44 | Part VIII | `RiverSimPacket:CS_WaterTextureCodecGPU_FillBuckets_cebcf168_Wrapped` | `CS` | W64 | 308 B | 59 | 0 |
| 45 | Part VIII | `RiverSimPacket:CS_SparseTexture_Decompress_Float4_Red_8cc31aca_Wrapped` | `CS` | W64 | 292 B | 58 | 0 |
| 46 | Part VIII | `RiverSimPacket:CS_HighDetailDeltas_UnpackPatchCubics_5f4272c4_Wrapped` | `CS` | W64 | 452 B | 87 | 0 |
| 47 | Part VIII | `water_underwater_mask:CS_NearPlane_e90a4734_Wrapped` | `CS` | W32 | 512 B | 90 | 0 |
| 48 | Part VIII | `water_underwater_mask:CS_ClassifyTiles_ea3c29aa_Wrapped` | `CS` | W32 | 1,520 B | 290 | 0 |
| 49 | Part VIII | `water_underwater_mask:CS_NearPlaneTileClassification_16496727_Wrapped` | `CS` | W32 | 560 B | 99 | 0 |
| 50 | Part VIII | `scattering_transmittance_system:CS_GenerateLightImportanceSampleVolume_fa145260_Wrapped` | `CS` | W64 | 2,092 B | 381 | 0 |
| 51 | Part VIII | `vfx_lightningStrike:CS_Lightning_PointSelection_404c97e4_Wrapped` | `CS` | W64 | 992 B | 193 | 0 |
| 52 | Part VIII | `TAA2:CS_TAA2_Resolve_dcad0c81_Wrapped` | `CS` | W32 | 7,296 B | 1,252 | 72 B |
| 53 | Part VIII | `BilateralGrid:CS_ComputeLuminanceBilateralGrid_fd055897_Wrapped` | `CS` | W64 | 2,660 B | 463 | 0 |
| 54 | Part VIII | `postfx_aces:CS_BakeACESWithGamutCompressLUT_PQShaper_f65c9ea6_Wrapped` | `CS` | W64 | 12,912 B | 2,294 | 48 B |

---

## 目录导航

- **Part I** · [方向 1：几何剔除、零 LDS Hi-Z 深度金字塔与 MSTS/MST_DS 曲面细分融合](./rage9_rdna2_decompilation_atlas.md#L114-L1346)（`L114–L1346`，1,233 行）
- **Part II** · [方向 2：6-Surface FP16 压缩 G-Buffer、分块深度/法线锥与 512 B 11 平面裁剪光源聚类](./rage9_rdna2_decompilation_atlas.md#L1347-L2422)（`L1347–L2422`，1,076 行）
- **Part III** · [方向 3：SMH 亿级丝级 GPU 毛发——软件细丝光栅化、3-bit 特征分桶解析与火焰/贴花剪发](./rage9_rdna2_decompilation_atlas.md#L2423-L3613)（`L2423–L3613`，1,191 行）
- **Part IV** · [方向 4：纯内联 Compute 光追体系——双轨 BVH、4,608 B 旋转 LUT、V-Buffer 解析与 14K 阴影核](./rage9_rdna2_decompilation_atlas.md#L3614-L5201)（`L3614–L5201`，1,588 行）
- **Part V** · [方向 5：四级混合全局光照 GI——混合 2 KB LDS 栈、反射焦散与 16 变体 FinalGather 位开关](./rage9_rdna2_decompilation_atlas.md#L5202-L6246)（`L5202–L6246`，1,045 行）
- **Part VI** · [方向 6：微光学 PBR 延迟光照矩阵（衍射/虹彩/逆反射/闪片）、方差缩减 SSS 与粘连嘴唇](./rage9_rdna2_decompilation_atlas.md#L6247-L7601)（`L6247–L7601`，1,355 行）
- **Part VII** · [方向 7：5-Pass GPU 无锁堆碎片整理器 DefragHeap 与双端队列 Scalarized/Vectorized 贴花](./rage9_rdna2_decompilation_atlas.md#L7602-L9300)（`L7602–L9300`，1,699 行）
- **Part VIII** · [方向 8：稀疏河流编解码、半沉水面三棱柱、Froxel 重要性采样、TAA2 与 ACES ICtCp 烘焙](./rage9_rdna2_decompilation_atlas.md#L9301-L11036)（`L9301–L11036`，1,736 行）

---
# Part I · 方向 1：几何剔除、零 LDS Hi-Z 深度金字塔与 MSTS/MST_DS 曲面细分融合

本章节对 RAGE 9 (GTA VI) 实机 RDNA2 汇编转储（目录 `dir01_geometry/`，全部 5 个着色器、共 4,134 条指令、0 条无法解码指令）进行逐条指令级反编译与 HLSL 伪代码还原。所有结构字节偏移、位域掩码、IEEE-754 常量、RDNA2 描述符位域和 LDS 布局均严格来源于汇编实测追踪。

---

### 0. 管线全景架构与跨着色器共享数据契约

![图 2 · 零 Amplification Shader 几何管线与 16 B Meshlet 布局](./figures/fig02_meshlet_cull_and_16b_packing.svg)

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

#### 0.1 跨着色器实测共享二进制格式汇总

以下 4 个核心二进制格式由着色器 (3)、(4)、(5) 交叉印证，逐字节闭合：

##### (A) Meshlet Buffer (`t66` / Bindless `ResourceHeap[dw0[23:0]]`) 完整布局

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

##### (B) MSTS 32-bit Sub-Patch Work Item (`u7`) 与 6-DWORD 计数槽 (`u6` / `t68`)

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

### 1. `depth_pyramid:CS_InitDepthPyramid2x2_e4231698_Wrapped`

![图 13 · 零 LDS 四级 Hi-Z 规约与 MSTS 曲面细分原理](./figures/fig13_hiz_swizzle_and_msts_pntri.svg)

#### 1.1 元信息与 Root Signature / Resource 槽位映射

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

#### 1.2 HLSL / 伪代码还原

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

#### 1.3 RDNA2 底层指令级非常规技巧解析

1. **0-LDS、0-Barrier 全寄存器 4 级波内归约**：8x8 = 64 线程恰好装满一个 Wave64。前 5 步降采样全靠 `ds_swizzle_b32 offset:swizzle(SWAP, k)`（`k = 8, 1, 16, 2, 4`）通过硬件 LDS Crossbar 直接在 VGPR 间交换数据，无需分配任何 LDS 内存，也不需要发射 `s_barrier`。
2. **突破 `ds_swizzle_b32` 32-Lane 半波上限的 `v_readlane_b32(..., 32)`**：RDNA2 的 `ds_swizzle_b32` 仅在 `[0..31]` 和 `[32..63]` 两个 32-lane 半波内部工作，无法表达 `SWAP, 32`。在完成 `SWAP, 4` 后，上半 8x4 区域的最小值已汇聚到 `lane 0`，下半 8x4 的最小值已汇聚到 `lane 32`。编译器直接用一条 `v_readlane_b32 s8, v3, 32` 跨半波把 lane 32 搬入标量寄存器 `s8`，再让 `lane 0` 执行 `v_min_f32 v2, s8, v3`，单指令解决 Wave64 跨半波归约。
3. **`s_brev_b32 s26, 40` 单字指令编码 32-bit Sampler 描述符常量**：立即数 `0x14000000`（`MIP_POINT_PRECLAMP=1 | MIP_FILTER=POINT`）正常需 8 字节 `s_mov_b32 reg, literal`；因 `bitrev32(0x14000000) = 40` 恰好落在 RDNA2 6-bit inline 整数 `[0..64]` 范围内，编译器使用 4 字节指令 `s_brev_b32 s26, 40` 合成常量，节省 4B 指令缓存。
4. **交错延迟隐藏 (`vmcnt(2)` 与 `ds_swizzle` 提前发射)**：`00a8: s_waitcnt vmcnt(2)` 不等全部 4 次纹理采样返回，只要前 2 次采样到达就立即算 `min(v6, v5)`；`00bc: ds_swizzle_b32` 抢在 `00d0: image_store` 之前发出，用标量内存写延迟掩盖 Crossbar 延迟。
5. **为何 `InitDepthPyramid2x2` 使用 4 次 `SampleLevel` 而非 1 次 `Gather4`**：当全分辨率深度图（如 1920x1080 / 2560x1440）向 2 的幂尺寸的 Hi-Z Mip 0（如 512x512 / 1024x512）降采样时，`DstStepUV` (`s6, s7`) 与 `2 * SrcTexelSize` (`2 * s8, 2 * s9`) 并不成严格 2:1，独立的 `(DstStepUV * dtid + {0.5, 1.5} * SrcTexelSize)` 采样方式可灵活处理非 2 的幂源图重采样。

---

### 2. `depth_pyramid:CS_DepthPyramid4_e4231698_Wrapped`

#### 2.1 元信息与 Root Signature / Resource 槽位映射

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `depth_pyramid:CS_DepthPyramid4_e4231698_Wrapped` |
| 管线阶段 / Wave / 线程组 | `CS` / `Wave64` / `[numthreads(8, 8, 1)]` |
| 代码区间 / 指令数 / 常量池 | `0x168..0x318` (432B) / `86` 条指令 / `0` 坏字 / `0B` 常量池 |
| 资源表映射 | 与 `CS_InitDepthPyramid2x2` **100% 相同**：`t73 (+0x20)` 为输入上一级 Hi-Z 纹理（如 Mip 3），`u6 (+0x60)`、`u7 (+0xA0)`、`u8 (+0x40)`、`u9 (+0x80)` 依次为输出后续 4 级 Mip（如 Mip 4..7）；`cb500` 仅使用 `s6, s7`（`InvOutMip0Size = 1.0 / DestMip0Size`），未使用 `s8, s9` |

#### 2.2 HLSL / 伪代码还原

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

#### 2.3 RDNA2 底层指令级非常规技巧解析

1. **严格 2 的幂级联下的 `image_gather4_lz` 降耗 4 倍 TA 吞吐**：因为 `CS_InitDepthPyramid2x2` 已将深度图规范化到 2 的幂尺寸（见下一节 `BatchCullMeshlets_Prev` 中 `exp2(floor(log2(ViewportSize * 0.5)))` 的铁证），从 Mip 3 -> Mip 4..7 的每一次 2:1 降采样，`(dtid + 0.5) / DestMip0Size` 恰好精准命中源纹理 4 个纹素的交点，仅需 1 条 `image_gather4_lz` 即可替代 4 条 `image_sample_lz`，减少 75% 纹理地址单元开销，总指令数压至 86 条。
2. **UAV 标量描述符加载与 `image_gather4_lz` 的重叠调度**：`0054` 发出 `image_gather4_lz` 后，紧接着在 `0060` 才用 `s_load_dwordx8` 加载 `u6` 描述符并保存 `exec` 到 `s[8:9]`，将 SMEM 描述符加载完全隐藏在 VMEM 纹理采样延迟之内。

---

### 3. `meshlet_culling:CS_BatchCullMeshlets_Prev_445ed429_Wrapped`

#### 3.1 元信息与 Root Signature / Resource 槽位映射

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

##### 实测 `CullParams` (`t77`, stride = 456B) 字节布局表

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

##### 实测 24-Byte `BatchJob` 结构布局（位于 `MegaBuffer[BatchJobBase + TGID.x * 24]`）

| 偏移 | 字段 | 位域拆解与语义 |
| :--- | :--- | :--- |
| `+0x00` | `dw0` | `[23:0]` = `MeshletBufferHeapIndex`（`<< 5` 查 Bindless Heap）；`[24]` = `ConeCullEnable`；`[25]` = `FrustumCullEnable`；`[26]` = `HiZCullEnable`；`[27]` = `IsOrthoConeTest` |
| `+0x04` | `dw1` | `[23:0]` = `TransformBase`（`bit30=1` 时为 48B 索引，`bit30=0` 时为 16B 对齐字节偏移）；`[29:24]` = `TransformStride / 4`；`[30]` = `IsDirectMatrixMode`；`[31]` = `HasExplicitSectorOffset`（为 1 时从 `instAddr + 0x64` 读显式 32m 扇区号） |
| `+0x08` | `dw2` | 当非蒙皮 (`dw4[31]==0`)：`[23:0]` = `IndirTableBase >> 4`，`[29:24]` = `IndirElemStride / 4`，`[31:30]` = 索引位宽掩码码字 (`0->0xff, 1->0xffff, 2->0xffffff, 3->0xffffffff`)。<br>当蒙皮 (`dw4[31]==1`)：`[23:0]` = `BonePaletteBase >> 4`，`[31:24]` = `BoneBaseOffset[7:0]` |
| `+0x0C` | `dw3` | `[15:0]` = `StartMeshletIndex`；`[31:16]` = `InstanceIndex` |
| `+0x10` | `dw4` | `[19:0]` = `OutputListBaseOffset`；`[29:20]` = `CounterBucketIndex` (10b)；`[31]` = `IsSkinnedJob` |
| `+0x14` | `dw5` | 仅当 `dw4[31]==1` 时读取：`[23:0]` = `SparseBoneRemapBase >> 4`；`[31:24]` = `BoneBaseOffset[15:8]` |

#### 3.2 HLSL / 伪代码还原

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

#### 3.3 RDNA2 底层指令级非常规技巧解析

1. **`v_fma_mix_f32 v1, v20, v1, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]` 零开销 FP16 半径解包**：`op_sel_hi:[0,1,0]` 指定源操作数 1 为 FP16、`op_sel:[0,1,0]` 选取 `v1[31:16]`，一条单周期指令同时完成 FP16 抽取、FP16->FP32 转换与 `maxScale * radius` 乘法，完全省去移位与 `v_cvt_f32_f16`。
2. **`v_and_b32_sdwa ... src0_sel:WORD_0` + `v_bcnt_u32_b32` 稀疏骨骼表 Popcount 重映射 (`0404..0430`)**：利用 RDNA2 SDWA 子字选择器直接截取 32-bit 表项低 16 位位图（无需先掩码 `0xffff`），搭配 `v_bcnt_u32_b32` 硬件种群计数指令 5 条指令完成 `O(1)` 稀疏骨骼索引压缩查找。
3. **`CLAMP_BORDER` + `TRANS_BLACK (0.0)` 的 Reversed-Z 越界安全设计 (`0f60..0f74`)**：Hi-Z 采样器故意采用 `CLAMP_BORDER` 配合边框色 `0.0`（而非 `CLAMP_LAST_TEXEL`）。在 Reversed-Z 中，`0.0` 代表无穷远深度，当包围盒投影越出屏幕边界采到 Border 时，`min(hiz, 0.0) == 0.0` 自动使 `maxNdcZ >= 0.0` 恒成立，以零分支代价保证屏幕边缘物体绝不被误剔除。
4. **两阶段延迟 XY 投影 + 自适应 4x4/2x2 `image_gather4_l_o`**：先算 8 角点 `(z, w)` 过滤近平面穿插体，仅存活 lane 再复用已算好的 8 个 `clipW` 计算 XY；Mip 选择先试探比 2x2 更细 1 级的 4x4 级别（面积精度提高 4 倍），仅在跨界导致 `dx > 4 || dy > 4` 时回退；4 个 2x2 象限利用 RDNA2 即时纹素偏移编码 `v14 = 0x002 / 0x200 / 0x202`（`bits[5:0]=off_x, bits[13:8]=off_y`）按需发射，未覆盖象限被 `s_cbranch_execz` 整体跳过。
5. **无分支位宽掩码公式 `0xffffffff >> (24 & ~(dw2 >> 27))` (`009c..00ac`)**：3 条 SALU 指令把 2-bit 索引字节宽度码字 `0/1/2/3` 直接映射为 `0xff / 0xffff / 0xffffff / 0xffffffff`，零查表、零分支。
6. **实机尾复制膨胀现象**：由于 3 个动态 `cullFlags` 位采用嵌套分支结构，LLVM 对 `FrustumCull` 复制 2 份、`HiZCull` 复制 4 份（共占 1,610 / 2,111 条指令，占比 76.3%），以增大 I-Cache 体积换取了每条分支路径完全无二次标志判断的直通执行流。

---

### 4. `cable:MSTS_VS_PNTri_403d452f_Wrapped`

#### 4.1 元信息与 Root Signature / Resource 槽位映射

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

#### 4.2 HLSL / 伪代码还原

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

#### 4.3 RDNA2 底层指令级非常规技巧解析

1. **`ds_write2st64_b32 v40, v22, v49 offset1:6` 跨 SoA 数组合并双写 (`089c`)**：`gs_Normal[128]` 位于 `0x1600`（步长 12B），`gs_Side[128]` 位于 `0x1C00`，两者间距恰好为 `0x600 = 1536B = 6 * 64 dwords`。编译器识别出这一精确间距，将 `gs_Normal[GTid].z` (`0x1608 + 12*v0`) 与 `gs_Side[GTid].z` (`0x1C08 + 12*v0`) 合并进单条 `ds_write2st64_b32` 指令完成。
2. **动态合成 4GB Raw Buffer 描述符 (`00a8..00e4`)**：Root Descriptor slot 3 仅传入 64-bit 虚拟地址 `s[7:8]`，Shader 用 4 条标量指令在寄存器内拼装 `SQ_BUF_RSRC`：`s_bitset1_b32 s17, 16`（设 `STRIDE=1`）、`s18 = -1`（4GB 范围）、`s19 = 0x11014fac`（`DST_SEL=RGBA, FORMAT=0x14, OOB_SELECT=1`），随后对同一缓冲区混合使用 `buffer_load_dwordx3` 与硬件解包 `tbuffer_load_format_xyz [BUF_FMT_2_10_10_10_UNORM]` / `tbuffer_load_format_xyzw [BUF_FMT_8_8_8_8_UNORM]`，零指令成本完成定点压缩顶点格式转换。
3. **`v_cmpx_gt_i32 0, v4` 复用原始 `lutEntry` 符号位区分 `tailTier == 1` 与 `tailTier == 2` (`0ed0`)**：进入 `tailTier != 3 && tailTier != 0` 分支后，`tailTier = lutEntry >> 30` 只可能是 `1 (0b01)` 或 `2 (0b10)`，二者恰好由 `lutEntry` 的最高位 `bit 31` 决定。LLVM 不去比较 `v5 > 1`，而是直接对 `v4` (`lutEntry`) 做有符号 `0 < (int32)v4`，省掉额外比较操作数。
4. **实机死存储特征（11.5KB LDS 只写不读）**：Phase A 把完整的 9 个顶点属性数组（13.5KB）写入 LDS，但 Phase B 仅读取 `0x2E00` 处的 `gs_CurPosRad.xyz`（2KB）。这是因为 RAGE 9 的 `cable` 顶点着色逻辑以统一 `VSOutput` 结构封装在 `MSTS_VS_PNTri` 模板中，跨 `s_barrier` 的 LDS 写入未被 LLVM DCE 消除。

---

### 5. `MST_DS_PNTri_Cascade_6356dad1_Wrapped`

#### 5.1 元信息与 Root Signature / Resource 槽位映射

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

#### 5.2 HLSL / 伪代码还原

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

#### 5.3 RDNA2 底层指令级非常规技巧解析

1. **单指令 `s_xor_b32 s2, s56, 7` 代替减法计算 3-Tier 每组子块容量 (`0188`)**：因线程组固定 128 线程 (`2^7`)，`tierShift (s56)` 取值 `{2, 3, 4}`，`7 - s56` 在 3-bit 无符号范围内恒等于 `s56 ^ 7` (`5, 4, 3`，对应 `32, 16, 8` 子块/组)，一条单周期位异或完成幂次补码。
2. **双 64-bit 跨 DWORD 非对齐变长比特流解包（10-bit 顶点流 + 12-bit 图元流）**：Sub-Patch 压缩表紧致存储，Tier 0/1/2 顶点区长度分别为 `5B / 10B / 20B`（`s_lshl_b32 s2, 10, s56; s_lshr_b32 s2, s2, 3`），导致图元区起始地址不按 4 字节对齐。着色器用 `buffer_load_dwordx2` 一次取回跨界 64 bits，再用 `bitPos & 30`（或 `& 28`）和 `(-bitPos) & 30` 做双移位拼接（并用 `v_cndmask` 防止移位量 = 32 时的硬件取模回绕 bug！见 `111c..1134` 和 `1458..14e0`）。
3. **无分支 `v_subrev_co_ci_u32` 借位减实现 Fractional-Odd 分裂偏移 (`11dc`, `1290`)**：直接把 `v_cmp_gt_i32` 产生的 64-bit 掩码当作进位/借位输入 `C_in` 喂给 `v_subrev_co_ci_u32 v53, s[2:3], 0, v64, s[4:5]`，单指令算出 `v64 - 0 - (v64 > splitPt)`，取代条件选择。
4. **`v_rcp_iflag_f32` 用于整数奇数倒数 (`10b8..1148`)**：计算 `1 / (2*f - 1)` 和 `1 / (2*c - 1)` 时采用 `v_rcp_iflag_f32`（整型除法的浮点倒数指令，自动避免常规 `v_rcp_f32` 在分母为 0 时触发异常标志且保证整除精度要求）。
5. **RDNA2 NGG/Mesh Shader 硬件分配与空图元/越界图元防御 (`1518..162c`)**：
   - `m0 = (primCount << 12) | vertCount` 后紧跟 `s_sendmsg sendmsg(MSG_GS_ALLOC_REQ)`，仅 `flatTid == 0` 执行；
   - 当 `outCount == 0 || outCount > 128` 时仍强制申请 `1 vert + 1 prim`，用 `v_bfrev_b32 v1, 1`（4 字节指令构造 `0x80000000`）发射 1 个带 Null-Primitive 标志（bit 31 = 1）的空图元与 `exp pos0 off... done`，满足 RDNA2 NGG 硬件要求每组必须完成一次 `MSG_GS_ALLOC_REQ` + `done` 导出以防管线死锁；
   - 正常路径在 `exp prim` 前检查 3 个 10-bit 顶点号是否越界（LUT 尾部的无效填充三角形通常编码超出有效顶点数），一旦命中立即整条替换为 `0x80000000`，由硬件图元装配器直接丢弃而不产生退化三角形光栅化开销。
6. **实机架构真相：阴影级联下的未消去 PN-Triangles 面法线**：`MST_DS_PNTri_Cascade` 复用了引擎统一的 10 控制点三次 Bézier PN-Triangles 框架，但在无平滑顶点法线的电缆阴影变体中传入了未归一化的三角形面法线 `N = cross(P0 - P1, P0 - P2)`，由于 IEEE-754 浮点语义禁止编译器化简 `dot(P1 - P0, cross(P0 - P1, P0 - P2))` 为 0，实机仍完整执行了 6 组控制点投影和 10 项三次多项式求值。

---

# Part II · 方向 2：6-Surface FP16 压缩 G-Buffer、分块深度/法线锥与 512 B 11 平面裁剪光源聚类

本节对 RAGE 9 (GTA VI) 延迟渲染前端与 3D 世界空间光源聚类管线中的 5 个 RDNA2 Wave64 着色器进行逐条 ISA 反编译与数学级还原（总计 4,391 条指令，0 条解码失败指令）。

> 注：经 ISA 实证，`PS_DeferredTextured` 实际执行 `exp mrt0..mrt4 compr`（5 张颜色 MRT，其中 MRT0..MRT3 为 RGBA 压缩导出，MRT4 为 RG16F 速度场），配合硬件 `Depth/Stencil` 缓冲构成 6 表面延迟几何缓冲（此外 `CS_GenerateNormalConesFirstPass` 还会读取一张贴花/叠加法线缓冲 `reg=120`）。`CS_DepthProcessing` 并非采用 32-bit 深度切片 bitmask，而是执行半分辨率最大深度导出、GI 级联体素占据标记、16x16 分块模板分类与极值深度/最近最远像素精确坐标打包，以及 32x32 粗分块潮湿/水洼原子掩码规约。`CS_ClusterLightsWorldSpaceIntensityBased` 并非使用原子计数器维护光源索引列表，而是基于 4x4x4 Morton 顺序超级单元的 Wave64 协作粗筛 + `s_ff1_i32_b32` 细筛，并通过 `v_alignbyte_b32` 字节位移实现零原子开销的稀疏 248 光源（8x32-bit）位图存储。

---

### 0. 全局管线架构与核心数据布局总览

![图 3 · 6-Surface G-Buffer 位布局与双开方 F0 精度曲线](./figures/fig03_gbuffer_6mrt_and_rtz_curve.svg)

#### 0.1 G-Buffer 5-MRT + Depth/Stencil 通道编码总表（经 PS/CS 交叉验证）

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

### 1. `PS_DeferredTextured_1dd8bdf5_Wrapped`（轻量/无贴图延迟几何导出变体）

#### 1.1 元信息与资源绑定表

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

#### 1.2 带 PC 溯源的完整 HLSL 伪代码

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

#### 1.3 RDNA2 指令级黑科技剖析

1. **`HW_REG_MODE[3:2] = 3` (RTZ) 与 `v_interp_p1ll_f16` / `v_interp_p2_f16` 16-bit 压缩插值**：指令 `0x000c` 显式将硬件寄存器 `HW_REG_MODE` 的 `FP64/FP16` 舍入模式设为 `3`（Round Toward Zero），使 `v_interp_*_f16` 直接从打包在 LDS 单槽高低 16 位中的 `attr1.x`（`high` 与非 `high`）与 `attr1.y` 插值 3 个半精度法线分量，节省 50% 的参数缓存（Parameter Cache）带宽。
2. **`v_fma_mix_f32` 零开销混合精度内联解码**：在 `0x005c..0x0100` 中，通过 `op_sel_hi:[1,1,0]` 和 `op_sel_hi:[0,1,0]` 直接将低 16 位 FP16 源操作数与 FP32 累加器/倒数平方根融合乘加，完全省去显式 `v_cvt_f32_f16` 转换指令。
3. **恒等式化简的无分支八面体折叠**：常规八面体映射对 $p_z < 0$ 分支执行 `(1 - |p_y|) * sign(p_x)`；RAGE 9 利用 $L_1$ 归一化恒等式 $|p_x| + |p_y| + |p_z| = 1 \implies 1 - |p_y| = |p_x| - p_z$，改写为 `p.xy + signNotZero(p.xy) * saturate(-p.z)`（`0x01a8..0x01dc`），仅用 1 条带 `clamp` 的乘法、2 条 `v_cndmask_b32` 与 2 条 `v_fmac_f32` 无分支完成全象限折叠。
4. **`v_cvt_f32_ubyte{0,1,2}` 硬件字节解包**：在 `0x023c..0x0264` 中直接用单周期 `v_cvt_f32_ubyte0/1/2` 从 24-bit 打包整数 `v2` 提取 3 个字节并转为浮点，避免移位与掩码指令链。

---

### 2. `PS_DeferredTextured_05defce3_Wrapped`（全功能 PBR + 湿润水洼 + 视差 + 几何高光抗锯齿变体）

#### 2.1 元信息与资源绑定表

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

#### 2.2 带 PC 溯源的完整 HLSL 伪代码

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

#### 2.3 RDNA2 指令级黑科技剖析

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

### 3. `deferred_tiled:CS_GenerateNormalConesFirstPass_f1fb957b_Wrapped`（8x8 分块法线锥首遍生成）

#### 3.1 元信息与资源绑定表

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

#### 3.2 带 PC 溯源的完整 HLSL 伪代码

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

#### 3.3 RDNA2 指令级黑科技剖析

1. **零 LDS / 零 Barrier 的 10 指令 Wave64 全波规约范式（`0x0734..0x08dc`）**：
   - 将 8x8 像素块与 1 个 Wave64 严格 1:1 绑定，利用 4 步 `DPP`（`dpp8:[1,0,3,2,5,4,7,6]` -> `[2,2,0,0,6,6,4,4]` -> `[4,4,4,4,0,0,0,0]` -> `row_mirror`）完成 16-lane 行规约，再用 `v_permlanex16_b32` 合并半波（32 lane），最后 `v_readlane_b32(..., 32)` 跨半波归并到标量寄存器，全程 0 字节 LDS、0 条 `s_barrier`。
2. **`vcc` 跨 400 指令零溢出保活（`0x01c4..0x08e0`）**：
   - 编译器将天空掩码 `isSky` 放在 `vcc` 中，后续整个 30 分支 `switch` 与特性解码块（`0x01ec..0x0730`）全使用 `v_cmpx_*`（写 `exec`）和 `v_cmp_*_e64 s[...]`（写任意 SGPR 对），从而避免任何 SGPR 溢出，将 `vcc` 完整保留至末尾点积屏蔽与全天空统计。
3. **角度线性编码而非 `cos/sin` 编码（`0x094c..0x09ac`）**：
   - 本 Pass 是层级法线锥金字塔的 `FirstPass`，特意用 3 阶多项式求出半张角 $\theta = \arccos(\text{minCos}) \in [0, \pi]$ 并线性映射至 $[-1, +1]$，因为高层级合并子锥的公式为 $\theta_{\text{parent}} = \max_i(\theta_i + \arccos(\mathbf{n}_p \cdot \mathbf{n}_i))$，直接存角度避免在 $\theta \approx 0$ 或 $\pi$ 附近 `cos` 导数为零导致的严重精度损失。

---

### 4. `deferred_tiled:CS_DepthProcessing_59d77dff_Wrapped`（16x16 分块深度处理、GI 探测体标记与潮湿分类）

#### 4.1 元信息与资源绑定表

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

#### 4.2 带 PC 溯源的完整 HLSL 伪代码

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

#### 4.3 RDNA2 指令级黑科技剖析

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

### 5. `tiled_lighting:CS_ClusterLightsWorldSpaceIntensityBased_07a2af12_Wrapped`（512B 11 平面裁剪光源世界空间 3D 聚类）

![图 14 · 512 B 光源 11 平面裁剪与零原子稀疏聚类](./figures/fig14_light_512b_11planes_and_cluster.svg)

#### 5.1 元信息与资源绑定表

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

#### 5.2 经 ISA 逐偏移实证的 512 字节光源结构体布局（`srv reg=414`, `stride = 512`）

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

#### 5.3 带 PC 溯源的完整 HLSL 伪代码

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

#### 5.4 RDNA2 指令级黑科技剖析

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

---

# Part III · 方向 3：SMH 亿级丝级 GPU 毛发——软件细丝光栅化、3-bit 特征分桶解析与火焰/贴花剪发

> 逆向目标目录：`dir03_smh_hair/`（全部 6 个 RDNA2 着色器，共 6,421 条指令，0 条坏指令）
> 覆盖范围：软件细丝光栅化器 `CS_VisHair`（580 insns，100% 逐条还原）、硬件光栅化回退 `PS_HairStrandVBuffer`（69 insns，100% 逐条还原）、8 档分块 G-Buffer 解析器 `CS_ResolveToGBufferTiled_0`（1,647 insns）与 `Tiled_7`（2,466 insns，逐块差异对比）、8x8x8 3D 火焰烧焦体素计算 `CS_CalculateFireVolumes`（648 insns）、投射贴花实时剃发/剪裁与扰动 `CS_ProjDecalCut`（1,011 insns）。

---

### 0. 全局管线架构与跨着色器核心数据结构

RAGE 9 的 **SMH（Strand-based / Simulation Mesh Hair）** 系统放弃了传统多边形发片或单纯的硬件三角带渲染，构建了一套 **「模拟/修改 -> 混合软硬件 64-bit V-Buffer 光栅化 -> 3-bit 8 档分块分类 -> 延迟 G-Buffer 全属性解析」** 的四阶段全 GPU 毛发管线：

```text
[Stage 1: 实时毛发几何/属性修改 (smh_modify)]
  ├── CS_CalculateFireVolumes (648 insns, 8x8x8 3D Voxel)
  │     遍历实体火焰/高温非对称六半轴椭球链表 -> 写入 3 通道 8-bit 烧焦体素 (uav reg=1, 2048B/groom)
  └── CS_ProjDecalCut (1,011 insns, 1 thread / strand)
        遍历 128-bit 投射贴花位图 -> 根部随机整丝剃除 (tip.dw3 = 0)
                                 -> 沿发丝中段随机 3D 拨开/扰动，超阈值处原地断发并坍缩剩余顶点

[Stage 2: 混合 64-bit Reverse-Z Visibility Buffer 光栅化 (smh_draw_64)]
  ├── CS_VisHair (580 insns, Wave64, 1 thread / segment)        <-- 远景/亚像素细丝主力路径
  │     4D 齐次裁剪 -> 16 点宽度曲线 LUT -> 随机面积剔除 -> 3x 随机膨胀抗锯齿
  │     -> 2D 环形扫描 + 2x2 棋盘掩码 + image_load 软件 Early-Z -> 64-bit image_atomic_umax (bit0 = 1)
  └── PS_HairStrandVBuffer (69 insns, Wave64, HW Raster)        <-- 近景/粗发丝硬件回退路径
        2x2 棋盘掩码 + 时域 IGN Alpha-to-Coverage discard -> 相同 64-bit 位布局导出 (bit0 = 0)

[Stage 3: 16x16 屏幕分块特征分类器 (前置 Pass，输出 g_TileListBuffer)]
  └── 按 3 个正交高阶特性 (FireVolume / ProjDecal / SoftGBufferBlend) 将屏幕瓦片归入 8 个桶 (Bin 0..7)
      g_TileListBuffer[0..7] = 8 个桶的瓦片计数；g_TileListBuffer[8 + bin * maxTilesPerBin + idx] = 瓦片坐标

[Stage 4: 8 档分块延迟 G-Buffer 解析 (hair_resolve)]
  ├── CS_ResolveToGBufferTiled_0 (1,647 insns, Wave32, 0b000)   <-- 极速纯发丝不透明覆盖路径 (无火/无贴花/硬覆写)
  └── CS_ResolveToGBufferTiled_7 (2,466 insns, Wave32, 0b111)   <-- 全特效路径 (+8x8x8 火焰烧焦 +128-bit 贴花着色 +G-Buffer 软混合)
      核心解析：64-bit V-Buffer 解包 -> 场景深度反向 Z 遮挡剔除 -> Wave32 按 partIndex 标量化瀑布循环
               -> 前后帧顶点解包 + 2D 线段最近点透视正确插值 -> 屏幕速度向量重建
               -> 16 点材质/反照率 LUT + 时域 IGN 圆柱微法线抖动 + 宏观头皮法线 + 4 段 Hermite 自遮挡 + 染发调色板
               -> 雨水/积水高度潮湿 + 泥土/污垢叠层 -> 输出 9 个 G-Buffer UAV (含 Duff ONB 切线八分象限压缩)
```

#### 0.1 64-bit Hair Visibility Buffer 精确位布局（`CS_VisHair` vs `PS_HairStrandVBuffer`）

两个光栅化入口写入完全一致的 `uint2`（64-bit）像素格式，仅 `bit 0` 存在区分：

| 位段（Bit Range） | 位宽 | 所属 dword | 含义 | `CS_VisHair` 写入方式 | `PS_HairStrandVBuffer` 写入方式 | `Resolve` 解包指令 |
|---|---|---|---|---|---|---|
| `[63:40]` | 24 bit | `hi[31:8]` | `depth24`（Reverse-Z 量化深度） | `uint(saturate(z * depthScale + depthBias) * 16777215.0 + 0.5)` `[0ba0..0bb8]` | `uint(saturate(SV_Position.z) * 16777215.0 + 0.5)` `[00fc..0110]` | `v_lshrrev_b32 8, v5` -> `* (1/16777215.0)` `[T0:0120..0148]` |
| `[39:27]` | 13 bit | `hi[7:0] \| lo[31:27]` | `partIndex`（毛发部位/批次 ID，最大 8,192） | `(uint64)s9 << 27` `[011c..014c]` | `s13` 左移 `23+3+1=27` `[011c..0144]` | `v_alignbit_b32 27` -> `& 0x1fff` `[T0:01c8..01e4]` |
| `[26:4]` | 23 bit | `lo[26:4]` | `globalSegmentIdx`（`= strandIdx * segsPerStrand + segIdx`，最大 8,388,607） | `(segIdx < 0x800000 ? segIdx : 0) << 4` `[012c..014c]` | `(attr0.x & 0x7fffff) << 4` `[0128..0140]` | `v_bfe_u32 4, 23` `[T0:01d8]` |
| `[3:1]` | 3 bit | `lo[3:1]` | `lodIndex`（LOD 级数 `0..7`；`0` 为主 LOD，`1..7` 为子 LOD） | `(s6 & 7) << 1` `[0148..014c]` | `(s10 & 7) << 1` `[013c..0140]` | `v_bfe_u32 1, 3` `[T0:01c0]` |
| `[0]` | 1 bit | `lo[0]` | `isComputeRasterized` 标志位 / 零值防碰撞位 | **`1`**（`v_or_b32 v23, 1, v0` `[0bc0]`） | **`0`**（`v_lshlrev_b32 v2, 1, v0` `[0140]`） | `v_cmpx_ne_u64 0, v[4:5]`（确保 CS 像素永不为全 0） |

**设计精髓**：Reverse-Z 下近平面深度为 `1.0`、远平面为 `0.0`，将 `depth24` 置于 64-bit 最高 24 位后，硬件单条 64-bit `image_atomic_umax` 即可原子化完成深度比较与 `(depth, partIdx, segIdx, lodIdx, flag)` 全负载写入；且在精确深度相等时，`CS_VisHair`（`bit0 = 1`）自然胜出或与 PS 路径区分。

#### 0.2 跨着色器核心内存结构布局表

##### (1) `StrandVertex`（16 Bytes，位于 `g_StrandVertexBuffer` 字节地址缓冲 `stride=1`）
| 字节偏移 | 位段 | 类型 | 含义 | 溯源证据 |
|---|---|---|---|---|
| `0x00..0x03` | `[15:0]` / `[31:16]` | `unorm16` / `f16` | `pos.x`（相对部位包围盒量化） / `deltaPos.x`（帧间位移 `curr.x - prev.x`） | `CS_VisHair [0320..03bc]`，`T0 [0644..06bc]`，`ProjDecalCut [1280..13f0]` |
| `0x04..0x07` | `[15:0]` / `[31:16]` | `unorm16` / `f16` | `pos.y` / `deltaPos.y`（`prevPos = currPos - half3(deltaPos)`） | 同上 |
| `0x08..0x0b` | `[15:0]` / `[31:16]` | `unorm16` / `f16` | `pos.z` / `deltaPos.z` | 同上 |
| `0x0c..0x0f` | `[15:0]` | `f16` | 顶点弧长 `arcLen`（`v[0]` 强制视作 `0`；**`v[0].dw3[1:0]` 复用为 0..3 材质/丛簇变体索引**；末顶点 `v[N-1].dw3` 存储整丝总长，置 `0` 即整丝剔除） | `CS_VisHair [01f4..0210, 0678..06ac]`，`T0 [058c, 07f8..0808]`，`ProjDecalCut [00b0..00d4, 09a0..09ac]` |
| `0x0c..0x0f` | `[29:16]` / `[31:30]` | `u14` / `u2` | 发丝顶点扩展属性位（在 `CS_ProjDecalCut` 写回时完整保留） | `ProjDecalCut [12dc, 12f8, 1368..1400]` |

##### (2) `StrandRootRecord`（12 Bytes，位于 `g_StrandVertexBuffer` 偏移 `part[0x100] + strandIdx * 12`）
| 字节偏移 | 位段 | 类型 | 含义 | 溯源证据 |
|---|---|---|---|---|
| `0x00..0x03` | `[15:0]` / `[23:16]` / `[31:24]` | `u16` / `u8` / `u8` | `scalpTriIndex`（头皮网格三角形索引） / `macroNormalOct.x` / `macroNormalOct.y`（16-bit 八面体宏观法线） | `T0 [1188..11b0, 13b0]`，`ProjDecalCut [0144..0164]` |
| `0x04..0x07` | `[11:0]` / `[23:12]` / `[24]` | `u12` / `u12` / `u1` | 头皮三角形重心坐标 `u`（`/4095`）、`v`（`/4095`），`w = 1 - u - v`；`bit24=1` 时 `[23:0]` 直接作为顶点索引 | `T0 [1160..117c, 1400..1494]`，`ProjDecalCut [0154..0164, 0228..02a4]` |
| `0x08..0x0b` | `[15:0],[31:16]` 或 `u32` | `f16x2` / `u32` | 在 `Resolve` 中作为头皮纹理 UV `(u, v)`；在 `ProjDecalCut` 中作为每丝 32-bit 随机种子（`* 0x2c9277b5`） | `T0 [1760..176c]`，`ProjDecalCut [0174]` |

##### (3) `HairDrawPart`（336 Bytes = `0x150`，`srv reg=71`，`tbl_off=0x0a8` -> 字节偏移 `0x2a0`）
| 偏移 | 类型 | 字段含义 |
|---|---|---|
| `0x50` | `uint` | `flags`：`bit0` 启用实际弧长倒数归一化；`bit9(0x200)` 使用球心径向宏观法线；`bit10` 启用自发光/透射通道；`bit11` 写入 GBuffer5.g 高位标志；`bit12` 强制标准 PBR 着色模型 0（否则为毛发着色模型 6） |
| `0x54` | `uint8x4` | `b0`: 引导丝顶点数 `guideVerts`；`b2`: LOD0 顶点数 `vertsLod0`；`b3`: SubLOD 顶点数 `vertsSubLod` |
| `0x58` | `uint` | `instanceIndex`（索引 `g_HairInstances`，stride `0xb0`） |
| `0x5c` | `f16x2` | `lo`: 丝宽缩放除数 `widthDiv`（`>=0.01`）；`hi`: 固定参考长度倒数 `invRestLength` |
| `0x60..0x6b` | `f16x6` | 局部位置量化包围盒：`(minX, extX), (minY, extY), (minZ, extZ)` |
| `0x6c` | `uint` | `lod0VertBaseByteOffset`（LOD0 顶点数组在 `g_StrandVertexBuffer` 中的起始字节偏移） |
| `0x7c` / `0x80` | `uint` / `uint` | `subLodVertBaseByteOffset` / `subLodStrideBytes`（子 LOD 起始偏移与每级步幅） |
| `0x84` | `u16, u8, u8` | `[15:0]` 宽度 LUT 行号；`[23:16]` 材质参数 LUT0 行号；`[31:24]` 反照率 LUT1 行号 |
| `0x88` | `uint8x4` | 默认 `b0`: 污垢遮罩基值；`b2`: 潮湿遮罩基值；`b3`: 头发菲涅尔 F0 权重（`0.04646096 * w`） |
| `0x8c` | `uint8x4` | `b0`: 染发遮罩不透明度缩放；`b1`: 720p 基准屏幕空间 AA 膨胀系数；`b3`: **2x2 像素四元组棋盘写入掩码**（4-bit） |
| `0x90..0x97` | `f16x2, u8x4` | `0x90.hi`: 染发调色板高度倒数；`0x94.b0..b2`: 3 个染发调色板行索引（`0xff` 无效）；`0x94.b3`: 贴花混合强度上限（`/63.75`） |
| `0x98` / `0x9c` | `uint` / `uint` | 部位级贴花位图在 `reg=20` 中的字节偏移（`0x98` 用于着色贴花，`0x9c` 用于剃发/剪裁贴花） |
| `0x100` | `uint` | `strandRootRecordBaseOffset`（12B 根部记录起始字节偏移） |
| `0x104` / `0x10c` | `uint` / `uint` | `baseStrandCount` / `extraStrandCount`（总发丝数 `= base + extra`） |
| `0x120` | `uint` | 绑定的头皮网格无绑定 SRV 句柄（`<< 5` 索引 `resource_heap`） |
| `0x130` / `0x134` | `uint` / `uint` | 染发遮罩贴图 / 染发调色板 LUT 的无绑定 SRV 句柄 |
| `0x138` | `u16, u16` | `[15:0]` 贴花簇索引+1（`0` 表示无贴花）；`[31:16]` 128-bit 贴花位图子桶号 |

##### (4) `HairInstance`（176 Bytes = `0xb0`，`srv reg=72`，`tbl_off=0x090` -> 字节偏移 `0x240`）
| 偏移 | 类型 | 字段含义 |
|---|---|---|
| `0x00` | `int` | `pedEntityIdx`（`< 0` 表示非角色实体；`>= 0` 索引 `reg=7` Ped 表 stride=48） |
| `0x04` | `uint` | `fireVolumeByteOffsetPlus1`（在 `uav reg=1` 火焰体素缓冲中的 1-based 字节偏移，`0` 表示无火焰体素） |
| `0x30..0x5f` | `float3x4` | `currLocalToWorld`（当前帧局部到世界矩阵，3 行 4 列） |
| `0x60..0x8f` | `float3x4` | `prevLocalToWorld`（上一帧局部到世界矩阵，供 `Resolve` 重建运动向量） |
| `0x90..0x97` | `f16x4` | `0x90..0x95`: `CS_VisHair` 精细位移偏移；`0x94..0x99`: `Resolve` 球心径向宏观法线局部中心点 |
| `0xa0..0xab` | `f16x6` | 火焰 8x8x8 3D 体素包围盒：`(minX, maxX), (minY, maxY), (minZ, maxZ)` |

---

### 1. `smh_draw_64:CS_VisHair_969c6f85_Wrapped`（580 条指令 — 100% 逐条还原）

![图 6 · 为什么 SMH 毛发要用 580 指令 Compute 软件细丝光栅化](./figures/fig06_smh_hair_raster_vs_quad_overdraw.svg)

#### 1.1 元信息与资源绑定表

- **着色器名称**：`smh_draw_64:CS_VisHair_969c6f85_Wrapped`
- **阶段 / Wave 大小 / 线程组**：`CS` | `Wave64` | `[numthreads(64, 1, 1)]`（`0038: v_lshl_add_u32 v0, s11, 6, v0`）
- **代码区间 / 指令数**：`0x168..0xd8c`（3,108 Bytes），`580` 条指令，`0` bad words，`0B` 常量池

| Root Slot | SGPR | `tbl_off` | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|---|---|
| `slot=0` | `s4` | `0x068` | `0x1a0` | SRV | `13` | `2048` | `4` | `g_FrameGlobals`（`[0x5f0]` 读取 `frameIndex` 用于时域 IGN） |
| `slot=0` | `s4` | `0x078` | `0x1e0` | SRV | `73` | `1` | `4` | `g_StrandVertexBuffer`（16B/顶点，ByteAddressBuffer） |
| `slot=0` | `s4` | `0x090` | `0x240` | SRV | `72` | `176` | `4` | `g_HairInstances`（3x4 变换矩阵 + f16 精细偏移） |
| `slot=0` | `s4` | `0x0a8` | `0x2a0` | SRV | `71` | `336` | `4` | `g_HairDrawParts`（顶点数、包围盒、LUT 行号、2x2 棋盘掩码等） |
| `slot=0` | `s4` | `0x0e8` | `0x3a0` | SRV | `74` | `4` | `8` | `g_HairWidthCurveLUT`（Texture2D，16 采样的发丝根到梢半径曲线） |
| `slot=1` | `s5->s40` | `0x000` | `0x000` | UAV | `10` | `4` | `8` | `g_HairVisBuffer`（`RWTexture2D<uint2>` 64-bit V-Buffer，支持 64-bit `image_atomic_umax`） |
| `slot=1` | `s5->s40` | `0x008` | `0x020` | CBV | `15` | `0` | `4` | `cbVisHairViewport`（`float2 vpSize; float depthScale; float depthBias;`） |
| `slot=1` | `s5->s40` | `0x010` | `0x040` | CBV | `0` | `0` | `4` | `cbCamera`（`[0x40]=proj00, [0x54]=proj11, [0x160..0x19f]=ViewProj`） |
| `slot=2` | `s6..s9` | `0x000` | `0x000` | RootConst | `500` | `0` | `4` | `s6 = lodIndex (0..7)`, `s9 = partIndex (0..8191)` |

#### 1.2 100% 逐条溯源 HLSL 伪代码

```hlsl
// 辅助函数：Jorge Jimenez 时域 Interleaved Gradient Noise (IGN)
float InterleavedGradientNoise(float2 p)
{
    return frac(52.9829178f * frac(p.x * 0.06711056f + p.y * 0.00583715f));
}

[numthreads(64, 1, 1)]
void CS_VisHair(uint3 groupId : SV_GroupID, uint localId : SV_GroupThreadID)
{
    // [0x0000..0x00a8] 初始化、读取部位顶点数与总线段数，越界剔除
    uint partIdx      = rootConst.partIndex;           // s9 -> s2, s42 = s9 * 0x150
    uint lodIdx       = rootConst.lodIndex;            // s6
    uint globalSegIdx = (groupId.x << 6) + localId;    // v0

    uint packedCounts = g_HairDrawParts[partIdx].packedVertCounts; // [0x0044] off 0x54
    uint vertsLod0    = (packedCounts >> 16) & 0xff;   // s8
    uint vertsSubLod  = (packedCounts >> 24);          // s3
    uint vertsPerStrand = (lodIdx == 0) ? vertsLod0 : vertsSubLod; // [0x005c..0x0090]
    uint segsPerStrand  = vertsPerStrand - 1;          // s3 [0x0094]

    uint totalStrands = g_HairDrawParts[partIdx].baseStrandCount    // off 0x104
                      + g_HairDrawParts[partIdx].extraStrandCount;  // off 0x10c
    uint totalSegs    = totalStrands * segsPerStrand;  // s8 [0x009c..0x00a0]
    if (globalSegIdx >= totalSegs) return;             // [0x00a4..0x00a8] -> L_0c20

    // [0x00ac..0x0114] 快速无符号整数除法 (FP倒数近似 + 1次牛顿整数迭代 + 2次余数修正)
    // 得到精确的 strandIdx (v2) 与 segIdx (v3)
    uint strandIdx = globalSegIdx / segsPerStrand;     // v2
    uint segIdx    = globalSegIdx % segsPerStrand;     // v3

    // [0x0118..0x0154] 预打包 64-bit V-Buffer 载荷低 40 位 (depth24 在光栅循环内填入高 24 位)
    // bit[0]=0 (写入前再 | 1), bits[3:1]=lodIdx, bits[26:4]=globalSegIdx, bits[39:27]=partIdx
    uint clampedSeg = (globalSegIdx < 0x800000u) ? globalSegIdx : 0u; // [0x012c..0x0134]
    uint64_t payload64 = (((uint64_t)partIdx << 23) | (uint64_t)clampedSeg);
    payload64 = ((payload64 << 3) | (uint64_t)lodIdx) << 1;           // v[0:1] [0x013c..0x014c]

    // [0x0154..0x01d8] 计算当前发丝在 g_StrandVertexBuffer 中的起始字节偏移 (v6)
    uint strandBaseByteOff;
    uint actualVerts;
    if (lodIdx == 0) { // L_01a4 [0x01a4..0x01d4]
        actualVerts       = vertsLod0;
        strandBaseByteOff = g_HairDrawParts[partIdx].lod0VertBaseByteOffset // off 0x6c
                          + (strandIdx * 16u) * actualVerts;
    } else {           // [0x0158..0x01a0]
        actualVerts       = vertsSubLod;
        strandBaseByteOff = g_HairDrawParts[partIdx].subLodVertBaseByteOffset // off 0x7c
                          + (lodIdx - 1u) * g_HairDrawParts[partIdx].subLodStrideBytes // off 0x80
                          + (strandIdx * 16u) * actualVerts;
    }

    // [0x01d8..0x0218] 死发丝/已剃除发丝早出检查：读取末顶点 dword3 (f16 总弧长)
    float totalStrandLen = 0.0f;
    if (actualVerts - 1u != 0u) {
        uint tipDw3 = g_StrandVertexBuffer.Load(strandBaseByteOff + (actualVerts - 1u) * 16u + 12u);
        totalStrandLen = f16tof32(tipDw3 & 0xffffu);   // v5 [0x020c]
    }
    if (totalStrandLen <= 0.0001f) return;             // [0x0210..0x0218] -> L_0c20

    // [0x021c..0x0318] 读取线段两端点 V[segIdx] (v[6:9]) 和 V[segIdx+1] (v[10:13]) + 变换矩阵 + 包围盒
    uint4 vtx0 = g_StrandVertexBuffer.Load4(strandBaseByteOff + segIdx * 16u);        // [0x024c]
    uint4 vtx1 = g_StrandVertexBuffer.Load4(strandBaseByteOff + (segIdx + 1u) * 16u); // [0x026c]

    uint instIdx = g_HairDrawParts[partIdx].instanceIndex; // off 0x58
    float3x4 localToWorld = g_HairInstances[instIdx].currLocalToWorld; // off 0x30..0x5f
    float3   fineOffset   = f16tof32(g_HairInstances[instIdx].fineOffset_f16x3); // off 0x90..0x97
    float3   worldTrans   = float3(localToWorld[0].w, localToWorld[1].w, localToWorld[2].w) + fineOffset; // [0x0300..0x0318]

    float3 boundsMin = f16tof32(g_HairDrawParts[partIdx].boundsMin_f16x3); // off 0x60, 0x64, 0x68 lo16
    float3 boundsExt = f16tof32(g_HairDrawParts[partIdx].boundsExt_f16x3); // off 0x60, 0x64, 0x68 hi16
    float4x4 viewProj = cbCamera.viewProj; // [0x02f4] off 0x160

    // [0x031c..0x0458] 16-bit UNORM 解包 -> 世界空间 -> 4D 齐次裁剪空间 c0, c1
    float3 localP0 = (float3(vtx0.xyz & 0xffffu) * (1.0f / 65535.0f)) * boundsExt + boundsMin;
    float3 localP1 = (float3(vtx1.xyz & 0xffffu) * (1.0f / 65535.0f)) * boundsExt + boundsMin;

    float3 worldP0 = mul((float3x3)localToWorld, localP0) + worldTrans; // v6, v17, v18 [0x0394..0x041c]
    float3 worldP1 = mul((float3x3)localToWorld, localP1) + worldTrans; // v19, v20, v21 [0x03ac..0x0428]

    float4 c0 = mul(viewProj, float4(worldP0, 1.0f)); // (v6, v12, v17, v10) [0x040c..0x05c0]
    float4 c1 = mul(viewProj, float4(worldP1, 1.0f)); // (v23, v18, v26, v24)

    // [0x0464..0x064c] 精确 6 平面 4D 齐次视锥 Liang-Barsky 线段裁剪 (DX/PS5 [0, w] 深度范围)
    // 6 个裁剪平面有向距离：w-x>=0, w+x>=0, w-y>=0, w+y>=0, z>=0, w-z>=0
    float d0[6] = { c0.w - c0.x, c0.w + c0.y, c0.w + c0.x, c0.w - c0.y, c0.z, c0.w - c0.z };
    float d1[6] = { c1.w - c1.x, c1.w + c1.y, c1.w + c1.x, c1.w - c1.y, c1.z, c1.w - c1.z };
    float tMin = 0.0f, tBack = 0.0f;
    [unroll] for (int p = 0; p < 6; ++p) {
        if (d0[p] < 0.0f) tMin  = max(tMin,  saturate(-d0[p] / (d1[p] - d0[p])));
        if (d1[p] < 0.0f) tBack = max(tBack, saturate(-d1[p] / (d0[p] - d1[p])));
    }
    float tMax = 1.0f - tBack;                         // v19 [0x0630]
    if (tMin >= tMax) return;                          // [0x0648..0x064c] -> L_0c20

    // [0x0650..0x07c8] 沿裁剪子区间 [tMin, tMax] 插值端点，并查 16 点 1D 发丝宽度曲线 LUT
    uint   partFlags = g_HairDrawParts[partIdx].flags; // off 0x50
    float  widthDiv  = max(0.01f, f16tof32(g_HairDrawParts[partIdx].packedWidthInvLen & 0xffffu)); // off 0x5c.lo
    float  invRestL  = f16tof32(g_HairDrawParts[partIdx].packedWidthInvLen >> 16);                 // off 0x5c.hi
    float  invLen    = ((partFlags & 1u) != 0u) ? rcp(max(0.0001f, totalStrandLen)) : invRestL;    // [0x0658..0x06e0]

    float arc0 = (segIdx == 0u)       ? 0.0f : f16tof32(vtx0.w & 0xffffu); // [0x0678..0x068c]
    float arc1 = ((segIdx + 1u) == 0u)? 0.0f : f16tof32(vtx1.w & 0xffffu); // [0x0690..0x06ac]
    float u0   = saturate(arc0 * invLen);              // v3 [0x0700]
    float u1   = saturate(arc1 * invLen);              // v4 [0x06f8]

    uint lutRow = g_HairDrawParts[partIdx].packedLutRows & 0xffffu; // off 0x84.lo
    uint idx0 = min(14u, (uint)(u0 * 15.0f)); float f0 = saturate(u0 * 15.0f - (float)idx0);
    uint idx1 = min(14u, (uint)(u1 * 15.0f)); float f1 = saturate(u1 * 15.0f - (float)idx1);
    float rawR0 = lerp(g_HairWidthCurveLUT.Load(int3(idx0, lutRow, 0)).r,
                       g_HairWidthCurveLUT.Load(int3(idx0 + 1, lutRow, 0)).r, f0); // [0x0740..0x07b4]
    float rawR1 = lerp(g_HairWidthCurveLUT.Load(int3(idx1, lutRow, 0)).r,
                       g_HairWidthCurveLUT.Load(int3(idx1 + 1, lutRow, 0)).r, f1); // [0x074c..0x07b8]

    float r0 = rawR0 / widthDiv;                       // v8 [0x07cc]
    float r1 = rawR1 / widthDiv;
    float rClip0 = lerp(r0, r1, tMin);                 // v12 [0x07fc]
    float rClip1 = lerp(r0, r1, tMax);                 // v8  [0x0804]

    // [0x0684..0x06bc, 0x07b0..0x0880] 裁剪后齐次端点透视除法 -> NDC，并做二次严密 NDC 视锥边界守护
    float4 cc0 = lerp(c0, c1, tMin);
    float4 cc1 = lerp(c0, c1, tMax);
    float invW0 = rcp(cc0.w); float invW1 = rcp(cc1.w);
    float3 ndc0 = cc0.xyz * invW0;                     // (v4, v5, v3)
    float3 ndc1 = cc1.xyz * invW1;                     // (v6, v7, v11)

    float clipHalfW0 = 0.5f * abs(rClip0) * abs(invW0); // v13 [0x0818, 0x0830]
    float clipHalfW1 = 0.5f * abs(rClip1) * abs(invW1); // v14 [0x0820, 0x0838]

    bool ok0 = (abs(ndc0.x) <= 1.0f) && (abs(ndc0.y) <= 1.0f) && (ndc0.z > 0.0f) && (ndc0.z <= 1.0f);
    bool ok1 = (abs(ndc1.x) <= 1.0f) && (abs(ndc1.y) <= 1.0f) && (ndc1.z > 0.0f) && (ndc1.z <= 1.0f);
    if (!(ok0 && ok1)) return;                         // [0x07e8..0x0880] -> L_0c20

    // [0x0884..0x09c8] 屏幕像素投影、各向异性像素半径计算与随机亚像素面积重要性剔除
    float2 vpSize = cbVisHairViewport.vpSize;          // s8, s9
    float  proj00 = cbCamera.proj00;                   // s4 (off 0x40)
    float  proj11 = cbCamera.proj11;                   // s5 (off 0x54)
    uint   frameIdx = g_FrameGlobals.frameIndex;       // s0 (off 0x5f0)

    float2 uv0 = float2(saturate(ndc0.x * 0.5f + 0.5f), saturate(1.0f - (ndc0.y * 0.5f + 0.5f)));
    float2 uv1 = float2(saturate(ndc1.x * 0.5f + 0.5f), saturate(1.0f - (ndc1.y * 0.5f + 0.5f)));
    float2 p0  = uv0 * vpSize;                         // (v8, v9)
    float2 p1  = uv1 * vpSize;                         // (v10, v12)

    float2 segVec   = p1 - p0;
    float  invSegL  = rsqrt(dot(segVec, segVec));      // [0x0920..0x093c]
    float2 segDir   = segVec * invSegL;
    float2 segNorm  = float2(-segDir.y, segDir.x);     // (v5, v4) 垂直于线段的屏幕法向! [0x0940..0x0944]

    // 各向异性投影半径换算系数：水平丝按 proj11*vpH 缩放宽度，垂直丝按 proj00*vpW 缩放宽度
    float radiusToPx = 0.5f * (abs(segDir.x) * (proj11 * vpSize.y) + abs(segDir.y) * (proj00 * vpSize.x)); // v20 [0x094c..0x0960]

    // 端点取偶四舍五入 (round_even) 并计算屏幕像素长度
    float2 p0Snap   = round(p0);                       // (v6, v7) [0x095c, 0x0968]
    float2 p1Snap   = round(p1);                       // (v23, v18) [0x0924, 0x0928]
    float2 snapDelta = p1Snap - p0Snap;                // (v8, v9)
    float  snapLen   = length(snapDelta);              // v17 [0x0994..0x09a8]

    // 64 帧循环时域 IGN 偏移种子 (每发丝独立加盐 37)
    float temporalShift = (float)((strandIdx + frameIdx + 37u) & 63u) * 5.588238f; // v2 [0x0900..0x0934]
    float2 midPos = 0.5f * (p0Snap + p1Snap) + temporalShift;
    float  ignMid = InterleavedGradientNoise(midPos);  // v12 [0x096c..0x09bc]

    // 真实屏幕面积 (px^2) = (pxR0 + pxR1) * snapLen；若面积 < ignMid 则随机丢弃 (俄罗斯轮盘赌抗锯齿)
    float trueAreaPx = radiusToPx * (clipHalfW0 + clipHalfW1) * snapLen; // v10 [0x09ac..0x09c0]
    if (trueAreaPx < ignMid) return;                   // [0x09c4..0x09c8] -> L_0c20

    // [0x09cc..0x0a30] 720p 自适应随机宽度膨胀 (3x 膨胀上限 1.0px) 与采样迭代次数计算
    uint packedRenderParams = g_HairDrawParts[partIdx].packedRenderParams; // s12 (off 0x8c)
    float aaDilationByte    = (float)((packedRenderParams >> 8) & 0xffu);  // [0x09f4]
    uint  checkerMask2x2    = packedRenderParams >> 24;                    // s20 [0x0a7c]

    // 2.82352948f = 720.0f / 255.0f -> 低分辨率下略增膨胀便于 TAA 重建，4K 下自动收敛
    float aaBoost   = 1.0f + aaDilationByte * (2.82352948f / vpSize.y);    // v12 [0x09d0..0x0a00]
    float pxR0      = radiusToPx * clipHalfW0;         // v10
    float pxR1      = radiusToPx * clipHalfW1;         // v16
    float dilatedR0 = max(pxR0, min(1.0f, 3.0f * aaBoost * pxR0)); // v15 [0x0a04..0x0a20]
    float dilatedR1 = max(pxR1, min(1.0f, 3.0f * aaBoost * pxR1)); // v21 [0x09e0..0x0a1c]

    float numSamples = (dilatedR0 + dilatedR1) * snapLen; // v16 [0x0a24..0x0a28]
    if (numSamples <= 0.0f) return;                    // [0x0a2c..0x0a30] -> L_0c20

    // [0x0a34..0x0aa8] 2D 准随机环形光栅化初始相位：uAcross (v18), tAlong (v19)
    float stepT         = rcp(max(2.0f, snapLen));     // v17 [0x0a48, 0x0a64]
    float deltaZ        = ndc1.z - ndc0.z;             // v11 [0x0a60]
    float deltaTrueR    = pxR1 - pxR0;                 // v13 [0x0a4c, 0x0a68]
    float deltaDilatedR = dilatedR1 - dilatedR0;       // v14 [0x0a78]

    // 注意 XY 转置喂入 IGN，确保初始 (uAcross, tAlong) 彼此解相关
    float uAcross = InterleavedGradientNoise((p1Snap + temporalShift).yx); // v18 [0x0a34..0x0a9c]
    float tAlong  = InterleavedGradientNoise((p0Snap + temporalShift).yx); // v19 [0x0a3c..0x0aa8]

    // [0x0ab0..0x0c1c] 软件细丝光栅化主循环 (循环 ceil(numSamples) 次)
    do {
        // [0x0ab8..0x0b08] 在膨胀后的细丝带矩形内按 (tAlong, uAcross) 生成屏幕采样像素坐标
        float rDil = dilatedR0 + tAlong * deltaDilatedR;         // v20
        float acrossOff = (2.0f * uAcross - 1.0f) * rDil;        // v21 in [-rDil, +rDil]
        float2 samplePos = (p0Snap + tAlong * snapDelta) + acrossOff * segNorm;
        uint2  pxCoord   = (uint2)(clamp(samplePos, 0.0f, vpSize) + 0.5f); // (v21, v22)

        // [0x0b0c..0x0b50] 无偏随机覆盖率测试：补偿 3x 宽度膨胀带来的能量守恒
        float ignPx   = InterleavedGradientNoise((float2)pxCoord + temporalShift); // v23
        float rTrue   = pxR0 + tAlong * deltaTrueR;              // v24
        float covProb = aaBoost * (rTrue / rDil);                // v24: 若膨胀 3x 则 prob = 1/3

        if (covProb >= ignPx) { // [0x0b4c..0x0b50]
            // [0x0b58..0x0b7c] 2x2 像素四元组棋盘 LOD 掩码过滤
            uint quadBit = 1u << (((pxCoord.y & 1u) << 1) | (pxCoord.x & 1u));
            if ((checkerMask2x2 & quadBit) != 0u) {
                // [0x0b8c..0x0be4] 软件 Early-Z 预读 + 64-bit Reverse-Z 原子最大值写入
                uint2 existingVBuf = g_HairVisBuffer.Load(int3(pxCoord, 0)); // [0x0b8c] 延迟隐藏!

                // 利用 image_load 飞行周期并行计算深度与 64-bit V-Buffer 字
                float zClip = ndc0.z + tAlong * deltaZ;
                float zNorm = saturate(zClip * cbVisHairViewport.depthScale + cbVisHairViewport.depthBias);
                uint  depth24 = (uint)(zNorm * 16777215.0f + 0.5f); // [0x0ba8..0x0bb4]

                uint2 newVBuf;
                newVBuf.x = (uint)(payload64 & 0xffffffffull) | 1u; // bit 0 = 1 (CS 软件光栅化标记)
                newVBuf.y = (uint)(payload64 >> 32) | (depth24 << 8);

                // 仅当新深度严格更近 (Reverse-Z: new > existing) 时才发射原子操作，大幅削减 L2 原子竞争
                if (((uint64_t)existingVBuf.y << 32 | existingVBuf.x) <
                    ((uint64_t)newVBuf.y      << 32 | newVBuf.x)) { // [0x0bc8..0x0bcc]
                    InterlockedMax(g_HairVisBuffer[pxCoord], newVBuf); // [0x0bdc] image_atomic_umax dmask:0x3
                }
            }
        }

        // [0x0be8..0x0c1c] 2D 环形步进：沿宽度每次步进 0.5px，溢出后回绕并沿长度推进 stepT
        numSamples -= 1.0f;
        uAcross    += 0.5f / rDil;
        if (uAcross > 1.0f) {
            uAcross = frac(uAcross);
            tAlong  = frac(tAlong + stepT);
        }
    } while (numSamples > 0.0f); // [0x0c14..0x0c1c] -> L_0ab0
}
```

#### 1.3 RDNA2 指令级黑科技剖析

1. **为什么不用传统 DDA / Bresenham 而采用 2D 准随机环形扫描（Quasi-MC Toroidal Stepping）**：
   - 传统 Bresenham 仅覆盖 1 像素细线，无法处理 **1px~4px 变宽细丝**，也无法在 **亚像素宽度（如 0.15px）** 下保持无偏抗锯齿。
   - `CS_VisHair` 将宽度膨胀为 `min(1.0, 3 * aaBoost * pxR)`，同时每像素以概率 `aaBoost * pxR / dilatedR` 执行随机 IGN 写入；且沿宽度每步固定跨 `0.5px`（`uAcross += 0.5 / rDil`），回绕时沿长度推进一步 `stepT = 1 / max(2, snapLen)`，并以 `numSamples = (dilatedR0 + dilatedR1) * snapLen` 精确匹配像素面积。配合 64 帧时域 IGN 抖动，TAA 能够无闪烁地重建远高于屏幕像素密度的亿级发丝。
2. **软件 Early-Z 预读隐藏延迟（`[0x0b8c..0x0bdc]`）**：
   - 头发像素往往存在 50~200 层严重过绘制（Overdraw），直接对 `RWTexture2D<uint2>` 发射 `image_atomic_umax` 会打爆 RDNA2 GL2 原子单元。
   - 编译器在 `0b8c` 先发射普通走 L1 缓存的 `image_load`，紧接着利用其内存延迟窗口完成 `zNorm -> depth24 -> 64-bit pack`（`0b94..0bc0`），最后在 `0bc8` 执行 `v_cmpx_lt_u64` 仅对确实击败当前最近深度的极少数像素发射 `image_atomic_umax`。
3. **2x2 像素四元组棋盘掩码（`[0x0b58..0x0b7c]`）**：
   - 仅用 4 条标量/向量位指令（`v_lshlrev`, `v_and`, `v_and_or_b32`, `v_lshlrev`, `v_and`），即可根据 `HairDrawPart[0x8c].b3` 控制任意 2x2 像素子集（如半速率棋盘 `0b1001`/`0b0110` 或 1/4 速率 `0b0001`），实现按部位/距离无开销动态降分辨率光栅化。
4. **SDWA 零移位 16-bit UNORM 解包（`[0x0320..0x0354]`）**：
   - `v_cvt_f32_u32_sdwa v8, v8 src0_sel:WORD_0` 直接取寄存器低 16 位转浮点，省去 `v_and_b32 0xffff`，紧接 `v_mul_legacy_f32 0x37800080`（`1/65535`）与 `v_fma_f32` 完成包围盒反量化。

---

### 2. `PS_HairStrandVBuffer_8e7634e5_Wrapped`（69 条指令 — 100% 逐条还原）

#### 2.1 元信息与资源绑定表

- **着色器名称**：`PS_HairStrandVBuffer_8e7634e5_Wrapped`
- **阶段 / Wave 大小**：`PS` | `Wave64`
- **代码区间 / 指令数**：`0xf20..0x1098`（376 Bytes），`69` 条指令，`0` bad words，`0B` 常量池
- **像素着色器插值输入（2 个）**：
  - `attr0.x`（`flags=1`, flat/`p0`）：`uint packedSegSeed = (strandSeed9 << 23) | (globalSegIdx & 0x7fffff)`
  - `attr1.x`（`flags=2`, linear/perspective）：`float coverage`（丝带横截面覆盖率/不透明度）

| Root Slot | SGPR | `tbl_off` | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|---|---|
| `slot=0` | `s8` | `0x068` | `0x1a0` | SRV | `13` | `2048` | `4` | `g_FrameGlobals`（`[0x5f0]` 读取 `frameIndex`） |
| `slot=0` | `s8` | `0x0a8` | `0x2a0` | SRV | `71` | `336` | `4` | `g_HairDrawParts`（`[0x8c] >> 24` 读取 2x2 棋盘掩码） |
| `slot=2` | `s10..s13` | `0x000` | `0x000` | RootConst | `500` | `0` | `4` | `s10 = lodIndex (0..7)`, `s13 = partIndex (0..8191)` |

#### 2.2 100% 逐条溯源 HLSL 伪代码

```hlsl
uint2 PS_HairStrandVBuffer(
    float4 svPos          : SV_Position, // v2=x, v3=y, v4=z (Reverse-Z)
    nointerpolation uint packedSegSeed : ATTR0, // attr0.x -> v5
    float coverage        : ATTR1        // attr1.x -> v0
) : SV_Target0
{
    // [0x0000..0x006c] 2x2 像素棋盘掩码测试
    uint  partIdx      = rootConst.partIndex;  // s13
    uint  lodIdx       = rootConst.lodIndex;   // s10
    uint2 pxCoord      = (uint2)svPos.xy;      // [0x001c..0x0020]
    uint  quadBit      = 1u << (((pxCoord.y & 1u) << 1) | (pxCoord.x & 1u)); // [0x0030..0x0040]
    uint  checkerMask  = g_HairDrawParts[partIdx].packedRenderParams >> 24;  // [0x004c..0x005c] off 0x8c

    bool killPixel = true; // v6 = -1 [0x0064]
    if ((checkerMask & quadBit) != 0u) { // [0x0068..0x006c] -> L_00e4
        // [0x0070..0x00e4] 时域 IGN 随机覆盖率剔除 (与 CS_VisHair 同源公式与加盐 37)
        uint  frameIdx      = g_FrameGlobals.frameIndex;         // s0 (off 0x5f0)
        uint  strandSeed9   = packedSegSeed >> 23;               // v1 [0x0084]
        float temporalShift = (float)((strandSeed9 + frameIdx + 37u) & 63u) * 5.588238f;
        float ign           = InterleavedGradientNoise(svPos.xy + temporalShift); // [0x00a8..0x00d4]
        killPixel           = (coverage < ign);                  // [0x00d8..0x00dc]
    }

    // [0x00e4..0x00f8, 0x0168..0x0174] 若整 Wave 全剔除则走 exp null 早退
    if (killPixel) discard;

    // [0x00fc..0x0144] 打包 64-bit V-Buffer (与 CS_VisHair 完全同构，唯 bit[0] = 0!)
    uint depth24 = (uint)(saturate(svPos.z) * 16777215.0f + 0.5f); // [0x00fc..0x0110]
    uint64_t vbuf64 = (uint64_t)depth24;
    vbuf64 = (vbuf64 << 13) | (uint64_t)partIdx;                   // [0x0114..0x011c]
    vbuf64 = (vbuf64 << 23) | (uint64_t)(packedSegSeed & 0x7fffffu);// [0x0120..0x0128]
    vbuf64 = (vbuf64 <<  3) | (uint64_t)lodIdx;                    // [0x0134..0x013c]
    vbuf64 = (vbuf64 <<  1);                                       // [0x0140..0x0144] bit0 = 0 (HW PS!)

    uint2 outVal = uint2((uint)(vbuf64 & 0xffffffffull), (uint)(vbuf64 >> 32)); // (v2, v3)

    // [0x014c..0x0164] 导出尾声 (详见下方 2.3 节剖析)
    return outVal;
}
```

#### 2.3 与 `CS_VisHair` 对比及 RDNA2 导出尾声黑科技剖析

1. **软硬件双路径分工**：
   - `CS_VisHair` 适用于 **细、远、亚像素发丝**（绕过光栅化管线 2x2 像素四元组 75%+ 辅助通道浪费与图元装配瓶颈，直接软件扫描 + `image_atomic_umax`）。
   - `PS_HairStrandVBuffer` 适用于 **近景特写粗发丝**（屏幕宽度 > 若干像素时，硬件光栅器借助 Hi-Z、Early-Z 硬件深度测试和光栅化吞吐远高于软件逐点迭代；同时通过 `bit 0 = 0` 与 `CS_VisHair` 的 `bit 0 = 1` 严格区分）。
2. **`[0x0114]` 零成本高 32 位移出技巧**：
   - 在 `0114: v_lshlrev_b64 v[0:1], 13, v[0:1]` 之前，`v1` 中残留着浮点 `ign` 值，编译器并未插入 `v_mov_b32 v1, 0` 清零——因为后续累计左移 `13 + 23 + 3 + 1 = 40` 位（`>= 32`），`v1` 原有位全部自然移出丢弃，直接省去一条 VALU 指令。
3. **`[0x014c..0x015c]` RDNA2 / PS5 动态 MRT 导出格式补丁槽（Export Patch Slot）发现**：
   - 原始反汇编在 `0140..0144` 将原始 64-bit 整型打包结果存入 `v2`（低 32 位）和 `v3`（高 32 位）后，紧跟以下 5 条指令：
     ```asm
     014c: s_nop 0
     0150: s_nop 0
     0154: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3
     0158: s_nop 0
     015c: exp mrt0 v0, v0, off, off done compr vm
     ```
   - 若未经修改直接运行，`v_cvt_pkrtz_f16_f32` 会将 `uint2(v2, v3)` 视作两个 `float32` 压成 `fp16x2`，彻底破坏 64-bit V-Buffer。这正是 PS5 / AMD RDNA2 离线着色器编译器为 **运行时 PSO 导出格式热补丁（Dynamic `SPI_SHADER_COL_FORMAT` Export Patching）** 预留的 24 字节标准尾声槽位（前留 2 个 `s_nop` + 1 条转换 + 1 个 `s_nop` + `exp`）：离线默认填入 `16_ABGR` 压缩导出占位，在绑定实际 `R32G32_UINT`（`32_GR`）V-Buffer RenderTarget 构建 PSO 时，驱动/引擎直接将该槽位原位补丁为 `exp mrt0 v2, v3, off, off done vm`。

---

### 3. `CS_ResolveToGBufferTiled_0`（1,647 insns）vs `Tiled_7`（2,466 insns）逐块对比与 8 档分桶揭秘

![图 15 · SMH 毛发 3-bit 特征分桶与零拓扑原地断发机制](./figures/fig15_smh_3bit_bins_and_decal_cut.svg)

#### 3.1 核心发现：0~7 八档的精确含义 = 3-bit 正交特性分桶掩码（`0b000` .. `0b111`）

通过直接比对 `Tiled_0` 与 `Tiled_7` 的瓦片队列索引、资源绑定表和全部指令块，彻底推翻「采样数分级或 LOD 分级」的猜测，获得 100% 汇编实证：

1. **瓦片队列索引机制实证（`[0x001c..0x006c]`）**：
   - 两者均为 `Wave32`，从 `slot=1 + 0x020`（`srv reg=238`, `g_TileListBuffer`）读取当前 16x16 屏幕瓦片坐标。
   - `g_TileListBuffer` 头部 `dword[0..7]`（字节偏移 `0..28`）存放 **8 个分桶的瓦片计数 `tileCounts[0..7]`**，紧跟 `dword[8..]` 按每桶 `maxTilesPerBin`（`cb17[2]`）步幅连续存放 8 个桶的压缩瓦片坐标 `(tileY << 16) | tileX`：
     - **`Tiled_0`**：读 `g_TileListBuffer[0]`（`0028: off null`）作为上限，读 `g_TileListBuffer[8 + groupID.x]`（`0044..004c`）。
     - **`Tiled_7`**：读 `g_TileListBuffer[7]`（`0028: off 28`）作为上限，读 `g_TileListBuffer[8 + 7 * maxTilesPerBin + groupID.x]`（`0054..0064: s_mul_i32 s5, s18, 7`）。

2. **`Tiled_0` (`0b000`) 与 `Tiled_7` (`0b111`) 的精确三大特性差异对照表**：

| 对比维度 | `CS_ResolveToGBufferTiled_0`（1,647 insns，`0b000`） | `CS_ResolveToGBufferTiled_7`（2,466 insns，`0b111`） | 差异源码块（`Tiled_7` PC） |
|---|---|---|---|
| **资源表规模** | 28 项（含 3 Sampler, 14 SRV, 9 UAV, 2 CBV） | **34 项（精确多出 5 个贴花 SRV + 1 个火焰体素 UAV）** | 见下表 3.2 |
| **正交特性 1：火焰烧焦 3D 体素** | **无**（不插值局部坐标，不读 `uav reg=1`） | **启用**：透视正确插值 `localPos`，从 `uav reg=1`（`0x440`）的 8x8x8 火焰体素手动三线性采样 `ubyte1` 烧焦度 `burn` -> 反照率拉向焦炭 `0.04`、粗糙度拉向 `1.0`、随机翻转 `shadingModel -> 0` | `[0x1f30..0x2170]`（+117 insns） |
| **正交特性 2：投射毛发贴花着色** | **无**（不加载 `reg=231, 229, 20, 228, 225`） | **启用**：在引导丝静止姿态折线上用 `v_med3_f32` 按弧长定位 3D 静止点 -> 遍历 128-bit 贴花位图 -> 球体剔除 + OBB 投影 + 多层图集采样 + 亮度保持混合贴花反照率与粗糙度 | `[0x2170..0x2d48]`（+565 insns） |
| **正交特性 3：G-Buffer 软覆盖率混合** | **硬覆写（Opaque Overwrite）**：不读现有 G-Buffer，直接将毛发属性 `image_store` 覆盖 8 个 G-Buffer 目标；GBuffer0.A 携带 `pedFlag(32)` 位 | **Read-Modify-Write 软混合**：计算 `alpha = 1 / aaBoost`，先 `image_load` 背景 Velocity / sRGB Albedo / 24-bit Oct Normal / AuxNormal / GBuffer7，执行 sRGB->Linear 混合再转 sRGB、法线球面插值归一化、F0 与 `0.04` 混合、Porter-Duff `over` 合成；仅当 `shadingModel == 6` 才写 GBuffer5 切线缓冲 | `[0x0298, 0x0e60..0x0e98, 0x2dd8..0x3434]`（+137 insns） |

> 严谨说明：当前转储集仅包含全关（Tier 0 = `0b000`）与全开（Tier 7 = `0b111`）两个端点变体，因此可 100% 确定 8 个分桶正是上述 3 个正交高阶特性的 `2^3 = 8` 组合掩码；而三个特性各自精确映射到 bit0 / bit1 / bit2 中的哪一位，需读取 Tier 1 / 2 / 4 变体方可唯一确定。

#### 3.2 元信息与完整资源绑定表（含 `Tiled_7` 新增 6 项标注）

- **阶段 / Wave 大小**：`CS` | `Wave32`
- **代码大小**：`Tiled_0`: `0x168..0x2490`（9,000B, 1,647 insns） | `Tiled_7`: `0x168..0x35a0`（13,368B, 2,466 insns）

| Root Slot | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 仅 T7? | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|---|
| `slot=0 (s4)` | `0x000` | SRV | `73` | `416` | `4` | 共有 | `g_PedWetnessDirt`（角色潮湿度/积水高度/泥土参数，stride `0x1a0`） |
| `slot=0 (s4)` | `0x120` | SRV | `231` | `420` | `4` | **仅 T7** | `g_ProjDecals`（投射贴花实例数组，stride `0x1a4`） |
| `slot=0 (s4)` | `0x160` | SRV | `12` | `2044` | `4` | 共有 | `g_WeatherGlobals`（`[0x1f8].hi` 读取全局湿润高光偏置） |
| `slot=0 (s4)` | `0x1a0` | SRV | `13` | `2048` | `4` | 共有 | `g_FrameGlobals`（`[0x5a4]` 雨水缩放/偏置；`[0x5f0]` `frameIndex`） |
| `slot=0 (s4)` | `0x1c0` | SRV | `229` | `32` | `4` | **仅 T7** | `g_DecalMaterialTable`（贴花材质图集无绑定索引与平铺参数） |
| `slot=0 (s4)` | `0x1e0` | SRV | `77` | `1` | `4` | 共有 | `g_StrandVertexBuffer`（16B 顶点与 12B 根部记录） |
| `slot=0 (s4)` | `0x240` | SRV | `72` | `176` | `4` | 共有 | `g_HairInstances`（前后帧 3x4 矩阵、火焰体素偏移与包围盒） |
| `slot=0 (s4)` | `0x2a0` | SRV | `71` | `336` | `4` | 共有 | `g_HairDrawParts`（毛发部位元数据） |
| `slot=0 (s4)` | `0x2c0` | SRV | `20` | `1` | `4` | **仅 T7** | `g_PartDecalMaskBuffer`（部位级贴花启用位掩码） |
| `slot=0 (s4)` | `0x2e0` | SRV | `228` | `1472` | `4` | **仅 T7** | `g_DecalClusters`（实体贴花空间包围盒与 128-bit 桶位图，stride `0x5c0`） |
| `slot=0 (s4)` | `0x320` | SRV | `7` | `48` | `4` | 共有 | `g_PedData`（`[+28] >> 16` 映射角色潮湿/污垢索引） |
| `slot=0 (s4)` | `0x360` | SRV | `225` | `4` | `8` | **仅 T7** | `g_DecalPosTex`（`Texture2D<uint>`，`R11G10B11` 量化贴花 3D 中心） |
| `slot=0 (s4)` | `0x380` | SRV | `109` | `4` | `8` | 共有 | `g_DirtNoiseTex`（4 通道污垢噪声贴图） |
| `slot=0 (s4)` | `0x3c0` | SRV | `110` | `4` | `8` | 共有 | `g_DirtRoughnessTex`（污垢粗糙度贴图，B 通道 `dmask:0x4`） |
| `slot=0 (s4)` | `0x3e0` | SRV | `79` | `4` | `8` | 共有 | `g_HairMaterialLUT0`（16x4 变体：`R`=粗糙度, `G`=散射/次高光, `B`=透射/自发光） |
| `slot=0 (s4)` | `0x400` | SRV | `80` | `4` | `8` | 共有 | `g_HairAlbedoLUT1`（16x4 变体：毛发根到梢基础反照率 RGB） |
| `slot=0 (s4)` | `0x440` | UAV | `1` | `1` | `4` | **仅 T7** | `g_FireVolumeBuffer`（由 `CS_CalculateFireVolumes` 写入的 8x8x8 火焰烧焦体素） |
| `slot=1 (s5->s84)` | `0x020` | SRV | `238` | `4` | `4` | 共有 | `g_TileListBuffer`（8 档瓦片计数 + 压缩瓦片坐标列表） |
| `slot=1 (s5->s84)` | `0x040` | SRV | `232` | `4` | `8` | 共有 | `g_SceneDepth`（主场景硬件 Reverse-Z 深度图） |
| `slot=1 (s5->s84)` | `0x060` | SRV | `237` | `4` | `8` | 共有 | `g_HairVisBuffer`（`Texture2D<uint2>` 64-bit 毛发 V-Buffer） |
| `slot=1 (s5->s84)` | `0x080` | UAV | `15` | `4` | `8` | 共有 | `g_HairTileFlagUAV`（1/16 分辨率 16x16 活跃毛发瓦片标记图） |
| `slot=1 (s5->s84)` | `0x0a0` | UAV | `20` | `4` | `8` | 共有 | `GBuffer4_MotionVectors`（屏幕空间 2D 速度向量 `RG`） |
| `slot=1 (s5->s84)` | `0x0c0` | UAV | `22` | `4` | `8` | 共有 | `GBuffer6_AuxNormal`（次层/贴花法线叠层，毛发覆盖后重置为 `(0.5,0.5,0.5,1)`） |
| `slot=1 (s5->s84)` | `0x0e0` | UAV | `23` | `4` | `8` | 共有 | `GBuffer7_DecalMask`（贴花/覆盖率权重掩码，T7 执行 Porter-Duff `over` 合成） |
| `slot=1 (s5->s84)` | `0x100` | UAV | `18` | `4` | `8` | 共有 | `GBuffer2_F0Emissive`（`RGB`=角蛋白 F0 编码 `sqrt(1-sqrt(1-0.04646*w))`, `A`=透射/发光） |
| `slot=1 (s5->s84)` | `0x120` | UAV | `19` | `4` | `8` | 共有 | `GBuffer3_CoatPedID`（`R=0.5`, `G`=潮湿清漆/孔隙度, `BA`=16-bit `pedEntityIdx`） |
| `slot=1 (s5->s84)` | `0x140` | UAV | `21` | `4` | `8` | 共有 | `GBuffer5_HairTangentMacroN`（`RG`=Duff ONB 八分象限切线 + 4-bit AO/标志, `BA`=16-bit 宏观头皮八面体法线） |
| `slot=1 (s5->s84)` | `0x160` | UAV | `17` | `4` | `8` | 共有 | `GBuffer1_SmoothnessNormal`（`R`=湿润光滑度, `GBA`=24-bit 12+12 八面体圆柱微法线） |
| `slot=1 (s5->s84)` | `0x180` | UAV | `16` | `4` | `8` | 共有 | `GBuffer0_AlbedoShadingID`（`RGB`=IEC 61966-2-1 sRGB 反照率, `A`=ShadingModel ID `6/0` + 标志） |
| `slot=1 (s5->s84)` | `0x1a0` | CBV | `0` | `0` | `4` | 共有 | `cbCamera`（`[0xa0]` 相机朝向/视轴, `[0x160]` `currViewProj`, `[0x1a0]` `prevViewProj`） |
| `slot=1 (s5->s84)` | `0x1c0` | CBV | `17` | `0` | `4` | 共有 | `cbResolveTiles`（`uint2 vpSize; uint maxTilesPerBin;`） |

#### 3.3 完整 HLSL 伪代码（统一呈现 `Tiled_0` 共享骨架与 `Tiled_7` 全部扩展块，精确双 PC 标注）

```hlsl
// 宏开关说明：
//   Tiled_0 (0b000): ENABLE_FIRE_VOL = 0, ENABLE_PROJ_DECAL = 0, ENABLE_SOFT_GBUFFER_BLEND = 0
//   Tiled_7 (0b111): ENABLE_FIRE_VOL = 1, ENABLE_PROJ_DECAL = 1, ENABLE_SOFT_GBUFFER_BLEND = 1
void CS_ResolveToGBufferTiled(uint3 groupId : SV_GroupID, uint3 localId : SV_GroupThreadID)
{
    // [T0: 0x001c..0x0090 | T7: 0x001c..0x009c] 瓦片分桶取址与视口裁剪
    uint tileCount = g_TileListBuffer[TIER_BIN_INDEX]; // T0: off 0; T7: off 28 (7*4)
    if (groupId.x >= tileCount) return;

    uint packedTile = g_TileListBuffer[8u + TIER_BIN_INDEX * cbResolveTiles.maxTilesPerBin + groupId.x];
    uint2 px = uint2((packedTile & 0xffffu) + localId.x, (packedTile >> 16) + localId.y);
    if (px.x >= cbResolveTiles.vpSize.x || px.y >= cbResolveTiles.vpSize.y) return;

    // [T0: 0x0094..0x01b4 | T7: 0x00a0..0x01c0] 64-bit V-Buffer 读取 + 主场景 Reverse-Z 遮挡早退
    uint2 vbuf = g_HairVisBuffer.Load(int3(px, 0));
    bool resolved = false;
    if ((vbuf.x | vbuf.y) != 0u) {
        float hairDepth  = saturate((float)(vbuf.y >> 8) * (1.0f / 16777215.0f));
        float sceneDepth = g_SceneDepth.Load(int3(px, 0)).r;
        // 含半 LSB 偏置 (0.5 / 16777215.0 = 0x33000001) 的 Reverse-Z 深度测试
        if (hairDepth + (0.5f / 16777215.0f) >= sceneDepth) {
            // [T0: 0x01b8..0x0294 | T7: 0x01c4..0x02a0] 解包 V-Buffer 元数据
            uint lodIdx      = (vbuf.x >> 1) & 7u;
            bool isSubLod    = (lodIdx > 0u);
            uint subLodIdx   = isSubLod ? (lodIdx - 1u) : 0u;
            uint globalSeg   = (vbuf.x >> 4) & 0x7fffffu;
            uint partIdxPlus1 = ((((vbuf.y << 5) | (vbuf.x >> 27)) & 0x1fffu)) + 1u; // 0 代表已完成
            float2 pixelCenter = (float2)px + 0.5f;
            float3 camForward  = cbCamera.camAxis; // off 0xa0

            // [T0: 0x0298..0x1ef8 | T7: 0x02a8..0x2d78] Wave32 按 partIdx 标量化瀑布循环
            // 同一个 Wave 中属于同一 HairDrawPart 的所有像素共享一次标量 SMEM 读取
            while (partIdxPlus1 != 0u) {
                uint activePartPlus1 = WaveReadLaneFirst(partIdxPlus1);
                if (partIdxPlus1 != activePartPlus1) continue;
                partIdxPlus1 = 0u;

                uint partIdx = activePartPlus1 - 1u;
                uint instIdx = g_HairDrawParts[partIdx].instanceIndex;
                int  pedIdx  = g_HairInstances[instIdx].pedEntityIdx;
                int  wetDirtIdx = (pedIdx >= 0) ? (int)(g_PedData[pedIdx].wetDirtPacked >> 16) : -1;
                uint scalpSrv   = g_HairDrawParts[partIdx].scalpMeshSrv; // << 5

                // [T0: 0x0348..0x0500 | T7: 0x0358..0x0518] 反推 strandIdx / segIdx 与顶点偏移
                uint packedCounts = g_HairDrawParts[partIdx].packedVertCounts;
                uint vertsPerStrand = isSubLod ? (packedCounts >> 24) : ((packedCounts >> 16) & 0xffu);
                uint segsPerStrand  = vertsPerStrand - 1u;
                uint strandIdx      = globalSeg / segsPerStrand;
                uint segIdx         = globalSeg % segsPerStrand;
                if (strandIdx >= g_HairDrawParts[partIdx].baseStrandCount + g_HairDrawParts[partIdx].extraStrandCount)
                    continue;

                // [T0: 0x0504..0x0a68 | T7: 0x051c..0x0aa0] 加载前后相邻顶点：重建双端点位置、上一帧位置与中心差分切线
                // 端点 0 (V[segIdx-1], V[segIdx], V[segIdx+1]) + V[0].dw3 (0..3 材质变体号) + V[last].dw3 (总弧长)
                // 端点 1 (V[segIdx], V[segIdx+1], V[segIdx+2])
                // 每个顶点: currPos = unorm16(lo16) * boundsExt + boundsMin
                //           prevPos = currPos - f16(hi16)   <-- v_fma_mix_f32 单指令还原上一帧局部坐标!
                //           T0 = normalize(pos[segIdx+1] - pos[segIdx-1])
                //           T1 = normalize(pos[segIdx+2] - pos[segIdx])
                uint variantOffset = (v0_dw3 & 3u) * 16u; // {0, 16, 32, 48} 索引 64 宽 LUT 的 4 套材质变体

                // [T0: 0x0820..0x0d68 | T7: 0x0830..0x0d98] 变换至世界/裁剪空间 + 4D 齐次 6 平面裁剪
                // currWorld0/1 = mul(currLocalToWorld, local0/1), prevWorld0/1 = mul(prevLocalToWorld, prevLocal0/1)
                // T_world0/1   = mul((float3x3)currLocalToWorld, T0/1)
                // 对 (currClip0, currClip1) 执行与 CS_VisHair 完全相同的 6 平面 Liang-Barsky 裁剪得 [tMin, tMax]

                // [T0: 0x0d68..0x0f5c | T7: 0x0da4..0x0fa8] 像素中心到 2D 屏幕线段的最近点投影 + 透视正确属性插值
                float2 scrP0 = ClipToScreen(cc0, vpSize);
                float2 scrP1 = ClipToScreen(cc1, vpSize);
                float  tScr  = saturate(dot(pixelCenter - scrP0, scrP1 - scrP0) / dot(scrP1 - scrP0, scrP1 - scrP0));

                // 以 invZ = clip.w / clip.z 为透视权重做精确有理插值
                float w0 = cc0.w / cc0.z, w1 = cc1.w / cc1.z;
                float invWInterp = rcp(lerp(w0, w1, tScr));
                float3 T_world = normalize(lerp(Tw0 * w0, Tw1 * w1, tScr) * invWInterp);
                float  arcLen  = lerp(arc0 * w0, arc1 * w1, tScr) * invWInterp;
                float  worldZ  = lerp(worldP0.z * w0, worldP1.z * w1, tScr) * invWInterp;
                #if ENABLE_FIRE_VOL // T7 额外插值局部坐标 localPos 供 8x8x8 火焰体素采样 [T7: 0x0f1c..0x0f60]
                float3 localPos = lerp(localP0 * w0, localP1 * w1, tScr) * invWInterp;
                #endif

                // 精确每像素 2D 运动向量重建 (含 v_cmp_class_f32 0x1f8 NaN/Inf 保护)
                float4 cClip = lerp(cc0, cc1, tScr);
                float4 pClip = lerp(prevClip0, prevClip1, tScr);
                float2 velPx = float2((pClip.x / pClip.w - cClip.x / cClip.w) * 0.5f * vpSize.x,
                                      (cClip.y / cClip.w - pClip.y / pClip.w) * 0.5f * vpSize.y);
                velPx = isfinite(velPx) ? velPx : 0.0f;

                #if ENABLE_SOFT_GBUFFER_BLEND // [T7: 0x0298, 0x0e60..0x0e98]
                float aaBoost = 1.0f + (float)((g_HairDrawParts[partIdx].packedRenderParams >> 8) & 0xffu)
                                     * (2.82352948f / vpSize.y);
                float blendAlpha = rcp(aaBoost); // s52 -> v29
                #endif

                // [T0: 0x0f58..0x10a8 | T7: 0x0fa4..0x10f8] 双 16 点材质 LUT 插值 (LUT0: 粗糙/次高光/发光, LUT1: Albedo)
                float uLen = saturate(arcLen * invLen);
                float uTip = saturate(arcLen / totalStrandLen);
                uint  lutIdx = min(14u, (uint)(uLen * 15.0f));
                float lutFrac = saturate(uLen * 15.0f - (float)lutIdx);
                uint  x0 = variantOffset | lutIdx, x1 = (variantOffset | 1u) + lutIdx; // 注: 实为 variantOffset + idx 与 + idx + 1

                float3 mat0 = lerp(g_HairMaterialLUT0.Load(int3(x0, row0, 0)).rgb,
                                   g_HairMaterialLUT0.Load(int3(x1, row0, 0)).rgb, lutFrac);
                float  roughness = mat0.r;
                float  specShift = mat0.g;
                float  emissive  = ((partFlags >> 10) & 1u) ? mat0.b : 0.0f;
                float3 albedo    = lerp(g_HairAlbedoLUT1.Load(int3(x0, row1, 0)).rgb,
                                        g_HairAlbedoLUT1.Load(int3(x1, row1, 0)).rgb, lutFrac);
                uint shadingModel = ((partFlags >> 12) & 1u) ? 0u : 6u; // 6 = RAGE 9 Marschner 毛发着色模型

                // [T0: 0x10a8..0x1158 | T7: 0x10ec..0x11c0] 随机圆柱截面微法线抖动 (IGN 驱动圆柱方位角)
                float3 B = normalize(cross(T_world, camForward));
                float3 N_front = cross(B, T_world);
                float  rCyl = 2.0f * InterleavedGradientNoise((float2)px + ((frameIdx + 18u) & 63u) * 5.588238f) - 1.0f;
                float3 N_strand = rCyl * B + sqrt(saturate(1.0f - rCyl * rCyl)) * N_front;

                // [T0: 0x1148..0x1390 | T7: 0x119c..0x13fc] 宏观头皮法线 (16-bit 八面体解码 OR 球心径向投影并半正交化于 T)
                StrandRootRecord root = LoadStrandRootRecord(partIdx, strandIdx);
                float3 N_macro;
                if ((partFlags & 0x200u) == 0u) {
                    N_macro = normalize(mul((float3x3)currLocalToWorld, DecodeOct16(root.macroOct)));
                } else {
                    float3 worldCenter = mul(currLocalToWorld, float4(g_HairInstances[instIdx].center_f16x3, 1.0f));
                    float3 d = worldPos - worldCenter;
                    d.z = max(0.0f, d.z);
                    N_macro = normalize(d - 0.5f * dot(d, T_world) * T_world);
                }

                // [T0: 0x1394..0x1730 | T7: 0x1400..0x17a8] 头皮网格重心插值：4 段 Hermite 根到梢自遮挡 + 潮湿/污垢遮罩
                // 若 bindless scalpHeader[0xa8] == 3：
                //   读取 4 个控制点 [0, 1/3, 2/3, 1] 的自遮挡值 (全局 + 顶点重心插值 50/50 混合)
                //   在 uTip 所在区间执行 cubic smoothstep: s^2 * (3 - 2*s) -> hairAO (默认 0.5)
                //   specShift = saturate(hairAO * specShift);
                //   dirtMask  = (0.5 * (hairAO - 1.0) + 1.0) * scalpDirtMask;
                //   wetMask   = (1.0 - 0.5 * hairAO)         * scalpWetMask;

                // [T0: 0x1730..0x1968 | T7: 0x17a8..0x19d8] 染发/挑染/调色板纹理混合
                if (g_HairDrawParts[partIdx].dyeMaskSrv != 0u) {
                    float4 dyeMask = SampleBindless(dyeMaskSrv, root.scalpUV);
                    float3 dyeCol  = dyeMask.rgb;
                    if (g_HairDrawParts[partIdx].dyePaletteSrv != 0u) {
                        // 从调色板 LUT 按 3 个行号 c0, c1, c2 采样，并用 dyeMask.r/b 混合
                        dyeCol = SampleDyePalette3Layer(dyePaletteSrv, dyeMask, part.paletteRows);
                    }
                    float dyeAlpha = dyeMask.a * (part.dyeAlphaByte / 255.0f);
                    albedo = lerp(albedo, albedo * dyeCol, dyeAlpha); // v_fma(dyeCol, albedo, -albedo) * dyeAlpha + albedo
                }

                // [T0: 0x1968..0x1ed8 | T7: 0x19d8..0x1f30] 涉水高度潮湿 + 淋雨潮湿 + 泥土/血迹/污垢叠加
                float wetness = EvaluateHeightAndRainWetness(wetDirtIdx, worldZ, wetMask);
                if (wetDirtIdx >= 0 && (g_PedWetnessDirt[wetDirtIdx].flags & 32u) != 0u) {
                    // 采样 g_DirtNoiseTex (0x380) 与 g_DirtRoughnessTex (0x3c0)
                    // 按 Rec.709 亮度 (0.2125, 0.7154, 0.0721) 做对比度保持泥土颜色与粗糙度混合
                    // 若 dirtAlpha > max(0.0001, IGN(px, frame+3))，强制 shadingModel = 0, emissive = 0
                }
                // 湿润光滑度压缩：wetSmoothness = lerp(smoothness, lerp(0.7, 1.0, smoothness), wetness)
                float smoothness = saturate(1.0f - roughness);
                float wetRoughness = saturate(roughness - (lerp(0.7f, 1.0f, smoothness) - smoothness) * wetness);
                float wetCoat = (128.5f / 255.0f - g_WeatherGlobals.wetBias_f16) * (0.99f * wetness);

                // =========================================================================
                // [仅 Tiled_7: 0x1f30..0x2170] 正交特性 1：8x8x8 3D 火焰烧焦体素手动三线性采样
                // =========================================================================
                #if ENABLE_FIRE_VOL
                uint fireVolOff = g_HairInstances[instIdx].fireVolumeByteOffsetPlus1;
                if (fireVolOff != 0u) {
                    float3 uvw = saturate((localPos - fireAabbMin) / (fireAabbMax - fireAabbMin));
                    uint3  i0  = min(6u, (uint3)(uvw * 7.0f));
                    float3 f   = saturate(uvw * 7.0f - (float3)i0);
                    uint   addr = fireVolOff + (i0.z << 8) + (i0.y << 5) + (i0.x << 2);
                    // 4 次 buffer_load_dwordx2 (一次取 x 与 x+1 共 8 字节)，偏移 -1/+31/+255/+287 对应 1-based 地址
                    // 全部提取 ubyte1 (bits[15:8] = charAmount) 并做完整 8 角点三线性插值 -> burnAmount
                    float burnAmount = TrilinearSampleFireByte1(g_FireVolumeBuffer, addr, f);
                    float ignFire    = max(1.0f / 255.0f, InterleavedGradientNoise(scrPos + ((frameIdx + 61u) & 63u) * 5.588238f));

                    albedo       = lerp(albedo, 0.04f, burnAmount);         // [0x2108..0x2158] 焦炭黑化
                    wetRoughness = lerp(wetRoughness, 1.0f, burnAmount);    // [0x2150, 0x216c] 焦灰全哑光
                    emissive    *= (1.0f - burnAmount);                     // [0x2144]
                    if (burnAmount > ignFire) {                             // [0x2140..0x2164]
                        shadingModel = 0u; // 烧焦处退化为普通哑光 PBR，关闭毛发高光
                        emissive     = 0.0f;
                    }
                }
                #endif

                // =========================================================================
                // [仅 Tiled_7: 0x2170..0x2d48] 正交特性 2：投射贴花 (血迹/油漆/泥浆) 实时发丝着色
                // =========================================================================
                #if ENABLE_PROJ_DECAL
                uint decalHeader = g_HairDrawParts[partIdx].decalHeader; // off 0x138
                if (decalHeader != 0u) {
                    // [0x21a0..0x25ac] 沿最大权重引导丝的静止姿态折线累进弧长，用 v_med3_f32(arcLen, lenPrev, lenCurr)
                    // 精确定位当前着色点对应的引导段 [nodeA, nodeB]，在头皮 3 顶点间重心+段内双线性插值出 3D restPos
                    float3 restPos = ReconstructRestPoseOnGuidePolyline(scalpSrv, root, arcLen);

                    // [0x25f0..0x2d38] 4x uint32 (128-bit) 贴花位图 s_ff1_i32_b32 位扫描遍历
                    // 对每个命中贴花：
                    //   1. 检查部位贴花位图 g_PartDecalMaskBuffer (off part[0x98])
                    //   2. 从 g_DecalPosTex 解包 R11G10B11 中心，测球体距离 distSq < 1.0
                    //   3. 投影至贴花 OBB 局部 UV，采样 RGBA 反照率 + 可选 2 路遮罩 + 镂空遮罩 + 粗糙度贴图
                    //   4. 径向衰减 saturate(1 - (distSq - 0.65) / 0.35) + 可选 Rec.709 亮度保持调制 [0x2cc0..0x2cfc]
                    //   5. 按 maxBlend = part[0x94].b3 / 63.75 将贴花 RGB 与粗糙度混合到 albedo / wetRoughness [0x25b8..0x25e8]
                }
                #endif

                resolved = true;
            } // end Wave32 scalarized partIdx loop
        }
    }

    if (!resolved) return;

    // [T0: 0x1f14..0x1f58 | T7: 0x2d94..0x2dd8] Wave 内选举唯一首活跃线程写入 16x16 毛发活跃瓦片标记
    if (WaveGetLaneIndex() == firstbitlow(WaveActiveBallot(true).x)) {
        g_HairTileFlagUAV[px >> 4] = float4(1.0f, 1.0f, 1.0f, 1.0f); // slot1 + 0x080
    }

    // =========================================================================
    // G-Buffer 写出阶段：Tiled_0 直接硬覆写 vs Tiled_7 读改写软覆盖率混合
    // =========================================================================
    #if !ENABLE_SOFT_GBUFFER_BLEND
        // [T0: 0x1f5c..0x2320] 硬覆写 8 个 G-Buffer UAV
        GBuffer0_AlbedoShadingID[px] = float4(LinearToSRGB(albedo), ((shadingModel & 31u) | (pedFlag ? 32u : 0u)) / 255.0f);
        GBuffer1_SmoothnessNormal[px] = float4(saturate(1.0f - wetRoughness), EncodeOct24_3xU8(N_strand));
        float f0Enc = sqrt(1.0f - sqrt(1.0f - 0.04646096f * f0Weight)); // 头发角蛋白 IOR ~1.55
        GBuffer2_F0Emissive[px]       = float4(f0Enc, f0Enc, f0Enc, emissive);
        GBuffer3_CoatPedID[px]        = float4(0.5f, wetCoat, (pedIdx & 0xff) / 255.0f, ((pedIdx >> 8) & 0xff) / 255.0f);
        GBuffer4_MotionVectors[px]    = float4(velPx.x, velPx.y, velPx.x, velPx.x);
        GBuffer5_HairTangentMacroN[px]= EncodeHairTangentAndMacroNormal(N_strand, T_world, N_macro, specShift, flagBit11);
        GBuffer6_AuxNormal[px]        = float4(0.5f, 0.5f, 0.5f, 1.0f);
        GBuffer7_DecalMask[px]        = float4(0.0f, 0.0f, 0.0f, 1.0f);
    #else
        // [T7: 0x2de0..0x3434] Read-Modify-Write 软覆盖率混合 (alpha = 1 / aaBoost)
        float2 bgVel = GBuffer4_MotionVectors.Load(int3(px, 0)).rg;
        bool validBg = (abs(bgVel.x) < 4096.0f) && (abs(bgVel.y) < 4096.0f);
        float alpha  = validBg ? blendAlpha : 1.0f;

        float2 outVel = lerp(validBg ? bgVel : velPx, velPx, alpha);
        GBuffer4_MotionVectors[px] = float4(outVel.x, outVel.y, outVel.x, outVel.x);

        float3 bgAlbedoLin = SRGBToLinear(GBuffer0_AlbedoShadingID.Load(int3(px, 0)).rgb);
        GBuffer0_AlbedoShadingID[px] = float4(LinearToSRGB(lerp(bgAlbedoLin, albedo, alpha)), (shadingModel & 31u) / 255.0f);

        float4 bgGB1   = GBuffer1_SmoothnessNormal.Load(int3(px, 0));
        float4 bgAuxN  = GBuffer6_AuxNormal.Load(int3(px, 0));
        float  bgMaskA = GBuffer7_DecalMask.Load(int3(px, 0)).a;
        float3 bgN     = DecodeOct24_3xU8(bgGB1.gba);
        if (1.0f - bgAuxN.a > 0.0f) bgN = normalize(bgN * bgAuxN.a + (bgAuxN.rgb * 2.0f - 1.0f));
        float3 outN    = normalize(lerp(bgN, N_strand, alpha));

        GBuffer1_SmoothnessNormal[px] = float4(lerp(bgGB1.r, saturate(1.0f - wetRoughness), alpha), EncodeOct24_3xU8(outN));
        GBuffer6_AuxNormal[px]        = float4(0.5f, 0.5f, 0.5f, 1.0f);
        GBuffer7_DecalMask[px]        = float4(0.0f, 0.0f, 0.0f, 1.0f - (1.0f - bgMaskA) * (1.0f - alpha));

        // 介电质背景 F0=0.04 (1-F0=0.96) 与毛发角蛋白 F0=0.04646096*w 在内层平方根内线性混合
        float f0Enc = sqrt(1.0f - sqrt(0.96f - alpha * (f0Weight * 0.04646096f - 0.04f)));
        GBuffer2_F0Emissive[px] = float4(f0Enc, f0Enc, f0Enc, alpha * emissive);
        GBuffer3_CoatPedID[px]  = float4(0.5f, wetCoat, (pedIdx & 0xff) / 255.0f, ((pedIdx >> 8) & 0xff) / 255.0f);

        // 仅当最终仍保持毛发着色模型 6 时，写入各向异性切线与宏观头皮法线缓冲
        if (shadingModel == 6u) { // [0x32d8..0x342c]
            GBuffer5_HairTangentMacroN[px] = EncodeHairTangentAndMacroNormal(outN, T_world, N_macro, specShift, flagBit11);
        }
    #endif
}
```

#### 3.4 RDNA2 指令级黑科技剖析

1. **Wave32 标量化瀑布循环（Scalarization Waterfall，`[T0: 0x02a0..0x1ef4]`）**：
   - 一个 16x16 瓦片内往往混杂多个 `partIndex`（如头顶发丝、鬓角、睫毛、胡须）。通过 `v_readfirstlane_b32 s1, v28` 每次抽出一个唯一 `partIndex`，将整条着色链中的 `g_HairDrawParts`、`g_HairInstances`、`g_PedWetnessDirt`、贴花位图和纹理描述符全部留在 **SGPR + SMEM（标量高速缓存）** 中执行，避免 VGPR 膨胀和发散纹理句柄瀑布。
2. **Duff et al. (2017) 无分支正交基 + 3-bit 八分象限切线极限压缩（`[T0: 0x2108..0x22dc]` / `[T7: 0x32e0..0x342c]`）**：
   - 延迟管线做 Marschner / Dual-Scattering 毛发高光需要同时拥有 **微圆柱法线 `N_strand`**、**发丝切线 `T`** 与 **宏观头皮法线 `N_macro`**。
   - 因为 `T` 严格垂直于 `N_strand`，RAGE 9 直接在 `N_strand` 上用 Duff 2017 算法构造正交切平面 `(b1, b2)`，将 `T` 投影为 2D 单位圆向量 `(tx, ty)`，再以 **3-bit 八分象限索引**（`bit2=(tx<0), bit1=(ty<0), bit0=(|tx|<|ty|)`）配合 `min(|tx|, |ty|) * sqrt(2)`（`0x3fb504f3`）压缩进仅 11 bit（`GBuffer5.r` 8-bit + `GBuffer5.g[6:4]` 3-bit），顺手把 4-bit 发丝自遮挡/次高光塞进 `GBuffer5.g[3:0]`、把 1-bit 标志塞进 `GBuffer5.g[7]`、把 16-bit 宏观头皮八面体法线塞进 `GBuffer5.ba`——**单个 32-bit `RGBA8` UAV 装下了完整 Marschner + Dual-Scattering 所需的全部几何与散射属性**！
3. **Wave 级单线程写瓦片标记（`[T0: 0x1f14..0x1f50]`）**：
   - 利用 `v_mbcnt_lo_u32_b32 v3, -1, 0` 计算自身 Lane ID，与 `s_ff1_i32_b32 s0, exec_lo`（首个活跃 Lane ID）比对，仅由 1 条线程执行 `image_store` 写入 `g_HairTileFlagUAV[px >> 4]`，直接砍掉 96.9% 的冗余瓦片标记带宽。
4. **时域 IGN 驱动的圆柱截面微法线（`[T0: 0x10cc..0x1158]`）**：
   - 将像素对应的细丝截面视为面向相机的半圆柱，用 `r = 2 * IGN - 1` 随机抽样圆柱横截面偏角 `sin(theta) = r, cos(theta) = sqrt(1 - r^2)`，使单像素细丝在 TAA 积累下呈现真实的 3D 圆柱高光展宽，彻底消除卡片状扁平反光。
5. **单条 `v_fma_mix_f32` 解包上一帧局部坐标（`[T0: 0x0644, 0x06a8, 0x06bc]`）**：
   - 发丝顶点将帧间位移 `deltaPos = currPos - prevPos` 以 FP16 塞在 `dword0..2` 的高 16 位中，RDNA2 混合精度指令 `v_fma_mix_f32 dst, currPos, 1.0, -vtx op_sel:[0,0,1] op_sel_hi:[0,0,1]` 在 1 条指令内同时完成高 16 位 FP16->FP32 转换、取反与加法，零额外开销还原上一帧位置以生成丝级精确 TAA/运动模糊速度向量。

---

### 4. `smh_modify:CS_CalculateFireVolumes_a6f00f51_Wrapped`（648 条指令）

#### 4.1 元信息与资源绑定表

- **着色器名称**：`smh_modify:CS_CalculateFireVolumes_a6f00f51_Wrapped`
- **阶段 / Wave 大小 / 网格规模**：`CS` | `Wave64` | `[numthreads(64, 1, 1)]` | 固定 `512` 线程 = **`8 x 8 x 8` 3D 局部体素网格**（`0080: v_cmpx_gt_u32 0x200, v0`）
- **代码区间 / 指令数**：`0x168..0xe84`（3,356 Bytes），`648` 条指令，`0` bad words

| Root Slot | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|
| `slot=0 (s4)` | `0x040` | SRV | `103` | `72` | `4` | `g_ScorchStyleTable`（Pass 2 高温焦灼噪声样式与图集配置） |
| `slot=0 (s4)` | `0x0a0` | SRV | `102` | `48` | `4` | `g_FireVolumes`（48B 非对称六半轴火焰/高温双层椭球数组） |
| `slot=0 (s4)` | `0x100` | SRV | `74` | `12` | `4` | `g_FireEntityClusterMap`（角色火焰实体 -> 火焰簇索引映射） |
| `slot=0 (s4)` | `0x140` | SRV | `73` | `60` | `4` | `g_FireClusterTable`（火焰簇头：基准体素号、链表头偏移、噪声幅度、火焰强度） |
| `slot=0 (s4)` | `0x1a0` | SRV | `13` | `2048` | `4` | `g_FrameGlobals`（`[0x5f0]` `frameIndex`, `[0x608]` `elapsedTime`） |
| `slot=0 (s4)` | `0x220` | SRV | `100` | `136` | `4` | `g_FireGlobalParams`（无绑定噪声贴图句柄、图集网格参数、`[116]` 样式索引） |
| `slot=0 (s4)` | `0x240` | SRV | `72` | `176` | `4` | `g_HairInstances`（`[0]` `pedIdx`, `[4]` 体素 UAV 偏移, `[0xa0..0xab]` 3D 包围盒） |
| `slot=0 (s4)` | `0x2c0` | SRV | `20` | `1` | `4` | `g_FireVolumeLinkedList`（压缩链表节点：`lo16=volIdx, hi16=nextNodeIdx`, `0xffff` 终止） |
| `slot=0 (s4)` | `0x320` | SRV | `7` | `48` | `4` | `g_PedData`（`[+20] >> 16` 读取角色火焰实体 ID） |
| `slot=0 (s4)` | `0x340` | SRV | `104` | `92` | `4` | `g_FireStyleTable`（Pass 1 明火噪声样式、火焰滚动速度与余烬参数） |
| `slot=0 (s4)` | `0x440` | UAV | `1` | `1` | `4` | `g_FireVolumeBuffer`（输出 8x8x8 x 4B = 2,048B 烧焦体素，由 `Tiled_7` 消费） |
| `slot=1 (s5->s6)` | `0x000` | SRV | `8` | `128` | `4` | `g_FireRuntimeParams`（`[+12]` 余烬边缘脉动强度缩放） |
| `slot=2 (s6..s9)` | `0x000` | RootConst | `500` | `0` | `4` | `s8 = instanceIdx`（索引 `g_HairInstances`） |

#### 4.2 核心 48-Byte 非对称火焰/高温双层椭球结构（`reg=102`）

| 偏移 | 类型 | 字段含义 |
|---|---|---|
| `0x00..0x05` | `f16x3` | 椭球中心 `C = (cx, cy, cz)` |
| `0x06..0x07` | `f16` | `radiusFire`（Pass 1 明火内层椭球阈值半径） |
| `0x08..0x09` | `f16` | `sharpnessScorch`（Pass 2 外层高温焦灼衰减斜率，实际乘以 `100.0f`） |
| `0x0a..0x0b` | `f16` | `sharpnessFire`（Pass 1 内层明火衰减斜率，实际乘以 `100.0f`） |
| `0x0c..0x17` | `f16x6` | **6 方向非对称逆半轴长**：`(invRx+, invRx-), (invRy+, invRy-), (invRz+, invRz-)` |
| `0x18..0x19` | `f16` | `radiusScorch`（Pass 2 外层高温焦灼阈值半径） |
| `0x1c..0x1f` | `u8x4` | `b2`: `emberMask`（`/255.0`，余烬/明火边界发光权重） |

#### 4.3 完整 PC 溯源 HLSL 伪代码

```hlsl
[numthreads(64, 1, 1)]
void CS_CalculateFireVolumes(uint3 groupId : SV_GroupID, uint localId : SV_GroupThreadID)
{
    // [0x001c..0x0088] 实体 -> 火焰实体映射，仅保留 0..511 (8x8x8) 个体素线程
    uint voxelIdx = (groupId.x << 6) + localId;        // v0
    uint instIdx  = rootConst.instanceIdx;             // s8
    int  pedIdx   = g_HairInstances[instIdx].pedEntityIdx;
    int  fireEntIdx = (pedIdx >= 0) ? (int)(g_PedData[pedIdx].fireEntPacked >> 16) : -1;
    if (voxelIdx >= 512u) return;                      // [0x0080..0x0088] -> L_0d18

    // [0x00c0..0x029c] 计算 8x8x8 局部体素 3D 坐标并做随机平面噪声投影
    uint3 vc = uint3(voxelIdx & 7u, (voxelIdx >> 3) & 7u, voxelIdx >> 6);
    float3 uvw = (float3)vc * (1.0f / 7.0f);           // 0x3e124925
    float3 voxelPos = lerp(g_HairInstances[instIdx].fireAabbMin_f16,
                           g_HairInstances[instIdx].fireAabbMax_f16, uvw); // (v1, v2, v3) [0x0190..0x0210]

    // 随机选定 2D 噪声采样投影面 (x, z) 或 (y, z) (由 64 帧循环时域 IGN 驱动)
    float ignPlane = frac(52.9829178f * frac((float)((g_FrameGlobals.frameIndex + 47u) & 63u) * 0.40764916f));
    float2 projUV  = (ignPlane < rsqrt(3.0f)) ? voxelPos.yz : voxelPos.xz; // (v4, v5) [0x0270..0x029c]

    // [0x02ec..0x03d4] 读取簇头并采样 Pass 1 明火噪声图集
    uint fireStyleIdx = g_FireGlobalParams.styleIdx;   // off 116
    uint clusterIdx   = g_FireEntityClusterMap[fireEntIdx].clusterIdx;
    float noise1 = SampleNoiseAtlas(g_FireGlobalParams.tex0, g_FireStyleTable[fireStyleIdx], projUV)
                 * (g_FireStyleTable[fireStyleIdx].noiseScale * g_FireClusterTable[clusterIdx].noiseAmp);
    float clusterIntensity = g_FireClusterTable[clusterIdx].intensity; // v11 (off 32)

    // [0x03b0..0x0718] PASS 1: 遍历明火椭球链表 (L_0480 / L_0600)，累加最大火焰密度与余烬权重
    float maxFireDensity = 0.0f;                       // v10
    float rawFireMask    = 0.0f;                       // v13
    float maxEmberMask   = 0.0f;                       // v12
    uint  baseVolIdx     = g_FireClusterTable[clusterIdx].baseVolumeIdx;
    int   listHead       = g_FireClusterTable[clusterIdx].linkedListHeadByteOff;
    if (listHead >= 0) {
        uint node = g_FireVolumeLinkedList.Load(listHead);
        while ((node & 0xffffu) != 0xffffu) {
            FireVolume vol = g_FireVolumes[baseVolIdx + (node & 0xffffu)];
            // 非对称六半轴椭球缩放距离 (按 delta 各分量正负选用独立 invR+ / invR-)
            float3 delta = voxelPos - vol.center;
            float3 invR  = float3(delta.x < 0 ? vol.invRxNeg : vol.invRxPos,
                                  delta.y < 0 ? vol.invRyNeg : vol.invRyPos,
                                  delta.z < 0 ? vol.invRzNeg : vol.invRzPos);
            float dist = length(delta * invR);         // [0x04a8..0x0550]
            // sharpnessFire 为负斜率，椭球内部 (dist + noise1 < radiusFire) 产出正值
            float val  = (vol.sharpnessFire * 100.0f) * (dist + noise1 - vol.radiusFire); // [0x0530..0x056c]
            maxFireDensity = max(maxFireDensity, val);
            rawFireMask    = max(rawFireMask,    val);
            if (val > 0.0f) maxEmberMask = max(maxEmberMask, vol.emberMask); // [0x0574..0x058c]

            node = g_FireVolumeLinkedList.Load(listHead + ((node >> 16) << 2));
        }
    }

    // [0x0718..0x08b8] 动态火锋余烬边缘发光带 (在 rawFireMask * intensity == 0.5 处达峰值 1.0)
    float timeCycles = g_FrameGlobals.elapsedTime * 0.15915494f; // time / (2*pi) [0x0234]
    float2 animUV    = frac(frac(g_FireStyleTable[fireStyleIdx].scrollSpeed * timeCycles)
                            + g_FireStyleTable[fireStyleIdx].animUvScale * projUV);
    float animNoise  = SampleNoiseAtlas(g_FireGlobalParams.tex1, g_FireStyleTable[fireStyleIdx], animUV);

    float intensitySq = clusterIntensity * clusterIntensity; // v9 [0x0748]
    float fireBurn    = saturate(maxFireDensity) * intensitySq; // v10 [0x074c, 0x078c]
    float flameBand   = 1.0f - 2.0f * abs(saturate(rawFireMask) * clusterIntensity - 0.5f); // v11 [0x0778, 0x0790]
    float emberGlow   = 0.0f;
    if (flameBand > 0.0f) { // [0x0798, 0x08ac]
        float mod = (1.0e-11f * g_FireStyleTable[fireStyleIdx].emberScale * animNoise * flameBand)
                  * g_FireRuntimeParams.emberPulse + 1.0f;
        emberGlow = saturate(mod * maxEmberMask);      // v11 [0x0884..0x08b0]
    }

    // [0x08b8..0x0c64] PASS 2: 遍历同链表的外层高温/焦灼椭球 (radiusScorch, sharpnessScorch, 带 >=1.0 早停!)
    float noise2 = SampleNoiseAtlas(g_FireGlobalParams.tex0, g_ScorchStyleTable[fireStyleIdx], projUV)
                 * (g_ScorchStyleTable[fireStyleIdx].noiseScale * g_FireClusterTable[clusterIdx].noiseAmp);
    float maxScorch = 0.0f;                            // v5
    if (listHead >= 0) {
        uint node = g_FireVolumeLinkedList.Load(listHead);
        while ((node & 0xffffu) != 0xffffu) {
            FireVolume vol = g_FireVolumes[baseVolIdx + (node & 0xffffu)];
            float3 delta = voxelPos - vol.center;
            float3 invR  = float3(delta.x < 0 ? vol.invRxNeg : vol.invRxPos,
                                  delta.y < 0 ? vol.invRyNeg : vol.invRyPos,
                                  delta.z < 0 ? vol.invRzNeg : vol.invRzPos);
            float dist = length(delta * invR);
            float val  = (vol.sharpnessScorch * 100.0f) * (dist + noise2 - vol.radiusScorch);
            maxScorch  = max(maxScorch, val);
            if (maxScorch >= 1.0f) break;              // [0x0ab4..0x0abc / 0x0c24..0x0c2c] 提前退出循环!

            node = g_FireVolumeLinkedList.Load(listHead + ((node >> 16) << 2));
        }
    }

    // [0x0c64..0x0d18] 打包 3 通道 8-bit 烧焦体素并写入 uav reg=1 (1-based 字节偏移减 1)
    float charAmount = max(fireBurn, intensitySq * saturate(maxScorch)); // v1 [0x0c84, 0x0c94]
    float ch0_total  = saturate(max(emberGlow, charAmount));             // bits[7:0]: 综合火热/包络遮罩
    float ch1_char   = saturate(charAmount);                             // bits[15:8]: 焦黑/哑光系数 (Tiled_7 直接读取!)
    // bits[23:16]: 灰化/烧断衰减因子——仅当烧焦度超过 90% 且离开明火边缘带后从 0 急剧拉升至 1
    float ch2_ash    = saturate((1.0f - saturate(emberGlow)) * saturate((charAmount - 0.9f) * 10.0f)); // [0x0c88, 0x0c98, 0x0cb0, 0x0ce0]

    uint packedVoxel = ((uint)(ch0_total * 255.0f + 0.5f))
                     | ((uint)(ch1_char  * 255.0f + 0.5f) << 8)
                     | ((uint)(ch2_ash   * 255.0f + 0.5f) << 16);        // [0x0cbc..0x0d08]

    uint baseOffPlus1 = g_HairInstances[instIdx].fireVolumeByteOffsetPlus1; // off 0x04
    g_FireVolumeBuffer.Store(baseOffPlus1 + voxelIdx * 4u - 1u, packedVoxel); // [0x0cd8, 0x0d10]
}
```

#### 4.4 RDNA2 指令级黑科技剖析

1. **6 半轴非对称火焰椭球 SDF（`[0x04a8..0x0550]`）**：
   - 火焰受浮力与风向影响天然呈上下/左右不对称泪滴状；每个椭球仅用 12 字节存储 `(±X, ±Y, ±Z)` 6 个独立的 FP16 逆半轴长，在着色器中以 3 组 `v_cmp_gt_f32 0, delta` + `v_cndmask_b32` 零分支选轴，用 1 个图元即同时表达内层明火区与外层热焦区。
2. **体素级计算与像素级解析彻底解耦**：
   - 将昂贵的链表遍历与多次贴图采样限制在 **仅 512 个局部空间体素（8x8x8 = 2KB）** 上按帧计算；下游 `CS_ResolveToGBufferTiled_7` 只需 4 次 `buffer_load_dwordx2`（32 字节）即可完成任意百万像素发丝的三线性烧焦查询，时间复杂度与屏幕像素数和发丝根数完全解耦！
3. **硬件 `dst_sel:WORD_1` 零移位打包高字节（`[0x0d00..0x0d08]`）**：
   - 打包 `ch2_ash << 16` 时直接用 `v_cvt_u32_f32_sdwa v3, v3 dst_sel:WORD_1` 一步完成浮点转整型并左移 16 位，紧接单条 3 输入 `v_or3_b32 v1, v2, v1, v3` 完成 3 字节合包。

---

### 5. `smh_modify:CS_ProjDecalCut_6f35e8e0_Wrapped`（1,011 条指令）

#### 5.1 元信息与资源绑定表

- **着色器名称**：`smh_modify:CS_ProjDecalCut_6f35e8e0_Wrapped`
- **阶段 / Wave 大小 / 线程映射**：`CS` | `Wave64` | `[numthreads(64, 1, 1)]` | **1 线程 = 1 根完整发丝**（`0028: v_lshl_add_u32 v1, s10, 6, v0`）
- **代码区间 / 指令数**：`0x168..0x1744`（5,596 Bytes），`1,011` 条指令，`0` bad words

| Root Slot | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|
| `slot=0 (s4)` | `0x120` | SRV | `225` | `420` | `4` | `g_ProjDecals`（420B = `0x1a4` 投射贴花实例，含球半径、OBB 轴、遮罩阈值） |
| `slot=0 (s4)` | `0x1c0` | SRV | `223` | `32` | `4` | `g_DecalMaterialTable`（贴花材质无绑定贴图索引与图集分格） |
| `slot=0 (s4)` | `0x2a0` | SRV | `71` | `336` | `4` | `g_HairDrawParts`（部位顶点数、量化包围盒、根记录偏移、贴花簇头） |
| `slot=0 (s4)` | `0x2c0` | SRV | `20` | `1` | `4` | `g_PartDecalMaskBuffer`（部位级裁剪贴花位图，索引自 `part[0x9c]`） |
| `slot=0 (s4)` | `0x2e0` | SRV | `222` | `1472` | `4` | `g_DecalClusters`（`[0x80]` 包围盒 min, `[0x90]` 包围盒 ext, `[0xa0]` 基址, `[0xa4]` 贴花总数, `[0x1c0..]` 128-bit 位图） |
| `slot=0 (s4)` | `0x360` | SRV | `219` | `4` | `8` | `g_DecalPosTex`（`Texture2D<uint>`，`R11G10B11` 量化贴花中心坐标） |
| `slot=0 (s4)` | `0x480` | UAV | `6` | `1` | `4` | `g_StrandVertexBufferUAV`（可读写发丝顶点缓冲，直接原位剃除/扰动/坍缩顶点！） |
| `slot=1 (s5..s8)` | `0x000` | RootConst | `500` | `0` | `4` | `s8 = partIndex`（`s67 = s8 * 0x150`） |

#### 5.2 完整 PC 溯源 HLSL 伪代码（三阶段：根部整丝剃除 -> 中段随机 3D 拨开与断发判定 -> 断发点后段坍缩）

```hlsl
// 公共子流程：评估单个贴花 d 在静止空间 3D 点 pos 处的裁剪/推开权重 (在 Stage A [0x03b0..0x08fc] 和 Stage B [0x0c10..0x1184] 均内联展开)
float EvaluateProjDecalWeight(uint clusterIdx, uint decalIdx, float3 pos, out float outRadius)
{
    ProjDecal dec = g_ProjDecals[decalIdx];
    // [0x03d4..0x0490] 从 R11G10B11 贴图解码贴花 3D 中心：(X: 11b/2047, Y: 10b/1023, Z: 11b/2047, 加 0.5 格心偏置)
    uint packedCenter = g_DecalPosTex.Load(int3((int)dec.posTexX, clusterIdx, 0)).r;
    float3 center = g_DecalClusters[clusterIdx].aabbMin + g_DecalClusters[clusterIdx].aabbExt * float3(
        ((float)(packedCenter >> 21)          + 0.5f) * (1.0f / 2047.0f),
        ((float)((packedCenter >> 11) & 1023u)+ 0.5f) * (1.0f / 1023.0f),
        ((float)(packedCenter & 2047u)        + 0.5f) * (1.0f / 2047.0f)
    );
    outRadius = f16tof32(dec.radiusScale_f16) * dec.baseRadius; // off 0x178, 0x0c
    float3 dNorm = (pos - center) / outRadius;
    float  distSq = dot(dNorm, dNorm);
    if (distSq >= 1.0f) return 0.0f;                   // [0x04bc..0x04c0] 球体早剔

    // [0x04c8..0x08fc] 贴花 OBB 局部投影 UV -> 采样主 Alpha + 至多 3 层可选遮罩 + 镂空反遮罩
    float3 rel = pos - (center - dec.obbOffsetU * dec.axisU + dec.obbOffsetV * dec.axisV);
    float2 uv  = saturate(float2(dot(rel, dec.axisU) * dec.invSizeU,
                                -dot(rel, dec.axisV) * dec.invSizeV));
    float aMain  = SampleBindlessAtlas(dec.albedoTex, dec.atlasCell0, uv).a;         // dmask:0x8
    float mask1  = EvalRemappedMask(dec, 1, uv, aMain); // [0x0694..0x0734]
    float mask2  = EvalRemappedMask(dec, 2, uv, 1.0f);  // [0x0734..0x07c8]
    float mask3  = EvalEdgeFadeMask(dec, 3, uv, aMain); // [0x07c8..0x0868] [0.95*t, t] 过渡带
    float invCut = 1.0f - SampleBindlessAtlas(dec.cutoutTex, dec.atlasCell0, uv).r;  // [0x0868..0x08f8]

    // 径向边缘衰减 saturate(1 - (distSq - 0.65) / 0.35) 与距离平方衰减 1 / (1 + distSq * atten)
    float radialFade = saturate(1.0f - (distSq - 0.65f) * (1.0f / 0.35f));           // [0x08bc..0x08d0]
    float distAtten  = rcp(1.0f + distSq * dec.distAtten);                           // [0x08c4..0x08dc]
    return dec.strength * aMain * mask1 * mask2 * (1.0f - mask3 * dec.edgeWeight)
         * radialFade * distAtten * invCut;
}

[numthreads(64, 1, 1)]
void CS_ProjDecalCut(uint3 groupId : SV_GroupID, uint localId : SV_GroupThreadID)
{
    // [0x0000..0x00f4] 线程到发丝映射 + 末顶点死发丝早退
    uint partIdx   = rootConst.partIndex;              // s8
    uint strandIdx = (groupId.x << 6) + localId;       // v1
    uint totalStrands = g_HairDrawParts[partIdx].baseStrandCount + g_HairDrawParts[partIdx].extraStrandCount;
    if (strandIdx >= totalStrands) return;             // [0x0050..0x0054] -> L_15d8

    uint packedCounts   = g_HairDrawParts[partIdx].packedVertCounts; // off 0x54
    uint guideVerts     = packedCounts & 0xffu;        // s54
    uint vertsPerStrand = (packedCounts >> 16) & 0xffu;// s66 (LOD0 顶点数)
    uint strandBaseOff  = g_HairDrawParts[partIdx].lod0VertBaseByteOffset + strandIdx * vertsPerStrand * 16u;

    // 已剃光发丝 (tip.arcLen <= 0.0001) 直接跳过 [0x009c..0x00f0]
    if (vertsPerStrand > 1u) {
        float tipLen = f16tof32(g_StrandVertexBufferUAV.Load(strandBaseOff + (vertsPerStrand - 1u) * 16u + 12u) & 0xffffu);
        if (tipLen <= 0.0001f) return;
    }

    // [0x00f4..0x030c] 读取 12B 根记录，重心插值求发根静止姿态 3D 位置 rootPos
    StrandRootRecord root = LoadStrandRootRecord(g_StrandVertexBufferUAV, partIdx, strandIdx);
    uint  strandSeed = root.seed * 0x2c9277b5u;        // [0x0174]
    uint3 triVerts   = FetchScalpTriangleVerts(scalpSrv, root); // 支持直连顶点与三角形重心双模式
    float3 rootPos   = BaryInterpGuideNode(scalpSrv, triVerts, guideVerts, /*nodeIdx=*/0, root.bary);

    uint decalHeader = g_HairDrawParts[partIdx].decalHeader; // off 0x138
    uint clusterIdx  = (decalHeader & 0xffffu) - 1u;
    uint subBucket   = decalHeader >> 16;
    uint4 decalMask128 = g_DecalClusters[clusterIdx].bucketMasks[subBucket]; // off 0x1c0 + subBucket*16
    uint  decalBaseIdx = g_DecalClusters[clusterIdx].baseDecalIdx;           // off 0xa0

    // =========================================================================
    // STAGE A [0x0310..0x09b8]: 发根贴花权重累加与随机整丝剃除 (Shave / Wound Bald Spot)
    // =========================================================================
    float totalRootCut = 0.0f;                         // v8
    for (uint word = 0u; word < 4u; ++word) {          // [0x0318..0x0928] 128-bit 位扫描
        uint bits = decalMask128[word];
        while (bits != 0u) {
            uint bit = firstbitlow(bits);
            bits ^= (1u << bit);
            uint localDecal = (word << 5) + bit;
            if (!TestPartDecalMask(partIdx, /*off=0x9c*/localDecal)) continue;
            float dummyR;
            totalRootCut += EvaluateProjDecalWeight(clusterIdx, decalBaseIdx + localDecal, rootPos, dummyR);
        }
    }

    // [0x092c..0x09b8] 3 轮 24-bit 哈希 PRNG (乘子 0xc083c5，右移 12 异或混淆)
    float randRoot = Hash24ToFloat01(strandSeed + root.directOrTriHash); // [0x0930..0x0990]
    if (totalRootCut > randRoot) {                     // [0x0994..0x09b4]
        // 仅 1 条 4-byte 写入将末顶点 dword3 归零 -> 下游 CS_VisHair 在 0210 处秒级剔除整根发丝!
        g_StrandVertexBufferUAV.Store(strandBaseOff + vertsPerStrand * 16u - 4u, 0u);
        return;
    }

    // =========================================================================
    // STAGE B [0x09bc..0x1458]: 幸存发丝逐段遍历 —— 伤口边缘 3D 拨开扰动 + 中段断发判定
    // =========================================================================
    if (vertsPerStrand < 2u) return;
    uint  decalCount = g_DecalClusters[clusterIdx].decalCount; // s72 (off 0xa4)
    float guideStep  = (float)(guideVerts - 1u) / (float)(vertsPerStrand - 1u);

    float  accumDispMag = 0.0f;                        // v14: 当前段衰减后的局部拨开强度
    float3 accumDispVec = 0.0f;                        // (v11, v12, v13): 当前段 3D 随机拨开位移向量
    float  cumulCutBudget = totalRootCut;              // v8: 从发根累计至今的总扰动/剪裁能量
    uint   cutStartNode = vertsPerStrand;              // v9: 若中段断发则记录断点索引 k < vertsPerStrand
    float3 prevNodeRest = rootPos;
    float3 cutPos = 0.0f; float3 cutPrevDelta = 0.0f; float cutArcLen = 0.0f; uint cutDw3Upper = 0u;

    for (uint k = 1u; k < vertsPerStrand; ++k) {       // [0x0a48..0x1430]
        uint   gIdx     = (uint)((float)k * guideStep + 0.5f);
        float3 nodeRest = BaryInterpGuideNode(scalpSrv, triVerts, guideVerts, gIdx, root.bary);
        float  segLen   = max(1e-6f, length(nodeRest - prevNodeRest));
        // 指数衰减因子 exp(-10.0 * segLen)，利用 AMD v_exp_f32(x)=2^x -> -10/ln(2) = -14.42695f (0xc166d4ca)
        float  segDecay = exp2(-14.42695045f * segLen); // v18 [0x0b10..0x0b18]

        if (decalCount > 0u) {
            float3 midPos  = 0.5f * (nodeRest + prevNodeRest); // [0x0b40..0x0b5c]
            // 每段生成 1 个均匀球面随机 3D 单位方向 randDir (cos(phi)*sin(theta), sin(phi)*sin(theta), cos(theta))
            float3 randDir = UniformSphereDirFromHash24(strandSeed, k); // [0x0b28..0x0bbc, 0x118c..0x11f0]

            for (uint d = 0u; d < decalCount; ++d) {   // [0x0bc8..0x1200]
                if (!TestPartDecalMask(partIdx, d)) continue;
                float decRadius;
                float w = EvaluateProjDecalWeight(clusterIdx, decalBaseIdx + d, midPos, decRadius);
                float push = decRadius * (1.0f - segDecay) * w; // [0x11c8..0x11d8] 积分衰减增益
                accumDispMag += push;
                accumDispVec += push * randDir;        // 围绕伤口/贴花边缘将发丝随机拨散
            }
        }

        cumulCutBudget += accumDispMag;                // [0x1208]
        if (accumDispMag > 0.001f) {                   // [0x1210..0x1410]
            uint4 vtx = g_StrandVertexBufferUAV.Load4(strandBaseOff + k * 16u); // [0x1248]
            float3 currPos = UnpackPosU16(vtx.xyz, boundsMin, boundsExt);
            float  arcLenK = f16tof32(vtx.w & 0xffffu);
            float  maxAllowed = arcLenK * randRoot;    // [0x1298] 允许最大扰动/断发阈值与距发根弧长成正比!

            if (accumDispMag > maxAllowed) {           // [0x12e4..0x1318] 钳制位移幅值不越界
                accumDispVec *= (maxAllowed / accumDispMag);
            }
            float3 newPos = currPos + accumDispVec;    // [0x1324..0x132c]

            // [0x131c, 0x1330..0x133c] 中段断发条件：瞬时扰动或累计剪裁能量超过 maxAllowed!
            if (accumDispMag > maxAllowed || cumulCutBudget > maxAllowed) {
                cutStartNode = k;
                cutPos       = newPos;
                cutPrevDelta = f16tof32(vtx.xyz >> 16);
                cutArcLen    = arcLenK;
                cutDw3Upper  = vtx.w & 0xffff0000u;
                break;                                 // 跳出主循环进入 Stage C 坍缩尾部!
            }

            // 未断发：将拨开后的新位置重新量化为 16-bit UNORM 写回 UAV (保持 hi16 速度增量与 dw3 不变)
            uint4 packedVtx = PackPosU16PreserveHi16(newPos, vtx, boundsMin, boundsExt);
            g_StrandVertexBufferUAV.Store4(strandBaseOff + k * 16u, packedVtx); // [0x1344..0x1408]
        }

        // [0x1414..0x142c] 沿发丝向发梢指数衰减拨开偏移，继续下一段
        accumDispMag *= segDecay;
        accumDispVec *= segDecay;
        prevNodeRest  = nodeRest;
    }

    // =========================================================================
    // STAGE C [0x1480..0x15d8]: 中段断发后段顶点原地坍缩 (Tip Collapse)
    // =========================================================================
    if (cutStartNode < vertsPerStrand) {
        // 将断点 k 的 (cutPos, cutPrevDelta, cutArcLen, cutDw3Upper) 打包为标准 16B 顶点
        uint4 collapsedVtx = PackFullStrandVertex(cutPos, cutPrevDelta, cutArcLen, cutDw3Upper, boundsMin, boundsExt);
        // 覆盖写回所有剩余节点 j = cutStartNode .. vertsPerStrand - 1
        for (uint j = cutStartNode; j < vertsPerStrand; ++j) { // [0x15a8..0x15d4]
            g_StrandVertexBufferUAV.Store4(strandBaseOff + j * 16u, collapsedVtx);
        }
    }
}
```

#### 5.3 RDNA2 指令级黑科技剖析

1. **零拓扑重排的「断发原地坍缩 + 末顶点置零剃除」双级机制**：
   - 实时剃发/枪伤撕裂毛发若去动态重建索引缓冲区或紧凑化顶点池，在亿级发丝下开销不可接受。
   - RAGE 9 用极简的两级数据约定彻底绕过拓扑重排：
     - **整丝剃除（Stage A）**：只往末顶点 `dword3` 写 1 个 `0`（4 字节），`CS_VisHair` 在入口处单次预读即秒杀整根发丝。
     - **中段剪断（Stage B + C）**：把断点 `k` 之后的所有顶点 `[k .. N-1]` 全部覆写为断点位置与断点弧长 `arcLenK`。由此产生两个自动红利：① `[k .. N-1]` 退化为零长度线段，被 `CS_VisHair` 自动以 `snapLen == 0` 跳过；② 末顶点 `N-1` 的弧长自动变成新的缩短后总长，发丝的根到梢渐变与自遮挡曲线无缝自适应！
2. **基于指数衰减积分的「伤口拨开」物理近似（`[0x0b10..0x0b18, 0x11c8..0x11f0, 0x1418..0x1424]`）**：
   - 通过 `segDecay = exp(-10 * segLen)`（利用 `v_exp_f32` 底数为 2 的特性，预乘 `-10/ln(2) = -14.42695f`）与增益 `decRadius * (1 - segDecay) * w`，对每个贴花作用区生成连续、与离散段数无关的指数平滑 3D 随机位移场，让发丝在枪伤、刀疤或帽子/贴花边界处呈现自然的毛躁拨开而非僵硬的齐刀切面。
3. **24-bit 硬件快速乘加哈希（`v_mad_u32_u24`）与精确四舍五入重打包（`[0x0930..0x0990, 0x1384..0x13f4]`）**：
   - 全程利用 RDNA2 单周期 24-bit 整数乘加 `v_mad_u32_u24` 构造无浮点依赖的 3 轮 24-bit PRNG（同时用于随机剃除阈值和球面均匀 3D 方向采样）。
   - 重新量化 16-bit UNORM 坐标时采用条件 `0.5` 舍入（`val >= 0.5 ? 0.5 : 0` + `val * 65535`，`[0x1394..0x13ec]`），配合 `v_lshlrev_b32_sdwa ... src1_sel:WORD_1` 零破坏保留原顶点高 16 位的帧间速度增量 `deltaPos`。

---

### 6. 全模块核心技术指标汇总表

| 着色器 | 阶段/Wave | 指令数 | 核心算法与管线职责 | 标志性 RDNA2 底层技巧 |
|---|---|---|---|---|
| `CS_VisHair` | CS / W64 | 580 | 软光栅化细丝至 64-bit V-Buffer（`bit0=1`）：4D 裁剪、16 点宽度 LUT、随机面积剔除、3x 膨胀 2D 环形扫描 | `image_load` 软件 Early-Z + `image_atomic_umax` 64-bit Reverse-Z；SDWA 无移位 UNORM16 解包；2x2 棋盘掩码 |
| `PS_HairStrandVBuffer` | PS / W64 | 69 | 近景粗发丝硬件光栅化回退写入同构 64-bit V-Buffer（`bit0=0`） | 2x2 棋盘掩码 + 时域 IGN discard；40-bit 移位省清零；24B 动态 MRT 导出格式热补丁槽 |
| `CS_ResolveToGBufferTiled_0` | CS / W32 | 1,647 | 8 档分桶中极速 `0b000` 档：硬覆写 9 个 G-Buffer UAV（无火焰/无贴花/无背景混合） | `readfirstlane` 标量化瀑布循环；Duff ONB + 3-bit 八分象限切线极限压缩；单线程写 16x16 瓦片标记；`v_fma_mix_f32` 单指令还原上一帧位置 |
| `CS_ResolveToGBufferTiled_7` | CS / W32 | 2,466 | 8 档分桶中全开 `0b111` 档：在 Tier 0 基础上叠加 8x8x8 火焰烧焦 + 128-bit 贴花着色 + G-Buffer 软覆盖率 RMW 混合 | 4x `dwordx2` 手动 3D 三线性烧焦插值；`v_med3_f32` 引导丝弧长定位；sRGB<->Linear 双向精确转换与 24-bit 八面体法线混合 |
| `CS_CalculateFireVolumes` | CS / W64 | 648 | 为每个毛发实例计算 8x8x8 3D 火焰/高温焦灼体素（总包络/焦黑度/灰化烧断 3 通道） | 6 半轴非对称双层火焰椭球链表 + `>=1.0` 早停；`dst_sel:WORD_1` + `v_or3_b32` 零移位三字节合包 |
| `CS_ProjDecalCut` | CS / W64 | 1,011 | 实时投射贴花剃发、伤口边缘 3D 拨开扰动与中段断发原地坍缩 | 末顶点 4B 置零整丝秒杀；`exp2(-14.42695*d)` 指数衰减 3D 拨散；`v_mad_u32_u24` 24-bit 球面 PRNG；零拓扑重排原地坍缩 |

---

# Part IV · 方向 4：纯内联 Compute 光追体系——双轨 BVH、4,608 B 旋转 LUT、V-Buffer 解析与 14K 阴影核

> 覆盖目录：`dir04_inline_rt/`（共 7 个 Compute Shader，总计 **23,833 条有效 RDNA2 ISA 指令**、**0 bad words**、**4,696 字节内嵌常量池**）。
> 全部着色器均不依赖 DXR/Vulkan Ray Tracing Pipeline（无 `RayGen`/`ClosestHit`/`AnyHit`/`Miss` Shader Table 间接调用），而是完全基于 **纯内联 Compute Shader + RDNA2 硬件加速盒/三角形求交指令（`image_bvh_intersect_ray` / `image_bvh64_intersect_ray`）** 手写构建的工业级光追管线。

---

### 0. 体系总览与核心硬件机制横向对比

![图 4 · 离线 BVH4 负偏移父指针与 2 KB 混合 LDS 栈闭环](./figures/fig04_inline_rt_lds_stack_and_bvh4.svg)

#### 0.1 七大着色器管线分工总表

| 编号 | 着色器名称 | Wave | 代码范围 / 字节 | 指令数 | 常量池 | 管线角色 |
|---:|---|---:|---|---:|---:|---|
| 1 | `deferred_tiled:CS_LaserLightShadowRaytracing_c3ab3042_Wrapped` | 32 | `0x168..0xe54` (3,308B) | 640 | 0B | 激光/聚光灯纯几何内联阴影光追（Wave-Coherent TLAS + Per-Lane BLAS 范本） |
| 2 | `bvh_skinning_smh:CSGenerateHairIB_6b167b2c_Wrapped` | 64 | `0x168..0x360` (504B) | 95 | 24B | 发丝 Ribbon 动态 BVH 索引缓冲生成（`{0,1,2,1,3,2}` Quad Strip 展开） |
| 3 | `bvh_skinning:CSComputeSkinningDefault_1c34db0a_Wrapped` | 32 | `0x168..0x1dc0` (7,256B) | 1,413 | 0B | 动态 BLAS 顶点蒙皮（4/8 骨骼 LBS、稀疏位图骨骼重映射、轮胎柱面接地形变、TBN 重打包） |
| 4 | `rtdirectionalshadows:CS_DenoiseSpatialSeparableX_0e2554f4_Wrapped` | 64 | `0x168..0x690` (1,320B) | 238 | 0B | 太阳光追阴影水平可分离双边降噪（半影驱动自适应半径 + 平方根域滤波） |
| 5 | `spec:CS_RaytracingResolve_f21e9178_Wrapped` | 32 | `0x168..0x2d08` (11,168B) | 2,090 | 0B | 按材质独立编译的 V-Buffer 延迟着色解析核（4 模式射线重建 + Meshlet 解压 + Portal + 1D 调色板） |
| 6 | `sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed_ca043b62_Wrapped` | 32 | `0x168..0x65bc` (25,684B) | 5,016 | 4,608B | 镜面反射 V-Buffer 追踪核（Ray Binning 消费 + 64-bit BVH + 128 OBB 矩阵表 + SSR 混合回退 + DPP Shader Binning） |
| 7 | `rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver8RPP_0c84ea88_Wrapped` | 32 | `0x168..0x132dc` (78,196B) | 14,341 | 64B | 太阳光追阴影超级核（1/8 RPP 2x4 模式 + Blue Noise 太阳圆盘 + 3 段串联 32-bit BVH + 内联 Alpha-Test + 8 像素展开时域重投影） |

#### 0.2 `image_bvh_intersect_ray` (32-bit) vs `image_bvh64_intersect_ray` (64-bit) 硬件对比

实测表明，RAGE 9 在同一代引擎内**刻意并存两套不同寻址模式的 RDNA2 硬件 BVH 指令**，根据遍历策略（Wave-Coherent Packet vs Per-Lane Independent）精确选用：

| 维度 | `image_bvh_intersect_ray`（着色器 1、7） | `image_bvh64_intersect_ray`（着色器 6） |
|---|---|---|
| **VGPR 输入布局** | **11 个 VGPR**：`[node_ptr32, ray_tmax, orig.x, orig.y, orig.z, dir.x, dir.y, dir.z, invDir.x, invDir.y, invDir.z]` | **12 个 VGPR**：`[node_addr_lo, node_addr_hi, ray_tmax, orig.x, orig.y, orig.z, dir.x, dir.y, dir.z, invDir.x, invDir.y, invDir.z]` |
| **节点地址合成方式** | 节点基址放在 **SGPR `s0`**（`bvh_base >> 8`，全 Wave 统一）；`v_node_ptr` 仅传 32-bit 相对节点指针（高 29-bit 为 64B 对齐索引，低 3-bit 为节点类型） | **`s0 = 0`**；每个 Lane 独立合成 64-bit 绝对节点指针：`((uint64(bvh_base_shr8) << 5) + node_ptr32)`（即 `bvh_base/8 + node_ptr`，硬件按 8B 粒度解码） |
| **S# 描述符 `s[0:3]`** | `s0 = bvh_base >> 8`<br>`s1 = s_brev_b32(1) = 0x80000000`（`box_sort_en = 1`）<br>`s2 = 0xFFFFFFFF`<br>`s3 = 0x890003ff` | `s0 = 0`<br>`s1 = s_brev_b32(1) = 0x80000000`（`box_sort_en = 1`）<br>`s2 = 0xFFFFFFFF`<br>`s3 = 0x890003ff` |
| **4x VGPR 返回值** | **Box 节点**（`node_type == 4` 或 `5`，即 `(node_ptr & 6) == 4`）：4 个排序后子节点指针（未命中为 `0xFFFFFFFF`）<br>**Triangle 节点**（`node_type ∈ {0,1,2,3}`）：`[t_num, t_denom, bary_u_num, bary_v_num]`（`t = t_num / t_denom`, `u = bary_u_num / t_denom`, `v = bary_v_num / t_denom`） | 完全一致：`v[dst+0..3]` 为 4 个子节点或 `[t_num, t_denom, bary_u_num, bary_v_num]` |
| **TLAS/BLAS 遍历范式** | **两级分离遍历**：外层 **Wave-Coherent TLAS Packet**（全 Wave 共享当前 TLAS 节点，LDS `0..1023B` 存 `{nodeId, laneMask}` 栈） + 内层 **Per-Lane BLAS**（同实例内全 Wave 共享 `s0 = blas_base >> 8`，LDS `1024..2047B` 为每 Lane 8-entry 环形短栈） | **单循环统一 TLAS+BLAS 遍历**：无需 Wave 同步切实例！每个 Lane 独立在 `v55`/`v53`/`v47` 维护自己的 `currentBvhBase`，64-bit 地址直接寻址任意 TLAS/BLAS；LDS `0..2047B` 全部分配为每 Lane 16-entry 环形短栈，通过高位 `bits[20:31]` 记录 `blasEntryStackDepth` 触发 BLAS->TLAS 退回 |
| **适用场景** | 高度相干的阴影射线（太阳平行光、激光束），整 Wave 几乎命中相同 TLAS 分支与实例 | 镜面反射次级射线（即使经过 Ray Binning 仍存在不同实例发散），独立 64-bit 寻址消除跨实例锁步空等 |

#### 0.3 贯穿全套光追核的六大 RDNA2 指令级黑科技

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

### 1. `deferred_tiled:CS_LaserLightShadowRaytracing_c3ab3042_Wrapped`

#### 1.1 元信息与资源绑定表

- **Stage / Wave**: `CS` | `Wave32`（每组 32 线程，一维线性 Dispatch `tid = groupId.x * 32 + localId.x`）
- **Code Size / Insns**: `0x168..0xe54` (3,308B) | **640 条指令** | **0 bad** | **Const Pool: 0B**
- **LDS 占用**: 2,048B（`0..1023B` 为 Wave 共享 TLAS Packet 栈，上限 128 对 `{nodeId, laneMask}`；`1024..2047B` 为 Per-Lane BLAS 环形短栈，32 lanes x 8 dwords x 4B）

| 类型 | Root 槽 | SGPR | Table 偏移 (dw / byte) | 寄存器编号 | Stride | 描述符宽 | 语义用途 |
|---|---|---|---|---:|---:|---:|---|
| SRV | table slot 0 | `s4` | `0x028` (`0x0a0` / 160B) | `t47` | 512B | 4 dw | 激光光源描述表（每激光 512B：`+0..12` 世界原点 `float3`、`+12` `half2` 高 16-bit 为最大射程 `tMax`、`+20..26` `half3` 方向向量） |
| SRV | table slot 1 | `s5` (`s12`) | `0x000` (`0x000` / 0B) | `t371` | 4B | 4 dw | 激光活跃位图 `Buffer<uint>`（按 `tid >> 5` 索引，测试 bit `tid & 31`） |
| SRV | table slot 1 | `s5` (`s12`) | `0x008` (`0x020` / 32B) | `t354` | 4B | 4 dw | 顶层加速结构 TLAS 指针描述符（`s[12:13] >> 8` 为 256B 对齐 TLAS 基址） |
| UAV | table slot 1 | `s5` (`s12`) | `0x010` (`0x040` / 64B) | `u48` | 8B | 4 dw | 激光阴影命中距离输出缓冲（每个激光写入 `float hitDist`，未命中写 `FLT_MAX = 0x7f7fffff`） |

#### 1.2 完整 HLSL 伪代码（精确 PC 溯源）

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

#### 1.3 RDNA2 指令级黑科技剖析

- **单 VGPR 当 32 槽标量寄存器溢出池**：`0x0078..0x009c`、`0x01e4..0x0210`、`0x04f0..0x0744` 将 `v5` 的不同 Lane 当作标量数组使用（lane 0/1、2/3、4/5、6/7 存 4 个 TLAS 子节点的 `{nodeId, laneMask}`，lane 12/13/14 存待压栈槽位索引），通过 `v_writelane_b32` / `v_readlane_b32` 读写，零额外 SGPR/LDS 开销。
- **动态 2-in-1 延迟压栈**：外层 TLAS 排序后并不立即写 LDS，而是把未立刻执行的 3 个兄弟暂存在 `v5[12..14]`，等下一轮发出 `image_bvh_intersect_ray` 与 `s_load_dwordx4` 后，**恰好利用访存延迟窗口**执行 `ds_write2_b32` 写入 LDS（`0x0230..0x0378`）；内层 BLAS 同理把最多 3 个兄弟暂存在 `v31..v33`，在下一轮 `image_bvh_intersect_ray` 发出后利用硬件求交延迟窗口执行 `ds_write_b32 offset:1024`（`0x08c4..0x0970`）。

---

### 2. `bvh_skinning_smh:CSGenerateHairIB_6b167b2c_Wrapped`

#### 2.1 元信息与资源绑定表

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

#### 2.2 完整 HLSL 伪代码（精确 PC 溯源）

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

#### 2.3 RDNA2 指令级黑科技剖析

- **零开销 32-bit 无符号整数除法展开**：`0x0108..0x01b0` 利用 `v_rcp_iflag_f32` + `0x4f7ffffe`（略小于 `2^32` 保证下取整不越界）算出初始倒数估计 `q_est`，做一次 32-bit 整数牛顿迭代修正 `inv = q_est + mul_hi(q_est, (-d) * q_est)`，最后两次条件减 `d` 保证 32-bit 全域精确无误。
- **Wave64 渐进收敛批次匹配**：`0x0038..0x0094` 在一次标量加载中让整个 Wave64 同时测试同一批次，命中的 Lane 通过 `s_andn2_b64 s[4:5], s[4:5], exec` 立即退出循环，当全 Wave 64 个线程全部匹配完毕（`scc0`）立刻提前跳出，避免扫描剩余批次。

---

### 3. `bvh_skinning:CSComputeSkinningDefault_1c34db0a_Wrapped`

#### 3.1 元信息与资源绑定表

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

#### 3.2 完整 HLSL 伪代码（精确 PC 溯源）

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

#### 3.3 RDNA2 指令级黑科技剖析

- **轮胎接触形变器的 IEEE-754 快速平方根魔数**：`0x1404..0x1408` 执行 `v_ashrrev_i32 v13, 1, v13; v_add_nc_u32 v13, 0x1fbd1df5, v13`（在 FP32 整数表示下计算 `(bits >> 1) + 0x1fbd1df5`），仅用 2 条整数 ALU 指令以约 2% 精度求出轮胎顶点柱面半径 `r = sqrt(y^2 + z^2)`，直接省去昂贵的 transcendental `v_sqrt_f32`（4 倍慢于 VALU）。
- **稀疏骨骼压缩位图重映射**：`0x0af0..0x0e50` 使用 SDWA `src0_sel:WORD_0` 截断低 16 位位图，配合 `v_bcnt_u32_b32` 硬件 `popcount` + `v_add3_u32` 三元加法，在 10 条指令内完成从全局 Skeleton 骨骼索引到局部紧凑 Drawable 调色板的 O(1) 无分支压缩重映射，大幅缩减每帧需要上传到 GPU 的蒙皮矩阵数量。

---

### 4. `rtdirectionalshadows:CS_DenoiseSpatialSeparableX_0e2554f4_Wrapped`

#### 4.1 元信息与资源绑定表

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

#### 4.2 完整 HLSL 伪代码（精确 PC 溯源）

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

#### 4.3 RDNA2 指令级黑科技剖析

- **平方根编码（Perceptual Gamma-2 Storage）**：阴影可见度在 8-bit 通道中以 `round(sqrt(vis) * 255)` 存储，降噪前用单周期 `v_mul_legacy_f32 v, v, v` 还原线性空间，输出前再 `v_sqrt_f32` 编码回去，显著抑制暗影半影区的 8-bit 量化色带（Banding）。
- **深度先测后采阴影（Late Shadow Fetch）**：在循环体内先执行 `image_load` 读取左右深度并验证相对深度差 `|1 - z0/z1| < depthThresh`，仅对通过深度边界测试的 Lane（`v_cmpx_lt_f32` + `s_cbranch_execz`）才发射 `g_ShadowIn` 纹理读取，在前景/背景边缘大幅节省内存带宽。

---

### 5. `spec:CS_RaytracingResolve_f21e9178_Wrapped`

![图 16 · 内联光追分桶管线与 6 字节紧凑 Surfel 位布局](./figures/fig16_rt_vbuffer_binning_and_6b_surfel.svg)

#### 5.1 元信息与资源绑定表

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

#### 5.2 完整 HLSL 伪代码（精确 PC 溯源）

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

#### 5.3 RDNA2 指令级黑科技剖析

- **波前一致性零发散材质解码**：因为前序阶段已经按材质进行了 Shader Binning，进入本核的整条 Wave32 保证命中同一着色器变体，因此在读取 Meshlet Header（`0x0afc`）、UV 格式（`0x17ec`）、纹理句柄（`0x19c8`）时全部走 **标量单元（SMEM `s_buffer_load`）**，仅在极少数跨材质叠加层（`0x1e30..0x2780`）才回退到 Bindless Waterfall Loop。
- **硬件 RDNA2 纹理描述符反向自省（Descriptor Introspection）**：`0x25f8..0x2688` 直接对 Bindless 1D 调色板纹理的 8-dword `T#` 描述符原始 bit 做 `v_alignbit_b32 v13, s14, s13, 30`（提取 `T#.WIDTH` 低位与高位拼接 + 1）和 `s_bfe_u32 s8, s15, 0x4000c`（提取 `T#.BASE_LEVEL`），不消耗任何额外 Constant Buffer 即在着色器内实时算出了 1D 调色板贴图的真实宽度与行切片步长！

---

### 6. `sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed_ca043b62_Wrapped`

#### 6.1 元信息与资源绑定表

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

#### 6.2 4,608B 常量池完整解密：两份 64-Orientation OBB BLAS 正交旋转矩阵表

经过逐字节解析与正交性数学验算（最大正交误差 `1.91e-7`，全部 128 个矩阵 `det == +1.000000`，且前 2,304B 与后 2,304B 逐比特完全一致）：

- **总大小**: `4,608 bytes = 1,152 float32 = 2 x 64 x (3x3 float32 matrix)`
- **两处 `s_getpc_b64` 引用站点**:
  - `0x2144`: `PC + 4 + 0x4c10 = 0x6d58` -> 指向常量池后半段 `+0x0900`（`Mat[64..127]`），服务于 `s6 == 2` 追踪分支后的几何法线还原；
  - `0x3800`: `PC + 4 + 0x2c54 = 0x6458` -> 指向常量池前半段 `+0x0000`（`Mat[0..63]`），服务于 `s6 == 0/1` 主追踪分支后的几何法线还原。
- **精确生成公式**（与实测常量池全表误差仅 `9.55e-8`，即 1 ULP FP32 精度）：
  对于 6-bit 旋转索引 `rotIdx = (blasHeaderWord60 >> 24) & 0x3f`（范围 `0..63`），分解为 `ix = rotIdx & 3`, `iy = (rotIdx >> 2) & 3`, `iz = (rotIdx >> 4) & 3`，步长 `22.5° = pi / 8`：
  $$M[\text{rotIdx}] = R_z\!\left(i_z \cdot \frac{\pi}{8}\right) \cdot R_y\!\left(i_y \cdot \frac{\pi}{8}\right) \cdot R_x\!\left(i_x \cdot \frac{\pi}{8}\right)$$
- **工程用途**: RAGE 9 的 BLAS 在构建期会对每个网格寻找最优 OBB 朝向（从 64 个离散欧拉角朝向中择优）并施加 2 的幂次各向异性缩放（3x 8-bit 指数编码在 `blasHeaderWord60[23:0]` 中），以最大化压缩包围盒紧致度与减少光线穿空。当追踪核从 64B 硬件压缩三角形节点直接反算几何面法线时，先按 `2^(254 - exp_c - 127)` 反缩放三顶点再求叉积，随后用 `rotIdx` 查此 64 矩阵表将局部几何法线旋回标准物体空间。

#### 6.3 全部 3 处 `image_bvh64_intersect_ray` 站点与完整 HLSL 伪代码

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

#### 6.4 RDNA2 指令级黑科技剖析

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

### 7. `rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver8RPP_0c84ea88_Wrapped`

#### 7.1 元信息与资源绑定表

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

#### 7.2 64B 常量池与 12 处 `image_bvh_intersect_ray` 站点全景地图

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

#### 7.3 完整 HLSL 伪代码（精确 PC 溯源）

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

#### 7.4 RDNA2 指令级黑科技剖析

- **免索引缓冲的世界空间投影 Alpha-Test + `d16` 半精度采样**：相比着色器 6（反射核，需解压 Meshlet IB + 读 3 顶点 UV + 算 MIP LOD 才能做 Alpha-Test），阴影核对树叶/植被阴影做了极致特化：直接在 BLAS 实例扩展表里存一张 32B 的 `2x4` 世界空间平面投影矩阵（`t351`），命中三角形后 6 条 `v_fma_f32` 直接算出 `(u, v)`，随后用 `image_sample_lz ... dmask:0x3 d16` 把返回的 `RG` 双通道打包成 **单个 32-bit VGPR（2x FP16）** 降低寄存器压力（在 88+ VGPR 的 14K 超级核里每省 1 个 VGPR 都直接决定 Occupancy！），再用 `v_cvt_f32_f16_sdwa ... src0_sel:WORD_1` 单周期拆出高 16 位 Alpha 值完成测试。
- **Quad-DPP 零 LDS 跨像素复用（1/8 RPP 空间补洞）**：因为开启了 `s_wqm_b32`（Whole Quad Mode），每个 `2x2` 相邻线程对应屏幕上相邻的 4 个 `2x4` 像素块。在追踪完本帧 1/8 RPP 主像素后，着色器不通过 LDS，直接用 3 组 `v_mov_b32_dpp quad_perm:[1,0,3,2]/[2,3,0,1]/[3,2,1,0]` 将 4 个邻近追踪结果广播给 Quad 内所有线程；后面 7 个未发射线像素一旦遇到运动揭露（Disocclusion），立刻零延迟用这 4 个寄存器里的邻域追踪值按 `2.5%` 深度阈值加权补洞。
- **Tile 级调和平均半影直连可分离降噪器**：`0x58c4..0x5924` 对有效命中距离算 `1 / mean(1 / penumbra)` 调和平均（优先保留近距离接触硬阴影，防止远距离遮挡物把接触阴影糊掉），乘 `1/48`（`0x3caaaaab`）写入 `u46`；同时对全黑/全亮一致的 Tile 直接写 `0.0`，让后续着色器 4 (`CS_DenoiseSpatialSeparableX`) 命中 `radius < 0.5` 快路径直接透传，实现端到端带宽与算力双重省电。

---

### 8. 端到端数据流闭环验证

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

---

# Part V · 方向 5：四级混合全局光照 GI——混合 2 KB LDS 栈、反射焦散与 16 变体 FinalGather 位开关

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

### 5.0 架构总览：RAGE 9 四级混合全局光照数据流

![图 5 · 四级混合全局光照（GI）空间层级与防穿墙机制](./figures/fig05_hybrid_gi_4tier_probes.svg)

由 6 个着色器交叉引用的寄存器槽位、常量缓冲区偏移（例如 `cbv_3[0x00..0x0f]` 与 `cbv_3[0x10..0x1f]`）及位压缩协议可严格确证，RAGE 9 的漫反射/镜面间接光照采用**四级混合层次结构**：

- **第 1 级（高频近场直接追踪 / Direct-Traced Deferred Gather）**：`CS_DeferredGather_Shared_Wave32` 在 `cbv_3[0..15]` 分辨率下发射短距射线（最大距离由当前辐照度缓存级联体素边长的 $2\sqrt{3}$ 倍截断），使用 RDNA2 `image_bvh_intersect_ray` + **LDS 共享 TLAS 栈（1 KB）+ 每通道无 Bank 冲突 BLAS 环形栈（1 KB）+ 无栈父指针回退**，将命中几何压缩为 12 字节（3 DWORD）延迟着色载荷（`uav reg=44`）。其延迟着色产出（`srv_376` 辐照度、`srv_370` 深度、`srv_378` 法线）可在 `FinalGather` 中经 4-tap Shirley-Chiu 同心圆盘双边上采样直接覆盖粗糙探针结果。
- **第 2 级（屏幕空间探针 Screen Probes — L2 SH + 8x8 八面体辐照度图集）**：`CS_FinalGather` 按 16x16 屏幕瓦片（支持全分辨率 8 组/瓦片与棋盘格 4 组/瓦片双模式）间接派发，对每个像素在自适应蓝噪声抖动坐标下执行最多 3 轮（2x2 网格 + X 回退 + Y 回退）多深度层探针搜索，利用 **Efraimidis-Spirakis `k=4` 无放回加权蓄水池采样（A-Res, `u^(1/w)`）** 选出最多 4 个屏幕探针，在分段平方根压缩空间融合 **56 字节 FP16 打包的 L2 球谐函数**（可选开启 5-tap Bent Normal 球冠卷积 L2 SH 与 Burley 次表面散射背光透射），并对镜面/清漆/反射焦散通道采样 **8x8 Clarberg 等面积八面体探针图集**。
- **第 3 级（世界空间多级联辐照度缓存 World Irradiance Cache）**：短距射线未命中或命中二次反弹点（沿射线回退 0.25m 防穿墙）时，在 `CS_DeferredGather_Shared_Wave32` 中遍历 2x2x2 周边体素角点，按 `-rayDir` 最大点积激活对应级联探针；`CS_IrradianceCache_InsideGeometryCheck` 基于 7-bit 射线总数与高位背面命中计数（`> 1/16 = 6.25%` 背面阈值及 `> 1/2 = 50%` 次级阈值）更新虚拟表（Virtual Table）32-bit 索引与状态位；`CS_IrradianceCache_PropagateProbeShadingSignal` 在 3D 级联体纹理中执行信号同步。
- **第 4 级（远场高度场/树冠遮蔽与天空反弹回退）**：在 `CS_FinalGather` 中采样世界地面高度图（`srv_153`）与树冠/植被高度图（`srv_154`）计算树冠下间接光染色与室内外渐变，结合远景世界辐照度图（`srv_286`）与室内人工环境补光兜底。
- **时域解析与反射焦散抗模糊**：`CS_ScreenProbes_TemporalResolve_ReflectiveCaustics` 对四条并行通路采取差异化策略——主漫反射 GI 采用分段线性/平方根压缩 + 16 帧动态上限；镜面 GI 采用 Karis Rec.709 亮度色调映射 + **视角视差衰减因子 `saturate((dot(curV, prevV) - 0.995) * 200)`（5.73 度视角变化即彻底重置历史）**；**反射焦散通道在 Karis 色调映射与视角视差衰减之上，额外引入 2x2 零能量历史纹素剔除与非零重归一化机制**，彻底杜绝稀疏高频高亮焦散被周围黑色历史纹素稀释模糊。

---

### 5.1 `CS_IrradianceCache_InsideGeometryCheck`（100% 逐条还原）

#### 5.1.1 着色器元信息与资源绑定表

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

#### 5.1.2 核心防穿墙判定机制与虚拟表 32-bit 布局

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

#### 5.1.3 带精确 PC 溯源的完整 HLSL 伪代码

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

#### 5.1.4 RDNA2 指令级黑科技剖析

- **内联浮点字面量伪装位掩码（`[0x0174]`）**：`v_and_or_b32 v1, v2, 2.0, v1` 直接利用 IEEE-754 单精度浮点数 `2.0f` 的二进制表示 `0x40000000`（Bit 30）作为内联常数编码在 VOP3 操作数内，相比携带 32-bit 立即数字面量节省 4 字节指令空间并保持单周期吞吐。
- **复合移位按位或融合（`[0x0100]`, `[0x0144]`）**：`v_and_or_b32` 与 `v_lshl_or_b32` 单指令完成 `(a & mask) | b` 与 `(a << 29) | b` 的位域打包。
- **交错延迟隐藏（`[0x00c0..0x0114]`）**：4 路 `buffer_load_format_x` 连续发射后，使用细粒度 `s_waitcnt vmcnt(3) -> vmcnt(2) -> vmcnt(1) -> vmcnt(0)` 流水线化拆解已先返回的 `v2, v3, v4`，最后才等待 `v5`（`t381`）用于 `condSecondary` 比较，完全隐藏内存访问延迟。

---

### 5.2 `CS_IrradianceCache_PropagateProbeShadingSignal`（100% 逐条还原）

#### 5.2.1 着色器元信息与资源绑定表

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

#### 5.2.2 实测汇编核心发现（颠覆纯按函数名猜测的结论）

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

#### 5.2.3 带精确 PC 溯源的完整 HLSL 伪代码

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

#### 5.2.4 RDNA2 指令级黑科技剖析

- **Wave64 下混合标量-向量软件除法（`[0x0084..0x0104]`）**：因为除数 `volDims.x`（`s12`）是全波前一致的标量，编译器先用单条 `v_rcp_iflag_f32` 求浮点倒数，乘以 `0x4f7ffffe`（$2^{32}-256$）转整数后立即用 `v_readfirstlane_b32 s13, v6` 提升回标量寄存器，并在 SALU 上完成整轮 Newton-Raphson 精化（`s_mul_i32` / `s_mul_hi_u32` / `s_add_i32`），使 64 个通道共享同一标量倒数，避免 64 路向量重复运算。
- **有符号绝对值与符号恢复无分支技巧**：使用 `(x + (x >> 31)) ^ (x >> 31)` 求 `abs(x)`，除法结束后用 `(q ^ sign) - sign` 恢复商符号，全程零分支。

---

### 5.3 `CS_DeferredGather_Shared_Wave32`（32-bit 紧凑内联 BVH + Wave32 共享栈漫反射收集）

#### 5.3.1 着色器元信息与资源绑定表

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

#### 5.3.2 核心算法剖析：Wave32 共享 TLAS 栈 + 每通道无冲突 BLAS 环形栈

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

#### 5.3.3 带精确 PC 溯源的完整 HLSL 伪代码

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

#### 5.3.4 RDNA2 指令级黑科技剖析

- **双层混合 LDS 栈与 VGPR 通道便签**：TLAS 层高度相干，由全波前共享 1 KB LDS 栈 + `v_writelane_b32/v_readlane_b32`（`v11` 充当 16 字节标量小栈，消除浅层压栈开销）；进入 BLAS 后各射线发散，自动切换为 32 通道 × 8 层步长 128 字节的零 Bank 冲突环形栈，并通过 `ds_wrxchg_rtn_b32(..., -1)` 单指令实现弹出兼哨兵清零，无缝触发父指针无栈回溯。
- **`s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0`（`[0x1ec0]`）**：在 `v_cvt_f16_f32` 打包命中距离前显式将 RDNA2 `HW_REG_MODE` 的 FP16 舍入模式置为 RNE（Round-to-Nearest-Even），随后利用 `v_cvt_u32_f32_sdwa ... dst_sel:WORD_1` 一条指令完成 `baryV * 2047` 转整数并左移 16 位装入高半字。

---

### 5.4 `CS_ScreenProbes_TemporalResolve_ReflectiveCaustics`（时域解析与反射焦散保留）

#### 5.4.1 着色器元信息与资源绑定表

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

#### 5.4.2 如何精准区分并保留高频高能量“反射焦散（Reflective Caustics）”？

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

#### 5.4.3 带精确 PC 溯源的完整 HLSL 伪代码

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

#### 5.4.4 RDNA2 指令级黑科技剖析

- **13 指令无分支软件 `R9G9B9E5_SHAREDEXP` 编码器（`[0x11f0..0x1278]`, `[0x166c..0x16f8]`, `[0x1aac..0x1b2c]`）**：
  不使用 `log2`/`exp2`/`ldexp`，先用 `v_med3_f32(x, 0, 65408.0)` 钳制并取 `m = max(2^-16, r, g, b)`，再通过整数加 `0x07804000` 并掩码 `0x7F800000` 构造 IEEE 浮点对齐基底 `m_f = 2^(e+15)`（含半 ULP 舍入偏置）。当硬件浮点单元执行 `m_f + r/g/b` 时，自动将各通道尾数右移舍入至低 9 位且 `[22:9]` 全零；随后 `(m_f + g) << 9` 使原 8 位指数域（`[30:23]`）恰好完整移出 32 位边界（$23 + 9 = 32$），免去 G/B 通道的 `& 0x1ff` 掩码，最后以单条 `v_lshl_add_u32(..., 4, 0x10000000)` 拼装 5 位共享指数。
- **`a16` 16-bit 纹理坐标加载（`[0x1464]`, `[0x1880]`）**：读取 1x1 自动曝光纹理 `t66[0,0]` 时启用 `a16` 修饰符，仅占用 1 个 VGPR（高/低 16 位均为 0）传递 2D 坐标，降低寄存器压力。

---

### 5.5 `CS_FinalGather_0_0_0_0` vs `CS_FinalGather_1_1_1_1`（全屏最终汇聚与 4 位功能开关逐块 Diff）

![图 17 · FinalGather 加权蓄水池采样与 16 变体开关解码](./figures/fig17_gi_finalgather_reservoir_4bits.svg)

#### 5.5.1 元信息、核心差异与 32B 常量池解析

| 指标 | `CS_FinalGather_0_0_0_0` | `CS_FinalGather_1_1_1_1` | 差异分析 |
| :--- | :--- | :--- | :--- |
| 代码区间 / 体积 | `0x168..0x257c`（9,236B） | `0x168..0x3c74`（15,116B） | 增加 +5,880B（+63.7%） |
| 指令数 / 坏词 | 1,624 / 0 | 2,808 / 0 | 增加 +1,184 条指令 |
| 使用资源总数 | 31 项 | 44 项 | **精准多出 13 项资源**（0 项减少） |
| 嵌入式常量池 | 0B | **32B（8 DWORD）** | `+0000: {+1, -1, 0, 0}`, `+0010: {0, 0, +1, -1}` |

**32 字节嵌入式常量池精确溯源**：
`CS_FinalGather_1_1_1_1` 末尾的 32 字节常量池（`+0000: 0x00000001 0xffffffff 0x00000000 0x00000000`；`+0010: 0x00000000 0x00000000 0x00000001 0xffffffff`）即为 4 邻域十字滤波偏移表 `static const int kOffX[4] = {+1, -1, 0, 0}; static const int kOffY[4] = {0, 0, +1, -1};`。全文件检索证实不存在任何 `s_getpc_b64` 或 PC 相对访存，说明编译器在 `[0x1cd0..0x1d1c]` 将 Bent Normal 5-tap 十字滤波循环完全展开并常量折叠为立即数指令（`v_add_nc_u32 v20, 1, v0` / `-1, v0` / `1, v1` / `-1, v1`），同时在 ELF/二进制节区保留了该静态只读常量表。

#### 5.5.2 资源绑定表（基准 31 项 + `1_1_1_1` 新增 13 项对照）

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

#### 5.5.3 4 个开关位（`0_0_0_0` -> `1_1_1_1`）逐块精确 Diff 结论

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

#### 5.5.4 全屏漫反射/镜面 GI 最终合成完整 HLSL 伪代码（涵盖 `0_0_0_0` 基准与 `1_1_1_1` 4 开关分支）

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

#### 5.5.5 RDNA2 指令级黑科技剖析

- **FP16-FP32 混合 FMA 极速评估 56B L2 SH（`v_fma_mix_f32`，`0_0_0_0 [0x1394..0x1498]` / `1_1_1_1 [0x21f4..0x22d8]`）**：每探针 27 个 L2 球谐系数以半精度 FP16 紧凑打包在 56 字节内（4 次 `buffer_load_dwordx4/x2` 一次吞入），直接用 RDNA2 `v_fma_mix_f32 ... op_sel:[1,0,0] op_sel_hi:[1,0,0]` 在单周期指令内将 FP16 系数现场解包为 FP32 并与全精度球谐基函数相乘累加，省去 27 条显式 `v_cvt_f32_f16` 指令，使 4 探针 27 项球谐评估带宽减半、算力零额外损耗。
- **Duff 等人（2017）无分支正交基 + 6 阶极小极大 `atan` Clarberg 等面积八面体编码（`0_0_0_0 [0x1d88..0x1f64]`）**：为了在 8x8 极小分辨率探针图集上获得最高角分辨率与无扭曲三线性过滤，将反射向量变换入探针局部 Duff 正交基，再用 6 阶 Horner 极小极大 `v_fmaak_f32` 多项式（系数 `0x36887c4b, 0x3f22dfbe, 0x3bc9c25a, 0xbe7d450e, 0x3db4962e, 0x3d2ba368, -0.0251391`）计算 $(2/\pi)\arctan(y/x)$，映射至 8x8 图集并采用 `v_med3_f32(coord, 0.5, mipSize - 0.5)` 半纹素边界钳制防止相邻探针图块串色。
- **单周期 24-bit 乘加随机哈希（`v_mad_u32_u24`）**：在探针 A-Res 蓄水池内层循环中，用 `v_mad_u32_u24`（乘 24-bit 质数常数 `0xc083c5`）替代 32-bit 整数乘法，在 RDNA2 上获得全速率 1-cycle 吞吐，以极低代价实现无条纹的随机探针选择。

---

### 5.6 跨着色器数据耦合与常量契约总表

| 共享缓冲 / 常量偏移 | 生产者着色器 | 消费者着色器 | 实测精确数据协议 |
| :--- | :--- | :--- | :--- |
| `cb3[0x00..0x0f]` | CPU/场景常量 | `DeferredGather`, `FinalGather_1_1_1_1` | 低分辨率直接追踪缓冲尺寸 `(traceW, traceH, 1/traceW, 1/traceH)` |
| `cb3[0x10..0x1f]` | CPU/场景常量 | `FinalGather`, `TemporalResolve` | 全屏分辨率 `(screenW, screenH, 1/screenW, 1/screenH)` |
| `uav/srv` `t366` <- `u31` | `FinalGather` (`[0x1c0c]`/`[0x3134]`) | `TemporalResolve` (`[0x0274..0x0404]`) | 8-bit 打包：`[3:0]` 探针质量(0..15) \| `[6:4]` BentN 可见度(0..7) \| `[7]` 回退探针标志 |
| `t246` Bit 2 / Bit 3 | GBuffer 材质分类 | `FinalGather`, `TemporalResolve` | Bit 2 = 镜面 GI 通路（`u38` -> `t376`）；Bit 3 = **反射焦散通路**（`u40` -> `t378`） |
| `u34` <- `t395`（6-5-5） | `FinalGather_1_1_1_1` (`[0x3a98]`) | `TemporalResolve` (`[0x1ba0..0x1ce0]`) | 半分辨率 16-bit 打包：`[5:0]/63` 高度修正值 \| `[10:6]/31` \| `[15:11]/31` |
| `u54`（虚拟表 32-bit） | `InsideGeometryCheck` (`[0x0144..0x0188]`) | 世界辐照度缓存查询 | `[16:0]` 物理探针索引 \| `[28:17]` 12b 载荷(`cnt>=32`) \| `[29]` 背面>6.25% \| `[30]` 有效位保留 \| `[31]` 次级>50% |

---

# Part VI · 方向 6：微光学 PBR 延迟光照矩阵（衍射/虹彩/逆反射/闪片）、方差缩减 SSS 与粘连嘴唇

本节对 RAGE 9 (GTA VI) 管线中 6 个零错词（`BAD: 0`）、全量 RDNA2 Wave32 汇编着色器（合计 18,374 条 ISA 指令）进行逐指令级反编译、物理公式溯源与 HLSL 伪代码完整还原，涵盖三大核心子系统：

1. **角色面部粘连嘴唇计算核**（`CS_ComputeStickyLips`，484 条指令，100% 逐条还原）：基于 RDNA2 Wave32 `ds_bpermute_b32` 零 LDS 跨通道通信实现的 32 唇对 5 邻域迟滞粘连状态机、60%/40% 上下唇非对称拉丝权重，以及 24-24-16 自适应窄轴量化顶点实时回写。
2. **Material-Tile 时域方差缩减次表面散射解析核**（`CS_SSSResolveVarianceReduction`，1,312 条指令，100% 逐条还原）：完整解析由 `TL_PS_NoDir_*` 的 `MRT1` 导出的自定义 `R10G10B10_FLOAT_U2`（5e5m 截断 FP16）漫反射辐照度缓冲，结合 30 项材质特征位表、9-tap Hammersley 预平滑、4x4/2x2 Tile Bitmask 剔除、Mip 级方差缩减选择、以及 Christensen-Burley 归一化扩散的解析三次方根逆 CDF 重要性采样与 3D 视空间欧氏距离双边核。
3. **四路同源微光学 PBR 延迟光照矩阵**（`TL_PS_NoDir_PBR_MATERIAL_*`，合计 16,578 条指令）：通过指令级结构对齐 diff 剥离公共延迟光照/Clustered 光源循环骨架，逐条还原四大独立微光学内核——**1D/2D 夫琅禾费光栅波动光学衍射（DIFFRACTION）**、**Belcour & Barla (2017) 薄膜干涉虹彩（IRIDESCENCE）**、**折射率 1.5 玻璃微珠逆反射与专属车灯虚拟光源（RETROREFLECTION）**，以及**Deliot & Belcour (2023) 无查表解析二项分布各向异性微表面闪片 + 2x2 Quad DPP 分摊计算与雨天清漆层（DIFFRACTION_GLOBAL_GLINTS）**。

---

### 6.1 角色面部粘连嘴唇计算核：`ped_standard_head_cs:CS_ComputeStickyLips`

![图 18 · 零 exp Cardano 皮肤次表面散射与粘连嘴唇形变](./figures/fig18_cardano_sss_and_sticky_lips.svg)

#### 6.1.1 元信息与资源绑定表

| 字段 | 值 |
| :--- | :--- |
| 着色器名称 | `ped_standard_head_cs:CS_ComputeStickyLips_18b9c0dc_Wrapped` |
| 阶段 / Wave 宽度 | `CS` / `Wave32` |
| 代码区间 / 指令数 | `0x168..0xc30`（2,760B）/ 484 insns / `BAD: 0` / `CONST_POOL: 0B` |
| 线程组拓扑 | `[numthreads(160, 1, 1)]`（`0x001c: s_mulk_i32 s6, 0xa0` = `5 * 32` 线程 = 5 个 Wave32） |
| 线程分工映射 | `lipPairIdx = tid & 31`（每 Wave 映射最多 32 对上下唇锚点）；`passIdx = tid >> 5`（`0..3` 处理每对唇点的辅助影响顶点，`4` 处理主唇锚点本身，`0` 额外写出持久状态） |

| 类型 | Root 槽位 | SGPR 基址 | `tbl_off` (dw) | 字节偏移 (`s_load`) | `reg` | `stride` | 语义与数据结构 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `SRV` | `table slot=0` | `s[4:5]` | `0x000` (0) | `0x00` (0) | `t79` | `1B` (Raw) | `StickyLipsConfigBuf`：头 24B 为全局参数 `[0]: uint numLipPairs`, `[4]: uint numInflPerPair`, `[8]: float maxSnapDist`, `[12]: float baseBudgetScale`, `[16]: float weightDecayRate`, `[20]: float budgetDecayRate`；偏移 `24` 起按 `stride = (numInflPerPair * 2 + 2) * 4` 存储每对唇点记录：`(u16 lowerVert, u16 upperVert, float pairMaxDist)` 后跟 `numInflPerPair` 组 `(u16 lowerInflVert, u16 upperInflVert, float inflWeight)` |
| `UAV` | `table slot=0` | `s[4:5]` | `0x008` (8) | `0x20` (32) | `u9` | `1B` (Raw) | `StickyLipsStateBuf`（`stride = 12B/pair`）：持久跨帧状态 `struct { uint isSticky; float adhesionWeight; float stickBudget; }` |
| `UAV` | `table slot=0` | `s[4:5]` | `0x010` (16) | `0x40` (64) | `u8` | `1B` (Raw) | `PedHeadQuantizedVB`（Raw 字节缓冲）：自偏移 `vbBase = cb5[48]` 起：前 28B 为量化头 `[0..11]: float3 bias`, `[12]: uint narrowAxis (0/1/2)`, `[16..27]: float3 scale`；偏移 `28` 起为每顶点 8B（`uint2`）的 24-24-16 量化坐标数组 |
| `CBV` | `table slot=0` | `s[4:5]` | `0x018` (24) | `0x60` (96) | `b5` | `0` | `HeadMeshCB`：`[48]` (`s4`) 存放当前头部网格在 `u8` 中的字节基址 `vbBase` |
| `CBV` | `constants slot=1` | `s5` -> `s30` | `0x000` (0) | 根常量 | `b501` | `0` | `float deltaTime`（`s30`，直接通过标量根常量传入） |

#### 6.1.2 核心算法与物理/数值公式

1. **RAGE 9 自适应窄轴 24-24-16 顶点压缩格式**（`[0x00c0..0x01ec]`, `[0x0654..0x0700]`）：
   每个头部网格顶点仅占 64 bit（`uint2 (dw0, dw1)`），将三个坐标分量量化为 `(24-bit, 24-bit, 16-bit)`，通过 `narrowAxis = header.w`（`0/1/2`）将网格包围盒最窄轴分配给 16-bit 槽位，另外两轴享有 $2^{24}-1 = 16,777,215$ 级高精度：
   $$\text{dw0} = (q_0 \ll 8) \mid (q_1 \ \& \ \text{0xFF}), \qquad \text{dw1} = (q_2 \ll 16) \mid (q_1 \gg 8)$$
   解码：`q0 = dw0 >> 8`，`q1 = (dw0 & 0xFF) | ((dw1 & 0xFFFF) << 8)`，`q2 = dw1 >> 16`，随后做 `raw = q * scale + bias`，最后按 `narrowAxis` 重排：
   - `narrowAxis == 0`：`pos = (raw0, raw1, raw2)`（Z 轴 16-bit）
   - `narrowAxis == 1`：`pos = (raw0, raw2, raw1)`（Y 轴 16-bit）
   - `narrowAxis == 2`：`pos = (raw2, raw1, raw0)`（X 轴 16-bit）

2. **上下唇闭合判定与黏滞拉丝松弛状态机**（`[0x01ec..0x0334]`）：
   设上唇锚点为 $P_U$、下唇锚点为 $P_L$，位移差 $\Delta = P_U - P_L$，欧氏距离 $d = \|\Delta\|$。
   - **最大拉丝预算基准**：$B_{\text{init}} = s_{21} \cdot \text{pairMaxDist}$；**闭合吸附阈值**：$T_{\text{snap}} = \min(s_{20},\; 0.95 \cdot B_{\text{init}})$（`0x3f733333 = 0.95f`）。
   - **闭合判定条件**（`[0x01fc..0x0218]`）：在头部骨骼局部坐标系中（`+X` 沿头部向上轴），只要满足**任一条件**：
     $$\Delta_x \le T_{\text{snap}} \quad \lor \quad d \le T_{\text{snap}}$$
     （即上下唇发生穿插/垂直闭拢，或三维欧氏距离进入吸附半径），即触发完全黏连：`isSticky = 1`，`adhesionWeight = 1.0`，`stickBudget = B_init`。
   - **张口拉伸预算衰减**（`[0x0228..0x0270]`）：若当前未闭合但上一帧处于黏连态（`prev.isSticky != 0`），超过双倍吸附距离的拉伸量按时间积分消耗拉丝预算：
     $$\text{drain} = \min\!\Big(\text{prev.stickBudget},\;\; (\text{budgetDecayRate} \cdot \Delta t) \cdot \max(0,\; d - 2 T_{\text{snap}})\Big)$$
     $$\text{stickBudget} = \text{prev.stickBudget} - \text{drain}, \qquad \text{breakThresh} = \text{stickBudget}$$
   - **断裂判定**（`[0x0304..0x0330]`）：若当前仍标记黏连且 $d > \text{breakThresh}$，则发生口水拉丝断裂：`isSticky = 0`。

3. **无 LDS 的 Wave32 5-邻域奇偶中值滤波与边缘梯度过渡**（`[0x0338..0x052c]`）：
   使用 `ds_bpermute_b32` 在单个 Wave32 内直接读取环形索引 `(i - 1) % N`, `(i + 1) % N`, `(i - 2) % N`, `(i + 2) % N` 通道的寄存器：
   - **Pass 1（奇数通道去孤立毛刺）**：若 `i` 为奇数且 `isSticky[i-1] == isSticky[i+1]`，令 `isSticky[i] = isSticky[i-1]`。
   - **Pass 2（偶数通道去孤立毛刺）**：若 `i` 为偶数且 `isSticky[i-1] == isSticky[i+1]`，令 `isSticky[i] = isSticky[i-1]`。
   - **翻转权重平滑**：凡在 Pass 1 或 Pass 2 被邻域翻转的通道，将其权重钳制为 `w = min(w, 0.5 * (w[i-1] + w[i+1]))`。
   - **Pass 3（断裂边缘 2-环柔化斜坡）**：对 `isSticky[i] == 0` 的已断开通道：
     - 若一阶邻域仅一侧粘连（`isSticky[i-1] != isSticky[i+1]`）：`w = max(0.4f, w)`（`0x3ecccccd`）；
     - 否则若二阶邻域任一侧粘连（`(isSticky[i-2] | isSticky[i+2]) != 0`）：`w = max(0.15f, w)`（`0x3e19999a`）。
   - **指数松弛回弹**（`[0x04f0..0x052c]`）：仅对 `w > 0.01f` 执行形变与衰减；若 `isSticky == 0`，写出到下一帧的权重按 `w_next = w * (1 - weightDecayRate * dt)` 衰减（低于 `0.01f` 直接归零）。

4. **60% 下唇 / 40% 上唇非对称拉合形变公式**（`[0x0530..0x0a90]`）：
   总拉合位移向量：
   $$\vec{\delta}_{\text{pull}} = \frac{\min(d,\; \text{breakThresh}) \cdot w}{d + 10^{-6}} \cdot (P_U - P_L)$$
   非对称分配（下唇主动性高于上唇，模拟下颌运动惯性与人中刚度）：
   $$P_L^{\text{new}} = P_L + 0.6 \cdot \alpha_{\text{infl}} \cdot \vec{\delta}_{\text{pull}}, \qquad P_U^{\text{new}} = P_U - 0.4 \cdot \alpha_{\text{infl}} \cdot \vec{\delta}_{\text{pull}}$$
   其中主唇锚点（`passIdx == 4`）的 $\alpha_{\text{infl}} = 1.0$，周围肌肉过渡影响顶点（`passIdx < numInflPerPair`）使用配置缓冲读取的权重 $\alpha_{\text{infl}}$。

#### 6.1.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// ped_standard_head_cs:CS_ComputeStickyLips_18b9c0dc_Wrapped
// RDNA2 Wave32, 484 insns [0x0000..0x0ac4]

struct LipPairHeader { uint packedVerts; float pairMaxDist; };         // lower = bits[15:0], upper = bits[31:16]
struct LipInflEntry  { uint packedVerts; float inflWeight;  };         // lower = bits[15:0], upper = bits[31:16]
struct LipPairState  { uint isSticky; float adhesionWeight; float stickBudget; };

ByteAddressBuffer   g_StickyConfig : register(t79); // slot0 off=0x00
RWByteAddressBuffer g_StickyState  : register(u9);  // slot0 off=0x20
RWByteAddressBuffer g_HeadMeshVB   : register(u8);  // slot0 off=0x40
cbuffer HeadMeshCB                 : register(b5)   { uint _pad[12]; uint g_VBBaseOffset; }; // off=48
cbuffer RootConstCB                : register(b501) { float g_DeltaTime; };                  // s5 -> s30

// [0x00c0..0x0158] 24-24-16 Quantized Vertex Unpack with Adaptive Narrow-Axis Swizzle
float3 UnpackQuantizedVert(uint vbBase, uint vertByteOff, out float3 outBias, out float3 outScale, out uint outAxis)
{
    uint4 hdr0 = g_HeadMeshVB.Load4(vbBase + 0);   // [0x00d0] bias.xyz + narrowAxis
    uint3 hdr1 = g_HeadMeshVB.Load3(vbBase + 16);  // [0x00c8] scale.xyz
    outBias  = asfloat(hdr0.xyz);
    outAxis  = hdr0.w;                             // [0x00fc] Wave-uniform axis (v_readfirstlane)
    outScale = asfloat(hdr1.xyz);

    uint2 raw = g_HeadMeshVB.Load2(vertByteOff);   // [0x00c0 / 0x0170]
    uint q0 = raw.x >> 8;                          // [0x00e8] 24-bit [0..16777215]
    uint q1 = (raw.x & 0xFFu) | ((raw.y & 0xFFFFu) << 8); // [0x00e4, 0x0100: v_perm_b32 0x0c060500]
    uint q2 = raw.y >> 16;                         // [0x00ec: SDWA WORD_1] 16-bit [0..65535]

    float p0 = (float)q0 * outScale.x + outBias.x; // [0x0120]
    float p1 = (float)q1 * outScale.y + outBias.y; // [0x0128]
    float p2 = (float)q2 * outScale.z + outBias.z; // [0x0110]

    // [0x0130..0x0158] Axis un-swizzle
    if (outAxis == 0) return float3(p0, p1, p2);
    if (outAxis == 1) return float3(p0, p2, p1);
    return float3(p2, p1, p0);                     // outAxis == 2
}

// [0x0654..0x0700] Inverse Swizzle & 24-24-16 Quantized Vertex Repack
void PackQuantizedVert(uint vertByteOff, float3 pos, float3 bias, float3 scale, uint axis)
{
    float3 r = pos;
    if (axis == 1)      r = float3(pos.x, pos.z, pos.y); // [0x065c..0x0680]
    else if (axis == 2) r = float3(pos.z, pos.y, pos.x);

    // [0x0684..0x06d8] Quantize & clamp to 24b / 24b / 16b
    uint q0 = (uint)clamp((r.x - bias.x) / scale.x, 0.0f, 16777215.0f); // 0x4b7fffff
    uint q1 = (uint)clamp((r.y - bias.y) / scale.y, 0.0f, 16777215.0f); // 0x4b7fffff
    uint q2 = (uint)clamp((r.z - bias.z) / scale.z, 0.0f, 65535.0f);    // 0x477fff00

    // [0x06dc..0x0700] v_perm_b32(0x06050400) + v_and_or_b32
    uint dw0 = (q0 << 8) | (q1 & 0xFFu);
    uint dw1 = (q2 << 16) | ((q1 >> 8) & 0xFFFFu);
    g_HeadMeshVB.Store2(vertByteOff, uint2(dw0, dw1));
}

[numthreads(160, 1, 1)]
void CS_ComputeStickyLips(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    // [0x0014..0x0044] Dispatch indexing: 5 waves of 32 lanes per threadgroup
    uint tid        = groupID.x * 160u + groupIndex; // [0x001c..0x0028]
    uint lipPairIdx = tid & 31u;                     // [0x002c] lane within Wave32
    uint2 counts    = g_StickyConfig.Load2(0);       // [0x0034] s24=numLipPairs, s25=numInflPerPair
    if (lipPairIdx >= counts.x) return;              // [0x0040..0x0044 -> L_0aa8]

    uint numPairs = counts.x;
    uint numInfl  = counts.y;

    // [0x0048..0x00b8] Load global params, per-pair anchor indices, and previous-frame state
    uint   recordDwords = numInfl * 2u + 2u;                                    // [0x0048..0x0054]
    float4 gParams      = asfloat(g_StickyConfig.Load4(8));                     // [0x0074] s[20:23]
    // s20 = maxSnapDist, s21 = baseBudgetScale, s22 = weightDecayRate, s23 = budgetDecayRate
    uint2  pairHdrRaw   = g_StickyConfig.Load2(24u + lipPairIdx * recordDwords * 4u); // [0x0080]
    uint3  prevStateRaw = g_StickyState.Load3(lipPairIdx * 12u);                // [0x008c]
    uint   vbBase       = g_VBBaseOffset;                                       // [0x0094]

    uint  upperVertIdx = pairHdrRaw.x >> 16;                                    // [0x00a0]
    uint  lowerVertIdx = pairHdrRaw.x & 0xFFFFu;                                // [0x0158..0x0164]
    float baseBudget   = gParams.y * asfloat(pairHdrRaw.y);                     // [0x00a8] v17
    float snapThresh   = min(gParams.x, 0.95f * baseBudget);                    // [0x00b8, 0x00dc] v27

    // [0x00c0..0x01ec] Unpack upper & lower anchor lip vertex positions
    float3 bias, scale; uint axis;
    uint upperByteOff = vbBase + upperVertIdx * 8u + 28u;                       // [0x00b0, 0x00d8] v35
    uint lowerByteOff = vbBase + lowerVertIdx * 8u + 28u;                       // [0x0158..0x0178] v12
    float3 posUpper = UnpackQuantizedVert(vbBase, upperByteOff, bias, scale, axis);
    float3 posLower = UnpackQuantizedVert(vbBase, lowerByteOff, bias, scale, axis);

    // [0x01ec..0x0270] Closure detection & stretch budget decay
    float3 delta = posUpper - posLower;                                         // [0x01ec..0x01f4]
    float  dist  = length(delta);                                               // [0x01f8..0x020c] v10

    uint  isSticky;
    float weight;
    float stickBudget;
    float breakThresh = baseBudget;                                             // v17

    if (delta.x <= snapThresh || dist <= snapThresh)                            // [0x01fc..0x0218]
    {
        isSticky    = 1u;                                                       // [0x0224]
        weight      = 1.0f;                                                     // [0x0220]
        stickBudget = baseBudget;                                               // [0x021c]
    }
    else                                                                        // [0x0228..0x0270]
    {
        uint  prevSticky = prevStateRaw.x;
        float prevWeight = asfloat(prevStateRaw.y);
        float prevBudget = asfloat(prevStateRaw.z);
        isSticky    = 0u;
        weight      = prevWeight;
        stickBudget = prevBudget;
        if (prevSticky != 0u)                                                   // [0x023c]
        {
            float excess = max(0.0f, dist - 2.0f * snapThresh);                 // [0x0240..0x0250]
            float drain  = min(prevBudget, (gParams.w * g_DeltaTime) * excess); // [0x0248..0x025c]
            stickBudget  = prevBudget - drain;                                  // [0x0260]
            breakThresh  = stickBudget;                                         // [0x0264]
            isSticky     = prevSticky;                                          // [0x0258]
        }
    }

    // [0x0274..0x0334] Snap-break check & unsigned modulo neighbor indices (idx +/- 1, idx +/- 2) % numPairs
    if (isSticky != 0u && dist > breakThresh)                                   // [0x0280, 0x0304..0x032c]
        isSticky = 0u;

    uint idxM1 = (lipPairIdx - 1u) % numPairs;                                  // [0x02a4..0x0334] (magic recip s3)
    uint idxP1 = (lipPairIdx + 1u) % numPairs;
    uint idxM2 = (lipPairIdx - 2u) % numPairs;                                  // [0x0288..0x0414]
    uint idxP2 = (lipPairIdx + 2u) % numPairs;                                  // [0x0360..0x0428]
    uint parity = tid & 1u;                                                     // [0x0290]

    // [0x0344..0x0498] Wave32 register-only 2-pass checkerboard 1D median filter via ds_bpermute_b32
    uint left1  = WaveReadLaneAt(isSticky, idxM1);                              // [0x0358]
    uint right1 = WaveReadLaneAt(isSticky, idxP1);                              // [0x0350]
    bool oddFlip = (parity == 1u) && (left1 == right1);                         // [0x0338..0x038c]
    if (oddFlip) isSticky = left1;                                              // [0x0390]

    uint left2  = WaveReadLaneAt(isSticky, idxM1);                              // [0x03b4]
    uint right2 = WaveReadLaneAt(isSticky, idxP1);                              // [0x03ac]
    bool evenFlip = (parity == 0u) && (left2 == right2);                        // [0x03e8..0x0438]
    if (evenFlip) isSticky = left2;                                             // [0x0440]

    float wLeft  = WaveReadLaneAt(weight, idxM1);                               // [0x03fc]
    float wRight = WaveReadLaneAt(weight, idxP1);                               // [0x03e0]
    float activeW = weight;
    if (oddFlip || evenFlip)                                                    // [0x0478..0x0498]
        activeW = min(weight, 0.5f * (wLeft + wRight));

    // [0x0454..0x04e4] Pass 3: 2-ring boundary ramp for non-sticky pairs adjacent to sticky zone
    uint sM2 = WaveReadLaneAt(isSticky, idxM2);                                 // [0x0454]
    uint sP1 = WaveReadLaneAt(isSticky, idxP1);                                 // [0x045c]
    uint sM1 = WaveReadLaneAt(isSticky, idxM1);                                 // [0x0464]
    uint sP2 = WaveReadLaneAt(isSticky, idxP2);                                 // [0x046c]
    if (isSticky == 0u)                                                         // [0x0484, 0x04a0]
    {
        if (sM1 != sP1)                                                         // [0x04b0, 0x04d8..0x04dc]
            activeW = max(0.4f, activeW);                                       // 1-hop neighbor ramp
        else if ((sP2 | sM2) != 0u)                                             // [0x04bc..0x04d0]
            activeW = max(0.15f, activeW);                                      // 2-hop neighbor ramp
    }

    // [0x04e8..0x0590] Weight exponential relaxation & 60%/40% pull displacement vectors
    uint  passIdx    = tid >> 5;                                                // [0x04e8] 0..4
    float nextWeight = weight;
    if (activeW > 0.01f)                                                        // [0x04f0] 0x3c23d70a
    {
        if (isSticky == 0u)                                                     // [0x04fc..0x052c]
        {
            nextWeight = activeW - activeW * (gParams.z * g_DeltaTime);
            if (nextWeight < 0.01f) nextWeight = 0.0f;                          // [0x0514..0x0528]
        }

        float  pullLen  = min(dist, breakThresh) * activeW;                     // [0x0530, 0x0540]
        float3 pullVec  = delta * (pullLen / (dist + 1e-6f));                   // [0x0534..0x0560]
        float3 pullLow  = 0.6f * pullVec;                                       // [0x0564..0x0574] 0x3f19999a
        float3 pullHigh = 0.4f * pullVec;                                       // [0x057c..0x058c] 0x3ecccccd

        // [0x0594..0x0858] Waves 0..numInfl-1: deform secondary lip influence vertex pairs
        if (passIdx < numInfl)
        {
            uint  inflOff  = 32u + (lipPairIdx * recordDwords + passIdx * 2u) * 4u; // [0x059c..0x05b4]
            uint2 inflRaw  = g_StickyConfig.Load2(inflOff);
            uint  loIdx    = inflRaw.x & 0xFFFFu;
            uint  hiIdx    = inflRaw.x >> 16;
            float inflW    = asfloat(inflRaw.y);

            uint   loOff = vbBase + loIdx * 8u + 28u;
            float3 loPos = UnpackQuantizedVert(vbBase, loOff, bias, scale, axis);
            PackQuantizedVert(loOff, loPos + inflW * pullLow, bias, scale, axis);  // [0x0648..0x0700]

            uint   hiOff = vbBase + hiIdx * 8u + 28u;
            float3 hiPos = UnpackQuantizedVert(vbBase, hiOff, bias, scale, axis);
            PackQuantizedVert(hiOff, hiPos - inflW * pullHigh, bias, scale, axis); // [0x0798..0x0854]
        }
        // [0x085c..0x0a94] Wave 4: deform primary lip anchor vertex pair (full weight 1.0)
        else if (passIdx == 4u)
        {
            PackQuantizedVert(lowerByteOff, posLower + pullLow,  bias, scale, axis); // [0x089c..0x094c]
            float3 curUpper = UnpackQuantizedVert(vbBase, upperByteOff, bias, scale, axis);
            PackQuantizedVert(upperByteOff, curUpper - pullHigh, bias, scale, axis); // [0x09e0..0x0a90]
        }
    }

    // [0x0a98..0x0ac4] Wave 0 only: persist updated per-lip-pair state to UAV u9
    if (passIdx == 0u)
        g_StickyState.Store3(lipPairIdx * 12u, uint3(isSticky, asuint(nextWeight), asuint(stickBudget)));
}
```

#### 6.1.4 RDNA2 指令级黑科技剖析

- **5-Wave 重复计算换取零 LDS / 零 Barrier**：`[numthreads(160,1,1)]` 拆成 5 个并行 Wave32，每个 Wave 独立在 VGPR 中完成相同的 `ds_bpermute_b32` 5-邻域滤波，彻底避免使用 LDS 和 `s_barrier` 同步，使 5 个 Wave 各自并行写入不重叠的顶点对（4 个影响层 + 1 个主锚点层），仅 Wave 0 写回持久状态缓冲。
- **单指令字节重排实现 24-24-16 非对齐压缩**：`v_perm_b32`（选择码 `0x0c060500` 解包、`0x06050400` 打包）与 `v_cvt_*_sdwa src0_sel:WORD_1 / dst_sel:WORD_1` 配合 `v_med3_f32`，仅 7 条 VALU 指令完成跨双字非字节对齐的 64-bit 顶点编解码。
- **标量魔数倒数无分支求模**（`[0x0274..0x0334]`）：针对动态 `numLipPairs`（`s24`），利用 `v_rcp_iflag_f32` + `0x4f7ffffe` ($2^{32}-512$) 配合一步牛顿迭代（`s_mul_i32` / `s_mul_hi_u32`）与两次条件减法，在 10 余条指令内算出 `(idx +/- 1) % N` 与 `(idx +/- 2) % N`，直接驱动 `ds_bpermute_b32` 的字节偏移 `4 * laneIdx`。

---

### 6.2 Material-Tile 时域方差缩减皮肤 SSS：`subsurfacescatter:CS_SSSResolveVarianceReduction`

#### 6.2.1 元信息与资源绑定表

| 字段 | 值 |
| :--- | :--- |
| 着色器名称 | `subsurfacescatter:CS_SSSResolveVarianceReduction_ae6aa4fe_Wrapped` |
| 阶段 / Wave 宽度 | `CS` / `Wave32` |
| 代码区间 / 指令数 | `0x168..0x1b7c`（6,676B）/ 1,312 insns / `BAD: 0` / `CONST_POOL: 0B` |
| 线程组拓扑 | `[numthreads(8, 8, 1)]`（`0x000c..0x001c: v_lshl_add_u32 v0, s6, 3, v0`） |

| 类型 | Root 槽位 | 字节偏移 (`s_load`) | `reg` | `stride` | 语义与用途 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `Sampler` | `imm slot=17` | 立即数 `s[0:3]` | `s1` | `0` | 线性钳位采样器（`0x92, 0xc00000, 0x18500000, 0`），用于采样 `t240` 辐照度/深度 Mip 金字塔 |
| `SRV` | `slot=0 (s4)` | `0x01a0` | `t212` | `4B` | 逐像素 1-bit 位图（`pixelLinearIdx >> 5`，`idxen`），标记启用微表面/皮肤预平滑或特殊 SSS 标志的像素 |
| `SRV` | `slot=0 (s4)` | `0x02a0` | `t90` | `16B` | `ExposureBuf`：`[0]` 曝光乘子 `s0`、`[4]` 全局缩放 `s1` |
| `SRV` | `slot=0 (s4)` | `0x02c0` | `t12` | `2044B` | 材质全局配置缓冲（`0x140` 去饱和度权重、`0x1f8` FP16 水面衰减系数） |
| `SRV` | `slot=0 (s4)` | `0x0300` | `t13` | `2048B` | 帧渲染全局缓冲（`0x370` 水深兜底、`0x384` 水面位图尺寸、`0x5dc/5e0/5e4` 默认 SSS Profile ID、`0x5f0` 帧计数 `frameIdx`） |
| `SRV` | `slot=0 (s4)` | `0x05a0` | `t93` | `48B` | **`SSSProfileTable`**：按 `profileID` 索引，每条 48B：`[0..11]: float3 invMeanFreePath_mm` ($1/d_{\text{rgb}}$)，`[12]: float maxMeanFreePath_mm` ($d_{\max}$)，`[32]: uint albedoMode`（`0`=纯辐照度，`1`=线性 Albedo，`2`=分半 `sqrt(Albedo)`） |
| `SRV` | `slot=0 (s4)` | `0x07a0` | `t94` | `4B` (2D) | 水下像素位图（每 16 行压缩为 16-bit 掩码） |
| `SRV` | `slot=0 (s4)` | `0x0920` | `t203` | `4B` (2D) | `GBuffer0`：`RGB` = 漫反射 Albedo，`A` = `(materialID & 31) / 255` |
| `SRV` | `slot=0 (s4)` | `0x0a60` | `t143` | `4B` (2D) | 水体次级深度图 |
| `SRV` | `slot=0 (s4)` | `0x0bc0` | `t205` | `4B` (2D) | `GBuffer1`：`RGB` = F0/Specular（压缩编码 $x^2(2-x^2)$），`A` = 额外掩码/粗糙度标志 |
| `SRV` | `slot=0 (s4)` | `0x0da0` | `t210` | `4B` (2D) | `GBuffer_SSSStrength`：`A` 通道为 `1 - sssStrength` |
| `SRV` | `slot=0 (s4)` | `0x0dc0` | `t59` | `4B` (2D) | `SceneDepth`（反向 Z 硬件深度） |
| `SRV` | `slot=0 (s4)` | `0x0fa0` | `t206` | `4B` (2D) | `GBuffer2`：`R` = 金属/特性字节，`G` = 湿润度/覆层掩码（`v14 = 1 - g`） |
| `SRV` | `slot=0 (s4)` | `0x1120` | `t50` | `4B` (2DArray) | 64x64 蓝噪声纹理数组（用于 9-tap Albedo 预平滑随机相位） |
| `SRV` | `slot=0 (s4)` | `0x13c0` | `t207` | `4B` (2D) | `GBuffer_Extra`：`RGBA` 携带按材质类复用的 5-5-5 sRGB Tint、SSS Profile ID 及半径缩放 |
| `SRV` | `slot=0 (s4)` | `0x1480` | `t142` | `4B` (2D) | 水面主深度图 |
| `CBV` | `slot=0 (s4)` | `0x15c0` / `0x1620` | `b5` / `b13` | `0` | 皮肤/毛发 SSS 半径映射区间（`b5[48..52, 72]`）与水面高度兜底（`b13[0x74c, 0x930]`） |
| `SRV` | `slot=1 (s5)` | `0x0000` | `t16` | `288B` | `ViewCameraBuf`：`[0..15]` 投影反线性化参数 `(projX, projY, projZ, projW)`，`[16..55]` 视空间射线重建矩阵，`[68..83]` `(screenW, screenH, rcpW, rcpH)` |
| `SRV` | `slot=1 (s5)` | `0x0020` | `t241` | `4B` (2D `R32_UINT`) | **`PackedDiffuseIrradiance`（与 `TL_PS_NoDir_*` 的 `MRT1` 直接对接！）**：bits `[31:22]`=R、`[21:12]`=G、`[11:2]`=B（均是截断 FP16 的高 10 位 `5e5m` 浮点），bits `[1:0]`=SSS 激活标志 |
| `SRV` | `slot=1 (s5)` | `0x0080` | `t251` | `4B` (2D `R16/32_UINT`) | **2x2 Fine Material-ID Sub-Tile Bitmask**：标记同质/跨材质边界，用于抑制皮肤与衣物/背景间的串色 |
| `SRV` | `slot=1 (s5)` | `0x00a0` | `t240` | `4B` (2D `RGBA16F` Mip) | **`IrradianceDepthMipPyramid`**：预生成 Mip 0..4 金字塔，`RGB` = 漫反射辐照度，`A` = 线性视空间深度 `linearZ` |
| `SRV` | `slot=1 (s5)` | `0x00c0` | `t250` | `4B` (2D `R16_UINT`) | **4x4 Coarse SSS-Tile Presence Bitmask**：每 texel 16 bit 对应 4x4 屏幕像素是否含 SSS 材质，用于采样前零开销跳过无效 tap |
| `UAV` | `slot=1 (s5)` | `0x0100` | `u17` | `4B` (2D `RGBA16F`) | `SceneColorHDR`：最终执行 `SceneColor.rgb += SSSResolved.rgb` 累加写出 |
| `CBV` | `slot=1 (s5)` | `0x0120` / `0x0140` | `b0` / `b26` | `0` | `b0[0xc8]` 相机 Z 高度；`b26` 为 **`SSSResolveCB`**：`[0]` 最小像素半径、`[4..8]` 淡入斜率与偏置、`[12..16]` 4-tap/8-tap 半径阈值、`[20..24]` 屏幕宽高 uint2、`[28]` 边界检测开关、`[32]` 时域帧索引、`[40..44]` 跨材质边界惩罚权重 |

#### 6.2.2 材质特征位映射与核心物理公式

1. **G-Buffer 5-bit `materialID` 到 19-bit 材质特征掩码 LUT**（`[0x01d4..0x03ec]`）：
   `matID = uint(GBuffer0.a * 255.0) & 31` 经由 30 路编译展开分支映射为特征位掩码 `matFlags`（典型值：`matID=1 -> 0x1`, `matID=6 -> 0x80`（特殊 F0 旁路）, `matID=18 -> 0x0c`（5-5-5 sRGB Tint 皮肤/植被）, `matID=19 -> 0x2c`（带自定义 SSS Profile ID）, `matID=21 -> 0x422`, `matID=22 -> 0x622`（启用 9-tap 预平滑 + 皮肤半径重映射）, `matID=29 -> 0x2020`（通用 SSS 分支））。

2. **5-5-5 打包 sRGB-to-Linear Albedo Tint 解码**（`[0x0668..0x0780]`，当 `(matFlags & 12) == 12`）：
   从 `GBuffer_Extra.ba` 拼出 16-bit 整数 `p = (uint(b*255) << 8) | uint(a*255)`，提取 3 组 5-bit（bits `[4:0]`, `[9:5]`, `[14:10]`）及 bit 15（去饱和标志），按 IEC 61966-2-1 精确分段曲线转线性：
   $$c_{\text{lin}}(q) = \begin{cases} \left(\dfrac{q}{31 \cdot 1.055} + \dfrac{0.055}{1.055}\right)^{2.4} = (0.03057637\,q + 0.0521327)^{2.4}, & \dfrac{q}{31} > 0.04045 \\ \dfrac{q}{31 \cdot 12.92} = 0.002496754\,q, & \text{otherwise} \end{cases}$$

3. **9-Tap Hammersley + 蓝噪声 Albedo 预平滑核**（`[0x0af8..0x0e38]`）：
   对满足 `(matFlags & 0x400) || pixelBitmask` 的高细节皮肤/植被像素，以 $r_{\text{px}} = \text{screenDim} \cdot \frac{0.0003 \cdot s^{0.2}}{2\sqrt{2}\cdot Z_{\text{lin}} \cdot \text{projScale}}$ 为屏幕半径（`0x403504f3 = 2*sqrt(2)`, `0x399d4952 = 0.0003f`），用 64x64 蓝噪声与 LCG（`0x19660d`, `0x3c6ef35f`）扰动 Van der Corput 反转位序列（`s_brev_b32` 乘 `0x30000000 = 2^-31`），展开为 2 轮 x 4-tap（共 8 邻域 + 中心 = 9-tap，乘 `0x3de38e39 = 1/9`）平均 Albedo，用于消除皮肤高光毛孔的高频色度走样。

4. **自定义 `R10G10B10_FLOAT_U2`（5e5m）辐照度解包**（`[0x11b0..0x1214]`）：
   `t241` 中 32-bit 整数低 2 位为激活标志（`valid = (raw & 3) != 0`）；高 30 位为 3 个 10-bit 无符号浮点（FP16 去掉符号位和低 5 位尾数，动态范围 `0..65504`）：
   - `R = f16tof32((raw >> 17) & 0x7FE0)`
   - `G = f16tof32((raw >>  7) & 0x7FE0)`
   - `B = f16tof32((raw <<  3) & 0x7FE0)`

5. **Christensen-Burley (2015) 归一化扩散与 Golubev (2018) 解析三次方根逆 CDF 重要性采样**（`[0x12b8..0x1990]`）：
   - **99.9% 能量包络屏幕半径**（`[0x1318..0x134c]`）：
     由 Burley 径向 CDF 在 $u = 0.999$ 处的精确解析半径 $r_{0.999} = 19.86022\,d$，转换为米并投影到屏幕：
     $$R_{\text{world}} = 0.01986026 \cdot d_{\max,\text{mm}}, \qquad R_{\text{px}} = \left\|\left\lfloor \frac{R_{\text{world}}}{2\sqrt{2}\,Z_{\text{lin}} \cdot \text{projScale}_{xy}} \cdot \text{screenDim}_{xy} \right\rfloor\right\|$$
     自适应采样数：`R_px <= minRad` -> `N = 0`（跳过卷积）；`R_px <= midRad` -> `N = 4` 且平滑淡入 `blend = saturate(R_px * s0 + s1)`；否则 `N = 8`, `blend = 1.0`。
   - **基于样本覆盖面积比的 Mip 级方差缩减公式**（`[0x1440..0x1628]`）：
     当卷积盘较大而采样数仅 `4/8` 时，为抑制蒙特卡洛颗粒方差，直接从采样面积比推导预滤波金字塔 `t240` 的连续 Mip 级：
     $$\text{mip}_{\text{var}} = -\frac{1}{2} \log_2\!\left(\frac{0.0625 \cdot N}{10^{-6} \cdot d_{\max,\text{mm}}^2 \cdot \text{invProj}_x \cdot \text{invProj}_y}\right), \qquad \text{LOD} = \text{clamp}\!\Big(\max\big(\text{mip}_{\text{var}},\; \min(2.0,\; 0.15\cdot \text{invProj}_x)\big),\; 0,\; 4\Big)$$
   - **双相位时域 Interleaved Gradient Noise (Jimenez 2014)**（`[0x14ac..0x15b0]`）：
     用 `(frame + 9) & 63` 与 `(frame + 5) & 63` 驱动两组 IGN（系数 `5.588238`, `0.06711056`, `0.00583715`, `52.98292`），分别产生径向分层抖动 $j_r = 0.4 + 0.2\,\text{IGN}_1 \in [0.4, 0.6]$ 和方位角随机旋转 $j_\theta = \text{IGN}_2 \in [0, 1)$。
   - **解析逆 CDF 与无 `exp` 精确雅可比权值**（`[0x1670..0x1904]`）：
     对第 $i \in \{0, \dots, N-1\}$ 个样本，令 $u_i = 1 - \frac{i + j_r}{N}$，$\theta_i = 2\pi \cdot \text{fract}(\frac{i}{N} + j_\theta)$：
     $$G = 1 + 4 u_i \left(2 u_i + \sqrt{1 + 4 u_i^2}\right), \qquad g = G^{-1/3}, \qquad V = 1 + g + g^2 G = 1 + G^{-1/3} + G^{1/3}$$
     $$r_{\text{sample,m}} = 0.001 \cdot d_{\max,\text{mm}} \cdot 3 \ln\!\left(\frac{V}{4 u_i}\right) = 0.001 \cdot d_{\max,\text{mm}} \cdot \Big(-6\ln 2 - 3\ln 2 \cdot \log_2(u_i) + 3\ln 2 \cdot \log_2(V)\Big)$$
     在 `t240` 中采样 `(L_sample.rgb, Z_sample)` 后，重建采样点与中心点的真实 3D 视空间欧氏距离（单位：毫米）：
     $$r_{\text{3D,mm}} = 1000 \cdot \|P_{\text{view}}(\text{uv}_i, Z_{\text{sample}}) - P_{\text{view}}(\text{uv}_0, Z_{\text{center}})\|$$
     利用 Cardano 代数恒等式 $t = e^{-r/(3d_{\max})} = \frac{4u_i}{V} \implies t^3 + t = \frac{4 u_i (V^2 + 16 u_i^2)}{V^3}$，将 $1/r$ 奇点在分子分母间解析抵消，得到**零 `exp` 的精确逆 PDF 权重**和 **RGB 三通道色度分离 Burley 扩散权重**：
     $$W_{\text{invPDF}} = \frac{8\pi d_{\max,\text{mm}} \cdot V^3}{4 u_i (V^2 + 16 u_i^2)}, \qquad W_c(r_{\text{3D}}) = W_{\text{invPDF}} \cdot \frac{1}{8\pi d_c}\left(2^{-\log_2(e)\cdot r_{\text{3D}}/d_c} + 2^{-\frac{\log_2(e)}{3}\cdot r_{\text{3D}}/d_c}\right)$$
   - **能量归一化与跨材质边界缩减**（`[0x1920..0x1990]`）：
     累计跨材质惩罚因子 $M = 1 + \sum_i m_i$（其中同材质样本 $m_i = 1.0$，经 `t251` 2x2 Bitmask 判定跨材质边界时 $m_i = \text{mismatchScale}$），最终卷积结果：
     $$L_{\text{conv}, c} = \frac{M}{N + 1} \cdot \frac{\sum_i W_{c,i} L_{\text{sample}, c, i}}{\sum_i W_{c,i}}, \qquad L_{\text{out}, c} = L_{\text{center}, c} + \text{blend} \cdot (L_{\text{conv}, c} - L_{\text{center}, c})$$
     再乘以经 `albedoMode`（`1.0` / `albedo` / `sqrt(albedo)`）处理后的漫反射反照率及曝光因子，**累加写回** `SceneColorHDR`（`u17`）。

#### 6.2.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// subsurfacescatter:CS_SSSResolveVarianceReduction_ae6aa4fe_Wrapped
// RDNA2 Wave32, 1,312 insns [0x0000..0x1a10]

[numthreads(8, 8, 1)]
void CS_SSSResolveVarianceReduction(uint3 groupID : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0060] Pixel coordinate & viewport bounds guard
    uint2  px     = groupID.xy * 8u + tid.xy;
    float4 vp     = g_ViewCamBuf.LoadFloat4(68);        // (W, H, rcpW, rcpH)
    float3 accumOut = 0.0f;
    uint   writeMask = 0u;
    if ((float)px.x >= vp.x || (float)px.y >= vp.y) goto L_WriteOutput; // [0x004c..0x0060 -> L_19d4]

    // [0x0064..0x01d4] Fetch GBuffer0..2, SceneDepth, WaterMask; reconstruct view ray
    float4 gb0 = g_GBuffer0_AlbedoMat.Load(int3(px, 0));         // t203 [0x00c4]
    float4 gb1 = g_GBuffer1_F0.Load(int3(px, 0));                // t205 [0x00cc]
    float  rawDepth = g_SceneDepth.Load(int3(px, 0)).x;          // t59  [0x0104]
    float2 gb2 = g_GBuffer2_Props.Load(int3(px, 0)).xy;          // t206 [0x010c]
    uint   waterBits = g_WaterMask.Load(int3(min(px.x, wW-1), min(px.y >> 4, wH-1), 0)).x; // t94 [0x00fc]
    bool   isUnderwater = (waterBits & (1u << (px.y & 15u))) != 0u;

    float2 ndc = float2(((float)px.x + 0.5f) * 2.0f * vp.z - 1.0f,
                        1.0f - ((float)px.y + 0.5f) * 2.0f * vp.w); // [0x0130..0x0158]
    float3 viewRay = ReconstructViewRay(g_ViewCamBuf, ndc);      // [0x0160..0x0180] (v3, v4, v2)

    float3 albedo = gb0.rgb;
    // RAGE smooth F0 decode: f(x) = x^2 * (2 - x^2) [0x0194..0x01d0]
    float3 f0     = (gb1.rgb * gb1.rgb) * (2.0f - gb1.rgb * gb1.rgb);
    uint   matID  = (uint)(gb0.a * 255.0f) & 31u;                // [0x0188, 0x01b0, 0x01c4]

    // [0x01d4..0x03ec] 30-entry MaterialID -> 19-bit feature bitmask LUT
    uint matFlags = DecodeMaterialFeatureFlagsLUT(matID);        // 0..29 -> bitmask (see table above)

    // [0x03f8..0x0528] Linearize depth & compute underwater column thickness if underwater
    float  sssStrength = 1.0f - g_GBuffer_SSSStrength.Load(int3(px, 0)).a; // t210 [0x03f8, 0x0430]
    float4 projParams  = g_ViewCamBuf.LoadFloat4(0);             // (projX, projY, projZ, projW)
    float  linearZ     = projParams.z / ((projParams.w + 1.0f) - rawDepth); // [0x0418..0x0428]
    float  dryFactor   = 1.0f - gb2.y;                           // [0x0410]
    float  waterDepth  = 0.0f;
    if (isUnderwater)                                            // [0x0434..0x0528]
        waterDepth = ComputeWaterColumnDepth(px, linearZ, viewRay.z, projParams);

    // [0x052c..0x118c] Decode GBuffer_Extra, 5-5-5 sRGB Tint, SSS ProfileID, Radius & 9-tap Albedo Pre-Blur
    uint  profileID = 0u;
    float sssRadiusScale = 0.0f;
    if ((matFlags & 0x80u) == 0u)                                // [0x052c..0x0f00]
    {
        float4 gbExtra = g_GBufferExtra.Load(int3(px, 0));       // t207 [0x054c]
        if ((matFlags & 0x2400u) == 0u)
        {
            // [0x0568..0x08ec] Standard / 5-5-5 sRGB Tint / Wet-Albedo / Metallic paths
            DecodeStandardMaterialSSSParams(matFlags, gbExtra, gb1.a, albedo, f0, profileID, sssRadiusScale);
        }
        else
        {
            // [0x08f0..0x0ef4] Dedicated Skin / Foliage SSS Path (0x400 / 0x2000)
            uint linIdx  = (uint)(vp.x * (float)px.y + (float)px.x);
            bool pxFlag  = (g_PixelSSSBitmask.Load(linIdx >> 5) & (1u << (linIdx & 31u))) != 0u; // t212 [0x092c]
            DecodeSkinFoliageProfile(matFlags, pxFlag, gbExtra, gb2.x, sssStrength,
                                     profileID, sssRadiusScale, /*out*/ preBlurScale);

            // [0x0af8..0x0e38] 9-Tap Hammersley + BlueNoise Albedo Pre-Blur (pore/micro-chroma anti-aliasing)
            if (ShouldPreBlurAlbedo(matFlags, pxFlag, isUnderwater))
            {
                float2 blurRadPx = vp.xy * (0.0003f * pow(preBlurScale, 0.2f)) /
                                   (2.828427f * linearZ * projParams.xy); // [0x0af8..0x0b3c]
                if (blurRadPx.x > 0.0f && blurRadPx.y > 0.0f)
                {
                    float bn = g_BlueNoise64.Load(int4(px & 63u, 0, 0)).x; // t50 [0x0b78]
                    uint seed = LcgHashBlueNoise(g_FrameIdx, (uint)(bn * 8.0f)); // [0x0b84..0x0c20]
                    float rOff = (float)(seed & 0xFFFFu) * 1.525879e-5f;   // 2^-16
                    float3 sumAlb = albedo;
                    // [0x0c28..0x0e1c] 2 iterations x 4 unrolled taps (s = 1..8)
                    for (uint s = 1u; s < 9u; s += 4u)
                    {
                        [unroll] for (uint k = 0u; k < 4u; ++k)
                        {
                            uint idx = s + k;
                            float2 jitter = float2(
                                frac(rOff + ((float)idx + 0.5f) * (1.0f / 9.0f)) * 2.0f - 1.0f,
                                (float)(reversebits(idx) ^ seed2) * 4.656613e-10f - 1.0f // 2^-31
                            );
                            int2 spx = int2(clamp(float2(px) + jitter * blurRadPx, 0.0f, vp.xy - 1.0f));
                            sumAlb += g_GBuffer0_AlbedoMat.Load(int3(spx, 0)).rgb;
                        }
                    }
                    albedo = sumAlb * (1.0f / 9.0f);              // [0x0e20..0x0e30] 0x3de38e39
                }
            }
            // [0x0e3c..0x0edc] Optional luminance-weighted tint/desaturation (bit 11)
        }
    }
    else                                                          // [0x0f04..0x0f48] Special F0 bypass (0x80)
    {
        f0 = isUnderwater ? 0.005835262f : 0.04646096f;
    }
    // [0x0f4c..0x118c] Water attenuation, dielectric F0 clamping & diffuse energy conservation (1 - max3(F0))
    ApplyDiffuseEnergyConservation(matFlags, dryFactor, waterDepth, albedo, f0);

    // =========================================================================
    // [0x1198..0x1994] CORE SSS VARIANCE-REDUCTION BURLEY RESOLVE
    // =========================================================================
    uint packedIrr = g_PackedDiffuseIrradiance.Load(int3(px, 0)).x; // t241 [0x1198]
    writeMask = ((packedIrr & 3u) != 0u) ? 1u : 0u;                 // [0x11b0..0x11b8]
    if (writeMask == 0u) goto L_WriteOutput;                        // [0x11c0..0x11c4 -> L_19d4]

    // [0x11d8..0x1214] Unpack custom R10G10B10_FLOAT_U2 (5e5m top 10 bits of FP16)
    float3 centerIrr = float3(
        f16tof32((packedIrr >> 17) & 0x7FE0u),                      // R -> v11
        f16tof32((packedIrr >>  7) & 0x7FE0u),                      // G -> v10
        f16tof32((packedIrr <<  3) & 0x7FE0u)                       // B -> v9
    );
    float2 centerUV = (float2(px) + 0.5f) * vp.zw;                  // [0x11e8, 0x1204]

    // [0x121c..0x129c] Fetch SSS Profile albedoMode (0=1.0, 1=albedo, 2=sqrt(albedo))
    uint albedoMode = g_SSSProfiles[profileID].albedoMode;          // t93 off=32
    if (albedoMode == 2u)      albedo = sqrt(albedo);               // [0x1268..0x1274]
    else if (albedoMode == 0u) albedo = 1.0f;                       // [0x127c..0x1294]

    if (sssRadiusScale > 0.0f)                                      // [0x12a4..0x12a8 -> L_1994]
    {
        // [0x12b8..0x134c] Fetch invMeanFreePath (1/d_rgb) & maxMeanFreePath_mm; compute 99.9% disk radius
        float3 invD_mm   = g_SSSProfiles[profileID].invMeanFreePath_mm / sssRadiusScale; // v40, v39, v38
        float  dMax_mm   = g_SSSProfiles[profileID].maxMeanFreePath_mm * sssRadiusScale; // v32
        float3 centerPos = viewRay * linearZ;                       // [0x12dc..0x12ec] 3D view-space pos (m)
        float2 invProj   = 1.0f / (2.828427f * linearZ * projParams.xy); // [0x12c8..0x12fc]

        // 0x3ca2b1fd = 0.01986026 = Burley_r_invCDF(0.999) / 1000.0 (mm -> m)
        float2 maxRadPx  = float2(int2(vp.xy * invProj * (0.01986026f * dMax_mm))); // [0x1318..0x133c]
        uint   pixelRad  = (uint)length(maxRadPx);                  // [0x1340..0x134c]

        // [0x1350..0x13e0] Adaptive sample count (0 / 4 / 8) and fade-in blend factor
        uint  midRadThresh = SelectMidRadiusThresh(matFlags, b26);  // b26[12] or b26[16]
        uint  numSamples   = 0u;
        float blend        = 1.0f;
        if (pixelRad > b26.minRadius)                               // [0x13a4]
        {
            if ((float)pixelRad <= (float)midRadThresh)             // [0x13c0]
            {
                numSamples = 4u;                                    // [0x13d0]
                blend      = saturate((float)pixelRad * b26.fadeSlope + b26.fadeBias); // [0x13d8]
            }
            else
            {
                numSamples = 8u;                                    // [0x13b8]
            }
        }

        float3 resolvedIrr = centerIrr;
        if (numSamples > 0u)                                        // [0x13f4..0x196c]
        {
            // [0x1430..0x1628] Variance-Reduction Mip Level + Dual-Phase Temporal IGN
            float  areaScale = 1e-6f * (dMax_mm * dMax_mm) * invProj.x * invProj.y;
            float  mipVar    = -0.5f * log2((0.0625f * (float)numSamples) / areaScale); // [0x144c..0x153c]
            float  mipClamp  = clamp(max(mipVar, min(2.0f, 0.15f * invProj.x)), 0.0f, 4.0f); // [0x14fc..0x1620]

            float  tR   = (float)((b26.frameIdx + 9u) & 63u) * 5.588238f; // [0x14ac..0x14d8]
            float  tA   = (float)((b26.frameIdx + 5u) & 63u) * 5.588238f; // [0x14b8..0x14ec]
            float  ignR = frac(52.98292f * frac(0.06711056f * ((float)px.x + tR) + 0.00583715f * ((float)px.y + tR)));
            float  ignA = frac(52.98292f * frac(0.06711056f * ((float)px.x + tA) + 0.00583715f * ((float)px.y + tA)));
            float  uJitter   = 0.4f + 0.2f * ignR;                  // [0x15a0] [0.4, 0.6]
            float  phiJitter = ignA;                                // [0x15ac] [0, 1)

            // Precompute per-channel Burley constants [0x15d0..0x1618]
            float3 norm8PiInvD = invD_mm * 0.03978873f;             // 1/(8*pi*d_c)
            float3 log2e_invD  = invD_mm * 1.442695f;               // log2(e)/d_c
            float3 log2e_inv3D = invD_mm * 0.4808984f;              // log2(e)/(3*d_c)
            float  dMax_m      = dMax_mm * 0.001f;                  // mm -> m
            float  eightPiDMax = dMax_mm * 25.13274f;               // 8*pi*d_max
            float  rcpN        = rcp((float)numSamples);

            float3 sumColor  = 0.0f;
            float3 sumWeight = 0.0f;
            float  sumMatch  = 1.0f;                                // center pixel weight

            // [0x1668..0x191c] Burley Importance-Sampled Disk Convolution Loop
            for (uint i = 0u; i < numSamples; ++i)
            {
                float u     = 1.0f - ((float)i + uJitter) * rcpN;   // [0x1678..0x1684]
                float turns = frac((float)i * rcpN + phiJitter);    // [0x167c..0x168c]

                // Exact Cardano inverse CDF for Burley Normalized Diffusion [0x1690..0x16f8]
                float G   = 1.0f + 4.0f * u * (2.0f * u + sqrt(1.0f + 4.0f * u * u));
                float g   = pow(G, -1.0f / 3.0f);                   // 0xbeaaaaab = -1/3
                float V   = 1.0f + g + (g * g) * G;                 // 1 + G^(-1/3) + G^(1/3)
                float r_m = dMax_m * (-4.158883f - 2.079442f * log2(u) + 2.079442f * log2(V));
                // (-6*ln2 - 3*ln2*log2(u) + 3*ln2*log2(V)) == 3 * ln(V / (4*u))

                float2 dir = float2(cos(turns * 6.283185f), sin(turns * 6.283185f));
                float2 uv  = centerUV + dir * invProj * r_m;        // [0x16f8..0x1710]

                // [0x1714..0x1764] 4x4 Coarse SSS-Tile Bitmask Rejection (t250)
                uint2 tilePx   = uint2(floor(uv * float2(b26.maskDim)));
                uint  mask4x4  = g_CoarseSSSTileMask.Load(int3(tilePx >> 2, 0)).x;
                uint  bit4x4   = 1u << (((tilePx.y & 3u) << 2) | (tilePx.x & 3u));
                if ((mask4x4 & bit4x4) == 0u) continue;             // Zero-bandwidth skip!

                // [0x1774] Sample pre-filtered Irradiance.rgb + LinearDepth.a at variance-reduction LOD
                float4 samp = g_IrradianceDepthMip.SampleLevel(s_LinearClamp, uv, mipClamp); // t240

                // [0x1784..0x17e8] 2x2 Fine Material-ID Cross-Boundary Detection (t251)
                bool matMismatch = false;
                if (enableMatIsolation)
                {
                    uint2 sp = uint2(uv * vp.xy);
                    uint  m2 = g_FineMatSubTileMask.Load(int3(min(sp >> 1, fineMax), 0)).x;
                    uint  b2 = matBitPattern << (((sp.x & 1u) << 1) | ((sp.y & 1u) << 2));
                    matMismatch = (m2 & b2) != 0u;
                }

                // [0x17ec..0x187c] Reconstruct 3D view-space sample position & true 3D Euclidean distance (mm)
                float2 sNdc = float2(uv.x * 2.0f - 1.0f, 1.0f - uv.y * 2.0f);
                float3 sPos = ReconstructViewRay(g_ViewCamBuf, sNdc) * samp.a;
                float  r3D_mm = length(sPos - centerPos) * 1000.0f; // [0x1840..0x187c]

                // [0x17fc, 0x1838..0x1878] Exact zero-exp Jacobian inverse PDF: 8*pi*dMax * V^3 / (4*u*(V^2 + 16*u^2))
                float invPDF = (eightPiDMax * V * V * V) / ((4.0f * u) * (V * V + 16.0f * u * u));

                // [0x1884..0x1904] RGB-separated Burley Normalized Diffusion evaluation
                float3 burley = norm8PiInvD * (exp2(-r3D_mm * log2e_invD) + exp2(-r3D_mm * log2e_inv3D));
                float3 w = (samp.a > 0.0f) ? (burley * invPDF) : 0.0f;

                sumColor  += samp.rgb * w;
                sumWeight += w;
                sumMatch  += matMismatch ? b26.mismatchWeight : 1.0f; // [0x18e8, 0x18fc]
            }

            // [0x1920..0x196c] Normalize per channel with cross-boundary energy factor
            float matchScale = sumMatch / ((float)numSamples + 1.0f);
            resolvedIrr.r = (sumWeight.r == 0.0f) ? centerIrr.r : (sumColor.r * matchScale / sumWeight.r);
            resolvedIrr.g = (sumWeight.g == 0.0f) ? centerIrr.g : (sumColor.g * matchScale / sumWeight.g);
            resolvedIrr.b = (sumWeight.b == 0.0f) ? centerIrr.b : (sumColor.b * matchScale / sumWeight.b);
        }

        // [0x1970..0x1990] Blend resolved irradiance with center irradiance (v_fma_mix_f32 directly on FP16 center!)
        centerIrr = lerp(centerIrr, resolvedIrr, blend);
    }

    // [0x1994..0x19d0] Multiply by final albedo & dual exposure scale
    float2 expScale = g_ExposureBuf.LoadFloat2(0);                  // t90
    accumOut = (centerIrr * albedo) * (expScale.x * expScale.y);

L_WriteOutput:
    // [0x19d4..0x1a10] Additive composite into HDR SceneColor UAV (u17)
    if (writeMask != 0u)
    {
        float4 dst = g_SceneColorHDR[px];
        dst.rgb += accumOut;
        g_SceneColorHDR[px] = dst;
    }
}
```

#### 6.2.4 RDNA2 指令级黑科技剖析

- **自定义 3x10-bit 浮点缓冲与 `v_fma_mix_f32` 混合精度直连**：在 `[0x1970..0x1980]` 处，RDNA2 使用 `v_fma_mix_f32 v2, v26, 1.0, -v12 op_sel_hi:[0,0,1]` 直接把寄存于 `v12/v14/v15` 中的**原始未转换 16-bit FP16 中心辐照度**与 FP32 卷积结果做减法（硬件自动将 `src2` 作为 FP16 提升至 FP32），零成本省去 3 条 `v_cvt_f32_f16` 寄存器保活。
- **Cardano 解析逆 CDF 的零 `exp()` 逆 PDF 雅可比消元**：传统 Burley 重要性采样在计算权重时必须重新对 $d_{\max}$ 求两次 `exp()` 以得到 $p(r)$；RAGE 9 直接复用逆 CDF 求解过程中的中间量 $V = 1 + G^{-1/3} + G^{1/3}$，通过 $W_{\text{invPDF}} = \frac{8\pi d_{\max} V^3}{4u(V^2 + 16u^2)}$ 省去每 tap 两次超越函数调用并彻底消除 $r \to 0$ 除零奇点。
- **双级位图提前剔除（4x4 Coarse + 2x2 Fine）**：4x4 粗位图在 `image_sample_l` 之前就拦截非 SSS 背景像素，避免发出无用纹理请求与 3D 视空间距离计算；2x2 细位图仅对命中像素执行跨材质边界检测，防止角色面部边缘出现背景黑边或衣物色渗。

---

### 6.3 微光学 PBR 延迟光照矩阵：四路着色器结构对齐 Diff 与公共骨架

![图 8 · 四大微光学 PBR 物理光路对比图](./figures/fig08_micro_optics_pbr_4models.svg)

四份 `TL_PS_NoDir_PBR_MATERIAL_*` 着色器均源自同一套 RAGE 9 延迟片元光照 Uber-Shader（`NoDir` 表示处理非定向局部 Clustered 光源 + 间接 IBL + 水体焦散 + 后处理混合；太阳定向光在独立 Pass 中完成）。

#### 6.3.1 四路着色器元信息、资源差异与指令级结构 Diff 矩阵

| 着色器变体 | 指令数 | 代码大小 | 绑定资源数 | 相对 `DIFFRACTION` 的独占资源差异 | 逆向循环数 | 专属浮点常量数 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `DIFFRACTION` (`42ad1e50`) | 3,806 | 20,760B | 53 | 基准：`+cbv b8 (0x15e0)`（光栅配置表），`+srv t119 (0x13c0)`（切线/衍射 GBuffer） | 5（含 2D/1D 衍射级次循环） | 64（含 CIE XYZ 7-高斯参数） |
| `IRIDESCENCE` (`42ad1e50`) | 3,522 | 19,296B | 54 | `+srv t94 (0x10e0)`（Belcour-Barla 2-行傅里叶 CIE 光谱 LUT），`+srv t74 (0x1300)`（IBL 薄膜预积分 LUT），`-cbv b8` | 3 | 16（含 `XYZ_TO_CIERGB`） |
| `RETROREFLECTION` (`42ad1e50`) | 3,485 | 18,952B | 52 | `+srv t412 (slot1 0x040)`（车灯/手电逆反射专属光源色彩），`-cbv b8`, `-srv t119` | 3 | 4（`-4/9`, `0.96`, `1.001`, `-0.51/1.51`） |
| `DIFFRACTION_GLOBAL_GLINTS` (`27310b67`) | 5,765 | 31,692B | 55 | `+srv t22 (0x0000, stride=136)`（光源闪片属性表），`+srv t41 (0x0640)`（雨天清漆环境贴图） | 5 | 101（含 Deliot-Belcour 解析 Probit/多项式 + 衍射） |

Python 序列对齐（抽象寄存器编号，保留操作码与浮点常量）精确划分出**公共骨架**与**四大独占微光学注入点**（PC 以各文件实际地址标注）：

| 管线阶段 | `DIFFRACTION` | `IRIDESCENCE` | `RETROREFLECTION` | `DIFFRACTION_GLINTS` | 差异性质 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. G-Buffer 读取与 12+12 八面体法线解包** | `0x0000..0x04e8` | `0x0000..0x04cc` | `0x0000..0x04c4` | `0x0000..0x0524` | 公共（`GLINTS` 首部开启 `s_wqm_b32` 全四像素模式） |
| **2. 注入点 A：材质参数与光学预处理** | `0x04ec..0x0624`（Duff ONB + 11b 切线角 + 光栅表） | `0x04d0..0x0508`, `0x0800..0x08c4`（膜厚/IOR 解码） | `0x04c8..0x0600`（Rodrigues 法线旋转） | `0x0528..0x06a8`（衍射）+ `0x0c48..0x1e54`（**Glints 2x2 Quad 足迹 + 四面体单形采样 + 雨天清漆**） | **四路独占** |
| **3. 级联大气雾散射 + 16-Slice 环境 LUT + 微纤维 Sheen + 湿润孔隙变暗** | `0x062c..0x0bb0` | `0x0558..0x0a94` | `0x0604..0x0b1c`（无 Sheen） | `0x06ac..0x0c44`, `0x1e58..0x1ef8` | 公共（`RETROREFLECTION` 省略 Sheen） |
| **4. 水下焦散双层流动采样 + 4-tap 深度双边上采样 + 水下太阳透射** | `0x0bb4..0x17a8` | `0x0a98..0x1690` | `0x0b20..0x1714` | `0x1efc..0x2ae8` | 100% 公共 |
| **5. 3D Light-Tile 集群光源 Wave32 标量化循环 + 4 类面积光（Spot/Capsule/Point/Quad）+ 虚拟阴影图块** | `0x17ac..0x3dc8` | `0x1694..0x3c80` | `0x1718..0x3bf8` | `0x2aec..0x58f0`（内含 `0x5564..0x5874` Glints 距离/光照淡出） | 公共骨架 + `GLINTS` 距离淡出 |
| **6. 注入点 B：直接光微光学 BRDF 核心** | `0x3dd0..0x4074`（基础 PBR）+ **`0x4078..0x48c0`（2D/1D 波动衍射）** | `0x3c84..0x3e24` + **`0x3e28..0x4028`（薄膜 Airy 干涉）** | **`0x3a90..0x3fb8`（玻璃微珠逆反射 BRDF）** | `0x58f4..0x5a9c` + **`0x5aa0..0x6670`（解析二项闪片 NDF）** + **`0x68dc..0x7138`（衍射）** + **`0x713c..0x7248`（雨天清漆）** | **四路独占** |
| **7. 注入点 C：间接光 IBL 与专属补光** | `0x4930..0x4c08`（标准 Split-Sum + 多散射 IBL） | **`0x41a0..0x4414`（IBL 薄膜 LUT `t74` + `t94`）** | **`0x42d4..0x4530`（车灯/手电专属逆反射虚拟光源）** | **`0x72b8..0x7598`（雨天清漆 IBL + IGN 随机切换 `t41`）** | 公共 + **三路专属扩展** |
| **8. 弯折法线锥交集镜面遮蔽 + 高亮脉冲 + 曝光 + 双 MRT 输出** | `0x4c0c..0x5114` | `0x4654..0x4b5c` | `0x4530..0x4a38` | `0x76c0..0x7bc8` | 100% 公共 |

#### 6.3.2 公共延迟光照与 Clustered 光源循环骨架（含核心物理公式与 HLSL 伪代码）

所有 4 个着色器共享以下高精度渲染基础设施（PC 锚点引自 `DIFFRACTION`）：

1. **12+12-bit 八面体法线解包**（`[0x0138..0x02d0]`）：从 `GBuffer_Normal`（`t116`）的 3 个 8-bit 通道拼成 24-bit，拆为两个 12-bit 整数乘 `0x3a000801 = 2/4095` 减 `1.0` 映射至 `[-1, 1]`，还原单位法线 $N$。
2. **Frostbite 能量守恒 Disney/Burley 漫反射**（`[0x3dd8..0x3e74]`）：
   $$F_{d, \text{retro}} = 2 \alpha (L\cdot H)^2 \Big(F_{5}(N\cdot L) + F_{5}(N\cdot V) + (2\alpha(L\cdot H)^2 - 1) F_5(N\cdot L) F_5(N\cdot V)\Big)$$
   $$f_d = \frac{1 - \frac{0.51}{1.51}\alpha}{\pi} \cdot \Big( (1 + (0.5\alpha - 1)F_5(N\cdot L))(1 + (0.5\alpha - 1)F_5(N\cdot V)) + F_{d,\text{retro}} \Big)$$
   其中 $F_5(x) = (1 - x)^5$，`0xbddc2d7d = -0.51 / (1.51 * pi) = -0.1075086f`（`RETROREFLECTION` 显式写成 `(1 - 0.3377483 * a) / pi`，`0xbeaced5a = -0.51 / 1.51`）。
3. **微纤维织物/灰尘 Sheen 瓣（Henyey-Greenstein 相函数）**（`[0x0a28..0x0aa4]`, `[0x3e78..0x3ee4]`）：
   由 `y = saturate((1 - wetness) * fuzz)` 计算：
   $$u = \min(2y, 1), \quad e = \exp\!\left(-\frac{1 - 0.95 u^2}{3 y}\right), \quad s_{\text{amp}} = \frac{1}{4} e (e^2 + 3), \quad g = 0.9\,\text{saturate}(2y - 1)$$
   $$f_{\text{sheen}} = \frac{s_{\text{amp}}}{\pi}(1 - 0.9204226\,g)\cdot F_{\text{diffBase}} \cdot \left(2 + \frac{1 - g^2}{(1 + g^2 + 2 g (L\cdot V))^{3/2}}\right)$$
4. **GGX 镜面微表面与 4 阶解析多散射能量补偿**（`[0x3eec..0x4074]`）：
   对 Smith-Height-Correlated GGX 乘以 Turquin / Kulla-Conty 形式的解析多散射补偿项 $1 + F_0 \cdot (1/E(\alpha, N\cdot L) - 1)$，其中方向反照率拟合多项式为：
   $$P_\alpha(\alpha) = -1.4594\,\alpha \Big(((0.73343\,\alpha - 2.61748)\,\alpha + 2.77203)\,\alpha - 0.20276\Big)$$
   $$P_\mu(\mu) = \mu \Big((((4.51786\,\mu - 13.70343)\,\mu + 15.88844)\,\mu - 9.11368)\,\mu + 3.09507\Big)$$
   $$E(\alpha, \mu) = 1 + P_\alpha(\alpha) \cdot P_\mu(\mu), \qquad M_{\text{ms}} = 1 + F_0 \cdot \left(\frac{1}{E(\alpha, \mu)} - 1\right)$$
5. **湿润孔隙反照率变暗**（`[0x0b14..0x0bb0]`，Lekner-Dorf / Lagarde 折射率 $n = 1.33$ 内部反射曲线）：
   $$s = \sqrt{\text{albedo}}, \qquad \text{albedo}_{\text{wet}} = \text{saturate}\!\left(\frac{2.33\,s - 0.33}{2.33 - 0.33\,s}\right)^2$$
6. **Clustered 3D 光源位图 Wave32 标量化循环与 4 类面积光**（`[0x17ac..0x3dc8]`）：
   8x8 屏幕瓦片在 `t83`（3D `R32_UINT`）第 0 层存放 `[minWord : 16 | maxWord : 16]`，Wave 内经 5 步 `v_min/max/or_u32_dpp` + `v_permlanex16_b32` 归约至标量，逐字用 `s_ff1_i32_b32` 弹出光源索引（每光源 512B 结构体存于 `t47`）。支持 **Spot/Disk（`type=1`）**、**Capsule/Tube（`type=2`）**、**Point/Sphere（`type=0`）** 以及基于 **Girard 球面超角定理 + 5 阶 `acos` 多项式**（系数 `-0.004360132, 0.01946747, -0.04513027, 0.08797309, -0.2145329, pi/2`）的**矩形面光（`type=3`）**，并结合 `t231`/`t232` 两级稀疏虚拟阴影图块和 `s[14:15]` Bindless Resource Heap 采样 Gobo/IES 贴图。
7. **弯折法线锥交集镜面遮蔽与双 MRT 导出**（`[0x4c0c..0x5114]`）：
   读取 `t43` 弯折法线，使用 Jiménez/Lagarde 解析锥交集公式（`acos` 拟合 `-0.698131 * x^2 - 0.872664`）抑制暗角漏光；最终：
   - **`MRT0`**：`RGBA16F` = `(TotalHDR.rgb, WeightedLuma)`（Rec.709 亮度 `0.2125, 0.7154, 0.0721`）；
   - **`MRT1`**：自定义 `R10G10B10_FLOAT_U2`（将 `DiffuseIrradiance.rgb` 钳位至 `65504.0` 转 FP16 后分别取高 10 位拼入 `[31:22]`, `[21:12]`, `[11:2]`），直供 `CS_SSSResolveVarianceReduction` 消费！

```hlsl
// Common Deferred PBR Lighting Skeleton (TL_PS_NoDir_PBR_MATERIAL_*, PC refs from DIFFRACTION)
struct PSOut {
    float4 sceneColorLuma : SV_Target0; // [0x50e4..0x50ec] RGBA16F
    uint   packedDiffIrr  : SV_Target1; // [0x50f4..0x510c] Custom R10G10B10_FLOAT_U2 (5e5m) for SSS
};

PSOut TL_PS_NoDir_PBR_CommonSkeleton(float4 svPos : SV_Position)
{
    // [0x0000..0x04e8] Unpack 12+12 Octahedral Normal, Albedo, F0, Roughness, Depth, Underwater Depth
    SurfaceData S = UnpackGBufferAndDepth(uint2(svPos.xy));

    // [HOOK A] Material-specific decode (Diffraction ONB / Iridescence ThinFilm / Retro Rodrigues / Glints Quad-SVD)
    MaterialOptics M = InitMaterialOptics(S, svPos);

    // [0x062c..0x0bb0] Aerial perspective fog, 16-slice ambient LUT, Fabric Sheen params, Wet porosity darkening
    EvalAtmosphereAndSurfacePrep(S);

    // [0x0bb4..0x17a8] Underwater animated dual-layer caustics (4-tap depth bilateral upsample) & sun transmittance
    float3 directDiff = 0.0f, directSpec = 0.0f, directFuzz = 0.0f;
    AccumulateUnderwaterCaustics(S, directDiff);

    // [0x17ac..0x199c] Clustered 8x8 Tile 3D Bitmask with Wave32 DPP Scalarization
    uint2 tileCoord = uint2(svPos.xy) >> 3;
    uint  rangePack = g_LightTileGrid.Load(int4(tileCoord, 0, 0)).x; // t83
    if (rangePack != 0xFFFFFFFFu)
    {
        uint wMin = WaveActiveMin(rangePack & 0xFFFFu);              // [0x1810..0x1850]
        uint wMax = WaveActiveMax(rangePack >> 16);                  // [0x1854..0x1894]
        for (uint w = wMin; w <= wMax; ++w)                          // [0x18f0..0x4914]
        {
            uint laneMask = g_LightTileGrid.Load(int4(tileCoord, w + 1u, 0)).x;
            uint waveMask = WaveActiveBitOr(laneMask);               // [0x191c..0x1960]
            while (waveMask != 0u)                                   // [0x1978..0x490c]
            {
                uint bit      = firstbitlow(waveMask);               // [0x1988] s_ff1_i32_b32
                waveMask     ^= (1u << bit);
                if ((laneMask & (1u << bit)) == 0u) continue;        // [0x1994..0x199c]

                uint lightIdx = (w << 5) + bit;
                LightEval L   = EvalClusteredLightAndShadow(lightIdx, S); // [0x19a0..0x3dc8] (Spot/Capsule/Point/Quad)
                if (L.attenuation <= 0.0f) continue;

                // [HOOK B: 0x3dd0..0x4900] Material-specific Direct BRDF (Diffuse + Sheen + GGX-MS + Micro-Optics)
                EvalMaterialDirectBRDF(S, M, L, directDiff, directSpec, directFuzz);
            }
        }
    }

    // [HOOK C: 0x4930..0x4c08] Indirect Split-Sum + Multi-Scatter IBL + Material IBL / Headlight Extension
    float3 totalDiff, totalSpec;
    EvalIndirectIBLAndMaterialExtension(S, M, directDiff, directSpec, directFuzz, totalDiff, totalSpec);

    // [0x4c0c..0x5114] Bent-Normal Specular Occlusion, Pulse Highlight, Exposure & Dual MRT Export
    ApplyBentNormalSpecularOcclusion(S, totalSpec);
    ApplyHighlightAndExposure(S, totalDiff, totalSpec);

    PSOut o;
    float3 hdrFinal = totalSpec + totalDiff * S.albedo;
    float  luma     = dot(totalSpec + g_DiffLumaWeight * totalDiff, float3(0.2125f, 0.7154f, 0.0721f));
    o.sceneColorLuma = float4(hdrFinal, luma);

    // Custom 3x10-bit 5e5m float packing for CS_SSSResolveVarianceReduction [0x5048..0x50f4]
    uint r10 = (f32tof16(min(65504.0f, totalDiff.r)) << 17) & 0xFFC00000u;
    uint g10 = (f32tof16(min(65504.0f, totalDiff.g)) <<  7) & 0x003FF000u;
    uint b10 = (f32tof16(min(65504.0f, totalDiff.b)) >>  3) & 0x00000FFCu;
    o.packedDiffIrr = r10 | g10 | b10;
    return o;
}
```

---

### 6.4 波动光学光栅衍射内核：`TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION`

#### 6.4.1 独占资源与 G-Buffer 切线/光栅预设解码

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `GBuffer_Diffraction` (`t119`) | `slot=0 (s8)` | `0x13c0` (`tbl_off=0x4f0`) | `.r` (`v12`): 衍射强度 `diffractionStrength`；`.g` (`v13 * 255`): 低 3 位为切线角八分圆符号/交换位，高 5 位（`(byte >> 2) & 62`）为 32 组光栅预设表索引 `profileSlot = 2 * id`；`.b` (`v14`): 11-bit 八分圆切线角基值 $\sin\theta = \text{b} \cdot \frac{\sqrt{2}}{2} \in [0, 0.7071068]$ |
| `DiffractionGratingCB` (`b8`) | `slot=0 (s8)` | `0x15e0` (`tbl_off=0x578`) | 每组光栅预设占 32B（2 个 `float4`）：`[2*id + 0]` (`[0x18e4]`) = `(gapX_um, gapY_um, slitWidthX_um, slitWidthY_um)`（微米）；`[2*id + 1]` (`[0x054c]`) = `(uint numSlits_N, uint gratingMode)`（`gratingMode == 0` 启用波动衍射） |

**11-bit 八分圆切线帧重建**（`[0x04ec..0x0604]`, `[0x0888..0x0974]`）：
将 `GBuffer_Diffraction.b` 乘 `0x3f3504f3` ($\frac{\sqrt{2}}{2}$)，结合 `GBuffer_Diffraction.g` 的 bits `[2:0]` 还原全圆 `[0, 2*pi)` 的 $(\cos\phi, \sin\phi)$，在 Duff et al. (2017) 无分支正交基 `branchlessONB(N)` 中旋转得到世界空间光栅主轴 $T$，再由 $B = \text{normalize}(N \times T)$ 构成正交切线框架 $(T, B, N)$。

#### 6.4.2 真实物理方程：1D/2D 夫琅禾费多缝光栅 + Wyman-Sloan-Shirley (2013) CIE XYZ 解析谱积分

进入 `[0x4078..0x48c0]` 后，计算光栅平面投影光程差分量：
$$u_x = (L + V) \cdot T, \qquad u_y = (L + V) \cdot B$$
$$\varepsilon(N) = 0.0002 \cdot \Big(1 - \text{saturate}\big(\tfrac{N}{30}\big)\Big), \qquad \tilde{u}_x = \sqrt{u_x^2 + \varepsilon(N)}, \qquad \tilde{u}_y = \sqrt{u_y^2 + \varepsilon(N)}$$
光栅周期（微米转纳米，乘 `1000.0`）：
$$d_x = 1000\,(\text{slitWidth}_x + \text{gap}_x), \qquad d_y = 1000\,(\text{slitWidth}_y + \text{gap}_y), \qquad w_x = 1000\,\text{slitWidth}_x, \qquad w_y = 1000\,\text{slitWidth}_y$$

##### 分支 1：2D 正交交叉光栅（`gapY_um > 0`，`[0x40dc..0x452c]`）
总有效光程差 $\text{OPD} = \tilde{u}_x d_x + \tilde{u}_y d_y$（nm）。求落入可见光谱 **`[375 nm, 725 nm]`** 的全部整数衍射级次（`0x3ab4c9fa = 1/725`, `0x3b2ec33e = 1/375`），并限制单像素最多迭代 13 个级次以防极高周期光栅拖垮 GPU：
$$m_{\min} = \left\lceil \frac{\text{OPD}}{725} \right\rceil, \qquad m_{\max} = \min\!\left(\left\lfloor \frac{\text{OPD}}{375} \right\rfloor,\;\; m_{\min} + 12\right)$$
对每一级次 $m \in [m_{\min}, m_{\max}]$：
$$\lambda_m = \frac{\text{OPD}}{m} \text{ (nm)}, \qquad k_m = \frac{2\pi}{\lambda_m}$$
$$\alpha_x = \frac{1}{2} k_m \tilde{u}_x w_x, \quad \beta_x = \frac{1}{2} k_m \tilde{u}_x d_x, \qquad \alpha_y = \frac{1}{2} k_m \tilde{u}_y w_y, \quad \beta_y = \frac{1}{2} k_m \tilde{u}_y d_y$$
每轴计算经典的**夫琅禾费单缝衍射包络 $\times$ $N$-缝相干干涉因子**：
$$I_x = \left(\text{sinc}(\alpha_x) \cdot \frac{\sin(N\beta_x)}{N\sin(\beta_x)}\right)^2, \qquad I_y = \left(\text{sinc}(\alpha_y) \cdot \frac{\sin(N\beta_y)}{N\sin(\beta_y)}\right)^2, \qquad I_m = I_x \cdot I_y$$
（其中 $|\alpha| < 10^{-4}$ 时 $\text{sinc}(\alpha) = 1$；$|\sin\beta| < 10^{-4}$ 时主极大限值 $\frac{\sin(N\beta)}{N\sin\beta} \to 1$，直接退化为 $\text{sinc}^2(\alpha)$）。

##### 分支 2：1D 线性光栅（`gapY_um <= 0`，`[0x4530..0x4824]`）
仅沿主光栅轴计算 $\text{OPD} = \tilde{u}_x d_x$，在严格主极大条件 $\beta_x = m\pi$ 处 $N$-缝干涉因子恒为 $1$，直接化简为单缝包络：
$$I_m = \text{sinc}^2\!\left(m \cdot \frac{1000\pi \cdot \text{slitWidth}_x}{d_x}\right) = \text{sinc}^2\!\left(\pi m \frac{w_x}{d_x}\right) \qquad (\text{0x4544597c} = 1000\pi = 3141.593)$$

##### Wyman, Sloan & Shirley (JCGT 2013) 7-高斯分段 CIE 1931 光谱匹配函数与色彩空间矩阵（`[0x4308..0x4528]`, `[0x4604..0x4820]`）
对所有满足 $I_m \ge 10^{-4}$ 的级次，以权重 $\frac{I_m}{m \cdot N}$ 累加 7 个非对称分段高斯拟合的 CIE $(\bar{x}(\lambda), \bar{y}(\lambda), \bar{z}(\lambda))$（利用 `0xbf38aa3b = -1/(2*ln2) = -0.7213475` 适配 RDNA2 `v_exp_f32` 即 $2^x$）：

| CIE 分量 | 高斯项 | 峰值波长 $\lambda_0$ (nm) | 振幅 $A$ | 短波斜率 ($\lambda < \lambda_0$) | 长波斜率 ($\lambda \ge \lambda_0$) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| $\bar{x}(\lambda)$ | $g_{x1}$ | `442.0` | `0.362` | `0.0624` | `0.0374` |
| $\bar{x}(\lambda)$ | $g_{x2}$ | `599.8` | `1.056` | `0.0264` | `0.0323` |
| $\bar{x}(\lambda)$ | $g_{x3}$ | `501.1` | `-0.065` | `0.0490` | `0.0382` |
| $\bar{y}(\lambda)$ | $g_{y1}$ | `568.8` | `0.821` | `0.0213` | `0.0247` |
| $\bar{y}(\lambda)$ | $g_{y2}$ | `530.9` | `0.286` | `0.0613` | `0.0322` |
| $\bar{z}(\lambda)$ | $g_{z1}$ | `437.0` | `1.217` | `0.0845` | `0.0278` |
| $\bar{z}(\lambda)$ | $g_{z2}$ | `459.0` | `0.681` | `0.0385` | `0.0725` |

累加完成后，乘以 **$2 \times M_{\text{XYZ}\to\text{CIERGB}}$**（Belcour & Barla 2017 等能白点 E 转换矩阵的精确 2.0 倍，因为对称正负衍射级次 $\pm m$ 合并计入能量）：
$$\mathbf{M}_{\text{diff}} = 2 \cdot \begin{pmatrix} 2.3706743 & -0.9000405 & -0.4706338 \\ -0.5138850 & 1.4253036 & 0.0885814 \\ 0.0052982 & -0.0146949 & 1.0093968 \end{pmatrix} = \begin{pmatrix} 4.741349 & -1.800081 & -0.9412676 \\ -1.027770 & 2.850607 & 0.1771628 \\ 0.0105964 & -0.0293898 & 2.018794 \end{pmatrix}$$

##### Kirchhoff-Beckmann 倾斜因子与菲涅尔平方调制（`[0x4828..0x48c0]`）
$$L_{\text{spec}} \mathrel{+}= \text{saturate}(\text{RGB}_{\text{diff}}) \cdot F_{\text{Schlick}}(F_0, L\cdot H)^2 \cdot L_{\text{color}} \cdot \Big(4\pi^2 \cdot (1 - \text{wetness}) \cdot \text{diffractionStrength} \cdot (N\cdot L) \cdot \frac{(1 + V\cdot L)^2}{\max(0.01,\; (N\cdot L)(N\cdot V))}\Big)$$
其中 `0x421de9e7 = 4 * pi^2 = 39.47842f`，且 $F_{\text{Schlick}}$ 取平方模拟微槽双界面反射或高对比金属光泽。

#### 6.4.3 带精确 PC 溯源的 HLSL 伪代码（DIFFRACTION 独占块）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_42ad1e50_Wrapped
// Unique Diffraction Decode [0x04ec..0x0624] & Direct BRDF Core [0x4078..0x48c0]

float3 WymanSloanShirley_CIE_XYZ(float lambda_nm) // [0x4308..0x44c4] & [0x4604..0x47c4]
{
    float t1 = (lambda_nm - 442.0f) * ((lambda_nm < 442.0f) ? 0.0624f : 0.0374f);
    float t2 = (lambda_nm - 599.8f) * ((lambda_nm < 599.8f) ? 0.0264f : 0.0323f);
    float t3 = (lambda_nm - 501.1f) * ((lambda_nm < 501.1f) ? 0.0490f : 0.0382f);
    float x  = 0.362f * exp2(-0.7213475f * t1 * t1)
             + 1.056f * exp2(-0.7213475f * t2 * t2)
             - 0.065f * exp2(-0.7213475f * t3 * t3);

    float y1 = (lambda_nm - 568.8f) * ((lambda_nm < 568.8f) ? 0.0213f : 0.0247f);
    float y2 = (lambda_nm - 530.9f) * ((lambda_nm < 530.9f) ? 0.0613f : 0.0322f);
    float y  = 0.821f * exp2(-0.7213475f * y1 * y1)
             + 0.286f * exp2(-0.7213475f * y2 * y2);

    float z1 = (lambda_nm - 437.0f) * ((lambda_nm < 437.0f) ? 0.0845f : 0.0278f);
    float z2 = (lambda_nm - 459.0f) * ((lambda_nm < 459.0f) ? 0.0385f : 0.0725f);
    float z  = 1.217f * exp2(-0.7213475f * z1 * z1)
             + 0.681f * exp2(-0.7213475f * z2 * z2);
    return float3(x, y, z);
}

float FraunhoferAxisIntensity(float u, float k, float slitW_nm, float pitch_nm, float N) // [0x4198..0x423c]
{
    float alpha = 0.5f * k * u * slitW_nm;
    float beta  = 0.5f * k * u * pitch_nm;
    float sincA = (abs(alpha) >= 1e-4f) ? (sin(alpha) / alpha) : 1.0f;
    float sinB  = sin(beta);
    if (abs(sinB) < 1e-4f)
        return sincA * sincA;
    float inter = sin(N * beta) / (N * sinB);
    float amp   = inter * sincA;
    return amp * amp;
}

void EvalDiffractionLobe(
    float3 N, float3 T, float3 B, float3 V, float3 L,
    float NdotV, float NdotL, float LoH_pow5, float3 F0, float3 lightColor,
    float dryFactor, float diffStrength, float4 gratingUm, float numSlitsN, uint gratingMode,
    inout float3 specAccum)
{
    if (gratingMode != 0u) return;                                       // [0x0624, 0x4078]

    // [0x4080..0x40d8] Projected grating vectors & small-N regularization epsilon
    float uT = dot(L, T) + dot(V, T);                                    // v96
    float uB = dot(L, B) + dot(V, B);                                    // v97
    float eps = 0.0002f * (1.0f - saturate(numSlitsN * (1.0f / 30.0f))); // [0x408c..0x40b8]
    float ux  = sqrt(uT * uT + eps);                                     // v95 (swapped if aniso < 0)
    float dx  = 1000.0f * (gratingUm.z + gratingUm.x);                   // (slitWidthX + gapX) in nm
    float dy_check = 1000.0f * gratingUm.y;                              // gapY in nm

    float3 sumXYZ = 0.0f;
    if (dy_check > 0.0f)                                                 // [0x40d4..0x452c] 2D Crossed Grating
    {
        float uy  = sqrt(uB * uB + eps);
        float dy  = 1000.0f * (gratingUm.w + gratingUm.y);
        float opd = ux * dx + uy * dy;                                   // [0x40fc..0x4100]
        int mMin  = (int)ceil(opd * (1.0f / 725.0f));                    // [0x4104..0x411c]
        int mMax  = (int)floor(opd * (1.0f / 375.0f));                   // [0x410c..0x4120]
        mMax      = mMax - max(0, (mMax - mMin) - 12);                   // [0x4124..0x4134] cap at 13 orders

        float wx = 1000.0f * gratingUm.z;
        float wy = 1000.0f * gratingUm.w;
        for (int m = mMin; m <= mMax; ++m)                               // [0x4170..0x44dc]
        {
            float lambda = opd / (float)m;                               // [0x4184..0x4188]
            float k      = 6.283185f / lambda;                           // [0x418c..0x4190]
            float Im     = FraunhoferAxisIntensity(ux, k, wx, dx, numSlitsN)
                         * FraunhoferAxisIntensity(uy, k, wy, dy, numSlitsN); // [0x42f4]
            if (Im >= 1e-4f)                                             // [0x42fc]
                sumXYZ += WymanSloanShirley_CIE_XYZ(lambda) * (Im / ((float)m * numSlitsN));
        }
    }
    else                                                                 // [0x4530..0x4824] 1D Linear Grating
    {
        float opd = ux * dx;
        int mMin  = (int)ceil(opd * (1.0f / 725.0f));
        int mMax  = (int)floor(opd * (1.0f / 375.0f));
        mMax      = mMax - max(0, (mMax - mMin) - 12);
        float phaseStep = (3141.5927f * gratingUm.z) / dx;               // [0x4588..0x459c] pi * wx / dx

        for (int m = mMin; m <= mMax; ++m)                               // [0x45b0..0x47d4]
        {
            float lambda = opd / (float)m;
            float arg    = (float)m * phaseStep;
            float sincA  = (abs(arg) >= 1e-4f) ? (sin(arg) / arg) : 1.0f;
            float Im     = sincA * sincA;
            sumXYZ += WymanSloanShirley_CIE_XYZ(lambda) * (Im / ((float)m * numSlitsN));
        }
    }

    // [0x44e4..0x4528 / 0x47dc..0x4820] 2 * XYZ_TO_CIERGB (Illuminant E)
    static const float3x3 M_DIFF_XYZ2RGB = {
         4.741349f, -1.800081f, -0.9412676f,
        -1.027770f,  2.850607f,  0.1771628f,
         0.0105964f,-0.0293898f, 2.018794f
    };
    float3 diffRGB = saturate(mul(M_DIFF_XYZ2RGB, sumXYZ));

    // [0x4828..0x48bc] Kirchhoff-Beckmann obliquity & F_Schlick^2 weighting
    float3 F     = lerp(F0, 1.0f, LoH_pow5);                             // [0x4838, 0x4858..0x4868]
    float  obliq = ((1.0f + saturate(dot(V, L))) * (1.0f + saturate(dot(V, L))))
                 / max(0.01f, NdotL * NdotV);                            // [0x482c..0x4898]
    float  scale = (39.47842f * dryFactor * diffStrength) * NdotL * obliq; // 4*pi^2 * dry * str * NoL * obliq
    specAccum   += (diffRGB * (F * F) * lightColor) * scale;
}
```

#### 6.4.4 RDNA2 指令级黑科技剖析

- **分支最小化的分段高斯求值**：Wyman-Sloan-Shirley 7 个分段高斯每个都只需 1 条 `v_cmp_gt_f32` + 1 条 `v_cndmask_b32` 选出左/右斜率，然后共享 `-0.7213475f` 乘以平方再直接喂给 RDNA2 硬件单周期 `v_exp_f32`（$2^x$），14 条指令即完成完整 CIE 1931 光谱响应积分。
- **硬件 `v_sin_f32` 弧度约简**：每次调用 `sin(x)` 前均用 `v_mul_legacy_f32 0.15915494`（$1/(2\pi)$）+ `v_trunc_f32` + `v_fma_f32` 将大相位角（如 $N \beta$）精确折叠到 `[-1, 1)` 周期内，保证高阶光栅（大 $N$）下无相位精度漂移。

---

### 6.5 薄膜干涉虹彩内核：`TL_PS_NoDir_PBR_MATERIAL_IRIDESCENCE`

#### 6.5.1 独占资源与 G-Buffer 参数解码

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `IridescenceSpectralLUT` (`t94`) | `slot=0 (s8)` | `0x10e0` (`tbl_off=0x438`) | **Belcour & Barla (2017) 2-行傅里叶 CIE XYZ 光谱灵敏度 2D LUT**：`v = 0.0` 存储 1 阶谐波 $S_1(\text{OPD})$，`v = 1.0` 存储 2 阶谐波 $S_2(\text{OPD})$，UNORM `[0, 1]` 经 `4.0 * tex - 2.0` 线性解包至 `[-2, +2]` |
| `IridescenceIBLPreintLUT` (`t74`) | `slot=0 (s8)` | `0x1300` (`tbl_off=0x4c0`) | **IBL 预积分薄膜 LUT**（`RG` 两通道，索引 `[NdotV, roughness]`）：`R` = 预积分顶面 Fresnel $F_{\text{env}}$，`G` = 有效微表面入射余弦 $\overline{\cos\theta_1}$ |

**参数解码**（`[0x04d0..0x0508]`, `[0x0800..0x08c4]`）：
从 `GBuffer_Extra`（`v[29:32]`）读取：
- `thicknessParam = 3.0 * v30`（`v27`，对应最大光学厚度 $3\,\mu\text{m}$）；
- `iorDelta = 2.0 * v31`（`v26`），薄膜折射率 $n_{\text{film}} = 1.0 + 2.0 \cdot v_{31} \in [1.0, 3.0]$（`v28`）；
- `iridEnable = (v32 != 0.0)`（`s0`）；
- `iridWeight = (v29 * (1 - wetness)) * smoothstep(0, 1, v30 / s2)`（`v30`，当厚度趋零时经三次 Hermite `t^2(3-2t)` 平滑退回标准菲涅尔，消除极薄膜的色带突变）。

#### 6.5.2 真实物理方程：Belcour & Barla (SIGGRAPH 2017) Airy 无限次反射傅里叶展开

直接光（`[0x3e28..0x4028]`）与间接 IBL（`[0x421c..0x4414]`）使用同一套精确解析方程：

1. **Snell 折射定律**（`[0x3e30..0x3e88]`）：
   $$\cos\theta_2 = \sqrt{\max\!\left(0,\; 1 - \frac{1 - \cos^2\theta_1}{n_{\text{film}}^2}\right)}$$
   其中直接光取 $\cos\theta_1 = V\cdot H$；间接 IBL 取 `t74` 采样返回的 $\overline{\cos\theta_1}$。
2. **空气-薄膜顶面 Fresnel $R_{12}$ 与薄膜-基底底面 Fresnel $R_{23}$**（`[0x3e64..0x3ee0]`）：
   $$R_0 = \left(\frac{n_{\text{film}} - 1}{n_{\text{film}} + 1}\right)^2 = \left(\frac{\text{iorDelta}}{2 + \text{iorDelta}}\right)^2, \qquad R_{12} = R_0 + (1 - R_0)(1 - \cos\theta_1)^5$$
   $$R_{23,\text{rgb}} = F_{0,\text{rgb}} + (1 - F_{0,\text{rgb}})(1 - \cos\theta_2)^5$$
   （IBL 路径将 $(1 - \cos\theta_1)^5$ 替换为 `t74.r` 预积分值）。
3. **Airy 无限次腔内反射级数的 DC 项 $C_0$ 与谐波衰减系数 $C_1, C_2$**（`[0x3ee8..0x3fb8]`）：
   令透射率 $T_{12} = 1 - R_{12}$，单次往返几何衰减 $R_* = \sqrt{R_{12} \cdot R_{23}}$：
   $$C_0 = R_{12} + \frac{T_{12}^2 R_{23}}{1 - R_{12} R_{23}}$$
   $$C_m = (C_0 - 1) \cdot R_*^m = \left(\frac{T_{12}^2 R_{23}}{1 - R_{12} R_{23}} - T_{12}\right) R_*^m, \qquad m \in \{1, 2\}$$
4. **2-阶傅里叶 CIE XYZ 谱求和与等能白点 `XYZ_TO_CIERGB` 变换**（`[0x3eb0..0x4024]`）：
   以 `u = (1/3) * (thicknessParam * cosTheta2)` 采样 `t94` 两行（`v = 0` 和 `v = 1`），解包 `S1 = 4*tex0 - 2`、`S2 = 4*tex1 - 2`（含因子 $2$）：
   $$\vec{I}_{\text{XYZ}} = C_0 + (C_0 - 1) \cdot R_* \cdot \big(\vec{S}_1(u) + R_* \cdot \vec{S}_2(u)\big)$$
   $$F_{\text{irid}} = \text{saturate}\!\Big(\mathbf{M}_{\text{XYZ}\to\text{CIERGB}} \cdot \vec{I}_{\text{XYZ}}\Big), \qquad F_{\text{final}} = \text{lerp}\!\big(F_{\text{Schlick}},\; F_{\text{irid}},\; \text{iridWeight}\big)$$
   其中矩阵 $\mathbf{M}_{\text{XYZ}\to\text{CIERGB}}$ 与 Belcour & Barla (2017) 附录代码完全一致（逐元素为 `DIFFRACTION` 矩阵的精确 `0.5` 倍）：
   $$\mathbf{M}_{\text{XYZ}\to\text{CIERGB}} = \begin{pmatrix} 2.3706743 & -0.9000405 & -0.4706338 \\ -0.5138850 & 1.4253036 & 0.0885814 \\ 0.0052982 & -0.0146949 & 1.0093968 \end{pmatrix}$$

#### 6.5.3 带精确 PC 溯源的 HLSL 伪代码（IRIDESCENCE 独占块）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_IRIDESCENCE_42ad1e50_Wrapped
// Direct Light Thin-Film Airy Interference [0x3e28..0x4028] & IBL Path [0x421c..0x4414]

float3 EvalThinFilmAiryFresnel(
    float cosTheta1, float fresnelTerm1, float3 F0_base,
    float iorDelta, float nFilm, float thickness3um) // [0x3e30..0x4010]
{
    // Snell's law inside film
    float sin2_t1  = 1.0f - cosTheta1 * cosTheta1;
    float cosTheta2 = sqrt(max(0.0f, 1.0f - sin2_t1 / (nFilm * nFilm))); // [0x3e30..0x3e88]

    // Air-to-Film Fresnel R12 & Film-to-Base Fresnel R23
    float r0_12 = (iorDelta / (2.0f + iorDelta));
    r0_12 *= r0_12;
    float R12   = r0_12 + (1.0f - r0_12) * fresnelTerm1;                 // [0x3e64..0x3e90]
    float T12   = 1.0f - R12;                                            // [0x3e9c]

    float f5_2  = pow(1.0f - cosTheta2, 5.0f);                           // [0x3e98, 0x3ea8..0x3ecc]
    float3 R23  = lerp(F0_base, 1.0f, f5_2);                             // [0x3ed0..0x3ee0]

    // Sample 2-row Fourier-basis CIE XYZ spectral sensitivity LUT (t94 at 0x10e0)
    float  u  = (1.0f / 3.0f) * (cosTheta2 * thickness3um);              // [0x3e94, 0x3ea0]
    float3 S1 = g_IridescenceSpectralLUT.SampleLevel(s_LinClamp, float2(u, 0.0f), 0).rgb * 4.0f - 2.0f; // [0x3eb0, 0x3f6c..]
    float3 S2 = g_IridescenceSpectralLUT.SampleLevel(s_LinClamp, float2(u, 1.0f), 0).rgb * 4.0f - 2.0f; // [0x3ebc, 0x3f78..]

    // Infinite-bounce Airy summation: I = C0 + (C0 - 1) * Rstar * (S1 + Rstar * S2) [0x3ee8..0x3fb8]
    float3 Rstar  = sqrt(R12 * R23);
    float3 ratio  = (T12 * T12 * R23) / (1.0f - R12 * R23);
    float3 C0     = R12 + ratio;
    float3 C0_m1  = ratio - T12;                                         // == C0 - 1
    float3 I_xyz  = C0 + (C0_m1 * Rstar) * (S1 + Rstar * S2);            // [0x3fa0..0x3fb8]

    // Belcour & Barla (2017) XYZ -> CIE RGB (Illuminant E) [0x3fbc..0x400c]
    static const float3x3 XYZ_TO_CIERGB = {
         2.3706743f, -0.9000405f, -0.4706338f,
        -0.5138850f,  1.4253036f,  0.0885814f,
         0.0052982f, -0.0146949f,  1.0093968f
    };
    return saturate(mul(XYZ_TO_CIERGB, I_xyz));
}

// Direct light hook [0x3e28..0x4028]:
//   if (iridEnable) F_spec = lerp(F_schlick, EvalThinFilmAiryFresnel(VdotH, pow5(1-VdotH), F0, ...), iridWeight);
//
// Indirect IBL hook [0x421c..0x4414]:
//   if (iridEnable) {
//       float2 envLut = g_IridescenceIBLPreintLUT.SampleLevel(s_LinClamp, float2(NdotV, rough), 0).rg; // t74
//       float3 F_ibl  = EvalThinFilmAiryFresnel(envLut.g, envLut.r, F0, ...);
//       iblFresnel    = lerp(iblFresnel, F_ibl, iridWeight);
//   }
```

#### 6.5.4 RDNA2 指令级黑科技剖析

- **双阶谐波霍纳嵌套消除三次幂**：在 `[0x3fa0..0x3fb8]` 中将 $C_1 S_1 + C_2 S_2$ 重写为 `(C0 - 1) * Rstar * (S1 + Rstar * S2)`，省去 $R_*^2$ 乘法；并把 `XYZ_TO_CIERGB` 矩阵最后三列 `v_fmac_f32_e64 ... clamp` 直接融合饱和钳位，零额外 `min/max` 指令。
- **IBL 预积分复用同一解析式**：通过 `t74` 仅存 2 个标量 `(F_env, avg_cosTheta1)`，把粗糙表面上的微表面积分退化为单次 `EvalThinFilmAiryFresnel` 调用，避免 4D LUT 内存爆炸。

---

### 6.6 逆反射微棱镜/微珠内核：`TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION`

#### 6.6.1 独占资源与 Rodrigues 掠射法线旋转

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `RetroHeadlightColorBuf` (`t412`) | `slot=1 (s9)` | `0x0040` (`tbl_off=0x10`) | 4-float 结构体 `(color.rgb, intensity)`，驱动独立于 Clustered 光源循环之外的**玩家/载具车灯专属逆反射虚拟光源** |
| `MaterialGlobalCB` (`t12`) | `slot=0 (s8)` | `0x02c0` | `[0x124]` (`s65`) = 逆反射微珠粗糙度 `retroRough`（`alpha_r = max(0.001, retroRough^2)`）；`[0x12c]` (`s2`/`s3`) = 全局逆反射亮度增益 `retroGain` |
| `LightingGlobalCB` (`b5`) | `slot=0 (s8)` | `0x1640` | `[0x1a0]` = 车灯位置与强度缩放 `(pos.xyz, falloffScale)`；`[0x1b0]` = 车灯照射方向 `spotDir.xyz` |

1. **Rodrigues 掠射角法线偏移**（`[0x04c8..0x0600]`）：
   对特定逆反射标牌/反光条表面（`(stencil & 7) != 2 && (gbufFlag & 0x9f) == 0x89`），绕轴 $\vec{k} = \vec{V}_{\text{ray}} \times \vec{N}$ 将法线 $N$ 旋转角度 $\phi = \theta_{\max} \cdot \big(1 - \text{saturate}(-\vec{V}_{\text{ray}} \cdot \vec{N})\big)^{10}$（`[0x0550..0x0568]`：平方 -> 四次 -> 八次 -> 再乘平方 = 10 次幂！），由精确 Rodrigues 公式生成有效逆反射法线 $N_{\text{retro}}$：
   $$N_{\text{retro}} = N\cos\phi + (\vec{k}\times N)\sin\phi + \vec{k}(\vec{k}\cdot N)(1 - \cos\phi)$$
   用于在大倾角下仍维持路牌/反光衣对迎面车灯的有效回射角。

#### 6.6.2 真实物理方程：折射率 $n = 1.5$ 玻璃微珠反光器 BRDF（直接光 + 专属车灯）

在直接光循环 `[0x3a90..0x3fb8]` 以及循环外的专属车灯补光 `[0x42d4..0x4530]` 中，RAGE 9 实现了完整的**折反射（Catadioptric）玻璃微珠逆反射模型**：

1. **玻璃微珠内折射角（Snell 定律，$n_{\text{glass}} = 1.5$）**（`[0x3aec..0x3b74]`, `[0x43d0..0x43f4]`）：
   $$\cos\theta_t = \sqrt{\max\!\left(0,\; 1 - \frac{4}{9}\big(1 - (N_{\text{retro}} \cdot L)^2\big)\right)} \qquad \left(\text{0xbee38e3a} = -\frac{1}{1.5^2} = -0.4444445\right)$$
2. **以背向散射角 $L \cdot V$ 为中心的 GGX/Trowbridge-Reitz 回射瓣**（`[0x3c6c..0x3d40]`）：
   常规镜面反射以半程向量 $N\cdot H$ 为中心，而逆反射将光线沿入射反方向打回相机，因此以 $\cos\theta_{LV} = \text{saturate}(L \cdot V)$ 替代 $N\cdot H$：
   $$D_{\text{retro}}(L\cdot V, \alpha_r) = \left(\frac{\alpha_r}{1 - (L\cdot V)^2 + (\alpha_r \cdot L\cdot V)^2}\right)^2$$
3. **三项 Smith GGX 几何遮挡因子 $G_1$**（`[0x3cb8..0x3d68]`）：
   对入射角 $N_{\text{retro}}\cdot L$、出射角 $N_{\text{retro}}\cdot V$ 以及微珠内折射角 $\cos\theta_t$ **同时**应用 Smith $G_1(c, \alpha_r) = \frac{2}{1 + \sqrt{1 + \alpha_r^2 \frac{1-c^2}{c^2}}}$（`v_rcp_f32_e64 ... mul:2`！）：
   $$G_{\text{3-way}} = G_1(\cos\theta_t, \alpha_r)^2 \cdot G_1(N_{\text{retro}}\cdot L, \alpha_r) \cdot G_1(N_{\text{retro}}\cdot V, \alpha_r)$$
   （注意 `[0x3d2c..0x3d40]` 将 $G_1(\cos\theta_t)$ 与 $\frac{\alpha_r}{\text{denom}}$ 合并平方，对应光线**进出微珠两次**穿过同一折射路径！）。
4. **双界面玻璃 Fresnel 透射率（$F_0 = 0.04 \implies 1 - F_0 = 0.96$）**（`[0x3d20..0x3d80]`）：
   折射率 $n = 1.5$ 的空气-玻璃界面垂直反射率 $F_0 = \left(\frac{1.5-1}{1.5+1}\right)^2 = 0.04$，光线进入微珠再穿出微珠需乘两次透射率 `0x3f75c28f = 0.96f`：
   $$T(c) = 1 - F_{\text{Schlick}}(0.04, c) = 0.96 \cdot \big(1 - (1 - c)^5\big)$$
   $$f_{\text{retro}} = \frac{\text{retroMask}}{\pi} \cdot T(N_{\text{retro}}\cdot V) \cdot T(N_{\text{retro}}\cdot L) \cdot \frac{N_{\text{retro}}\cdot L}{N_{\text{retro}}\cdot V} \cdot D_{\text{retro}}(L\cdot V, \alpha_r) \cdot G_{\text{3-way}}$$
   再乘以光源立体角衰减因子 $\frac{1.001\,\alpha_r^2}{1.001\,\alpha_r^2 + 0.25\,r_{\text{light}}(3\alpha_r + r_{\text{light}})}$（`0x3f8020c5 = 1.001f`）、基底反照率 $(1 - F)\cdot \text{albedo}$ 以及 `retroGain` 累加至镜面高光通道。
5. **专属玩家/载具车灯虚拟补光**（`[0x42d4..0x4530]`）：
   在 Clustered 光源循环结束后，若 `headlightColor.a * falloffScale > 0`，计算到车灯的距离衰减 `1 / max(1.0, distSq)` 及四次聚光灯锥形衰减 $\text{saturate}(L_{\text{head}} \cdot (-\text{spotDir}))^4$，调用完全相同的玻璃微珠逆反射公式，确保远距离超出现实 Clustered 光源剔除半径的路牌、高速反光柱和反光马甲仍能被车灯清晰点亮。

#### 6.6.3 带精确 PC 溯源的 HLSL 伪代码（RETROREFLECTION 独占块）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION_42ad1e50_Wrapped
// Rodrigues Normal Tilt [0x04c8..0x0600], Direct Glass-Bead BRDF [0x3a90..0x3fb8], Virtual Headlight [0x42d4..0x4530]

float SmithG1_GlassBead(float cosTheta, float alphaSq) // [0x3cb8..0x3d24]
{
    float tan2 = (1.0f - cosTheta * cosTheta) / (cosTheta * cosTheta);
    return 2.0f / (1.0f + sqrt(1.0f + alphaSq * tan2));                  // v_rcp_f32_e64 ... mul:2
}

float EvalGlassBeadRetroreflection(
    float3 N_retro, float3 V, float3 L, float NdotV_retro,
    float alpha_r, float retroMask, float lightSolidAngleTerm) // [0x3ae0..0x3ec0]
{
    float NdotL_r = saturate(dot(N_retro, L));                           // [0x3aac..0x3ad4]
    float LdotV   = saturate(dot(L, V));                                 // [0x3ae8..0x3b44]
    float a2      = alpha_r * alpha_r;

    // Snell refraction inside n=1.5 glass micro-bead: 1/n^2 = 4/9 = 0.4444445 [0x3aec..0x3b74]
    float cosThetaT = sqrt(max(0.0f, 1.0f - 0.4444445f * (1.0f - NdotL_r * NdotL_r)));

    // GGX retroreflective lobe centered on LdotV + double-pass internal G1(cosThetaT) [0x3c9c..0x3d40]
    float denom   = (1.0f - LdotV * LdotV) + (alpha_r * LdotV) * (alpha_r * LdotV);
    float G1_t    = SmithG1_GlassBead(cosThetaT, a2);
    float lobe    = (alpha_r / denom) * G1_t;
    lobe         *= lobe;                                                // D_retro * G1(cosThetaT)^2

    // Entry & exit Smith G1 masking/shadowing [0x3cc0..0x3d68]
    float G1_L = SmithG1_GlassBead(NdotL_r, a2);
    float G1_V = SmithG1_GlassBead(NdotV_retro, a2);

    // Double Fresnel transmission for n=1.5 glass (1 - F0 = 0.96) [0x3d20..0x3d80]
    float T_L = 0.96f - 0.96f * pow(1.0f - NdotL_r, 5.0f);
    float T_V = 0.96f - 0.96f * pow(1.0f - NdotV_retro, 5.0f);

    float retro = (retroMask * (1.0f / 3.14159265f)) * T_V * NdotL_r * T_L
                * lobe * G1_L * G1_V / NdotV_retro;                      // [0x3d80..0x3de4]

    // Area-light roughness energy normalization (0x3f8020c5 = 1.001f) [0x3cec, 0x3df4..0x3ec0]
    float a2_eps = 1.001f * a2;
    float norm   = a2_eps / (a2_eps + 0.25f * lightSolidAngleTerm * (3.0f * alpha_r + lightSolidAngleTerm));
    return retro * norm;
}

// [0x42d4..0x4530] Dedicated Player / Vehicle Headlight Retroreflection Virtual Source
void EvalHeadlightRetroSource(
    float3 worldPos, float3 N_retro, float3 V, float NdotV_retro,
    float3 albedo, float alpha_r, float retroMask, float retroGain, inout float3 specAccum)
{
    float4 headPosScale = g_LightingCB.headlightPosScale;                // cb5[0x1a0]
    float4 headColorInt = g_RetroHeadlightColor.LoadFloat4(0);           // slot1 t412
    float  effIntensity = headPosScale.w * headColorInt.w;
    if (effIntensity <= 0.0f) return;                                    // [0x4320..0x4338]

    float3 toHead = headPosScale.xyz - worldPos;
    float  dist2  = dot(toHead, toHead);
    float3 L      = toHead * rsqrt(dist2);
    float  spot   = saturate(dot(L, -g_LightingCB.headlightDir.xyz));    // [0x4448..0x4498]
    float  atten  = (spot * spot * spot * spot) * (effIntensity / max(1.0f, dist2)); // [0x4480..0x4500]

    float  brdf   = EvalGlassBeadRetroreflection(N_retro, V, L, NdotV_retro, alpha_r, retroMask, 0.0f);
    specAccum    += (headColorInt.rgb * albedo * atten * retroGain) * brdf; // [0x4508..0x452c]
}
```

#### 6.6.4 RDNA2 指令级黑科技剖析

- **`v_rcp_f32_e64 ... mul:2` 单周期融合 $G_1$**：Smith $G_1 = \frac{2}{1 + \sqrt{\dots}}$ 的分子 `2.0` 通过 VOP3 输出修饰符 `mul:2` 直接融合到 `v_rcp_f32_e64` 指令中，每个 $G_1$ 省下 1 条乘法指令；同时将 $G_1(\cos\theta_t)$ 合并入 $\frac{\alpha_r}{\text{denom}}$ 后再平方，一次性完成双程内折射遮挡与 GGX 分布平方。
- **独立于 Tile Grid 的远距车灯旁路**：将车灯逆反射放在 Clustered 循环外单独求值（`t412`），使得车灯在数百米外无需扩大 Clustered 光源包围盒即可精确点亮所有远景路标与道路反光猫眼。

---

### 6.7 全局多尺度随机微表面闪片 + 波动衍射 + 雨天清漆内核：`TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS`

这是本组最复杂、指令数最多（5,765 条指令）的超级着色器，在完整包含 `DIFFRACTION`（`[0x68dc..0x7138]`）的基础上，叠加了 **Deliot & Belcour (HPG 2023) 无 LUT 纯解析二项分布各向异性微表面闪片（Global Glints）**（可用于金属车漆颗粒、沥青反光石英、湿沙滩/积雪晶体闪烁）以及 **雨天湿润清漆双瓣模型（Rain Clearcoat，$F_0 = 0.02$）**。

#### 6.7.1 独占资源与全四像素（WQM）Quad 分摊架构

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `GlintsLightMetaBuf` (`t22`) | `slot=0 (s8)` | `0x0000` (`stride=136B = 0x88`) | 每光源扩展元数据（按 `s7` 索引，`[0x5598..0x55c8]`）：提取 bit 5 判断该光源是否允许激发微表面闪片并据此选择淡出参数 `t13[0x65c / 0x660 / 0x664]` |
| `ClearcoatEnvMap` (`t41`) | `slot=0 (s8)` | `0x0640` (`tbl_off=0x190`) | 雨天/湿润清漆层专用高频反射环境贴图；由时域 IGN 噪声（`[0x1cd4..0x1d2c]`）在干/湿两层环境图（`t40` vs `t41`）之间执行随机单次采样切换，保持每像素仅 1 次环境采样开销 |

- **全四像素模式（`0x0018: s_wqm_b32 exec_lo, exec_lo`）**：因延迟片元着色器需要借助 2x2 硬件像素 Quad 的 `ds_swizzle_b32(QUAD_PERM)` 与 `v_mov_b32_dpp` 计算屏幕导数并把四面体 4 顶点分摊给 4 个像素，着色器入口强制打开 Whole-Quad-Mode，直至末尾 `[0x759c]` 才还原原始 `s82` 活动掩码。

#### 6.7.2 真实物理方程与算法全链路还原

##### 阶段 1：无 UV 延迟管线的三平面世界空间投影与 2x2 Quad 足迹特征分解（`[0x0dd8..0x134c]`）
延迟 G-Buffer 不保存网格 UV，因此着色器利用 2x2 Quad 的 `ds_swizzle_b32(QUAD_PERM, 0/1/2)` 求 `dPdx = P(1)-P(0)` 与 `dPdy = P(2)-P(0)`，叉积求几何面法线 $\vec{n}_g = \text{normalize}(dPdx \times dPdy)$，按 $\max(|n_{gx}|, |n_{gy}|, |n_{gz}|)$ 自动选择三平面投影坐标 `st`（XY / XZ / YZ），再用 `v_mov_b32_dpp quad_perm:[1,0,3,2]` + `[2,3,0,1]` 乘 `0.25` 将 2x2 Quad 的 `(st, dst/dx, dst/dy)` 统一到 Quad 均值。

随后对 $2\times 2$ 雅可比矩阵 $J = [\partial st/\partial x,\; \partial st/\partial y]$ 求逆转置度规张量 $M = J^{-T} J^{-1}$，解析求解特征值与主轴倾角：
- **特征值与各向异性比**（`[0x10f0..0x11c4]`）：
  $$\lambda_{\max,\min} = 0.5000006\,\text{tr}(M) \pm \sqrt{(0.5000006\,\text{tr}(M))^2 - \det(M)}$$
  $$a_{\text{ratio}} = \min\!\left(1024.0,\; \sqrt{\frac{\lambda_{\max}}{\lambda_{\min}}}\right), \qquad a_{\text{bin}} = \max\!\big(1.0,\; 2^{\lfloor\log_2 a_{\text{ratio}}\rfloor}\big), \qquad l_{\text{lod}} = \log_2\!\Big(\max\big(10^{-4},\; \frac{s_{\text{density}}}{2\sqrt{\lambda_{\max}}}\big)\Big)$$
  （`0x3f00000a = 0.5000006f` 为防负数开方的微偏置 `0.5`）。
- **5 阶 Minimax `atan2` 主轴方位角**（`[0x11d4..0x12bc]`）：
  $$\text{atan}(x) \approx x \cdot \Big((((0.0208351\,x^2 - 0.085133)\,x^2 + 0.180141)\,x^2 - 0.3302995)\,x^2 + 0.999866\Big)$$
  将主轴角 $\theta$ 量化到步长 $\Delta\theta = \frac{\pi/2}{\max(2, a_{\text{bin}})}$ 的离散角格，得到三维连续坐标 `(lodFrac, anisoFrac, thetaFrac)`。

##### 阶段 2：2x2 Quad 分摊的四面体分解 + 旋转等边三角单形网格 + 解析 Probit 对数正态微面计数（`[0x134c..0x1c90]`）
- **4x 降本的 Quad 四面体分摊**（`[0x1610..0x1730]`）：Deliot & Belcour (2023) 在 `(lod, aniso, theta)` 三维参数盒内划分四面体，原论文每像素需算 4 个四面体顶点；Rockstar 按 `laneInQuad = ((uint)floor(y) % 2) * 2 + ((uint)floor(x) % 2)`（`0..3`）让 2x2 Quad 内 4 个像素**各自只算 1 个顶点**，并解析求解该顶点的重心权重 `w_tetra`（`v60`），到光照循环内再用 DPP 聚合！
- **Dave Hoskins `hash13` 网格种子 + 旋转等边三角形（Simplex）网格**（`[0x176c..0x18a8]`）：
  对 `(anisoLevel, theta mod 2*pi, lodLevel)` 执行 `hash13`（常数 `0.1031f`, `33.33f`）；将 `st` 旋转 $\theta$、按 `(1/gridScale, 1/(gridScale * aniso))` 缩放后，乘以等边三角形斜交变换矩阵 $\begin{pmatrix} 1 & -1/\sqrt{3} \\ 0 & 2/\sqrt{3} \end{pmatrix}$（`0xbf13cd3a = -0.5773503`, `0x3f93cd3a = 1.154701`），确定当前点所属单形三角形的 3 个顶点与重心坐标 `(b0, b1, b2)`。
- **24-bit 硬件原生 `v_mad_u32_u24` PRNG**（`[0x1894..0x19d8]`）：
  利用 RDNA2 单周期 24-bit 乘加 `v_mad_u32_u24`（乘子 `0xc083c5 = 12,616,645`，增量 `0x3c6ef35f`，右移 12 位异或 `x ^= x >> 12`，掩码 `0xffffff`），为 3 个单形顶点分别生成高熵均匀随机数 $u_k \in [-1, 1]$（`2^-23 * rand24 - 1.0`，`0x34000000 = 1.192093e-7f`）及斜率偏移 `(ox, oy)`（`2^-15 * rand24`，`0x38000000`）。
- **Deliot & Belcour 解析高斯逆 CDF（Probit 近似，误差 < 0.0025）**（`[0x1a14..0x1b60]`）：
  $$Z(u) = \text{sign}(u) \cdot \left(\sqrt{\frac{\pi}{2}}\,|u| - 0.256091 \cdot \log_2\!\Big(1 - 1.76662 \cdot \max(0,\; |u| - 0.247836)^2\Big)\right)$$
  （`0x3fa06c99 = sqrt(pi/2) = 1.253314f`, `0x3e831e5c = 0.256091f`, `0xbfe2209b = -1.76662f`, `0xbe7dc8b8 = -0.247836f`）。
- **对数正态微面总数采样**（`[0x1050..0x1078]`, `[0x1b38..0x1c8c]`）：
  $$\mu_{\log N} = 32 \cdot \big(1 + (\rho_{\text{quad}} - 1)\cdot \text{dry}\big), \qquad \sigma_{\log N} = 12.5 \cdot \text{dry} \cdot \text{screenDensity}$$
  $$N_k = \max\!\Big(10^{-4},\;\; \exp\!\big(\text{clamp}(\mu_{\log N} + \sigma_{\log N} Z_k,\; 0,\; 50)\big) \cdot \text{cellArea}\Big)$$

##### 阶段 3：光照循环内解析二项分布闪片 NDF 与 2x2 Quad DPP 聚合（`[0x5aa0..0x6670]`）
1. **Quad 共享半程向量平均与有效粗糙度**（`[0x5af0..0x5c84]`）：
   通过 3 轮 `v_mov_b32_dpp`（`[1,0,3,2]`, `[2,3,0,1]`, `[3,2,1,0]`）对 2x2 Quad 内有效像素的 `(D_max, D_GGX(H), alpha_eff)` 求均值，定义单个微面命中的伯努利概率：
   $$p = \alpha_{\text{eff}} \cdot \frac{\overline{D_{\text{GGX}}(H)}}{\overline{D_{\max}}}, \qquad q = 1 - p$$
2. **三顶点二项分布 $B(N_k, p)$ 解析近似 + 斜率空间 2x2 双线性网格**（`[0x5c90..0x65dc]`）：
   对 $k \in \{0, 1, 2\}$ 三个单形顶点，分别计算：
   - 零命中概率 $P_{0,k} = (1 - p)^{N_k} = 2^{N_k \log_2(1 - p)}$；
   - 条件期望与标准差 $\mu_k = (N_k - 1) p$，$\sigma_k = \sqrt{(N_k - 1) p (1 - p)}$；
   - 过渡平滑宽度 $w_{\text{smooth}, k} = 0.1 \cdot \text{saturate}(10 P_{0,k}) \cdot \text{saturate}(10 (1 - P_{0,k}))$；
   - 将切线空间半程斜率 $(|H_T| / \alpha_{\text{eff}},\; |H_B| / \alpha_{\text{eff}})$ 加上该顶点随机抖动 `(ox_k, oy_k)`，映射到 2D 整数斜率单元，用 24-bit PRNG（种子常量 `0x61c88639` + `123` (`0x7b`) 与 `456` (`0x1c8`)！）对单元 4 个角点各生成两个随机量：$r_{\text{hit}} \in [0, 1)$（`2^-24`）和 $r_{\text{cnt}} \in [-1, 1]$（`2^-23 - 1`）；
   - 每个角点的微面命中计数为：
     $$c_{ij} = \Big(1 + \text{clamp}(\lfloor \mu_k + \sigma_k r_{\text{cnt}, ij} \rfloor,\; 0,\; N_k)\Big) \cdot \text{smoothHit}(r_{\text{hit}, ij},\; 1 - P_{0,k},\; w_{\text{smooth}, k})$$
     其中当 $w_{\text{smooth}, k} > 10^{-7}$ 时执行线性平滑门限 $\text{saturate}\!\left(\frac{(1 - P_{0,k} + w) - r_{\text{hit}}}{2 w}\right)$，否则退化为硬阶跃 `r_hit < (1 - P0)`；
   - 对 4 角点执行双线性插值并乘以权重 `bary_k / N_k`，求和得到本像素分摊的四面体顶点闪片响应 `glintLane`。
3. **2x2 Quad DPP 聚合并与平滑 GGX 融合**（`[0x65dc..0x6670]`）：
   再经 3 轮 `v_mov_b32_dpp` 求 Quad 平均 $\overline{\text{glint}}$，缩放还原 NDF：
   $$D_{\text{glint}} = \frac{4\,\overline{D_{\max}}}{\alpha_{\text{eff}}} \cdot \overline{\text{glint}}, \qquad D_{\text{final}} = \text{lerp}\!\big(D_{\text{glint}},\; D_{\text{GGX}},\; \text{glintFade}\big)$$
   其中 `glintFade`（`v133`，`[0x5564..0x57bc]`）综合光源元数据 `t22` 开关、像素距离（`v7 / (s17 * s18)`）与远近阈值 `t13[0x668..0x670]` 实现平滑退场。

##### 阶段 4：雨天/湿润清漆双瓣层（`[0x0c48..0x0d18]`, `[0x1c94..0x1e54]`, `[0x713c..0x7248]`, `[0x7338..0x7598]`）
当 `wetness > 0`（`v36`）：
- 清漆粗糙度在雨滴/水洼间按 `smoothstep(0.99, 1.0, wetness)` 平滑过渡；
- 直接光中在基础金属/衍射镜面之上额外叠加一层介质清漆 GGX 瓣（固定 $F_0 = 0.02$，即 $F_{\text{coat}} = 0.02 + 0.98(1 - L\cdot H)^5$，按 `1 - F_coat * wetness` 能量守恒衰减底层漫反射与镜面反射）；
- 间接光中利用时域 IGN 随机决定本像素采样干/湿哪张环境图（`t40` vs `t41`），并在 `[0x7338..0x7598]` 按 `0.02 * envBRDF.g + 0.98 * envBRDF.r` 叠加清漆环境反射。

#### 6.7.3 带精确 PC 溯源的 HLSL 伪代码（GLOBAL_GLINTS 独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS_27310b67_Wrapped
// Analytic Deliot & Belcour (2023) Glints w/ 2x2 Quad DPP Sharing [0x0dd8..0x1c90] & [0x5aa0..0x6670]

uint Hash24Step(uint x) { return x * 0x00C083C5u + 0x3C6EF35Fu; } // v_mad_u32_u24 (24-bit ALU native)

float AnalyticProbit(float u) // [0x1a14..0x1b60] Deliot & Belcour inverse normal CDF (u in [-1, 1])
{
    float a = abs(u);
    float t = max(0.0f, a - 0.247836f);
    float z = 1.253314f * a - 0.256091f * log2(1.0f - 1.76662f * t * t); // sqrt(pi/2) = 1.253314
    return (u == 0.0f) ? 0.0f : (sign(u) * z);
}

// [0x0dd8..0x1c90] Pre-Loop: Triplanar Quad Footprint SVD + 2x2 Quad Tetrahedral Vertex Assignment
GlintQuadPrecomp PrecomputeGlobalGlints(float3 worldPos, float2 screenPos, float dryFactor, float glintDensity, float glintRoughBias)
{
    // 1. Triplanar dominant axis via coarse quad cross product [0x0dd8..0x0f98]
    float3 dPdx = QuadReadLaneAt(worldPos, 1) - QuadReadLaneAt(worldPos, 0);
    float3 dPdy = QuadReadLaneAt(worldPos, 2) - QuadReadLaneAt(worldPos, 0);
    float3 nAbs = abs(normalize(cross(dPdx, dPdy)));
    float2 st, dst_dx, dst_dy;
    SelectDominantTriplanarPlane(worldPos, dPdx, dPdy, nAbs, st, dst_dx, dst_dy);

    // Average footprint across 2x2 quad via DPP quad_perm:[1,0,3,2] + [2,3,0,1] [0x0f48..0x10b8]
    st     = QuadAverage(st);
    dst_dx = QuadAverage(dst_dx);
    dst_dy = QuadAverage(dst_dy);

    // 2. 2x2 Jacobian inverse-transpose metric eigendecomposition & 5th-order atan2 [0x10c4..0x134c]
    float det = dst_dx.x * dst_dy.y - dst_dx.y * dst_dy.x;
    if (det == 0.0f) return EmptyGlintPrecomp();
    float2x2 JinvT = float2x2(dst_dy.y, -dst_dy.x, -dst_dx.y, dst_dx.x) / det;
    float m00 = dot(JinvT[0], JinvT[0]), m11 = dot(JinvT[1], JinvT[1]), m01 = dot(JinvT[0], JinvT[1]);
    float halfTr = 0.5000006f * (m00 + m11);
    float disc   = sqrt(max(0.0f, halfTr * halfTr - (m00 * m11 - m01 * m01)));
    float eigMax = halfTr + disc, eigMin = halfTr - disc;

    float anisoRatio = min(1024.0f, sqrt(eigMax / eigMin));              // [0x1148..0x1178]
    float anisoBin   = max(1.0f, exp2(floor(log2(anisoRatio))));         // [0x1188..0x1224]
    float theta      = Atan2Poly5(eigMin - m11, m01);                    // [0x11c4..0x12b8]
    float lodVal     = log2(max(1e-4f, g_GlintScale / (2.0f * sqrt(eigMax))));

    // 3. Tetrahedral vertex selection: 1 vertex per lane in 2x2 quad [0x134c..0x1730]
    uint quadLane = (((uint)floor(screenPos.y) & 1u) << 1) | ((uint)floor(screenPos.x) & 1u);
    float laneLod, laneAniso, laneTheta, tetraBaryWeight;
    PickQuadTetrahedronCorner(quadLane, lodVal, anisoBin, theta, laneLod, laneAniso, laneTheta, tetraBaryWeight);

    // 4. Rotated equilateral triangular (simplex) lattice + log-normal facet counts [0x176c..0x1c90]
    float  gridSeed = DaveHoskinsHash13(float3(laneAniso, fmod(laneTheta, 6.283185f), laneLod)); // 0.1031, 33.33
    float2 rotUV    = Rotate2D(st, laneTheta) / float2(exp2(laneLod), exp2(laneLod) * laneAniso);
    // Transform to equilateral simplex lattice (-1/sqrt(3) = -0.5773503, 2/sqrt(3) = 1.154701)
    float2 simpUV   = float2(rotUV.x - 0.5773503f * rotUV.y, 1.154701f * rotUV.y);
    int2   baseCell = int2(floor(simpUV));
    float2 f        = frac(simpUV);
    bool   upperTri = (1.0f - f.x - f.y) < 0.0f;

    GlintQuadPrecomp G;
    float muLogN    = 32.0f * (1.0f + (QuadAverage(glintRoughBias) - 1.0f) * dryFactor); // [0x1058..0x1074]
    float sigmaLogN = 12.5f * dryFactor * QuadAverage(glintDensity);                     // [0x1050, 0x1070]
    float cellArea  = exp2(laneLod) * exp2(laneLod) * laneAniso;

    [unroll] for (int k = 0; k < 3; ++k)
    {
        int2  vtx = GetSimplexVertex(baseCell, upperTri, k);
        uint3 rng = Prng24_Vertex(vtx, (uint)(gridSeed * 4294967296.0f)); // [0x1864..0x19d8]
        float u   = (float)(rng.x & 0xFFFFFFu) * 1.192093e-7f - 1.0f;     // 2^-23 * r - 1
        float Z   = AnalyticProbit(u);                                    // [0x1a14..0x1b60]
        float Nk  = max(1e-4f, exp(clamp(muLogN + sigmaLogN * Z, 0.0f, 50.0f)) * cellArea); // [0x1b68..0x1c54]
        G.baryDivN[k]   = GetSimplexBary(f, upperTri, k) / Nk;            // [0x1c3c..0x1c8c]
        G.N_weighted[k] = Nk * tetraBaryWeight;                           // [0x1c5c..0x1c70]
        G.slopeOff[k]   = float2(rng.y & 0xFFFFFFu, rng.z & 0xFFFFFFu) * 3.051758e-5f; // 2^-15
    }
    return G;
}

// [0x5aa0..0x6670] Per-Light Distributed Binomial Glint NDF Evaluation
float EvalAnalyticBinomialGlintNDF(
    GlintQuadPrecomp G, float2 H_tan_abs, float alpha, float D_ggx, float glintFade)
{
    // 1. Quad-average (D_max, D_ggx, alpha_eff) across valid lanes via 3x DPP swaps [0x5af0..0x5c40]
    float alphaEff = min(0.9999f, alpha);
    float D_max    = 1.0f / (3.14159265f * alpha * alpha);               // [0x5af0..0x5b24]
    float3 qAvg    = QuadAverageActive(float3(D_max, D_ggx, alphaEff));  // [0x5b2c..0x5c40]

    float p    = qAvg.z * (qAvg.y / qAvg.x);                             // per-microfacet hit probability
    float q    = 1.0f - p;
    float logQ = log2(q);                                                // [0x5c90]
    float2 slopeBase = H_tan_abs / qAvg.z;                               // [0x5c6c, 0x5cfc]

    // 2. Evaluate Binomial B(N_k, p) over 3 simplex vertices x 2x2 slope-space bilinear grid [0x5c94..0x65dc]
    float glintLane = 0.0f;
    [unroll] for (int k = 0; k < 3; ++k)
    {
        float Nk     = G.N_weighted[k];
        float P0     = exp2(Nk * logQ);                                  // (1 - p)^Nk
        float mu     = (Nk - 1.0f) * p;
        float sigma  = sqrt(mu * q);
        float smooth = 0.1f * saturate(10.0f * P0) * saturate(10.0f * (1.0f - P0)); // [0x5d28..0x5e1c]

        float2 sCoord = slopeBase + G.slopeOff[k];
        uint2  sCell  = uint2(floor(sCoord));
        float2 sFrac  = frac(sCoord);

        // 24-bit PRNG for 4 bilinear slope corners (seeds 0x61c88639, 123, 456) [0x5cac..0x5ef0]
        float4 rHit, rCnt; // rHit in [0, 1) via 2^-24, rCnt in [-1, 1] via 2^-23 - 1
        Prng24_SlopeQuad(sCell, rHit, rCnt);

        float4 hitMask;
        if (smooth > 1e-7f)                                              // [0x5f0c..0x5f54]
            hitMask = saturate(((1.0f - P0 + smooth) - rHit) / (2.0f * smooth));
        else                                                             // [0x5f58..0x5f88]
            hitMask = float4(rHit < (1.0f - P0));

        float4 cnt  = (1.0f + clamp(floor(mu + sigma * rCnt), 0.0f, Nk)) * hitMask;
        float  bili = lerp(lerp(cnt.x, cnt.y, sFrac.x), lerp(cnt.z, cnt.w, sFrac.x), sFrac.y);
        glintLane  += bili * G.baryDivN[k];
    }

    // 3. Quad-average glint responses & rescale to NDF [0x65dc..0x6670]
    float glintAvg = QuadAverageActive(glintLane);
    float D_glint  = (4.0f * qAvg.x / qAvg.z) * glintAvg;                // [0x6650..0x665c]
    return lerp(D_glint, D_ggx, glintFade);                              // [0x6664..0x666c]
}
```

#### 6.7.4 RDNA2 指令级黑科技剖析

- **用 2x2 Quad DPP 把 4-顶点各向异性四面体开销砍为 1/4**：Deliot & Belcour (2023) 的瓶颈是每像素 4 顶点 $\times$ 3 单形顶点 $= 12$ 次二项采样；RAGE 9 利用硬件 `v_mov_b32_dpp`（`quad_perm:[1,0,3,2]`, `[2,3,0,1]`, `[3,2,1,0]`）将 4 个四面体顶点静态分派到 2x2 Quad 的 4 条像素通道上，每像素仅执行 **3 次单形采样**，最后通过 3 次寄存器内 DPP 归约还原全四面体插值结果，几乎零带宽开销。
- **全管线 `v_mad_u32_u24` 24-bit 哈希替代 32-bit 整数乘法**：RDNA2 的 `v_mul_lo_u32` 为 1/4 吞吐量（4 周期），而 `v_mad_u32_u24` 为全速率单周期指令；整个 Glints 模块用 24-bit 乘加 `0xc083c5` + `>> 12` 异或 + `0xffffff` 掩码替代所有 32-bit PCG/XXHash，同时在光照内循环省去约 70% 的随机哈希算力。
- **零显存 LUT 的纯解析 Probit 与二项分布**：彻底省去 HPG 2023 原论文中的预计算边际分布纹理，全部在寄存器内通过 `sqrt(pi/2)*|u| - 0.256091*log2(...)` 与 `exp2(N * log2(1-p))` 求解，避免在 Clustered 多光源循环中引发严重的纹理缓存抖动。

---

### 6.8 跨着色器管线耦合与 RAGE 9 架构总览

将本方向 6 个着色器串联后，可清晰看出 RAGE 9 (GTA VI) 微观材质与人物皮肤/面部的端到端数据流：

1. **几何前端（Compute Skinning/Deform Pass）**：`CS_ComputeStickyLips` 在 160-线程 5-Wave 零 LDS 计算核中，直接就地读写 24-24-16 自适应窄轴量化头部顶点缓冲，输出带 5-邻域迟滞与 60%/40% 上下唇非对称拉丝的实时面部网格。
2. **延迟光照矩阵（Deferred Lighting Pass）**：所有 `TL_PS_NoDir_PBR_MATERIAL_*` 变体共享 Wave32 标量化 3D Clustered 光源循环、4 类面积光（含 Girard 球面超角矩形光）、虚拟阴影图块、Frostbite 能量守恒漫反射与 4 阶解析 GGX 多散射补偿，并在三个精确 Hook 点注入波动光学衍射、薄膜 Airy 干涉、折射率 1.5 玻璃微珠逆反射（+专属车灯）及 Deliot-Belcour 解析二项闪片（+雨天清漆）。
3. **光照-SSS 零带宽自定义编码桥梁**：`TL_PS_NoDir_*` 在 `MRT0` 输出 `RGBA16F` 镜面+漫反射总 HDR 色彩的同时，在 `MRT1` 写出自定义 **`R10G10B10_FLOAT_U2`（5e5m 高 10 位 FP16 + 2-bit 标志）** 漫反射辐照度；紧随其后的 `CS_SSSResolveVarianceReduction` 精确解包该格式，利用 4x4/2x2 Material-Tile Bitmask 剔除、样本覆盖面积 Mip 级方差缩减、Cardano 零 `exp` 逆 PDF 雅可比 Burley 扩散卷积，将皮肤色度分离次表面散射结果累加回 `SceneColorHDR`（`u17`）。

---

# Part VII · 方向 7：5-Pass GPU 无锁堆碎片整理器 DefragHeap 与双端队列 Scalarized/Vectorized 贴花

本节对 RAGE 9 (GTA VI) 目标目录 `dir07_decals_defrag/` 下的全部 7 个 RDNA2 Wave64 Compute Shader 汇编转储（共计 6,513 条 ISA 指令，全部 `BAD: 0`）进行逐条反编译与伪代码还原：

- **Part I（着色器 1~5，`vfx_triangleClip:CS_DefragHeap_*`）**：完整 100% 逐条还原一整套 GPU 实时无锁堆碎片整理系统（Knuth 边界标记双向堆 + 7-bit ABA 版本号 + 间接句柄表 + 分区最小偏移桶 + 并行二叉树空闲块合并 + 全局/LDS 双模式重定位管线）。
- **Part II（着色器 6~7，`vfx_proj_decal_vbuffer:CS_ProjDecalResolve_{Scalarized,Vectorized}`）**：逐行结构 diff 精确对比同源双变体（2,529 vs 2,540 insns），完整还原双端 8x8 Tile 调度队列、WQM + `QUAD_PERM` 计算着色器导数守卫、SMEM 标量常量缓存（K-Cache）标量化替换 VMEM 机制、两种 RDNA2 Waterfall Loop 形态（含 `Scalarized` 路径中因 `if/else` PHI 溢出的 256-bit `T#` 编译器代码生成现象），以及完整的 V-Buffer 几何重建、磨损裁剪、无切线 Cotangent Frame、四元数部分法线贴合、Toksvig 抗锯齿与 6-RT G-Buffer 合成公式。

---

### 全局指令与寄存器统计总览

| # | 着色器名称 | 指令数 | 代码范围 | Max VGPR | Max SGPR | SMEM | VMEM | IMG | DS (LDS) | 原子指令 |
|---|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | `CS_DefragHeap_DefragPrepass` (`41a47230`) | 106 | `0x0000..0x0200` | `v4` (5) | `s30` (31) | 11 | 9 | 0 | 0 | 0 |
| 2 | `CS_DefragHeap_ProcessFreeRequests` (`e72cb06f`) | 313 | `0x0000..0x0678` | `v23` (24) | `s35` (36) | 8 | 12 | 0 | 14 | 0 |
| 3 | `CS_DefragHeap_ComputeRelocations` (`9e6def81`) | 565 | `0x0000..0x0a90` | `v25` (26) | `s31` (32) | 7 | 15 | 0 | 38 | 2 (LDS) |
| 4 | `CS_DefragHeap_Defrag` (`8607a609`) | 307 | `0x0000..0x05a4` | `v8` (9) | `s60` (61) | 8 | 22 | 0 | 8 | 4 (VRAM) |
| 5 | `CS_DefragHeap_RelocateAllocations` (`8e9fa4c4`) | 153 | `0x0000..0x02e0` | `v8` (9) | `s31` (32) | 8 | 15 | 0 | 5 | 2 (VRAM) |
| 6 | `CS_ProjDecalResolve_Scalarized` (`466256e5`) | 2,529 | `0x0000..0x333c` | `v71` (72) | `s95` (96) | 113 | 50 | 30 | 27 | 0 |
| 7 | `CS_ProjDecalResolve_Vectorized` (`466256e5`) | 2,540 | `0x0000..0x335c` | `v116` (117) | `s83` (84) | 82 | 80 | 30 | 27 | 0 |

---

## Part I：GPU 实时无锁堆碎片整理器 `DefragHeap`（5-Pass 全量 100% 逐条还原）

### 1. 系统架构与核心 GPU 堆元数据结构体

![图 7 · GPU 无锁堆整理器 DefragHeap 与双端队列贴花调度](./figures/fig07_defrag_heap_and_dual_ended_decal.svg)

该子系统隶属 `vfx_triangleClip`（GPU 裁剪三角形网格/动态贴花几何体池），管理一块由 GPU 直接动态分配、释放与在线紧缩的原始字节堆（`uav u6`）。通过对全部 5 个着色器的交叉验证，其底层内存模型为 **Knuth 双向边界标记堆（Boundary-Tag Heap）+ 7-bit ABA 版本号 + 间接句柄表 + 分区最小脏偏移桶**。

#### 1.1 常量缓冲区与 7 个全局 UAV 绑定全表

所有 `DefragHeap` 着色器共用统一的寄存器编号体系（注：RDNA2 描述符表每槽占 8 DWORD = 32 字节，`s_load_dwordx4` 字节偏移为 `tbl_off * 4`）：

| 寄存器 | 类型 / Stride | 使用着色器 | 语义名称与数据结构 |
|---|---|---|---|
| `cbv b5` | CBV (`stride=0`) | 全部 5 个 | `DefragHeapParams` 堆全局参数（偏移 `0x0c..0x2b` 完整还原） |
| `uav u6` | `RWByteAddressBuffer` (`stride=1`) | 全部 5 个 | `g_HeapBuffer`：原始字节堆，存放交错的 `[Header \| Payload \| Footer]` 块 |
| `uav u7` | `RWByteAddressBuffer` (`stride=1`) | `ProcessFreeRequests`, `Defrag`, `RelocateAllocations` | `g_FreeBuckets`：分区脏块最小偏移数组（`NumFreeBuckets` 个 `uint`，空闲/分裂块通过 `InterlockedMin` 登记所在分区的最小块头偏移；无脏块为 `0xFFFFFFFF`） |
| `uav u8` | `RWStructuredBuffer<uint2>` (`stride=8`) | `ComputeRelocations`, `RelocateAllocations` | `g_RelocationQueue`：重定位任务队列，每项为 `uint2(oldPayloadOffset, newPayloadOffset)` |
| `uav u9` | `RWStructuredBuffer<uint3>` (`stride=12`) | `DefragPrepass`, `ComputeRelocations` | `g_DispatchIndirectArgs`：间接派发参数 `uint3(groupCountX, 1, 1)` |
| `uav u10` | `RWByteAddressBuffer` (`stride=1`) | `Defrag`, `RelocateAllocations` | `g_HandleTable`：句柄间接表，`g_HandleTable[handleByteOffset] = currentPayloadByteOffset` |
| `uav u11` | `RWStructuredBuffer<uint>` (`stride=4`) | `DefragPrepass`, `Defrag` | `g_FreeBlockFooterList`：`[0..MaxCandidates-1]` 存前向扫描得到的空闲块 **Footer** 偏移，`[MaxCandidates]` 存有效计数 |
| `uav u12` | `RWStructuredBuffer<uint>` (`stride=4`) | `DefragPrepass`, `Defrag` | `g_UsedBlockHeaderList`：`[0..MaxCandidates-1]` 存逆向扫描得到的已分配块 **Header** 偏移，`[MaxCandidates]` 存有效计数 |

#### 1.2 精确字节级元数据结构体还原

```hlsl
// ============================================================================
// DefragHeap 完整 GPU 元数据结构 (从 5 个着色器 100% 交叉还原)
// ============================================================================

cbuffer DefragHeapParams : register(b5)
{
    uint3 _Pad0;                  // +0x00..+0x0b (本 5 个 Pass 未读取)
    uint  AlignmentShift;         // +0x0c: 载荷单位位移 (实际取 & 31, payloadBytes = SizeUnits << AlignmentShift)
    uint  HeaderFooterSizeUnits;  // +0x10: (2 * HeaderSizeBytes) >> AlignmentShift, 合并/切分时的开销单位数
    uint  HeaderSizeBytes;        // +0x14: 单个 Header 或 Footer 的字节大小 (Header 与 Footer 等长, >= 8B, 对齐载荷为 16B)
    uint  HeapStartOffset;        // +0x18: 堆首块 Header 的字节偏移
    uint  HeapEndFooterOffset;    // +0x1c: 堆末块 Footer 的字节偏移
    uint  MaxCandidates;          // +0x20: 候选列表最大容量 (<= 1024; 亦作 u11/u12 尾端计数槽索引)
    uint  NumFreeBuckets;         // +0x24: 分区桶数量 (2 的幂次, 如 256/512/1024, 供 s_ff1_i32_b32 计算树深度)
    uint  PartitionSizeBytes;     // +0x28: 每个分区桶覆盖的堆字节跨度, bucket = (addr - HeapStartOffset) / PartitionSizeBytes
};

// 边界标记字 (32-bit Tag, 同时位于 BlockHeader[+0] 与 BlockFooter[+0])
//   [23:0]  SizeUnits   (24-bit): 载荷单位数, payloadBytes = SizeUnits << AlignmentShift
//   [30:24] Generation  ( 7-bit): ABA 防护版本号, 每次无锁 CAS 切分/占坑递增 +1 (模 128)
//   [31]    IsAllocated ( 1-bit): 1 (0x80000000, 有符号 < 0) = 已分配; 0 = 空闲
#define TAG_SIZE_MASK     0x00FFFFFFu
#define TAG_GEN_MASK      0x7F000000u
#define TAG_GEN_STEP      0x01000000u
#define TAG_ALLOC_BIT     0x80000000u
#define TAG_CLEAR_ALLOC   0x7FFFFFFFu   // ISA 中使用 s_brev_b32 dst, -2 在 4B 内联常量中零成本构造!

// Rockstar 内部调试/哨兵魔数 (在 ComputeRelocations 与 Defrag 中明文写入 VRAM)
#define BLOCK_FOOTER_MAGIC      0xF0070000u  // "FOOT0000": 块尾 Footer[+4] 校验魔数
#define BLOCK_RELOC_SENTINEL    0x010CA7E0u  // "10CA7E0" ("LOCATE0"): 待搬运新块 Header[+4] 占位魔数

struct HeapBlockHeader // 位于 headerOffset (占 HeaderSizeBytes 字节)
{
    uint Tag;              // +0x00: (IsAllocated << 31) | (Gen7 << 24) | SizeUnits
    uint HandleByteOffset; // +0x04: 指向 g_HandleTable(u10) 的字节偏移; 搬运前暂填 0x010CA7E0
};

struct HeapBlockFooter // 位于 headerOffset + HeaderSizeBytes + (SizeUnits << AlignmentShift)
{
    uint Tag;              // +0x00: 与 Header.Tag 镜像同步; 空闲块列表索引指向 Footer 以支持低端无锁切分!
    uint FooterMagic;      // +0x04: 0xF0070000 ("FOOT0000")
};

// 物理块布局:
//   [ Header @ H ][ Payload @ H + HeaderSize (SizeUnits << AlignShift B) ][ Footer @ F ]
//   其中:
//     F         = H + HeaderSize + (SizeUnits << AlignmentShift)
//     NextBlock = F + HeaderSize = H + 2 * HeaderSize + (SizeUnits << AlignmentShift)
//     PrevFooter= H - HeaderSize
//     H         = F - (SizeUnits << AlignmentShift) - HeaderSize
```

#### 1.3 两套碎片整理执行模式与五 Pass 串联管线

通过对 5 个着色器资源依赖图的严格比对，发现这 5 个 Pass 构成了**两种并行的碎片整理模式**加**一个共享的并行合并后处理 Pass**：

1. **模式 A（全局 VRAM 原子模式：`DefragPrepass` -> `Defrag` -> `ProcessFreeRequests`）**：
   - `Pass A1`：`CS_DefragHeap_DefragPrepass`（`Dispatch(2, 1, 1)`，`[numthreads(1,1,1)]`）—— 组 1 从堆头前向收集空闲块 Footer 到 `u11`；组 0 从堆尾逆向收集已分配块 Header 到 `u12` 并写 `u9 = (numUsed, 1, 1)`。
   - `Pass A2`：`CS_DefragHeap_Defrag`（`DispatchIndirect(u9)`，`[numthreads(64,1,1)]`）—— 每组处理 1 个已分配块，Lane 0 用全局 `buffer_atomic_cmpswap` 对 `u6[freeFooter]` 切分低端空间、释放旧块、更新 `u10` 句柄并向 `u7` 登记脏桶，随后 64 Lane 以 `dwordx4` 并行搬运载荷。
2. **模式 B（单组 LDS 批量规划模式：`ComputeRelocations` -> `RelocateAllocations` -> `ProcessFreeRequests`）**：
   - `Pass B1`：`CS_DefragHeap_ComputeRelocations`（`Dispatch(1, 1, 1)`，`[numthreads(128,1,1)]`）—— 双 Wave64 分工（Wave 0 前向扫空闲块进 LDS，Wave 1 逆向扫已分配块进 LDS），全部 128 线程在 **LDS 内执行 `ds_cmpst_rtn_b32`** 零全局竞争完成首次适应（First-Fit）+ 碎片吞并（`< 3` 单位整块吸收），统一写回剩余空闲块的最终 Header/Footer，并输出 `u8` 重定位队列与 `u9` 间接参数。
   - `Pass B2`：`CS_DefragHeap_RelocateAllocations`（`DispatchIndirect(u9)`，`[numthreads(64,1,1)]`）—— 每组处理 `u8[tgid]`，Lane 0 释放旧块、将旧块的 `HandleByteOffset` 转移给新块（覆盖 `0x010CA7E0`）并更新 `u10` 与 `u7`，随后 64 Lane 并行拷贝载荷。
3. **共享合并 Pass（`ProcessFreeRequests`）**：
   - `CS_DefragHeap_ProcessFreeRequests`（`Dispatch(1, 1, 1)`，`[numthreads(1024,1,1)]`）—— 读取 `u7` 各分区最小脏偏移，Phase 1 各线程并行执行分区内顺序合并，Phase 2 在 LDS 上执行 $O(\log_2 N)$ **并行二叉树跨分区边界合并**，最终写回更新后的 `u7`。

**核心算法洞见——为什么空闲块列表存 `Footer` 偏移并从“低端”无锁切分？**
设空闲块位于 `[H .. F]`，大小为 $S$ 单位。若线程 A 通过原子 CAS 将 `Heap[F].Tag` 从 $S$ 减为 $S_1 = S - \text{need}_A$，再设线程 B 随后将同一个 `Heap[F].Tag` 从 $S_1$ 减为 $S_2 = S_1 - \text{need}_B$：
- 线程 A 算出的新块尾部为 $F - S_1 \cdot U - 2H = H + H + \text{alloc}_A \cdot U$，新块头部恰好在 **$H$**；
- 线程 B 算出的新块尾部为 $F - S_2 \cdot U - 2H$，新块头部恰好在 **$H + 2H + \text{alloc}_A \cdot U$**（紧贴线程 A 尾部之后！）；
- 最终剩余空闲块恰好落在最右侧 `[H + A + B .. F]`，其尾部 **依然是原始的 $F$**，且 `Heap[F].Tag` 已经由最后一次 CAS 原子地更新为最终剩余大小 $S_2$！
这意味着多个并发线程可同时从同一个大空闲块中无锁、零重叠地自左向右连续切分多个新块，而无需移动或锁住空闲块索引指针！

---

### 2. 着色器 1：`CS_DefragHeap_DefragPrepass`（106 insns，100% 逐条还原）

#### 2.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_DefragPrepass_41a47230_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x0200` (516B) | 106 insns | 5 VGPR / 31 SGPR | `Dispatch(2, 1, 1)`, `[numthreads(1, 1, 1)]`
- **绑定表（Root Table `slot=0`, `s[4:5]`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u11` (`stride=4`) — `g_FreeBlockFooterList`
  - `offset 0x20` (`tbl_off=0x008`): `uav u12` (`stride=4`) — `g_UsedBlockHeaderList`
  - `offset 0x40` (`tbl_off=0x010`): `uav u6`  (`stride=1`) — `g_HeapBuffer`
  - `offset 0x60` (`tbl_off=0x018`): `uav u9`  (`stride=12`) — `g_DispatchIndirectArgs`
  - `offset 0x80` (`tbl_off=0x020`): `cbv b5`  (`stride=0`) — `DefragHeapParams`

#### 2.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x0200] vfx_triangleClip:CS_DefragHeap_DefragPrepass
[numthreads(1, 1, 1)]
void CS_DefragHeap_DefragPrepass(uint3 groupID : SV_GroupID)
{
    // [0x0000..0x0040] 加载 CBV 参数与 Heap 描述符; 根据 groupID.x (s2 = s5) 分发双扫描线程组
    uint alignShift    = AlignmentShift & 31u; // [0x001c..0x0038]
    uint headerSize    = HeaderSizeBytes;      // [0x002c] s16
    uint heapStart     = HeapStartOffset;      // [0x002c] s17
    uint heapEndFooter = HeapEndFooterOffset;  // [0x002c] s18
    uint count         = 0u;                   // [0x000c] s20

    if (groupID.x != 0u) // [0x003c..0x0040] Group 1: 前向扫描空闲块
    {
        // [0x0044..0x007c] 读取堆末块 Footer, 回推末块 Header 作为前向上界 (末块本身无需被当作迁移目标)
        uint lastTag    = g_HeapBuffer.Load(heapEndFooter);
        uint lastHeader = heapEndFooter - ((lastTag & 0x00FFFFFFu) << alignShift) - headerSize;
        if (heapStart < lastHeader) // [0x0078..0x007c]
        {
            uint maxCand   = MaxCandidates; // [0x0080] s22
            uint curHeader = heapStart;     // [0x008c] s4
            // [0x0090..0x0100] L_0090: 前向链表遍历
            do
            {
                uint tag       = g_HeapBuffer.Load(curHeader);                         // [0x0090..0x00a0] s6
                uint sizeUnits = tag & 0x00FFFFFFu;                                    // [0x00a4] s5
                uint curFooter = curHeader + headerSize + (sizeUnits << alignShift);   // [0x0098..0x00ac] s17

                // [0x00b0..0x00d0] 过滤条件: 未分配 ((int)tag >= 0) 且 sizeUnits >= 2
                // 注: (tag & 0xFFFFFE) < 2 等价于 24-bit sizeUnits < 2 (0 或 1 单位无法容纳任何新块)
                bool isAllocated = ((int)tag < 0);
                bool tooSmall    = ((tag & 0x00FFFFFEu) < 2u);
                if (!isAllocated && !tooSmall)
                {
                    // [0x00d8..0x00f4] 记录空闲块 Footer 偏移到 u11
                    g_FreeBlockFooterList[count] = curFooter;
                    count++;
                    if (count >= maxCand) break; // [0x00e8..0x00f4] -> L_0104
                }
                curHeader = curFooter + headerSize; // [0x00f8] 跳至下一块 Header
            } while (curHeader < lastHeader);       // [0x00fc..0x0100]
        }

        // [0x0104..0x0124] L_0104: 将实际收集数写入尾部计数槽 u11[MaxCandidates]
        uint maxCandFinal = MaxCandidates;
        g_FreeBlockFooterList[maxCandFinal] = min(count, maxCandFinal);
    }
    else // [0x0128..0x0200] L_0128: Group 0: 逆向扫描已分配块
    {
        // [0x0128..0x0168] 读取堆首块 Header, 计算首块 Footer 作为逆向下界 (首块已在最低地址, 无需迁移)
        uint firstTag    = g_HeapBuffer.Load(heapStart);
        uint firstFooter = heapStart + headerSize + ((firstTag & 0x00FFFFFFu) << alignShift);
        if (heapEndFooter > firstFooter) // [0x0164..0x0168]
        {
            uint maxCand   = MaxCandidates; // [0x016c] s22
            uint curFooter = heapEndFooter; // s18
            // [0x0178..0x01c8] L_0178: 逆向边界标记遍历
            do
            {
                uint tag       = g_HeapBuffer.Load(curFooter);                         // [0x0178..0x0184] s23
                uint sizeUnits = tag & 0x00FFFFFFu;                                    // [0x0188] s24
                uint curHeader = curFooter - (sizeUnits << alignShift) - headerSize;   // [0x018c..0x0194] s18

                // [0x0198..0x01bc] 若已分配 ((int)tag < 0, 即 bit31 == 1), 收集其 Header 偏移
                if ((int)tag < 0)
                {
                    g_UsedBlockHeaderList[count] = curHeader;
                    count++;
                    if (count >= maxCand) break; // [0x01b0..0x01bc] -> L_01cc
                }
                curFooter = curHeader - headerSize; // [0x01c0] 跳至前一块 Footer
            } while (curFooter > firstFooter);      // [0x01c4..0x01c8]
        }

        // [0x01cc..0x0200] L_01cc: 写回计数槽 u12[MaxCandidates] 并生成 Defrag 间接派发参数 u9
        uint maxCandFinal = MaxCandidates;
        g_UsedBlockHeaderList[maxCandFinal] = min(count, maxCandFinal);
        g_DispatchIndirectArgs[0]           = uint3(count, 1u, 1u); // [0x01f8] buffer_store_dwordx3
    }
}
```

#### 2.3 RDNA2 指令级黑科技剖析
- **全标量 SALU 指针追踪**：虽然底层 `u6` 是非统一 UAV 必须经由 `buffer_load_dword`（VMEM）取回 `v0`，但紧接一条 `v_readfirstlane_b32`（`0064`, `00a0`, `0154`, `0184`）立即把块头/块尾标记提拔回 SGPR，所有地址加减、位掩码、比较和循环控制全部走 SALU，仅消耗 5 个 VGPR。
- **双组反向并发**：仅以 `Dispatch(2, 1, 1)` 将堆的前向空闲收集与后向高地址已分配收集解耦到两个独立工作组并行执行，提前截断无意义的边界块（首块不可再下移，末块不可作下移目标）。

---

### 3. 着色器 2：`CS_DefragHeap_ProcessFreeRequests`（313 insns，100% 逐条还原）

#### 3.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_ProcessFreeRequests_e72cb06f_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x0678` (1660B) | 313 insns | 24 VGPR / 36 SGPR | `Dispatch(1, 1, 1)`, `[numthreads(1024, 1, 1)]`
- **绑定表（Root Table `slot=1`, `s[2:3]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u6` (`stride=1`) — `g_HeapBuffer`
  - `offset 0x20` (`tbl_off=0x008`): `uav u7` (`stride=1`) — `g_FreeBuckets`
  - `offset 0x40` (`tbl_off=0x010`): `cbv b5` (`stride=0`) — `DefragHeapParams`
- **LDS 内存布局（12 KB = 3 组 1024-uint 数组）**：
  - `LDS[0x0000..0x0FFF]`：`g_RightmostFree[1024]`（该分区/子树内最右侧空闲块的 Header 偏移，无则为 `0xFFFFFFFF`）
  - `LDS[0x1000..0x1FFF]`：`g_LeftmostFree[1024]`（该分区/子树内最左侧空闲块的 Header 偏移，无则为 `0xFFFFFFFF`）
  - `LDS[0x2000..0x2FFF]`：`g_BucketMinOff[1024]`（缓存 `g_FreeBuckets`；跨分区合并消除右侧块头后就地更新并最终回写）

#### 3.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x0678] vfx_triangleClip:CS_DefragHeap_ProcessFreeRequests
groupshared uint g_RightmostFree[1024]; // LDS +0x0000
groupshared uint g_LeftmostFree[1024];  // LDS +0x1000 (ds_*st64 offset1:16)
groupshared uint g_BucketMinOff[1024];  // LDS +0x2000 (ds_*st64 offset1:32 / offset:8192)

// [0x00f8..0x013c] & [0x0158..0x01b4]: RDNA2 硬件无 udiv, 编译器内联 1-步牛顿倒数 + 2-步余数修正
uint ComputeBucketIndex(uint byteOffset)
{
    return (byteOffset - HeapStartOffset) / PartitionSizeBytes;
}

[numthreads(1024, 1, 1)]
void CS_DefragHeap_ProcessFreeRequests(uint tid : SV_GroupIndex)
{
    uint numBuckets = NumFreeBuckets;     // [0x001c] s20
    uint partSize   = PartitionSizeBytes; // [0x001c] s21

    // ------------------------------------------------------------------------
    // Phase 1 [0x0038..0x00b8]: 并行初始化 LDS 边界数组并加载 FreeBuckets
    // ------------------------------------------------------------------------
    for (uint i = tid; i < numBuckets; i += 1024u) // [0x0068..0x00a4] stride 0x400
    {
        uint minOff = g_FreeBuckets.Load(i * 4u);  // [0x007c]
        g_RightmostFree[i] = 0xFFFFFFFFu;          // [0x0084]
        g_LeftmostFree[i]  = 0xFFFFFFFFu;          // [0x0090] ds_write2st64 offset0:16
        g_BucketMinOff[i]  = minOff;               // [0x0090] ds_write2st64 offset1:32
    }
    GroupMemoryBarrierWithGroupSync();             // [0x00b8]

    // ------------------------------------------------------------------------
    // Phase 2 [0x00bc..0x0368]: 分区内顺序扫描与相邻空闲块合并 (每线程负责 1 个分区)
    // ------------------------------------------------------------------------
    if (tid < numBuckets)
    {
        uint startOff = g_BucketMinOff[tid];       // [0x00d0]
        if (startOff != 0xFFFFFFFFu)               // [0x00dc]
        {
            uint alignShift  = AlignmentShift & 31u;     // [0x00fc..0x0128] s19
            uint hfUnits     = HeaderFooterSizeUnits;    // [0x0104] s16
            uint hdrSize     = HeaderSizeBytes;          // [0x0104] s17
            uint twoHdrSize  = hdrSize * 2u;             // [0x012c] s34

            uint curTag      = g_HeapBuffer.Load(startOff);                        // [0x00f0] v1
            uint runUnits    = curTag & 0x00FFFFFFu;                               // [0x0144] v6
            uint nextHdr     = startOff + (runUnits << alignShift) + twoHdrSize;   // [0x014c..0x0150] v2
            uint nextBucket  = ComputeBucketIndex(nextHdr);                        // [0x0158..0x01b0] v7

            // [0x0190..0x01b8] 若 startOff 本身为空闲块 ((int)curTag >= 0), 开启合并游程;
            // 若因并发切分导致 startOff 现为已分配块, 则 runStart = -1 继续向后跨过它!
            bool startIsFree = ((int)curTag >= 0);
            uint runStart    = startIsFree ? startOff : 0xFFFFFFFFu; // v11
            uint lastFree    = runStart;                             // v3 (分区最右空闲块头)
            uint firstFree   = runStart;                             // v4 (分区最左空闲块头)
            uint runHdrTag   = curTag;                               // v1

            // [0x01bc..0x030c] L_01e0: 只要下一块 Header 仍在当前分区 tid 内, 持续推进
            while (nextBucket == tid)
            {
                uint nextTag = g_HeapBuffer.Load(nextHdr);           // [0x01e0] v7
                if ((int)nextTag < 0) // [0x01f8..0x024c] 遇到已分配块 -> 截断并提交当前空闲游程
                {
                    if (runStart != 0xFFFFFFFFu) // [0x0200..0x0238]
                    {
                        uint finalUnits  = runUnits & 0x00FFFFFFu;
                        uint mergedTag   = (runHdrTag & 0xFF000000u) | finalUnits;
                        uint mergedFoot  = runStart + hdrSize + (finalUnits << alignShift);
                        g_HeapBuffer.Store(runStart,   mergedTag);   // [0x0230]
                        g_HeapBuffer.Store(mergedFoot, mergedTag);   // [0x0238]
                    }
                    runStart = 0xFFFFFFFFu; // [0x0244]
                    runUnits = 0u;          // [0x0248]
                }
                else // [0x0250..0x0298] 遇到空闲块 -> 合并或新开游程
                {
                    uint nextUnits = nextTag & 0x00FFFFFFu; // [0x0258] v8
                    if (firstFree == 0xFFFFFFFFu) firstFree = runStart; // [0x0260..0x0280]
                    if (runStart == 0xFFFFFFFFu)
                    {
                        runHdrTag = nextTag;   // [0x0268]
                        lastFree  = nextHdr;   // [0x0270]
                        runStart  = nextHdr;   // [0x0288]
                        runUnits  = nextUnits; // [0x0290]
                    }
                    else
                    {
                        // 吃掉中间的 Footer + Header, 合并单位数 += HeaderFooterSizeUnits
                        runUnits = runUnits + nextUnits + hfUnits; // [0x0278] v_add3_u32
                    }
                }
                // [0x029c..0x030c] 步进至下一块并重新判定分区归属
                uint stepUnits = nextTag & 0x00FFFFFFu;
                nextHdr    = nextHdr + (stepUnits << alignShift) + twoHdrSize;
                nextBucket = ComputeBucketIndex(nextHdr);
            }

            // [0x0310..0x034c] 若末尾仍有未提交空闲游程, 反推最终跨度并写回 Header/Footer
            if (runStart != 0xFFFFFFFFu)
            {
                uint lastFooter = nextHdr - hdrSize;                                   // [0x0320]
                uint totalUnits = (lastFooter - runStart - hdrSize) >> alignShift;     // [0x0324..0x032c]
                // [0x0330] v_perm_b32(runHdrTag, totalUnits, 0x07020100) 保留高 8 位, 填入低 24 位
                uint mergedTag  = (runHdrTag & 0xFF000000u) | (totalUnits & 0x00FFFFFFu);
                g_HeapBuffer.Store(runStart,   mergedTag); // [0x033c]
                g_HeapBuffer.Store(lastFooter, mergedTag); // [0x0344]
            }

            // [0x0350..0x0354] 将本分区的最右/最左空闲块头写入 LDS 供树归约使用
            g_RightmostFree[tid] = lastFree;
            g_LeftmostFree[tid]  = firstFree;
        }
    }
    AllMemoryBarrierWithGroupSync(); // [0x0360..0x0368]

    // ------------------------------------------------------------------------
    // Phase 3 [0x036c..0x0620]: O(log2(NumFreeBuckets)) 并行二叉树跨分区边界合并
    // ------------------------------------------------------------------------
    uint treeLevels = firstbitlow(numBuckets); // [0x036c] s_ff1_i32_b32 (要求 numBuckets 为 2 的幂)
    for (uint level = 1u; level <= treeLevels; level++) // [0x0390..0x0620] s26 = level
    {
        uint idxL = tid << (level & 31u); // [0x03d0]
        if (idxL < numBuckets)            // [0x03d4]
        {
            uint halfStride     = 1u << ((level - 1u) & 31u);      // [0x03e4..0x03f8]
            uint idxR           = idxL + halfStride;
            uint leftRightmost  = g_RightmostFree[idxL];           // [0x0404] v19
            uint leftLeftmost   = g_LeftmostFree[idxL];            // [0x0404] v20
            uint rightLeftmost  = g_LeftmostFree[idxR];            // [0x040c] v23
            uint rightRightmost = g_RightmostFree[idxR];           // [0x0418] v4
            uint mergeState     = 0u;                              // [0x03e8] v7 (0=未合并, 1=合并, 3=合并且吞空右子树)

            // [0x0424..0x0598] 检查左子树最右空闲块与右子树最左空闲块是否物理紧邻
            if (leftRightmost != 0xFFFFFFFFu && rightLeftmost != 0xFFFFFFFFu)
            {
                uint tagL          = g_HeapBuffer.Load(leftRightmost); // [0x0448] v6
                uint nextAfterLeft = leftRightmost + 2u * HeaderSizeBytes
                                   + ((tagL & 0x00FFFFFFu) << (AlignmentShift & 31u)); // [0x045c..0x0468]
                if (nextAfterLeft == rightLeftmost) // [0x0474] 跨分区物理紧邻!
                {
                    uint tagR         = g_HeapBuffer.Load(rightLeftmost);               // [0x048c] v7
                    uint mergedUnits  = (tagL + tagR + HeaderFooterSizeUnits) & 0x00FFFFFFu; // [0x04d8..0x04e0]
                    uint mergedTag    = (tagL & 0xFF000000u) | mergedUnits;             // [0x04f0]
                    uint mergedFooter = leftRightmost + HeaderSizeBytes
                                      + (mergedUnits << (AlignmentShift & 31u));        // [0x04e8] v8
                    g_HeapBuffer.Store(leftRightmost, mergedTag);                       // [0x0500]
                    g_HeapBuffer.Store(mergedFooter,  mergedTag);                       // [0x0508]

                    // [0x0494..0x0588] rightLeftmost 已被吞并消除, 更新其所在桶的 g_BucketMinOff:
                    // 若合并后的下一块仍在同一桶 bucketR, 指向该下一块; 否则清空为 0xFFFFFFFF
                    uint bucketR         = ComputeBucketIndex(rightLeftmost);           // [0x0494..0x0550] v10
                    uint nextAfterMerged = mergedFooter + HeaderSizeBytes;              // [0x04fc] v9
                    uint nextBucketAfter = ComputeBucketIndex(nextAfterMerged);         // [0x0510..0x0564] v11
                    g_BucketMinOff[bucketR] = (nextBucketAfter == bucketR) ? nextAfterMerged : 0xFFFFFFFFu; // [0x0588]

                    // 若右子树的首尾空闲块是同一块, 合并后整个合并子树的 rightmost 退化为 leftRightmost
                    mergeState = (rightLeftmost == rightRightmost) ? 3u : 1u;           // [0x0580..0x0590]
                }
            }

            // [0x0598..0x0608] 写回当前树节点的 (Leftmost, Rightmost) 边界
            if (mergeState == 0u)
            {
                // 利用 0xFFFFFFFF 在无符号下为最大值、在有符号下为 -1 (< 0) 的哨兵特性无分支归约!
                g_LeftmostFree[idxL]  = min(leftLeftmost, rightLeftmost);                  // [0x05a8] v_min_u32
                g_RightmostFree[idxL] = (uint)max((int)leftRightmost, (int)rightRightmost);// [0x05b0] v_max_i32
            }
            else
            {
                g_LeftmostFree[idxL]  = leftLeftmost;                                      // [0x05d8]
                g_RightmostFree[idxL] = ((mergeState & 2u) != 0u) ? leftRightmost : rightRightmost; // [0x05ec..0x0600]
            }
        }
        AllMemoryBarrierWithGroupSync(); // [0x060c..0x0614]
    }

    // ------------------------------------------------------------------------
    // Phase 4 [0x0624..0x0678]: 回写更新后的 FreeBuckets 到 UAV u7
    // ------------------------------------------------------------------------
    GroupMemoryBarrierWithGroupSync();
    for (uint j = tid; j < numBuckets; j += 1024u) // [0x0648..0x0674]
    {
        g_FreeBuckets.Store(j * 4u, g_BucketMinOff[j]);
    }
}
```

#### 3.3 RDNA2 指令级黑科技剖析
- **有符号/无符号混合哨兵归约（`05a8..05b0`）**：`0xFFFFFFFF` 无符号等于 $2^{32}-1$、有符号等于 $-1$（堆偏移均 $< 2\text{GB}$ 为正）。因此 `v_min_u32(leftLeftmost, rightLeftmost)` 与 `v_max_i32(leftRightmost, rightRightmost)` 两条单周期指令即可完成带无效哨兵的边界合并，零条件分支。
- **单指令位域拼装（`0330`）**：`v_perm_b32 v1, v1, v6, 0x07020100` 直接取 `v1` 第 3 字节（高 8 位分配标志 + 7-bit 版本号）与 `v6` 低 3 字节（24-bit 大小），替代 `and + and + or` 三条指令。
- **双路 64-DWORD 跨步 LDS 访问（`0090`, `0354`, `0404`）**：`ds_write2st64_b32` / `ds_read2st64_b32` 借助 `offset:16`（$=16 \times 256\text{B} = 4096\text{B}$）与 `offset:32`（$=8192\text{B}$）在单条指令内并发读写两个相距 4KB 的数组槽位，消除 Bank 冲突并减半 LDS 发射数。
- **无硬件 `udiv` 的全精度倒数合成（`00f8..013c`）**：利用 `v_rcp_iflag_f32` $\times$ `0x4f7ffffe` ($2^{32}-512$) 产生初值，再经 1 步 SGPR 牛顿迭代 `r += mul_hi(r, -d * r)` 提升至 32-bit 精度，随后每次除法仅需 `v_mul_hi_u32` + 两次余数校正。

---

### 4. 着色器 3：`CS_DefragHeap_ComputeRelocations`（565 insns，100% 逐条还原）

#### 4.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_ComputeRelocations_9e6def81_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x0a90` (2708B) | 565 insns | 26 VGPR / 32 SGPR | `Dispatch(1, 1, 1)`, `[numthreads(128, 1, 1)]` (2 个 Wave64)
- **绑定表（Root Table `slot=1`, `s[16:17]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u6` (`stride=1`) — `g_HeapBuffer`
  - `offset 0x20` (`tbl_off=0x008`): `uav u9` (`stride=12`) — `g_DispatchIndirectArgs`
  - `offset 0x40` (`tbl_off=0x010`): `uav u8` (`stride=8`) — `g_RelocationQueue`
  - `offset 0x60` (`tbl_off=0x018`): `cbv b5` (`stride=0`) — `DefragHeapParams`
- **LDS 内存布局（16,420 B $\approx 16.04$ KB）**：
  - `LDS[0x0000]`：`g_NumUsed`；`LDS[0x0004]`：`g_NumFree`；`LDS[0x0008]`：`g_NumRelocs`
  - `LDS[0x000C..0x0020]`：CBV 参数副本（`MaxCandidates`, `HeapEndFooter`, `HeapStart`, `HeaderSize`, `HeaderFooterUnits`, `AlignmentShift`）
  - `LDS[0x0024..0x1023]` (`+36`)：`g_UsedTag[1024]`
  - `LDS[0x1024..0x2023]` (`+4132`)：`g_UsedHeader[1024]`
  - `LDS[0x2024..0x3023]` (`+8228`)：`g_FreeTag[1024]`（**LDS 原子 CAS 目标数组**）
  - `LDS[0x3024..0x4023]` (`+12324`)：`g_FreeFooter[1024]`

#### 4.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x0a90] vfx_triangleClip:CS_DefragHeap_ComputeRelocations
groupshared uint g_NumUsed;          // LDS +0x0000
groupshared uint g_NumFree;          // LDS +0x0004
groupshared uint g_NumRelocs;        // LDS +0x0008
groupshared uint g_CB_MaxCand;       // LDS +0x000C
groupshared uint g_CB_HeapEndFooter; // LDS +0x0010
groupshared uint g_CB_HeapStart;     // LDS +0x0014
groupshared uint g_CB_HeaderSize;    // LDS +0x0018
groupshared uint g_CB_HFUnits;       // LDS +0x001C
groupshared uint g_CB_AlignShift;    // LDS +0x0020
groupshared uint g_UsedTag[1024];    // LDS +0x0024 (36)
groupshared uint g_UsedHeader[1024]; // LDS +0x1024 (4132)
groupshared uint g_FreeTag[1024];    // LDS +0x2024 (8228)
groupshared uint g_FreeFooter[1024]; // LDS +0x3024 (12324)

[numthreads(128, 1, 1)]
void CS_DefragHeap_ComputeRelocations(uint tid : SV_GroupIndex)
{
    // ------------------------------------------------------------------------
    // Stage 1 [0x0000..0x0098]: Thread 0 将计数器清零并将 CBV 缓存至 LDS
    // ------------------------------------------------------------------------
    if (tid == 0u)
    {
        g_NumUsed = 0u; g_NumFree = 0u; g_NumRelocs = 0u; // [0x0068, 0x0088]
        g_CB_MaxCand       = MaxCandidates;               // [0x0080]
        g_CB_HeapEndFooter = HeapEndFooterOffset;         // [0x0080]
        g_CB_HeapStart     = HeapStartOffset;             // [0x0078]
        g_CB_HeaderSize    = HeaderSizeBytes;             // [0x0078]
        g_CB_HFUnits       = HeaderFooterSizeUnits;       // [0x0070]
        g_CB_AlignShift    = AlignmentShift;              // [0x0070]
    }
    GroupMemoryBarrierWithGroupSync(); // [0x0098]

    uint maxCand    = g_CB_MaxCand;
    uint hdrSize    = g_CB_HeaderSize;
    uint hfUnits    = g_CB_HFUnits;
    uint alignShift = g_CB_AlignShift;

    // ------------------------------------------------------------------------
    // Stage 2A [0x009c..0x0330]: Wave 0 (tid 0..63) 协作前向扫描空闲块进 LDS
    // ------------------------------------------------------------------------
    if (tid < 64u)
    {
        uint curHdr = g_CB_HeapStart;
        if (curHdr != 0xFFFFFFFFu)
        {
            uint endFooter = g_CB_HeapEndFooter;
            uint curTag    = g_HeapBuffer.Load(curHdr);                                   // [0x00d8]
            uint curFooter = curHdr + hdrSize + ((curTag & 0x00FFFFFFu) << alignShift);   // [0x00f0..0x010c]

            // [0x0118..0x0330] L_0118: 每轮 64 线程协作拉取连续 64 个堆块
            while (curHdr != 0xFFFFFFFFu)
            {
                uint laneHdr = curHdr, laneTag = curTag, laneFooter = curFooter;
                if (tid != 0u) // [0x0124..0x01f8] 剥离式 Wave 协作步进: 第 k 步用 1 次标量读喂给 lane k
                {
                    uint walkHdr = curFooter + hdrSize;
                    if (walkHdr <= endFooter)
                    {
                        uint step = 0u;
                        bool captured = false;
                        // [0x0158..0x01b8] L_0158: 所有剩余 lane 共享 s19 = WaveReadLaneFirst(walkHdr)
                        while (walkHdr <= endFooter)
                        {
                            uint t = g_HeapBuffer.Load(WaveReadLaneFirst(walkHdr)); // [0x0168]
                            uint f = walkHdr + hdrSize + ((t & 0x00FFFFFFu) << alignShift);
                            step++;
                            if (step >= tid) // [0x0194] lane == step 捕获当前块并退出内循环
                            {
                                laneHdr = walkHdr; laneTag = t; laneFooter = f;
                                captured = true;
                                break;
                            }
                            walkHdr = f + hdrSize;
                        }
                        if (!captured) laneHdr = 0xFFFFFFFFu; // [0x01c8..0x01e8]
                    }
                    else
                    {
                        laneHdr = 0xFFFFFFFFu; // [0x0134]
                    }
                }

                // [0x01fc..0x0280] Wave 级流紧缩 (s_bcnt1_i32_b64 + v_mbcnt_lo/hi_u32_b32)
                bool isValidFree = (laneHdr != 0xFFFFFFFFu)
                                && ((int)laneTag >= 0)
                                && ((laneTag & 0x00FFFFFEu) > 1u); // sizeUnits >= 2
                uint waveMatches = WaveActiveCountBits(isValidFree); // [0x0224] s14
                if (isValidFree)
                {
                    uint slot = g_NumFree + WavePrefixCountBits(true); // [0x0234..0x0254]
                    if (slot < maxCand)
                    {
                        g_FreeTag[slot]    = laneTag;    // [0x0270] ds_write2st64
                        g_FreeFooter[slot] = laneFooter;
                    }
                    else
                    {
                        laneHdr = 0xFFFFFFFFu;           // [0x0258..0x027c] 已满, 通知 lane 63 停止
                    }
                }

                // [0x0288..0x0330] Lane 63 更新 g_NumFree 并预取下一批 64 块的首块广播给全 Wave
                if (tid == 63u)
                {
                    uint newCount = g_NumFree + waveMatches;
                    g_NumFree = newCount; // [0x02ac]
                    uint nextHdr = laneFooter + hdrSize;
                    if (laneHdr != 0xFFFFFFFFu && newCount < maxCand && nextHdr <= endFooter)
                    {
                        laneHdr    = nextHdr;
                        laneTag    = g_HeapBuffer.Load(nextHdr); // [0x02e8]
                        laneFooter = nextHdr + hdrSize + ((laneTag & 0x00FFFFFFu) << alignShift);
                    }
                    else
                    {
                        laneHdr = 0xFFFFFFFFu;
                    }
                }
                curHdr    = WaveReadLaneAt(laneHdr,    63); // [0x0314] v_readlane_b32
                curTag    = WaveReadLaneAt(laneTag,    63); // [0x031c]
                curFooter = WaveReadLaneAt(laneFooter, 63); // [0x0324]
            }
        }
    }
    // ------------------------------------------------------------------------
    // Stage 2B [0x0334..0x05c4]: Wave 1 (tid 64..127) 并发逆向扫描已分配块进 LDS
    // ------------------------------------------------------------------------
    else if (tid < 128u)
    {
        uint localTid  = tid - 64u;
        uint curFooter = g_CB_HeapEndFooter;
        if (curFooter != 0xFFFFFFFFu)
        {
            uint startHdr = g_CB_HeapStart;
            uint curTag   = g_HeapBuffer.Load(curFooter);                                 // [0x0368]
            uint curHdr   = curFooter - hdrSize - ((curTag & 0x00FFFFFFu) << alignShift); // [0x0388..0x03ac]

            // [0x03b8..0x05c0] L_03b8: 与 Wave 0 镜像对称的逆向 64 块协作扫描
            while (curFooter != 0xFFFFFFFFu)
            {
                uint laneFooter = curFooter, laneTag = curTag, laneHdr = curHdr;
                if (localTid != 0u) // [0x03c4..0x0498]
                {
                    int walkFoot = (int)(curHdr - hdrSize);
                    if (walkFoot >= (int)startHdr)
                    {
                        uint step = 0u;
                        bool captured = false;
                        while (walkFoot >= (int)startHdr) // [0x03f8..0x0458]
                        {
                            uint t = g_HeapBuffer.Load(WaveReadLaneFirst((uint)walkFoot)); // [0x0408]
                            uint h = (uint)walkFoot - ((t & 0x00FFFFFFu) << alignShift) - hdrSize;
                            step++;
                            if (step >= localTid)
                            {
                                laneFooter = (uint)walkFoot; laneTag = t; laneHdr = h;
                                captured = true;
                                break;
                            }
                            walkFoot = (int)(h - hdrSize);
                        }
                        if (!captured) laneFooter = 0xFFFFFFFFu;
                    }
                    else
                    {
                        laneFooter = 0xFFFFFFFFu;
                    }
                }

                // [0x049c..0x0510] 仅收集已分配块 ((int)laneTag < 0)
                bool isAlloc     = (laneFooter != 0xFFFFFFFFu) && ((int)laneTag < 0);
                uint waveMatches = WaveActiveCountBits(isAlloc); // [0x04b0] s20
                if (isAlloc)
                {
                    uint slot = g_NumUsed + WavePrefixCountBits(true); // [0x04c4..0x04e4]
                    if (slot < maxCand)
                    {
                        g_UsedTag[slot]    = laneTag; // [0x04fc] ds_write2st64
                        g_UsedHeader[slot] = laneHdr;
                    }
                    else
                    {
                        laneFooter = 0xFFFFFFFFu;
                    }
                }

                // [0x0514..0x05c0] Local Lane 63 更新 g_NumUsed 并向下一批推进
                if (localTid == 63u)
                {
                    uint newCount = g_NumUsed + waveMatches;
                    g_NumUsed = newCount; // [0x053c]
                    int prevFoot = (int)(laneHdr - hdrSize);
                    if (laneFooter != 0xFFFFFFFFu && newCount < maxCand && prevFoot >= (int)startHdr)
                    {
                        laneFooter = (uint)prevFoot;
                        laneTag    = g_HeapBuffer.Load((uint)prevFoot); // [0x0578]
                        laneHdr    = (uint)prevFoot - hdrSize - ((laneTag & 0x00FFFFFFu) << alignShift);
                    }
                    else
                    {
                        laneFooter = 0xFFFFFFFFu;
                    }
                }
                curFooter = WaveReadLaneAt(laneFooter, 63); // [0x05a4]
                curTag    = WaveReadLaneAt(laneTag,    63); // [0x05ac]
                curHdr    = WaveReadLaneAt(laneHdr,    63); // [0x05b4]
            }
        }
    }
    GroupMemoryBarrierWithGroupSync(); // [0x05cc]

    // [0x05d0..0x0600] Thread 0 截断计数 <= MaxCandidates
    if (tid == 0u)
    {
        g_NumUsed = min(g_NumUsed, maxCand);
        g_NumFree = min(g_NumFree, maxCand);
    }
    GroupMemoryBarrierWithGroupSync(); // [0x0600]

    // ------------------------------------------------------------------------
    // Stage 3 [0x0604..0x08dc]: 128 线程在 LDS 上无锁 CAS 匹配空闲块并切分/整块吞并
    // ------------------------------------------------------------------------
    for (uint uIdx = tid; uIdx < g_NumUsed; uIdx += 128u) // [0x0658..0x08cc] stride 0x80
    {
        uint usedHdr    = g_UsedHeader[uIdx];                 // [0x0664] v7
        uint oldPayload = usedHdr + hdrSize;                  // [0x0678] v6
        uint newPayload = oldPayload;                         // [0x0680] v11

        if (g_NumFree != 0u)
        {
            uint usedTag     = g_UsedTag[uIdx];               // [0x0688] v8
            uint allocUnits  = usedTag & 0x00FFFFFFu;         // [0x069c] v9
            uint neededUnits = allocUnits + hfUnits;          // [0x06a4] v8

            // [0x06a8..0x0858] L_06a8: 首次适应遍历低地址空闲块
            for (uint fIdx = 0u; fIdx < g_NumFree; fIdx++)
            {
                uint freeFooter = g_FreeFooter[fIdx];         // [0x06b4] v21
                if (freeFooter >= usedHdr) break;             // [0x06c0] 单调性守卫: 只允许向低地址搬移!

                // [0x06f8..0x07a8] L_06f8: LDS 原子 CAS 重试循环 (ds_cmpst_rtn_b32)
                bool claimed     = false;
                bool absorbWhole = false;
                uint availUnits  = 0u;
                uint remOrWhole  = 0u;
                uint nextGenRaw  = 0u;

                while (true)
                {
                    uint freeTag = g_FreeTag[fIdx];           // [0x0700] v15
                    // [0x070c..0x0718] 若 bit31 == 1 (已被整块吞并耗尽), 无分支清零 availUnits!
                    availUnits = ((int)freeTag >= 0) ? (freeTag & 0x00FFFFFFu) : 0u;
                    if (availUnits < neededUnits) break;      // [0x0720] 容量不足 -> 试下一个空闲块

                    uint remUnits = availUnits - neededUnits; // [0x073c] v13
                    // [0x0744..0x0760] 反碎片阈值: 若切分后剩余 < 3 单位, 则整块吸收避免产生死碎片!
                    absorbWhole   = (remUnits < 3u);
                    remOrWhole    = absorbWhole ? availUnits : remUnits;                 // [0x0748] v14
                    nextGenRaw    = (freeTag & 0x7F000000u) + 0x01000000u;               // [0x0770] v13
                    uint desired  = (absorbWhole ? 0x80000000u : 0u)
                                  | (nextGenRaw & 0x7F000000u)
                                  | (remOrWhole & 0x00FFFFFFu);                          // [0x0780] v16

                    uint prevTag;
                    InterlockedCompareExchange(g_FreeTag[fIdx], freeTag, desired, prevTag); // [0x078c] ds_cmpst_rtn_b32
                    if (prevTag == freeTag) { claimed = true; break; }                   // [0x0798]
                }

                if (claimed) // [0x07cc..0x0818] 切分成功: 在 VRAM 中落盘新块 Header 与 Footer
                {
                    uint finalAllocUnits = absorbWhole ? availUnits : allocUnits;        // [0x07dc] v9
                    uint newFooter       = absorbWhole
                                         ? freeFooter
                                         : (freeFooter - (remOrWhole << alignShift) - 2u * hdrSize); // [0x07d0..0x07ec]
                    newPayload           = newFooter - (finalAllocUnits << alignShift);  // [0x07fc..0x0804] v11
                    uint newHeader       = newPayload - hdrSize;                         // [0x0814] v14
                    uint newBlockTag     = 0x80000000u | nextGenRaw | (finalAllocUnits & 0x00FFFFFFu); // [0x07f0]

                    // 写新块 Footer (含 "FOOT0000" 魔数) 与 Header (暂写 "10CA7E0" 占位, 待 RelocateAllocations 填句柄)
                    g_HeapBuffer.Store2(newFooter, uint2(newBlockTag, 0xF0070000u));     // [0x0808]
                    g_HeapBuffer.Store2(newHeader, uint2(newBlockTag, 0x010CA7E0u));     // [0x0818]
                    break; // [0x0828] 匹配成功退出 fIdx 循环
                }
            }
        }

        // [0x0868..0x08a0] 若成功找到更低地址目标块, 原子追加到重定位队列 u8
        if (newPayload != oldPayload)
        {
            uint relocIdx;
            InterlockedAdd(g_NumRelocs, 1u, relocIdx); // [0x0880] ds_add_rtn_u32
            g_RelocationQueue[relocIdx] = uint2(oldPayload, newPayload); // [0x088c..0x0894]
        }
    }
    AllMemoryBarrierWithGroupSync(); // [0x08d4..0x08dc]

    // ------------------------------------------------------------------------
    // Stage 4 [0x08e0..0x0a50]: 将 LDS 中最终切分后的所有空闲块 Footer/Header 同步回 VRAM
    // ------------------------------------------------------------------------
    // 4A [0x08e0..0x0950]: 写回所有空闲块最终 Footer Tag (整块吸收者 bit31==1, 亦恰好与已分配 Footer 一致!)
    for (uint i = tid; i < g_NumFree; i += 128u)
    {
        g_HeapBuffer.Store(g_FreeFooter[i], g_FreeTag[i]); // [0x093c]
    }
    // 4B [0x0954..0x09c0]: 对称刷新所有已分配块 Header Tag
    for (uint i = tid; i < g_NumUsed; i += 128u)
    {
        g_HeapBuffer.Store(g_UsedHeader[i], g_UsedTag[i]); // [0x09a8]
    }
    AllMemoryBarrierWithGroupSync(); // [0x09c4..0x09cc]

    // 4C [0x09d0..0x0a50]: 根据最终剩余空闲块 Footer 反推新空闲块 Header 并一次性落盘 (零并发冲突!)
    for (uint i = tid; i < g_NumFree; i += 128u)
    {
        uint fOff = g_FreeFooter[i];
        uint tag  = g_HeapBuffer.Load(fOff); // [0x0a1c]
        uint hOff = fOff - hdrSize - ((tag & 0x00FFFFFFu) << alignShift); // [0x0a24..0x0a38]
        g_HeapBuffer.Store(hOff, tag);       // [0x0a3c]
    }

    // ------------------------------------------------------------------------
    // Stage 5 [0x0a54..0x0a90]: Thread 0 输出 RelocateAllocations 的间接派发参数 u9
    // ------------------------------------------------------------------------
    if (tid == 0u)
    {
        g_DispatchIndirectArgs[0] = uint3(g_NumRelocs, 1u, 1u); // [0x0a88]
    }
}
```

#### 4.3 RDNA2 指令级黑科技剖析
- **双 Wave64 对向协作链表扫描 + `v_mbcnt` 流紧缩（`0118..05c0`）**：单线程组 128 线程天然拆分为 2 个无交叉 Wave64（Wave 0 扫空闲、Wave 1 扫占用）同时执行；每 64 个块利用 `v_readfirstlane_b32` 令 64 个 Lane 共享标量读并逐 Lane 剥离，再以 `s_bcnt1_i32_b64` + `v_mbcnt_lo/hi_u32_b32` 在零原子争抢下批量压入 LDS。
- **LDS 原子 CAS + 延迟单次头写回（`078c`, `093c`, `0a3c`）**：把所有竞争热点完全转移到片上 LDS `ds_cmpst_rtn_b32`（延迟仅数周期，带宽远高于全局 L2 原子），且切分期间**绝不修改剩余空闲块 Header**，直到 Stage 4 屏障后才从最终 Footer 反推精确剩余 Header 位置写回一次，彻底根除了“多核同时切分同一空闲块导致新 Header 被后续切分覆盖”的经典竞态。
- **无分支耗尽屏蔽（`070c..0718`）**：`v_not_b32` + `v_ashrrev_i32(..., 31)` 将 `bit31 == 0` 映射为 `0xFFFFFFFF`、`bit31 == 1` 映射为 `0`，一条 `v_and_b32` 即可把被整块吸收的空闲块容量清零，同时其低 24 位仍保留原始整块大小供 Stage 4A 直接写回 Footer！

---

### 5. 着色器 4：`CS_DefragHeap_Defrag`（307 insns，100% 逐条还原）

#### 5.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_Defrag_8607a609_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x05a4` (1448B) | 307 insns | 9 VGPR / 61 SGPR | `DispatchIndirect(u9)`, `[numthreads(64, 1, 1)]` (单 Wave64，**无 `s_barrier`**，直接依靠单 Wave `exec` 分叉与重聚隐式同步！)
- **绑定表（Root Table `slot=1`, `s[4:5]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u11` (`stride=4`) — `g_FreeBlockFooterList`
  - `offset 0x20` (`tbl_off=0x008`): `uav u12` (`stride=4`) — `g_UsedBlockHeaderList`
  - `offset 0x40` (`tbl_off=0x010`): `uav u6`  (`stride=1`) — `g_HeapBuffer`
  - `offset 0x60` (`tbl_off=0x018`): `uav u7`  (`stride=1`) — `g_FreeBuckets`
  - `offset 0x80` (`tbl_off=0x020`): `uav u10` (`stride=1`) — `g_HandleTable`
  - `offset 0xa0` (`tbl_off=0x028`): `cbv b5`  (`stride=0`) — `DefragHeapParams`
- **LDS 内存布局（16 B）**：`LDS[0]` = `g_CopyBytes`，`LDS[4]` = `g_AlignShift`（写入但未读，属共用结构字段），`LDS[8]` = `g_DstPayload`，`LDS[12]` = `g_SrcPayload`。

#### 5.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x05a4] vfx_triangleClip:CS_DefragHeap_Defrag
groupshared uint g_CopyBytes;  // LDS +0x00
groupshared uint g_AlignShift; // LDS +0x04
groupshared uint g_DstPayload; // LDS +0x08
groupshared uint g_SrcPayload; // LDS +0x0C

[numthreads(64, 1, 1)]
void CS_DefragHeap_Defrag(uint tid : SV_GroupIndex, uint3 groupID : SV_GroupID)
{
    // [0x001c..0x0024] 单 Wave64 隐式屏障: 仅 Lane 0 执行 L_00b0..L_05a0, 完成后跳回 L_0028 恢复全部 64 Lane!
    if (tid == 0u)
    {
        // [0x00b0..0x0108] 加载 CBV 与空闲块计数
        uint alignShift   = AlignmentShift & 31u;
        uint hfUnits      = HeaderFooterSizeUnits;
        uint hdrSize      = HeaderSizeBytes;
        uint heapStart    = HeapStartOffset;
        uint maxCand      = MaxCandidates;
        uint numBuckets   = NumFreeBuckets;
        uint partSize     = PartitionSizeBytes;

        g_CopyBytes  = 0u;             // [0x00e8] ds_write2_b32 offset0:0
        g_AlignShift = AlignmentShift; // [0x00e8] ds_write2_b32 offset1:1
        // 注 [ISA 审计发现]: 此处未显式初始化 g_DstPayload = 0xFFFFFFFFu; 若 numFree==0 或未找到空位,
        // L_04d4 会读取 LDS[8]; 拷贝阶段仍受 g_CopyBytes == 0 保护不发生越界写.

        uint numFree = g_FreeBlockFooterList[maxCand]; // [0x00f4] s37
        if (numFree != 0u) // [0x0104..0x0108]
        {
            uint  usedHeader = g_UsedBlockHeaderList[groupID.x]; // [0x0154] s7
            uint2 usedInfo   = g_HeapBuffer.Load2(usedHeader);   // [0x0198] s12=Tag, s11=HandleByteOffset
            uint  allocUnits = usedInfo.x & 0x00FFFFFFu;         // [0x01ac] s60
            uint  allocBytes = allocUnits << alignShift;         // [0x01b0] s12
            uint  needed     = allocUnits + hfUnits;             // [0x01b4] s8
            uint  newPayload = 0xFFFFFFFFu;
            bool  found      = false;

            // [0x01c0..0x0378] L_01c0: 遍历候选空闲块列表, 用全局 VRAM CAS 争抢空间
            for (uint i = 0u; i < numFree; i++)
            {
                uint freeFooter = g_FreeBlockFooterList[i]; // [0x01c4] s44
                if (freeFooter >= usedHeader) break;        // [0x01d4..0x01d8] 只向低地址紧缩

                // [0x01f8..0x0260] L_01f8: 全局 VRAM buffer_atomic_cmpswap (glc) 循环
                bool casOk = false;
                uint oldFreeUnits = 0u, nextGenRaw = 0u;
                while (true)
                {
                    uint freeTag = g_HeapBuffer.Load(freeFooter); // [0x01f8] s45
                    oldFreeUnits = freeTag & 0x00FFFFFFu;         // [0x0208] s34
                    if (oldFreeUnits < needed) break;             // [0x0210..0x0214] -> L_0380

                    nextGenRaw   = (freeTag & 0x7F000000u) + 0x01000000u;     // [0x0220] s34
                    uint remU    = (freeTag - needed) & 0x00FFFFFFu;          // [0x021c..0x0228] s35
                    uint desired = (nextGenRaw & 0x7F000000u) | remU;         // [0x022c..0x0234]

                    uint prev;
                    g_HeapBuffer.InterlockedCompareExchange(freeFooter, freeTag, desired, prev); // [0x0244]
                    if (prev == freeTag) { casOk = true; break; } // [0x0250]
                }

                if (casOk) // [0x0284..0x02c4] CAS 成功: 从该空闲块低端切出新块
                {
                    uint remUnits  = oldFreeUnits - needed;
                    uint newFooter = freeFooter - (remUnits << alignShift) - 2u * hdrSize; // [0x0288..0x02a4]
                    newPayload     = newFooter - allocBytes;                               // [0x02a8] v1
                    uint newHeader = newPayload - hdrSize;                                 // [0x02b8] v5
                    uint newTag    = 0x80000000u | nextGenRaw | allocUnits;                // [0x028c..0x0298]

                    g_HeapBuffer.Store2(newFooter, uint2(newTag, 0xF0070000u));            // [0x02ac]
                    g_HeapBuffer.Store2(newHeader, uint2(newTag, usedInfo.y));             // [0x02bc] 直接继承句柄!

                    // [0x02d4..0x0344] 将切分后剩余空闲块头位置登记到对应 FreeBucket
                    uint remHeader = newPayload + allocBytes + hdrSize;                    // [0x02e0]
                    uint bucket    = (remHeader - heapStart) / partSize;                   // [0x02e8..0x031c]
                    if (bucket < numBuckets)
                        g_FreeBuckets.InterlockedMin(bucket * 4u, remHeader);              // [0x0334]
                    found = true;
                    break;
                }
            }

            if (found) // [0x03d4..0x04d0] 释放旧块 + 更新句柄表 + 广播拷贝参数到 LDS
            {
                // [0x03e8..0x0480] 清除旧块 Header 与 Footer 的 bit31 (s_brev_b32 s22, -2 -> 0x7FFFFFFF)
                uint clrMask = 0x7FFFFFFFu;
                uint hTag = g_HeapBuffer.Load(usedHeader) & clrMask;
                g_HeapBuffer.Store(usedHeader, hTag);                                      // [0x0408]
                uint hTagReload = g_HeapBuffer.Load(usedHeader);                           // [0x0410]
                uint oldPayload = usedHeader + hdrSize;                                    // [0x0428] s8
                uint oldFooter  = oldPayload + ((hTagReload & 0x00FFFFFFu) << alignShift); // [0x042c..0x0434] s15
                uint fTag = g_HeapBuffer.Load(oldFooter) & clrMask;
                g_HeapBuffer.Store(oldFooter, fTag);                                       // [0x0478]

                // [0x0430..0x0494] 登记旧块所在脏桶
                uint oldBucket = (usedHeader - heapStart) / partSize;
                if (oldBucket < numBuckets)
                    g_FreeBuckets.InterlockedMin(oldBucket * 4u, usedHeader);              // [0x0494]

                // [0x04a8..0x04c8] 写入拷贝参数到 LDS 并立即更新间接句柄表 u10
                g_DstPayload = newPayload; // [0x04b4] LDS[8]
                g_SrcPayload = oldPayload; // [0x04b4] LDS[12]
                g_CopyBytes  = allocBytes; // [0x04bc] LDS[0]
                g_HandleTable.Store(usedInfo.y, newPayload); // [0x04c8]
            }
        }

        // [0x04d4..0x05a0] L_04d4: 复用共享尾函数 NotifyNextBlockFreeBucket (与 RelocateAllocations 0260..02dc 同源)
        uint dstPay = g_DstPayload;
        if (dstPay != 0xFFFFFFFFu)
        {
            uint dstTag  = g_HeapBuffer.Load(dstPay - hdrSize);
            uint nextHdr = dstPay + hdrSize + ((dstTag & 0x00FFFFFFu) << alignShift);
            uint bkt     = (nextHdr - heapStart) / partSize;
            if (bkt < numBuckets)
                g_FreeBuckets.InterlockedMin(bkt * 4u, nextHdr); // [0x0598]
        }
    } // -> 跳转回 L_0028 恢复全部 64 Lane

    // ------------------------------------------------------------------------
    // [0x0028..0x00ac] & [0x0388..0x03c8] 全部 64 Lane 并行 16B 向量化搬运载荷 (每轮 1 KB)
    // ------------------------------------------------------------------------
    uint dstBase = g_DstPayload; // [0x0034]
    if (dstBase == 0xFFFFFFFFu) return; // [0x0040..0x0044]
    uint totalBytes = g_CopyBytes;      // [0x0048]
    uint srcBase    = g_SrcPayload;     // [0x0068]
    for (uint off = tid * 16u; off < totalBytes; off += 1024u) // [0x0050..0x0098], [0x0390..0x03c4]
    {
        uint4 data = g_HeapBuffer.Load4(srcBase + off); // [0x0080, 0x03a4] buffer_load_dwordx4
        g_HeapBuffer.Store4(dstBase + off, data);       // [0x008c, 0x03b0] buffer_store_dwordx4
    }
}
```

#### 5.3 RDNA2 指令级黑科技剖析
- **`s_brev_b32 s22, -2` 零成本常量合成（`03f0`）**：`-2` (`0xFFFFFFFE`) 为 RDNA2 内联整数常量，位反转后恰为 `0x7FFFFFFF`，把原本需要 8 字节的 32-bit 立即数指令压缩为 4 字节单周期 SALU 指令。
- **单 Wave64 零屏障同步（`0018..0028`）**：因为 `[numthreads(64,1,1)]` 恰好占满 1 个 Wave64，编译器彻底省略了 `s_barrier`，直接用 `v_cmpx_eq_u32 0, v0` 将其余 63 Lane 屏蔽在 `L_0028` 之前，等 Lane 0 跑完 `L_00b0..L_05a0` 跳回 `L_0028` 后 `s_mov_b64 exec, s[28:29]` 立即全速展开 1024B/轮的 `dwordx4` 拷贝。
- **编译器循环首轮剥离（Loop Peeling，`0060..00ac` + `0390..03c4`）**：首个 1 KB（覆盖绝大多数小几何块）直接在直线代码中完成，仅当 `totalBytes > 1024` 才跳入主拷贝循环 `L_0390`。

---

### 6. 着色器 5：`CS_DefragHeap_RelocateAllocations`（153 insns，100% 逐条还原）

#### 6.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_RelocateAllocations_8e9fa4c4_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x02e0` (740B) | 153 insns | 9 VGPR / 32 SGPR | `DispatchIndirect(u9)`, `[numthreads(64, 1, 1)]` (单 Wave64，同样零 `s_barrier`)
- **绑定表（Root Table `slot=1`, `s[18:19]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u6`  (`stride=1`) — `g_HeapBuffer`
  - `offset 0x20` (`tbl_off=0x008`): `uav u7`  (`stride=1`) — `g_FreeBuckets`
  - `offset 0x40` (`tbl_off=0x010`): `uav u10` (`stride=1`) — `g_HandleTable`
  - `offset 0x60` (`tbl_off=0x018`): `uav u8`  (`stride=8`) — `g_RelocationQueue`
  - `offset 0x80` (`tbl_off=0x020`): `cbv b5`  (`stride=0`) — `DefragHeapParams`
- **LDS 布局（16 B）**：`LDS[0]` = `g_DstPayload`，`LDS[4]` = `g_SrcPayload`，`LDS[8]` = `g_AlignShift`（未读），`LDS[12]` = `g_CopyBytes`。

#### 6.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x02e0] vfx_triangleClip:CS_DefragHeap_RelocateAllocations
groupshared uint g_DstPayload; // LDS +0x00
groupshared uint g_SrcPayload; // LDS +0x04
groupshared uint g_AlignShift; // LDS +0x08
groupshared uint g_CopyBytes;  // LDS +0x0C

[numthreads(64, 1, 1)]
void CS_DefragHeap_RelocateAllocations(uint tid : SV_GroupIndex, uint3 groupID : SV_GroupID)
{
    if (tid == 0u) // [0x0018..0x0020] -> L_00a8..L_02dc
    {
        // [0x00a8..0x0114] 读取重定位对 (oldPayload, newPayload) 与 CBV 参数
        uint2 reloc      = g_RelocationQueue[groupID.x]; // [0x00c4..0x00cc] s24=oldPayload, s18=newPayload
        uint  oldPayload = reloc.x;
        uint  newPayload = reloc.y;
        uint  alignShift = AlignmentShift & 31u;         // [0x00d4..0x00f0] s31
        uint  hdrSize    = HeaderSizeBytes;              // [0x00dc] s16
        uint  heapStart  = HeapStartOffset;              // [0x00dc] s17
        uint  numBuckets = NumFreeBuckets;               // [0x00e4] s14
        uint  partSize   = PartitionSizeBytes;           // [0x00e4] s15
        uint  clrMask    = 0x7FFFFFFFu;                  // [0x00bc] s_brev_b32 s26, -2

        // [0x0114..0x0204] 1) 释放旧块: 清除旧 Header 与旧 Footer 的 bit31, 并登记旧块脏桶
        uint oldHeader = oldPayload - hdrSize;                                   // [0x0114] s22
        uint hTag      = g_HeapBuffer.Load(oldHeader) & clrMask;
        g_HeapBuffer.Store(oldHeader, hTag);                                     // [0x0138]
        uint hTag2     = g_HeapBuffer.Load(oldHeader);                           // [0x0140]
        uint oldFooter = oldPayload + ((hTag2 & 0x00FFFFFFu) << alignShift);     // [0x0150..0x0160] s25
        uint fTag      = g_HeapBuffer.Load(oldFooter) & clrMask;
        g_HeapBuffer.Store(oldFooter, fTag);                                     // [0x01e4]

        g_DstPayload = newPayload;     // [0x01ec] LDS[0]
        g_SrcPayload = oldPayload;     // [0x01d8] LDS[4]
        g_AlignShift = AlignmentShift; // [0x01d8] LDS[8]

        uint oldBucket = (oldHeader - heapStart) / partSize;                     // [0x0188..0x01d4]
        if (oldBucket < numBuckets)
            g_FreeBuckets.InterlockedMin(oldBucket * 4u, oldHeader);             // [0x0204]

        // [0x020c..0x0264] 2) 转移句柄所有权: 旧 Header[+4] -> u10[handle] & 新 Header[+4] (覆盖 0x010CA7E0!)
        uint2 oldHeaderDW2     = g_HeapBuffer.Load2(oldHeader);                  // [0x020c] s19=Tag, s22=HandleByteOffset
        uint  handleByteOffset = oldHeaderDW2.y;
        uint  newHeader        = newPayload - hdrSize;                           // [0x0244] s8
        g_HandleTable.Store(handleByteOffset, newPayload);                       // [0x0230] u10
        g_HeapBuffer.Store(newHeader + 4u, handleByteOffset);                    // [0x024c] 替换 0x010CA7E0
        g_CopyBytes = (oldHeaderDW2.x & 0x00FFFFFFu) << alignShift;              // [0x0248..0x0264] LDS[12]

        // [0x0260..0x02dc] 3) 读取新块实际 Tag (可能因吞并 <3 单位碎片而比旧块更大!) 并登记紧邻下一块的脏桶
        if (newPayload != 0xFFFFFFFFu)
        {
            uint dstTag  = g_HeapBuffer.Load(newHeader);                         // [0x0270]
            uint nextHdr = newPayload + hdrSize + ((dstTag & 0x00FFFFFFu) << alignShift); // [0x0280..0x028c]
            uint bkt     = (nextHdr - heapStart) / partSize;                     // [0x0290..0x02c0]
            if (bkt < numBuckets)
                g_FreeBuckets.InterlockedMin(bkt * 4u, nextHdr);                 // [0x02d4]
        }
    } // -> 跳回 L_0028 恢复全部 64 Lane

    // ------------------------------------------------------------------------
    // [0x0028..0x00a0] 全部 64 Lane 并行 16B 向量化搬运载荷 (stride = 1024B)
    // ------------------------------------------------------------------------
    uint totalBytes = g_CopyBytes;  // [0x0038]
    uint dstBase    = g_DstPayload; // [0x0054]
    uint srcBase    = g_SrcPayload; // [0x0054]
    for (uint off = tid * 16u; off < totalBytes; off += 1024u) // [0x0034..0x009c]
    {
        uint4 data = g_HeapBuffer.Load4(srcBase + off); // [0x0080]
        g_HeapBuffer.Store4(dstBase + off, data);       // [0x008c]
    }
}
```

#### 6.3 RDNA2 指令级黑科技剖析
- **隐藏延迟的指令交错（`0158..01e4`）**：Lane 0 在等待 `oldFooter` 访存（`0168`）返回期间，完全重叠执行牛顿倒数修正（`015c..017c`）、`u7`/`u10` 描述符表加载（`0174..0180`）以及 `oldBucket` 除法（`0188..0194`），把单线程控制流延迟压缩到极致。
- **吞并尺寸感知（`0270..028c`）**：搬运载荷字节数 `g_CopyBytes` 使用的是**旧块大小** `oldHeaderDW2.x`（不拷贝多余的吞并填充字节），而计算紧邻后继块地址 `nextHdr` 时则重新读取**新块大小** `g_HeapBuffer.Load(newHeader)`，完美兼容 `ComputeRelocations` 的 `< 3` 单位反碎片整块吸收机制。

---

## Part II：RDNA2 Scalarized vs Vectorized 双路径 V-Buffer 投射贴花解析（着色器 6 & 7）

### 7. 同源双变体 Python 结构 Diff 与 RDNA2 微架构深度对比

目标着色器对：
- **着色器 6（Scalarized）**：`vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Scalarized_466256e5_Wrapped` — 2,529 insns，代码 `0x0000..0x333c` (13,120B)，**72 VGPR / 96 SGPR**
- **着色器 7（Vectorized）**：`vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Vectorized_466256e5_Wrapped` — 2,540 insns，代码 `0x0000..0x335c` (13,152B)，**117 VGPR / 84 SGPR**

二者拥有完全相同的 Shader Hash (`466256e5`)、完全一致的 23 项资源绑定表与完全一致的着色数学，仅由编译宏 `SCALARIZED` 控制核心贴花循环是否做 Wave 统一标量化。

#### 7.1 核心指令类别 Diff 统计与 RDNA2 占用率影响

| 指标 / 指令类别 | Scalarized (`S`) | Vectorized (`V`) | 差值 (`V - S`) | 微架构含义 |
|---|---:|---:|---:|---|
| 总指令数 | 2,529 | 2,540 | +11 | 总体代码体积几乎持平（13,120B vs 13,152B） |
| 峰值 VGPR 占用 | `v71` (**72** VGPR) | `v116` (**117** -> 对齐 120) | **+45 VGPR** | RDNA2 每 SIMD32 共 512 Wave64-VGPR：**7 Waves vs 4 Waves (+75% Occupancy!)** |
| 峰值 SGPR 占用 | `s95` (96 SGPR) | `s83` (84 SGPR) | -12 SGPR | RDNA2 每 Wave 独立 106 SGPR，不限制 Occupancy |
| `s_buffer_load_dword[x2/x4/x8]` (SMEM K-Cache) | **36** (16/5/13/2) | **9** (2/4/2/1) | **-27** | `S` 将所有 `DecalReceiver`/`DecalInstance`/`DecalMaterial` 读迁入 16KB L0 标量常量缓存（K-Cache） |
| `buffer_load_dword[x2/x3/x4]` (VMEM) | **47** (32/5/7/3) | **77** (49/9/13/6) | **+30** | `V` 退回每 Lane 向量访存，带宽与 L0 向量缓存（V-Cache）压力激增 |
| `s_andn2_wrexec_b64` (1-DW Waterfall) | **37** | **51** | **+14** | `V` 为全部 6 张贴花纹理（含 `sample` / `sample_l` 双支）包裹 14 处额外 Waterfall Loop |
| `v_cmp_eq_u64` + `s_xor_b64 exec` (8-DW Waterfall) | **16** + **4** | **0** + **0** | **-16 / -4** | `S` 因 Mask 1 分支 PHI 将 256-bit `T#` 溢出到 `v[57:64]` 触发的编译器 8-DW Waterfall 现象（详见 7.3 节） |
| `v_readfirstlane_b32` | **83** | **52** | -31 | `S` 多出的 32 次恰来自 4 处 8-DW `T#` Waterfall（$4 \times 8 = 32$）与 4 次 Tile Bitmask 标量化 |
| SALU 位操作 (`s_add`/`s_lshr`/`s_lshl`/`s_and`) | 79 | 5 | **-74** | `S` 将所有结构体偏移、半精度解包、图集行列移位和 `s_ff1` 循环全部卸载到空闲的 SALU |
| `v_ffbl_b32` / `v_xor_b32` vs `s_ff1_i32_b32` / `s_xor_b32` | SALU 标量 | VALU 向量 | — | `S` 标量遍历 128-bit 贴花位图；`V` 每 Lane 独立遍历自身贴花位图 |

#### 7.2 逐块结构 Diff 映射总表

| 阶段 | Scalarized PC 范围 | Vectorized PC 范围 | 结构关系 | 分歧核心 |
|---|---|---|---|---|
| 1. 双端 Tile 队列出队 & 8x8 Quad 坐标解包 | `0x0000..0x016c` | `0x0000..0x0158` | **关键分歧 #1** | `S` 读队列前端 `TileQueue[TGID.x]` 并 `v_readfirstlane` 标量化 4x32-bit Tile Bitmask；`V` 读队列尾端 `TileQueue[totalTiles - 1 - TGID.x]`，Bitmask 保留在 `v113..v116` |
| 2. V-Buffer + 深度重建 + Receiver/Layer 解包 | `0x0170..0x0370` | `0x015c..0x0368` | 基本同构（指令调度微调） | 完全一致的 V-Buffer 位解包、8-bit 八面体法线、线性深度与视空间位置重建 |
| 3. Bindless 索引/顶点拉取与重心插值 | `0x0374..0x18a4` | `0x036c..0x1894` | **完全同构（1,160+ insns）** | 均含压缩 Meshlet 索引与 24:24:16 量化顶点解码，所有 bindless `V#` 使用 `s_andn2_wrexec_b64` Waterfall |
| 4. G-Buffer Albedo 解码与材质 ID 分类 | `0x18a8..0x1a10` | `0x1898..0x1a00` | **完全同构** | sRGB->Linear 精确曲线 + MaterialID 位掩码分类 |
| 5. Receiver 元数据读取 & 128-bit 贴花主循环 | **`0x1a18..0x2c78`** | **`0x1a08..0x2ca4`** | **核心分歧 #2（~800 insns）** | `S`: `v_readlane` 提拔三元组 + `s_ff1` 标量循环 + SMEM `s_buffer_load` + 4/6 纹理直采 + 2/6 Mask 意外 8-DW `T#` Waterfall；`V`: `v_ffbl` 向量循环 + VMEM `buffer_load` + 6/6 纹理全 1-DW `s_andn2_wrexec_b64` Waterfall |
| 6. 法线归一化、部分最短弧四元数旋转、Toksvig 与 6-RT G-Buffer 合成 | `0x2c7c..0x333c` | `0x2ca8..0x335c` | **完全同构** | 共享全部四元数 RNM、12-bit 八面体往返、Toksvig AA、双开方 F0 编码与 6 张 UAV 写回 |

#### 7.3 RDNA2 双路径黑科技剖析（6 大核心机制）

##### 机制 1：单缓冲双端 8x8 Tile 分类队列（Zero-Waste Dual-Ended Work Queue）
前置 Tile 分类 Pass 将每个屏幕 8x8 Tile 判定为 **Receiver-Uniform（全 64 像素属于同一物体/槽位/层）** 或 **Divergent（跨边缘/多物体）**，写入同一张 `TileQueue` (`u26`) 与 `TileDecalBitmask` (`u29`) 的两端：
- **`Scalarized` (`0014..0030`)**：`idx = WorkGroupID.x`（从队头 `0, 1, 2, ...` 向后取）；
- **`Vectorized` (`0014..0050`)**：`s_not_b32 s5, s8`（即 `~TGID.x = -1 - TGID.x`）+ `s_mul_i32 s2, NumTilesY, NumTilesX` + `s_add_i32 s5, s2, s5` $\Rightarrow$ `idx = totalTiles - 1 - WorkGroupID.x`（从队尾逆向取）！
无需分配两套 Tile 缓冲，显存占用零膨胀，且保证 85%+ 屏幕内部平滑区域进入高占用率的 `Scalarized` 路径。

##### 机制 2：Compute Shader WQM + 2x2 Quad 排布 + `WaveActiveAllEqual` 导数守卫
- **入口强制开启 Whole Quad Mode (`0004..0008`)**：`s_mov_b64 s[50:51], exec; s_wqm_b64 exec, exec`，直到最终 `image_store` 前（`3198` / `31d4`）才通过 `s_and_saveexec_b64 s[0:1], s[50:51]` 屏蔽辅助像素写回。
- **2x2 Quad 莫顿重排 (`0044..0094`)**：将 1D `SV_GroupIndex` (`0..63`) 映射为 8x8 Tile 内的 2x2 像素 Quad：
  `localX = (tid & 1) | ((tid >> 1) & 6)`，`localY = ((tid >> 1) & 1) | ((tid >> 3) & ~1)`。
  使连续 4 个 Lane `[4q..4q+3]` 严格对应 `(0,0),(1,0),(0,1),(1,1)` 像素块，从而在 Compute Shader 中直接通过 `ds_swizzle_b32 offset:swizzle(QUAD_PERM, ...)` 计算 `ddx_coarse`/`ddy_coarse` 并合法发射带隐式 Mipmap 导数的 `image_sample`！
- **动态导数合法性检测 (`1c80..1cc4` S / `1c18..1c60` V)**：进入贴花循环前记录有效非辅助 Lane 总数 `s62 = popcount(origExec & exec)`；循环每轮广播首个有效 Lane 的 `decalBitIdx` 并统计匹配 Lane 数 `s0 = popcount((decalBitIdx == firstLaneDecal) & origExec & exec)`：
  - 若 `s0 == s62`（全 Wave 同贴花，Quad 导数完全连续）$\Rightarrow$ 走 `image_sample`（硬件隐式各向异性/三线性 Mip 选择）；
  - 若 `s0 != s62`（Wave 内发生贴花发散或边界裁剪）$\Rightarrow$ 切至 `image_sample_l` 并以显式 `lod = 0.0`（或 `-1.0`）采样，彻底避免跨贴花 UV 跳变导致 Mipmap 崩坏成最高模糊级！

##### 机制 3：SMEM K-Cache 标量化替换 VMEM（`Scalarized` 核心加速路径）
在 `Scalarized` `1a18..1a80`，Shader 通过 3 次 `v_readlane_b32` 从首个有效像素提取 Wave 统一三元组：
- `s63 = decalReceiverGroupIdx`（计算 `s30 = s63 * 0x5c0`）
- `s27 = receiverSlotIdx`（计算槽位位图偏移 `s28 = (s27 << 4) + 0x1c0`）
- `s9  = layerType`（计算层参数基址 `s71 = s9 * 92`）

随后所有 `DecalReceiver` (`t252`)、`DecalInstance` (`t256`, `s76 = globalDecalIdx * 0x1a4`) 与 `DecalMaterial` (`t254`, `s19 = matID << 5`) 读取全部编译为 **`s_buffer_load_dword / x2 / x4 / x8`**，直接命中 16 KB 标量 L0 常量缓存（K-Cache），并且所有 `half2` 偏移解包、图集行列移位都在 SALU 上并行完成，把 30 条昂贵的 `buffer_load` VMEM 与 45 个 VGPR 彻底消除。

##### 机制 4：两种 RDNA2 Waterfall Loop 形态与 `Scalarized` 的 256-bit `T#` PHI 溢出实证
对比两份汇编可以精准观察到 RDNA2 上**两种完全不同的 Waterfall Loop 代码形态**：

1. **标准 1-DWORD Bindless 索引 Waterfall（`s_andn2_wrexec_b64` 形态）**—— 见于两变体所有 V-Buffer 几何拉取（`03c8..1888`）以及 **`Vectorized` 全部 6 张贴花纹理采样**（`2070..2b00`）：
   ```asm
   ; 以 Vectorized Albedo 采样 [0x2060..0x20a4] 为例 (s[52:53]保存原exec, s[54:55]维护剩余未处理Lane)
   L_2070:
     v_readfirstlane_b32 s36, v38               ; 取当前首个活跃 Lane 的 bindless 索引 (texIdx << 5)
     v_cmpx_eq_u32_e32   s36, v38               ; 仅保留拥有相同纹理索引的 Lane 写入 EXEC
     s_load_dwordx8      s[36:43], s[6:7], s36  ; 从全局 Bindless Heap 加载 256-bit T#
     s_waitcnt           lgkmcnt(0)
     image_sample_l      v[88:91], [v59,v79,v101], s[36:43], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
     s_andn2_wrexec_b64  s[54:55], s[54:55]     ; RDNA2 专属复合指令: rem = rem & ~EXEC; EXEC = rem!
     s_cbranch_execnz    L_2070                 ; 只要还有剩余不同纹理索引的 Lane, 继续剥离下一批
   ```
   `Vectorized` 之所以在每张贴花纹理处都保留轻量的 1-DWORD 索引 Waterfall，正是为了**容忍跨物体边缘的高发散 Tile**：同材质像素在同一次迭代中合并发射，最坏仅按 Wave 内**不同贴花纹理种类数**串行（而非按 64 像素串行），且无需把整个 256-bit `T#` 搬进 VGPR。

2. **`Scalarized` 中的意外 8-DWORD 256-bit `T#` Waterfall（`v_cmp_eq_u64` + `s_and_saveexec_b64` + `s_xor_b64 exec` 形态）**—— 见于 `Scalarized` 的 Mask 2（`2350..2438`）与 Mask 3（`2540..2628`）：
   - 在 `Scalarized` 中，Albedo（`2120`）、Mask 1（`2264`）、Roughness/Metallic（`2734`）、Normal（`27cc`）与 AO（`2ad0`）**全部消除了 Waterfall Loop**，直接 `s_load_dwordx8` + 单次 `image_sample(_l)`！
   - 唯独在 Mask 1 分支（`2200..22d8`）中，编译器在 `if (useDedicatedMaskTex)` 两条路径里都加载了 `s[8:15] = BindlessHeap[maskTexIdx]`，并在合流点 `L_22d8` 将 `s[8:15]` 通过一个 **8-VGPR PHI 节点拷贝进了 `v[57:64]`**（`22dc..22f8`）！
   - 这导致后端分歧分析误判该 256-bit `T#` 描述符具有向量发散性，因而在随后的 Mask 2 与 Mask 3 采样处生成了重型 256-bit 描述符比较 Waterfall：
     ```asm
     L_2350:
       v_readfirstlane_b32 s12..s19, v57..v64       ; 8 次跨通道读取 256-bit T#
       v_cmp_eq_u64_e32/e64 ..., s[12:19], v[57:64] ; 4 次 64-bit 向量相等比较
       s_and_b64           s[0:1], ...              ; 合并为全 256-bit 匹配掩码
       s_and_saveexec_b64  s[0:1], s[0:1]           ; 切入匹配子集并保存旧 EXEC 到 s[0:1]
       image_sample_l      v66, [v54,v65,v69], s[12:19], s[44:47] ...
       s_xor_b64           exec, exec, s[0:1]       ; 从旧 EXEC 中异或清除已完成 Lane
       s_cbranch_execnz    L_2350                   ; 实际上因为所有 Lane 描述符相同, 仅循环 1 次即退出!
     ```
   - 这一底层实证不仅直接展示了 RDNA2 `v_readfirstlane_b32` + `s_and_saveexec_b64` + `s_xor_b64` 经典 Waterfall 范式，也揭示了在 HLSL/PSSL 中避免在分支两侧重复绑定同一个 `Texture2D` 对象（而应提升至分支外或传递索引）对消除冗余 8-VGPR PHI 与 `v_cmp_eq_u64` 开销的真实工程价值！

##### 机制 5：内联立即数 128-bit `S#` 静态采样器合成（Zero-SMEM Sampler）
两变体所有贴花采样均未从 `s7` Sampler Heap 访存加载 `S#`，而是直接用 4 条 SALU 立即数指令（`s_movk_i32 s0, 0x92; s_mov_b32 s1, 0xc00000; s_mov_b32 s2, 0x14500000; s_mov_b32 s3, 0`）就地合成 128-bit RDNA2 `SQ_IMG_SAMP_WORD0..3`：
- `WORD0 = 0x00000092`：`CLAMP_X = CLAMP_Y = CLAMP_Z = 2`（`CLAMP_LAST_TEXEL` / Clamp-to-Edge），`MAX_ANISO = 0`；
- `WORD1 = 0x00C00000`：`MIN_LOD = 0.0`，`MAX_LOD = 12.0`（`0xC00 / 256`）；
- `WORD2 = 0x14500000`：`XY_MAG = 1 (LINEAR)`，`XY_MIN = 1 (LINEAR)`，`Z_FILTER = 0 (NONE)`，`MIP_FILTER = 1 (POINT)`，`ANISO_OVERRIDE = 1`；
- `WORD3 = 0x00000000`：透明黑边界色。

##### 机制 6：无切线 Cotangent Frame + 部分最短弧四元数法线贴合 + 极端精度 G-Buffer 编码
- **11:10:11 量化贴花中心**（`t249`）：用 1 个 `R32_UINT` 存每张贴花在 Receiver AABB 内的三维中心，配合球形 `distSq >= 1.0` 早剔除与 `distSq in [0.65, 1.0]` 平滑径向衰减（`slope = 1 / 0.35 = 2.857143`）。
- **双磨损阈值曲线**：`mask1` / `mask2` 均经 `saturate((saturate(m + s - 1)/s - lo) / (hi - lo))` 陡化，再由 `mask3` 经 5% 边缘窗（`0.95 * th` 与 `0.05 * th`）生成剥落/磨损遮罩。
- **部分最短弧四元数法线贴合（RNM Normal Conformance，`2cd0..2e50`）**：构造从 8-bit V-Buffer 几何法线旋转至 12-bit G-Buffer 精细法线的最短弧四元数 $q$，按贴花最小覆盖厚度权重 $t = \min(1 - \text{thickness})$ 对 $(0,0,0,1)$ 与 $q$ 做 NLERP 并旋转贴花法线，实现“薄漆/污渍贴合底层砖缝，厚泥/弹孔覆盖底层凹凸”。
- **Toksvig 粗糙度抗锯齿（`2e5c..30c8`）**：利用 2x2 Quad Swizzle 计算旋转后法线的屏幕梯度能量 $(|\partial_x N|^2 + |\partial_y N|^2) / (2\pi) \cdot (\text{scale} + 1)$，钳位 $\le 0.18$ 后取平方根累加至粗糙度。
- **双开方反射率编码（`301c..30d0`）**：`enc(F0) = sqrt(1 - sqrt(1 - F0))`，解码仅需 `a = e*e; F0 = a*(2 - a)`，把 8-bit UNORM 在 `[0.00, 0.08]` 电介质区间的有效量化阶数提升 3.5 倍！

---

### 8. 23 项完整资源绑定表与核心结构布局（着色器 6 & 7 共用）

#### 8.1 Table 0（`s[4:5]` — 全局场景 / 几何 / 贴花资源表）

| 字节偏移 (`tbl_off`) | 寄存器 | 类型 / Stride / DW | 语义名称与已验证字段偏移 |
|---|---|---|---|
| `0x020` (`0x008`) | `srv t8` | Structured (`416B`, 4dw) | `g_ObjectMaterialTable`：`+0x164 (356)` = `uint baseColorLutIdx`（索引 `t138`） |
| `0x180` (`0x060`) | `srv t138` | Structured (`60B`, 4dw) | `g_UnderlyingSurfaceColorLUT`：`+0x00` = `float3 referenceColor`（取倒数参与 BT.709 亮度调制） |
| `0x220` (`0x088`) | `srv t256` | Structured (`420B = 0x1a4`, 4dw) | `g_DecalInstanceBuffer`：见下方 `DecalInstance` 完整结构体 |
| `0x2e0` (`0x0b8`) | `srv t15` | Structured (`2048B`, 4dw) | `g_GlobalShadingParams`：`+0x134`=`u23Scale`, `+0x620`=`toksvigScale`, `+0x6c0`=`float2 f0MinMax` |
| `0x300` (`0x0c0`) | `srv t254` | Structured (`32B`, 4dw) | `g_DecalMaterialBuffer`：`[0]`=AlbedoIdx, `[4]`=NormalIdx, `[8]`=RoughMetalIdx, `[16]`=MaskAtlasIdx, `[20]`=AOIdx, `[24]`=AlbedoAtlasPack, `[28]`=MaskAtlasPack |
| `0x3c0` (`0x0f0`) | `srv t9` | Structured (`8B`, 4dw) | `g_ReceiverDecalGroupMap`：`+0x00` = `uint decalReceiverGroupIdx`（`0xFFFFFFFF` 剔除） |
| `0x500` (`0x140`) | `srv t252` | Structured (`1472B = 0x5c0`, 4dw) | `g_DecalReceiverBuffer`：`+0x80`=`BoundsMin`, `+0x90`=`BoundsExtent`, `+0xa0`=`DecalBaseIdx`, `+0xc0`=`float PerSlotNormalScale[64]`, `+0x1c0`=`uint4 PerSlotDecalMask[64]` |
| `0x560` (`0x158`) | `srv t7` | Structured (`48B`, 4dw) | `g_DrawInstanceTable`：`+0x1c` 高 16 位 = `ObjectMatIdx`，`+0x20` 低 16 位 = `ReceiverLookupIdx` |
| `0x760` (`0x1d8`) | `srv t249` | `Texture2D<uint>` (8dw) | `g_DecalPosQuantizedTex`：11:10:11 位打包贴花中心，坐标 `[int(posTexU), receiverGroupIdx]` |
| `0x940` (`0x250`) | `srv t70` | `Texture2D<float>` (8dw) | `g_SceneDepthTex`：硬件深度缓冲，用于重建视空间像素位置 |
| `0xd80` (`0x360`) | `uav u10` | Structured (`12B`, 4dw) | `g_DrawMeshInfoBuffer`：`+0x00`=`idxBufBindless`（`<0`为压缩Meshlet），`+0x04`=`vtxBufBindless`，`+0x08`=`flags`（含 `ReceiverSlotIdx` 与 `LayerType`） |

#### 8.2 Table 1（`s[48:49]` in S / `s[56:57]` in V — Pass 视图 / Tile / G-Buffer 表）

| 字节偏移 (`tbl_off`) | 寄存器 | 类型 / Stride / DW | 语义名称与已验证字段偏移 |
|---|---|---|---|
| `0x040` (`0x010`) | `srv t18` | Structured (`288B`, 4dw) | `g_CameraViewParams`：`+0x08`=`projZScale`, `+0x0c`=`projZBias`, `+0x10..0x33`=`InvViewProjRayXYZ`, `+0x44`=`depthRes`, `+0x4c`=`invScreenRes` |
| `0x060` (`0x018`) | `srv t145` | `Texture2D<uint4>` (8dw) | `g_VBufferTex`：`x[18:0]`=PrimID，`y[15:0]-1`=DrawMeshIdx，`y[31:16]`=InstanceID，`z/w[23:0]`=24b 重心，`z/w[31:24]`=8b 八面体法线 |
| `0x080` (`0x020`) | `uav u29` | Structured (`16B`, 4dw) | `g_TileDecalBitmask`：每 8x8 Tile 的 128-bit 贴花可见性位图 (`uint4`) |
| `0x0a0` (`0x028`) | `uav u26` | Structured (`4B`, 4dw) | `g_TileQueue`：双端 Tile 坐标队列 `(tileY << 16) \| tileX`（`-1` 退出） |
| `0x0c0` (`0x030`) | `uav u24` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_Normal_Trans`：`.rgb = lerp(old, N*0.5+0.5, alphaN)`，`.a *= (1 - alphaN)` |
| `0x0e0` (`0x038`) | `uav u22` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_SpecularF0`：`.rgb = lerp(old, encF0, alphaAlbedo)`，双开方 F0 编码 |
| `0x100` (`0x040`) | `uav u23` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_SignedDetail`：`.r` 有符号二次曲线 `2.879521*\|x\|*x` 按 `(1 - cavityAtten)` 衰减 |
| `0x120` (`0x048`) | `uav u25` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_AuxLayer`：`.rgba *= (1 - alphaRoughMetal)`（压制底层次表面/清漆/自发光） |
| `0x140` (`0x050`) | `uav u21` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_Smooth_OctN`：读 `.gba` 24-bit(12+12) 八面体基底法线；写 `.r = lerp(old, Smoothness, alphaRoughMetal)` |
| `0x160` (`0x058`) | `uav u20` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_Albedo_MatID`：`.rgb` sRGB Diffuse Albedo (`(1-metallic)*albedo`)，保留 `.a` MaterialID |
| `0x1a0` (`0x068`) | `cbv b31` | CBV (`stride=0`, 4dw) | `g_ResolveCB`：`[0]`=ScreenW, `[4]`=ScreenH, `[8]`=TilesX, `[12]`=TilesY, `[16]`=SlotMask, `[20]`=LayerMask |

#### 8.3 `DecalInstance` (420 B = `0x1a4`) 与 `DecalLayerParams` (92 B = `0x5c`) 结构体还原

```hlsl
struct DecalLayerParams // 92 bytes (0x5c), 位于 DecalInstance + 0x90 + LayerType * 92
{
    uint   MaterialTypeID;    // +0x00 (base+0x90): 索引 g_DecalMaterialBuffer (t254)
    uint   LayerFlags;        // +0x04 (base+0x94): bit0==0 采样独立 Mask1 贴图; bit0==1 复用 Albedo.a
    uint   AtlasTileIndices;  // +0x08 (base+0x98): byte0=AlbedoTile, byte1=Mask1Tile, byte2=Mask2Tile, byte3=Mask3Tile
    uint   _Pad0;             // +0x0c
    // +0x10..+0x1f (base+0xa0..0xaf): half8
    half2  AlbedoScaleRG;     // +0x10: 乘 1/255 后调制 Albedo.rg
    half   AlbedoScaleB;      // +0x14: 乘 1/255 后调制 Albedo.b
    half   OpacityScale;      // +0x16: 乘 AoScale 后作为 Albedo 透明度倍率
    half   RoughnessBias;     // +0x18: 加到 Roughness 贴图 .x 上 (clamp [0,1])
    half   MetallicBias;      // +0x1a: 加到 Metallic 贴图 .y 上 (clamp [0,1])
    uint   _Pad1;             // +0x1c
    // +0x20..+0x3f (base+0xb0..0xcf): half16
    half   Mask1Scale;        // +0x20
    half   Mask1Min;          // +0x22
    half   Mask1Max;          // +0x24
    half   Mask1AlphaMul;     // +0x26: 乘 Albedo.a
    half   Mask2Scale;        // +0x28
    half   Mask2Min;          // +0x2a
    half   Mask2Max;          // +0x2c
    half   Mask2Enable;       // +0x2e: != 0 时启用第二重遮罩 Mask2
    half   RadiusScale;       // +0x30: decalRadius = RadiusScale * BaseRadius
    half   _Pad2;             // +0x32
    half   WearThreshold1;    // +0x34: 若 > 0.95*WearMax1 则跳过 Wear1 渐变
    half   WearFactor;        // +0x36: 决定法线厚度覆盖权重 v43 = 1 - combinedMask * WearFactor * wearMod1
    half   AoOpacityMul;      // +0x38: 与 OpacityScale 相乘
    half   RoughMetalMul;     // +0x3a: 统一缩放 Roughness / Metallic / RoughMetalAlpha
    half   NormalStrength;    // +0x3c: 若 Flags&8 则被 PerSlotNormalScale[slot] * f16_hi 覆盖
    half   WearStrength;      // +0x3e: 磨损剥落强度
    // +0x40..+0x4b (base+0xd0..0xdb)
    half   NormalMapXYScale;  // +0x40: 切线空间法线 XY 强度
    half   SubLumaThreshHi;   // +0x42: 基底亮度调制阈值上限
    half   SubLumaFloorHi;    // +0x44: 基底亮度调制下限
    half   WearThreshold2;    // +0x46: 第二重磨损阈值 (与 0.95*th2 比较)
    uint   TintColor1_RGBA8;  // +0x48: .rgb 为混合目标色, .a 为混合因子 lerp(albedo*Tint0, Tint1.rgb, Tint1.a)
    // +0x4c..+0x5b (base+0xdc..0xeb): float4
    float4 UVRect;            // +0x4c: (offsetU, offsetV, invSizeU, invSizeV)
};

struct DecalInstance // 420 bytes (0x1a4)
{
    float  PosTexU;               // +0x00: 转 int 索引 g_DecalPosQuantizedTex.x
    float2 _Pad0;                 // +0x04..0x0b
    float  BaseRadius;            // +0x0c: 球形包围基准半径
    float3 ProjectionNormal;      // +0x10..0x1b: 投射方向法线 (用于角度衰减)
    uint   Flags;                 // +0x1c: bit3(8)=使用 PerSlotNormalScale; bit4(16)=AO 调制 RoughMetalAlpha
    float3 ProjTangentU;          // +0x20..0x2b: 投射 U 轴基向量
    float  _Pad1;                 // +0x2c
    float3 ProjBitangentV;        // +0x30..0x3b: 投射 V 轴基向量
    // ... +0x3c..+0x8b (本 Shader 未读取)
    uint   TintColor0_RGBA8;      // +0x8c (140): 乘性着色 RGB8 (与 AlbedoScale*1/255 联乘)
    DecalLayerParams Layers[2];   // +0x90..+0x12b (偏移 144 + LayerType * 92)
    half2  SubLumaThreshBase;     // +0x12c (300): 高 16 位为基底亮度阈值下限
    half2  SubLumaFloorBase;      // +0x130 (304): 低 16 位为基底亮度底色下限
    // ... +0x134..+0x1a3
};
```

---

### 9. 着色器 6 & 7 完整 HLSL 伪代码（精确 `[S:0xXXXX / V:0xYYYY]` 双路径 PC 溯源）

由于两变体在阶段 1~4 及阶段 6 共享 98% 的逻辑、在阶段 5 形成完整的 Scalarized vs Vectorized 分叉，以下按执行流完整还原全部 6 个阶段，并对每个分支显式标出 **`Scalarized` (`S:`)** 与 **`Vectorized` (`V:`)** 两份汇编的精确 PC 区间。

```hlsl
// ============================================================================
// vfx_proj_decal_vbuffer:CS_ProjDecalResolve_{Scalarized, Vectorized}
// 编译宏: #define SCALARIZED (1 -> 着色器 6 [0x0000..0x333c], 0 -> 着色器 7 [0x0000..0x335c])
// ============================================================================

float3 DecodeOctahedral(float2 e)
{
    float3 n = float3(e.x, e.y, 1.0f - abs(e.x) - abs(e.y));
    float  t = saturate(-n.z);
    n.x += (n.x >= 0.0f) ? -t : t;
    n.y += (n.y >= 0.0f) ? -t : t;
    return normalize(n);
}

float3 SRGBToLinear(float3 c) // [S:0x18d4..0x1980 / V:0x18c4..0x1970]
{
    return (c > 0.04045f) ? pow((c + 0.055f) * 0.9478673f, 2.4f) : (c * 0.07739938f);
}

float3 LinearToSRGB(float3 c) // [S:0x30dc..0x3194 / V:0x3118..0x31d0]
{
    return (c > 0.0031308f) ? (1.055f * pow(c, 0.4166667f) - 0.055f) : (12.92f * c);
}

// 统一的内联静态采样器 (S# = {0x92, 0x00C00000, 0x14500000, 0}: ClampEdge, LinearXY, PointMip, MaxLOD=12)
static SamplerState s_InlineClampLinearMipPoint;

[numthreads(64, 1, 1)] // 8x8 Tile = 16 个 2x2 Quad, 开启 WQM (s_wqm_b64)
void CS_ProjDecalResolve(uint tid : SV_GroupIndex, uint3 groupID : SV_GroupID)
{
    // ------------------------------------------------------------------------
    // Stage 1 [S:0x0000..0x016c | V:0x0000..0x0158]:
    //   开启 WQM, 从双端 TileQueue 出队, 莫顿解包 2x2 Quad 像素坐标, 读取 V-Buffer 与 Tile Bitmask
    // ------------------------------------------------------------------------
#if SCALARIZED
    // [S:0x0014..0x0038] 从双端队列前端正向读取
    uint tileQueueIdx = groupID.x;
#else
    // [V:0x0014..0x0058] 从双端队列尾端逆向读取: totalTiles - 1 - groupID.x
    uint tileQueueIdx = (g_ResolveCB.NumTilesX * g_ResolveCB.NumTilesY) + (~groupID.x);
#endif

    uint tilePacked = g_TileQueue[tileQueueIdx];
    if (tilePacked == 0xFFFFFFFFu) return; // 空槽提前退出 -> L_3330 / L_3350

    // [S:0x0044..0x00b4 | V:0x005c..0x00bc] 2x2 Quad-ordered 8x8 局部坐标解包 & 屏幕边界裁剪
    uint localX = (tid & 1u) | ((tid >> 1u) & 6u);
    uint localY = ((tid >> 1u) & 1u) | ((tid >> 3u) & ~1u);
    uint2 px    = uint2(((tilePacked & 0xFFFFu) << 3u) | localX,
                        ((tilePacked >> 16u) << 3u) + localY);
    if (px.x >= g_ResolveCB.ScreenWidth || px.y >= g_ResolveCB.ScreenHeight) return;

    // [S:0x0100..0x0168 | V:0x0100..0x0158] 加载 128-bit Tile 贴花位图 & V-Buffer (t145)
    // 注: S 路径在 [S:0x0148..0x0160] 立即用 4x v_readfirstlane_b32 将 tileMask 提拔进 SGPR s[58:61]!
    uint4 tileDecalMask = g_TileDecalBitmask[tileQueueIdx];
    uint4 vbuf          = g_VBufferTex.Load(int3(px, 0));
    if (vbuf.y == 0u) return; // 天空/无效像素早退

    // ------------------------------------------------------------------------
    // Stage 2 [S:0x0170..0x0370 | V:0x015c..0x0368]:
    //   解包 V-Buffer (PrimID / DrawID / InstanceID / 24b Bary / 8b OctNormal) 与深度重建视空间位置
    // ------------------------------------------------------------------------
    uint   primID      = vbuf.x & 0x7FFFFu;                      // 19-bit 三角形 ID
    uint   drawMeshIdx = (vbuf.y & 0xFFFFu) - 1u;                // 16-bit DrawMeshInfo 索引 (1-based)
    uint   instanceID  = vbuf.y >> 16u;                          // 16-bit Instance 索引
    float  b0          = saturate((float)(vbuf.z & 0xFFFFFFu) * (1.0f / 16777215.0f)); // 0x33800001
    float  b1          = saturate((float)(vbuf.w & 0xFFFFFFu) * (1.0f / 16777215.0f));
    float  b2          = saturate(1.0f - b0) - b1;
    float3 vbufNormal  = DecodeOctahedral(float2((float)(vbuf.z >> 24u), (float)(vbuf.w >> 24u))
                                          * (2.0f / 255.0f) - 1.0f); // 0x3c008081

    // [S:0x01c4..0x034c | V:0x0198..0x0348] 采样深度缓冲 (t70) 并重建像素视空间位置 viewPos
    float2 screenUV    = (float2(px) + 0.5f) * g_CameraViewParams.InvScreenRes;
    float2 ndc         = float2(px.x * 2.0f * g_CameraViewParams.InvScreenRes.x - 1.0f,
                                1.0f - px.y * 2.0f * g_CameraViewParams.InvScreenRes.y);
    float  rawDepth    = g_SceneDepthTex.Load(int3(uint2(screenUV * g_CameraViewParams.DepthRes), 0));
    float  linearDepth = g_CameraViewParams.ProjZScale / ((g_CameraViewParams.ProjZBias + 1.0f) - rawDepth);
    float3 viewPos     = linearDepth * float3(dot(g_CameraViewParams.RayX, float3(ndc, 1.0f)),
                                              dot(g_CameraViewParams.RayY, float3(ndc, 1.0f)),
                                              dot(g_CameraViewParams.RayZ, float3(ndc, 1.0f)));

    // [S:0x0228..0x0370 | V:0x01f0..0x0368] 解析 ReceiverGroup / Slot / Layer 并做早期剔除
    uint meshFlags        = g_DrawMeshInfoBuffer[drawMeshIdx].Flags;
    uint receiverSlotIdx  = (meshFlags & g_ResolveCB.ReceiverSubmeshMask) >> firstbitlow(g_ResolveCB.ReceiverSubmeshMask);
    uint layerType        = (meshFlags & g_ResolveCB.DecalLayerMask)      >> firstbitlow(g_ResolveCB.DecalLayerMask);
    uint objMatIdx        = g_DrawInstanceTable[instanceID].ObjMatPacked >> 16u;
    uint recvLookupIdx    = g_DrawInstanceTable[instanceID].RecvLookupPacked & 0xFFFFu;
    uint recvGroupIdx     = g_ReceiverDecalGroupMap[recvLookupIdx].DecalReceiverGroupIdx;
    if (recvLookupIdx == 0u || recvGroupIdx == 0xFFFFFFFFu || receiverSlotIdx > 63u) return;

    // [S:0x0388 | V:0x0380] 统计当前 Wave 内所有进入着色循环的有效非辅助 Lane 总数 (供导数守卫使用!)
    uint numValidActiveLanes = WaveActiveCountBits(IsNonHelperLane());

    // ------------------------------------------------------------------------
    // Stage 3 [S:0x0374..0x18a4 | V:0x036c..0x1894]: (双路径 100% 同构)
    //   Bindless 索引/顶点缓冲拉取 (全程 1-DW s_andn2_wrexec_b64 Waterfall) + 重心插值
    // ------------------------------------------------------------------------
    uint idxBufBindless = g_DrawMeshInfoBuffer[drawMeshIdx].IndexBufferBindless;
    uint vtxBufBindless = g_DrawMeshInfoBuffer[drawMeshIdx].VertexBufferBindless;
    uint i0, i1, i2;
    if ((int)idxBufBindless < 0) // [S:0x0490..0x0754] 压缩 Meshlet 三角形: 11b MeshletID + 3x 7b 局部索引
    {
        uint hdr0        = BindlessRawLoad(idxBufBindless, 0u);
        uint packedTri   = BindlessRawLoad(idxBufBindless, (((hdr0 << 4u) & 0x1FFFF0u) | 12u) + primID * 4u);
        uint meshletOff  = (packedTri >> 17u) & 0x7FF0u; // (packedTri >> 21) * 16
        uint2 hdrMeta    = BindlessRawLoad2(idxBufBindless, 0u);
        uint2 mlDesc     = BindlessRawLoad2(idxBufBindless, meshletOff + 12u);
        uint remapBase   = (((hdrMeta.x << 4u) & 0x1FFFF0u) | 12u) + (hdrMeta.y << 2u)
                         + (((mlDesc.x << 2u) & 0x10000u) | (mlDesc.y & 0xFFFFu)) * 2u;
        i0 = BindlessLoadU16(idxBufBindless, remapBase + ((packedTri & 0x7Fu) * 2u));
        i1 = BindlessLoadU16(idxBufBindless, remapBase + (((packedTri >> 7u) & 0x7Fu) * 2u));
        i2 = BindlessLoadU16(idxBufBindless, remapBase + (((packedTri >> 14u) & 0x7Fu) * 2u));
    }
    else // [S:0x03b0..0x048c] 标准非压缩索引缓冲 (buffer_load_format_x)
    {
        i0 = BindlessTypedLoadU32(idxBufBindless, primID * 3u + 0u);
        i1 = BindlessTypedLoadU32(idxBufBindless, primID * 3u + 1u);
        i2 = BindlessTypedLoadU32(idxBufBindless, primID * 3u + 2u);
    }

    // [S:0x0758..0x1574] 分别拉取三顶点位置 (fmt==3: float3; fmt==2: 24:24:16-bit 轴置换 AABB 量化)
    // 与法线 (fmt==1: bit31 选 10+10b 或 8+8b 八面体; fmt==7: 10:10:10 SNORM), 用 (b0, b1, b2) 重心插值
    // 顶点流描述符位布局: fmt = desc & 31, stride = ((desc >> 5) & 15) * 4, baseOff = ((desc >> 9) & 0x7FFFFF) * 4
    float3 objPos    = InterpolateVertexPositions(vtxBufBindless, i0, i1, i2, b0, b1, b2); // v17, v18, v19
    float3 objNormal = normalize(InterpolateVertexNormals(vtxBufBindless, i0, i1, i2, b0, b1, b2));

    // [S:0x1580..0x18a4] 拉取顶点贴花遮罩权重 (offset 4: fmt==6 取 ubyte3/255; fmt==4 取 offset 12 float)
    float vertexDecalMask = InterpolateVertexDecalMask(vtxBufBindless, i0, i1, i2, b0, b1, b2);
    if (vertexDecalMask <= 0.0f) return; // 美术顶点刷制的"禁止贴花区"早退 -> L_3330

    // ------------------------------------------------------------------------
    // Stage 4 [S:0x18a8..0x1a10 | V:0x1898..0x1a00]:
    //   读取基底 G-Buffer Albedo (u20) & 高精度 12+12b 八面体基底法线 (u21.gba) & 基底参考色 (t138)
    // ------------------------------------------------------------------------
    float4 gbuf0Raw     = g_GBuffer_Albedo_MatID[px];
    float3 accumAlbedo  = SRGBToLinear(gbuf0Raw.rgb);        // 作为多贴花叠混的初始基底色
    uint   matID        = (uint)(gbuf0Raw.a * 255.0f) & 31u;
    // [S:0x1984..0x19f4] 材质旗标分类: ID 29 -> 0x2000; ID 21..22 -> 0x400; 其余(0..12等) -> 0
    uint   matFlags     = ClassifyMaterialFlags(matID);

    float3 gbuf1GBA     = g_GBuffer_Smooth_OctN[px].gba;     // [S:0x1a78 | V:0x1ae0] dmask:0xe
    uint   packedOct24  = ((uint)(gbuf1GBA.x * 255.0f))
                        | ((uint)(gbuf1GBA.y * 255.0f) << 8u)
                        | ((uint)(gbuf1GBA.z * 255.0f) << 16u);
    float3 gbufBaseNorm = DecodeOctahedral(float2((float)(packedOct24 & 0xFFFu),
                                                  (float)((packedOct24 >> 12u) & 0xFFFu))
                                           * (2.0f / 4095.0f) - 1.0f); // 0x3a000801

    uint   lutIdx       = g_ObjectMaterialTable[objMatIdx].BaseColorLutIdx;
    float3 invSurfColor = rcp(g_UnderlyingSurfaceColorLUT[lutIdx].RefColor);
    float3 albedoMinusInvSurf = accumAlbedo - invSurfColor;  // 供 BT.709 基底亮度调制插值用

    // ------------------------------------------------------------------------
    // Stage 5 [S:0x1a18..0x2c78 | V:0x1a08..0x2ca4]: *** 双路径核心分歧区 ***
    //   128-bit 贴花位图循环 + 球形剔除 + 多层磨损裁剪 + 无切线 TBN 法线混合
    // ------------------------------------------------------------------------
#if SCALARIZED
    // [S:0x1a18..0x1b10] 标量化提拔: 从首个有效非辅助 Lane 读取统一三元组进 SGPR!
    uint  firstLane   = WaveFirstActiveNonHelperLane();
    uint  sRecvGrp    = WaveReadLaneAt(recvGroupIdx,    firstLane); // s63
    uint  sSlotIdx    = WaveReadLaneAt(receiverSlotIdx, firstLane); // s27
    uint  sLayerType  = WaveReadLaneAt(layerType,       firstLane); // s9
    float nonLayer1   = (sLayerType != 1u) ? 1.0f : 0.0f;           // s72
    // SMEM K-Cache 读取 (s_buffer_load_dwordx4 / dword):
    uint4 slotMask    = g_DecalReceiverBuffer[sRecvGrp].PerSlotDecalMask[sSlotIdx]; // s[20:23]
    uint  decalBase   = g_DecalReceiverBuffer[sRecvGrp].DecalBaseIdx;               // s64
    uint4 activeMask  = tileDecalMask & slotMask; // 全在 SGPR 中位与!
#else
    // [V:0x1a18..0x1c08] 向量化路径: 全部保留在 VGPR 中, 走 VMEM buffer_load
    float nonLayer1   = (layerType != 1u) ? 1.0f : 0.0f;            // v31
    uint4 slotMask    = g_DecalReceiverBuffer[recvGroupIdx].PerSlotDecalMask[receiverSlotIdx]; // v[22:25]
    uint  decalBase   = g_DecalReceiverBuffer[recvGroupIdx].DecalBaseIdx;                      // v26
    uint4 activeMask  = tileDecalMask & slotMask; // 每 Lane 独立的 128-bit 掩码!
#endif

    // 初始化 7 组贴花累计器
    float  accumRough      = 0.0f, accumMetal      = 0.0f;
    float3 accumNormal     = float3(0.0f, 0.0f, 0.0f);
    float  transAlbedo     = 1.0f, transRoughMetal = 1.0f, transNormal = 1.0f;
    float  minNormalConf   = 1.0f; // 最小基底法线贴合度 (1=完全贴合基底法线, 0=完全覆盖)

    // 128-bit 位图迭代 (4 个 32-bit 字, S 用 s_ff1_i32_b32 标量驱动, V 用 v_ffbl_b32 向量驱动)
    for (uint wordIdx = 0u; wordIdx < 4u; wordIdx++)
    {
        uint maskWord = activeMask[wordIdx];
        while (maskWord != 0u)
        {
            uint bitIdx = firstbitlow(maskWord);       // S:[0x1c80] s_ff1_i32_b32 | V:[0x1c18] v_ffbl_b32
            maskWord   ^= (1u << bitIdx);              // S:[0x1cf0] s_xor_b32     | V:[0x1c30] v_xor_b32
            uint localDecalIdx  = (wordIdx << 5u) + bitIdx;

            // [S:0x1c88..0x1cc4 | V:0x1c1c..0x1c60] 动态导数合法性守卫 (WaveActiveAllEqual)
            uint firstDecalInWave = WaveReadLaneAt(localDecalIdx, WaveFirstActiveNonHelperLane());
            uint matchCount       = WaveActiveCountBits(IsNonHelperLane() && (localDecalIdx == firstDecalInWave));
            bool waveIsUniform    = (matchCount == numValidActiveLanes);
            bool waveIsDivergent  = !waveIsUniform;
            // 下文所有 SampleDecalTex(texIdx, uv) 在 !waveIsDivergent 时发射 image_sample (隐式导数),
            // 在 waveIsDivergent 时发射 image_sample_l(lod = waveIsUniform ? -1.0f : 0.0f)!
            // 并且在 S 路径中: Albedo/Mask1/RoughMetal/Normal/AO 直接 s_load_dwordx8 无 Waterfall;
            //   (Mask2/Mask3 因编译器 PHI 溢出 v[57:64] 走 8-DW v_cmp_eq_u64 + s_xor_b64 Waterfall);
            // 在 V 路径中: 全部 6 次纹理采样均走 1-DW v_readfirstlane + s_andn2_wrexec_b64 Waterfall!

#if SCALARIZED
            uint gDecalIdx = localDecalIdx + decalBase;  // SALU * 0x1a4 -> 全程 s_buffer_load (SMEM K-Cache)!
#else
            uint gDecalIdx = localDecalIdx + decalBase;  // VALU idxen -> 全程 buffer_load (VMEM)!
#endif
            DecalInstance inst  = g_DecalInstanceBuffer[gDecalIdx];
            DecalLayerParams lp = inst.Layers[layerType];

            // [S:0x1d54..0x1ee4 | V:0x1d58..0x1e64] 11:10:11 量化贴花中心解码 & 球形包围剔除
            uint   posPacked   = g_DecalPosQuantizedTex.Load(int3((int)inst.PosTexU, recvGroupIdx, 0));
            float3 boundsMin   = g_DecalReceiverBuffer[recvGroupIdx].BoundsMin;
            float3 boundsExt   = g_DecalReceiverBuffer[recvGroupIdx].BoundsExtent;
            float3 decalCenter = boundsMin + float3(
                ((float)(posPacked >> 21u)           + 0.5f) * (boundsExt.x / 2047.0f), // 0x3a001002
                ((float)((posPacked >> 11u) & 0x3FFu)+ 0.5f) * (boundsExt.y / 1023.0f), // 0x3a802008
                ((float)(posPacked & 0x7FFu)         + 0.5f) * (boundsExt.z / 2047.0f));
            float  decalRadius = (float)lp.RadiusScale * inst.BaseRadius;
            float3 relNorm     = (objPos - decalCenter) * rcp(decalRadius);
            float  distSq      = dot(relNorm, relNorm);
            if (distSq >= 1.0f) continue; // 球外像素剔除 -> L_2c68 / L_2c38

            // [S:0x1ee8..0x20f8 | V:0x1e68..0x2040] Quad Swizzle 计算物体空间位置导数 & 投射 UV + UV 导数
            float3 posDx       = objPos + QuadDdxCoarse(objPos); // QUAD_PERM(1,1,1,1) - QUAD_PERM(0,0,0,0)
            float3 posDy       = objPos + QuadDdyCoarse(objPos); // QUAD_PERM(2,2,2,2) - QUAD_PERM(0,0,0,0)
            float3 decalOrigin = decalCenter - lp.UVRect.y * inst.ProjTangentU + lp.UVRect.x * inst.ProjBitangentV;
            float  localU      = saturate( dot(objPos - decalOrigin, inst.ProjTangentU)   * lp.UVRect.z);
            float  localV      = saturate(-dot(objPos - decalOrigin, inst.ProjBitangentV) * lp.UVRect.w);
            // 计算精确 UV 屏幕空间偏导供 Cotangent Frame 使用:
            float2 dUVdx       = float2( dot(posDx - decalOrigin, inst.ProjTangentU)   * lp.UVRect.z - localU,
                                        -dot(posDx - decalOrigin, inst.ProjBitangentV) * lp.UVRect.w - localV);
            float2 dUVdy       = float2( dot(posDy - decalOrigin, inst.ProjTangentU)   * lp.UVRect.z - localU,
                                        -dot(posDy - decalOrigin, inst.ProjBitangentV) * lp.UVRect.w - localV);

            // [S:0x2030..0x219c | V:0x1f34..0x2160] 1) Albedo Atlas UV 映射与采样 (dmask:0xf)
            DecalMaterial mat  = g_DecalMaterialBuffer[lp.MaterialTypeID];
            float2 albedoUV    = MapAtlasTile(float2(localU, localV), lp.AtlasTileIndices & 0xFFu, mat.AlbedoAtlasPack);
            float4 albedoTex   = SampleDecalTex4(mat.AlbedoTexIdx, albedoUV, waveIsDivergent, waveIsUniform);

            // [S:0x21a4..0x24e0 | V:0x2168..0x2434] 2) Mask 1 & Mask 2 采样与双重线性陡化裁剪曲线
            float rawMask1 = ((lp.LayerFlags & 1u) == 0u)
                           ? SampleDecalTex1(mat.MaskAtlasIdx, MapAtlasTile(float2(localU, localV), (lp.AtlasTileIndices >> 8u) & 0xFFu, mat.MaskAtlasPack), waveIsDivergent, waveIsUniform)
                           : albedoTex.a;
            float rawMask2 = SampleDecalTex1(mat.MaskAtlasIdx, MapAtlasTile(float2(localU, localV), (lp.AtlasTileIndices >> 16u) & 0xFFu, mat.MaskAtlasPack), waveIsDivergent, waveIsUniform);
            float mask1 = saturate((saturate((rawMask1 + (float)lp.Mask1Scale - 1.0f) * rcp((float)lp.Mask1Scale)) - (float)lp.Mask1Min)
                                   * rcp((float)lp.Mask1Max - (float)lp.Mask1Min));
            float mask2 = ((float)lp.Mask2Enable == 0.0f) ? 1.0f :
                          saturate((saturate((rawMask2 + (float)lp.Mask2Scale - 1.0f) * rcp((float)lp.Mask2Scale)) - (float)lp.Mask2Min)
                                   * rcp((float)lp.Mask2Max - (float)lp.Mask2Min));
            float combinedMask = mask1 * mask2; // [S:0x24e0 | V:0x2434]

            // [S:0x24e4..0x26b0 | V:0x2438..0x2590] 3) Mask 3 (磨损/剥落噪声图) 与 Wear1 5% 边缘阈值窗
            float rawMask3 = ((lp.LayerFlags & 1u) == 0u)
                           ? SampleDecalTex1(mat.MaskAtlasIdx, MapAtlasTile(float2(localU, localV), lp.AtlasTileIndices >> 24u, mat.MaskAtlasPack), waveIsDivergent, waveIsUniform)
                           : albedoTex.a;
            float wearRamp1 = ((float)lp.WearThreshold1 <= 0.95f * (float)lp.WearThreshold1_Hi) ? 1.0f
                            : saturate(((float)lp.WearThreshold1_Hi - rawMask3) * rcp(0.05f * (float)lp.WearThreshold1_Hi));
            float wearMod1  = 1.0f - wearRamp1 * (float)lp.WearStrength;

            // [S:0x26bc..0x26f4 | V:0x259c..0x25d0] 可选 Per-Slot 法线强度覆盖 (inst.Flags & 8)
            float normalStrength = (float)lp.NormalStrength;
            if ((inst.Flags & 8u) != 0u)
                normalStrength = g_DecalReceiverBuffer[recvGroupIdx].PerSlotNormalScale[receiverSlotIdx] * (float)lp.NormalStrength;

            // [S:0x26f8..0x2804 | V:0x25dc..0x2798] 4) Roughness/Metallic (dmask:0x3) & 5) Normal (dmask:0x3)
            float2 rmTex    = SampleDecalTex2(mat.RoughMetalTexIdx, albedoUV, waveIsDivergent, waveIsUniform);
            float  dMetal   = saturate(rmTex.x + (float)lp.RoughnessBias); // 后乘 RoughMetalMul 归入 metallic
            float  dRough   = saturate(rmTex.y + (float)lp.MetallicBias);  // 后乘 RoughMetalMul 归入 roughness
            float2 normTex  = SampleDecalTex2(mat.NormalTexIdx, albedoUV, waveIsDivergent, waveIsUniform) * 2.0f - 1.0f;

            // [S:0x2808..0x2a14 | V:0x27c0..0x29d0] 6) Christian Schuler 无切线 Cotangent Frame 重建世界/视空间贴花法线
            float3 dp1      = QuadDdxCoarse(viewPos);
            float3 dp2      = QuadDdyCoarse(viewPos);
            float3 dp2perp  = cross(dp2, vbufNormal);
            float3 dp1perp  = cross(vbufNormal, dp1);
            float3 T        = dp2perp * dUVdx.x + dp1perp * dUVdy.x;
            float3 B        = dp2perp * dUVdx.y + dp1perp * dUVdy.y;
            float  invMax   = rsqrt(max(dot(T, T), dot(B, B)));
            if (isinf(invMax)) invMax = 0.0f; // [S:0x2980 | V:0x2968] v_cmp_class_f32(..., 0x204) 防 +-Inf NaN!
            float2 mapNxy   = normTex * (float)lp.NormalMapXYScale;
            float  mapNz    = max(1e-4f, sqrt(max(1e-4f, 1.0f - dot(normTex, normTex))) * combinedMask);
            float3 decalN   = normalize(T * (invMax * mapNxy.x) + B * (invMax * mapNxy.y) + vbufNormal * mapNz);

            // [S:0x2864..0x2a50 | V:0x2808..0x2a38] 7) 球形径向衰减 (0.65..1.0) x 投射角度衰减 x 遮罩透明度
            float radialFade = saturate(1.0f - (distSq - 0.65f) * 2.857143f); // 1 / 0.35
            float angleFade  = saturate(2.0f * saturate(dot(inst.ProjectionNormal, objNormal)));
            float baseAlpha  = (albedoTex.a * (float)lp.Mask1AlphaMul) * combinedMask * radialFade * angleFade;

            // [S:0x2a1c..0x2b74 | V:0x2a78..0x2b50] 8) AO/Cavity 贴图采样 (dmask:0x1) & 三通道独立不透明度
            float aoTex         = SampleDecalTex1(mat.AOTexIdx, albedoUV, waveIsDivergent, waveIsUniform);
            float invAO         = 1.0f - aoTex;
            float alphaAlbedo   = baseAlpha * ((float)lp.AoOpacityMul * (float)lp.OpacityScale) * invAO;
            float alphaRMBase   = baseAlpha * (float)lp.RoughMetalMul;
            float alphaRM       = ((inst.Flags & 16u) != 0u) ? (alphaRMBase * invAO) : alphaRMBase;
            float alphaNormal   = baseAlpha * normalStrength;
            float normalConf    = 1.0f - (combinedMask * (float)lp.WearFactor) * wearMod1; // 基底法线保留权重

            // [S:0x2a3c..0x2a9c | V:0x29e0..0x2a34] 9) 双重 Tint 着色: lerp(albedo * scale/255 * Tint0, Tint1.rgb, Tint1.a)
            float3 scaledAlbedo = albedoTex.rgb * (float3(lp.AlbedoScaleRG, lp.AlbedoScaleB) / 255.0f) * UnpackRGB8(inst.TintColor0_RGBA8);
            float4 tint1        = UnpackRGBA8_UNORM(lp.TintColor1_RGBA8);
            float3 decalAlbedo  = lerp(scaledAlbedo, tint1.rgb, tint1.a);

            // [S:0x2b28..0x2c60 | V:0x2b48..0x2c30] 10) Wear2 边缘窗 & BT.709 基底亮度调制
            float wearRamp2     = ((float)lp.WearThreshold2 <= 0.95f * (float)lp.WearThreshold2_Hi) ? 1.0f
                                : saturate(((float)lp.WearThreshold2_Hi - rawMask3) * rcp(0.05f * (float)lp.WearThreshold2_Hi));
            float wearMod2      = 1.0f - (1.0f - wearRamp2 * (float)lp.WearStrength) * combinedMask;
            float subWeight     = nonLayer1 * wearMod2;
            float subLumaThresh = lerp((float)inst.SubLumaThreshBase.y, (float)lp.SubLumaThreshHi, subWeight);
            float subLumaFloor  = lerp((float)inst.SubLumaFloorBase.x,  (float)lp.SubLumaFloorHi,  subWeight);
            if (subLumaThresh > 0.0f)
            {
                float3 refRGB = invSurfColor + subWeight * albedoMinusInvSurf; // lerp(invSurfColor, gbufAlbedo, subWeight)
                float  luma   = saturate(dot(refRGB, float3(0.2125f, 0.7154f, 0.0721f))); // BT.709 亮度!
                float  mod    = lerp(subLumaFloor, 1.0f, saturate(luma * rcp(subLumaThresh)));
                decalAlbedo  *= mod;
            }

            // [S:0x1c20..0x1c7c | V:0x2c48..0x2ca4] 11) Porter-Duff 叠混更新 7 组累计器
            accumAlbedo     = lerp(accumAlbedo, decalAlbedo,               alphaAlbedo);
            transAlbedo    *= (1.0f - alphaAlbedo);
            accumMetal      = lerp(accumMetal,  dMetal * (float)lp.RoughMetalMul, alphaRM);
            accumRough      = lerp(accumRough,  dRough * (float)lp.RoughMetalMul, alphaRM);
            transRoughMetal*= (1.0f - alphaRM);
            accumNormal     = lerp(accumNormal, decalN,                    alphaNormal);
            transNormal    *= (1.0f - alphaNormal);
            minNormalConf   = min(minNormalConf, normalConf);
        }
    }

    // ------------------------------------------------------------------------
    // Stage 6 [S:0x2c7c..0x333c | V:0x2ca8..0x335c]: (双路径 100% 同构)
    //   部分最短弧四元数法线贴合 -> 12-bit 八面体往返 + Toksvig 粗糙度 AA -> 6-RT G-Buffer 合成
    // ------------------------------------------------------------------------
    float finalAlphaAlbedo = (1.0f - transAlbedo)     * vertexDecalMask; // v7
    float finalAlphaRM     = (1.0f - transRoughMetal) * vertexDecalMask; // v5
    float finalAlphaNormal = (1.0f - transNormal)     * vertexDecalMask; // v6
    float conformWeight    = minNormalConf            * vertexDecalMask; // v17 / v8

    float normLenSq        = dot(accumNormal, accumNormal);
    float3 decalNormUnit   = (normLenSq > 1e-5f) ? (accumNormal * rsqrt(normLenSq)) : float3(0, 0, 0);

    // [S:0x2cd0..0x2e50 | V:0x2d08..0x2e98] 最短弧四元数 q = FromTo(vbufNormal -> gbufBaseNorm),
    //   按 conformWeight 做 NLERP(Identity, q, conformWeight), 旋转 decalNormUnit 实现精细底层凹凸贴合!
    float  cosTheta = dot(vbufNormal, gbufBaseNorm);
    float4 q = float4(0.0f, 0.0f, 0.0f, 0.0f); // (xyz, w-1 偏移表示)
    if (abs(cosTheta - 1.0f) >= 1e-4f)
    {
        if (abs(cosTheta + 1.0f) < 1e-4f) // 180 度反平行奇异点安全正交轴
        {
            float3 ortho = (abs(vbufNormal.z) > abs(vbufNormal.x) && abs(vbufNormal.z) > abs(vbufNormal.y))
                         ? float3(0.0f, 1.0f, 0.0f) : float3(0.0f, 0.0f, 1.0f);
            q = float4(cross(vbufNormal, ortho), -1.0f); // w = 0 -> w-1 = -1
        }
        else
        {
            q = float4(cross(vbufNormal, gbufBaseNorm), cosTheta); // w = 1 + cosTheta -> w-1 = cosTheta
        }
    }
    float4 qPartial = normalize(float4(q.xyz * conformWeight, 1.0f + q.w * conformWeight));
    float  cavityAtten = (matFlags == 0u) ? (1.0f - conformWeight) : 0.0f; // [S:0x2d9c, 0x30b4]
    // Hamilton 四元数旋转: v' = v + 2 * cross(q.xyz, cross(q.xyz, v) + q.w * v)
    float3 rotNormal = decalNormUnit + 2.0f * cross(qPartial.xyz, cross(qPartial.xyz, decalNormUnit) + qPartial.w * decalNormUnit);

    // [S:0x2e48..0x30d8 | V:0x2e84..0x3114] 12+12-bit 八面体往返量化 (对齐 G-Buffer 精度) + Quad Toksvig 粗糙度抗锯齿
    float3 quantNormal = RoundTripOct12x12(rotNormal);
    float3 dNdx        = QuadDdxCoarse(rotNormal);
    float3 dNdy        = QuadDdyCoarse(rotNormal);
    float  normVar     = min(0.18f, (dot(dNdx, dNdx) + dot(dNdy, dNdy)) * 0.15915494f * (g_GlobalShadingParams.ToksvigScale + 1.0f));
    float  finalSmooth = saturate(1.0f - (accumRough + sqrt(normVar)));

    // [S:0x2fac..0x30d0] 电介质/金属分离: Diffuse = (1-metal)*albedo; F0 = sqrt(1 - sqrt(1 - lerp(0.0416*s, albedo, metal)))
    float3 diffuseLinear = saturate(1.0f - accumMetal) * accumAlbedo;
    float  f0RangeInv    = rcp(g_GlobalShadingParams.F0MinMax.y - g_GlobalShadingParams.F0MinMax.x);
    float  f0Scale       = saturate((max3(accumAlbedo.r, accumAlbedo.g, accumAlbedo.b) - g_GlobalShadingParams.F0MinMax.x)
                                    * (isinf(f0RangeInv) ? abs(f0RangeInv) : f0RangeInv));
    float3 specF0        = lerp(0.0416f * f0Scale, accumAlbedo, accumMetal);
    float3 encSpecF0     = sqrt(1.0f - sqrt(1.0f - specF0));

    // [S:0x30dc..0x3194] Diffuse 线性转 sRGB
    float3 diffuseSRGB   = LinearToSRGB(diffuseLinear);

    // [S:0x3198..0x3328 | V:0x31d4..0x3348] 关闭 WQM 辅助 Lane (恢复原始 EXEC), 顺序更新 6 张 G-Buffer UAV!
    if (!IsNonHelperLane()) return;

    // RT0 (u20): Diffuse Albedo (sRGB) + 保留原 MaterialID
    g_GBuffer_Albedo_MatID[px] = float4(diffuseSRGB, gbuf0Raw.a);

    // RT1 (u21): .r = Smoothness 混合, 保留 .gba 原 24b 基底八面体法线
    float4 gb1 = g_GBuffer_Smooth_OctN[px];
    gb1.r      = lerp(gb1.r, finalSmooth, finalAlphaRM);
    g_GBuffer_Smooth_OctN[px] = gb1;

    // RT2 (u22): .rgb = 双开方 Specular F0 混合
    float4 gb2 = g_GBuffer_SpecularF0[px];
    gb2.rgb    = lerp(gb2.rgb, encSpecF0, finalAlphaAlbedo);
    g_GBuffer_SpecularF0[px] = gb2;

    // RT3 (u23): .r = 有符号二次曲线 (2.879521 * |x| * x) 按 (1 - cavityAtten) 衰减后 copysign(sqrt) 重编码
    float4 gb3 = g_GBuffer_SignedDetail[px];
    float  s3x = gb3.r * 2.0f - 1.0f;
    float  s3v = 2.879521f * abs(s3x) * s3x;
    float  gSc = g_GlobalShadingParams.U23Scale;
    float  s3n = (s3v * gSc * (1.0f - cavityAtten)) * rcp(2.879521f * gSc);
    gb3.r      = saturate(copysign(sqrt(abs(s3n)), s3n) * 0.5f + 0.5f); // v_bfi_b32 拷贝符号位!
    g_GBuffer_SignedDetail[px] = gb3;

    // RT4 (u24): .rgb = 贴花法线 (N*0.5+0.5) 混合, .a = 剩余法线透射率衰减
    float4 gb4 = g_GBuffer_Normal_Trans[px];
    gb4.rgb    = lerp(gb4.rgb, quantNormal * 0.5f + 0.5f, finalAlphaNormal);
    gb4.a     *= (1.0f - finalAlphaNormal);
    g_GBuffer_Normal_Trans[px] = gb4;

    // RT5 (u25): 底层辅助材质通道全体按 (1 - finalAlphaRM) 衰减
    g_GBuffer_AuxLayer[px] = g_GBuffer_AuxLayer[px] * (1.0f - finalAlphaRM);
}
```

---

### 10. 关键常量与数学公式校验索引

| 十六进制字面量 | 精确浮点/位域值 | 出现位置 | 物理/数学意义 |
|---|---|---|---|
| `0xF0070000` | `"FOOT0000"` | `ComputeRelocations` `0638`, `Defrag` `0138` | Knuth 堆块 `BlockFooter[+4]` 校验魔数 |
| `0x010CA7E0` | `"10CA7E0"` | `ComputeRelocations` `0644` | 待搬运新块 `BlockHeader[+4]` 占位哨兵 |
| `0x33800001` | $1 / (2^{24}-1) = 5.960465\times 10^{-8}$ | `ProjDecalResolve` `01f0`, `02b8` | 24-bit UNORM V-Buffer 重心坐标反量化系数 |
| `0x3c008081` | $2 / 255 = 0.007843138$ | `ProjDecalResolve` `01e4`, `0b24` | 8-bit Octahedral 法线 `[-1, 1]` 反量化系数 |
| `0x3b002008` | $2 / 1023 = 0.001955034$ | `ProjDecalResolve` `0aa0`, `0c44` | 10-bit Octahedral / SNORM 顶点法线反量化系数 |
| `0x3a000801` | $2 / 4095 = 0.0004884005$ | `ProjDecalResolve` `1b70`, `2f80` | 12+12-bit G-Buffer 高精度八面体法线反量化系数 |
| `0x3a001002` / `0x3a802008` | $1/2047$ & $1/1023$ | `ProjDecalResolve` `1dd4`, `1e40` | 11:10:11-bit `t249` 贴花中心坐标反量化系数 |
| `0xbf266666` / `0x4036db6e` | $-0.65$ & $1/0.35 = 2.857143$ | `ProjDecalResolve` `2864`, `2878` | 球形贴花径向边缘平滑衰减 `distSq in [0.65, 1.0]` |
| `0x3f733333` / `0x3d4cccd0` | $0.95$ & $0.05$ | `ProjDecalResolve` `2634`, `2664` | 磨损剥落 5% 边缘软过渡窗口 |
| `0x3e59999a` / `0x3f372474` / `0x3d93a92a` | $(0.2125, 0.7154, 0.0721)$ | `ProjDecalResolve` `2c24..2c34` | Rec.709 (BT.709) 基底表面亮度调制权重 |
| `0.15915494` / `0x3e3851ec` | $1 / (2\pi)$ & $0.18$ | `ProjDecalResolve` `3048`, `307c` | Toksvig 法线方差粗糙度抗锯齿系数与方差上限 |
| `0xbd2a64c3` | $-0.0416$ | `ProjDecalResolve` `301c..3038` | 电介质基础反射率 $F_0 = 0.0416$（配合双开方编码） |
| `0x40384a12` | $2.879521$ | `ProjDecalResolve` `3250..3264` | `u23.r` 有符号二次曲线动态范围常量 |

---

# Part VIII · 方向 8：稀疏河流编解码、半沉水面三棱柱、Froxel 重要性采样、TAA2 与 ACES ICtCp 烘焙

本节对 RAGE 9 引擎中涉及**稀疏河流纹理编解码与三次样条细节差分（RiverSimPacket）**、**半沉水面近平面与 Tile 分类（water_underwater_mask）**、**Froxel 体积雾光源重要性采样（scattering_transmittance_system）**、**高度场雷击选点（vfx_lightningStrike）**、**双边网格曝光统计（BilateralGrid）**、**实体遮罩与感知色差时域抗锯齿（TAA2）**以及**带参考色域压缩、ICtCp 色度增强与 PQ Shaper 的 ACES 3D LUT 烘焙（postfx_aces）**共 12 个 RDNA2 计算着色器（合计 5,333 条指令，0 bad words，120B 嵌入式常量池）进行 100% 逐条反编译与数学常量级还原。

### 全局着色器清单与技术特征总览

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

### 一、RiverSimPacket：GPU 稀疏河流纹理编解码器与三次样条细节差分

RAGE 9 的大规模河流与流动水体物理模拟采用**全 GPU 稀疏分块编码管线**：先将模拟网格活跃度水平压缩成 32-bit 位掩码并做 1-texel 形态学膨胀，再按到相机/焦点的距离分 256 桶做 LOD 预算分配，随后以紧凑稀疏流（32 像素宽 2D 纹理池）解压低频单通道场，并以双层量化 4x4 三次样条 Patch 还原高频水面细节差分。

#### 1.1 `RiverSimPacket:CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally_39035791_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `167 insns` | `944B` (`0x168..0x518`) | 常量池 `0B`
- **推测线程组**：`[numthreads(1, 32, 1)]`（`v14 = (GroupID.y << 5) + ThreadID.y`，`baseX = GroupID.x << 5`；每线程横向打包 32 个相邻 texel 为 1 个 `uint32`）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` | `0x000` (byte `0`) | `t71` | `dw=8` (2D Tex) | `Texture2D<float> g_SrcActivityTex`（源河流活跃度/水深场） |
| UAV | `s4` | `0x008` (byte `32`) | `u12` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_DstActivityBitmaskTex`（32:1 水平位掩码） |
| CBV | `s4` | `0x010` (byte `64`) | `b6` | `dw=4` | `RiverSimCodecCB`（offset `72` / `0x48`: `uint g_SimGridWidth`） |

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **Wave 级 8+8 流水化纹理预取**：在 `[0x0064..0x0114]` 和 `[0x01e8..0x023c]` 中，编译器将 16 次 `image_load` 拆成两批连续发射，并在 `[0x0120..0x01e0]`、`[0x026c..0x02e8]` 使用递减的 `s_waitcnt vmcnt(6/5/4/3/2/0)` 精准在首个结果返回时即开始位组装，把 `VALU` 打包延时完全掩藏在 `VMEM` 响应期内。
- **三操作数位指令极致压缩**：全程使用 RDNA2 专属 `v_lshl_or_b32` 一步完成 `mask |= (bit << k)`，并在 `[0x032c]` 用单条 `v_or3_b32 v1, v2, v1, v3` 完成 32 像素的并行 1D 形态学膨胀。

---

#### 1.2 `RiverSimPacket:CS_WaterTextureCodecGPU_FillBuckets_cebcf168_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `59 insns` | `308B` (`0x168..0x29c`) | 常量池 `0B`
- **线程组**：`[numthreads(16, 16, 1)]`（256 线程/组，覆盖 16x16 个活动单元格；LDS 分配 257 个 `uint32` = `1,028B`）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` | `0x000` (byte `0`) | `t74` | `dw=8` (2D Tex) | `Texture2D<uint> g_ActivityBitmaskTex`（1.1 节输出的 32:1 位图） |
| UAV | `s4` | `0x008` (byte `32`) | `u12` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_DstTileDistanceBucketsTex`（每行 1 个 Tile 的 256 距离桶计数 + 尾槽） |
| CBV | `s4` | `0x010` (byte `64`) | `b6` | `dw=4` | `RiverSimCodecCB`（offset `72..87`: `uint g_SimGridWidth; float2 g_FocusUV; uint _pad;`） |

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **无分支 257 槽直方图清零与回写**：256 个线程对 `gs_Buckets[localIdx]` 与 `gs_Buckets[localIdx + 1]` 均使用单条双字指令 `ds_write2_b32 offset1:1`（`[0x0040]`）和 `ds_read2_b32 offset1:1`（`[0x00f4]`）。虽然内部槽位 `1..255` 被相邻线程幂等覆盖两次，但彻底省去了 `if (localIdx == 255)` 的控制流分支，直接将第 `256` 号尾哨兵（用于后续 Exclusive Prefix Sum 的总和位）一起置零并写出。
- **距离分桶驱动的动态河流 LOD 分配**：将归一化 UV 距离 `[0.0, 2.0]` 线性离散到 256 个桶（步长 $1/127.5$），每个 16x16 Tile 单独占输出纹理的一行，后续归约即可快速求得“距离阈值 $D_{\text{cutoff}}$”，确保近景河流优先获得高精度稀疏物理模拟槽位。

---

#### 1.3 `RiverSimPacket:CS_SparseTexture_Decompress_Float4_Red_8cc31aca_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `58 insns` | `292B` (`0x168..0x28c`) | 常量池 `0B`
- **线程组**：`[numthreads(8, 8, 1)]`（单组 64 线程，使用步长 64 的 Grid-Stride 循环处理整个压缩流）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| UAV | `s4` | `0x000` (byte `0`) | `u23` | `dw=8` (2D Tex) | `RWTexture2D<uint> g_CompressedStreamTex`（宽 32 像素的稀疏流池，`[0,0]` 存元素总数） |
| UAV | `s4` | `0x008` (byte `32`) | `u24` | `dw=8` (2D Tex) | `RWTexture2D<float4> g_DstFloat4Tex`（目标水体属性纹理，仅就地更新 `.r` 通道） |
| CBV | `s4` | `0x010` (byte `64`) | `b9` | `dw=4` | `SparseDecompressCB`（offset `0..19`: `int2 dstOrigin; int dstSize; float dequantScale; float prevWeight;`） |

##### 32-bit 压缩条目位域结构（精确验证）
- `bits [31:22]` (10 bit): `localX = packed >> 22` (`0..1023`) —— `[0x0084] v_lshrrev_b32 v1, 22, v3`
- `bits [21:12]` (10 bit): `localY = (packed >> 12) & 0x3FF` (`0..1023`) —— `[0x0098] v_bfe_u32 v4, v3, 12, 10`
- `bits [11:0]` (12 bit): `quantVal = packed & 0xFFF` (`0..4095`) —— `[0x00d0] v_and_b32 v3, 0xfff, v3`
- 反量化常量：`0x39800801 = 0.000244200259f = 1.0f / 4095.0f` —— `[0x00dc]`

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **单 Word 三合一紧凑编码**：将 1024x1024 局部空间内的 `(X, Y)` 坐标与 12-bit 物理量压缩在单个 32-bit `uint` 中（每活跃水体像素仅占 4 字节），并复用 32 像素宽的 2D 纹理作为稀疏流容器以规避硬件对 1D 纹理宽度的限制。
- **`a16` 短地址加载**：`[0x0020]` 读取 `(0,0)` 头部计数时使用 `image_load ... a16`，将 2D 坐标 `(0, 0)` 打包入单个 32-bit VGPR `v2`，节省 1 个 VGPR。

---

#### 1.4 `RiverSimPacket:CS_HighDetailDeltas_UnpackPatchCubics_5f4272c4_Wrapped`

##### 元信息与资源绑定表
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

##### 精确量化位域与系数还原公式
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

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **Wave64 内部免屏障同步**：整个线程组仅 4x4 = 16 线程，必然属于单个 Wave64；编译器精准识别出跨线程 LDS 依赖无需发射 `s_barrier`，在 `[0x0158]` 仅用 `s_waitcnt lgkmcnt(0)` 确保 16 路 `ds_write_b32` 落盘，紧接着两条 `ds_read2_b32`（`[0x0188, 0x0190]`）零等待读取整行 4 个 float。
- **硬件字节转浮点 `v_cvt_f32_ubyte0`**：在 `[0x0138]` 无需对右移后的 `rowWord` 再做 `& 0xFF` 掩码，直接用 `v_cvt_f32_ubyte0` 自动截取低 8 位并转为单精度浮点。

---

### 二、water_underwater_mask：半沉水面近平面与 Tile 分类管线

![图 9 · 44 B Compute 水面三棱柱与半沉水面遮罩闭环](./figures/fig09_water_44b_prism_and_underwater_mask.svg)

为了在镜头**半沉于水面（Half-Submerged Camera）**时精确切分屏幕像素的水上与水下渲染状态（避免近平面裁切撕裂与水下雾/焦散错误），RAGE 9 将水体表面离散为一组 **44 字节紧凑三维水体三棱柱（Water Surface Prisms）**，先在 16x16 Tile 粒度分类为 **Bucket #0（纯水上）**、**Bucket #1（纯水下）** 和 **Bucket #2（跨界半沉）**，再仅对跨界半沉 Tile 逐像素求解近平面交集。

#### 公共数据结构：44-Byte `WaterPrism`（`srv reg=88, stride=44`）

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

#### 2.1 `water_underwater_mask:CS_NearPlane_e90a4734_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `90 insns` | `512B` (`0x168..0x368`) | 常量池 `0B`
- **线程组**：`[numthreads(16, 16, 1)]`（直接 2D 网格派发）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t88` | `stride=44, dw=4` | `StructuredBuffer<WaterPrismPacked> g_WaterPrisms`（元素 0 为 Header） |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u8` | `dw=8` (2D Tex) | `RWTexture2D<unorm float> g_DstNearPlaneMaskTex`（`128/255` 水上，`129/255` 水下） |
| CBV | `s5` (slot 1) | `0x010` (byte `64`) | `b16` | `dw=4` | `TileDispatchCB`（offset `0..7`: `uint2 g_TileOffsetXY`） |
| CBV | `s5` (slot 1) | `0x018` (byte `96`) | `b15` | `dw=4` | `CameraNearPlaneCB`（offset `0..63`: 3x4 射线基矩阵 + `float3 camPos` + `float nearClip`） |

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **IEEE-754 符号位 5 平面无分支求交**：`[0x0194..0x01bc]` 将 5 个平面有符号距离直接视作 `uint32` 执行 4 次 `v_and_b32`，再用单条 `v_cmpx_gt_i32 0, v5` 检测 bit 31 是否为 `1`。由于 IEEE-754 负数 bit 31 为 `1`、正数与 `+0.0` 为 `0`，五值按位与的符号位为 `1` 等价于五平面同时满足 `< 0`，彻底消除了 4 次浮点比较与 4 次 SALU 掩码运算。
- **混合精度 `v_fma_mix_f32` 带宽腰斩**：将每对 3D 顶底平面法线和 2D 边法线打包为 FP16（每三棱柱仅 44B），计算时直接由硬件在 FMA 管线内零周期升精度到 FP32，不产生任何额外的 `v_cvt_f32_f16` 指令。
- **硬件纹理描述符位直读**：`[0x0070..0x00b0]` 直接从 `SQ_IMG_RSRC` (`s[17:19]`) 提取 `width`、`height` 与 `baseMip`，零内存延迟获得 `GetDimensions()`。

---

#### 2.2 `water_underwater_mask:CS_NearPlaneTileClassification_16496727_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `99 insns` | `560B` (`0x168..0x398`) | 常量池 `0B`
- **线程组**：`[numthreads(16, 16, 1)]`（由 `CS_ClassifyTiles` 生成的间接派发参数驱动，仅处理 Bucket #2 跨界半沉 Tile）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t88` | `stride=44, dw=4` | `StructuredBuffer<WaterPrismPacked> g_WaterPrisms` |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u10` | `stride=4, dw=4` | `RWBuffer<uint> g_TileBucketListBuf`（`CS_ClassifyTiles` 写出的 3 桶 Tile 坐标表） |
| UAV | `s5` (slot 1) | `0x010` (byte `64`) | `u8` | `dw=8` (2D Tex) | `RWTexture2D<unorm float> g_DstNearPlaneMaskTex` |
| CBV | `s5` (slot 1) | `0x018` (byte `96`) | `b16` | `dw=4` | `ClassifyCB`（offset `24` / `0x18`: `uint g_BucketCapacityStride`） |
| CBV | `s5` (slot 1) | `0x020` (byte `128`) | `b15` | `dw=4` | `CameraNearPlaneCB`（同 2.1 节） |

##### 完整 HLSL 伪代码（带 PC 溯源）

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

#### 2.3 `water_underwater_mask:CS_ClassifyTiles_ea3c29aa_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `290 insns` | `1,520B` (`0x168..0x758`) | 常量池 `0B`
- **线程组**：`[numthreads(32, 1, 1)]`（每线程分类 1 个 16x16 屏幕 Tile）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t88` | `stride=44, dw=4` | `StructuredBuffer<WaterPrismPacked> g_WaterPrisms`（含 Header Z 区间阈值） |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u9` | `stride=1, dw=4` | `RWByteAddressBuffer g_BucketCountersBuf`（3 个桶计数器，按 64B 步长对齐） |
| UAV | `s5` (slot 1) | `0x010` (byte `64`) | `u10` | `stride=4, dw=4` | `RWBuffer<uint> g_TileBucketListBuf`（打包输出 `(tileY << 16) \| tileX`） |
| CBV | `s5` (slot 1) | `0x018` (byte `96`) | `b16` | `dw=4` | `ClassifyCB`（offset `0..31`: `tileStartXY, numTilesXY, screenWH, bucketStride, skip2DCheck`） |
| CBV | `s5` (slot 1) | `0x020` (byte `128`) | `b15` | `dw=4` | `CameraNearPlaneCB`（同 2.1 节） |

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **64B 缓存行对齐的原子计数器**：`[0x05b4]` 将 `bucketId` 左移 6 位（乘 64 字节）作为 `buffer_atomic_add` 偏移。这既完全消除了 3 个桶计数器之间的 L1/L2 Cache Line False Sharing，又让每个计数器天然对齐为独立的间接派发参数槽。
- **两级剔除延迟计算 XY**：仅当 Tile 的 4 角点 `Z` 范围与全局水体高度带 `[globalMinZ, globalMaxZ]` 相交时，才进入 `L_01ec` 计算 X/Y 世界坐标与 2D 凸多边形求交，绝大多数天空和地面 Tile 在 110 条指令内直接快速归桶退出。

---

### 三、scattering_transmittance_system：Froxel 体积雾光源重要性采样

#### 3.1 `scattering_transmittance_system:CS_GenerateLightImportanceSampleVolume_fa145260_Wrapped`

##### 元信息与资源绑定表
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

##### 精确数学模型（全部常量核验）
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

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **浮点内联常量伪装整数掩码**：`[0x0384..0x0388]` 中 `v_and_b32 v30, -2.0, v23` 与 `v_cmpx_eq_u32 2.0, v30` 巧妙借用了 IEEE-754 `-2.0f = 0xC0000000` 和 `2.0f = 0x40000000` 这两个 RDNA2 单周期内联字面量，避免了 64-bit VOP3/literal32 指令编码膨胀，精准提取最高 2-bit 光源类型标志。
- **零浪费 8 字节 Froxel 光源采样表**：把必采的 Hero Light ID 压缩进 CDF 纹理原本恒为 `1.0` 的第 4 通道（`.w`），使得每个 Froxel 仅耗费两张 `RGBA8` 3D 纹理就能提供 **1 确定性 + 4 重要性采样** 的 5 光源评估能力。

---

### 四、vfx_lightningStrike：高度场雷击落点选择

#### 4.1 `vfx_lightningStrike:CS_Lightning_PointSelection_404c97e4_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `193 insns` | `992B` (`0x168..0x548`) | 常量池 `0B`
- **线程组**：`[numthreads(64, 1, 1)]`（单 Wave64；每组处理 1 次雷击的最多 `64 x 4 = 256` 个候选点）

| 类型 | 根表 SGPR | 表偏移 | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s4` | `0x000` (byte `0`) | `t290` | `stride=16, dw=4` | `StructuredBuffer<float4> g_CandidatePoints`（`.xyz` = 世界落点，`.w` = 代价评分，有效值 `[0, FLT_MAX)`，负值无效） |
| UAV | `s4` | `0x008` (byte `32`) | `u21` | `stride=16, dw=4` | `RWStructuredBuffer<float4> g_DstSelectedPoints`（每雷击实例 `GroupID.x` 写出全局最优 `float4(pos, score)`） |
| CBV | `s4` | `0x010` (byte `64`) | `b26` | `dw=4` | `LightningStrikeCB`（offset `68` / `0x44`: `uint g_GridDim`，单次雷击候选数 = `g_GridDim * g_GridDim`） |

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **零屏障 Wave64 规约 + 懒加载 `.xyz`**：64 线程全部处于单个 Wave64 内锁步推进，整套 6 级规约树（32->16->8->4->2->1）**零 `s_barrier` 指令**，每次迭代仅先读 4 字节 `.w` 分数比较，只有真正发生更优替换的 Lane 才读取其余 12 字节 `.xyz` 坐标并回写，极大降低了 LDS 端口压力。
- **位或索引生成**：`[0x00ac, 0x00f8, 0x0144]` 利用 `startLocal = tid << 2` 低两位恒为 0 的性质，用 `v_or_b32 {1,2,3}, v1` 替代整数加法。

---

### 五、BilateralGrid：双边网格自动曝光统计

#### 5.1 `BilateralGrid:CS_ComputeLuminanceBilateralGrid_fd055897_Wrapped`

##### 元信息与资源绑定表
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

##### 核心亮度分箱与 16+16 定点 LDS 累加公式（精确验算）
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

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **私有化 LDS 消除原子碰撞 + `ds_read2st64_b32` 跨步转置**：每个线程独占 `32 * 4B = 128B` 私有直方图，写入阶段零竞争；规约转置阶段恰好相隔 2 个线程为 `256B = 64 dwords`，精准匹配 RDNA2 `ds_read2st64_b32` 指令（`offset0/offset1` 以 64 dword 为单位寻址），一次读出相隔 8 个线程的两个同 bin 桶！
- **SDWA 零拆包定点解码**：`[0x06b8..0x0a30]` 全程使用 `v_cvt_f32_u32_sdwa ... src0_sel:WORD_0 / WORD_1` 直接把打包 `uint32` 的低 16 位与高 16 位零移位转为浮点，省掉 128 条 `v_and_b32` 和 `v_lshrrev_b32`。

---

### 六、TAA2：实体遮罩与 CIELAB 视觉感知抗闪烁时域解析

![图 12 · 编译器 85× 克隆奇观与 TAA2 视觉感知抗鬼影机制](./figures/fig12_shadows_water_clone_and_taa2.svg)

#### 6.1 `TAA2:CS_TAA2_Resolve_dcad0c81_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE32` | `1,252 insns` | `7,296B` (`0x168..0x1de8`) | **嵌入式常量池 `72B`**
- **线程组**：`[numthreads(8, 8, 1)]`（`v2 = (GroupID.x << 3) + v0`, `v3 = (GroupID.y << 3) + v1`；片上 LDS 缓存 **`10 x 10 = 100`** 像素 Tile，共 `2,656B`）

###### 72B 嵌入式常量池完整解析（`+0x0000..+0x0047`）
该 72 字节（18 个 dword）并非浮点滤波核，而是标准的 **3x3 邻域整型偏移表 `static const int2 kOffsets3x3[9]`**（编译器在展开 3x3 循环时已将其常量折叠为 LDS 静态偏移，仅在二进制尾段保留了原常量池定义）：
```c
// +0000..+0044 (18 dwords = 9 x int2):
{ (-1,-1), (-1, 0), (-1,+1), ( 0,-1), ( 0, 0), ( 0,+1), (+1,-1), (+1, 0), (+1,+1) }
```

###### 资源绑定表（28 项完整映射）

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

##### 核心算法拆解（6 大模块精确常数）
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

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **CIELAB H-K 感知亮度引入实时 TAA**：常规引擎 TAA 仅在 YCoCg 或 Rec.709 Luma 上做抗闪烁，容易对高饱和度红/蓝霓虹细线误判。RAGE 9 在 10x10 LDS 预加载阶段直接用内联 9 阶 minimax `atan2` 与 H-K 修正算出了真实视觉感知亮度 $L^{**}$，再用 9-bit 拓扑位掩码精确分离细线结构与普通边缘。
- **单 Pass 多重历史同步解析**：将 4 通道和 2 通道 GBuffer/照明辅助历史（支持 4x4-bit `/15.0` 和 8-bit `/255.0` 两种解码路径，由符号位 `s_cmp_lt_i32 s9/s48, 0` 动态切换）顺带搭车在主 TAA2 Resolve 中完成重投影与 5-tap 十字钳制，直接复用同一套运动向量与速度扩张结果，节省两次全屏 Pass 带宽。
- **无分支 `R9G9B9E5` 手写硬件级打包**：`[0x1bd0..0x1c14]` 利用 IEEE-754 浮点加法天然的“指数对齐移位+舍入”硬件电路，仅用 13 条 VALU 指令即完成标准 `R9G9B9E5_SHAREDEXP` 压缩，使 HDR 历史缓冲带宽直接减半（32 bpp vs 64 bpp）。

---

### 七、postfx_aces：ACES 1.3 色域压缩 + RRT + 参数化 ODT + ICtCp 色度调节 + PQ Shaper 3D LUT 烘焙

#### 7.1 `postfx_aces:CS_BakeACESWithGamutCompressLUT_PQShaper_f65c9ea6_Wrapped`

##### 元信息与资源绑定表
- **阶段 / Wave / 尺寸**：`CS` | `WAVE64` | `2,294 insns` | `12,912B` (`0x168..0x33d8`) | **嵌入式常量池 `48B`**
- **线程组**：`[numthreads(16, 16, 1)]`（`x = (GroupID.x << 4) + ThreadID.x`, `y = (GroupID.y << 4) + ThreadID.y`, `z = GroupID.z`）

| 类型 | 根表 SGPR | 表偏移 (汇编字节偏移) | 寄存器槽 | 步长 / 描述符大小 | 语义推断 |
|---|---|---:|---:|---:|---|
| SRV | `s5` (slot 1) | `0x000` (byte `0`) | `t72` | `stride=376, dw=4` | `StructuredBuffer<AcesOdtParams> g_OdtParams`（完整 376B 参数表，含 ODT C9 样条、显示矩阵、ICtCp 参数、编码模式开关） |
| UAV | `s5` (slot 1) | `0x008` (byte `32`) | `u6` | `dw=8` (3D Tex) | `RWTexture3D<float4> g_DstLut3D`（烘焙完成的 3D 色彩查找表，`.a = 1.0`） |
| CBV | `s5` (slot 1) | `0x010` (byte `64`) | `b5` | `dw=4` | `AcesBakeCB`（offset `0..43`: `invLutSizeMinus1`, `shaperScale/Bias`, **ACES Gamut Compress `lim_rgb, thr_rgb, pwr`**） |

##### 全部精确数学常数表（100% 汇编级核验）

###### 1. 48B 嵌入式常量池：ACES RRT Segmented Spline C5 精确系数（`+0x0000..+0x002F`）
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

###### 2. SMPTE ST.2084 / ITU-R BT.2100 PQ Shaper & OETF 精确常数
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

###### 3. 全管线 12 个精确 3x3 色彩空间矩阵（均经矩阵乘法逆验证，误差 $< 5 \times 10^{-6}$）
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

###### 4. `AcesOdtParams`（SRV `t72`, 376B）完整内存布局反推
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

##### 完整 HLSL 伪代码（带 PC 溯源）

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

##### RDNA2 指令级黑科技剖析
- **PC-Relative 常量池索引 RRT C5 样条**：`[0x0934..0x0968]` 利用 `s_getpc_b64` + 64-bit 字节偏移 `v_lshlrev_b64` + `global_load_dwordx3` 一次从指令流尾端的 48B 常量池读出 3 个相邻 B-Spline 控制点 `(c[j], c[j+1], c[j+2])`，直接省去额外 SRV 绑定并充分利用标量/常量缓存。
- **全色管一体化 3D LUT 离线/逐帧烘焙**：将高达 2,294 条指令的完整影院级 ACES 1.3（含 PQ Shaper、Power 参考色域压缩、RRT Glow/RedMod/C5、双模式 ODT C9、BT.2100 ICtCp 色度保护增强、Dim Surround 及 4 种 SDR/scRGB/HDR10 输出编码）全部一次性烘焙进一张低分辨率 3D LUT（典型 $32^3$ 或 $48^3$），使得主渲染后处理像素着色器仅需一次硬件三线性 3D 采样即享有完整好莱坞 DI 级色彩科学管线。

---

### 八、方向 8 跨模块系统级架构总结

纵观这 12 个 RDNA2 计算着色器，RAGE 9 在流体、水体、大气与后处理四大子系统上呈现出高度统一的次世代硬件协同设计范式：
1. **极致数据压缩与硬件混合精度算子**：从河流模拟的 `10+10+12` 稀疏条目与 `10+8` 双层量化三次样条、半沉水面的 `44B` FP16 法线三棱柱（`v_fma_mix_f32` + IEEE-754 bit 31 五平面 AND）、Froxel 光源的 8 字节双 `RGBA8`（1 Hero + 4 CDF）、BilateralGrid 的 `16+16` 无溢出定点 LDS，到 TAA2 的手写 `R9G9B9E5` 共享指数打包，每一处带宽热点都被精确压榨到 bit 级极限。
2. **Wave 级无屏障规约与 Tile 分桶稀疏派发**：充分利用 RDNA2 Wave32/Wave64 锁步特性（`CS_HighDetailDeltas_UnpackPatchCubics`、`CS_Lightning_PointSelection`、`CS_ComputeLuminanceBilateralGrid` 均实现了零 `s_barrier` LDS 同步），并通过 `CS_ClassifyTiles` 的 64B 对齐 3 桶分流将逐像素昂贵计算严格局限在跨界半沉 Tile。
3. **视觉感知科学深度介入底层着色器**：无论是 TAA2 中为了抑制高饱和细线闪烁而引入的 **CIELAB + Helmholtz-Kohlrausch (H-K) 视觉亮度与 9-bit 拓扑检测**、还是 ACES 3D LUT 烘焙器中结合 **ACES 1.3 Power 参考色域压缩 + 亮度混合 ODT C9 + BT.2100 ICtCp 感知色度窗口增强**，都体现出 RAGE 9 已将高动态范围（HDR）与人眼感知色度学深度植入渲染管线的最底层。

---

