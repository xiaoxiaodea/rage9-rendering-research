# GTA VI（RAGE 9）渲染技术与实时渲染管线超深度技术白皮书

> [!NOTE]
> **实证边界与方法学**：本文所有架构拆解、着色器模块名、RDNA2（`gfx1013`）机器码指令计数、二进制结构体字节偏移、硬件寄存器行为与资产规模均直接实测自 **GTA VI Xbox Series X/S 零售构建（v1.0.2.1）** 主程序 `game_scarlett_master.exe`（114.61 MB）、随包 16 枚 DLL（含 `XboxBvhBuilder.dll`、`amd_fidelityfx_upscaler_xbox.dll`、`Bink2Scarlett.dll`）、`shaders.rpf`（392.62 MB，26,503 着色器容器 + 275.54 MB 预编译 PSO 库，686 个官方内部 `.fx` 着色器模块）、`core_bvh4.rpf`（8.30 GB / 解压 121 GiB）、`packs.rpf`（4.58 GB）、`common.rpf` 及全游戏 57 个 RDS5 TTPF 纹理池（57.94 GiB）。所有汇编级数据均使用原生 `FSSM` 解包与 `rdna2_decode` 指令解码实测取得。

---

## 目录

1. [总体架构、官方 686 模块谱系与全帧管线流程图](#1-总体架构官方-686-模块谱系与全帧管线流程图)
2. [底层主机硬件绑定、预编译 PSO 库与非常规 RDNA2 编译特征](#2-底层主机硬件绑定预编译-pso-库与非常规-rdna2-编译特征)
3. [非常规深度剖析 #1：零 Amplification Shader 几何管线、16B Meshlet 法线锥与曲面细分融合](#3-非常规深度剖析-1零-amplification-shader-几何管线16b-meshlet-法线锥与曲面细分融合)
4. [非常规深度剖析 #2：抛弃 DXR SBT——纯内联 Compute 光追、26K 指令超级追踪核与按材质独立 CS_RaytracingResolve](#4-非常规深度剖析-2抛弃-dxr-sbt纯内联-compute-光追26k-指令超级追踪核与按材质独立-cs_raytracingresolve)
5. [非常规深度剖析 #3：121 GiB 离线脱水 BVH4 归档、负偏移父指针表与 GPU 重水化](#5-非常规深度剖析-3121-gib-离线脱水-bvh4-归档负偏移父指针表与-gpu-重水化)
6. [非常规深度剖析 #4：四级混合全局光照（Screen Probes 反射焦散 + 虚拟表脏信号辐照度缓存 + 粗体素回退）](#6-非常规深度剖析-4四级混合全局光照screen-probes-反射焦散--虚拟表脏信号辐照度缓存--粗体素回退)
7. [非常规深度剖析 #5：全硬件 FP16 压缩 6-Surface G-Buffer（5 MRT + D/S）、24-bit 八面体法线 RTZ 陷阱与整数打包](#7-非常规深度剖析-5全硬件-fp16-压缩-6-surface-g-buffer5-mrt--ds24-bit-八面体法线-rtz-陷阱与整数打包)
8. [非常规深度剖析 #6：30 类 / 184 组微光学 PBR 材质矩阵与 512 字节 11 平面裁剪光源](#8-非常规深度剖析-630-类--184-组微光学-pbr-材质矩阵与-512-字节-11-平面裁剪光源)
9. [非常规深度剖析 #7：SMH 亿级丝级 GPU 毛发、双路径软件细丝光栅化与 3-bit 特征分桶（8 变体）G-Buffer 解析](#9-非常规深度剖析-7smh-亿级丝级-gpu-毛发双路径软件细丝光栅化与-3-bit-特征分桶8-变体g-buffer-解析)
10. [非常规深度剖析 #8：Scalarized vs Vectorized RDNA2 双路径投射贴花、GPU 实时堆碎片整理器与流动液体射线轨迹](#10-非常规深度剖析-8scalarized-vs-vectorized-rdna2-双路径投射贴花gpu-实时堆碎片整理器与流动液体射线轨迹)
11. [非常规深度剖析 #9：流体/水体/大气黑科技——GPU 稀疏河流编解码器、半沉水面近平面朝向计数、时间分片云/密度阴影与高度场雷击](#11-非常规深度剖析-9流体水体大气黑科技gpu-稀疏河流编解码器半沉水面近平面朝向计数时间分片云密度阴影与高度场雷击)
12. [非常规深度剖析 #10：角色特化（拉伸皱纹/Material-Tile SSS/泪膜标志位）、双轨超分、双边网格曝光与 BCPack 流送](#12-非常规深度剖析-10角色特化拉伸皱纹material-tile-sss泪膜标志位双轨超分双边网格曝光与-bcpack-流送)
13. [实机 17 个代表性 RAGE 9 着色器 RDNA2 指令级性能画像总表](#13-实机-17-个代表性-rage-9-着色器-rdna2-指令级性能画像总表)
14. [总结与行业横向对标](#14-总结与行业横向对标)
15. [全方向 54 枚核心着色器逐条 RDNA2 汇编反编译与实机纠偏总索引（卷二直达）](#15-全方向-54-枚核心着色器逐条-rdna2-汇编反编译与实机纠偏总索引卷二直达)
16. [卷三全盲区补全与主机暗物质全栈反编译索引（Part IX – XVI 直达）](#16-卷三全盲区补全与主机暗物质全栈反编译索引part-ix--xvi-直达)

---

## 1. 总体架构、官方 686 模块谱系与全帧管线流程图

![图 1 · RAGE 9 一帧双轨异步渲染全景](./figures/fig01_frame_pipeline_overview.svg)

从 `shaders.rpf` 的 26,503 个着色器条目（7,011 个去重物理变体、4,331 个唯一逻辑 Pass、1,465 个独立 Compute 入口）中提取出 **686 个 Rockstar 内部 `.fx` 着色器源码模块**。将它们按职能聚类，首次完整呈现 RAGE 9 渲染引擎的真实代码模块版图：

| 渲染子系统 | 核心官方内部模块名（实测条目数） | 核心技术定位 |
|---|---|---|
| **体散射与大气体积** | `scattering_transmittance_system` (129)、`ambient_map` (20)、`prefilter_env_map` (31)、`volume_atlas_utils` (8) | 局部光分级体积步进、时间分片多散射云、Froxel 体积雾与重要性采样、环境探针预滤波 |
| **全局光照（GI）** | `indirect_light_probes` (76)、`indirect_diffuse_lighting` (70) | 世界空间稀疏虚拟表辐照度缓存（`Primary` + `IrradianceCache`）、Screen Probes（含反射焦散）、16 变体 `FinalGather` |
| **硬件光追反射与阴影** | `rtdirectionalshadows` (40)、`sr_tracing` (40)、`sr_denoising` (27)、`shadowmask` (32)、`shader_binning_utils` (8)、`bvh_skinning` (41) | 32/64-bit 内联光追、1/2–1/8 RPP 太阳光追阴影 + 4× 远距时域上采样、Ray/Shader Binning、百余材质专属 `CS_RaytracingResolve` |
| **几何剔除与曲面细分** | `meshlet_culling` (21)、`depth_pyramid` (26)、`CInstanceCulling` (17)、`meshlet_tessellation` (3)、`cascadeshadows_classify` (11)、`cascadeshadows_rendering` (20) | 两阶段 Prev/Cur Hi-Z Meshlet 剔除、草/树/Prop/SLOD 批次剔除、Mesh Shader 曲面细分、`CS_ShadowRenderTiledCascades` 16×16 延迟分块级联阴影接收（ISA 实证非几何光栅化，见卷三 Part XII） |
| **延迟管线与分块光照** | `deferred_tiled` (13)、`tiled_lighting` (13)、`TL_PS_PBR_MATERIAL_*` (184 组合)、`PS_STUDIOSHOT_*` (30 模型) | 5 MRT + D/S（6-Surface）压缩 G-Buffer、世界空间强度加权 3D 灯光聚类、184 组微光学材质着色、泪膜标志位清空 |
| **角色毛发、皮肤与蒙皮** | `ped_skinning_cs` (16)、`ped_standard_head_cs` (8)、`subsurfacescatter` (14)、`hair_resolve` (15)、`smh_pose/sim/gen/modify/draw`、`smh_accessory` (8) | 亿级 SMH 丝级 GPU 毛发 + 发饰挂件模拟、3-bit 特征分桶（8 变体）分块 G-Buffer 与镜面解析、皮肤拉伸皱纹 + Material-Tile 方差缩减 SSS |
| **多模态水体与河流流体** | `water_underwater_mask` (39)、`water_tessellation_textures` (25)、`water_shading` (20)、`water_tessellation` (18)、`shallowWaterSim` (13)、`water_micro_geom_renderer` (11)、`RiverSimPacket` (12+) | 频谱海洋 + LOD 缝合微几何水块、浅水方程 `SweepX/Y` 仿真、GPU 稀疏河流纹理编解码器、近平面朝向计数半沉水面遮罩、水下体积透射 |
| **贴花、破坏、火焰与粒子** | `vfx_proj_decal_trail` (29)、`vfx_triangleClip` (13)、`vfx_proj_decal_hit_detection` (9)、`vfx_proj_decal_vbuffer` (8)、`firevbuffer` (8)、`ptx_prerender` (18)、`weatherParticle` (11)、`trailmapCompute` (18) | 标量/向量双路径投射贴花、GPU 堆碎片整理器 `DefragHeap`、射线检测流动液体轨迹、延迟实体焦化 V-Buffer（ISA 实证非体积火焰，见卷三 Part XI）、粒子光照图集与边缘哈希网格发射器、地表持久轨迹金字塔 |
| **后处理、风场与基础设施** | `TAA2` (6)、`alphaResolve` (10)、`avgLuminanceCompute` (18)、`postfx_lut` (15)、`postfx_aces` (10)、`lens_flares` (15)、`WindNew` (13)、`compute_graph_ops` (65)、`im` (42) | 实体遮罩 TAA2 + AMD FidelityFX 4.1.1（`FSR4_Int8`）、2-Layer `RGB655` K-Buffer OIT 与 DOFAware 时域解析、双边网格曝光、ACES 色域压缩 & 贝塞尔 3D LUT、多级联 3D 风场与气动尾流、原生 FP16 张量图引擎（GEMM / SiLU / U8 量化 / Top-K） |

### 完整全帧数据流与多队列异步管线图

```mermaid
flowchart TB
    subgraph S0["Phase 0: 异步流送与片上内存维护 (DirectStorage + Async Compute)"]
        DS["DirectStorage + 硬件 BCPack<br/>57 TTPF 池 (357k 纹理) / 多快照 Cubemap"]
        BVH_R["XboxBvhBuilder 52 CS 重水化<br/>271,637 离线脱水 BVH4 (Box16/Box32/Leaf)"]
        DFG["vfx_triangleClip: CS_DefragHeap_*<br/>GPU 端动态变长堆异步碎片整理"]
    end

    subgraph S1["Phase 1: 动态几何仿真、蒙皮与速度场 (Compute)"]
        SKIN["bvh_skinning / ped_skinning_cs<br/>骨骼+BlendShape+SecMotion+树木风场+绳索<br/>同步产出精确逐顶点 Velocity"]
        SMH["SMH 毛发管线<br/>smh_pose -> smh_sim -> smh_gen (重心散射)<br/>smh_modify (火焰体积/压发/风格) -> smh_accessory"]
        W_SIM["海洋/浅水/河流仿真<br/>ComputeWaveform + shallowWaterSim(SweepX/Y)<br/>RiverSimPacket GPU 稀疏纹理编解码"]
        BVH_U["动态 BVH 更新<br/>bvh_skinning & bvh_skinning_smh -> TLAS"]
        SKIN --> BVH_U
        SMH --> BVH_U
    end

    subgraph S2["Phase 2: 两阶段 GPU-Driven 剔除与 G-Buffer 填充 (Mesh Shader + V-Buffer)"]
        CULL1["Pass 1 剔除 (上帧 Hi-Z _Prev)<br/>Meshlets / PreSkinned / Grass / Tree / Prop / SLOD"]
        GBUF1["主场景 5 MRT + D/S G-Buffer (FP16 压缩导出)<br/>10,726 MS+PS / 13,383 VS+PS / MSTS 曲面细分"]
        HZB["depth_pyramid: CS_DepthPyramid1 / 2"]
        CULL2["Pass 2 补绘剔除 (本帧 Hi-Z) -> 补绘漏出 Meshlets"]
        HAIR_R["SMH 双路径光栅 (CS_VisHair 580 insns / PS_HairStrandVBuffer)<br/>-> hair_resolve 3-bit 特征分桶写入 G-Buffer"]
        DECAL["vfx_proj_decal_vbuffer<br/>Scalarized / Vectorized 双路径投射贴花<br/>+ firevbuffer 实体焦化 V-Buffer"]
        MIRROR["独立镜面反射 G-Buffer<br/>MirrorReflection 蒙皮角色+贴花+ResolveToMirrorGBuffer+CAS"]
        CULL1 --> GBUF1 --> HZB --> CULL2 --> GBUF1
        SMH --> HAIR_R --> GBUF1
        GBUF1 --> DECAL
    end

    subgraph S3["Phase 3: 四级硬件内联光追、混合光照与材质着光"]
        SHAD["阴影系统<br/>rtdirectionalshadows (1/2~1/8 RPP, 26K insns Uber-Trace, 36 BVH)<br/>4x 远距时域上采样 + LDS 泊松盘降噪 + CSM/Paraboloid + 密度阴影"]
        GI["四级全局光照 (Inline image_bvh / image_bvh64)<br/>L1 ScreenProbes (含反射焦散 + SVGF)<br/>L2 World IrradianceCache (虚拟表+InsideGeometryCheck+脏信号)<br/>L3 Coarse Voxels & Screen Radiance Cache -> 16变体 FinalGather"]
        REFL["混合反射<br/>SSR PrePass -> Ray/Shader Binning -> V-Buffer<br/>-> 各材质独立 CS_RaytracingResolve -> CombinedReflections"]
        LIGHT["3D 强度加权灯光聚类 (450k+ 世界灯 / 512B 11平面裁剪)<br/>-> 184 组微光学 PBR 延迟着色 (30 模型)<br/>-> Material-Tile 方差缩减皮肤 SSS"]
        BVH_R --> SHAD
        BVH_U --> SHAD
        BVH_U --> GI
        BVH_U --> REFL
        GBUF1 --> SHAD --> LIGHT
        GBUF1 --> GI --> LIGHT
        GBUF1 --> REFL --> LIGHT
    end

    subgraph S4["Phase 4: 大气、水体透射、双轨超分与 HDR/PQ 终态合成"]
        ATMO["SkyAtmosphereLUT + 时间分片多散射云<br/>Froxel 雾 + LightImportanceSampleVolume + 高度场雷击"]
        WATER["LOD 缝合海洋间接光栅 + 近平面朝向计数 UnderwaterMask<br/>+ AlphaTransmission 模糊透射与时域降噪 + 车窗裂纹玻璃"]
        UP["双轨时域解析与超分 (支持 VRSImage)<br/>AMD FidelityFX 4.1.1 FSR4_Int8 (FSRCreateMasks) / EntityMask TAA2 / DOFAware TemporalResolve"]
        POST["DOF2 8x8 分块 -> 去反照率双边网格自动曝光<br/>-> Karis+光学遮罩 Bloom -> ACES 色域压缩 & 贝塞尔 3D LUT<br/>-> Scaleform UI & DXGIXPresentArray"]
        LIGHT --> ATMO --> WATER --> UP --> POST
    end
```

---

## 2. 底层主机硬件绑定、预编译 PSO 库与非常规 RDNA2 编译特征

### 2.1 `NOBC` 纯原生出货模式与 28,164 条离线预编译管线

GTA VI 的 Xbox Series 零售构建彻底移除了运行期着色器编译成本：
- **零 DXIL 字节码出货**：在 `shaders.rpf` 的全部 26,503 个 Shader Model 6.6 `DXBC` 容器中，`DXIL` 块被剥离为 `XDAT` 目录，`tag 0x07` 显式标记为 **`NOBC`（No LLVM Bitcode）**，仅保留 `tag 0x0D`（`XBCH -> zlib -> FSSM` 原生 RDNA2 机器码）与 `OSG1/ISG1/PSV0` 反射签名。
- **双段式预编译管线库（`PS\x00\x09`）**：紧随 274 MB 着色器容器之后（偏移 `0x10579000`），存储着 4,205 个连续 zlib 块解压而成的 **275,540,780 字节预编译管线库**（版本 `930.048.020`），涵盖 **25,471 条图形管线 + 2,693 条计算管线 + 21,522 个 256 字节对齐的原生 `gfx1013` 程序（240.89 MB）**。
- **独立 `FSPX` 容器承载 AMD FidelityFX 4.1.1（Provider `FSR4_Int8`）**：随包 `amd_fidelityfx_upscaler_xbox.dll` 不走 `FSSM`，而是将 29 个预编译 RDNA2 计算程序（24 枚 Wave32 + 5 枚 Wave64，合计 **27,271 条 INT8 4-way 点积 `v_dot4_i32_i8`**，含 89 条 `op_sel` 半字交换变体，见卷三 Part XVI）打包在 `DXBC` 的 `ACCC -> FSPX`（v1）私有段中，直接通过 `XMemAlloc`（属性 `0xa8004000`）送入设备虚表 Slot 67 创建主机原生 Compute PSO。

### 2.2 全库 RDNA2 微架构编译特征（26,503 个 FSSM 实测）

| 微架构维度 | 全库精确统计 | 工程动机与性能收益 |
|---|---|---|
| **Wave32 vs Wave64 精准分流** | **Wave32：2,662**（1,535 CS + 1,127 PS）<br/>**Wave64：23,841**（9,282 MS + 10,974 PS + 2,236 VS + 1,154 CS + 195 GS） | 传统几何/G-Buffer/阴影/剔除保持 **Wave64** 最大化指令发射吞吐；而 **发散度高的内联光追（`sr_tracing`、`rtdirectionalshadows`、`CS_DeferredGather_*_Wave32`）、重型 184 变体光照 `TL_PS`、8 变体发丝分块解析、TAA2 与 SSS** 全部显式切至 **Wave32**，将 VGPR 压力减半并大幅降低分支发散空转！ |
| **硬件 16-bit 插值器（`v_interp_*_f16`）** | 12,101 个 PS 共 55,791 个输入属性，其中 **11,199 个（20.1%）启用硬件 16-bit 插值**（FSSM `+0x138` 表 flag bit 4） | 直接压缩 PS 参数缓存（Parameter Cache）与 LDS 吞吐一半带宽，特别利于大量顶点属性（多套 UV、皮肤拉伸权重、颜色）的近景角色与载具绘制。 |
| **双载荷 `tag 0x0D` ES/VS 变体** | **195 个 GS 相关 VS 容器**内嵌两份独立 `FSSM`（第一份长 64–128 B 为硬件 Export Shader Stage 2，第二份为标准 VS Stage 4） | 同一逻辑顶点着色器同时预编出直通光栅化与接驳 Geometry Shader（如体素化 `GS_VoxelizeGeneric`）两套硬件代码，运行期零重编译切换。 |
| **硬件 Stage 7（NGG Primitive）** | 全部 **9,282 个 Mesh Shader** 均编译为 AMD PAL Hardware Stage 7 | RDNA2 NGG 硬件管线在固定功能阶段直接融合图元裁剪与剔除，省去传统 IA->VS->PA 瓶颈。 |
| **Xbox 独占硬件拓扑：`RECTLIST` 与 `QUADLIST`** | `IASetPrimitiveTopology(17)`（PSO 类型 19）与 `Topology(19)` | **非常规主机杀手锏**：`RECTLIST` 只需传 3 个顶点，硬件在 VS 之后自动以 $v_4 = v_2 + v_3 - v_1$（含所有插值属性！）合成第 4 角，彻底消除全屏/分块矩形、粒子和贴花沿对角线切分导致的 2×2 Quad Helper Lane 重叠过绘；`QUADLIST` 则保持首顶点 Flat 属性一致性与严格实例序。 |
| **全 32-bit Bindless 堆索引与 15-DWORD Root Signature** | 全部 25,471 条图形 PSO 均装入 **≤15 DWORD** 用户数据（硬件上限 32 DWORD） | 入口 SGPR 直接传入 32-bit 堆基址，着色器用 `s_load_dwordx8` / `x4` 动态拉取 `T#`/`S#` 描述符，彻底摆脱传统槽位绑定上限。 |

---

## 3. 非常规深度剖析 #1：零 Amplification Shader 几何管线、16B Meshlet 法线锥与曲面细分融合

![图 2 · 零 Amplification Shader 几何管线与 16 B Meshlet 布局](./figures/fig02_meshlet_cull_and_16b_packing.svg)

### 3.1 为什么 12,062 条 Mesh Shader 管线竟「一条 Amplification Shader 都没有」？

在教科书式的 DX12 Ultimate Mesh Shader 架构中，通常采用 **`Amplification Shader (AS) -> Mesh Shader (MS) -> Pixel Shader (PS)`** 三级联动（由 AS 在波前内做 Meshlet 剔除并调用 `DispatchMesh` 扩增）。但对 `shaders.rpf` 全部 25,471 条图形管线的实测显示：
- `MS + PS`：**10,726 条**（42.1%）
- `MS only`：**1,336 条**（5.2%）
- **`AS`（Amplification Shader）：0 条！**

**背后的 RDNA2 硬件深度权衡**：
1. 在 RDNA2（Xbox Series X）微架构上，Amplification Shader 的启动与线程组扩张会占用额外 LDS 环形缓冲，且当某个 AS 线程组内大量 Meshlet 被遮挡剔除时，极易产生**跨管线气泡与 Wave 空洞**，也不便与多视角（主视角 + 级联阴影 + 抛物面阴影 + 镜面反射）共享统一的遮挡状态。
2. RAGE 9 的反教科书解法是：**彻底弃用 AS，改用全 Compute Shader 驱动的两阶段持久化批次剔除（`meshlet_culling` 21 CS + `CInstanceCulling` 17 CS）+ `ExecuteIndirect` 直接发射 `DispatchMesh`**！
3. 实测反汇编 `meshlet_culling:CS_BatchCullMeshlets_Prev`（Wave64，10,616 B，2,111 条指令；旧版 10,216 B / 2,028 条为 `code_range` 修正前统计）：
   - 单核内读取 16 次 Hi-Z/裁剪数据，执行视锥、包围球与八面体法线锥三重测试（含 114 次 `v_sqrt`/`v_rcp` 投影包围计算），最终仅用 **2 次 `buffer_atomic_add ... glc`** 将通过测试的 Meshlet 紧凑写入全局可见队列（`CS_AllocBatchCSCullOutput` -> `CS_CountVisibleMeshletsBatchCS`），保证送给硬件 Mesh Shader 的每一个线程组 **100% 满载、零空转**！
4. **原生 Mesh Shader 本体零 LDS、零逐三角形剔除（卷三 Part XV ISA 实证）**：语料中的 `MS_VS_PedTransformFire`（593 条）与 `MSNC_VS_MirrorReflectionPedTransformSkinD`（1,954 条）均为 128 线程 Wave64 原生 Mesh Shader，**不分配 LDS、不做任何逐三角形背面/视锥/小图元剔除**——`MS_` 仅按 `cb500 bit28` 读取 Bindless 间接可见列表，`MSNC_`（No-Cull）为镜像反射直通版本（LBS/DQS 双模蒙皮）；剔除职责完全前移到上述 Compute 批次剔除阶段与 NGG 固定功能。

### 3.2 两阶段遮挡剔除（`_Prev` -> `DepthPyramid1` -> 二次补绘）覆盖全动态与阴影视角

RAGE 9 将 Two-Pass Hi-Z 剔除推广到了**所有几何类型与投影视角**：
- **静态与预蒙皮动态角色**：`CS_BatchCullMeshlets_Prev` / `CS_BatchCullMeshlets` 与 `CS_BatchCullPreSkinnedMeshlets_Prev` / `CS_BatchCullPreSkinnedMeshlets`（连正在跑动的蒙皮角色都拆成 Meshlet 接受逐簇遮挡剔除！）。
- **抛物面局部光阴影专用两阶段剔除**：`CS_BatchCullMeshlets_ParaboloidShadows_Prev` 与 `CS_BatchCullPreSkinnedMeshlets_ParaboloidShadows_Prev`——连动态角色的抛物面阴影都跑两阶段 Meshlet 剔除！
- **植被/道具/超远景分离剔除**：`CS_Grass_BatchCull`、`CS_Tree_BatchCull`、`CS_Prop_BatchCull`、`CS_Simple_BatchCull`、`CS_Slod_BatchCull`，均提供 `_Reflect`（反射视角）、`_ImposterOnly`（纯远景替身）与 `_ValidateInst` / `_ValidateInstInv`（双遍实例校验）全套变体。

### 3.3 极致紧凑的 16 字节 Meshlet 二进制与变步长指数法线锥

在 `meshlet_page.py` 实测的 `42 40` / `63 30` 几何页中，RAGE 9 将每个 Meshlet 元数据死死压在 **16 字节（1 条 RDNA2 `s_buffer_load_dwordx4` 一步读完！）**：

| 字段 | 字节/位域 | 非常规压缩技巧 |
|---|---|---|
| 顶点数 & 三角形数 | `w0[6:0]`, `w0[13:7]` | **以 `count - 1` 编码**（`vertCount = (w0 & 0x7f) + 1`，`primCount = bfe(w0, 7, 7) + 1`），7 bit 恰好表达 1–128 顶点 / 1–128 三角形，精准对齐 RDNA2 2×Wave64 线程组 |
| 包围球半径 | `w0[31:16]` | FP16 直接存储，零解包开销 |
| **变步长局部中心** | `w2[11:0]` (X), `w2[23:12]` (Y), `w3[11:0]` (Z), **`w2[31:28]` 指数 `e`** | ISA 精确解码（卷二 Part I）：$c = \big(q \cdot \tfrac{2}{4095} - 1\big) \cdot 2^{e+7}$，即半跨度 $2^{e+7}$、量化步长 $2^{e+8}/4095$：$e = 0$ 时步长约 **6.25 cm**（以米计）、覆盖 ±128，4-bit 指数理论上可放大至 ±4,194,304（原文近似式 $(q - 2047) \times \frac{2^e}{16}$ 及“$e \in [0..4]$、±2,047 m”为近似/假设，ISA 中无此钳位），用 36 bit 量化坐标 + 4 bit 指数解决毫米到公里级跨度！ |
| **18-bit 八面体法线锥（ISA 实证）** | `w3[19:14]` ($u$, 6b), `w3[25:20]` ($v$, 6b), `w3[31:26]` (`coneCutoff`, 6b) | 经 `CS_BatchCullMeshlets_Prev` 逐条汇编实测：三者统一乘 `0x3d020821 = 2.0/63.0` 映射至 `[-1, 1]`，高 18 位全 0 表示不可剔除；单 32-bit 字内嵌中心 Z + 完整法线锥，详见卷二 [Part I](./rage9_rdna2_decompilation_atlas.md#L114-L1342) |
| **内嵌 Meshlet ID 三角流** | `T × u32`：`[6:0] i0`, `[13:7] i1`, `[20:14] i2`, **`[31:21] meshlet_id`** | 仅 4 字节/三角形，且高 11 位直接内嵌所属 Meshlet ID（最多 2,048 个 Meshlet 共享同一扁平三角形缓冲），大幅简化光追与软件收集阶段的反查逻辑。（审计注：`[31:21]` 语义来自 `meshlet_page.py` 离线页解析；132 核语料中的剔除 / MSTS 着色器只读取 `i0/i1/i2` 低 21 位，未观测到对 `[31:21]` 的读取，ISA 层面尚未证实。） |
| **`42 40` 8B/顶点压缩流** | `+0x60` bias、`+0x70` scale、`+0x6C` `axis_order`、`+0x7C` UV scale (`4.0f`) | 位置仅占 8 字节/顶点（按 `axis_order` 置换主轴保证最高量化精度），法线 4 字节打包（`normal_0x21`），总几何显存占用较常规 `float3` 降低 **50%+**。 |

### 3.4 Mesh Shader + 曲面细分融合（`MSTS` / `MST_DS` / `meshlet_tessellation`）

传统观念认为 Mesh Shader 与硬件 Hull/Domain 曲面细分水火不容；然而在 `game_scarlett_master.exe` 与 `shaders.rpf` 中明确发现了：
- 主程序几何管线家族：`preskinnedtessellatedmeshlets`、`skinnedtessellatedrigidmeshlets`
- 着色器家族：`meshlet_tessellation`（`CS_InitCounts`、`CS_CalcChunkOffsets`）、`MSTS_VS_TerrainTransformPassthrough` + `MST_DS_TerrainTransform`、`MSTS_VS_CascadeShadows_draw_PNTriTexture` + `MST_DS_PNTri`
- **工程机制**：由 Compute 阶段按屏幕像素密度预先计算细分因子与 Chunk 偏移，将细分页打包给 Mesh Shader / Domain Stage 做 **PN-Triangles 曲面平滑**（连角色与载具的级联阴影 `CascadeShadows` 都能吃上 PN-Triangles，消除低模轮廓锯齿阴影！）。

---

## 4. 非常规深度剖析 #2：抛弃 DXR SBT——纯内联 Compute 光追、26K 指令超级追踪核与按材质独立 `CS_RaytracingResolve`

这是 GTA VI 渲染管线中 **最具颠覆性、最反教科书** 的核心工程决策。

### 4.1 为什么 RAGE 9 放弃标准 DXR 1.0 `DispatchRays` SBT？

在 Xbox Series X（AMD RDNA2）上，硬件光追单元集成在纹理单元（TMU）内，仅负责执行 **单步射线-包围盒 / 射线-三角形相交指令**（`image_bvh_intersect_ray` / `image_bvh64_intersect_ray`），而不具备独立的硬件光线调度与动态 SBT 回调引擎。若使用 DXR 1.0 `DispatchRays` + 多材质 ClosestHit/AnyHit SBT：
1. 每次命中不同材质都会引发严重的 **Indirect Call 间接函数跳转 + 寄存器栈溢写（Scratch Memory Spill）**；
2. 同一个 Wave32 内 32 条反射射线若命中 12 种不同材质，SIMD 效率直接暴跌至不足 10%。

### 4.2 RAGE 9 的四段式「软件调度 + 内联光追 + 材质分桶 V-Buffer」架构

实机反汇编彻底还原了 Rockstar 的四步绝杀方案：

1. **Step 1：SSR 前置过滤（消灭 60%+ 短距离射线）**
   - `CS_RayPrePass_Opaque_SSR` / `CS_RayPrePass_Water_SSR` / `CS_RayPrePass_Alpha_SSR` 先用廉价屏幕空间步进（SSR）求交；仅屏幕空间未命中或背面穿透的像素，才写入光追请求队列。
2. **Step 2：Ray Binning（射线方向重排）+ 32/64-bit 双精度内联 BVH 追踪**
   - 反汇编 **`sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed`**（Wave32，25,684 B，5,016 指令）：
     - 使用 15 次 LDS 操作做射线空间方向分桶重排，随后执行 **3 次 64-bit 全局地址内联相交指令 `image_bvh64_intersect_ray`**（12 个 VGPR 操作数），命中后**完全不计算光照，也不采样任何材质纹理**，仅将紧凑的 **Visibility Buffer 记录（Instance ID + Primitive ID + 重心坐标）** 写入缓冲！
     - 对比反汇编 **`indirect_diffuse_lighting:CS_DeferredGather_Shared_Wave32`**（Wave32，8,072 B，1,565 指令）：在局部偏移明确的 GI 收集阶段，引擎刻意降级使用 **32-bit 紧凑节点指针指令 `image_bvh_intersect_ray`**（仅 11 个 VGPR 操作数），省下 1 个 VGPR 寄存器提升 Wave 驻留率！
     - **硬件相交返回值优化技巧**（实测自 `image_bvh_census.py`）：RDNA2 `image_bvh*` 返回 4 个 VGPR（`w0..w3`，其中分子/分母编码重心与 $t$）。RAGE 9 大量利用 SDWA `src0_sel:WORD_1` 配合 `v_mul_i32_i24` **直接读取 `w1` 的符号扩展高 16 位（`high_half` 符号快速判定）**，跳过不必要的完整浮点除法 `v_rcp_f32`，加速空击与背面剔除！
3. **Step 3：Shader Binning（按材质分桶）+ 百余材质独立编译 `CS_RaytracingResolve`**
   - 由 `shader_binning_utils`（`CS_ClearShaderBins`、`CS_GenerateShaderBinOffsets`）按 V-Buffer 命中的材质 Shader ID 将所有像素重排成连贯数组；
   - 随后通过 `ExecuteIndirect` **逐材质分桶派发对应材质自己的专用着色核**：我们在 `shaders.rpf` 中发现了数以百计按材质类独立编译的 `<material_fx>:CS_RaytracingResolve`（例如 `normal:CS_RaytracingResolve`、`normal_spec_detail_tnt_inst:CS_RaytracingResolve`、`billboard_nobump:CS_RaytracingResolve` **[84.9 KB / 15,496 指令 / 162 图像采样 / 1,021 SMEM / 370 FP16]**（全库扫描值，未进入 132 核语料；语料实测同族 `spec:CS_RaytracingResolve` 为 11,168 B / 2,090 条）、`ped_standard_head:CS_RaytracingResolve` **[71.0 KB]**）！
   - 这样每个 Wave32 执行的 32 条像素保证处于**完全相同的材质代码路径**，纹理采样 100% 空间/材质连贯，彻底消灭 ClosestHit 发散！
   - **反射降噪的编译器膨胀反例（卷三 Part XII）**：`sr_denoising:CS_TemporalResolve2_Water`（Wave64，78,276 B，16,774 条指令）的 **90.5%（15,175 条，`[0x06bc..0x1150c]`）** 并非复杂物理，而是 4 邻域补洞早退循环被 DXC/LLVM 沿 4 叉失败树尾部复制为 $1 + 4 + 16 + 64 = 85$ 份完整副本（对应 85 次曝光读取与 255 次 `image_load`）；剥离克隆后的真实核心仅约 1,600 条指令（波面法线感知 3×3 最佳反射方向历史搜索）。
4. **Step 4：26,376 指令的「内联透明镂空超级阴影追踪核」**
   - 反汇编 **`rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver4RPP_Tiled`**（全库扫描旧口径，未进入 132 核语料；语料收录的同族 **`CS_RTShadowTrace32TemporalHQ_OneOver8RPP`** 实测为 **78,196 B / 14,341 条指令 / 12× `image_bvh_intersect_ray` / 188× `v_readfirstlane_b32` / 48 次 LDS（含 6× `ds_wrxchg_rtn_b32` 栈交换）/ 64 B 常量池**，逐条还原见卷二 Part IV）揭示了一个惊人的非常规怪物：
     - **单着色器体积高达 137,620 字节（134.4 KB）、26,376 条 RDNA2 指令、Wave32、内置 36 次 `image_bvh_intersect_ray`、556 次 `v_readfirstlane_b32`、144 次 LDS 操作、162 次纹理加载、469 次缓冲读！**
   - **为什么这么大？** 开放世界迈阿密有数以百万计的棕榈树叶、铁丝网、护栏与角色毛发；标准 DXR AnyHit 回调遇到多层重叠树叶会反复中断追踪循环。Rockstar 直接把 **全套 Alpha-Test 纹理采样、多层穿透累计、`1/2` / `1/4` / `1/8 RPP`（每像素射线数）交错调度、Tiled 分块 LDS 共享、远景回退（`FarOnly`）与时域重投影** 全部静态内联进一个超级追踪 Compute Shader 中，配合 **`CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32`（4 倍远距光追太阳阴影时域上采样 + 漏光封堵，卷三 Part XII #1 实测名）** 与 **`shadowmask:CS_DenoiseShadowMaskPoissonDiscPacked`（8-Tap 双模各向异性泊松盘/高斯打包降噪，卷三 Part XII #4 实测名；原文 `LDSPoissonDiscPacked` 在语料中不存在，该核仅含 2 条 `ds_write_b32`）**，以每像素低至 `0.125–0.25` 条射线的恐怖效率实现全城清晰软阴影！

---

## 5. 非常规深度剖析 #3：121 GiB 离线脱水 BVH4 归档、负偏移父指针表与 GPU 重水化

![图 4 · 离线 BVH4 负偏移父指针与 2 KB 混合 LDS 栈闭环](./figures/fig04_inline_rt_lds_stack_and_bvh4.svg)

开放世界玩家开车以 200 km/h 穿越街区时，每秒都有数百栋建筑与数千 props 进出流送半径。如果每帧在主机 GPU 上从原始三角网格重新构建静态 BLAS，光追预算瞬间就会被 BVH 构建吃光。

### 5.1 16.8× 离线压缩率与 99.98% `BOX16` 量化树

对全游戏 `core_bvh4.rpf`（8.30 GB）与 `shared_minigame000_bvh4.rpf`（61.99 MB）全量扫描结果如下：
- **总计 272,864 棵完整预构建四叉树 BVH4**（外加 10 个超 8 MiB 分片树），磁盘压缩体积 7.69 GB，解压后节点寻址空间达 **129.93 GB（121 GiB）**，压缩比高达 **16.8×**！
- **99.98% 极限压缩节点**：在全部 272,864 棵树中，**272,821 棵使用 64 字节半精度量化内部节点 `BOX16`**（4 个子节点 AABB 全部以 16-bit 量化在 64 字节单缓存行内），仅 27 棵超大场景树根使用 128 字节 `BOX32`，16 棵单三角物体直接以 `tri0` 叶节点为根。
- **零图元重映射表（`offsetToPrimRemap == 0` 在 272,864 / 272,864 = 100% 树中成立）**：离线构建器直接按 BVH 叶序重排了三角形几何索引，彻底省去运行时命中三角形后的二次间接表查找。
- **双三角共享边叶节点配对**：相邻且共享 2 个顶点的两个三角形被合并打包进同一个 64 字节叶节点（通过 1 字节顶点序标记未共享第 4 顶点），使叶节点体积减半、遍历深度降低约 1 层！

### 5.2 反直觉的「负偏移父指针表（Negative `offsetToParents`）」与零磁盘占用重水化

`bvh.md` 与 `XboxBvhBuilder.dll` 揭露了一项极其精妙的内存地址黑魔法：
- RDNA2 无栈 BVH 遍历（Stackless Traversal）需要向上回溯时读取每个内部 Box 节点的父指针。若为前面的全部 Leaf/Element 单元都分配父指针槽位，会白白浪费超过一半的父表显存（因为遍历器永远只从内部 Box 节点往上爬，从不查询 Leaf 的父表！）。
- Rockstar 的解法极其巧妙：在 64 字节 `XboxBvh4Header`（位于 `+0x100`，`flags = 0x81020006`）中，**仅在 `[0x40, offsetToElements)` 之间为 Box 节点分配父表，而故意将基准指针 `offsetToParents`（`+0x138`）设为负数**：
  $$\text{offsetToParents} = \text{0x40} - \Big(\big\lfloor(\text{offsetToNodes} - \text{offsetToElements}) / 16\big\rfloor \ \&\ \sim 127\Big)$$
  实测在 **237,347 / 272,864（87.0%）** 棵树中 `offsetToParents` 为负 32 位整数！这样遍历着色器只需统一执行 `offsetToParents + 4 * (unit_idx - offsetToElements/64)`，**完全无需任何分支判断或减法偏移调整**，直接精准命中 Box 节点父槽！
- **为什么离线包能压出 16.8× 压缩比？** 磁盘上的 `[0x40, offsetToElements)` 父指针区**全部填零**（被 zlib 压成几乎 0 字节！），流送进显存后，由 `XboxBvhBuilder.dll` 导出的 `RehydrateRaytracingAccelerationStructureBatched2X` 调起 **52 个原生 RDNA2 计算着色器**中的三大重水化核——`Box16Rehydration`、`Box32Rehydration`、`LeafRehydration`（实测用到 `tbuffer_load_format_x GFX10_FORMAT_8_UINT`、`buffer_load_ushort` 与 `buffer_store_short`）——在微秒级时间内于 GPU 上原地重建父指针表与硬件指针格式，立即投入光追！
- 动态物体则完全复用同一硬件加速结构，分别通过 `bvh_skinning`（41 CS）与 **`bvh_skinning_smh`（连毛发都实时更新进 BVH！）** 增量 Refit。

---

## 6. 非常规深度剖析 #4：四级混合全局光照（Screen Probes 反射焦散 + 虚拟表脏信号辐照度缓存 + 粗体素回退）

![图 5 · 四级混合全局光照（GI）空间层级与防穿墙机制](./figures/fig05_hybrid_gi_4tier_probes.svg)

RAGE 9 的实时全局光照由 `indirect_light_probes`（76 CS）与 `indirect_diffuse_lighting`（70 CS）两大模块协同驱动，形成一套兼具 **UE5 Lumen 屏幕精度** 与 **自研虚拟表世界空间稳定性** 的四级混合 GI 体系：

### 6.1 L1：Screen Probes（30 个 CS）+ 实时反射焦散（Reflective Caustics）

- **自适应屏幕探针布设**：`CS_ScreenProbes_DownsampleDepthCoordMinMaxBuffer` -> `ActivateProbes` / `ActivateProbesTarget` -> `ActivateRays` 在屏幕表面深度极值点放置稀疏探针；
- **Ray/Shader Binning 追踪**：`CS_ScreenProbes_GenerateRayBins` -> `CS_ScreenProbes_TraceRays_RayBinning_BVH_Mixed_ShaderBinning_WithFar`（混合近场 BVH + 远场回退）；未命中或超出距离的射线交由 `CS_ScreenProbes_ResolveRays_Voxels` 与 `CS_ScreenProbe_RayMiss` 处理；
- **非常规亮点——实时反射焦散**：`indirect_diffuse_lighting:CS_ScreenProbes_TemporalResolve_ReflectiveCaustics`（Wave32，7,652 B，1,414 指令，53 次 `image_*` 图像访问；旧值 7,252 B / 1,338 条 / 46 次为 `code_range` 修正前统计）与 Checkerboard 变体 `_CB_ReflectiveCaustics` 专门在屏幕探针时域解析中保留高能镜面/水面反射形成的**焦散光斑（Caustics）**，避免传统强钳制 GI 降噪器把阳光经水面或车身反射到墙面/船底的波光粼粼全部抹平！
- **多层级降噪与 16 变体 Final Gather**：经 `CS_ScreenProbes_PrefilterRadianceMips`、`RadianceSpatialFilter`、`ResponsivenessSpatialFilter`（响应速度空间滤波，动态开灯/关灯瞬间降低历史权重防拖影！）、`CS_SVGF_Temporal` + `CS_SVGF_Atrous`（SVGF）及 16 种特化组合 **`CS_FinalGather_0_0_0_0 .. 1_1_1_1`**（4-bit 笛卡尔积变体；卷二 Part V 对 `0_0_0_0` vs `1_1_1_1` 逐块 diff 实证四个开关依次为：A = 瓦片双列表 SSS 分流 + Christensen-Burley 次表面背光透射 GI，B = 5-Tap Bent Normal 滤波 + 解析球冠卷积 L2 SH + 镜面 Bent-Normal AO，C = `DeferredGather` 低分辨率直接追踪漫反射 GI 的 4-Tap 双边上采样覆盖，D = 半分辨率 6-5-5 探针高度/天空可见度导出；原文“焦散/Checkerboard/高光/体素”系按名推测）与 `CS_ScreenProbes_Upscale_PerProbeData` 完成全分辨率漫反射间接光重建。

### 6.2 L2：世界空间稀疏虚拟表辐照度缓存（`Primary` 32 CS + `IrradianceCache` 31 CS）

相比传统的均匀级联 DDGI 网格，RAGE 9 的世界空间缓存引入了四项非常规工程黑科技：
1. **GPU 稀疏虚拟页表动态分配**：`CS_IrradianceCache_UpdateVirtualTable` -> `RegisterAllocationRequests` -> `GenerateAllocatorDispatchArgs` -> `Schedule`，仅在相机及反射射线实际抵达的建筑室内/街道表面按需分配探针内存，零浪费。
2. **专用几何内嵌检测防漏光（`InsideGeometryCheck`）**：`CS_IrradianceCache_InsideGeometryCheck` 与 `CS_Primary_InsideGeometryCheck` 主动探测落在墙体内部的无效探针并将其偏移/禁用，辅以 **`CS_Primary_GatherCopy_WithDepthMoment` + `CS_Primary_IntegrateDepth`**（Chebyshev 深度矩可见性测试）和 **`CS_Primary_CompressHQ / LQ`**（两档探针数据压缩），彻底消灭开放世界薄墙室内外漏光。
3. **光照变化「脏信号」级联传播（`PropagateProbeShadingSignal`）**：
   - `CS_Primary_EstimateProbeShadingChange` 实时估算某探针周围直接光照（如车灯扫过、爆炸闪光、日夜交替）的变化幅度；
   - 若变化超过阈值，触发 `PropagateProbeShadingSignal` 沿邻域探针传播脏信号，由 `ConsumeProbeShadingSignal` 唤醒局部探针优先重算 `Shade` + **`ShadeSecondary`（二次多反弹）** + `ShadowTrace_WithFar`！静态区域几乎零刷新，动态爆闪零延迟响应！
   - **ISA 实证边界（卷二 Part V）**：语料收录的 `CS_IrradianceCache_PropagateProbeShadingSignal`（Wave64，368 B，75 条指令）**本编译变体只有 1 条 `image_load` + 1 条 `image_store`（同坐标 3D 体纹理直传），没有任何 6/26 邻域循环**，并残留一组 `&&`/`||` 写反的级联 Z 切片边界谓词（迫使编译器保留 29 条软件 `sdiv`）；“沿邻域传播”属模块/函数名层面的推断，在该变体中传播半径实际为 0（Ping-Pong 直通），需其他变体才能证实。
4. **球谐（SH）+ 八面体（Octahedral）双编码积分**：同时提供 `CS_Primary_PrefilterAndIntegrateIrradianceSH`（低频漫反射快速求值）与 `CS_Primary_IntegrateIrradianceOcta`（高方向分辨率防过暗），最终经 `CS_IrradianceCache_SpatialFilter_Separable` 与 `CS_LightMixer_SampleIrradianceCache` 混入延迟光照与体积雾。

### 6.3 L3：实体粗体素场与屏幕辐射度缓存（远场无缝兜底）

当次级射线穿透数公里或落出局部 BVH 半径时，`CS_EntityCoarseVoxelization` + `GS_VoxelizeGeneric` + `CS_MarkPotentialBoundariesPerVoxel` + `CS_GatherAlphaVoxels` 提供全城低频几何体素场，叠加 `CS_CacheScreenSpaceRadiance` 与 `CS_AmbientCubeIBR_CubeMap / Paraboloid`（基于图像的抛物面/立方体环境光反射），确保哪怕在超高空驾驶飞机或高速隧道出入时，全局光照与反射永不断层。

---

## 7. 非常规深度剖析 #5：全硬件 FP16 压缩 6-Surface G-Buffer（5 MRT + D/S）、24-bit 八面体法线 `RTZ` 陷阱与整数打包

![图 3 · 6-Surface G-Buffer 位布局与双开方 F0 精度曲线](./figures/fig03_gbuffer_6mrt_and_rtz_curve.svg)

### 7.1 `PS_DeferredTextured` 实机反汇编剖析

对 `%PS_DeferredTextured_aa739e09_Wrapped`（Wave64，3,924 B，337 指令；全库扫描样本，未进入 132 核语料）的原生 RDNA2 反汇编验证了其极致的指令密度（语料收录的同族变体为 `PS_DeferredTextured_1dd8bdf5`（732 B / 125 条）与 `PS_DeferredTextured_05defce3`（3,612 B / 594 条，9× `v_cvt_pkrtz_f16_f32` + 25× `v_fma_mix`），逐条还原见卷二 Part II）：
- **F16 / Packed 指令占比高达 48.9%（67 / 137 VALU）**：大量使用 `v_cvt_pkrtz_f16_f32_e32`（18 次）与 `v_cvt_pknorm_u16_f32`（9 次），以极低寄存器占用将全部 5 个颜色 MRT（`mrt0..mrt4`，另加硬件 Depth/Stencil 共 6 个表面）压进半精度硬件出口 `exp mrtN vX, vX, vY, vY compr`。
- **全库 16,306 / 16,306（100%）** Deferred 像素着色器出口均走硬件压缩导出（`EXP_FORMAT_FP16_ABGR`），无一例外。

### 7.2 为什么 `mrt1.gba` 敢在 `R8G8B8A8_UNORM` 上硬塞 24-bit 八面体法线？

传统引擎存储高精度世界法线往往不得不付出 `R10G10B10A2_UNORM`（仅 20 bit 有效法线精度且浪费 2-bit Alpha）或 `R16G16_SNORM`（32 bit 专占一个独立 RT）的带宽代价。RAGE 9 的非常规做法是：**把 `mrt1` 保持为最便宜的 32-bit `R8G8B8A8_UNORM`，用 `r` 存标量材质属性，把剩下的 3 个 8-bit 通道（`g, b, a`）拼成一个无损 24-bit 整数容器存储 `12+12 bit` 八面体世界法线**：
$$q_u = \lfloor u \cdot 2047.5 + 2047.5 \rfloor \in [0, 4095], \qquad q_v = \lfloor v \cdot 2047.5 + 2047.5 \rfloor \in [0, 4095]$$
$$q = (q_v \ll 12) \mid q_u \;\Longrightarrow\; (\text{mrt1.g}, \text{mrt1.b}, \text{mrt1.a}) = \left(\frac{q_{[7:0]}}{255}, \frac{q_{[15:8]}}{255}, \frac{q_{[23:16]}}{255}\right)$$

**底层硬件陷阱（`RTZ` 舍入效应）**：
- RDNA2 的 `v_cvt_pkrtz_f16_f32` 强制执行 **向零舍入（Round Toward Zero）**，使中间全部 254 个字节值 $b \in [1..254]$ 在乘以 `0x3b808081`（$1/255$）转 FP16 后均比真值略低最多 `0.124` 字节。
- 在真实的 `R8G8B8A8_UNORM` 渲染目标上，ROP 硬件写出时执行**最近整数四舍五入**（$\lfloor x \cdot 255 + 0.5 \rfloor$），因此 **256/256 个字节 100% 比特无损**！这正是 Rockstar 敢于跨越 `ubyte1` 字节边界切分 `q_u[11:8]` 与 `q_v[3:0]` 的底层物理保证（而在任何模拟/兼容层中若误把 `mrt1` 配成 `RGBA16F` 并做截断解码，中间 254 个字节全线减 1，会导致法线出现灾难性条带畸变！）。

### 7.3 双重平方根非线性压缩与「压缩出口承载 32-bit 双索引整数目标」

- **`mrt2` 双端嵌套平方根压缩**：写入端对 $F_0$ 执行 $y = \sqrt{1 - \sqrt{1 - F_0}}$（卷二 Part II ISA 实证 `0x0ce4..0x0db8`；原文所记 `v_sqrt_f32(1 - v_sqrt_f32(x))` 漏掉了内层 `1 -`），同时增强 `0.04` 电介质段与近 `1.0` 金属段的 8-bit `UNORM` 精度；光照消费端无需超越函数，以 $a = y^2,\ F_0 = 1 - (1 - y^2)^2 = a(2 - a)$ 两次乘减还原，零额外带宽获得接近 12-bit 的视觉动态范围（单层 `v_sqrt_f32` 用于 `mrt3.r` 的有符号平方根视差压缩）。
- **`mrt3` 抖动偏置与无损字节 ID**：`x, y` 叠加屏幕空间抖动（`scale = 2/255`, `offset = -1/255`）消除 8-bit 色带，`z, w` 存放两枚无损 8-bit 字节——ISA 实证二者合成 **一个 16-bit 实体/材质覆盖表索引**（`b = idx & 0xFF`，`a = idx >> 8`，直接索引 `stride = 48 B` 实体表；`.r` 为有符号平方根压缩视差/微位移，`.g` 为潮湿度/水洼系数，二者叠加 IGN 抖动），直接驱动后续 184 组 PBR 材质分支与 Material-Tile 分类。
- **非常规整数索引打包**（实测自 `material_pass_replay.md`）：在可见性/材质索引通道中，像素着色器将两枚 16-bit 索引打包为单 32-bit 字 `((word & 0xffff) << 16) | ((row + 1) & 0xffff)` 写入 4 分量整数目标（供下游 6 个 Compute Pass 测试非零后拆分索引 12 字节表与 48 字节表），且同样复用压缩出口管线配置，体现了极致的硬件通道压榨。
- **5 合 1 `CS_DepthProcessing`（卷二 Part II ISA 实证）**：并非 32-bit 深度切片位掩码，而是在一个 Wave64 核内同时完成 ① 半分辨率最大深度导出、② GI 级联体素占据标记、③ 16×16 分块模板分类、④ 极值深度与最近/最远像素坐标的正 FP16 位序打包、⑤ 32×32 粗块潮湿/水洼原子掩码规约，一次读取 G-Buffer 即喂饱下游 5 类消费者。

---

## 8. 非常规深度剖析 #6：30 类 / 184 组微光学 PBR 材质矩阵与 512 字节 11 平面裁剪光源

![图 8 · 四大微光学 PBR 物理光路对比图](./figures/fig08_micro_optics_pbr_4models.svg)

### 8.1 30 种物理光学材质模型与单 Pass 5,800 指令超重型 `TL_PS` 实测

从 `PS_STUDIOSHOT_PBR_MATERIAL_*_LIGHTING` 与 `TL_PS_*` 全库中解出 **30 种独立物理光学材质基类**，与 `LIGHTING_72`、`GLOBAL_GLINTS_27310`、`UNDERWATER`、`WETNESS` 交叉编译为 **184 组高精光照变体**。

反汇编对比 4 组最罕见的微光学延迟光照着色器（均显式编译为 **Wave32**，含 **18 条 `ds_swizzle_b32` 跨通道置换**（ISA 实证：不读写 LDS 存储，原文“18 次 LDS 共享内存操作”系按 `ds_` 前缀误计）与 **60–61 次纹理/Cookie/LUT 采样**）：

| 实测着色器（均 Wave32，18×`ds_swizzle`；语料实测 EXP = 2） | 代码大小 | 总指令 | VALU | 超越函数（`sin/cos/sqrt/exp/log` + `rcp/rsq`） | SMEM | IMG 采样 | 关键光学实现特征 |
|---|---:|---:|---:|---:|---:|---:|---|
| `PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS`（语料 `27310b67`） | 31,692 B（旧 34,804 B） | 5,765（旧 5,836） | 4,436（旧 4,454） | **254**（= 89 次 `sin/cos/sqrt/exp/log` + 165 次 `rcp/rsq`） | 217 | 61 | 解析周期沟槽衍射相位干涉（额外 +41 次三角/超越函数计算光谱色散）+ 全局随机微闪片 |
| `PBR_MATERIAL_BLURTRANSMISSION_GLOBAL_GLINTS` † | 34,792 B | 5,857 | 4,468 | **241** | 224 | 61 | 结合厚度/粗糙度估算与多级高斯模糊背缓冲采样，实现磨砂玻璃与液体的能量守恒模糊透射（**卷三 Part XV ISA 纠偏**：语料同族非 GG 变体 `42ad1e50`（20,756 B / 3,810 条）实为 128×128×8 时空蓝噪声 + 2×2 空间双边几何权重 **Weighted Reservoir Sampling（WRS）** 采样 `R9G9B9E5_SHAREDEXP` 下采样透射辐射度缓存（`t413`）+ `(1 - F_spec_ibl)` 能量守恒合成，并非 Mip 高斯模糊） |
| `PBR_MATERIAL_GLINTS_GLOBAL_GLINTS` † | 33,124 B | 5,469 | 4,204 | **213** | 206 | 61 | 基于足迹（Footprint）的离散随机微面元法线分布采样，使迈阿密沙滩、金属车漆铝粉与沥青晶体在镜头移动时呈现真实物理闪烁 |
| `PBR_MATERIAL_RETROREFLECTION_GLOBAL_GLINTS` † | 32,384 B | 5,402 | 4,136 | **237** | 220 | 60 | 沿入射光向量 $\mathbf{L}$ 附近构造极窄逆向波瓣（反光路牌、警用反光条、人眼/动物视网膜夜间逆反射） |

> 注：† 行为全库扫描旧口径，未进入 132 核语料，无法逐条复核；语料中可复核的同族变体为非 GLOBAL_GLINTS 的 `DIFFRACTION`（20,760 B / 3,806 条）、`IRIDESCENCE`（19,296 B / 3,522 条）、`RETROREFLECTION`（18,952 B / 3,485 条）、`EYE_RETROREFLECTION`（28,736 B / 5,277 条）、`BLURTRANSMISSION`（20,756 B / 3,810 条）与 `CLEARCOAT_ANISOTROPY`（19,956 B / 3,661 条）。

**核心工程亮点**：传统开放世界引擎把所有像素送入同一套通用 Uber PBR 着色器，导致简单混凝土也要背负车漆/皮肤/衍射的分支与寄存器开销；RAGE 9 则通过 **`tiled_lighting` 的 Material Tile 分类（`CS_ResetMaterialTilesIndirectArgs`）+ 8-bit 材质 ID**，把屏幕按 8×8/16×16 分块精确分流到这 30 种特化 `TL_PS` / `PS_STUDIOSHOT` 中——复杂车漆、衍射面料、沙粒闪片与磨砂玻璃享有 5,800 条指令的电影级微光学计算，而普通墙面只需跑极轻量的 `STANDARD` 路径！

### 8.2 450,195 盏世界灯光（含 MLO 共 774,847 盏）与 512 字节 11 平面裁剪光源

- **强度加权世界空间 3D 聚类**：放弃易在远近处分配失衡的纯视锥均匀切分，通过 `CS_ClusterLightsWorldSpaceIntensityBased` + `CS_ComputeDerivedLightClusters` 按灯光物理强度动态加权分簇；并增设 **`CS_DistanceWindowEmissivesCulling`**（远程建筑窗户自发光批量剔除）与 **`CS_HorizonVehicleLightOcclusionCulling`**（地平线级远程车流车灯遮挡剔除），支撑全迈阿密数十万盏动态霓虹与车灯。
- **电影级 512 字节光源结构体（`+0x00 .. +0x1FF`）**：
  - **GPU 侧偏移（`srv reg=414`，`stride = 512`，卷二 Part II ISA 逐偏移实证）**：`+0x00`（12 B）世界位置；`+0x0C` 高 16 位 FP16 衰减/裁剪球半径；`+0x14..+0x18` FP16 主轴方向；`+0x18` 高 16 位标志位（bit 30–31 = 光源几何类型；bit 21 = 仅室外；**bit 24 = 启用光形裁剪平面**；bit 27 = 裁剪体反转）；`+0x1C` 聚光张角；`+0x2C` 高 16 位 FP16 胶囊长度；`+0x44` / `+0x5C` 整形光束径向/轴向包络；
  - **原文 CPU 侧偏移对照（含 16 B 头，位置与标志整体 +0x10）**：`+0x10`（12 B）：世界位置；`+0x20`（u32）：低 9 位指向独立 **Light Profile 光学流明曲线表**（强度 $\le 0$ 硬件快速跳过）；`+0x28`（u32）：标志位（bit 30–31 = 4 种光源几何类型；bit 16 = 阴影开关；**bit 24 = 启用光形裁剪平面**）；`+0x3C`（2×FP16）：点/聚/胶囊/矩形面光源尺寸（对应 GPU 侧 `+0x2C`）；`+0x73`（u8）：每灯连续可调阴影强度——其中 Light Profile、bit 16 阴影开关与 `+0x73` 阴影强度未被语料中的聚类核读取，ISA 层面待证；
  - **GPU 侧 `+0x3C[31:24]` 平面数（0–11）+ `+0x90 .. +0x1EF`（11 × 32 B，ISA 实证）**：每盏灯自带最多 **11 个光源局部 3D 光形裁剪平面（Light-Shaping Planes / 电影摄制组挡光板 Barn Doors）**，支持正向 P-Vertex 与 `flags bit27` 反转挖空（N-Vertex）裁剪，聚类写出端用 `v_alignbyte_b32(..., 3)` 把 248 光源位图左移 1 字节并压入 `[PortalFlag(1b) | NonZeroWordMask(7b)]`，全程**零原子计数器**实现稀疏写入（逐条反编译见卷二 [Part II](./rage9_rdna2_decompilation_atlas.md#L1343-L2414)）！

---

## 9. 非常规深度剖析 #7：SMH 亿级丝级 GPU 毛发、双路径软件细丝光栅化与 3-bit 特征分桶（8 变体）G-Buffer 解析

![图 6 · 为什么 SMH 毛发要用 580 指令 Compute 软件细丝光栅化](./figures/fig06_smh_hair_raster_vs_quad_overdraw.svg)

全游戏 `packs.rpf` + `core_restofworld.rpf` 实测共 **5,751 组 SMH 毛发资产**（20,046 个 LOD，902.46 MB 原始引导缓冲，Class 0 + Class 1 合计 **112,491,621 根发丝散射容量**，覆盖头发、胡须、眉毛、睫毛、体毛与动物皮毛）。

### 9.1 为什么连硬件光栅化都弃用一部分，专门写了 580 指令的 Compute 软件发丝光栅化器？

亚像素宽度的细丝（0.08–0.35 mm）若全部走传统硬件三角形光栅化，会触发现代 GPU 最致命的 **2×2 Pixel Quad Overdraw**：每根宽度仅占 0.3 像素的细丝却必须强制启动整组 2×2 = 4 个像素线程（75% 的 Helper Lanes 算力被白白烧掉），6 万根发丝叠在一起时直接拖垮 ROP！

RAGE 9 的反教科书解法是 **「双路径细丝光栅化 + 3-bit 特征分桶（8 变体）分块延迟 G-Buffer 解析」**：
1. **远中景/极细发丝走 Compute 软件光栅化器（`smh_draw_64` / `smh_draw_128` `CS_VisHair`）**：
   - 逐条反汇编实测 **`smh_draw_64:CS_VisHair_969c6f85`**（580 条完整 RDNA2 指令，3,108 B，Wave64）并非传统 DDA，而是采用 **IGN 亚像素俄罗斯轮盘赌 + 720p 自适应 3× 能量守恒随机膨胀抗锯齿 + 2D 准随机环形扫描**；发 64-bit `image_atomic_umax` 写入 `[depth24 | partIdx13 | segIdx23 | lod3 | isCS1]` 之前先用走 L1 缓存的 `image_load` 做**软件 Early-Z 预读**滤除 95%+ 遮挡层，彻底消除 2×2 Quad Helper Lane 浪费！
2. **特写大屏宽发丝走硬件 Visibility Buffer（`VS_HairStrandGeometry` + `PS_HairStrandVBuffer`）**：仅 69 条指令写入同布局 64-bit V-Buffer（`bit0 = 0`，带 24 B 动态 MRT 导出格式热补丁槽）。
3. **3-bit 屏幕瓦片特征分桶间接 G-Buffer 解析（`hair_resolve:CS_ResolveToGBufferTiled_0 .. 7`，ISA 实证纠偏）**：
   - 经 `Tiled_0`（1,647 insns）vs `Tiled_7`（2,466 insns）逐块指令级 diff 证实：0..7 八档并非采样数或透明深度分级，而是 **3 个正交高阶特性的 3-bit 特征分桶掩码（`0b000..0b111`）**——Bit A = 8×8×8 火焰烧焦 3D 体素三线性采样（焦炭反照率 `0.04`）、Bit B = 投射毛发贴花（沿静止引导丝 `v_med3_f32` 按弧长定位 + 128-bit 贴花位图 + OBB 投影）、Bit C = G-Buffer 软覆盖率 RMW 混合（`alpha = 1/aaBoost`，角蛋白 `F0 = 0.04646096`）；并通过 Duff 2017 ONB + 3-bit 八分象限将切线压缩至 11-bit 与 16-bit 头皮法线共塞 `GBuffer5`（完整逐条伪代码见卷二 [Part III](./rage9_rdna2_decompilation_atlas.md#L2415-L3601)）。
4. **独立镜面反射发丝解析与 GPU 发饰/火焰/剪发耦合**：
   - **`hair_resolve:CS_ResolveToMirrorGBuffer`**（12,928 B，全库扫描值，未进入 132 核语料；原文 `8hair_resolve_` 为笔误）：汽车后视镜与试衣间镜子的反射 G-Buffer 拥有专属发丝解析 Pass。
   - **`smh_accessory`**（8 CS，`CS_GenerateAccessories0/1`）：发夹、发圈、发带直接在 GPU 上附着随动态模拟后的发丝曲线实时运动。
   - **`CS_CalculateFireVolumes`**（648 insns，48 B 六半轴非对称双层火焰椭球生成 8×8×8 局部 3 字节火热/焦黑/灰化体素）+ **`CS_ProjDecalCut`**（1,011 insns，发根贴花直接清零末顶点 `dw3 = 0` 四字节秒剃整丝，中段断发原地坍缩 `[k..N-1]` 零拓扑重排实现实时剪发/伤口断发）+ `CS_CullMaskPass`！

---

## 10. 非常规深度剖析 #8：`Scalarized` vs `Vectorized` RDNA2 双路径投射贴花、GPU 实时堆碎片整理器与流动液体射线轨迹

![图 7 · GPU 无锁堆整理器 DefragHeap 与双端队列贴花调度](./figures/fig07_defrag_heap_and_dual_ended_decal.svg)

这是整套 RAGE 9 引擎中最能体现 **“把 RDNA2 芯片微架构玩出花”** 的三项绝密黑科技。

### 10.1 同一贴花算法编译两套 RDNA2 路径：`Scalarized` vs `Vectorized`

在 `vfx_proj_decal_vbuffer` 中，引擎对投射贴花同时编译了 **`CS_ProjDecalResolve_Scalarized`** 与 **`CS_ProjDecalResolve_Vectorized`**（以及对应的 `ReduceClassification`）。实机反汇编把两者的底层微架构意图暴露得一清二楚：

| 指标（均 Wave64，27×`ds_swizzle_b32` QUAD_PERM 导数守卫，30×IMG） | `CS_ProjDecalResolve_Scalarized` | `CS_ProjDecalResolve_Vectorized` | 微架构差值与本质 |
|---|---:|---:|---|
| 代码大小 / 总指令数 | 13,120 B / 2,529（旧 12,708 B / 2,452） | 13,152 B / 2,540（旧 12,740 B / 2,465） | 逻辑完全对等 |
| **`v_readfirstlane_b32` 标量化提升** | **83 次**（旧 78） | 52 次（旧 51） | **+59.6%**（更激进地将波前一致贴花 ID 提至 SGPR Waterfall 循环） |
| **SALU 标量算术指令** | **515 条**（旧 500） | 429 条（旧 411） | **+20.0%**（充分利用 RDNA2 并行空闲的标量 ALU） |
| **SMEM 标量常量缓存（K-Cache）读取** | **113 次**（旧 100） | 82 次（旧 71） | **+37.8%**（走 16KB 极低延迟标量常量缓存） |
| **BUF 向量缓冲（VMEM）读取** | **50 次**（旧 45） | **80 次**（旧 75） | **暴降 37.5% VMEM 向量内存带宽压力！** |
| **峰值 VGPR** | **72**（`v71`） | 117（`v116`，按 8 对齐分配 120） | `Scalarized` 少用 45 个 VGPR：Wave64 占用率 7 Waves vs 4 Waves（+75%） |

**为什么同时保留两套？**
- 当一个 8×8 屏幕 Tile 内 64 个像素覆盖的贴花集合高度一致时（大面积轮胎印、墙壁涂鸦、地面水渍），`CS_ProjDecalClassify` 将该 Tile 分发给 **`Scalarized`**——通过 `v_readfirstlane_b32` 把贴花投影矩阵与描述符全部搬进标量单元与 K-Cache（标量常量缓存），**节省 37.5% VMEM 读取（50 vs 80 条）**；
- 当一个 Tile 位于枪战密集区（同一 Tile 内交错叠加 15 个碎片化弹孔/血点）时，强行 Waterfall 循环会导致波前串行退化，分类器立即将其分流至 **`Vectorized`**，用全向量 VMEM 并行读取换取最坏情况帧时间稳定！
- **ISA 实证的调度机制（卷二 Part VII）**：两个变体共享同一个单缓冲 **双端 8×8 Tile 队列**（`g_TileQueue`）：`Scalarized` 从队首 `TileQueue[TGID.x]` 正向出队，`Vectorized` 从队尾 `TileQueue[totalTiles - 1 - TGID.x]` 逆向出队，零浪费地消费分类结果；`Scalarized` 峰值 VGPR 仅 72（vs 117），占用率 +75%。

### 10.2 GPU 端实时显存堆碎片整理器（`vfx_triangleClip: CS_DefragHeap_*` 8 个 Pass）

动态弹孔、被击碎的玻璃贴花网格、流动血迹顶点缓冲在长时间游玩中会反复分配与释放变长块，造成严重的 GPU 显存碎片。常规引擎只能在 CPU 端停顿同步或固定环形覆盖（导致旧贴花过早消失）。

RAGE 9 直接在 **GPU Compute Shader 内实现了一套完整的 8 阶段实时显存堆碎片整理器**：
1. `CS_DefragHeap_ResetHeap` -> `CS_DefragHeap_ProcessFreeRequests`（GPU 端批量回收过期贴花块）
2. `CS_DefragHeap_DefragPrepass` -> `CS_DefragHeap_ComputeRelocations`（并行前缀和计算所有存活块的新紧凑偏移）
3. `CS_DefragHeap_RelocateAllocations` -> `CS_DefragHeap_Defrag`（GPU 内部高速显存拷贝搬移顶点/索引数据并原子重写句柄表）
4. `CS_DefragHeap_PostDefrag` -> `CS_DefragHeap_PostAllocateValidation`（更新间接绘制参数与完整性校验）

全程**零 CPU 介入、零跨队列 Stall**，支撑数小时激战后地面弹壳、血迹、轮胎印与破坏痕迹依然稳定留存！

> 注：上列 8 个 Pass 名来自全库模块清单；132 核语料逐条还原了其中 5 个（`DefragPrepass` 106 / `ProcessFreeRequests` 313 / `ComputeRelocations` 565 / `Defrag` 307 / `RelocateAllocations` 153 条指令，见卷二 Part VII：Knuth 双向边界标记堆 + 7-bit ABA 版本号 + 间接句柄表 + LDS 二叉树空闲块合并），`ResetHeap` / `PostDefrag` / `PostAllocateValidation` 未进入语料。

### 10.3 GPU 三角形射线流动液体轨迹与实体焦化 V-Buffer

- **真实流动液体轨迹（`vfx_proj_decal_trail`, 29 CS）**：当角色受伤流血或油箱漏油时，GPU 直接通过 `CS_SpawnLiquidTrail_SampleDecalRaycastPrePass` -> `SampleDecalRaycastTriangleTest_Nodes` 对实际场景三角形发射射线检测重力流淌路径，再用 `CS_BuildProjDecalTrailVertexBufferFromNodes` + `CS_PackProjDecalTrailVertexBuffer` 动态生成紧贴斜坡、台阶与车身曲面的连续液体条带网格！
- **延迟实体焦化 V-Buffer（`firevbuffer`, 8 CS；卷三 Part XI ISA 纠偏）**：火焰不再是廉价的十字交叉公告板，而是拥有独立 `CS_EntityFireClassify`、火焰可见性缓冲与 `BreakableGlassNoCrackFire` / `PropFoliageSkinDeferredFire` / `smh_modify:CS_CalculateFireVolumes` 全材质着火耦合管线。逐条反编译证实 `firevbuffer` 并非黑体体积火焰渲染，而是 **Visibility Buffer 延迟实体焦化/灼烧表面合成**：`CS_EntityFireClassify`（510 条）做 8×8 Tile 标量化分类与双端队列调度，`CS_EntityFireResolve_Scalarized`（2,940 条）以 SMEM 标量化遍历 6 轴非对称四元数火焰椭球链表（复用 48 B 六半轴火焰椭球）、双阶段随机三平面 Hex-Tiling + 64 帧 IGN 抖动，并读写 5-RT G-Buffer 合成焦黑表面。
- **车体椭球实体遮罩金字塔**：`CPS_EntityMask_InstancedVehicleRegionsAsEllipsoids` 将载具车厢/车身近似为实例化椭球体渲染成多级实体遮罩金字塔，再经 `CS_EntityMask_BlurSynthesis_4Channels / 6Channels` 与 `PS_GaussianPyramidSynthesisWithEntityMaskPyramid` 指导景深、车窗折射、高斯模糊与 `TAA2`，杜绝车内挡风玻璃边缘出现前景/背景色彩串扰。

---

## 11. 非常规深度剖析 #9：流体/水体/大气黑科技——GPU 稀疏河流编解码器、半沉水面近平面朝向计数、时间分片云/密度阴影与高度场雷击

![图 9 · 44 B Compute 水面三棱柱与半沉水面遮罩闭环](./figures/fig09_water_44b_prism_and_underwater_mask.svg)

![图 10 · 开放世界两大 GPU 物理仿真：气动风场与蒙皮流动液体](./figures/fig10_wind_aerowakes_and_liquid_trail.svg)

### 11.1 针对迈阿密水网打造的 6 模块水体与流体矩阵

GTA VI 的佛罗里达/迈阿密（Leonida）地形遍布大洋、运河、红树林沼泽、泳池与暴雨积水，因此 RAGE 9 投入了惊人的 **6 套独立水体着色器模块（130+ CS）**：

1. **GPU 稀疏河流流体纹理实时编解码器（`RiverSimPacket`: `CS_WaterTextureCodecGPU_*` 12 CS + `CS_SparseTexture_Encode/Decompress` 22 CS）**：
   - 大世界数以百计平方公里的河流与湿地流体高度/速度场（Float4 / Red / Green）绝大部分区域在任意时刻处于静止或无扰动状态。
   - Rockstar 在 GPU 上手写了极其罕见的 **软件稀疏纹理编解码器**：通过 `CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally`（语料实测 944 B / 167 条 Wave64 指令（旧 88 条为 `code_range` 修正前统计），18×`image_load` + 18×`v_cmp_lt_f32` + 17×`v_lshl_or_b32` 打包 32-texel 位掩码，`v_or3_b32` 块内形态学膨胀）与 `ExtendActivityVerticallyAndClipEdge` 检测活跃流体区，经桶排序（`AccumulateBuckets` -> `ComputeMaxBucket` -> `FilterAgainstMaxBucket`）与行列前缀和扫描（`HorizontalSweep` / `VerticalSweep`）实时压缩存储，渲染采样前再由 `CS_SparseTexture_Decompress_*` 秒级解压，将全图动态河流流体显存压缩一个数量级！
2. **浅水物理波纹与海岸样条约束**：`shallowWaterSim`（13 CS，`CS_SweepX` / `CS_SweepY` 实时求解浅水波动方程，处理泳池/浅滩/水洼涟漪；卷三 Part X ISA 纠偏：二者并非 ADI/Thomas 三对角追赶，而是 1D 维分裂守恒有限体积 **HLL（Harten-Lax-van Leer）Riemann 求解器**（LeVeque 波动传播形式，$g = 9.8\ \text{m/s}^2$，干湿床特征波速 $u \pm 2\sqrt{gh}$、二次底床摩阻与 NaN 自愈））+ `CS_WavePerSplineConstraint_32`（沿海岸线样条曲线约束近岸碎浪方向与衰减）+ `CS_CollisionWithWaterSim`（船体/人物入水物理碰撞生浪与泡沫贴花 `CS_FoamTestDecal`）。
3. **LOD 缝合微几何水块与平静区剔除**：`water_tessellation` + `water_micro_geom_renderer`（`CS_CullWaterPatchesUsingCalmingInfo` 自动跳过风平浪静区域的冗余细分，`CS_GenerateWaterPatches_WithLODStitching` 消除跨 LOD 裂纹，`VS_RasterizeWaterIndirectHW_MeshBased` 硬件间接光栅化；卷三 Part X 实证 `CS_SurfacePrimitivesOptimized` 以 11 层海洋位移栈（含 4 组 Hex-Tiling）与 **30.72 km × 34.82 km** 世界海洋边界（`|x + 4096| / 15360`、`|y| / 17408`）直接生成 **44 B 2.5D 三棱柱图元**（世界平面 + 3 条 XY 半空间边方程 + `+300.0f` 原子 Z 包围盒），与卷二水下遮罩的 44 B FP16 三棱柱求交 100% 闭环）。
4. **半沉入水面的「近平面朝向计数」精确裁水（`water_underwater_mask`, 39 CS）**：
   - 专门攻克相机被波浪拍打、一半在水面上一半在水面下时的经典渲染穿帮：`CS_NearPlane` 结合 `CS_CombineFacingCountWithNearPlaneContribution_{above,below,neither}` 与 `ConstantNearPlaneContribution_{Submerged,NotSubmerged}`，统计近裁剪面与起伏水面的正反面穿越奇偶性，配合 `CS_CompressUnderwaterMask` 生成像素级完美水线遮罩，再由 `water_shading`（`CS_TransmissionVolumetrics_Tiled`）与 `alphaResolve`（`CS_AlphaTransmissionDenoise` / `HistoryResolve`；同模块的 `CS_AlphaOitResolve` 经卷三 Part XIV 实证为 **2-Layer 逐像素 K-Buffer OIT**：64-bit 节点 = 3×FP16 预乘色 + `RGB655` 彩色透射率，Reverse-Z 无分支排序合成）无缝切换水下体积吸收、折射深度估计与焦散渲染。

### 11.2 168 种天气状态、时间分片多散射云、灯光重要性采样 Froxel 雾与 GPU 雷击物理

- **168 种天气 × 8 正交调节轴**：`common.rpf` `CContentsOfWeatherXmlFile` 驱动 9 大 `CLOUDSCAPE_*` 云景族（151 组全标签动态天气 + 17 组独立特殊天气），联动 25 套 72 字段时序表与 **`WindNew`（13 CS，3D 细胞边界重定向风场；卷三 Part XI 实证为相机跟随多级联 3D 欧拉风场：1:4 子级联、Semi-Lagrangian 平流、涡度约束，以及 `CS_ApplyAeroWakesToWindField` 注入的 6 类空气动力学尾流——球/半球爆炸波、样条扫掠椭圆截锥、切向涡环、扩张射流与旋翼下洗/载具尾流）**，同步驱动云层、海浪风区（`ModFetch`）、树木风骨架与暴雨粒子。
- **时间分片云 + 时间分片密度阴影**：
  - `CS_CloudMultiScatteringCache_TimeSliced` 将昂贵的体积云多重散射查表分摊到多帧更新；
  - `CS_DensityShadowMapTimeSlice2x2 / 4x4` + `Checkerboard` + `Blur_H/V` + `Mips` + `Upscale` 为半透明树冠、浓烟与云层生成低开销柔和半透明密度阴影；
- **灯光重要性采样 Froxel 体积雾（`scattering_transmittance_system`, 129 CS —— 全引擎最大单一模块！）**：
  - 针对迈阿密夜景上千盏密集霓虹/车灯导致传统 Froxel 体积雾剧烈闪烁或算力爆炸的难题，RAGE 9 引入 **`CS_GenerateLightImportanceSampleVolume`** + **`CS_GeneratePrecisionVolumeDistanceField`** + **`CS_GatherRaymarchedLocalLightsClassified0/1`**：先在 3D 体素内预建局部灯光重要性分布体积与高精度距离场，仅对贡献显著的局部光做分类步进积分，最终与 `CS_FogVolumeMixer`（局部 `FogVolumeListData` 体积雾体）和 `CS_RayMiss_Volumetrics`（光追射线穿透体积雾吸收！）完美统一。
- **GPU 高度场真实雷击探测**：`CS_Lightning_HeightDetection` -> `CS_Lightning_PointDetection` -> `CS_Lightning_PointSelection` 直接在 GPU 上扫描当前视野地形与摩天楼最高点高度场，物理选择避雷针与高大建筑作为真实雷击落点。

---

## 12. 非常规深度剖析 #10：角色特化（拉伸皱纹/Material-Tile SSS/泪膜标志位）、双轨超分、双边网格曝光与 BCPack 流送

![图 11 · RAGE 9 双轨 GPU 深度学习架构：面部张量引擎与 FSR4_Int8](./figures/fig11_ml_compute_graph_and_fsr4_int8.svg)

![图 12 · 编译器 85× 克隆奇观与 TAA2 视觉感知抗鬼影机制](./figures/fig12_shadows_water_clone_and_taa2.svg)

### 12.1 角色级亚毫米特化管线

1. **肌肉拉伸皱纹与混合形状图输出提取**：`ped_standard_head_cs`（8 CS）不仅跑标准 BlendShapes，还执行 `CS_BlendshapeTranslationsHSSGraphOutputExtract`（348 条，Wave64；卷三 Part XIII/XIV 实证其消费 `compute_graph_ops` 原生 FP16 张量图引擎（`64×64×64` LDS 分块 GEMM + Split-K、SiLU、U8 量化、Top-K）推理输出的 FP16×3 关节/顶点表情位移，即面部 HSS 网络）与 `CS_ResetStretch` -> `CS_AccumStretch` / `CS_AccumStretchMeshlet` -> `CS_FinalizeStretch`，逐顶点/逐 Meshlet 计算表情拉扯导致的皮肤局部面积缩放比，驱动微毛孔拉伸、抬头纹/鱼尾纹动态法线权重与血色变化。
2. **独立泪膜/眼角标志缓冲**：`tiled_lighting` 内惊现 **`CS_ClearEyeCapFlagBuffer`**——专门为角色眼睑交界处的湿润泪膜（`eyecap`）维护独立分块标志缓冲，确保眼角湿润微高光与折射在延迟管线、TAA2 与 SSS 中不被皮肤模糊吞噬！
3. **Material-Tile 时域方差缩减 SSS（`subsurfacescatter`, 14 CS）**：反汇编 `CS_SSSResolveVarianceReduction`（Wave32，6,676 B，1,312 指令，20 次 `image_*` 图像访问，46 次超越运算（30 次 `sqrt/exp/log` 类 + 16 次 `rcp/rsq`），零 LDS 瓶颈；旧值 6,276 B / 1,243 条 / 15 采样为 `code_range` 修正前统计）证实其利用 `CS_SetMaterialTileIndirectArgs` 仅处理皮肤 Tile，结合 `CS_SSSCopyHistory` 历史帧方差缩减实现超干净的大半径皮肤透光散射。

### 12.2 双轨超分辨率（AMD FSR + EntityMask `TAA2` / `DOFAware`）与 VRS

- **自研 `TAA2` 片上 LDS 邻域统计 + 实体遮罩防鬼影**：反汇编 **`TAA2:CS_TAA2_Resolve`**（Wave32，7,296 B，1,252 指令，35 次 `image_*` 图像访问，**35 次 LDS 操作**（含 24× `ds_read2_b32` 等真实 LDS 存取）；旧值 6,892 B / 1,181 条 / 32 采样为 `code_range` 修正前统计）证实其将 8×8 像素块的邻域颜色与速度预加载至片上 LDS 共享内存计算方差包围盒，并结合 `CS_TAA2_EntityMask` 隔离载具/玻璃/快速移动角色，彻底消除传统 TAA 的车尾拖影与树叶鬼影。
- **景深感知双输出时域解析**：`CS_SceneColorTemporalResolveDOFAware` / `DualOutputWithLuma` 让时域累积感知当前像素的弥散圆（CoC），防止焦外散景被错当锯齿钳制；同时为透明物体、水体、不透明层与二阶球谐 `SH2` 提供分通道独立上采样。
- **AMD FidelityFX 4.1.1（`FSR4_Int8`）原生集成**：通过 `amd_fidelityfx_upscaler_xbox.dll`（29 个 `FSPX` RDNA2 Compute Shader，卷三 Part XVI 实测为 INT8 神经超分推理：**27,271 条 `v_dot4_i32_i8` 4-way INT8 点积**，含 89 条被 LLVM 拒识的 `op_sel` 半字交换变体）与主程序 `FSRCreateMasks` 并存，支持主机动态分辨率缩放与高质量空间/时域超分。
- **可变着色率（`VRSImage`）**：由主程序生成屏幕空间 VRS 图像，配合 `CS_DepthPyramid` 与运动矢量在高速运动区和低频暗区自动切换 2×1 / 2×2 粗着色率。

### 12.3 去反照率双边网格曝光、光学辉光与实时烘焙 ACES 色域压缩 3D LUT

- **去反照率双边网格曝光**：`PS_AlbedoFreeLuminanceSourceDownsample` 先从渲染结果中剔除表面反照率（仅保留真实场景照度亮度），再经 `avgLuminanceCompute`（18 CS，加权极值金字塔）与 **`CS_ComputeLuminanceBilateralGrid`** 做空间局部双边网格亮度统计，避免角色走近一面白墙或黑车时画面曝光剧烈抽搐。
- **Karis + TAA 历史 + 光学衍射遮罩 Bloom**：`CS_BloomDownsampleKarisTAAHistory` + `CS_BloomDownsampleKarisWithOpticalMask` + `lens_flares`（15 CS，含非 2 的幂次沿 X 轴 Mip 生成 `CS_GenerateNonPowerOfTwoAlongXMips` 模拟电影变形宽银幕镜头水平拉丝光晕！）。
- **ACES 色域压缩（Gamut Compression）+ 2/3/4 段 2D 贝塞尔 3D LUT 实时烘焙**：
  - `postfx_aces`（10 CS）运行 `CS_BakeACESWithGamutCompressLUT_{Linear,Log,PQ,QuasiLog}Shaper`，针对迈阿密极高饱和度的霓虹灯色域先做物理色域压缩再入 ACES，彻底根治蓝/紫/品红霓虹在传统 ACES 下的色相偏移与过曝发白，并同时适配 SDR（Linear/Log/QuasiLog）与 HDR10（PQ ST.2084）输出。
  - `postfx_lut`（15 CS）支持按时间循环与剧情滤镜用 2/3/4 段 2D 贝塞尔曲线在 GPU 上实时烘焙自定义 3D LUT，最终经 `PS_AIFCompositeWithNoiseAndVignettingAndLUT` 单 Pass 合成。

### 12.4 DirectStorage + 硬件 BCPack（357,115 张纹理）与多快照 Cubemap

- 全游戏 57 个 RDS5 TTPF 纹理池（57.94 GiB）存放 **357,115 张纹理**，全部按 AMD RDNA2/RbPlus 硬件微瓦片（`SW_4KB_S` 与 `SW_64KB_D @ RbPlus`，实测 64KB 4BPP 精确符合 Mesa `GFX10_SW_64K_D_RBPLUS_PATINFO` `(3,-3)` 置换模式）排列，低阶 Mip 打包进紧凑 Mip Tail。
- **51,156 张高清 Top-Mip 纹理**（覆盖 BC1/BC3/BC4/BC5/BC6H/BC7 全 6 种模式）经 Xbox 硬件 **BCPack（rANS 熵编码 + 历史字典块重建）** 压缩，运行时走 `fiDeviceDirectStorage` 直送硬件解压块零 CPU 拷贝落入显存。
- **567 张环境 Cubemap** 采用极具特色的 **1–4 档自包含流送快照布局（`mode 18/20/22/24`）**，每个快照包含完整 6 面 Mip 链，保证镜面与局部环境探针永远瞬间可用、零黑框闪烁。

---

## 13. 实机 17 个代表性 RAGE 9 着色器 RDNA2 指令级性能画像总表

下表全部直接来自 `shaders.rpf` 零售 `FSSM` 容器经 `rdna2_decode` 原生反汇编统计，直观展示 RAGE 9 在 Wave 模式、标量化、FP16、LDS 与硬件光追指令上的精准调控。**审计统一口径**：17 行中 13 行收录于 132 核语料（`isa_dumps/manifest.json`），已按当前 0 坏字 `code_range` 逐条重计（代码大小改为精确字节）；其中 12 行的旧值系 `code_range` 修正前统计，普遍少计约 400 B（≈ `0x190`）序言与 69–84 条指令，`DIFFRACTION_GLOBAL_GLINTS` 行旧值反而偏大（34.8 KB / 5,836），口径差异无法从语料还原。标 † 的 4 行为全库扫描旧口径，未进入语料，保留原值但无法逐条复核。列定义：SALU = 除 SMEM 与 SOPP 控制类外的 `s_*`；VALU = 全部 `v_*`；F16/PK = `*_f16*` + `v_pk_*` + `v_cvt_pk*` + `v_fma_mix*`；SMEM = `s_load*` / `s_buffer_load*` 等标量访存；BUF = `buffer_*` / `tbuffer_*` / `global_*`；IMG = 非 BVH 的 `image_*`（含 `image_atomic_*`）；BVH = `image_bvh*`；LDS = 全部 `ds_*`（标 swz 者为 `ds_swizzle_b32` 跨通道置换，不占 LDS 存储）；RFL = `v_readfirstlane_b32`：

| 官方内部着色器名 | Wave | 代码大小 | 总指令 | SALU | VALU | F16/PK | SMEM | BUF | IMG | BVH | LDS | RFL | 架构角色与亮点 |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| `PS_DeferredTextured` † | 64 | 3.9 KB | 337 | 18 | 137 | **67** | 10 | 0 | 1 | 0 | 0 | 0 | 极致精简 G-Buffer 写入，近半 VALU 为 F16 打包压缩导出（全库样本 `aa739e09`；语料同族 `05defce3` 为 3,612 B / 594 条） |
| `meshlet_culling:CS_BatchCullMeshlets_Prev` | 64 | 10,616 B | 2,111 | 288 | 1,588 | 1 | 58 | 11 | 16 | 0 | 0 | 0 | 两阶段 Hi-Z + 法线锥 Meshlet 剔除，2×`buffer_atomic_add` 紧凑输出 |
| `smh_draw_64:CS_VisHair` | 64 | 3,108 B | **580** | 71 | 420 | 14 | 32 | 3 | 6 | 0 | 0 | 2 | 极速 GPU 软件细丝光栅化器，1×`image_atomic_umax` 写 V-Buffer 避开 Quad Overdraw |
| `hair_resolve:CS_ResolveToGBufferTiled_0` | **32** | 9,000 B | 1,647 | 174 | 1,164 | 23 | 105 | 16 | 21 | 0 | 0 | 4 | 3-bit 特征分桶 `0b000`：无火焰/贴花/软混合的基础变体（低 VGPR 高占用） |
| `hair_resolve:CS_ResolveToGBufferTiled_7` | **32** | 13,368 B | 2,466 | 318 | 1,690 | **74** | 152 | 29 | 32 | 0 | 0 | 17 | 3-bit 特征分桶 `0b111`：火焰体素 + 毛发贴花 + RMW 软覆盖混合全开（深层混合与半精度展开） |
| `subsurfacescatter:CS_SSSResolveVarianceReduction` | **32** | 6,676 B | 1,312 | 188 | 891 | 7 | 53 | 4 | 20 | 0 | 0 | 2 | Material-Tile 间接分发时域方差缩减皮肤次表面散射 |
| `rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver4RPP_Tiled` † | **32** | **137.6 KB** | **26,376** | 6,021 | 15,327 | 18 | 762 | 469 | 162 | **36** | **144** | **556** | 超级内联阴影追踪核：36×32-bit BVH + 全展开透明测试，彻底替代 AnyHit（语料同族 `OneOver8RPP` 为 78,196 B / 14,341 条 / 12×BVH / 48×LDS / 188×RFL） |
| `sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed` | **32** | 25,684 B | 5,016 | 811 | 3,051 | 4 | 121 | 192 | 15 | **3** | 15 | 51 | 64-bit 内联光追反射 + LDS 方向重排 + 写 V-Buffer（另含 4,608 B 旋转矩阵 LUT 常量池） |
| `billboard_nobump:CS_RaytracingResolve` † | **32** | **84.9 KB** | **15,496** | 2,250 | 10,189 | **370** | **1,021** | 176 | 162 | 0 | 0 | 86 | 按材质独立编译的 V-Buffer 光追延迟着色核（零 ClosestHit 发散） |
| `indirect_diffuse_lighting:CS_DeferredGather_Shared_Wave32` | **32** | 8,072 B | 1,565 | 369 | 919 | 3 | 47 | 17 | 4 | **2** | 8 | 25 | 32-bit 紧凑内联 BVH 漫反射 GI 延迟收集 |
| `indirect_diffuse_lighting:CS_ScreenProbes_TemporalResolve_ReflectiveCaustics` | **32** | 7,652 B | 1,414 | 150 | 1,005 | 0 | 80 | 0 | **53** | 0 | 0 | 3 | 屏幕空间探针时域解析与实时反射焦散保留 |
| `TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS` | **32** | 31,692 B | 5,765 | 589 | 4,436 | 44 | 217 | 13 | 61 | 0 | 18 swz | 8 | 波动光学衍射 + 随机微表面闪片重型延迟光照（254 次超越运算 = 89 + 165 `rcp/rsq`；EXP = 2） |
| `TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION_GLOBAL_GLINTS` † | **32** | 34.8 KB | 5,857 | 591 | 4,468 | 59 | 224 | 16 | 61 | 0 | 18 | — | 磨砂玻璃/液体透射 + 微表面闪片延迟光照（卷三纠偏：WRS 采样 `R9G9B9E5` 透射缓存，非 Mip 高斯模糊） |
| `vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Scalarized` | 64 | 13,120 B | 2,529 | **515** | 1,357 | 38 | **113** | **50** | 30 | 0 | 27 swz | **83** | 标量化贴花路径：K-Cache 直读削减 37.5% VMEM 缓冲读取，峰值 VGPR 72 |
| `vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Vectorized` | 64 | 13,152 B | 2,540 | 429 | 1,387 | 38 | 82 | **80** | 30 | 0 | 27 swz | 52 | 向量化贴花路径：应对高频碎片化贴花 Tile 避免 Waterfall 串行化，峰值 VGPR 117 |
| `RiverSimPacket:CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally` | 64 | 944 B | **167** | 42 | 81 | 0 | 4 | 0 | 19 | 0 | 0 | 0 | 极速 GPU 稀疏河流纹理活跃位图横向压缩器 |
| `TAA2:CS_TAA2_Resolve` | **32** | 7,296 B | 1,252 | 96 | 959 | 0 | 45 | 0 | 35 | 0 | **35** | 0 | 片上 LDS 邻域色彩钳制 + 实体遮罩防鬼影自研 TAA2 |

> 表注：13 行语料核的旧版（`code_range` 修正前）代码大小 / 总指令依次为 10.2 KB / 2,028、2.7 KB / 505、8.6 KB / 1,563、13.0 KB / 2,382、6.3 KB / 1,243、25.3 KB / 4,935、7.7 KB / 1,491、7.3 KB / 1,338、34.8 KB / 5,836、12.7 KB / 2,452、12.7 KB / 2,465、0.5 KB / 88、6.9 KB / 1,181；若引用旧值请注明口径。除 `DIFFRACTION_GLOBAL_GLINTS` 行（旧 60 → 现 44）外，F16/PK 列在两种口径下完全一致，其余差异集中在 SALU / SMEM / VALU 序言指令上。

---

## 14. 总结与行业横向对标

将 RAGE 9 置于当今顶级次世代引擎（Unreal Engine 5 Lumen/Nanite、Decima、Frostbite、Snowdrop）的横向坐标系中，其最鲜明的特质是 **“拒绝黑盒抽象、围绕 RDNA2 硅片极限手写全套软件调度层”**：
- **相比 UE5 Nanite**：RAGE 9 没有走纯全场景软件光栅微多边形，而是选择了 **Two-Pass Compute Meshlet 剔除 + 10,726 条原生 Mesh Shader 管线 + MSTS 曲面细分融合 + 仅对亚像素细丝毛发（SMH）使用 580 指令软件光栅器**——在保留完整开放世界动态形变（载具损毁、角色 BlendShape、树木风场）与硬件光栅高速率的同时，精准用软件光栅补齐了硬件最弱的毛发短板。
- **相比标准 DXR 引擎**：RAGE 9 几乎将全部光追彻底脱离 `DispatchRays` SBT，用 **121 GiB 离线脱水 BVH4（负偏移父表）+ GPU 重水化 + 32/64-bit 内联 `image_bvh*` + Ray/Shader Binning + 材质专属 `CS_RaytracingResolve` + 137.6 KB 超级内联透明阴影核（全库旧口径；语料同族 `OneOver8RPP` 为 78,196 B / 14,341 条）** 走出了一条独步业界的主机级高帧率全场景光追路线。
- **面向开放世界长时运行的极致工程韧性**：从 **GPU 端实时堆碎片整理器 `DefragHeap`**、**`Scalarized/Vectorized` 双路径贴花**、**`RiverSimPacket` GPU 稀疏流体编解码器**、**半沉水面近平面朝向计数**、**512 B 11 平面裁剪光源** 到 **ACES 色域压缩 & 2D 贝塞尔 LUT**，每一个看似偏门的“非常规”系统，背后都精准对应着开放世界大城市场景的某一个具体带宽、精度或视觉痛点。

---

## 15. 全方向 54 枚核心着色器逐条 RDNA2 汇编反编译与实机纠偏总索引（卷二直达）

为了将上述架构结论下钻至**每一条 `gfx1013` 汇编指令、每一个 Root Signature 槽位与每一个 IEEE-754 精确浮点常数**，已对 `shaders.rpf` 全管线 8 大方向共 **54 枚零售核心着色器（76,657 条原生指令、412,316 字节机器码、4,864 字节嵌入式常量池、0 个解码错误字）** 完成全量逐条反编译与伪代码还原，完整收录于配套卷二：

- **卷二全本**：[rage9_rdna2_decompilation_atlas.md](./rage9_rdna2_decompilation_atlas.md)（11,006 行 / 808 KB，全篇带 `[0xXXXX..0xYYYY]` PC 偏移溯源）

| 卷二分部 | 覆盖着色器与指令规模 | 逐条 RDNA2 反编译实测核心成果与重大发现 | 直达行号链接 |
|---|---|---|---|
| **Part I · 几何/Hi-Z/MSTS** | 5 核 / 4,134 指令 | 0 B LDS 全寄存器 4 级 Hi-Z（`ds_swizzle_b32` + `v_readlane 32`）；18-bit (`6+6+6`, `2/63`) Meshlet 法线锥与 32 m 整数扇区；512 KB+ `MSTS_TessLUT` + 3 档动态分桶 + 10 控制点 PN-Triangles + NGG `0x80000000` Null-Prim | [Part I](./rage9_rdna2_decompilation_atlas.md#L114-L1342) |
| **Part II · G-Buffer/光源聚类** | 5 核 / 4,391 指令 | `HW_REG_MODE` RTZ=3、24-bit 无分支八面体法线、`sqrt(1-sqrt(1-F0))` 3.6× 精度提升、`2.879521 = 1/(2cos80°)`；5 合 1 `CS_DepthProcessing`（正 FP16 位序打包 Min/Max+坐标）；512 B 光源 `+0x90..+0x1EF` 11 裁剪平面与 `v_alignbyte_b32` 零原子稀疏写入 | [Part II](./rage9_rdna2_decompilation_atlas.md#L1343-L2414) |
| **Part III · SMH GPU 毛发** | 6 核 / 6,421 指令 | 64-bit Hair V-Buffer 统一位域；`CS_VisHair` IGN 俄罗斯轮盘赌 + L1 软件 Early-Z + 能量守恒膨胀；`Tiled_0..7` 证实为 3-bit 特性分桶掩码（火焰体素/贴花/RMW 软混合）；48 B 六半轴火焰椭球与 4 字节秒剃/原地坍缩断发 | [Part III](./rage9_rdna2_decompilation_atlas.md#L2415-L3601) |
| **Part IV · 纯内联光追 & BVH** | 7 核 / 23,833 指令 | 32-bit 包栈 + 8-entry BLAS 环形栈 + 父指针无栈回溯 vs 64-bit 16-entry 单栈；SDWA `sext(WORD_1)` 符号位剔除；**4,608 B 常量池解码为双份 64×3×3 (22.5°) 正交旋转矩阵 LUT**；14,341 指令太阳阴影核免 IB 2×4 平面投影 `d16` 树叶 Alpha-Test；`0x1fbd1df5` 轮胎柱面接地形变 | [Part IV](./rage9_rdna2_decompilation_atlas.md#L3602-L5185) |
| **Part V · 四级混合 GI** | 6 核 / 7,558 指令 | `InsideGeometryCheck` 背面命中 >6.25% / 次级 >50% 原子字判定；`PropagateProbeShadingSignal` 检出边界谓词逻辑异常；混合 2 KB LDS 栈 Gather；`ReflectiveCaustics` 5.73° 视差清零 + 非零抽头重归一化；`CS_FinalGather` 3 轮蓄水池 + 4 位正交开关逐位解码 | [Part V](./rage9_rdna2_decompilation_atlas.md#L5186-L6226) |
| **Part VI · 微光学 PBR/SSS/唇** | 6 核 / 18,374 指令 | 夫琅禾费 13 级次 `sinc^2` 衍射 + 7-高斯 CIE XYZ；Belcour & Barla (2017) 薄膜虹彩；`n=1.5` 玻璃微珠逆反射 + 载具车灯虚拟光源；Deliot & Belcour (2023) 无 LUT Probit + Quad-DPP 三平面闪片；零 `exp` Cardano SSS + `R10G10B10_FLOAT_U2`；`CS_ComputeStickyLips` 奇偶中值与 0.6/-0.4 非对称拉合 | [Part VI](./rage9_rdna2_decompilation_atlas.md#L6227-L7577) |
| **Part VII · 贴花 & DefragHeap** | 7 核 / 6,513 指令 | Knuth 双向边界标记无锁 GPU 堆（魔数 `0xF0070000` / `0x010CA7E0`、7-bit ABA、Footer 无锁切分、1024 线程 $O(\log_2 N)$ LDS 二叉树合并）；双端 8×8 Tile 队列贴花（`Scalarized` 降 VGPR 117->72、占用率 +75%，并检出编译器 256-bit `T#` PHI 溢出 Waterfall） | [Part VII](./rage9_rdna2_decompilation_atlas.md#L7578-L9274) |
| **Part VIII · 水体/大气/后处理** | 12 核 / 5,433 指令 | `[X:10\|Y:10\|Val:12]` 稀疏河流池与双层反量化 4×4 三次样条；44 B FP16 三棱柱 IEEE-754 符号位 AND 求交半沉水遮罩；Froxel 1 Hero + 4 CDF 光源采样；16+16 定点（×512）无争用双边曝光；TAA2 H-K 感知亮度 $L^{**}$ + EntityMask `(mask&23)==16`；ACES 1.3 + 自研 BT.2100 ICtCp 感知色度窗口增强 | [Part VIII](./rage9_rdna2_decompilation_atlas.md#L9275-L11006) |

---

## 16. 卷三全盲区补全与主机暗物质全栈反编译索引（Part IX – XVI 直达）

为将全引擎渲染与 GPU 仿真覆盖度推至 **95%+ 穷尽级深广度**，第二期续编新增 **8 大高价值方向、78 枚零售核心着色器（68 枚自 `shaders.rpf` + 10 枚直切自 `game_scarlett_master.exe`，计 120,499 条原生 `gfx1013` 指令、1,988 字节常量池、0 坏字）** 及主机底层暗物质全栈协议对账，与卷二合体总规模达 **132 枚着色器 / 197,156 条指令 / 0 坏字**：

- **卷三全本**：[rage9_rdna2_decompilation_atlas_vol3.md](./rage9_rdna2_decompilation_atlas_vol3.md)（9,668 行 / 727 KB）

| 卷三分部 | 覆盖着色器与指令规模 | 逐条 RDNA2 反编译实测核心成果与重大发现 | 直达行号链接 |
|---|---|---|---|
| **Part IX · 体积云 & 局域光散射** | 7 核 / 12,696 指令 | 588 B 三段常量池全破译；Mie 宝光 (`[0°,20°]`) / 云虹 (`[30°,60°]`) 2D LUT + 16 源云内闪电；3 参数分段线性云密度阴影；聚光灯双不连续区间局域光步进 + Girard 立体角 + 移动光体积运动矢量；热浪世界锁球面角折射反向修正 TAA 速度 | [Part IX](./rage9_rdna2_decompilation_atlas_vol3.md#L125-L947) |
| **Part X · 浅水 HLL & 44B 水面图元** | 11 核 / 10,092 指令 | 纠偏 `CS_SweepX/Y` 为 1D 守恒有限体积 HLL Riemann（LeVeque 涨落形式，`g=9.8`）+ Müller 深水 CFL 钳位；`CS_SurfacePrimitivesOptimized` 11 层海洋位移栈（4 组 Hex-Tiling + **30.72 km × 34.82 km** 世界边界）直出 **44 B 2.5D 三棱柱** 与卷二水下遮罩 100% 闭环 | [Part X](./rage9_rdna2_decompilation_atlas_vol3.md#L948-L2282) |
| **Part XI · 风场/液体轨迹/灼烧** | 10 核 / 14,965 指令 | `WindNew` 多级联 3D 风场 + 涡度约束 + **6 类空气动力学尾流**（796 B 含旋翼 $1-r^3$ 翼尖涡环）；纠偏 `firevbuffer` 为延迟实体焦化 V-Buffer（复用 48 B 六轴火焰椭球 + 随机三平面 Hex-Tiling）；8 骨骼蒙皮身体流动血迹（$g=9.80665$ + 3×3 伴随求逆 + 入水 2× 冲刷 + 对接 `DefragHeap` + LDS 双调排序） | [Part XI](./rage9_rdna2_decompilation_atlas_vol3.md#L2283-L4197) |
| **Part XII · 阴影/水面降噪/探针巨核** | 8 核 / 51,088 指令 | 破案 78.3 KB `CS_TemporalResolve2_Water` **90.5% 代码系编译器 85 份 4 叉树尾部克隆**（真实核心为波面法线感知最佳反射搜索）；纠偏 `CS_ShadowRenderTiledCascades` 为延迟阴影接收核（12-Tap 同心环 PCSS）；发丝双抖动 6 步屏幕阴影；32-bit Signed-RGBE；95.6 KB `CS_Primary_Shade` 消费卷二 6 B Surfel | [Part XII](./rage9_rdna2_decompilation_atlas_vol3.md#L4198-L5337) |
| **Part XIII · 毛发动力学 & 面部 HSS** | 11 核 / 9,394 指令 | 零 LDS 单波 Wave32 `v_readlane` DFTL 发丝求解器 + 水/气双流体 XPBD 与 6 类 CCD 碰撞体；`smh_gen_16` 512 B `64×float2` 表 + 并行输运双四元数蒙皮 (DQ-PTS)；O(1) 无邻接表面部动态法线重构；单原子 16-bit 面积应变皱纹累加；HSS 表情张量提取 | [Part XIII](./rage9_rdna2_decompilation_atlas_vol3.md#L5338-L6155) |
| **Part XIV · OIT/景深 & GPU 深度学习** | 16 核 / 6,833 指令 | **实锤 `compute_graph_ops` 为 RAGE 9 原生 GPU FP16 深度学习张量引擎**（`64×64×64` 16 KB LDS 分块 GEMM + Split-K + `-10.0h` SiLU + 原地 U8 量化 + Tie-Breaking Top-K）；2-Layer `RGB655` 彩色透射 OIT + 6-Mip SPD 折射预滤波；DOFAware 双矩防污染时域解析；436 B 49-Tap 变形散景核；四叉树镜头光晕 | [Part XIV](./rage9_rdna2_decompilation_atlas_vol3.md#L6156-L7968) |
| **Part XV · 眼球 PBR & 原生 MS/MSNC** | 5 核 / 15,295 指令 | 揭秘 128T 原生 Mesh Shader 零 LDS 零三角形剔除模型（`MS_` `cb500 bit28` Bindless 间接表 vs `MSNC_` No-Cull 镜像直通 + LBS/DQS 双模蒙皮 + ID 59 第一人称隐头）；5 重眼球照膜（Tapetum Lucidum）物种光谱 LUT 逆反射 + 泪膜干涉；纠偏 `BLURTRANSMISSION` 为 WRS 透射缓存采样；双 IOR 清漆各向异性 | [Part XV](./rage9_rdna2_decompilation_atlas_vol3.md#L7969-L8902) |
| **Part XVI · 主机侧暗物质全栈闭环** | 10 EXE 核 + 主机栈 | EXE 10 核定性为拉取式平直纯色/着色器清除管线；**AMD FidelityFX 4.1.1 (`FSR4_Int8`)** 29 核 / 27,271 条 INT8 点积与 89 条零周期半字交换 `v_dot4_i32_i8`；`D3D12X` Slot 71-74 无 Fence 多队列同步；硬件 `BCPack` 12/16 通道 rANS + 256 块历史字典；121 GiB BVH4 与卷二 `sr_tracing` 4,608 B 旋转 LUT & 负偏移父指针逐比特闭环 | [Part XVI](./rage9_rdna2_decompilation_atlas_vol3.md#L8903-L9668) |
