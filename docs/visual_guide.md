# GTA VI（RAGE 9）渲染管线 12 图速读指南

> [!NOTE]
> **阅读建议**：本页专为快速建立全局直觉而设，用 **12 张低文字矢量原理图** 覆盖 GTA VI（RAGE 9，Xbox Series X/S v1.0.2.1）从硬件队列调度到微光学材质、毛发软件光栅、物理仿真与双轨 GPU AI 的全部核心黑科技。每张图下方仅附 2–3 句白话要点与对应反编译章节直达链接。

---

## 1. 一帧是如何并行跑完的？

![图 1 · RAGE 9 一帧双轨异步渲染全景](./figures/fig01_frame_pipeline_overview.svg)

- **一句话看懂**：RAGE 9 把一帧拆成 **Async Compute（计算轨）** 与 **Direct Graphics（图形轨）** 两条并行流水线，通过 Xbox `D3D12X` 管线底部无 Fence 同步（Slot 71-74）重叠执行，避免 GPU 空等。
- **深入阅读**：[卷一 §1](./rage9_rendering_pipeline_report.md#1-总体架构官方-686-模块谱系与全帧管线流程图) · [卷三 Part XVI（D3D12X 主机提交）](./rage9_rdna2_decompilation_atlas_vol3.md#L8903-L9668)

---

## 2. 为什么放弃 Amplification Shader，16 字节里装了什么？

![图 2 · 零 Amplification Shader 几何管线与 16 B Meshlet 布局](./figures/fig02_meshlet_cull_and_16b_packing.svg)

- **一句话看懂**：传统方案用 AS 放大并让 Mesh Shader 自己剔除，容易撞调度与 LDS 瓶颈；RAGE 9 用独立 Compute 两阶段 Hi-Z 先筛完可见簇，再交给 **零 LDS、零剔除的 128 线程极速 Mesh Shader** 满速吐给硬件光栅。
- **深入阅读**：[卷一 §3](./rage9_rendering_pipeline_report.md#3-非常规深度剖析-1零-amplification-shader-几何管线16b-meshlet-法线锥与曲面细分融合) · [卷二 Part I](./rage9_rdna2_decompilation_atlas.md#L114-L1342) · [卷三 Part XV（原生 MS/MSNC）](./rage9_rdna2_decompilation_atlas_vol3.md#L7969-L8902)

---

## 3. 6-Surface G-Buffer 如何省带宽又保住皮肤/金属精度？

![图 3 · 6-Surface G-Buffer 位布局与双开方 F0 精度曲线](./figures/fig03_gbuffer_6mrt_and_rtz_curve.svg)

- **一句话看懂**：所有延迟输出强制 FP16 压缩导出，24-bit 八面体法线塞进 `MRT1.gba`；最巧的是 `MRT2` 的双开方编码 $y=\sqrt{1-\sqrt{1-F_0}}$，让电介质 `F0=0.04` 附近的 8-bit 精度放大 **3.6 倍**，且消费端零超越函数直接平方还原。
- **深入阅读**：[卷一 §7](./rage9_rendering_pipeline_report.md#7-非常规深度剖析-5全硬件-fp16-压缩-6-surface-g-buffer5-mrt--ds24-bit-八面体法线-rtz-陷阱与整数打包) · [卷二 Part II](./rage9_rdna2_decompilation_atlas.md#L1343-L2414)

---

## 4. 121 GiB 离线 BVH4 怎么装进主机，内联光追栈满了怎么办？

![图 4 · 离线 BVH4 负偏移父指针与 2 KB 混合 LDS 栈闭环](./figures/fig04_inline_rt_lds_stack_and_bvh4.svg)

- **一句话看懂**：磁盘只存压缩节点、父指针区全零（省 4.27 GB）并放在负偏移地址上，加载时由 GPU 52 枚 Compute Shader 微秒重水化；光追遍历平时走片上 **2 KB 极速环形短栈**，万一栈满溢空就顺着负偏移父指针表无缝回溯，永不碰慢速显存溢栈。
- **深入阅读**：[卷一 §4–§5](./rage9_rendering_pipeline_report.md#4-非常规深度剖析-2抛弃-dxr-sbt纯内联-compute-光追26k-指令超级追踪核与按材质独立-cs_raytracingresolve) · [卷二 Part IV](./rage9_rdna2_decompilation_atlas.md#L3602-L5185) · [卷三 Part XVI](./rage9_rdna2_decompilation_atlas_vol3.md#L8903-L9668)

---

## 5. 四级混合全局光照（GI）怎么防穿墙漏光又留住焦散？

![图 5 · 四级混合全局光照（GI）空间层级与防穿墙机制](./figures/fig05_hybrid_gi_4tier_probes.svg)

- **一句话看懂**：由近及远四级无缝接力——近处屏幕探针靠“2×2 非零抽头重归一化”留住高亮反射焦散不被糊掉，中距世界探针遇到背面命中率 >6.25% 直接拉黑防穿墙漏光，远处回退粗体素与天空球。
- **深入阅读**：[卷一 §6](./rage9_rendering_pipeline_report.md#6-非常规深度剖析-4四级混合全局光照screen-probes-反射焦散--虚拟表脏信号辐照度缓存--粗体素回退) · [卷二 Part V](./rage9_rdna2_decompilation_atlas.md#L5186-L6226)

---

## 6. 为什么几万根发丝要绕开硬件光栅，自己写 580 指令软件光栅？

![图 6 · 为什么 SMH 毛发要用 580 指令 Compute 软件细丝光栅化](./figures/fig06_smh_hair_raster_vs_quad_overdraw.svg)

- **一句话看懂**：发丝细到只有 0.3 像素宽，走传统硬件三角形会强行唤醒 2×2=4 个像素线程（75% 算力空烧）；`CS_VisHair` 直接用 Compute 点亮精确像素，先走 L1 预读挡掉 95% 遮挡层，再用单条 64-bit `image_atomic_umax` 同时完成深度测试与 ID 写入。
- **深入阅读**：[卷一 §9](./rage9_rendering_pipeline_report.md#9-非常规深度剖析-7smh-亿级丝级-gpu-毛发双路径软件细丝光栅化与-3-bit-特征分桶8-变体g-buffer-解析) · [卷二 Part III](./rage9_rdna2_decompilation_atlas.md#L2415-L3601) · [卷三 Part XIII](./rage9_rdna2_decompilation_atlas_vol3.md#L5338-L6155)

---

## 7. 开放世界跑几小时显存碎片怎么办？贴花为何拆成双端队列？

![图 7 · GPU 无锁堆整理器 DefragHeap 与双端队列贴花调度](./figures/fig07_defrag_heap_and_dual_ended_decal.svg)

- **一句话看懂**：上面是纯 GPU 端 5-Pass 无锁堆整理器（用 Footer 原子递减切分 + 1024 线程二叉树合并，零 CPU 停顿）；下面是同一张 8×8 Tile 队列两端分流——干净均匀块从左走 **Scalarized（VGPR 从 117 暴降到 72、并发 +75%）**，杂乱边缘块从右走 **Vectorized** 防止瀑布循环串行阻塞。
- **深入阅读**：[卷一 §10](./rage9_rendering_pipeline_report.md#10-非常规深度剖析-8scalarized-vs-vectorized-rdna2-双路径投射贴花gpu-实时堆碎片整理器与流动液体射线轨迹) · [卷二 Part VII](./rage9_rdna2_decompilation_atlas.md#L7578-L9274)

---

## 8. 迈阿密的拉丝金属、油膜、动物眼睛和亮片为什么如此逼真？

![图 8 · 四大微光学 PBR 物理光路对比图](./figures/fig08_micro_optics_pbr_4models.svg)

- **一句话看懂**：RAGE 9 直接把波动光学与微光学光路编译进延迟像素着色器——光栅 13 级次 `sinc^2` 彩虹分光、薄膜双界面光程差干涉、眼球角膜进/眼底照膜原路返回车灯逆反射、以及 2×2 Quad 分摊三平面无 LUT 闪片。
- **深入阅读**：[卷一 §8](./rage9_rendering_pipeline_report.md#8-非常规深度剖析-630-类--184-组微光学-pbr-材质矩阵与-512-字节-11-平面裁剪光源) · [卷二 Part VI](./rage9_rdna2_decompilation_atlas.md#L6227-L7577) · [卷三 Part XV](./rage9_rdna2_decompilation_atlas_vol3.md#L7969-L8902)

---

## 9. 相机一半在水上、一半在水下时，波浪水线为什么没有锯齿接缝？

![图 9 · 44 B Compute 水面三棱柱与半沉水面遮罩闭环](./figures/fig09_water_44b_prism_and_underwater_mask.svg)

- **一句话看懂**：海洋经过 11 层位移栈后直接用 Compute 生成 **44 字节 2.5D 水面三棱柱**（顶+底+3 边）；屏幕先按 16×16 分成三桶，纯水上和纯水下直接跳过，只对跨水线的红块用符号位按位 AND 做逐像素精确求交并记为 `128`（水上）/ `129`（水下）。
- **深入阅读**：[卷一 §11](./rage9_rendering_pipeline_report.md#11-非常规深度剖析-9流体水体大气黑科技gpu-稀疏河流编解码器半沉水面近平面朝向计数时间分片云密度阴影与高度场雷击) · [卷二 Part VIII](./rage9_rdna2_decompilation_atlas.md#L9275-L11006) · [卷三 Part X](./rage9_rdna2_decompilation_atlas_vol3.md#L948-L2282)

---

## 10. 直升机刮起的风与角色身上的流淌血迹是怎么在 GPU 上算的？

![图 10 · 开放世界两大 GPU 物理仿真：气动风场与蒙皮流动液体](./figures/fig10_wind_aerowakes_and_liquid_trail.svg)

- **一句话看懂**：风场采用 3 级联嵌套网格 + 6 类空气动力学尾流（含旋翼 $1-r^3$ 涡环）并用 4×4×4 向上反馈；角色身上流动液体在 8 骨骼蒙皮世界空间受重力投影滑落，再用 3×3 伴随逆矩阵写回局部空间跨边追踪，入水时冲刷速度直接 ×2。
- **深入阅读**：[卷三 Part XI（风场 / 液体轨迹 / 灼烧 V-Buffer）](./rage9_rdna2_decompilation_atlas_vol3.md#L2283-L4197)

---

## 11. GTA VI 到底在 GPU 里藏了两套什么 AI 深度学习引擎？

![图 11 · RAGE 9 双轨 GPU 深度学习架构：面部张量引擎与 FSR4_Int8](./figures/fig11_ml_compute_graph_and_fsr4_int8.svg)

- **一句话看懂**：一是引擎自研 65 算子 **FP16 张量计算图引擎**（`64×64×64` 分块 GEMM + SiLU + U8 量化，直连面部 HSS 表情与动态皱纹）；二是 AMD **FidelityFX 4.1.1 (`FSR4_Int8`)** 用 27,271 条单周期 INT8 4 路点积跑 7 个神经超分 Pass 输出 4K 画面。
- **深入阅读**：[卷三 Part XIII](./rage9_rdna2_decompilation_atlas_vol3.md#L5338-L6155) · [卷三 Part XIV](./rage9_rdna2_decompilation_atlas_vol3.md#L6156-L7968) · [卷三 Part XVI](./rage9_rdna2_decompilation_atlas_vol3.md#L8903-L9668)

---

## 12. 78 KB 巨核为何暴涨 10 倍？TAA2 如何保细线又杀鬼影？

![图 12 · 编译器 85× 克隆奇观与 TAA2 视觉感知抗鬼影机制](./figures/fig12_shadows_water_clone_and_taa2.svg)

- **一句话看懂**：左边是实机反汇编抓到的编译器奇观——`CS_TemporalResolve2_Water` 90.5% 的体积来自 4 邻域补洞 `break` 循环被克隆成了 $1+4+16+64=85$ 份树状副本；右边展示 TAA2 用 CIELAB 感知亮度保细线防闪烁，一旦命中动态物体 EntityMask 立刻把视差阈值从 `5.0 px` 压死到 `0.1 px` 彻底消灭鬼影。
- **深入阅读**：[卷二 Part VIII（TAA2 / ACES）](./rage9_rdna2_decompilation_atlas.md#L9275-L11006) · [卷三 Part XII（78 KB 克隆破案）](./rage9_rdna2_decompilation_atlas_vol3.md#L4198-L5337)
