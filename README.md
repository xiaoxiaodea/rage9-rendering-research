# RAGE 9 (GTA VI) Rendering Pipeline & RDNA2 Decompilation Research

对 **GTA VI（RAGE 9，Xbox Series X/S 零售构建 v1.0.2.1）** 渲染引擎全管线的实证架构分析与底层 **RDNA2（`gfx1013`）逐条汇编反编译研究归档**。

全部结论、寄存器绑定、二进制结构体偏移、IEEE-754 精确浮点常数与还原 HLSL 伪代码均直接实测自零售 `shaders.rpf`（26,503 个 Shader Model 6.6 容器、686 个官方内部 `.fx` 模块）、预编译 PSO 库（25,471 Graphics + 2,693 Compute PSO）、`core_bvh4.rpf`（121 GiB 离线脱水 BVH4）及 57 个 RDS5 TTPF 纹理池，**覆盖 8 大核心渲染方向共 54 枚零售着色器（76,657 条指令、412,316 字节机器码、4,864 字节嵌入式常量池、0 个解码错误字）**。

---

## 核心文档入口

| 卷目 | 文件路径 | 规模 | 内容说明 |
|---|---|---|---|
| **卷一 · 架构白皮书** | [docs/rage9_rendering_pipeline_report.md](./docs/rage9_rendering_pipeline_report.md) | 472 行 / 66 KB | 686 官方模块谱系、全帧异步管线与光追 V-Buffer Mermaid 流程图、10 大非常规工程深度剖析、17 枚着色器 ISA 画像与实机纠偏索引 |
| **卷二 · 全量反编译图谱** | [docs/rage9_rdna2_decompilation_atlas.md](./docs/rage9_rdna2_decompilation_atlas.md) | 11,005 行 / 808 KB | 54 枚核心着色器完整 Root Signature / Resource 表、逐块 `[0xXXXX..0xYYYY]` PC 偏移溯源 HLSL 伪代码、十大 ISA 纠偏与 6 项跨子系统共享二进制契约 |
| **独立分章（8 卷）** | [docs/sections/](./docs/sections/) | 10,869 行 / 792 KB | 按 8 大渲染管线方向拆分的独立反编译文档，便于分模块阅读与检索 |
| **原始 RDNA2 汇编语料** | [isa_dumps/](./isa_dumps/) & [manifest.json](./isa_dumps/manifest.json) | 54 文件 / 3.5 MB | 0-bad-word 带 PC 偏移、基本块跳转标签、Root Layout、IEEE-754 浮点常量注释及内嵌常量池解码的完整反汇编文件 |

---

## 八大渲染方向导航

| 方向 | 着色器与指令规模 | 卷二直达 | 独立分章 | 原始汇编目录 | 核心实测突破 |
|---|---|---|---|---|---|
| **Part I · 几何 / Hi-Z / MSTS** | 5 核 / 4,134 指令 | [L113–L1341](./docs/rage9_rdna2_decompilation_atlas.md#L113-L1341) | [dir01_geometry.md](./docs/sections/dir01_geometry.md) | [dir01_geometry/](./isa_dumps/dir01_geometry/) | 0 B LDS 全寄存器 4 级 Hi-Z；18-bit (`6+6+6`, `2/63`) Meshlet 法线锥与 32 m 扇区；512 KB+ `MSTS_TessLUT` + 10 点 PN-Triangles + NGG `0x80000000` Null-Prim |
| **Part II · G-Buffer / 光源聚类** | 5 核 / 4,391 指令 | [L1342–L2413](./docs/rage9_rdna2_decompilation_atlas.md#L1342-L2413) | [dir02_gbuffer_lights.md](./docs/sections/dir02_gbuffer_lights.md) | [dir02_gbuffer_lights/](./isa_dumps/dir02_gbuffer_lights/) | `HW_REG_MODE` RTZ=3、无分支 24-bit 八面体法线、`sqrt(1-sqrt(1-F0))` 3.6× 精度提升；5 合 1 `CS_DepthProcessing`；512 B 光源 `+0x90..+0x1EF` 11 裁剪平面与 `v_alignbyte_b32` 零原子稀疏写入 |
| **Part III · SMH 亿级 GPU 毛发** | 6 核 / 6,421 指令 | [L2414–L3600](./docs/rage9_rdna2_decompilation_atlas.md#L2414-L3600) | [dir03_smh_hair.md](./docs/sections/dir03_smh_hair.md) | [dir03_smh_hair/](./isa_dumps/dir03_smh_hair/) | 64-bit Hair V-Buffer 统一位域；`CS_VisHair` IGN 俄罗斯轮盘赌 + L1 软件 Early-Z；`Tiled_0..7` 实证为 3-bit 特征分桶掩码（火焰体素/贴花/RMW 软混合）；48 B 六半轴火焰椭球与原地坍缩断发 |
| **Part IV · 纯内联光追 & 动态 BVH** | 7 核 / 23,833 指令 | [L3601–L5184](./docs/rage9_rdna2_decompilation_atlas.md#L3601-L5184) | [dir04_inline_rt.md](./docs/sections/dir04_inline_rt.md) | [dir04_inline_rt/](./isa_dumps/dir04_inline_rt/) | 32-bit 包栈 + 8-entry BLAS 环形栈 + 父指针无栈回溯 vs 64-bit 16-entry 单栈；SDWA `sext(WORD_1)` 符号位剔除；4,608 B 常量池解码为双份 `64×3×3`（22.5°）正交旋转矩阵 LUT；14,341 指令太阳阴影核 |
| **Part V · 四级混合 GI** | 6 核 / 7,558 指令 | [L5185–L6225](./docs/rage9_rdna2_decompilation_atlas.md#L5185-L6225) | [dir05_hybrid_gi.md](./docs/sections/dir05_hybrid_gi.md) | [dir05_hybrid_gi/](./isa_dumps/dir05_hybrid_gi/) | `InsideGeometryCheck` 背面命中 >6.25% 原子字判定；2 KB 混合 LDS 栈 Gather；`ReflectiveCaustics` 5.73° 视差清零 + 2×2 非零抽头重归一化；`CS_FinalGather` 3 轮蓄水池 + 4 位正交开关逐位解码 |
| **Part VI · 微光学 PBR / SSS / 唇** | 6 核 / 18,374 指令 | [L6226–L7576](./docs/rage9_rdna2_decompilation_atlas.md#L6226-L7576) | [dir06_pbr_sss_face.md](./docs/sections/dir06_pbr_sss_face.md) | [dir06_pbr_sss_face/](./isa_dumps/dir06_pbr_sss_face/) | 13 级次夫琅禾费 `sinc^2` 衍射 + 7-高斯 CIE XYZ；Belcour & Barla (2017) 薄膜虹彩；`n = 1.5` 玻璃微珠逆反射 + 车灯虚拟光源；Deliot & Belcour (2023) 无 LUT Probit + Quad-DPP 三平面闪片；零 `exp` Cardano SSS；`CS_ComputeStickyLips` |
| **Part VII · 贴花 & GPU 堆整理器** | 7 核 / 6,513 指令 | [L7577–L9273](./docs/rage9_rdna2_decompilation_atlas.md#L7577-L9273) | [dir07_decals_defrag.md](./docs/sections/dir07_decals_defrag.md) | [dir07_decals_defrag/](./isa_dumps/dir07_decals_defrag/) | Knuth 双向边界标记无锁 GPU 堆（魔数 `0xF0070000` / `0x010CA7E0`、7-bit ABA、Footer 无锁切分、1024 线程 O(log N) LDS 二叉树合并）；双端 8×8 Tile 队列贴花（`Scalarized` 降 VGPR 117->72、占用率 +75%） |
| **Part VIII · 水体 / 大气 / 后处理** | 12 核 / 5,333 指令 | [L9274–L11005](./docs/rage9_rdna2_decompilation_atlas.md#L9274-L11005) | [dir08_water_atmo_postfx.md](./docs/sections/dir08_water_atmo_postfx.md) | [dir08_water_atmo_postfx/](./isa_dumps/dir08_water_atmo_postfx/) | `[X:10\|Y:10\|Val:12]` 稀疏河流池与 4×4 三次样条；44 B FP16 三棱柱符号位 AND 半沉水遮罩；Froxel 1 Hero + 4 CDF 光源采样；16+16 定点双边曝光；TAA2 H-K 感知亮度 + EntityMask；ACES 1.3 + 自研 BT.2100 ICtCp 增强 |

---

## 目录结构

```text
rage9-rendering-research/
├── README.md
├── .gitignore
├── docs/
│   ├── rage9_rendering_pipeline_report.md      # 卷一：架构与十大非常规深度剖析
│   ├── rage9_rdna2_decompilation_atlas.md      # 卷二：54 枚着色器逐条反编译全本
│   └── sections/                               # 8 方向独立反编译分章
│       ├── dir01_geometry.md
│       ├── dir02_gbuffer_lights.md
│       ├── dir03_smh_hair.md
│       ├── dir04_inline_rt.md
│       ├── dir05_hybrid_gi.md
│       ├── dir06_pbr_sss_face.md
│       ├── dir07_decals_defrag.md
│       └── dir08_water_atmo_postfx.md
└── isa_dumps/                                  # 54 枚 0-bad-word 注释 RDNA2 汇编 + manifest.json
    ├── manifest.json
    └── dir01_geometry/ ... dir08_water_atmo_postfx/
```

---

## 语料统计与方法说明

- **目标架构**：AMD RDNA2 / `gfx1013`（Xbox Series X/S Scarlett），Wave32 / Wave64 混合编译
- **解包与反汇编链路**：`shaders.rpf` (`DXBC` -> `XDAT tag 0x0D` `XBCH/zlib` -> `FSSM`) -> `fssm_root_layout`（Root Signature / Used Resources）+ `fssm_header`（Wave Mode / Pixel Inputs / Binding Table）+ `shader_disasm.code_range`（精确代码段切分与尾部嵌入式常量池剥离）+ `rdna2_decode`（`gfx1013` 全量解码，54/54 零坏字）
- **仓库范围**：本仓库仅收录纯文本研究报告、逐条反编译伪代码与文本格式汇编分析，不包含任何零售游戏二进制可执行文件或资产归档。
