# RAGE 9 (GTA VI) Rendering Pipeline & RDNA2 Decompilation Research

对 **GTA VI（RAGE 9，Xbox Series X/S 零售构建 v1.0.2.1）** 渲染引擎全管线的实证架构分析与底层 **RDNA2（`gfx1013`）逐条汇编反编译研究全集**。

全部结论、寄存器绑定、二进制结构体偏移、IEEE-754 精确浮点常数、嵌入式常量池解码与还原 HLSL 伪代码均直接实测自零售 `shaders.rpf`（26,503 个 Shader Model 6.6 容器、686 个官方内部 `.fx` 着色器模块）、`game_scarlett_master.exe`（114.61 MB 主程序及 10 枚内嵌着色器）、预编译 PSO 库（25,471 Graphics + 2,693 Compute PSO）、`core_bvh4.rpf`（121 GiB 离线脱水 BVH4）、AMD FidelityFX 4.1.1（`FSR4_Int8` FSPX 29 核）及 57 个 RDS5 TTPF 纹理池——**共覆盖全引擎 16 大核心方向、132 枚零售着色器、197,156 条原生 `gfx1013` 指令、1,051,644 字节机器码、6,852 字节嵌入式常量池、0 个解码错误字**。

---

## 三卷核心文档与独立审计入口

| 卷目 | 文件路径 | 规模 | 内容说明 |
|---|---|---|---|
| **图解速读 · 24 图原理绘本** | [docs/visual_guide.md](./docs/visual_guide.md) | 24 张矢量 SVG | 面向快速理解的低文字原理图集，5 分钟直观读懂双轨队列、Meshlet、G-Buffer、BVH4、GI、毛发、贴花、微光学、水体、风场与双轨 AI |
| **卷一 · 全局架构白皮书** | [docs/rage9_rendering_pipeline_report.md](./docs/rage9_rendering_pipeline_report.md) | 527 行 / 86 KB | 官方模块谱系、全帧异步管线与光追 V-Buffer Mermaid 流程图、10 大非常规深度剖析、ISA 纠偏与卷二/卷三直达总索引 |
| **卷二 · 主干管线反编译图谱（Part I – VIII）** | [docs/rage9_rdna2_decompilation_atlas.md](./docs/rage9_rdna2_decompilation_atlas.md) | 11,036 行 / 810 KB | 54 枚核心主干着色器（76,657 指令 / 4,864 B 常量池）：几何/MSTS、G-Buffer/11 平面光源、SMH 光栅/解析、内联光追、混合 GI、微光学 PBR/SSS、双路径贴花/`DefragHeap`、水体/TAA2/ACES |
| **卷三 · 全盲区扩展与主机暗物质（Part IX – XVI）** | [docs/rage9_rdna2_decompilation_atlas_vol3.md](./docs/rage9_rdna2_decompilation_atlas_vol3.md) | 9,696 行 / 729 KB | 78 枚新零售着色器（120,499 指令 / 1,988 B 常量池）：体积云/局域光、浅水 HLL/44B 水面图元、风场尾流/灼烧/流动血迹、阴影/78KB 水面降噪/95.6KB 探针、毛发动力学/面部 HSS、OIT/景深/GPU FP16 深度学习引擎、眼球照膜 PBR/原生 MS、以及 Xbox 主机暗物质全栈闭环 |
| **独立分章（16 卷）** | [docs/sections/](./docs/sections/) | 20,447 行 / 1.47 MB | 按 16 个渲染与主机方向拆分的独立反编译文档，便于按子系统查阅 |
| **原始 RDNA2 汇编语料** | [isa_dumps/](./isa_dumps/) & [manifest.json](./isa_dumps/manifest.json) | 132 文件 / 8.8 MB | 全量 0-bad-word 带 PC 偏移、跳转标签、Root Layout、IEEE-754 浮点常量注释及内嵌常量池解码的原生 `.asm` 语料 |
| **独立审计与勘误报告（Opus 5.5）** | [docs/opus55_audit_and_errata.md](./docs/opus55_audit_and_errata.md) | 192 行 / 29 KB | 以 132 枚 `.asm` 为唯一真值的三卷独立复核：脚本化对账结果、按 Critical / Major / Minor / Cosmetic 分级的勘误（含汇编证据与修复）、8 项跨卷二进制契约矩阵、中英术语统一表与边界声明 |

---

## 全引擎 16 大方向三维导航

### 卷二 · 主干渲染管线（Part I – Part VIII，54 核 / 76,657 指令）

| 方向 | 规模 | 卷二直达 | 独立分章 | 原始汇编 | 核心实测突破 |
|---|---|---|---|---|---|
| **Part I · 几何 / Hi-Z / MSTS** | 5 核 / 4,134 指令 | [L114–L1346](./docs/rage9_rdna2_decompilation_atlas.md#L114-L1346) | [dir01](./docs/sections/dir01_geometry.md) | [isa](./isa_dumps/dir01_geometry/) | 0 B LDS 全寄存器 4 级 Hi-Z；实测 18-bit (`6+6+6`, `2/63`) Meshlet 法线锥与 32 m 扇区；512 KB+ `MSTS_TessLUT` + 10 点 PN-Triangles |
| **Part II · G-Buffer / 光源聚类** | 5 核 / 4,391 指令 | [L1347–L2422](./docs/rage9_rdna2_decompilation_atlas.md#L1347-L2422) | [dir02](./docs/sections/dir02_gbuffer_lights.md) | [isa](./isa_dumps/dir02_gbuffer_lights/) | `HW_REG_MODE` RTZ=3、无分支 24-bit 八面体法线、`sqrt(1-sqrt(1-F0))`；5 合 1 `CS_DepthProcessing`；512 B 光源 `+0x90..+0x1EF` 11 裁剪平面与零原子稀疏写入 |
| **Part III · SMH 亿级 GPU 毛发** | 6 核 / 6,421 指令 | [L2423–L3613](./docs/rage9_rdna2_decompilation_atlas.md#L2423-L3613) | [dir03](./docs/sections/dir03_smh_hair.md) | [isa](./isa_dumps/dir03_smh_hair/) | 64-bit Hair V-Buffer；`CS_VisHair` IGN 俄罗斯轮盘赌 + L1 软件 Early-Z；`Tiled_0..7` 实证为 3-bit 特性分桶掩码；48 B 六半轴火焰椭球与原地坍缩断发 |
| **Part IV · 纯内联光追 & 动态 BVH** | 7 核 / 23,833 指令 | [L3614–L5201](./docs/rage9_rdna2_decompilation_atlas.md#L3614-L5201) | [dir04](./docs/sections/dir04_inline_rt.md) | [isa](./isa_dumps/dir04_inline_rt/) | 32-bit 包栈 + 8-entry BLAS 环形栈 + 父指针无栈回溯；SDWA 符号位剔除；4,608 B 常量池破译为双份 `64×3×3` (22.5°) 旋转矩阵 LUT；14K 太阳阴影核 |
| **Part V · 四级混合 GI** | 6 核 / 7,558 指令 | [L5202–L6246](./docs/rage9_rdna2_decompilation_atlas.md#L5202-L6246) | [dir05](./docs/sections/dir05_hybrid_gi.md) | [isa](./isa_dumps/dir05_hybrid_gi/) | `InsideGeometryCheck` >6.25% 背面命中判定；2 KB 混合 LDS 栈 Gather；`ReflectiveCaustics` 5.73° 视差清零 + 非零抽头重归一化；`CS_FinalGather` 4 位开关解码 |
| **Part VI · 微光学 PBR / SSS / 唇** | 6 核 / 18,374 指令 | [L6247–L7601](./docs/rage9_rdna2_decompilation_atlas.md#L6247-L7601) | [dir06](./docs/sections/dir06_pbr_sss_face.md) | [isa](./isa_dumps/dir06_pbr_sss_face/) | 13 级次夫琅禾费 `sinc^2` 衍射 + 7-高斯 CIE XYZ；Belcour-Barla 虹彩；`n=1.5` 玻璃微珠逆反射；Deliot-Belcour 无 LUT Probit 闪片；零 `exp` Cardano SSS；粘连嘴唇 |
| **Part VII · 贴花 & GPU 堆整理器** | 7 核 / 6,513 指令 | [L7602–L9300](./docs/rage9_rdna2_decompilation_atlas.md#L7602-L9300) | [dir07](./docs/sections/dir07_decals_defrag.md) | [isa](./isa_dumps/dir07_decals_defrag/) | Knuth 双向边界无锁 GPU 堆（`0xF0070000` / `0x010CA7E0`、7-bit ABA、Footer 无锁切分、LDS 二叉树合并）；双端队列贴花（`Scalarized` VGPR 117->72） |
| **Part VIII · 水体 / 大气 / 后处理** | 12 核 / 5,433 指令 | [L9301–L11036](./docs/rage9_rdna2_decompilation_atlas.md#L9301-L11036) | [dir08](./docs/sections/dir08_water_atmo_postfx.md) | [isa](./isa_dumps/dir08_water_atmo_postfx/) | `[X:10\|Y:10\|Val:12]` 稀疏河流池与 4×4 三次样条；44 B 三棱柱半沉水遮罩；Froxel 1 Hero+4 CDF；TAA2 H-K 感知亮度 + EntityMask；ACES 1.3 + 自研 BT.2100 ICtCp |

### 卷三 · 全盲区扩展与主机暗物质（Part IX – Part XVI，78 核 / 120,499 指令）

| 方向 | 规模 | 卷三直达 | 独立分章 | 原始汇编 | 核心实测突破 |
|---|---|---|---|---|---|
| **Part IX · 体积云 & 局域光散射** | 7 核 / 12,696 指令 | [L125–L949](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L125-L949) | [dir09](./docs/sections/dir09_clouds_volumetrics.md) | [isa](./isa_dumps/dir09_clouds_volumetrics/) | 588 B 三段常量池全破译；Mie 宝光/云虹 2D LUT + 16 源云内闪电；3 参数分段线性云 DSM；聚光灯双不连续区间体积步进 + 移动光运动矢量；热浪折射修 TAA 速度 |
| **Part X · 浅水 HLL & 44B 水面图元** | 11 核 / 10,092 指令 | [L950–L2288](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L950-L2288) | [dir10](./docs/sections/dir10_water_sim_microgeom.md) | [isa](./isa_dumps/dir10_water_sim_microgeom/) | 纠偏 `SweepX/Y` 为 HLL Riemann 求解器（`g=9.8`）+ Müller CFL；11 层海洋位移栈（4 组 Hex-Tiling + **30.72 km × 34.82 km** 世界边界）直出 44 B 三棱柱闭环卷二 |
| **Part XI · 风场 / 液体轨迹 / 灼烧** | 10 核 / 14,965 指令 | [L2289–L4207](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L2289-L4207) | [dir11](./docs/sections/dir11_wind_liquid_fire.md) | [isa](./isa_dumps/dir11_wind_liquid_fire/) | 多级联 3D 风场 + 涡度约束 + **6 类空气动力学尾流**；纠偏 `firevbuffer` 为延迟实体焦化 V-Buffer；8 骨骼蒙皮身体流动血迹（$g=9.80665$ + 伴随求逆 + 对接 `DefragHeap` + 双调排序） |
| **Part XII · 阴影 / 降噪 / 探针巨核** | 8 核 / 51,088 指令 | [L4208–L5351](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L4208-L5351) | [dir12](./docs/sections/dir12_shadows_denoise_probes.md) | [isa](./isa_dumps/dir12_shadows_denoise_probes/) | 破案 78.3 KB `CS_TemporalResolve2_Water` **90.5% 代码为编译器 85 份 4 叉树尾部克隆**；发丝双抖动 6 步自阴影；32-bit Signed-RGBE；95.6 KB `CS_Primary_Shade` 消费卷二 6 B Surfel |
| **Part XIII · 毛发动力学 & 面部 HSS** | 11 核 / 9,394 指令 | [L5352–L6171](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L5352-L6171) | [dir13](./docs/sections/dir13_hair_sim_face_hss.md) | [isa](./isa_dumps/dir13_hair_sim_face_hss/) | 零 LDS 单波 Wave32 `v_readlane` DFTL 求解器 + 水/气 XPBD 与 6 类 CCD 碰撞体；512 B 表 + DQ-PTS 子丝插值；O(1) 无邻接表面部法线重构；单原子 16-bit 皱纹应变累加 |
| **Part XIV · OIT / 景深 & GPU 深度学习** | 16 核 / 6,833 指令 | [L6172–L7988](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L6172-L7988) | [dir14](./docs/sections/dir14_oit_dof_mlgraph.md) | [isa](./isa_dumps/dir14_oit_dof_mlgraph/) | **实锤 `compute_graph_ops` 为 RAGE 9 原生 GPU FP16 深度学习张量引擎**（`64×64×64` 16 KB LDS GEMM + Split-K + SiLU + U8 量化 + Top-K）；2-Layer `RGB655` OIT；DOFAware；436 B 49-Tap 散景 |
| **Part XV · 眼球 PBR & 原生 MS/MSNC** | 5 核 / 15,295 指令 | [L7989–L8926](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L7989-L8926) | [dir15](./docs/sections/dir15_eye_pbr_meshshader.md) | [isa](./isa_dumps/dir15_eye_pbr_meshshader/) | 128T 原生 Mesh Shader 零 LDS 零三角剔除模型（`MS_` vs `MSNC_` No-Cull + LBS/DQS 双模蒙皮 + ID 59 隐头）；5 重眼球照膜（Tapetum Lucidum）物种光谱 LUT 逆反射；WRS `BLURTRANSMISSION` |
| **Part XVI · 主机侧暗物质全栈闭环** | 10 EXE 核 + 主机栈 | [L8927–L9696](./docs/rage9_rdna2_decompilation_atlas_vol3.md#L8927-L9696) | [dir16](./docs/sections/dir16_console_darkmatter.md) | [isa](./isa_dumps/dir16_console_darkmatter/) | EXE 10 核定性为拉取式平直纯色/清除管线；**AMD FidelityFX 4.1.1 (`FSR4_Int8`)** 27,271 条 INT8 点积；`D3D12X` Slot 71-74 无 Fence 多队列同步；硬件 `BCPack` rANS；BVH4 逐比特闭环卷二 |

---

## 目录结构

```text
rage9-rendering-research/
├── README.md
├── .gitignore
├── docs/
│   ├── visual_guide.md                           # 图解速读：24 张低文字矢量原理图
│   ├── figures/                                  # 24 张高清 SVG 示意图 (fig01..fig24)
│   ├── rage9_rendering_pipeline_report.md        # 卷一：架构总览与十大非常规深度剖析
│   ├── rage9_rdna2_decompilation_atlas.md        # 卷二：Part I–VIII 主干 54 核反编译全图谱
│   ├── rage9_rdna2_decompilation_atlas_vol3.md   # 卷三：Part IX–XVI 盲区与主机暗物质 78 核全图谱
│   ├── opus55_audit_and_errata.md                # 独立审计与勘误报告（脚本对账 / 勘误 / 契约矩阵 / 术语表）
│   └── sections/                                 # 16 方向独立反编译分章 (dir01..dir16)
└── isa_dumps/                                    # 132 枚 0-bad-word 注释 RDNA2 汇编 + manifest.json
    ├── manifest.json
    └── dir01_geometry/ ... dir16_console_darkmatter/
```

---

## 语料统计与边界声明

- **目标架构**：AMD RDNA2 / `gfx1013`（Xbox Series X/S Scarlett），Wave32 / Wave64 混合编译
- **总计反编译语料**：**132 枚零售着色器 | 197,156 条原生 `gfx1013` 指令 | 1,051,644 字节机器码 | 6,852 字节嵌入式常量池 | 0 个解码错误字**
- **仓库范围**：仅收录纯文本研究报告、逐条反编译伪代码与文本格式汇编分析，不包含任何零售游戏二进制可执行文件或资产归档。
