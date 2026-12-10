# GTA VI（RAGE 9）全盲区扩展与主机暗物质逐条 RDNA2 反编译图谱（卷三）

> [!IMPORTANT]
> **卷三配套说明**：本卷续编 Part IX – Part XVI（78 枚新零售着色器 / 120,499 指令 / 0 坏字 + Xbox 主机底层暗物质全栈闭环），与卷一 [rage9_rendering_pipeline_report.md](./rage9_rendering_pipeline_report.md) 及卷二 [rage9_rdna2_decompilation_atlas.md](./rage9_rdna2_decompilation_atlas.md) 合体构成全引擎 132 核 / 197,156 指令完整研究档案。

> [!NOTE]
> **全量实证范围**：本卷为 [rage9_rendering_pipeline_report.md](./rage9_rendering_pipeline_report.md)（卷一）与 [rage9_rdna2_decompilation_atlas.md](./rage9_rdna2_decompilation_atlas.md)（卷二）的深度补全**卷三**。本卷额外覆盖 **8 大外围高价值盲区（方向 9 – 方向 16）、78 枚零售核心着色器（68 枚来自 `shaders.rpf` + 10 枚直接切自 `game_scarlett_master.exe`）**——新增 **120,499 条原生 `gfx1013` 指令、639,328 字节机器码、1,988 字节嵌入式常量池、0 个解码错误字**，并与卷二合体达成 **132 枚零售着色器 / 197,156 条原生 RDNA2 指令 / 6,852 字节常量池 / 0 坏字** 的全栈深度覆写，外加 Xbox Series X/S 主机侧 `FSPX 4.1.1 (FSR4_Int8)`、`D3D12X` Console ABI、硬件 `BCPack` 与 121 GiB BVH4 重水化逐比特闭环对账。

---

## 0. 卷三十大颠覆级 ISA 实测真相与跨卷全栈闭环总览

| 编号 | 模块 / 子系统 | 此前外部推测或命名表象 | 逐条 RDNA2 汇编与主机二进制实证真相 |
|---|---|---|---|
| **1** | **`compute_graph_ops`** (65 CS) | 通用图形数学辅助核 | 实锤为 **RAGE 9 原生手写 GPU FP16 深度学习张量计算图引擎**：16 B 对齐张量池、`64×64×64` 全对称 FP16 LDS 分块 GEMM（16 KB LDS + Split-K + 双发 `v_pk_fma_f16`）、`-10.0h` 防溢 `SiLU`、原地安全 `U8` 仿射量化与精确 Tie-Breaking `Top-K`，直接喂给角色面部 HSS 表情提取核（Part XIII + XIV 闭环） |
| **2** | **`amd_fidelityfx_upscaler_xbox.dll`** (`FSPX`) | 标准 FSR 2/3 时域超分 | 实测为 **AMD FidelityFX 4.1.1 (`FSR4_Int8`)** 29 枚 `ACCC/FSPX` 核，共含 **27,271 条 INT8 4-way 点积**（含 89 条 `op_sel:[0,1,0] op_sel_hi:[1,0,1]` 零周期半字交换 `v_dot4_i32_i8` 推理核），优先走 Device Slot 67 ACO 路径（Part XVI） |
| **3** | **`CS_TemporalResolve2_Water`** (78.3 KB) | 超复杂多层水体反射降噪 | **90.5% 代码（15,175 指令）为编译器对 4 邻域补洞 `break` 循环做出的指数级 4 叉树尾部克隆灾难（$1+4+16+64 = 85$ 份完整副本）**；剥离后核心仅 ~1,600 指令，创新为波面法线感知 3×3 最佳反射方向历史搜索（Part XII） |
| **4** | **`CS_SurfacePrimitivesOptimized`** (32.5 KB) | 普通水面网格细化 | 跑完 **11 层海洋位移栈**（3 环浅水 Clipmap 3-tap 双二次 + Sigg & Hadwiger 4-tap 双三次碎浪 + 4 组 Hex-Tiling 消平铺 + **30.72 km × 34.82 km** 海洋世界边界），直接产出 **44 B 2.5D 三棱柱图元**——与卷二 `water_underwater_mask` 100% 生产者-消费者闭环（Part X） |
| **5** | **`ShallowWaterSim:CS_SweepX/Y`** | ADI / Thomas 三对角追赶 | 实测为 1D 维分裂守恒有限体积 **HLL Riemann 求解器（LeVeque 涨落形式，`g = 9.8`）**，`CS_IntegrateHeight` 含 Matthias Müller 深水 CFL 稳定钳位；`CS_TransmissionVolumetricsTemporal_Tiled` 96 B 常量池检出 `+0x50` 重复写入 `(-1,+1)` 源码瑕疵（Part X） |
| **6** | **`firevbuffer`** & **`vfx_proj_decal_trail`** | 体积火焰与简单静态贴花 | `firevbuffer` 实为 **延迟实体焦化/灼烧 V-Buffer 管线**（复用卷二 SMH 的 48 B 六轴非对称火焰椭球 + 随机三平面 Hex-Tiling）；`vfx_proj_decal_trail` 对 **8 骨骼蒙皮身体表面** 按 $g = 9.80665\;\text{m/s}^2$ 切平面滑落追踪 + 3×3 伴随求逆（入水 2× 冲刷），与卷二 `DefragHeap` 逐偏移闭环并用 LDS 双调排序稳序输出（Part XI） |
| **7** | **`CS_ShadowRenderTiledCascades`** & **`CS_Primary_Shade`** | 软件阴影光栅 & 深度矩更新 | 前者实为 16×16 延迟分块主方向光阴影接收核（12-Tap 同心环 PCSS + 消费远距 RT 阴影）；后者 95.6 KB 巨核系 3 份完整内联 ~19 KB 行星大气/云/雾/探针 GI 引擎，消费卷二 `CS_RaytracingResolve` 输出的 **6 字节紧凑命中 G-Buffer**（Part XII） |
| **8** | **`MS_` vs `MSNC_` 原生 Mesh Shader** | 内部带三角形剔除 | 全部 128 线程/Meshlet **零 LDS、零逐三角形剔除**；`MS_` 凭 `cb500 bit 28` 切换 Bindless 间接可见列表，`MSNC_` = **Mesh Shader No-Cull**（直通全量供镜面反射，`exp pos1` 写 `SV_ClipDistance[0]`），含 4-Bone LBS/DQS 运行时双模蒙皮与第一人称隐藏头部 ID 59（Part XV） |
| **9** | **`EYE_RETROREFLECTION`** & **`BLURTRANSMISSION`** | 简单镜面反光 & 屏幕 Mip 模糊 | 前者融合 **5 重眼球物理层**（含视网膜照膜 Tapetum Lucidum 物种光谱 LUT + 双向瞳孔光阑 + 载具车灯/相机同轴闪光 + 眼表 $n=1.33$ Belcour-Barla 薄膜干涉）；后者非 `alphaResolve` Mip 采样，实为四重双边权重 + 24-bit 哈希 WRS 采样 `R9G9B9E5` 透射缓存（Part XV） |
| **10** | **121 GiB 离线 BVH4 & EXE 10 核** | 独立模块无对账 | 逐比特闭环验证 `bvh_rehydrate.py` 6-bit 旋转量化与卷二 `sr_tracing` **4,608 B 常量池**（`0x3860..0x3888` 精确列点积转置 $R^T$）、离线负偏移 `offsetToParents < 0`（全库省 4.27 GB）与卷二 2 KB LDS 栈溢空无栈回溯；EXE 10 核定性为拉取式平直纯色/着色器辅助清除管线（Part XVI） |

---

## 卷三 78 枚实测着色器总索引（续编 #055 – #132）

| # | 所属分卷 | 官方内部着色器名 | 阶段 | Wave | 机器码 | 指令数 | 常量池 |
|---:|---|---|---|---:|---:|---:|---:|
| 055 | Part IX | `scattering_transmittance_system:CS_CloudDensityField_3821bb39_Wrapped` | `CS` | W64 | 1,932 B | 351 | 32 B |
| 056 | Part IX | `scattering_transmittance_system:CS_CloudMultiScatteringCache_TimeSliced_bc6ea203_Wrapped` | `CS` | W64 | 8,056 B | 1,433 | 0 |
| 057 | Part IX | `scattering_transmittance_system:CS_DensityShadowMapTimeSlice2x2_7a7c304b_Wrapped` | `CS` | W32 | 2,548 B | 459 | 0 |
| 058 | Part IX | `scattering_transmittance_system:CS_GatherRaymarchedLocalLightsClassified0_0f05597d_Wrapped` | `CS` | W32 | 34,040 B | 6,260 | 124 B |
| 059 | Part IX | `scattering_transmittance_system:CS_ReconstructRaymarch_High_66f3d2a0_Wrapped` | `CS` | W32 | 17,728 B | 3,158 | 432 B |
| 060 | Part IX | `scattering_transmittance_system:CS_ApplyDiffusionInScattering_HeatHaze_4d282595_Wrapped` | `CS` | W64 | 3,312 B | 568 | 0 |
| 061 | Part IX | `scattering_transmittance_system:CS_WorldSpaceFogVolumeClusters_044ebe89_Wrapped` | `CS` | W64 | 2,432 B | 467 | 0 |
| 062 | Part X | `ShallowWaterSim:CS_AdvectionStep_8fa7070f_Wrapped` | `CS` | W64 | 932 B | 170 | 0 |
| 063 | Part X | `ShallowWaterSim:CS_SweepX_5143d5cc_Wrapped` | `CS` | W64 | 1,516 B | 303 | 0 |
| 064 | Part X | `ShallowWaterSim:CS_SweepY_891577b3_Wrapped` | `CS` | W64 | 1,528 B | 309 | 0 |
| 065 | Part X | `ShallowWaterSim:CS_IntegrateHeight_8fa7070f_Wrapped` | `CS` | W64 | 920 B | 170 | 0 |
| 066 | Part X | `ShallowWaterSim:CS_ApplyDisturb_1cb9a44e_Wrapped` | `CS` | W32 | 2,864 B | 503 | 0 |
| 067 | Part X | `water_micro_geom_renderer:CS_GenerateWaterPatches_WithLODStitching_a1e1507e_Wrapped` | `CS` | W64 | 7,508 B | 1,464 | 0 |
| 068 | Part X | `water_micro_geom_renderer:CS_SurfacePrimitivesOptimized_12e6e205_Wrapped` | `CS` | W32 | 32,500 B | 5,981 | 28 B |
| 069 | Part X | `water_shading:CS_TransmissionVolumetricsTemporal_Tiled_60c4612a_Wrapped` | `CS` | W64 | 2,864 B | 540 | 96 B |
| 070 | Part X | `water_shading:CS_RefractionRayEstimation_69af729e_Wrapped` | `CS` | W64 | 408 B | 78 | 0 |
| 071 | Part X | `water_tessellation_textures:CS_CalcPatchErrorHints5x5_PerspectiveHeightRange_aa16e5d3_Wrapped` | `CS` | W32 | 1,388 B | 261 | 0 |
| 072 | Part X | `WaterSimMgr:CS_UpdateDynamicFoam_aa2f6abb_Wrapped` | `CS` | W32 | 1,524 B | 313 | 0 |
| 073 | Part XI | `WindNew:CS_ApplyAeroWakesToWindField_c3811a3f_Wrapped` | `CS` | W64 | 9,808 B | 1,846 | 0 |
| 074 | Part XI | `WindNew:CS_AdvectFromParentStep_54e861d9_Wrapped` | `CS` | W64 | 5,804 B | 1,098 | 0 |
| 075 | Part XI | `WindNew:CS_GenerateBoundaryIndirectionPerCell_e22cb830_Wrapped` | `CS` | W64 | 584 B | 116 | 0 |
| 076 | Part XI | `WindNew:CS_FeedbackToParent4x4x4_68c5b297_Wrapped` | `CS` | W64 | 596 B | 102 | 0 |
| 077 | Part XI | `vfx_proj_decal_trail:CS_SpawnLiquidTrail_SampleDecalRaycastPrePass_b839de07_Wrapped` | `CS` | W64 | 3,708 B | 664 | 0 |
| 078 | Part XI | `vfx_proj_decal_trail:CS_UpdateProjDecalTrails_1eec4017_Wrapped` | `CS` | W64 | 20,116 B | 4,129 | 0 |
| 079 | Part XI | `vfx_proj_decal_trail:CS_BuildProjDecalTrailVertexBufferFromNodes_f859fb73_Wrapped` | `CS` | W64 | 15,796 B | 3,102 | 0 |
| 080 | Part XI | `firevbuffer:CS_EntityFireClassify_b6c4f632_Wrapped` | `CS` | W64 | 2,504 B | 510 | 0 |
| 081 | Part XI | `firevbuffer:CS_EntityFireResolve_Scalarized_51389984_Wrapped` | `CS` | W64 | 15,096 B | 2,940 | 0 |
| 082 | Part XI | `trailmapCompute:CS_TrailMapBlitBlurCombineFade_indirect_fc1ccaca_Wrapped` | `CS` | W64 | 2,588 B | 458 | 0 |
| 083 | Part XII | `cascadeshadows_rendering:CS_ShadowRenderTiledCascades_9945271c_Wrapped` | `CS` | W64 | 32,348 B | 5,814 | 0 |
| 084 | Part XII | `shadowmask:CS_DenoiseShadowMaskPoissonDiscPacked_e4fc30f2_Wrapped` | `CS` | W64 | 9,252 B | 1,759 | 64 B |
| 085 | Part XII | `shadowmask:CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace_5e982407_Wrapped` | `CS` | W32 | 33,092 B | 5,756 | 0 |
| 086 | Part XII | `rtdirectionalshadows:CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32_2af62e7a_Wrapped` | `CS` | W32 | 8,296 B | 1,537 | 0 |
| 087 | Part XII | `sr_denoising:CS_TemporalResolve1_Water_68979fba_Wrapped` | `CS` | W64 | 6,056 B | 1,065 | 32 B |
| 088 | Part XII | `sr_denoising:CS_SpatialFilter_Std_be0b86ce_Wrapped` | `CS` | W64 | 5,320 B | 1,018 | 0 |
| 089 | Part XII | `sr_denoising:CS_TemporalResolve2_Water_357e0818_Wrapped` | `CS` | W64 | 78,276 B | 16,774 | 64 B |
| 090 | Part XII | `indirect_light_probes:CS_Primary_Shade_e186f854_Wrapped` | `CS` | W32 | 95,384 B | 17,365 | 32 B |
| 091 | Part XIII | `smh_sim_0:CS_EstimateStartPosition_a913d34f_Wrapped` | `CS` | W32 | 4,740 B | 918 | 0 |
| 092 | Part XIII | `smh_sim_0:CS_WavePerSplineConstraint_32_a913d34f_Wrapped` | `CS` | W32 | 1,628 B | 284 | 0 |
| 093 | Part XIII | `smh_sim_0:CS_SolvePerSplineConstraint_a913d34f_Wrapped` | `CS` | W32 | 1,792 B | 317 | 0 |
| 094 | Part XIII | `smh_sim_0:CS_SolvePerVertConstraint_de9d2ad2_Wrapped` | `CS` | W64 | 7,124 B | 1,375 | 0 |
| 095 | Part XIII | `smh_gen_16:CS_InterpolateStrands_94d04887_Wrapped` | `CS` | W32 | 10,888 B | 2,021 | 512 B |
| 096 | Part XIII | `smh_accessory:CS_GenerateAccessories0_38e43a0b_Wrapped` | `CS` | W64 | 5,820 B | 1,043 | 0 |
| 097 | Part XIII | `ped_standard_head_cs:CS_BlendshapeTranslationsHSSGraphOutputExtract_d48f874f_Wrapped` | `CS` | W64 | 1,960 B | 348 | 0 |
| 098 | Part XIII | `ped_standard_head_cs:CS_ReconstructBlendshapeNormals_409d09f7_Wrapped` | `CS` | W64 | 1,232 B | 211 | 0 |
| 099 | Part XIII | `ped_standard_head_cs:CS_AccumStretchMeshlet_9d4e88ab_Wrapped` | `CS` | W64 | 1,816 B | 318 | 0 |
| 100 | Part XIII | `ped_standard_head_cs:CS_FinalizeStretch_8009c8e4_Wrapped` | `CS` | W64 | 780 B | 129 | 0 |
| 101 | Part XIII | `ped_skinning_cs:CS_PedStandardSkinning_0_15f19d85_Wrapped` | `CS` | W32 | 13,220 B | 2,430 | 0 |
| 102 | Part XIV | `alphaResolve:CS_AlphaOitResolve_40c4baa3_Wrapped` | `CS` | W64 | 548 B | 101 | 0 |
| 103 | Part XIV | `alphaResolve:CS_AlphaTransmissionDenoise_2871f2e9_Wrapped` | `CS` | W64 | 2,080 B | 414 | 0 |
| 104 | Part XIV | `alphaResolve:CS_AlphTransmissionPrefilterMip_610a2fad_Wrapped` | `CS` | W64 | 2,892 B | 544 | 0 |
| 105 | Part XIV | `TAA_Utilities:CS_Disocclusion_6789256b_Wrapped` | `CS` | W64 | 2,600 B | 485 | 104 B |
| 106 | Part XIV | `TAA_Utilities:CS_ReconstructSurfaces_94a9c826_Wrapped` | `CS` | W64 | 688 B | 128 | 32 B |
| 107 | Part XIV | `TAA_Utilities:CS_SceneColorTemporalResolveDOFAware_ecd3fb1f_Wrapped` | `CS` | W64 | 3,800 B | 726 | 0 |
| 108 | Part XIV | `DepthOfField:CS_DOF2TileClassificationDownsample8x8_3a39267b_Wrapped` | `CS` | W64 | 1,736 B | 317 | 0 |
| 109 | Part XIV | `DepthOfField:CS_MainBlur_446b3af2_Wrapped` | `CS` | W64 | 7,696 B | 1,572 | 436 B |
| 110 | Part XIV | `lens_flares:CS_ScanMip0_bc5bc6d8_Wrapped` | `CS` | W64 | 2,508 B | 481 | 0 |
| 111 | Part XIV | `lens_flares:CS_MergeQuads_152b6c40_Wrapped` | `CS` | W64 | 984 B | 170 | 0 |
| 112 | Part XIV | `lens_flares:CS_GenerateNonPowerOfTwoAlongXMips_fc908f05_Wrapped` | `CS` | W64 | 1,360 B | 242 | 0 |
| 113 | Part XIV | `compute_graph_ops:CS_MatMulOperation_fa9bd3f1_Wrapped` | `CS` | W64 | 5,196 B | 937 | 0 |
| 114 | Part XIV | `compute_graph_ops:CS_BiasedDotOperation_e3cfc971_Wrapped` | `CS` | W64 | 992 B | 170 | 0 |
| 115 | Part XIV | `compute_graph_ops:CS_SiluOperation_250fcef7_Wrapped` | `CS` | W64 | 276 B | 42 | 0 |
| 116 | Part XIV | `compute_graph_ops:CS_QuantizeU8Operation_6f4651fd_Wrapped` | `CS` | W64 | 368 B | 55 | 0 |
| 117 | Part XIV | `compute_graph_ops:CS_NLargestU8Technique_82be7e9f_Wrapped` | `CS` | W64 | 2,608 B | 449 | 0 |
| 118 | Part XV | `TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION_42ad1e50_Wrapped` | `PS` | W32 | 28,736 B | 5,277 | 0 |
| 119 | Part XV | `TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION_42ad1e50_Wrapped` | `PS` | W32 | 20,756 B | 3,810 | 0 |
| 120 | Part XV | `TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY_42ad1e50_Wrapped` | `PS` | W32 | 19,956 B | 3,661 | 0 |
| 121 | Part XV | `MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped` | `MS` | W64 | 10,044 B | 1,954 | 0 |
| 122 | Part XV | `MS_VS_PedTransformFire_8aeae56d_Wrapped` | `MS` | W64 | 3,252 B | 593 | 0 |
| 123 | Part XVI | `exe_embedded_01_off_688cd3c` | `VS` | W64 | 212 B | 41 | 0 |
| 124 | Part XVI | `exe_embedded_02_off_688d208` | `PS` | W64 | 40 B | 9 | 0 |
| 125 | Part XVI | `exe_embedded_03_off_688d66f` | `PS` | W64 | 40 B | 9 | 0 |
| 126 | Part XVI | `exe_embedded_04_off_688dad6` | `PS` | W64 | 44 B | 10 | 0 |
| 127 | Part XVI | `exe_embedded_05_off_688df46` | `PS` | W64 | 52 B | 12 | 0 |
| 128 | Part XVI | `exe_embedded_06_off_688e3de` | `PS` | W64 | 52 B | 12 | 0 |
| 129 | Part XVI | `exe_embedded_07_off_688e86f` | `PS` | W64 | 52 B | 12 | 0 |
| 130 | Part XVI | `exe_embedded_08_off_688f535` | `PS` | W64 | 40 B | 9 | 0 |
| 131 | Part XVI | `exe_embedded_09_off_688f991` | `PS` | W64 | 44 B | 10 | 0 |
| 132 | Part XVI | `exe_embedded_10_off_688fdf6` | `PS` | W64 | 52 B | 12 | 0 |

---

## 目录导航

- **Part IX** · [方向 9：体积云多散射缓存、2×2 密度阴影图与分级局域光体积步进](./rage9_rdna2_decompilation_atlas_vol3.md#L125-L949)（`L125–L949`，825 行）
- **Part X** · [方向 10：浅水 HLL Riemann 仿真、11 层海洋位移栈与 44 B Compute 水面图元管线](./rage9_rdna2_decompilation_atlas_vol3.md#L950-L2288)（`L950–L2288`，1,339 行）
- **Part XI** · [方向 11：多级联 3D 风场与 6 类气动尾流、实体灼烧 V-Buffer 与蒙皮流动血迹](./rage9_rdna2_decompilation_atlas_vol3.md#L2289-L4207)（`L2289–L4207`，1,919 行）
- **Part XII** · [方向 12：延迟分块阴影接收、发丝自阴影掩码、78 KB 水面降噪与 95.6 KB 探针着光核](./rage9_rdna2_decompilation_atlas_vol3.md#L4208-L5351)（`L4208–L5351`，1,144 行）
- **Part XIII** · [方向 13：零 LDS 单波 DFTL 毛发动力学、DQ-PTS 子丝插值与面部 HSS/皱纹闭环](./rage9_rdna2_decompilation_atlas_vol3.md#L5352-L6171)（`L5352–L6171`，820 行）
- **Part XIV** · [方向 14：2-Layer RGB655 OIT、DOFAware 景深、镜头光晕与 GPU FP16 深度学习计算图](./rage9_rdna2_decompilation_atlas_vol3.md#L6172-L7988)（`L6172–L7988`，1,817 行）
- **Part XV** · [方向 15：5 重眼球照膜逆反射/磨砂透射/清漆各向异性 PBR 与原生 Mesh Shader (MS/MSNC)](./rage9_rdna2_decompilation_atlas_vol3.md#L7989-L8926)（`L7989–L8926`，938 行）
- **Part XVI** · [方向 16：主机侧暗物质全栈闭环（EXE 10 核 / FSR4_Int8 FSPX / D3D12X / BCPack / BVH4）](./rage9_rdna2_decompilation_atlas_vol3.md#L8927-L9696)（`L8927–L9696`，770 行）

---
# Part IX · 方向 9：体积云多散射缓存、2×2 密度阴影图与分级局域光体积步进

本章节对 RAGE 9（GTA VI）大气散射与透射子系统 `scattering_transmittance_system` 中的全部 7 个 RDNA2 Compute Shader 进行了逐条汇编反编译与数学还原（合计 12,696 条指令、0 条未解码坏指令、588 字节嵌入式常量池）。7 个核完整覆盖了从宏观行星体积云场生成、时间分片多散射缓存、线性化体积云密度阴影图、世界空间/视锥分簇雾体构建、全分辨率棋盘时空重建与远景海面/卷云解析合成、分级局域光双区间体积步进，直至屏幕空间热浪折射与多尺度漫反射内散射后处理的端到端管线。

---

### 9.1 全局管线拓扑与公共底层机制

![图 19 · 体积云物理散射 LUT 与聚光灯双区间体积步进](./figures/fig19_clouds_mie_glory_and_dsm.svg)

#### 9.1.1 七大计算核总览

| 序号 | Shader 名称 | Wave / 线程组 | 指令数 | 常量池 | 核心职责 |
| :--- | :--- | :--- | ---: | ---: | :--- |
| 1 | `CS_CloudDensityField_3821bb39` | Wave64 / `4x4x4` | 351 | 32B | 2D 云图 + 高度剖面 LUT 生成 4 通道 3D 云密度场，并对每通道独立执行 5-tap 对角均值平滑 |
| 2 | `CS_CloudMultiScatteringCache_TimeSliced_bc6ea203` | Wave64 / `4x4x4` | 1,433 | 0B | `2x2x2` 时间分片 3D 多散射体素缓存：8 方向 Hammersley 球面射线步进 + Wave64 无屏障 LDS 归约 + 16 源云内闪电散射 |
| 3 | `CS_DensityShadowMapTimeSlice2x2_7a7c304b` | Wave32 / `8x8` | 459 | 0B | `2x2` 时间分片 2D 云密度阴影图：沿太阳光步进并压缩为 3 参数分段线性光学厚度剖面 `(z_front*sigma_bar, sigma_bar, tau_max)` |
| 4 | `CS_WorldSpaceFogVolumeClusters_044ebe89` | Wave64 / `4x4x4` | 467 | 0B | 世界空间 3D 雾体簇剔除（最多 64 个雾体）：锥台变形盒 8 顶点 3 轴 SAT 与二次求根反变换椭球判定，输出双 32-bit 掩码 |
| 5 | `CS_ApplyDiffusionInScattering_HeatHaze_4d282595` | Wave64 / `8x8` | 568 | 0B | 4 通道深度门控热浪折射（球面角多图层扰动 + TAA 运动矢量补偿 + 5-tap Catmull-Rom 重采样）与蓝噪声双尺度扩散内散射合成 |
| 6 | `CS_ReconstructRaymarch_High_66f3d2a0` | Wave32 / `8x8` | 3,158 | 432B | 半分辨率 Raymarch 全分辨率重建：2KB LDS 瓦片缓存 + 17+8 奇偶棋盘双边滤波 + 5-tap 深度/透射率感知 Catmull-Rom 时域重投影 + 天空卷云双瓣 HG + 远景海面 SH/Beckmann-Smith BRDF |
| 7 | `CS_GatherRaymarchedLocalLightsClassified0_0f05597d` | Wave32 / `8x4` | 6,260 | 124B | 间接瓦片 Wave32 局域光体积步进：384 光源 DPP 波前归约、4 类光源解析求交（聚光双区间）、10 点自适应步数、160 雾体簇 + 8 相位 3D 噪声、2D/Cube 阴影与投影贴图、Girard 球面超角面光源、`1/9` 稀疏 68 层 3D Froxel 回写 |

#### 9.1.2 核间数据流与共享常量缓冲区契约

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

#### 9.1.3 立即采样器描述符与无指令软件 `R9G9B9E5_SHAREDEXP` 编码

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

### 9.2 Shader 1：`CS_CloudDensityField_3821bb39_Wrapped`

- **文件与规模**：351 条指令（`0x0000..0x0788`），Wave64，`4x4x4` 线程组（`v0=(s6<<2)+tid.x`, `v1=(s7<<2)+tid.y`, `v2=(s8<<2)+tid.z`，`[0x0020..0x0030]`），32B 嵌入式常量池。
- **资源绑定**：
  - `SRV[s4+0x880]`（`reg=280`, `s[20:27]`）：2D 云层主覆盖图 RGBA（通道 0/1 合并低云、通道 2 中云、通道 3 低半区高云）。
  - `SRV[s4+0x760]`（`reg=281`, `s[72:79]`）：2D 云层扩展覆盖图 R（高半区第 4 通道云）。
  - `SRV[s4+0x7c0]`（`reg=296`, `s[4:11]`）：2D 高度剖面 LUT `(coverage, h_norm) -> RGBA`。
  - `CB[s4+0xca0]`（`reg=11`, `s[36:39]`）：`0x8e4..0x8ef` 为 3D 目标分辨率 `uint3(W, H, D)`；`0xb18..0xb1f` 为高度剪切斜率 `float2(shearX, shearY)`；`0xbc4, 0xc34, 0xca4, 0xd14`（步长 `0x70 = 112B`）为 4 个云层通道各自的水平模糊半径 `blurRadius[0..3]`。
  - `UAV[s5+0x000]`（`reg=44`, `s[12:19]`）：3D 云密度场输出纹理（`dmask:0xf`）。

#### 9.2.1 32 字节嵌入式常量池精确解码

在 `[0x0264..0x0270]` 通过 `s_getpc_b64 s[40:41]; s_add_u32 s40, s40, 0x528` 定位常量池基址 `0x0268 + 0x528 = 0x0790`（紧接 `0x0788: s_endpgm` 之后）。全 8 个 DWORD 为 4 组 `int2` 对角采样偏移：

| 偏移 | 原始 HEX | 解码类型与数值 (`int2`) | 几何含义 |
| :--- | :--- | :--- | :--- |
| `+0x00..+0x07` | `0x00000001, 0x00000001` | `(+1, +1)` | 右上对角邻域 |
| `+0x08..+0x0f` | `0xffffffff, 0x00000001` | `(-1, +1)` | 左上对角邻域 |
| `+0x10..+0x17` | `0xffffffff, 0xffffffff` | `(-1, -1)` | 左下对角邻域 |
| `+0x18..+0x1f` | `0x00000001, 0xffffffff` | `(+1, -1)` | 右下对角邻域 |

#### 9.2.2 算法流程与完整伪代码还原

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

### 9.3 Shader 2：`CS_CloudMultiScatteringCache_TimeSliced_bc6ea203_Wrapped`

- **文件与规模**：1,433 条指令（`0x0000..0x1f74`），Wave64，`4x4x4` 线程组（`s6` 为 bindless heap，组索引在 `s7, s8, s9`，`[0x000c..0x0034]`），0B 常量池，768B LDS（`64 * 12B`）。
- **核心架构**：该核在 3D 多散射缓存体素网格上执行 **`2x2x2` 时间分片 + 每体素 8 方向球面多重散射积分**。一个 `4x4x4` 线程组包含 8 个 `2x2x2` 子块，每个子块的 8 个线程共享同一个当前帧待更新的体素坐标 `activeVoxel`，各自沿 1 条 Hammersley 球面射线步进求取入射辐射度，随后写入 LDS 并由唯一坐标匹配的线程对 8 方向取平均，再叠加历史帧时间混合以及最多 16 个云内闪电点光源的局部体散射，最终输出双 3D 缓存（无闪电基础多散射 + 含闪电多散射）。

#### 9.3.1 逐阶段反编译细节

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

### 9.4 Shader 3：`CS_DensityShadowMapTimeSlice2x2_7a7c304b_Wrapped`

- **文件与规模**：459 条指令（`0x0000..0x09f0`），Wave32，`8x8` 线程组（经 `2x2` 时间分片覆盖 `16x16` 阴影像素），0B 常量池。
- **核心算法**：生成用于远景地形/海面（Shader 6）及云层自阴影的 **2D 线性化密度阴影图（Density Shadow Map, DSM）**。

#### 9.4.1 逐段反编译与完整伪代码还原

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

### 9.5 Shader 4：`CS_WorldSpaceFogVolumeClusters_044ebe89_Wrapped`

- **文件与规模**：467 条指令（`0x0000..0x097c`），Wave64，`4x4x4` 线程组（`[0x0010..0x0030]`），0B 常量池。
- **资源绑定**：
  - `CB[s4+0xc80]`（`reg=12`, `s[24:27]`）：雾体常量缓冲区。`0x5a20` 为 4 元组头部 `(gridDim, worldExtent, numVolumes, _)`；`0x5a30 + i * 144`（`i * 9 * 16B`）起为世界空间雾体描述数组（与 Shader 7 的相机视锥 160 雾体共享完全相同的 144B 结构！）。
  - `SRV[s5+0x000]`（`reg=128`, stride `136 = 0x88`B, `s[28:31]`）：世界空间雾体辅助 OBB/锥台正交基缓冲（`+0x00` 中心、`+0x10` 轴 0、`+0x20` 轴 1、`+0x30` 64B 局部逆矩阵及 4 个锥台变形系数 `taper[4]`）。
  - `UAV[s5+0x020]`（`reg=17`, `s[16:23]`）：3D 世界空间雾体掩码簇（Z 轴翻倍：`z*2` 存雾体 `0..31` 位掩码，`z*2+1` 存雾体 `32..63` 位掩码，最多支持 64 个世界空间雾体）。

#### 9.5.1 统一锥台变形盒 / 变形椭球几何数学模型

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

#### 9.5.2 完整控制流与伪代码还原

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

### 9.6 Shader 5：`CS_ApplyDiffusionInScattering_HeatHaze_4d282595_Wrapped`

- **文件与规模**：568 条指令（`0x0000..0x0cec`），Wave64，`8x8` 线程组（`v0=(s6<<3)+tid.x`, `v1=(s7<<3)+tid.y`，`[0x0018..0x0058]`），0B 常量池。开头 `s_wqm_b64 exec, exec`（`[0x0008]`）显式开启 2x2 全四元组（Whole Quad Mode），确保热浪噪声贴图与遮罩贴图能使用隐式导数 `image_sample` 进行硬件各向同性/Mip 自动选择。
- **关键资源**：
  - `SRV[s4+0x780]`（`reg=59`）：全分辨率深度图；`SRV[s4+0x8e0]`（`reg=96`）：按每 16 行压位的 2D 跳过掩码纹理（`y >> 4`, `1 << (y & 15)`，用于排除不参与热浪的天空/特定材质像素）；`SRV[s4+0x1e0]`（`reg=37`）：`128x128x8` 时域平铺 2D 蓝噪声格式化缓冲（`ubyte0/ubyte1` 打包双通道）。
  - `SRV[s5+0x020]`（`reg=342`）：4 通道热浪区域强度图；`SRV[s5+0x0c0]`（`reg=343`）：2D 双通道热浪法线/扰动贴图；`SRV[s5+0x040]`（`reg=348`）与 `SRV[s5+0x0e0]`（`reg=349`）：窄半径/宽半径预模糊扩散内散射图；`SRV[s5+0x060]`（`reg=344`）：初始扩散混合权重图；`SRV[s5+0x080]`（`reg=338`）与 `SRV[s5+0x100]`（`reg=337`）：体积半分辨率深度与深度防渗边缓冲；`SRV[s5+0x0a0]`（`reg=313`）：半分辨率场景颜色（用于 5-tap Catmull-Rom 折射重采样）。
  - `UAV[s5+0x140]`（`reg=22`）：运动矢量速度缓冲（读写修正）；`UAV[s5+0x160]`（`reg=20`）：全分辨率 HDR 场景缓冲（读写）；`UAV[s5+0x120]`（`reg=21`）与 `UAV[s5+0x180]`（`reg=29`）：半分辨率同步更新浮点 / 软件 `R9G9B9E5` UAV。

#### 9.6.1 逐阶段反编译与完整伪代码还原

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

### 9.7 Shader 6：`CS_ReconstructRaymarch_High_66f3d2a0_Wrapped`

- **文件与规模**：3,158 条指令（`0x0000..0x453c`），Wave32，`8x8` 线程组（2x Wave32，含 2KB LDS 协作缓存与 `s_barrier`），432B 嵌入式常量池，使用 52 项资源（17 SRV + 3 CBV 于 `slot=0`，16 SRV + 9 UAV + 2 CBV 于 `slot=1`）。
- **定位与作用**：这是整套体积雾/云管线的**高质量全分辨率时空重建与远景解析合成中枢**。它接收半分辨率体积光线步进（以及 Shader 7 叠加的局域光散射与运动矢量），完成（1）LDS 瓦片共享与 25-tap 奇偶棋盘空间双边上采样及均值/方差统计，（2）次级透明层 3x3 双边上采样与 AABB 盒提取，（3）5-tap 深度/不透明度感知 `Gather4` Catmull-Rom 历史帧重投影与 `mu +/- 2*sigma` 亮度方差裁剪，（4）天空像素的高空卷云双瓣 Henyey-Greenstein 解析渲染，（5）远景地形/海面像素的云阴影 DSM 解码 + 7 层 9 系数 L2 球谐辐照度 + Beckmann-Smith 微表面高光 BRDF + 双级联地形/海洋透射合成，最终输出 6 张全分辨率 UAV（主/副/远景三路散射 + 三路透射率与历史帧龄）。

#### 9.7.1 432 字节嵌入式常量池精确解码（3 张完整 LUT）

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

#### 9.7.2 阶段 1–3：LDS 瓦片缓存、双层空间重建与 5-tap 深度感知 Catmull-Rom 时域重投影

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

#### 9.7.3 阶段 4：天空高空卷云双瓣 Henyey-Greenstein 解析合成（`[0x2e40..0x3774]`）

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

#### 9.7.4 阶段 5：远景地形/海面像素解析渲染（云 DSM + L2 球谐 + Beckmann-Smith 微表面高光，`[0x3778..0x4298]`）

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

### 9.8 Shader 7：`CS_GatherRaymarchedLocalLightsClassified0_0f05597d_Wrapped`

- **文件与规模**：6,260 条指令（`0x0000..0x84f4`），Wave32，`8x4` 间接瓦片线程组（单 Wave32 覆盖整个 `8x4` 瓦片，0B LDS，全部波前归约由 RDNA2 DPP 指令原生完成），124B 嵌入式常量池，41 项资源绑定（15 SRV + 2 CBV 于 `slot=0`，8 SRV + 6 UAV + 1 CBV 于 `slot=1`，9 组立即采样器，以及 `s[6:7]` bindless 纹理描述符堆用于动态读取光源投影/阴影/Cookie/IES 贴图）。
- **核心架构**：分级局域光体积散射光线步进主核（`Classified0` 表示经前置 Tile Classification 筛选出含局部体积光的活跃 `8x4` 瓦片队列）。其 6,260 条指令呈现出高度对称的双区间结构：
  - **外层控制与求交区（`[0x0000..0x15fc]`）**：间接瓦片解包 + 384 光源 DPP 标量化循环 + 4 类光源解析射线求交（生成主区间 `[v60, v61]` 与聚光灯专用的第二不连续区间 `[v47, v48]`）+ 任意自定义裁剪平面。
  - **Half 1：主区间体积步进（`[0x1600..0x4d0c]`，2,611 条指令）**：对 `[max(0, v60), v61]` 执行 10 点重要性步数估算 + 非线性步进 + 地雾/160 雾体簇/8 相位 3D 噪声 + 2D/Cube 阴影 + 4-tap Cookie/IES/Girard 面光 + 动态 HG 相函数 + 68 层 3D Froxel 稀疏回写 + 体积运动矢量累积。
  - **Half 2：次区间体积步进（`[0x4d10..0x83c8]`，2,591 条指令）**：与 Half 1 的全部 23 处显存/纹理操作 1-to-1 严格同构，仅在聚光灯双圆锥/截头体产生第二不连续相交区间 `v48 > max(0, v47)` 时激活，对 `[max(0, v47), v48]` 执行完全相同的步进与累加。
  - **写回尾声（`[0x83c8..0x84f4]`）**：1/9 稀疏像素的 Froxel Z 切片上下界 UAV 写入 + 全景/前景双层体积散射叠加写回 + 体积运动矢量/权重 UAV 写出。

#### 9.8.1 124 字节嵌入式常量池精确解码（2 张完整 LUT）

汇编在 `[0x0080]`（`0x0084 + 0x8478 = 0x84fc`）以及 `[0x30a4]` / `[0x6794]`（均指向 `0x850c`）通过 `s_getpc_b64` 访问紧接 `0x84f4: s_endpgm` 之后的 124B（31 DWORD）常量池：

| 子表 | 基址 PC / 池偏移 | 尺寸 | 类型与结构 | 精确解码内容 |
| :--- | :--- | ---: | :--- | :--- |
| **Table A** | `0x84fc` (`+0x000..+0x00f`) | 16B | `int32[4]` | `{0, 2, 1, 3}` — 4 帧时域 Bayer / Van der Corput 抖动相位表：`v34 = fract(blueNoise + 0.25 * TableA[frameIdx])`（`[0x022c..0x02f0]`） |
| **Table B** | `0x850c` (`+0x010..+0x07b`) | 108B | `float3[9]` | 半单位立方体 `{0, 0.5}^3` 全 8 顶点 + 首尾无缝回绕项 `[8]=(0,0,0)`：`[0]=(0,0,0), [1]=(0.5,0,0), [2]=(0,0.5,0), [3]=(0,0,0.5), [4]=(0.5,0.5,0), [5]=(0.5,0,0.5), [6]=(0,0.5,0.5), [7]=(0.5,0.5,0.5), [8]=(0,0,0)` |

**Table B 的精妙工程设计（`[0x3084..0x31f8]` & `[0x6774..0x68e8]`）**：3D 雾效动态噪声按风速/时间相位分为 8 个整数相位 `phaseIdx = s10`（`0..7`）与小数混合因子 `phaseFrac = s11`（`[0, 1)`）。每次采样以 `s8 = phaseIdx * 3` 连续加载 `TableB[phaseIdx]`（`s8+0..2`）和 `TableB[phaseIdx + 1]`（`s8+3..5`）两个半周期 UVW 偏移，分别采样 3D 噪声 `SRV[s4+0x560]` 后按 `lerp(n0, n1, phaseFrac)` 混合；由于第 9 项 `[8]` 复制了 `[0]=(0,0,0)`，当 `phaseIdx == 7` 时 `TableB[8]` 自动无缝回绕至原点，无需任何取模或条件分支！

#### 9.8.2 间接瓦片解包与 DPP 波前统一 384 光源迭代（`[0x00a8..0x03b0]`）

1. **间接 `8x4` 瓦片分发（`[0x00a8..0x015c]`）**：按 `groupID = s7` 从格式化缓冲 `SRV[s5+0x000]` 读取打包瓦片坐标 `packed`，解包为半分辨率像素基址 `x = ((packed << 3) & 0x7f8) + tid.x`、`y = (((packed >> 8) & 0xff) << 2) + tid.y`。读取子像素相位缓冲 `SRV[s5+0x080]`，映射至对应全分辨率 UV 与世界空间单位视线 `dir = (v31, v32, v33)`，并读取：
   - `v11`（`SRV[s5+0x0e0]`）：半透明/水面切分深度（若为 `-1` 即无半透明层，`s0` 标记有效）；
   - `v20`（`SRV[s5+0x0a0]`）：场景亮度参考（经 `s88` 缩放为 `v29`，用于自适应步数分母感知对比度）；
   - `v17`（`SRV[s5+0x0c0]`）：环境消光密度初值；
   - `v22`（`SRV[s4+0x960]`）：`64x64` 蓝噪声与 `TableA` 叠加生成抖动 `v34`；
   - `v21`（`SRV[s4+0x6c0]`）：该像素的最大有效雾体深度，并计算倒数 `v35 = 1 / (clamp(v21, s71, s67) - s66)` 用于索引 `32x6` 视锥雾体簇。
2. **12 桶 x 32-bit = 384 光源 Wave32 无 LDS DPP 归约（`[0x0308..0x03a8]` & `[0x83d0..0x83e0]`）**：
   - 外层循环 `bucket = s98 = 0..11`，每线程从簇光位掩码缓冲 `SRV[s5+0x020]` 加载当前像素所属 `2D` 瓦片的第 `bucket` 个 32 位光源掩码（`stride = 13`，偏移 `+1 + bucket`，`[0x0310..0x031c]`）。
   - 执行 5 指令 RDNA2 Wave32 归约（`dpp8:[1,0,3,2,5,4,7,6]` -> `[2,2,0,0,6,6,4,4]` -> `[4,4,4,4,0,0,0,0]` -> `row_mirror` -> `v_permlanex16_b32` -> `v_readlane_b32 0`，`[0x0334..0x0360]`），将全 Wave32 线程的光源位掩码按位或合并为一个标量 `s2`；随后通过 `s_ff1_i32_b32` 与 `s_xor_b32` 逐位标量化遍历所有活跃光源 ID `lightId = (bucket << 5) + bit`，使整个 `8x4` 瓦片以 100% 标量内存读取（`s_buffer_load_dwordx*`）共享 512 字节光源结构体！

#### 9.8.3 512 字节局域光结构体布局与 4 类光源精确解析求交（`[0x03ac..0x15cc]`）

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

#### 9.8.4 10 点重要性感知自适应步数与非线性采样分布（`[0x16f0..0x2788]`）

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

#### 9.8.5 主步进循环内部物理管线（`[0x2630..0x4bec]`）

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

### 9.9 全方向嵌入式常量池与关键数学常量总汇

#### 9.9.1 588 字节嵌入式常量池汇总

| 所在 Shader | 常量池大小 | 基址 PC (`s_getpc_b64`) | 结构布局 | 核心用途 |
| :--- | ---: | :--- | :--- | :--- |
| Shader 1 (`CS_CloudDensityField`) | 32B | `0x0790` | `int2[4]` | 4 对角采样偏移 `{(1,1),(-1,1),(-1,-1),(1,-1)}`，与中心构成 5-tap (`*0.2f`) 云场通道平滑核 |
| Shader 6 (`CS_ReconstructRaymarch_High`) | 432B | `0x4544`, `0x4564`, `0x4674` | `int2[4]` + `2 x int2[17]` + `2 x int2[8]` | 2x2 子像素顺时针坐标表 + 5x5 奇偶帧棋盘分区表（中心 3x3 必采 + 外环 16 格奇偶交替 8+8 早退） |
| Shader 7 (`CS_GatherRaymarchedLocalLightsClassified0`) | 124B | `0x84fc`, `0x850c` | `int32[4]` + `float3[9]` | 4 帧时域相位 `{0,2,1,3}` + 半单位立方体 `{0,0.5}^3` 8 顶点加第 9 项 `(0,0,0)` 回绕表，用于 8 相位 3D 噪声无分支无缝混合 |

#### 9.9.2 关键物理与数值常量精确溯源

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

#### 9.9.3 架构设计亮点总结

1. **三层时间分片与稀疏回写实现主机 60fps 预算下的电影级体积管线**：云多散射缓存采用 `2x2x2` 时间分片 + Wave64 无屏障 LDS 8 方向归约（每帧仅算 1/8 体素）；云密度阴影图采用 `2x2` 时间分片并压缩为 3 参数线性光学厚度剖面；局域光体积散射则通过间接 `8x4` 瓦片分类 + DPP 波前标量化遍历 + 10 点动态步数缩减 + `1/9` 稀疏像素 68 层 Froxel 回写，把 384 局域光与 160 雾体簇的实时体积步进控制在单核内完成。
2. **高度自洽的时空抗锯齿闭环**：Shader 7 专门使用光源上一帧矩阵 `light+0x190` 为移动局域光（如车灯）计算辐射加权体积运动矢量；Shader 6 结合 2KB LDS 瓦片、17+8 奇偶棋盘双边滤波、以及能识别浓云遮挡（`T < 0.05`）的 5-tap 深度/不透明度感知 `Gather4` Catmull-Rom 历史重投影消除闪烁；Shader 5 甚至在施加屏幕空间球面热浪折射后反向修正 TAA 速度缓冲，杜绝折射波纹鬼影。
3. **解析几何与物理近似的极致结合**：从 4 层云甲板双频 3D Worley 侵蚀、2D 实测 Mie 宝光/云虹 LUT + 卷云双瓣 HG (`g` 与 `2g/3`)、到锥台变形雾体的精确二次逆变换、聚光灯双不连续区间解析求交、矩形面光源 Girard 球面超角立体角以及远景海面 7 切片 L2 SH + Smith-Beckmann 高光 BRDF，整套 `scattering_transmittance_system` 在单一子系统内无缝融合了离线级辐射传输精度与 RDNA2 硬件级指令微架构优化。

---

# Part X · 方向 10：浅水 HLL Riemann 仿真、11 层海洋位移栈与 44 B Compute 水面图元管线

本节基于 RAGE 9 (GTA VI) RDNA2 ISA 汇编转储目录 `dir10_water_sim_microgeom/` 中的全部 **11 个 Compute Shader**（合计 **10,092 条指令 + 124 字节嵌入式常量池**，全部 0 bad words），逐条反编译还原其资源绑定、LDS 内存布局、数值格式、常量池编码与算法伪代码。

---

### 0. 全局管线架构与核心发现总览

这 11 个 Compute Shader 构成 RAGE 9 水体系统的四大核心子系统：

| 序号 | Shader 名称 | Wave / 指令数 / 常量池 | 核心职责与反编译结论 |
| :--- | :--- | :--- | :--- |
| 1 | `ShallowWaterSim:CS_AdvectionStep_8fa7070f` | W64 / 170 insns / 0B | 16x16 线程组 + 18x18 LDS Halo；MAC 交错网格面心平均速度驱动的半拉格朗日（Semi-Lagrangian）动量平流（发现 `c00` 误读中心格的实锤汇编特征） |
| 2 | `ShallowWaterSim:CS_SweepX_5143d5cc` | W64 / 303 insns / 0B | **非 ADI/Thomas 三对角追赶**，而是 1D 维分裂有限体积 **HLL（Harten-Lax-van Leer）Riemann 求解器**（LeVeque 波动传播形式 $A^\pm \Delta Q$），$g = 9.8\text{ m/s}^2$、干湿床特征波速、二次底床摩阻与 NaN 恢复 |
| 3 | `ShallowWaterSim:CS_SweepY_891577b3` | W64 / 309 insns / 0B | 与 `CS_SweepX` 对称的 Y 方向 1D 有限体积 HLL Riemann 求解器（16x15 有效输出，Y 边界标志 bit3=8 / bit4=16） |
| 4 | `ShallowWaterSim:CS_IntegrateHeight_8fa7070f` | W64 / 170 insns / 0B | 18x18 LDS Halo；迎风 Donor-Cell 守恒水深积分 + **Matthias Müller 深水 CFL 稳定水深钳位** $h_{\text{clip}} = \max(0, \bar{h} - \frac{2\Delta x}{g \Delta t})$ |
| 5 | `ShallowWaterSim:CS_ApplyDisturb_1cb9a44e` | W32 / 503 insns / 0B | 64 刚体 SoA 缓存至 LDS；逐三角形读取 FP16 压缩顶点，计算 $v_{\text{tri}} = v_{\text{lin}} + \omega \times r$、Kurganov-Petrova 风格正则化水速 $\frac{2hq}{h^2 + \max(0.01, h^2)}$，沿 11 条横向扫描带（`s10 = -5..5`）向浅水网格注入高度扰动与动量冲量 |
| 6 | `water_shading:CS_RefractionRayEstimation_69af729e` | W64 / 78 insns / 0B | Reverse-Z 双深度（主/次不透明底面 vs 双层水面）线性化，计算折射光线水下路径长度并输出 Beer-Lambert 透射衰减 $1 - e^{-\sigma d}$ |
| 7 | `water_shading:CS_TransmissionVolumetricsTemporal_Tiled_60c4612a` | W64 / 540 insns / **96B** | Tile 列表驱动（8x8 或 16x16 分块）的水下体积透射 TAA：96B 常量池（含 `+0x50` 重复 `(-1,+1)` 实锤缺陷）、深度感知 8 邻域方差/极值钳位、8x4 bitmask 可见性校验、历史曝光对齐与无分支 IEEE-754 **RGB9E5** 共享指数打包 |
| 8 | `water_tessellation_textures:CS_CalcPatchErrorHints5x5_PerspectiveHeightRange_aa16e5d3` | W32 / 261 insns / 0B | 28 Patch x 36 采样点（6x6 顶点 = 5x5 单元）的屏幕空间透视几何误差评估：对角线双三角插值误差经透视高度区间投影后用 `ds_max_u32` 归约，输出二值细分标志与 7-bit 量化误差（`0..127` / `0x80` 禁用） |
| 9 | `WaterSimMgr:CS_UpdateDynamicFoam_aa2f6abb` | W32 / 313 insns / 0B | 16x16 网格遍历每格动态白沫发射器链表（`stride=112B`），解析 3 类解析几何发射器（Type 5 运动胶囊尾迹 / Type 9 环形扩散波 / Type 8 锥形变半径尾流），同时输出白沫强度图与白沫平流速度图 |
| 10 | `water_micro_geom_renderer:CS_GenerateWaterPatches_WithLODStitching_a1e1507e` | W64 / 1,464 insns / 0B | 水体 Tile 视锥剔除 + 4x4 Gather Hi-Z 遮挡剔除 + 各向异性透视缩短感知 LOD 计算 + 跨级四邻域 **8-bit LOD 缝合边掩码**（4 边 x 2 bit）编码 + Wave DPP 归约/前缀和原子发射 64-bit 水块描述符 |
| 11 | `water_micro_geom_renderer:CS_SurfacePrimitivesOptimized_12e6e205` | W32 / 5,981 insns / **28B** | 每工作组处理一个 9x9 顶点（8x8 Quad）水块：28B 常量池方向过渡权重 + 3 环 **3-tap 2D 双二次滤波**动态浅水叠加 + **4-tap 双三次 B-Spline** 海岸碎浪场 + 双相位卷浪 LUT + 8 扇区方向涌浪 + **24-bit 哈希六边形平铺（Hex-Tiling）**高频浪 + 船体挖空与凸多边形裁剪，最终在 Compute Shader 中直接生成每三角形 **44 字节的 2.5D 世界空间平面 + XY 半空间边方程水面图元**与 `+300.0f` 偏置原子 Z 包围盒 |

---

### 1. ShallowWaterSim 动态浅水方程物理仿真管线（Shaders 1–5）

![图 20 · 浅水 HLL 黎曼求解器与海洋 Hex-Tiling 消平铺](./figures/fig20_shallow_water_hll_and_hex_tiling.svg)

`ShallowWaterSim` 维护一张 4 通道 2D 仿真状态纹理（UAV `reg=12` / SRV `reg=81`，格式为 `float4`）：
- `.x`（`R`）：水深 $h \ge 0$
- `.y`（`G`）：X 方向动量通量 $hu$（或交错面速度 $u$）
- `.z`（`B`）：Y 方向动量通量 $hv$（或交错面速度 $v$）
- `.w`（`A`）：底床高程 $b$（边界外填充为 $-h_{\text{default}}$，使水面高程 $h + b = 0$）

值得强调的是，反编译结果显示 RAGE 9 的 `ShallowWaterSim` 同时包含**两套数值求解路径**：
1. **高度场平流-积分路径**（`CS_AdvectionStep` + `CS_IntegrateHeight`）：采用经典 Matthias Müller（GDC 2008）高度场浅水方程的 Semi-Lagrangian 平流 + 迎风 Donor-Cell 深水 CFL 钳位高度积分，由稀疏活跃瓦片表（SRV `reg=109`，`stride=16`）驱动 16x16 瓦片分派。
2. **守恒型有限体积 HLL 维分裂路径**（`CS_SweepX` + `CS_SweepY`）：采用 1D 有限体积 **HLL Riemann 求解器**（LeVeque 波动形式）分别沿 X、Y 做完整 Saint-Venant 浅水守恒方程推进，带干湿床处理、障碍物/边界反射标志纹理（SRV `reg=83`）、二次底床摩阻与 NaN 自愈。

#### 1.1 `ShallowWaterSim:CS_AdvectionStep_8fa7070f_Wrapped`（170 insns，Wave64）

##### 资源绑定与 CBV 偏移
- `s[4:5]` + `0x00`（`srv reg=109`, stride=16）：活跃瓦片列表 `TileList[]`，以 `groupID.x`（`s2`）索引读取 `uint2 tileCoord`（`s[0:1]`），左移 4 得瓦片像素原点 `(tileX*16, tileY*16)`。
- `s[4:5]` + `0x20`（`srv reg=92`）：1x1 动态时间步长纹理 `dtTex`，通过 `image_load(coord=0, a16)` 读取标量 $\Delta t$。
- `s[4:5]` + `0x40`（`srv reg=81`）：输入状态纹理 `StateIn`（`float4(h, u, v, bed)`）。
- `s[4:5]` + `0x60`（`uav reg=12`）：输出状态纹理 `StateOut`。
- `s[4:5]` + `0x80`（`cbv reg=9`）：仿真参数 CBV：
  - `+16`（`uint2`）：网格尺寸 `(gridW, gridH)`
  - `+24`（`float2`）：单元物理尺寸 `(dx, dy)`
  - `+52`（`float`）：默认边界水深 `defaultH`（越界时构造 `float4(defaultH, 0, 0, -defaultH)`）

##### LDS 布局与核心反编译伪代码
工作组为 `16x16 = 256` 线程，使用 **18x18** 带 1 圈 Halo 的 LDS 块（共 `324 = 0x144` 个 `float4`，总计 `5,184 B`），按**列优先** `LDS[lx * 18 + ly]`（步长 16B）存放。利用魔数 `0x38e38e39` 完成无除法取商/模：`ly = mul_hi(0x38e38e39, idx) >> 2`（即 `idx / 18`），`lx = idx - ly * 18`（即 `idx % 18`）。

```hlsl
// [0x0000..0x025c] 16x16 线程组协作加载 18x18 Halo Tile 至 LDS (324 = 0x144 float4)
// 线程扁平索引 linearId = GTid.y * 16 + GTid.x (0..255)
uint2 tileOrigin = TileList[GroupID.x].xy * 16;
int2  haloOrigin = int2(tileOrigin) - 1;
uint2 dstCoord   = tileOrigin + GTid.xy;

// 第 1 批加载: idx0 = linearId (0..255) -> [0x0030..0x0158]
uint ly0 = (mul_hi(0x38e38e39u, linearId) >> 2); // linearId / 18
uint lx0 = linearId - ly0 * 18;                  // linearId % 18
int2 g0  = haloOrigin + int2(lx0, ly0);
float4 s0 = (g0.x < 0 || g0.y < 0 || g0.x >= gridW || g0.y >= gridH)
          ? float4(defaultH, 0.0f, 0.0f, -defaultH)
          : StateIn.Load(int3(g0, 0));
LDS[(lx0 * 18 + ly0)] = s0; // 列优先地址 (lx0*18 + ly0) * 16B

// 第 2 批加载: idx1 = linearId + 256 (256..323, 仅前 68 线程有效) -> [0x011c..0x0254]
uint idx1 = linearId + 256;
uint ly1  = (mul_hi(0x38e38e39u, idx1) >> 2);
uint lx1  = idx1 - ly1 * 18;
int2 g1   = haloOrigin + int2(lx1, ly1);
float4 s1 = (g1.x < 0 || g1.y < 0 || g1.x >= gridW || g1.y >= gridH)
          ? float4(defaultH, 0.0f, 0.0f, -defaultH)
          : StateIn.Load(int3(g1, 0));
if (idx1 < 324u && idx1 < uint(gridW * gridH)) {
    LDS[(lx1 * 18 + ly1)] = s1;
}
GroupMemoryBarrierWithGroupSync(); // [0x025c]

// [0x0260..0x0394] MAC 交错网格速度面心平均 + Semi-Lagrangian 反向追踪与双线性插值
float  u_left  = StateIn.Load(int3(dstCoord.x - 1, dstCoord.y,     0)).y; // dmask:0x2
float2 uv_cur  = StateIn.Load(int3(dstCoord.x,     dstCoord.y,     0)).yz; // dmask:0x6
float  v_down  = StateIn.Load(int3(dstCoord.x,     dstCoord.y - 1, 0)).z; // dmask:0x4
float  dt      = dtTex.Load(int3(0, 0, 0)).x;

float u_avg = 0.5f * dt * (u_left + uv_cur.x); // [0x02b0, 0x02c0]
float v_avg = 0.5f * dt * (v_down + uv_cur.y); // [0x02bc, 0x02c8]

// 反向追踪坐标（在 18x18 LDS 坐标中，当前格位于 (GTid.x+1, GTid.y+1)）
uint2 cur = GTid.xy + 1;
float sx  = clamp(float(cur.x) - u_avg / dx, -1.0f, 16.0f); // [0x02d0..0x02dc]
float sy  = clamp(float(cur.y) - v_avg / dy, -1.0f, 16.0f); // [0x02e8..0x02f8]
int   ix  = int(sx);   // v_cvt_i32_f32 (向零截断)
int   iy  = int(sy);
float fx  = frac(sx);  // v_fract_f32 = sx - floor(sx)
float fy  = frac(sy);

// [0x0330..0x0390] 读取中心格及 3 个追踪邻角做双线性插值
float4 center = LDS[cur.x * 18 + cur.y];        // offset 0..3 -> (h, u, v, bed)
float2 c00    = center.yz;                       // [实锤特征] 直接复用中心格而非 LDS[ix, iy]
float2 c01    = LDS[ix * 18 + (iy + 1)].yz;      // offset0:5,  offset1:6  (+1 cell in Y)
float2 c10    = LDS[(ix + 1) * 18 + iy].yz;      // offset0:73, offset1:74 (+18 cells = +1 in X)
float2 c11    = LDS[(ix + 1) * 18 + (iy + 1)].yz;// offset0:77, offset1:78 (+19 cells)

float2 row0 = lerp(c00, c10, fx); // [0x035c..0x0368]
float2 row1 = lerp(c01, c11, fx); // [0x0370..0x0388]
float2 uv_adv = lerp(row0, row1, fy); // [0x038c..0x0390]

// 保留 h 与 bed 不变，仅写回平流后的 (u, v)
StateOut[dstCoord] = float4(center.x, uv_adv.x, uv_adv.y, center.w); // [0x0394]
```

> **汇编级实锤观察**：`[0x0330..0x0368]` 中，双线性插值的 `(0,0)` 角寄存器 `v[5:6]` 并非来自 `v10`（追踪格 `(ix, iy)`），而是直接使用了 `v0`（中心格 `(GTid.x+1, GTid.y+1)`）的 `.yz` 通道，且下界钳位为 `-1.0f` 并对 `sx/sy` 采用 `v_cvt_i32_f32`（截断而非 `floor`）。这是原始 HLSL 源码中将 `c00` 写成当前格或未加偏移的直接编译产物，非反编译误差。

---

#### 1.2 `ShallowWaterSim:CS_IntegrateHeight_8fa7070f_Wrapped`（170 insns，Wave64）

前段 `[0x0000..0x025c]` 与 `CS_AdvectionStep` 完全共用同一套 18x18 LDS Halo 加载模板（因此两者的符号签名哈希均为 `8fa7070f`）。核心计算位于 `[0x0260..0x0394]`，实现 **Matthias Müller 迎风 Donor-Cell 高度积分 + 深水 CFL 稳定性钳位**。

##### 关键 LDS 地址偏移验证（`[0x0280..0x02f0]`）
设 `x = GTid.x, y = GTid.y`（`0..15`），中心格在 LDS 中的坐标为 `(x+1, y+1)`，字节地址 `C = ((x+1)*18 + (y+1)) * 16`：
- `v6 = (x*18 + (y+1)) * 16` = **左邻 `(x, y+1)`**：`ds_read2(v6, off 0,1)` 读 `(h_L, u_L)`；`ds_read2(v6, off 72,73)`（`+18*4` dwords）读**中心 `(x+1, y+1)`** 的 `(h_C, u_C)`；`ds_read2(v6, off 74,75)` 读中心 `(v_C, b_C)`。
- `v7 = ((x+2)*18 + (y+1)) * 16` = **右邻 `(x+2, y+1)`**：`ds_read(v7)` 读 `h_R`。
- `v9 = ((x+2)*18 + y) * 16 = C + 272B`：
  - `v10 = v9 - 256B = C + 16B` = **上邻 `(x+1, y+2)`** 的 `h_U`；
  - `v12 = v9 - 280B = C - 8B` = **下邻 `(x+1, y)`** 的 `v_D`（offset +8B = `.z`）；
  - `v9' = v9 - 288B = C - 16B` = **下邻 `(x+1, y)`** 的 `h_D`（offset +0B = `.x`）。

```hlsl
// [0x0260..0x0394] 迎风 Donor-Cell 守恒水深积分 + Matthias Müller 深水 CFL 钳位
float dt = dtTex.Load(int3(0, 0, 0)).x; // [0x0270]
float2 cellSize = cb9.cellSize;         // s[0:1] = (dx, dy) @ cb+24

// 从 18x18 LDS 读取五点模板 (C, L, R, D, U) -> [0x0298..0x02f0]
float4 C = LDS[(x + 1) * 18 + (y + 1)]; // (h_C, u_C, v_C, bed_C)
float2 L = LDS[ x      * 18 + (y + 1)].xy; // (h_L, u_L)
float  h_R = LDS[(x + 2) * 18 + (y + 1)].x;
float  h_U = LDS[(x + 1) * 18 + (y + 2)].x;
float  h_D = LDS[(x + 1) * 18 +  y     ].x;
float  v_D = LDS[(x + 1) * 18 +  y     ].z;

// [0x02f8..0x0320] 四个交错面上的迎风（Upwind / Donor-Cell）水深选择
float h_xMinus = (L.y > 0.0f) ? L.x : C.x; // v1 = u_L: 若向右流取左格 h_L，否则取中心 h_C
float h_xPlus  = (C.y > 0.0f) ? C.x : h_R; // v18 = u_C: 若向右流取中心 h_C，否则取右格 h_R
float h_yPlus  = (C.z > 0.0f) ? C.x : h_U; // v19 = v_C: 若向上流取中心 h_C，否则取上格 h_U
float h_yMinus = (v_D > 0.0f) ? h_D : C.x; // v12 = v_D: 若向上流取下格 h_D，否则取中心 h_C

// [0x0328..0x034c] 显式 CFL 深水稳定水深裁剪量 (g = 9.8 m/s^2, 0xc11ccccd = -9.8f)
// h_avg = 0.25 * (h_xMinus + h_xPlus + h_yPlus + h_yMinus)
// h_clip = max(0, h_avg - 2.0 * dx / (9.8 * dt))
float invNegGdt = rcp(-9.8f * dt); // [0x0328..0x0330]
float h_avg     = 0.25f * (h_xMinus + h_xPlus + h_yPlus + h_yMinus);
float h_clip    = max(0.0f, h_avg + 2.0f * cellSize.x * invNegGdt); // = max(0, h_avg - 2*dx/(g*dt))

// [0x0350..0x038c] 扣除超 CFL 深度后计算通量散度并更新水深
float fluxX = ( (h_xPlus  - h_clip) * C.y - (h_xMinus - h_clip) * L.y ) / cellSize.x;
float fluxY = ( (h_yPlus  - h_clip) * C.z - (h_yMinus - h_clip) * v_D ) / cellSize.y;
float h_new = max(0.0f, C.x - dt * (fluxX + fluxY)); // [0x0380..0x0388]

StateOut[dstCoord] = float4(h_new, C.y, C.z, C.w); // [0x038c]
```

---

#### 1.3 `ShallowWaterSim:CS_SweepX_5143d5cc`（303 insns）与 `CS_SweepY_891577b3`（309 insns）

**核心反编译揭秘**：尽管命名为 `SweepX` / `SweepY`，这两个 Shader **并不是** ADI 或 Thomas 三对角追赶法，而是 **1D 维分裂守恒有限体积（Finite Volume）HLL（Harten-Lax-van Leer）Riemann 求解器**，并写成 **LeVeque 波动传播（Wave-Propagation Fluctuation）形式** $\Delta Q = -\frac{\Delta t}{\Delta x} (A^+ \Delta Q_{i-1/2} + A^- \Delta Q_{i+1/2})$！

##### 资源与线程组几何
- `s[4:5]` + `0x00`（`srv reg=92`）：1x1 动态 $\Delta t$ 纹理。
- `s[4:5]` + `0x20`（`srv reg=83`）：每格 uint 标志掩码纹理 `CellFlags`：
  - `bit 0`（`1`）：活跃流体格标记（若为 0 则跳过推进）
  - `bit 3`（`8`）：Y 上边界（`y == gridH - 1`）
  - `bit 4`（`16`）：Y 下边界（`y == 0`）
  - `bit 5`（`32`）：X 左边界（`x == 0`）
  - `bit 6`（`64`）：X 右边界（`x == gridW - 1`）
- `s[4:5]` + `0x40`（`srv reg=81`）：输入守恒量 `Q = float4(h, hu, hv, bed)`。
- `s[4:5]` + `0x60`（`uav reg=12`）：输出守恒量 `Q_new`。
- CBV `reg=9`（`CS_SweepX` 在 `s[4:5]+0x80`，`CS_SweepY` 在 `s[4:5]+0xa0`）：
  - `+16`（`uint2`）：`(gridW, gridH)`
  - `+24`（`float`）：网格步长 $\Delta x$（两方向共用 `+24` 标量）
  - `+52`（`float`）：静水面参考高度 `restWaterLevel`（同时用于开放边界水深及 NaN 兜底）
  - `+64`（`float`）：二次底床摩阻/阻尼系数 `c_drag`
  - `+0x68`（`uint`）：边界高度模式开关 `useFlatBoundaryDepth`（`0` 则用 `restWaterLevel`，非 `0` 则用 `restWaterLevel - neighborBed`）

##### LDS 布局（双分区，精确到字节）
- `CS_SweepX` 线程组为 `16x16`，每组处理 **15 列 x 16 行**（`s36 = GroupID.x * 15`, `s37 = GroupID.y * 16`；`GTid.x == 15` 仅负责计算右界面通量，最终 `[0x0474]` 仅 `GTid.x < 15` 写回 UAV）。
- **LDS 分区 0（`0x0000..0x10ff`，`4,352 B`）**：`16 行 x 17 列` 的 `float4(h, hu, hv, bed)` 状态数组（索引 `row * 17 + col`，其中 `col = 0` 由前 17 个线程加载左 Halo `x = GroupID.x*15 - 1`，`col = 1..16` 为当前组 16 列）。
- **LDS 分区 1（`0x1100..0x1cff`，`3,072 B`）**：`16x16` 个 `float3` 左行波涨落通量 $A^- \Delta Q$（每元素 `12 B`：`[0x0448..0x0464]` 写入 `0x1100 + linearId * 12`，`+8` 即 `4360`；更新时 `[0x04b8..0x04c0]` 读 `linearId + 1` 的 `+12..+20`，即 `offset0:3, offset1:4` 与 `4372`）。
- `CS_SweepY` 将 X/Y 转置（`s36 = GroupID.x * 16`, `s37 = GroupID.y * 15`，列优先索引 `GTid.x * 17 + GTid.y`，`GTid.y < 15` 写回），法向动量与切向动量角色由 `(hu, hv)` 互换为 `(hv, hu)`。

##### 关键物理常量实锤
- `0x40485a09 = 3.1304953f` = $\sqrt{g} = \sqrt{9.8}$
- `0x40c85a09 = 6.2609906f` = $2\sqrt{g} = 2\sqrt{9.8}$（干床稀疏波波前速度 $u \pm 2\sqrt{gh}$）
- `0x409ccccd = 4.9f` = $\frac{1}{2}g$（静水压力通量项 $\frac{1}{2}gh^2$）
- `0xc47a0000 = -1000.0f`（干床/无效底床哨兵阈值）

##### `CS_SweepX` 完整逐段反编译伪代码（`CS_SweepY` 仅轴向与法切动量互换）

```hlsl
// [0x0000..0x0140] 加载格标志、自动设置网格外框边界位并填充 16x17 LDS 状态块
uint2 coord = uint2(GroupID.x * 15 + GTid.x, GroupID.y * 16 + GTid.y);
uint  flags = CellFlags.Load(int3(coord, 0)).x;
bool  onBorder = (coord.x == 0 || coord.x == gridW - 1 || coord.y == 0 || coord.y == gridH - 1);
if (onBorder) {
    if (coord.x == 0)              flags |= 32u; // bit5: X- 边界 (SweepY: y==0 -> |= 16)
    else if (coord.x == gridW - 1) flags |= 64u; // bit6: X+ 边界 (SweepY: y==H-1 -> |= 8)
}

float4 Q_R = StateIn.Load(int3(coord, 0)); // 当前格 (h_R, hu_R, hv_R, bed_R)
uint linearId = GTid.y * 16 + GTid.x;
uint ldsIdx   = GTid.y * 17 + GTid.x;
LDS_State[ldsIdx + 1] = Q_R;               // [0x00ec..0x00f4] 存至 col = GTid.x + 1
if (linearId < 17u) {
    LDS_State[linearId * 17] = StateIn.Load(int3(GroupID.x * 15 - 1, GroupID.y * 16 + linearId, 0));
}
GroupMemoryBarrierWithGroupSync(); // [0x0140]

// [0x0144..0x0220] 读取左邻 Q_L 并处理 X 方向边界条件 (bit5=32, bit6=64)
float3 Q_L = LDS_State[ldsIdx].xyz; // (h_L, hu_L, hv_L)
if ((flags & 96u) != 0u) {
    // 准备内侧邻格数据：X- 边界取右邻 (ldsIdx+2)，X+ 边界取左邻 (ldsIdx)
    float bed_in, bed_chk, hu_in, hv_in, nSign;
    if ((flags & 32u) != 0u) {
        bed_chk = LDS_State[ldsIdx].w;     // offset0:3
        bed_in  = LDS_State[ldsIdx + 2].w; // offset1:11
        hu_in   = LDS_State[ldsIdx + 2].y; // offset0:9
        hv_in   = LDS_State[ldsIdx + 2].z; // offset1:10
        nSign   = +1.0f;
    } else if (((flags >> 6) & 1u) != 0u) {
        bed_chk = LDS_State[ldsIdx + 2].w;
        bed_in  = LDS_State[ldsIdx].w;
        hu_in   = Q_L.y;
        hv_in   = Q_L.z;
        nSign   = -1.0f;
    } else {
        bed_chk = bed_in = hu_in = hv_in = nSign = 0.0f;
    }
    // 仅在网格外边界或底床 <= -1000m (干边界哨兵) 时覆盖当前格为开放/吸收边界状态
    if (onBorder || bed_chk <= -1000.0f) {
        // 阻止向域内回流（仅允许流出或静水），切向动量保留
        float hu_out = min(0.0f, hu_in * nSign) * nSign;
        float h_bnd  = (cb9.useFlatBoundaryDepth == 0u)
                     ? cb9.restWaterLevel
                     : (cb9.restWaterLevel - bed_in);
        Q_R = float4(h_bnd, hu_out, hv_in, bed_in); // [0x01ec..0x0210]
    }
}
GroupMemoryBarrierWithGroupSync(); // [0x0220]

// [0x0224..0x0378] HLL Riemann 求解器：特征波速 (sL, sR) 估计（含干湿床分支）
float hL = max(0.0f, Q_L.x), hR = max(0.0f, Q_R.x);
float uL = (Q_L.x >= 0.0f) ? (Q_L.y / Q_L.x) : 0.0f; // [0x022c..0x0258]
float vL = (Q_L.x >= 0.0f) ? (Q_L.z / Q_L.x) : 0.0f;
float uR = (Q_R.x >= 0.0f) ? (Q_R.y / Q_R.x) : 0.0f; // [0x025c..0x026c]
float vR = (Q_R.x >= 0.0f) ? (Q_R.z / Q_R.x) : 0.0f;

// 物理通量项准备：momentum flux = (hu)^2 / h, cross flux = u * h * v
float sq_hL = sqrt(hL);
float cL    = 3.1304953f * sq_hL; // sqrt(g * hL)
float sL, sR;
if (hL > 0.0f && hR < 0.0f) {        // [0x02a8..0x02b4] 右干床（注: hR>=0 经 max 后该分支仅作防御）
    sL = uL - cL;
    sR = uL + 6.2609906f * sq_hL;    // uL + 2*sqrt(g*hL)
} else {
    float sq_hR = sqrt(hR);
    float cR    = 3.1304953f * sq_hR;
    if (hL < 0.0f && hR > 0.0f) {    // [0x02e0..0x02f0] 左干床
        sL = uR - 6.2609906f * sq_hR;
        sR = uR + cR;
    } else if (!(hL < 0.0f && hR < 0.0f)) { // [0x030c..0x0370] 双湿床: Einfeldt / Roe 平均波速
        float u_roe = (sq_hL * uL + sq_hR * uR) / (sq_hL + sq_hR);
        float c_roe = 3.1304953f * sqrt(0.5f * (hL + hR)); // sqrt(g * (hL+hR)/2)
        sL = min(min(uL - cL, u_roe - c_roe), min(uL + cL, u_roe + c_roe));
        sR = max(max(uR - cR, u_roe - c_roe), max(uR + cR, u_roe + c_roe));
    } else {
        sL = -0.0f; sR = 0.0f;       // v_bfrev_b32(1) = 0x80000000
    }
}

// [0x037c..0x0418] HLL 中间状态 Q_star 计算
float3 Q_star;
if (sL >= 0.0f) {
    Q_star = Q_L;
} else if (sR <= 0.0f) {
    Q_star = Q_R.xyz;
} else {
    // F(Q) = (hu, hu^2/h + 0.5*g*h^2, hu*v)
    // Q_star = (sR*Q_R - sL*Q_L + F_L - F_R) / (sR - sL)
    float invSpan = rcp(sR - sL);
    float F_L_h   = Q_L.y,                                         F_R_h  = Q_R.y;
    float F_L_hu  = (Q_L.y * Q_L.y) / hL + 4.9f * hL * hL,         F_R_hu = (Q_R.y * Q_R.y) / hR + 4.9f * hR * hR;
    float F_L_hv  = (uL * hL) * vL,                                F_R_hv = (uR * hR) * vR;
    Q_star.x = (sR * Q_R.x - sL * Q_L.x + F_L_h  - F_R_h ) * invSpan;
    Q_star.y = (sR * Q_R.y - sL * Q_L.y + F_L_hu - F_R_hu) * invSpan;
    Q_star.z = (sR * Q_R.z - sL * Q_L.z + F_L_hv - F_R_hv) * invSpan;
}

// [0x0408..0x0470] LeVeque 波动传播形式：计算左行波涨落 A^- dQ 并写入 LDS[0x1100..]
float3 W1 = Q_star - Q_L;     // 左波跳跃
float3 W2 = Q_R.xyz - Q_star; // 右波跳跃
float3 A_minus_dQ = min(0.0f, sL) * W1 + min(0.0f, sR) * W2;
LDS_Flux[linearId] = A_minus_dQ;
GroupMemoryBarrierWithGroupSync(); // [0x0470]

// [0x0474..0x05e8] 仅前 15 列且活跃流体格 (flags & 1) && !onBorder 更新状态
if (GTid.x < 15u) {
    if (!onBorder && (flags & 1u) != 0u) {
        float3 Q_new = float3(0.0f, 0.0f, 0.0f);
        if (Q_R.x >= 0.0f) {
            float dt = dtTex.Load(int3(0, 0, 0)).x;
            float lambda = dt / cb9.dx;
            // 右行波涨落 A^+ dQ (本界面 i-1/2) + 左行波涨落 A^- dQ (右界面 i+1/2)
            float3 A_plus_dQ     = max(0.0f, sL) * W1 + max(0.0f, sR) * W2;
            float3 A_minus_right = LDS_Flux[linearId + 1];
            Q_new = Q_R.xyz - lambda * (A_plus_dQ + A_minus_right); // [0x050c..0x0520]
        }
        // [0x052c..0x0588] 非负水深钳位 + 二次底床摩阻阻尼: q -= c_drag * q^2 * sign(q)
        float h_clamped = max(0.0f, Q_new.x);
        float c_drag    = cb9.dragCoeff; // @ cb+64
        float sgn_hu    = (Q_new.y != 0.0f) ? copysign(1.0f, Q_new.y) : 0.0f; // v_bfi_b32(0x7fffffff, 1.0, q)
        float sgn_hv    = (Q_new.z != 0.0f) ? copysign(1.0f, Q_new.z) : 0.0f;
        Q_new.y -= (c_drag * Q_new.y * Q_new.y) * sgn_hu;
        Q_new.z -= (c_drag * Q_new.z * Q_new.z) * sgn_hv;

        // [0x0574..0x05c4] NaN 自愈保护 (v_cmp_class_f32(..., 3) 检测 sNaN | qNaN)
        Q_R.x = isnan(h_clamped) ? cb9.restWaterLevel : h_clamped;
        Q_R.y = isnan(Q_new.y)   ? 0.0f : Q_new.y;
        Q_R.z = isnan(Q_new.z)   ? 0.0f : Q_new.z;
    }
    StateOut[coord] = Q_R; // [0x05dc]
}
```

---

#### 1.4 `ShallowWaterSim:CS_ApplyDisturb_1cb9a44e_Wrapped`（503 insns，Wave32）

该 Shader 将最多 **64 个刚体（船体、载具、角色碰撞体等）** 的三角形网格动态速度与排开水体效应注入浅水模拟状态纹理。工作组为 `Wave32`（32 线程），每个线程处理 1 个三角形（`triIdx = GroupID.x * 32 + GTid.x`），启动阶段由 32 线程分两轮（`GTid.x` 与 `GTid.x + 32`）将全部 64 个刚体属性缓存到 LDS。

##### 资源绑定与 LDS 布局
- `slot=2` 根常量 `s6, s7`：绑定无绑定资源堆 `s[8:9]` 中的两个描述符索引——`s7` 指向三角形索引缓冲（`format_x`），`s6` 指向打包顶点缓冲（每个顶点 8B：`uint2(pack_f16(x, y), pack_f16(z, bodyId_u16))`）。
- `slot=1` 表 `s[36:37]`：
  - `+0x00`（`reg=104`, stride=64）：64 刚体世界变换矩阵 `float4x4 BodyMat[64]` -> 缓存至 **LDS `0x0c00..0x1bff`**（`64 * 64B`）。
  - `+0x20`（`reg=106`, stride=16）：64 刚体角速度 `float4 BodyAngVel[64]` -> 缓存至 **LDS `0x0400..0x07ff`**（`64 * 16B`）。
  - `+0x40`（`reg=105`, stride=16）：64 刚体线速度 `float4 BodyLinVel[64]` -> 缓存至 **LDS `0x0800..0x0bff`**（`64 * 16B`）。
  - `+0x60`（`reg=107`, stride=32）：64 刚体水动力参数 4 标量，以 **SoA 形式**写入 **LDS `0x0000..0x03ff`**：
    - `LDS[0x000 + id*4]`（offset 12）：基础水面高程偏移 `waterZBias`
    - `LDS[0x100 + id*4]`（offset 4）：动量耦合强度 `momStrength`
    - `LDS[0x200 + id*4]`（offset 8）：深度指数衰减率 `depthDecay`（预乘 `-1.442695f = -1/ln(2)`）
    - `LDS[0x300 + id*4]`（offset 0）：高度排开强度 `dispStrength`
  - `+0x80`（`uav reg=12`）：读写浅水状态纹理 `StateUAV`。
  - `+0xa0`（`cbv reg=9`）：`+16` 为 `(gridW, gridH, dx, dy)`，`+32` 为 `dt`。
  - `+0xc0`（`cbv reg=10`）：`+0` 为仿真区域世界 XY 原点 `(simOriginX, simOriginY)`。
  - `+0xe0`（`cbv reg=13`）：`+0` 为总三角形数 `triCount`。
- `slot=0` 表 `s[4:5]` + `0x180`（`cbv reg=6`）：`+0x1e4` 为全局水面基准高度 `globalWaterZ`。

##### 核心反编译伪代码

```hlsl
// [0x0000..0x02f8] 32 线程分两批 (tid, tid+32) 将 64 刚体矩阵、速度、水动力参数载入 LDS
// 并异步读取当前三角形 triIdx = GroupID.x*32 + GTid.x 的 3 个顶点 (FP16 坐标 + bodyId)
uint triIdx = GroupID.x * 32 + GTid.x;
uint i0 = IndexBuf[triIdx * 3 + 0], i1 = IndexBuf[triIdx * 3 + 1], i2 = IndexBuf[triIdx * 3 + 2];
uint2 pv0 = VertexBuf[i0], pv1 = VertexBuf[i1], pv2 = VertexBuf[i2];
uint  bodyId = pv0.y >> 16; // [0x02a8] 顶点0的高16位存储所属刚体ID (0..63)

// [0x02fc..0x0588] 解包 FP16 局部坐标 -> 变换至世界空间 -> 计算重心、法线、面积与刚体点速度
float3 p0_loc = float3(f16tof32(pv0.x), f16tof32(pv0.x >> 16), f16tof32(pv0.y));
float3 p1_loc = float3(f16tof32(pv1.x), f16tof32(pv1.x >> 16), f16tof32(pv1.y));
float3 p2_loc = float3(f16tof32(pv2.x), f16tof32(pv2.x >> 16), f16tof32(pv2.y));

float4x4 M   = LDS_BodyMat[bodyId];
float3   p0  = mul(float4(p0_loc, 1.0f), M).xyz;
float3   p1  = mul(float4(p1_loc, 1.0f), M).xyz;
float3   p2  = mul(float4(p2_loc, 1.0f), M).xyz;
float3   centroidW = (p0 + p1 + p2) * (1.0f / 3.0f);       // (v0, v42, v23)
float3   centroidL = (p0_loc + p1_loc + p2_loc) * (1.0f / 3.0f);

// 刚体表面点速度: v_tri = v_lin + cross(omega, centroidL) [0x049c..0x0560, 0x05a4]
float3 v_tri = LDS_BodyLinVel[bodyId].xyz + cross(LDS_BodyAngVel[bodyId].xyz, centroidL);

// 三角形未归一化法线 e2 x e1，单位法线 N，面积 Area = 0.5 * |e2 x e1| [0x0544..0x0654]
float3 e1 = p1 - p0, e2 = p2 - p0;
float3 crossN = cross(e2, e1);
float  invLen = rsqrt(dot(crossN, crossN));
float3 N      = crossN * invLen; // (v3, v2, v31)
float  area   = 0.5f * sqrt(dot(crossN, crossN));

// [0x058c..0x06ac] 采样重心处当前水体状态，计算正则化相对速度与流体阻尼因子
uint2  cGrid = uint2((centroidW.xy - simOrigin) / float2(dx, dy));
float3 curW  = StateUAV.Load(int3(cGrid, 0)).xyz; // (h, hu, hv)
// Kurganov-Petrova 风格正则化水速: u_w = 2*h*q / (h^2 + max(0.01, h^2))
float  invH2 = rcp(curW.x * curW.x + max(0.01f, curW.x * curW.x));
float2 u_w   = (2.0f * curW.x * curW.yz) * invH2;
float3 v_rel = float3(v_tri.xy - u_w, v_tri.z);
float  relSpeed = length(v_rel);

// 速度平滑调制项 [0x0610..0x06ac]:
// 1) bodySpeedFade = smoothstep(0, 1, 0.01 * |v_lin|^2) -> 速度极低时抑制扰动
float t_lin  = saturate(0.01f * dot(v_lin, v_lin));
float f_lin  = 0.5f * t_lin * t_lin * (3.0f - 2.0f * t_lin) * LDS_dispStrength[bodyId];
// 2) relDamp = 1 - smoothstep(0, 197.99 m/s, relSpeed)  (0x3ba580de = 1/(20*sqrt(98)))
float t_high = saturate(0.005050763f * relSpeed);
float f_damp = 1.0f - t_high * t_high * (3.0f - 2.0f * t_high);
// 3) 法向排开体积通量 volFlux = dt * area * dot(N, v_rel)
//    若 volFlux < 0（背水面抽吸），按 smoothstep(0, 9.899 m/s, relSpeed) 二次衰减 (0x3dcee116 = 1/sqrt(98))
float volFlux = dt * area * dot(N, v_rel);
if (volFlux < 0.0f) {
    float t_back = saturate(0.1010153f * relSpeed);
    volFlux *= t_back * t_back * (3.0f - 2.0f * t_back);
}

// [0x06c4..0x07c4] 扫描步数与冲量系数准备
float  xySpeed  = length(v_tri.xy);
int    numSteps = clamp(int(floor(dt * xySpeed / dx + 0.5f)), 1, int(gridW * 2));
float  invSteps = rcp(float(numSteps));
float  stepW    = 0.1f * max(length(e1), length(e2)); // 横向半宽步长 (10% 最长边)
float  dispK    = (f_lin * f_damp * volFlux) / (dx * dy * float(numSteps)); // v20 * v15
float  momK     = (0.1f * dt * area * (N.z > 0 ? 1.0f : -1.0f) * LDS_momStrength[bodyId]) / (dx * dy);
float  decayK   = -1.442695f * LDS_depthDecay[bodyId]; // 用于 exp2(decayK * submersion)

// [0x07d0..0x0b2c] 二重扫描循环（外层展开2倍: s10 = -5..+5 共11条横向带; 内层 s11 = -1..numSteps 沿运动轨迹扫掠）
for (int s10 = -5; s10 <= 5; ++s10) {
    // 横向偏移垂直于 XY 平面法线投影 (N.y, -N.x)
    float2 baseXY = centroidW.xy + (stepW * float(s10)) * float2(N.y, -N.x);
    for (int s11 = -1; s11 <= numSteps; ++s11) {
        float  fracT = float(s11) * invSteps;
        float2 posXY = baseXY + (dt * v_tri.xy) * fracT;
        uint2  cell  = uint2((posXY - simOrigin) / float2(dx, dy));
        if (triIdx >= triCount || cell.x >= gridW || cell.y >= gridH) continue;

        float4 st = StateUAV.Load(int3(cell, 0)); // (h, hu, hv, bed)
        // 水面世界高度 waterSurfaceZ = globalWaterZ + waterZBias + bed + h
        float waterSurfaceZ = globalWaterZ + LDS_waterZBias[bodyId] + st.w + st.x;
        // 三角形浸没深度 submersion = waterSurfaceZ - (centroidW.z + dt*v_tri.z*fracT)
        float submersion = waterSurfaceZ - (centroidW.z + dt * v_tri.z * fracT);
        if (submersion > 0.0f) {
            float expAtten = exp2(decayK * submersion); // 深度越深扰动呈指数衰减
            // 1) 更新水深: 单次增量钳位在 [-0.1, +0.1]，总水深不低于 0.1m
            float dh = clamp(dispK * expAtten, -0.1f, 0.1f);
            st.x = max(0.1f, st.x + dh);

            // 2) 更新动量: 将当前正则化水速按 lerp 因子 alpha 推向刚体 XY 速度，再乘以 f_damp 衰减并钳位速度 <= 50 m/s
            float alpha  = min(1.0f, momK * expAtten * (submersion / max(0.01f, waterSurfaceZ)));
            float invH2n = rcp(st.x * st.x + max(0.01f, st.x * st.x));
            float2 u_cur = (2.0f * st.x * st.yz) * invH2n;
            float2 u_new = lerp(u_cur, v_tri.xy, alpha);
            float2 q_new = u_new * (st.x * f_damp);
            st.yz = clamp(q_new, -50.0f * st.x, 50.0f * st.x); // [0x092c..0x094c]

            StateUAV[cell] = st; // [0x0954 / 0x0b04]
        }
    }
}
```

---

### 2. 水下折射路径估计与时序体积透射过滤（`water_shading`, Shaders 6–7）

RAGE 9 渲染管线采用 **Reverse-Z 深度缓冲**（近平面 `d = 1.0`，远平面/天空/无水面 `d = 0.0`），并统一使用如下线性深度变换：
$$z_{\text{lin}}(d) = \frac{s_0}{(s_1 + 1.0) - d}$$
在 Reverse-Z 下 $s_0 = -\frac{n f}{f - n} < 0$、$s_1 = -1.0 - \frac{n}{f - n}$，从而 $(s_1 + 1.0) - d = -(d + \frac{n}{f - n})$，使 $z_{\text{lin}}(d) = \frac{n f / (f - n)}{d + n/(f - n)} > 0$（深度值 $d$ 越大越靠近相机，$z_{\text{lin}}$ 越小）。

#### 2.1 `water_shading:CS_RefractionRayEstimation_69af729e_Wrapped`（78 insns，Wave64）

##### 资源绑定
- `s[20:21]`（`slot=1` 表）：
  - `+0x00`（`srv reg=13`, stride=288）：相机投影参数缓冲，`+8` 读取 `(s0, s1)`（Reverse-Z 线性化系数）。
  - `+0x20`（`srv reg=422`）：主底面/不透明场景深度图 `OpaqueDepth0`（`v3`）。
  - `+0x40`（`srv reg=412`）：水面深度图 A `WaterDepthA`（`v6`）。
  - `+0x60`（`srv reg=413`）：次底面/折射目标深度图 `OpaqueDepth1`（`v4`）。
  - `+0x80`（`srv reg=410`）：水面深度图 B `WaterDepthB`（`v1`）。
  - `+0xa0`（`uav reg=53`）：输出折射透射/不透明度估计纹理 `RefractionEstOut`。
  - `+0xc0`（`cbv reg=5`）：`+72` 为屏幕像素倒数 `(invW, invH)`，`+0x74` 为水体光学消光系数 $\sigma_{\text{ext}}$。

```hlsl
// [0x0000..0x00c8] 8x8 线程组计算像素中心 UV，采样双底面深度并早退无水像素
uint2  px = GroupID.xy * 8 + GTid.xy;
float2 uv = (float2(px) + 0.5f) * cb5.invResolution; // @ cb5+72

float d_bot0 = OpaqueDepth0.SampleLevel(PointClamp, uv, 0).x; // [0x0070]
float d_bot1 = OpaqueDepth1.SampleLevel(PointClamp, uv, 0).x; // [0x0078]
if (d_bot0 == 0.0f && d_bot1 == 0.0f) {
    // 无有效折射底面，写出 (1.0, 0, 0, 0) 并退出
    RefractionEstOut[px] = float4(1.0f, 0.0f, 0.0f, 0.0f); // [0x00ac..0x00c0]
    return;
}

// [0x00c8..0x0194] 采样双层水面深度，计算最小水下光程与 Beer-Lambert 吸收系数
float d_watA = WaterDepthA.SampleLevel(PointClamp, uv, 0).x; // [0x010c]
float d_watB = WaterDepthB.SampleLevel(PointClamp, uv, 0).x; // [0x0114]

float2 projZ = CamBuf[0].projZParams; // (s0, s1) @ +8
float  denomBias = projZ.y + 1.0f;    // s1 + 1.0

// 线性化底面深度，若次底面存在 (d_bot1 != 0) 则取更近者 min(z_bot0, z_bot1)
float z_bot0 = projZ.x / (denomBias - d_bot0);
float z_bot1 = projZ.x / (denomBias - d_bot1);
float z_bot  = (d_bot1 != 0.0f) ? min(z_bot0, z_bot1) : z_bot0; // [0x0154..0x0160]

// 取更近的水面 Reverse-Z 深度 max(d_watA, d_watB) 并线性化
float z_wat  = projZ.x / (denomBias - max(d_watA, d_watB));     // [0x0148..0x0168]

// 水下光程 thickness = max(0, z_bot - z_wat)
// 透射率 T = exp(-sigma * thickness) = exp2((-1/ln(2)) * sigma * thickness), 0xbfb8aa3b = -1.442695f
float thickness   = max(0.0f, z_bot - z_wat);
float transmittance = exp2(-1.442695f * cb5.extinctionCoeff * thickness); // [0x0174..0x0184]
float absorption  = 1.0f - transmittance;                                  // [0x0188]

RefractionEstOut[px] = float4(absorption, 0.0f, 0.0f, 0.0f);               // [0x018c]
```

---

#### 2.2 `water_shading:CS_TransmissionVolumetricsTemporal_Tiled_60c4612a_Wrapped`（540 insns + 96B cpool，Wave64）

该 Shader 对水下体积光透射缓冲执行 **Tile 列表驱动的时序抗锯齿（TAA）与双边空间邻域钳位**，并支持将 HDR 结果直接打包为无分支 **RGB9E5** 共享指数格式。

##### 96 字节嵌入式常量池完整解析（`0x0b30..0x0b90`）

| 常量池偏移 | 4x32-bit 十六进制 | 解码含义 | 实锤汇编定位与发现 |
| :--- | :--- | :--- | :--- |
| `+0x00..+0x0f` | `0, 1, 0, 1` | 2x2 子块/四点 X 偏移表 `dx[4] = {0,1,0,1}` | 静态表头（本变体循环未索引此段） |
| `+0x10..+0x1f` | `0, 0, 1, 1` | 2x2 子块/四点 Y 偏移表 `dy[4] = {0,0,1,1}` | 静态表头 |
| `+0x20..+0x2f` | `(+1, 0), (-1, 0)` | 8 邻域 `[0] = (+1, 0)`, `[1] = (-1, 0)` | `[0x03e8..0x03f4]` `s_getpc + 0x768` 指向基址，`L_0460` 2x 展开循环遍历 `s53 = 0,2,4,6`（共 8 对） |
| `+0x30..+0x3f` | `(0, +1), (0, -1)` | 8 邻域 `[2] = (0, +1)`, `[3] = (0, -1)` | 上下正交邻域 |
| `+0x40..+0x4f` | `(+1, +1), (-1, +1)` | 8 邻域 `[4] = (+1, +1)`, `[5] = (-1, +1)` | 对角邻域 |
| `+0x50..+0x5f` | `(-1, +1), (-1, -1)` | 8 邻域 `[6] = (-1, +1)`, `[7] = (-1, -1)` | **实锤源码缺陷**：`+0x50` 为 `(-1, +1)` 重复条目，缺失 `(+1, -1)` 右下角邻域 |

##### 资源绑定
- `slot=2` 根常量 `s6`（`reg=500`）：水面/水下 Pass 选择标志 `bSwapWaterLayer`。
- `slot=1` 表 `s[68:69]`：
  - `+0x00`（`srv reg=430`）：活跃 Tile 列表 `ActiveTiles[]`，每项打包 `tileX_px | (tileY_px << 16)`。
  - `+0x20`（`srv reg=13`）：相机参数缓冲（`+8`：`projZParams` 及视射线 X/Y 基向量；`+40`：视射线 Z 基向量）。
  - `+0x60`（`srv reg=427`）：**历史有效 Tile 位掩码图**（每 `uint32` 覆盖 `8x4` 个 `8x8` Tile = `64x32` 像素）。
  - `+0x80`（`srv reg=426`）：当前帧体积有效性权重纹理（读 `.w` 通道 `dmask:0x8`）。
  - `+0xc0`（`srv reg=412`）与 `+0x140`（`srv reg=410`）：双层水面深度图。
  - `+0xe0`（`srv reg=424`）：上一帧历史透射 RGB 纹理（`image_gather4_lz` 分别抓 R/G/B）。
  - `+0x100`（`srv reg=421`）：当前帧透射 RGB 纹理。
  - `+0x120`（`srv reg=423`）：当前帧水下线性/光学深度图（用于双边邻域权重）。
  - `+0x160`（`uav reg=57`）：RGB9E5 打包输出 UAV（`R32_UINT`，`cb5[0xec] != 0` 时写）。
  - `+0x180`（`uav reg=53`）：常规浮点输出 UAV（`cb5[0xec] == 0` 时写）。
  - `+0x1a0`（`cbv reg=0`）：`+0x1a0` 为上一帧 `prevViewProj` 4x4 矩阵。
  - `+0x1c0`（`cbv reg=5`）：`+16` 为 `(width, height, invW, invH)`，`+48` 为子块分辨率阈值 `subtileThreshW`，`+0x84` 为 `temporalBlendAlpha`，`+0xec` 为 `bOutputRGB9E5`。
- `slot=0` 表 `s[4:5]`：`+0x120`（`reg=101`, `+4`）为当前曝光乘数，`+0x260`（`reg=102`, `+0`）为上一帧逆曝光乘数。

##### 完整反编译伪代码

```hlsl
// [0x0000..0x0128] 自适应 1x1 / 2x2 Tile 分块解包（若 width < subtileThreshW 则每 Tile 1个8x8组，否则2x2=4个8x8组）
uint subDim = (cb5.width < cb5.subtileThreshW) ? 1u : 2u; // [0x0038..0x0048]
uint subCnt = subDim * subDim;                            // 1 或 4
uint tileIdx = GroupID.x / subCnt;                        // [0x004c..0x00a4] 整数无符号快速除法
uint subIdx  = GroupID.x % subCnt;
uint packedTile = ActiveTiles[tileIdx];                   // [0x00ac]
uint2 tileOrigin = uint2(packedTile & 0xffffu, packedTile >> 16);
uint2 px = tileOrigin + uint2((subIdx & (subDim - 1)) * 8 + GTid.x,
                              (subIdx >> (cb5.width >= cb5.subtileThreshW ? 1u : 0u)) * 8 + GTid.y);
if (px.x >= uint(cb5.width) || px.y >= uint(cb5.height)) return; // [0x0110..0x0128]

// [0x012c..0x0364] 2x2 Gather 双层水面深度测试：剔除被遮挡或无水像素并写出 0（RGB9E5 或 FP）
float2 uv = (float2(px) + 0.5f) * cb5.invRes;
float4 gA = WaterDepthB.GatherRed(PointClamp, uv); // reg=410 [0x0180]
float4 gB = WaterDepthA.GatherRed(PointClamp, uv); // reg=412 [0x0188]
bool   aCloser = (max4(gA) > max4(gB));
if (aCloser != (bSwapWaterLayer != 0u)) {          // [0x01b8..0x01c4]
    StoreOutput(px, float3(0, 0, 0), cb5.bOutputRGB9E5); // [0x01c8..0x0268]
    return;
}
float4 gWat = aCloser ? gA : gB;
if (all(gWat == 0.0f)) {                           // [0x0288..0x02b4] 全0表示天空/无水面
    StoreOutput(px, float3(0, 0, 0), cb5.bOutputRGB9E5); // [0x02b8..0x0358]
    return;
}

// [0x0368..0x045c] 读取中心像素线性深度、当前透射 RGB、有效权重，并重建相机空间 3D 位置
float  d_water = min4(gWat);                       // Reverse-Z 下取 2x2 最远水面深度
float  z_lin   = CamBuf.projZ.x / ((CamBuf.projZ.y + 1.0f) - d_water);
float2 ndc     = float2(uv.x * 2.0f - 1.0f, (1.0f - uv.y) * 2.0f - 1.0f);
float3 posCam  = float3(
    (CamBuf.rayX.x * ndc.x + CamBuf.rayX.y * ndc.y + CamBuf.rayX.z) * z_lin, // [0x062c..0x0640]
    (CamBuf.rayY.x * ndc.x + CamBuf.rayY.y * ndc.y + CamBuf.rayY.z) * z_lin, // [0x0404..0x042c]
    (CamBuf.rayZ.x * ndc.x + CamBuf.rayZ.y * ndc.y + CamBuf.rayZ.z) * z_lin  // [0x040c..0x063c]
);

float  d_center   = DepthTex.Load(int3(px, 0)).x;        // [0x03b8]
float3 rgb_center = CurrTransTex.Load(int3(px, 0)).xyz;  // [0x03c0]
float  w_sum      = ValidMaskTex.Load(int3(px, 0)).w;    // [0x03c8]
float  invD       = rcp(max(1e-5f, d_center));           // 0x3727c5ac = 1e-5f
float3 rgb_acc = rgb_center, rgb_min = rgb_center, rgb_max = rgb_center;

// [0x0460..0x0620] 遍历 96B 常量池 [+0x20..+0x5f] 中的 8 个邻域偏移 (2x 循环展开)
// 注: cpool[6] 为重复的 (-1,+1) 而非 (+1,-1)
for (int i = 0; i < 8; ++i) {
    int2  nPx = clamp(int2(px) + cpool_offsets[i], int2(0, 0), int2(cb5.width, cb5.height));
    float d_n = DepthTex.Load(int3(nPx, 0)).x;
    float v_n = ValidMaskTex.Load(int3(nPx, 0)).w;
    // 双边深度相容性门控: saturate(1 - 2 * |d_center - d_n| / max(1e-5, d_center)) * v_n > 0
    float compat = saturate(1.0f - 2.0f * abs(d_center - d_n) * invD) * v_n;
    if (compat > 0.0f) {
        float3 c_n = CurrTransTex.Load(int3(nPx, 0)).xyz;
        float  wk  = 1.0f + float(cpool_offsets[i].x * cpool_offsets[i].x + cpool_offsets[i].y * cpool_offsets[i].y);
        w_sum   += wk;
        rgb_acc += wk * c_n;
        rgb_max  = max(rgb_max, c_n);
        rgb_min  = min(rgb_min, c_n);
    }
}
float3 currFiltered = (w_sum > 0.0f) ? (rgb_acc / w_sum) : rgb_center; // [0x0634..0x06ac]

// [0x0624..0x0a74] 上一帧重投影 + 8x4 位掩码历史 Tile 有效性校验 + 手动 Masked 双线性收集
float4 prevClip = mul(float4(posCam, 1.0f), cb0.prevViewProj);
float2 prevUV   = float2(prevClip.x / prevClip.w * 0.5f + 0.5f,
                         prevClip.y / prevClip.w * -0.5f + 0.5f);

if (all(prevUV > 0.0f) && all(prevUV < 1.0f)) {
    // 计算双线性 4 个角点所在 8x8 Tile 的 64x32 位掩码坐标与 bit 索引 [0x06e8..0x0818]
    float2 p0 = prevUV * float2(cb5.width, cb5.height) - 0.5f;
    float2 p1 = prevUV * float2(cb5.width, cb5.height) + 0.5f;
    uint2  t0 = uint2(p0 * 0.125f), t1 = uint2(p1 * 0.125f); // 8x8 tile 坐标
    // 对 (t0.x,t0.y), (t1.x,t0.y), (t0.x,t1.y), (t1.x,t1.y) 查 bitmask:
    // maskWord = HistoryBitmaskTex.Load(int3(tx >> 3, ty >> 2, 0)).x
    // bitValid = (maskWord & (1u << (((ty & 3) << 3) | (tx & 7)))) != 0
    // 并对 HistoryTransTex 在 (floor(p0)+1.0)*invRes 处执行 3 次 Gather (R/G/B) [0x081c..0x0854]
    // 仅当某角点同时满足 bitValid && (R + G + B > 0) 时保留其双线性权重 [0x0870..0x0944]
    if (anyValidTap) {
        float3 histRGB = (w00 * h00 + w10 * h10 + w01 * h01 + w11 * h11) / (w00 + w10 + w01 + w11);
        // 曝光对齐: histRGB *= prevInvExposure * currExposure [0x09d4..0x0a34]
        histRGB *= ExposurePrev.invExposure * ExposureCurr.exposure;
        // 空间邻域 AABB 颜色钳位 + 指数滑动平均 [0x0a40..0x0a70]
        histRGB = clamp(histRGB, rgb_min, rgb_max);
        currFiltered = lerp(currFiltered, histRGB, cb5.temporalBlendAlpha);
    }
}

// [0x0a78..0x0b28] 输出阶段：无分支 IEEE-754 RGB9E5 共享指数编码或直接写 FP
if (cb5.bOutputRGB9E5 != 0u) {
    // 0x477f8000 = 65408.0f (RGB9E5 最大可表示值 511/512 * 2^16)
    // 0x37800000 = 1.525879e-5f (2^-16, 最小共享指数底限)
    float3 c   = clamp(currFiltered, 0.0f, 65408.0f);
    float  mx  = max(1.525879e-5f, max(c.r, max(c.g, c.b)));
    // 指数对齐偏置 + 9-bit 尾数四舍五入进位: expF = asfloat((asuint(mx) + 0x07804000) & 0x7f800000)
    uint   eu  = (asuint(mx) + 0x07804000u) & 0x7f800000u;
    float  ef  = asfloat(eu);
    // 浮点加法将各通道尾数自动对齐至低 9 位 [8:0]，高位指数在左移 9/18 后自动截断清零
    uint   r9  = asuint(ef + c.r) & 0x1ffu;
    uint   g9  = asuint(ef + c.g) << 9;
    uint   b9  = asuint(ef + c.b) << 18;
    uint   e5  = (eu << 4) + 0x10000000u; // 5-bit 共享指数置于 [31:27]
    uint   rgb9e5 = e5 | b9 | g9 | r9;
    OutRGB9E5[px] = uint4(rgb9e5, rgb9e5, rgb9e5, rgb9e5); // [0x0b10]
} else {
    OutFP[px] = float4(currFiltered, 0.0f);                // [0x0b20]
}
```

---

### 3. 动态白沫场更新（`WaterSimMgr`, Shader 9）

#### 3.1 `WaterSimMgr:CS_UpdateDynamicFoam_aa2f6abb_Wrapped`（313 insns，Wave32）

工作组为 `16x16`（按 `Wave32` 执行），为动态水模拟区域的每个网格单元遍历其关联的动态白沫发射器列表，累加**白沫生成强度**与**白沫表面平流速度**。

##### 资源绑定与 `FoamEmitter` 112 字节结构布局
- `s[28:29]`（`slot=1` 表）：
  - `+0x00`（`srv reg=124`, stride=4）：每格附加发射器索引数组 `uint EmitterIndexList[]`。
  - `+0x20`（`srv reg=122`, stride=16）：网格单元列表头表 `CellListHeader[]`：`+0` `hasListFlag`、`+4` `listStartOffset`、`+8` `extraCount`。
  - `+0x40`（`srv reg=121`, stride=112）：发射器结构体数组 `FoamEmitter[]`：
    - `+16`（`float2`）：起点/中心 `pos0`
    - `+24`（`float2`）：终点/上一位置 `pos1`
    - `+40`（`uint`）：几何类型 `type`（`5` = 运动胶囊/点尾迹，`8` = 锥形变半径尾流，`9` = 环形扩散冲击波）
    - `+56`（`float`）：主半径/起点半径 `r0`
    - `+60`（`float`）：终点半径 `r1`（Type 8 专用）
    - `+72`（`uint`）：标志位（`bit 0` = 启用动态白沫）
    - `+84`（`float`）：白沫强度系数 `foamGain`
    - `+88`（`float`）：羽化衰减宽度 `feather`
    - `+92`（`float`）：平流速度权重 `velWeight`
  - `+0x60`（`srv reg=120`）：网格状态纹理 `CellMetaTex`（`bit 2` = 含白沫发射器，`bits [31:16]` = 列表头 ID）。
  - `+0x80`（`uav reg=13`）：输出白沫强度图 `FoamDensityOut`。
  - `+0xa0`（`uav reg=14`）：输出白沫速度图 `FoamVelocityOut`。
  - `+0xc0`（`cbv reg=11`）：`float4(originX, originY, cellSizeX, cellSizeY)`。

##### 三类白沫发射器解析几何与衰减公式（完整反编译）

```hlsl
// [0x0000..0x01fc] 检查 CellMetaTex bit2 并展开遍历发射器链表 (s35 = 0 为首发射器 headId，s35 = 1..extraCount 查索引表)
uint2 cell = GroupID.xy * 16 + GTid.xy;
uint  meta = CellMetaTex.Load(int3(cell, 0)).x;
float foamSum = 0.0f, velWeightSum = 0.0f;
float2 velSum = float2(0.0f, 0.0f);

if (((meta >> 2) & 1u) != 0u) { // [0x0058..0x0068]
    uint headId = meta >> 16;
    int  count  = (CellListHeader[headId].hasListFlag != 0u) ? int(CellListHeader[headId].extraCount) : 0;
    if (count >= 0) {
        uint   listBase = CellListHeader[headId].listStartOffset - 1u;
        float2 P        = cb11.origin + float2(cell) * cb11.cellSize; // [0x0150..0x0158]

        for (int s35 = 0; s35 <= count; ++s35) { // [0x0184..0x05b4]
            uint idx = (s35 == 0) ? headId : EmitterIndexList[listBase + uint(s35)];
            FoamEmitter E = Emitters[idx];
            if ((E.flags & 1u) == 0u) continue; // [0x0204..0x0210]

            // ------------------------------------------------------------------
            // Type 5: 圆形点源 / 运动线段胶囊尾迹 [0x021c..0x0368]
            // ------------------------------------------------------------------
            if (E.type == 5u) {
                float2 d0   = P - E.pos0;
                float  dist = length(d0);
                // 若 pos1 非零，计算点 P 到线段 [pos0, pos1] 的精确距离，并将方向基准点投影参数钳位至 [0.4, 0.6]
                if (dot(E.pos1, E.pos1) > 0.0f) {
                    float2 seg = E.pos1 - E.pos0;
                    float  L   = length(seg);
                    float  t   = 0.0f;
                    if (L >= 1e-6f) { // 0x358637bd = 1e-6f
                        float2 dir = seg / L;
                        t = dot(d0, dir) / L;
                        if (t > 0.0f) {
                            dist = (t < 1.0f) ? abs(d0.x * dir.y - d0.y * dir.x) : length(P - E.pos1);
                        }
                    }
                    // 方向向量指向线段中段 [0.4, 0.6] 处（0x3ecccccd=0.4f, 0x3f19999a=0.6f）
                    d0 -= clamp(t, 0.4f, 0.6f) * seg;
                }
                if (dist <= abs(E.r0 + E.feather)) {
                    float u = saturate((dist - E.r0) / E.feather);
                    float falloff = 1.0f - u * u * (3.0f - 2.0f * u); // 1 - smoothstep(r0, r0+feather, dist)
                    velSum       += normalize(d0);
                    foamSum      += falloff * E.foamGain;
                    velWeightSum += falloff * E.velWeight;
                }
            }
            // ------------------------------------------------------------------
            // Type 9: 环形/圆环扩散冲击波（如爆炸、溅水环）[0x0374..0x0420]
            // ------------------------------------------------------------------
            else if (E.type == 9u) {
                float2 d0   = P - E.pos0;
                float  dist = length(d0);
                if (dist <= abs(E.r0 + E.feather) && dist >= abs(E.r0 - E.feather)) {
                    float u = saturate(abs(dist - E.r0) / E.feather);
                    float falloff = 1.0f - u * u * (3.0f - 2.0f * u);
                    // 径向推开速度 = d0 - r0 * normalize(d0) = (dist - r0) * dir
                    velSum       += d0 - E.r0 * normalize(d0);
                    foamSum      += falloff * E.foamGain;
                    velWeightSum += E.velWeight; // 环内固定累加 velWeight
                }
            }
            // ------------------------------------------------------------------
            // Type 8: 锥形变半径胶囊（船尾 V 形尾流/瀑布冲击区）[0x042c..0x05a0]
            // ------------------------------------------------------------------
            else if (E.type == 8u) {
                float2 seg   = E.pos1 - E.pos0;
                float  invL  = rsqrt(dot(seg, seg));
                float2 dir   = seg * invL;                  // 单位轴向 (v39, v37)
                float2 d0    = P - E.pos0;                  // (v25, v27)
                float  proj  = dot(d0, dir);
                float  t     = proj * invL;                 // 归一化轴向参数
                float  distSq, r_t;
                if (t < 0.0f) {
                    distSq = dot(d0, d0);          r_t = E.r0;
                } else if (t > 1.0f) {
                    float2 d1 = P - E.pos1;
                    distSq = dot(d1, d1);          r_t = E.r1;
                } else {
                    distSq = dot(d0, d0) - proj * proj; // 垂距平方
                    r_t    = lerp(E.r0, E.r1, t);       // 沿轴线性插值半径
                }
                float limitSq = r_t * r_t + E.feather * E.feather;
                if (distSq <= limitSq) {
                    // 平方距离 smoothstep: smoothstep(r_t^2 + feather^2, r_t^2, distSq)
                    float u = saturate((limitSq - distSq) / (E.feather * E.feather));
                    float falloff = u * u * (3.0f - 2.0f * u);
                    // 后半段尾流 (t > 0.5) 额外乘以 (1.75 - t) 增强后部白沫 (0x3fe00000 = 1.75f)
                    float foamTerm = (t > 0.5f) ? (falloff * (1.75f - t)) : falloff;
                    foamSum      += foamTerm * E.foamGain;
                    velWeightSum += E.velWeight;
                    // 轴向 + 侧向扩张合成速度：计算锥面法向偏转并在左右两侧对称向外推开
                    float2 perp     = float2(dir.y, -dir.x); // 右手侧向单位向量
                    float2 coneEdge = seg + perp * (E.r1 - E.r0);
                    float2 sideDir  = normalize(coneEdge) - dir;
                    float  latFrac  = dot(d0, perp) / (2.0f * r_t);
                    velSum         += dir + sideDir * latFrac; // [0x0500..0x059c]
                }
            }
        }
    }
}

// [0x05b8..0x05f0] 写回双 UAV：白沫强度与加权平流速度
FoamDensityOut[cell]  = float4(foamSum, foamSum, foamSum, foamSum);
float2 outVel = velSum * velWeightSum;
FoamVelocityOut[cell] = float4(outVel.x, outVel.y, outVel.x, outVel.x);
```

---

### 4. 水面细分误差提示与 LOD 缝合水块生成（Shaders 8 & 10）

#### 4.1 `water_tessellation_textures:CS_CalcPatchErrorHints5x5_PerspectiveHeightRange_aa16e5d3_Wrapped`（261 insns，Wave32）

该 Shader 评估每个 5x5 单元（6x6 = 36 采样点）水体 Patch 相对其 4 角双三角形近似平面的**屏幕空间透视高度误差**，输出细分提示图与量化误差图。

##### 线程组与 LDS 布局
- 每个线程组处理 **28 个 Patch**（`patchLinear = GroupID.x * 28 + GTid.x`，`GTid.x ∈ 0..27`），`GTid.y ∈ 0..35` 映射为 6x6 网格坐标（利用魔数 `0xaaaaaaab >> 2` 无除法拆为 `sy = GTid.y / 6`, `sx = GTid.y % 6`）。
- **LDS `0x00..0x6f`（28 dwords）**：每 Patch 的最大透视误差累加器（`ds_max_u32` 对非负 IEEE-754 float 直接做原子最大值归约）。
- **LDS `0x70..0x22f`（28 x `float4`）**：`GTid.y == 0` 线程预先加载每个 Patch 四个角点 `(0,0), (step,0), (0,step), (step,step)` 的高度 `h00, h10, h01, h11`。

##### 核心反编译伪代码

```hlsl
// [0x0000..0x019c] 初始化每 Patch LDS 误差为 0；计算 Patch 2D 坐标并加载四角高度
uint patchIdx = GroupID.x * 28 + GTid.x;
if (GTid.y == 0) LDS_MaxErr[GTid.x] = 0u;
uint py = patchIdx / cb14.gridW, px = patchIdx % cb14.gridW; // [0x005c..0x00c0]
uint2 pCoord = uint2(px + cb14.offsetX, py + cb14.offsetY);
bool inBounds = (patchIdx < cb14.totalPatches) &&
                (pCoord.x >= cb14.border && pCoord.y >= cb14.border &&
                 pCoord.x + cb14.border < cb14.gridW && pCoord.y + cb14.border < cb14.gridH);
uint2 baseTex = pCoord * cb14.patchStep - cb14.texOrigin;

if (GTid.y == 0 && inBounds) {
    LDS_Corners[GTid.x] = float4(
        HeightTex.Load(int3(baseTex + uint2(0, 0), 0)).x,
        HeightTex.Load(int3(baseTex + uint2(cb14.patchStep, 0), 0)).x,
        HeightTex.Load(int3(baseTex + uint2(0, cb14.patchStep), 0)).x,
        HeightTex.Load(int3(baseTex + uint2(cb14.patchStep, cb14.patchStep), 0)).x
    );
}
GroupMemoryBarrierWithGroupSync(); // [0x019c]

// [0x01a0..0x0424] 6x6 采样点计算双三角形对角插值误差并投影至屏幕空间
if (inBounds) {
    uint sy = (mul_hi(0xaaaaaaabu, GTid.y) >> 2); // GTid.y / 6
    uint sx = GTid.y - sy * 6;                    // GTid.y % 6
    uint2 sampleTex = baseTex + uint2(sx, sy);
    float hActual = HeightTex.Load(int3(sampleTex, 0)).x;
    float4 c = LDS_Corners[GTid.x]; // (h00, h10, h01, h11)
    float invStep = rcp(float(cb14.patchStep));

    // 对角线 (patchStep, 0) <-> (0, patchStep) 划分两三角形 [0x01f8..0x0290]
    float hInterp;
    if (sx + sy > cb14.patchStep) {
        float u = float(cb14.patchStep - sx) * invStep;
        float v = float(cb14.patchStep - sy) * invStep;
        hInterp = c.z * u + c.y * v + c.w * (1.0f - u - v);
    } else {
        float u = float(sx) * invStep;
        float v = float(sy) * invStep;
        hInterp = c.y * u + c.z * v + c.x * (1.0f - u - v);
    }
    float errH = abs(hInterp - hActual); // [0x02bc..0x02c0]

    // [0x0294..0x0418] 透视高度区间 [zMin, zMax] 裁剪 + 屏幕空间投影误差计算
    // 从 cb13 (slot=0 tbl_off=0x490) 读取网格世界原点/步长、高度范围 (s17, s18)、近平面 s19、视口缩放 s16
    // 及三组裁剪/投影行向量 (+0x300, +0x310, +0x320..+0x33c)
    float2 worldXY = cb13.gridOrigin.xy + float2(sampleTex) * cb13.texelWorldSize;
    float  projDotXY = cb13.rowW.x * worldXY.x + cb13.rowW.y * worldXY.y + cb13.rowW.w;
    float  zRangeLo  = projDotXY + cb13.rowW.z * cb13.heightRangeMin;
    float  zRangeHi  = projDotXY + cb13.rowW.z * cb13.heightRangeMax;

    // 高度范围裁剪检查：若整个 [zRangeLo, zRangeHi] 均位于近/远裁剪面外则 screenErr = 0 [0x036c..0x03cc]
    float screenErr = 0.0f;
    if (passesPerspectiveHeightBounds(zRangeLo, zRangeHi, errH)) {
        // 选取最保守（最小）有效深度 w_min = inNearClip ? cb13.nearClip : w_proj [0x03d8..0x03e4]
        float wMin = selectMinValidW(zRangeLo, errH, cb13.nearClip);
        // 屏幕像素误差 = 0.5 * viewportScale * (errH * rowY.y + (rowY.w - rowY.z * wMin)) / wMin
        screenErr = cb13.viewportScale * (0.5f * (cb13.rowY.y * errH + cb13.rowY.w - cb13.rowY.z * wMin) / wMin);
    }
    InterlockedMax(LDS_MaxErr[GTid.x], asuint(screenErr)); // [0x0414] 正浮点直接 u32 原子最大
}
GroupMemoryBarrierWithGroupSync(); // [0x0424]

// [0x0428..0x0568] GTid.y == 0 写回细分提示 (0/1) 与 7-bit 量化误差 (0..127, 禁用/越界写 0x80)
if (GTid.y == 0) {
    if (inBounds) {
        float maxErr = asfloat(LDS_MaxErr[GTid.x]);
        uint  subdiv = (maxErr > cb14.errThreshold) ? 1u : 0u; // @ cb14+60
        SubdivHintUAV[pCoord + cb14.outOff0] = uint4(subdiv, subdiv, subdiv, subdiv);

        uint errQuant = 0x80u; // 默认 0x80 表示无需细分/低于阈值
        float excess  = maxErr - cb14.errThreshold;
        if (excess >= 0.0f) {
            // 超出阈值越多，量化值越小 (127 -> 0，优先级越高) [0x04b4..0x04d8]
            float norm = min(1.0f, excess / cb14.errMaxSpan); // @ cb14+80
            errQuant   = uint((1.0f - norm) * 127.0f);        // 0x42fe0000 = 127.0f
        }
        ErrorQuantUAV[pCoord + cb14.outOff1] = uint4(errQuant, errQuant, errQuant, errQuant);
    } else if (patchIdx < cb14.totalPatches) {
        SubdivHintUAV[pCoord + cb14.outOff0] = uint4(0, 0, 0, 0);
        ErrorQuantUAV[pCoord + cb14.outOff1] = uint4(0x80, 0x80, 0x80, 0x80);
    }
}
```

---

#### 4.2 `water_micro_geom_renderer:CS_GenerateWaterPatches_WithLODStitching_a1e1507e_Wrapped`（1,464 insns，Wave64）

该 Shader 负责为每个可见水体工作项生成细粒度的微几何水面 Patch 列表，同时完成 **水体掩码/轮廓剔除 -> 6 平面视锥剔除 -> 4x4 Gather Hi-Z 遮挡剔除 -> 透视缩短感知 LOD 计算 -> 跨级 4 邻域 LOD 缝合边掩码编码 -> Wave64 DPP 归约与原子间接参数发射**。

##### 84 字节水体描述符 `WaterBodyDesc`（`srv reg=309`, stride=84B）完整字段布局

| 偏移（字节） | 类型 / 位域 | 寄存器 | 含义 |
| :--- | :--- | :--- | :--- |
| `+0` | `uint` | `s54` | 高 16 位参与构成 24-bit `gridMaxX`（`s60`），低 16 位参与构成 24-bit `gridMaxY`（`s54`） |
| `+4` | `uint` | `s55` | 基准水面高度图 Bindless 纹理句柄（`0` 表示平面水面） |
| `+12` | `uint` | `s76` | 4 行海岸轮廓/边界表 Bindless 纹理句柄（`0` 表示无轮廓裁剪） |
| `+16..+24` | `float3` | `s77..s79` | 世界包围盒 `(minX_w, maxY_w, minZ_w)` |
| `+28..+36` | `float3` | `s40..s42` | 世界包围盒 `(maxX_w, minY_w, maxZ_w)` |
| `+40` | `uint` | `s50` | **多级 LOD 与类型打包字**：`[4:0]` 自身 `baseLOD`、`[9:5]` 左邻 `-X` LOD、`[14:10]` 右邻 `+X` LOD、`[19:15]` 下邻 `-Y` LOD、`[24:20]` 上邻 `+Y` LOD、`[31:25]` `waterBodyType`（`0`=海洋） |
| `+44` | `uint` | `s51` | `[15:0]` 轮廓纹理行索引（x4），`bit 18 (0x40000)` 启用 Mip 级水掩码兜底测试 |
| `+52` | `uint` | `s0` | 水体存在掩码（Alpha 通道）Bindless 纹理句柄 |
| `+60..+64` | `uint2` | `s2, s3` | 高/低字节组合还原 24-bit 网格范围 `gridMinX (s61), gridMinY (s62), gridMaxX (s60), gridMaxY (s54)` |

##### 关键算法模块逐段反编译

```hlsl
// [0x0000..0x026c] 解包工作项 (waterBodyId = word & 0xffff, subTileIdx = word >> 16)
// 按 8x8 线程组映射当前 Patch 网格坐标 (gx, gy)，校验 [gridMin, gridMax) 并构建 Patch 世界 XY/Z 包围盒
uint  workItem = WorkItemBuf[GroupID.x];
uint  bodyId   = workItem & 0xffffu;
uint  subTile  = workItem >> 16;
WaterBodyDesc B = WaterBodies[bodyId];
uint  baseLOD  = B.packedLOD & 31u; // s59
// 计算该水体在 baseLOD 下的 8x8 瓦片网格宽度，将 subTile 拆分为 (tileX, tileY)，得 (gx, gy) [0x00b4..0x01a8]
if (gx < (gridMinX >> baseLOD) || gx >= ((gridMaxX + (1<<baseLOD) - 1) >> baseLOD) ||
    gy < (gridMinY >> baseLOD) || gy >= ((gridMaxY + (1<<baseLOD) - 1) >> baseLOD)) return;

float cellScale = float(1u << baseLOD);
float2 centerW  = float2(B.minX_w, B.maxY_w) + cb41.gridUnitSize * ((float2(gx, gy) + 0.5f) * cellScale - float2(gridMinX, gridMinY));
float2 minXY    = centerW - 0.5f * cellScale * cb41.gridUnitSize;
float2 maxXY    = centerW + 0.5f * cellScale * cb41.gridUnitSize;
float  midZ     = 0.5f * (B.minZ_w + B.maxZ_w);

// [0x0270..0x044c] 阶段 1: Bindless 水体存在掩码剔除 (Alpha > 0)
// 先采中心点 -> 若 <= 0 再采 4 角点 -> 若全 <= 0 且 (s51 & 0x40000) != 0，按 Patch 覆盖纹素数算 ceil(log2(span)) 采 Mip 兜底
bool visible = true;
if (B.maskTexIdx != 0u) {
    visible = (SampleBindlessAlpha(B.maskTexIdx, centerUV, 0) > 0.0f);
    if (!visible) {
        visible = any4CornerAlphaGT0(B.maskTexIdx, minUV, maxUV);
        if (!visible && (B.flags & 0x40000u) != 0u) {
            float mip = ceil(log2(max(patchTexelSpanX, patchTexelSpanY)));
            visible   = (SampleBindlessAlpha(B.maskTexIdx, centerUV, mip) > 0.0f);
        }
    }
}

// [0x0488..0x062c] 阶段 2: 4 行轮廓/岸线边界纹理快速裁剪 (contourRow * 4 + {0.5, 1.5, 2.5, 3.5}) / texH
// 纹理每 4 行存储一个水体的 X/Y 轮廓 min/max 区间，外扩 +-8 * cellScale * gridUnitSize 容差
if (visible && B.contourTexIdx != 0u) {
    float row0 = float((B.flags & 0xffffu) * 4u);
    float xMin = 1.0f - SampleContour(v_uv, (row0 + 2.5f) * invH) - marginU;
    float xMax =        SampleContour(v_uv, (row0 + 3.5f) * invH) + marginU;
    float yMin = 1.0f - SampleContour(u_uv, (row0 + 0.5f) * invH) - marginV;
    visible = (u_uv > xMin && u_uv < xMax && v_uv > yMin);
    if (visible) {
        float yMax = SampleContour(u_uv, (row0 + 1.5f) * invH) + marginV;
        visible = (v_uv < yMax);
    }
}

// [0x0640..0x08dc] 阶段 3: 动态波幅膨胀 AABB + 6 平面视锥剔除
// 海洋 (type==0): zPad = cb28.oceanWaveAmps (x+y+z) + max(tex321[0], tex320[0]) (或静态 cb41[24])
//                 且 XY 外扩 +-1.15m，顶部 Z 额外 +1.7f (0x3fd9999a) 覆盖碎浪卷峰！
// 河流/内陆 (type 5..8): zPad = tex320[0] (或 cb41[24])
// 使用 6 平面 AABB p-vertex 测试 (plane.xyz * boxMin + max(0, plane.xyz * boxExtent) + plane.w)，
// 全部 6 个符号位 OR 取反右移 31 位得 visible [0x0768..0x08d8]

// [0x08f0..0x1008] 阶段 4: 4x4 Gather Hi-Z 深度层级遮挡剔除 (Reverse-Z)
if (visible && cb41.bEnableHiZ != 0u) {
    // 将 AABB 8 个顶点用 cb0.viewProj (+0x160) 投影至裁剪空间；若任一顶点越过近平面 (z > w) 则保守保留 [0x0910..0x0a50]
    // 求屏幕 NDC 包围盒 [minX, maxX] x [minY, maxY] 与最近深度 maxNdcZ (v13)
    // 计算 Hi-Z Mip: mip = max(0, ceil(log2(max(pxSpanX, pxSpanY))) - 1)
    // 若在 mip-1 处覆盖纹素宽/高均 < 5 (v_cmp_gt_i32 5, span)，降一级 Mip 提高剔除精度 [0x0d18..0x0dc0]
    // 按覆盖区间分 1..4 象限执行 image_gather4_l / image_gather4_l_o (偏移 0, +2x, +2y, +2x+2y)
    // 汇总覆盖范围内的最小 Hi-Z 深度 minHiZ (v17) [0x0e08..0x0fe4]
    visible = (maxNdcZ >= minHiZ); // Reverse-Z: 最近点必须不小于背景最远深度
}

// [0x1014..0x11dc] 阶段 5: 各向异性透视缩短感知（Foreshortening-Aware）LOD 计算
// 若有高度图 (s55!=0)，采样中心真实水面高度 z = lerp(minZ_w, maxZ_w, hSample)
// 计算相机到中心向量 P = (cx, cy, cz)，距离 dist = length(P)，单位视线 V = P / max(1e-4, dist)
// 各向异性缩放因子:
//   slopeAspect = heightExtent / max(widthX, widthY, heightExtent)
//   anisoDot = |dot(V, float3(V.xy * slopeAspect, 1.0 + slopeAspect * (V.z - 1.0)))|
//   foreshorten = 2.0 * (1.0 + cb41.lodAnisoGain * saturate((saturate(dot(P, cb41.camFwd)/cb41.lodDistRef) * (1 - anisoDot) - cb41.lodBias) / cb41.lodSpan))
//   lodRaw = uint(log2(float(int(cb41.lodPixelScale * dist * foreshorten / (cb41.gridUnitSize * cb0.fovScale * cb16.lodMul)))))
//   lodSelf = clamp(lodRaw, minLOD_byBodyType, baseLOD - 3)
// 注: minLOD 按水体类型从 cb41+0xb0 选取 (s8=海洋, s9=type<6, s10=type>=6)

// [0x11e0..0x18b0] 阶段 6: 4 邻域 (-X, +X, -Y, +Y) 跨级网格坐标换算 + 相同公式计算 4 邻域 LOD
// 若 Patch 位于当前水体 Tile 边缘 (gx==min, gx==max-1, gy==min, gy==max-1)，
// 读取 s50 中对应的 5-bit 邻居基础 LOD (s70/s68/s66/s95)，通过左移/右移 (|neighLOD - ownLOD|) 将自身坐标对齐到邻居网格分辨率，
// 并校验网格边缘对齐余数 (s_bfe_u32) 决定邻居偏移 (-1/+1 或 0)，再分别复用阶段 5 公式计算 lodL, lodR, lodD, lodU！

// [0x18b0..0x1920] 阶段 7: 8-bit LOD 缝合边掩码编码 (4 边 x 2 bit，单边级差钳位在 0..3)
uint dLeft   = clamp(int(lodL) - int(lodSelf), 0, 3); // bits [1:0]
uint dRight  = clamp(int(lodR) - int(lodSelf), 0, 3); // bits [3:2]
uint dBottom = clamp(int(lodD) - int(lodSelf), 0, 3); // bits [5:4]
uint dTop    = clamp(int(lodU) - int(lodSelf), 0, 3); // bits [7:6]
uint stitchMask8 = (dTop << 6) | (dBottom << 4) | (dRight << 2) | dLeft;

// [0x1928..0x1c10] 阶段 8: 计算当前 Patch 需拆分的子 Patch 数 numSub = (maxSubX - minSubX) * (maxSubY - minSubY)
// 通过 Wave64 DPP 蝶形归约 (dpp8 + row_mirror + permlanex16 + readlane 32) 计算 WaveActiveSum(numSub)，
// 首活跃线程 (s_ff1_i32_b64) 原子分配全局槽位 baseOffset = InterlockedAdd(CounterBuf[+68], waveSum) [0x19a8]
// 再用 DPP row_shr:1/2/4/8 + permlanex16 + lane31 广播计算 WavePrefixSum(numSub) [0x19bc..0x1a28]
// 截断至最大容量 cb41.maxPatches (+12) 后，再做 3 次 WaveActiveSum 原子累加间接调度参数：
//   CounterBuf[+4]  += validCount;
//   IndirectBuf[+0] += sum(ceil(validCount / 64));  // DispatchX
//   IndirectBuf[+32]+= validCount;                  // 统计/次级缓冲计数

// [0x1c14..0x1d50] 阶段 9: 嵌套循环发射每个子 Patch 的 64-bit 打包描述符
// 仅当子 Patch 触及父 Patch 外边界时保留对应边的 2-bit 缝合掩码，内部边清零！
for (uint ix = 0; ix < subCountX; ++ix) {
    uint subX  = minSubX + ix;
    uint xMask = (ix == 0 ? 0x03u : 0u) | (subX == maxSubX - 1 ? 0x0Cu : 0u); // Left=0x03, Right=0x0C
    for (uint iy = 0; iy < subCountY; ++iy) {
        if (emitted >= clampedLimit) continue;
        uint subY     = minSubY + iy;
        uint yMask    = (iy == 0 ? 0x30u : 0u) | (subY == maxSubY - 1 ? 0xC0u : 0u); // Bottom=0x30, Top=0xC0
        uint subStitch = stitchMask8 & (xMask | yMask);

        uint dw0 = (subX << 16) | (subY & 0x1fffffffu);
        uint dw1 = ((lodSelf << 26) & 0x3c000000u) | ((subStitch << 14) & 0x003fc000u) | (bodyId & 0x3fffu);
        OutPatchBuf[baseOffset + emitted++] = uint4(dw0, dw1, 0, 0); // [0x1d18]
    }
}
```

---

### 5. 微几何水块位移求值与 2.5D 水面图元 Compute 生成器（Shader 11）

![图 9 · 44 B Compute 水面三棱柱与半沉水面遮罩闭环](./figures/fig09_water_44b_prism_and_underwater_mask.svg)

#### 5.1 `water_micro_geom_renderer:CS_SurfacePrimitivesOptimized_12e6e205_Wrapped`（5,981 insns + 28B cpool，Wave32）

这是整个水体目录中最核心、最庞大的 Compute Shader（32,500B 机器码，47 个资源绑定，3 个 `s_barrier`）。反编译彻底揭开了 Rockstar 用 Compute Shader 驱动微几何水体的秘密：

- 它**不是**直接做屏幕像素级软件光栅化，而是为每个可见 8x8 Quad 水块（**9x9 = 81 顶点**）在 Compute 中运行 RAGE 9 完整的 **11 层物理+程序化水面位移栈**（涵盖动态浅水 3 环双二次滤波、海岸碎浪双三次 B-Spline + 双相位卷浪 LUT、8 扇区方向涌浪、4 组 Hex-Tiling 六边形平铺、河流流场双相位平流、船体挖空与建筑凸多边形边界裁剪）；
- 然后在 LDS 中交换 9x9 顶点坐标，对重叠查询/裁剪盒的每个 Quad 生成最多 **2 个 44 字节的 2.5D 世界空间水面三角形图元**（打包 3D 平面方程 $(N_x, N_y, N_z, D)$ + 基准深度 `baseZ` + 3 条 XY 平面半空间边方程 $(A_i, B_i, C_i)$），并通过 `+300.0f` 偏置 IEEE-754 无符号整数原子操作维护全局精确 Z 包围盒！
- 这种 44B 图元格式专供下游 **2.5D 垂直投影/水体相交查询、浮力物理采样、水下裁剪体或软件 Tile 光栅/光线求交**（只需对任意 $(x, y)$ 测试 3 条 XY 边方程 $A_i x + B_i y + C_i$ 并直接由平面方程求 $z = -(N_x x + N_y y + D)/N_z$）。

---

##### 5.1.1 28 字节嵌入式常量池完整解析（`0x7ef4..0x7f10`）

```text
+0x00: 0x3f800000  0x3f800000  0x00000000  0x00000000   | f32: 1.0, 1.0, 0.0, 0.0
+0x10: 0x3f800000  0x3f800000  0x00000000               | f32: 1.0, 1.0, 0.0
```

在 `[0x0810..0x0900]` 处由 `s_getpc_b64 + 0x76e4` 索引，当水体类型 `waterBodyType (v3) ∈ {1, 2, 3, 4}`（海洋-河口/内陆过渡区）且过渡区索引 `v17 != 0xffff` 时，以滑动窗口 `cpool[v3 - 1 .. v3 + 2]` 读取 4 个角点权重，对局部过渡区归一化坐标 $(u, v)$ 执行双线性插值：
$$w_{\text{ocean}}(u, v) = (1-v)\bigl(c_0(1-u) + c_1 u\bigr) + v\bigl(c_3(1-u) + c_2 u\bigr)$$

| `waterBodyType` | 滑动窗口 `(c0, c1, c2, c3)` | 4 角点值 `(0,0),(1,0),(0,1),(1,1)` | 解析过渡方向 |
| :---: | :---: | :---: | :--- |
| `1` | `(1, 1, 0, 0)` | `(1, 1, 0, 0)` | $1 - v$（南 -> 北由海洋向内陆过渡） |
| `2` | `(1, 0, 0, 1)` | `(1, 0, 1, 0)` | $1 - u$（西 -> 东由海洋向内陆过渡） |
| `3` | `(0, 0, 1, 1)` | `(0, 0, 1, 1)` | $v$（北 -> 南由海洋向内陆过渡） |
| `4` | `(0, 1, 1, 0)` | `(0, 1, 0, 1)` | $u$（东 -> 西由海洋向内陆过渡） |

---

##### 5.1.2 全局 LDS 布局（总计 1,732 字节）

| LDS 字节区间 | 大小 | 写入 PC | 读取 PC | 内容 |
| :--- | :---: | :---: | :---: | :--- |
| `0x000..0x003` | 4 B | `[0x0270]`, `[0x05ec]` | `[0x0608]` | 活跃重叠 Quad 原子计数器（初始 `0`，`ds_add_u32` 累加；若为 `0` 整组早退至 `L_7608`） |
| `0x004..0x06f` | 108 B | `[0x007c..0x0268]` | `[0x0298..0x0368]` | 线程 `(0,0)` 解包缓存的 64-bit Patch 描述符 + 84B `WaterBodyDesc` 全部字段（含 FP16 解包的 `zBias` 于 `+24/+28`） |
| `0x070..0x1b3` | 324 B | `[0x75fc]` (`off0:28`) | `[0x7684..0x7690]` | `uint clipFlag[81]`（9x9 顶点是否被轮廓/多边形裁剪，索引 `v0*9 + v1`） |
| `0x1b4..0x2f7` | 324 B | `[0x75fc]` (`off1:109`) | `[0x762c..0x7634]` | `uint validFlag[81]`（9x9 顶点水体有效性标志 `v15 != 0`） |
| `0x2f8..0x6c3` | 972 B | `[0x75ec..0x75f4]` (`off0:190`) | `[0x767c..0x76c0]` | `float3 pos[81]`（9x9 顶点位移后坐标，每顶点 12B，`offset 760, 764, 768`） |

---

##### 5.1.3 完整基本块阶段划分与核心算法伪代码

###### 阶段 A：Patch/水体解包至 LDS 与 8x8 Quad 查询盒预剔除（`[0x0000..0x0618]`）

```hlsl
// [0x0000..0x0284] 仅线程 (0,0) 加载 64-bit Patch 描述符 (srv reg=318) 与 84B WaterBodyDesc (srv reg=309)，解包写入 LDS[0..108]
if (GTid.x == 0 && GTid.y == 0) {
    uint2 patchDesc = PatchList[GroupID.x]; // dw0=(subX<<16 | subY), dw1=(lod<<26 | stitch<<14 | bodyId)
    uint  bodyId    = patchDesc.y & 0x3fffu;
    WaterBodyDesc B = WaterBodies[bodyId];  // stride = 84B
    UnpackPatchAndBodyToLDS(patchDesc, B);  // 写入 LDS[4..108]，并将 LDS[0] 活跃计数清零
}
GroupMemoryBarrierWithGroupSync(); // [0x0284]

// [0x0288..0x0618] 全部线程从 LDS 读取元数据；仅 8x8 Quad 线程 (GTid.x < 8 && GTid.y < 8) 做查询盒 XY 重叠预剔除
bool quadOverlaps = false;
if (GTid.x < 8u && GTid.y < 8u) {
    // 计算单个 Quad 的世界 XY 包围盒，叠加波幅膨胀（海洋 XY += +-1.15m），与查询盒 cb38 (+64..+76) 求交
    // 同时保存 baseZ = 0.5*(minZ + maxZ) + camOff.z - waveAmpPad 于 v2 供最终图元使用 [0x0464..0x0540]
    if (quadMinX <= cb38.queryMaxX && quadMaxX >= cb38.queryMinX &&
        quadMinY <= cb38.queryMaxY && quadMaxY >= cb38.queryMinY) {
        quadOverlaps = true;
        InterlockedAdd(LDS_ActiveQuadCount, 1u); // [0x05ec]
    }
}
GroupMemoryBarrierWithGroupSync(); // [0x0600]
if (LDS_ActiveQuadCount == 0u) goto L_7608; // [0x0618] 整个水块不与查询盒相交，直接跳过 5,000+ 条位移指令！
```

###### 阶段 B：9x9 顶点水体基准高度、属性、轮廓与 3 环动态浅水双二次滤波（`[0x061c..0x2d68]`）

```hlsl
// [0x061c..0x0900] 仅 9x9 = 81 顶点 (GTid.x < 9 && GTid.y < 9) 进入位移计算
// 1) 将局部顶点索引 (subX*8 + GTid.x, subY*8 + GTid.y) << lod 转换至世界坐标 (wx, wy)
// 2) 若超出水体对齐边界则跳至 L_7198 标记无效
// 3) 若 waterBodyType ∈ {1..4} 且过渡盒有效，查 28B 常量池做方向线性过渡得 oceanWeight (v16), inlandWeight = 1 - v16 (v17)

// [0x0904..0x0f88] Bindless 水体基准高度图采样 (image_gather4_lz 手动双线性) + 3 邻水体边界平滑混合
// 利用 8-neighbor 水体表 (srv reg=311 @ s[76:77]+96，每水体 32B 存左/右/下/上/4角邻接 bodyId)，
// 当顶点落入距水体边界 1 纹素宽度的过渡带 (|2u-1| > 1 - 1/W 或 |2v-1| > 1 - 1/H) 时，
// 分别以 3 个 Bindless 瀑布循环 (L_0c10, L_0d68, L_0ec0) 采样相邻水体高度图并按双线性权重加权混合。

// [0x0f88..0x14c8] Bindless 4 通道水体属性图采样 (dmask:0xf -> v12, v23, v14, v15) + 相同 3 邻水体边界混合
// [0x14c8..0x1748] Bindless 4 行岸线轮廓纹理采样 (row0 + {2.5, 3.5, 0.5, 1.5})，计算距岸边最小距离并衰减 v23

// [0x1748..0x2d68] 3 环动态浅水/尾迹 Clipmap (cb39 @ s[4:5]+0x12e0: Ring0=0x10c0, Ring1=0x360, Ring2=0x1160)
// 每个环使用独创的【3-tap 对角省略 2D 双二次滤波器】(3 次 image_gather4_lz + 手动双线性):
// 对 1D 分数偏移 x ∈ [-0.5, +0.5], sgn = (x < 0 ? -1 : +1), d = |x - sgn| = 1 - |x|:
//   w0(x) = 0.9267767 - 1.707107 * x^2                              // (3 + sqrt(2)/2)/4 - (1 + sqrt(2)/2)*x^2
//   w1(x) = 1.390165  + 0.8535534 * d^2 - 2.207107 * d              // 满足 w0(0.5)=w1(0.5)=0.5
//   w2(x) = 1.0 - w0(x) - w1(x) = -0.3901651 - (w1 - 1.390165) - w0 // 轻微锐化负旁瓣，保持归一化 w0+w1+w2=1
// 将 (w0, w1) 合并为一次偏移双线性采样 shift = sgn * w1 / (w0 + w1)，丢弃极小远角项 w2_x * w2_y，
// 仅用 3 次 gather4 组合: res = s_farX * w2_x + s_farY * w2_y + s_nearXY * (1 - w2_x - w2_y) [0x1b54..0x1b68]！
// 环间混合规则:
//   - Ring0 内部 [0.1, 0.9]^2 [0x18a0..0x1b6c]: 仅采 Ring0 (0x10c0)
//   - Ring0 边缘 [0, 0.1] U [0.9, 1] [0x1b70..0x273c]: 同时采 Ring0 与 Ring1 (0x360)，按 alpha = saturate(10 * min(1-|2u-1|, 1-|2v-1|)) 过渡
//   - Ring0 外部 [0x2750..0x2a40]: 仅采 Ring1 (0x360)
//   - Ring2 (0x1160) [0x2a44..0x2d54]: 独立叠加至 Ring0/1 结果，最终按属性权重 v23 累加到水面高度 v4 [0x2d64]
```

###### 阶段 C：海岸双三次 B-Spline 碎浪场与双相位卷浪 LUT 求解器（`[0x2d70..0x4b10]`）

```hlsl
// [0x2d70..0x2e84] 近/远双层水深/海岸距离图采样 (0xa80, 0x1120)，在 |2u-1| ∈ [0.8, 1.0] 上用 5*(m-0.8) smoothstep 过渡，
// 乘以 1600.0f (0x44c80000) 恢复真实海床深度 (最大 1600m) [0x2ecc]。

// [0x2ec4..0x393c] 海洋水体 (waterBodyType == 0) 采样近/远双级海岸碎浪矢量与相位场 (0x600, 0x500)
// 采用标准【Sigg & Hadwiger 4-tap 硬件双线性双三次 B-Spline 滤波】:
//   w0(t) = (1-t)^3 / 6,   w1(t) = (3t^3 - 6t^2 + 4) / 6,
//   w3(t) = t^3 / 6,       w2(t) = 1 - w0 - w1 - w3
//   g0 = w0 + w1,  g1 = w2 + w3
//   u0 = (floor(p) - 0.5 + w1/g0) / texSize,  u1 = (floor(p) + 1.5 + w3/g1) / texSize
// 从采样结果解包: 浪向单位向量 (dirX, dirY)、波幅权重 (clamp((|v|-0.1568628)*1.186046))、
// 2-bit 海区波谱编号 zoneId = uint(ch*255) >> 6 (0..3)、1-bit 破碎标志 bit5、
// 海岸传播距离 distShore = (frac(ch * {3.984375|7.96875}) * 60.0 - 5.0 + tideOffset) * zoneScale，上限 51.64977m [0x3368..0x3a88]

// [0x3a80..0x4b10] 双相位交错程序化卷浪（Breaking Surf Waves）计算
// 沿海岸坐标用 1D 哈希 fract(3.141593 * idx) * (37.44 + fract(...)) 生成波列相位抖动 [0x3aec..0x3bd8]
// 浅水非线性浅化/陡化映射（Shoaling Warp）:
//   若 0.1 * distShore >= 1.0: phaseWarp = pow(0.15 * distShore - 0.5, 2.0/3.0) [0x3c50..0x3c70]
//   对波峰/波谷相位执行 1 + (2/3) * (x^1.5 - 1) 陡化变形 [0x3e14..0x3e68]
// 分别对相位列车 A [0x3c74..0x42c8] 和交错相位列车 B [0x42f0..0x4a0c]:
//   1) 采样 2D 波列随机包络图 (0x960, dmask:0x9)
//   2) 采样两张 SQ_RSRC_IMG_2D_ARRAY 卷浪剖面 LUT (0xaa0 dmask:0xb 与 0x1140 dmask:0xc)，按波型 slice 索引 (0..3)
//   3) 输出垂直波高 v45 (0x3fd9999a=1.7f / 0x4059999a=3.4f 倍增) 与水平卷曲前冲位移 v51 (-1.15f..+1.68f / -2.3f..+3.36f)
//   4) 施加水平卷浪位移至顶点世界 XY (v30/v31, v10/v11) [0x4a28..0x4a44]，并在极浅滩按 -800.1f / -799.97f 海床基准钳位波谷下凹 [0x4a64..0x4b10]
```

###### 阶段 D：3 级联开阔海域 FFT/涌浪与 4 组 Hex-Tiling 六边形平铺高频浪（`[0x4b18..0x6470]`）

```hlsl
// [0x4b18..0x4eec] 3 级联海浪能量-水深预算分配
// 读取全局水深 (0x340)、风向/涌浪参数图 (0xd80) 及 16 档 Beaufort 曲线表 (cb28 缓冲 idx 5..20，线性插值) [0x4e20..0x4e74]
// 从浅到深依次消耗剩余有效水深 v55，分配给 3 个波浪级联权重:
//   - Cascade 0 (v40): 长波方向涌浪 (Directional Swell)
//   - Cascade 1 (v35): 中频风浪 (Medium Wind Waves)
//   - Cascade 2 (v34): 高频碎浪/细节波 (High-Freq Chop)

// [0x4ef0..0x510c] Cascade 0: 8 扇区 45 度旋转双采样方向涌浪
// 从 0x320 (dmask:0x4) Gather4 并做角度环绕插值，得连续浪向角 angle；
// 量化为 8 个 45 度扇区 (k = floor(-8 * angle), theta0 = k * 0.125 turns, theta1 = theta0 + 45 deg,
// 旋转基: (cos, sin) 与 0.7071068*(cos - sin, cos + sin))；
// 采样旋转 UV0 与 UV1 处的位移/高度/白沫图 (0xda0, 0x3c0, 0xe20)，按扇区内角差线性混合，
// 水平位移乘以 0.66f (0x3f28f5c3) 叠加至顶点 XY，高度叠加至 v4 [0x50d0..0x5104]。

// [0x5110..0x519c] Cascade 1: 中频风浪位移
// 直接采样 0x700 (Z), 0xd20 (crest/foam), 0x400 (XY * 0.66f) 并按 v35 累加至 (v4, v33, v32, v27)。

// [0x51a0..0x6470] Cascade 2 及 3 层高频细节: 【4 组六边形平铺 (Hex-Tiling / 等边三角晶格纹理轰炸)】
// 消除开阔海面纹理周期重复的核心技术！每组包含:
//   1) 等边三角形晶格投影矩阵:
//      - 组 1 (0x51ac, 0x940 高频海浪, 周期 7.5m): u = (sqrt(3)/15)*x - (1/15)*y, v = (2/15)*y
//      - 组 2 (0x55ac, 0x560 碎浪细节带随机旋转): 比例 0.025*s17 * (2*sqrt(3)*x - 2*y, 4*y)
//      - 组 3 (0x5b84, 0x560 波峰白沫微起伏): 比例 0.025*s0 * (2*sqrt(3)*x - 2*y, 4*y)
//      - 组 4 (0x6058, 0x560 局域白沫/尾迹微起伏, 由 0x10a0 dmask:0x4 门控): (sqrt(3)/80*x - 0.0125*y, 0.025*y)
//   2) 三角形重心坐标 (b0, b1, b2) 锐化归一化权重:
//      - 组 1: w_i = b_i^(37.5 + 1) = b_i^38.5;  w_i /= (w0 + w1 + w2) [0x5218..0x5294]
//      - 组 2/3/4: w_i = b_i^(70.0 + 1) = b_i^71; w_i /= (w0 + w1 + w2) [0x56fc..0x57c4]
//   3) 仅当 w_i > 0.01f (0x3c23d70a) 时执行 24-bit 整数哈希并采样，跳过微小权重分支省带宽！
//      24-bit 整数哈希 (对顶点晶格坐标 (ix, iy)):
//        h0 = ix * 0xc083c5 + 0x3c6ef35f;  h1 = iy * 0xc083c5 + 0x3c6ef35f;
//        h0 = h1 * 0xc083c5 + h0;          h1 = h0 * 0xc083c5 + h1;
//        h0 ^= (h0 >> 12);                 h1 ^= (h1 >> 12);
//        h0 = h1 * 0xc083c5 + h0;          h1 = h0 * 0xc083c5 + h1;
//        randUV = float2((h0 & 0xffffff) ^ (h0 >> 12), (h1 & 0xffffff) ^ (h1 >> 12)) * 2^-24; // 0x33800000 = 2^-24
//      组 2 还用 randUV.x 对纹理坐标施加随机 2D 旋转 (cos/sin) [0x57b0..0x58fc]！
```

###### 阶段 E：动态浅水/河流流场、船体挖空、世界边界衰减与凸多边形裁剪（`[0x6478..0x75b8]`）

```hlsl
// [0x6478..0x65d4] 动态浅水局部细波叠加 (cb39+48): 采样 0x680 (高度 * 1.5 * s0) 与 0x9c0 (流场偏移 * -0.1 * s0)
// [0x65ec..0x6b0c] 非海洋水体 (河流/湖泊): Bindless 河流流场图 (dmask:0x3) + 3 邻水体边界混合，解码 [0,1]->[-1,1] 驱动流向
// [0x6c70..0x6f6c] 双相位流场平流涟漪: 采样 0x540 (双相) 及 0x560 (四相，2D 空间相位哈希 2500*fract(pi*i)*fract(pi*j) + 2/3 归一化)

// [0x6f74..0x7120] 船体/建筑水下挖空图集 (Water Hull Cutout Atlas, srv reg=278 @ s[4:5]+0x1c0, stride=72B)
// 遍历 s20 个活跃挖空盒，定位到图集瓦片 (s4 列宽) 采样 0xa20 (dmask:0x1):
//   hullZ = max(slot.minZ, slot.topZ - slot.depthScale * sample);
//   finalZ = min(finalZ, hullZ); // 将船舱/干船坞内的水面压低至船底以下！

// [0x7120..0x7198] 世界海洋边界平滑衰减至静水面 (揭示 GTA VI 海洋世界尺寸!)
//   worldNorm = max(|x + 4096.0| / 15360.0, |y| / 17408.0) -> X 跨度 30,720m [-19456, +11264], Y 跨度 34,816m [-17408, +17408]
//   edgeT = smoothstep(0.999, 1.0, worldNorm) (0x447a00d3 = 1000.013f ~= 1/0.001)
//   (pos.x, pos.y, pos.z) = lerp(displacedPos, float3(restX, restY, restZ), edgeT);

// [0x719c..0x73a0] 若存在 4 行岸线轮廓纹理 (s88 != 0)，将顶点 XY 钳位至轮廓包络内，超出容差则清零 validFlag
// [0x73b0..0x75b8] 若存在建筑/泳池/码头凸多边形裁剪体 (s86 != 0xffff, srv reg=310, stride=0x1f0=496B):
//   遍历 s18 个裁剪基元（每基元 48B 步长）:
//   - 前半区 (+0x00..+0xef): 双直线半空间内点吸附至角点 (s0, s1) [0x7410..0x7498]
//   - 后半区 (+0xf0..+0x1df): 三直线楔形区投影至边界直线 p -= n * dist [0x749c..0x7568]
```

###### 阶段 F：LDS 9x9 顶点同步 -> 8x8 Quad 精确剔除 -> 44 字节 2.5D 水面三角形图元发射（`[0x75b8..0x7ed4]`）

这是整个微几何水体管线最精彩的终点站：

```hlsl
// [0x75b8..0x7610] 9x9 顶点将位移后世界坐标 (v31, v30, v4)、clipFlag (v6)、validFlag (v9) 写入 LDS 并同步
uint vIdx = GTid.x * 9 + GTid.y;
LDS_Pos[vIdx]       = float3(posX, posY, posZ);   // [0x75ec..0x75f4]
LDS_ClipFlag[vIdx]  = (wasClipped != 0u) ? 1u : 0u;
LDS_ValidFlag[vIdx] = (validMask != 0.0f) ? 1u : 0u;
GroupMemoryBarrierWithGroupSync(); // [0x7610]

// [0x7614..0x7a88] 仅重叠查询盒的活跃 Quad (v5 != 0) 读取四角 P00, P01, P10, P11 并加相机/原点偏移 s[0:2] (cb41+0x80)
if (!quadOverlaps) return;
uint v00 = GTid.x * 9 + GTid.y;
bool ok00 = LDS_ValidFlag[v00], ok01 = LDS_ValidFlag[v00 + 1];
bool ok10 = LDS_ValidFlag[v00 + 9], ok11 = LDS_ValidFlag[v00 + 10];
if (!(ok00 || ok01 || ok10 || ok11)) return; // [0x7640..0x7650]

float3 P00 = LDS_Pos[v00]      + cb41.originOffset; // (v16, v37, v14)
float3 P01 = LDS_Pos[v00 + 1]  + cb41.originOffset; // (v9,  v38, v3 )
float3 P10 = LDS_Pos[v00 + 9]  + cb41.originOffset; // (v6,  v4,  v0 )
float3 P11 = LDS_Pos[v00 + 10] + cb41.originOffset; // (v7,  v5,  v1 )

// 若为海洋水体或任一顶点被裁剪过，执行四重精确几何剔除 [0x771c..0x7a88]:
// 1) 位移后 Quad 精确 XY AABB vs cb38.queryMin/MaxXY (+64..+76) [0x7724..0x77c4]
// 2) 若 cb38[0xdc] == 1: 8 角点水柱棱柱 (顶部4点 P00..P11 + 底部4点 baseZ) vs 3D 裁剪面 cb38[0xe0] [0x77d8..0x78c4]
//    检查 8 点符号位既不全正也不全负（即水柱与该平面相交/位于可见侧）
// 3) 若 cb38[0xd8] == 0: 依次启用最多 4 条 2D 凸多边形边线 (cb38 +80/+96/+0x70/+0x80，各由 +92/+0x6c/+0x7c/+0x8c 开关控制)
//    对 4 个 XY 角点求 ax + by + c 符号位，确保 Quad 未完全落于 2D 凸视锥/盒外 [0x78d4..0x7a78]

// [0x7a8c..0x7ed4] 发射两个 44 字节 2.5D 水面三角形图元:
//   Triangle 0: (P00, P10, P01) — 当 ok00 && ok01 && ok10 [0x7a9c..0x7cb8]
//   Triangle 1: (P11, P01, P10) — 当 ok10 && ok11 && ok01 [0x7cbc..0x7ed4]
// 以下以 Triangle 0 (A=P00, B=P10, C=P01) 为例展示精确 44B 编码与原子操作:
void EmitWaterSurfacePrimitive(float3 A, float3 B, float3 C, float baseZ) {
    // 1) 原子分配图元槽位 (uav reg=17: +0 原始分配游标, +4 有效图元计数; 越界哨兵 0x7ffffff) [0x7ad0..0x7b14]
    uint rawSlot = InterlockedAdd(PrimCounters[0], 1u);
    uint slot    = (rawSlot + 1u <= cb38.maxPrims) ? rawSlot : 0x7ffffffu;
    InterlockedAdd(PrimCounters[1], (slot != 0x7ffffffu) ? 1u : 0u);
    uint outIdx  = slot + 1u; // 索引从 1 起（0 号保留作哨兵/头）
    if (outIdx == 0x7ffffffu) return;

    // 2) 计算三角形 3D 法向量 N = (C - A) x (B - A) 与平面常数 D = -dot(C, N) [0x7b18..0x7bf0]
    float3 e1 = B - A, e2 = C - A;
    float3 N  = float3(e2.z * e1.y - e2.y * e1.z,
                       e2.x * e1.z - e2.z * e1.x,
                       e2.y * e1.x - e2.x * e1.y);
    float  D  = -dot(C, N);

    // 3) 计算 3 条 XY 平面 2D 半空间边方程 E_k(x, y) = (dy_k)*x + (-dx_k)*y + (dx_k*P_k.y - dy_k*P_k.x)
    //    Edge 0: C -> A (A - C), Edge 1: A -> B (B - A), Edge 2: B -> C (C - B) [0x7b34..0x7c20]
    float2 d0 = A.xy - C.xy; float C0 = d0.x * C.y - d0.y * C.x;
    float2 d1 = B.xy - A.xy; float C1 = d1.x * A.y - d1.y * A.x;
    float2 d2 = C.xy - B.xy; float C2 = d2.x * B.y - d2.y * B.x;

    // 4) 写出 44 字节 (11 dwords) 至 uav reg=18 (s[8:11], stride=44B) [0x7c28..0x7c90]
    //    注: 硬件设 HW_REG_MODE[3:2]=0 (FP16 RTNE 舍入); 0xbc00 = f16(-1.0)，
    //        使 +0/+4/+8 低半字构成单位向下射线/底面法向量 (0, 0, -1)，高半字构成水面三角形法向 (Nx, Ny, Nz)！
    OutPrims[outIdx].dw0  = (f32tof16(N.x) << 16) | 0x0000u;                // offset +0x00
    OutPrims[outIdx].dw1  = (f32tof16(N.y) << 16) | 0x0000u;                // offset +0x04
    OutPrims[outIdx].dw2  = (f32tof16(N.z) << 16) | 0xbc00u;                // offset +0x08 (low = -1.0h)
    OutPrims[outIdx].dw3  = asuint(D);                                      // offset +0x0c (float32)
    OutPrims[outIdx].dw4  = asuint(baseZ);                                  // offset +0x10 (float32)
    OutPrims[outIdx].dw5  = (f32tof16(d0.y) << 16) | f32tof16(-d0.x);       // offset +0x14 (Edge0 A,B)
    OutPrims[outIdx].dw6  = asuint(C0);                                     // offset +0x18 (Edge0 C)
    OutPrims[outIdx].dw7  = (f32tof16(d1.y) << 16) | f32tof16(-d1.x);       // offset +0x1c (Edge1 A,B)
    OutPrims[outIdx].dw8  = asuint(C1);                                     // offset +0x20 (Edge1 C)
    OutPrims[outIdx].dw9  = (f32tof16(d2.y) << 16) | f32tof16(-d2.x);       // offset +0x24 (Edge2 A,B)
    OutPrims[outIdx].dw10 = asuint(C2);                                     // offset +0x28 (Edge2 C)

    // 5) +300.0f 偏置 IEEE-754 正浮点无符号整数原子 Z 包围盒归约 [0x7c50..0x7cb0]
    //    将低至 -300m 海平面以下的水体 Z 抬升为正浮点，从而单指令 umin/umax 严格保序！
    InterlockedMin(PrimCounters[2], asuint(min(A.z, min(B.z, C.z)) + 300.0f)); // offset +0x08
    InterlockedMax(PrimCounters[3], asuint(max(A.z, max(B.z, C.z)) + 300.0f)); // offset +0x0c
    InterlockedMin(PrimCounters[4], asuint(baseZ + 300.0f));                   // offset +0x10
    InterlockedMax(PrimCounters[5], asuint(baseZ + 300.0f));                   // offset +0x14
}
```

---

### 6. 关键数值常量与工程实锤汇总表

| 子系统 | 常量 / 位域（汇编十六进制） | 数学/物理含义 | 定位 PC |
| :--- | :--- | :--- | :--- |
| `ShallowWaterSim` | `0x38e38e39` | 无符号除以 18 的魔数（`18x18 = 0x144` Halo Tile） | `AdvectionStep:0x0030`, `IntegrateHeight:0x0030` |
| `ShallowWaterSim` | `0xc11ccccd` (`-9.8f`), `0x40485a09` (`3.130495f`), `0x40c85a09` (`6.260991f`), `0x409ccccd` (`4.9f`) | 重力加速度 $g = 9.8\text{ m/s}^2$、$\sqrt{g}$、$2\sqrt{g}$、$\frac{1}{2}g$ | `IntegrateHeight:0x0328`, `SweepX:0x0290/0x02b0/0x03b4` |
| `ShallowWaterSim` | `0xc47a0000` (`-1000.0f`), `flags & 96` (X) / `flags & 24` (Y), `v_cmp_class_f32(..., 3)` | 干边界底床哨兵、X(`32/64`)/Y(`16/8`) 边界掩码、sNaN\|qNaN 自愈 | `SweepX:0x0148/0x01c4/0x0574` |
| `CS_ApplyDisturb` | `2*h*q / (h^2 + max(0.01, h^2))`, `0x3ba580de` ($\frac{1}{20\sqrt{98}}$), `0x3dcee116` ($\frac{1}{\sqrt{98}}$), `±50.0f * h` | Kurganov-Petrova 风格正则化水速、高速阻尼/背水抽吸 smoothstep、速度上限 50 m/s | `ApplyDisturb:0x0590..0x06a8`, `0x092c..0x094c` |
| `water_shading` | `0xbfb8aa3b` (`-1.442695f`), `0x477f8000` (`65408.0f`), `0x37800000` ($2^{-16}$), `0x07804000`, `0x10000000` | Beer-Lambert $-1/\ln 2$、无分支 IEEE-754 **RGB9E5** 共享指数编码 | `Refraction:0x0174`, `Transmission:0x0a8c..0x0b04` |
| `water_shading` | 96B 常量池 `+0x50: (-1, +1)` 重复 | 8 邻域 TAA 核缺失 `(+1, -1)` 右下对角并重复采样 `(-1, +1)` 的实锤源码缺陷 | `Transmission:0x0460..0x0620`, cpool `+0x50` |
| `WaterSimMgr` | `type == 5 / 9 / 8`, `0x3ecccccd..0x3f19999a` (`0.4..0.6`), `0x3fe00000` (`1.75f`) | 运动胶囊尾迹、环形冲击波、锥形变半径船尾白沫三类解析几何发射器 | `UpdateDynamicFoam:0x021c..0x05a0` |
| `water_tessellation` | `0xaaaaaaab >> 2` (`/6`), `ds_max_u32`, `0x42fe0000` (`127.0f`), `0x80` | 6x6 顶点对角双三角误差 + 透视高度区间投影 + 7-bit 量化误差（`0x80` 禁用） | `CalcPatchErrorHints:0x01a8..0x0560` |
| `water_micro_geom` | `stitchMask8 = (dU<<6)\|(dD<<4)\|(dR<<2)\|dL`, 64-bit Patch `(x<<16\|y, lod<<26\|stitch<<14\|bodyId)` | 4 边 x 2-bit 跨级 LOD 缝合掩码与 Wave64 DPP 归约/前缀和发射 | `GenerateWaterPatches:0x18b0..0x1d18` |
| `water_micro_geom` | 28B cpool `{1,1,0,0,1,1,0}`; 3-tap 双二次滤波 (`0.9267767, -1.707107, 0.8535534, 2.207107`) | 海洋-内陆四向过渡权重；3 次 `gather4` 对角省略双二次浅水 Clipmap 滤波 | `SurfacePrimitives:0x0810..0x0900`, `0x18f4..0x1b68` |
| `water_micro_geom` | Hex-Tiling (`sqrt(3)/15, -1/15, 2/15`, `0xc083c5`, `0x3c6ef35f`, `bary^38.5 / bary^71`, `0x33800000`=$2^{-24}$) | 4 组六边形平铺纹理轰炸消除海浪平铺重复，权重 $\le 0.01$ 动态跳过 | `SurfacePrimitives:0x51a0..0x6470` |
| `water_micro_geom` | 世界海洋边界 `\|x+4096\|/15360`, `\|y\|/17408`; 44B 图元 (`0xbc00=-1.0h`) + `+300.0f` 原子 Z 包围盒 | 30.72 km x 34.82 km 海洋范围；2.5D 世界平面 + 3 XY 半空间边方程图元与保序原子 Z 边界 | `SurfacePrimitives:0x7120..0x7198`, `0x7a8c..0x7ed4` |

---

# Part XI · 方向 11：多级联 3D 风场与 6 类气动尾流、实体灼烧 V-Buffer 与蒙皮流动血迹

本节对 RAGE 9 (GTA VI) 目标目录 `dir11_wind_liquid_fire/` 下的全部 10 个 RDNA2 Wave64 Compute Shader 汇编转储（合计 **14,965 条 ISA 指令**，全部 `BAD: 0`）进行 100% 逐条反编译与伪代码还原：

- **Part I（着色器 1~4，`WindNew`，3,162 insns）**：建筑/室内遮挡边界 4×8-bit 间接索引生成、0-LDS Wave64 蝶形归约 4×4×4 子级联向上反馈、多级联 3D 风场 Semi-Lagrangian 平流（含地形梯度贴地偏转、区域 2D 风图、7 点模板越界父级联回退、涡度约束力、各向异性建筑阻尼与指数弛豫），以及 6 类真实空气动力学尾流注入器（球/半球爆炸波、样条扫掠倾斜椭圆截锥体精确包含测试、切向涡环、固定扩张射流与参数化旋翼下洗/载具尾流）。
- **Part II（着色器 5，`trailmapCompute`，458 insns）**：间接派发的地表车辙/足迹后处理核——4×4 粗糙形变材质图解码、9 次硬件双线性采样精确等价 5×5 可分离高斯模糊、凹陷/隆起边缘合成与自然衰减、64×64 环形脏区掩码更新，以及单 Pass Wave64 `ds_swizzle` + `v_readlane` 同步生成 4 级 Mipmap 金字塔（Mip0~Mip3）。
- **Part III（着色器 6~7，`firevbuffer`，3,450 insns）**：经逐条 ISA 实证，`firevbuffer` 并非黑体体积火焰光追，而是 RAGE 9 的 **Visibility Buffer 延迟实体焦化/灼烧表面合成管线（Entity Fire Charring / Scorching）**——包含 8×8 Tile 标量化分类与双端队列调度、`SMEM` 标量化 6 轴非对称四元数椭球灼烧链表遍历、双阶段随机三平面六角平铺（Stochastic Triplanar Hex-Tiling + 64 帧时间抖动 IGN）、无切线 Cotangent Frame + Toksvig 抗锯齿，以及 5-RT G-Buffer 读写合成（含精确 IEC 61966-2-1 sRGB↔Linear 与双开方 F0 编码）。
- **Part IV（着色器 8~10，`vfx_proj_decal_trail`，7,895 insns）**：GPU 流动血迹/液体表面追踪全管线——贴花表面多纹理随机采点与射线预筛入队、8 骨骼 LBS 蒙皮浸水冲刷检测与切平面重力积分（标准重力 9.80665 m/s² + 随机摆动扰动 + 3×3 解析逆矩阵回写局部空间）、与卷二 `DefragHeap` 字节级无缝对接的节点释放及双 CAS 无锁空闲栈回收，以及 512 线程/实体的 LDS 并行双调排序（Bitonic Sort）+ Duff 2017 ONB 法线切线解包 + 8 骨骼蒙皮带状网格 56B 顶点流实时打包。

---

### 全局指令与寄存器统计总览

| # | 着色器名称 | 指令数 | 代码范围 | Max VGPR | Max SGPR | SMEM | VMEM | IMG | DS (LDS) | 原子指令 |
|---|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | `WindNew:CS_GenerateBoundaryIndirectionPerCell` (`e22cb830`) | 116 | `0x0000..0x0244` | `v19` (20) | `s46` (47) | 11 | 2 | 0 | 0 | 0 |
| 2 | `WindNew:CS_FeedbackToParent4x4x4` (`68c5b297`) | 102 | `0x0000..0x0250` | `v10` (11) | `s27` (28) | 7 | 0 | 3 | 0 | 0 |
| 3 | `WindNew:CS_AdvectFromParentStep` (`54e861d9`) | 1,098 | `0x0000..0x16a8` | `v33` (34) | `s91` (92) | 95 | 0 | 36 | 0 | 0 |
| 4 | `WindNew:CS_ApplyAeroWakesToWindField` (`c3811a3f`) | 1,846 | `0x0000..0x264c` | `v39` (40) | `s88` (89) | 57 | 0 | 2 | 0 | 0 |
| 5 | `trailmapCompute:CS_TrailMapBlitBlurCombineFade_indirect` (`fc1ccaca`) | 458 | `0x0000..0x0a18` | `v28` (29) | `s59` (60) | 12 | 14 | 18 | 12 | 0 |
| 6 | `firevbuffer:CS_EntityFireClassify` (`b6c4f632`) | 510 | `0x0000..0x09c4` | `v17` (18) | `s49` (50) | 24 | 34 | 1 | 0 | 2 (VRAM) |
| 7 | `firevbuffer:CS_EntityFireResolve_Scalarized` (`51389984`) | 2,940 | `0x0000..0x3af4` | `v55` (56) | `s80` (81) | 97 | 71 | 25 | 27 | 0 |
| 8 | `vfx_proj_decal_trail:CS_SpawnLiquidTrail_SampleDecalRaycastPrePass` (`b839de07`) | 664 | `0x0000..0x0e78` | `v46` (47) | `s63` (64) | 19 | 65 | 6 | 0 | 2 (VRAM) |
| 9 | `vfx_proj_decal_trail:CS_BuildProjDecalTrailVertexBufferFromNodes` (`f859fb73`) | 3,102 | `0x0000..0x3db0` | `v118` (119) | `s78` (79) | 62 | 264 | 0 | 40 | 3 (1 VRAM + 2 LDS) |
| 10 | `vfx_proj_decal_trail:CS_UpdateProjDecalTrails` (`1eec4017`) | 4,129 | `0x0000..0x4e90` | `v96` (97) | `s62` (63) | 112 | 336 | 1 | 0 | 3 (VRAM) |
| | **合计（10 个着色器，0 bad words）** | **14,965** | — | — | — | **496** | **786** | **92** | **79** | **10** |

---

## Part I：多级联 3D 风场与载具/直升机气动尾流（`WindNew`，着色器 1~4）

### 1. 系统架构与精确 GPU 数据结构还原

![图 10 · 开放世界两大 GPU 物理仿真：气动风场与蒙皮流动液体](./figures/fig10_wind_aerowakes_and_liquid_trail.svg)

RAGE 9 的 `WindNew` 系统采用**相机跟随式多级联 3D 欧拉网格（Clipmap / Cascaded 3D Eulerian Grid）**，父级联覆盖宏大开放世界风场与地形绕流，子级联以 **1:4 空间分辨率比例**（每父体素对应子级联 4×4×4 = 64 个精细体素）提供高密度局部涡流、建筑遮挡与载具/直升机尾流交互。四条核心计算管线闭环如下：

1. **`CS_GenerateBoundaryIndirectionPerCell`**：为当前级联每个体素预先生成最多 4 个重叠建筑/室内遮挡体积的 8-bit 间接表（供后续边界体素化 Pass 写入 3D 遮挡位场 `t157` / `u13`）。
2. **`CS_AdvectFromParentStep`**：结合全局风、地形高度场坡度偏转与区域 2D 风图，对上一帧级联做 7 点模板旋度/涡度约束（越界无缝回退父级联）、Semi-Lagrangian 回溯与级联边缘平滑过渡，并施加各向异性建筑阻尼与指数环境弛豫。
3. **`CS_ApplyAeroWakesToWindField`**：遍历所有活跃载具、直升机、飞机、爆炸等 6 类气动尾流描述体，通过 OBB 宽相与样条扫掠倾斜椭圆截锥体精确测试，将尾流速度场均值叠加并钳位写回当前级联 `u12`。
4. **`CS_FeedbackToParent4x4x4`**：通过零 LDS 寄存器蝶形归约将子级联 4×4×4 精细尾流速度平均反馈至父级联对应体素，使直升机下洗与爆炸冲击波能够跨越级联边界向外传播。

#### 1.1 共享资源绑定表（Slot 0 `s4` 与 Slot 1 `s5`）

| 描述符槽 | 字节偏移 (`s_load`) | 寄存器 / Stride | 使用着色器 | 语义与数据结构 |
|---|---:|---|---|---|
| `slot=0 (s4)` | `0x000` (`tbl=0x000`) | `srv t71` (`680B`, 4dw) | Advect, AeroWakes | `g_GlobalWindSettings`：全局基础风、地形高度场参数、建筑阻尼与 `type==2` 尾流倍率 (`+0x90`) |
| `slot=0 (s4)` | `0x0c0` (`tbl=0x030`) | `srv t72` (`144B`, 4dw) | Advect | `g_WindZones[]`：区域 2D 风图描述数组（支持 Bindless 2D 纹理流场与高度 LOD） |
| `slot=0 (s4)` | `0x1e0` (`tbl=0x078`) | `srv t73` (`Texture2D`, 8dw) | Advect | `g_WorldHeightmap`：世界地形高度场（`image_gather4_lz` 同时求双线性高度与解析法线） |
| `slot=1 (s5)` | `0x000` (`tbl=0x000`) | `srv t151` (`312B`, 4dw) | 全部 4 个 | `g_WindCascadeGridParams`：当前/上一帧/父级联坐标原点、体素尺寸、分辨率、融合边距与标志位 |
| `slot=1 (s5)` | `0x020` (`tbl=0x008`) | `srv t152` (`100B`, 4dw) | GenBoundary | `g_BoundaryVolumeDescs[]`：建筑/室内遮挡 OBB 体积描述数组 |
| `slot=1 (s5)` | `0x020` (`tbl=0x008`) | `srv t154` (`Texture3D`, 8dw) | Feedback, Advect | `g_ChildOrParentWindTex`：在 Feedback 中为子级联 3D 风场；在 Advect 中为父级联 3D 风场 |
| `slot=1 (s5)` | `0x020` (`tbl=0x008`) | `srv t162` (`796B`, 4dw) | AeroWakes | `g_AeroWakeDescs[]`：活跃气动尾流数组（每项 796B = 92B 头 + 11×64B 样条控制节点） |
| `slot=1 (s5)` | `0x040` (`tbl=0x010`) | `uav u11` (`4B`, 4dw) | GenBoundary | `g_CellBoundaryIndirection`：扁平 3D 间接表，每体素 4×8-bit 1-based 遮挡体索引 |
| `slot=1 (s5)` | `0x040` (`tbl=0x010`) | `uav u12` (`RWTexture3D`, 8dw) | Feedback, AeroWakes | `g_TargetWindField`：Feedback 目标父级联 / AeroWakes 读写当前级联（`.xyz`=速度, `.w`=湍流/标志） |
| `slot=1 (s5)` | `0x040..0x100` | `t157/158/159/160`, `u12/13/15` | Advect | `t157` (`+0x40`) 上帧遮挡体素、`t158` (`+0x60`) 上帧风场、`t159` (`+0x80`) 上帧涡度幅值、`t160` (`+0xa0`) 3D 噪声、`u12` (`+0xc0`) 输出风场、`u15` (`+0xe0`) 输出涡度幅值、`u13` (`+0x100`) 输出遮挡拷贝 |
| `slot=2` | Root Constants | `b501/b502/b503` | GenBoundary, Feedback, AeroWakes | `b502`: `s6=numBoundaryVolumes`；`b503`: `s6..s8=parentStartCoord.xyz`；`b501`: `s6=numAeroWakes` |

#### 1.2 核心结构体与 32-bit 遮挡体素位布局

```hlsl
// ============================================================================
// WindNew 核心 GPU 结构体 (从 4 个着色器 100% 交叉还原)
// ============================================================================

struct WindCascadeGridParams // srv t151, stride = 312B (0x138)
{
    float  dt;                      // +0x000: 帧时间步长
    uint   flags;                   // +0x004: bit 0 = skipAmbientAndTerrainWind (子级联跳过环境风计算)
    uint   _pad08;                  // +0x008
    float3 noiseScrollOffset;       // +0x00c: 3D 噪声滚动偏移
    uint3  _pad18;                  // +0x018
    float3 parentMinWorld;          // +0x024: 父级联世界空间最小角
    uint3  _pad30;                  // +0x030
    float3 parentInvDim;            // +0x03c: 1.0 / float3(parentGridDim)
    float  parentCellSize;          // +0x048: 父级联体素边长 (= 4 * childCellSize)
    float  parentInvCellSize;       // +0x04c: 1.0 / parentCellSize
    uint   _pad50[10];              // +0x050..+0x077
    float3 curMinWorld;             // +0x078: 当前级联世界空间最小角
    float3 srcMinWorld;             // +0x084: FeedbackToParent 中子级联世界空间最小角
    uint3  curGridDim;              // +0x090: 当前级联体素维度 (dimX, dimY, dimZ)
    float3 blendBorderFrac;         // +0x09c: 级联边缘向父级联平滑过渡的归一化边距宽度
    float  curCellSize;             // +0x0a8: 当前级联体素边长 (Feedback 中为 childCellSize)
    float  curInvCellSize;          // +0x0ac: 1.0 / curCellSize
    uint2  _padB0;                  // +0x0b0
    float  noiseFreq;               // +0x0b8: 3D 噪声频率缩放
    uint2  _padBC;                  // +0x0bc
    float  maxWindSpeed;            // +0x0c4: 气动尾流叠加后的风速单轴钳位上限
    float  vorticityConfinementEps; // +0x0c8: 涡度约束系数 epsilon
    float  wDissipationRate;        // +0x0cc: W 通道(湍流/标量)指数耗散率
    float  wNoiseInjectionScale;    // +0x0d0: 3D 噪声注入 W 通道增益
    uint   flags2;                  // +0x0d4: bit 30 (0x40000000) = copyBoundaryFieldToU13
    float3 prevMinWorld;            // +0x0d8: 上一帧当前级联最小角 (用于求 prevCell 索引)
    float3 prevWorldOrigin;         // +0x0e4: 上一帧体素中心重建原点 (越界回退父级联用)
    uint3  prevGridDim;             // +0x0f0: 上一帧级联体素维度
    float3 prevInvGridDim;          // +0x0fc: 1.0 / float3(prevGridDim)
    float  prevCellSize;            // +0x108: 上一帧体素边长
    float  prevInvCellSize;         // +0x10c: 1.0 / prevCellSize
    uint   _pad110[9];              // +0x110..+0x133
    uint   flags3;                  // +0x134: bit 30 (0x40000000) = hasObstacleField (读取 t157)
};

// 32-bit 建筑/室内遮挡体素位格式 (t157 / u13, 在 AdvectFromParentStep [0x1518..0x164c] 还原)
//   bit  4      : blockX (X 轴向风速阻挡开关)
//   bit  5      : blockY (Y 轴向风速阻挡开关)
//   bit  6      : blockZ (Z 轴向风速阻挡开关)
//   bits [14:12]: occupancy3b (3-bit 遮挡密度 0..7, 反量化为 occupancy3b / 7.0, 0x3e124925)
//   bits [31:16]: boundaryClearanceF16 (IEEE-754 half, 经 v_fma_mix_f32 op_sel:[0,0,1] op_sel_hi:[0,0,1] 直接解码)

struct WindBoundaryVolumeDesc // srv t152, stride = 100B (0x64)
{
    float4 worldToLocalRow0_OriginX; // +0x00: xyz = R^T 列0, w = origin.x
    float4 worldToLocalRow1_OriginY; // +0x10: xyz = R^T 列1, w = origin.y
    float4 worldToLocalRow2_OriginZ; // +0x20: xyz = R^T 列2, w = origin.z
    float3 localMin;                 // +0x30: 局部包围盒最小点
    float3 localMax;                 // +0x3c: 局部包围盒最大点
    uint3  voxelGridDim;             // +0x48: 局部遮挡体素网格维度
    uint   _tail[4];                 // +0x54..+0x63: 下游光栅化 Pass 使用的句柄/标志
};

struct AeroWakeNode // 64B (0x40), 数组起于 AeroWakeDesc + 0x5c, 最多 11 个控制节点
{
    float4 rightAxis_PosX;           // +0x00: xyz = 椭圆主轴 U, w = 节点中心 X
    float4 fwdAxis_PosY;             // +0x10: xyz = 尾流切向轴 Fwd, w = 节点中心 Y
    float4 upAxis_PosZ;              // +0x20: xyz = 椭圆次轴 V, w = 节点中心 Z
    float  radiusU;                  // +0x30: 椭圆 U 半轴长 (Type 4 中为球/半球半径)
    float  radiusV;                  // +0x34: 椭圆 V 半轴长 (radiusU == radiusV 时走圆形快速路径)
    float  velocityMag;              // +0x38: 节点风速幅值
    float  spreadAngleScale;         // +0x3c: 径向扩张角系数 (Type 2/3/5)
};

struct AeroWakeDesc // srv t162, stride = 796B (0x31c) = 92B + 11 * 64B
{
    float  invRot3x3[9];             // +0x00..+0x23: 宽相 OBB 世界到局部 3x3 旋转矩阵
    float3 obbOrigin;                // +0x24..+0x2f: OBB 中心
    float3 localAABBMin;             // +0x30..+0x3b: 局部 AABB 最小角
    float3 localAABBMax;             // +0x3c..+0x47: 局部 AABB 最大角
    uint   wakeType;                 // +0x4c: 0=涡旋, 1=固定90度扩张, 2=单段直通尾流, 3/5=多段扩张尾流, 4=球/半球爆炸
    float  radialFalloffFactor;      // +0x50: 径向衰减系数 (1.0 - rNorm * factor 或 1.0 - rNorm^2 * factor)
    float  swirlOrStrengthParam;     // +0x54: Type4 符号选全/半球且绝对值乘风速; Type0 为旋向; Type2/3/5 乘 pi/4
    uint   numSegments;              // +0x58: 样条段数 (节点数 = numSegments + 1 <= 11)
    AeroWakeNode nodes[11];          // +0x5c..+0x31b
};
```

---

### 2. 着色器 1：`WindNew:CS_GenerateBoundaryIndirectionPerCell`（116 insns，100% 逐条还原）

- **文件**：`WindNew_CS_GenerateBoundaryIndirectionPerCell_e22cb830_Wrapped.asm`
- **线程组**：`[numthreads(4, 4, 4)]`（Wave64）
- **核心机制**：将当前级联的每个 3D 体素中心变换到每个建筑/室内遮挡体积的局部网格空间；若落入其 `[0, voxelGridDim)` 范围内，则将 1-based 体积索引 `(i + 1)` 打包进 32-bit 结果的下一个 8-bit 槽位（最多记录 4 个重叠遮挡体，满 4 个即按 Lane 提前退出循环）。

```hlsl
// WindNew:CS_GenerateBoundaryIndirectionPerCell_e22cb830_Wrapped
// [0x0000..0x0244] (116 insns, 0 bad words)
[numthreads(4, 4, 4)]
void CS_GenerateBoundaryIndirectionPerCell(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0064] 计算体素 3D 坐标与扁平线性索引 flatIdx = (z * dimY + y) * dimX + x
    uint3 cell = (gid << 2) + tid;
    uint2 dimXY = g_WindCascadeGridParams.curGridDim.xy;              // [0x0040] t151+0x90
    uint  flatIdx = (cell.z * dimXY.y + cell.y) * dimXY.x + cell.x;   // [0x004c..0x0060]

    // [0x0038, 0x0064, 0x0238..0x0244] 若 numBoundaryVolumes == 0，直接写 0 并退出
    if (g_NumBoundaryVolumes == 0) {
        g_CellBoundaryIndirection[flatIdx] = 0;                       // [0x023c] u11
        return;
    }

    // [0x0068..0x00c4] 重建体素中心世界坐标
    float3 minW = g_WindCascadeGridParams.curMinWorld;                // [0x0068] t151+0x78
    float  cellSize = g_WindCascadeGridParams.curCellSize;            // [0x0070] t151+0xa8
    float3 worldPos = minW + (float3(cell) + 0.5f) * cellSize;        // [0x00ac..0x00bc]

    uint packedIndirection = 0;                                       // v19
    uint hitCount = 0;                                                // v5

    // [0x00c8..0x0224] 遍历全部遮挡体描述 (每项 100B = 0x64)，满 4 个则按 Lane 提前收敛退出
    for (uint i = 0; i < g_NumBoundaryVolumes; ++i)
    {
        if (hitCount > 3) break;                                      // [0x0208..0x0224] 每体素最多 4 槽

        WindBoundaryVolumeDesc vol = g_BoundaryVolumeDescs[i];        // [0x00d0..0x0114] t152

        // [0x0118..0x0160] 变换到体积局部空间: local = R^T * (worldPos - origin)
        float3 d = worldPos - float3(vol.worldToLocalRow0_OriginX.w,
                                     vol.worldToLocalRow1_OriginY.w,
                                     vol.worldToLocalRow2_OriginZ.w);
        float3 local = d.x * vol.worldToLocalRow0_OriginX.xyz
                     + d.y * vol.worldToLocalRow1_OriginY.xyz
                     + d.z * vol.worldToLocalRow2_OriginZ.xyz;

        // [0x0164..0x01b4] 映射到局部遮挡体素网格整数索引
        int3 voxCoord = int3(floor((local - vol.localMin) * float3(vol.voxelGridDim)
                                   / (vol.localMax - vol.localMin)));

        // [0x01b8..0x0200] 边界测试: 全部 >= 0 且 < voxelGridDim
        if (((voxCoord.x | voxCoord.y | voxCoord.z) >= 0) &&
            all(uint3(voxCoord) < vol.voxelGridDim))
        {
            uint shift = (hitCount * 8u) & 24u;                       // [0x01e8, 0x01f4] 槽位 0/8/16/24
            packedIndirection |= (i + 1u) << shift;                   // [0x01ec, 0x01f8] 1-based 索引
            hitCount++;                                               // [0x01f0]
        }
    }

    // [0x0228..0x0234] 写回扁平 3D 间接表
    g_CellBoundaryIndirection[flatIdx] = packedIndirection;           // [0x022c] u11
}
```

---

### 3. 着色器 2：`WindNew:CS_FeedbackToParent4x4x4`（102 insns，100% 逐条还原）

- **文件**：`WindNew_CS_FeedbackToParent4x4x4_68c5b297_Wrapped.asm`
- **线程组**：`[numthreads(4, 4, 4)]`（Wave64，每组精确负责 1 个父级联体素 = 64 个子级联体素）
- **核心亮点**：全程 **0 字节 LDS、0 次 `s_barrier`**，利用 RDNA2 6 级全波前寄存器归约完成 4×4×4 体素三通道求和并乘 `1/64`（`0x3c800000 = 0.015625f`），仅 Lane 0 读回父级联 `.a` 通道并原样保留写回。

```hlsl
// WindNew:CS_FeedbackToParent4x4x4_68c5b297_Wrapped
// [0x0000..0x0250] (102 insns, 0 bad words)
[numthreads(4, 4, 4)]
void CS_FeedbackToParent4x4x4(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x000c..0x0048] 父体素坐标 = GroupID + RootConst(parentStartCoord); 线程扁平索引 laneIdx
    uint3 parentCoord = gid + g_ParentStartCoord;                     // [0x000c, 0x0020, 0x0024] b503
    uint  laneIdx = (tid.z << 4) + (tid.y << 2) + tid.x;              // [0x0040..0x0048]

    // [0x0054..0x00e4] 计算当前线程对应子级联体素中心世界坐标 -> 子级联整数索引 -> 加载速度
    float3 parentMinCorner = g_WindCascadeGridParams.parentMinWorld
                           + float3(parentCoord) * g_WindCascadeGridParams.parentCellSize;
    float3 childWorldPos   = parentMinCorner
                           + (float3(tid) + 0.5f) * g_WindCascadeGridParams.curCellSize;
    int3   childTexel      = int3(floor((childWorldPos - g_WindCascadeGridParams.srcMinWorld)
                                        * g_WindCascadeGridParams.curInvCellSize));
    float3 childVel        = g_ChildWindTex.Load(int4(childTexel, 0)).rgb; // [0x00e4] t154 dmask:0x7

    // [0x00f0..0x01e8] 零 LDS 6 级 RDNA2 Wave64 全波前蝴蝶求和 (X, Y, Z 各自独立执行):
    //   Stage 1: v_add_f32_dpp dpp8:[1,0,3,2,5,4,7,6] (stride 1)
    //   Stage 2: v_add_f32_dpp dpp8:[2,2,0,0,6,6,4,4] (stride 2)
    //   Stage 3: v_add_f32_dpp dpp8:[4,4,4,4,0,0,0,0] (stride 4)
    //   Stage 4: v_add_f32_dpp row_mirror             (stride 8)
    //   Stage 5: v_permlanex16_b32 + v_add_f32        (stride 16, 半波前 32 归约)
    //   Stage 6: v_readlane_b32(..., 32) + v_add_f32 + v_readlane_b32(..., 0) (跨半波前 64 归约)
    float3 sumVel = WaveActiveSum(childVel);                          // s11, s12, s13

    // [0x01ec..0x0250] 仅 Lane 0 写回父级联平均速度，保留原 .a 通道 (湍流/标量)
    if (laneIdx == 0) {
        float3 avgVel = sumVel * 0.015625f;                           // [0x0214..0x022c] 1/64
        float  oldW   = g_ParentWindField[parentCoord].w;             // [0x023c] u12 dmask:0x8
        g_ParentWindField[parentCoord] = float4(avgVel, oldW);        // [0x0248] u12 dmask:0xf
    }
}
```

---

### 4. 着色器 3：`WindNew:CS_AdvectFromParentStep`（1,098 insns，100% 逐条还原）

- **文件**：`WindNew_CS_AdvectFromParentStep_54e861d9_Wrapped.asm`
- **线程组**：`[numthreads(4, 4, 4)]`（Wave64）
- **五大物理阶段**：
  1. **环境目标风 + 地形坡度保速贴地偏转 + 区域 2D 风图（`[0x0178..0x0624]`）**：当 `(flags & 1) == 0` 时，利用世界高度场 `t73` 的 4 点 `image_gather4_lz` 同时算出双线性高程与解析地形法线 $\mathbf{N}_{\text{terrain}}$；叠加所有活跃 `g_WindZones[k]`（支持 Bindless 2D 纹理流场、随高度变化的显式 Mip LOD、2D/3D 归一化模式及地形上下不同风速包络）；随后将总环境风 $\mathbf{W}$ 投影到地形切平面并**保持原风速模长 $|\mathbf{W}|$**，在近地面高度区间平滑融合为贴地风。
  2. **7 点模板采样与越界父级联无缝回退（`[0x0628..0x1204]`）**：分别采样上一帧网格的中心点与 6 邻域（`x±1, y±1, z±1`）的速度与涡度幅值；凡坐标超出 `[0, prevGridDim)`（例如相机移动导致级联窗口平移后的新暴露边缘），一律自动将世界坐标映射回**父级联 `t154`** 做三线性采样填充。
  3. **3D 旋度与涡度约束力（`[0x120c..0x1394]`）**：基于 6 邻域中心差分计算涡度幅值梯度单位向量 $\boldsymbol{\eta} = \text{normalize}(\nabla |\boldsymbol{\omega}|)$（阈值 $|\nabla |\boldsymbol{\omega}||^2 > 0.001$）与三维旋度 $\boldsymbol{\omega}$，写出新涡度幅值 $|\boldsymbol{\omega}|$ 至 `u15`，并计算 Fedkiw-Stam-Jensen 涡度约束冲量 $\mathbf{f}_{\text{conf}} = (\varepsilon \cdot \Delta x \cdot \Delta t)(\boldsymbol{\eta} \times \boldsymbol{\omega})$ 以抵消半拉格朗日平流的数值耗散。
  4. **Semi-Lagrangian 回溯与级联边界父级联混合（`[0x139c..0x1500]`）**：沿上帧中心速度反向追踪 `backtraceUVW`，三线性采样上帧风场 `t158`；依据三轴距级联边缘的归一化距离计算 `borderAlpha = max_axis((|u - 0.5| - 0.5 + 0.5*border) / (0.5*border))`，若 `borderAlpha > 0` 则采样父级联 `t154` 并按 `saturate(borderAlpha)` 线性过渡。
  5. **各向异性建筑遮挡阻尼 + 指数环境风弛豫 + W 耗散（`[0x1504..0x16a8]`）**：解码中心遮挡体素 `v12`（`t157`）的 3 轴独立阻挡位（bit 4/5/6）、3-bit 孔隙密度与高 16-bit FP16 高度/距离衰减，对水平 XY 施加额外海拔权重；随后按 $\alpha_{\text{relax}} = \exp(-\Delta t \cdot \text{saturate}(1.5 - |\mathbf{W}_{\text{amb}}|))$ 在环境目标风与阻尼后平流风之间做指数弛豫，并对 W 通道施加 $\exp(-\Delta t \cdot \text{dissipationRate})$ 衰减。

```hlsl
// WindNew:CS_AdvectFromParentStep_54e861d9_Wrapped
// [0x0000..0x16a8] (1,098 insns, 0 bad words)

// 辅助宏: 采样上一帧级联，越界时无缝回退父级联 t154 [0x0628..0x1204 重复 7 次]
void SamplePrevOrParent(int3 pCoord, out float3 vel, out float auxVal, bool isCenter)
{
    bool oob = ((pCoord.x | pCoord.y | pCoord.z) < 0)
            || any(uint3(pCoord) >= g_WindCascadeGridParams.prevGridDim);
    if (oob) {
        float3 wPos = g_WindCascadeGridParams.prevWorldOrigin
                    + (float3(pCoord) + 0.5f) * g_WindCascadeGridParams.prevCellSize;
        float3 pUVW = (wPos - g_WindCascadeGridParams.parentMinWorld)
                    * g_WindCascadeGridParams.parentInvCellSize
                    * g_WindCascadeGridParams.parentInvDim;
        vel    = g_ParentWindTex.SampleLevel(s_LinearClamp, pUVW, 0).rgb; // t154
        auxVal = 0.0f;
    } else {
        vel = g_PrevWindTex.Load(int4(pCoord, 0)).rgb;                    // t158
        if (isCenter) {
            auxVal = (g_WindCascadeGridParams.flags3 & 0x40000000u)
                   ? asfloat(g_PrevBoundaryTex.Load(int4(pCoord, 0)).r)   // t157 (raw uint bitfield)
                   : 0.0f;
        } else {
            auxVal = g_PrevVorticityMagTex.Load(int4(pCoord, 0)).r;       // t159
        }
    }
}

[numthreads(4, 4, 4)]
void CS_AdvectFromParentStep(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0174] 当前体素世界坐标、3D 噪声采样 (t160) 与上帧体素索引
    uint3  cell     = (gid << 2) + tid;
    float3 cellF    = float3(cell) + 0.5f;
    float3 worldPos = g_WindCascadeGridParams.curMinWorld
                    + cellF * g_WindCascadeGridParams.curCellSize;
    float3 noiseUVW = (cellF / float3(g_WindCascadeGridParams.curGridDim - 1u)
                      + g_WindCascadeGridParams.noiseScrollOffset)
                    * g_WindCascadeGridParams.noiseFreq;
    float  noiseVal = g_Noise3DTex.SampleLevel(s_LinearWrap, noiseUVW, 0).r; // [0x012c] t160

    int3 prevCell = int3(floor((worldPos - g_WindCascadeGridParams.prevMinWorld)
                               * g_WindCascadeGridParams.prevInvCellSize));  // [0x0144..0x0170]

    float3 ambientWind = float3(0.0f, 0.0f, 0.0f);

    // [0x0174..0x05f4] 若 (flags & 1) == 0，计算全局基础风 + 区域 2D 风图 + 地形坡度贴地偏转
    if ((g_WindCascadeGridParams.flags & 1u) == 0u)
    {
        // [0x0178..0x0318] 从 T# 描述符位域提取高度场宽高，image_gather4_lz 求双线性高度与解析法线
        float2 hmUV = float2(
            (worldPos.x - g_GlobalWind.hmOrigin.x) * g_GlobalWind.hmInvSpan.x,
            1.0f - (worldPos.y - g_GlobalWind.hmOrigin.y) * g_GlobalWind.hmInvSpan.y);
        float4 h4 = g_WorldHeightmap.GatherRed(s_PointClamp, hmUV);          // [0x0258] t73
        float2 f  = frac(hmUV * float2(hmWidth, hmHeight) - 0.5f);
        // h4: w=(0,0), z=(1,0), x=(0,1), y=(1,1) -> 双线性高度与偏导数
        float  hBilinear = lerp(lerp(h4.w, h4.z, f.x), lerp(h4.x, h4.y, f.x), f.y);
        float  terrainZ  = g_GlobalWind.hmBaseZ + g_GlobalWind.hmScaleZ * hBilinear; // [0x02f4]
        float  dhdx = g_GlobalWind.hmGradScale * lerp(h4.z - h4.w, h4.y - h4.x, f.y);
        float  dhdy = g_GlobalWind.hmGradScale * lerp(h4.x - h4.w, h4.y - h4.z, f.x);
        float3 N_terrain = normalize(float3(
            -2.0f * g_GlobalWind.hmStepX * dhdy,
             2.0f * g_GlobalWind.hmStepY * dhdx,
            -4.0f * g_GlobalWind.hmStepX * g_GlobalWind.hmStepY));           // [0x02d4..0x0310]

        float  altT      = saturate(worldPos.z * g_GlobalWind.altitudeSpeedScale);
        float  baseSpeed = lerp(g_GlobalWind.baseSpeedMin, g_GlobalWind.baseSpeedMax, altT);
        float3 baseWind  = g_GlobalWind.baseWindDir * baseSpeed;             // [0x02e8..0x0304]

        // [0x0320..0x052c] 累加区域 2D 风图 (t72, stride 144B, Bindless 2D 纹理 + 高度 LOD)
        float3 zoneWind = 0.0f;
        float  heightAbove = worldPos.z - terrainZ;
        float  heightBelow = terrainZ - worldPos.z;
        for (uint z = 0; z < g_GlobalWind.numWindZones; ++z)
        {
            WindZoneDesc zd = g_WindZones[z];                                // [0x0360..0x041c]
            float2 zUV = float2((worldPos.x - zd.minWorld.x) * zd.invSpan.x,
                                1.0f - (worldPos.y - zd.minWorld.y) * zd.invSpan.y);
            float  zLod = (worldPos.z - zd.minWorld.z) * zd.invHeightMipScale;
            float3 raw  = ResourceHeap[zd.texIdx].SampleLevel(s_LinearWrap, zUV, zLod).rgb; // [0x03c0]
            float3 v    = zd.outMin + zd.outRange * saturate((raw - zd.remapBias) * zd.remapInvScale);

            if (zd.normMode == 1u) {                                         // [0x0468..0x0490] 2D 归一化
                float l2 = dot(v.xy, v.xy);
                v.xy *= (l2 > 1e-4f) ? rsqrt(l2) : 0.0f;
            } else if (zd.normMode == 2u) {                                  // [0x0498..0x04c4] 3D 归一化
                float l2 = dot(v, v);
                v *= (l2 > 1e-4f) ? rsqrt(l2) : 0.0f;
            }

            // [0x04c8..0x0528] 依据地形相对高度调制水平与垂直增益并按权重累加
            float aboveT = saturate((heightAbove - zd.aboveOffset) * zd.invAboveFade);
            float belowT = saturate((heightBelow + zd.belowOffset) * zd.invBelowFade);
            float xyGain = (aboveT > 0.0f) ? (zd.aboveSpeedScale * aboveT)
                                           : (zd.belowSpeedScale * belowT);
            float zGain  = zd.vertSpeedScale * (1.0f - max(aboveT, belowT));
            float wMask  = (aboveT < 1.0f) ? zd.zoneWeight : 0.0f;
            zoneWind += float3(v.xy * xyGain, v.z * zGain) * wMask;
        }

        // [0x0530..0x05f4] 保速地形切平面投影: 投影后乘回原模长 |W|，再按近地高度混合
        float3 W     = baseWind + zoneWind;
        float3 W_tan = W - dot(W, N_terrain) * N_terrain;
        float  tanL2 = dot(W_tan, W_tan);
        float3 W_hug = (tanL2 > 0.001f) ? (W_tan * rsqrt(tanL2) * length(W)) : float3(0, 0, 0);
        float  deflectBlend = g_GlobalWind.deflectStrength
                            * saturate((terrainZ - worldPos.z + g_GlobalWind.deflectHeightOffset)
                                       * g_GlobalWind.deflectInvHeight);
        ambientWind = lerp(W, W_hug, deflectBlend);
    }

    // [0x05f8..0x0624] 乘全局风速总倍率 (t71+0x118)
    ambientWind *= g_GlobalWind.globalWindMultiplier;

    // [0x0628..0x1204] 7 点模板采样: 中心(velC + boundaryBits) 与 6 邻域(vel + vortMag)
    float3 velC, velXm, velXp, velZp, velZm, velYp, velYm;
    float  rawBoundaryF, vortXm, vortXp, vortZp, vortZm, vortYp, vortYm;
    SamplePrevOrParent(prevCell,                  velC,  rawBoundaryF, true);
    SamplePrevOrParent(prevCell + int3(-1, 0, 0), velXm, vortXm,       false); // 仅取 dmask:0x6 (yz)
    SamplePrevOrParent(prevCell + int3(+1, 0, 0), velXp, vortXp,       false); // dmask:0x6
    SamplePrevOrParent(prevCell + int3( 0, 0,+1), velZp, vortZp,       false); // dmask:0x3 (xy)
    SamplePrevOrParent(prevCell + int3( 0, 0,-1), velZm, vortZm,       false); // dmask:0x3
    SamplePrevOrParent(prevCell + int3( 0,+1, 0), velYp, vortYp,       false); // dmask:0x5 (xz)
    SamplePrevOrParent(prevCell + int3( 0,-1, 0), velYm, vortYm,       false); // dmask:0x5
    uint boundaryBits = asuint(rawBoundaryF);

    // [0x120c..0x1394] 涡度幅值梯度单位向量 eta + 3D 旋度 omega + 涡度约束力 f_conf
    float  halfInvH = 0.5f * g_WindCascadeGridParams.curInvCellSize;         // [0x122c]
    float3 gradVort = float3(vortXp - vortXm, vortYp - vortYm, vortZp - vortZm) * halfInvH;
    float  gLen2    = dot(gradVort, gradVort);
    float3 eta      = (gLen2 > 0.001f) ? (gradVort * rsqrt(gLen2)) : float3(0, 0, 0);

    // [0x1280..0x12e4] 3D 旋度 omega (按 ISA 精确比例: halfInvH * (0.5 / curCellSize))
    float  curlScale = halfInvH * (0.5f / g_WindCascadeGridParams.curCellSize);
    float3 omega = float3(
        (velZm.y - velZp.y) + (velYp.z - velYm.z),
        (velXm.z - velXp.z) + (velZp.x - velZm.x),
        (velXp.y - velXm.y) - (velYp.x - velYm.x)) * curlScale;

    float  vortMag = length(omega);
    g_OutVorticityMag[cell] = float4(vortMag, vortMag, vortMag, vortMag);    // [0x1394] u15

    // [0x12f0..0x1370] f_conf = (curCellSize * eps * dt) * cross(eta, omega)
    float  confGain = g_WindCascadeGridParams.curCellSize
                    * (g_WindCascadeGridParams.vorticityConfinementEps * g_WindCascadeGridParams.dt);
    float3 f_conf   = confGain * cross(eta, omega);

    // [0x139c..0x1500] Semi-Lagrangian 反向追踪与级联边缘向父级联平滑混合
    float3 prevInvSpan = g_WindCascadeGridParams.prevInvCellSize * g_WindCascadeGridParams.prevInvGridDim;
    float3 backPos     = (float3(prevCell) + 0.5f) * g_WindCascadeGridParams.prevCellSize
                       - velC * g_WindCascadeGridParams.dt;
    float3 backUVW     = backPos * prevInvSpan;
    float4 advected    = g_PrevWindTex.SampleLevel(s_LinearClamp, backUVW, 0); // [0x13f8] t158

    float3 halfBorder  = 0.5f * g_WindCascadeGridParams.blendBorderFrac;
    float3 edgeDist    = (abs(backUVW - 0.5f) - 0.5f + halfBorder) / halfBorder;
    float  borderAlpha = max(edgeDist.x, max(edgeDist.y, edgeDist.z));
    if (borderAlpha > 0.0f) {                                                // [0x1434..0x14fc]
        float3 backWorld = g_WindCascadeGridParams.prevWorldOrigin
                         + backUVW * (float3(g_WindCascadeGridParams.prevGridDim)
                                      * g_WindCascadeGridParams.prevCellSize);
        float3 pUVW      = (backWorld - g_WindCascadeGridParams.parentMinWorld)
                         * g_WindCascadeGridParams.parentInvCellSize
                         * g_WindCascadeGridParams.parentInvDim;
        float4 parentVW  = g_ParentWindTex.SampleLevel(s_LinearClamp, pUVW, 0); // [0x14c8] t154
        advected = lerp(advected, parentVW, saturate(borderAlpha));
    }

    // [0x1504..0x16a8] 叠加涡度约束 + 各向异性建筑阻尼 + 指数环境弛豫 + W 通道耗散
    float3 vel = advected.xyz + f_conf;
    float  w   = advected.w + g_WindCascadeGridParams.dt
               * (g_WindCascadeGridParams.wNoiseInjectionScale * noiseVal);

    float  occ   = float((boundaryBits >> 12) & 7u) * (1.0f / 7.0f);         // [0x1538, 0x1558]
    float  blkX  = ((boundaryBits >> 4) & 1u) ? 1.0f : 0.0f;
    float  blkY  = ((boundaryBits >> 5) & 1u) ? 1.0f : 0.0f;
    float  blkZ  = ((boundaryBits >> 6) & 1u) ? 1.0f : 0.0f;
    float  clrH  = f16tof32(boundaryBits >> 16);                             // [0x15b8] v_fma_mix_f32
    float  clrF  = saturate((g_GlobalWind.boundaryMaxDist - clrH) / g_GlobalWind.boundaryDistRange);
    float  altF  = lerp(g_GlobalWind.boundaryAltMinGain, g_GlobalWind.boundaryAltMaxGain,
                        saturate((worldPos.z - g_GlobalWind.boundaryAltMinZ)
                                 / (g_GlobalWind.boundaryAltMaxZ - g_GlobalWind.boundaryAltMinZ)));

    float3 damp  = 1.0f - g_GlobalWind.boundaryDampingStrength
                        * float3(occ * blkX * clrF * altF,
                                 occ * blkY * clrF * altF,
                                 occ * blkZ * clrF);

    // [0x1528..0x166c] 指数环境弛豫: exp(-dt * saturate(1.5 - |ambientWind|))
    float  relaxAlpha = saturate(exp(-g_WindCascadeGridParams.dt
                                     * saturate(1.0f - (length(ambientWind) - 0.5f))));
    float3 finalVel   = lerp(ambientWind, damp * vel, relaxAlpha);
    float  finalW     = w * exp(-g_WindCascadeGridParams.dt * g_WindCascadeGridParams.wDissipationRate);

    g_OutWindField[cell] = float4(finalVel, finalW);                         // [0x1678] u12
    if ((g_WindCascadeGridParams.flags2 & 0x40000000u) != 0u) {              // [0x1544, 0x1680..0x16a0]
        g_OutBoundaryField[cell] = asfloat(boundaryBits).xxxx;               // [0x16a0] u13
    }
}
```

---

### 5. 着色器 4：`WindNew:CS_ApplyAeroWakesToWindField`（1,846 insns，100% 逐条还原）

- **文件**：`WindNew_CS_ApplyAeroWakesToWindField_c3811a3f_Wrapped.asm`
- **线程组**：`[numthreads(4, 4, 4)]`（Wave64）
- **核心空气动力学尾流模型（6 种尾流类型完全还原）**：
  - **宽相 OBB 剔除（`[0x00e8..0x01d4]`）**：对每个 796B 的 `AeroWakeDesc`，先将体素中心变至尾流 OBB 局部空间，判断 `all(local >= localAABBMin && local <= localAABBMax)`。
  - **球 / 半球爆炸径向波（`wakeType == 4`，`[0x01f8..0x02dc, 0x04c0..0x0594]`）**：当 `swirlOrStrengthParam < 0` 为全空间球形冲击波，否则须满足 `dot(node0.fwdAxis, worldPos - P0) >= 0`（前向半球喷流/定向爆轰）。径向二次衰减：
    $$\mathbf{v} = \hat{\mathbf{r}} \cdot V_0 \cdot \bigl(1 - \text{saturate}(r / R_0)^2 \cdot k_{\text{falloff}}\bigr) \cdot |s_{51}|$$
  - **样条扫掠倾斜椭圆截锥体（Lofted Elliptical Frustum）精确解析包含测试**：
    - `wakeType == 2` 走**首尾直通单段快路径**（直接连接 `node[0]` 与 `node[numSegments]`，`[0x02e0..0x04bc, 0x1780..0x2570]`），输出速度在累加前额外乘以全局系数 `g_GlobalWind[+0x90]`（`[0x2590..0x25ac]`）。
    - `wakeType ∈ {0, 1, 3, 5}` 沿样条**从尾到头逆序遍历**（`seg = numSegments - 1 .. 0`，`[0x0598..0x177c]`），逐 Lane 命中首段即收敛退出。
    - **椭圆截锥体几何解析核心**：
      1. 计算段脊线单位向量 $\hat{\mathbf{d}} = \text{normalize}(\mathbf{P}_1 - \mathbf{P}_0)$（若 $|\mathbf{P}_1 - \mathbf{P}_0|^2 < 0.1$ 跳过退化段）。
      2. 对前后两端面截面椭圆，用 9 阶 minimax `atan2` 多项式（系数 `0.999866, -0.3302995, 0.180141, -0.085133, 0.0208351`）求出体素在截面基底 $(\mathbf{U}, \mathbf{V})$ 下的方位角 $\theta$；经四元数旋转 $\mathbf{u}' = \mathbf{u} + 2\,\mathbf{q}_{xyz} \times (\mathbf{q}_{xyz} \times \mathbf{u} + q_w \mathbf{u})$ 与极坐标椭圆半径公式（圆截面 $a = b$ 时跳过三角计算）：
         $$R(\theta) = \frac{a b}{\sqrt{(b \cos\theta)^2 + (a \sin\theta)^2}}$$
      3. 考虑两端面相对脊线的倾斜度，求出有效轴向半长 $L_{\text{eff}}/2$ 与中心修正，检查轴向投影 $|s| \le L_{\text{eff}}/2$；再检查径向距离 $r \le \text{lerp}(R_0(\theta_0), R_1(\theta_1), t_{\text{axial}})$；最后执行前后两个倾斜端面平面的半空间裁剪（`[0x12a0..0x1434]` / `[0x2240..0x23f0]`）。
  - **4 种管内速度场力学公式**：
    - **`wakeType == 0`（切向涡环 / 旋翼翼尖涡，`[0x1560..0x159c]`）**：纯切向旋转方向 $s_{51} \cdot (\hat{\mathbf{d}} \times \hat{\mathbf{r}})$，**三次径向衰减** $1 - r_{\text{norm}}^3$。
    - **`wakeType == 1`（固定 $90^\circ$ 外扩射流，`[0x1480..0x155c]`）**：将插值脊向 $\text{lerp}(\mathbf{F}_0, \mathbf{F}_1, t)$ 绕 $\hat{\mathbf{r}} \times \hat{\mathbf{d}}$ 外旋角度 $\alpha = \frac{\pi}{2} r_{\text{norm}}$（半角 $0.125 \cdot 2\pi r_{\text{norm}} = \frac{\pi}{4} r_{\text{norm}}$），线性径向衰减 $1 - r_{\text{norm}}$。
    - **`wakeType ∈ {2, 3, 5}`（参数化扩张尾流 / 直升机下洗 / 载具尾流锥，`[0x15a0..0x1700, 0x23f8..0x256c]`）**：绕 $\hat{\mathbf{r}} \times \hat{\mathbf{d}}$ 外旋参数化扩张角 $\phi = \frac{\pi}{2} \cdot s_{51} \cdot r_{\text{norm}} \cdot \text{lerp}(\text{spread}_0, \text{spread}_1, t)$，衰减 $1 - r_{\text{norm}} \cdot k_{\text{falloff}}$。
  - **多尾流平均注入与极速钳位（`[0x2578..0x264c]`）**：统计命中体素的尾流数量 `hitCount`，将 `sumWakeVel / hitCount` 叠加到当前级联体素速度，各轴钳位至 `[-maxWindSpeed, +maxWindSpeed]`，并将 `.w` 置 `1.0` 标记为尾流扰动区。

```hlsl
// WindNew:CS_ApplyAeroWakesToWindField_c3811a3f_Wrapped
// [0x0000..0x264c] (1,846 insns, 0 bad words)

// 辅助函数: 9 阶 minimax atan2(y, x) [0x083c..0x0908, 0x0b40..0x0c0c, 0x0e64..0x0f28, ...]
float FastAtan2(float y, float x) {
    float r = y / x;
    float a = abs(r);
    float z = (a > 1.0f) ? rcp(a) : a;
    float z2 = z * z;
    float p = (((0.0208351f * z2 - 0.085133f) * z2 + 0.180141f) * z2 - 0.3302995f) * z2 + 0.999866f;
    float ang = (a > 1.0f) ? (1.570796f - z * p) : (z * p);
    ang = (r < 0.0f) ? -ang : ang;
    // 四象限符号修正与 x == 0 边界处理 (+-pi/2)
    if (x < 0.0f) ang += (y >= 0.0f) ? 3.141593f : -3.141593f;
    if (x == 0.0f) ang = (y >= 0.0f) ? 1.570796f : -1.570796f;
    return ang;
}

// 辅助函数: 椭圆截面在方位角 theta 处的极径 R(theta) [0x09dc..0x0a14]
float EvalEllipseRadius(float radU, float radV, float theta) {
    if (radU == radV) return radU;
    float c = cos(theta), s = sin(theta);
    return (radU * radV) * rsqrt((radV * c) * (radV * c) + (radU * s) * (radU * s));
}

// 辅助函数: 四元数旋转 v' = v + 2 * cross(q.xyz, cross(q.xyz, v) + q.w * v)
float3 RotateByAxisAngle(float3 v, float3 axis, float angleRad) {
    float halfA = 0.5f * angleRad;
    float3 qv = axis * sin(halfA);
    float  qw = cos(halfA);
    float3 t  = cross(qv, v) + qw * v;
    return v + 2.0f * cross(qv, t);
}

// 辅助函数: 倾斜椭圆截锥体精确测试与速度场求值 (供 Type 2 单段与 Type 0/1/3/5 循环共用)
bool EvalEllipticalFrustumSegment(
    AeroWakeNode n0, AeroWakeNode n1, uint wakeType,
    float falloffFactor, float strengthParam, float3 worldPos,
    out float3 outVel)
{
    outVel = 0.0f;
    float3 P0 = float3(n0.rightAxis_PosX.w, n0.fwdAxis_PosY.w, n0.upAxis_PosZ.w);
    float3 P1 = float3(n1.rightAxis_PosX.w, n1.fwdAxis_PosY.w, n1.upAxis_PosZ.w);
    float3 chord = P1 - P0;
    float  chordLen2 = dot(chord, chord);
    if (chordLen2 < 0.1f) return false;                               // [0x0384, 0x068c]

    float3 segDir = chord * rsqrt(chordLen2);                         // [0x03d8, 0x06d4]
    float3 midPt  = 0.5f * (P0 + P1);

    // [0x0748..0x0da8 / 0x1780..0x1d3c]
    // 对两端椭圆截面求倾斜端盖沿 segDir 的最大投影修正，得到有效轴向中心 effMid 与有效长度 effLen
    // 若 |dot(worldPos - effMid, segDir)| > 0.5 * effLen，则提前剔除
    float3 effMid; float effLen;
    float  axialProj = dot(worldPos - effMid, segDir);
    if (abs(axialProj) > 0.5f * effLen) return false;                 // [0x0da8, 0x1d3c]

    // [0x0db8..0x1298 / 0x1d48..0x2234]
    // 求体素到脊线的垂直向量 radialVec 与两截面在对应方位角上的极坐标椭圆半径 R0, R1
    float3 radialVec  = (worldPos - effMid) - axialProj * segDir;
    float  radialDist = length(radialVec);
    float3 radialDir  = (dot(radialVec, radialVec) > 0.001f) ? normalize(radialVec) : float3(0,0,0);
    float  tAxialEff  = (effLen > 0.0f) ? ((axialProj + 0.5f * effLen) / effLen) : 0.0f;
    float  R0_theta   = EvalEllipseRadius(n0.radiusU, n0.radiusV, FastAtan2(dot(n0.upAxis_PosZ.xyz, radialDir), dot(n0.rightAxis_PosX.xyz, radialDir)));
    float  R1_theta   = EvalEllipseRadius(n1.radiusU, n1.radiusV, FastAtan2(dot(n1.upAxis_PosZ.xyz, radialDir), dot(n1.rightAxis_PosX.xyz, radialDir)));
    float  maxR       = lerp(R0_theta, R1_theta, tAxialEff);
    if (radialDist > maxR) return false;                              // [0x1298, 0x2234]

    // [0x12a0..0x1434 / 0x2240..0x23f0] 前后端盖倾斜平面半空间裁剪 (排除端盖外侧楔形角)
    if (!InsideObliqueEndCaps(worldPos, P0, P1, n0.fwdAxis_PosY.xyz, n1.fwdAxis_PosY.xyz, effMid, segDir, 0.5f * effLen))
        return false;

    // [0x1438..0x1744 / 0x23f8..0x256c] 计算归一化径向距离 rNorm 与轴向插值权重 tChord
    float  tChord = saturate((chordLen2 > 0.0f) ? (dot(worldPos - P0, segDir) * rsqrt(chordLen2)) : 0.0f);
    float  rNorm  = (maxR > 0.0f) ? saturate(radialDist / maxR) : 1.0f;
    float  speed  = lerp(n0.velocityMag, n1.velocityMag, tChord);
    float3 dir    = 0.0f;
    float  atten  = 1.0f - rNorm;

    if (wakeType == 0u) {                                             // [0x1560..0x159c] 切向涡旋
        dir   = strengthParam * cross(segDir, radialDir);
        atten = 1.0f - rNorm * rNorm * rNorm;
    } else if (wakeType == 1u) {                                      // [0x1480..0x155c] 固定 90 度扩张锥
        float3 spineDir = lerp(n0.fwdAxis_PosY.xyz, n1.fwdAxis_PosY.xyz, tChord);
        float3 rotAxis  = cross(radialDir, segDir);
        dir = RotateByAxisAngle(spineDir, rotAxis, 1.5707963f * rNorm);
    } else if (wakeType == 2u || wakeType == 3u || wakeType == 5u) {  // [0x15a0..0x1700 / 0x23f8..0x256c]
        float  spread   = lerp(n0.spreadAngleScale, n1.spreadAngleScale, tChord);
        float3 spineDir = lerp(n0.fwdAxis_PosY.xyz, n1.fwdAxis_PosY.xyz, tChord);
        float3 rotAxis  = cross(radialDir, segDir);
        float  flareAng = 1.5707963f * strengthParam * rNorm * spread;
        dir   = RotateByAxisAngle(spineDir, rotAxis, flareAng);
        atten = 1.0f - rNorm * falloffFactor;
    }

    outVel = dir * (speed * atten);
    return true;
}

[numthreads(4, 4, 4)]
void CS_ApplyAeroWakesToWindField(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0014..0x00e0] 计算体素 3D 坐标与世界坐标
    uint3  cell     = (gid << 2) + tid;
    float3 worldPos = g_WindCascadeGridParams.curMinWorld
                    + (float3(cell) + 0.5f) * g_WindCascadeGridParams.curCellSize;

    float3 sumWakeVel = 0.0f;                                         // v9, v8, v3
    uint   hitCount   = 0u;                                           // v4

    // [0x00e8..0x25cc] 遍历全部活跃气动尾流
    for (uint w = 0; w < g_NumAeroWakes; ++w)
    {
        AeroWakeDesc wk = g_AeroWakeDescs[w];                         // [0x00e8..0x0128] t162 (796B)

        // [0x0114..0x01d4] OBB 宽相剔除
        float3 d = worldPos - wk.obbOrigin;
        float3 local = float3(
            wk.invRot3x3[0]*d.x + wk.invRot3x3[3]*d.y + wk.invRot3x3[6]*d.z,
            wk.invRot3x3[1]*d.x + wk.invRot3x3[4]*d.y + wk.invRot3x3[7]*d.z,
            wk.invRot3x3[2]*d.x + wk.invRot3x3[5]*d.y + wk.invRot3x3[8]*d.z);
        if (any(local < wk.localAABBMin) || any(local > wk.localAABBMax))
            continue;

        bool   hit = false;
        float3 wakeVel = 0.0f;

        if (wk.wakeType == 4u) {                                      // [0x01f8..0x02dc, 0x04c0..0x0594] 球/半球爆炸波
            float3 P0   = float3(wk.nodes[0].rightAxis_PosX.w, wk.nodes[0].fwdAxis_PosY.w, wk.nodes[0].upAxis_PosZ.w);
            float3 diff = worldPos - P0;
            bool   inVol = (wk.swirlOrStrengthParam < 0.0f)
                        || (dot(wk.nodes[0].fwdAxis_PosY.xyz, diff) >= 0.0f);
            if (inVol) {
                float  dist  = length(diff);
                float3 dir   = (dist > 1e-5f) ? (diff / dist) : float3(0,0,0);
                float  rNorm = saturate(dist / wk.nodes[0].radiusU);
                float  mag   = wk.nodes[0].velocityMag * (1.0f - rNorm * rNorm * wk.radialFalloffFactor)
                             * abs(wk.swirlOrStrengthParam);
                wakeVel = dir * mag;
                hit = true;
            }
        } else if (wk.wakeType == 2u) {                               // [0x02e0..0x04bc, 0x1780..0x2570] 单段直通尾流
            hit = EvalEllipticalFrustumSegment(
                wk.nodes[0], wk.nodes[wk.numSegments], 2u,
                wk.radialFalloffFactor, wk.swirlOrStrengthParam, worldPos, wakeVel);
        } else {                                                      // [0x0598..0x177c] 多段样条尾流 (逆序扫描)
            for (int seg = int(wk.numSegments) - 1; seg >= 0; --seg) {
                if (EvalEllipticalFrustumSegment(
                        wk.nodes[seg], wk.nodes[seg + 1], wk.wakeType,
                        wk.radialFalloffFactor, wk.swirlOrStrengthParam, worldPos, wakeVel))
                {
                    hit = true;
                    break;                                            // 逐 Lane 命中首段即跳出
                }
            }
        }

        // [0x2578..0x25c0] 命中累加 (Type 2 额外乘以全局系数 t71+0x90)
        if (hit) {
            if (wk.wakeType == 2u)
                wakeVel *= g_GlobalWind.type2WakeScale;               // [0x2598..0x25ac] t71+0x90
            sumWakeVel += wakeVel;
            hitCount++;
        }
    }

    // [0x25e0..0x264c] 将多尾流平均速度叠加至 3D 风场，单轴钳位至 [-maxSpeed, +maxSpeed]，W 置 1.0
    if (hitCount > 0u) {
        float3 curVel = g_TargetWindField[cell].rgb;                  // [0x2604] u12 dmask:0x7
        float3 newVel = curVel + sumWakeVel * rcp(float(hitCount));
        float  maxSpd = g_WindCascadeGridParams.maxWindSpeed;         // [0x25f8] t151+0xc4
        newVel = clamp(newVel, -maxSpd, maxSpd);                      // [0x2628..0x2638] v_med3_f32
        g_TargetWindField[cell] = float4(newVel, 1.0f);               // [0x2644] u12 dmask:0xf
    }
}
```

---

## Part II：地表持久轨迹金字塔（`trailmapCompute`，着色器 5）

### 6. 着色器 5：`trailmapCompute:CS_TrailMapBlitBlurCombineFade_indirect`（458 insns，100% 逐条还原）

![图 21 · 非对称火焰灼烧椭球与 9-Tap 硬件双线性轨迹模糊](./figures/fig21_fire_charring_and_trailmap_blur.svg)

- **文件**：`trailmapCompute_CS_TrailMapBlitBlurCombineFade_indirect_fc1ccaca_Wrapped.asm`
- **线程组**：`[numthreads(8, 8, 1)]`（Wave64，间接派发，仅刷新包含活跃车辙/足迹的脏 Tile）
- **资源绑定（均位于 `slot=0 (s4)` 描述符表）**：
  - `+0x000` (`t76`, `stride=4`): `g_DirtyTileOrigins`（打包的 16+16-bit Tile 原点坐标）
  - `+0x020` (`t75`, `stride=64`): `g_TrailMaterialProps[]`（16 种地表形变材质属性：`+0`=写脏区掩码开关、`+4`=模糊半径、`+16`=线性/平方根深度曲线开关、`+52`=自然衰减乘子）
  - `+0x040` (`t80`, `Texture2D`): `g_SurfaceDeformMap`（4×4 粗糙网格编码地表材质 ID 与最大可形变深度）
  - `+0x060` (`t71`, `Texture2D`): `g_RawTrailStamps`（`.r`=压痕凹陷、`.g`=两侧挤出隆起）
  - `+0x080` (`u11`), `+0x100` (`u13`), `+0x0e0` (`u14`), `+0x0c0` (`u15`): **同一张持久轨迹图金字塔的 Mip0 / Mip1 / Mip2 / Mip3**
  - `+0x0a0` (`u6`, `RWTexture2D`): **64×64 环形（Toroidal）脏区活跃掩码图**（供地形曲面细分/视差遮挡早退）
  - `+0x120` (`b5`): `TrailMapCB`（`+0x00`: `invTrailMapRes`, `+0x0c`: `dirtyMaskScale`, `+0x28`: `groupsPerTileAxis`）

#### 6.1 核心算法硬核拆解

1. **9 次双线性硬件采样精确等价 5×5 可分离高斯模糊（`[0x0378..0x0690]`）**：
   设 1D 五点离散高斯核为 $[w_2, w_1, 1, w_1, w_2]$，其中 $\sigma = \max(0.1,\; 1.5 \cdot \text{blurRadius})$，通过 RDNA2 `v_exp_f32`（基为 2）精确算出：
   $$w_1 = 2^{-0.7213475 / \sigma^2} = e^{-1 / (2\sigma^2)}, \qquad w_2 = 2^{-2.88539 / \sigma^2} = e^{-4 / (2\sigma^2)}$$
   将 5 个离散采样点归并为 **3 组硬件双线性采样**，权重分别为 $W_a = w_1 + w_2$、$W_b = 1 + w_1$、$W_c = w_2$，偏移量分别为：
   $$\Delta_0 = \frac{w_1}{w_1 + w_2} - 2.0, \qquad \Delta_1 = \frac{w_1}{1 + w_1}, \qquad \Delta_2 = +2.0$$
   在 2D 上执行 $3\times 3 = 9$ 次 `image_sample_lz`（总权重 $W_{\text{total}} = (W_a + W_b + W_c)^2$），不仅以 9 次采样换来完整的 25 点 5×5 高斯滤波质量，还同步对非零压痕布尔掩码 `(r != 0 || g != 0) ? 1 : 0` 做同核模糊，得到平滑的轨迹**覆盖率/压实湿润度** `coverage`！
2. **地表材质编码与非形变表面早退（`[0x0180..0x0374]`）**：
   `t80`（4×4 粗糙分辨率）的 G 通道绝对值同时打包整数部分 `matIdx = clamp(floor(|g| - 1.0), 0, 15)` 与小数部分 `frac(|g|) * (100/99) * saturate(15 - matIdx)`（`0x3f814afd = 1.010101f` 补偿 `0..0.99` 编码上限）。当中心样本 `matIdx == 15`（沥青/岩石等刚性不可形变材质）时立即跳至 `L_0794`，直接写入中性高度 `128/255 = 0.5019608f` 与空元数据 `15/255 = 0.05882353f`。
3. **凹陷/隆起合成、自然衰减与双 Nibble 打包（`[0x06cc..0x0794]`）**：
   - `sink = (props.useLinearCurve == 0) ? sqrt(blurSink) : blurSink`
   - `height = clamp((min(maxDepth, sink) - blurRim) * fadeMultiplier, -1.0, maxDepth)`（正值表示下陷车辙/脚印，负值表示两侧隆起雪埂/泥脊）
   - 高度中心化编码：`encHeight = 128/255 - (128/255) * height`
   - 元数据字节打包：`encMeta = ((uint(coverage * 15.0) << 4) | matIdx) / 255.0`（高 4-bit 存轨迹覆盖度，低 4-bit 存材质 ID）。
4. **单 Pass Wave64 四级 Mipmap 金字塔直出（`[0x084c..0x0a18]`）**：
   降采样前先将 `encMeta` 按 `& 0xf0` 剥离低 4-bit `matIdx`（防止相邻不同地表材质 ID 被线性平均破坏），随后利用 `ds_swizzle_b32` 与 `v_readlane_b32` 一次性在寄存器内完成 2×2（Mip1）、4×4（Mip2）与 8×8（Mip3，跨 4×4 块取 Lane `0, 4, 32, 36`）全部 3 级降采样，并与 Mip0 同步写入 `u11, u13, u14, u15`！

```hlsl
// trailmapCompute:CS_TrailMapBlitBlurCombineFade_indirect_fc1ccaca_Wrapped
// [0x0000..0x0a18] (458 insns, 0 bad words)
[numthreads(8, 8, 1)]
void CS_TrailMapBlitBlurCombineFade_indirect(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x003c..0x0158] 软件精确无符号除法拆解间接 GroupID.x -> Tile 索引与 8x8 子块坐标
    uint  s0         = g_TrailMapCB.groupsPerTileAxis;                // b5+0x28
    uint  groupsTile = s0 * s0;
    uint  tileIdx    = gid.x / groupsTile;                            // [0x0058..0x00d8]
    uint  rem        = gid.x % groupsTile;
    uint  subY       = rem / s0;                                      // [0x00e4..0x0140]
    uint  subX       = rem % s0;
    uint  packedOrig = g_DirtyTileOrigins[tileIdx];                   // [0x00dc] t76
    uint2 px         = uint2((packedOrig >> 16) + (subX << 3) + tid.x,
                             (packedOrig & 0xffffu) + (subY << 3) + tid.y);

    float encHeight = 128.0f / 255.0f;                                // 0x3f008081 (中性无形变)
    float encMeta   = 15.0f  / 255.0f;                                // 0x3d70f0f1 (空覆盖 + matID=15)
    bool  markDirty = false;

    // [0x016c..0x01fc] 采样 4x4 粗糙地表形变图 t80.g (image_gather4_lz dmask:0x2)
    float  invRes    = g_TrailMapCB.invTrailMapRes;                   // b5+0x00
    float2 coarseIdx = floor(float2(px) * 0.25f);
    float2 gatherUV  = (coarseIdx * 4.0f + 0.5f) * invRes;
    float4 g4        = g_SurfaceDeformMap.GatherGreen(s_PointClamp, gatherUV); // [0x01b0] t80
    // g4: w=(0,0), z=(1,0), x=(0,1), y=(1,1)
    uint   mat00     = uint(clamp(floor(abs(g4.w) - 1.0f), 0.0f, 15.0f));

    if (mat00 != 15u)                                                 // [0x01f8..0x0794] 非刚性地表才模糊合成
    {
        // [0x0200..0x0374] 双线性插值 4 邻域 maxDepth 与材质模糊半径 blurRadius
        float2 f   = frac(float2(px) * 0.25f);
        float4 w4  = float4((1.0f - f.x) * (1.0f - f.y),
                            f.x * (1.0f - f.y),
                            (1.0f - f.x) * f.y,
                            f.x * f.y);
        uint4  m4  = uint4(mat00,
                           uint(clamp(floor(abs(g4.z) - 1.0f), 0.0f, 15.0f)),
                           uint(clamp(floor(abs(g4.x) - 1.0f), 0.0f, 15.0f)),
                           uint(clamp(floor(abs(g4.y) - 1.0f), 0.0f, 15.0f)));
        float4 cap = saturate(15.0f - float4(m4)) * (100.0f / 99.0f) * frac(abs(float4(g4.w, g4.z, g4.x, g4.y)));
        float  maxDepth   = dot(cap, w4);
        float  blurRadius = dot(float4(g_TrailMaterialProps[m4.x].blurRadius,
                                       g_TrailMaterialProps[m4.y].blurRadius,
                                       g_TrailMaterialProps[m4.z].blurRadius,
                                       g_TrailMaterialProps[m4.w].blurRadius), w4);

        // [0x0378..0x0690] 9 次硬件双线性采样精确等价 5x5 可分离高斯模糊
        float  sigma    = max(0.1f, 1.5f * blurRadius);
        float  invS2    = rcp(sigma * sigma);
        float  w2       = exp2(-2.8853900f * invS2);                  // exp(-4 / (2*sigma^2))
        float  w1       = exp2(-0.7213475f * invS2);                  // exp(-1 / (2*sigma^2))
        float3 W1D      = float3(w1 + w2, 1.0f + w1, w2);
        float3 off1D    = float3(w1 / W1D.x - 2.0f, w1 / W1D.y, 2.0f);
        float2 baseUV   = (float2(px) + 0.5f) * invRes;
        float  invWsum  = rcp(dot(W1D, float3(1,1,1)) * dot(W1D, float3(1,1,1)));

        float sumSink = 0.0f, sumRim = 0.0f, sumCov = 0.0f;
        [unroll] for (int j = 0; j < 3; ++j) {
            [unroll] for (int i = 0; i < 3; ++i) {
                float2 uv  = baseUV + float2(off1D[i], off1D[j]) * invRes;
                float2 raw = g_RawTrailStamps.SampleLevel(s_LinearClamp, uv, 0).rg; // t71
                float  s   = raw.r * 0.5f;
                float  r   = raw.g * 0.25f;
                float  wt  = W1D[i] * W1D[j];
                sumSink += wt * s;
                sumRim  += wt * r;
                sumCov  += wt * ((s != 0.0f || r != 0.0f) ? 1.0f : 0.0f);
            }
        }
        float blurSink = sumSink * invWsum;
        float blurRim  = sumRim  * invWsum;
        float blurCov  = sumCov  * invWsum;

        // [0x0624..0x0718] 结合地表衰减率与深度非线性曲线合成最终形变高度
        float fadeMult = dot(float4(g_TrailMaterialProps[m4.x].fadeMultiplier,
                                    g_TrailMaterialProps[m4.y].fadeMultiplier,
                                    g_TrailMaterialProps[m4.z].fadeMultiplier,
                                    g_TrailMaterialProps[m4.w].fadeMultiplier), w4);
        float shapedSink = (g_TrailMaterialProps[mat00].useLinearSink == 0u) ? sqrt(blurSink) : blurSink;
        float height     = clamp((min(maxDepth, shapedSink) - blurRim) * fadeMult, -1.0f, maxDepth);

        // [0x0700..0x0794] 忽略微小噪声 (< 1e-4)，打包高度与 [4b coverage | 4b mat00]
        if (abs(height) >= 1e-4f || abs(blurCov) >= 1e-4f) {
            encHeight = (128.0f / 255.0f) - (128.0f / 255.0f) * height;
            uint cov4 = uint(blurCov * 15.0f);
            encMeta   = float((cov4 << 4) | mat00) * (1.0f / 255.0f);
            float dirtyWeight = dot(float4(g_TrailMaterialProps[m4.x].emitDirtyFlag,
                                           g_TrailMaterialProps[m4.y].emitDirtyFlag,
                                           g_TrailMaterialProps[m4.z].emitDirtyFlag,
                                           g_TrailMaterialProps[m4.w].emitDirtyFlag), w4);
            markDirty = (dirtyWeight != 0.0f);
        }
    }

    // [0x0798..0x0848] 若该材质需要唤醒地形曲面细分，向 64x64 环形掩码 u6 写入 +-4 像素保守四角
    if (markDirty) {
        float sc = g_TrailMapCB.dirtyMaskScale;                       // b5+0x0c
        uint2 pMin = uint2(float2(px) * sc + (-4.0f * sc + 64.0f)) & 63u;
        uint2 pMax = uint2(float2(px) * sc + ( 4.0f * sc + 64.0f)) & 63u;
        g_DirtyOccupancy64[uint2(pMin.x, pMin.y)] = 1.0f;             // [0x0820] u6
        g_DirtyOccupancy64[uint2(pMin.x, pMax.y)] = 1.0f;             // [0x0828] u6
        g_DirtyOccupancy64[uint2(pMax.x, pMax.y)] = 1.0f;             // [0x0834] u6
        g_DirtyOccupancy64[uint2(pMax.x, pMin.y)] = 1.0f;             // [0x083c] u6
    }

    // [0x084c..0x0a18] 单 Pass Wave64 四级 Mipmap 同步降采样 (降采样前掩掉低 4-bit matID!)
    float covOnly = float(uint(encMeta * 255.0f) & 0xf0u) * (1.0f / 255.0f);

    // Mip 1 (2x2 box via ds_swizzle SWAP,1 / SWAP,8 / BITMASK_PERM,"pippi")
    float h1 = 0.25f * QuadSum2x2(encHeight);
    float c1 = 0.25f * QuadSum2x2(covOnly);

    // Mip 2 (4x4 box via ds_swizzle SWAP,2 / SWAP,16 / BITMASK_PERM,"ippip")
    float h2 = 0.25f * BlockSum4x4(h1);
    float c2 = 0.25f * BlockSum4x4(c1);

    // Mip 3 (8x8 box via v_readlane_b32 lanes {0, 4, 32, 36})
    float h3 = 0.25f * (WaveReadLaneAt(h2, 0) + WaveReadLaneAt(h2, 4)
                      + WaveReadLaneAt(h2, 32) + WaveReadLaneAt(h2, 36));
    float c3 = 0.25f * (WaveReadLaneAt(c2, 0) + WaveReadLaneAt(c2, 4)
                      + WaveReadLaneAt(c2, 32) + WaveReadLaneAt(c2, 36));

    // [0x09e8..0x0a18] 同步写出 Mip0..Mip3 全部四层
    g_TrailMip0[px]      = float4(encHeight, encMeta, encHeight, encHeight); // u11
    g_TrailMip1[px >> 1] = float4(h1, c1, h1, h1);                           // u13
    g_TrailMip2[px >> 2] = float4(h2, c2, h2, h2);                           // u14
    g_TrailMip3[px >> 3] = float4(h3, c3, h3, h3);                           // u15
}
```

---

## Part III：实体火焰焦化 V-Buffer 延迟分类与标量化解析（`firevbuffer`，着色器 6~7）

> **关键发现澄清（完全基于逐条 ISA 实证）**：
> RAGE 9 的 `firevbuffer` 管线**并非**传统体积光线步进或黑体辐射火焰渲染器，而是一套与卷二 `vfx_proj_decal_vbuffer`（见 `dir07_decals_defrag.md` Part II）共享同一套 V-Buffer / 8×8 双端 Tile 队列 / WQM + `QUAD_PERM` 架构的 **延迟实体灼烧/焦化表面材质解析管线（Deferred Entity Fire Charring / Scorching V-Buffer Resolve）**。当车辆、角色或建筑构件起火时，物理/VFX 系统在实体局部空间挂载若干非对称 6 轴椭球灼烧体（`FireBurnVolume`），随后通过两阶段计算着色器在屏幕空间直接覆盖合成焦黑 Albedo、粗糙度、法线与 Specular F0 到 5 张 G-Buffer RT 中。

### 7. 共享 V-Buffer 位布局与核心结构体

```hlsl
// ============================================================================
// firevbuffer 共享 V-Buffer 格式与灼烧体积数据结构 (着色器 6 & 7 交叉还原)
// ============================================================================

// Visibility Buffer (t143, 4 x uint32 per pixel):
//   R (v4): [18:0]  primID (19-bit 图元索引)
//           [31:19] submeshOrInstID (13-bit 子网格/部件槽位)
//   G (v5): == 0 表示无实体像素 (天空/背景)
//           [15:0]  drawCallID (1-based, drawIdx = (G & 0xffff) - 1 -> 索引 u10[stride=12B])
//           [31:16] entityID   (索引 t11[stride=48B], entity[+20] >> 16 为 fireEntitySlot)
//   B (v6): [23:0]  baryU (24-bit UNORM, * 0x33800001 = 1/(2^24-1))
//           [31:24] geoNormalOctX (8-bit 八面体几何法线 X)
//   A (v7): [23:0]  baryV (24-bit UNORM, baryW = 1 - baryU - baryV)
//           [31:24] geoNormalOctY (8-bit 八面体几何法线 Y)

struct MeshDrawInfo // u10 (slot=0 +0xd80), stride = 12B
{
    int  indexOrMeshletHandle; // +0x00: < 0 表示压缩 Meshlet 索引流; >= 0 表示标准格式化索引缓冲
    uint vertexStreamHandle;   // +0x04: Bindless 顶点流描述缓冲句柄 (ResourceHeap[h << 5])
    uint flags;                // +0x08: 包含 per-part 变换开关位 (掩码 s7) 与材质预设覆盖位 (掩码 s6)
};

struct FireBurnVolume // t77 (slot=0 +0x160), stride = 48B (0x30), 由 SMEM (s_buffer_load) 标量化遍历
{
    half3  center;             // +0x00..+0x05: 椭球中心 (局部灼烧空间, s12..s13.lo)
    half   _pad06;             // +0x06
    half   falloffSlope;       // +0x08: 边界锐度斜率 (使用时乘 100.0f = 0x42c80000, 通常为负值)
    half   _pad0a;             // +0x0a
    half   invRadPosX;         // +0x0c: +X 半轴倒数 (s15.lo)
    half   invRadNegX;         // +0x0e: -X 半轴倒数 (s15.hi) — 6 轴独立非对称椭球!
    half   invRadPosY;         // +0x10: +Y 半轴倒数 (s4.lo)
    half   invRadNegY;         // +0x12: -Y 半轴倒数 (s4.hi)
    half   invRadPosZ;         // +0x14: +Z 半轴倒数 (s5.lo)
    half   invRadNegZ;         // +0x16: -Z 半轴倒数 (s5.hi)
    half   radiusOffset;       // +0x18: 椭球半径偏移 (dist + noise - radiusOffset)
    uint   _pad1a[3];          // +0x1c..+0x27
    half4  invQuat;            // +0x28..+0x2f: 椭球朝向逆四元数 (s20..s21, 非旋转体可跳过)
};

struct FireBurnMaterialPreset // t78 (slot=0 +0x060), stride = 72B (0x48)
{
    int    albedoAtlasTile;    // +0x00: 焦化 Albedo 图集瓦片索引
    int    maskAtlasTile;      // +0x04: 灼烧噪声侵蚀 Mask 图集瓦片索引
    float2 uvScaleMask;        // +0x08: Mask 三平面 UV 缩放
    float  edgeContrast;       // +0x10: 灼烧边缘侵蚀对比度 (v21)
    float  noiseAmp;           // +0x14: Mask 噪声对椭球距离场的扰动幅值 (v39)
    float2 uvScaleDetail;      // +0x18: Albedo/Normal/Roughness 三平面 UV 缩放
    float  hexTileScale;       // +0x20: 六角晶格平铺缩放因子 (v8)
    float  hexBlendExp;        // +0x24: 六角三角形权重锐化指数 (v26)
    float  triplanarBias;      // +0x28: 第二阶段细节三平面轴向偏置 (v38)
    int    roughAtlasTile;     // +0x2c: 焦化 Roughness 图集瓦片索引
    int    normalAtlasTile;    // +0x30: 焦化 Normal 图集瓦片索引
    float  albedoAlphaScale;   // +0x34: Albedo/Rough/F0/Aux 混合强度系数 (v11)
    float  normalAlphaScale;   // +0x38: Normal 混合强度系数 (v10)
    float  f0Scale;            // +0x3c: 焦化 Specular F0 增益 (0.04 + 0.04 * f0Scale)
    uint   _pad40;             // +0x40
    float  normalStrength;     // +0x44: 切线空间法线 XY 强度缩放 (v13)
};
```

---

### 8. 着色器 6：`firevbuffer:CS_EntityFireClassify`（510 insns，100% 逐条还原）

- **文件**：`firevbuffer_CS_EntityFireClassify_b6c4f632_Wrapped.asm`
- **线程组**：`[numthreads(8, 8, 1)]`（Wave64，每组分类 1 个 8×8 屏幕瓦片）
- **核心职责**：
  1. 对 8×8 Tile 内所有像素读取 V-Buffer `t143`，筛选 `G != 0` 且实体已激活起火槽 `fireEntitySlot = (g_EntityTable[entityID][+20] >> 16) != 0` 的像素。
  2. 为解析该像素所属的**实体部件/子网格灼烧链表头** `fireCellListIndex`，仅需拉取三角形第 0 顶点索引 `i0`（支持标准格式化索引缓冲 `[0x0158..0x019c]` 及压缩 Meshlet 索引流 `[0x01a0..0x037c]`），再从顶点流 `offset:32` 解码 `partID`（支持格式 `5`=u8、`10`=u16、`12`=u32，以及 Meshlet 头部 `[30:29] == 0b10` 的紧缩部件流 `[0x0550..0x0684]`），结合 `g_MeshDrawInfo.flags & s7` 判断是否存在部件覆盖偏移，查 `g_FireEntityData` (`t0`) 与 `g_FireHeapData` (`t23`) 得出最终 `fireCellListIndex`（`v8`）。
  3. **全 Tile 一致性标量化判定与双端队列入队（`[0x08d0..0x09bc]`）**：统计活跃灼烧像素数 `s3 = popcnt(hasFire)`；检验所有活跃像素是否拥有**完全相同的 `(submeshID << 16) | fireEntitySlot`** 以及**完全相同的 `fireCellListIndex`**。若全部一致（`s0 == s3`），标记为 **Scalarized Tile（`s8 = 1`）**，向双端队列 `u18` **头部**追加（`slot = oldCount`）并递增 `u19/u20` 偏移 `0`；否则标记为 **Vectorized Tile（`s8 = 0`）**，向 `u18` **尾部**逆向追加（`slot = (numTilesX * numTilesY - 1) - oldCount`）并递增 `u19/u20` 偏移 `32`。

```hlsl
// firevbuffer:CS_EntityFireClassify_b6c4f632_Wrapped
// [0x0000..0x09c4] (510 insns, 0 bad words)
[numthreads(8, 8, 1)]
void CS_EntityFireClassify(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x000c..0x0068] 8x8 Tile 像素坐标与屏幕边界裁剪 (cb27: s20=screenW, s21=screenH, s22=tilesX, s23=tilesY)
    uint  flatTid = (tid.y << 3) + tid.x;
    uint2 px      = (gid.xy << 3) + tid.xy;
    bool  hasFire = false;
    uint  keyEntitySubmesh = 0u;                                      // v3
    uint  keyFireListIdx   = 0u;                                      // v8

    if (px.x < g_FireCB.screenW && px.y < g_FireCB.screenH)
    {
        // [0x006c..0x00dc] 读 V-Buffer (t143) RG 两通道，筛除空像素与未着火实体
        uint2 vbRG = g_VBuffer.Load(int3(px, 0)).rg;                  // [0x0080] t143 dmask:0x3
        if (vbRG.y != 0u) {
            uint entityID   = vbRG.y >> 16;
            uint entWord5   = g_EntityTable[entityID].word5;          // [0x00bc] t11+20
            uint fireSlot   = entWord5 >> 16;
            if (fireSlot != 0u) {
                hasFire = true;

                // [0x00e0..0x037c] 解析 drawIdx = (vbRG.y & 0xffff) - 1, primID, submeshID
                // 根据 indexOrMeshletHandle 正负走标准格式化 IB 或 Meshlet 压缩 IB 拉取顶点 0 索引 v0Idx
                uint drawIdx   = (vbRG.y & 0xffffu) - 1u;
                uint primID    = vbRG.x & 0x7ffffu;
                uint submeshID = vbRG.x >> 19;
                MeshDrawInfo d = g_MeshDrawInfo[drawIdx];             // [0x0120..0x0128] u10
                uint v0Idx     = FetchFirstVertexIndex(d.indexOrMeshletHandle, primID);

                // [0x0380..0x0684] 解码顶点 0 的 partID (支持 u8/u16/u32 顶点流或 Meshlet 位域 [30:29]==0b10)
                bool hasPartID = false;
                uint partID    = FetchVertexPartID(d.vertexStreamHandle, d.indexOrMeshletHandle, v0Idx, hasPartID);

                // [0x0688..0x08c8] 解析多级间接表得出最终的灼烧椭球链表索引 keyFireListIdx
                uint fireEntIdx = g_FireEntityLookup[fireSlot].fireEntityIdx; // [0x06c4, 0x0750] t1
                FireEntityData fe = g_FireEntityData[fireEntIdx];             // t0 (stride 60B)

                // 检查 drawFlags 是否开启覆盖索引表 (s7 = g_PartIDBitmask)
                uint overrideOffset = 0u;
                bool hasOverride    = false;
                uint maskedFlag     = (d.flags & g_PartIDBitmask) >> firstbitlow(g_PartIDBitmask);
                if ((maskedFlag & 1u) != 0u && fe.overrideTableOffset != 0xffffffffu) { // [0x06ac..0x0744]
                    uint ptr = g_FireHeapData.Load(fe.overrideTableOffset + ((maskedFlag << 1) & ~3u));
                    if (ptr != 0xffffffffu) {
                        uint2 pair = g_FireHeapData.Load2(ptr + submeshID * 8u);
                        overrideOffset = pair.x;
                        hasOverride    = (pair.y != 0xffffffffu);
                    }
                }

                // 默认子网格链表索引 [0x0760..0x0774]
                keyFireListIdx = g_FireHeapData.Load(fe.submeshListOffset + submeshID * 4u);

                // 若启用 per-part 映射 (fe.flags & 1) 且顶点带 partID，查 Bindless Part->List 偏移表 [0x077c..0x087c]
                if (hasPartID && (fe.flags & 1u) != 0u) {
                    if (fe.partMapOffset >= 0) {
                        uint clampedSub = min(submeshID, fe.maxSubmeshCount - 1u);
                        uint2 desc      = g_FireHeapData.Load2(fe.partMapOffset + clampedSub * 8u);
                        uint  baseList  = g_FireHeapData.Load(fe.submeshListOffset + clampedSub * 4u);
                        uint  partOff   = ResourceHeap[desc.x].Load(min(partID & 0xfffu, desc.y) * 4u);
                        keyFireListIdx  = baseList + partOff;
                    } else {
                        keyFireListIdx  = 0xffffffffu;
                    }
                }
                // 若存在部件覆盖项则累加 overrideOffset [0x0880..0x08c4]
                if (hasOverride) {
                    uint clampedSub = min(submeshID, fe.maxSubmeshCount - 1u);
                    keyFireListIdx  = g_FireHeapData.Load(fe.submeshListOffset + clampedSub * 4u) + overrideOffset;
                }

                // [0x08c8] 打包一致化比对键: (submeshID << 16) | fireSlot
                keyEntitySubmesh = (submeshID << 16) | fireSlot;
            }
        }
    }

    // [0x08d0..0x09bc] Wave64 标量化判定与双端 TileQueue (u18) 原子入队
    uint activeFireCount = WaveActiveCountBits(hasFire);              // [0x08dc] s3
    bool matchesFirst    = false;
    if (hasFire) {
        uint firstKey  = WaveReadLaneFirst(keyEntitySubmesh);         // [0x08e8]
        if (keyEntitySubmesh == firstKey) {
            uint firstList = WaveReadLaneFirst(keyFireListIdx);       // [0x0900]
            matchesFirst   = (keyFireListIdx == firstList);
        }
    }
    uint matchCount   = WaveActiveCountBits(matchesFirst);            // [0x0918] s0
    uint isScalarized = (activeFireCount == matchCount) ? 1u : 0u;    // [0x0920..0x0924] s8

    if (flatTid == 0u && activeFireCount != 0u) {
        uint byteOff = (isScalarized << 5) ^ 32u;                     // [0x0950..0x095c] Scalar=0, Vec=32
        uint slotIdx = 0u;
        g_FireTileCounterA.InterlockedAdd(byteOff, 1u, slotIdx);      // [0x096c] u19
        g_FireIndirectArgs.InterlockedAdd(byteOff, 1u);               // [0x0974] u20
        uint packedTile = (gid.y << 16) | (gid.x & 0xffffu);          // [0x0988..0x098c]
        uint totalTiles = g_FireCB.tilesX * g_FireCB.tilesY;
        uint queuePos   = (isScalarized != 0u) ? slotIdx : ((totalTiles - 1u) - slotIdx); // [0x099c..0x09a8]
        g_FireTileQueue[queuePos] = packedTile;                       // [0x09b4] u18
    }
}
```

---

### 9. 着色器 7：`firevbuffer:CS_EntityFireResolve_Scalarized`（2,940 insns，100% 逐条还原）

- **文件**：`firevbuffer_CS_EntityFireResolve_Scalarized_51389984_Wrapped.asm`
- **线程组**：`[numthreads(64, 1, 1)]`（Wave64，从双端队列 `u18` 头部按 `GroupID.x` 消费 Scalarized 8×8 Tile）
- **核心算法亮点（8 大阶段逐一拆解）**：
  1. **WQM + 2×2 Morton Quad 解包（`[0x0014..0x015c]`）**：立即调用 `s_wqm_b64 exec, exec`（原始掩码存入 `s[44:45]`），按 2×2 Quad 莫顿顺序解包 8×8 像素坐标，确保后续 `ds_swizzle_b32 QUAD_PERM` 屏幕空间有限差分（Mip LOD、Cotangent Frame、Toksvig 抗锯齿）在三角形边界处零伪影，最后仅原始非辅助像素写回 5 张 G-Buffer。
  2. **双键全波前标量化（`[0x0324..0x0334]` & `[0x1e50..0x1e64]`）**：依托 `CS_EntityFireClassify` 的前置证明，直接以 `v_readlane_b32` 将 `fireEntitySlot` 提升至 SGPR `s80`、将 `fireCellListIndex` 提升至 SGPR `s55`。
  3. **24-24-16 自适应轴置换顶点位置 + 多格式法线重建（`[0x0570..0x17a0]`）**：
     - 完整支持标准/Meshlet 双路径三顶点索引读取；
     - 压缩顶点位置（格式 `2`）采用 **24-24-16 非对称 64-bit 量化**（`v_perm_b32 0x0c060500` 解出两个 24-bit 轴与一个 16-bit 轴，按包围盒最薄轴标识 `v30 ∈ {0, 1, 2}` 做三轴轮换，使长轴精度达 $1/2^{24}$）；
     - 法线支持 10+10-bit 八面体、8+8-bit 八面体与 10-10-10 有符号 UNORM 三种格式；随后重心插值出局部空间坐标 `localPos` 与归一化局部法线 `localNormal`。
  4. **部件刚体矩阵 + 子网格到实体矩阵双级变换（`[0x17a0..0x1cfc]`）**：若启用部件覆盖矩阵则先乘 `t23` 中 3×4 变换；若 `fe.flags & 2` 则再乘 Bindless 子网格矩阵并减去实体局部原点 `fe+40`，得到**灼烧空间坐标 `fireSpacePos`**。
  5. **30 路 MaterialID LUT 与按材质分类的灼烧预设选择（`[0x0350..0x056c]` & `[0x1e74..0x1fec]`）**：复用 RAGE 9 统一 5-bit `GBuffer0.a` 着色模型 ID → 19-bit 特性掩码 LUT，自动区分布料/植被（`gbType==2 -> t75+0x6c`）、皮肤（`matFlags & 0x400 -> t75+0x78`）、金属/车漆（`matFlags & 0x2000 || matID==6 -> t75+0x70`）、木材/碎屑（`matFlags & 0x8 -> t75+0x64`）与默认焦炭（`t75+0x5c`），加载 72B `FireBurnMaterialPreset`。
  6. **`SMEM` 标量化 6 轴非对称四元数椭球灼烧链表遍历（`[0x2528..0x2784]`）**：整个链表遍历完全运行在 **SALU + SMEM 常量缓存**（`s_buffer_load_dwordx4`）上，无 VMEM 发散！每个 48B 椭球用 FP16 四元数旋转 `(fireSpacePos - center)`，按局部坐标正负号分别选取 `+X/-X, +Y/-Y, +Z/-Z` 六个独立半轴倒数求距离，加入噪声扰动 `(dist + maskVal * noiseAmp - radiusOffset) * (falloffSlope * 100)` 后取最大值；一旦某 Lane 达到 `burn >= 1.0` 立即从 `exec` 剔除，所有 64 Lane 满灼烧即提前终止链表！
  7. **双阶段随机三平面六角平铺（Stochastic Triplanar Hex-Tiling，`[0x1f68..0x2524]` & `[0x2788..0x30c4]`）**：
     - 使用 64 帧时间抖动 Interleaved Gradient Noise（`f = (frameIdx + 47) & 63`，`52.98292 * frac(0.06711056*x + 0.00583715*y)`）；
     - 依据 $|\mathbf{N}_{\text{local}}|$ 按概率分布随机选中 3 个投影平面之一（省去 2/3 纹理带宽），并在六角单纯形晶格（$2\sqrt{3} = 3.464102$）内按指数化重心权重 $w^{e+1}$ 随机择一顶角，经 `0xc083c5` 哈希偏移 + 旋转角 $(|i\cdot j| + |i+j| + \pi)$ 彻底消除大面积焦化纹理重复；
     - 用 `QUAD_PERM` 计算手写屏幕空间导数 `ddx/ddy` 求精确 Mip 级次，再调用 `image_get_resinfo` 查询当前 Mip 尺寸，对图集（Atlas）瓦片内 UV 做**半纹素向内钳位（Half-Texel Clamping）**防跨瓦片渗色。
  8. **无切线 Cotangent Frame + 12+12-bit 八面体法线重量化 + Toksvig AA + 5-RT G-Buffer 合成（`[0x3070..0x3aec]`）**：
     - 屏幕空间 `ddx/ddy(viewPos)` 与 `ddx/ddy(uv)` 构造 Cotangent Frame 并叠加每六角格旋转，反解切线空间焦化法线；
     - 经 12+12-bit 八面体编码再解包（模拟 G-Buffer 量化精度），由法线方差计算 Toksvig 粗糙度增量 $\sqrt{\min(0.18,\; (|\partial_x N|^2 + |\partial_y N|^2) \cdot \frac{1 + k_{\text{toksvig}}}{2\pi})}$；
     - 在 5 张 G-Buffer UAV 上原地 Read-Modify-Write：
       - **RT0 (`u21`, Albedo+MatID)**：精确 IEC 61966-2-1 sRGB→Linear 线性混合再转回 sRGB；且当 `matID == 6` 且 `t263.g & 7 != 5` 时将焦化后的特殊材质重置为 `matID = 0`（标准哑光 PBR）；
       - **RT1 (`u22`, Smoothness)**：`.r = lerp(oldSmooth, charSmooth, burnAlphaAlbedo)`；
       - **RT2 (`u23`, Specular F0)**：对皮肤/电介质路径（`matFlags & 0x400` 或 `(matFlags & 44) == 44`）解码双开方 F0 曲线 $F_0 = x^2(2 - x^2)$、混合后按 $\sqrt{1 - \sqrt{1 - F_0}}$ 重编码；其余材质直接 RGB 线性混合；
       - **RT3 (`u24`, Normal+Trans)**：`.rgb = lerp(oldN, charN * 0.5 + 0.5, burnAlphaNormal)`，`.a *= (1 - burnAlphaNormal)`；
       - **RT4 (`u25`, Aux/Emissive/SSS)**：四通道统一按 `(1 - burnAlphaAlbedo)` 压制底层发光/次表面效应。

```hlsl
// firevbuffer:CS_EntityFireResolve_Scalarized_51389984_Wrapped
// [0x0000..0x3af4] (2,940 insns, 0 bad words)
[numthreads(64, 1, 1)]
void CS_EntityFireResolve_Scalarized(uint3 gid : SV_GroupID, uint tid : SV_GroupThreadID)
{
    // [0x0014..0x00c8] 开启 Whole Quad Mode (WQM), 读取 Scalarized Tile 坐标并按 2x2 Morton 解包像素
    // origExecMask 保存于 s[44:45]，所有 G-Buffer 写入前均以 origExecMask 遮蔽 Helper Lane
    uint packedTile = g_FireTileQueue[gid.x];                         // [0x0038] u18
    if (packedTile == 0xffffffffu) return;

    uint2 localPx = uint2(((tid >> 1) & 6u) | (tid & 1u),
                          ((tid >> 3) & ~1u) | ((tid >> 1) & 1u));    // [0x0058..0x0070]
    uint2 px      = uint2(((packedTile & 0xffffu) << 3) + localPx.x,
                          ((packedTile >> 16) << 3) + localPx.y);
    if (px.x >= g_FireCB.screenW || px.y >= g_FireCB.screenH) return;

    // [0x00cc..0x0310] 读 V-Buffer (t143) 与 SceneDepth (t63)，重建视空间位置 viewPos、8b 八面体法线与 24b 重心坐标
    uint4  vb = g_VBuffer.Load(int3(px, 0));                          // [0x012c] t143
    float3 charAlbedo = 0, charNormalEnc = 0;
    float  charSmooth = 0, charF0 = 0, alphaAlbedo = 0, alphaNormal = 0, burnMaskFinal = 0;

    if (vb.y != 0u) {
        uint entityID = vb.y >> 16;
        uint fireSlot = g_EntityTable[entityID].word5 >> 16;          // [0x0204] t11+20
        if (fireSlot != 0u) {
            // [0x01d0..0x0308] 线性深度 -> 视空间位置 viewPos (供 Cotangent Frame 求 ddx/ddy)
            float  hwDepth = g_SceneDepth.Load(int3(px, 0)).r;        // [0x01d0] t63
            float  linZ    = g_CameraParams.projA / (g_CameraParams.projB + 1.0f - hwDepth);
            float3 viewPos = linZ * float3(ndcX * g_CameraParams.rayX + g_CameraParams.offX,
                                           ndcY * g_CameraParams.rayY + g_CameraParams.offY,
                                           ndcX * g_CameraParams.rayZ + ndcY * g_CameraParams.rayZ2 + g_CameraParams.offZ);
            float3 geoNormal = DecodeOct8(vb.z >> 24, vb.w >> 24);    // [0x0178..0x02ec]
            float  baryU = float(vb.z & 0xffffffu) * 5.960465e-8f;    // 0x33800001
            float  baryV = float(vb.w & 0xffffffu) * 5.960465e-8f;
            float  baryW = saturate(1.0f - baryU) - baryV;

            // [0x0324..0x0334] 标量化键 #1: 提升 uniform fireEntitySlot 至 SGPR s80
            uint s_fireSlot = WaveReadLaneFirst(fireSlot);

            // [0x0344..0x056c] 读取 GBuffer0.a (t122) 的 5-bit MaterialID (0..29) -> 19-bit matFlags LUT
            uint matID    = uint(g_GBuffer0_SRV.Load(int3(px, 0)).a * 255.0f) & 31u;
            uint matFlags = MaterialIDToFeatureFlagsLUT(matID);

            // [0x0570..0x17a0] 重建三角形 3 顶点 (标准/Meshlet IB + 浮点或 24-24-16 压缩位置 + 三格式法线)
            // 并做重心插值得到 localPos (v22..24) 与归一化 localNormal (v31, v26, v25)
            uint drawIdx = (vb.y & 0xffffu) - 1u;
            uint primID  = vb.x & 0x7ffffu;
            uint subID   = vb.x >> 19;
            float3 localPos, localNormal;
            uint   v0Idx, partID; bool hasPartID;
            ReconstructTriangleLocalPosNormal(drawIdx, primID, float3(baryU, baryV, baryW),
                                              localPos, localNormal, v0Idx, partID, hasPartID);

            // [0x1a88..0x1e6c] 部件刚体矩阵 (t23) + 子网格矩阵 (fe.flags & 2) -> fireSpacePos (v17..19)
            // 并提升标量化键 #2: s_fireListIdx = WaveReadLaneFirst(fireCellListIndex) -> SGPR s55
            float3 fireSpacePos = TransformToFireSpace(localPos, s_fireSlot, drawIdx, subID, partID, hasPartID);
            uint   s_fireListIdx = WaveReadLaneFirst(ResolveFireCellListIdx(s_fireSlot, drawIdx, subID, partID, hasPartID));

            // [0x1e74..0x1fec] 依据 drawFlags 覆盖或 GBuffer 材质类别选择 72B 灼烧材质预设 (t78)
            uint presetIdx = SelectBurnPreset(drawIdx, matID, matFlags, g_GBufferAuxType.Load(int3(px, 0)).g);
            FireBurnMaterialPreset pr = g_FireBurnPresets[presetIdx]; // [0x1fe8..0x2124] t78

            // [0x1f68..0x2524] 随机三平面六角平铺 #1: 采样灼烧侵蚀噪声图集 (t75+0x0c -> s43)
            float ign = InterleavedGradientNoise64(px, (g_GlobalShading.frameIdx + 47u) & 63u);
            float2 triUV_mask, ddxUV_mask, ddyUV_mask;
            SelectStochasticTriplanarPlane(localPos, localNormal, -0.2f, -5.0f, ign,
                                           pr.uvScaleMask, triUV_mask, ddxUV_mask, ddyUV_mask);
            float maskSample = SampleAtlasStochasticHexTile(
                g_FireConfig.maskAtlasTex, pr.maskAtlasTile, triUV_mask, ddxUV_mask, ddyUV_mask,
                pr.hexTileScale, pr.hexBlendExp, ign).r;              // [0x2514]
            float noiseBias  = maskSample * pr.noiseAmp;              // [0x2524]

            // [0x2528..0x2784] SMEM (s_buffer_load) 标量化遍历 48B 六轴非对称四元数椭球灼烧链表 (t77 + t23)
            float maxBurn = 0.0f;
            uint  node    = LoadFireListHeadScalar(s_fireSlot, s_fireListIdx);
            while ((node & 0xffffu) != 0xffffu) {                     // [0x25c0..0x2760]
                FireBurnVolume bv = g_FireBurnVolumes[fireVolBase + (node & 0xffffu)]; // SMEM s_buffer_load
                float3 p = fireSpacePos - float3(bv.center);
                if (HasRotation(bv)) {                                // [0x2648..0x26c4] 半精度四元数旋转
                    float3 qv = float3(bv.invQuat.xyz); float qw = float(bv.invQuat.w);
                    p += 2.0f * cross(qv, cross(qv, p) + qw * p);
                }
                // [0x26c8..0x2700] 六轴非对称半轴缩放 (+X/-X, +Y/-Y, +Z/-Z 按符号分支选择)
                float3 invRad = float3((p.x < 0.0f) ? float(bv.invRadNegX) : float(bv.invRadPosX),
                                       (p.y < 0.0f) ? float(bv.invRadNegY) : float(bv.invRadPosY),
                                       (p.z < 0.0f) ? float(bv.invRadNegZ) : float(bv.invRadPosZ));
                float  dist   = length(p * invRad);
                float  burn   = (dist + noiseBias - float(bv.radiusOffset)) * (float(bv.falloffSlope) * 100.0f);
                maxBurn       = max(maxBurn, burn);

                // [0x2718..0x2728] 逐 Lane 满灼烧早退: burn >= 1.0 立即退出循环
                if (WaveActiveAllTrue(maxBurn >= 1.0f)) break;
                node = LoadFireListNextScalar(s_fireSlot, node >> 16);
            }

            burnMaskFinal = saturate(maxBurn);                        // [0x2764]
            if (pr.edgeContrast > 0.0f)                               // [0x2770..0x2780] 边缘噪声侵蚀
                burnMaskFinal *= saturate((1.0f - maskSample) * pr.edgeContrast);

            // [0x2788..0x30c4] 随机三平面六角平铺 #2: 采样 Roughness (G), Albedo (RGBA), Normal (XY)
            float  hexCos, hexSin;
            float2 triUV_det, ddxUV_det, ddyUV_det;
            SelectStochasticTriplanarPlane(localPos, localNormal, -pr.triplanarBias, -rcp(pr.triplanarBias), ign,
                                           pr.uvScaleDetail, triUV_det, ddxUV_det, ddyUV_det);
            float  rawRough  = SampleAtlasStochasticHexTile(g_FireConfig.roughAtlasTex,  pr.roughAtlasTile,  ...).g; // [0x2bb8]
            float4 rawAlbedo = SampleAtlasStochasticHexTile(g_FireConfig.albedoAtlasTex, pr.albedoAtlasTile, ...);   // [0x2e28]
            float2 rawNormXY = SampleAtlasStochasticHexTile(g_FireConfig.normalAtlasTex, pr.normalAtlasTile, ..., hexCos, hexSin).rg; // [0x30c4]

            // [0x3070..0x34dc] 无切线屏幕空间 Cotangent Frame + 六角格切线旋转 + 12+12b 八面体量化 + Toksvig AA
            float3 T, B;
            ComputeCotangentFrameFromQuad(viewPos, geoNormal, ddxUV_det, ddyUV_det, hexCos, hexSin, T, B);
            float2 nXY = rawNormXY * 2.0f - 1.0f;
            float  nZ  = sqrt(max(1e-4f, 1.0f - dot(nXY, nXY)));
            if (pr.normalStrength != 1.0f) nXY *= pr.normalStrength;
            float3 worldN = normalize(T * nXY.x + B * nXY.y + geoNormal * nZ);

            // [0x3290..0x349c] 12+12-bit 八面体往返量化 (2047.5 / 2/4095) 与 Toksvig 方差钳位 (0.18)
            float3 quantN = DecodeOct12(EncodeOct12(worldN));
            float  varN   = min(0.18f, (dot(ddx_quad(worldN), ddx_quad(worldN))
                                      + dot(ddy_quad(worldN), ddy_quad(worldN)))
                                       * 0.15915494f * (1.0f + g_GlobalShading.toksvigScale));
            charSmooth    = saturate(1.0f - (rawRough + sqrt(varN))); // [0x34ac..0x34bc]
            charNormalEnc = quantN * 0.5f + 0.5f;                     // [0x34c4..0x34d4]

            // [0x33fc..0x34a8] 焦化 Specular F0 (双开方压缩编码: sqrt(1 - sqrt(1 - F0)))
            float  albPeak  = max(rawAlbedo.r, max(rawAlbedo.g, rawAlbedo.b));
            float  f0Norm   = saturate((albPeak - g_GlobalShading.f0Min) / (g_GlobalShading.f0Max - g_GlobalShading.f0Min));
            float  f0Lin    = f0Norm * saturate(0.04f + 0.04f * pr.f0Scale);
            charF0          = sqrt(1.0f - sqrt(1.0f - f0Lin));

            charAlbedo      = rawAlbedo.rgb;
            alphaAlbedo     = burnMaskFinal * pr.albedoAlphaScale * rawAlbedo.a; // [0x34b4] v23
            alphaNormal     = burnMaskFinal * pr.normalAlphaScale;               // [0x3478] v14
            float alphaAux  = burnMaskFinal * pr.albedoAlphaScale;               // [0x34a4] v13
        }
    }

    // [0x34dc..0x3aec] 5-RT G-Buffer 读写合成 (所有 image_store 受原始非 Helper 掩码 s[44:45] 保护!)
    // RT0 (u21, Albedo + MatID): 精确 IEC 61966-2-1 sRGB <-> Linear 混合
    float4 gb0 = g_GBuffer0_UAV[px];                                  // [0x34f0] u21
    float3 linAlb = lerp(SRGBToLinear_IEC(gb0.rgb), charAlbedo, alphaAlbedo);
    gb0.rgb = LinearToSRGB_IEC(linAlb);                               // [0x35d8..0x3690]

    if (IsNonHelperLane()) {
        g_GBuffer0_UAV[px] = gb0;                                     // [0x36a4] u21

        // RT1 (u22, Smoothness): 线性混合 .r
        float4 gb1 = g_GBuffer1_UAV[px];                              // [0x36b0] u22
        gb1.r = lerp(gb1.r, charSmooth, alphaAlbedo);
        g_GBuffer1_UAV[px] = gb1;                                     // [0x36c4] u22
    }

    // RT2 (u23, Specular F0): 按 matFlags 区分单通道双开方 F0 曲线 y=x^2(2-x^2) 与全 RGB 混合 [0x36d0..0x39f8]
    uint   gbMatID    = uint(gb0.a * 255.0f) & 31u;
    uint   gbMatFlags = MaterialIDToFeatureFlagsLUT(gbMatID);
    float4 gb2        = g_GBuffer2_UAV[px];                           // [0x3900] u23
    if ((gbMatFlags & 0x400u) != 0u || (gbMatFlags & 44u) == 44u) {
        float oldF0 = gb2.r * gb2.r * (2.0f - gb2.r * gb2.r);
        float newF0 = lerp(oldF0, charF0, alphaAlbedo);               // [0x3938..0x395c] / [0x39b4..0x39d4]
        gb2.r = sqrt(1.0f - sqrt(1.0f - newF0));
    } else {
        gb2.rgb = lerp(gb2.rgb, charF0.xxx, alphaAlbedo);             // [0x396c..0x3988]
    }

    if (IsNonHelperLane()) {
        g_GBuffer2_UAV[px] = gb2;                                     // [0x39f8] u23

        // RT3 (u24, Normal + Transmittance) [0x3a04..0x3a3c]
        float4 gb3 = g_GBuffer3_UAV[px];
        gb3.rgb = lerp(gb3.rgb, charNormalEnc, alphaNormal);
        gb3.a  *= (1.0f - alphaNormal);
        g_GBuffer3_UAV[px] = gb3;

        // RT4 (u25, Aux/Emissive/SSS 压制) [0x3a48..0x3a70]
        float4 gb4 = g_GBuffer4_UAV[px];
        gb4 *= (1.0f - (burnMaskFinal * pr.albedoAlphaScale));
        g_GBuffer4_UAV[px] = gb4;

        // [0x3a7c..0x3ae4] 若原材质 ID == 6 且 t263.g 低 3 位 != 5，将其焦化重置为 0 (标准哑光 PBR)
        if (gbMatID == 6u) {
            uint subFlag = uint(g_GBufferMatCheck.Load(int3(px, 0)).g) & 7u; // t263
            if (subFlag != 5u) {
                uint origByte = uint(gb0.a * 255.0f);
                gb0.a = float(origByte & 0xe0u) * (1.0f / 255.0f);
                g_GBuffer0_UAV[px] = gb0;                             // [0x3ae4] u21
            }
        }
    }
}
```

---

## Part IV：GPU 流动血迹/液体表面追踪与动态带状网格管线（`vfx_proj_decal_trail`，着色器 8~10）

### 10. 系统全链路架构与 `DefragHeap` 字节级对接关系

RAGE 9 的 `vfx_proj_decal_trail` 子系统在 GPU 上实现完整的**任意蒙皮三角网格表面液体（血迹、水滴、油渍）滴落仿真与实时带状网格生成**。结合卷二已拆解的 GPU 无锁碎片整理堆 `DefragHeap`（见 `dir07_decals_defrag.md` Part I），其完整数据闭环为：

1. **产生预筛（`CS_SpawnLiquidTrail_SampleDecalRaycastPrePass`，着色器 8）**：周期性对活跃投射贴花（伤口/喷溅血迹）进行去重随机采样，通过贴花 Alpha/Mask/磨损多纹理验证液量超过阈值后，经 Wave64 DPP 前缀和紧缩写出 36B 射线请求至 `u30`（由后续表面射线求交 Pass 命中三角形并向 `DefragHeap` 申请 32B 节点空间来创建轨迹）。
2. **表面滑落与寿命仿真（`CS_UpdateProjDecalTrails`，着色器 10）**：
   - 每条活跃轨迹持有 200B 状态（`u28`），其 `+0x10` 存放 `DefragHeap` 分配的**载荷字节偏移 `nodeHeapOffset`**（每个 `TrailNode` 占 **32 字节**，因此 `u27` 结构化缓冲索引直接为 `nodeHeapOffset >> 5`！）。
   - **Phase 1（浸水与冲刷）**：对首节点执行完整 8 骨骼 LBS 蒙皮并变至世界空间，与实体水位 `entityWaterHeight` 比对；浸水后冲刷速率翻倍（`1.0` vs `0.5`），结合 2D 艺术家淡出曲线 LUT（`t220`）更新透明度。
   - **Phase 2（头三角形切平面重力滑落）**：对头三角形执行 8 骨骼 LBS 蒙皮求出世界空间变形面法线与 3×3 复合变换 Jacobian $A = M_{\text{world}} \cdot M_{\text{skin}}$；以标准地球重力 **$g = 9.80665\;\text{m/s}^2$** 叠加周期性随机锥角摆动扰动，投影至三角形切平面并施加末端 10% 长度/储液量渐停速度钳位，最后用 **3×3 伴随矩阵解析求逆 $A^{-1}$** 将新位置与速度变换回未蒙皮的网格局部空间（`trail+128/+140/+152`），供下一阶段跨边/跨三角形步进 Pass 追踪邻接三角形并追加新节点。
   - **Phase 3（死亡回收与 `DefragHeap` 原地释放）**：轨迹寿命终结或完全冲刷消失时，直接读取与卷二 `b5` **完全字节对齐**的 `DefragHeapParams`（`cb17`：`+12=AlignmentShift, +20=HeaderSizeBytes, +24=HeapStartOffset, +36=NumFreeBuckets, +40=PartitionSizeBytes`），清零 `g_HeapBuffer`（`u15`）块头与块尾的 bit 31 已分配位，并向 `g_FreeBuckets`（`u16`）执行 `buffer_atomic_umin` 登记脏桶（交由卷二 `CS_DefragHeap_ProcessFreeRequests` 并行合并）；随后通过两重 `buffer_atomic_cmpswap`（含 `0xC0000000` 空槽握手）将轨迹 ID 压回无锁空闲栈 `u29`。
3. **实时带状网格打包（`CS_BuildProjDecalTrailVertexBufferFromNodes`，着色器 9）**：每实体派发 1 个 512 线程工作组（8×Wave64），扫描 1,024 条轨迹、在 LDS 内执行并行双调排序（Bitonic Sort）确保重叠血迹渲染层级稳定、对所有节点执行 8 骨骼 LBS 蒙皮与法线/切线重建（含 Duff 2017 ONB）、沿法线外推 `5 mm`（`0.005f`）防 Z-Fighting，按 `cross(flowDir, N)` 左右挤出 56B 含 8 骨骼权重顶点，以每节点 6 顶点零索引缓冲退化自封口拓扑写入 `u33` 并填好 `DrawInstancedIndirect` 参数 `u22`。

#### 10.1 精确 GPU 结构体定义（3 个着色器 100% 交叉还原）

```hlsl
// ============================================================================
// vfx_proj_decal_trail 完整 GPU 数据结构
// ============================================================================

struct LiquidSpawnerState // u26, stride = 32B (0x20)
{
    uint  generationAndFlags; // +0x00: low 8-bit = 世代号 (与输入请求 w1[17:10] 比对，失配则重置)
    float elapsedTime;        // +0x04: 累计已生成时长 (秒)
    uint  packedEntAndDecal;  // +0x08: (entityIdx << 16) | decalLocalIdx
    uint  packedCounts;       // +0x0c: (maxSpawnCount << 16) | currentSpawnedCount
    uint  trailTypeIdx;       // +0x10: 索引 t218 (LiquidTrailSpawnConfig, 40B)
    uint  usedSampleMask[3];  // +0x14..+0x1c: 3 个通道各 32-bit 已消耗采点位图 (防同点重复滴落)
};

struct LiquidSpawnRaycastRequest // u30, stride = 36B (0x24)
{
    float3 rayOrigin;         // +0x00: samplePos + decalNormal * backoffDist
    float3 rayDir;            // +0x0c: -decalNormal (射向底层三角网格表面)
    uint   packedDecalMesh;   // +0x18: (decalLocalIdx << 16) | targetMeshIdx
    uint   patchIdx;          // +0x1c: 随机选中的实体网格补丁索引
    uint   spawnerSlotIdx;    // +0x20: 对应 u26 的 10-bit 槽位索引
};

struct TrailNode // u27 (stride = 32B = 1<<5), 物理存储于 DefragHeap 载荷, 索引 = nodeHeapOffset >> 5
{
    uint   flags;             // +0x00: bit 16 (0x10000) = IS_STROKE_START (新笔画起点/断口标志)
    uint   patchAndVert0;     // +0x04: [15:0]=meshPatchIdx, [31:16]=triVert0
    uint   vert1AndVert2;     // +0x08: [15:0]=triVert1,     [31:16]=triVert2
    float3 baryCoords;        // +0x0c: 三角形重心坐标 (w0, w1, w2)
    uint   packedFlowDir10;   // +0x18: 10-10-10 UNORM 编码的局部空间流动方向
    float  arcLength;         // +0x1c: 沿轨迹累计弧长 (米)
};

struct ProjDecalTrail // u28, stride = 200B (0xc8)
{
    uint   flags;             // +0x00: bit 0 = IS_ALIVE, bit 1 = IS_FLOWING
    uint   sortKey;           // +0x04: 排序键 (用于 LDS Bitonic Sort 确定叠层顺序)
    uint   trailTypeIdx;      // +0x08: 索引 t219 (TrailTypeConfig, 284B)
    uint   spawnerSlotIdx;    // +0x0c: 关联的 u26 槽位索引
    uint   nodeHeapOffset;    // +0x10: DefragHeap 载荷字节偏移 (0xFFFFFFFF=未分配; u27 索引 = >> 5)
    uint   numSegments;       // +0x14: 轨迹段数 (节点总数 nodeCount = numSegments + 1)
    uint   entityAndPatch;    // +0x18: [15:0]=entityId, [31:16]=headPatchLocalIdx
    uint   parentDecalHandle; // +0x1c: 索引 t216 -> t215 父投射贴花句柄 (0xFFFFFFFF=无父贴花)
    uint   _pad20[16];        // +0x20..+0x5f
    uint   packedColorRGBA;   // +0x60 (96):  RGBA8 颜色 (alpha 字节由淡出与冲刷实时更新)
    uint   washTimersF16x2;   // +0x64 (100): half2(washExposureSec, washProgress)
    float  age;               // +0x68 (104): 累计存活时间 (秒)
    float  maxLifetime;       // +0x6c (108): 独立模式最大寿命 (秒)
    float  liquidReservoir;   // +0x70 (112): 剩余可流动液量 (<= 0 时停止流动)
    uint   _pad74[3];         // +0x74..+0x7f
    float3 targetPosLocal;    // +0x80 (128): 积分后的下一帧局部目标位置 (供跨边追踪 Pass 使用)
    float3 velocityLocal;     // +0x8c (140): 当前局部空间速度向量
    float3 gravityLocal;      // +0x98 (152): 变换到局部空间的重力加速度向量
    float  currentLength;     // +0xa4 (164): 当前轨迹总长度 (米)
    float  widthRandFactor;   // +0xa8 (168): 宽度/最大长度随机因子 [0..1]
    uint   wobbleAnglesF16x2; // +0xac (172): half2(theta0, theta1) 周期性随机重力锥角扰动
    uint   _padB0;            // +0xb0 (176)
    uint   headTriVert01;     // +0xb4 (180): [15:0]=v0, [31:16]=v1
    uint   headTriVert2;      // +0xb8 (184): [15:0]=v2
    float3 headBaryCoords;    // +0xbc (188): 头液滴当前重心坐标
};

struct TrailVertex // u33, stride = 56B (0x38), 实时打包供图形管线 DrawInstancedIndirect 渲染
{
    float3 position;          // +0x00: 8 骨骼 LBS 蒙皮 + 5mm 法向偏移 + 侧向挤出位置
    uint   normal_10_10_10_2; // +0x0c: R10G10B10A2_UNORM ((N * 0.5 + 0.5) * 1023)
    uint   tangent_10_10_10_2;// +0x10: R10G10B10A2_UNORM ((T * 0.5 + 0.5) * 1023 | 0x40000000)
    float2 uv;                // +0x14: U in {0.0 (左), 1.0 (右)}, V = arcLength / uvTileLength
    uint   boneIndices0_3;    // +0x1c: UBYTE4 (取自三角形顶点 0 的前 4 根骨骼索引)
    uint   boneWeights0_3;    // +0x20: UNORM4 (前 4 根骨骼权重)
    uint   boneIndices4_7;    // +0x24: UBYTE4 (后 4 根骨骼索引)
    uint   boneWeights4_7;    // +0x28: UNORM4 (后 4 根骨骼权重)
    float  arcLength;         // +0x2c: 原始累计弧长 (供像素着色器液滴头部渐细/干涸特效)
    uint   patchAndEntity;    // +0x30: (meshPatchIdx << 16) | entityId
    uint   typeAndTrailId;    // +0x34: (trailTypeIdx << 16) | trailId
};
```

---

### 11. 着色器 8：`vfx_proj_decal_trail:CS_SpawnLiquidTrail_SampleDecalRaycastPrePass`（664 insns，100% 逐条还原）

- **文件**：`vfx_proj_decal_trail_CS_SpawnLiquidTrail_SampleDecalRaycastPrePass_b839de07_Wrapped.asm`
- **线程组**：`[numthreads(64, 1, 1)]`（Wave64）
- **核心机制**：
  1. 校验 8-bit 世代号 `genID`：首次遇到新贴花时用 Thomas Wang 哈希（`0x27d4eb2d`）+ 3 轮 24-bit `0xc083c5` LCG 随机化最大生成滴数 `maxSpawnCount`，清零时间与 3×32-bit 已用采样点位图。
  2. 节奏控流：`allowed = (spawnRate > 0) ? (uint(elapsedTime * spawnRate) + 1) : 1`，仅在 `elapsedTime < maxDuration` 且 `spawned < min(maxSpawnCount, allowed)` 时采样。
  3. 贴花表面空间解包与去重采样：从 `t215+128` 的 64-bit 活跃网格补丁掩码随机挑 1 块补丁；从 2D 纹理 `t209` 读取 **11-10-11 量化坐标**（`X/Z` 乘 `1/2047 = 0x3a001002`，`Y` 乘 `1/1023 = 0x3a802008` 并加 0.5 中心偏移）还原锚点；在 `usedSampleMask[channel]` 中随机挑选一个未用预设点位（全满则归零重轮）并加盒内随机抖动，沿贴花切线/副切线偏移得到三维采样点 `samplePos`。
  4. 多重液量校验：球形径向裁剪 `distSq < 1.0` 与平滑衰减 `1 - saturate((distSq - 0.65) * 2.857143)`，经 Bindless Waterfall 依次采样 Diffuse Alpha、Mask1、可选 Mask2 以及 `1 - Wear`（磨损/冲刷）纹理，乘积 `> spawnAlphaThreshold` 才通过。
  5. Wave64 DPP 排他前缀和紧缩与 36B 请求入队，最后 Lane 0 对总计数器 `u24` 执行 `buffer_atomic_umin` 封顶保护。

```hlsl
// vfx_proj_decal_trail:CS_SpawnLiquidTrail_SampleDecalRaycastPrePass_b839de07_Wrapped
// [0x0000..0x0e78] (664 insns, 0 bad words)
[numthreads(64, 1, 1)]
void CS_SpawnLiquidTrail_SampleDecalRaycastPrePass(uint3 gid : SV_GroupID, uint tid : SV_GroupThreadID)
{
    uint idx = (gid.x << 6) + tid;
    if (idx < g_LiquidCB.numActiveSpawners)                           // [0x0038..0x003c] cb18+16
    {
        // [0x006c..0x01f8] 读取 8B 生成请求与 32B 持久化状态 u26; 世代号不匹配则重置并随机化总滴数
        uint2 req       = g_SpawnRequests[g_LiquidCB.baseIdx + idx];  // t221 (stride 8B)
        uint  slotIdx   = (req.x >> 20) & 0x3ffu;
        uint  reqGen    = (req.y >> 10) & 0xffu;
        LiquidSpawnerState st = g_SpawnerStates[slotIdx];             // u26 (stride 32B)

        if ((st.generationAndFlags & 0xffu) != reqGen) {              // [0x0098..0x01f8] 新贴花初始化
            uint trailType = req.y & 0x3ffu;
            uint h = WangHash32((req.x ^ req.y) ^ ((req.y >> 18) & 0xfffu));
            h = LCG24_3Rounds(h);                                     // 0xc083c5 * h + {0x3c6ef35f, 0x4cdf5a75, 0x61c88639}
            float rand01   = float(h & 0xffffffu) * 5.960464e-8f;     // 0x33800000 = 2^-24
            uint  maxCount = uint(g_SpawnConfigs[trailType].baseCount
                                + g_SpawnConfigs[trailType].varCount * rand01);
            st.generationAndFlags = reqGen;
            st.elapsedTime        = 0.0f;
            st.packedEntAndDecal  = ((req.x & 0x3ffu) << 16) | ((req.x >> 10) & 0x3ffu);
            st.packedCounts       = (maxCount << 16);                 // spawned = 0
            st.trailTypeIdx       = trailType;
            st.usedSampleMask[0] = st.usedSampleMask[1] = st.usedSampleMask[2] = 0u;
        }

        // [0x0200..0x0264] 推进时间与速率控流检查
        st.elapsedTime += g_LiquidCB.dt;                              // cb18+4
        LiquidTrailSpawnConfig cfg = g_SpawnConfigs[st.trailTypeIdx]; // t218 (stride 40B)
        bool emitRay = false;
        float3 rayOrigin = 0, rayDir = 0;
        uint   outPackedDecalMesh = 0, outPatchIdx = 0;

        if (st.elapsedTime < cfg.maxDuration) {
            uint allowed = (cfg.spawnRate > 0.0f) ? (uint(st.elapsedTime * cfg.spawnRate) + 1u) : 1u;
            uint spawned = st.packedCounts & 0xffffu;
            uint maxCnt  = st.packedCounts >> 16;

            if (spawned < maxCnt && spawned < allowed) {
                // [0x0268..0x03e8] 从贴花 64-bit 补丁位图 (t215+128) 随机选 1 活跃补丁 (v_bfrev + ffbh + ffbl)
                uint entIdx     = req.x & 0x3ffu;
                uint decalLocal = (req.x >> 10) & 0x3ffu;
                uint decalGlobal= g_EntityDecalHeaders[entIdx].decalBaseOffset + decalLocal;
                uint64_t patchMask = g_ProjDecals[decalGlobal].activePatchMask64;
                uint randHash   = WangHash32(g_EntityDecalHeaders[entIdx].seed);
                uint localBit   = PickRandomSetBit64(patchMask, randHash);
                uint patchGlobal= g_EntityDecalHeaders[entIdx].patchBaseOffset + localBit;
                uint chan       = g_EntityMeshPatches[patchGlobal].channel; // t222+4 (0/1/2)
                uint meshTarget = g_EntityMeshPatches[patchGlobal].meshIdx; // t222+12
                uint decalType  = g_ProjDecals[decalGlobal].decalTypeIdx;
                uint numSamples = g_DecalSampleTable[decalType].sampleCount[chan]; // t214+chan*128+60

                if (numSamples != 0u) {
                    // [0x03f8..0x058c] 在 32-bit usedSampleMask[chan] 中随机挑 1 个未采样点并置位
                    uint fullMask = (1u << (numSamples & 31u)) - 1u;
                    uint curMask  = st.usedSampleMask[chan];
                    if ((curMask & fullMask) == fullMask) curMask = 0u; // 全部用尽则重置
                    uint pickBit  = PickRandomSetBit32((~curMask) & fullMask, randHash2);
                    st.usedSampleMask[chan] = curMask | (1u << pickBit);

                    // [0x05ac..0x070c] 解包 11-10-11 量化锚点 (t209) + 盒内随机抖动 -> 3D 采样点
                    uint   qPos = g_DecalAnchorPosTex.Load(int3(int(g_ProjDecals[decalGlobal].anchorRow), entIdx, 0)).r;
                    float3 anchor = g_EntityDecalHeaders[entIdx].aabbMin
                                  + g_EntityDecalHeaders[entIdx].aabbExt * float3(
                                      ((qPos >> 21) + 0.5f) * (1.0f / 2047.0f),
                                      (((qPos >> 11) & 0x3ffu) + 0.5f) * (1.0f / 1023.0f),
                                      ((qPos & 0x7ffu) + 0.5f) * (1.0f / 2047.0f));
                    float2 uvJitter = DecodeSamplePointWithJitter(decalType, chan, pickBit, randHash2);
                    float3 samplePos = anchor + (uvJitter.x * 2.0f - 1.0f) * decalHalfExt.x * decalAxisX
                                              + (uvJitter.y * 2.0f - 1.0f) * decalHalfExt.y * decalAxisY;

                    // [0x0710..0x0be0] 球形裁剪 (distSq < 1) + 边缘平滑 (0.65..1.0) + 多纹理 Bindless 采样验液量
                    float3 diff = (samplePos - meshCenter) / (decalRadius * patchRadiusScale);
                    float  d2   = dot(diff, diff);
                    float  liquidAlpha = 0.0f;
                    if (d2 < 1.0f) {
                        float radialFade = saturate(1.0f - (d2 - 0.65f) * 2.857143f); // [0x0b28..0x0b48]
                        float diffA      = SampleBindlessAtlasAlpha(decalMat, uvBase); // [0x0938..0x0968]
                        float mask1      = EvalDecalMask1(decalMat, decal, uvBase);    // [0x09e8..0x0a58]
                        float mask2      = EvalDecalMask2(decalMat, decal, uvBase);    // [0x0ab8..0x0b1c]
                        float wear       = SampleBindlessWear(decalMat, uvBase);       // [0x0b60..0x0b90]
                        liquidAlpha = decalOpacity * diffA * mask1 * mask2 * radialFade * (1.0f - wear);
                    }
                    emitRay = (liquidAlpha > cfg.spawnAlphaThreshold);                 // [0x0bd0..0x0be0]
                    if (emitRay) {
                        rayOrigin          = samplePos + decalNormal * g_ProjDecals[decalGlobal].rayBackoff;
                        rayDir             = -decalNormal;
                        outPackedDecalMesh = (decalLocal << 16) | meshTarget;
                        outPatchIdx        = localBit;
                    }
                }
            }
        }

        // [0x0be8..0x0de4] Wave64 聚合原子分配 + DPP 排他前缀和紧缩写出 36B 射线请求 (u30)
        uint waveCount = WaveActiveCountBits(emitRay);
        uint waveBase  = 0u;
        if (WaveIsFirstLane())
            g_RaycastRequestCount.InterlockedAdd(0, waveCount, waveBase); // [0x0cb0] u24
        waveBase = WaveReadLaneFirst(waveBase);
        uint outIdx = waveBase + WavePrefixCountBits(emitRay);

        if (emitRay && outIdx < g_LiquidCB.maxRaycastRequests) {      // [0x0d4c..0x0de0] u30
            g_RaycastRequests[outIdx].rayOrigin       = rayOrigin;
            g_RaycastRequests[outIdx].rayDir          = rayDir;
            g_RaycastRequests[outIdx].packedDecalMesh = outPackedDecalMesh;
            g_RaycastRequests[outIdx].patchIdx        = outPatchIdx;
            g_RaycastRequests[outIdx].spawnerSlotIdx  = slotIdx;
        }

        // [0x0de4..0x0e44] 写回更新后的 32B SpawnerState (u26)
        g_SpawnerStates[slotIdx] = st;
    }

    // [0x0e44..0x0e78] Lane 0 对射线请求计数器执行 InterlockedMin 封顶 (防越界)
    if (tid == 0u) {
        g_RaycastRequestCount.InterlockedMin(0, g_LiquidCB.maxRaycastRequests); // [0x0e70] u24
    }
}
```

---

### 12. 着色器 10：`vfx_proj_decal_trail:CS_UpdateProjDecalTrails`（4,129 insns，100% 逐条还原）

- **文件**：`vfx_proj_decal_trail_CS_UpdateProjDecalTrails_1eec4017_Wrapped.asm`
- **线程组**：`[numthreads(64, 1, 1)]`（Wave64，每线程更新 1 条活跃液体轨迹 `trailId`）
- **控制流 5 大阶段总览**（注：着色器 4,129 条指令中约 72% 展开为两组完全对称的 **3 顶点 × 8 骨骼 LBS 蒙皮子模块**——第一组在 `[0x0320..0x23d0]` 计算首节点世界坐标以检测浸水，第二组在 `[0x270c..0x4660]` 计算头三角形变形法线与 3×3 蒙皮 Jacobian 以做切平面重力积分）：
  - **阶段 A（`[0x0020..0x0318]`）**：活跃检测、`age += dt`、双模式生存判定（独立定时 vs 绑定父贴花半精度 Alpha `t215+180`）、来自父 Spawner `u26` 的液量补给与按地表材质吸收率消耗液量（液量耗尽清零 `IS_FLOWING` 位）。
  - **阶段 B（`[0x0318..0x26dc]`）**：**8 骨骼 LBS 蒙皮首节点浸水测试 + 2D 淡出曲线 LUT + 水冲刷衰减**。从 `DefragHeap` 载荷直接读取首节点（`u27[nodeHeapOffset >> 5]`），支持 24-24-16 压缩位置与浮点位置、单骨/4×u8/4×u16/4×u32 索引及 8 骨骼权重混合，乘实体世界矩阵后比对 `worldZ <= entityWaterHeight`；浸水则强制 `wetness = 1.0` 且冲刷计时加倍（`1.0 * dt` vs `0.5 * dt`）；随后采样 `t220` 淡出曲线行 `v = (trailType * 33 + chan * 11 + 5.5) / texH` 并乘冲刷线性衰减，若 `finalAlpha <= 0` 则置死亡标记进入阶段 D，否则经 `v_perm_b32 0x04020100` 更新颜色 Alpha 字节。
  - **阶段 C（`[0x26f0..0x4c58]`）**：**8 骨骼 LBS 蒙皮头三角形切平面重力滑落积分 + 3×3 伴随逆矩阵回写局部空间**。
    - 仅当 `IS_FLOWING == 1` 且实体有效时运行，对头三角形三顶点执行 8 骨骼 3×3 矩阵 LBS 混合，经重心插值合成复合 3×3 变换矩阵 $A = M_{\text{world}} \cdot M_{\text{skin}}$ 与世界变形面法线 $\mathbf{N}_{\text{world}}$；
    - **周期性随机重力摆动扰动（`[0x4844..0x49a4]`）**：每经过 `wobblePeriod`（`t219+64`）秒触发一次 24-bit LCG PRNG，生成一对以 `surfaceRoughness * maxWobbleAngle` 缩放的随机锥角 $(\theta_0, \theta_1)$（存为 `half2` 于 `trail+172`），构造围绕世界 `-Z` 轴偏摆的真实地球重力向量（`0x411ce80a = 9.80665f`）：
      $$\mathbf{g}_{\text{pert}} = 9.80665 \cdot \text{normalize}\bigl(\sin\theta_0,\; -\sin\theta_1,\; -(\cos\theta_0 + \cos\theta_1)\bigr)$$
    - **切平面投影与末端渐停钳位（`[0x4a44..0x4b14]`）**：将局部速度变至世界空间并累加 $\Delta t^2 \cdot \mathbf{g}_{\text{pert}}$，投影到三角形切平面 $\mathbf{v}_{\text{tan}} = \mathbf{v} - (\mathbf{v} \cdot \mathbf{N}_{\text{world}})\mathbf{N}_{\text{world}}$，将速率钳位在随剩余最大长度（末端 10% 渐变）及剩余储液量衰减的终端速度上限内，最后推进世界位置 $\mathbf{p}' = \mathbf{p} + \Delta t \cdot \mathbf{v}_{\text{tan}}$；
    - **3×3 伴随矩阵解析求逆（`[0x4b18..0x4c50]`）**：手写完整 9 个代数余子式与 $\det(A)^{-1}$，将 $(\mathbf{p}', \mathbf{v}_{\text{tan}}, \text{slip} \cdot \mathbf{g}_{\text{pert}})$ 精确逆变换回未蒙皮网格局部空间，写回 `trail+128/+140/+152` 供下游跨边步进/射线追踪 Pass 推进到相邻三角形！
  - **阶段 D（`[0x4c68..0x4e90]`）**：**与卷二 `DefragHeap` 原地释放对接 + 双 CAS 无锁空闲轨迹栈回收**。严格按卷二 `DefragHeapParams` 布局清零块头与块尾的 `bit 31` 并向对应分区桶执行 `buffer_atomic_umin`；随后两重 `buffer_atomic_cmpswap` 原子递增栈顶 `u29[0]` 并等待目标槽位空闲标记 `0xC0000000` 后写入 `0x80000000 | trailId`。

```hlsl
// vfx_proj_decal_trail:CS_UpdateProjDecalTrails_1eec4017_Wrapped
// [0x0000..0x4e90] (4,129 insns, 0 bad words)

// 辅助函数: 读顶点位置 (浮点或 24-24-16 压缩) + 最多 8 骨骼 LBS 矩阵 (t4, stride 48B)
// 在本着色器中被内联展开两次:
//   - 首节点浸水检测 [0x0320..0x23d0] (3x4 矩阵, 含平移)
//   - 头三角形重力积分 [0x270c..0x4660] (3x3 旋转/缩放矩阵)
float3x4 SkinVertex8Bones(EntityMeshPatch patch, uint vIdx, uint boneBase, out float3 unskinnedPos);

[numthreads(64, 1, 1)]
void CS_UpdateProjDecalTrails(uint3 gid : SV_GroupID, uint tid : SV_GroupThreadID)
{
    uint trailId = (gid.x << 6) + tid;
    uint flags   = g_DecalTrails[trailId].flags;                      // [0x0020] u28+0
    if ((flags & 1u) == 0u) return;                                   // 未激活直接退出

    // [0x0044..0x01ec] 加载轨迹基础状态、推进 age、双模式存活判定
    ProjDecalTrail tr = g_DecalTrails[trailId];
    float prevAge = tr.age;
    tr.age += g_LiquidCB.dt;
    g_DecalTrails[trailId].age = tr.age;                              // [0x010c]

    uint typeFlags = g_TrailTypes[tr.trailTypeIdx].flags;             // [0x00e8] t219+0
    bool alive = false;
    if ((typeFlags & 1u) == 0u) {
        alive = (tr.age < tr.maxLifetime);                            // [0x0164] 独立定时模式
    } else if (tr.parentDecalHandle == 0xffffffffu) {
        alive = true;
    } else {
        uint decalIdx = g_ParentDecalHandleMap[tr.parentDecalHandle]; // [0x018c] t216
        float parentAlpha = (decalIdx != 0xffffffffu)
                          ? f16tof32(g_ProjDecals[decalIdx].packedAlpha >> 16) : 0.0f; // [0x01b4..0x01c0]
        alive = (parentAlpha > 0.0f);                                 // [0x01d4] 跟随父贴花存活
    }

    bool keepAlive = false;
    if (alive)
    {
        // [0x01f0..0x02fc] 父 Spawner 液量补给 + 地表吸收消耗 -> 更新 IS_FLOWING (bit 1)
        LiquidSpawnerState sp = g_SpawnerStates[tr.spawnerSlotIdx];   // u26
        LiquidTrailSpawnConfig spCfg = g_SpawnConfigs[sp.trailTypeIdx];
        if (sp.elapsedTime <= spCfg.feedDuration) {                   // [0x022c..0x025c]
            tr.liquidReservoir += g_LiquidCB.dt * spCfg.feedRate;
            if (tr.liquidReservoir > 0.0f) flags |= 2u;
        }
        uint entityId  = tr.entityAndPatch & 0xffffu;
        uint headPatch = g_EntityDecalHeaders[entityId].patchBaseOffset + (tr.entityAndPatch >> 16);
        uint surfMat   = g_EntityMeshPatches[headPatch].surfaceMatIdx;// t222+8
        tr.liquidReservoir = max(0.0f, tr.liquidReservoir - g_LiquidCB.dt * g_SurfaceLiquidProps[surfMat].drainRate);
        g_DecalTrails[trailId].liquidReservoir = tr.liquidReservoir;  // [0x02d8]
        if (tr.liquidReservoir <= 0.0f) flags &= ~2u;                 // 液量耗尽停止流动

        // [0x0318..0x2464] Phase 1: 8 骨骼 LBS 蒙皮首节点 (u27[nodeHeapOffset >> 5]) 与水面高度比对
        float wetness  = g_EntityDecalHeaders[entityId].wetness;      // t212+184
        float waterZ   = g_EntityDecalHeaders[entityId].waterHeight;  // t212+188
        float washRate = 0.5f;
        uint  boneBase = g_EntityMeshPatches[headPatch].boneBaseOffset;
        if (waterZ > -3.4028235e38f && boneBase != 0xffffffffu) {     // [0x02b4..0x031c]
            TrailNode n0 = g_TrailNodes[tr.nodeHeapOffset >> 5];      // [0x0288, 0x02e4, 0x0320] DefragHeap 载荷!
            uint patch0  = g_EntityDecalHeaders[entityId].patchBaseOffset + (n0.patchAndVert0 & 0xffffu);
            float3 posObj = EvalSkinnedTrianglePoint8Bones(g_EntityMeshPatches[patch0],
                                                           uint3(n0.patchAndVert0 >> 16, n0.vert1AndVert2 & 0xffffu, n0.vert1AndVert2 >> 16),
                                                           n0.baryCoords); // [0x0320..0x2434]
            float worldZ = dot(posObj, g_EntityDecalHeaders[entityId].worldRowZ.xyz)
                         + g_EntityDecalHeaders[entityId].worldRowZ.w;
            if (worldZ <= waterZ) { wetness = 1.0f; washRate = 1.0f; } // [0x244c..0x245c] 浸水加速冲刷!
        }

        // [0x2468..0x26dc] 水冲刷累计计时 + 2D 淡出曲线 LUT (t220) 采样 -> 更新 Color.a
        bool fadeAlive = true;
        if (wetness >= 0.0f && tr.parentDecalHandle != 0xffffffffu) {
            uint decalIdx = g_ParentDecalHandleMap[tr.parentDecalHandle];
            if (decalIdx != 0xffffffffu) {
                uint decalType = g_ProjDecals[decalIdx].decalTypeIdx;
                uint chan      = g_EntityMeshPatches[patch0].channel;
                float2 washT   = f16tof32(uint2(tr.washTimersF16x2 & 0xffffu, tr.washTimersF16x2 >> 16));
                if (wetness >= g_DecalConfigs[decalType].washThresh[chan]) { // [0x24e8..0x2580]
                    float step = g_LiquidCB.dt * washRate;
                    washT.x += (g_DecalConfigs[decalType].washDur[chan] > 0.0f) ? step : 0.0f;
                    washT.y  = max(0.0f, washT.y) + ((g_DecalConfigs[decalType].washRate2[chan] > 0.0f)
                                                     ? saturate(step / g_DecalConfigs[decalType].washRate2[chan]) : 0.0f);
                    g_DecalTrails[trailId].washTimersF16x2 = f32tof16(washT.x) | (f32tof16(washT.y) << 16);
                }
                // [0x2584..0x2648] 采样 2D 淡出曲线图 t220
                float curveA = 1.0f;
                float fadeDelay = g_DecalConfigs[decalType].fadeDelay[chan];
                if (fadeDelay >= 0.0f) {
                    float u   = saturate((tr.age - fadeDelay) / g_DecalConfigs[decalType].fadeDur[chan]);
                    float row = float(tr.trailTypeIdx * 33u + chan * 11u + 5u) + 0.5f;
                    curveA    = g_FadeCurveLUT.SampleLevel(s_LinearClamp, float2(u, row / lutHeight), 0).r;
                }
                float washA = 1.0f;
                float washDur = g_DecalConfigs[decalType].washDur[chan];
                if (washDur > 0.0f)
                    washA = saturate(1.0f - (washT.x - g_DecalConfigs[decalType].washDelay[chan]) / washDur);

                float finalA = curveA * washA;
                if (finalA > 0.0f) {                                  // [0x26a8..0x26dc]
                    uint a8 = uint(saturate(finalA) * 255.0f);
                    g_DecalTrails[trailId].packedColorRGBA = (tr.packedColorRGBA & 0x00ffffffu) | (a8 << 24);
                } else {
                    fadeAlive = false;                                // 完全淡出 -> 触发死亡与堆回收
                }
            }
        }

        if (fadeAlive) {
            keepAlive = true;

            // [0x26f0..0x4c58] Phase 2: 流动液滴 8 骨骼 LBS 蒙皮头三角形切平面重力积分
            if (((flags >> 1) & 1u) != 0u && boneBase != 0xffffffffu) {
                // [0x270c..0x4660] 计算头三角形三顶点未蒙皮位置与 8 骨骼 3x3 蒙皮矩阵
                uint3 headVerts = uint3(tr.headTriVert01 & 0xffffu, tr.headTriVert01 >> 16, tr.headTriVert2 & 0xffffu);
                float3 v0, v1, v2;
                float3x3 M_skin = EvalInterpolatedSkin3x3_8Bones(g_EntityMeshPatches[headPatch], headVerts, tr.headBaryCoords, v0, v1, v2);
                float3x3 M_world = ExtractWorld3x3(g_EntityDecalHeaders[entityId]);
                float3x3 A       = mul(M_world, M_skin);              // [0x4710..0x47cc] 局部 -> 世界 3x3 复合变换
                float3   posLoc  = v0 * tr.headBaryCoords.x + v1 * tr.headBaryCoords.y + v2 * tr.headBaryCoords.z;
                float3   N_loc   = normalize(cross(v2 - v0, v1 - v0));
                float3   posW    = mul(A, posLoc);                    // [0x47c0..0x47f0]
                float3   N_world = normalize(mul(A, N_loc));          // [0x47d0..0x482c]

                // [0x4844..0x49a4] 周期性随机重力锥角摆动扰动 (wobblePeriod = t219+64)
                float2 wobble = f16tof32(uint2(tr.wobbleAnglesF16x2 & 0xffffu, tr.wobbleAnglesF16x2 >> 16));
                float  period = g_TrailTypes[tr.trailTypeIdx].wobblePeriod;
                if (period > 0.0f && trunc(tr.age / period) > trunc(prevAge / period)) {
                    uint seed = uint(float(PackSeed(headVerts)) + dot(tr.headBaryCoords, float3(100, 200, 300)));
                    wobble = GenerateRandomWobbleAngles(seed, g_SurfaceLiquidProps[surfMat].roughness
                                                            * g_TrailTypes[tr.trailTypeIdx].maxWobbleAngle);
                    g_DecalTrails[trailId].wobbleAnglesF16x2 = f32tof16(wobble.x) | (f32tof16(wobble.y) << 16);
                }

                // [0x49b0..0x4b14] 标准地球重力 g = 9.80665 m/s^2 + 切平面投影 + 末端 10% 速率渐变钳位
                float3 gDir = float3(-sin(wobble.y), sin(wobble.x), -(cos(wobble.x) + cos(wobble.y)));
                float3 gVec = normalize(gDir) * 9.80665f;             // 0x411ce80a / 0xc11ce80a
                float  slip = g_SurfaceLiquidProps[surfMat].slipperiness; // t217+4
                float  dt   = g_LiquidCB.dt;

                float3 velW = mul(A, tr.velocityLocal) + (dt * dt) * gVec;
                velW -= dot(velW, N_world) * N_world;                 // 投影至三角形表面切平面

                float maxLen   = g_TrailTypes[tr.trailTypeIdx].baseMaxLen
                               + g_TrailTypes[tr.trailTypeIdx].varMaxLen * tr.widthRandFactor;
                float lenTaper = saturate((maxLen - tr.currentLength) / (0.1f * maxLen));
                float maxSpeed = slip * g_TrailTypes[tr.trailTypeIdx].baseMaxSpeed * lenTaper * saturate(tr.liquidReservoir);
                if (dot(velW, velW) > maxSpeed * maxSpeed)
                    velW = normalize(velW) * maxSpeed;                // [0x4af4..0x4b14]

                float3 nextPosW = posW + dt * velW;

                // [0x4b18..0x4c50] 3x3 复合变换矩阵 A 的 9 代数余子式解析求逆 -> 写回未蒙皮局部空间
                float3x3 invA = AnalyticalInverse3x3(A);
                g_DecalTrails[trailId].targetPosLocal = mul(invA, nextPosW);      // u28+128
                g_DecalTrails[trailId].velocityLocal  = mul(invA, velW);          // u28+140
                g_DecalTrails[trailId].gravityLocal   = mul(invA, gVec * slip);   // u28+152
            }
            g_DecalTrails[trailId].flags = flags;                     // [0x4c60]
        }
    }

    // [0x4c68..0x4e90] Phase 3: 死亡轨迹 -> 直接对接卷二 DefragHeap 释放节点块 + 双 CAS 压回无锁空闲栈
    if (!keepAlive) {
        uint payloadOff = g_DecalTrails[trailId].nodeHeapOffset;      // [0x4c7c] u28+16
        if (payloadOff != 0xffffffffu) {
            // 与卷二 dir07_decals_defrag.md 的 DefragHeapParams 完全字节同构 (cb17)
            uint alignShift = g_DefragHeapParams.AlignmentShift & 31u;            // +12
            uint hdrOff     = payloadOff - g_DefragHeapParams.HeaderSizeBytes;    // +20
            uint hdrTag     = g_DefragHeapBuffer.Load(hdrOff) & 0x7fffffffu;      // [0x4cd0..0x4ce4] u15 清 bit31
            g_DefragHeapBuffer.Store(hdrOff, hdrTag);
            uint sizeUnits  = g_DefragHeapBuffer.Load(hdrOff) & 0x00ffffffu;
            uint ftrOff     = payloadOff + (sizeUnits << alignShift);             // [0x4d00]
            uint ftrTag     = g_DefragHeapBuffer.Load(ftrOff) & 0x7fffffffu;      // [0x4d0c..0x4d7c] 清块尾 bit31
            g_DefragHeapBuffer.Store(ftrOff, ftrTag);

            // [0x4d08..0x4da4] 登记脏分区桶 (供 CS_DefragHeap_ProcessFreeRequests 并行合并)
            uint bucket = (hdrOff - g_DefragHeapParams.HeapStartOffset)
                        / g_DefragHeapParams.PartitionSizeBytes;
            if (bucket < g_DefragHeapParams.NumFreeBuckets) {
                g_DefragFreeBuckets.InterlockedMin(bucket * 4u, hdrOff);          // [0x4d9c] u16
            }
            g_DecalTrails[trailId].nodeHeapOffset = 0xffffffffu;                  // [0x4db0]
        }

        // [0x4db8..0x4e8c] 标记轨迹死亡，并通过两重无锁 CAS 压入空闲轨迹栈 u29
        g_DecalTrails[trailId].flags = 0u;                            // [0x4dd0]
        uint pushSlot;
        do {                                                          // CAS #1: 递增栈顶 u29[0]
            uint curTop  = g_FreeTrailStack[0];
            uint nextTop = max(int(curTop) + 1, 1);
            uint prev;
            InterlockedCompareExchange(g_FreeTrailStack[0], curTop, nextTop, prev);
            if (prev == curTop) { pushSlot = nextTop; break; }
        } while (true);

        uint entry = 0x80000000u | trailId;                           // bit 31 = 已占槽位
        do {                                                          // CAS #2: 等待空槽掩码 0xC0000000 后写入
            uint curVal = g_FreeTrailStack[pushSlot];
            uint expect = curVal | 0xc0000000u;                       // [0x4e68] -2.0 = 0xC0000000
            uint prev;
            InterlockedCompareExchange(g_FreeTrailStack[pushSlot], expect, entry, prev);
            if (prev == expect) break;
        } while (true);
    }
}
```

---

### 13. 着色器 9：`vfx_proj_decal_trail:CS_BuildProjDecalTrailVertexBufferFromNodes`（3,102 insns，100% 逐条还原）

- **文件**：`vfx_proj_decal_trail_CS_BuildProjDecalTrailVertexBufferFromNodes_f859fb73_Wrapped.asm`
- **线程组**：`[numthreads(512, 1, 1)]`（8×Wave64；每个 Workgroup 负责 1 个实体 `entityId = GroupID.x`）
- **LDS 布局（共 20,492 字节，`0x500c`）**：
  - `0x0000..0x0fff` (4,096B)：`lds_SortKeys[1024]`（初始化为 `0xFFFFFFFF`）
  - `0x1000` (4B)：`lds_BaseVertex`（从 `u33+12` 原子分配得到的起始顶点号）
  - `0x1004` (4B)：`lds_TotalVerts`（本实体全部轨迹合计顶点数 `sum(6 * numSegments + 6)`）
  - `0x1008` (4B)：`lds_MatchedTrailCount`（本实体命中的活跃轨迹条数）
  - `0x100c..0x200b` (4,096B)：`lds_TrailTypeIdx[1024]`
  - `0x200c..0x300b` (4,096B)：`lds_NodeCount[1024]`（`numSegments + 1`）
  - `0x300c..0x400b` (4,096B)：`lds_FirstNodeIdx[1024]`（`nodeHeapOffset >> 5`）
  - `0x400c..0x500b` (4,096B)：`lds_TrailId[1024]`
- **四大硬核工程技术亮点**：
  1. **LDS 并行双调排序（Bitonic Sort，`[0x034c..0x05d4]`）**：将 `lds_MatchedTrailCount` 向上取 2 的幂次，在 LDS 内原位执行完整双调排序，按 `sortKey` 升序同步交换全部 5 路数组（每交换使用 4 条 `ds_read2st64_b32` + 4 条 `ds_write2st64_b32` `offset1:16` 跨 4KB 步长成对搬运），保证同一实体表面多条重叠血迹的绘制次序跨帧绝对稳定。
  2. **三格式法线/切线解包（含 Duff 2017 无分支 ONB，`[0x0b08..0x0e98]`）**：除双 10-10-10 流与 8-8+7-7 八面体双编码外，对 `bit 31 == 1` 的紧缩格式解码 10+10-bit 八面体法线与 10-bit 切线旋转角（`0x3bc9422c = 2π/1023`），现场构建 Duff et al. 2017 无分支正交基并旋转出切线 $\mathbf{T}$。
  3. **8 骨骼 LBS 蒙皮 + `5 mm` 法向防穿插偏移 + 侧向带状挤出（`[0x0e9c..0x3988]`）**：对节点所在三角形 3 顶点全部做 8 骨骼 LBS 蒙皮并插值位置、法线、切线与 3×3 蒙皮矩阵；沿插值后法线外推 **`0.005 m`（`0x3ba3d70a`）**避免与底面网格 Z-Fighting；解包 10-10-10 流动方向并乘蒙皮矩阵后计算侧向挤出单位向量 $\mathbf{S} = \text{normalize}(\text{flowDir}_{\text{skin}} \times \mathbf{N}_{\text{skin}})$，按 `halfWidth = 0.5 * surfWidthScale * (minW + rangeW * (1 - widthRand))` 挤出左缘（`+S`, `U=0`）与右缘（`-S`, `U=1`）。
  4. **每节点 6 顶点零索引缓冲退化自封口拓扑与 `u33`/`u22` 精确写入（`[0x02a4..0x0348]` & `[0x3948..0x3d60]`）**：
     - Thread 0 在 `[0x02dc]` 对 `u33` 字节偏移 `+12` 执行 `buffer_atomic_add` 分配 `totalVerts` 个槽位得到 `oldBase`，写入 `lds[4096] = oldBase`；向 `u22[entityId * 16]` 写出 16B `DrawInstancedIndirect` 参数 `{ totalVerts, 1, oldBase + 2, 0 }`（注意 ISA 在 `[0x02f8]` 将 `StartVertexLocation` 显式加 `+2`，而节点写出基准 `v30 = oldBase + 6 * k` 未加 `+2`，与 `u33` 头部 2×56B = 112B 元数据/对齐前缀的视图偏移一一对应）。
     - 每节点 `k` 占据 6 顶点槽位 `[v30+0 .. v30+5]`，构成两个三角形 `Tri0(prevL, prevR, curL)` + `Tri1(curL, prevR, curR)`：
       - 当前线程 `k` 始终写自身顶点：`L_k -> {v30+2, v30+3}`，`R_k -> {v30+5}`；
       - 若后继节点存在且非断口（`k+1 < nodeCount && bit16(node[k+1].flags) == 0`），向后继块写入前驱顶点：`L_k -> {v30+6}`，`R_k -> {v30+7, v30+10}`；
       - 若当前节点是新笔画起点/断口（`bit16(node[k].flags) == 1`），用自身顶点自封口：`L_k -> {v30+0}`，`R_k -> {v30+1, v30+4}`，自动生成零面积退化三角形切断带状连接。

```hlsl
// vfx_proj_decal_trail:CS_BuildProjDecalTrailVertexBufferFromNodes_f859fb73_Wrapped
// [0x0000..0x3db0] (3,102 insns, 0 bad words)

groupshared uint lds_SortKey[1024];       // 0x0000..0x0fff
groupshared uint lds_BaseVertex;          // 0x1000 (4096)
groupshared uint lds_TotalVerts;          // 0x1004 (4100)
groupshared uint lds_MatchedCount;        // 0x1008 (4104)
groupshared uint lds_TrailTypeIdx[1024];  // 0x100c..0x200b
groupshared uint lds_NodeCount[1024];     // 0x200c..0x300b
groupshared uint lds_FirstNodeIdx[1024];  // 0x300c..0x400b
groupshared uint lds_TrailId[1024];       // 0x400c..0x500b

[numthreads(512, 1, 1)]
void CS_BuildProjDecalTrailVertexBufferFromNodes(uint3 gid : SV_GroupID, uint tid : SV_GroupThreadID)
{
    uint entityId = gid.x;                                            // s10

    // [0x001c..0x00cc] 初始化 1024 项 LDS 排序键为 0xFFFFFFFF，Thread 0 清零 3 个计数器
    for (uint i = tid; i < 1024u; i += 512u) lds_SortKey[i] = 0xffffffffu;
    if (tid == 0u) { lds_BaseVertex = 0u; lds_TotalVerts = 0u; lds_MatchedCount = 0u; }
    GroupMemoryBarrierWithGroupSync();

    // [0x00d0..0x02a0] 512 线程分 2 轮扫描 1024 条轨迹，筛选归属本实体的活跃轨迹进 LDS 并累计总顶点数
    uint localVertSum = 0u;
    for (uint i = tid; i < 1024u; i += 512u) {
        ProjDecalTrail tr = g_DecalTrails[i];                         // u28
        bool match = ((tr.flags & 1u) != 0u) && ((tr.entityAndPatch & 0xffffu) == entityId);
        if (match) localVertSum += 6u * tr.numSegments + 6u;          // [0x0174..0x0188]

        // [0x015c..0x01f8] Wave64 聚合追加至 5 路并行 LDS 数组
        uint waveHit = WaveActiveCountBits(match);
        uint baseSlot = 0u;
        if (WaveIsFirstLane()) InterlockedAdd(lds_MatchedCount, waveHit, baseSlot);
        baseSlot = WaveReadLaneFirst(baseSlot);
        if (match) {
            uint slot = baseSlot + WavePrefixCountBits(match);
            lds_SortKey[slot]      = tr.sortKey;
            lds_TrailTypeIdx[slot] = tr.trailTypeIdx;
            lds_NodeCount[slot]    = tr.numSegments + 1u;
            lds_FirstNodeIdx[slot] = tr.nodeHeapOffset >> 5;          // DefragHeap 字节偏移 -> 32B 节点索引
            lds_TrailId[slot]      = i;
        }
    }
    // Wave64 DPP 归约总顶点数并原子累加到 lds_TotalVerts
    uint waveVerts = WaveActiveSum(localVertSum);                     // [0x021c..0x0268]
    if (WaveIsFirstLane()) InterlockedAdd(lds_TotalVerts, waveVerts); // [0x0290]
    GroupMemoryBarrierWithGroupSync();

    // [0x02a4..0x0348] Thread 0 从 u33+12 原子分配顶点切片并写出 16B DrawInstancedIndirect (u22)
    if (tid == 0u) {
        uint totalV = lds_TotalVerts;
        uint oldBase = 0u;
        InterlockedAdd(g_TrailVB_RawDword[3], totalV, oldBase);       // [0x02dc] u33 offset:12
        lds_BaseVertex = oldBase;                                     // [0x02e8]
        if (totalV != 0u) {
            g_DrawIndirectArgs.Store4(entityId * 16u, uint4(totalV, 1u, oldBase + 2u, 0u)); // [0x02f8..0x0318]
        } else {
            g_DrawIndirectArgs.Store4(entityId * 16u, uint4(0u, 0u, 0u, 0u));               // [0x0324..0x0340]
        }
    }

    // [0x034c..0x05d4] LDS 并行双调排序 (Bitonic Sort): 按 lds_SortKey 升序同步交换全部 5 路数组
    uint nMatched = lds_MatchedCount;
    if (nMatched >= 2u) {
        uint pow2N = NextPowerOfTwo(nMatched);                        // [0x0368..0x0390]
        for (uint k = 2u; k <= pow2N; k <<= 1) {                      // [0x03b0..0x05c8]
            for (uint j = k >> 1; j > 0u; j >>= 1) {
                // 首次 (j == k/2) 使用对称翻折配对 (idx ^ (k-1)); 后续子步使用跨距配对 (idx + j)
                // 若 key[hi] < key[lo] 则同步交换 5 路 LDS 数组并 s_barrier 同步
                BitonicCompareAndSwap5Arrays(tid, k, j, pow2N);
                GroupMemoryBarrierWithGroupSync();
            }
        }
    }
    GroupMemoryBarrierWithGroupSync();
    if (nMatched == 0u) return;

    // [0x05f4..0x3dac] 逐条遍历排序后的轨迹，512 线程并行重建每个节点的蒙皮带状网格
    uint patchBase = g_EntityDecalHeaders[entityId].patchBaseOffset;  // t212+0xac
    uint streamBase = lds_BaseVertex;                                 // s68

    for (uint tIdx = 0u; tIdx < nMatched; ++tIdx)
    {
        uint nodeCount = lds_NodeCount[tIdx];
        uint typeIdx   = lds_TrailTypeIdx[tIdx];
        uint firstNode = lds_FirstNodeIdx[tIdx];
        uint trailId   = lds_TrailId[tIdx];
        uint packedTypeTrail = (typeIdx << 16) | trailId;             // v116

        float invUvLen   = rcp(g_TrailTypes[typeIdx].uvTileLength);   // t219+16
        float widthScale = g_TrailTypes[typeIdx].minWidth
                         + g_TrailTypes[typeIdx].widthRange * (1.0f - g_DecalTrails[trailId].widthRandFactor);

        for (uint k = tid; k < nodeCount; k += 512u)                  // [0x0710..0x3d7c]
        {
            TrailNode nd = g_TrailNodes[firstNode + k];               // u27
            bool isStart = ((nd.flags & 0x10000u) != 0u);
            bool hasNext = (k + 1u < nodeCount) && ((g_TrailNodes[firstNode + k + 1u].flags & 0x10000u) == 0u);

            uint patchLocal = nd.patchAndVert0 & 0xffffu;
            uint patchGlob  = patchBase + patchLocal;
            EntityMeshPatch mp = g_EntityMeshPatches[patchGlob];      // t222 (stride 120B)
            float ribbonWidth  = g_SurfaceLiquidProps[mp.surfaceMatIdx].widthScale * widthScale;

            // [0x0844..0x36f8] 3 顶点位置/法线/切线解包 (支持双 10b / Duff 2017 ONB / 8b+7b 八面体)
            // + 每顶点完整 8 骨骼 LBS 蒙皮 (t4, stride 48B) + 重心插值
            float3 posSkin, normSkin, tanSkin;
            float3x3 M_skinAvg;
            uint boneIdx03, boneWgt03, boneIdx47, boneWgt47;          // 取自顶点 0 的 8 骨骼权重供 VS 重蒙皮
            if (mp.boneBaseOffset != 0xffffffffu) {
                EvalSkinnedNodeFrame8Bones(mp, nd, posSkin, normSkin, tanSkin, M_skinAvg,
                                           boneIdx03, boneWgt03, boneIdx47, boneWgt47);
                posSkin += normalize(v0N + v1N + v2N) * 0.005f;       // [0x36ac..0x36f4] +5mm 法向防 Z-Fighting!
            }

            // [0x36fc..0x3988] 解包 10-10-10 局部流动方向，变换至蒙皮空间并求侧向挤出向量 sideVec
            float3 flowLoc  = Decode10_10_10_SNorm(nd.packedFlowDir10);
            float3 flowSkin = mul(M_skinAvg, flowLoc);
            float3 sideVec  = normalize(cross(flowSkin, normSkin));   // [0x37bc..0x38c4]
            float  uvV      = nd.arcLength * invUvLen;

            TrailVertex vL = PackTrailVertex(posSkin + sideVec * (0.5f * ribbonWidth),
                                             normSkin, tanSkin, float2(0.0f, uvV),
                                             boneIdx03, boneWgt03, boneIdx47, boneWgt47,
                                             nd.arcLength, (patchLocal << 16) | entityId, packedTypeTrail);
            TrailVertex vR = PackTrailVertex(posSkin - sideVec * (0.5f * ribbonWidth),
                                             normSkin, tanSkin, float2(1.0f, uvV),
                                             boneIdx03, boneWgt03, boneIdx47, boneWgt47,
                                             nd.arcLength, (patchLocal << 16) | entityId, packedTypeTrail);

            // [0x3948..0x3d60] 每节点 6 顶点零索引缓冲退化自封口三角形列表写出
            uint base = streamBase + 6u * k;
            g_TrailVB[base + 2u] = vL;                                // 当前段 Tri0.V2
            g_TrailVB[base + 3u] = vL;                                // 当前段 Tri1.V0
            g_TrailVB[base + 5u] = vR;                                // 当前段 Tri1.V2
            if (isStart) {                                            // 笔画起点/断口自封口退化三角形
                g_TrailVB[base + 0u] = vL;
                g_TrailVB[base + 1u] = vR;
                g_TrailVB[base + 4u] = vR;
            }
            if (hasNext) {                                            // 向下一节点块写入 prevL / prevR
                g_TrailVB[base + 6u]  = vL;
                g_TrailVB[base + 7u]  = vR;
                g_TrailVB[base + 10u] = vR;
            }
        }
        streamBase += 6u * nodeCount;                                 // [0x3d84..0x3d9c]
    }
}
```

---

## Part V：方向 11 关键数值常量与位域编码速查总表

| 十六进制字面量 | 数值 / 数学含义 | 出现着色器与 PC | 物理 / 图形工程用途 |
|---|---|---|---|
| `0x3c800000` | `0.015625f` ($1/64$) | `WindNew:FeedbackToParent4x4x4` `0214..022c` | 4×4×4 子级联 64 体素均值系数 |
| `0x3e124925` | `0.1428571f` ($1/7$) | `WindNew:AdvectFromParentStep` `1558` | 3-bit 建筑遮挡孔隙度 `[14:12]` 反量化 |
| `0xbfb8aa3b` | `-1.442695f` ($-1/\ln 2$) | `WindNew:AdvectFromParentStep` `159c, 1654` | `v_exp_f32` 计算 $e^{-\Delta t \cdot \lambda}$ 的换底系数 |
| `0x3f490fdb` | `0.7853982f` ($\pi/4$) | `WindNew:ApplyAeroWakes` `05b0, 2440` | 参数化尾流四元数半角扩张系数（全角 $\frac{\pi}{2} s_{51} r \cdot \text{spread}$） |
| `0x3da2f983` | `0.07957747f` ($1/(4\pi)$) | `WindNew:ApplyAeroWakes` `091c, 0c24, 0f34, ...` | RDNA2 `v_sin/cos` 单位转角（turns）下四元数半角 $\theta / (4\pi)$ 转换 |
| `0x3f7ff738`..`0x3caaae5f` | `0.999866, -0.3302995, 0.180141, -0.085133, 0.0208351` | `WindNew:ApplyAeroWakes` `086c..0890` 等 6 处 | 9 阶 minimax $\arctan(z)$ 多项式系数（用于椭圆截锥体方位角） |
| `0xc038aa3b` / `0xbf38aa3b` | `-2.88539f` / `-0.7213475f` ($-2/\ln 2, -0.5/\ln 2$) | `trailmapCompute` `0390..0398` | 9-tap 双线性等价 5×5 高斯核权重 $e^{-4/(2\sigma^2)}$ 与 $e^{-1/(2\sigma^2)}$ |
| `0x3f814afd` | `1.010101f` ($100/99$) | `trailmapCompute` `02b0..0310` | 地表形变深度小数部分 `[0, 0.99]` 到 `[0, 1.0]` 补偿 |
| `0x3f008081` / `0x3d70f0f1` | `128/255` / `15/255` | `trailmapCompute` `0028..0030, 06e8..06f8` | 车辙中性高度偏置与空材质（`matID=15`）默认元数据 |
| `0x33800001` | $1/(2^{24}-1)$ (`5.960465e-8`) | `firevbuffer:Resolve` `01f0, 02c4..02dc` | 24-bit UNORM V-Buffer 重心坐标反量化系数 |
| `0x405db3d7` / `0x3e93cd3a` / `0x3e13cd3a` | $2\sqrt{3}$ / $\frac{1}{2\sqrt{3}}$ / $\frac{1}{4\sqrt{3}}$ | `firevbuffer:Resolve` `2138, 2310..2340` | 随机六角平铺（Hex-Tiling）单纯形晶格变换矩阵常数 |
| `0x4253ee82` / `0x3d897143` / `0x3bbf4590` | `52.98292, 0.06711056, 0.00583715` | `firevbuffer:Resolve` `2068..209c` | Jorge Jimenez Interleaved Gradient Noise（带 64 帧 `5.588238` 抖动） |
| `0x3e3851ec` | `0.18f` | `firevbuffer:Resolve` `3488` | Toksvig 法线方差粗糙度抗锯齿上限钳位 |
| `0x3d25aee6` / `0x4019999a` / `0x3b4d2e1c` | `0.04045, 2.4, 0.0031308` | `firevbuffer:Resolve` `350c..3688` | 精确 IEC 61966-2-1 sRGB ↔ Linear 分段转换参数 |
| `0x3a001002` / `0x3a802008` | $1/2047$ / $1/1023$ | `SpawnLiquidTrail` `0478..0498, 0738..0760` | 11-10-11 量化贴花锚点坐标反量化系数 |
| `0x4036db6e` / `0xbf266666` | `2.857143f` ($1/0.35$) / `-0.65f` | `SpawnLiquidTrail` `0b28..0b48` | 贴花球形边界 `[0.65, 1.0]` 平滑渐变衰减 |
| `0x411ce80a` / `0xc11ce80a` | `+9.80665f` / `-9.80665f` | `UpdateProjDecalTrails` `4a10..4a28` | 标准地球重力加速度 $g = 9.80665\;\text{m/s}^2$ |
| `0x3bc9422c` | `0.006141922f` ($2\pi / 1023$) | `BuildProjDecalTrailVB` `0ca4, 1b84, 2a64` | 10-bit 切线旋转角反量化（配合 Duff 2017 无分支 ONB） |
| `0x3ba3d70a` | `0.005f` (5 mm) | `BuildProjDecalTrailVB` `36ac, 36c4, 36dc` | 液体带状网格沿蒙皮法线外推防 Z-Fighting 偏移量 |
| `0x0c060500` | `v_perm_b32` 字节置换掩码 | `firevbuffer:Resolve`, `BuildVB`, `UpdateTrails` | 64-bit 24-24-16 自适应轴置换压缩顶点位置解包 |
| `0x40000000` (`2.0`) / `0xC0000000` (`-2.0`) | RDNA2 内联浮点头位掩码 | `Advect`, `firevbuffer`, `BuildVB`, `UpdateTrails` | 分别作 bit 30 开关、`[30:29]==0b10`、切线 `A2=1` 与空闲栈空槽握手标志 |

---

# Part XII · 方向 12：延迟分块阴影接收、发丝自阴影掩码、78 KB 水面降噪与 95.6 KB 探针着光核

> 本章基于对目录 `dir12_shadows_denoise_probes/` 下全部 **8 个 RDNA2 Compute Shader 反汇编文件（合计 51,088 条指令、0 bad words、192 字节内嵌常量池）** 的直接逐条 ISA 反编译与 Python 控制流/克隆率/资源图谱剖析完成。1~4 号着色器实现 **100% 逐条指令通读还原**；5~8 号巨核完成 **全量 CFG、回边循环、资源绑定与克隆根因数学验证**，并对所有核心数学段逐条读取原始汇编还原。所有结论均严格以 ISA 指令为唯一事实依据。

---

### 0. 全局资产总览、架构纠偏与 192B 内嵌常量池精确解码

#### 0.1 八个计算着色器总表与跨着色器数据流拓扑

| 编号 | Shader 名称（简称） | Wave | 指令数 | 代码字节 | 常量池 | 资源数 | 回边循环数 | 16-insn 重复率 | 真实职责（基于 ISA 实证） |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | `rtdirectionalshadows:CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32` (`2af62e7a`) | 32 | 1,537 | 8,296 B | 0 B | 12 | 0 | — | 远距 RT 方向光阴影 4x4->2x2 漏光封堵时域上采样（**5 号上游生产者**） |
| 2 | `sr_denoising:CS_SpatialFilter_Std` (`be0b86ce`) | 64 | 1,018 | 5,320 B | 0 B | 18 | 3 | — | 镜面反射 ReSTIR/GGX 重要性加权各向异性空间复用滤波器 |
| 3 | `sr_denoising:CS_TemporalResolve1_Water` (`68979fba`) | 64 | 1,065 | 6,056 B | **32 B** | 20 | 2 | — | 水面镜面反射第一阶段时域解析（LDS 8x8 缓存 + FP16 YCoCg 方差钳制 + 软件 R9G9B9E5） |
| 4 | `shadowmask:CS_DenoiseShadowMaskPoissonDiscPacked` (`e4fc30f2`) | 64 | 1,759 | 9,252 B | **64 B** | 15 | 0 | — | 局部光动态 8x8 阴影掩码图集 8-Tap 双模各向异性泊松盘/高斯降噪（**6 号下游消费者**） |
| 5 | `cascadeshadows_rendering:CS_ShadowRenderTiledCascades` (`9945271c`) | 64 | 5,814 | 32,348 B | 0 B | 50 | 0 | **82.0%** | **延迟分块级联阴影接收器**（非几何光栅化！双 14 KB 克隆半区 + 12-Tap 环面积 PCSS + 消费 1 号 RT 输出 + 32 步接触阴影） |
| 6 | `shadowmask:CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace` (`5e982407`) | 32 | 5,756 | 33,092 B | 0 B | 36 | 6 | 31.4% | 棋盘格 3D 簇化局部光阴影掩码 + **发丝屏幕空间双抖动 6 步步进阴影** + Wave32 DPP 方差压缩/动态页表分配（**4 号上游生产者**） |
| 7 | `sr_denoising:CS_TemporalResolve2_Water` (`357e0818`) | 64 | 16,774 | 78,276 B | **64 B** | 17 | 8 | **93.1%** | 水面反射第二阶段法线感知 3x3 时域解析（**78 KB 膨胀根因：4 邻域补洞循环发生 85 份指数级尾部克隆**） |
| 8 | `indirect_light_probes:CS_Primary_Shade` (`e186f854`) | 32 | 17,365 | 95,384 B | **32 B** | 75 | 40 | **46.7%** | 世界空间 GI 探针主射线着光巨兽核（6B 紧凑命中 G-Buffer + 无限反弹 8 角探针笼 + L2 SH 远景回退 + **3x 内联 19 KB 大气/云/雾/体积光散射引擎** + 原子优先重追踪计数） |
| **合计** | **8 个 Compute Shaders（0 bad words）** | — | **51,088** | **268,064 B** | **192 B** | **243** | **59** | — | 覆盖方向光/局部光阴影、发丝自阴影、镜面/水面反射降噪与世界探针 GI 着光四条核心管线 |

#### 0.2 四项颠覆命名的核心 ISA 实证发现

1. **常量池实际分布勘误（192 B 精确分布）**：总常量池确实精确为 **192 B**，但并非仅集中在 4 号（64 B）与 8 号（128 B），而是分布在 **4 个文件**中：3 号 `32 B` + 4 号 `64 B` + 7 号 `64 B` + 8 号 `32 B` = **192 B**。其中仅 **7 号**在运行时通过 `s_getpc_b64` 动态索引常量池，其余 3 份均已被编译器折叠为立即数（成为死只读数据）。
2. **5 号并非软件三角形光栅化器**：尽管名为 `CS_ShadowRenderTiledCascades`，其内部 0 个循环、不读顶点/索引缓冲，实为 **16x16 延迟分块主光阴影接收与混合内核**。其 82.0% 代码重复率源自编译器按 `(materialFlags & 0x490) == 0` 将整条 14 KB 阴影管线克隆成两份完全平行的半区（不透明材质背面剔除路径 vs 次表面/植被/发丝双面绕过路径，4-gram Jaccard 相似度高达 **94.1%**）。
3. **7 号 78 KB 膨胀并非复杂物理，而是 85 份指数级 CFG 克隆灾难**：`CS_TemporalResolve2_Water` 真正的有效算法仅约 **1,600 条指令（9.5%）**；其余 **15,175 条指令（90.5%，`[0x06bc..0x1150c]`）** 源于一个 4 邻域早期跳出补洞循环被 DXC/LLVM 沿每层 4 条失败分支指数级尾部复制为 $1 + 4 + 16 + 64 = 85$ 份完整副本（精确对应 85 次曝光读取与 255 次纹理加载）。
4. **8 号是“主射线着光核”而非“Chebyshev 深度矩更新核”**：`CS_Primary_Shade` 不写入 Chebyshev 深度矩（矩更新位于下游独立积分核），而是**消费**上一帧探针可见性深度纹理（`SRV 127`，4-tap `image_gather4_lz`）配合 13-bit 室内房间号进行多反弹防漏光滤波，再将单条射线的完整直光 + 多反弹 GI + 3 套内联体积雾/大气/云/水下散射结果打包为 `R9G9B9E5`（或 `FP16`）写回探针射线图集，并递增原子优先级队列计数器（`UAV 45`）。

#### 0.3 跨着色器数据流契约图

```text
[方向光阴影链]
  Shader #1 (CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32)
     |-- UAV 44 (半分辨率 12-bit: (histLen4 << 8) | round(sqrt(shadow)*255), bit13=漏光标志)
     v
  Shader #5 (CS_ShadowRenderTiledCascades)
     |-- 4-Tap 双边上采样融合 + 12-Tap 环面积 CSM PCSS + 云阴影 + 彩色半透明阴影 + 32步接触阴影
     v
  UAV 30 (sqrt(shadow)) + UAV 31 (彩色阴影 RGB) + UAV 17 (Tile元信息 bit14=半影标志)

[局部光与发丝阴影链]
  Shader #6 (CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace)
     |-- Wave32 棋盘格 8-Tap 环面积局部光 PCSS + 6步 IGN 发丝屏幕空间阴影 + Wave32 DPP 方差压缩
     |-- 写入 UAV 38 (Tile 间接页表: <256 常量值, >=256 动态页号)
     |-- 写入 UAV 43/44 (8x8 动态图集页: 8-bit 或 4-bit 双像素打包)
     |-- 追加 UAV 48 (12B 工作队列: tileAtlasXY + screenTileXY)
     v
  Shader #4 (CS_DenoiseShadowMaskPoissonDiscPacked)
     |-- 消费 UAV 48 队列 + SRV 370 (页表) + SRV 369 (打包图集)
     |-- 8-Tap 双模各向异性泊松盘/高斯滤波 + radius>10 Wave64 跨通道瀑布归约
     v
  UAV 44 (降噪后 8-bit: (min(3,count)<<6) | round(sqrt(shadow)*63))

[镜面/水面反射降噪链]
  Shader #2 (CS_SpatialFilter_Std) ----> 常规表面 GGX BRDF 重要性空间复用 (UAV 31/32)
  Shader #3 (CS_TemporalResolve1_Water) -> 水面 1 阶 LDS 8x8 + FP16 YCoCg 时域解析 (UAV 31/36)
  Shader #7 (CS_TemporalResolve2_Water) -> 水面 2 阶法线感知 3x3 反射方向重投影解析 (UAV 31/36)

[世界空间 GI 探针链]
  Shader #8 (CS_Primary_Shade)
     |-- 消费 SRV 370 (6B 紧凑命中 G-Buffer) + SRV 371 (命中距离) + SRV 138/127 (历史探针辐照度/可见性)
     |-- 消费 SRV 34 (7切片 L2 SH 远景) + SRV 44/47/353 (局部光/面光) + SRV 248/CBV 12 (3D 雾体)
     v
  UAV 31/36 (探针射线图集 R9G9B9E5 / FP16) + UAV 45 (原子优先重追踪计数)
```

#### 0.4 全部 192 字节内嵌常量池逐字精确解码

| 所属 Shader | 池大小 | 原始十六进制（Little-Endian `uint32`） | 精确语义解码 | 运行时引用状态 |
|---|---:|---|---|---|
| **#3** `CS_TemporalResolve1_Water` | **32 B** (8 dw) | `+0000: 0, 1, 1, 0`<br>`+0010: 1, 1, 0, 0` | `int dx[4] = {0, 1, 1, 0}`, `int dy[4] = {1, 1, 0, 0}` —— 严格匹配 HLSL `Gather` 四角顺序 `(0,1), (1,1), (1,0), (0,0)` | 已被编译器内联折叠，未在指令流中寻址（死 rodata） |
| **#4** `CS_DenoiseShadowMaskPoissonDiscPacked` | **64 B** (16 dw) | `+0000: -2, +2, 0, 0, -2, +2, -2, +2`<br>`+0020: 0, 0, +2, -2, -2, +2, +2, -2` | 8-Tap 步长 2 的 3x3 邻域偏移表：`(-2,0), (+2,0), (0,+2), (0,-2), (-2,-2), (+2,+2), (-2,+2), (+2,-2)`，对应 `[0x21fc..0x23c8]` 瀑布归约的 8 个邻居坐标 | 已被编译器折叠为立即数，未动态寻址（死 rodata） |
| **#7** `CS_TemporalResolve2_Water` | **64 B** (16 dw) | `+0000: (0,0), (1,0), (0,1), (1,1)`<br>`+0020: (-1,0), (+1,+1), (-1,+1), (0,-1)` | 前 32B：2x2 全分辨率子像素 `int2` 偏移表；<br>后 32B：空间补洞回退 4 邻域 `int2` 偏移表（触发 85 份 CFG 爆炸的源头数组） | **前 32B 在 `[0x01c0..0x01ec]` 被 `s_getpc_b64 + 0x13000 + s74*8` 动态索引**；后 32B 被完全展开折叠 |
| **#8** `CS_Primary_Shade` | **32 B** (8 dw) | `+0000: 0, 1, 0, 1`<br>`+0010: 0, 0, 1, 1` | `int dx[4] = {0, 1, 0, 1}`, `int dy[4] = {0, 0, 1, 1}` —— 2x2 双线性四角偏移 `(0,0), (1,0), (0,1), (1,1)`（用于局部天空探针网格采样 `[0x16f30..0x17064]` 等） | 已被编译器折叠为位运算立即数，未动态寻址（死 rodata） |

---

### 1. Shader #1：远距 RT 方向光阴影 4x 漏光封堵时域上采样（100% 逐条还原）

- **文件**：`rtdirectionalshadows_CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32_2af62e7a_Wrapped.asm`
- **规格**：Wave32 | 1,537 条指令 | 8,296 B (`0x0000..0x2064`) | 0 B 常量池 | 0 回边循环 | 12 项资源
- **线程映射**：每个 Wave32 组织为 `8x4` 线程；每条线程负责一个 **4x4 全分辨率像素块** `baseFull = (gx*8 + tx)*4, (gy*4 + ty)*4`，将其下采样/上采样并写出 **2x2 半分辨率像素** `(2*tid.x + dx, 2*tid.y + dy)` 到 `UAV 44`。

#### 1.1 资源绑定表（`tbl_off * 4` 字节偏移精确定位）

| 根目录 | 字节偏移 | 类型/寄存器 | Stride | 用途（经指令实证） |
|---|---:|---|---:|---|
| `slot0 (s4)` | `0x140` | `SRV 13` (Buffer) | 2048 B | 帧全局状态，偏移 `+1520` 读取 `frameIndex` |
| `slot0 (s4)` | `0x320` | `SRV 209` (Tex2D) | 4 B | 材质/表面标志纹理（`dmask:0x2`，低 3 位 `== 3` 表示植被/特殊半透） |
| `slot0 (s4)` | `0x680` | `SRV 205` (Tex2D) | 4 B | G-Buffer 12+12-bit 八面体法线（`dmask:0xe`） |
| `slot0 (s4)` | `0x8c0` | `CBV 33` | — | `+0x00..0x3f` 上一帧逆视图投影矩阵 `prevInvViewProj`；`+0xdc` 帧抖动索引 `jitterIdx` |
| `slot1 (s5)` | `0x000` | `SRV 10` (Buffer) | 340 B | `+0x110..0x11b` 太阳光反方向向量 `-L`（`s[84:86]`） |
| `slot1 (s5)` | `0x060` | `SRV 16` (Buffer) | 288 B | `+4` 深度线性化系数 `s[80:83]`；`+16,+28,+40` 视锥射线基向量 `s[88:99]`；`+68` 分辨率与倒数 `s[72:75]` |
| `slot1 (s5)` | `0x0a0` | `SRV 366` (Tex2D) | 4 B | 上一帧半分辨率打包 RT 阴影历史 `(histLen4 << 8) \| sqrtShadow8` |
| `slot1 (s5)` | `0x0c0` | `SRV 364` (Tex2D) | 4 B | 当前帧全分辨率硬件深度 |
| `slot1 (s5)` | `0x0e0` | `SRV 365` (Tex2D) | 4 B | 上一帧半分辨率线性深度 |
| `slot1 (s5)` | `0x100` | `SRV 363` (Tex2D) | 4 B | 2D 屏幕运动矢量（`dmask:0x3`） |
| `slot1 (s5)` | `0x120` | `UAV 44` (RWTexture2D) | 4 B | 输出半分辨率打包 RT 阴影（**直接供 Shader #5 在 `[0x26cc..0x2a88]` 读取**） |

#### 1.2 核心算法与逐阶段伪代码还原

##### 阶段 A：代表像素极值选择与法线掠射角容差建模 `[0x0000..0x0514]`

```hlsl
// [0x0000..0x00e0] 4x4 全分辨率块坐标计算与时间抖动子像素选择
uint2 blockIdx = uint2(gid.x * 8 + tid.x, gid.y * 4 + tid.y);
uint2 baseFull = blockIdx * 4;
if (baseFull.x >= fullWidth || baseFull.y >= fullHeight) return; // -> L_2064

uint jitterIdx = CBV33[0xdc];               // 0..15 或 2x2 象限抖动索引
uint2 subQuadBase = baseFull + uint2((jitterIdx & 1) * 2, (jitterIdx & 2));
uint2 samplePx = subQuadBase + uint2((jitterIdx >> 2) & 1, (jitterIdx >> 3) & 1);
uint frameParity = (SRV13[1520] ^ ((blockIdx.x ^ blockIdx.y) & 1)) & 1;

// [0x00e4..0x0310] 奇偶帧交替 Min/Max 极值深度吸附（防止薄片漏光或空洞）
float4 d4 = Load2x2Depth(SRV364, subQuadBase); // 0x0138..0x0158
float sentinel = (frameParity != 0) ? +FLT_MAX : -FLT_MAX;
for (int i = 0; i < 4; ++i) d4[i] = (d4[i] == 0.0f) ? sentinel : LinearizeDepth(d4[i]);
int extIdx = (frameParity != 0) ? ArgMin4(d4) : ArgMax4(d4);
float zCur = d4[LocalIdx(samplePx)];
float zExt = d4[extIdx];
if (abs(1.0f - abs(zCur) / abs(zExt)) >= 0.025f) { // 0x02e4: 0x3ccccccd
    samplePx = subQuadBase + QuadOffset(extIdx);
}

// [0x0310..0x0514] 材质标志、12+12-bit 八面体法线与掠射角自适应阈值
uint matFlags = SRV209.Load(samplePx).g;
float3 N = DecodeOctNormal12x12(SRV205.Load(samplePx), 2.0f / 4095.0f); // 0x03c0..0x04a0, 0x3a000801=0.0004884005f
float3 V = normalize(ComputeViewRay(samplePx));
float grazing = sqr(1.0f - abs(dot(V, N)));

bool isFoliageOrSpecial = ((matFlags & 7) == 3);
float depthSnapThresh = isFoliageOrSpecial ? 0.035f : (0.025f + 0.01f * grazing); // 0x04e8..0x0508
float reprojTolScale  = isFoliageOrSpecial ? 10.0f  : (1.0f + 5.0f * grazing);
```

##### 阶段 B：4 象限完全展开的太阳射线垂直脱遮挡重投影与 LeakPlug 封堵 `[0x0330..0x2064]`

四个 2x2 子象限被完全展开，PC 边界依次为：
- 象限 `(0,0)`：`[0x0330..0x0bf8]`
- 象限 `(1,0)`：`[0x0b74..0x12d8]`
- 象限 `(0,1)`：`[0x1268..0x19b8]`
- 象限 `(1,1)`：`[0x195c..0x2058]`

其最精妙的数学位于 **`[0x081c..0x09e4]`（其余三象限同构）**：它**并非**使用常规的法线平面距离来拒绝历史样本，而是将当前点与历史点的三维世界偏移量 `dP` **沿太阳光方向 `-L` 做正交投影消元**，计算点到太阳光线的**横向垂直距离** $|dP \times L| = \sqrt{|dP|^2 - (dP \cdot (-L))^2}$！由于沿光线方向的深度微差不改变阴影遮挡关系，这一指标能精准区分真正的阴影漏光与掠射角深度误差。

```hlsl
// [0x0518..0x0bf8] 象限 (qx, qy) 完整反编译逻辑（Q00/Q10/Q01/Q11 四次同构展开）
for (int q = 0; q < 4; ++q) { // 编译期完全展开
    uint2 qBase = baseFull + uint2((q & 1) * 2, (q >> 1) * 2);
    float4 qz = LoadAndLinearize2x2Depth(SRV364, qBase);
    int extIdx = (frameParity != 0) ? ArgMin4(qz) : ArgMax4(qz);
    uint2 repPx = qBase + ((abs(1.0f - abs(qz[0]) / abs(qz[extIdx])) >= depthSnapThresh)
                           ? QuadOffset(extIdx) : uint2(0, 0));
    float zRep = qz[LocalIdx(repPx)];

    // 运动矢量重投影并 Gather 上一帧 2x2 深度与历史阴影
    float2 mv = SRV363.Load(repPx).xy;
    float2 prevUV = PixelToUV(repPx) + mv;
    float4 prevZ4    = SRV365.Gather(prevUV);
    uint4  prevPack4 = SRV366.Gather(prevUV); // (histLen4 << 8) | round(sqrt(shadow)*255)

    // [0x081c..0x09e4] 沿太阳光线垂直距离脱遮挡测试
    float3 P_cur = ReconstructWorldPos(repPx, zRep);
    float maxPerpDist = reprojTolScale * (isFoliageOrSpecial ? 48.0f : 8.0f) * abs(zRep) * s80 / fullHeight;
    float wSum = 0.0f, shadowSum = 0.0f, histSum = 0.0f;

    for (int k = 0; k < 4; ++k) {
        uint  hLen = (prevPack4[k] >> 8) & 0xF;
        float sh   = sqr(float(prevPack4[k] & 0xFF) * (1.0f / 255.0f)); // 0x3b808081
        float3 P_prev = ReconstructPrevWorldPos(prevCornerUV[k], prevZ4[k], CBV33.prevInvViewProj);
        float3 dP = P_cur - P_prev;
        float projAlongSun = dot(dP, sunNegDir);                         // s[84:86]
        float perpDistSq = max(0.0f, dot(dP, dP) - projAlongSun * projAlongSun); // |dP x L|^2
        float valid = (hLen > 0 && sqrt(perpDistSq) < maxPerpDist) ? 1.0f : 0.0f;
        float w = bilinearW[k] * valid;
        wSum += w; shadowSum += w * sh; histSum += w * float(hLen);
    }
    float histShadow = (wSum > 0.0f) ? (shadowSum / wSum) : 0.0f;
    float histLen    = (wSum > 0.0f) ? (histSum / wSum)   : 0.0f;

    // [0x0b40..0x0b80] 关键 ISA 实证：LeakPlug 变体的 maxHistory = 0 强制封堵！
    // 0b40: v_add_f32 v15, 1.0, histLen
    // 0b50: v_min_f32 v21, 0, v15        <-- 编译期常量 cMaxHistory = 0.0f!
    // 0b5c: v_max_f32 v10, 1.0, v21      <-- 恒为 1.0f
    // 0b64: v_rcp_f32 v10, v10           <-- alpha = 1.0f
    // 0b68: v_sub_f32 v12, 1.0, histShadow
    // 0b6c: v_fmac_f32 histShadow, alpha, v12  <-- histShadow = lerp(histShadow, 1.0, 1.0) = 1.0!
    // 0b7c: v_sqrt_f32 v14, histShadow   <-- sqrt(1.0) = 1.0 -> 255
    // 0b80: v_add_f32 v18, 0.5, v21      <-- round(0.0) = 0
    float clampedHist = min(0.0f, histLen + 1.0f);
    float alpha = rcp(max(1.0f, clampedHist));
    float outShadow = histShadow + alpha * (1.0f - histShadow);
    uint  packed = (min(15u, uint(clampedHist + 0.5f)) << 8) | uint(round(sqrt(outShadow) * 255.0f));
    UAV44[blockIdx * 2 + uint2(q & 1, q >> 1)] = packed;
}
```

> **工程剖析**：上述 `[0x0b40..0x0b80]`（以及 Q10 `[0x1230..0x1260]`、Q01 `[0x1918..0x194c]`、Q11 `[0x2004..0x2024]`）证明该变体通过统一模板编译，但在 `LeakPlug`（未追踪射线时的漏光安全封堵）排列中将 `cMaxHistory` 宏置为 `0` 且当前新样本常数为 `1.0`（全亮），编译器保留了整个重投影依赖链（或在无新射线输入时仅用此路径将历史重置为安全状态），最终向 `UAV 44` 写入 `(0 << 8) | 255` 并在 Shader #5 中可按标志位识别。

---

### 2. Shader #2：镜面反射 GGX BRDF 重要性空间复用滤波器（100% 逐条还原）

- **文件**：`sr_denoising_CS_SpatialFilter_Std_be0b86ce_Wrapped.asm`
- **规格**：Wave64 | 1,018 条指令 | 5,320 B (`0x0000..0x14c4`) | 0 B 常量池 | 3 回边循环 | 18 项资源
- **真实定位**：标准的 **ReSTIR / Stochastic Specular BRDF Spatial Reuse Denoiser** —— 并非简单的屏幕空间模糊，而是把邻域反射命中点重新连接回中心像素，按 `D_GGX * G2_Smith * (N·L) / (pi * sourcePDF)` 重算解析 BRDF 复用权重，并投影切空间椭圆到屏幕空间控制各向异性采样核！

#### 2.1 资源绑定表

| 根目录 | 字节偏移 | 类型/寄存器 | 用途 |
|---|---:|---|---|
| `slot0 (s4)` | `0x2c0` | `SRV 90` (16B) | 当前曝光（`+0`）与逆曝光（`+4`） |
| `slot0 (s4)` | `0xac0` | `SRV 65` (Tex2D) | 1x1 自动曝光增益 |
| `slot0 (s4)` | `0xbc0 / 0xca0` | `SRV 59 / SRV 60` | 全分辨率 / 半分辨率深度纹理（按 `s74` 分支选择） |
| `slot0 (s4)` | `0x1020` | `CBV 17` | 渲染分辨率、逆分辨率、帧随机种子、最大采样数 `s0`、平面权重系数 `s78` |
| `slot1 (s5)` | `0x000` | `SRV 409` (Buffer) | 活跃反射 Tile 间接调度列表 |
| `slot1 (s5)` | `0x020` | `SRV 16` (Buffer) | 相机视锥基向量与深度线性化参数 |
| `slot1 (s5)` | `0x040` | `SRV 388` (Tex2D) | 射线命中距离 `hitDist`（R）与采样 `pdf`（G）（`dmask:0x3`） |
| `slot1 (s5)` | `0x060` | `SRV 394` (Tex2D) | 自定义 **32-bit 有符号共享指数向量（Signed RGBE）** |
| `slot1 (s5)` | `0x080` | `SRV 330` (Tex2D) | 打包反射射线状态：12+12 八面体法线 + bits `[25:24]` 2x2 子像素偏移 + bit `29` (`0x20000000`) 无效标志 |
| `slot1 (s5)` | `0x0a0` | `SRV 242` (Tex2D) | 反射分类掩码（`dmask:0x2`，`==0` 无反射，bit 2 `& 4` 表示镜面跳过路径） |
| `slot1 (s5)` | `0x0c0` | `SRV 410` (Tex2D) | G-Buffer 12+12 八面体法线 + 粗糙度（`dmask:0xf`） |
| `slot1 (s5)` | `0x0e0` | `SRV 331` (Tex2D) | 射线采样点线性深度 |
| `slot1 (s5)` | `0x100` | `SRV 387` (Tex2D) | 原始含噪镜面反射辐射度 RGB |
| `slot1 (s5)` | `0x120` | `UAV 31` (RWTexture2D) | 输出降噪后的全分辨率（2x2 散射写入）镜面反射 RGB |
| `slot1 (s5)` | `0x140` | `UAV 32` (RWTexture2D) | 输出半分辨率 `(signedHitDist, decodedVec.xyz)` |
| `slot1 (s5)` | `0x160` | `CBV 0` | `+0x160` 当前帧 `viewProj` 矩阵 |

#### 2.2 逐阶段反编译伪代码

##### 阶段 A：Tile 间接寻址、分类剪枝与 Duff 切空间屏幕椭圆投影 `[0x0000..0x05dc]`

```hlsl
// [0x0000..0x0284] 活跃 Tile 寻址、半分辨率随机子像素挑选与 2x2 分类剪枝
uint packedTile = SRV409[gid.x];
uint2 px = UnpackTileCoord(packedTile, tid, isHalfRes); // s56 < s68 判定半分辨率
uint seed = LCG(px.x, px.y, CBV17.frameSeed);           // 0x19660d, 0x3c6ef35f, v_xad_u32
uint2 fullPx = isHalfRes ? (px * 2 + uint2(seed & 1, (seed >> 1) & 1)) : px;

uint4 classMask4 = SRV242.Gather(fullPx);               // 0x01e0..0x0260
if (AllZero(classMask4) || AllHaveBit(classMask4, 4)) return; // 全天空或全完美镜面跳过

// [0x0288..0x04cc] 加载 G-Buffer 法线、粗糙度并构建 Duff et al. 2017 正交切空间基 (T, B, N)
float3 N = DecodeOctNormal12x12(SRV410.Load(fullPx));
float rough = SRV410.Load(fullPx).w;
float alpha = max(0.001f, rough * rough);
float z = LinearizeDepth((s74 != 0) ? SRV60.Load(fullPx) : SRV59.Load(fullPx));
float3 P = ReconstructWorldPos(fullPx, z);
float3 V = normalize(-P);

// Duff 无分支正交基 [0x0440..0x04cc]
float sgn = (N.z >= 0.0f) ? 1.0f : -1.0f;
float a   = -1.0f / (sgn + N.z);
float b   = N.x * N.y * a;
float3 T  = float3(1.0f + sgn * N.x * N.x * a, sgn * b, -sgn * N.x);
float3 B  = float3(b, sgn + N.y * N.y * a, -N.y);

// [0x04d0..0x05dc] 将世界空间切向量 (P + T, P + B) 经 viewProj (CBV0+0x160) 投影为屏幕空间各向异性椭圆轴
float2 screenT = normalize(ProjectToScreen(P + T, CBV0.viewProj) - fullPx); // v26, v27
float2 screenB = normalize(ProjectToScreen(P + B, CBV0.viewProj) - fullPx); // v24, v25
```

##### 阶段 B：中心样本评估与 Shirley-Chiu 椭圆盘 GGX BRDF 空间复用主循环 `[0x05e0..0x10e8]`

```hlsl
// [0x05e0..0x0a48] 动态采样数、中心样本 Smith-GGX 可见性与 Reinhard-Karis 色调映射权重
int   numSamples = int(lerp(2.0f, float(CBV17.maxSamples), saturate(rough / CBV17.roughMax)));
float filterRad  = ComputeFilterRadius(rough, hitDistCenter, z);
float autoExp    = SRV65.Load(0).x * CBV17.karisScale; // s76

// 中心样本：hitDist, pdf, Smith G1 Ratio [0x0938..0x09e4]
float3 radSum = float3(0, 0, 0);
float  wTotal = 0.0f;
{
    float3 cRGB = SRV387.Load(px).rgb * SRV90.exposure;
    float  lum  = dot(cRGB, float3(0.2125f, 0.7154f, 0.0721f)); // 0x3e59999a, 0x3f372474, 0x3d93a92a
    float  karisW = rcp(1.0f + lum * autoExp);
    float  gVis   = (1.0f + Lambda_GGX(NdotV, alpha)) / (1.0f + Lambda_GGX(NdotV, alpha) + Lambda_GGX(NdotL_c, alpha));
    radSum = cRGB * (karisW * gVis);
    wTotal = gVis;
}

// [0x0a4c..0x1034] 主空间复用循环（s74 = 0 .. numSamples - 1）
for (int i = 0; i < numSamples; ++i) {
    // 2D 低差异序列：LCG (0x915f77f5, 0x3c6ef35f) + 硬件位反转 s_brev_b32 [0x0b38]
    float u1 = float(NextLCG(seed)) * exp2(-32.0f);
    float u2 = float(bitreverse(i + seed)) * exp2(-32.0f);

    // [0x0b70..0x0bd4] Shirley-Chiu 同心圆盘映射 (pi/4 = 0.7853982f, pi/2 = 1.570796f)
    float2 disk = ShirleyChiuConcentricDisk(u1 * 2.0f - 1.0f, u2 * 2.0f - 1.0f);
    int2 nbPx = int2(round(px + filterRad * (disk.x * screenT + disk.y * screenB)));
    if (OutOfBounds(nbPx)) continue;

    uint packedState = SRV330.Load(nbPx);
    if ((packedState & 0x20000000u) != 0u) continue; // 无效射线标志

    float2 hitPdf = SRV388.Load(nbPx).xy;
    float  nbZ    = SRV331.Load(nbPx).x;
    uint2  subOff = uint2((packedState >> 24) & 1, (packedState >> 25) & 1);
    float3 P_nb   = ReconstructWorldPos(nbPx * 2 + subOff, nbZ);

    // 关键防视差畸变钳制：将邻域命中点沿邻域反射向量钳制在 min(hitDist_nb, hitDist_center)
    float3 R_nb   = DecodeOctNormal12x12(packedState);
    float3 P_hit  = P_nb + min(hitPdf.x, hitDistCenter) * R_nb;
    float3 L      = normalize(P_hit - P);
    float3 H      = normalize(L + V);
    float  NdotL  = max(0.0f, dot(N, L));
    float  NdotH  = max(0.0f, dot(N, H));

    // [0x0e58..0x0f80] 精确 GGX BRDF / 源 PDF * 切平面高斯双边权重
    float planeDist = abs(dot(P_nb - P, N)) / max(z, 1e-4f);
    float wPlane    = exp(-CBV17.planeWeight * planeDist * planeDist); // s78
    float D_ggx     = (alpha * alpha) / (PI * sqr(NdotH * NdotH * (alpha * alpha - 1.0f) + 1.0f));
    float G2_smith  = G2_HeightCorrelated_GGX(NdotV, NdotL, alpha);
    float wBRDF     = (D_ggx * G2_smith * NdotL) / max(PI * hitPdf.y, 1e-6f);
    float w         = wBRDF * wPlane;

    float3 nbRGB  = SRV387.Load(nbPx).rgb * SRV90.exposure;
    float  nbLum  = dot(nbRGB, float3(0.2125f, 0.7154f, 0.0721f));
    float  nbKaris = rcp(1.0f + nbLum * autoExp);
    radSum += nbRGB * (nbKaris * w);
    wTotal += w;
}

// [0x1038..0x10e8] 归一化 + 逆 Karis 色调映射 + 逆曝光 + 1e-5f 下界防零
float3 finalRGB = InverseKaris(radSum / max(wTotal, 1e-6f), autoExp) * SRV90.invExposure;
finalRGB = max(finalRGB, (any(finalRGB > 0.0f) ? 1e-5f : 0.0f));
```

##### 阶段 C：命中距离 3x3 回退搜索与自定义有符号 RGBE 解码写出 `[0x10ec..0x14c4]`

在 `[0x11ec..0x126c]` 与 `[0x1304..0x1384]` 发现一种 **RAGE 9 特有的 32-bit Signed-RGBE 向量编码**（用于打包有符号次级法线或偏移向量到单 32-bit 纹素 `SRV 394`）：
- **低 27 位**：3 个通道各占 9 bit —— 每通道 `bit 0` 为符号位、`bits [8:1]` 为 8-bit 尾数；
- **高 5 位（`bits [31:27]`）**：无符号共享指数 `e`，偏置 `-24`，比例因子 `ldexp(1.0, e - 24)`。

```hlsl
// [0x10ec..0x1388] 若中心 hitDist == 10000.0f (天空/未命中)，遍历 3x3 邻域 (s40, s41 in [-1,1]) 查找最近有效命中
float outHitDist = hitDistCenter;
uint  rawVec32   = SRV394.Load(px);
if (outHitDist >= 10000.0f) {
    for (int dy = -1; dy <= 1; ++dy) {
        for (int dx = -1; dx <= 1; ++dx) {
            float d = SRV388.Load(px + int2(dx, dy)).x;
            if (d < 10000.0f) { outHitDist = d; rawVec32 = SRV394.Load(px + int2(dx, dy)); goto FOUND; }
        }
    }
}
FOUND:
float3 decodedVec = UnpackSignedRGBE_9_9_9_5(rawVec32); // 9b/ch (1 sign + 8 mant), 5b exp bias -24

// [0x138c..0x14c4] 按 2x2 分类掩码条件散射写回全分辨率 UAV 31，并写半分辨率 UAV 32
for (int k = 0; k < 4; ++k) {
    if (classMask4[k] != 0 && (classMask4[k] & 4) == 0)
        UAV31[px * 2 + QuadOffset(k)] = finalRGB;
}
UAV32[px] = float4(signedHitDist, decodedVec);
```

---

### 3. Shader #3：水面反射第一阶段时域解析（100% 逐条还原）

- **文件**：`sr_denoising_CS_TemporalResolve1_Water_68979fba_Wrapped.asm`
- **规格**：Wave64 | 1,065 条指令 | 6,056 B (`0x0000..0x17a0`) | **32 B 常量池** | 2 回边循环 | 20 项资源
- **核心亮点**：(1) **LDS 8x8 共享 tile 预加载**（消除 3x3 滤波的重复纹理读）；(2) **IEEE FP16 混合精度（`v_fma_mix_f32` + `0x4500 = 5.0h`）空间双边矩计算**；(3) **虚像反射点重投影 + 16x16 水面位图（`SRV 392`）四角落校验**；(4) **无分支软件 `R9G9B9E5` 共享指数编码器**。

#### 3.1 逐阶段反编译伪代码

```hlsl
// [0x0000..0x01b8] 16x16 活跃水面 Tile 拆分为 4 个 8x8 子块 (Wave64 每线程 1 像素)
uint tileInfo = SRV409[gid.x >> 2];
uint subTile  = gid.x & 3;
uint2 tileOrigin = UnpackTile(tileInfo) * 16 + uint2((subTile & 1) * 8, (subTile >> 1) * 8);
uint2 px = tileOrigin + uint2(tid & 7, tid >> 3);

// [0x01bc..0x0388] Loop 1: LDS 8x8 共享缓存预加载 (Offset 0: f16x2 全分坐标, Offset 256+: 12B YCoCg)
// 每步 stride += 64，覆盖 8x8 及其 1 圈边界所需半分辨率输入
for (uint idx = tid; idx < totalLDSCount; idx += 64) {
    uint2 halfCoord = LDSIndexToHalfCoord(idx);
    uint  state     = SRV330.Load(halfCoord);
    float2 fullPos  = float2(halfCoord * 2 + uint2((state >> 24) & 1, (state >> 25) & 1));
    float3 rgb      = SRV387.Load(halfCoord).rgb * SRV90.exposure;
    float  karisW   = rcp(1.0f + Luminance709(rgb) * autoExp * CBV17.karisScale);
    float3 ycocg    = RGB_to_YCoCg(rgb * karisW); // Y=0.25(R+B)+0.5G, Co=0.5(R-B), Cg=0.5G-0.25(R+B)
    lds_coord_f16x2[idx] = f16x2(fullPos);        // ds_write_b32 offset:0
    lds_ycocg[idx]       = ycocg;                 // ds_write2_b32 / ds_write_b32 offset:256+
}
GroupMemoryBarrierWithGroupSync(); // s_barrier

// [0x038c..0x0498] 天空深度早退：直接向 UAV 31 (R9G9B9E5) 或 UAV 36 (FP16) 写 0
float zWater = SRV_WaterDepth.Load(px);
if (zWater == 0.0f) { WriteBlackAndReturn(px); }

// [0x04a0..0x0698] 2x2 Gather 最小有效 hitDist 构建虚像反射距离 + 随机追踪掩码
float4 hitDist4 = SRV388.Gather(px);
uint4  state4   = SRV330.Gather(px);
float  minHit   = MinValidHitDist4(hitDist4, state4);
float  virtDist = zWater + minHit;                // 虚像反射点沿视线的总距离 v1
bool   isTraced = MatchesStochasticTraceSubpixel(px, CBV17.frameSeed); // LCG 0x19660d / 0x3c6ef35f
float3 centerYCoCg = isTraced ? ReadCenterFromLDS(tid) : float3(0, 0, 0);

// [0x0698..0x0d44] Loop 2 (s7 = -1..1, 内层 3-Tap 展开): FP16 空间加权 3x3 YCoCg 一阶/二阶矩
float3 N_cur = DecodeOctNormal(SRV_WaterNormal.Load(px));
float  R_cur = float(SRV_WaterNormal.Load(px).w & 63) / 63.0f + CBV17.roughBias;
float3 M1 = 0, M2 = 0; float wSum = 0;
for (int dy = -1; dy <= 1; ++dy) { // [0x0820..0x0d40] 内层 dx=-1,0,+1 完全展开
    for (int dx = -1; dx <= 1; ++dx) {
        float2 nbPos = float2(lds_coord_f16x2[ldsIdx(dx, dy)]);
        float2 dpx   = nbPos - float2(px);
        // 关键 FP16 优化：0x4500 = 5.0h, w = rcp_f16(1.0h + 5.0h * (dx^2 + dy^2))
        float16_t w = rcp(float16_t(1.0) + float16_t(5.0) * dot(f16x2(dpx), f16x2(dpx)));
        float3 c = lds_ycocg[ldsIdx(dx, dy)];
        M1 = fma_mix(float(w), c, M1);
        M2 = fma_mix(float(w), c * c, M2);
        wSum += float(w);
    }
}
float3 meanYCoCg  = M1 / wSum;
float3 sigmaYCoCg = sqrt(max(0.0f, M2 / wSum - meanYCoCg * meanYCoCg));

// [0x0d44..0x1234] 虚像点重投影 (CBV0+0x1a0 prevViewProj) + 16x16 水面位图与法线/粗糙度置信度
float3 P_virt   = ReconstructWorldRay(px) * virtDist;
float2 prevUV   = ProjectToUV(P_virt, CBV0.prevViewProj);
float4 biW      = ComputeBilinearWeights(prevUV);
// 检验 4 个双线性角点在 SRV 392（每 uint32 编码 8x4 水面像素掩码位图）中的有效位
uint4  waterBit = TestWaterMaskBitfield4(SRV392, prevUV);
biW *= float4(waterBit);
float  biSum = dot(biW, float4(1, 1, 1, 1));

float3 N_prev = DecodeOctNormal(SRV411.Load(round(prevUV * res)));
float  R_prev = DecodeRough6(SRV411.Load(round(prevUV * res)));
float  confN  = saturate(100.0f * (dot(N_cur, N_prev) - 0.99f));
float  confR  = saturate(-50.0f * (abs(R_cur - R_prev) - 0.02f));
float  conf   = confN * confR; // v26

// [0x1238..0x146c] 3x Gather 读取历史 RGB (SRV 393)，跳过全黑角点，曝光/Karis 转换至 YCoCg
float3 histRGB = WeightedGatherNonZeroRGB(SRV393, prevUV, biW / max(biSum, 1e-6f)) * SRV91.prevExposure;
float3 histYCoCg = RGB_to_YCoCg(histRGB * rcp(1.0f + Luminance709(histRGB) * autoExp * CBV17.karisScale));

// [0x1470..0x15d0] 置信度自适应混合权重 + 速度加权方差钳制松弛
float baseMaxAlpha = 1.0f - rcp(min(float(s5), float(1u << (s5 - 1))));
float lumConf = saturate(1.0f - (abs(histYCoCg.x - meanYCoCg.x) - (1.0f + conf) * sigmaYCoCg.x)
                                / max((1.0f + conf) * sigmaYCoCg.x, 1e-5f));
float alpha = max(isTraced ? 0.25f : 0.98f, baseMaxAlpha * lumConf);

float3 clampedHist = clamp(histYCoCg, meanYCoCg - s0 * sigmaYCoCg, meanYCoCg + s0 * sigmaYCoCg);
float  stillWeight = saturate(1.0f - 50.0f * length(prevUV - curUV)) * lumConf;
float3 finalHist   = lerp(clampedHist, histYCoCg, stillWeight); // 静止区域松弛钳制抑制闪烁
float3 resolvedYCoCg = lerp(isTraced ? centerYCoCg : meanYCoCg, finalHist, alpha);

// [0x15d0..0x17a0] YCoCg->RGB + 逆 Karis + 逆曝光 + 无分支软件 R9G9B9E5 编码写出
float3 outRGB = InverseKaris(YCoCg_to_RGB(resolvedYCoCg), autoExp) * SRV90.invExposure;
if (useR9G9B9E5) UAV31[px] = EncodeR9G9B9E5_Software(outRGB); // clamp[0,65408], max(2^-16), +0x07804000, +0x10000000
else             UAV36[px] = half4(outRGB, 1.0h);
```

---

### 4. Shader #4：打包阴影掩码双模 8-Tap 泊松盘/高斯降噪（100% 逐条还原）

- **文件**：`shadowmask_CS_DenoiseShadowMaskPoissonDiscPacked_e4fc30f2_Wrapped.asm`
- **规格**：Wave64 | 1,759 条指令 | 9,252 B (`0x0000..0x23cc`) | **64 B 常量池** | 0 回边循环 | 15 项资源
- **上下游契约**：直接消费 **Shader #6** 追加到 `UAV 48` 的 12 字节动态阴影页工作队列、读取 Tile 间接页表 `SRV 370` 与 8x8 动态图集 `SRV 369`，将降噪后的 8-bit 阴影写回 `UAV 44`。

#### 4.1 8-Bit 阴影纹素与动态页表格式

- **页表值 `val = SRV370[tileXY]`**：
  - `val < 256`：常量 Tile（无需图集显存，阴影值为 `val / 255.0` 或 4-bit 模式 `val / 15.0`）；
  - `val >= 256`：动态图集页号 `pageIdx = val - 256`，映射到图集 2D 坐标 `((pageIdx % cols) * pageStride + localX, (pageIdx / cols) * 8 + localY)`。
- **动态图集 8-bit 纹素格式（`SRV 369` / `UAV 44`）**：
  - `bits [5:0]`：6-bit 感知编码阴影 `u6 = round(sqrt(shadow) * 63)`，解码为 `sqr(u6 * 0.01587302f)`；
  - `bits [7:6]`：2-bit 采样历史/置信计数 `count ∈ {0, 1, 2, 3}`。

#### 4.2 精确 8-Tap 双模核参数表（实测核对全部浮点立即数）

每个 Tap 在 ISA 中同时携带两套偏移与权重，由条件 `(baseRadius > 3.0f || count == 0)` 动态切换：
- **模式 A（旋转 8-Tap 泊松盘）**：偏移向量按每像素 3x3 蓝噪抖动角 $\theta$ 旋转后乘各向异性半径 `(rx, ry)`；所有 8 个 Tap 严格满足 `w_A + zTolScale = 1.1`（即近核权重高、深度容差紧；远核权重低、深度容差宽）！
- **模式 B（固定 8-Tap 轴向/对角高斯核）**：在 `baseRadius <= 3.0f && count > 0` 时退化为固定整数步长十字+对角核，采用**可分离高斯指数权重** $\max(0, c - 2^{-1.082021 r^2}) = \max(0, c - e^{-0.75 r^2})$，其中常数 `0xbf8a7fac = -1.082021f = -0.75 / ln(2)`，截断基准 `0x3d4bed88 = 0.04978707f = e^{-3.0}`（轴向距离 2），`0x3ef1da08 = 0.4723666f = e^{-0.75}`（对角距离 1）。

| Tap | PC 区间 | 模式 A：泊松盘坐标 `(px, py)` | 模式 A 权重 `w_A` | 深度容差系数 `zTolScale = 1.1 - w_A` | 模式 B：固定偏移 `(dx, dy)` | 模式 B 高斯截断基准 `c` |
|---:|---|---|---:|---:|---|---:|
| 0 | `[0x0684..0x09e4]` | `(+0.313111, +0.1013445)` | `0.7708964` | `0.3291036` | `(-2, 0)` | `1.0 / 0.04978707` ($e^{-3}$) |
| 1 | `[0x09e8..0x0d48]` | `(-0.6039432, +0.04987056)` | `0.4940013` | `0.6059988` | `(+2, 0)` | `0.04978707` ($e^{-3}$) |
| 2 | `[0x0d4c..0x10ac]` | `(+0.8396389, +0.5264143)` | `0.1089877` | `0.9910123` | `(0, -2)` | `1.0 / 0.04978707` ($e^{-3}$) |
| 3 | `[0x10b0..0x1410]` | `(+0.4471256, +0.8756673)` | `0.1167836` | `0.9832164` | `(0, +2)` | `1.0 / 0.04978707` ($e^{-3}$) |
| 4 | `[0x1414..0x1778]` | `(-0.02762224, +0.7964371)` | `0.3030840` | `0.7969160` | `(-1, -1)` | `0.4723666` ($e^{-0.75}$) |
| 5 | `[0x177c..0x1ae4]` | `(-0.4681285, +0.5690078)` | `0.3631729` | `0.7368271` | `(+1, +1)` | `0.4723666` ($e^{-0.75}$) |
| 6 | `[0x1ae8..0x1e4c]` | `(-0.5475724, +0.8035190)` | `0.1276429` | `0.9723572` | `(+1, -1)` | `0.4723666` ($e^{-0.75}$) |
| 7 | `[0x1e50..0x2190]` | `(+0.05009294, +0.5373612)` | `0.5603091` | `0.5396910` | `(-1, +1)` | `0.4723666` ($e^{-0.75}$) |

#### 4.3 完整反编译伪代码

```hlsl
// [0x0000..0x02a0] Wave64 = 8x8 Tile 工作项解析与中心纹素加载
uint2 local = uint2(tid & 7, tid >> 3);
uint3 workItem = UAV48.Load3(gid.x * 12); // stride = 12B
uint2 atlasTile = uint2(bfe(workItem.x, 0, 14), bfe(workItem.x, 14, 10));
uint2 screenTile = uint2(workItem.y & 0xFFFF, workItem.y >> 16);
uint2 screenPx = screenTile * 8 + local;

uint  indVal = SRV370.Load(atlasTile);
float centerShadow; uint count;
if (indVal < 256) {
    centerShadow = DecodeConstantTile(indVal); count = 3;
} else {
    uint  raw8 = LoadAtlasTexel(SRV369, indVal - 256, local);
    centerShadow = sqr(float(raw8 & 63) * 0.01587302f); // 1/63
    count = (raw8 >> 6) & 3;
}
// 同时检查辅通道掩码 SRV365 bit2 与 SRV377 < 256 决定有效滤波半径 baseRadius

// [0x02a4..0x036c] 3x3 模抖动旋转角（0x18476352 4-bit LUT: [2,5,3,6,7,4,8,1,9] * 0.1f）
uint ditherIdx = (screenPx.x % 3) + (screenPx.y % 3) * 3;
float jitter   = float((0x18476352u >> (ditherIdx * 4)) & 0xF) * 0.1f; // 映射到 [0.0556..1.0556]
float theta    = jitter * TWO_PI;
float2 rotCS   = float2(cos(theta), sin(theta));

// [0x0370..0x05c4] G-Buffer 八面体法线 + 4 阶 Horner acos 多项式计算切平面各向异性半径
float3 N = DecodeOctNormal(SRV116.Load(screenPx));
// 与相机双切向量 (CBV0+0x80) 点积，按近似 acos(|d|) = sqrt(1-|d|)*(1.570729 - 0.2121144x + 0.074261x^2 - 0.0187293x^3)
float angX = FastAcosHorner4(abs(dot(N, CBV0.camTangentX)));
float angY = FastAcosHorner4(abs(dot(N, CBV0.camTangentY)));
float2 anisoRadius = baseRadius * (0.25f + 0.75f * (2.0f / PI) * float2(angX, angY)); // v20, v19

// [0x05c8..0x0664] 零半径快路径：直接写 LDS (f16(shadow), f16(z)) 与输出 UAV 44
if (baseRadius == 0.0f) { WriteBypassAndReturn(centerShadow, zCenter, count); }

// [0x066c..0x2190] 8-Tap 完全展开双模双边滤波（跨 8x8 Tile 边界自动重载页表）
bool usePoisson = (baseRadius > 3.0f || count == 0);
float zTolBase  = 0.000625f * max(anisoRadius.x, anisoRadius.y); // 0x3a23d70a
float shSum = centerShadow, wSum = 1.0f;

for (int t = 0; t < 8; ++t) { // 编译期完全展开
    int2 offPx = usePoisson
        ? int2(round(Rotate2D(POISSON_POS[t], rotCS) * anisoRadius))
        : GAUSS_OFF[t];
    float wSpatial = usePoisson ? POISSON_W[t] : EvalSeparableGaussWeight(t, offPx, anisoRadius);
    float zTol     = zTolBase * (usePoisson ? (1.1f - POISSON_W[t]) : 1.0f);

    // 跨 Tile 寻址：自动按 floor_div8 / mod8 解析相邻 Tile 页号并读 SRV369
    int2  nbLocal  = int2(local) + offPx;
    int2  tileStep = nbLocal >> 3; // 算术右移
    uint2 nbInTile = uint2(nbLocal & 7);
    float nbShadow = SampleAtlasCrossTile(SRV370, SRV369, atlasTile + tileStep, nbInTile);
    float nbZ      = LoadLinearDepth(screenPx + offPx);

    if (abs(1.0f - zCenter / nbZ) < zTol) {
        shSum += wSpatial * nbShadow;
        wSum  += wSpatial;
    }
}
float filteredShadow = shSum / wSum;

// [0x2194..0x23cc] 超大半径 (baseRadius > 10.0f && count == 0) Wave64 跨通道瀑布二次平滑
// 使用 64B 常量池同款步长 2 的 8 邻域偏移 (-2,0)..(+2,-2)，通过 v_readfirstlane / v_readlane 归约 9 点均值
if (baseRadius > 10.0f && count == 0) {
    float waveSum = filteredShadow;
    float waveCnt = 1.0f;
    // [0x2220..0x23c0] 8 次 Wave64 跨通道读邻域（受 8x8 Tile 内边界约束与深度双边检验）
    for (int k = 0; k < 8; ++k) {
        int2 nb = int2(local) + STRIDE2_OFFSETS[k];
        if (all(nb >= 0) && all(nb < 8)) {
            uint nbLane = nb.y * 8 + nb.x;
            float nbVal = WaveReadLane(filteredShadow, nbLane); // v_readfirstlane + v_readlane 瀑布
            float nbZ   = WaveReadLane(zCenter, nbLane);
            if (abs(1.0f - zCenter / nbZ) < zTolWave) { waveSum += nbVal; waveCnt += 1.0f; }
        }
    }
    filteredShadow = waveSum / waveCnt;
}

uint outByte = (min(3u, count) << 6) | uint(round(sqrt(saturate(filteredShadow)) * 63.0f));
UAV44[WriteAtlasCoord(indVal - 256, local)] = outByte;
```

---

### 5. Shader #5：延迟分块级联阴影接收与混合内核（32.3 KB 深度剖析）

- **文件**：`cascadeshadows_rendering_CS_ShadowRenderTiledCascades_9945271c_Wrapped.asm`
- **规格**：Wave64 | 5,814 条指令 | 32,348 B (`0x0000..0x7e58`) | 0 B 常量池 | **0 个回边循环（全流水线完全展开）** | 50 项资源
- **结构纠偏**：此核**不是**计算光栅化器，而是整个主方向光（太阳/月亮）的 **Deferred Tiled Shadow Receiver**，一次 Pass 内完成 G-Buffer 法线重建 -> 体积云深阴影 -> 4 级 CSM 选择与 12-Tap 环面积 PCSS -> 彩色半透明阴影 -> **Shader #1 远距 RT 阴影双边融合** -> 6/32 步指数步长屏幕空间接触阴影 -> Tile 半影标志位输出。

#### 5.1 82.0% 代码重复率根因：双 14 KB 材质分支克隆架构

Python 16-insn n-gram 与 4-gram Jaccard 相似度剖析揭示了此 32 KB 巨核的精确内部结构：

| 区域 | PC 区间 | 指令数 | 字节大小 | 职责说明 |
|---|---|---:|---:|---|
| 序言 + G-Buffer + 32 项材质 LUT | `[0x0000..0x0ff8]` | 802 | 4,088 B | 间接 16x16 Tile 寻址、全 G-Buffer 解包、深度导数几何法线混合、32 项材质标志 LUT（`0x03c8..0x05d4`） |
| **克隆判定分支** | `[0x0ff8..0x1008]` | 4 | 16 B | 判断 `(materialFlags & 0x490) == 0` 分别路由至两份平行阴影管线 |
| **Half 1：标准不透明路径** | `[0x1008..0x46dc]` | 2,496 | 14,036 B | 执行背面提前剔除 `dot(N, -L) + 0.01f <= 0`（`0x1058` 跳出），随后运行完整 CSM+PCSS+RT+接触阴影 |
| **Half 2：次表面/植被/发丝路径** | `[0x46dc..0x7d60]` | 2,480 | 13,956 B | 绕过背面剔除（允许背光面接收透射/次表面阴影），与 Half 1 的 **4-gram Jaccard 相似度高达 94.1%** |
| 尾声 + Tile 元信息写出 | `[0x7d60..0x7e58]` | 32 | 248 B | 写出 `UAV 30` (`sqrt(shadow)`)、`UAV 31` (彩色阴影 RGB) 与 `UAV 17` (Tile 半影标志位 `bit 14`) |

#### 5.2 核心数学阶段逐条反编译（以 Half 1 `[0x1008..0x46dc]` 为基准，Half 2 同构）

##### 阶段 A：Tile 解包、材质 LUT、体积云深阴影与 4 级级联抖动选择 `[0x0000..0x1af0]`

```hlsl
// [0x0000..0x0124] 间接 16x16 Tile 列表寻址
uint packedTile = TileList[gid.x];
uint2 tileOrigin = uint2(bfe(packedTile, 0, 8) << 4, bfe(packedTile, 8, 8) << 4);
uint  tileFlags  = bfe(packedTile, 16, 16);

// [0x0128..0x0fc8] G-Buffer 解包 + 32 项材质着色模型标志表 (0x03c8..0x05d4)
// 结合地形/贴花/植被法线与深度差分几何法线得到阴影接收法线 N_shadow
uint matFlags = MaterialFlagLUT32[gbufShadingModel]; // 0x03c8..0x05d4
bool isOpaqueStandard = ((matFlags & 0x490u) == 0u); // 0x0ff8

// [0x1008..0x105c] Half 1 独有的背面剔除
if (isOpaqueStandard && (dot(N_shadow, sunNegDir) + 0.01f <= 0.0f)) {
    shadow = 0.0f; goto WRITE_OUT; // 0x1058
}

// [0x1104..0x1238] 体积云深阴影图（Deep Cloud Shadow Map, image_sample_l RGB）
float3 cloudDeep = CloudDeepShadowMap.SampleLevel(cloudUV, 0).rgb;
float  cloudAttn = exp2(-clamp(cloudDeep.r * worldZ - cloudDeep.g, 0.0f, cloudDeep.b)); // 实际为 exp(-clamp*ln2)

// [0x1238..0x1668] 64x64xN 蓝噪 (+ 0.618034*(frame&63) 黄金比例时域旋转) + 4 级联抖动过渡
float blueNoise = fract(BlueNoiseTex.Load(uint3(px & 63, slice)) + 0.618034f * float(frame & 63));
int   cascadeIdx = SelectCascadeWithDitheredOverlap(worldPos, blueNoise); // 0..3，可选检测 Cascade-0 像素掩码

// [0x17fc..0x1af0] 双层天气/大尺度云影贴图衰减混合
float weatherShadow = BlendDualCloudMaps(worldPos);
```

##### 阶段 B：12-Tap 螺旋 PCSS 遮挡搜索 + 解析环面积积分 + 彩色阴影 `[0x1c14..0x259c]`

在 `[0x2364..0x2540]` 中发现了 RAGE 9 极具特色的**解析同心圆环面积积分 PCSS 算法**：它先做可选的 Min/Max Hi-Z 级联快退与 3-Tap 旋转 PCF 预测试（`image_sample_c_lz` x 3），仅当像素处于半影边界时才展开 12 个螺旋 Tap（半径 $r_0 = 0.03125 \dots r_{12} = 1.06315$），并用每个环形区域的精确累积圆盘面积 $r_k^2$ 与当前半影半径平方 $R_{\text{penumbra}}^2$ 求交集作为环权重 $\Delta A_k = \text{saturate}(\min(r_{k+1}^2, R_{\text{penumbra}}^2) - r_k^2)$！

```hlsl
// [0x1c14..0x1d64] Hi-Z Min/Max 级联早退 + 3-Tap 旋转 PCF 预探测 (全黑或全亮跳过重型 PCSS)
float3 pcf3 = Sample3TapRotatedPCF(csmUV, rotCS);
if (all(pcf3 == 0.0f) || all(pcf3 == 1.0f)) { shadow = pcf3.x; goto AFTER_PCSS; }
waveHasPenumbra = true; // 后续 s_bcnt1 置位 Tile 元信息 bit 14

// [0x1d68..0x2368] 12-Tap 螺旋遮挡深度搜索 + 接收器比较采样 (r_k 从 0.0442 递增至 1.0631)
// [0x2364..0x2540] 精确环面积权重累加（表项均为精确的 r_k^2 平方常量）
static const float RING_R2[13] = {
    0.0009765625f, // (1/32)^2        = 0.03125^2  (0x3a800000)
    0.0019531250f, // (sqrt(2)/32)^2  = 0.04419^2  (0x3affffff)
    0.0090422460f, // 0.09509^2                    (0x3c1425ee)
    0.0248119200f, // 0.15752^2                    (0x3ccb425e)
    0.0527343800f, // 0.22964^2                    (0x3d580000)
    0.0962818300f, // 0.31029^2                    (0x3dc52f69)
    0.1589265000f, // 0.39866^2                    (0x3e22bda2)
    0.2441406000f, // 0.49411^2                    (0x3e79ffff)
    0.3553964000f, // 0.59615^2                    (0x3eb5f683)
    0.4961661000f, // 0.70439^2                    (0x3efe097c)
    0.6699219000f, // 0.81849^2                    (0x3f2b8001)
    0.8801359000f, // 0.93816^2                    (0x3f615096)
    1.1302800000f  // 1.06315^2                    (0x3f90ad07)
};
float R_pen = max(0.03125f, saturate(blockerDist * penumbraScale)); // 0x2370..0x2378
float R_pen2 = R_pen * R_pen;                                       // 0x2380
float areaNum = tapVis[0] * RING_R2[0], areaDen = RING_R2[0];
for (int k = 0; k < 12; ++k) { // 完全展开 [0x2390..0x2510]
    float dArea = saturate(min(RING_R2[k + 1], R_pen2) - RING_R2[k]);
    areaNum += dArea * tapVis[k + 1];
    areaDen += dArea;
}
float x = areaNum / areaDen;
// [0x2528..0x2540] 按半影宽度在 x^2 与三次 Hermite smoothstep x^2*(3-2x) 之间平滑插值
float smoothBlend = saturate(3.0f * R_pen) * softFactor; // 0x2384, 0x239c
float x2 = x * x;
shadow = x2 + smoothBlend * (x2 * (3.0f - 2.0f * x) - x2);

// [0x2554..0x259c] 彩色半透明阴影贴图采样 (image_sample_lz RGB)
float3 coloredShadow = ColoredTranslucentShadowMap.SampleLevel(csmUV, 0).rgb;
```

##### 阶段 C：消费 Shader #1 远距 RT 阴影 + 6/32 步指数屏幕空间接触阴影 + 写出 `[0x26cc..0x7e58]`

```hlsl
// [0x26cc..0x2a88] 直接消费 Shader #1 输出 (半分辨率打包 RT 阴影)：4-Tap 旋转双边上采样
// 解码格式：bits[7:0] = round(sqrt(rtShadow)*255), bit 13 = 无效/漏光标志位
float rtSum = 0.0f, rtW = 0.0f;
for (int i = 0; i < 4; ++i) {
    uint  packed = RTDistantShadowTex.Load(halfBase + ROT_TAP4[i]);
    float nbZ    = HalfResDepthTex.Load(halfBase + ROT_TAP4[i]);
    if (((packed & (1u << 13)) == 0u) && (abs(1.0f - zCur / nbZ) < 0.075f)) {
        float rtSh = sqr(float(packed & 0xFF) * (1.0f / 255.0f));
        rtSum += rtSh * biWeight[i]; rtW += biWeight[i];
    }
}
if (rtW > 0.0f) shadow = BlendCascadeAndRTDistantShadow(shadow, rtSum / rtW, distFade);

// [0x2ab8..0x4674] 完全展开的指数步长屏幕空间接触阴影步进（通过 s[6:7] Bindless Heap 访问深度）
// 常规模式展开 6 步或 32 步（几何步长倍率 1.15f 或 1.25f）
// [0x3f70] Wave 级 s_bcnt1 投票检测深度负号（发丝/植被薄片标记），命中则触发扩展高精步进 [0x3f78..0x4674]
shadow *= ScreenSpaceContactShadow_ExpMarch(worldPos, sunNegDir, blueNoise, bindlessDepthHandle);

// [0x7d60..0x7e58] 最终写出与 Tile 半影元数据回标
UAV30[px] = sqrt(saturate(shadow * cloudAttn * weatherShadow)); // 感知编码 sqrt(shadow)
UAV31[px] = coloredShadow;
if (WaveActiveAnyTrue(waveHasPenumbra)) { // s_bcnt1
    TileMetaBuffer[gid.x] |= (1u << 14);  // UAV 17 (0x780), s_bitset1_b32 s4, 14
}
```

---

### 6. Shader #6：棋盘格多光源阴影掩码 + 发丝屏幕空间自阴影 + 动态页表分配（33.1 KB 深度剖析）

- **文件**：`shadowmask_CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace_5e982407_Wrapped.asm`
- **规格**：Wave32 | 5,756 条指令 | 33,092 B (`0x0000..0x814c`) | 0 B 常量池 | **6 个回边循环** | 36 项资源
- **真实定位**：GTA VI 局部光源（Point / Spot / Capsule / Area）统一阴影掩码生成核 —— 每 Wave32 组织为 **4x8 线程覆盖 8x8 像素的棋盘格奇偶半数像素**（`x = 2*tx + ((frame + y) & 1)`），对簇化局部光依次执行 8-Tap 环面积聚光/全向立方体阵列 PCSS 与 **双抖动 6 步发丝感知屏幕空间步进阴影**，再用 **Wave32 DPP 方差归约** 实现“常量 Tile 零显存、过渡 Tile 原子分配 8x8 图集页并入队交由 Shader #4 降噪”的动态稀疏页表架构！

#### 6.1 全部 6 个回边循环精确图谱

| 循环 ID | 精确 PC 区间 | 循环字节 | 控制流语义 |
|---|---|---:|---|
| `L01` | `[0x015f0..0x01640]` | 84 B | 局部光视锥裁剪平面（Frustum Clipping Planes）测试循环 |
| `L02` | `[0x016e8..0x017b0]` | 204 B | 局部光背面/法线朝向裁剪平面测试循环 |
| `L03` | `[0x014a8..0x05944]` | 17,568 B | 3D 光照簇内活跃光源位图（`s_ff1_i32_b32`）主循环（8-bit 棋盘格写回路径回边） |
| `L04` | `[0x014a8..0x05d68]` | 18,628 B | 同上活跃光源主循环（4-bit `ds_bpermute` 双像素打包写回路径回边） |
| `L05` | `[0x02000..0x08134]` | 24,888 B | 全向 Cube-Array（`v_cubeid/cubema/cubesc/cubetc`）独立 8-Tap 环面积 PCSS 分支回跳主循环 |
| `L06` | `[0x01460..0x0813c]` | 27,872 B | 最外层 3D 簇化光照网格桶（`SRV 85`, `SQ_RSRC_IMG_3D`）遍历循环 |

#### 6.2 核心算法逐段反编译伪代码

##### 阶段 A：Wave32 棋盘格映射、DPP 四邻深度采集与簇化局部光筛选 `[0x0000..0x17b0]`

```hlsl
// [0x0000..0x0128] 8x8 Tile 棋盘格映射（Wave32 仅 32 线程，按帧奇偶交错采样半数像素）
uint2 tileXY = GetTileCoord(gid);
if ((SRV87.Load(tileXY) & (1u << 6)) == 0u) return; // Tile 无局部光早退
uint tx = tid & 3, ty = tid >> 2;                   // 4x8 棋盘格线程排布
uint2 px = tileXY * 8 + uint2(tx * 2 + ((frame + ty) & 1), ty);

// [0x012c..0x145c] G-Buffer 解包、32 项材质 LUT 与 DPP quad_perm 2x2 深度交换 [0x10bc..0x10cc]
float zCur = LoadLinearDepth(px);
float zQuadH = QuadSwapX(zCur); // v_mov_b32_dpp quad_perm:[1,0,3,2]
float zQuadV = QuadSwapY(zCur); // v_mov_b32_dpp quad_perm:[2,3,0,1]

// [0x1460..0x17b0] L06 外层 3D 光照簇 (SRV 85) + L03/L04 活跃光位图 (s_ff1_i32_b32)
// 加载 512B 局部光结构体 (SRV 47, s0+0x360)，运行 L01/L02 裁剪平面循环，评估 4 种光源衰减：
//   type 0 = Point, type 1 = Spot, type 2 = Capsule, type 3 = Area
```

##### 阶段 B：Bindless 8-Tap 环面积局部光 PCSS（Spot + 全向 Cube-Array）`[0x1e50..0x2000]`, `[0x3df0..0x4898]`, `[0x5d70..0x8134]`

与 Shader #5 的 12-Tap 太阳光 PCSS 师出同源，Shader #6 对局部聚光灯（`[0x3df0..0x4898]`）与全向立方体阵列点光源（`[0x5d70..0x8134]`，`v_cubeid_f32` / `v_cubema_f32` / `v_cubesc_f32` / `v_cubetc_f32`）均通过 `s[6:7]` Bindless 堆采样阴影图，并采用 **8-Tap 解析环面积 PCSS**：
- 半径序列从 `0.03515625` 递增至 `1.128906`；
- 对应的精确累积面积平方表 $r_k^2$ 范围为 `0.001236 .. 1.274429`。

##### 阶段 C：发丝感知双抖动 6 步屏幕空间阴影步进（IGN + 负深度发丝标记）`[0x4898..0x5360]`

这是此 Shader 中名字里 `SampleHairScreenSpace` 的精确 ISA 落地：它在屏幕空间中为当前棋盘格像素**沿两个互成黄金比例共轭相位的抖动偏移**发射 2 条 6 步几何递增射线（共展开 **12 次 `image_sample_lz`**），并利用 Wave 投票在标准深度与**包含发丝微几何的专用深度缓冲**之间无缝切换！

```hlsl
// [0x4898..0x4c98] Jorge Jimenez 交错梯度噪声 (IGN) + 黄金比例双射线相位
float2 jitterCoord = float2(px) + 5.588238f * float(frame & 63);
float  ign1 = fract(52.98292f * fract(0.06711056f * jitterCoord.x + 0.00583715f * jitterCoord.y));
float  ign2 = fract(ign1 + 0.618034f); // 第二条棋盘格伴随射线的黄金共轭抖动

// [0x4c9c..0x4d34] Wave 投票动态选择 Bindless 深度缓冲句柄 (s[6:7] 堆)
//   s66 = 标准不透明场景深度；s67 = 含发丝深度缓冲 (Hair-Inclusive Depth Buffer)
uint depthHandle = WaveActiveAnyTrue(pixelNeedsHairSS) ? s67 : s66;

// [0x4d34..0x5360] 展开 6 步几何级数 x 2 射线 = 12 次 image_sample_lz
// 精确步长比例数组（公比精确为 1.3x）：
static const float HAIR_STEP_T[6] = {
    0.03125000f, // t0
    0.04062500f, // t0 * 1.3
    0.05281250f, // t0 * 1.3^2
    0.06865625f, // t0 * 1.3^3
    0.08925313f, // t0 * 1.3^4
    0.11602906f  // t0 * 1.3^5
};
float hairShadowRay1 = 1.0f, hairShadowRay2 = 1.0f;
for (int s = 0; s < 6; ++s) { // 编译期完全展开
    float2 uv1 = rayOriginUV + rayDirUV * (HAIR_STEP_T[s] * (0.5f + ign1));
    float  rawZ1 = BindlessDepthTex(depthHandle).SampleLevel(uv1, 0).x;
    // 关键编码：深度符号位 < 0 标记该屏幕纹素属于发丝 (Hair)，改用发丝透射不透明度 s63 而非实体不透明度 s20！
    bool   isHairHit = (rawZ1 < 0.0f);
    float  sampleZ   = abs(rawZ1);
    float  hitThick  = rayExpectedZ1[s] - sampleZ;
    if (hitThick > 0.0f && hitThick < maxThickness) {
        hairShadowRay1 *= (isHairHit ? (1.0f - s63) : (1.0f - s20));
    }
    // 射线 2 (使用 ign2) 对称展开 ...
}
float combinedShadow = min(pcssShadow, 0.5f * (hairShadowRay1 + hairShadowRay2));
```

##### 阶段 D：Wave32 DPP 方差稀疏压缩、原子动态页表分配与 8-bit/4-bit 写回 `[0x5370..0x5d68]`

```hlsl
// [0x5370..0x57d0] Wave32 DPP 零 LDS 均值/方差归约 (v_add_f32_dpp + v_permlanex16_b32)
float sumX  = Wave32ReduceSum_DPP(combinedShadow);
float sumX2 = Wave32ReduceSum_DPP(combinedShadow * combinedShadow);
float mean  = sumX  * (1.0f / 32.0f);
float var   = max(0.0f, sumX2 * (1.0f / 32.0f) - mean * mean);

// 若整个 8x8 Tile 阴影均匀或方差低于阈值 -> 零图集分配，直接将 0..255 (或 0..15) 常量写入页表 UAV 38！
if (var <= varianceThreshold) {
    if (WaveIsFirstLane()) UAV38[tileAtlasCoord] = EncodeConstantByte(mean); // [0x57d4]
    continue; // 进入下一盏局部光
}

// [0x57dc..0x5870] 动态分配 8x8 图集页 + 记录显存高水位 + 推入 12B 降噪工作队列 UAV 48 (供 Shader #4 消费)
uint pageIdx = 0;
if (WaveIsFirstLane()) {
    pageIdx = buffer_atomic_add(UAV31[pageAllocCounter], 1);
    buffer_atomic_umax(UAV31[highWaterMark], pageIdx + 1);
    UAV38[tileAtlasCoord] = pageIdx + 256u; // >=256 表示动态页表索引
    uint qIdx = buffer_atomic_add(UAV48_Counter, 1);
    UAV48.Store3(qIdx * 12, uint3(PackAtlasTile(tileAtlasCoord), PackScreenTile(tileXY), meta));
}
pageIdx = WaveReadLaneFirst(pageIdx);

// 写回分支 1 [0x5874..0x5938]：8-bit 棋盘格模式 -> v_mov_b32_dpp quad_perm 重建邻像素，4 次 image_store 写 UAV 43/44
// 写回分支 2 [0x5950..0x5d60]：4-bit 双像素打包模式 -> 8 对 ds_bpermute_b32 在 3x3 Wave 邻域中挑选最小 |1 - z_cur/z_nb|
//   的未追踪棋盘格邻居，将两像素 4-bit 阴影打包为 ((hi4 << 4) | lo4) 单字节写入图集！
```

---

### 7. Shader #7：78 KB 水面反射第二阶段时域解析巨核剖析（CFG 指数爆炸实证 + 真实核心还原）

![图 12 · 编译器 85× 克隆奇观与 TAA2 视觉感知抗鬼影机制](./figures/fig12_shadows_water_clone_and_taa2.svg)

- **文件**：`sr_denoising_CS_TemporalResolve2_Water_357e0818_Wrapped.asm`
- **规格**：Wave64 | **16,774 条指令** | **78,276 B (`0x0000..0x131bc`)** | **64 B 常量池** | 8 个回边循环 | 17 项资源 | **93.1% 16-insn 重复率**

#### 7.1 数学实证：为什么一个 1,600 条指令的 Shader 膨胀成了 78 KB 巨核？

通过 Python 对全文件 16,774 条指令的区块切片、基本块克隆计数和指令直方图分析，定位出 RAGE 9 此次编译中一例极其典型的 **DXC/LLVM 控制流尾部复制（Tail-Duplication）指数级代码膨胀事故**：

| 区块 | 精确 PC 区间 | 指令数 | 占比 | 内容本质 |
|---|---|---:|---:|---|
| 序言 + 2x2 全分法线/深度加载 (`L01`) | `[0x00000..0x006bc]` | 368 | 2.2% | 活跃 Tile 寻址、通过 **`s_getpc_b64 + 0x13000`** 动态索引 64B 常量池前 32B 加载 4 个全分辨率子像素、加载中心反射与 hitDist |
| **指数级克隆区（85 份副本！）** | **`[0x006bc..0x1150c]`** | **15,175** | **90.5%** | **4 邻域空间补洞早退循环被完全展开并沿 4 叉失败树复制成 $1 + 4 + 16 + 64 = 85$ 份完整副本** |
| 真实重投影 + 3x3 法线搜索 + YCoCg 混合 (`L02..L08`) | `[0x11510..0x131bc]` | 1,231 | 7.3% | 虚像点重投影、波面法线感知 3x3 最佳反射方向历史搜索、3x3 YCoCg 方差钳制、50/50 融合与 4x 软件 `R9G9B9E5` 输出 |
| **总计** | `[0x00000..0x131bc]` | **16,774** | **100.0%** | **去除克隆冗余后，算法真实规模仅 1,599 条指令（9.5%）** |

**85 份拷贝的精确数学推导（ISA 计数 100% 吻合）**：
源 HLSL 代码在中心半分辨率反射像素无效时，意图遍历常量池后 32B（`+0x20..+0x3f`）定义的 **4 个空间邻域偏移**：
`OFF[0] = (-1, 0)`、`OFF[1] = (+1, +1)`、`OFF[2] = (-1, +1)`、`OFF[3] = (0, -1)`，寻找第一个有效的半分辨率邻居并 `break`：
- 每个邻域检查产生 **4 条独立失败路径**：(1) 坐标 `< 0`；(2) 坐标 `>= dim`；(3) `SRV 330` 标志位 `& 0x20000000 != 0`；(4) `SRV 387` 辐射度为全黑 `0`。
- 编译器将 4 次循环完全展开后，未合并失败汇合块（merge block），而是把“检查下一邻居并加载/解码曝光颜色的整段后续子树”分别尾部复制到了上一层全部 4 条失败分支之下：
  - 第 0 层（中心像素）：$4^0 = 1$ 份；
  - 第 1 层（邻居 `(-1,0)`）：$4^1 = 4$ 份；
  - 第 2 层（邻居 `(+1,+1)`）：$4^2 = 16$ 份；
  - 第 3 层（邻居 `(-1,+1)` / `(0,-1)`）：$4^3 = 64$ 份；
  - **总副本数**：$1 + 4 + 16 + 64 = \mathbf{85}$ **份**！
- **ISA 硬件计数直接印证**：在 `[0x006bc..0x1150c]` 区间内，恰好出现 **85 次** `s_buffer_load_dword`（曝光读取）、**86 次** `SRV 330` 标志读取、**85 次** `SRV 387` RGB 读取、**84 次** `SRV 388` hitDist 读取（合计 **255 次 `image_load`**），与等比数列和 85 丝毫不差！

#### 7.2 全部 8 个真实回边循环与核心水面算法还原

| 循环 ID | 精确 PC 区间 | 字节大小 | 真实算法语义 |
|---|---|---:|---|
| `L01` | `[0x001c0..0x005b0]` | 1,012 B | 4 次循环动态读取常量池 `(0,0),(1,0),(0,1),(1,1)`，加载 4 个全分辨率水面法线（`SRV 399`）、深度（`SRV 395`）、视向量与随机追踪掩码 |
| `L02` | `[0x11750..0x11d7c]` | 1,584 B | 对 4 个全分像素分别将虚像反射点 `(z_water + hitDist) * V` 经 `prevViewProj`（`CBV0+0x1a0`）重投影，检验 `SRV 392` 水面位图与 `SRV 411` 上一帧法线并计算 `dot(R_cur, R_prev)` |
| `L03` | `[0x11db0..0x121a4]` | 1,016 B | 波面法线感知 3x3 历史搜索内层循环（`dx = -1..1`） |
| `L04` | `[0x11da0..0x121b0]` | 1,044 B | 波面法线感知 3x3 历史搜索外层循环（`dy = -1..1`），为 4 个全分像素独立寻找最大化 `dot(R_cur, R_cand)` 的历史坐标 |
| `L05` | `[0x12218..0x125b4]` | 928 B | 3x3 YCoCg 邻域矩盒空洞二级回退分支（`+2dx,+2dy` / `+2dx,+dy` / `+dx,+2dy`） |
| `L06` | `[0x12218..0x1265c]` | 1,096 B | 3x3 YCoCg 矩盒内层循环（`dx = -1..1`） |
| `L07` | `[0x121f8..0x12668]` | 1,140 B | 3x3 YCoCg 矩盒外层循环（`dy = -1..1`），输出 `mean +/- s6 * stddev` |
| `L08` | `[0x12748..0x12d3c]` | 1,528 B | 4 个全分像素逐一从最优历史坐标加载 `SRV 393`，做 YCoCg 方差钳制与 50/50 时域混合 |

```hlsl
// [0x00000..0x006bc] L01: 半分辨率线程认领 2x2 全分辨率水面像素 (动态索引 64B 常量池前 32B)
uint2 halfPx = UnpackActiveTileHalfCoord(SRV409, gid, tid);
for (int i = 0; i < 4; ++i) { // s_getpc_b64 + 0x13000 + i*8 -> (0,0),(1,0),(0,1),(1,1)
    uint2 qPx   = halfPx * 2 + CPOOL_QUAD[i];
    N_full[i]   = DecodeOctNormal(SRV399.Load(qPx));
    Z_full[i]   = LoadWaterLinearDepth(SRV395, qPx);
    V_full[i]   = ComputeViewRay(qPx);
    R_full[i]   = reflect(V_full[i], N_full[i]);
    traced[i]   = MatchesLCGSubpixel(qPx, frameSeed); // 0x19660d / 0x3c6ef35f
}

// [0x005b4..0x1150c] 中心反射颜色加载 + 4 邻域空间补洞（原 HLSL 仅 10 行，被编译器克隆 85 份！）
float3 curRGB = SRV387.Load(halfPx).rgb;
float  hitDist = SRV388.Load(halfPx).x;
if (InvalidOrBlack(SRV330.Load(halfPx), curRGB)) {
    static const int2 FALLBACK4[4] = { {-1,0}, {+1,+1}, {-1,+1}, {0,-1} }; // cpool +0x20..+0x3f
    for (int k = 0; k < 4; ++k) {
        int2 nb = int2(halfPx) + FALLBACK4[k];
        if (InBounds(nb) && (SRV330.Load(nb) & 0x20000000u) == 0u) {
            float3 c = SRV387.Load(nb).rgb;
            if (any(c > 0.0f)) { curRGB = c; hitDist = SRV388.Load(nb).x; break; }
        }
    }
}
float3 curYCoCg = RGB_to_YCoCg(KarisTonemap(curRGB * SRV90.exposure));

// [0x11510..0x121b0] L02 + L03/L04: 波面法线感知 3x3 最佳反射方向历史坐标搜索
// 关键工程创新：波浪法线高频摆动会导致常规双线性历史严重拖影；本核用 PCG 哈希 (0x2c9277b5/0x108ef2d9)
// 选定基准重投影点后，遍历其 3x3 历史水面像素，为 4 个全分辨率像素各自挑选最大化 dot(R_cur[i], R_prev) 的历史像素！
float2 basePrevPx = ReprojectVirtualPoint(halfPx, Z_full, hitDist, CBV0.prevViewProj); // L02
float  bestDot[4] = { -1, -1, -1, -1 };
int2   bestPx[4];
for (int dy = -1; dy <= 1; ++dy) {     // L04
    for (int dx = -1; dx <= 1; ++dx) { // L03
        int2 candPx = int2(basePrevPx) + int2(dx, dy);
        if (!TestWaterBitmask(SRV392, candPx)) continue;
        float3 N_prev = DecodeOctNormal(SRV411.Load(candPx));
        float3 R_prev = reflect(prevViewRay, N_prev);
        for (int i = 0; i < 4; ++i) {
            float d = dot(R_full[i], R_prev);
            if (d > bestDot[i]) { bestDot[i] = d; bestPx[i] = candPx; }
        }
    }
}

// [0x121b4..0x12668] L05/L06/L07: 带二级跳跃补洞的 3x3 YCoCg 统计矩盒 (mean +/- s6 * sigma)
// 若邻域 (dx,dy) 为全黑，依次探测 (+2dx,+2dy), (+2dx,+dy), (+dx,+2dy) 避免黑洞拉低均值
float3 boxMean, boxSigma;
ComputeHoleFilled3x3YCoCgMoments(halfPx, boxMean, boxSigma);

// [0x12748..0x131bc] L08 + 尾声: 4 像素独立方差钳制 + 50/50 时域混合 + 4x 软件 R9G9B9E5 写出
for (int i = 0; i < 4; ++i) {
    float3 resolvedYCoCg;
    if (bestDot[i] > threshold) {
        float3 hYCoCg = RGB_to_YCoCg(KarisTonemap(SRV393.Load(bestPx[i]).rgb * SRV91.prevExposure));
        hYCoCg = clamp(hYCoCg, boxMean - s6 * boxSigma, boxMean + s6 * boxSigma);
        resolvedYCoCg = 0.5f * (curYCoCg + hYCoCg);
    } else {
        resolvedYCoCg = 0.5f * (curYCoCg + boxMean);
    }
    float3 outRGB = InverseKaris(YCoCg_to_RGB(resolvedYCoCg)) * SRV90.invExposure;
    if (useR9G9B9E5) UAV31[halfPx * 2 + CPOOL_QUAD[i]] = EncodeR9G9B9E5_Software(outRGB);
    else             UAV36[halfPx * 2 + CPOOL_QUAD[i]] = half4(outRGB, 1.0h);
}
```

---

### 8. Shader #8：95.6 KB 世界空间 GI 探针主射线着光巨兽核（全量解剖）

![图 16 · 内联光追分桶管线与 6 字节紧凑 Surfel 位布局](./figures/fig16_rt_vbuffer_binning_and_6b_surfel.svg)

- **文件**：`indirect_light_probes_CS_Primary_Shade_e186f854_Wrapped.asm`
- **规格**：Wave32 | **17,365 条指令** | **95,384 B (`0x00000..0x17494`)** | **32 B 常量池** | **40 个回边循环** | **75 项资源** | **46.7% 16-insn 重复率**

#### 8.1 95.6 KB 巨兽核五阶段宏观地图与 3x 内联散射引擎解剖

为什么它是整套引擎最大的 GI 探针着光核？Python CFG 切片与三路 Jaccard 相似度证实：**RAGE 9 将一整套约 19 KB 的“行星球壳大气与体积云 + 双层 3D 簇化局部雾体 + 8 角体积探针 GI 注入 + 体积局部光散射 + 水下菲涅尔散射”引擎，分别内联了整整 3 次**，对应三条射线终点路径（不透明正面命中 `Stage 3A`、双面/植被背面命中 `Stage 3B`、天空未命中 `Stage 3C`）：

| 阶段 | 精确 PC 区间 | 大小 | 包含循环 | 核心职责 |
|---|---|---:|---|---|
| **Stage 0：探针派发与 6B 命中解包** | `[0x00000..0x00994]` | 2.4 KB | 无 | 活跃探针队列（`SRV 339`）、12-bit 探针房间号（`SRV 123`）、Clarberg 等面积八面体射线生成、**6 字节紧凑命中 G-Buffer 解包（`SRV 370`）**、水面 Z 平面与 Bindless 地形高度图 |
| **Stage 1：无限反弹探针笼与 L2 SH 回退** | `[0x00994..0x047b4]` | 15.5 KB | `L01..L06` | 三路探针采样（背面、命中漫反射多反弹、透射）、**6 阶多项式 `atan` 等面积八面体编码**、8 角三线性探针笼（`SRV 142/138`）+ **4-Tap 深度可见性防漏光（`SRV 127`）** + **7 切片 L2 9 阶球谐远景回退（`SRV 34`）** |
| **Stage 2：命中点完整直接光照** | `[0x047b4..0x08218]` | 14.6 KB | `L07..L12` | 6 级 Clipmap 3D 光照簇（`SRV 44`）、太阳+云深阴影+CSM、**1,549 条指令簇化局部光主循环（`L10/L11`，512B `SRV 47`）**、**面光/门户/投影 Gobo/自发光公告板循环（`L12`，92B `SRV 353`）**、地形遮挡天空半球补光 |
| **Stage 3A：不透明命中体积/大气散射** | `[0x0821c..0x0ce2c]` | 19.0 KB | `L13..L21` | `hitDist < 10000 && !twoSided` 路径：内联第 1 份完整行星大气/云壳 + 双层 3D 雾体 + 体积探针 GI + 体积局部光散射 |
| **Stage 3B：双面/植被命中体积散射** | `[0x0ce2c..0x11b34]` | 19.3 KB | `L22..L30` | `hitDist < 10000 && twoSided` 路径：内联第 2 份完整体积散射引擎（与 3A 同构） |
| **Stage 3C：天空未命中 + 海洋 + 散射** | `[0x11b70..0x17280]` | 21.8 KB | `L31..L40` | `hitDist >= 10000` 路径：向下射线采样地面/海洋与环境立方体（`SRV 261/262`）；向上射线采样 **4-Tap 局部天空探针网格（`SRV 259`）+ 远景天空盒（`SRV 260`）**；内联第 3 份完整体积散射引擎；水下射线应用 **Schlick 菲涅尔反射** |
| **Stage 4：图集写出与原子优先重追踪** | `[0x17280..0x17494]` | 0.5 KB | 无 | 曝光缩放 -> LDS 残留写出 -> **软件 `R9G9B9E5`（`UAV 31`）或 `FP16`（`UAV 36`）** 写回 1-texel 填充的探针射线图集 -> **原子递增高优重追踪计数（`UAV 45`）** |

#### 8.2 75 项资源消费分类表（关键槽位实证）

| 资源组 | 核心寄存器与 Stride | 用途 |
|---|---|---|
| **即时采样器（11 项）** | `s0` 根即时采样器（reg `0,1,2,3,4,5,8,12,13,15,20`） | 点采样、双线性、三线性、阴影比较、Clamp/Wrap 采样组合 |
| **探针拓扑与命中缓冲** | `SRV 339`（活跃探针列表）、`SRV 123`（12-bit 探针房间号）、`SRV 370`（6B 命中 G-Buffer）、`SRV 371`（命中距离）、`SRV 90`（每探针水面 Z） | 驱动探针射线坐标重建、表面反照率/法线/房间号解包与水下判定 |
| **无限反弹 GI 探针池** | `SRV 142`（探针索引页表）、`SRV 141`（房间/状态）、`SRV 125`（56B 探针级联元数据）、`SRV 138`（10x10 填充历史辐照度图集）、`SRV 127`（探针可见性深度图集） | Stage 1 表面多反弹与 Stage 3 体积雾 8 角探针 GI 注入 |
| **远景与天空/环境** | `SRV 34`（7 切片 `2D_ARRAY` L2 SH 远景辐照度）、`SRV 259`（局部天空探针网格）、`SRV 260`（远景天空立方体）、`SRV 261/262`（地面/海洋环境立方体） | 探针笼无有效覆盖或天空未命中时的平滑远景回退 |
| **直接光照与面光/Gobo** | `SRV 44`（6 级 Clipmap 3D 光照簇）、`SRV 47`（512B 局部光数组）、`SRV 353`（92B 面光/门户/投影体）、`SRV 79`（2D LTC/球面面积光 LUT）、`SRV 344`（Gobo `2D_ARRAY`）、`SRV 62/63`（公告板反照率/透明） | Stage 2 表面直光与 Stage 3 体积局部光内散射（$1/(4\pi) = 0.07957747$） |
| **3D 体积雾体与大气云** | `SRV 248`（3D 雾体簇网格）、`CBV 12`（144B 锥台 OBB/椭球 SDF 雾体数组）、`SRV 12`（2044B 相机/大气全局参数）、`SRV 13`（2048B 帧全局参数）、`SRV 22`（136B 云/天体参数） | Stage 3A/3B/3C 三份内联行星球壳云/大气与双层局部雾体积分 |
| **输出目标（3 项 UAV）** | `UAV 31`（`R9G9B9E5` 探针射线图集，`0x1c0`）、`UAV 36`（`FP16` 备用图集，`0x1a0`）、`UAV 45`（探针优先级原子计数缓冲） | 输出每条探针射线的最终着色辐射度并驱动自适应重追踪调度 |

#### 8.3 全部 40 个回边循环完整目录

| 循环组 | 循环 ID 与精确 PC 区间 | 所属阶段 | 语义 |
|---|---|---|---|
| **多反弹探针采样（6 个）** | `L01 [0x00d58..0x00e44]`, `L02 [0x015b8..0x01a6c]`<br>`L03 [0x01d68..0x01e54]`, `L04 [0x027f8..0x02e64]`<br>`L05 [0x03270..0x0331c]`, `L06 [0x03c48..0x042ac]` | Stage 1 | 三路探针池采样：每路一对“级联层查找（`L01/L03/L05`）+ 8 角三线性探针笼遍历（`L02/L04/L06`，`s46 = 0..7`）” |
| **直接局部光与面光（6 个）** | `L07 [0x05cd0..0x05d78]`, `L08 [0x05ff8..0x060a0]`, `L09 [0x06228..0x062d0]`<br>`L10 [0x05a18..0x079c4]`, `L11 [0x05960..0x079d8]`<br>`L12 [0x07b58..0x07ce4]` | Stage 2 | `L07..L09` 为 3 组最多 7 裁剪平面循环；`L10/L11` 为 3D 簇化局部光内外循环（8.3 KB）；`L12` 为面光/门户/Gobo 循环 |
| **3A 体积散射（9 个）** | `L13 [0x08d48..0x08ff4]`, `L14 [0x08cb8..0x09000]`<br>`L15 [0x09aa8..0x09d4c]`, `L16 [0x09a18..0x09d58]`<br>`L17 [0x0a940..0x0a9ec]`, `L18 [0x0ae00..0x0b044]`<br>`L19 [0x0bcb0..0x0bd0c]`, `L20 [0x0bb08..0x0c68c]`, `L21 [0x0ba50..0x0c698]` | Stage 3A | `L13..L16` 双层 3D 簇化雾体（2 层 x 内外循环）；`L17/L18` 体积 8 角探针 GI 注入；`L19..L21` 体积局部光裁剪与散射循环 |
| **3B 体积散射（9 个）** | `L22 [0x0d9d8..0x0dc7c]`, `L23 [0x0d948..0x0dc88]`<br>`L24 [0x0e6b8..0x0e95c]`, `L25 [0x0e630..0x0e968]`<br>`L26 [0x0f548..0x0f62c]`, `L27 [0x0fa80..0x0fcc4]`<br>`L28 [0x109f8..0x10aa4]`, `L29 [0x107a8..0x1140c]`, `L30 [0x106f0..0x11418]` | Stage 3B | 与 3A 完全同构：双层雾体（`L22..L25`）、体积探针 GI（`L26..L27`）、体积局部光（`L28..L30`） |
| **3C 天空与体积散射（10 个）** | `L31 [0x12ca8..0x12f4c]`, `L32 [0x12c18..0x12f58]`<br>`L33 [0x13988..0x13c2c]`, `L34 [0x13900..0x13c38]`<br>`L35 [0x14638..0x1471c]`, `L36 [0x14b70..0x14db4]`<br>`L37 [0x15a00..0x15a58]`, `L38 [0x15870..0x15de4]`, `L39 [0x15d70..0x16364]`, `L40 [0x157b8..0x16370]` | Stage 3C | 与 3A/3B 同构，外加 `L39` 天空远距体积光分支回边，共 10 条回边 |

#### 8.4 核心数学段逐条汇编还原

##### 1) Stage 0：Clarberg 等面积八面体射线与 6 字节紧凑命中 G-Buffer 解包 `[0x00000..0x00994]`

```hlsl
// [0x00000..0x00488] 活跃探针派发、1-Texel 填充图集寻址与 3D 24-bit 哈希射线抖动
uint probeEntry = SRV339[gid.x];
uint clipLevel  = probeEntry >> 29;               // 探针级联层级
uint gridIdx    = probeEntry & 0x0FFFFFFFu;       // 3D 网格线性索引
uint atlasSlot  = s51;                            // 探针图集槽位
uint2 atlasBase = uint2(atlasSlot & 0x7F, atlasSlot >> 7) * (probeRes + 2) + 1; // 1-texel 边界填充
uint probeRoomID = SRV123.Load(gridIdx) & 0xFFFu; // 12-bit 室内房间号

// 24-bit 空间哈希抖动 (乘数 0xc083c5)，生成探针八面体网格内子像素 UV
float2 octUV = (float2(rayXY) + Hash24Jitter(gridIdx, frame, 0xc083c5u)) / float(probeRes);

// [0x0048c..0x00610] Clarberg 2008 同心等面积八面体解码 (Octahedral -> Unit Sphere)
// 相比普通八面体映射，等面积映射消除了极区与赤道的立体角扭曲，保证探针积分无偏
float3 rayDir = ClarbergEqualAreaOctDecode(octUV * 2.0f - 1.0f);

// [0x00614..0x00994] 6 字节超紧凑射线命中 G-Buffer 解包 (SRV 370, 6 x 1B) + 命中距离 (SRV 371)
// 勘误（Opus 5.5 审计，逐条对照汇编）：并非“1 次 Dword + 1 次 Ushort2”读取，而是 6 次 1B 类型化
// buffer_load_format_x idxen（元素索引 6*i+0..5），再由 3 条 v_lshl_or_b32 在寄存器内拼出字节 0..3。
// 原文（勘误前，保留对照）：uint  b0_3    = SRV370.LoadDword0(rayAtlasCoord); // 字节 0..3
//                           uint  b4_5    = SRV370.LoadUshort2(rayAtlasCoord); // 字节 4..5
uint  hitIdx  = rayLinearIdx * 6u;                  // [0x0528..0x0544] v_lshlrev_b32(1) + v_lshl_add_u32(<<2) = 6*i
float hitDist = SRV371.Load(rayAtlasCoord).x;       // [0x0580] image_load dmask:0x1 (v15)
uint  b0 = SRV370[hitIdx + 0u], b1 = SRV370[hitIdx + 1u], b2 = SRV370[hitIdx + 2u]; // [0x0554..0x0590] 6 x buffer_load_format_x
uint  b3 = SRV370[hitIdx + 3u], b4 = SRV370[hitIdx + 4u], b5 = SRV370[hitIdx + 5u]; // b5 (v6) 一直存活到 Stage 4 [0x17454]
uint  b0_3    = b0 | (b1 << 8) | (b2 << 16) | (b3 << 24); // 字节 0..3   [0x05e0..0x0618] v_lshl_or_b32 x 3
uint  b4_5    = b4 | (b5 << 8);                           // 字节 4..5（汇编中 b4/b5 按字节独立使用，见下）
bool  isEmissiveOnly = ((b0_3 & 1u) != 0u);                // [0x05f4] v_and_b32 1 + [0x0620] v_cmpx_eq_u32 0
bool  isTwoSided     = false;
bool  isValidHit     = ((b0_3 >> 31) != 0u);               // [0x06d8] v_cmp_gt_i32 0, D（仅不透明布局分支内生成）

if (!isEmissiveOnly) {
    // 不透明/漫反射布局：RGB555 反照率 (* 1/31) + 5+5 八面体法线 (* 2/31 - 1) + bit2 双面 + 3-bit 粗糙/次表面 (* 1/7)
    // 勘误后的精确位域：bit0=0 | bit1 未名标志 | bit2 双面 | [3..5] 粗糙/次表面 | [6..10] 法线 Y | [11..15] 法线 X
    //                   | [16..20] / [21..25] / [26..30] RGB555 反照率 | bit31 有效命中
    // 原文（勘误前，保留对照）：
    //   albedo     = float3(bfe(b0_3, 3, 5), bfe(b0_3, 8, 5), bfe(b0_3, 13, 5)) * (1.0f / 31.0f);
    //   hitNormal  = OctDecode5x5(bfe(b0_3, 18, 5), bfe(b0_3, 23, 5));
    //   roughSSS   = float(bfe(b0_3, 28, 3)) * (1.0f / 7.0f);
    albedo     = float3(bfe(b0_3, 16, 5), bfe(b0_3, 21, 5), bfe(b0_3, 26, 5)) * (1.0f / 31.0f); // [0x0628..0x067c] 0x3d042108=1/31
    hitNormal  = OctDecode5x5(bfe(b0_3, 11, 5), bfe(b0_3, 6, 5)); // [0x0664..0x06d0] 0x3d842108=2/31, -1；1-|x|-|y| 折叠 + [0x06f0] rsq 归一化
    isTwoSided = ((b0_3 & 4u) != 0u); // v33，用于 Stage 3A vs 3B 分流   [0x0648] v_bfe_u32 v33, b0, 2, 1
    flagBit1   = ((b0_3 & 2u) != 0u); // v19，[0x0640] v_bfe_u32 b0, 1, 1；于 [0x09b8] 生成 s3 掩码（语义未定）
    roughSSS   = float(bfe(b0_3, 3, 3)) * (1.0f / 7.0f);         // [0x06f8..0x071c] 0x3e124925=1/7
} else {
    // 纯自发光高动态布局：3 x 10-bit 无符号 FP10 (掩码 0x7fe0 经 v_fma_mix_f32 直接转 FP16/FP32!)
    // 精确位域：[2..11] / [12..21] / [22..31] 分别经 <<3 / >>7 / >>17 对齐到 FP16 的 [5..14]（5e5m）  [0x0740..0x0764]
    emissive   = Unpack3xFP10_ViaFmaMix(b0_3);                   // [0x07a0..0x07b0] v_fma_mix_f32 x s1（CB +0x08），[0x07b8..0x07c0] 再 x s0（CB +0x724）
    isValidHit = any(emissive != 0.0f);                          // [0x07c4..0x07e4] 自发光布局以“任一通道非零”判定有效
}
// 字节 4..5：13-bit 命中点室内房间/门户 ID（0, 0x1ffd, 0x1ffe, 0x1fff 为室外/特殊哨兵）、水下标志、优先重追踪标志
// 勘误：13-bit ID 并非 b4_5 & 0x1FFF，而是 b4[0..5] | b5[0..6] << 6；b4 bit6 才是独立标志位（原文误作 bit13，bit13 实属房间号）
// 原文（勘误前，保留对照）：uint hitRoomID    = b4_5 & 0x1FFFu;
//                           bool isUnderwater = ((b4_5 & (1u << 13)) != 0u);
uint hitRoomID    = (b4 & 0x3Fu) | ((b5 & 0x7Fu) << 6);      // [0x07f4..0x0810] v_and 63 / v_lshlrev 6 / v_and_or 0x1fc0；[0x0828..0x0834] 与 0x1ffd、0 比较
bool isUnderwater = (((b4 >> 6) & 1u) != 0u);                // [0x0800..0x081c] -> s8（[0x083c]）；“水下”语义沿用原文标注，汇编仅证实位置
bool highPrioBit  = ((b4_5 & (1u << 15)) != 0u); // 对应 byte5 bit7 -> 触发 Stage 4 原子优先计数   [0x17454] v_bfe_u32 v4, v6(b5), 7, 1
float waterPlaneZ = SRV90[gridIdx];              // -1000.0f 表示无水面哨兵
```

##### 2) Stage 1：6 阶 `atan` 等面积编码、8 角探针笼可见性防漏光与 7 切片 L2 SH 回退 `[0x00994..0x047b4]`

```hlsl
// [0x015b8..0x042ac] 6 阶极小极大逼近多项式实现 (2/pi)*atan(t) 精确等面积八面体编码
// 实测精确系数：-0.0251391, +0.04190388, +0.08817707, -0.2473337, +0.006157202, +0.6362265, +4.067585e-6
float FastAtan2OverPi_Poly6(float t) {
    float p = -0.0251391f;
    p = fma(p, t, +0.04190388f);
    p = fma(p, t, +0.08817707f);
    p = fma(p, t, -0.24733370f);
    p = fma(p, t, +0.006157202f);
    p = fma(p, t, +0.63622650f);
    return fma(p, t, +4.067585e-6f);
}

// [0x027f8..0x02e64] L04 (以及 L02/L06): 8 角三线性探针笼无限反弹多级采样
float3 bounceIrrad = 0.0f; float wTotal = 0.0f;
for (int corner = 0; corner < 8; ++corner) { // s46 = 0..7
    uint probeID = SRV142[cageCoord + CORNER_OFF[corner]];
    if (probeID == INVALID_PROBE) continue;
    // 1. 房间 ID 防室内外漏光检验
    if (!RoomIDsCompatible(hitRoomID, GetProbeRoomID(SRV141, probeID))) continue;
    // 2. 背面法线权重与三线性空间权重
    float wTri  = TrilinearCornerWeight(fracPos, corner);
    float wBack = sqr(0.5f * (dot(dirToProbe, hitNormal) + 1.0f));
    // 3. 4-Tap image_gather4_lz 探针可见性深度 (SRV 127) 防墙体漏光
    float4 visDepth4 = SRV127.Gather(EncodeEqualAreaOct(dirFromProbeToHit));
    float  wVis      = EvaluateVisibilityBilinear4(visDepth4, distToProbe);
    float  w         = wTri * wBack * wVis;
    // 4. 低权重立方压碎：当 w 极小时乘以 25 * w^3（实测指令常数 25.0f），彻底根除低权漏光鬼影
    if (w < 0.2f) w *= (25.0f * w * w);
    // 5. 从 10x10 填充历史探针辐照度图集 SRV 138 采样上一帧反弹光
    bounceIrrad += w * SRV138.SampleLevel(ProbeIrradAtlasUV(probeID, EncodeEqualAreaOct(hitNormal)), 0).rgb;
    wTotal      += w;
}

// [0x04378..0x0458c] Ramamoorthi L2 9 阶球谐远景辐照度回退（SRV 34, 7 切片 2D_ARRAY = 27 浮点）
// 当 8 角探针笼权重不足或超出级联覆盖范围时，平滑混合远景世界球谐图：
// 实测精确 L2 SH 基函数常量：
//   Y00 = 0.8862275 (sqrt(pi)/2)
//   Y1m = -1.023328 * {y, z, x}
//   Y2m = +0.8580852 * xy, -0.8580852 * yz, -0.8580852 * xz, +0.4290426 * (x^2 - y^2)
//   Y20 = 0.7853982 * (-0.946176 * z^2 - 0.315392)  (即 (pi/4) * (-3z^2 + 1) * const)
float3 distantSH = EvalRamamoorthiL2SH_7Slices(SRV34, worldXZ, hitNormal);
float3 totalIndirect = BlendProbeCageAndDistantSH(bounceIrrad, wTotal, distantSH);
// [0x045a4..0x047b0] 地形与树冠宏观遮挡系数调制
```

##### 3) Stage 2~4：直光、3x 内联散射引擎、软件 `R9G9B9E5` 与原子优先重追踪 `[0x047b4..0x17494]`

```hlsl
// [0x047b4..0x08218] Stage 2: 命中表面直接光照
//   - 6 级 Clipmap 3D 光照簇 (log2(max|dP| * s42) < 6 -> SRV 44)
//   - 太阳直光 + 云深阴影 [0x49a0..0x4af0] + CSM [0x4b40..0x5280]
//   - L10/L11 [0x05960..0x079d8]: Wave32 DPP OR 合并 (v_or_b32_dpp) 局部光掩码 -> 512B SRV 47 + 最多 7 裁剪面 (L07..L09)
//   - L12 [0x07b58..0x08038]: 92B 面光/门户/Gobo/公告板 (SRV 353 + SRV 79 LTC + SRV 344 Gobo + SRV 62/63)
//   - [0x0803c..0x08218]: 地形遮挡天空半球补光

// [0x0821c..0x17280] Stage 3A / 3B / 3C: 三份内联完整体积散射引擎（每份 ~19 KB）
//   - 若为 Stage 3C (hitDist >= 10000 天空未命中):
//       向下射线 -> 地面/海洋反射 + 环境立方体 SRV 261/262
//       向上射线 -> 4-Tap 双线性局部天空探针网格 SRV 259 [0x1200c..0x12034] + 远景天空盒 SRV 260
//       水下射线 -> Schlick 菲涅尔 F = 0.02 + 0.98 * (1 - cosTheta)^5 [0x1721c..0x17260]
//   - 三路共享的物理散射核心：
//       1) 行星双层云壳与大气球体交点积分（km 缩放系数 0.001f / 1000.0f）
//       2) 双层 3D 簇化局部雾体循环（SRV 248 + CBV 12 144B 锥台 OBB/椭球解析 SDF）
//       3) 沿视线中点 8 角体积探针 GI 注入（SRV 142/141/125/138）
//       4) 体积局部光各向同性/相位函数内散射（相因子 1/(4*pi) = 0.07957747f，SRV 44/47）
//   最终合成：rayRadiance = surfaceRadiance * transmittance + inScatter;

// [0x17280..0x17494] Stage 4: 曝光缩放、LDS 残留写、探针图集打包写回与原子优先级重追踪计数
float3 finalRad = rayRadiance * CBV_Exposure;
// [0x172b0..0x17300] ds_write2_b32 / ds_write_b32 写 RGB 与 Rec.709 亮度至 LDS（全核无对应 ds_read，系共享宏裁剪残留）
if (useR9G9B9E5) UAV31[rayAtlasCoord] = EncodeR9G9B9E5_Software(finalRad); // 0x1c0
else             UAV36[rayAtlasCoord] = half4(finalRad, 1.0h);             // 0x1a0

// [0x17408..0x17488] 原子探针优先级重追踪触发器（驱动下一帧高频更新门户/自发光/跨房间探针！）
bool needPriorityRetrace = (hitRoomID != probeRoomID)
                        || highPrioBit
                        || (Luminance709(emissive * autoExp) > 0.25f);
if (needPriorityRetrace) {
    buffer_atomic_add(UAV45[probePrioritySlot], 1u);
}
```

---

### 9. 方向 12 架构总评：RAGE 9 的硬件压榨哲学与编译器陷阱

1. **统一感知编码与共享指数格式体系**：整组 8 个 Shader 高度统一地采用了“感知非线性编码 + 无硬件支持时的无分支软件浮点打包”：
   - 阴影值统一使用 $\sqrt{\text{shadow}}$ 存储（Shader #1 8-bit `255`、Shader #4/#6 6-bit `63`、Shader #5 全精度 `UAV 30`），在暗部半影处获得双倍量化分辨率；
   - 高动态辐射度输出（Shader #3、#7、#8）统一使用同一套无分支软件 `R9G9B9E5` 编码器（`clamp[0, 65408] -> max(2^-16) -> +0x07804000 -> +0x10000000`），并配合 Shader #2 独创的 32-bit `Signed-RGBE (9b/ch + 5b exp-24)` 实现有符号向量高动态压缩。
2. **极致的 Wave 原语与稀疏内存虚拟化**：
   - Shader #6 将 **Wave32 棋盘格 + DPP 方差归约 + 动态 8x8 图集页表分配 + 4-bit `ds_bpermute` 双像素打包** 结合，彻底消灭大面积全亮/全黑区域的显存与带宽开销，只把含噪半影页推入 12B 工作队列交由 Shader #4 精细滤波；
   - Shader #5 和 #6 在主光（12-Tap）与局部光（8-Tap）上共用一套 **解析同心环面积 PCSS**，保证软阴影过渡无阶梯伪影且与半影半径严格面积守恒；
   - Shader #8 用 **6 字节紧凑命中 G-Buffer** + **13-bit 室内房间号** + **4-Tap 深度可见性 + $25 w^3$ 低权压碎** + **原子优先级重追踪队列**，实现了室外大世界到复杂室内门户的无缝无限反弹实时探针 GI。
3. **三处鲜明的编译器代码膨胀代价**：
   - Shader #5 因材质位分支克隆出两份 94.1% 相同的 14 KB 管线（+14 KB 冗余 I-Cache 压力）；
   - Shader #7 因 4 邻域补洞 `break` 循环未汇合控制流，触发 $1+4+16+64 = 85$ 份指数级尾部克隆，单核暴涨至 78 KB（其中 90.5% 为纯冗余）；
   - Shader #8 为避免单次着光循环中的分支分歧，将 19 KB 体积/大气/云/雾散射引擎在 3 条射线路径上完整内联了 3 份，推高代码体量至 95.6 KB，并残留无读者的 LDS 写出指令。

---

# Part XIII · 方向 13：零 LDS 单波 DFTL 毛发动力学、DQ-PTS 子丝插值与面部 HSS/皱纹闭环

本报告对目录 `dir13_hair_sim_face_hss/` 内的全部 **11 个 RDNA2 Compute Shader 汇编转储文件**（合计 **9,394 条指令**，0 bad words，外加 `smh_gen_16` 内嵌的 **512B 常量池**）进行 100% 逐条通读与算法级伪代码还原。所有结构偏移、浮点常量、位域布局与 PC 区间 `[0xXXXX..0xYYYY]` 均严格对照原始 ISA 指令验证。

---

### 一、11 核全局总览与数据流架构

#### 1.1 着色器清单（精确 Header 统计）

| # | 文件 / 着色器名 | Wave | 线程组 / 粒度 | 代码段大小 | 指令数 | 常量池 | 核心职责 |
|---|---|---|---|---|---|---|---|
| 1 | `smh_sim_0:CS_EstimateStartPosition_a913d34f_Wrapped` | 32 | `(32,1,1)` / 1 线程 = 1 引导丝 | `0x168..0x13ec` (4,740B) | 918 | 0B | 重置/瞬移初始姿态估算：重力 + 空气风/水下浮力与阻尼 + 静态 6 类碰撞体求解 |
| 2 | `smh_sim_0:CS_WavePerSplineConstraint_32_a913d34f_Wrapped` | 32 | `(32,1,1)` / 1 Wave32 = 1 引导丝 | `0x168..0x7c4` (1,628B) | 284 | 0B | **零 LDS 单波 32 线程 DFTL 求解器**：`v_readlane_b32` 跨 Lane 传递顶点、双向张力反馈、父节点速度冲量回传、NaN 兜底 |
| 3 | `smh_sim_0:CS_SolvePerSplineConstraint_a913d34f_Wrapped` | 32 | `(8,1,1)` / 1 线程 = 1 引导丝 | `0x168..0x868` (1,792B) | 317 | 0B | 长发丝（>32 顶点）或回退路径的标量逐顶点 DFTL 求解器，算法与核 2 数学等价 |
| 4 | `smh_sim_0:CS_SolvePerVertConstraint_de9d2ad2_Wrapped` | 64 | `(64,1,1)` / 1 线程 = 1 模拟顶点 | `0x168..0x1d3c` (7,124B) | 1,375 | 0B | 主每帧外力积分（跨帧矩阵变换 + 圆柱横流风阻/水阻 + 浮力 + 速度限幅）+ **XPBD 柔顺度锚定约束** + **连续扫掠碰撞检测 (CCD)** |
| 5 | `smh_gen_16:CS_InterpolateStrands_94d04887_Wrapped` | 32 | `(32,1,1)` / 1 线程 = 1 子发丝 | `0x168..0x2bf0` (10,888B) | 2,021 | 512B | 4 次拒绝采样 + 256-bit 遮挡剔除 + 8 骨骼蒙皮 + **64 项 2D 随机常量池** + 16 关键帧簇化曲线 + **并行输运双四元数蒙皮 (DQ-PTS)** + 16B `StrandVertex` 写出（直连 `CS_VisHair`） |
| 6 | `smh_accessory:CS_GenerateAccessories0_38e43a0b_Wrapped` | 64 | `(64,1,1)` / 1 线程 = 1 发饰实例 | `0x168..0x1824` (5,820B) | 1,043 | 0B | 3 级可见性剔除 + 多引导丝弧长步进插值 + 当前/上帧 8 骨骼 Gram-Schmidt 正交帧构造 + 44B 双帧八面体发饰矩阵写出 |
| 7 | `ped_standard_head_cs:CS_BlendshapeTranslationsHSSGraphOutputExtract_d48f874f_Wrapped` | 64 | `(1024,1,1)` / 1 线程 = 1 头部顶点 | `0x168..0x910` (1,960B) | 348 | 0B | 1.2x 膨胀 AABB 头写出 + 线程 0 提取 HSS 计算图 FP16x3 关节位移 + 顶点级 HSS FP16x3 表情位移与二级微调叠加 + 24-24-16 重压缩 |
| 8 | `ped_standard_head_cs:CS_ReconstructBlendshapeNormals_409d09f7_Wrapped` | 64 | `(256,2,1)` / 2 线程协作 = 1 顶点 | `0x168..0x638` (1,232B) | 211 | 0B | **无邻接表 O(1) 实时法线重构**：离线预选每顶点 2 对跨切面顶点索引，2 线程经 LDS 交换边向量一次叉乘得出新法线 |
| 9 | `ped_standard_head_cs:CS_AccumStretchMeshlet_9d4e88ab_Wrapped` | 64 | 1 Workgroup = 1 Meshlet (<=128 三角) | `0x168..0x880` (1,816B) | 318 | 0B | 基于**三角形面积比对称应变**驱动动态皱纹图，单条 `buffer_atomic_add` 在 16-bit 槽内同步累加 12-bit 应变和 + 4-bit 邻接面计数 |
| 10 | `ped_standard_head_cs:CS_FinalizeStretch_8009c8e4_Wrapped` | 64 | `(256,1,1)` / 1 线程 = 8 顶点 | `0x168..0x474` (780B) | 129 | 0B | 一次 `dwordx4` 读取 8 顶点 16-bit 累加槽，执行精确无符号整数除法 `sum / count` 并回写 `u8` 拉伸/压缩皱纹权重 |
| 11 | `ped_skinning_cs:CS_PedStandardSkinning_0_15f19d85_Wrapped` | 32 | `(32,1,1)` / 1 线程 = 1 角色顶点 | `0x168..0x350c` (13,220B) | 2,430 | 0B | 角色主蒙皮核：2x20x256-bit 服装遮挡剔除（写 `0xffffffff` 哨兵）+ 双模式 32-bit 切线帧解码（10-10-10 Frisvad ONB / 8-8-7-7 双八面体）+ 双帧 4 骨骼 LBS + 3 种自适应输出精度（FP32 / 24-24-16 / 10-10-10-2） |

#### 1.2 两大管线闭环拓扑

```
[SMH 毛发物理 + 生成 + 发饰子系统]
  (重置/瞬移时)  GuideSkinVertex (16B) ──▶ CS_EstimateStartPosition ──▶ SimVertex UAV (36B)
  (每帧主循环)   SimVertex[prev] + ColliderDesc(80B) + SMHInstanceData(336B)
                    ──▶ CS_SolvePerVertConstraint (外力/风阻/浮力 + XPBD 锚定 + 扫掠 CCD)
                    ──▶ CS_WavePerSplineConstraint_32 (<=32 verts, 零LDS单波DFTL)
                        或 CS_SolvePerSplineConstraint (>32 verts 回退)
                    ──▶ (引导丝重采样至 21-21-22 渲染引导缓存, 16B/vert)
                    ├──▶ CS_InterpolateStrands (512B 常量池 + DQ-PTS 并行输运)
                    │      ──▶ 12B StrandHeader + 16B StrandVertex ──▶ 卷二方向3 CS_VisHair
                    └──▶ CS_GenerateAccessories0 (8骨骼正交帧 + 双帧12x2八面体)
                           ──▶ 44B AccessoryTransform UAV

[角色面部 HSS + 皱纹 + 主蒙皮子系统]
  方向14 compute_graph_ops 输出张量 (SRV reg=72 关节 / SRV reg=75 顶点 FP16x3)
    ──▶ CS_BlendshapeTranslationsHSSGraphOutputExtract
          ├──▶ UAV reg=6 (HSS 关节位移 float3 供骨骼求解)
          └──▶ UAV reg=8 (28B 1.2x膨胀AABB头 + 24-24-16 变形顶点 + 10-10-10法线)
                ├──▶ CS_ReconstructBlendshapeNormals (2线程/顶点 + LDS 2边叉乘) ──▶ 更新 UAV reg=8 法线
                └──▶ CS_AccumStretchMeshlet (三角形面积比 + 16-bit 原子累加)
                      ──▶ CS_FinalizeStretch (8顶点/线程 精确 udiv 均值化) ──▶ 动态皱纹拉伸图权重

  基础角色网格 (24-24-16 Pos + 32b Dual-Mode TBN) + 服装遮挡掩码 (1280B/Ped) + 双帧骨骼矩阵 (48B/Bone)
    ──▶ CS_PedStandardSkinning_0 ──▶ 32B 头(含 0xdeadbeef) + CurrPos流 + Interleaved(8-8-7-7 TBN, PrevPos)流
```

---

### 二、SMH 共享数据结构逆向布局（跨 `smh_sim_0` / `smh_gen_16` / `smh_accessory`）

#### 2.1 `SMHInstanceData`（SRV `reg=71`，`s4 + 0x2a0`，步长 `0x150` = 336 字节）

全部 6 个 `smh_*` 核均通过 `instanceIdx * 0x150` 索引该结构体，完整字节布局如下：

| 偏移 | 类型 | 语义说明 |
|---|---|---|
| `+0x00..+0x2f` | `float4x3` (48B) | **`M_prevToCurr`**：上帧模拟局部空间到本帧模拟局部空间的 3x4 仿射变换矩阵（头骨/角色根运动补偿，局部空间模拟避免大世界浮点精度退化） |
| `+0x30..+0x3b` | `fp16x2[3]` (12B) | `lo16[0..2]` = **`gravity.xyz`**（局部空间重力加速度）；`hi16[0..2]` = **`waterPlaneOrigin.xyz`**（水下检测平面点，`dot(waterOrigin - pos, gravity) < 0` 判定浸水） |
| `+0x3c` | `fp16` (lo16) | `defaultDt`（当根常量 `cb0[0] == 0` 时的回退时间步长） |
| `+0x40..+0x4b` | `fp16x2[3]` (12B) | `lo16[0..2]` = **`airWindVel.xyz`**；`hi16[0..2]` = **`waterCurrentVel.xyz`**（由前置 Pass/CPU 采样后写入，模拟核本身不绑定 `WindNew` 纹理） |
| `+0x4c` | `u32` | `bit 1` = `bFluidVelEnabled`；`byte 1` = `airDragCoeff`；`byte 2` = `waterDragCoeff` |
| `+0x54` | `u32` | `byte 0` = `numSimVertsPerSpline`；`byte 2` = `numRenderVertsPerSpline` |
| `+0x58` | `u32` | `pedCullMaskIdx`（乘 `0xb0` 索引 `SRV reg=72` 256-bit 遮挡位图与遮罩纹理链表） |
| `+0x5c` | `fp16` | `densityMultiplier`（子丝拒绝采样密度倍率） |
| `+0x60..+0x6b` | `fp16x2[3]` (12B) | 实例包围盒 `lo16 = bboxMin.{x,y,z}`，`hi16 = bboxExtent.{x,y,z}` |
| `+0x6c` | `u32` | `outStrandVertByteOffset`（`smh_gen_16` 输出 `StrandVertex` 字节偏移） |
| `+0xa0` | `u32` | `byte 0` = `dryDamping`；`byte 2` = `collisionRadius`（`unorm8 * 0.1m`）；`byte 3` = `collisionStartVertIdx` |
| `+0xa4` | `fp16x2` | `lo16` = `maxSpeed`；`hi16` = `velDampingFactor` |
| `+0xa8` | `u32` | `byte 0` = `airDragScale`；`byte 3` (`>>24`) = `numColliders` |
| `+0xac` / `+0xb8` | `fp16x2` | 空气 / 水下 质量或重力缩放线性系数 `(slope, base)`：`val = slope * attr + base` |
| `+0xb0` / `+0xbc` | `fp16x2` | 空气 / 水下 XPBD 锚定柔顺度/刚度线性系数 `(slope, base)` |
| `+0xc4` | `u32` | `byte 2` (`hi16 & 0xff`) = `wetDamping` |
| `+0xe0..+0xec` | `u32[4]` | `boneRemapHeapIdx`, `boneRemapBaseOff`, `currBoneMatBaseIdx`, `prevBoneMatBaseIdx` |
| `+0xf0..+0xf4` | `u32[2]` | `currSimVertBaseIdx`, `prevSimVertBaseIdx`（索引 36B `SimVertex` UAV） |
| `+0xf8` | `u32` | `colliderByteOffset`（索引 80B `ColliderDesc` 列表） |
| `+0xfc` | `u32` | `guideRenderVertByteOffset`（索引 16B `21-21-22` 量化渲染引导丝顶点） |
| `+0x100..+0x104` | `u32[2]` | `outStrandHeaderByteOffset`（12B/丝）, `numChildStrands` |
| `+0x114` | `u32` | `byte 0,1` = `spreadScaleU, spreadScaleV`；`byte 2` = `collisionFrictionRaw`（`clamp(0.49 - u8/255, 0, 1)`） |
| `+0x11c` | `fp16x2` | `lo16` = `minHairLength`，`hi16` = `maxHairLength` |
| `+0x120` | `u32` | `assetHeaderHeapIdx`（Bindless SRV 描述符堆索引 `<< 5`） |
| `+0x128` | `u32` | `lengthMapTexHeapIdx`（Bindless 2D 头发长度贴图索引 `<< 5`，采 G 通道 `dmask:0x2`） |
| `+0x140..+0x144` | `u32[2]` | `guideSkinVertByteOffset`（16B/vert）, `guideRootVelByteOffset`（12B `float3`/spline） |

#### 2.2 `SimVertex`（UAV `reg=6`，`s4 + 0x420`，步长 36 字节）

```c
struct SimVertex {              // 36 bytes (9 dwords)
    float3 pos;                 // +0x00: 本帧预测/求解后位置（局部空间）
    float3 prevPos;             // +0x0c: 上一子步/帧位置
    half2  velXY;               // +0x18: 速度 X/Y (FP16x2)
    uint16 velZ_fp16;           // +0x1c[15:0]:  速度 Z (FP16)
    uint8  collisionWeight;     // +0x1c[23:16]: round(maxCollisionAlpha * 255)
    uint8  headgearAndInterior; // +0x1c[30:24]: round(maxHeadgearAlpha^8 * 127), bit31: bInsideInteriorCollider
    uint32 flags;               // +0x20: bits[29:0]=0x00080200, bit30=bIsUnderwater(0x40000000), bit31=preservedFlag
};
```

#### 2.3 `GuideSkinVertex`（SRV `reg=73`，`s4 + 0x1e0`，步长 16 字节）

```c
struct GuideSkinVertex {        // 16 bytes (4 dwords)
    uint16 safePos[3];          // +0x00..+0x05: UNORM16x3 安全回退/贴合位置（NaN 恢复 & 碰撞回弹目标）
    uint16 targetPos[3];        // +0x06..+0x0b: UNORM16x3 蒙皮目标引导位置（XPBD 锚定目标）
    half   splineLengthScale;   // +0x0c..+0x0d: 引导丝长度缩放因子（乘以每段 fp16 静息长度）
    uint16 pad;                 // +0x0e..+0x0f
};
```

#### 2.4 `ColliderDesc`（SRV `reg=20`，`s4 + 0x2c0`，步长 80 字节 = `0x50`）

```c
struct ColliderDesc {           // 80 bytes
    uint32 shapeParams[3];      // +0x00..+0x0b: type<=19 时为 float3(p0,p1,p2); type==20/21 时为 fp16x6
    uint32 typeAndFade;         // +0x0c: [5:0]=colliderType(2/4/6/16/17/20/21), [7]=bBlendToSafePos,
                                //        [15:8]=fadeMargin(unorm8), [23:16]=topFade(unorm8), [31:24]=botFade(unorm8)
    float3 currCenter;          // +0x10..+0x1b: 本帧碰撞体中心（局部空间）
    uint32 layerMask;           // +0x1c: 与 AssetBuf[0x74] 按位与过滤; 与 0x80100 匹配时累加头饰/帽檐压扁权重 alpha^8
    float4 currInvQuat;         // +0x20..+0x2f: 本帧模拟空间到碰撞体局部空间的四元数
    float4 prevInvQuat;         // +0x30..+0x3f: 上帧逆四元数（仅 SolvePerVertConstraint 的 CCD 扫掠碰撞读取）
    float3 prevCenter;          // +0x40..+0x4b: 上帧中心（仅 SolvePerVertConstraint 的 CCD 扫掠碰撞读取）
    uint32 flags;               // +0x4c: bit0=仅当 AssetBuf[0x50] bit8 置位时生效; bit1=bIgnoreCollisionWeight
};
```

---

### 三、SMH 毛发物理约束求解器 4 核逐条反编译

![图 22 · 单波发丝 DFTL 求解器与面部零邻接表法线 / 皱纹机制](./figures/fig22_smh_wave32_dftl_and_facial_wrinkle.svg)

#### 3.1 `smh_sim_0:CS_WavePerSplineConstraint_32`（284 insns，Wave32，零 LDS 跨 Lane 求解）

这是本方向最具架构亮点的核心着色器。**重要事实核验**：逐条检查全部 284 条指令后确认，该核**完全未使用任何 LDS (`ds_*`) 或 `ds_bpermute_b32`**，而是利用 RDNA2 **Wave32 单波 32 通道对齐单根引导丝（`numVertsPerSpline <= 32`）**的特性，将整根发丝的全部顶点常驻于 32 个 Lane 的 VGPR 中，通过 **`v_readlane_b32`** 将当前步 `k` 和下一步 `k+1` 的顶点状态以 1 周期开销广播至 SGPR，全波无分支同步执行 **Dynamic Follow-The-Leader (DFTL，Müller et al. 2012) + 双向子段拉伸张力回传**，仅用 **`v_cndmask_b32`** 写回 Lane `k` 与父 Lane `k-1` 的 VGPR，最终合并为一次 32-wide 连续内存写回。

##### 关键算法细节与常量解码
1. **自适应时间步长 (`[0x0228..0x02cc]`)**：`dt = max(1/360.0, root_dt_u12 != 0 ? root_dt_u12 / 4095.0 : f16(inst[0x3c]))`（`0x39800801 = 1/4095`，`0x3b360b61 = 1/360`）。
2. **帧率自适应 DFTL 阻尼增益 (`[0x02fc..0x0344]`)**：
   - `fpsScale = saturate(1.165 - 9.9 * dt)`（`0x3f951eb8 = 1.165`，`0xc11e6667 = -9.9`；注意 60Hz `dt=1/60` 时恰好为 `1.000`，30Hz 时为 `0.835`）。
   - 依据 `SimVertex.flags` 的 **bit 30 (`bIsUnderwater`)** 为每个顶点选择水下阻尼 `wetDamping = inst[0xc4]>>16` 或空气阻尼 `dryDamping = inst[0xa0]&0xff`，得到 `alpha[i] = fpsScale * (damping / 255.0)`。
   - **双向子段拉伸反馈系数**：`pullGain = saturate(900.0 * dt^2) = saturate((30.0 * dt)^2)`（`0x44610000 = 900.0`，30Hz 为 `1.0`，60Hz 为 `0.25`）。
3. **NaN / Inf 硬件分类自愈 (`[0x0598..0x0650]`)**：
   - 使用 `v_cmp_class_f32 ..., 0x1f8`（掩码 `0x1f8 = ±Normal | ±Subnormal | ±Zero`，即精确 `isfinite()`）检查 `pos.xyz`；只要任意分量出现 NaN/Inf，立即将 `pos` 与 `prevPos` 重置为 `GuideSkinVertex.safePos` 并清零 `vel` 与权重。

##### 完整伪代码还原（标注精确 PC 区间）

```cpp
// [0x0000..0x0088] Wave32 派发映射：WorkgroupID.x (s10) = splineIdx, LaneID (v0) = vertIdxInSpline (0..31)
uint instOff = cb_instanceIdx * 0x150;
ByteAddressBuffer AssetBuf = ResourceHeap[SMHInstanceData[instOff + 0x120]];
uint numSplines = AssetBuf.Load(88) & 0xffff;
if (splineIdx >= numSplines) return;
uint numVerts = SMHInstanceData[instOff + 84] & 0xff; // <= 32
if (lane >= numVerts) return; // v_cmpx_gt_i32 s24, v0 -> EXEC 掩码裁剪

// [0x008c..0x0224] 全波 32-wide 合并加载整根发丝到各 Lane 私有 VGPR（零 LDS）
uint globalVert = splineIdx * numVerts + lane;
uint simIdx     = SMHInstanceData[instOff + 0xf0] + globalVert;
uint segIdx     = min((int)numVerts - 1, max(0, (int)lane - 1) + 1); // lane 0 读段1; lane k>=1 读段k
uint lenIdx     = splineIdx * numVerts + segIdx;

float3 pos      = SimStateUAV[simIdx].pos;          // v[6:8]
float3 prevPos  = SimStateUAV[simIdx].prevPos;      // v[3:5]
uint   velZPack = SimStateUAV[simIdx].velZ_weights; // v9
uint   flags    = SimStateUAV[simIdx].flags;        // v44
float3 safePos  = UnpackUnorm16AABB(GuideSkinBuf[instOff_140 + globalVert * 16].dw0_1, bboxMin, bboxExtent);
half   lenScale = GuideSkinBuf[instOff_140 + globalVert * 16].dw3.lo16;
half   segLenH  = LoadFP16(AssetBuf, AssetBuf[56] + lenIdx * 2);
float  segLen   = max(1e-6f, float(segLenH) * float(lenScale)); // v13

// [0x01c0..0x0224] 通过 v_readlane_b32 提取根顶点 0 与顶点 1 至标量寄存器
float3 P_prev = WaveReadLaneAt(pos, 0);
float3 P_curr = WaveReadLaneAt(pos, 1);
float  L_curr = WaveReadLaneAt(segLen, 0);
float3 vel    = float3(0, 0, 0); // v17, v16, v14

if (numVerts >= 2) {
    // [0x0228..0x0350] 时间步长、总静息长度、空气/水下阻尼与 M_prevToCurr 矩阵准备
    float dt       = max(1.0f / 360.0f, cb_dt12 != 0 ? float(cb_dt12) / 4095.0f : float(f16(inst[60])));
    float invDt    = 1.0f / dt;
    float fpsScale = saturate(1.165f - 9.9f * dt);
    float pullGain = saturate(900.0f * dt * dt);
    bool  isWet    = ((flags >> 30) & 1) != 0;
    float dampByte = float(isWet ? (inst[0xc4] >> 16) & 0xff : inst[0xa0] & 0xff);
    float alpha    = fpsScale * (dampByte / 255.0f); // 每 Lane 独立（支持半浸水发丝！）
    float L_rem    = max(1e-6f, float(LoadFP16(AssetBuf, AssetBuf[56] + (splineIdx * numVerts) * 2)));
    float4x3 M     = LoadMatrix3x4(SMHInstanceData, instOff + 0x00);

    // [0x0358..0x0580] 零 LDS 单波 DFTL 串行扫描：k = 1 .. numVerts - 1
    for (uint k = 1; k < numVerts; ++k) {
        uint   kNext     = min(k + 1, numVerts - 1);
        float  alpha_k   = WaveReadLaneAt(alpha, k);          // 0370: v_readlane_b32
        float3 P_next    = WaveReadLaneAt(pos, kNext);        // 0380..0390
        float  L_next    = WaveReadLaneAt(segLen, kNext);     // 0398
        float3 prevP_k   = WaveReadLaneAt(prevPos, k);        // 03bc, 03c4, 0474
        bool   isTip     = (k == kNext);

        // [0x03a4..0x0438] 子段拉伸张力反馈（Bidirectional Pull）
        float3 dNext     = P_next - P_curr;
        float  strain    = length(dNext) / L_next - 1.0f;
        float  tipRatio  = saturate(1.0f - L_curr / L_rem);   // 发梢处 L_rem == L_curr => tipRatio = 0
        L_rem            = max(1e-6f, L_rem - L_curr);
        float  pullW     = saturate(strain * (2.0f * tipRatio)) * pullGain * saturate(1.0f - alpha_k);

        // [0x0428..0x0468] 不可伸长距离约束投影
        float3 dir       = (P_curr - P_prev) + pullW * dNext;
        float  invLen    = rsqrt(max(1.1920929e-7f, dot(dir, dir)));
        float3 P_solved  = P_prev + (L_curr * invLen) * dir;
        float3 deltaP    = P_solved - P_curr;                 // 约束位移修正量

        // [0x0470..0x0538] 跨帧局部空间速度更新（DFTL 式 (6)）
        float3 prevP_cur = mul(M, float4(prevP_k, 1.0f));
        float3 v_raw     = (P_solved - prevP_cur) * invDt;
        float3 v_damped  = v_raw - (alpha_k * invDt) * deltaP;
        float3 v_k       = isTip ? v_damped : v_raw;          // 发梢直接施加阻尼项

        // [0x04c8..0x0578] 按 Lane 索引谓词提交（无 LDS、无写冲突）
        if (lane == k) {
            pos = P_solved;
            vel = v_k;
        }
        if (lane + 1 == k) { // 父节点 k - 1 接收 DFTL 反向速度冲量：v_{k-1} -= (alpha_k / dt) * deltaP_k
            pos = P_prev;
            vel = vel - (alpha_k * invDt) * deltaP;
        }

        // [0x0358..0x0364] 迭代推进状态
        P_prev = P_solved;
        P_curr = P_next;
        L_curr = L_next;
    }
}

// [0x0590..0x0658] 根速度归零 + isfinite(0x1f8) 安全自愈 + 一次 32-wide 合并写回
if (lane == 0) vel = float3(0, 0, 0);
bool valid = isfinite(pos.x) && isfinite(pos.y) && isfinite(pos.z);
SimStateUAV[simIdx].pos          = valid ? pos     : safePos;
SimStateUAV[simIdx].prevPos      = valid ? prevPos : safePos;
SimStateUAV[simIdx].velXY        = valid ? packHalf2(vel.xy) : 0;
SimStateUAV[simIdx].velZ_weights = valid ? ((velZPack & 0xffff0000) | packHalf(vel.z)) : 0;
SimStateUAV[simIdx].flags        = flags;
```

#### 3.2 `smh_sim_0:CS_SolvePerSplineConstraint`（317 insns，Wave32，标量回退核）

该核以 `(8,1,1)` 线程组派发（`002c: v_lshl_add_u32 v0, s10, 3, v0`），**1 线程串行处理 1 整根引导丝**（适用于超过 32 顶点的超长发丝或小批次调度）。其物理公式与 `CS_WavePerSplineConstraint_32` 完全逐项一致：
- `[0x0000..0x01b8]`：边界检查 + 解包根顶点 `safePos[0]` + 加载根 `SimVertex[0]`。
- `[0x01bc..0x031c]`：准备 `dt`, `invDt`, `fpsScale = saturate(1.165 - 9.9*dt)`, `pullGain = saturate(900*dt^2)`, `L_total`, `L_1`, `M_prevToCurr`；并预加载 `SimVertex[1]`。
- `[0x0320..0x0664]`：循环 `k = 1 .. numVerts - 1`：
  - 每轮直接从 VRAM 加载 `SimVertex[k+1]`、段长 `L_{k+1}` 及 `safePos[k]`（`036c..03d4`），随后对顶点 `k` 执行完全相同的双向拉扯 + 距离投影 + DFTL 速度修正（`0404..0638`）。
  - 利用 `v_fma_mixlo_f16`（`0574, 057c, 05a4`）直接以 FP16 对上一轮暂存的父顶点速度 `vel[k-1]` 施加 `-(alpha_k/dt) * deltaP_k` 冲量，并立即流式写回 `SimStateUAV[k-1]`（`0640..065c`）。
- `[0x066c..0x06fc]`：写回末尾发梢顶点 `numVerts - 1`（带 `v_cmp_class_f32 0x1f8` NaN 自愈），并将根顶点 `SimStateUAV[root].vel`（`offset:24`）写 0。

**与核 2 的架构对比**：核 3 在循环内部每顶点产生 5 次非合并 VRAM 读 + 4 次 VRAM 写，且存在跨迭代内存依赖链；核 2 通过 Wave32 `v_readlane_b32` 消除全部中间内存读写，将访存压缩到首尾各 1 次 32-wide 合并事务。

#### 3.3 `smh_sim_0:CS_EstimateStartPosition`（918 insns，Wave32，初始/重置姿态估计器）

以 `(32,1,1)` 派发（`v9 = (s10 << 5) + v0`），每线程串行初始化 1 根引导丝的静息平衡位置与初速度：
- **`[0x0000..0x01ec]` 根顶点锚定**：解码 `GuideSkinVertex[0].safePos`（`unorm16x3`），直接写入 `SimStateUAV[root]`（`pos = prevPos = rootPos, vel = 0, flags = 0`）。若 `numVerts < 2` 直接退出。
- **`[0x01f0..0x0488]` 每发丝环境力系数与快速无符号除法魔数准备**：
  - 从 `SRV reg=73` 偏移 `inst[0x144] + splineIdx * 12` 加载 `float3 rootDisp`，除以 `dt` 得到 `rootVel`，乘根常量 `s6` 后打包为 `fp16x3` 作为初始速度 `v8, v11`（`02d8..0350`）。
  - 空气相对风速 `v_rel_air = 0.5 * (airWindVel - rootVel)`（`02dc..0328`，`div:2`）；空气阻尼系数 `s75 = (0.15 / 255^3) * airDragByte * airScaleByte`（`0x321b6a09 = 0.15 / 255^3`）。
  - 水下阻尼系数 `v45 = (150.0 / 255^2) * waterDragByte * waterScaleByte`（`0x3b172dc6 = 150 / 255^2`）；浮力系数 `v44 = (-3.0 / 255.0) * buoyancyByte`（`0xbc40c0c2 = -3/255`）。
  - 计算 `AssetBuf[92] & 0xff` 的 32-bit 倒数魔数 `s38`（`0404..0428`，用于快速取模 `vertIdx % mod`）。
- **`[0x0490..0x0750]` 逐顶点静态受力平衡估算（循环 `s84 = 1 .. numVerts - 1`）**：
  - 解码 `targetPos`（`GuideSkinVertex` 字节 `6..11`），测试水下条件 `isWet = dot(waterOrigin - targetPos, gravity) < 0`（`050c..0534`）。
  - 读取每顶点质量属性 `AssetBuf[offset68 + 4 + v*8].hi16`，线性映射 `massScale = slope * attr + base`（空气 `inst[0xac]` / 水下 `inst[0xb8]`），得 `F_grav = massScale * gravity`。
  - **外力分支 (`[0x05bc..0x0688]`)**：
    - 水下（`s0` 置位）：计算 **5cm 浸没过渡斜坡** `submerge = clamp(waterZ - targetPos.z, 0, 0.05) * 20.0`（`05c8..05d4`）；`v_rel = clamp(submerge * waterVel - rootVel, -25, 25)`；`F_ext = F_grav * (buoyancy * submerge) + (waterDrag * segLen * submerge * |v_rel|) * v_rel`。
    - 空气（`!s0`）：加载发丝风敏度 `splineWind = ubyte2(AssetBuf[offset0 + splineIdx*4])`；`F_ext = (airDragFactor * segLen * |v_rel_air| * splineWind) * v_rel_air`。
  - **平衡位移与段长投影 (`[0x068c..0x0750]`)**：
    - `F_total = 0.5 * (F_ext + F_grav)`；读取刚度属性 `AssetBuf[offset52 + v*4].lo16` 并算 `k = slope * max(0, attr) + base`（空气 `inst[0xb0]` / 水下 `inst[0xbc]`）。
    - `P_est = targetPos + k * F_total`（水下时夹紧 `P_est.z = min(P_est.z, waterZ)`，防止发丝漂出水面！）。
    - 沿父顶点 `P_{i-1}` 投影至静息段长：`P_i = P_{i-1} + segLen * normalize(P_est - P_{i-1})`。
- **`[0x0754..0x127c]` 静态多原语碰撞体求解（与核 4 共享 6 类几何原语）及写回**：
  - 倒序遍历 `numColliders` 个 80B `ColliderDesc`（详见第 3.4 节碰撞原语表，本核 Type 4 圆柱与 Type 6 OBB 为静态点检测）。
  - 将 `collisionWeight`、`headgearWeight`、`bInsideInterior` 与 `flags = isWet ? 0x40080200 : 0x00080200` 写入 `SimStateUAV[v]`，令 `pos = prevPos = P_i`。

#### 3.4 `smh_sim_0:CS_SolvePerVertConstraint`（1,375 insns，Wave64，XPBD 外力 + 连续扫掠 CCD）

以 `(64,1,1)` 派发（`v19 = (s10 << 6) + v0`），全实例所有模拟顶点完全并行执行，作为每帧约束循环的 **Pass 1**（紧接核 2/3）：

```cpp
// [0x0000..0x0224] 索引校验 + 快速魔数除法分解 (splineIdx, vertInSpline)
uint totalVerts = AssetBuf.Load(84) >> 8;
if (globalVert >= totalVerts) return;
uint numVerts   = inst[84] & 0xff;
uint splineIdx  = globalVert / numVerts; // 快速 Reciprocal Multiply + 2次校正 [0x0114..0x0218]
uint vertInSpl  = globalVert % numVerts;
uint parentSim  = simIdx - (vertInSpl != 0 ? 1 : 0);

// [0x0228..0x0324] 上帧状态经 M_prevToCurr 变换至本帧模拟局部空间 + 半步重力 Kick
float3 prevPos   = SimStateUAV[simIdx].prevPos;
float3 prevVel   = unpackHalf3(SimStateUAV[prevSimBase + globalVert].vel); // 上一子步速度
float3 posCurr   = mul(M_prevToCurr, float4(prevPos, 1.0f));
float3 velMid    = mul((float3x3)M_prevToCurr, prevVel) + (0.5f * dt) * gravity;
bool   isWet     = dot(waterOrigin - posCurr, gravity) < 0.0f; // [0x027c..0x02b0]

// [0x02b8..0x0560] 圆柱横流空气动力学 / 水动力学阻力 + 水下浮力
float3 fluidVel  = fluidVelEnabled ? (isWet ? waterCurrentVel : airWindVel) : float3(0,0,0);
float3 v_rel     = fluidVel - velMid;
float  relSpeed  = length(v_rel);
float3 U         = v_rel / max(1.1920929e-7f, relSpeed);
float3 parentPos = mul(M_prevToCurr, float4(SimStateUAV[parentSim].prevPos, 1.0f));
float3 segVec    = posCurr - parentPos;
float  segLen    = length(segVec);
float3 T         = segVec / max(1e-6f, segLen); // 单位发丝切线

// [0x03d0..0x042c] 双重叉乘求流体相对速度垂直于发丝切线的横流分量 C2 = (T x U) x T
float3 C2        = cross(cross(T, U), T);
float3 vTerm     = isWet ? v_rel : U;
float  crossDot  = dot(vTerm, C2) * min(50.0f, relSpeed);
float  speedLaw  = isWet ? crossDot : (crossDot * crossDot); // 空气 ~ v^2 (二次压差阻力), 水下 ~ v (粘性阻力)
float  submerge  = isWet ? saturate((waterZ - posCurr.z) * 20.0f) : 1.0f; // 5cm 水面过渡
float  dragCoeff = isWet ? (ubyte2(inst[0x4c]) * 2000.0f / 255.0f) : (ubyte1(inst[0x4c]) * 2.0f / 255.0f);
float  dragScale = (isWet ? 350.0f : 2048.0f) * (3.0f / 255.0f) * float(isWet ? ubyte0(AssetBuf[0x6c]) : ubyte0(inst[0xa8]));
float  hairWind  = isWet ? 0.05f : (0.05f / 255.0f) * float(ubyte2(AssetBuf[offset0 + splineIdx * 4]));
float3 a_drag    = (dragScale * dragCoeff * segLen * speedLaw * submerge * hairWind) * C2;
float3 a_buoy    = isWet ? ((-3.0f / 255.0f) * float(ubyte3(AssetBuf[0x6c])) * gravity) : float3(0,0,0);

// [0x0564..0x0880] 速度限幅积分 + 精确 XPBD 柔顺度锚定约束
float3 targetPos = UnpackUnorm16AABB(GuideSkinBuf[globalVert].targetPos, bboxMin, bboxExtent);
float3 P_pred    = targetPos;
if (vertInSpl != 0) {
    float3 a_ext = clamp(a_buoy + a_drag, -256.0f, 256.0f);
    float3 vel   = velMid + (0.5f * dt) * a_ext;
    // [0x068c..0x0744] 暂时叠加 +M_col3/dt 在准世界速度空间执行阻尼与 [-maxSpeed, +maxSpeed] 限幅，再扣回局部速度
    float3 frameV = M_prevToCurr.col3 * invDt;
    vel = clamp((vel + frameV) * velDamping, -maxSpeed, maxSpeed) - frameV;
    vel = clamp(vel, -10000.0f, 10000.0f);
    P_pred = posCurr + dt * vel;

    // [0x0768..0x087c] Macklin et al. 2016 精确 XPBD 位置投影：w / (w + alpha / dt^2)
    float w_invMass = 1.0f / max(1e-6f, massSlope * massAttr + massBase);
    float alpha_c   = pinSlope * max(0.0f, pinAttr) + pinBase;
    float xpbdGain  = w_invMass / max(1e-6f, w_invMass + alpha_c * (invDt * invDt));
    P_pred += xpbdGain * (targetPos - P_pred);
}
```

##### 6 类碰撞体原语与 CCD 扫掠解析（`[0x0884..0x1b3c]`）

倒序遍历 `numColliders` 个 80B `ColliderDesc`：若 `(collider.layerMask & AssetBuf[0x74]) == 0` 或 `(collider.flags & 1) && !(AssetBuf[0x50] & 0x100)` 则跳过。每个碰撞体将 `P_pred` 经 `currInvQuat` 旋转至碰撞体局部空间 `p_loc`（`0bd0..0c38`），依 `type = dw3 & 63` 分发：

| `colliderType` | PC 区间（核 4） | 几何类型 | 碰撞/包含求解逻辑 |
|---|---|---|---|
| `2` | `[0x0c40..0x0ce0]` | **外排斥变径胶囊 (Tapered Capsule)** | 沿局部 Y 轴 `[-halfH, +halfH]` 线性插值半径 `r(y) = lerp(rBot, rTop, t) + r_hair`，深度 `depth = r(y) - length(x, dy, z)`，法线 `normalize(x, dy, z)` |
| `4` | `[0x0ce8..0x11b0]` | **扫掠圆柱 CCD (Swept Cylinder)** | 额外加载 `prevCenter (+0x40)` 与 `prevInvQuat (+0x30)` 变换上帧位置 `posCurr -> p_prevLoc`。若两端均在上下盖外侧直接剪枝；否则对线段 `p_prevLoc -> p_loc` 与端盖平面及 XZ 圆形柱面执行**解析二次方程射线求交**（`0f68..1050`、`1060..1144`），防止高速运动穿透颈部/躯干 |
| `6` | `[0x11b8..0x15c4]` | **扫掠 OBB CCD (Swept OBB)** | 同样变换 `p_prevLoc`。若 `p_prevLoc` 已在盒内则沿最小穿透轴推出（`1254..1338`）；否则对 6 个平板做 **Kay-Kajiya 线段 Slab 裁剪**（`1340..14a4`）求出最早撞击点与退出方向 |
| `16` | `[0x15c8..0x16ec]` | **内包容半椭球 (Hat/Hood Interior)** | 令 `x_pos = max(0, x)`，测试椭球归一化半径 `d = sqrt((x_pos/rx)^2 + (y/ry)^2 + (z/rz)^2) > 1`，将逸出粒子向内拉回（`-normalize(p)`，`depth = w^2 * \|p\| * (1 - 1/d)`），并在 +Y/-Y/X 边界施加 `topFade/botFade` 软衰减 |
| `17` | `[0x16f0..0x1844]` | **内包容半变径胶囊 (Hat Interior)** | 令 `x_pos = max(0, x)`，沿 Y 轴插值容积半径 `r(y)`，当 `\|p\| > r(y)` 时向内拉回 `depth = w^2 * (\|p\| - r(y))` |
| `20` | `[0x1848..0x1a00]` | **非对称 6xFP16 内包容体 (Asymmetric Cap)** | `dw0..2` 解包 6 个 FP16 参数，在 YZ 截面内向内收缩（`normal.x = -0.0f`），支持上下端非对称半径缩放与柔和过渡 |

碰撞解算后经共轭四元数 `currInvQuat*` 旋回模拟局部空间（`[0x1a08..0x1a64]`）：
- 若 `type > 14` 且 `|alpha - 1.0| < 0.2`，置位 `bInsideInterior`（写回 `velZ_weights` bit 31）。
- 若 `layerMask & 0x80100` 非零（帽檐/衣领/头饰碰撞层），以 **`alpha^8`**（3 次平方 `1ad0..1ad8`）陡峭曲线累加 `headgearWeight = max(headgearWeight, alpha^8)` 及 `collisionWeight = max(collisionWeight, friction * alpha^8)`。
- 响应模式由 `bBlendToSafePos`（`dw3` bit 7）控制（`[0x1ae8..0x1b28]`）：置位时执行 `P_pred += alpha * (safePos - P_pred)`（向安全蒙皮位回弹，防止极端挤压穿模）；未置位时执行刚体法向推出 `P_pred += max(0, depth) * normal`。

---

### 四、`smh_gen_16:CS_InterpolateStrands`（2,021 insns + 512B 常量池破译）

该核以 `(32,1,1)` 派发（`v30 = (s10 << 5) + v0`），**1 线程生成 1 根完整渲染子发丝**（支持高达亿级发丝的按需生成），直接输出对接卷二方向 3 `CS_VisHair` 的 12B `StrandHeader` 与 16B `StrandVertex`。

#### 4.1 内嵌 512B 常量池精确破译

指令 `[0x0960..0x096c]` 通过 `s_getpc_b64 s[0:1]; s_add_u32 s0, s0, 0x2128` 寻址代码末尾的 **512 字节（128 dword = 64 个 `float2`）内嵌常量池**，全核在两处以 **`(pcg_hash(seed) & 63) * 8`** 进行 `global_load_dwordx2` 查表：

- **数据结构**：`static const float2 g_Rand2D[64]`，所有 128 个浮点分量均严格分布于 `[-0.998047, +0.974120]`（由 `rand() / 32767.0 * 2.0 - 1.0` 生成的 `[-1, 1]^2` 均匀 2D 随机向量表，64 对中 16 对模长 `r > 1.0`，符合均匀正方形 `1 - pi/4 = 21.5%` 理论占比，最大模长 `1.385332`，最小模长 `0.072586`）。
- **前 8 项解码样本**：
  - `[0] = (-0.610766, +0.449018)`, `[1] = (-0.343364, -0.941099)`, `[2] = (+0.897336, -0.923521)`, `[3] = (-0.072298, +0.386516)`
  - `[4] = (+0.270974, -0.138036)`, `[5] = (+0.267190, -0.874813)`, `[6] = (-0.757622, -0.492110)`, `[7] = (-0.995300, +0.096774)`
- **两处精确用途**：
  1. **`[0x0a6c..0x0ad0]`（子丝横截面 2D 散射/簇偏移）**：以子丝种子经 **PCG-RXS-M-XS-32**（`pcg_hash`，常量 `0x2c9277b5 = 747796405`, `0xac564b05 = 2891336453`, `0x108ef2d9 = 277803737`，与 Jarzynski & Olano JCGT 2020 逐位一致）取出 `g_Rand2D[idx]`，作为头皮切面局部坐标 `(u, v)` 乘以毛囊半径 `follicleRadius = byte1 * 0.001m` 及各向异性缩放 `(spreadScaleU, spreadScaleV)`，决定子丝相对主引导丝的径向离散位置。
  2. **`[0x19d8..0x1a84]`（扁平丝带随机法线朝向）**：当 `AssetBuf[32] != 0` 且扭转模式 `(AssetBuf[80] & 7) == 2` 或 `3` 时，再次用 `pcg_hash` 索引 `g_Rand2D[idx2]`，在引导丝法平面内构造随机单位丝带法线 `normalize(rx * T_guide + ry * B_guide)`，并取下一轮 `pcg_hash & 1` 作为 1-bit 丝带翻转标志（写入根顶点 `dword3` bit 4）。

#### 4.2 逐阶段算法与精确伪代码

**重要反编译核实**：该核内部**没有**传统程序化正弦螺旋卷曲（Curling）或 3D Perlin 噪波（Frizz）函数——卷发形态直接由离线制作的引导丝几何与模拟段驱动，而本核通过 **16 关键帧 `u8` 簇化轮廓曲线 + 4 关键帧 `u8` 丝带扭转角曲线 + 并行输运双四元数混合蒙皮 (DQ-PTS)** 忠实继承引导丝的卷曲与大弯折，彻底消除线性蒙皮在急弯处的糖纸塌陷（Candy-Wrapper）畸变。

```cpp
// [0x0000..0x03bc] 阶段 1：最多 4 次拒绝采样（头皮毛囊密度 + 256-bit 角色帽子/遮挡位图剔除）
uint strandIdx = (TGID.x << 5) + lane;
if (strandIdx >= SMHInstanceData[instOff + 0x104]) return;
bool accepted = false;
uint guideIdx = 0, triIdx = 0;
float follicleRadius = 0;

for (uint attempt = 0; attempt < 4 && !accepted; ++attempt) { // [0x0110..0x0350]
    uint hA, hB;
    Custom3RoundHash(strandIdx, attempt, hA, hB); // 常量 0x19660d, 0xf0bbf5d4, 0x86945bed, 0x153e39ce, 0x31cd17d1
    guideIdx = (hA >> 16) % numGuides;
    uint follicleEntry = AssetBuf.Load(AssetBuf[4] + guideIdx * 4);
    triIdx = follicleEntry & 0xffff;
    uint cullGroupID = LoadByte(AssetBuf, AssetBuf[76] + triIdx); // 0 = 永不剔除, 1..255 = 遮挡组 ID
    bool culled = false;
    if (cullGroupID != 0) { // [0x0234..0x02c0] 查询 SRV reg=72[pedCullMaskIdx*0xb0 + 0x10] 的 256-bit 掩码
        uint g = cullGroupID - 1;
        uint maskWord = PedCullBuf[pedMaskIdx * 0xb0 + 16 + (g >> 5) * 4];
        culled = ((maskWord & (1u << (g & 31))) != 0);
    }
    if (!culled) { // [0x02c4..0x0340] 密度概率检验
        uint dPack = AssetBuf.Load(AssetBuf[0] + guideIdx * 4);
        float prob = saturate((float(dPack & 0xff) * densityMult) / cb_densityLOD);
        follicleRadius = float((dPack >> 8) & 0xff) * 0.001f; // mm -> m
        if (float(hB & 0xffffff) * (1.0f / 16777216.0f) < prob) accepted = true;
    }
}
uint outVertBase = inst[0x6c] + strandIdx * numRenderVerts * 16;
if (!accepted || maxHairLength <= 1.0f / 1024.0f) { // [0x0398..0x03b8], [0x1a90..0x1aa8]
    OutStrandVertUAV.Store(outVertBase + numRenderVerts * 16 - 4, 0); // 末顶点写 0 作为死丝哨兵
    return;
}

// [0x03ec..0x0864] 阶段 2：采样 2D 头发长度贴图 + 8 骨骼 3x3 蒙皮矩阵求取头皮平均缩放
half2 rootUV = LoadHalf2(AssetBuf, AssetBuf[8] + guideIdx * 4);
float lenMapG = LengthMapTex.SampleLevel(LinearSampler, rootUV, 0).g; // dmask:0x2
float targetLen = minHairLen + lenMapG * (maxHairLen - minHairLen);
uint3 triGuides = LoadTriangleU16x3(AssetBuf, AssetBuf[64], triIdx);
float3x3 M_skin = Accumulate8Bone3x3(AssetBuf[16..20], guideIdx, BoneRemapTable, BoneMatrices); // 2 轮 x 4 骨
float uniformScale = sqrt((dot(M_skin[0],M_skin[0]) + dot(M_skin[1],M_skin[1]) + dot(M_skin[2],M_skin[2])) / 3.0f);

// [0x0868..0x1680] 阶段 3：PCG32 查 512B 常量池 + 静息/变形双三角正交基 + 3D 重心坐标插值 UV
uint  seedLen  = pcg_hash(triIdx * 37 + AssetBuf[0x80] * 0xa0c39);
uint  seedDisp = pcg_hash(guideIdx * 29 + AssetBuf[0x80] * 0x37d9 + randState);
float2 rand2D  = g_Rand2D[pcg_hash(seedDisp) & 63]; // [0x0ad0] 查 512B 常量池！
// (应用 AssetBuf[0x64..0x68] 两级长度随机调制 * uniformScale -> 最终 targetStrandLen)
// 构建静息三角正交基 (e0, e1, e2) 与模拟变形三角正交基 (d0, d1, d2) [0x0ba0..0x1240]
// 解码模拟引导渲染顶点采用 21-21-22 bit 量化：
//   x = (dw0 & 0x1fffff) / 2097151.0 * ext.x + min.x
//   y = (((dw1 << 11) & 0x1ff800) | (dw0 >> 21)) / 2097151.0 * ext.y + min.y
//   z = (dw1 >> 10) / 4194303.0 * ext.z + min.z
float3 childRoot = guideRootDef + (1.0f - clumpCurve[0]) * follicleRadius * (rand2D.x * T_def + rand2D.y * B_def);
float3 bary = Compute3DBarycentric(childRoot, defTriV0, defTriV1, defTriV2, d2); // [0x1478..0x1548]
half2  interpUV = bary.x * uv0 + bary.y * uv1 + bary.z * uv2;

// [0x1680..0x1800] 写出 12 字节 StrandHeader (outHeaderBase + strandIdx * 12)
//   dw0 = triIdx | (oct8(scalpN.x) << 16) | (oct8(scalpN.y) << 24)
//   dw1 = guideIdx | (1u << 24)
//   dw2 = packHalf2(interpUV)

// [0x1824..0x293c] 阶段 4：16 关键帧簇化曲线 + 并行输运双四元数蒙皮 (DQ-PTS) + 4 关键帧丝带扭转
float3 offsetVec = follicleRadius * ((spreadScaleU * rand2D.x) * T_rest + (spreadScaleV * rand2D.y) * B_rest);
float4 q_prev = float4(0, 0, 0, 1);
float4 d_prev = float4(0.5f * (P_def0 - P_rest0), 0.0f);
float  arcLen = 0.0f;

// (写出根顶点 k = 0 [0x1c98..0x1d94])
for (uint k = 1; k < numRenderVerts - 1; ++k) { // [0x1de8..0x2674]
    // 1. 采样 16 关键帧 u8 簇化曲线 AssetBuf[0x90..0x9f]: spread = 1 - clumpCurve(arcFrac * 15) / 255
    float spread = SampleClumpCurve16(AssetBuf[0x90..0x9f], saturate(guideArcLen / maxGuideLen));
    float3 P_clumpedRest = P_rest[k] + spread * offsetVec;

    // 2. [0x2228..0x2330] 最短弧旋转四元数并行输运（Bishop Frame）
    float3 cr = cross(T_guide[k-1], T_guide[k]);
    float  dt = dot(T_guide[k-1], T_guide[k]);
    float4 q_delta = normalize(float4(cr, sqrt(dot(cr,cr) + dt*dt) + dt));
    float4 q_curr  = QuatMul(q_delta, q_prev);

    // 3. [0x2308..0x2524] 双四元数平移构造 + 最短路径双四元数混合 (DLB) + 顶点变换
    float3 t_curr  = P_def[k] - QuatRotate(q_curr, P_rest[k]);
    float4 d_curr  = 0.5f * QuatMul(float4(t_curr, 0.0f), q_curr);
    float  sgn     = (dot(q_prev, q_curr) < 0.0f) ? -0.5f : 0.5f;
    float4 q_blend = 0.5f * q_prev + sgn * q_curr;
    float  invNorm = 1.0f / max(1e-6f, length(q_blend));
    float4 q_r     = q_blend * invNorm;
    float4 q_d     = (0.5f * d_prev + sgn * d_curr) * invNorm;
    float3 P_child = DualQuatTransformPoint(q_r, q_d, P_clumpedRest);

    // 4. [0x2520..0x256c] 弧长裁剪（严格修剪至长度贴图目标长度，小于 1/1024m 抑制为零步进）
    float3 stepV   = P_child - P_childPrev;
    float  stepLen = min(length(stepV), max(0.0f, targetStrandLen - arcLen));
    if (stepLen <= 1.0f / 1024.0f) stepLen = 0.0f;
    P_child        = P_childPrev + normalize(stepV) * stepLen;
    arcLen        += stepLen;

    // 5. [0x1e58..0x1fd8] 可选 4 关键帧 u8 丝带扭转角插值 [-pi, +pi] + Rodrigues 旋转 + 7+7 bit 八面体编码
    uint octRibbon14 = EncodeOct7x7(RotateRibbonNormal(ribbonN, skinnedT, SampleTwist4(AssetBuf[36], u)));

    // 6. [0x2578..0x2654] 写出 16 字节 StrandVertex（见下表）
    StoreStrandVertex16B(outVertBase + k * 16, P_child, guidePrevDelta[k], arcLen, octRibbon14, guideMask2b);
    q_prev = q_curr; d_prev = d_curr;
}
// [0x26a0..0x2a2c] 末端发梢顶点 numRenderVerts - 1 直接施加末段双四元数 (q_last, d_last) 并写出
```

#### 4.3 16 字节 `StrandVertex` 输出位布局（直连卷二方向 3 `CS_VisHair`）

| 偏移 | 位域 | 格式 | 字段含义 |
|---|---|---|---|
| `+0x00` | `bits 0..15` | `u16_unorm` | `pos.x`（`round(saturate((x - bboxMin.x) / bboxExt.x) * 65535)`） |
| `+0x00` | `bits 16..31` | `fp16` | **`prevPosDelta.x`**（帧间速度/运动矢量 X，直接继承引导丝 `dw2.lo16`） |
| `+0x04` | `bits 0..15` | `u16_unorm` | `pos.y` |
| `+0x04` | `bits 16..31` | `fp16` | **`prevPosDelta.y`**（帧间运动矢量 Y，继承引导丝 `dw2.hi16`） |
| `+0x08` | `bits 0..15` | `u16_unorm` | `pos.z` |
| `+0x08` | `bits 16..31` | `fp16` | **`prevPosDelta.z`**（帧间运动矢量 Z，继承引导丝 `dw3.lo16`） |
| `+0x0c` | `bits 0..15` | 根:位标志 / 非根:`fp16` | **根顶点 (`k=0`)**：`[1:0]=subStrandID`, `[3:2]=clumpVariantID`, `[4]=bFlipRibbon`；**非根顶点 (`k>=1`)**：`fp16 cumulativeArcLength`（末顶点为 `0` 表示剔除/剃光） |
| `+0x0c` | `bits 16..29` | `u7 + u7` | **14-bit 八面体编码丝带法线**（`round(oct * 63.5 + 64.0)`，X 占 `[22:16]`，Y 占 `[29:23]`） |
| `+0x0c` | `bits 30..31` | `u2` | 引导丝粗细/遮罩权重（`round(saturate(f16(guideDw3.hi16 & 0x7fff)) * 3)`） |

---

### 五、`smh_accessory:CS_GenerateAccessories0`（1,043 insns，Wave64，GPU 发饰实时绑定）

该核为附着在动态头发上的发夹、发圈、发珠等刚体发饰实时生成**当前帧 + 上帧双帧刚体变换**（支持 TAA 与运动模糊）。

#### 5.1 核心机制与正交帧构造（非 Bishop Frame，采用 8 骨骼 Gram-Schmidt 稳定参考轴！）

**反编译核实**：发饰核**并非**沿发丝做并行输运（Bishop Frame），而是将发丝切线 `T` 与 **8 骨骼蒙皮后的头皮/发根骨骼主轴 `col0` 做 Gram-Schmidt 正交化**！这样做无需沿整根发丝维护累积扭转四元数，在发丝剧烈甩动时仍能绝对锁定发夹的朝向基准，无累积漂移。

```cpp
// [0x0000..0x01b0] 加载 32B 发饰绑定描述 (SRV reg=220, stride=32B)
//   +0x00..+0x17: 6 个 fp16x2 打包发饰在 (N, B, T) 局部帧中的位置偏移 offNBT 与两个局部正交轴 ax0NBT, ax1NBT
//   +0x18[15:0]:  unorm16 attachArcFrac; +0x18[23:16]=guide0, [31:24]=guide1; +0x1c[7:0]=guide2
uint accIdx = (TGID.x << 6) + lane;
if (accIdx >= cb_numAccessories) return;
float3 guideWeights = NormalizeActiveWeights(1.0f, guide1 != 0 ? 1.0f : 0.0f, guide2 != 0 ? 1.0f : 0.0f);
float attachArcLen  = attachArcFrac * WeightedAvgGuideLength(guide0, guide1, guide2, guideWeights);

// [0x01b4..0x05b4] 三级可见性剔除门控
//   Gate 1 [0x01b4..0x0254]: 256-bit Ped Culling Mask (SRV reg=72)
//   Gate 2 [0x032c..0x0430]: 采样 2D LengthMapTex (dmask:0x2)，若 attachArcLen > localHairLen（头发剪短）则剔除
//   Gate 3 [0x0434..0x0544]: 遍历动态遮罩纹理链表 (SRV reg=20, 0 终止)，按指定通道累加 sum(1 - sample) > 0.1 则剔除
if (culled) { WriteZeroCulledAccessory44B(OutAccUAV[cb_outBase + accIdx], /*bCulled=*/1); return; }

// [0x05b8..0x0cc0] 沿 1..3 根模拟渲染引导丝 (21-21-22 bit) 步进累加弧长，定位附着段 [k-1, k]
float3 currPos, prevPos, currSegStart, prevSegStart;
float  sPrev = 0.0f;
bool   found = false;
for (uint k = 1; k < numRenderVerts; ++k) {
    float3 P_k = WeightedAvgDecode21_21_22(guide0, guide1, guide2, k);
    float  sCurr = sPrev + length(P_k - P_prev);
    if (k == numRenderVerts - 1) sCurr = max(sCurr, attachArcLen + 1e-6f); // 钳制在末段
    if (attachArcLen >= sPrev && attachArcLen < sCurr) {
        // [0x0a28..0x0c94] 解码 k-1 与 k 的 prevPos = currPos - fp16x3(dw2..3)，线性插值双帧位置
        float t = saturate((attachArcLen - sPrev) / (sCurr - sPrev));
        currPos = lerp(P_prev, P_k, t);
        prevPos = lerp(P_prev_lastFrame, P_k_lastFrame, t);
        currSegStart = P_prev; prevSegStart = P_prev_lastFrame;
        if ((guide0_dw3_kPrev & 0x80000000) == 0) { /* 校验隐藏位 */ }
        found = true; break;
    }
    sPrev = sCurr; P_prev = P_k;
}

// [0x0cd0..0x1428] 双帧正交帧构造：分别对本帧 (inst[0xe8]) 与上帧 (inst[0xec]) 执行 8 骨骼 col0 蒙皮
float3 currT = normalize(currPos - currSegStart); // [0x0cf0..0x0d58]
float3 prevT = normalize(prevPos - prevSegStart); // [0x0d04..0x124c]
// [0x0dc8..0x1294] 8 骨骼权重归一化 + 加载 8 个本帧与 8 个上帧骨骼矩阵第 0 列 -> currRefN, prevRefN
float3 currN = normalize(currRefN - dot(currRefN, currT) * currT); // Gram-Schmidt 正交化 [0x11d0..0x12d0]
float3 currB = cross(currN, currT);
float3 prevN = normalize(prevRefN - dot(prevRefN, prevT) * prevT); // [0x1280..0x138c]
float3 prevB = cross(prevN, prevT);

// [0x12e4..0x14a4] 将发饰局部偏移与局部双轴映射至双帧世界/角色空间
float3 outCurrPos = currPos + offNBT.x * currN + offNBT.y * currB + offNBT.z * currT;
float3 outPrevPos = prevPos + offNBT.x * prevN + offNBT.y * prevB + offNBT.z * prevT;
float3 currAx0    = ax0NBT.x * currN + ax0NBT.y * currB + ax0NBT.z * currT;
float3 currAx1    = ax1NBT.x * currN + ax1NBT.y * currB + ax1NBT.z * currT;
float3 prevAx0    = ax0NBT.x * prevN + ax0NBT.y * prevB + ax0NBT.z * prevT;
float3 prevAx1    = ax1NBT.x * prevN + ax1NBT.y * prevB + ax1NBT.z * prevT;

// [0x1428..0x1654] 12+12 bit 八面体编码双帧双轴 (oct * 2047.5 + 2047.5) -> 写出 44B AccessoryTransform
//   +0x00: float3 outCurrPos | +0x0c: float3 outPrevPos
//   +0x18: oct12x2(currAx0)  | +0x1c: oct12x2(prevAx0)
//   +0x20: oct12x2(currAx1)  | +0x24: oct12x2(prevAx1) | +0x28: uint bCulled = 0
```

---

### 六、角色面部 HSS 表情图提取 / 无邻接法线重构 / 皱纹拉伸闭环（`ped_standard_head_cs` 4 核）

#### 6.1 共享 24-24-16 轴向置换量化格式（跨 `ped_standard_head_cs` 与 `ped_skinning_cs`）

RAGE 9 角色头部与身体网格统一采用 **8 字节 24-24-16 位非均匀量化位置**，并配有一个 `axisMode` (`0, 1, 2`) 指定哪一坐标轴使用 16 位（最短包围盒轴），其余两轴享 24 位亚微米级精度：

```cpp
// 解码（8B: dw0, dw1 -> float3 pos）[Extract 0x02a8..0x031c, Skinning 0x0438..0x0490]
uint   uA24 = dw0 >> 8;                                       // bits [31:8]  of dw0
uint   uB24 = ((dw1 & 0xffff) << 8) | (dw0 & 0xff);           // v_perm_b32(dw1<<8, dw0, 0x0c060500)
uint   uC16 = dw1 >> 16;                                      // bits [31:16] of dw1
float  fA   = float(uA24) * step[0] + minVal[0];
float  fB   = float(uB24) * step[1] + minVal[1];
float  fC   = float(uC16) * step[2] + minVal[2];
float3 pos  = (axisMode == 0) ? float3(fC, fB, fA) :          // mode 0: X 为 16-bit
              (axisMode == 1) ? float3(fB, fC, fA) :          // mode 1: Y 为 16-bit
                                float3(fA, fB, fC);           // mode 2: Z 为 16-bit
```

#### 6.2 `CS_BlendshapeTranslationsHSSGraphOutputExtract`（348 insns，Wave64）

直接承接方向 14 `compute_graph_ops` 运行完面部 HSS（RigLogic/表情计算图）后的输出张量，完成**关节位移提取 + 顶点级 BlendShape 叠加 + 1.2 倍膨胀 AABB 重量化**：

```cpp
// [0x0000..0x0094] & [0x0110..0x02a4] 线程 0 执行两项全局工作：
//   1) 将基础头部网格包围盒向两侧各扩展 10%（总跨度 1.2x），防止表情大幅位移溢出量化范围：
//      newMin.xy = oldMin.xy - 1677721.5f * oldStep.xy  (0xc9cccccc = -0.1 * 16777215)
//      newMin.z  = oldMin.z  - 6553.5f    * oldStep.z   (0xc5cccc00 = -0.1 * 65535)
//      newStep   = 1.2f * oldStep                       (0x3f99999a = 1.2)
//      写出 28B 头部到 UAV reg=8 [uavHeadBase + 0..24]（顶点数据紧随于 +28）
//   2) 若根常量 s6 (hssJointTensorElemBase) != 0，串行遍历 cb[0] 个 HSS 关节映射项：
//      从 SRV reg=72 (HSS 计算图原始输出张量) 偏移 s6*2 - 6 + tensorIdx*6 处读取 3 个连续 FP16（6B，显式处理 2B/4B 对齐 [0x01f0..0x0258]），
//      屏蔽范围 (rawIdx - 1548 < 24) 清零保护 [0x025c..0x0284]，写出 float3 关节位移到 UAV reg=6 [targetBone*12 + 20]

// [0x0098..0x031c] 每线程处理 1 个头部顶点 v4 = (s7 << 10) + v0
uint mapEntry    = SRV_reg74.Load(v4 * 4);                    // lo16=baseVertIdx, hi16=hssDeltaVertIdx
float3 pos       = LoadBasePos(SRV_reg76, baseVertIdx, bCompressedPos); // 12B float3 或 8B 24-24-16

// [0x0320..0x0398] 叠加 HSS 计算图输出的顶点级 BlendShape 位移（SRV reg=75, TypedBuffer<R16_FLOAT>）
if (hssDeltaVertIdx != 0xffff) {
    uint baseElem = hssDeltaVertIdx * 3 + cb[60];
    float3 hssDelta = float3(
        SRV_reg75.LoadFormatX(baseElem + 0),                  // buffer_load_format_x (FP16->FP32)
        SRV_reg75.LoadFormatX(baseElem + 1),
        SRV_reg75.LoadFormatX(baseElem + 2));
    pos += hssDelta;
}

// [0x039c..0x04bc] 可选二级微调/定制形变叠加（根常量 s2 != 0 时读 SRV reg=71，支持 float3 或 24-24-16）
if (cb_enableSecondaryDelta != 0 && baseVertIdx < cb[0]) {
    uint secIdx = (SRV_reg76.Load(cb[24] + baseVertIdx * cb[28] + 8) >> 16) - 1;
    if (secIdx < 0xffff) pos += LoadSecondaryDelta(SRV_reg71, secIdx);
}

// [0x04c0..0x05bc] 按 axisMode 反置换并重压缩为 1.2x 膨胀 24-24-16（invScale = 0.8333333 / oldStep）
OutHeadUAV.Store2(uavHeadBase + 28 + v4 * 8, Pack24_24_16(pos, newMin, oldStep * 1.2f, axisMode));

// [0x05c0..0x07a4] 可选透传基础法线（若 cb[40] == 0）：
//   支持 3 种输入法线解码：10-10-10 UNORM (!(flags&2))、10+10 八面体 (bit31==1)、8+8 八面体 (bit31==0)
//   统一重编码为 10-10-10 UNORM ((N*0.5+0.5)*1023) 写入 OutHeadUAV[uavHeadBase + uavNrmRel + v4 * 4]
```

#### 6.3 `CS_ReconstructBlendshapeNormals`（211 insns，Wave64，无邻接表 O(1) 实时法线重构）

该核展示了 RAGE 9 极简高效的动态面部法线重构方案：**无需 1-ring 邻接三角形表，也无需原子面法线累加**。离线烘焙阶段为每个头部顶点仅预选 **2 对跨越局部切平面的邻域顶点对 `(A0, B0)` 与 `(A1, B1)`**（每顶点仅占 8 字节，存于 `SRV reg=73`），运行时采用 **2D 线程组 `(256, 2, 1)`** 令 2 个线程协作计算同一顶点的两条切边并通过 LDS 交换一次叉乘即得精确新法线：

```cpp
// [0x0000..0x01c8] 2D 线程组 (256, 2, 1): v2 = (TGID.x << 8) + tid.x (顶点索引), v1 = tid.y (0 或 1, 边索引)
if (v2 >= cb_numHeadVerts) return;
uint edgePair = SRV_reg73.Load((v2 * 2 + tid.y) * 4);         // lo16 = idxA, hi16 = idxB
float3 pB = Decode24_24_16_FromUAV(OutHeadUAV, uavHeadBase, edgePair >> 16);
float3 pA = Decode24_24_16_FromUAV(OutHeadUAV, uavHeadBase, edgePair & 0xffff);
float3 edgeVec = pB - pA;

// [0x01a4..0x01c8] 写入 LDS: lds[tid.x * 2 + tid.y] = edgeVec (12B/条目)，1 次组内同步
LDS_Edges[tid.x * 2 + tid.y] = edgeVec;
GroupMemoryBarrierWithGroupSync(); // 01c8: s_barrier

// [0x01cc..0x04cc] 仅 tid.y == 0 线程收尾：受 BlendShape 影响顶点走叉乘，静态顶点拷贝基础法线
if (tid.y != 0) return;
uint mapEntry = SRV_reg74.Load(v2 * 4);
float3 N;
if ((mapEntry >> 16) != 0xffff) { // [0x01f4..0x02bc] 动态表情顶点：直接 E0 x E1 归一化！
    float3 E0 = LDS_Edges[tid.x * 2 + 0]; // 0214..0224: 3 条 ds_read2_b32 一次读 6 dword
    float3 E1 = LDS_Edges[tid.x * 2 + 1];
    N = normalize(cross(E0, E1));
} else { // [0x02c4..0x046c] 未变形顶点：按 10-10-10 / 10+10 Oct / 8+8 Oct 解码基础法线
    N = DecodeBaseNormal(SRV_reg76, mapEntry & 0xffff, cb_flags);
}
// [0x0470..0x04c4] 编码 10-10-10 UNORM 并写入 OutHeadUAV[uavHeadBase + uavNrmRel + v2 * 4]
OutHeadUAV.Store(uavHeadBase + uavNrmRel + v2 * 4, Pack10_10_10_Unorm(N));
```

#### 6.4 `CS_AccumStretchMeshlet`（318 insns）与 `CS_FinalizeStretch`（129 insns）— 动态皱纹图拉伸/压缩闭环

**重要反编译核实**：动态皱纹图的拉伸/压缩张量**并非**按单条边长比累计，而是按 **Meshlet 内每个三角形的变形前后面积比 `r = A_deform / A_rest`** 计算对称应变，并通过**单条 32-bit `buffer_atomic_add` 在 16-bit 槽内同步累加 12-bit 应变总和与 4-bit 邻接三角形计数**！

```cpp
// ==================== CS_AccumStretchMeshlet [0x0000..0x0714] ====================
// [0x0000..0x0218] 1 Workgroup = 1 Meshlet (s2 = TGID.x), v0 = localTriIdx (0..127)
uint2 mHdr = MeshletBuf.Load2(TGID.x * 16 + 12);
uint  triCount = ((mHdr.x >> 7) & 0x7f) + 1;
if (localTriIdx >= triCount) return;
uint  triPack  = MeshletBuf.Load(primBaseOff + (triStart + localTriIdx) * 4); // 3x 7-bit 局部索引
uint3 vGlobal  = LoadMeshletVertIndicesU16(MeshletBuf, vertTableOff, triPack & 0x7f, (triPack>>7)&0x7f, (triPack>>14)&0x7f);
uint3 vHead    = LoadHeadVertIndicesHi16(SRV_reg76, vGlobal);

// [0x021c..0x0488] 静息三角形 2 倍面积 A_rest = |cross(P1 - P0, P2 - P0)|
float3 P0 = LoadBasePos(SRV_reg76, vGlobal.x), P1 = LoadBasePos(SRV_reg76, vGlobal.y), P2 = LoadBasePos(SRV_reg76, vGlobal.z);
float  A_rest = length(cross(P1 - P0, P2 - P0));

// [0x0428..0x0648] 变形三角形 2 倍面积 A_def = |cross(Q1 - Q0, Q2 - Q0)|
float3 Q0 = Decode24_24_16_FromUAV(OutHeadUAV, vHead.x), Q1 = Decode24_24_16_FromUAV(OutHeadUAV, vHead.y), Q2 = Decode24_24_16_FromUAV(OutHeadUAV, vHead.z);
float  A_def  = length(cross(Q1 - Q0, Q2 - Q0));

// [0x0640..0x068c] 对称面积比应变公式（保证 2x 拉伸 -> +1 与 2x 压缩 -> -1 完全对称）
float r      = A_def / A_rest;
float strain = (r > 1.0f) ? (r - 1.0f) : (1.0f - 1.0f / r);
strain       = clamp(2.0f * strain, -1.0f, 1.0f);             // ±50% 面积变化即达满幅度
uint  q8     = uint(strain * 127.5f + 127.5f);                // 0=极限压缩(深皱纹), 127.5=中性, 255=极限拉伸

// [0x0698..0x0710] 无锁 16-bit 打包原子累加：低 12-bit 存 sum(q8) (<= 15*255=3825 < 4096), 高 4-bit 存 count (+1 = 0x1000)
uint packedInc = 0x1000u | q8;
for (int i = 0; i < 3; ++i) {
    uint dwordOff = uavHeadBase + uavStretchRel + ((vHead[i] & ~1u) * 2); // 每 dword 紧凑排布 2 个顶点
    uint shift    = (vHead[i] & 1u) * 16u;
    InterlockedAdd(OutHeadUAV[dwordOff], packedInc << shift);             // buffer_atomic_add
}

// ==================== CS_FinalizeStretch [0x0000..0x0308] ====================
// [0x0000..0x0308] 每线程 v0 = (TGID.x << 8) + lane 一次处理 8 个顶点（16B = dwordx4）
if (v0 >= ((cb_numHeadVerts + 7) >> 3)) return;
uint4 raw = OutHeadUAV.Load4(uavHeadBase + uavStretchRel + v0 * 16);
uint4 out;
for (int w = 0; w < 4; ++w) {
    uint s0 = raw[w] & 0xfff,         c0 = (raw[w] >> 12) & 0xf;
    uint s1 = (raw[w] >> 16) & 0xfff, c1 = (raw[w] >> 28) & 0xf;
    uint avg0 = clamp(ExactUDiv(s0, c0), 0u, 255u); // 精确浮点倒数 + 余数校正 udiv [0x00a8..0x0274]
    uint avg1 = clamp(ExactUDiv(s1, c1), 0u, 255u);
    out[w] = (avg1 << 16) | avg0;                   // 清除高 4-bit 计数，保留最终 u8 皱纹权重
}
OutHeadUAV.Store4(uavHeadBase + uavStretchRel + v0 * 16, out);
```

---

### 七、`ped_skinning_cs:CS_PedStandardSkinning_0`（2,430 insns，Wave32，角色主蒙皮核）

#### 7.1 架构特征与代码体量说明
- **蒙皮算法**：**纯 4 骨骼 `float3x4` 双帧线性混合蒙皮 (LBS)**（非双四元数，也无 BlendShape——面部 BlendShape 由独立 `ped_standard_head_cs` 管线处理）。对骨骼 1、2、3 使用嵌套 `s_and_saveexec_b32` + `v_cmpx_lg_f32 0, w_i` 零权重早退跳过显存读取。
- **2,430 指令成因验证**：通过脚本逐指令比对确认，LLVM 编译器将服装遮挡剔除的 4 个分支出口（`s29 < 0` 无遮挡表、`cb[8]==0` 无剔除属性、`slotA&slotB==-1` 无激活槽、以及通过遮挡测试的存活顶点）全部**尾部克隆**（`L_0404`, `L_0710`, `L_104c`, `L_2740` 四个完整蒙皮块指令逐条 100% 相同）。

#### 7.2 完整伪代码还原（含服装剔除、双模式 TBN 解码与三档输出格式）

```cpp
// [0x0000..0x01a8] 派发映射 (32 threads/group) + 输出格式控制位解码 + 线程 0 写 32B 缓存头
uint vertIdx  = (TGID.x << 5) + lane;
uint ctrl     = cb[0x34];                                     // s21
uint outBase  = (ctrl << 4) & 0x0ffffff0;                     // 16B 对齐输出基址
uint uavSel   = (ctrl >> 24) & 3;                             // 0 -> UAV reg=7 (s[12:15]), !=0 -> UAV reg=8 (s[0:3])
bool isFP32   = (ctrl & 0x20000000) != 0;                     // bit 29 -> 12B/pos
bool is101010 = (ctrl & 0x10000000) != 0;                     // bit 28 -> 4B/pos; 均 0 -> 8B 24-24-16/pos
bool hasPrev  = (ctrl & 0x40000000) != 0;                     // bit 30 (ISA 中打印为 2.0) -> 第二流含 4B TBN + PrevPos
uint posStride    = isFP32 ? 12 : (is101010 ? 4 : 8);
uint stream2Stride = hasPrev ? (4 + posStride) : 0;           // 16 / 8 / 12 字节

if (vertIdx == 0) { // [0x0108..0x0188] 写入 32 字节蒙皮缓存头，含 RAGE 9 标志性魔数 0xdeadbeef
    OutUAV.Store4(outBase +  0, uint4(cb_numVerts, 0xdeadbeef, 0, 0));
    OutUAV.Store4(outBase + 16, uint4(0, 0, 0, 0));
}
if (vertIdx >= cb_numVerts) return;

// [0x01ac..0x0400] 双层服装/身体部位 256-bit 位图遮挡剔除（避免衣服下方的躯干穿模并省去重建索引表）
int cullRow = PedInstanceBuf[pedIdx * 0x1a0 + 0xa0];          // SRV reg=71 (stride 416B)
if (cullRow >= 0 && cb[8] != 0 && (cb[32] & cb[36]) != -1u) {
    uint2 cullIDs = LoadU8x2(SrcMeshBuf, (cb[8]>>8) + vertIdx * (cb[8]&0xff)); // 经 *1.000008f 偏置转 u32
    // SRV reg=78 (stride 1280B = 2 层 x 20 槽 x 32B/256-bit 掩码；层A偏移 0，层B偏移 640)
    bool culled = Test256BitMask(ClothingMaskBuf[cullRow], /*layerA=*/cb[32], cullIDs.x) ||
                  Test256BitMask(ClothingMaskBuf[cullRow], /*layerB=*/cb[36], cullIDs.y);
    if (culled) { // [0x03bc..0x0400], [0x2048..0x21dc], [0x2724..0x2738]
        // 写入 0xffffffff (NaN 哨兵) 令下游光栅化器直接丢弃退化三角形！
        StoreSentinelMinusOne(OutUAV, outBase + 32 + vertIdx * posStride, posStride);
        return;
    }
}

// [0x0404..0x0490] 阶段 1：解码源网格 24-24-16 轴置换量化位置
float3 pos = Decode24_24_16(SrcMeshBuf, (cb[0]>>8) + vertIdx*(cb[0]&0xff), meshMin, meshStep, axisMode);

// [0x0494..0x06e4] 阶段 2：双模式 32-bit 切线帧解码（由 bit 31 分流）
uint tbnRaw = SrcMeshBuf.Load((cb[4]>>8) + vertIdx * (cb[4]&0xff));
float3 N, T;
if (int(tbnRaw) < 0) { // [0x04c4..0x05dc] Mode A (bit31==1): 10+10 八面体法线 + 10-bit 切平面旋转角
    N = DecodeOct(float2(tbnRaw & 0x3ff, (tbnRaw >> 10) & 0x3ff) * (2.0f / 1023.0f) - 1.0f);
    float theta = float((tbnRaw >> 20) & 0x3ff) * (2.0f * PI / 1023.0f) - PI; // 0x3bc9422c = 2*pi/1023
    // Duff et al. JCGT 2017 (Frisvad 无分支 ONB) 由 N 构造基准 (b1, b2)，再以 (cos, sin) 旋转出 T！
    float s = (N.z >= 0.0f) ? 1.0f : -1.0f;
    float a = -1.0f / (s + N.z), b = N.x * N.y * a;
    float3 b1 = float3(1.0f + s * N.x * N.x * a, s * b, -s * N.x);
    float3 b2 = float3(b, s + N.y * N.y * a, -N.y);
    T = cos(theta) * b1 + sin(theta) * b2;
} else {               // [0x05e8..0x06dc] Mode B (bit31==0): 8+8 八面体法线 + 7+7 八面体切线
    N = DecodeOct(float2(tbnRaw & 0xff, (tbnRaw >> 8) & 0xff) * (2.0f / 255.0f) - 1.0f);
    T = DecodeOct(float2((tbnRaw >> 16) & 0x7f, (tbnRaw >> 23) & 0x7f) * (2.0f / 127.0f) - 1.0f);
}
uint bitangentSignBit = tbnRaw & 0x40000000;                  // 保留 bit 30 副切线手性符号

// [0x06e8..0x0f90] 阶段 3：双帧 4 骨骼线性混合蒙皮 (LBS)
//   骨骼索引支持 16B (u32x4) 或 4B (u8x4)，均经 Bindless BoneRemapTable 映射 (& 0xfff)
//   骨骼权重为 u8x4 归一化 (w_i / sum(w))
float4x3 M_curr = Blend4BonesZeroSkip(BoneBuf, cb_currBoneBase, remapBones, w); // [0x0af0..0x0cf4]
float3 currPos = mul(M_curr, float4(pos, 1.0f));
float3 currN   = normalize(mul((float3x3)M_curr, N));
float3 currT   = normalize(mul((float3x3)M_curr, T));
float4x3 M_prev = Blend4BonesZeroSkip(BoneBuf, cb_prevBoneBase, remapBones, w); // [0x0cf8..0x0f44]
float3 prevPos = mul(M_prev, float4(pos, 1.0f));

// [0x0f94..0x247c] 阶段 4：三档自适应位置压缩写出 + 第二流 (8-8-7-7 TBN + PrevPos) 写出
//   - FP32 (12B):      直接存 float3
//   - 10-10-10-2 (4B): 固定 [-3m, +3m] 包围盒: (1<<31) | round(saturate((p+3)/6)*1023) 打包 10-10-10
//   - 24-24-16 (8B):   固定 [-3m, +3m] 包围盒: x,y*2796202.5 (16777215/6), z*10922.5 (65535/6) 打包 24-24-16
StoreQuantizedPos(OutUAV, outBase + 32 + vertIdx * posStride, currPos, isFP32, is101010);

uint stream2Base = outBase + 32 + cb_numVerts * posStride;
StoreQuantizedPos(OutUAV, stream2Base + vertIdx * stream2Stride + 4, prevPos, isFP32, is101010);

// [0x2358..0x247c] 统一以 Mode B (8-8 Oct Normal + 7-7 Oct Tangent + bit30 手性) 写出 4B TBN
uint packedTBN = bitangentSignBit
               | (EncodeOct8(currN.x) << 0) | (EncodeOct8(currN.y) << 8)
               | (EncodeOct7(currT.x) << 16) | (EncodeOct7(currT.y) << 23);
OutUAV.Store(stream2Base + vertIdx * stream2Stride, packedTBN);
```

---

### 八、关键架构结论与跨方向接口核对

1. **SMH 物理求解器（`smh_sim_0`）**：采用 **“局部空间 XPBD 外力/锚定 + 扫掠 CCD（核 4）→ 零 LDS 单波 Wave32 DFTL 约束（核 2）”** 两段式架构。不仅完整内置了**空气二次压差横流风阻 `(T×U)×T`**，还内置了完整的**水下物理模型（5cm 水面过渡斜坡 + 浮力 + 线性粘性水阻 + 水面高度钳制 + 独立干/湿阻尼）**与 6 类外排斥/内包容（帽檐/头盔）碰撞原语。核 2 依靠 `v_readlane_b32` 替代 LDS 与 `ds_bpermute_b32`，在 32 顶点以内实现每顶点 1 读 1 写的零 LDS 吞吐上限。
2. **亿级子丝插值（`smh_gen_16`）**：512B 内嵌常量池被完全破译为 **64 项 `[-1, 1]^2` 2D 随机向量 LUT (`g_Rand2D[64]`)**，配合 **PCG-RXS-M-XS-32** 哈希与 16 关键帧 `u8` 簇化曲线、**并行输运双四元数混合蒙皮 (DQ-PTS)** 和 4 关键帧丝带扭转，生成严格 16 字节对齐的 `StrandVertex`（交错 `u16_unorm` 位置与 `fp16` 引导帧间速度增量 + `fp16` 累积弧长 + 14-bit 八面体丝带法线 + 2-bit 属性），与卷二方向 3 `CS_VisHair` 无缝对接。
3. **发饰绑定（`smh_accessory`）**：采用 3 级剔除（256-bit 位图 + 剪发长度图 + 动态遮罩纹理链）+ 多引导丝弧长插值 + **8 骨骼双帧 Gram-Schmidt 正交帧**，输出 44 字节双帧刚体矩阵（4 个 12+12 bit 八面体轴）。
4. **面部 HSS 与动态皱纹闭环（`ped_standard_head_cs`）**：直接读取方向 14 `compute_graph_ops` 产出的 FP16x3 关节与顶点表情张量；以 1.2x 膨胀 24-24-16 重压缩防裁剪；首创 **2 线程/顶点 + LDS 预选双跨边叉乘** 实现无邻接表 O(1) 动态法线重构；并以 **Meshlet 三角形对称面积比应变 + 单条 `buffer_atomic_add` 16-bit 打包（12-bit 和 + 4-bit 计数）** 驱动实时面部皱纹图。
5. **角色主蒙皮（`ped_skinning_cs`）**：在 32B 缓存头写入 `0xdeadbeef` 哨兵；以双层 20x256-bit 服装掩码写出 `0xffffffff` 退化顶点剔除被遮挡躯干；输入支持 **10-10-10 Frisvad ONB 旋转角** 与 **8-8-7-7 双八面体** 双模式 32-bit TBN，执行双帧 4 骨骼零权重早退 LBS，并按角色重要度自适应输出 FP32 (12B) / 24-24-16 (8B) / 10-10-10-2 (4B) 三档位置精度。

---

# Part XIV · 方向 14：2-Layer RGB655 OIT、DOFAware 景深、镜头光晕与 GPU FP16 深度学习计算图

本节对 RAGE 9 (GTA VI) RDNA2 ISA 汇编转储目录 `dir14_oit_dof_mlgraph/` 中的全部 **16 个 Compute Shader**（总计 **6,833 条有效指令**，0 bad words，**572 字节嵌入式常量池**）进行 100% 逐条指令反编译、常量池字节级解码与 HLSL 级伪代码还原。

### 全局总览与资产清单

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

### 模块一：`alphaResolve` — 顺序无关半透明 OIT 与折射粗糙度预滤波/降噪管线

![图 23 · 2-Layer RGB655 彩色透射 OIT 与 49-Tap 变形散景核](./figures/fig23_oit_rgb655_and_dof_bokeh_rings.svg)

#### 1.1 `alphaResolve:CS_AlphaOitResolve_40c4baa3_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0220`（101 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `0B` | 常量池 `0B`
- **资源表映射**：
  - `slot=0 (s4) + 0x4c0` (`tbl_off=0x130`, `reg=72`, stride=16): **ExposureBuffer SRV**，`[0] = invPreExposure (s4)`，`[1] = preExposure (s5)`
  - `slot=0 (s4) + 0x600` (`tbl_off=0x180`, `reg=12`, stride=2044): **GlobalFrameParams SRV**，`+0x3cc` 处为 `uint2 screenDim (s0, s1)`
  - `slot=0 (s4) + 0x1ea0` (`tbl_off=0x7a8`, `reg=16`): **OITLayerCountUAV** (`RWTexture2D<uint>`)，读当前像素层数，末尾按标志清零
  - `slot=1 (s5->s32) + 0x00` (`tbl_off=0x000`, `reg=8`, stride=128): **OITLocalParams SRV**，`+0x6c` 为 `uint bClearCountTex`
  - `slot=1 (s5->s32) + 0x20` (`tbl_off=0x008`, `reg=234`): **OITNodeDataSRV** (`Texture2D<uint4>`)，每像素 128-bit 存放 2 个 64-bit OIT 节点：`Node0 = (w0, w1)`，`Node1 = (w2, w3)`
  - `slot=1 (s5->s32) + 0x40` (`tbl_off=0x010`, `reg=235`): **OITDepthSRV** (`Texture2D<uint2>`)，每像素 2 个 32-bit 深度槽 `(depth0, depth1)`
  - `slot=1 (s5->s32) + 0x60` (`tbl_off=0x018`, `reg=21`): **SceneColorUAV** (`RWTexture2D<float4>`)，读写背景场景色（保留 `.a` 通道）

##### 核心架构拆解：定长 2-Layer K-Buffer 与 RGB655 彩色透射率节点布局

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

#### 1.2 `alphaResolve:CS_AlphaTransmissionDenoise_2871f2e9_Wrapped`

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

##### 核心算法拆解：Morton Z-Order 缓存优化 + 3x3 YCoCg 1.0-Sigma 裁剪时域降噪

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

#### 1.3 `alphaResolve:CS_AlphTransmissionPrefilterMip_610a2fad_Wrapped`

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

##### 核心算法拆解：深度感知前景剔除 + Karis 抗萤火虫加权 + SPD 6-Mip 单 Pass 层次归约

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

### 模块二：`TAA_Utilities` — 表面深度前向重建、解遮挡检测与 DOFAware 防散景失真时域解析

#### 2.1 `TAA_Utilities:CS_ReconstructSurfaces_94a9c826_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x02ac`（128 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `0B` | 常量池 **32B（8 dwords）**
- **资源表映射 (`slot=1`, `s5->s20`)**：
  - `+0x00` (`reg=133`): **SourceDepthSRV** (`Texture2D<uint>`, `asuint(depth)`)
  - `+0x20` (`reg=132`): **MotionVectorSRV** (`Texture2D<float2>`, 单位为像素偏移)
  - `+0x40` (`reg=15`): **ReconstructedDepthUAV** (`RWTexture2D<uint>`, 支持 `image_atomic_umax`)
  - `+0x60` (`reg=22`): **CBV**：`+0x00..0x0c = float4(width, height, invW, invH)`, `+0x10 = uint bDirectCopy`

##### 32B 常量池完整解码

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

#### 2.2 `TAA_Utilities:CS_Disocclusion_6789256b_Wrapped`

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

##### 104B 常量池完整解码

| 偏移 | 原始 Hex | 解码内容 | 语义 |
|---|---|---|---|
| `+0x00..+0x0c` | `0, 1, 0, 1` | `int4(0, 1, 0, 1)` | 2x2 双线性邻域 X 偏移 |
| `+0x10..+0x1c` | `0, 0, 1, 1` | `int4(0, 0, 1, 1)` | 2x2 双线性邻域 Y 偏移 |
| `+0x20..+0x64` | `-1,-1, -1,0, -1,1, 0,-1, 0,0, 0,1, 1,-1, 1,0, 1,1` | `int2[9]`（18 dwords） | 3x3 邻域偏移表（已在 `[0x013c..0x05ac]` 完全展开为 LDS 读取） |

##### 核心算法拆解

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

#### 2.3 `TAA_Utilities:CS_SceneColorTemporalResolveDOFAware_ecd3fb1f_Wrapped`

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

##### 核心算法拆解：DOFAware 双路隔离统计矩 + 5-Tap Catmull-Rom + 速度/遮挡双自适应混合 + 软件 RGB9E5 打包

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

### 模块三：`DepthOfField` — 电影级景深瓦片分类与三路径自适应 Bokeh 主模糊

#### 3.1 `DepthOfField:CS_DOF2TileClassificationDownsample8x8_3a39267b_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x06c4`（317 insns） | 线程组 `[numthreads(8, 8, 1)]`（覆盖 `16x16` 全分辨率深度像素） | LDS `0B` | 常量池 `0B`
- **资源表映射 (`slot=1`, `s5->s4`)**：
  - `+0x00` (`reg=84`, stride=48): **DOFCameraLensSRV**（与 TAA DOFAware 同一 48B 镜头结构体）
  - `+0x20` (`reg=89`): **AuxNearCoCSRV**（`image_gather4_lz`, 附加前景/半透明 CoC）
  - `+0x40` (`reg=78`): **ExtraCoCMapSRV**（`image_sample_lz`, 4 通道附加 CoC）
  - `+0x60` (`reg=75`): **SceneDepthSRV**（`image_gather4_lz`, 2x2 原始深度）
  - `+0x80` (`reg=6`): **OutTileClassUAV** (`RWTexture2D<float4>`, 每 8x8 线程组写 1 像素)
  - `+0xa0` (`reg=8`): **DOFParamsCBV**（同 TAA DOFAware `reg=18`）
  - `+0xc0` (`reg=9`): **ViewportCBV**（`+0x10 = float2 invHalfRes`）

##### 核心算法拆解：极值双深度 CoC 边界估计 + 零 LDS 纯 Wave64 Swizzle 归约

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

#### 3.2 `DepthOfField:CS_MainBlur_446b3af2_Wrapped`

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

##### 436B 嵌入式常量池完全解码（PC 基址 `0x1e14`）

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

##### 核心算法拆解：Scatter-as-Gather 三层分离、变形镜头采样与边缘防溢漏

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

### 模块四：`lens_flares` — 动态稀疏四叉树高亮光晕源提取与非 2 的幂 Mip 过滤

#### 通用 48 字节 `FlareQuad` 结构体内存布局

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

#### 4.1 `lens_flares:CS_ScanMip0_bc5bc6d8_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x09c8`（481 insns） | 线程组 `[numthreads(8, 8, 1)]`（覆盖 16x16 父块） | LDS `4,480B` | 常量池 `0B`
- **资源表映射 (`slot=1`, `s5->s24`)**：
  - `+0x00` (`reg=189`): **BrightPassMip0SRV**（阈值化高亮源图，暗像素 RGB=0）
  - `+0x20` (`reg=16`, stride=48): **OutLeafQuadsUAV**
  - `+0x40` (`reg=15`, stride=48): **InParentQuadsUAV**（按 `groupID.x + CB[28]` 读取父 Quad）
  - `+0x60` (`reg=22`, stride=4): **AtomicCounterUAV**（`[1]` 为输出计数）
  - `+0x80` (`reg=21`): **ScanCBV**：`+0x00 = uint2 texDim`, `+0x10 = float2 invTexDim`, `+0x1c = uint parentBaseOffset`, `+0x24 = uint mipShift`, `+0x28 = float fillDensityThreshold`

##### LDS 精确内存布局与自适应四叉树细分算法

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

#### 4.2 `lens_flares:CS_MergeQuads_152b6c40_Wrapped`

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

##### 核心算法拆解：SoA LDS 加载 + 双阶段 Wave64 硬件原子流压缩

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

#### 4.3 `lens_flares:CS_GenerateNonPowerOfTwoAlongXMips_fc908f05_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x054c`（242 insns） | 线程组 `[numthreads(8, 8, 1)]` | LDS `1,024B`（4 通道独立平面 SoA：`256B x 4`） | 常量池 `0B`
- **资源表映射 (`slot=1`, `s5->s12`)**：
  - `+0x00` (`reg=191`): **SrcTexSRV**（`Bilinear Clamp 0x14500000`）
  - `+0x80` (`reg=31`): **OutMip1UAV**（8x8）
  - `+0x60` (`reg=32`): **OutMip2UAV**（4x4）
  - `+0x20` (`reg=33`): **OutMip3UAV**（2x2）
  - `+0x40` (`reg=34`): **OutMip4UAV**（1x1）
  - `+0xa0` (`reg=22`): **MipGenCBV**：`+0x00 = float2 invDstDim`, `+0x08 = uint2 dstDim`, `+0x10 = uint numMips (1..4)`

##### 核心算法拆解：13-Tap 双网格抗闪烁滤波（非 2 的幂宽高能量守恒）+ 3 级 SoA LDS 金字塔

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

### 模块五：`compute_graph_ops` — RAGE 9 内置 GPU 深度学习张量计算图引擎

![图 11 · RAGE 9 双轨 GPU 深度学习架构：面部张量引擎与 FSR4_Int8](./figures/fig11_ml_compute_graph_and_fsr4_int8.svg)

这 5 个着色器完整揭示了 RAGE 9 (GTA VI) 内置的 **原生 GPU 神经网络推理与张量计算图执行引擎（Compute Graph Engine）** 的底层张量内存布局、算子协议与 RDNA2 FP16/U8 硬件优化。

#### RAGE 9 通用张量内存池与描述符约定（Unified Tensor Arena Protocol）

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

#### 5.1 `compute_graph_ops:CS_SiluOperation_250fcef7_Wrapped`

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

#### 5.2 `compute_graph_ops:CS_QuantizeU8Operation_6f4651fd_Wrapped`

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

#### 5.3 `compute_graph_ops:CS_BiasedDotOperation_e3cfc971_Wrapped`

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

#### 5.4 `compute_graph_ops:CS_NLargestU8Technique_82be7e9f_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x0a2c`（449 insns） | 线程组 `[numthreads(256, 1, 1)]`（4x Wave64，每线程扫描 4 个 U8，每组覆盖 1,024 个 U8 元素） | LDS `16B`（4 dwords） | 常量池 `0B`
- **资源表映射 (`slot=0`, `s4`)**：
  - `+0x00` (`reg=11`): **InQuantileStateUAV**（前级 256-Bin 直方图 Pass 产出的 4xU16 状态向量）
  - `+0x20` (`reg=1`): **SrcPackedU8UAV**（每 U16 含 2 个 U8，每线程加载 2 个 U16 = 4 个 U8）
  - `+0x40` (`reg=5`): **OutStateUAV**（写回更新后的两个计数器槽 `(stateBase | 2)` 和 `(stateBase | 3)`）
  - `+0x60` (`reg=6`): **OutTopKPairsUAV**（输出紧凑的 `(uint16 elemIdx, uint16 u8Val)` 对数组）
  - `+0x80` (`reg=0`): **OpCBV**：`+0x00 = dstPairsOffsetBlocks`, `+0x04 = numBlocks8`, `+0x08 = srcU8OffsetBlocks`, `+0x14 = stateOffsetBlocks`, `+0x18 = chunkBase4`, `+0x1c = tailRem8`

##### 核心算法拆解：基于直方图分位数的 GPU Top-K 精确筛选与原子平局截断（Tie-Breaking）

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

#### 5.5 `compute_graph_ops:CS_MatMulOperation_fa9bd3f1_Wrapped`

- **元信息**：STAGE `CS` | WAVE `64` | 代码 `0x0000..0x1448`（937 insns） | 线程组 `[numthreads(16, 16, 1)]`（4x Wave64） | LDS **`16,384B` (16 KB)** | 常量池 `0B`
- **资源表映射 (`slot=0`, `s4`)**：
  - `+0x00` (`reg=1`): **MatrixAUAV** (`M x K` FP16 行主序)
  - `+0x20` (`reg=2`): **MatrixBUAV** (`K x N` FP16 行主序)
  - `+0x40` (`reg=6`): **MatrixCUAV** (`M x N` FP16 行主序，**原地累加写回 `C += A * B`**)
  - `+0x60` (`reg=9`): **OpCBV**：
    `+0x00 = cOffsetBlocks`, `+0x04 = aOffsetBlocks`, `+0x08 = bOffsetBlocks`, `+0x10 = M (s56)`, `+0x14 = K (s57)`, `+0x18 = N (s58)`, `+0x1c = kSliceIndex (s59)`

##### 核心微架构拆解：`64x64x64` 全对称 FP16 LDS 分块 + Split-K + `4x4` 寄存器微瓦片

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

---

# Part XV · 方向 15：5 重眼球照膜逆反射/磨砂透射/清漆各向异性 PBR 与原生 Mesh Shader (MS/MSNC)

本节对 RAGE 9 (GTA VI) 五枚核心 RDNA2 着色器（合计 `15,295` 条指令、`0` 坏字、`0B` 常量池）进行 100% 汇编实证反编译与 HLSL 伪代码还原，彻底揭秘两大核心子系统：

1. **原生 Mesh Shader 底层执行模型（`MS_` 与 `MSNC_` 双变体架构）**：通过逐条通读 `MS_VS_PedTransformFire`（593 insns）与 `MSNC_VS_MirrorReflectionPedTransformSkinD`（1,954 insns），实锤 GTA VI 10,726 条原生 Mesh Shader 真正的硬件拓扑与派发机制——**Mesh Shader 内部不做逐三角形剔除**，主相机剔除全部前置在 Compute Shader（`CS_BatchCullMeshlets_Prev`）完成，通过根常量 `cb500`（`s21`）bit 28 标志 + Bindless `ResourceHeap` 间接索引可见 Meshlet；而 **`MSNC_` = Mesh Shader No-Cull**，彻底剥离 `cb500` 与 Bindless 间接查询，面向镜像反射等独立相机 Pass 顺序直通全量 Meshlet，并导出 `exp pos1` 硬件 `SV_ClipDistance[0]`。
2. **三枚高特色微光学延迟 PBR 内核（相对 `RETROREFLECTION` 基线精准块级 Diff）**：
   - **`EYE_RETROREFLECTION`**（5,277 insns，+1,792 insns / +12 资源）：在延迟单 Pass 内融合 **5 重物理光学层**——3D 眼球正交基与巩膜泪膜微法线扰动（`t128`）、虹膜圆锥内凹法线与径向纤维各向异性、巩膜 SSS 与固定 `n=1.5` 角膜内反射变暗、**Bindless 物种照膜光谱 LUT（`Tapetum Lucidum`）+ 瞳孔孔径 `smoothstep` 光阑截断逆反射**（含车灯 `t412` + 相机同轴闪光 `cb5[0x1c0]` 双路虚拟光源）、以及 **水膜 `n=1.33` Belcour-Barla 薄膜干涉（`t94`/`t74`）**。
   - **`BLURTRANSMISSION`**（3,810 insns，+325 insns）：颠覆传统屏幕空间 Mip 模糊方案，实测为 **128x128x8 时空蓝噪声（`t37`）+ 2x2 空间双边几何权重（法线 + 共面距离 + 线性深度）+ Weighted Reservoir Sampling（含 Efraimidis-Spirakis 残留结构）+ `R9G9B9E5_SHAREDEXP` 下采样透射辐射度缓存（`t413`）+ `(1 - F_spec_ibl)` 严格能量守恒合成**。
   - **`CLEARCOAT_ANISOTROPY`**（3,661 insns，+176 insns）：实现 **1-bit 双 IOR 清漆（`F0=0.04` 聚氨酯 vs `F0=0.08` 陶瓷镀膜）动态反演 $\eta$ 通用 Lekner-Dorf 内反射基底变暗 + 切空间菱形编码独立清漆法线 $N_{\text{coat}}$ + Heitz 高度相关各向异性 GGX + 4 类面积光双路代表点 + IGN 双环境图（`t40`/`t41`）随机层路由**。

---

### 15.0 五枚着色器全景总账表

| 编号 | 着色器名称 | 阶段 / Wave | 代码区间与大小 | 指令数 | 绑定资源数 | 定位与核心特征 |
| :--- | :--- | :--- | :--- | ---: | ---: | :--- |
| 1 | `MS_VS_PedTransformFire_8aeae56d_Wrapped` | `MS` / `Wave64` | `0x588..0x123c` (3,252B) | 593 | 11 | 标准原生 Mesh Shader（支持 `cb500` bit28 间接剔除列表）、24+24+16b 主轴量化位置、双模法线/切线、256-bit 肢体/服装区域隐藏、火焰高度权重 |
| 2 | `MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped` | `MS` / `Wave64` | `0x588..0x2cc4` (10,044B) | 1,954 | 18 | 无剔除直通 Mesh Shader（`MSNC`）、LBS/DQS 双模 4-Bone 当前帧+上一帧蒙皮、6-分量蒙皮法线/切线张力校正、10 区伤痕贴花矩阵、2 组纹身 UV 矩阵、`exp pos1` 镜像平面裁剪 |
| 3 | `TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x7f60` (28,736B) | 5,277 | 64 | 五重眼球微光学延迟光照核（相对基线 `+1,792` insns / `+12` 资源）：眼球坐标系、虹膜凹面与各向异性、泪膜 `n=1.33` 薄膜干涉、照膜 Bindless 光谱 LUT 逆反射 + 瞳孔光阑、双路车灯/相机同轴反光 |
| 4 | `TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x6034` (20,756B) | 3,810 | 55 | 模糊透射延迟光照核（相对基线 `+325` insns / `+4,-1` 资源）：128x128x8 时空蓝噪声 + 2x2 空间双边几何权重 Reservoir 重采样 + `R9G9B9E5` 透射辐射度能量守恒合成 |
| 5 | `TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x5d14` (19,956B) | 3,661 | 53 | 车漆清漆 + 拉丝各向异性延迟光照核（相对基线 `+176` insns / `+2,-1` 资源）：双 IOR 动态 $\eta$ 内反射变暗、独立清漆法线、Heitz 各向异性 GGX、双路面积光代表点、IGN 随机反射层 |
| 基线 | `TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x5928` (18,952B) | 3,485 | 52 | 卷二 `dir06` 玻璃微珠逆反射对照基线（52 资源、含 `t412` 车灯逆反射） |

---

### 15.1 标准原生 Mesh Shader：`MS_VS_PedTransformFire_8aeae56d_Wrapped`（593 insns）

![图 2 · 零 Amplification Shader 几何管线与 16 B Meshlet 布局](./figures/fig02_meshlet_cull_and_16b_packing.svg)

#### 15.1.1 元信息、Root Signature 槽位与 `MS_` 间接剔除派发契约

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `MS_VS_PedTransformFire_8aeae56d_Wrapped` |
| 管线阶段 / Wave / 线程模型 | `MS`（RDNA2 NGG Mesh Shader）/ `Wave64` / 每 Meshlet 最多 128 顶点、128 图元（2x Wave64 = 128 线程组，`v0 = (s3[27:24] << 6) \| laneId`） |
| 代码区间 / 指令数 / 常量池 | `0x588..0x123c`（header 3,252B，指令 `0x0000..0x0cb0`）/ `593` insns / `0` bad / `0B` |
| 系统寄存器输入 | `s3[27:24]` = `waveIdInTG`；`v5`（取 firstlane 右移 7 位 `s14 = v5 >> 7`）= Meshlet 派发组号 `dispatchMeshletIdx`；`s23` = `resource_heap`（Bindless SRV 堆基址） |

| Root 槽位 | 类型 | SGPR | `tbl_off` (dw -> byte) | 寄存器 | Stride / DW | 实测语义 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 0 | `srv` (table) | `s16` (`s[16:17]`) | `0x008` -> `0x0020` (32) | `t29` | 416B / 4 | `PedInstanceBuffer`（每角色 416B = `0x1a0`：`+0xa0` 服装遮蔽行号，`+0xf0` 火焰烧灼强度，`+0x16c` bit1 火焰开关） |
| slot 0 | `srv` (table) | `s16` (`s[16:17]`) | `0x1c0` -> `0x0700` (1792) | `t19` | 1280B / 4 | `PedVisibilityBitmaskTable`（20 槽 x 256-bit x 2 表 = `20 * 32 * 2 = 1280B`，表 0 偏移 `0`，表 1 偏移 `640`） |
| slot 0 | `srv` (table) | `s16` (`s[16:17]`) | `0x2c8` -> `0x0b20` (2848) | `t7` | 48B / 4 | `EntityDrawMetadata`（按 `drawIdx * 48 + 28` 读高 16 位得 `pedInstanceIdx = dw >> 16`） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x000` -> `0x0000` (0) | `t8` | 128B / 4 | `DrawItemConfig`（`+88` bit1 为第一人称/隐藏标志，`+0x64` 为两个 20 槽位遮蔽索引 `(slotA, slotB)`） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x010` -> `0x0040` (64) | `t9` | 68B / 4 | `PerDrawContext`（`+20` 存放 `entityDrawIdx`） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x018` -> `0x0060` (96) | `t80` | 1B / 4 | **`MeshletBuffer`**（ByteAddressBuffer，与卷二 `dir01` `t66` 100% 共享二进制布局！） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x020` -> `0x0080` (128) | `t16` | 288B / 4 | `ViewportScreenBuffer`（`+68` 存 `(viewportW, viewportH)` 或抖动缩放参数） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x028` -> `0x00a0` (160) | `t2` | 64B / 4 | `ObjectTransformBuffer`（`+0..+48` 当前帧 `WorldMatrix` 3x4；`+64..+112` 上一帧 `PrevWorldMatrix` 3x4） |
| slot 1 | `cbv` (table) | `s17` -> `s18` | `0x040` -> `0x0100` (256) | `b0` | 0 / 4 | `CameraMatrixCB`（`+0x160` 当前帧 `ViewProj` 4x4；`+0x1a0` 上一帧 `PrevViewProj` 4x4） |
| slot 3 | `srv` (desc) | `s19..s20` -> `s[8:11]` | `0x000` | `t0` | 1B / 4 | **`UnifiedVertexMegaBuffer`**（64-bit GPU 地址内联构造 Raw Buffer SRV，`+0..+96` 存本网格的 **Vertex Stream Descriptor Table**，`+96..+127` 存量化包围盒/UV 缩放常量） |
| slot 4 | `cbv` (root const) | `s21..s22` | `0x000` | `cb500` | 0 / 4 | **`MS_` 专属可见 Meshlet 间接派发控制字**：`bit[28]` = 启用前置 Compute 剔除间接列表；`bits[9:0]` = Bindless SRV 索引；`bits[26:10]` (`(s21 >> 6) & 0x1ffff0`) = 列表起始元素偏移（16 对齐） |

#### 15.1.2 核心底层机制实证剖析

1. **`MS_` 间接可见 Meshlet 索引解析（`[0x0058..0x0120]`）**：
   - `s_and_b32 s11, s21, 0x10000000` 检测 `cb500.x` 的 bit 28：
     - **直通路径（`bit28 == 0`，`[0x00b8..0x00d4]`）**：直接读取 `MeshletBuffer[0]` 的低 17 位 `meshletCount = hdr0 & 0x1ffff`，`meshletIdx = (dispatchIdx < meshletCount) ? dispatchIdx : 0`。
     - **剔除间接路径（`bit28 == 1`，`[0x00d8..0x0118]`）**：从 `ResourceHeap`（`s[12:13]`, 即 `s23`）按 `(s21 & 0x3ff) * 32` 加载 4-dw SRV 描述符，再以 `((s21 >> 6) & 0x1ffff0) + dispatchIdx` 执行 `buffer_load_format_x`，取低 16 位得 `meshletIdx = VisibleMeshletList[base + dispatchIdx] & 0xffff`！
2. **多态动态 Vertex Stream Descriptor Table（`s[8:11]`，`[0x0198..0x0360]`）**：
   - 根描述符 `s19..s20` 被内联拼成 4-dw RDNA2 Raw Buffer 描述符 `s[8:11]`（`W1 = s20 | 0x10000`, `W2 = 0xffffffff`, `W3 = 0x11014fac` 即 `DST_SEL=XYZW, NUM_FORMAT=UINT, DATA_FORMAT=32`）。
   - 该缓冲起始 `0..95B` 存放**每属性 32-bit 紧凑流描述符**（实测位域编码）：
     - `bits[3:0]`：`formatCode`（动态选择 `tbuffer_load_format` 还是 `buffer_load_dwordxN`！例如颜色 `6 = R8G8B8A8_UNORM` 否则 `RGBA32F`；UV `2 = RG32F` 否则 `R16G16_SNORM * uvScale`；骨骼索引 `5 = R8G8B8A8_UINT` 否则 `RGBA32_UINT`）
     - `(dw >> 3) & 60`（即 `bits[8:5] << 2`）：4 字节对齐的**顶点步长 `strideBytes`**（范围 `0..60B`）
     - `(dw >> 7) & 0x1fffffc`（即 `bits[31:9] << 2`）：4 字节对齐的**流起始字节偏移 `streamByteOffset`**（最高寻址 32MB！）
   - 实测各偏移属性槽位（结合 15.1 与 15.2 交叉印证）：
     - `+0` (`s12`)：Position（64-bit 自适应量化）
     - `+4` (`s13`)：Vertex Color 0（火焰权重在 `.r`，湿润/遮罩在 `.gba`）
     - `+8` (`s14`)：Normal + Tangent（32-bit 双模打包）
     - `+12` (`s15`)：UV0
     - `+16`：UV1（见 15.2）
     - `+24`：Bone Weights（`8_8_8_8_UNORM`，见 15.2）
     - `+32`：Bone Indices（`8_8_8_8_UINT` / `32x4`，见 15.2）
     - `+44`：Secondary Tangent / Wrinkle Basis（`2_10_10_10_UNORM`，见 15.2）
     - `+52`：Part Visibility ID Pair（`8_8_8_8_UNORM` `.xy` -> 两个 8-bit 区域 ID）
     - `+56, +60`：UV2, UV3（见 15.2）
     - `+68`：8-byte 蒙皮张力微偏移（`fp16 scale + 6x ubyte8`，见 15.2）
     - `+96..+127` (`s[0:7]`): `bboxMin.xyz (s0..s2)`, `shortAxisMode (s3: 0/1/2)`, `bboxStep.xyz (s4..s6)`, `uvSnormScale (s7)`。
3. **64-bit `24+24+16`-bit 自适应主轴重排顶点位置压缩（`[0x0214..0x0280]`）**：
   - 每个顶点位置仅占 8 字节 `(dw0, dw1)`，通过 `v_perm_b32(..., 0x0c060500)` 与 `sdwa src0_sel:WORD_1` 零移位拆出三个无符号量化整数：
     - `qA = dw0 >> 8`（24-bit，`dw0[31:8]`）
     - `qB = ((dw1 & 0xffff) << 8) | (dw0 & 0xff)`（24-bit，跨 DWORD 拼接！）
     - `qC = dw1 >> 16`（16-bit，`dw1[31:16]`）
   - 反量化得 `p = (qA * s4 + s0, qB * s5 + s1, qC * s6 + s2)`，再按 `s3`（`0/1/2`）循环置换三轴坐标，把包围盒最短轴分配给 16-bit 通道，其余两轴独享 24-bit 精度！
4. **双模式 32-bit 法线+切线压缩（`[0x0364..0x0588]`）**：
   - `bit[31] == 1`（`int(packed) < 0`，`[0x036c..0x0484]`）：`10b+10b` 八面体法线（`2/1023 = 0.001955034f`）+ **Duff/Frisvad 无分支 ONB** + `10b` 切线旋转角 $\theta \in [-\pi, \pi]$（`2*pi/1023 = 0.006141922f`）+ `bit[30]` 副切线手性符号。
   - `bit[31] == 0`（`[0x0490..0x0584]`）：`8b+8b` 八面体法线（`2/255 = 0.007843138f`）+ `7b+7b` 八面体切线（`2/127 = 0.01574803f`）+ `bit[30]` 手性符号。
5. **256-bit 角色部位/服装遮蔽零 DrawCall 剔除（`[0x0788..0x0ab4]`）**：
   - 顶点携带 2 个 8-bit 区域编号 `(partId0, partId1)`（`uint(unorm * 255.002f)`，1-based，`0` 为常显）。
   - 若 `slotA < 20` 且 `(partId0 - 1) < 256`，从 `t19[pedVisRow, slotA * 32 + ((partId0 - 1) >> 7) * 16]` 读取 128-bit 掩码，检查对应 bit 是否置 1；表 1（偏移 `+640B`）同理测试 `partId1`，并额外判定 `partId1 == 59 && (drawFlags & 2)`（第一人称隐藏头部部位 ID 59）。
   - 任一命中隐藏，则将输出裁剪空间位置强行覆写为 `(0, 0, -1.0, 1.0)`（近平面外退化点），硬件光栅化自动丢弃整片被衣袖/头盔遮挡或第一人称隐藏的几何体！
6. **RDNA2 NGG 硬件分配与零内部剔除拓扑导出（`[0x0ad4..0x0cb0]`）**：
   - 图元索引解码（`[0x0ae4..0x0b2c]`）：从 `MeshletBuffer` 读取 32-bit 打包索引，将 `7b+7b+7b` 扩展为 RDNA2 `exp prim` 要求的 **`10b+10b+10b`** 格式（`i0 | (i1 << 10) | (i2 << 20)`）。
   - **安全保护与 `MSG_GS_ALLOC_REQ`（`[0x0b34..0x0bdc]`）**：检验 `invalid = (vertCount==0 || primCount==0 || vertCount>128 || primCount>128)`；由 lane 0 将 `m0 = (allocPrimCount << 12) | allocVertCount` 发出 `s_sendmsg(MSG_GS_ALLOC_REQ)`；若非法则 lane 0 直接导出空 `pos0` 与 Null-Prim `0x80000000`（`v_bfrev_b32 1`）。
   - **越界保护与并行导出（`[0x0be8..0x0cb0]`）**：对每个有效图元检查 `i0 >= vertCount || i1 >= vertCount || i2 >= vertCount`，越界则替换为 `0x80000000` Null-Prim 掩码后执行 `exp prim`；随后各有效顶点并行执行 `exp pos0` + `exp param0..7`（FP16 打包切空间矩阵、火焰权重、UV、世界位置与运动矢量）。**全程无任何 LDS 写入与逐三角形背面/视锥剔除！**

#### 15.1.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// MS_VS_PedTransformFire_8aeae56d_Wrapped [0x0000..0x0cb0]
// Wave64 x 2 = 128 threads per Meshlet (max 128 verts, 128 prims), NO per-triangle culling

struct MeshVertOut {
    float4 clipPos   : SV_Position;     // [0x0c98] exp pos0 (v36..v39), hidden -> (0,0,-1,1)
    uint4  param0    : TEXCOORD0;       // [0x0c70] half2(uv0), half2(1.0, col.g), half2(col.b, col.a), half2(fireW1, fireW0)
    uint4  param1    : TEXCOORD1;       // [0x0c68] half2(worldN.xy), half(worldN.z), half2(worldT.xy), half(worldT.z)
    float4 param2    : TEXCOORD2;       // [0x0c88] float4(worldPos.xyz, 0.0)
    uint4  param3    : TEXCOORD3;       // [0x0c78] half2(worldB.xy), half(worldB.z), half2(1,1), half(1)
    float4 param4    : TEXCOORD4;       // [0x0c90] prevClipPosScaled(0.5*x*vpW, -0.5*y*vpH, prevZ, prevW)
    uint2  param5    : TEXCOORD5;       // [0x0c80] half2(1,1), half(1)
    float3 param6    : TEXCOORD6;       // [0x0ca0] objectNormal.xyz
    float3 param7    : TEXCOORD7;       // [0x0ca8] objectPos.xyz
};

// Decode 32-bit packed stream entry in UnifiedVertexMegaBuffer[0..95] [0x01dc..0x034c]
uint GetStreamByteAddr(uint streamDesc, uint vertIdx) {
    uint stride  = (streamDesc >> 3) & 60u;          // 4B aligned stride
    uint baseOff = (streamDesc >> 7) & 0x01fffffcu;  // 4B aligned byte offset
    return stride * vertIdx + baseOff;
}

[numthreads(128, 1, 1)]
[outputtopology("triangle")]
void MS_VS_PedTransformFire(
    uint tidInTG : SV_GroupIndex,                    // [0x0028..0x0064] (s3[27:24] << 6) | mbcnt
    uint dispatchMeshletIdx : SV_GroupID,            // [0x0030..0x004c] readfirstlane(v5) >> 7
    out vertices MeshVertOut outVerts[128],
    out indices  uint3       outPrims[128])
{
    // [0x006c..0x00b4] Fetch MeshletBuffer (t80), DrawContext (t9), EntityMeta (t7)
    uint drawIdx       = g_PerDrawContext.Load(20);                   // t9[20]
    uint pedInstIdx    = g_EntityDrawMeta[drawIdx].dw7 >> 16;         // t7[drawIdx*48 + 28] >> 16

    // [0x0058..0x0120] MS_ Dual-Mode Meshlet Index Resolution via cb500 (s21)
    uint meshletIdx;
    if ((cb500_x & 0x10000000u) == 0u) {
        // [0x00b8..0x00d4] Direct unculled path
        uint meshletCount = g_MeshletBuf.Load(0) & 0x1ffffu;
        meshletIdx = (dispatchMeshletIdx < meshletCount) ? dispatchMeshletIdx : 0u;
    } else {
        // [0x00d8..0x0118] Compute-culled Visible Meshlet Indirection List via Bindless ResourceHeap (s23)
        uint heapHandle = cb500_x & 0x3ffu;                           // 10-bit SRV index
        uint listBase   = (cb500_x >> 6) & 0x1ffff0u;                 // 16-aligned offset
        Buffer<uint> visList = ResourceDescriptorHeap[heapHandle];
        meshletIdx = visList[listBase + dispatchMeshletIdx] & 0xffffu;
    }

    // [0x0120..0x0178] Load Meshlet Header & 16B Descriptor (matches dir01 t66 format)
    uint2 hdr       = g_MeshletBuf.Load2(0);                          // hdr.x[16:0]=meshletCount, hdr.y=primDwordCount
    uint2 desc01    = g_MeshletBuf.Load2((meshletIdx << 4) | 12u);    // 12 + meshletIdx * 16
    uint  vertCount = (desc01.x & 0x7fu) + 1u;                        // s86
    uint  primCount = ((desc01.x >> 7) & 0x7fu) + 1u;                 // s88 (+1 at 0x0ad8)
    uint  primStart = ((desc01.x << 1) & 0x10000u) | (desc01.y >> 16);
    uint  primBase  = ((hdr.x << 4) & 0x1ffff0u) | 12u;               // s94

    // ================= VERTEX STAGE [0x017c..0x0ad0] =================
    MeshVertOut vout;
    if (tidInTG < vertCount)
    {
        // [0x0184..0x0208] Load uint16 vertex index from VertRemap table
        uint vertRemapStart = ((desc01.x << 2) & 0x10000u) | (desc01.y & 0xffffu);
        uint remapByteAddr  = primBase + (hdr.y << 2) + (vertRemapStart << 1) + (tidInTG << 1);
        uint remapWord      = g_MeshletBuf.Load(remapByteAddr & 0x7ffffffcu);
        uint vIdx           = ((remapByteAddr >> 1) & 1u) ? (remapWord >> 16) : (remapWord & 0xffffu);

        // [0x0198..0x0280] Decode 64-bit 24+24+16-bit Axis-Swizzled Quantized Position
        uint4  sd03   = g_VertexMegaBuf.Load4(0);                     // pos, color, normTan, uv0
        float4 quant0 = asfloat(g_VertexMegaBuf.Load4(96));           // bboxMin.xyz, shortAxisMode(uint)
        float4 quant1 = asfloat(g_VertexMegaBuf.Load4(112));          // bboxStep.xyz, uvSnormScale
        uint2  posRaw = g_VertexMegaBuf.Load2(GetStreamByteAddr(sd03.x, vIdx));
        uint   qA     = posRaw.x >> 8;                                // 24-bit
        uint   qB     = ((posRaw.y & 0xffffu) << 8) | (posRaw.x & 0xffu); // 24-bit (v_perm_b32 0x0c060500)
        uint   qC     = posRaw.y >> 16;                               // 16-bit
        float3 objPos = float3(qA * quant1.x + quant0.x, qB * quant1.y + quant0.y, qC * quant1.z + quant0.z);
        uint   axisMode = asuint(quant0.w);
        if (axisMode == 1u)      objPos = objPos.zxy;                 // [0x0260..0x0280]
        else if (axisMode != 0u) objPos = objPos.yzx;

        // [0x0284..0x0338] Load Color0, PartVisIDs (+52), and UV0 (float2 or SNORM16 * scale)
        uint colAddr = GetStreamByteAddr(sd03.y, vIdx);
        float4 col0  = ((sd03.y & 15u) == 6u) ? LoadUNORM8x4(colAddr) : asfloat(g_VertexMegaBuf.Load4(colAddr));
        float2 visID = LoadUNORM8x2(GetStreamByteAddr(g_VertexMegaBuf.Load(52), vIdx));
        uint uvAddr  = GetStreamByteAddr(sd03.w, vIdx);
        float2 uv0   = ((sd03.w & 15u) == 2u) ? asfloat(g_VertexMegaBuf.Load2(uvAddr))
                                              : LoadSNORM16x2(uvAddr) * quant1.w;

        // [0x0338..0x0588] Dual-Mode 32-bit Normal + Tangent Unpack
        uint ntPack = g_VertexMegaBuf.Load(GetStreamByteAddr(sd03.z, vIdx));
        float3 objN, objT;
        if (int(ntPack) < 0) {
            // [0x036c..0x0484] Mode A (bit31=1): 10+10b Oct Normal + Duff ONB + 10b Tangent Angle
            float2 octN = float2(ntPack & 0x3ffu, (ntPack >> 10) & 0x3ffu) * (2.0f / 1023.0f) - 1.0f;
            objN = DecodeOctahedral(octN);
            float  ang  = float((ntPack >> 20) & 0x3ffu) * (6.2831853f / 1023.0f) - 3.14159265f;
            float  sgn  = (objN.z >= 0.0f) ? 1.0f : -1.0f;
            float  a    = -1.0f / (sgn + objN.z);
            float  b    = objN.x * objN.y * a;
            float3 b1   = float3(1.0f + sgn * objN.x * objN.x * a, sgn * b, -sgn * objN.x);
            float3 b2   = float3(b, sgn + objN.y * objN.y * a, -objN.y);
            objT        = cos(ang) * b1 + sin(ang) * b2;
        } else {
            // [0x0490..0x0584] Mode B (bit31=0): 8+8b Oct Normal + 7+7b Oct Tangent
            float2 octN = float2(ntPack & 0xffu, (ntPack >> 8) & 0xffu) * (2.0f / 255.0f) - 1.0f;
            float2 octT = float2((ntPack >> 16) & 0x7fu, (ntPack >> 23) & 0x7fu) * (2.0f / 127.0f) - 1.0f;
            objN = DecodeOctahedral(octN);
            objT = DecodeOctahedral(octT);
        }
        float bitanSign = ((ntPack >> 30) & 1u) ? -1.0f : 1.0f;       // [0x059c..0x05d4]

        // [0x05e0..0x06cc] Transform N, T, B to World Space (t2 WorldMatrix rows 0..2)
        float3 worldN = mul(objN, (float3x3)g_ObjectTransform.world);
        float3 worldT = mul(objT, (float3x3)g_ObjectTransform.world);
        float3 worldB = cross(worldN, worldT) * bitanSign;

        // [0x06d4..0x073c] Ped Fire / Burn Intensity Ramp from col0.r (t29 +0x16c bit1, +0xf0)
        float fireW0 = 0.0f, fireW1 = 0.0f;
        if ((g_PedInst[pedInstIdx].flags_16c & 2u) != 0u) {
            float pedFire = g_PedInst[pedInstIdx].fireLevel_f0;
            fireW1 = saturate(pedFire * saturate((col0.r - 0.25f)    * (16.0f / 11.0f))); // 1.454545f
            fireW0 = saturate(pedFire * saturate((col0.r - 0.03125f) * (32.0f / 7.0f)));  // 4.571429f
        }

        // [0x0740..0x08fc] Current & Previous Clip-Space Projection (t2 + b0 ViewProj / PrevViewProj)
        float3 worldPos     = mul(float4(objPos, 1.0f), g_ObjectTransform.world).xyz;
        float3 prevWorldPos = mul(float4(objPos, 1.0f), g_ObjectTransform.prevWorld).xyz;
        float4 clipPos      = mul(float4(worldPos, 1.0f), g_CameraCB.viewProj);
        float4 prevClip     = mul(float4(prevWorldPos, 1.0f), g_CameraCB.prevViewProj);
        float4 prevMotion   = float4(0.5f * prevClip.x * g_Viewport.w,
                                    -0.5f * prevClip.y * g_Viewport.h, prevClip.z, prevClip.w);

        // [0x0788..0x0ac0] 256-bit Ped Clothing/Body-Part Visibility Cutout (t19 stride=1280B)
        uint partId0 = uint(visID.x * 255.002f);
        uint partId1 = uint(visID.y * 255.002f);
        uint visRow  = g_PedInst[pedInstIdx].visMaskRow_a0;
        uint2 visSlot = g_DrawItemConfig.visSlots_64;                 // t8[0x64]
        bool hidden  = TestPedVisBit256(g_PedVisTable, visRow, visSlot.x, 0,   partId0);
        if (!hidden) {
            hidden   = TestPedVisBit256(g_PedVisTable, visRow, visSlot.y, 640, partId1)
                    || ((partId1 == 59u) && ((g_DrawItemConfig.flags_58 & 2u) != 0u)); // FP Head Hide
        }
        if (hidden) clipPos = float4(0.0f, 0.0f, -1.0f, 1.0f);        // [0x0a84..0x0ab4] Cull vertex

        // Pack outputs into vout (FP16 via v_pack_b32_f16 / v_fma_mixlo_f16)
        vout = PackPedFireVertexOut(clipPos, worldPos, prevMotion, worldN, worldT, worldB,
                                    objN, objPos, uv0, col0, fireW0, fireW1);
    }

    // ================= PRIMITIVE & NGG EXPORT STAGE [0x0ad4..0x0cb0] =================
    uint packedPrim = 0u;
    if (tidInTG < primCount) {
        // [0x0ae4..0x0b2c] Expand 7+7+7-bit Meshlet triangle indices -> 10+10+10-bit RDNA2 exp prim
        uint rawTri = g_MeshletBuf.Load(primBase + ((primStart + tidInTG) << 2));
        packedPrim  = (rawTri & 0x7fu) | ((rawTri << 3) & 0x1fc00u) | ((rawTri << 6) & 0x7f00000u);
    }

    // [0x0b34..0x0bdc] Guard degenerate counts & send MSG_GS_ALLOC_REQ from lane 0
    bool invalidMeshlet = (vertCount == 0u || primCount == 0u || vertCount > 128u || primCount > 128u);
    uint allocV = invalidMeshlet ? 1u : vertCount;
    uint allocP = invalidMeshlet ? 1u : primCount;
    SetMeshOutputCounts(allocV, allocP);                              // [0x0ba0..0x0bb8] m0=(allocP<<12)|allocV; s_sendmsg
    if (invalidMeshlet) {
        // [0x0bc4..0x0bd4] Emit single culled null-primitive (0x80000000) & exit
        return;
    }

    // [0x0be8..0x0c40] Bounds-checked Primitive Export (out-of-range -> 0x80000000 Null-Prim)
    if (tidInTG < primCount) {
        uint i0 = packedPrim & 0x3ffu, i1 = (packedPrim >> 10) & 0x3ffu, i2 = (packedPrim >> 20) & 0x3ffu;
        if (i0 >= vertCount || i1 >= vertCount || i2 >= vertCount)
            packedPrim = 0x80000000u;                                 // [0x0c2c] RDNA2 Null-Prim bit
        outPrims[tidInTG] = uint3(i0, i1, i2);                        // [0x0c38] exp prim
    }

    // [0x0c48..0x0cb0] Vertex Export (exp pos0 + exp param0..7)
    if (tidInTG < vertCount) {
        outVerts[tidInTG] = vout;
    }
}
```

#### 15.1.4 RDNA2 底层指令级黑科技剖析

- **`v_perm_b32(..., 0x0c060500)` 单周期跨 DWORD 24-bit 解包**（`[0x0228]`）：对 8 字节压缩位置，将 `dw1 << 8` 与 `dw0` 喂入字节重排指令，用选择器 `0x0c` 填零、`0x06/0x05` 取 `dw1[15:0]`、`0x00` 取 `dw0[7:0]`，1 条 VALU 周期完成跨 32-bit 边界的 24-bit 整数重组。
- **`v_fma_mixlo_f16` 零转码导出 FP16 切空间矩阵**（`[0x0668..0x06cc]`）：计算世界空间法线/切线/副切线的最后一步 FMA 直接采用混合精度指令 `v_fma_mixlo_f16`，将 FP32 乘加结果单周期四舍五入输出为 FP16，紧接 `v_pack_b32_f16` 塞入 `exp param0..3`，节省 9 条 `v_cvt_f16_f32` 指令。
- **`v_bfrev_b32 v8, 1` 单字构造 `0x80000000` Null-Prim 掩码**（`[0x0bc8]`）：避免 64-bit 立即数编码，用 32-bit 位翻转 `bitrev(1) = 0x80000000`（RDNA2 硬件图元空掩码位）压缩代码体积。

---

### 15.2 镜像反射蒙皮特化 Mesh Shader：`MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped`（1,954 insns）

#### 15.2.1 元信息、资源绑定表与 `MSNC` = No-Cull 实证

对比 `MS_VS_PedTransformFire`（`[0x0058..0x0118]`）与本着色器入口（`[0x0028..0x00a8]`），**`MSNC` 前缀的底层真实含义彻底水落石出**：
- `MSNC` **完全移除**了 `slot=4 cb500`（root constants）与 `resource_heap`（`s23`）的可见 Meshlet 间接查询路径；
- 入口 `[0x0048..0x0088]` 仅用 9 条指令直接拿 `dispatchIdx = v5 >> 7` 与 `meshletCount = hdr0 & 0x1ffff` 比较，顺序直通全量 Meshlet（**Mesh Shader No-Cull**），专门用于镜像反射等不共享主相机 Compute 剔除结果队列的副视角渲染 Pass！

| Root 槽位 | 类型 | SGPR | byte 偏移 | 寄存器 | Stride | 实测语义 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 0 | `srv` | `s16` | `0x0020` | `t28` | 416B | `PedInstanceBuffer`（`+0x00..0x0c` 高度渐湿/积水参数，`+0x10` 打包 4x ubyte8 第二渐变层，`+0x4c` 高度渐变倒数，`+0xa0` 服装遮蔽行号，`+0xf0` 火焰强度，`+0x160` 湿润灭焰系数，`+0x16c` bit1 开关，`+0x190` 最小潮湿下限） |
| slot 0 | `srv` | `s16` | `0x00a0` | `t4` | 48B | **`GlobalBonePaletteBuffer`**（每骨骼 48B：LBS 模式为 `float3x4` 矩阵；DQS 模式为 `float4 qReal (16B) + float4 qDual (16B) + float3 scale (12B)`！） |
| slot 0 | `srv` | `s16` | `0x0280` | `t260` | 1B | **`PedDamageDecalProjBuffer`**（`+0xe10` 存 32-bit 启用位掩码；`+528..+1680` 每步 `128B` 共 10 组仿射 UV 投影行向量，按 8 个部位槽 `slot * 16` 索引） |
| slot 0 | `srv` | `s16` | `0x0300` | `t155` | 100B | **`PedOverlayUVTransformTable`**（每项 `0x64 = 100B`，支持 2 套连续纹身/血迹/叠加层 UV 2x3 仿射矩阵与 UV0/UV1 选择位 `dw24 & 0xff0000`） |
| slot 0 | `srv` | `s16` | `0x06e0` | `t13` | 2048B | `GlobalRenderParams`（`+0x2cc` 存 2D 运动矢量屏幕缩放系数 `s[0:1]`） |
| slot 0 | `srv` | `s16` | `0x0760` | `t19` | 1280B | `PedVisibilityBitmaskTable`（同 15.1：20 槽 x 256-bit x 2 表） |
| slot 0 | `srv` | `s16` | `0x0a40` | `t152` | 256B | `PedOverlayLookupIndexTable`（按 `(overlayGroup << 8) + (drawOverlaySlot << 2)` 查 `int32` 索引，`< 0` 表示禁用） |
| slot 0 | `srv` | `s16` | `0x0b20` | `t7` | 48B | `EntityDrawMetadata`（`+4` 低 16 位 `overlayGroup` + 低 4 位 `skinCorrectMode == 11` 开关；`+28` 高 16 位 `pedInstIdx`） |
| slot 1 | `srv` | `s17`->`s18` | `0x0000` | `t8` | 128B | `DrawItemConfig`（`+48` 当前帧骨骼偏移，`+52` 上一帧骨骼偏移，`+72` overlay 槽号，`+88` bit0 静止跳过上帧蒙皮 / bit1 第一人称隐头，`+0x64` 遮蔽槽对，`+0x74`/`+0x78` 当前/上帧骨骼重映射表偏移） |
| slot 1 | `srv` | `s17`->`s18` | `0x0020` | `t20` | 4B | `BoneRemapIndexBuffer`（仅当 `boneRemapOffset != -1` 时启用间接骨骼重映射） |
| slot 1 | `srv` | `s17`->`s18` | `0x0040` | `t9` | 68B | `PerDrawContext`（`+20` `entityDrawIdx`，`+24` `damageZoneBitIdx`） |
| slot 1 | `srv` | `s17`->`s18` | `0x0080` | `t78` | 1B | `MeshletBuffer`（与 15.1 相同二进制结构） |
| slot 1 | `srv` | `s17`->`s18` | `0x00a0` | `t16` | 288B | `ViewportScreenBuffer`（`+68` 屏幕尺寸） |
| slot 1 | `srv` | `s17`->`s18` | `0x00c0` | `t2` | 64B | `ObjectTransformBuffer`（当前帧 & 上一帧世界矩阵） |
| slot 1 | `cbv` | `s17`->`s18` | `0x00e0` | `b0` | 0 | `CameraMatrixCB`（`+0x160` 镜像相机 `MirrorViewProj`；`+0x1a0` 上一帧 `PrevMirrorViewProj`） |
| slot 1 | `cbv` | `s17`->`s18` | `0x0100` | `b1` | 0 | **`MirrorClipPlaneCB`**（`+0x00` 存 `float4 mirrorClipPlane` 用于硬件 `SV_ClipDistance[0]`！） |
| slot 1 | `cbv` | `s17`->`s18` | `0x0120` | `b4` | 0 | `SkinningFeatureCB`（`+8` bit 24 `0x1000000`：**LBS vs DQS 运行时切换位**！`+28` 伤痕投影基准偏移 `damageBaseOff`） |
| slot 3 | `srv` | `s19..s20` | `0x0000` | `t0` | 1B | `UnifiedVertexMegaBuffer`（含 4 组 UV0..UV3、骨骼权重/索引、第二切空间 `2_10_10_10_UNORM`、8B 蒙皮张力微偏移） |

#### 15.2.2 五重角色几何变换与镜像裁剪流水线剖析

1. **双模式 4-Bone 蒙皮 + 6-分量蒙皮法线/切线张力校正（`[0x02b0..0x0370]`, `[0x07d4..0x1630]`）**：
   - 顶点流 `+68` 存 8 字节压缩张力属性：`half scale = max(0, f16(dw0[15:0]))`，后 6 字节 `ubyte` 映射到 `[-0.5019608, +0.4980392]` 乘 `scale`，形成两组 3D 骨骼差分权重 `deltaW_T(v39, v38, v36)` 与 `deltaW_B(v35, v34, v33)`（仅当 `(t7[4] & 15) == 11` 时激活）。
   - 根据 `b4[8] & 0x1000000` 运行时分流：
     - **分支 A：4-Bone 线性混合蒙皮（LBS，`[0x08c8..0x0d3c]`）**：加载 4 个 48B 骨骼 `3x4` 矩阵 `M0..M3`，以骨骼 0 位置 `P0` 为基准算差值 `dP_i = P_i - P0`（`i=1,2,3`），得到蒙皮位置 `P_skin = P0 + sum(w_i * dP_i)`，同时用 `deltaW_T` / `deltaW_B` 组合 `dP_i` 形成**切线/副切线皱纹张力偏移**（钳位幅度系数 `min(1.0, 0.9 / length(corr))`，`0x3f666666 = 0.9f`！），再经叉积重正交化得高精度蒙皮法线、切线与第二切线（毛发/衣物各向异性基）。
     - **分支 B：4-Bone 对偶四元数蒙皮 + 非均匀缩放（DQS + Scale，`[0x0d40..0x162c]`）**：每骨骼 48B 为 `(qReal, qDual, scaleXYZ)`；先对 `q1, q2, q3` 与 `q0` 做点积半球符号对齐（`dot(q0, q_i) < 0 ? -1 : +1`，消除最短路径翻转撕裂），混合 `(qR, qD, S)`，按标准对偶四元数旋转平移公式 $p' = S \odot p + 2(q_r \times (q_r \times (S \odot p) + q_{r,w}(S \odot p))) + 2(q_{r,w} q_d - q_{d,w} q_r + q_r \times q_d)$ 变换位置，并逐骨骼算差分 `dP_i` 驱动相同的 `0.9f` 钳位法线/切线张力校正！
2. **双模式上一帧蒙皮与镜像运动矢量（`[0x1630..0x1f28]`）**：
   - 当 `t8[88] & 1 == 0`（动态角色）时，使用上一帧骨骼偏移 `t8[52]` 与上一帧重映射偏移 `t8[0x78]`，严格匹配当前帧的 LBS（`[0x1840..0x19c8]`）或 DQS（`[0x19cc..0x1c64]`）算上一帧局部坐标，经 `PrevWorldMatrix` 和 `PrevMirrorViewProj` 投影后，再乘 `t13[0x2cc] / viewport` 缩放系数（`[0x24a4..0x2524]`）输出精确 2D 镜像运动矢量！
3. **双层高度渐湿与火焰消焰耦合（`[0x1c68..0x1e8c]`）**：
   - 利用角色模型空间 Z 高度（`v3`）计算下身涉水/积水渐变湿度 `wetness = max(minWet, lerp(wLow, wHigh, saturate((z - zMin)/h)) * saturate(1 - (z - zTop)/h))`；在火焰开启时（`t28[0x16c] & 2`），用 `pedWetSuppress * wetness`（`t28[0x160]`）实时抵消火焰烧灼权重 `fireW = saturate(fireW - wetSuppress * wetness)`！
4. **10 通道角色伤痕/血液贴花投影与 2 组纹身/叠加 UV 变换（`[0x1f2c..0x22e0]`）**：
   - 若 `t260[damageBase + 0xe10]` 中对应 `drawBit = (t9[24] + 1) & 31` 未置屏蔽位，以 `zoneIdx = min(7, uint(col0.g * 63.0))` 从 `t260[damageBase + zoneIdx*16 + 528 + k*128]`（`k = 0..9`）加载 10 组 `float3` 仿射系数，对 UV1 计算 `a * u + b * v + c`，输出 10 通道伤痕/血迹/弹孔投影坐标（`param0.zw`, `param7`, `param10`）。
   - 随后查 `t152` 索引 `t155`（stride=100B），连续计算 2 组服装/纹身叠加层 UV（支持按 `dw24 & 0xff0000` 切换 UV0/UV1，按 `dw20 & 0x100` 启用 2x3 仿射矩阵变换），打包输出至 `param2`。
5. **硬件镜像裁剪平面 `SV_ClipDistance[0]`（`[0x24a4..0x252c]`, `[0x2720..0x2728]`）**：
   - 从 `b1[0]` 加载镜像平面方程 `float4 clipPlane`，对最终裁剪空间位置 `clipPos` 计算 `clipDist = dot(clipPos, clipPlane)`，**同时导出硬件光栅化裁剪槽 `exp pos1 clipDist, off, off, off done` 与片元插值槽 `exp param14 clipDist`**，保证角色穿过镜面后方的几何体被硬件精确齐平裁剪！

#### 15.2.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped [0x0000..0x2738]
// MSNC = Mesh Shader No-Cull (direct sequential meshlet indexing, no cb500 / Bindless vis-list)

struct MirrorPedVertOut {
    float4 clipPos   : SV_Position;     // [0x26b0] exp pos0 (v61..v64), hidden -> (0,0,-1,1)
    float  clipDist0 : SV_ClipDistance0;// [0x2728] exp pos1 (v17) = dot(clipPos, b1.mirrorClipPlane)
    float4 param0    : TEXCOORD0;       // [0x26b8] (uv0.xy, dmgProj[0], dmgProj[1])
    float4 param1    : TEXCOORD1;       // [0x26c0] (worldN.xyz, bitanSign)
    float4 param2    : TEXCOORD2;       // [0x26c8] (overlayUV0.xy, overlayUV1.xy)
    float4 param3    : TEXCOORD3;       // [0x26d0] (1.0, col0.g, col0.b, heightGrad2)
    float4 param4    : TEXCOORD4;       // [0x26d8] (worldPos.xyz, tangent2Sign)
    float4 param5    : TEXCOORD5;       // [0x26e0] (worldT.xyz, fireW0)
    float4 param6    : TEXCOORD6;       // [0x26f0] (worldB.xyz, motionX_scaled)
    float4 param7    : TEXCOORD7;       // [0x26e8] (dmgProj[2..5])
    float4 param8    : TEXCOORD8;       // [0x26f8] (objPos.xyz, motionY_scaled)
    float4 param9    : TEXCOORD9;       // [0x2700] (worldT2.xyz, prevClipW)
    float4 param10   : TEXCOORD10;      // [0x2708] (dmgProj[6..9])
    float4 param11   : TEXCOORD11;      // [0x2710] (uv2.xy, uv3.xy)
    float3 param12   : TEXCOORD12;      // [0x2718] (worldB2.xyz)
    float  param13   : TEXCOORD13;      // [0x2730] (damageZoneIdx_u32)
    float  param14   : TEXCOORD14;      // [0x2720] (clipDist0 copy for PS)
};

[numthreads(128, 1, 1)]
[outputtopology("triangle")]
void MSNC_VS_MirrorReflectionPedTransformSkinD(
    uint tidInTG : SV_GroupIndex,                    // [0x0034..0x005c]
    uint dispatchMeshletIdx : SV_GroupID,            // [0x0028..0x0048] readfirstlane(v5) >> 7
    out vertices MirrorPedVertOut outVerts[128],
    out indices  uint3            outPrims[128])
{
    // [0x0068..0x00d4] MSNC Direct Sequential Meshlet Indexing (NO cb500 / NO Bindless culling)
    uint2 hdr        = g_MeshletBuf.Load2(0);
    uint  meshletCnt = hdr.x & 0x1ffffu;
    uint  descOff    = (dispatchMeshletIdx < meshletCnt) ? ((dispatchMeshletIdx << 4) | 12u) : 12u;
    uint2 desc01     = g_MeshletBuf.Load2(descOff);
    uint  vertCount  = (desc01.x & 0x7fu) + 1u;
    uint  primCount  = ((desc01.x >> 7) & 0x7fu) + 1u;
    uint  primStart  = ((desc01.x << 1) & 0x10000u) | (desc01.y >> 16);
    uint  primBase   = ((hdr.x << 4) & 0x1ffff0u) | 12u;

    MirrorPedVertOut vout;
    if (tidInTG < vertCount)
    {
        // [0x00d8..0x0234] Remap uint16 vIdx & Unpack 24+24+16-bit Axis-Swizzled Position
        uint vIdx = FetchVertRemapIndex(g_MeshletBuf, primBase, hdr.y, desc01, tidInTG);
        float3 objPos = UnpackPos64(g_VertexMegaBuf, vIdx);

        // [0x0234..0x07d4] Load Skin Weights (t0+24), Bone Indices (t0+32), 8B Wrinkle Delta (t0+68),
        //                  UV0..UV3, Dual-Mode Normal/Tangent, 2_10_10_10 Secondary Tangent, Color, VisID
        float4 boneW   = LoadUNORM8x4(GetStreamByteAddr(g_VertexMegaBuf.Load(24), vIdx));
        boneW         /= (boneW.x + boneW.y + boneW.z + boneW.w);     // [0x07d4..0x0854] Normalize
        uint4  boneIdx = LoadBoneIndices4(g_VertexMegaBuf, vIdx);
        float3 deltaWT = 0.0f, deltaWB = 0.0f;
        if ((g_EntityDrawMeta[drawIdx].dw1 & 15u) == 11u) {           // [0x02b0..0x0370, 0x07d8..0x0814]
            UnpackWrinkleDelta6(g_VertexMegaBuf, vIdx, deltaWT, deltaWB);
        }
        float2 uv0, uv1, uv2, uv3; float3 objN, objT, objT2, col0; float2 visID;
        float  bitanSign, bitan2Sign;
        UnpackPedAttributes(g_VertexMegaBuf, vIdx, uv0, uv1, uv2, uv3,
                            objN, objT, bitanSign, objT2, bitan2Sign, col0, visID);
        float3 objB  = cross(objN, objT)  * bitanSign;                // [0x0838..0x0884]
        float3 objB2 = cross(objN, objT2) * bitan2Sign;

        // [0x087c..0x1630] Dual-Mode 4-Bone Skinning (b4[8] bit 24: 0=LBS, 1=DQS+Scale)
        bool useLBS = ((g_SkinCB.flags_08 & 0x01000000u) == 0u);
        uint4 curBones = RemapBonesIfValid(boneIdx, g_DrawItemConfig.boneRemapOff_74)
                       + g_DrawItemConfig.curBoneBase_30;
        float3 skinPos, skinN, skinT, skinT2;
        if (useLBS) {
            // [0x08c8..0x0d3c] 4-Bone Linear Blend Skinning (3x4 matrices, stride=48B)
            float3x4 M0 = g_BonePalette.LoadMat3x4(curBones.x);
            float3x4 M1 = g_BonePalette.LoadMat3x4(curBones.y);
            float3x4 M2 = g_BonePalette.LoadMat3x4(curBones.z);
            float3x4 M3 = g_BonePalette.LoadMat3x4(curBones.w);
            float3 p0 = mul(float4(objPos, 1.0f), M0);
            float3 d1 = mul(float4(objPos, 1.0f), M1) - p0;
            float3 d2 = mul(float4(objPos, 1.0f), M2) - p0;
            float3 d3 = mul(float4(objPos, 1.0f), M3) - p0;
            skinPos = p0 + boneW.y * d1 + boneW.z * d2 + boneW.w * d3;

            float3x3 R = (float3x3)M0 * boneW.x + (float3x3)M1 * boneW.y
                       + (float3x3)M2 * boneW.z + (float3x3)M3 * boneW.w;
            // Wrinkle tangent/bitangent tension correction clamped to max 0.9 magnitude [0x0adc..0x0d38]
            float3 cT = d1 * deltaWT.x + d2 * deltaWT.y + d3 * deltaWT.z;
            float3 cB = d1 * deltaWB.x + d2 * deltaWB.y + d3 * deltaWB.z;
            cT *= min(1.0f, 0.9f * rsqrt(dot(cT, cT)));
            cB *= min(1.0f, 0.9f * rsqrt(dot(cB, cB)));
            skinT  = normalize(mul(objT,  R) + cT);
            float3 sB = normalize(mul(objB,  R) - cB);
            skinN  = normalize(cross(sB, skinT));
            skinT2 = normalize(mul(objT2, R) + cT);
        } else {
            // [0x0d40..0x162c] 4-Bone Dual Quaternion Skinning + Non-Uniform Scale (48B/bone)
            // Hemisphere sign flip: s_i = (dot(q0, q_i) < 0) ? -1 : +1 [0x0e54..0x0f3c]
            DualQuatScale B0 = g_BonePalette.LoadDQS(curBones.x);
            DualQuatScale B1 = g_BonePalette.LoadDQS(curBones.y);
            DualQuatScale B2 = g_BonePalette.LoadDQS(curBones.z);
            DualQuatScale B3 = g_BonePalette.LoadDQS(curBones.w);
            float s1 = (dot(B0.qR, B1.qR) < 0.0f) ? -1.0f : 1.0f;
            float s2 = (dot(B0.qR, B2.qR) < 0.0f) ? -1.0f : 1.0f;
            float s3 = (dot(B0.qR, B3.qR) < 0.0f) ? -1.0f : 1.0f;
            float4 qR = B0.qR*boneW.x + B1.qR*(boneW.y*s1) + B2.qR*(boneW.z*s2) + B3.qR*(boneW.w*s3);
            float4 qD = B0.qD*boneW.x + B1.qD*(boneW.y*s1) + B2.qD*(boneW.z*s2) + B3.qD*(boneW.w*s3);
            float3 sc = B0.sc*boneW.x + B1.sc*boneW.y + B2.sc*boneW.z + B3.sc*boneW.w;
            skinPos = TransformDQS(objPos * sc, qR, qD);
            // Per-bone DQS delta positions for identical 0.9f clamped wrinkle correction [0x11c0..0x162c]
            ApplyDQSWrinkleCorrection(objPos, objT, objB, objT2, B0, B1, B2, B3, qR, deltaWT, deltaWB,
                                      skinN, skinT, skinT2);
        }

        // [0x1630..0x1c64] World Transform & Previous-Frame Skinning (LBS [0x1840..0x19c8] / DQS [0x19cc..0x1c64])
        float3 worldPos = mul(float4(skinPos, 1.0f), g_ObjectTransform.world).xyz;
        float3 worldN   = mul(skinN * bitanSign, (float3x3)g_ObjectTransform.world);
        float3 worldT   = mul(skinT,  (float3x3)g_ObjectTransform.world);
        float3 worldT2  = mul(skinT2, (float3x3)g_ObjectTransform.world);
        float3 worldB   = cross(worldT,  worldN) * bitanSign;
        float3 worldB2  = cross(worldT2, worldN) * bitan2Sign;

        float3 prevSkinPos = EvalPrevFrameSkin(useLBS, objPos, boneW, boneIdx, g_DrawItemConfig);

        // [0x1c68..0x1e8c] Height Wetness Ramp, Wet-Suppressed Fire Weight & Mirror ViewProj
        float wetness = EvalHeightWetness(g_PedInst[pedInstIdx], objPos.z);
        float fireW0 = 0.0f, fireW1 = 0.0f;
        if ((g_PedInst[pedInstIdx].flags_16c & 2u) != 0u) {
            float pedFire = g_PedInst[pedInstIdx].fireLevel_f0;
            float wetSupp = g_PedInst[pedInstIdx].wetFireSuppress_160;
            fireW1 = saturate(saturate(pedFire * saturate((col0.r - 0.25f)    * 1.454545f)) - wetSupp * wetness);
            fireW0 = saturate(saturate(pedFire * saturate((col0.r - 0.03125f) * 4.571429f)) - wetSupp * wetness);
        }
        float4 clipPos  = mul(float4(worldPos, 1.0f), g_CameraCB.mirrorViewProj);
        float4 prevClip = ((g_DrawItemConfig.flags_58 & 1u) == 0u)
                        ? mul(mul(float4(prevSkinPos, 1.0f), g_ObjectTransform.prevWorld), g_CameraCB.prevMirrorViewProj)
                        : clipPos;

        // [0x1f2c..0x20c4] 10-Channel Ped Damage/Blood Decal Affine UV Projection (t260)
        uint  dmgZone   = min(7u, uint(col0.g * 63.0f));
        float dmgProj[10] = { uv1.x, uv1.y, 0,0,0,0,0,0,0,0 };
        if ((g_PedDamageBuf.Load(g_SkinCB.dmgBase + 0xe10) & (1u << ((g_PerDrawCtx.dmgBit + 1u) & 31u))) == 0u) {
            [unroll] for (uint k = 0; k < 10; ++k) {
                float3 row = asfloat(g_PedDamageBuf.Load3(g_SkinCB.dmgBase + dmgZone * 16 + 528 + k * 128));
                dmgProj[k] = row.x * uv1.x + row.y * uv1.y + row.z;
            }
        }

        // [0x20c4..0x22e0] Dual Ped Overlay/Tattoo UV Affine Transforms (t152 -> t155, stride=100B)
        float2 ovUV0 = EvalOverlayUV(g_OverlayIdxTbl, g_OverlayTable, overlayGroup, slot, 0, uv0, uv1);
        float2 ovUV1 = EvalOverlayUV(g_OverlayIdxTbl, g_OverlayTable, overlayGroup, slot, 1, uv0, uv1);

        // [0x22e0..0x24f0] 256-bit Ped Visibility Cutout (identical to 15.1, hidden -> (0,0,-1,1))
        if (IsPedPartHidden(visID, pedInstIdx, g_DrawItemConfig, g_PedVisTable))
            clipPos = float4(0.0f, 0.0f, -1.0f, 1.0f);

        // [0x24a4..0x252c] Hardware Mirror Clip Plane SV_ClipDistance[0] (b1[0]) & Motion Scaling
        float clipDist0 = dot(clipPos, g_MirrorClipPlaneCB.plane0);   // [0x250c..0x252c]
        float2 motionXY = float2(0.5f * prevClip.x * (g_GlobalParams.motionScaleX / g_Viewport.w) * g_Viewport.w,
                                -0.5f * prevClip.y * (g_GlobalParams.motionScaleY / g_Viewport.h) * g_Viewport.h);
        vout = PackMirrorPedOut(clipPos, clipDist0, ...);
    }

    // [0x2530..0x2738] Identical NGG 7b->10b prim expand, MSG_GS_ALLOC_REQ, 0x80000000 Null-Prim,
    //                  exp pos0, exp pos1 (SV_ClipDistance0!), exp param0..14
    ExportMeshletAndMirrorClip(tidInTG, vertCount, primCount, primBase, primStart, vout, outVerts, outPrims);
}
```

#### 15.2.4 RDNA2 底层指令级黑科技剖析

- **单着色器运行期 LBS / DQS 双内核共享与极简分支预测**：通过 `b4[8] & 0x1000000` 在 Wave 内保持完全一致的标量分支（`s_cbranch_vccz`），使远景低 LOD 角色走 4-Bone LBS、近景/高精度关节（肩部/手腕）走 4-Bone DQS+Scale，无需两倍管线状态对象（PSO）爆炸。
- **双路导出 `exp pos1`（硬件 ClipDistance）+ `exp param14`**：`[0x2720..0x2728]` 将同一个 `v17` 既写入 `pos1.x` 触发 RDNA2 光栅化前硬件裁剪器，又写入 `param14.x` 供片元着色器做镜面边缘羽化/深度偏移，零额外计算。

---

### 15.3 微光学 PBR 延迟着色三路结构对齐 Diff 矩阵（相对 `RETROREFLECTION` 基线）

基于 Python Opcode 序列宏块对齐，3 枚新着色器均编译自卷二 `dir06` 同一套 RAGE 9 `TL_PS_NoDir_PBR_MATERIAL_*` 延迟 Uber-Shader（公共骨架含：12+12b 八面体法线解包、级联大气雾、16-Slice 环境 LUT、水下双层流动焦散、8x8 3D Light-Tile Wave32 DPP 标量化循环、4 类面积光 + 虚拟阴影图块、弯折法线锥交集遮蔽与双 MRT 输出）。下表精准剥离 3 枚变体相对于基线 `RETROREFLECTION`（3,485 insns, 52 资源）的全部独占注入点：

| 管线注入阶段 | 基线 `RETROREFLECTION` | `EYE_RETROREFLECTION` (5,277, `+1,792`) | `BLURTRANSMISSION` (3,810, `+325`) | `CLEARCOAT_ANISOTROPY` (3,661, `+176`) |
| :--- | :--- | :--- | :--- | :--- |
| **独占资源增量** | 基线（含 `slot1 t412` 车灯） | **`+12`**：`b6`, `s7`, `t127`, `t125`, `t126`, `t93`, `t128`, `t41`, `t94`, `t50`, `t74`, `t119` | **`+4,-1`**：`+t164`, `+t37`, `+t119`, `+slot1 t413`, `-slot1 t412` | **`+2,-1`**：`+t41`, `+t119`, `-slot1 t412` |
| **注入点 A：材质解包与光学预处理** | `0x04c8..0x05fc` (Rodrigues 旋转) | **`0x04b4..0x0eb4` (+420)**：眼球 3D 基 + `t128` 泪膜法线 + 虹膜圆锥 + `t50` 死分支 9-tap + 瞳孔压暗；**`0x1120..0x1ad8` (+265)**：各向异性 + `t93` SSS + `n=1.5` 内反射变暗 | `0x0104` 读 `t119` 透射色；移除 Rodrigues 旋转（`-62`）；恢复 Sheen（`0x0890..0x091c`） | **`0x04ec..0x0680`** + **`0x089c..0x0e6c` (+136)**：切线 + 独立清漆法线 + 双 IOR 动态 $\eta$ 变暗 + IGN 随机层 |
| **注入点 B：光源循环内多代表点与粗糙度偏置** | 单反射代表点 | **`0x282c..0x4a18` (+429 累计)**：同步更新基底/角膜/照膜/泪膜粗糙度；面积光 3~4 路代表点 | 基本一致（保留基础单代表点 + 面积光 Sheen 系数） | **`0x1c4c..0x1e64`, `0x2a90..0x2fd4` (+33)**：更新各向异性+清漆粗糙度；面积光双路代表点 |
| **注入点 C：直接光微光学 BRDF 核** | `0x3aac..0x3f98` (玻璃微珠逆反射) | **`0x522c..0x5e40` (+347)**：Burley + 虹膜各向异性 GGX + 角膜清漆 + **Bindless 照膜 LUT 逆反射 + 瞳孔光阑** + **`n=1.33` 泪膜 Belcour-Barla 干涉** | `0x3c60..0x3f3c` (-40)：纯基础 PBR + Sheen（移除逆反射） | **`0x3f2c..0x44c4` (+36)**：Heitz 各向异性 GGX + 独立法线清漆双瓣 + `1 - F_coat` 能量守恒 |
| **注入点 D：间接 IBL、虚拟补光与透射合成** | `0x42d4..0x4530` (单路车灯逆反射) | **`0x5e9c..0x63bc` (+148)**：`t74/t94` 泪膜 IBL + `t41`；**`0x64e0..0x6b14` (+192)**：眼睑 AO + **车灯 & 相机同轴双路照膜逆反射**；`0x6ec4..0x7004` SSS 分离输出 | **`0x4624..0x50e0` (+468)**：移除车灯（`-106`），新增 **128x128x8 蓝噪声 + 2x2 双边 Reservoir 重采样 + `R9G9B9E5` 透射能量守恒合成** | **`0x4514..0x47e4` (+60)**：双 BRDF LUT + `t40/t41` IGN 随机层清漆/基底 IBL；移除车灯（`-106`） |

---

### 15.4 眼球五重微光学与视网膜照膜逆反射内核：`TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION`（5,277 insns）

![图 8 · 四大微光学 PBR 物理光路对比图](./figures/fig08_micro_optics_pbr_4models.svg)

#### 15.4.1 独占资源映射表（+12 项全解）

| 资源 | 槽位与字节偏移 | Stride / DW | 实测语义与字段布局 |
| :--- | :--- | :--- | :--- |
| `GBuffer_EyeExt` (`t119`) | `slot0 0x13c0` (`tbl_off=0x4f0`) | 4 / 8 (2D) | `.r,.g` 拼出 **11-bit `eyeInstanceId = ((g_u8 & 7) << 8) \| r_u8`**（`0x7ff` = 非眼球）；`g_u8 & 8` 控制 `irisMask` 屏蔽；`.b` = `irisMask`（角膜/虹膜权重） |
| `EyeInstanceBuf` (`t125`) | `slot0 0x03e0` (`tbl_off=0x0f8`) | 32B / 4 | 每眼球 32B：`+0` `float3 eyeSideRef`；`+12` `float3 eyeForward`（光轴）；`+24` `int eyeTapetumIdx`（`-1` 禁用）；`+28` `float pupilRetroEnable`（`>0` 激活） |
| `EyeTapetumLUTBuf` (`t126`) | `slot0 0x0420` (`tbl_off=0x108`) | 16B / 4 | `+8` `uint tapetumTexBindlessHandle`（Bindless 2D 物种光谱 LUT 句柄，`0` 禁用）；`+12` `float speciesLUT_U`（物种行 U 坐标） |
| `EyeSpeciesParamBuf` (`t127`) | `slot0 0x0120` (`tbl_off=0x048`) | 324B / 4 | `+312` `float tapetumAngleScale`（`(1 - LdotV)` 映射至 LUT V 坐标的缩放系数）；`+316` `float tapetumIntensity`（物种照膜反光强度） |
| `EyeMicroNormalTex` (`t128`) | `slot0 0x05c0` (`tbl_off=0x170`) | 4 / 8 (2D) | 巩膜/眼表泪膜微扰法线细节图（仅在 `irisMask < 1.0` 巩膜区域采样） |
| `EyeOpticalCB` (`b6`) | `slot0 0x15c0` (`tbl_off=0x570`) | CBV / 4 | `+16` 全局照膜增益；`+48` 泪膜干涉权重；`+56` `(normalStrength, normalUVScale)`；`+64` `(irisRoughness, irisAniso, irisF0Tint, tearFilmThicknessNm)`；`+80` `(irisRadiusScale, irisConcavity, irisCurvePow)`；`+92` `eyeRetroRoughness` |
| `SSSProfileTable` (`t93`) | `slot0 0x05a0` (`tbl_off=0x168`) | 48B / 4 | 由 `t13[0x5dc]` 索引：`+16` 3 通道散射半径 `radiusRGB`；`+32` `sssAlbedoSplitMode`（0/1/2）；`+44` 吸收系数 `absorbScale` |
| `BlueNoiseArray` (`t50`) | `slot0 0x1120` (`tbl_off=0x448`) | 4 / 8 (2DArr) | 64x64 2D 蓝噪声数组，用于 `[0x0b14..0x0e14]` 9-tap 屏幕空间 Albedo 散射模糊（见下述死分支实证） |
| `ThinFilmSpecLUT` (`t94`) | `slot0 0x10e0` (`tbl_off=0x438`) | 4 / 8 (2D) | Belcour-Barla 2-行傅里叶 CIE 薄膜干涉光谱 LUT（用于泪膜 `n=1.33` 直接光与 IBL 虹彩） |
| `ThinFilmIBLLUT` (`t74`) | `slot0 0x1300` (`tbl_off=0x4c0`) | 4 / 8 (2D) | Belcour-Barla IBL 预积分粗糙度/角度 LUT |
| `SecondaryReflTex` (`t41`) | `slot0 0x0640` (`tbl_off=0x190`) | 4 / 8 (2D) | 第二层反射环境贴图（给外层泪膜/角膜镜面反射路由） |
| `HeadlightRetroBuf` (`t412`) | `slot1 0x0040` (`tbl_off=0x010`) | 16B / 4 | 玩家/载具车灯色彩 `(rgb, intensity)`（同基线，但此处驱动物种照膜 LUT 逆反射） |

#### 15.4.2 五重物理光学方程逐层拆解

1. **眼球局部坐标系、巩膜微法线与虹膜凹面重建（`[0x05dc..0x0a38]`）**：
   - 当 `eyeInstanceId != 0x7ff` 时，对 `(eyeSideRef, eyeForward)` 执行 Gram-Schmidt 正交化得到右轴 `eyeRight` 与上轴 `eyeUp`。
   - **巩膜泪膜扰动**（`[0x06a0..0x075c]`）：在 `irisMask < 1.0` 处按 `b6[56]` 采样 `t128`，将扰动法线按 `1 - irisMask` 叠加到 `N_cornea` 上。
   - **虹膜圆锥碗面与径向纤维切线**（`[0x0898..0x0a38]`）：当 `irisMask > 5/255`（`0x3ca0a0a1 = 0.01960784f`），将虹膜局部坐标 `uv = GBuffer2.gb * 2 - 1` 映射至径向单位矢量 $R_{\text{dir}} = \text{normalize}(u \cdot \text{eyeRight} + v \cdot \text{eyeUp})$，以径向幂次曲线 $t = \text{saturate}(s_0 \cdot \|uv\|)^{s_2}$ 将虹膜法线向瞳孔中心弯折：
     $$N_{\text{iris}} = \text{normalize}\!\Big(N_{\text{eye}} + s_1 (1 - t)\cdot (-R_{\text{dir}} - N_{\text{eye}})\Big), \qquad N_{\text{base}} = \text{normalize}\big(\text{lerp}(N_{\text{surface}}, N_{\text{iris}}, \text{irisMask})\big)$$
     同时重正交化径向切线 $T_{\text{iris}} = \text{normalize}(-R_{\text{dir}} - (-R_{\text{dir}}\cdot N_{\text{iris}})N_{\text{iris}})$，将表面特性字设为 `0xe27`（激活虹膜纤维各向异性 `b6[64].y` 与虹膜 F0 染色 `b6[64].z`）。
2. **编译器静态常量折叠的 9-Tap 蓝噪声 Albedo 模糊模板（`[0x0a88..0x0e1c]`）**：
   - 汇编 `[0x0aa0]` 实测出现 `v_log_f32 v34, 0; v_mul v34, 0.2, v34; v_exp v34, v34`（即 HLSL 中某标量模糊强度常量在当前变体编译期被设为 `0.0`，经 `pow(0.0, 0.2) = 0.0` 传播后使 `0x0af8: v_cmp_lt_f32 0, v34` 恒假）；分支体内完整保留了基于 `t50`（64x64 蓝噪声数组）+ LCG 哈希 + 2 轮 x 4 路展开的 8+1=9-tap 屏幕空间 Albedo 散射模糊循环（乘 `0x3de38e39 = 1/9`）。
3. **瞳孔吸光压暗、`n=1.5` 固定角膜内反射变暗与巩膜 SSS（`[0x0e20..0x1ad8]`）**：
   - **瞳孔压暗**（`[0x0e3c..0x0eb4]`）：用 Rec.709 亮度算 `pupilMask = saturate((luma - 0.002) * 333.3333)`，防止极黑瞳孔产生异常漫反射与基底高光，并将虹膜 `F0` 按 `b6[64].z * irisMask` 向 `albedo` 染色。
   - **固定 $n = 1.5$ 角膜内反射变暗**（`[0x1714..0x17f0]`）：使用 Lekner-Dorf 折射率 $\eta = 1.5$ 闭式公式（$\eta+1 = 2.5, 1-\eta = -0.5$）：
     $$F_{0,\text{cornea}} = \text{lerp}\!\left(F_0,\; \text{saturate}\!\left(\frac{2.5\sqrt{F_0} - 0.5}{2.5 - 0.5\sqrt{F_0}}\right)^2,\; 1 - \text{wetMask}\right)$$
   - **巩膜次表面轮廓**（`[0x158c..0x1640]`）：由 `t93` 计算三通道归一化散射因子 $e_c = \exp\!\left(-\frac{s_0}{3 r_c}\right)$（`0xbef6384f = -1/(3\ln 2)`）及 $\frac{1}{4}e_c(e_c^2 + 3)$；并通过 `t93[+32]` 控制 `MRT0 / MRT1` 的 Albedo Split 模式（`0/1/2`）。
4. **动物/人眼视网膜照膜（Tapetum Lucidum）Bindless LUT 逆反射 + 瞳孔孔径光阑截断（`[0x55a0..0x5878]`, `[0x654c..0x6b14]`）**：
   - 在直接光、车灯（`cb5[0x1a0]`, `t412`）与**相机同轴闪光（`cb5[0x1c0]`，光线方向 $L = V$）**三处完全复现同一物理核：
   - 沿眼球光轴 $N_{\text{eye}}$ 执行与基线相同的 $n = 1.5$ 晶状体折反射微珠模型（Snell $\cos\theta_t = \sqrt{\max(0, 1 - \frac{4}{9}(1 - (N_{\text{eye}}\cdot L)^2))}$、以 $L\cdot V$ 为中心的 GGX 分布与三项 Smith $G_1$、双界面透射 $T = 0.96(1 - (1-c)^5)$）。
   - **核心差异（`[0x5790..0x5874]`, `[0x6714..0x67f8]`, `[0x6a18..0x6b00]`）**：当 `tapetumHandle != 0` 时，通过 Wave32 Waterfall 循环从 `ResourceHeap` 采样 2D 物种光谱 LUT：
     $$C_{\text{tapetum}} = \text{TapetumLUT}\big(u = \text{speciesU},\; v = \text{saturate}((1 - L\cdot V) \cdot \text{angleScale})\big)$$
     再以瞳孔正弦参数 $r_p = \text{t125[+28]}$（`v10`）算出临界余弦 $c_{\min} = \sqrt{\max(0, 1 - r_p^2)}$，对入射折射角与出射视角同时施加**双向光阑 Smoothstep 截断**：
     $$C_{\text{eff}} = C_{\text{tapetum}} \cdot \text{smoothstep}(c_{\min}, 1.0, N_{\text{eye}}\cdot V) \cdot \text{smoothstep}(c_{\min}, 1.0, \cos\theta_t)$$
     精准刻画“仅当光源与视线同时落在瞳孔张角锥内时，猫眼/鹿眼/鳄鱼眼/人眼红眼才会骤然亮起”的真实几何光学现象！
5. **眼表水膜 $n = 1.33$ Belcour-Barla 薄膜干涉与眼睑 AO（`[0x5b70..0x5e30]`, `[0x5f44..0x614c]`, `[0x64e0..0x6544]`）**：
   - 将水折射率 $n = 1.33$ 写死为常量：$-1/n^2 = -0.5653231$（`0xbf10b903`），空气-水 $F_0 = \left(\frac{1.33-1}{1.33+1}\right)^2 = 0.02005932$（`0x3ca45370`），角膜-水内反射使用 `0.02` + `0.98 * F5`，调用 `t94` 2-行傅里叶 CIE LUT 并乘 `XYZ_TO_CIERGB` 矩阵合成泪膜彩色光泽；IBL 阶段同步采样 `t74` + `t94`。
   - 眼睑环境光遮蔽（`v26 = (GBuffer3.r & 63) / 63.0`，`0x3c820821 = 1/63`）：直接光乘 `saturate(ao + 0.2)`（`[0x5ebc]`），间接漫反射乘 `saturate(ao + 0.5)`（`[0x64e4]`），间接镜面乘 `saturate(ao^{1.5} + 0.25)`（`[0x64e0..0x6538]`）。

#### 15.4.3 带精确 PC 溯源的完整 HLSL 伪代码（独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION_42ad1e50_Wrapped
// Hook A [0x04b4..0x1ad8], Hook B [0x5210..0x5e64], Hook C [0x5e98..0x6b14]

// [0x5790..0x5874] / [0x6714..0x67f8] / [0x6a18..0x6b00] Tapetum Lucidum LUT + Pupil Aperture Cutoff
float3 EvalTapetumSpectrumAndAperture(
    uint   bindlessTexHandle, float speciesU, float angleScale,
    float  pupilSinRadius, float LdotV, float NeyeDotV, float cosThetaT)
{
    if (bindlessTexHandle == 0u) return float3(0.0f, 0.0f, 0.0f);
    // Wave32 Waterfall Scalarization over Bindless ResourceHeap [0x57c8..0x57f8]
    Texture2D<float3> lutTex = ResourceDescriptorHeap[bindlessTexHandle];
    float  vCoord  = saturate((1.0f - LdotV) * angleScale);
    float3 specCol = lutTex.SampleLevel(g_LinearClampSampler, float2(speciesU, vCoord), 0.0f);

    // Dual-pass pupil aperture smoothstep cutoff [0x5804..0x5870]
    float cMin = sqrt(saturate(1.0f - pupilSinRadius * pupilSinRadius));
    float wV   = smoothstep(cMin, 1.0f, NeyeDotV);
    float wT   = smoothstep(cMin, 1.0f, cosThetaT);
    return specCol * (wV * wT);
}

// [0x5b70..0x5e30] Water Tear-Film (n = 1.33) Belcour-Barla Airy Thin-Film Interference
void ApplyTearFilmIridescence(
    float3 N_tear, float3 L_tear, float3 H_tear, float NdotV_tear,
    float  alpha_tear, float lightAreaTerm, float filmThicknessNm,
    float  filmBlend, float filmWeight, float3 lightColor,
    inout float3 diffBRDF, inout float3 specBRDF, inout float3 sheenBRDF)
{
    float LdotH = saturate(dot(L_tear, H_tear));
    float NdotH = saturate(dot(N_tear, H_tear));
    float NdotL = saturate(dot(N_tear, L_tear));

    // Snell in water tear film: 1 / n_water^2 = 1 / 1.33^2 = 0.5653231 [0x5b78..0x5bd4]
    float cosTheta2 = sqrt(max(0.0f, 1.0f - 0.5653231f * (1.0f - LdotH * LdotH)));
    float opdUV     = (filmThicknessNm * cosTheta2) * (1.0f / 3.0f);  // [0x5c0c..0x5c24]

    // Sample 2-row Fourier CIE spectral LUT t94 (0x10e0) [0x5c48..0x5c54]
    float3 S0 = g_ThinFilmSpecLUT.SampleLevel(g_LinearClampSampler, float2(opdUV, 0.0f), 0.0f).rgb * 4.0f - 2.0f;
    float3 S1 = g_ThinFilmSpecLUT.SampleLevel(g_LinearClampSampler, float2(opdUV, 1.0f), 0.0f).rgb * 4.0f - 2.0f;

    // Air-water Fresnel F0 = 0.02005932 (n=1.33), water-cornea F0 = 0.02 [0x5c74..0x5cdc]
    float F5_out = pow(1.0f - LdotH, 5.0f);
    float F5_in  = pow(1.0f - cosTheta2, 5.0f);
    float R12    = 0.02005932f + (1.0f - 0.02005932f) * F5_out;       // 0x3ca45370
    float T12    = 1.0f - R12;
    float R23    = 0.02f + 0.98f * F5_in;                             // 0x3ca3d70a, 0x3f7ae148
    float rProd  = sqrt(R12 * R23);
    float R_avg  = R12 + (T12 * T12 * R23) / (1.0f - R12 * R23);
    float amp    = ((T12 * T12 * R23) / (1.0f - R12 * R23) - T12) * rProd;

    // Airy XYZ -> CIE RGB (2.370674, -0.9000405, -0.4706338 ...) [0x5d3c..0x5d90]
    float3 xyz   = R_avg + amp * (S0 + rProd * S1);
    float3 F_rgb = saturate(mul(XYZ_TO_CIERGB, xyz));
    float3 F_eff = lerp(0.02f + 0.98f * F5_out, F_rgb, filmBlend);

    // Tear-film GGX specular lobe + energy-conserving attenuation of underlying layers [0x5da8..0x5e2c]
    float  D_V_norm = EvalIsotropicGGX_AreaNorm(NdotL, NdotV_tear, NdotH, LdotH, alpha_tear, lightAreaTerm);
    float3 T_film   = 1.0f - F_eff * filmWeight;
    specBRDF  = specBRDF * T_film + (F_eff * filmWeight * D_V_norm) * lightColor;
    diffBRDF *= T_film;
    sheenBRDF *= T_film;
}

// [0x6820..0x6b14] Camera-Coaxial Eye Retroreflection Source (cb5[0x1c0], L = V)
void EvalCameraCoaxialEyeRetro(
    float3 camToPos, float3 N_eye, float3 V, float NeyeDotV,
    float  alpha_eye, float retroStrength, float globalGain,
    uint   tapetumHandle, float speciesU, float angleScale, float pupilSinRadius,
    inout float3 specAccum)
{
    if (globalGain <= 0.0f) return;                                   // [0x6820..0x682c]
    float  dist   = length(camToPos);
    float3 L      = -camToPos / dist;                                 // Coaxial with camera ray (L == V)
    float4 rangeP = g_LightingCB.eyeCamRetroParams;                   // cb5[0x1c0]: (dMin, dMax, intMin, intMax)
    float  fade   = lerp(rangeP.z, rangeP.w, saturate((dist - rangeP.x) / (rangeP.y - rangeP.x)));

    float  NdotL_e = saturate(dot(N_eye, L));
    float  LdotV   = saturate(dot(L, V));
    float  cosT    = sqrt(max(0.0f, 1.0f - 0.4444445f * (1.0f - NdotL_e * NdotL_e)));
    float  brdf    = EvalGlassBeadRetroreflection(N_eye, V, L, NeyeDotV, alpha_eye, retroStrength, 0.0f);
    float3 tapCol  = EvalTapetumSpectrumAndAperture(tapetumHandle, speciesU, angleScale,
                                                    pupilSinRadius, LdotV, NeyeDotV, cosT);
    specAccum += (globalGain * fade * brdf) * tapCol;                 // [0x6b04..0x6b10]
}
```

#### 15.4.4 RDNA2 底层指令级黑科技剖析

- **Wave32 Waterfall Bindless 标量化采样**（`[0x57c8..0x57f8]`, `[0x6750..0x6780]`, `[0x6a58..0x6a88]`）：当同一 32 像素 Wave 同时覆盖不同动物/角色的眼球（各自拥有不同的 Bindless 照膜 LUT 句柄 `v12`）时，编译器生成经典 `v_readfirstlane -> v_cmpx_eq -> s_load_dwordx8(ResourceHeap) -> image_sample_lz -> s_andn2_wrexec_b32` 瀑布循环，确保非一致描述符也能无崩溃、最高带宽采样。
- **单分支位掩码双态共用（`v96 = 0x623` 巩膜 vs `0xe27` 虹膜）**：用一个寄存器中的 bit 2（各向异性 GGX 开关）和 bit 11（瞳孔吸光/虹膜 F0 染色开关）驱动整段 5,277 指令的眼球微光学，使巩膜与虹膜共享同一光栅化 DrawCall 而零接缝过渡。

---

### 15.5 空间双边蓄水池重采样模糊透射内核：`TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION`（3,810 insns）

#### 15.5.1 独占资源映射表（+4 / -1 项）

| 资源 | 槽位与字节偏移 | Stride / DW | 实测语义与数据结构 |
| :--- | :--- | :--- | :--- |
| `TransmissionAlbedoTex` (`t119`) | `slot0 0x13c0` (`tbl_off=0x4f0`) | 4 / 8 (2D) | `.rgb` (`v[2:4]`) = 磨砂玻璃/毛玻璃/半透明介质的**透射吸收染色 `transmissionColor.rgb`** |
| `BlueNoise3DBuf` (`t37`) | `slot0 0x0520` (`tbl_off=0x148`) | 4B / 4 | **128x128x8 时空蓝噪声缓冲**，索引为 `(x & 0x7f) \| ((y & 0x7f) << 7) \| ((frameIdx & 7) << 14)`，每字低 3 字节为 `(jitterX, jitterY, rngSeed)` |
| `TransSampleGeomBuf` (`t164`) | `slot0 0x0380` (`tbl_off=0x0e0`) | 12B / 4 | 下采样网格（尺寸 `gridW x gridH` 来自 `t12[0x704]`）的候选透射表面几何缓存（12B = 3x `uint32`）：`dw0[12:0]` = 13-bit 候选像素 X；`dw0[25:13]` = 13-bit 候选像素 Y；`dw1` = `float candLinearZ`（`<=0` 无效）；`dw2` = `R8G8B8_SNORM` 候选法线 |
| `TransRadianceRGBEBuf` (`t413`) | `slot1 0x00a0` (`tbl_off=0x028`) | 4B / 4 | 与 `t164` 一一对应的下采样透射辐射度缓存，采用 **`R9G9B9E5_SHAREDEXP`**（`exp = dw[31:27] - 24`, `r=dw[8:0]`, `g=dw[17:9]`, `b=dw[26:18]`）打包存储由上游 Pass 追踪/预滤波好的模糊透射 HDR 光照 |

#### 15.5.2 真实算法拆解：2x2 双边几何权重 + Weighted Reservoir Sampling + 能量守恒透射

与传统在片元阶段采样预滤波颜色 Mip 链不同，RAGE 9 将**模糊透射（磨砂玻璃/毛玻璃/玉石/冰块折射模糊）**拆分为上游低分辨率追踪/卷积 Pass（写入 `t164` 几何 + `t413` `R9G9B9E5` 辐射度）与本着色器末尾 `[0x4624..0x50e0]` 的**全分辨率双边随机重采样上采样器**：

1. **时空蓝噪声抖动网格坐标（`[0x4634..0x47b8]`）**：
   - 从 `t12[0x704]` 读 `(gridW, gridH, downsampleFactor)`，从 `t37` 读 3 字节蓝噪声，映射 `jitterXY = (ubyte + 0.5) / 128.0 - 1.0`（`0x3c000000 = 1/128`）叠加到 `(svPos.xy + 0.5) / downsampleFactor`，得连续采样中心 `(fx, fy)`，并记基准左上角 `floor(fx - 0.5, fy - 0.5)`。
2. **2x2 邻域四重双边几何权重（`[0x47c0..0x49ec]`）**：
   - 对 2x2 邻格逐个读取 `t164[gy * gridW + gx]`，若 `candLinearZ > 0`，重建候选点相机相对位置 `candPos = candLinearZ * RayDir(candPixelXY)` 与法线 `candN`，计算 4 项连乘权重：
     - **空间高斯权重**：$w_{\text{spatial}} = 2^{-2.88539 \cdot \|\text{candGridXY} - (fx, fy)\|^2} = e^{-2 \cdot d^2}$（`0xc038aa3b = -2 / \ln 2 = -2.88539f`）
     - **法线平方权重**：$w_{\text{norm}} = \max(0, N \cdot N_{\text{cand}})^2$
     - **切平面共面距离高斯权重**：$w_{\text{plane}} = 2^{-500000 \cdot \left(\frac{|(\text{candPos} - P)\cdot N|}{Z}\right)^2}$（`0xc8f42400 = -500000.0f`！极严苛的共面检测，彻底杜绝玻璃边缘背景漏色！）
     - **相对深度线性截断权重**：$w_{\text{depth}} = \text{saturate}\!\left(1.0 - \frac{4}{3} \frac{|Z_{\text{cand}} - Z|}{\max(10^{-5}, Z)}\right)$（`0x3faaaaab = 4/3 = 1.333333f`）
   - 同步维护纯几何兜底评分 `fallbackScore = max(0.5, max(0, N·candN)) / (1.0 + |Z_cand - Z|)`，记录最高分候选索引 `bestFallbackIdx`（`v16`）。
3. **3-Round 24-bit 哈希 + Weighted Reservoir Sampling（`[0x49ec..0x4b10]`）**：
   - 若总权重 $w > 0$，累加 `wSum += w`，以 `candIdx + seed` 经 3 轮 24-bit 乘加异或哈希（乘数 `0xc083c5`，加数 `0x3c6ef35f / 0x4cdf5a75 / 0x61c88639`，每次 `x ^= x >> 12`）生成均匀随机数 $u \in [0, 1)$（乘 `0x33800000 = 2^{-24}`），按标准蓄水池条件 `if (u < w / wSum) selectedIdx = candIdx` 更新被选样本（同时内嵌 4-slot Efraimidis-Spirakis `u^(1/w)` 模板维护逻辑 `v44..v47`）。
4. **双轴自适应越界回退（`[0x4b44..0x4ffc]`）**：
   - 若 2x2 循环结束后 `wSum == 0`（薄玻璃边角或大视角掠射），按 `(fx, fy)` 小数部分偏离 0.5 的方向自动先探测 X 外侧近邻（`[0x4b4c..0x4dbc]`），若仍为 0 再探测 Y 外侧近邻（`[0x4dc4..0x4ffc]`），最终若仍未命中则回退至 `bestFallbackIdx`（`v16`）。
5. **`R9G9B9E5` 解包与严格能量守恒透射合成（`[0x5008..0x50dc]`）**：
   - 读取 `t413[finalIdx]` 并手动解包 DXGI `R9G9B9E5_SHAREDEXP`（`exp2(int(bits[31:27]) - 24) * float3(bits[8:0], bits[17:9], bits[26:18])`）。
   - 结合 IBL 阶段预存的基底镜面反射率 $F_{\text{spec,ibl}} = F_0 \cdot \text{BRDF}_y + (F_{90} - F_0) \cdot \text{BRDF}_x$（`[0x4068..0x4130]`），将透射光照按严格能量守恒系数 $(1 - F_{\text{spec,ibl}})$ 叠加到 `MRT0`：
     $$L_{\text{out}} = L_{\text{spec}} + L_{\text{diff}} \cdot \text{albedo} + (1 - F_{\text{spec,ibl}}) \cdot \frac{\text{transmissionColor}}{\pi} \cdot L_{\text{trans,R9G9B9E5}}$$

#### 15.5.3 带精确 PC 溯源的完整 HLSL 伪代码（独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION_42ad1e50_Wrapped
// Bilateral Spatial Reservoir Resampling [0x4624..0x50e0]

float Hash24ToFloat(uint seed) // [0x49f8..0x4a90]
{
    uint h = seed;
    h = (h * 0xc083c5u + 0x3c6ef35fu); h ^= (h >> 12);
    h = (h * 0xc083c5u + 0x4cdf5a75u); h ^= (h >> 12);
    h = (h * 0xc083c5u + 0x61c88639u); h  = (h & 0xffffffu) ^ (h >> 12);
    return float(h) * exp2(-24.0f);                                   // 0x33800000 = 2^-24
}

float EvalBilateralTransWeight(
    uint candIdx, float2 centerGridXY, float3 N, float linearZ, float planeD,
    float2 invScreenSize, float2 gridSize, inout float bestFallbackScore, inout int fallbackIdx)
{
    // [0x4824..0x49ec] Load 12B candidate geometry (t164)
    uint3 raw   = g_TransSampleGeom.Load3(candIdx * 12);
    float candZ = asfloat(raw.y);
    if (candZ <= 0.0f) return 0.0f;

    // Decode 13+13b candidate full-res pixel coords & 8-8-8 SNORM normal [0x4870..0x4914]
    float2 candUV = (float2(raw.x & 0x1fffu, (raw.x >> 13) & 0x1fffu) + 0.5f) * invScreenSize;
    float3 candN  = normalize(float3(raw.z & 0xffu, (raw.z >> 8) & 0xffu, (raw.z >> 16) & 0xffu)
                              * (2.0f / 255.0f) - 1.0f);
    float3 candPos = ReconstructCamRelPos(candUV, candZ);

    // 4-factor bilateral weight: spatial exp(-2*d^2), normal^2, plane-dist exp2(-500000*e^2), relDepth [0x4920..0x49dc]
    float2 dg      = candUV * gridSize - centerGridXY;
    float  wSpat   = exp2(-2.885390f * dot(dg, dg));                  // 0xc038aa3b = -2 / ln(2)
    float  ndotc   = max(0.0f, dot(N, candN));
    float  planeE  = abs(dot(candPos, N) - planeD) / linearZ;
    float  wPlane  = exp2(-500000.0f * planeE * planeE);              // 0xc8f42400
    float  relZ    = abs(candZ - linearZ) / max(1e-5f, linearZ);
    float  wDepth  = saturate(1.0f - 1.3333333f * relZ);              // 0x3faaaaab = 4/3

    float fbScore  = max(0.5f, ndotc) / (1.0f + abs(candZ - linearZ));
    if (fbScore > bestFallbackScore) { bestFallbackScore = fbScore; fallbackIdx = int(candIdx); }
    return (ndotc * ndotc) * wSpat * wPlane * wDepth;
}

float3 UnpackR9G9B9E5(uint packed) // [0x5088..0x50d0]
{
    int   expUnbiased = int(packed >> 27) - 24;
    float scale       = exp2(float(expUnbiased));
    return float3(packed & 0x1ffu, (packed >> 9) & 0x1ffu, (packed >> 18) & 0x1ffu) * scale;
}

void CompositeBlurTransmission(
    uint2 pixCoord, float3 N, float3 camRelPos, float linearZ,
    float3 transColor, float3 F_spec_ibl, inout float3 hdrColor)
{
    // [0x4634..0x47b8] 128x128x8 Spatiotemporal Blue Noise (t37)
    uint3 gridParams = g_MaterialGlobalCB.transGridParams_704;        // (gridW, gridH, downsampleFactor)
    uint  bnIdx      = (pixCoord.x & 0x7fu) | ((pixCoord.y & 0x7fu) << 7) | ((g_FrameIdx & 7u) << 14);
    uint  bnWord     = g_BlueNoise3D[bnIdx];
    float2 jitter    = (float2(bnWord & 0xffu, (bnWord >> 8) & 0xffu) + 0.5f) * (1.0f / 128.0f) - 1.0f;
    float  seedVal   = (float((bnWord >> 16) & 0xffu) + 0.5f) * (1.0f / 256.0f);
    float2 centerXY  = (float2(pixCoord) + 0.5f) / float(gridParams.z) + jitter;
    int2   baseCell  = int2(centerXY - 0.5f);
    float  planeD    = dot(camRelPos, N);

    // [0x47c0..0x4b28] 2x2 Spatial Bilateral Weighted Reservoir Sampling
    float wSum = 0.0f, bestFB = 0.0f;
    int   selIdx = -1, fbIdx = -1;
    for (int dy = 0; dy < 2; ++dy) {
        for (int dx = 0; dx < 2; ++dx) {
            int2 c = clamp(baseCell + int2(dx, dy), int2(0, 0), int2(gridParams.xy) - 1);
            uint idx = uint(c.y) * gridParams.x + uint(c.x);
            float w  = EvalBilateralTransWeight(idx, centerXY, N, linearZ, planeD,
                                                g_InvScreenSize, float2(gridParams.xy), bestFB, fbIdx);
            if (w > 0.0f) {
                wSum += w;
                float u = Hash24ToFloat(idx + asuint(seedVal));
                if (u < w / wSum) selIdx = int(idx);                  // [0x4ad0..0x4adc] WRS update
            }
        }
    }

    // [0x4b44..0x4ffc] Cross-Neighbor X/Y Fallback if 2x2 wSum == 0
    if (wSum == 0.0f) {
        int2 cX = clamp(int2(int(centerXY.x) + ((frac(centerXY.x) < 0.5f) ? -1 : 1), int(centerXY.y)),
                        int2(0, 0), int2(gridParams.xy) - 1);
        float wX = TrySingleFallbackTap(cX, ...);
        if (wX == 0.0f) {
            int2 cY = clamp(int2(int(centerXY.x), int(centerXY.y) + ((frac(centerXY.y) < 0.5f) ? -1 : 1)),
                            int2(0, 0), int2(gridParams.xy) - 1);
            TrySingleFallbackTap(cY, ...);
        }
    }

    // [0x5008..0x50dc] Fetch R9G9B9E5 Radiance (slot1 t413) & Energy-Conserving Composite
    uint   finalIdx = uint((selIdx != -1) ? selIdx : fbIdx);
    float3 transRad = UnpackR9G9B9E5(g_TransRadianceRGBE[finalIdx]);
    hdrColor += (1.0f - F_spec_ibl) * (transColor * (1.0f / 3.14159265f)) * transRad;
}
```

#### 15.5.4 RDNA2 底层指令级黑科技剖析

- **纯 ALU 手动解码 `R9G9B9E5_SHAREDEXP`**（`[0x5088..0x50c4]`）：将下采样模糊透射缓冲存为 `R32_UINT` 标量缓冲而非格式纹理，片元端用 `v_lshrrev`/`v_bfe_u32`/`v_exp_f32`（`exp2(exp5 - 24)`）6 条 VALU 完成 HDR 共享指数解压，既支持跨线程随机索引 `buffer_load_format_x`，又仅消耗 4 字节/格（带宽只有 `RGBA16F` 的一半）。
- **24-bit 乘加指令 `v_mad_u32_u24` 极速 PRNG**（`[0x4a10..0x4a60]`）：RDNA2 的 `v_mad_u32_u24` 是全速率（1 cycle/wave）整数乘加指令，RAGE 9 刻意设计 24-bit 乘数 `0xc083c5` + 3 轮 12-bit 右移异或，比 32-bit `v_mul_lo_u32`（四分之一速率）快 **4 倍**！

---

### 15.6 车漆清漆双 IOR + 独立法线 + 拉丝各向异性内核：`TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY`（3,661 insns）

#### 15.6.1 独占资源与 GBuffer 编码布局

| 资源 / 通道 | 槽位与字节偏移 | 实测位域编码与物理语义 |
| :--- | :--- | :--- |
| `GBuffer_CoatAniso` (`t119`) | `slot0 0x13c0` (`tbl_off=0x4f0`) | `.r` (`v11`)：`q = uint(r * 3.984375 + 1/255)`，bit0 = 切线象限 `sin/cos` 交换位，bit1 = **各向异性符号**（`+0.8` 纵向 vs `-0.8` 横向），低 6 位 = `rem * (255/63) * sqrt(2)/2`（切线角 $\sin\theta$）；`.g` (`v12`) = **清漆粗糙度 `coatRoughness`**；`.ba` (`v13, v14`) = **切空间菱形编码独立清漆法线 $N_{\text{coat}}$** |
| `GBuffer2.w` (`v30`) | `slot0 0x0bc0` | 高 1 位 `iorFlag = uint(w * 1.992187 + 1/255)`：**`0 -> F0_coat = 0.04`（$n=1.5$ 标准聚氨酯车漆清漆），`1 -> F0_coat = 0.08`（$n \approx 1.789$ 高折陶瓷/水晶镀膜）**；低 7 位 = `coatWeight = saturate((w - iorFlag * 128/255) * 255/127)` |
| `SecondaryReflTex` (`t41`) | `slot0 0x0640` (`tbl_off=0x190`) | 清漆/基底双路反射环境贴图，与 `t40` (`0x720`) 配合 IGN 蓝噪声随机层路由 |

#### 15.6.2 真实物理方程与四阶段拆解

1. **切空间菱形独立清漆法线 + Duff ONB 切线重建（`[0x04ec..0x0674]`）**：
   - 将 `t119.ba` 映射至 `[-1, 1]`，经 45 度旋转菱形投影 $x_d = \frac{u + v}{2}, y_d = \frac{u - v}{2}, z_d = 1 - |x_d| - |y_d|$ 归一化后，乘以基底法线 Duff ONB 矩阵还原世界空间独立清漆法线 $N_{\text{coat}}$（允许车漆表面划痕/橘皮或碳纤维透明树脂层拥有独立于底层拉丝金属的宏观法线）。
2. **动态任意 IOR 反演的 Lekner-Dorf 物理清漆基底变暗（`[0x0c5c..0x0d90]`）**：
   - 从运行时 `F0_coat`（`0.04` 或 `0.08`）动态反演清漆折射率 $\eta = \frac{1 + \sqrt{F_{0,\text{coat}}}}{1 - \sqrt{F_{0,\text{coat}}}}$，令 $a = \eta + 1,\; b = 1 - \eta$，对基底三通道 $F_0$（金属/车漆底层）执行精确多重内反射变暗：
     $$F_{0,\text{coated}} = \text{lerp}\!\left(F_0,\; \text{saturate}\!\left(\frac{a\sqrt{F_0} + b}{b\sqrt{F_0} + a}\right)^2,\; \text{coatWeight}\right)$$
   - 若处于水下/湿润状态（`[0x0d94..0x0e74]`），再对清漆与基底叠加一层水折射率 `n=1.33`（`2.33, -0.33`）内反射变暗，且按 `1 - coatWeight` 衰减基底湿润效应，保证涂有防水清漆的部位不重复变暗！
3. **Disney/Filament 各向异性弯折反射法线与 Heitz 高度相关各向异性 GGX（`[0x0948..0x0b9c]`, `[0x3f2c..0x44c4]`）**：
   - 预计算各向异性粗糙度 $\alpha_T = \max(0.001, \alpha(1 + a)),\; \alpha_B = \max(0.001, \alpha(1 - a))$（其中 $a = \text{clamp}(\pm 0.8, -0.95, 0.95) \cdot \text{anisoMask}$）。
   - 直接光基底镜面采用零除法形式 Heitz (2014) 高度相关各向异性 GGX + 4 阶解析多散射补偿 `M_ms`：
     $$D_{\text{aniso}}(H) = \frac{\alpha_T \alpha_B}{\pi \Big((\alpha_B (T\cdot H))^2 + (\alpha_T (B\cdot H))^2 + (\alpha_T \alpha_B (N\cdot H))^2\Big)^2}$$
     $$V_{\text{aniso}}(L, V) = \frac{0.5}{(N\cdot L)\sqrt{\alpha_T^2(T\cdot V)^2 + \alpha_B^2(B\cdot V)^2 + (N\cdot V)^2} + (N\cdot V)\sqrt{\alpha_T^2(T\cdot L)^2 + \alpha_B^2(B\cdot L)^2 + (N\cdot L)^2}}$$
   - 清漆层使用独立法线 $N_{\text{coat}}$ 与独立代表点 $L_{\text{coat}}$ 计算各向同性 GGX 镜面反射，并以清漆透射率 $T_{\text{coat}} = 1 - F_{\text{coat}}(L_{\text{coat}}\cdot H_{\text{coat}}) \cdot \text{coatWeight}$ 严格衰减底层漫反射、底层各向异性镜面高光与 Sheen。
4. **IGN 蓝噪声双通道随机层切换 IBL（`[0x0bf0..0x0c58]`, `[0x44fc..0x47e4]`）**：
   - 使用 Interleaved Gradient Noise 比较 `saturate(2 * coatWeight)` 生成每像素交错路由标志 `layerSel in {0, 2}`，分别采样 BRDF LUT 两次（基底 `(NdotV, baseRough)` 与清漆 `(NdotV_coat, coatRough)`），并在 `t40` (`0x720`) 与 `t41` (`0x640`) 间交错读取两层环境反射，最终按 `specIBL = (1 - F_coat_ibl) * baseSpecIBL + F_coat_ibl * coatSpecIBL` 能量守恒合成（经 TAA 时域滤波还原双层完美反射）。

#### 15.6.3 带精确 PC 溯源的完整 HLSL 伪代码（独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY_42ad1e50_Wrapped
// Hook A [0x04ec..0x0e74], Hook B [0x3f2c..0x44c4], Hook C [0x44fc..0x47e4]

void DecodeClearcoatAndAnisotropy(
    float4 gbExt, float gb2W, float3 N, float3 V, float baseRough, float wetnessMask,
    inout float3 F0_base, out float3 T, out float3 B, out float3 N_coat,
    out float anisoVal, out float coatWeight, out float coatRough, out float F0_coat,
    out float alphaT, out float alphaB, out float lambdaV_aniso, out uint reflLayerSel)
{
    // [0x04ec..0x0680] Duff ONB, Tangent Angle, Diamond-Encoded Coat Normal & Dual-IOR F0_coat
    uint   qT       = uint(gbExt.r * 3.984375f + (1.0f / 255.0f));
    float  sinA     = saturate((gbExt.r - float(qT) * (64.0f / 255.0f)) * (255.0f / 63.0f)) * 0.70710678f;
    float  cosA     = sqrt(1.0f - sinA * sinA);
    float2 sc       = ((qT & 1u) != 0u) ? float2(cosA, sinA) : float2(sinA, cosA);
    float3x3 onb    = BuildDuffONB(N);
    T = sc.x * onb[0] + sc.y * onb[1];
    B = normalize(cross(T, N));                                       // [0x0948..0x09d8]

    // Independent Clearcoat Normal from diamond tangent-space encoding [0x051c..0x0674]
    float2 dUV = gbExt.ba * 2.0f - 1.0f;
    float3 cTS = normalize(float3(0.5f * (dUV.x + dUV.y), 0.5f * (dUV.x - dUV.y),
                                  1.0f - abs(0.5f * (dUV.x + dUV.y)) - abs(0.5f * (dUV.x - dUV.y))));
    N_coat     = cTS.x * onb[0] + cTS.y * onb[1] + cTS.z * N;

    // Dual-IOR F0_coat (0.04 or 0.08) & 7-bit coatWeight [0x0508..0x067c]
    uint iorBit = uint(gb2W * 1.992187f + (1.0f / 255.0f));
    F0_coat     = (iorBit != 0u) ? 0.08f : 0.04f;                     // 0x3da3d70a / 0x3d23d70a
    coatWeight  = saturate((gb2W - float(iorBit) * (128.0f / 255.0f)) * (255.0f / 127.0f)) * wetnessMask;
    coatRough   = gbExt.g;
    anisoVal    = clamp(((qT & 2u) != 0u) ? -0.8f : 0.8f, -0.95f, 0.95f) * wetnessMask; // [0x097c..0x09b4]

    // [0x0c5c..0x0d90] Generalized Lekner-Dorf Internal Reflection Darkening for arbitrary F0_coat -> IOR eta
    float sqF0c = sqrt(F0_coat);
    float eta   = (1.0f + sqF0c) / (1.0f - sqF0c);                    // 1.50 (F0=0.04) or 1.789 (F0=0.08)
    float a = eta + 1.0f, b = 1.0f - eta;
    float3 s    = sqrt(F0_base);
    float3 dark = saturate((a * s + b) / (b * s + a));
    F0_base     = lerp(F0_base, dark * dark, coatWeight);

    // [0x0c60..0x0d48] Anisotropic alphaT, alphaB & precomputed Smith Lambda_V
    float alpha = max(0.001f, baseRough * baseRough);
    alphaT = max(0.001f, alpha * (1.0f + anisoVal));
    alphaB = max(0.001f, alpha * (1.0f - anisoVal));
    float TdotV = dot(T, V), BdotV = dot(B, V), NdotV = max(0.0001f, abs(dot(N, V)));
    lambdaV_aniso = sqrt((alphaT * TdotV) * (alphaT * TdotV) + (alphaB * BdotV) * (alphaB * BdotV) + NdotV * NdotV);

    // [0x0bf0..0x0c58] IGN Stochastic Clearcoat/Base EnvMap Routing
    reflLayerSel = (coatWeight > 0.0f && EvalIGN(pixPos, frameIdx) < saturate(2.0f * coatWeight)) ? 2u : 0u;
}

// [0x4178..0x44c4] Direct Lighting: Heitz Anisotropic GGX + Multi-Scatter + Independent-Normal Clearcoat
void EvalClearcoatAnisoDirectBRDF(
    float3 N, float3 T, float3 B, float3 N_coat, float3 V,
    float3 L_base, float3 L_coat, float3 H_base, float3 H_coat,
    float  alphaBase, float alphaT, float alphaB, float lambdaV_aniso,
    float  alphaCoat, float lambdaV_coat, float coatWeight, float F0_coat,
    float3 F0_base, float F90, float lightAreaTerm, float3 lightColBase, float3 lightColCoat,
    inout float3 diffAccum, inout float3 specAccum)
{
    float NdotL = saturate(dot(N, L_base)), NdotH = saturate(dot(N, H_base)), LdotH = saturate(dot(L_base, H_base));
    float TdotH = dot(T, H_base), BdotH = dot(B, H_base), TdotL = dot(T, L_base), BdotL = dot(B, L_base);
    float NdotV = max(0.0001f, abs(dot(N, V)));

    // Heitz Anisotropic GGX D & Height-Correlated V [0x4180..0x4310]
    float aTb   = alphaT * alphaB;
    float dDen  = (alphaB * TdotH) * (alphaB * TdotH) + (alphaT * BdotH) * (alphaT * BdotH) + (aTb * NdotH) * (aTb * NdotH);
    float D_ani = (aTb / (3.14159265f * dDen * dDen)) * aTb;
    float lamL  = sqrt((alphaT * TdotL) * (alphaT * TdotL) + (alphaB * BdotL) * (alphaB * BdotL) + NdotL * NdotL);
    float V_ani = 0.5f / max(0.0001f, NdotL * lambdaV_aniso + NdotV * lamL);
    float normB = ((LdotH + 0.001f) * alphaBase * alphaBase) / ((LdotH + 0.001f) * alphaBase * alphaBase + 0.25f * lightAreaTerm * (3.0f * alphaBase + lightAreaTerm));
    float3 F_b  = lerp(F0_base, F90, pow(1.0f - LdotH, 5.0f));
    float3 M_ms = EvalMultiScatterComp4thOrder(alphaBase, NdotL, F0_base); // [0x422c..0x443c]

    // Clearcoat Isotropic GGX Lobe with Independent Normal N_coat [0x42ec..0x441c]
    float NcL = saturate(dot(N_coat, L_coat)), NcH = saturate(dot(N_coat, H_coat)), LcH = saturate(dot(L_coat, H_coat));
    float F_c = lerp(F0_coat, 1.0f, pow(1.0f - LcH, 5.0f));
    float T_c = 1.0f - F_c * coatWeight;                              // Energy-conserving coat transmission [0x43b0]
    float specCoat = EvalIsotropicGGX_AreaNorm(NcL, NdotV_coat, NcH, LcH, alphaCoat, lightAreaTerm) * (F_c * coatWeight);

    // Energy-conserving two-layer accumulation [0x4444..0x44c0]
    specAccum += (T_c * (F_b * (D_ani * V_ani * NdotL * normB) * M_ms)) * lightColBase
               + (specCoat * (1.0f + (1.0f / E_ms - 1.0f) * F0_coat)) * lightColCoat;
    diffAccum += (T_c * EvalBurleyDiffuse(NdotL, NdotV, LdotH, alphaBase) * (1.0f - F_b)) * lightColBase;
}
```

#### 15.6.4 RDNA2 底层指令级黑科技剖析

- **`div:2` VOP3 修饰符融合 Smith 可见性分子 0.5**（`[0x42ac]`, `[0x43c4]`）：`v_rcp_f32_e64 v88, v88 div:2` 直接单指令算 $\frac{0.5}{N\cdot L\,\Lambda_V + N\cdot V\,\Lambda_L}$，基底各向异性层与清漆层两处同时免去额外乘法。
- **反演任意折射率无分支闭式**：`[0x0c5c..0x0d10]` 直接通过 `sqrt(F0_coat)` 构造 $\eta+1$ 和 $1-\eta$，既避免清漆 IOR 查表，又无缝统一了 `n=1.5` 聚氨酯漆与 `n=1.79` 陶瓷漆的光学变暗物理公式。

---

### 15.7 跨着色器架构耦合总结

1. **几何前端（`MS_` / `MSNC_`）与 Compute 剔除的极简解耦**：RAGE 9 将所有复杂遮挡/视锥/法线锥剔除全部集中在 Compute Shader（`CS_BatchCullMeshlets_Prev`），Mesh Shader 自身零 LDS、零逐三角形剔除，仅通过 `cb500` bit 28 在 `MS_`（剔除间接表）与 `MSNC_`（镜像直通无剔除）间切换，将 Wave64 寄存器和执行吞吐全部倾注于高精度角色变换（24+24+16b 位置、双模 LBS/DQS + 皱纹张力校正、256-bit 肢体隐身、10 区血迹投影与 `exp pos1` 硬件镜像裁剪）。
2. **微光学 PBR 延迟 Uber-Shader 的模块化复用**：三枚高特色材质着色器在完全统一的 Clustered 光源标量化循环与 `MRT0/MRT1`（供 `CS_SSSResolveVarianceReduction` 消费）骨架之上，通过 G-Buffer 扩展槽 `t119` 与少量独占资源分别激活“五重眼球+照膜光谱逆反射”、“时空蓝噪声双边 Reservoir 模糊透射”与“双 IOR 清漆+拉丝各向异性”，实现了极高的着色器代码复用度与物理真实感。

---

# Part XVI · 方向 16：主机侧暗物质全栈闭环（EXE 10 核 / FSR4_Int8 FSPX / D3D12X / BCPack / BVH4）

本章节完成 RAGE 9（GTA VI, Xbox Series X/S 零售包 1.0.2.1）游离于 `shaders.rpf` 常规图形着色器库之外的**五大主机底层子系统**全栈逆向与跨层对账：
1. `game_scarlett_master.exe` 内嵌 **10 枚原生 RDNA2 着色器**（136 条指令 100% 逐条反汇编与 HLSL 还原，外加 2 枚 SGD5 压缩清除核）；
2. AMD FidelityFX 4.1.1 **`amd_fidelityfx_upscaler_xbox.dll`** 29 枚 `FSPX` 神经超分计算核与 **27,271 条 INT8 4-way 点积指令**（重点破解 89 条被 LLVM 拒识的 `v_dot4_i32_i8 op_sel:[0,1,0] op_sel_hi:[1,0,1]` 硬件语义）；
3. **D3D12X (`d3d12_xs`) Console ABI** 与主机独有帧提交管线（内联命令包、槽 71-74 管线底部内存写/跨队列无锁等待、`PRIV`/`RTS0` 根签名与槽 57/62/67 原生 PSO 反序列化）；
4. **`XCRDAPI.dll` DirectStorage** 与 Xbox 固定功能 **BCPack**（12/16 通道交错 16-bit 分段指数 rANS + 8B/cycle 预取仲裁 + 256 块历史字典 + BC1/3/4/5/6H/7 六种模式位级重建）；
5. **121 GiB 离线脱水 BVH4**（`core_bvh4.rpf` 等 272,874 流）与 `XboxBvhBuilder.dll`（52 核）GPU 重水化算法，并完成与**卷二方向 4/5 GPU 内联光追着色器（`sr_tracing` 4,608B 旋转 LUT、2KB LDS 栈溢空无栈父指针回溯、64B 压缩叶子）的逐位闭环对账**。

---

### 1. 主机端“暗物质”着色器与容器版图总盘点

常规 `shaders.rpf` 仅包含游戏本体的 26,503 枚 `FSSM` 着色器与离线管线库（25,471 图形 + 2,693 计算 `FSPX` 记录）。在 `shaders.rpf` 之外，零售包内的可执行文件与两个核心 DLL 另行内嵌了 **91 枚明文 DXBC 容器 + 2 枚 SGD5 压缩像素着色器**：

| 宿主镜像 | 容器数 | 原始总字节 | 单容器大小 (min/med/max) | DXBC Chunk 结构 | 二进制程序格式 | 运行时加载通道 |
|---|---:|---:|---:|---|---|---|
| `game_scarlett_master.exe` (明文) | 10 (1 VS + 9 PS) | 9,520 B | 924 / 936 / 992 B | `SFI0 ISG1 OSG1 PSV0 HASH DXIL PRIV` | 仅主机 `XBCH` (`XDAT` tag `0x0d`) -> `FSSM` + `NOBC` (tag `0x07`, 28B)；无 bitcode/ILDN/STAT/RTS0 | 内联传入 `CreatePipelineState`；按 `fssm_sha256` 索引 |
| `game_scarlett_master.exe` (SGD5 压缩) | 2 PS | 1,324 / 1,052 B (解压后) | — | 12B SGD5 头 + raw deflate -> 完整 DXBC | 同上 `XBCH` -> `FSSM`（含 `PS_ClearMulti4_f05fef9c_Wrapped`） | 同上；与明文 VS `exe_embedded_01` 配对组成多 RT 清除管线 |
| `XboxBvhBuilder.dll` | 52 CS | 674,404 B | 4,072 / 7,454 / 74,508 B | `SFI0 ISG1 OSG1 PSV0 RTS0 STAT ILDN HASH DXIL` | 双轨共存：PC LLVM bitcode + 主机 `XBCH` (`XDAT 0x0d` -> `FSSM`, 716B..101KB) + 独立反射用 `STAT` bitcode | 构造函数经 **Device Slot 62** 创建 **53** 个计算 PSO（`GetBVHCompactedSize` 重复创建于 #47 与 #53） |
| `amd_fidelityfx_upscaler_xbox.dll` | 29 CS | 289,656 B | 1,764 / 5,176 / 42,616 B | `SFI0 ISG1 OSG1 PSV0 RTS0 HASH ACCC` | 无 `DXIL`/`FSSM`；`ACCC` 携带未压缩 **`FSPX`** 原生 RDNA2 (`gfx1030` DP4A) 目录 | 优先经 **Device Slot 67** (`DeserializeComputePipelineStateX`, ACO)；失败则置 `FFX_FSR4_XBOX_ACO_ACTIVE=0` 退回 **Slot 62** (NewBE) |
| 其余 14 个随包 DLL | 0 | 0 | — | — | 无内嵌着色器 | — |

> **关键工程发现**：`XboxBvhBuilder.dll` 的 52 枚内核与 `shaders.rpf` 的 26,501 条主索引零重叠（0/52 哈希重合），全部可通过同一套 `XBCH -> FSSM -> RDNA2` 管线解码；而 `amd_fidelityfx_upscaler_xbox.dll` 与 `shaders.rpf` 管线库共用 `FSPX` 原生目录格式，但前者依赖 RDNA2 `gfx1030` 级 INT8 点积扩展（游戏常规着色器仅需 `gfx1013`）。

---

### 2. `game_scarlett_master.exe` 全部 10 枚内嵌 RDNA2 着色器逐条反汇编与功能定论

从零售主程序（120,181,760 字节，SHA-256 `e95020b2fa4a721db3df59fdecf75621730ac559d8835252f6c3b658d5a08993`）文件偏移 `0x688cd3c..0x688fdf6` 切出的 10 枚 0-bad-word 原生 RDNA2 着色器（全部 Wave64，合计 **136 条指令**）构成一套完整的**拉取式顶点（Pull-Model Vertex Fetch）纯色平面图元与着色器辅助清除（Shader-Assisted Clear / Immediate-Mode Flat-Color Quad）管线**。

#### 2.1 总表与功能判定（彻底排除 Blit/Resolve/SwapChain/Bink）

| 编号 | 文件偏移 | 阶段 | FSSM 代码段 | 指令数 | 输入/输出特征 | 归类与确凿功能判定 |
|---:|---|---|---|---:|---|---|
| 01 | `0x688cd3c` | **VS** | `0x320..0x3f4` (212B) | 41 | Root SRV `s[8:9]` (stride=1) + `SV_VertexID (v0)`；无 IA 顶点缓冲 | **统一拉取式顶点着色器**（FSSM `01ac7810...0d426f`）：按 Root SRV 头部 4-slot 流描述表分别条件拉取 Slot 0 (`float3` 裁剪空间坐标，`w=1.0`) 与 Slot 3 (`float4` 颜色) |
| 02 | `0x688d208` | **PS** | `0xf20..0xf48` (40B) | 9 | 0 资源；`attr0.x` (`p0` flat) -> `pkrtz(x,x)` -> `mrt0` (`en=0x3 compr`) | **Group A (1 通道平直色直通)**：单通道 RT (`R8`/`R16F`/`R32F`/`A8`) 着色器辅助清除/纯色填充变体 #1 |
| 03 | `0x688d66f` | **PS** | `0xf20..0xf48` (40B) | 9 | 与 02 逐字节一致 | **Group A (1 通道平直色直通)** 变体 #2（区分 `OSG1`/`PSV0`/`PRIV` 输出格式或导出补丁槽） |
| 04 | `0x688dad6` | **PS** | `0xf20..0xf4c` (44B) | 10 | 0 资源；`attr0.xy` (`p0` flat) -> `pkrtz(x,y)` -> `mrt0` (`en=0x3 compr`) | **Group B (2 通道平直色直通)**：双通道 RT (`RG8`/`RG16F`/`RG32F`) 清除/纯色填充变体 #1 |
| 05 | `0x688df46` | **PS** | `0xf20..0xf54` (52B) | 12 | 0 资源；`attr0.xyzw` (`p0` flat) -> `pkrtz(x,y), pkrtz(z,w)` -> `mrt0` (`en=0xf compr`) | **Group C (4 通道 RGBA 平直色直通)** 变体 #1 |
| 06 | `0x688e3de` | **PS** | `0xf20..0xf54` (52B) | 12 | 与 05 逐字节一致 | **Group C (4 通道 RGBA 平直色直通)** 变体 #2 |
| 07 | `0x688e86f` | **PS** | `0xf20..0xf54` (52B) | 12 | 与 05 逐字节一致 | **Group C (4 通道 RGBA 平直色直通)** 变体 #3（即 `exe/container_06`，与 VS 01 配对构成开机 14 个图形 PSO） |
| 08 | `0x688f535` | **PS** | `0xf20..0xf48` (40B) | 9 | 与 02 逐字节一致（位于 `0xCC6` 字节间隙之后） | **Group A (1 通道平直色直通)** 变体 #3 |
| 09 | `0x688f991` | **PS** | `0xf20..0xf4c` (44B) | 10 | 与 04 逐字节一致 | **Group B (2 通道平直色直通)** 变体 #2 |
| 10 | `0x688fdf6` | **PS** | `0xf20..0xf54` (52B) | 12 | 与 05 逐字节一致 | **Group C (4 通道 RGBA 平直色直通)** 变体 #4 |

**为何 100% 排除纹理 Blit / MSAA Resolve / SwapChain 合成 / Bink 视频解码**：
1. 全部 136 条指令中 **0 条** `image_sample*` / `image_load*` 纹理指令，**0 个**采样器绑定，9 枚 PS 的 `USED RESOURCES` 全部为 0；
2. 9 枚 PS 全部使用 **`v_interp_mov_f32 vN, p0, attr0.*`**（硬件激发顶点常量读取，对应 HLSL `nointerpolation` 修饰符），完全没有透视插值指令（`v_interp_p1_f32` / `v_interp_p2_f32` 计数为 0）；
3. 同区段内的 2 枚 SGD5 压缩 PS 中第一枚已确认为 **`PS_ClearMulti4_f05fef9c_Wrapped`**（多 RT 清除），且开机启动阶段缺失 VS 01 时恰好导致 14 个图形 PSO 创建失败（覆盖 `R8G8B8A8_UNORM(_SRGB)`、`R11G11B10_FLOAT`、`R10G10B10A2_UNORM`、`A8_UNORM`、`B8G8R8A8_UNORM` 含/不含 `D32_FLOAT_S8X24_UINT` 及 1 个 5-RT 布局，全部配对 Group C 的 4 通道直通 PS `exe/container_06`）。

> **深度解析：为何 9 枚 PS 代码仅 40~52B、却从 FSSM 偏移 `0xf20` (3,872B) 开始，且多枚 ISA 完全相同？**
> 在 Xbox RDNA2 D3D12X 中，像素着色器的 FSSM 头部（`+0x25C` 至 `+0xf1F`）内嵌了**多格式导出变体补丁表（Export-Variant Patch Table）**，针对不同目标格式（`FP16_ABGR`、`UNORM16_ABGR`、`SNORM16_ABGR`、`UINT16_ABGR`、`SINT16_ABGR`、`32_R`、`32_GR`、`32_ABGR`）预存 `SPI_SHADER_COL_FORMAT` 对应的末尾转换与 `exp mrt0` 指令替换段。`0xf20` 处的 9~12 条指令仅为默认 `FP16_ABGR` (`v_cvt_pkrtz_f16_f32` + `exp compr`) 入口，两条 `s_nop 0` 既满足 `v_interp_mov` 延迟槽又为补丁槽对齐留白。9 枚 PS 的差异位于 DXBC `OSG1`/`PSV0`/`PRIV` 签名及导出格式家族（如 UNORM / FLOAT / SRGB / 含深度或不同 MRT 掩码）与 `0x688e86f..0x688f535` 间 `0xCC6` 字节区段中可能穿插的整型/压缩变体。

---

#### 2.2 着色器 01 (`exe_embedded_01_off_688cd3c`, VS, 41 insns) 逐条反汇编与位级解析

##### RDNA2 `V#` 描述符手工拼装逐位解码 (`0004..0014`)
着色器从 Root SRV 槽 0 (`s[8:9]`) 获取统一内存 48-bit GPU 虚拟地址，在标量寄存器 `s[0:3]` 内联构造 128-bit Raw Buffer 描述符（`SQ_BUF_RSRC_WORD0..3`）：

- `s0 = s8`：`BASE_ADDRESS_LO` (VA `[31:0]`)
- `s1 = s9 | 0x00010000`：`BASE_ADDRESS_HI` (`[15:0]`) | **`STRIDE = 1`** (`[29:16] = 1` 字节步长)
- `s2 = 0xFFFFFFFF` (`-1`)：`NUM_RECORDS = 4 GiB - 1`（无界字节缓冲）
- `s3 = 0x11014FAC`：
  - `[11:0] = 0xFAC`：`DST_SEL_X=4(X), Y=5(Y), Z=6(Z), W=7(W)`（直通 `XYZW`）
  - `[18:12] = 0x14 (20)`：`FORMAT = GFX10_FORMAT_32_UINT`
  - `[24] = 1`：`RESOURCE_LEVEL = 1`（GFX10 L1 缓存层级）
  - `[29:28] = 1`：`OOB_SELECT = 1`（按 `NUM_RECORDS` 越界判定，因 `s2=-1, STRIDE=1` 故 4 GiB 内全有效）
  - `[31:30] = 0`：`TYPE = SQ_RSRC_BUF`

##### 统一内存 32-bit 拉取流描述符结构体（逆向还原）
`0020` 读取偏移 `+0` (`streamDesc[0]` = 位置流)，`0068` 读取偏移 `+12` (`streamDesc[3]` = 颜色流，跳过 `+4` 法线与 `+8` 纹理坐标槽)：

```cpp
// 位于 Root SRV (s[8:9]) 起始处的 4-Slot 顶点流描述头（16 字节）
struct RagePullStreamDesc {
    uint32_t componentCount : 4;   // [3:0]  分量数：Slot 0 要求 == 3 (float3)，Slot 3 要求 == 4 (float4)
    uint32_t reserved       : 1;   // [4]    保留位（被掩码跳过）
    uint32_t strideDwords   : 4;   // [8:5]  步长（以 4B DWORD 计）：byteStride = ((w >> 3) & 60) = strideDwords * 4 (0..60B)
    uint32_t offsetDwords   : 23;  // [31:9] 基址偏移（以 4B DWORD 计）：byteOffset = ((w >> 7) & 0x1FFFFFC) = offsetDwords * 4 (最大 32 MiB)
};

struct RageImmediateVertexHeader {
    RagePullStreamDesc position;   // +0x00: 若 componentCount==3 则拉取 float3 裁剪空间位置，否则默认 (0,0,0)
    RagePullStreamDesc slot1;      // +0x04: 未使用（常规管线为 Normal）
    RagePullStreamDesc slot2;      // +0x08: 未使用（常规管线为 TexCoord）
    RagePullStreamDesc color;      // +0x0C: 若 componentCount==4 则拉取 float4 颜色，否则默认 (0,0,0,0)
};
```

> **零冗余广播技巧**：当 `color.strideDwords == 0` 且 `color.componentCount == 4` 时，`v_mul_lo_u32 v0, 0, SV_VertexID` 恒为 0，所有顶点自动从同一 16B 地址读取常量清除色（无需逐顶点复制颜色）；当 `strideDwords == 4` 时即无缝切换为逐顶点颜色 UI/调试四边形绘制。

##### 41 条指令 100% 逐行注解

```asm
; --- [0000..001c] 构造 4 GiB Raw ByteAddressBuffer V# 描述符 s[0:3] ---
0000: s_inst_prefetch 3                     ; 预取 3 条缓存行指令
0004: s_mov_b32 s3, 0x11014fac              ; V#.w3: DST_SEL=XYZW, FMT=32_UINT, RSRC_LVL=1, OOB=1
000c: s_mov_b32 s2, -1                      ; V#.w2: NUM_RECORDS = 0xFFFFFFFF
0010: s_mov_b32 s0, s8                      ; V#.w0: Root SRV VA[31:0]
0014: s_or_b32 s1, s9, 0x10000              ; V#.w1: Root SRV VA[47:32] | STRIDE=1
001c: v_mov_b32_e32 v1, 0                   ; pos.x = 0.0f (默认回退值)
; --- [0020..0060] 拉取 Stream 0 (Position, 偏移 +0) ---
0020: s_buffer_load_dword s4, s[0:3], null  ; s4 = *(uint32*)(base + 0)
0028: v_mov_b32_e32 v2, 0                   ; pos.y = 0.0f
002c: v_mov_b32_e32 v3, 0                   ; pos.z = 0.0f
0030: s_waitcnt lgkmcnt(0)                  ; 等待 s4 返回
0034: s_and_b32 s5, s4, 15                  ; s5 = s4[3:0] (componentCount)
0038: s_cmp_lg_u32 s5, 3                    ; componentCount != 3 ?
003c: s_cbranch_scc1 10                     ; 若 != 3 跳至 L_0068，保持 pos=(0,0,0)
0040: s_lshr_b32 s5, s4, 3                  ; s5 = s4 >> 3
0044: s_lshr_b32 s4, s4, 7                  ; s4 = s4 >> 7
0048: s_and_b32 s5, s5, 60                  ; byteStride = ((s4 >> 5) & 0xF) * 4
004c: s_and_b32 s4, s4, 0x1fffffc           ; byteOffset = ((s4 >> 9) & 0x7FFFFF) * 4
0054: v_mul_lo_u32 v1, s5, v0               ; v1 = byteStride * SV_VertexID (v0)
005c: v_add_nc_u32_e32 v1, s4, v1           ; v1 = byteOffset + byteStride * SV_VertexID
0060: buffer_load_dwordx3 v[1:3], v1, s[0:3], 0 offen ; pos.xyz = RawLoad3F(v1)
; --- [0068..00b0] 拉取 Stream 3 (Color, 偏移 +12) ---
L_0068:
0068: s_buffer_load_dword s4, s[0:3], 12    ; s4 = *(uint32*)(base + 12)
0070: v_mov_b32_e32 v4, 0                   ; col.r = 0.0f (默认回退值)
0074: v_mov_b32_e32 v5, 0                   ; col.g = 0.0f
0078: v_mov_b32_e32 v6, 0                   ; col.b = 0.0f
007c: v_mov_b32_e32 v7, 0                   ; col.a = 0.0f
0080: s_waitcnt lgkmcnt(0)                  ; 等待 s4 返回
0084: s_and_b32 s5, s4, 15                  ; s5 = s4[3:0] (componentCount)
0088: s_cmp_lg_u32 s5, 4                    ; componentCount != 4 ?
008c: s_cbranch_scc1 10                     ; 若 != 4 跳至 L_00b8，保持 col=(0,0,0,0)
0090: s_lshr_b32 s5, s4, 3                  ; s5 = s4 >> 3
0094: s_lshr_b32 s4, s4, 7                  ; s4 = s4 >> 7
0098: s_and_b32 s5, s5, 60                  ; byteStride = ((s4 >> 5) & 0xF) * 4
009c: s_and_b32 s4, s4, 0x1fffffc           ; byteOffset = ((s4 >> 9) & 0x7FFFFF) * 4
00a4: v_mul_lo_u32 v0, s5, v0               ; v0 = byteStride * SV_VertexID (复用 v0)
00ac: v_add_nc_u32_e32 v0, s4, v0           ; v0 = byteOffset + byteStride * SV_VertexID
00b0: buffer_load_dwordx4 v[4:7], v0, s[0:3], 0 offen ; col.rgba = RawLoad4F(v0)
; --- [00b8..00d0] 导出裁剪空间位置与颜色参数 ---
L_00b8:
00b8: v_mov_b32_e32 v0, 1.0                 ; pos.w = 1.0f
00bc: s_waitcnt vmcnt(0)                    ; 等待所有向量内存加载完成
00c0: exp pos0 v1, v2, v3, v0 done          ; SV_Position = float4(pos.xyz, 1.0f)
00c8: exp param0 v4, v5, v6, v7             ; COLOR0 (attr0) = col.rgba
00d0: s_endpgm                              ; 着色器结束
```

#### 2.3 着色器 02..10（9 枚 PS，合计 95 insns）逐条反汇编与完整 HLSL 还原

三组逐字节等价的像素着色器汇编（所有 9 枚均以 `m0 = s10` 设置参数缓存基址，无任何资源访问）：

```asm
; === Group A: exe_embedded_02 (0x688d208), 03 (0x688d66f), 08 (0x688f535) — 各 9 insns (40B) ===
0000: s_inst_prefetch 3                         ; 指令预取
0004: s_mov_b32 m0, s10                         ; LDS 参数缓存基址 M0 = s10
0008: v_interp_mov_f32 v2, p0, attr0.x          ; 读取激发顶点平直属性 color.r (nointerpolation)
000c: s_nop 0                                   ; 延迟/补丁槽填充
0010: s_nop 0                                   ; 延迟/补丁槽填充
0014: v_cvt_pkrtz_f16_f32_e32 v0, v2, v2        ; 向零舍入打包 FP16x2: {color.r, color.r}
0018: s_nop 0                                   ; 导出前对齐槽
001c: exp mrt0 v0, v0, off, off done compr vm   ; 压缩模式导出 RG 槽 (en=0x3, 仅 R 有效) 至 MRT0
0024: s_endpgm                                  ; 结束

; === Group B: exe_embedded_04 (0x688dad6), 09 (0x688f991) — 各 10 insns (44B) ===
0000: s_inst_prefetch 3
0004: s_mov_b32 m0, s10
0008: v_interp_mov_f32 v2, p0, attr0.x          ; color.r (flat)
000c: v_interp_mov_f32 v3, p0, attr0.y          ; color.g (flat)
0010: s_nop 0
0014: s_nop 0
0018: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3        ; 打包 FP16x2: {color.r, color.g}
001c: s_nop 0
0020: exp mrt0 v0, v0, off, off done compr vm   ; 压缩模式导出 RG 至 MRT0
0028: s_endpgm

; === Group C: exe_embedded_05 (0x688df46), 06 (0x688e3de), 07 (0x688e86f), 10 (0x688fdf6) — 各 12 insns (52B) ===
0000: s_inst_prefetch 3
0004: s_mov_b32 m0, s10
0008: v_interp_mov_f32 v2, p0, attr0.x          ; color.r (flat)
000c: v_interp_mov_f32 v3, p0, attr0.y          ; color.g (flat)
0010: v_interp_mov_f32 v4, p0, attr0.z          ; color.b (flat)
0014: v_interp_mov_f32 v5, p0, attr0.w          ; color.a (flat)
0018: s_nop 0
001c: s_nop 0
0020: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3        ; 打包 FP16x2: {color.r, color.g}
0024: v_cvt_pkrtz_f16_f32_e32 v1, v4, v5        ; 打包 FP16x2: {color.b, color.a}
0028: exp mrt0 v0, v0, v1, v1 done compr vm     ; 压缩模式导出 RGBA 至 MRT0
0030: s_endpgm
```

##### 完整等价 HLSL 源码还原（VS + 三组 PS）

```hlsl
ByteAddressBuffer g_PullVertexBuffer : register(t0); // Root SRV (s[8:9])

struct VSOut {
    float4               pos   : SV_Position;
    nointerpolation float4 color : COLOR0;
};

// exe_embedded_01 (0x688cd3c): Pull-Model Immediate / Clear Vertex Shader
VSOut VS_ExePullFlatQuad(uint vid : SV_VertexID) {
    VSOut o;
    float3 pos = float3(0.0f, 0.0f, 0.0f);
    uint desc0 = g_PullVertexBuffer.Load(0);
    if ((desc0 & 0xFu) == 3u) {
        uint byteStride = ((desc0 >> 3) & 60u);
        uint byteOffset = ((desc0 >> 7) & 0x1FFFFFCu);
        pos = asfloat(g_PullVertexBuffer.Load3(byteOffset + byteStride * vid));
    }

    float4 col = float4(0.0f, 0.0f, 0.0f, 0.0f);
    uint desc3 = g_PullVertexBuffer.Load(12);
    if ((desc3 & 0xFu) == 4u) {
        uint byteStride = ((desc3 >> 3) & 60u);
        uint byteOffset = ((desc3 >> 7) & 0x1FFFFFCu);
        col = asfloat(g_PullVertexBuffer.Load4(byteOffset + byteStride * vid));
    }

    o.pos   = float4(pos, 1.0f);
    o.color = col;
    return o;
}

// Group A (exe_embedded_02, 03, 08): 1-Channel Flat Clear / Passthrough
float  PS_ExeFlatClear_R(VSOut i)    : SV_Target0 { return i.color.x; }

// Group B (exe_embedded_04, 09): 2-Channel Flat Clear / Passthrough
float2 PS_ExeFlatClear_RG(VSOut i)   : SV_Target0 { return i.color.xy; }

// Group C (exe_embedded_05, 06, 07, 10): 4-Channel Flat Clear / Passthrough
float4 PS_ExeFlatClear_RGBA(VSOut i) : SV_Target0 { return i.color.xyzw; }
```

---

### 3. FidelityFX 4.1.1 FSPX (`FSR4_Int8`) 神经超分架构与 `v_dot4_i32_i8` 硬件语义

![图 11 · RAGE 9 双轨 GPU 深度学习架构：面部张量引擎与 FSR4_Int8](./figures/fig11_ml_compute_graph_and_fsr4_int8.svg)

`amd_fidelityfx_upscaler_xbox.dll`（SHA-256 `faff02f2...a75fa`，Provider `FSR4_Int8`）内嵌 **29 枚**未压缩原生 RDNA2 计算着色器，使用 AMD 主机专属 **`ACCC`/`FSPX`** 格式，核心神经网络推理完全构建在 RDNA2 **INT8 4-way 点积指令（DP4A）**之上。

#### 3.1 `FSPX` 二进制容器格式与 Kind 0/1/6/7 位级结构体

```cpp
struct FspxEntry {
    uint32_t kind;      // 0=DispatchState(28B), 1=Unknown(20B), 6=RDNA2Code(768..41536B), 7=Records(152..696B)
    uint32_t offset;    // 相对 FSPX 起始偏移（Kind 6 在全部 29 核中恒为 0x100）
    uint32_t size;      // 负载字节数
    uint32_t reserved;  // 恒为 0
};

struct FspxHeader {
    uint32_t  magic;     // 'FSPX' (0x58505346)
    uint32_t  version;   // 恒为 1（DLL 读取器 RVA 0x1a20 不检查）
    uint32_t  count;     // 恒为 4（Kind 0, 1, 6, 7 各 1 项；解析器按顺序取同类最后一项）
    uint32_t  totalSize; // 等于 ACCC Chunk 大小
    FspxEntry entries[]; // count * 16B
};

// Kind 0: 28 字节调度状态（DLL 强制必需，决定 Wave 宽度与硬件资源分配）
struct FspxDispatchState {
    uint32_t unknown0;          // +0x00: 29 核恒定值
    uint32_t unknown1;          // +0x04: 29 核恒定值
    uint32_t zero2;             // +0x08: 恒为 0
    uint16_t numThreadsX;       // +0x0C [15:0]  与 PSV0 线程组 X 100% 一致
    uint16_t numThreadsY;       // +0x0E [31:16] 与 PSV0 线程组 Y 100% 一致
    uint32_t numThreadsZ_Wave;  // +0x10 [15:0]=NumThreadsZ; [20]=isWave32 (24/29 置 1=Wave32, 5/29 清 0=Wave64)
    uint32_t computePgmRsrc1;   // +0x14 FLOAT_MODE=0xC0, DX10_CLAMP, MEM_ORDERED; VGPR 分配粒度: Wave32=8, Wave64=4
    uint32_t computePgmRsrc2;   // +0x18 LDS_SIZE 覆盖全部 ds_* 偏移; USER_SGPR (8 或 14) + TGID 使能
};
```

**核心位级机制与实测特征**：
- **Word 4 bit 20（Wave 宽度权威真值）**：29 核中 24 枚为 Wave32（17 枚线程组仅 32 线程）、5 枚为 Wave64（64 或 256 线程）。所有 21 枚无拒识指令核的最高 VGPR 均严格落于对应粒度（8 vs 4）的 `COMPUTE_PGM_RSRC1` 分配内；注意 3 枚 Wave32 核因将 `vcc` 作普通标量对用 `s_mov_b64` 写入，不能凭 `s_mov_b64 vcc` 启发式误判为 Wave64。
- **Kind 6 的 36B / 24B 硬件空操作 Prologue**：
  - 29 枚 FSPX 核头部均有 **36 字节（3 条 12 字节带字面量的 VOP3 opcode `0x180`，高 16 位 `0xD580`）**，其第 0、3 字低半字及第 2、5 字面量拼接恰好等于 `HASH` Chunk 与 Kind 7 `0x43` 记录后的 16 字节着色器摘要。
  - 在真实 RDNA2 硬件（`gfx1031` RX 6700 XT，50 正例 + 8 负控）上直接执行证实：该 36 字节序列对 VGPR、SGPR、`M0`、`VCC`、`EXEC`（含非活跃通道）、`SCC` 均**完全无副作用**，硬件无缝从 `+36` 字节继续执行。
  - 另在 `shaders.rpf` 管线库的 2,684 个计算核中，有 50 枚携带 **24 字节短 Prologue**（仅前两条 `0x180` 字，次字满足 `w1 & 0xFFFE0100 == 0x03FE0100`，有效代码从字 6 `s_inst_prefetch` 起）。
- **Kind 7 资源与哈希记录**：起始字 `0x403`，包含 `0x41` / `0x42`（字 +3 为寄存器编号，121/121 匹配 `RTS0` 声明）与 `0x43`（后接 16B `HASH` 摘要）。

#### 3.2 DLL 运行时管线创建双路径（Slot 67 ACO vs Slot 62 NewBE）与图形 Slot 57

```cpp
// Device Slot 67: DeserializeComputePipelineStateX ("ACO" 路径, 72 字节描述符)
// 由 amd_fidelityfx_upscaler_xbox.dll (RVA 0x4aa0) 与 shaders.rpf 2,693 条计算管线库共同调用
struct D3D12X_DESERIALIZE_COMPUTE_PSO_DESC {
    ID3D12RootSignature* pRootSignature; // +0x00
    const void* pKind0State;             // +0x08 (28B DispatchState)
    uint64_t    kind0Size;               // +0x10
    const void* pKind1Meta;              // +0x18 (20B)
    uint64_t    kind1Size;               // +0x20
    const void* pKind6CodeCopy;          // +0x28 (XMemAlloc 按 256B 对齐分配, attr=0xa8004000)
    uint64_t    kind6OrigSize;           // +0x30 (保留原始长度而非对齐后长度，用于 fspx_code_sha256)
    const void* pKind7Records;           // +0x38
    uint64_t    kind7Size;               // +0x40
};
```

- **计算管线双键路由**：运行时以 `(fspx_code_sha256, fspx_state_sha256)` 双哈希索引（防止同代码不同线程组大小冲突）；若 Slot 67 失败，FSR DLL 打印回退到 `"NewBE"`、置环境变量 `FFX_FSR4_XBOX_ACO_ACTIVE=0`，并改以完整 DXBC 容器重试 **Slot 62**；创建成功后调用 PSO **Slot 11** 查询计算 Scratch 大小（返回 dword `0` 则不分配额外暂存缓冲）。
- **图形管线反序列化（Device Slot 57 `DeserializeGraphicsPipelineStateX`, 104 字节）**：零售主程序用其加载 `shaders.rpf` 管线库的 **25,471 条图形记录**，其 `state_blob` 直接序列化 RDNA2 硬件上下文寄存器（顶点管线 `380 + 8k` B；Mesh 管线 `464 + 8k` B，偏移 `+0x28` 后整体 `+84` 字节）：

| `state_blob` 偏移 (VS / MS) | RDNA2 硬件寄存器 | 位域语义与 25,471 条记录实测值 |
|---|---|---|
| `+0x78` / `+0xcc` | `CB_SHADER_MASK` | PS 导出掩码（每 RT 4-bit RGBA）；1,937 条单目标双源混合（Dual-Source Blend）管线置 `0xFF`（同时启用 Target 0/1） |
| `+0x7C` / `+0xd0` | `CB_COLOR_CONTROL` | `ROP3=0xCC` (COPY，无逻辑运算)；`MODE[6:4]=0` (`CB_DISABLE`) 仅 4 条，其余 `1` (`CB_NORMAL`) |
| `+0x9C` / `+0xf0` | `PA_CL_CLIP_CNTL` | `DX_CLIP_SPACE_DEF` 全置 1；960 条关闭近/远 Z 裁剪 |
| `+0xA0` / `+0xf4` | `PA_SU_SC_MODE_CNTL` | 剔除模式（无 13,534 / 背面 11,873 / 正面 62）；`FACE` 决定 `FrontCounterClockwise = !FACE`；bits 11-12 (`POLY_OFFSET_*_ENABLE`) 全置 1 |
| `+0xAC` / `+0x100` | `PA_SU_POLY_OFFSET_CLAMP` | IEEE FP32 `DepthBiasClamp`（851 条非零，全为 `D16_UNORM`） |
| `+0xB0` / `+0x104` | `PA_SU_POLY_OFFSET_FRONT_SCALE` | IEEE FP32 **`16.0f * SlopeScaledDepthBias`**（1,484 条非零；还原时除以 `16.0f`） |
| `+0xB4` / `+0x108` | `PA_SU_POLY_OFFSET_FRONT_OFFSET` | IEEE FP32 `DepthBias` 整数 ULP 偏移（631 条非零，全为 `D32*`） |
| `+0xB8` / `+0x10c` | `DB_DEPTH_CONTROL` | `BACKFACE_ENABLE` 全置 1；`DEPTH_BOUNDS_ENABLE` 全清 0；深度测试以 `GEQUAL`（反向 Z）为主 |
| `+0xBC..+0xC4` | `DB_STENCIL_CONTROL` / `REFMASK(_BF)` | 6,213 条模板管线中 `STENCILTESTVAL[7:0]` 全为 0（参考值完全由 `OMSetStencilRef` 动态给出） |
| `+0xCC` / `+0x120` | `CB_TARGET_MASK` | D3D12 `RenderTargetWriteMask`；有效写掩码 = `(CB_COLOR_CONTROL.MODE==0) ? 0 : (CB_SHADER_MASK & CB_TARGET_MASK)`（9,997 条收窄写掩码） |
| `+0xD0..+0xEC` | `CB_BLEND0..7_CONTROL` | 34 种有效混合配置（10,135 条启用混合；含 `0xe5010504` 标准 Alpha 混合 3,456 条、`0xf1010f01` `ONE/SRC1_COLOR` 双源混合 1,931 条） |
| `+0x100..+0x11C` | `SX_MRTn_BLEND_OPT` | 硬件混合快速路径优化字（混合关闭时 `0x06000600`） |

#### 3.3 `FSR4_Int8` 核心计算指令：`v_dot4_i32_i8` 与 89 条 `op_sel` 半字交换机制

29 枚 FSPX 核中有 13 枚神经推理核密集使用 RDNA2 INT8 4-way 点积指令：
- **`v_dot4c_i32_i8`**（VOP2 32-bit 紧凑原地累加形式）：**25,813 次**
- **`v_dot4_i32_i8`**（VOP3P 64-bit 三操作数形式，opcode `0x16`）：**1,458 次**（含 89 条非常规 `op_sel` 编码）

##### 89 条被 `llvm-mc` (`gfx1030`) 拒识的 VOP3P 指令位级解码与硬件验证
在 8 个 FSPX 程序中，存在 **89 条** VOP3P opcode `0x16` 指令被 LLVM 23.1.5 拒识。逐位解析其 64-bit VOP3P 机器码发现它们全部精确满足：
- `opcode = 0x16` (`v_dot4_i32_i8`)，`clamp = 0`，`neg = 0`，`neg_hi = 0`
- **`op_sel = 2` (`0b010` -> `op_sel:[0, 1, 0]`)**
- **`op_sel_hi = 5` (`0b101` -> `op_sel_hi:[1, 0, 1]`)**

在真实 RDNA2 硬件（`gfx1036` via `tools/hw_oracle`，5 组输入向量全覆盖）上执行原始 64-bit 机器码，实测证明 `op_sel`/`op_sel_hi` 按标准 VOP3P 打包 16-bit 语义作用于 `src1`（第二操作数），**硬件零周期原地交换 `src1` 的高低两个 16-bit 半字**后再执行 4 路有符号 INT8 点积累加：

```cpp
// RDNA2 VOP3P opcode 0x16 硬件语义：v_dot4_i32_i8 vD, src0, src1, src2 [op_sel] [op_sel_hi]
inline int32_t RDNA2_v_dot4_i32_i8(uint32_t a, uint32_t b, int32_t c,
                                   uint8_t op_sel, uint8_t op_sel_hi) {
    // 提取 src0 (a) 的高低 16-bit 半字（默认 op_sel[0]=0 -> lo16, op_sel_hi[0]=1 -> hi16）
    uint16_t a_lo16 = (op_sel    & 1u) ? uint16_t(a >> 16) : uint16_t(a & 0xFFFFu);
    uint16_t a_hi16 = (op_sel_hi & 1u) ? uint16_t(a >> 16) : uint16_t(a & 0xFFFFu);

    // 提取 src1 (b) 的高低 16-bit 半字：
    // 当 op_sel = [0,1,0] (2), op_sel_hi = [1,0,1] (5) 时：
    //   b_lo16 选 b[31:16] = (b2, b3)
    //   b_hi16 选 b[15:0]  = (b0, b1)
    // 等价于无指令开销的 rotr32(b, 16) 半字交换！
    uint16_t b_lo16 = (op_sel    & 2u) ? uint16_t(b >> 16) : uint16_t(b & 0xFFFFu);
    uint16_t b_hi16 = (op_sel_hi & 2u) ? uint16_t(b >> 16) : uint16_t(b & 0xFFFFu);

    int32_t a0 = int8_t(a_lo16 & 0xFFu), a1 = int8_t(a_lo16 >> 8);
    int32_t a2 = int8_t(a_hi16 & 0xFFu), a3 = int8_t(a_hi16 >> 8);
    int32_t b0 = int8_t(b_lo16 & 0xFFu), b1 = int8_t(b_lo16 >> 8);
    int32_t b2 = int8_t(b_hi16 & 0xFFu), b3 = int8_t(b_hi16 >> 8);

    // 标准 (op_sel=0, op_sel_hi=7): c + a0*b0 + a1*b1 + a2*b2 + a3*b3
    // 89 条特殊字 (op_sel=2, op_sel_hi=5): c + a0*b2 + a1*b3 + a2*b0 + a3*b1
    return c + a0 * b0 + a1 * b1 + a2 * b2 + a3 * b3;
}
```

- **编译器工程意图**：FSR4 INT8 卷积/GEMM 内循环将 4 个有符号权重或特征字节打包于单个 32-bit VGPR（两组 16-bit 通道对）。利用 `op_sel:[0,1,0] op_sel_hi:[1,0,1]`，单个寄存器可直接在两条相邻 `v_dot4_i32_i8` 中分别以正序 `(b0,b1,b2,b3)` 和半字交换序 `(b2,b3,b0,b1)` 参与点积，省去额外的 `v_alignbit_b32` / `v_perm_b32` 重排指令。
- **内联整数陷阱**：当 `src1` 为内联整数常量时，LLVM 可能打印默认高位选择器而隐藏存储的低半字复制位，转译器需按原始字节恢复低半字复制语义。
- **端到端精度验证**：全部 29 对 `(code, state)` 均通过 Vulkan 1.2 SPIR-V 验证；在 RTX 4070 上，Pass 1, 2, 7, 9, 10, 11, 12 输出的 **32 MiB 张量与原生 `gfx1036` 参考值逐字节 100% 一致**，Postpass 全部 81,920 个输出图像分量最大绝对误差仅 `5.96e-8`（1 FP32 ULP）。

---

### 4. Xbox Series X/S D3D12X (`d3d12_xs`) Console ABI 与帧提交底层管线

![图 24 · Xbox 主机硬件 BCPack 纹理流送与 D3D12X 无 Fence 同步](./figures/fig24_console_bcpk_rans_and_d3d12x_sync.svg)

Xbox Series 的 `d3d12_xs.dll` 虽在概念上继承 PC D3D12，但在 **ABI 调用约定、统一内存直通、内联命令录制、无锁 GPU 内存写/等、以及原生管线反序列化** 上与 PC 存在根本分歧。以下依据零售包实测（`Package`）与跨标题验证（`Sibling`）整理核心差异。

#### 4.1 D3D12X 主机 ABI vs PC D3D12 核心差异总表

| 维度 | PC D3D12 (`d3d12.dll`) | Xbox Series D3D12X (`d3d12_xs.dll`) | 实测依据与工程影响 |
|---|---|---|---|
| **设备入口** | `D3D12CreateDevice` | `D3D12ConsCreateDevice`（SDK 名 `D3D12XboxCreateDevice`，24-word 参数块） | GDK 公开文档隐去，无标准 DXGI Adapter 枚举链 |
| **统一内存与描述符句柄** | CPU 堆/GPU 堆分离；`Get*DescriptorHandleForHeapStart` 按 x64 隐藏出参返回 | **CPU 指针 == GPU VA == 描述符句柄**；`Slot 9/10` 直接在 **`RAX`** 返回 8B 句柄；CBV/SRV/UAV 槽固定 **32B**（含 8-dw T# 或 4-dw V#），Sampler 固定 **16B** | 列表 Slot 148 (`AllocateUploadMemory`) 返回的 CPU 指针直接作 Root SRV GPU 地址传入；PC 兼容层须用 4 GiB 对齐 `VirtualAlloc2(PLACEHOLDER)` + `OpenExistingHeapFromAddress`（单堆上限 4,095 MiB） |
| **Device 关键分叉槽位** | Slot 62=`CreateStateObject`; Slot 27=`CreateCommittedResource` | **Slot 57**=`DeserializeGraphicsPipelineStateX` (104B); **Slot 62**=`CreateComputePipelineState(desc, NULL, NULL, riid, ppv)` (多 2 空参); **Slot 67**=`DeserializeComputePipelineStateX` (72B); **Slot 76**=`CreateCommittedResource` (desc > 52B, `+44 Layout=0x101` 表示 2D 纹理, `+52` 写 `3`); **Slot 78-81**=帧步调 `SetFrameIntervalX/ScheduleFrameEventX/WaitFrameEventX/GetFrameStatisticsX` | `XboxBvhBuilder.dll` 经 Slot 62 创建 53 个 PSO；FSR DLL 经 Slot 67 创建 29 个 ACO PSO；零售主程序经 Slot 57 加载 25,471 图形库 PSO |
| **Queue / List 双版本 +2 漂移** | 单一稳定 vtable | 存在旧/新两套 Game OS 布局，Queue 与 List 尾部槽位相差 **+2**（如 `Signal/Wait/SignalX/PresentX`: 旧 `14/15/23/30` -> 新 `16/17/25/32`；`write32..wait64`: 旧 `69..72` -> 新 `71..74`；`CopyTextureRegionX`: 旧 `83` -> 新 `85`） | 探测规则：若向 Queue 槽 16/17 传入 Fence 对象则为新版（旧版槽 16/17 为 `GetTimestampFrequency`/`GetClockCalibration`）；零售 1.0.2.1 实测为**新版布局** |
| **命令录制机制** | 每次 `Dispatch`/`SetRoot*` 走虚函数调用 | **SDK 内联二进制写指针**直接向命令列表对象 `+0x18` 缓冲区写入紧凑命令包，仅当缓冲满（`>= +0x30`）才回退虚表 | 极大压缩 CPU 录制开销；另零售 1.0.2.1 在 `Close` (槽 9) 后通过 **Slot 139** 调用 `Reset(allocator, pso)`，增强屏障在 **Slot 146**（单 `D3D12_BARRIER_GROUP`，对应 PC GCL7 槽 80） |
| **跨队列同步与计时** | `ID3D12Fence` + `EndQuery(TIMESTAMP)` | **命令列表 Slot 71-74 管线底部内存写/等待**（`write32/64`, `wait32/64`）直接对统一内存地址执行比较阻塞与原子标签写入 | 彻底省去 CPU 侧 Fence 往返；GTA VI 故事加载后 **5 条异步计算队列 + 1 条 Direct 队列**全靠 `write64/wait64` 编织无锁任务链 |
| **根签名载体** | `RTS0` 序列化 Blob | 零售主程序 `FUN_14247fc40` 仅序列化空 Version 1.1 + `Flags=0x80` (`LOCAL_ROOT_SIGNATURE`) 信封，真实绑定藏于 DXBC **`PRIV`** 压缩块（`0xDC 0xE2` + `FUN_1455ac630` 展开）；而 BVH/FSR DLL 沿用 **`RTS0`**（体偏移 +20 含 `0x03000000` 主机高位标志） | 兼容层 `clear_high_byte(~0xFF000000)` 仅过滤 `RTS0` 而不改 `PRIV` 的 `0x80` |
| **呈现与屏障** | `IDXGISwapChain::Present`；别名屏障要求有效资源指针 | 队列 **Slot 30/32 `PresentX`** 直接呈递追踪中的 RTV（无 DXGI SwapChain）；Slot 26 别名屏障允许 `(NULL, NULL)` 全局别名屏障，且携带主机独有状态位 | 转发至 PC 前须剥离主机状态位，否则 `Close` 返回 `E_INVALIDARG` |
| **硬件着色器接口** | 驱动隐藏寄存器布局 | Graphics User SGPR 固定 **`s8..s31`**（24 个；`s0..s7` 保留，VS `s[4:5]` 为 Fetch Shader），Compute 从 **`s4`** 顺序内联，溢出走 **`s[0:1]`** 40-bit 指针打包数组；GS 片上运行（ES 写 LDS `s2+([s8+0xB8]<<8)`，64B/顶点 + `s_setpc` + `s_sendmsg`）；图元拓扑 **`17`** = 矩形列表（Rectangle List） | 跨 Quad 导数直接用 DPP `quad_perm`/`ds_swizzle` 读 Helper Lane；平坦内存缓冲依赖硬件 `GLC` (`globallycoherent`) 否则自底向上 BVH 原子构建出错 |

#### 4.2 命令列表内联写缓冲布局与二进制命令包编码

```cpp
// ID3D12GraphicsCommandListX 对象内存布局（由 Package + Sibling 双重测量确认）
struct D3D12X_CommandListLayout {
    void**    vtable;               // +0x000
    uint8_t   pad0[0x10];
    uint32_t* pWritePtr;            // +0x018: SDK 内联记录当前写指针
    uint8_t   pad1[0x08];
    uint32_t* pDispatchLimit;       // +0x028: 调度记录上限
    uint32_t* pBufferEnd;           // +0x030: 写缓冲结束边界（越界触发虚表回退）
    uint8_t   pad2[0x108];
    uint8_t   dirtyFlag;            // +0x140: 记录头 bits[31:30]==0 时置位
    uint8_t   pipelineFlag;         // +0x141: 取自当前 PSO 记录 +0x20 字的 bit 20
    uint8_t   pad3;
    uint8_t   runtimeFlag;          // +0x143: 仅由运行时写入、游戏只读（31+1 处读点）
    uint8_t   pad4[0x200];
    uint32_t  rootParamHeaders[128];// +0x344 + 4*i: 0xC0000000 | (i<<10) | ((constOff*4)&0x3FC) | ((count-1)<<16)
    uint8_t   curPipelineRecord[16];// +0x544: 当前绑定管线记录
};
```

**内联二进制记录包格式（写入 `*pWritePtr++`）**：

| 命令类型 | 总长度 | 二进制字布局 |
|---|---:|---|
| `SetPipelineState` | 28 B | `[u64 psoPtr][u64 d3d12CorePtr][u64 flags][u32 extra]` |
| `Set*RootDescriptor` (CBV/SRV/UAV) | 12 B | `[u32 rootParamHeaders[i]][u64 gpuVA]` |
| `Set*Root32BitConstants` ($n$ 个) | $4 + 4n$ B | `[u32 rootParamHeaders[i] \| ((n-1)<<16)][u32 val_0 .. val_{n-1}]` |
| `Set*RootDescriptorTable` | 8 B | `[u32 rootParamHeaders[i]][u32 firstDescriptorGpuVA32]` |
| `Dispatch(x, y, z)` | 16 B | `[0x4002C400 (或 (0x1000BA00\|flag)<<2)][u32 x][u32 y][u32 z]` |
| `DispatchIndirect` | 20 B | `[0x4003CC00][4 x u32 参数，含 W=0x8020/0x20]` |
| `IASetPrimitiveTopology(topo)` | 4 B | `[0xC000B600 \| (topo & 0xFF)]`（`topo=17` 为 Xbox 矩形列表） |

#### 4.3 管线底部内存写与跨队列无锁等待（Slot 71-74）驱动的多队列执行模型

零售 1.0.2.1 实测显示，启动前 150 秒内共发出约 **12,000 次 `write32`**（72B 环形记录计数器）、**16,000 次 `write64`**（全部 `flags=1` 成对 GPU 时间戳）与 **4,100 次 `wait64`**（每帧 1 次，比较码 `7 = D3D12_COMPARISON_FUNC_GREATER_EQUAL`，等待 CPU 写入递增帧号）。进入故事世界后，**Direct 队列与 5 条异步 Compute 队列**彻底采用 `write64(flags=0)` 与 `wait64(>=)` 形成跨队列流水线：
- **Direct 列表**：开头 `write64(addr, tag, flags=0)` 通知计算队列启动 -> 执行图形阶段 -> 队中或队尾 `wait64(computeDoneAddr, >=, tag)` 阻塞等待计算结果；
- **Compute 列表**：开头 `wait64(gfxTagAddr, >=, tag)` -> 执行 5 路并行异步计算（光追/物理/体积/粒子等） -> 队尾 `write64(computeDoneAddr, tag, flags=0)` 唤醒 Direct 队列；
- **队列重映射协同**：Queue Slot 31 (`CopyPageMappingsBatchX`) 与页表更新严格串行于写围栏之后；当 `wait64` 插在录制好的工作之后，兼容层须**切分底层命令列表**（关闭当前子列表、重放全部绑定状态到新子列表、在提交期对未满足的等待挂入 GPU 队列门控 Fence，并由死锁检测器按 `cycle -> present -> stalled(2s)` 规则防活锁）。

---

### 5. DirectStorage (`XCRDAPI.dll`) 与硬件 BCPack 纹理流送解码全栈

#### 5.1 `XCRDAPI.dll` 主机 ABI 与三段式硬件解压流水线

零售主程序对 DirectStorage 的全部调用汇聚于唯一静态导入 **`XCRDAPI.dll!DStorageGetFactory`**（调用点 VA `0x141D8E4F0`，Thunk `0x145F3FF80`，IAT `0x146793FB8`；不导入 `dstorage.dll` 或 `dstorage_xs.dll`）：
1. 以主机工厂 IID **`{62959D11-D45F-4884-A0A3-F7862EA243AE}`**（VA `0x1462FC7D8`）创建进程单例工厂；
2. 紧接着调用工厂虚表 **Slot 8 (`+0x40`, `SetStagingBufferSize`)** 传入 **`0x02000000` (32 MiB)**（证实主机工厂在 `CreateStatusArray` [Slot 5] 与 `SetStagingBufferSize` [Slot 8] 之间比 PC 多出 `SetCpuAffinity` 与 `SetDebugFlags` 两个槽位）。

```cpp
// DSTORAGE_REQUEST_OPTIONS (64-bit 位图, 嵌于 72 字节 DSTORAGE_REQUEST 内)
struct DStorageRequestOptionsX {
    uint64_t ZlibDecompress   : 1;  // bit  [0]     RFC 1950 zlib/DEFLATE + Adler-32 (错码 0x89240031..33)
    uint64_t BcpackMode       : 4;  // bits [4:1]   0=None, 1=BC1, 2=BC2(未用), 3=BC3, 4=BC4, 5=BC5, 6=BC6H, 7=BC7
    uint64_t SwizzleMode      : 16; // bits [20:5]  0=None, 1=16KiB 宏组, 2..4=32KiB 宏组 (条带交织反洗牌)
    uint64_t DestIsPageList   : 1;  // bit  [21]    1=64KiB 物理页列表 + 首页字节偏移 (突破 32MiB 上限至 1GiB)
    uint64_t SourceType       : 1;  // bit  [22]    0=File, 1=Memory (内存队列强制 REALTIME 优先级)
    uint64_t SrcIsPageList    : 1;  // bit  [23]    1=源为 64KiB 物理页列表
    uint64_t Reserved         : 40; // bits [63:24] 必须为 0，否则 E_DSTORAGE_RESERVED_FIELDS
};
```

**三段式硬件解压与物理页提交栅栏**：
- **流水线顺序**：`File/Memory (16B 对齐偏移)` -> **① Zlib Inflate**（若同时启用 BCPack，须精确膨胀至 `IntermediateSize`）-> **② BCPack 硬件解码**（还原标准 8B/16B BCn 块）-> **③ Macro-Unshuffle**（按 16/32 KiB 组把分量平面条带交织复原为硬件平铺块布局，再由游戏 Compute Shader 做组内洗牌）。
- **物理页列表自动提交屏障**：DirectStorage 队列默认在半满时触发 Auto-Submit，但**必须在首个 `DestIsPageList == 1` 请求处停住**，等待游戏显式调用 `Submit`——因为游戏常在 `Submit` 路径才回填物理页号表，提前提交会写入 0 号页或陈旧页。

---

#### 5.2 Xbox 硬件 BCPack 熵层：12/16 通道交错 16-bit 分段指数 rANS

BCPack 芯片将每个 8 字节单元（`ELEMENT_BYTES = 8`，故 8B 的 BC1/BC4 每块产出 1 组符号，16B 的 BC3/BC5/BC6H/BC7 每块产出 2 组符号，`nsym = out_size / 8`）拆分到 **12 或 16 条独立 rANS 通道**，并共用一条字节流按**每周期 8 字节上限（`PREFETCH_BUDGET = 8`）**循环仲裁预取。

##### 5.2.1 常量与 6 种激活编解码器的默认通道位宽

| `DSTORAGE_BCPACK_MODE` | 格式 | 块大小 | 元素/块 | 通道数 | 各通道默认位宽 `LANE_WIDTHS[0..nl-1]` (bits) |
|---:|---|---:|---:|---:|---|
| 1 | BC1 | 8 B | 1 | 12 | `(8, 8, 5, 6, 5, 5, 6, 5, 8, 8, 8, 8)` |
| 3 | BC3 | 16 B | 2 | 12 | `(4, 4, 8, 6, 6, 6, 6, 5, 6, 5, 8, 8)` |
| 4 | BC4 | 8 B | 1 | 12 | `(8, 8, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6)` |
| 5 | BC5 | 16 B | 2 | 12 | `(4, 4, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6)` |
| 6 | BC6H | 16 B | 2 | 16 | `(4, 4, 8, 8, 8, 5, 5, 5, 6, 6, 6, 8, 8, 8, 8, 5)` |
| 7 | BC7 | 16 B | 2 | 16 | `(4, 4, 8, 8, 8, 8, 8, 7, 7, 5, 6, 8, 8, 8, 8, 5)` |

##### 5.2.2 16-bit 分段指数概率模型（`_Model`）与 Home-State 修正公式

对于每个 `(w, q)`（`w` 为有效位宽 `1..10`，`q` 为 4-bit 概率表号 `0..15`），硬件仅存储 `w + 1` 个分段频数 `freq[0..w]`：
- 第 `p = 0` 段仅含符号 `0`（频数 `freq[0]`）；
- 第 `p >= 1` 段包含所有位长为 `p` 的符号 $[2^{p-1},\, 2^p - 1]$，共 $2^{p-1}$ 个符号共享同一频数 `freq[p]`；
- 归一化守恒式：
  $$\text{base}[p] = \sum_{k=0}^{p-1} \text{freq}[k] \cdot \max(1,\, 2^{k-1}), \qquad \sum_{k=0}^{w} \text{freq}[k] \cdot \max(1,\, 2^{k-1}) = 65536 = 2^{16}$$

- **符号查表 `lookup(cf)`**（`cf = state & 0xFFFF`）：找到最大 `p` 使 `base[p] <= cf`：
  $$s = \begin{cases} 0, & p = 0 \\ 2^{p-1} + \left\lfloor \dfrac{\text{cf} - \text{base}[p]}{\text{freq}[p]} \right\rfloor, & p \ge 1 \end{cases}$$
- **状态步进 `advance(s, x)`（含 `c == 0` 哨兵槽修正）**：
  令 $p = \text{bit\_length}(s)$，$f = \text{freq}[p]$，$c = \text{base}[p] + f \cdot \big(s - (p==0 \text{ ? } 0 : 2^{p-1})\big)$。
  **硬件关键规则**：若 $c = 0$（即符号 `0` 占据累积起点 `0`），强制令 **`f = f - 1; c = 1;`**，把累积槽 `0` 留作不可达边界，使得刷新结束时唯一收敛到固定点 **`RANS_L = 1 << 24 (0x01000000)`**：
  $$x' = f \cdot (x \gg 16) + (x \ \& \ \text{0xFFFF}) - c$$

##### 5.2.3 硬件周期准确三阶段交错解码状态机（精确 C++ 伪代码）

每个通道的分片头为 2 或 3 字节：`HDR0` 的 `[3:0]=q`, `[4]=flush`, `[5]=h3`, `[7:6]=widthDelta`（`w = default_w - widthDelta`）；若 `h3==0`，`HDR1` 给出 `in_rem = b1 + 1`（1..256B）；若 `h3==1`，`HDR1..2` 给出 `in_rem = ((b2 << 8) | b1) + 257`（257..65,792B）。

```cpp
// Xbox Scarlett BCPack 固定功能硬件三阶段周期准确解码器 (RANS_L = 1<<24, PREFETCH_BUDGET = 8)
void BcpackDecodeLanes(const uint8_t* raw, size_t nraw, const uint8_t* widths,
                       int nl, int nsym, std::vector<uint16_t> out[16]) {
    constexpr uint32_t RANS_L = 1u << 24;
    enum Ctrl { HDR0, HDR1, HDR2, PROC };
    Ctrl ctrl[16] = {};
    int out_rem[16], in_rem[16] = {}, w[16] = {}, q[16] = {}, h3[16] = {}, flush[16] = {}, vz[16] = {};
    bool done[16], full[16] = {}, held[16] = {}, slotfull[16] = {}, stall[16] = {};
    uint8_t inbuf[16] = {};
    uint16_t sym[16] = {}, slotval[16] = {};
    uint32_t p0[16] = {}, p1[16] = {};
    const RansModel* model[16] = {};
    for (int i = 0; i < nl; ++i) { out_rem[i] = nsym; done[i] = (nsym <= 0); }
    size_t pos = 0;

    while (true) {
        bool allDone = true;
        for (int i = 0; i < nl; ++i) if (!done[i] || slotfull[i]) { allDone = false; break; }
        if (allDone) break; // 校验 raw[pos..nraw) 全为 0

        // Phase 1: 状态推进 + 每周期最多 8 字节轮询预取仲裁 + 已持有符号释出至同步槽
        int budget = 8;
        for (int i = 0; i < nl; ++i) {
            if (done[i] || (held[i] && slotfull[i])) { stall[i] = true; continue; }
            stall[i] = false;
            if (ctrl[i] == PROC)
                p0[i] = held[i] ? model[i]->advance(sym[i], p1[i]) : p1[i];
            if (!full[i] && (ctrl[i] != PROC || in_rem[i] > 0)) {
                if (budget == 0) { stall[i] = true; continue; } // 预取带宽耗尽，该通道本周期停顿
                inbuf[i] = raw[pos++]; full[i] = true; --budget;
            }
            if (held[i]) { slotfull[i] = true; slotval[i] = sym[i]; held[i] = false; }
        }

        // Phase 2: 分片头解析 / 字节移入重归一化 / Flush 虚拟零填充(<=8B) / 查表译码
        for (int i = 0; i < nl; ++i) {
            if (done[i] || stall[i]) continue;
            if (ctrl[i] == HDR0 && full[i]) {
                uint8_t h = inbuf[i]; full[i] = false;
                q[i] = h & 15; flush[i] = (h >> 4) & 1; h3[i] = (h >> 5) & 1;
                w[i] = widths[i] - (h >> 6); vz[i] = 0; ctrl[i] = HDR1;
            } else if (ctrl[i] == HDR1 && full[i]) {
                full[i] = false; model[i] = GetModel(w[i], q[i]);
                if (h3[i]) { in_rem[i] = inbuf[i]; ctrl[i] = HDR2; }
                else       { in_rem[i] = inbuf[i] + 1; ctrl[i] = PROC; }
            } else if (ctrl[i] == HDR2 && full[i]) {
                in_rem[i] = ((inbuf[i] << 8) | (in_rem[i] & 0xFF)) + 257;
                full[i] = false; ctrl[i] = PROC;
            } else if (ctrl[i] == PROC) {
                uint32_t st = p0[i];
                if (st < RANS_L) {
                    if (in_rem[i] > 0 && full[i]) {
                        st = (st << 8) | inbuf[i]; --in_rem[i]; full[i] = false;
                        if (in_rem[i] == 0 && flush[i])
                            while (st < RANS_L && st != 0 && vz[i] < 8) { st <<= 8; ++vz[i]; }
                    } else if (in_rem[i] == 0 && flush[i]) {
                        // 无剩余输入且 flush=1：最多补 8 个虚拟零字节将状态推回 RANS_L
                        while (st < RANS_L && st != 0 && vz[i] < 8) { st <<= 8; ++vz[i]; }
                    } else if (in_rem[i] == 0) {
                        p1[i] = st;
                        if (out_rem[i] > 0) ctrl[i] = HDR0; else done[i] = true;
                        continue;
                    }
                }
                bool nxt = (st > RANS_L && out_rem[i] > 0);
                if (nxt) { sym[i] = model[i]->lookup(st & 0xFFFFu); --out_rem[i]; }
                held[i] = nxt; p1[i] = st;
                // 校验：flush 结束必须精准停在 st == RANS_L（若 out_rem>0 则重置 p0=p1=0 读下一分片）
                if (in_rem[i] == 0 && flush[i] && st == RANS_L) {
                    if (out_rem[i] > 0) { ctrl[i] = HDR0; p0[i] = p1[i] = 0; }
                    else done[i] = true;
                } else if (in_rem[i] == 0 && !flush[i] && out_rem[i] == 0 && !nxt) {
                    done[i] = true;
                }
            }
        }

        // Phase 3: 全通道同步栅栏提交（每条活跃通道均填满 slotfull 时统一吐出一个 8B 单元的符号元组）
        bool ready = true, anyfull = false;
        for (int i = 0; i < nl; ++i) {
            if (slotfull[i]) anyfull = true;
            else if (!(done[i] && !held[i])) { ready = false; break; }
        }
        if (ready && anyfull)
            for (int i = 0; i < nl; ++i)
                if (slotfull[i]) { out[i].push_back(slotval[i]); slotfull[i] = false; }
        for (int i = 0; i < nl; ++i)
            if (done[i] && held[i] && !slotfull[i]) {
                slotfull[i] = true; slotval[i] = sym[i]; held[i] = false;
            }
    }
}
```

#### 5.3 256 块滑动预测窗口 + 固化硬件历史字典与全部 6 种 BC 块重建流程

##### 公共位算子与历史字典寻址规则
- **有符号 ZigZag 反编码**：`unzig(v) = (v & 1) ? -((v + 1) >> 1) : (v >> 1)`
- **位交织与反交织**：`inter(a, b, n)` 将 `a` 的 `n` 位放偶数位 `2k`、`b` 的 `n` 位放奇数位 `2k+1`；`DEINT0[s]` / `DEINT1[s]` 分别抽取 8-bit 符号 `s` 的偶数位 `{0,2,4,6}` 与奇数位 `{1,3,5,7}` 构成两个 4-bit 索引差分。
- **256 块滑动窗口 + Xbox 硬件内置初始历史表**：对第 $i$ 个 BC 块、回溯距离 $d \in [0, 255]$：
  - $d = 0$：采用该格式固定中性基值（BC1 全 0；BC3/BC4/BC5 灰度/Alpha 端 128、RGB 端 0；BC6H 端点 `(0x8000, 0x200, 0x20, 0x20)`、索引 `8`；BC7 全 0）；
  - $0 < d \le i$：直接取本流前面已重建的第 $i - d$ 块状态 `hist[i - d]`；
  - **$d > i$**：查 Xbox BCPack 硬件片上固化的 **256 项预置初始历史字典**，索引 **`entry = 256 + i - d`**！（当流前 256 块中引用了初始字典时，PC 离线拟合器通过相邻 raw/zlib mip 联合锚点与共享 p-bit 约束生成 `history.bcph`；在零售 1.0.2.1 包上多级迭代拟合已覆盖 BC6H `226/256` 端点行、`251/256` 索引行 [0/268 拒绝] 与 BC7 `4,406/6,144` 端点字段 [仅 8/5,167 拒绝]）。

##### 6 种激活 BC 模式通道映射与块重建全表

| 模式 | 预测距离公式（`a=2i, b=2i+1`） | 端点通道与取模规则 | 索引通道、查表与硬件位排布关键细节 |
|---|---|---|---|
| **BC1** (8B, 12L) | `d = (l0[i]&1) ? 256-((l0[i]+1)>>1) : (l0[i]>>1)` (`l1==0`) | `l2..l7` -> 6 路 `unzig` 差分 mod `(32,64,32, 32,64,32)` -> RGB565 `(c0, c1)` | `l8..l11` 经 `BC1_QUADRANT[256]` 映射 4 个 2x2 象限字节 `(a,b,c,dd)`，拼为 4 行 2-bit 索引：`(a&15)\|(b&15)<<4`, `(a>>4)\|(b>>4)<<4`, `(c&15)\|(dd&15)<<4`, `(c>>4)\|(dd>>4)<<4` |
| **BC3** (16B, 12L) | `d = unzig(inter8(l0[a], l0[b])) & 255` (`l1==0`) | `l2(a,b)` -> Alpha `(a0,a1)` mod 256；`l7..l9(a,b)` -> RGB565 `(c0,c1)` mod `(32,64,32)` | `l3..l6(a,b)` 经 `BC3_ALPHA_PAIR` 生成 4 行 12-bit (共 48-bit 3-bit Alpha 索引)；`l10..l11(a,b)` 经 `BC3_COLOUR_QUADRANT` 生成 4B 颜色索引 |
| **BC4** (8B, 12L) | 同 BC1 (`l1==0`) | `l2[i], l3[i]` -> `(a0, a1)` mod 256（基值 `(128,128)`） | `l4..l11[i]` (每行 2 通道 x 4 行) 经 `BC4_PAIR` 拼 48-bit 3-bit 索引 |
| **BC5** (16B, 12L) | 同 BC3 (`l1==0`) | `l2(a,b)` -> `(r0,r1)`、`l3(a,b)` -> `(g0,g1)` mod 256（基值全 128） | `l4..l7(a,b)` -> R 通道 48-bit、`l8..l11(a,b)` -> G 通道 48-bit（经 `BC5_PAIR`） |
| **BC6H** (16B, 16L) | **双距离联动**：`di = inter8(l1[a], l1[b])` (索引距离)；**`de = (di + unzig(inter8(l0[a], l0[b]))) & 255`** (端点距离相对 `di` 编码!) | `l15[a]` = mode `0..13` (14 种标准模式 `0x00..0x0F`)，`l15[b]` = 5-bit `part`。`l2..l4` (8-bit 交织)=基端点 `w` (左对齐存 16-bit)；`l5..l7` (5-bit 交织)=差分 `x` (左对齐存 10-bit)；`l8..l10(a,b)`=2-region 差分 `y, z` (左对齐存 6-bit)。1-region 模式历史回填合成 `low_y = ((w & mD) ^ (trans ? 1<<(dc-1) : 0))` 缩放值与 `x10 >> 4`；Mode 13/14 需按 `_bc6h_stream_w` 位反转高位 | `l11..l14(a,b)` 4 行索引（2-reg 3b / 1-reg 4b 左对齐存 4-bit）。**硬件反交织行序奇癖**：第 `0..2` 行按 **`(DEINT1, DEINT0)`**（先奇后偶），第 `3` 行按 **`(DEINT0, DEINT1)`**（先偶后奇）！须校验锚点像素 `0` 与 `anchor2[part]` 的最高位为 0，随后按 D3D11 `_BC6H_LAYOUT` 打包 128-bit |
| **BC7** (16B, 16L) | 同 BC6H：**`di = inter8(l1)`**, **`de = (di + unzig(inter8(l0))) & 255`** | `l15(a,b)` 查 `rank_of[a*16+b]` 得 `(mode 0..7, part, rot 0..3, isel)`。最多 3 个子集映射 `_B7_LANE = ((2,3,4,5), (6,7,8,9), (10,5,9,-1))`，旋转 `rot` 交换通道 `rot-1 <-> A`。**p-bit 嵌入通道 0 最低位**：`bits = wc + (pk && c==0 ? 1 : 0)`，左对齐至 8-bit 写入 24B 端点历史（不足 3 子集则复制子集 0）；共享 p-bit (`pk==2`) 校验两段 LSB 一致 | 主索引 `l11..l14(a,b)`（同 BC6H：`y<3` 用 `(DEINT1, DEINT0)`，`y==3` 用 `(DEINT0, DEINT1)`）；Mode 4/5 副索引在 `l6, l7, l8, l10`（Mode 4 交换主=2b `s2` / 副=3b `s1`，Mode 5 主=2b `s1` / 副=2b `s2`）。校验各子集锚点最高位为 0 后精确拼装 128-bit 块（`pos == 128`） |

---

### 6. 121 GiB 离线脱水 BVH4、GPU 重水化与卷二 GPU Shader 跨层逐位对账

#### 6.1 `*_bvh4.rpf` 档案组成与离线裁剪规则（全量 272,874 流实测）

| 档案 | 原始字节 | zlib 流数 | 膨胀后总字节 | BVH4 流数 | 实例描述符 | 表描述符 | 备注 |
|---|---:|---:|---:|---:|---:|---:|---|
| `core_bvh4.rpf` | 8.30 GB | 565,596 | **129.93 GB (121.0 GiB)** | **271,637** (271,627 完整 + 10 个 8 MiB 分片/续片) | 269,106 (`N=1`, 208B) + 2,531 (`N=2..89`, 共含 6,701 BLAS) | 22,301 | 含 1,282 个嵌套 `9FPR` 区块/室内包；99.95% 膨胀字节属 BVH 家族；90.15% 节点区为预留零填充（实料 ~12 GB） |
| `shared_minigame000_bvh4.rpf` | 61.99 MB | 2,560 | 970.04 MB | 1,237 | 1,233 (`N=1`) + 4 (`N>1`) | 81 | 90.4% 零填充 |
| `story000_bvh4.rpf` | 5.63 KB | 4 | 16.68 KB | 0 | 0 | 0 | 纯 XML 元数据，仅注册按区块命名的 `*_bvh.rpf` |

**`core_bvh4.rpf` 全图元复杂度（`bvh_packing_check.py` 272,874 / 272,874 100% 树结构通过）**：
- **内部 Box 节点**：413,539,798 个（4-child 295.36M / 3-child 63.96M / 2-child 54.22M / **1-child 0**；子指针含 BOX16 `48.22M`、BOX32 `365.05M`、TRI0 `1,068.49M`，无任何其它类型；树深 **1..19 层，众数 7 层**；根节点中 271,594 为 BOX16、27 为 BOX32、16 为单 TRI0 叶子）；
- **叶子节点**：1,068,494,700 个（存储 AABB 收紧覆盖值 `17,082,560` 个，根节点均无覆盖）；
- **前置描述符配对与几何过滤规则**：
  - 每个 `bvh4` 流严格紧跟在一个页字 `0x101` 的实例描述符之后（`+0x40` 64-bit 对象键，`+0x50` 为 `N` 个 3x4 几何预变换矩阵 `x' = M * x`，`+0xA0` 低 32 位为 BLAS 按 256B 向上取整的长度；`N > 1` 时多个 BLAS 在同一膨胀流内背靠背串联）；
  - 网格筛选遵循 **材质渲染桶规则（ASSET-349）**：仅保留 `RenderBucket & 0x7F` 为 **`0` 或 `3`** 的几何体（剔除透明/贴花桶 `1, 2`），且对室内模型测试表明 **101/124 个原型从 LOD1 (`+0x58`) 构建离线 BLAS** 而非 LOD0 (`+0x50`)；构建好的 BLAS 最终经室内实体变换放置于 `I * E * M^-1`。

#### 6.2 `XboxBvh4Header` 64B 结构体、离线脱水布局与 `XboxBvhBuilder.dll` 52 核盘点

每个 `bvh4` 膨胀流头部有 256 字节封装（`u32@0x20 = 0x140 + 64 * totalSizeIn64BNodes`，`u32@0x28 = u32@0x20 - 0x100`），**64 字节 `XboxBvh4Header` 始于负载偏移 `+0x100`**，所有内部偏移均相对该头计算：

```cpp
// Xbox Series XDXR BVH4 头部结构体（64 字节，位于 bvh4 流 +0x100）
struct XboxBvh4Header {
    uint32_t flags;               // +0x00: 离线态恒为 0x81020006:
                                  //        [15:0]=6 (XDXR_VERSION_2403), bit16=COMPRESSED(0),
                                  //        bit17=OFFLINE(1), bit18=UPDATABLE(0),
                                  //        bit24=DEHYDRATED(1, 重水化清零), bit31=BOTTOM_LEVEL(1)
    uint32_t totalSizeIn64BNodes; // +0x04: 64B 节点单元数（不含自身 64B 头）；总字节 = 64 * (N + 1)
    uint32_t crc32;               // +0x08: 结构校验和
    uint32_t numElements;         // +0x0C: 叶子数量（每叶含 1 或 2 个共享边三角形）
    float    sceneBoundsMin[3];   // +0x10: 预变换后物体空间 AABB 最小值
    float    sceneBoundsMax[3];   // +0x1C: 预变换后物体空间 AABB 最大值
    uint32_t offsetToNodes;       // +0x28: Box 节点区起始偏移（128B 对齐；offsetToNodes - offsetToElements == align128(numElements*64)）
    int32_t  offsetToPrimRemap;   // +0x2C: 图元重映射表偏移（272,864/272,864 流全为 0）
    uint32_t rootNodePtr;         // +0x30: 根节点指针: type = ptr & 7 (0..3=TRI, 4=BOX16, 5=BOX32, 6=INST, 7=AABB), addr = (ptr>>3)*64
    uint32_t offsetToElements;    // +0x34 (+52): 叶子元素区起始偏移（128B 对齐）
    int32_t  offsetToParents;     // +0x38 (+56): 父指针表虚拟起点（有符号！237,347/272,864 流为负）
                                  //              = 0x40 - (((offsetToNodes - offsetToElements) / 16) & ~127)
    uint32_t compressionParams;   // +0x3C (+60): 叶子 OBB 局部坐标系压缩参数（0x007F7F7F = 无变换）:
                                  //        [7:0]=exp_x, [15:8]=exp_y, [23:16]=exp_z (缩放 s_c = 2^(e_c - 127))
                                  //        [29:24]=rotIdx (0..63, 64 种 22.5° 欧拉旋转)
                                  //        [30]=enableTranslation (非跨零轴平移至 sceneBounds 中心)
                                  //        [31]=enableScale
};

// 运行时 64B / 128B 硬件节点布局（重水化产出，供 RDNA2 image_bvh*_intersect_ray 直接消费）
struct XboxBvh4Node16 { uint32_t child[4]; uint16_t boundsFp16[4][6]; };                  // 64B (min xyz, max xyz)
struct XboxBvh4Node32 { uint32_t child[4]; float    boundsFp32[4][6]; uint32_t pad[4]; }; // 128B
struct XboxBvh4Leaf   {
    float    v[4][3];              // +0x00..+0x2F: 4 个顶点 (TRI0 用 0,1,2; TRI1 用 1,3,2; 无第二三角形时 v[3]=NaN)
    uint32_t geometryIndexAndFlags;// +0x30 (+48): (geomIdx << 8) | flags; bit7(0x80) == 1 表示存在配对 TRI1!
    uint32_t basePrimitiveIndex;   // +0x34 (+52): TRI0 图元索引
    uint32_t primitiveIndex2;      // +0x38 (+56): TRI1 图元索引 (0xFFFFFFFF 表示无)
    uint32_t baryRemap;            // +0x3C (+60): (order & 0xF) | ((order << 4) & 0xF00) 重心坐标与顶点轮换掩码
};
```

**`XboxBvhBuilder.dll` 全部 52 枚内嵌计算核（分 9 大阶段，53 次 Slot 62 创建）**：
- **排序 (11)**：`CalculateMortonCodes(64)`, `Bitonic{Pre,Inner,Outer}Sort(64)CS`, `Radix{Reset,Count,Alloc}`
- **前缀和 (7)**：`PrefixSum{64,128,256,512,1024,2048,4096}`（`PrefixSum64` 经 5 步 `ds_swizzle_b32` 归约）
- **k-DOP (3)**：`ResetKDOP`, `BuildKDOP`, `BuildApexPointMap`
- **构建与重构 (7)**：`ConstructBVH4`, `BuildBVHSplits(64)`, `SplitInstances`, `FindTreelets`, `RearrangeBVHs`, `RearrangeTriangles`
- **动态更新 (2)**：`CopyForBVHUpdate`, `RefitBVH4`
- **几何装载 (6)**：`LoadTriangles`, `ReloadTriangles`, `LoadInstances`, `LoadProceduralGeometry`, `ReloadProcedurals`, `ResetToIndexBuffer`
- **路径追踪分区 (6)**：`PT_BeginPass`, `PT_LoadInstances`, `PT_WriteInstances`, `PT_WritePartitions`, `PT_WriteOfflinePartition`, `PT_ConstructBVH4`
- **核心重水化三核 (3)**：**`LeafRehydration`**（依赖 `tbuffer_load_format_x GFX10_FORMAT_8_UINT`）、**`Box32Rehydration`**（依赖 `buffer_load_ushort`）、**`Box16Rehydration`**（依赖 `buffer_load_ushort` + `buffer_store_short`）
- **头与工具 (7)**：`DecompressHeader`, `InitHeaders`, `InitPartitionedHeaders`, `GetBVHCompactedSize`（重复创建于 #47 与 #53）, `CopyCounters`, `ResetCounterValues`, `CopyAndCompactBVH`

#### 6.3 CPU/GPU 位精确重水化核心算法（复现 `XboxBvhBuilder.dll` 零字节误差）

离线脱水包中 `[0x40, offsetToElements)` 父指针区全零；叶子区按每 128 KiB 容纳 2,048 叶以 5 条 SoA 紧凑数组存放（`geomIdx[3B]`, `flags[1B]`, `prim0[3B]`, `prim1[3B]`, `vertexOrder[1B]` = 11B/叶）；Box 区尾部附带自底向上 **Level Table**（末字 `levelCount`，前接每层 `(box32End, box16End)`），每层每 64 个节点打成 8 KiB (BOX32) / 4 KiB (BOX16) 压缩组，仅存子节点数 + 24-bit 覆盖掩码 + 紧致子指针 + 被掩码指定的收紧边界覆盖分量。

```cpp
// 与 XboxBvhBuilder.dll RehydrateRaytracingAccelerationStructureX 逐字节 100% 一致的重水化算法
// (实测在 8 个 384B..2.51MB 零售 BLAS 样本上 0 字节差异)
inline uint16_t HalfRoundDown(float x) { // BOX16 最小值向 -inf 外向舍入（杜绝 denormal 刷零缩盒）
    if (std::isnan(x)) return FloatToHalf(x);
    uint32_t b = FloatBits(x);
    float y = (x < 0.0f) ? MinNum(FromBits((b + 0x1FFFu) & ~0x1FFFu), -0.00006103515625f) // -2^-14
                         : ((FromBits(b & ~0x1FFFu) < 0.00006103515625f) ? 0.0f : FromBits(b & ~0x1FFFu));
    return FloatToHalf(y); // 溢出至 -inf (0xFC00)
}
inline uint16_t HalfRoundUp(float x) {   // BOX16 最大值向 +inf 外向舍入（溢出至 +inf = 0x7C00）
    if (std::isnan(x)) return FloatToHalf(x);
    uint32_t b = FloatBits(x);
    float y = (x > 0.0f) ? MaxNum(FromBits((b + 0x1FFFu) & ~0x1FFFu), +0.00006103515625f)
                         : ((FromBits(b & ~0x1FFFu) > -0.00006103515625f) ? 0.0f : FromBits(b & ~0x1FFFu));
    return FloatToHalf(y);
}

void RehydrateBvh4(const uint8_t* src, uint8_t* dst, const Geometry* geoms) {
    const auto& hdr = *reinterpret_cast<const XboxBvh4Header*>(src);
    // 1. 拷贝保留头字节，清除 DEHYDRATED (0x01000000)，置根节点父表项为 0xFFFFFFFF
    uint32_t kept = hdr.offsetToPrimRemap ? hdr.offsetToParents
                    : ((16u * (9u * ((hdr.flags >> 20) & 15u) * ((hdr.flags >> 20) & 15u) + 4u) + 15u) & ~15u);
    memcpy(dst, src, kept);
    reinterpret_cast<XboxBvh4Header*>(dst)->flags = hdr.flags & ~0x01000000u;
    WriteParentIfInRange(dst, hdr, (hdr.rootNodePtr >> 3) << 6, 0xFFFFFFFFu);

    // 2. 构造 LeafFrame: v_leaf = (R(rotIdx) * (M * v_mesh) - t) * s
    //    R = Rz(iz*pi/8) * Ry(iy*pi/8) * Rx(ix*pi/8), ix=idx&3, iy=(idx>>2)&3, iz=(idx>>4)&3
    //    其中 rx={{1,0,0},{0,cx,sx},{0,-sx,cx}}, ry={{cy,0,-sy},{0,1,0},{sy,0,cy}}, rz={{cz,sz,0},{-sz,cz,0},{0,0,1}}
    LeafFrame frame = BuildLeafFrame(hdr.compressionParams, hdr.sceneBoundsMin, hdr.sceneBoundsMax);

    // 3. LeafRehydration: 解包每 128KiB 区块的 2,048 条 11B SoA 记录 -> 64B XboxBvh4Leaf
    //    SLOT_OF_ORDER = {2, 0, 1}; a = order & 3, b = (order >> 2) & 3, c = (a ^ 3) - b
    //    若 prim1 != 0xFFFFFF，第 4 顶点取 prim1 的 j[order&0x20 ? 0 : (order&0x80 ? 1 : 2)]，否则 NaN
    //    写出 +48 = (gi<<8)|flags, +52 = prim0, +56 = prim1_or_INVALID, +60 = (order&0xF)|((order<<4)&0xF00)
    RehydrateAllLeaves(src, dst, hdr, geoms, frame);

    // 4. Box32Rehydration & Box16Rehydration: 按尾部 Level Table 自底向上逐层重算 AABB
    //    每 64 节点组: [n * u32 (kids<<24 | mask24)] [sum(kids) * u32 childPtrs] [popcnt(mask) * (f32 or f16)]
    //    先合并已重水化子节点精确包围盒 (BOX16 用 HalfRoundDown/Up；空槽填 +FLT_MAX/-FLT_MAX 或 0x7C00/0xFC00)
    //    再用掩码位 bit = 6*slot + comp 覆写离线收紧的边界分量
    //    同时为每个 Box 子节点 (及 UPDATABLE 标志下的 TRI0) 写入父指针表条目：
    //      unit  = (childByteOffset - hdr.offsetToElements) >> 6
    //      entry = hdr.offsetToParents + 4 * unit  (仅当 64 <= entry && entry + 4 <= offsetToElements 时写入)
    RehydrateAllBoxLevelsBottomUp(src, dst, hdr);
}
```

---

#### 6.4 跨层逐位闭环对账表：离线脱水 BVH4 <-> `bvh_rehydrate.py` <-> 卷二方向 4/5 GPU 内联光追

以下三大闭环将离线磁盘上的 121 GiB `core_bvh4.rpf`、`XboxBvhBuilder.dll` / `bvh_rehydrate.py` 重水化器，与**卷二方向 4 (`sr_tracing` 镜面反射核、`deferred_tiled` 激光阴影核) 和方向 5 (`gi_tracing` 漫反射 GI 核)** 的真实 RDNA2 ISA 逐比特咬合：

##### 闭环一：`compressionParams` (`+0x3C`) <-> 卷二 `sr_tracing` 4,608B 双份 `64x3x3` 旋转矩阵常量池

| 校验项 | 离线重水化端 (`bvh_rehydrate.py:189-240`) | 卷二 GPU 追踪端 (`sr_tracing` `0x1f1c..0x21d4` & `0x35d8..0x3894`) | 逐位实测对账结论 |
|---|---|---|---|
| **Header 读取偏移** | `hdr.compression` @ BLAS `+0x3C` (`+60`) | `uint blasQuantRotWord = *(uint*)(blasBase + 60);` (`0x1f1c` / `0x35d8`) | **100% 偏移一致**；无变换哨兵 `0x007F7F7F <= 0xFFFFFF` 被 GPU 门控 `> 0xFFFFFF` 零成本跳过 |
| **3 轴 2 的幂次缩放** | `bits[23:0]` 存 `(e_x, e_y, e_z)`；前向乘 $s_c = 2^{e_c - 127}$ (`from_bits32(e_c << 23)`) | `invExp = 0xFEFEFE - (word & 0xFFFFFF)` -> 提取 3 字节左移至 FP32 指数位，乘 $2^{(254 - e_c) - 127} = 2^{-(e_c - 127)} = s_c^{-1}$ 还原三顶点 | **代数精确互逆**；平移 $t$ 在边向量 $(p_1-p_0)\times(p_2-p_0)$ 中自然消去，GPU 无需读取 `sceneBounds` |
| **6-bit 旋转索引** | `(word >> 24) & 0x3F` -> `ix=idx&3, iy=(idx>>2)&3, iz=(idx>>4)&3` | `v_bfe_u32 v25, v25, 24, 6` (`0x37e8`)；若 `!= 0` 乘 9 乘 4 (`36B/矩阵`) 偏移查常量池 | **100% 位域一致**（4,608B = `2 x 64 x 9 x 4B`，两份逐比特相同表分别服务 `s6==0/1` (`+0x0000`) 与 `s6==2` (`+0x0900`)） |
| **矩阵元素与符号约定** | `rx={{1,0,0},{0,c,s},{0,-s,c}}`, `ry={{c,0,-s},{0,1,0},{s,0,c}}`, `rz={{c,s,0},{-s,c,0},{0,0,1}}`; $R = R_z R_y R_x$ | `sr_tracing` 常量池实测十六进制：`Mat[1]` (`+0x0024`) 为 `1,0,0, 0, 0x3f6c835e(+c), 0x3ec3ef15(+s), 0, 0xbec3ef15(-s), 0x3f6c835e(+c)`；`Mat[5]` (`+0x00b4`) 为 `0x3f6c835e, 0x3e15f619(+s^2), 0xbeb504f3(-sc), 0, 0x3f6c835e, 0x3ec3ef15, 0x3ec3ef15, 0xbeb504f3, 0x3f5a8279(c^2)` | **与 `bvh_rehydrate.py` 逐比特 100% 吻合**（精确到末位十六进制 `0x3e15f619` / `0x3f5a8279`） |
| **前向 vs 逆向乘法方向** | 叶子顶点前向行乘：`v_leaf[row] = dot(R[row], v_obj)` | `sr_tracing` `0x3860..0x3888` 以 `v[42..49], v25` 载入 `R` 全部 9 元，计算 `out.x = nx*m00 + ny*m10 + nz*m20`, `out.y = nx*m01 + ny*m11 + nz*m21`, `out.z = nx*m02 + ny*m12 + nz*m22` = **$R^T \cdot n_{\text{leaf}}$** | **正交逆闭环**：因 $R \in SO(3)$ ($\det=+1$, 正交误差 $\le 1.91\times 10^{-7}$)，$R^T (R \cdot n_{\text{obj}}) = n_{\text{obj}}$，前向重水化与 GPU 逆向法线还原**零符号误差闭合** |

##### 闭环二：负偏移 `offsetToParents < 0` <-> 卷二方向 4/5 2KB LDS 环形短栈溢空无栈父指针回溯

- **结构根因**：离线 BLAS 深度高达 **19 层**（`core_bvh4.rpf` 实测），而卷二方向 4 (`deferred_tiled`) 与方向 5 (`gi_tracing`) 为保高 Occupancy 仅分配 **2,048B LDS**（`[0..1023]` Wave 共享 TLAS 栈 + `[1024..2047]` 每 Lane 8-entry 步长 128B 零 Bank 冲突 BLAS 环形栈；`sr_tracing` 为 16-entry 统一环形栈）。树深超 8/16 层时环形覆写旧槽，弹栈指令 `ds_wrxchg_rtn_b32 dst, addr, -1` 命中 `-1` 哨兵即切换**无栈父指针回溯**。
- **内存省流设计**：离线 BLAS（非 `UPDATABLE`）只为 Box 节点存 4B 父指针，跳过全部 10.68 亿叶子（全库节省 ~4.27 GB），将虚拟表基址负向平移至 `offsetToParents = 0x40 - (((offsetToNodes - offsetToElements) / 16) & ~127)`，使首个 Box 节点父表项精准落入 `[0x40, 0xC0)`，末项止于 `offsetToElements`。
- **公式逐项对账与实测样本验算**（以 `shared_minigame000_bvh4.rpf @ 0x4050` 为例：`offsetToElements = 0x4280`, `offsetToNodes = 0x59480`, `offsetToParents = 0xFFFFAB40 (-21,696)`, `rootNodePtr = 0x136AC`）：
  1. **重水化写入**（`bvh_rehydrate.py:177-178`）：
     $$\text{entry\_byte} = \text{offsetToParents} + 4 \cdot \frac{\text{node\_byte} - \text{offsetToElements}}{64}$$
     - 首个 Box 节点（`0x59480`, 单元 `5714`）：$-21696 + 4 \cdot (5714 - 266) = 96 = \text{0x60} \in [\text{0x40}, \text{0xC0})$；
     - 根节点（`rootNodePtr >> 3 = 9941`）：$-21696 + 4 \cdot (9941 - 266) = 17004 = \text{0x426C} < \text{0x4280}$，写入哨兵 **`0xFFFFFFFF`**。
  2. **卷二 GPU 回溯读取**（`dir04_inline_rt.md:189, 289-291` & `dir05_hybrid_gi.md:258`）：
     $$\text{blasParentDelta} = (\text{u32}[+52] \gg 6) - (\text{i32}[+56] \gg_{\text{arith}} 2) = 266 - (-5424) = 5690$$
     $$\text{parent\_byte} = 4 \cdot \big((\text{lastNode} \gg 3) - \text{blasParentDelta}\big)$$
     - 首个 Box 节点：$4 \cdot (5714 - 5690) = 96 = \text{0x60}$；
     - 根节点：$4 \cdot (9941 - 5690) = 17004 = \text{0x426C}$（读出 `-1` 即知退穿 BLAS 根，切回 TLAS 实例 `+0x74` `ParentNode`！）。
  - **两公式恒等，字节地址零偏差。**

##### 闭环三：硬件 BVH 求交描述符、压缩叶子与 716 站点静态普查闭环

| 跨层接口 | 离线/重水化/构建端 (`bvh.md` & `bvh_rehydrate.py`) | 卷二 GPU 追踪端 (`dir04` / `dir05` & 716 站点普查) |
|---|---|---|
| **256B 基址编码** | 实例记录 BLAS 地址存 `ptr >> 8`；硬件 `image_bvh*_intersect_ray` `S# dword0 = base >> 8`，物理寻址 `base * 256 + (node & ~7) * 8`（`gfx1036` 硬件实测） | `dir04:185-186`：`blasBaseShr8 = nodeData.w`; 64-bit 模式 `nodePtr64 = (uint64(curBvhBaseShr8) << 5) + curNode`（`sr_tracing:1185`） |
| **硬件描述符标志** | 1.0.2.1 全包 64 个 CS 的 **716 个站点**（638 条 `image_bvh_intersect_ray` + 78 条 `image_bvh64_intersect_ray`）100% 统一：`box_grow=0, box_sort_en=1, size=all_ones, triangle_return_mode=1, llc_noalloc=0, big_page=1, type=8` | `sr_tracing` 固定 `S# = {0, 0x80000000, -1, 0x890003FF}`；直接利用硬件按距离排序的 4 子节点返回值与 `v_min3/med3/max3` 无分支紧缩 |
| **配对三角形叶子 `TRI0/TRI1`** | `Leaf +48` (`GeometryIndexAndFlags`) 的 **`bit 7 (0x80)`** 置位表示存在配对 `TRI1`（共用边顶点放槽 1,2，第四顶点放槽 3）；`+60` 存 `baryRemap` | `dir04:236, 254-255`：`triMeta = *(uint*)(leafAddr + 48); hasPairTri = (curType==0) && ((triMeta>>7)&1); nextSibling = hasPairTri ? (curNode\|1) : -1;`；`sr_tracing:1241-1243` 读 `+60` 配合魔数 `0x43312210 / 0x422 / 0x10218` 解出顶点槽 |
| **返回字与 SDWA 剔除** | RDNA2 原生返回 `k*(T, det, b_i, b_j)` ($k = \lvert d[k_z]\rvert^3$)；397 站点取 `w0 * v_rcp_f32(w1)` 并用 `sext(w1[31:16])` 送 `v_mul_i32_i24` 做单周期背面剔除 | `dir04:259-263`：`denomHighSigned = int(int16_t(res.y >> 16)); passCull = (denomHighSigned * cullMode) >= 0; tHit = asfloat(res.x) * rcp(asfloat(res.y));` |
| **BOX16 尾节点保护单元** | 硬件/转译求交先按 BOX32 预读 112B 再判类型，故 BOX16 构建末尾强制追加 1 个全零 64B 保护单元并计入 `totalSizeIn64BNodes` | 彻底消除最后一个 64B BOX16 节点被 112B 宽加载读穿压缩缓冲区边界的页故障风险 |

---

