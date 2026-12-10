# GTA VI（RAGE 9）渲染管线 24 图速读指南

> [!NOTE]
> **阅读建议**：本页收录全仓库 **24 张低文字高清矢量原理图**（全部同步嵌入对应章节正文），分 **Part A（12 张全局主干原理图）** 与 **Part B（12 张章节底层机理图）**。每张图下方仅附一句大白话总结与直达反编译章节的精准锚点链接，帮助你在几分钟内建立完整直觉。

---

## Part A · 12 张核心全景原理图

### 1. 一帧是如何双轨并行跑完的？
![图 1 · RAGE 9 一帧双轨异步渲染全景](./figures/fig01_frame_pipeline_overview.svg)
- **一句话看懂**：Async Compute 与 Direct Graphics 双轨并行，靠 Xbox `D3D12X` 管线底部无 Fence 同步（Slot 71-74）无缝重叠执行。
- **深入阅读**：[卷一 §1](./rage9_rendering_pipeline_report.md#1-总体架构官方-686-模块谱系与全帧管线流程图) · [卷三 Part XVI（D3D12X）](./rage9_rdna2_decompilation_atlas_vol3.md#L8927-L9696)

### 2. 为什么抛弃 Amplification Shader？16 B Meshlet 里装了什么？
![图 2 · 零 Amplification Shader 几何管线与 16 B Meshlet 布局](./figures/fig02_meshlet_cull_and_16b_packing.svg)
- **一句话看懂**：用独立 Compute 两阶段 Hi-Z 先完成剔除，把 128 线程 Mesh Shader 做到零 LDS、零剔除满速光栅；16 B 内嵌 FP16 半径、变步长球心与 18-bit 法线锥。
- **深入阅读**：[卷二 Part I（几何剔除）](./rage9_rdna2_decompilation_atlas.md#L114-L1346) · [卷三 Part XV（原生 MS/MSNC）](./rage9_rdna2_decompilation_atlas_vol3.md#L7989-L8926)

### 3. 6-Surface G-Buffer 如何省带宽又保住皮肤/金属精度？
![图 3 · 6-Surface G-Buffer 位布局与双开方 F0 精度曲线](./figures/fig03_gbuffer_6mrt_and_rtz_curve.svg)
- **一句话看懂**：全量 FP16 压缩导出，24-bit 八面体法线塞入 `MRT1.gba`；`MRT2` 双开方公式把电介质 `F0=0.04` 处的 8-bit 精度拉高 **3.6 倍** 且零超越函数还原。
- **深入阅读**：[卷二 Part II（G-Buffer 打包）](./rage9_rdna2_decompilation_atlas.md#L1347-L2422)

### 4. 121 GiB 离线 BVH4 怎么塞进主机？内联光追栈满了怎么办？
![图 4 · 离线 BVH4 负偏移父指针与 2 KB 混合 LDS 栈闭环](./figures/fig04_inline_rt_lds_stack_and_bvh4.svg)
- **一句话看懂**：磁盘零存父指针省 4.27 GB，加载时由 GPU 52 CS 重水化；追踪平时走片上 2 KB 极速短栈，溢空则顺负偏移父指针无栈回溯。
- **深入阅读**：[卷二 Part IV（内联光追）](./rage9_rdna2_decompilation_atlas.md#L3614-L5201) · [卷三 Part XVI（BVH4 重水化）](./rage9_rdna2_decompilation_atlas_vol3.md#L8927-L9696)

### 5. 四级混合全局光照（GI）怎么防穿墙漏光又留住焦散？
![图 5 · 四级混合全局光照（GI）空间层级与防穿墙机制](./figures/fig05_hybrid_gi_4tier_probes.svg)
- **一句话看懂**：屏幕探针（非零抽头保留反射焦散）-> 世界探针（背面命中 >6.25% 自动拉黑防漏光）-> 粗体素 -> 天空球四级接力。
- **深入阅读**：[卷二 Part V（四级混合 GI）](./rage9_rdna2_decompilation_atlas.md#L5202-L6246)

### 6. 为什么几万根发丝要绕开硬件光栅，手写 580 指令软件光栅？
![图 6 · 为什么 SMH 毛发要用 580 指令 Compute 软件细丝光栅化](./figures/fig06_smh_hair_raster_vs_quad_overdraw.svg)
- **一句话看懂**：0.3 px 细丝走硬件会强行唤醒 2×2 Quad（75% Helper Lane 浪费）；`CS_VisHair` 点对点光栅 + L1 Early-Z 挡掉 95% 原子写 + 单条 64-bit 原子最大值写 V-Buffer。
- **深入阅读**：[卷二 Part III（SMH 软件光栅）](./rage9_rdna2_decompilation_atlas.md#L2423-L3613)

### 7. 显存碎片怎么在 GPU 原位整理？贴花为何走双端队列？
![图 7 · GPU 无锁堆整理器 DefragHeap 与双端队列贴花调度](./figures/fig07_defrag_heap_and_dual_ended_decal.svg)
- **一句话看懂**：5-Pass `DefragHeap` 用 Footer CAS 左切分 + 1024T 二叉树合并零 CPU 停顿；贴花队列队头走 Scalarized（VGPR 117->72、并发 +75%），队尾走 Vectorized 防边缘发散卡顿。
- **深入阅读**：[卷二 Part VII（贴花与 DefragHeap）](./rage9_rdna2_decompilation_atlas.md#L7602-L9300)

### 8. 四大微光学 PBR（衍射 / 虹彩 / 眼球照膜 / 闪片）光路区别在哪？
![图 8 · 四大微光学 PBR 物理光路对比图](./figures/fig08_micro_optics_pbr_4models.svg)
- **一句话看懂**：光栅 13 级次 `sinc^2` 彩虹分光、薄膜双界面光程干涉、眼球角膜进/眼底照膜原路返回车灯逆反射、2×2 Quad 分摊无 LUT 随机闪片。
- **深入阅读**：[卷二 Part VI（微光学 PBR）](./rage9_rdna2_decompilation_atlas.md#L6247-L7601) · [卷三 Part XV（眼球照膜 PBR）](./rage9_rdna2_decompilation_atlas_vol3.md#L7989-L8926)

### 9. 相机半沉水下时，波浪水线怎么做到零锯齿无接缝？
![图 9 · 44 B Compute 水面三棱柱与半沉水面遮罩闭环](./figures/fig09_water_44b_prism_and_underwater_mask.svg)
- **一句话看懂**：海洋 11 层位移直出 44 B 三棱柱；屏幕 16×16 分三桶，只对跨水线红块做符号位按位 AND 逐像素精确求交，记 `128`（水上）/ `129`（水下）。
- **深入阅读**：[卷二 Part VIII（水下遮罩）](./rage9_rdna2_decompilation_atlas.md#L9301-L11036) · [卷三 Part X（44 B 水面图元）](./rage9_rdna2_decompilation_atlas_vol3.md#L950-L2288)

### 10. 气动风场与角色身上的流动血迹如何在 GPU 上实时仿真？
![图 10 · 开放世界两大 GPU 物理仿真：气动风场与蒙皮流动液体](./figures/fig10_wind_aerowakes_and_liquid_trail.svg)
- **一句话看懂**：3 级联风场耦合旋翼 $1-r^3$ 涡环并用 4×4×4 向上反馈；蒙皮身体血迹按重力投影滑落后用 3×3 伴随逆矩阵回写局部空间，入水冲刷直接 ×2。
- **深入阅读**：[卷三 Part XI（风场与流动液体）](./rage9_rdna2_decompilation_atlas_vol3.md#L2289-L4207)

### 11. GTA VI 在 GPU 里藏了哪两套 AI 深度学习引擎？
![图 11 · RAGE 9 双轨 GPU 深度学习架构：面部张量引擎与 FSR4_Int8](./figures/fig11_ml_compute_graph_and_fsr4_int8.svg)
- **一句话看懂**：引擎自研 65 算子 FP16 张量图（`64×64×64` GEMM + SiLU）驱动实时面部 HSS；AMD FidelityFX 4.1.1（`FSR4_Int8`）用 27,271 条 INT8 点积跑 7 个神经超分 Pass。
- **深入阅读**：[卷三 Part XIV（GPU 张量引擎）](./rage9_rdna2_decompilation_atlas_vol3.md#L6172-L7988) · [卷三 Part XVI（FSR4_Int8）](./rage9_rdna2_decompilation_atlas_vol3.md#L8927-L9696)

### 12. 78.3 KB 水面降噪为何暴涨？TAA2 怎么保细线又杀鬼影？
![图 12 · 编译器 85× 克隆奇观与 TAA2 视觉感知抗鬼影机制](./figures/fig12_shadows_water_clone_and_taa2.svg)
- **一句话看懂**：78.3 KB 核 90.5% 代码系编译器对补洞 `break` 循环做出的 85 份 4 叉克隆；TAA2 用 CIELAB 感知亮度保细线，EntityMask 命中动态物体将视差阈值从 `5.0 px` 压死到 `0.1 px`。
- **深入阅读**：[卷二 Part VIII（TAA2）](./rage9_rdna2_decompilation_atlas.md#L9301-L11036) · [卷三 Part XII（78 KB 克隆破案）](./rage9_rdna2_decompilation_atlas_vol3.md#L4208-L5351)

---

## Part B · 12 张章节深入机理图（逐章对照）

### 13. 零 LDS 四级 Hi-Z 蝶形规约 & MSTS 10 控制点 PN-Triangles
![图 13 · 零 LDS 四级 Hi-Z 规约与 MSTS 曲面细分原理](./figures/fig13_hiz_swizzle_and_msts_pntri.svg)
- **一句话看懂**：单个 Wave64 纯靠 5 级 `ds_swizzle` + 1 次 `v_readlane(32)` 零 LDS 一次性吐出 4 级 Hi-Z；MSTS 查 512 KB 拓扑表用 10 控制点把平面三角形弯成光滑曲面。
- **深入阅读**：[卷二 Part I](./rage9_rdna2_decompilation_atlas.md#L114-L1346) · [dir01_geometry.md](./sections/dir01_geometry.md)

### 14. 512 B 光源 11 个裁剪平面 & 零原子稀疏 3D 聚类写入
![图 14 · 512 B 光源 11 平面裁剪与零原子稀疏聚类](./figures/fig14_light_512b_11planes_and_cluster.svg)
- **一句话看懂**：每盏灯自带最多 11 个自由裁剪平面（支持 `bit27` 反转挖空）免阴影贴图雕光束；聚类写出用 `v_alignbyte` 打包 7-bit 非零字掩码，全程 0 次全局原子写。
- **深入阅读**：[卷二 Part II](./rage9_rdna2_decompilation_atlas.md#L1347-L2422) · [dir02_gbuffer_lights.md](./sections/dir02_gbuffer_lights.md)

### 15. SMH 3-bit 特征分桶真相 & 零拓扑原地断发/剃发
![图 15 · SMH 毛发 3-bit 特征分桶与零拓扑原地断发机制](./figures/fig15_smh_3bit_bins_and_decal_cut.svg)
- **一句话看懂**：`Tiled_0..7` 并非 8 级画质而是「火焰/贴花/软混」3 个开关的 8 种组合；发丝烧断或伤疤剃发直接原地覆写坐标或末顶点清零，一字节不改索引缓冲。
- **深入阅读**：[卷二 Part III](./rage9_rdna2_decompilation_atlas.md#L2423-L3613) · [dir03_smh_hair.md](./sections/dir03_smh_hair.md)

### 16. 内联光追分桶管线 & 跨卷实证 6 字节命中 Surfel
![图 16 · 内联光追分桶管线与 6 字节紧凑 Surfel 位布局](./figures/fig16_rt_vbuffer_binning_and_6b_surfel.svg)
- **一句话看懂**：光线按方向重排 -> 写轻量 V-Buffer -> 按材质 ID 分桶独立着色消除发散；命中表面压成 6 字节（反照率/法线/自发光 + 13-bit 房间号）交由探针着光核消费。
- **深入阅读**：[卷二 Part IV](./rage9_rdna2_decompilation_atlas.md#L3614-L5201) · [卷三 Part XII](./rage9_rdna2_decompilation_atlas_vol3.md#L4208-L5351)

### 17. FinalGather 3 轮蓄水池采样 & 16 变体 4 位正交开关
![图 17 · FinalGather 加权蓄水池采样与 16 变体开关解码](./figures/fig17_gi_finalgather_reservoir_4bits.svg)
- **一句话看懂**：3 轮加权蓄水池仅挑 4 个最强探针评估 56 B FP16 球谐；4 位开关分别控制 SSS 背光、Bent Normal/镜面 AO、4-Tap 低分 GI 上采样与半分辨高度修正。
- **深入阅读**：[卷二 Part V](./rage9_rdna2_decompilation_atlas.md#L5202-L6246) · [dir05_hybrid_gi.md](./sections/dir05_hybrid_gi.md)

### 18. 零 exp Cardano 皮肤次表面散射 & 上下唇非对称黏滞拉合
![图 18 · 零 exp Cardano 皮肤次表面散射与粘连嘴唇形变](./figures/fig18_cardano_sss_and_sticky_lips.svg)
- **一句话看懂**：皮肤 SSS 用解析三次方根逆 CDF 零 `exp` 做 RGB 不同深度穿透采样；说话时嘴唇距离小于阈值即按下唇 `+0.6` / 上唇 `-0.4` 黏连拉丝并平滑拉断。
- **深入阅读**：[卷二 Part VI](./rage9_rdna2_decompilation_atlas.md#L6247-L7601) · [dir06_pbr_sss_face.md](./sections/dir06_pbr_sss_face.md)

### 19. 体积云 Mie 宝光/云虹 LUT & 聚光灯双区间体积步进
![图 19 · 体积云物理散射 LUT 与聚光灯双区间体积步进](./figures/fig19_clouds_mie_glory_and_dsm.svg)
- **一句话看懂**：体积云查真实物理 Mie 宝光 (`0–20°`) 与云虹 (`30–60°`) 2D 表，密度阴影 4 条指令解析解码；聚光灯因射线可穿过双不连续亮区，把体积步进核拆成同构双半区。
- **深入阅读**：[卷三 Part IX](./rage9_rdna2_decompilation_atlas_vol3.md#L125-L949) · [dir09_clouds_volumetrics.md](./sections/dir09_clouds_volumetrics.md)

### 20. 浅水 1D HLL 黎曼求解器 & 海洋 4 组 Hex-Tiling 消平铺
![图 20 · 浅水 HLL 黎曼求解器与海洋 Hex-Tiling 消平铺](./figures/fig20_shallow_water_hll_and_hex_tiling.svg)
- **一句话看懂**：浅水网格用 1D 维分裂 HLL 黎曼左右波速（$u\pm 2\sqrt{gh}$）处理干湿床冲击波；远海用等边三角晶格哈希随机平移加 `bary^71` 权重，彻底抹掉高空海浪重复感。
- **深入阅读**：[卷三 Part X](./rage9_rdna2_decompilation_atlas_vol3.md#L950-L2288) · [dir10_water_sim_microgeom.md](./sections/dir10_water_sim_microgeom.md)

### 21. 48 B 六半轴非对称火焰椭球 & 9-Tap 双线性 5×5 高斯轨迹模糊
![图 21 · 非对称火焰灼烧椭球与 9-Tap 硬件双线性轨迹模糊](./figures/fig21_fire_charring_and_trailmap_blur.svg)
- **一句话看懂**：6 个独立 FP16 逆半轴精准贴合风吹歪斜的火舌形状（毛发与实体焦化共用）；地表车辙/足迹巧借硬件双线性插值，仅用 9 次采样跑出等价 25 点的精确 5×5 高斯模糊（带宽省 64%）。
- **深入阅读**：[卷三 Part XI](./rage9_rdna2_decompilation_atlas_vol3.md#L2289-L4207) · [dir11_wind_liquid_fire.md](./sections/dir11_wind_liquid_fire.md)

### 22. 单波 Wave32 零 LDS 发丝约束 & 面部 O(1) 法线 / 单原子皱纹
![图 22 · 单波发丝 DFTL 求解器与面部零邻接表法线 / 皱纹机制](./figures/fig22_smh_wave32_dftl_and_facial_wrinkle.svg)
- **一句话看懂**：一根 `<=32` 顶点的发丝常驻 32 条线程寄存器，靠 `v_readlane_b32` 单周期接力解约束、0 B LDS；面部每顶点离线存 2 对跨切面索引一次叉乘得法线，单条 16-bit 原子加同步累计皱纹应变与面数。
- **深入阅读**：[卷三 Part XIII](./rage9_rdna2_decompilation_atlas_vol3.md#L5352-L6171) · [dir13_hair_sim_face_hss.md](./sections/dir13_hair_sim_face_hss.md)

### 23. 2-Layer RGB655 彩色透射 OIT & 49-Tap 变形电影散景核
![图 23 · 2-Layer RGB655 彩色透射 OIT 与 49-Tap 变形散景核](./figures/fig23_oit_rgb655_and_dof_bokeh_rings.svg)
- **一句话看懂**：无链表定长 2 层 K-Buffer 用 `RGB655` 分别存三通道透射率，完美还原有色玻璃叠透；景深常量池离线烘焙 `1+8+16+24=49` 点三环核，X 轴乘变形比即得电影椭圆散景。
- **深入阅读**：[卷三 Part XIV](./rage9_rdna2_decompilation_atlas_vol3.md#L6172-L7988) · [dir14_oit_dof_mlgraph.md](./sections/dir14_oit_dof_mlgraph.md)

### 24. Xbox 硬件 BCPack 纹理流送 & D3D12X 无 Fence 共享字同步
![图 24 · Xbox 主机硬件 BCPack 纹理流送与 D3D12X 无 Fence 同步](./figures/fig24_console_bcpk_rans_and_d3d12x_sync.svg)
- **一句话看懂**：SSD 压缩块经硬件 12/16 路 rANS 熵解 + 256 块历史字典 + RbPlus 微瓦片重排零 CPU 拷贝直进显存；Direct 与 5 条 Async 队列直接读写 UMA 64-bit 共享字实现零内核态同步。
- **深入阅读**：[卷三 Part XVI](./rage9_rdna2_decompilation_atlas_vol3.md#L8927-L9696) · [dir16_console_darkmatter.md](./sections/dir16_console_darkmatter.md)
