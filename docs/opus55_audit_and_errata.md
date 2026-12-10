# GTA VI（RAGE 9）三卷渲染研究独立审计与勘误报告（Opus 5.5）

> [!NOTE]
> **审计定位**：以独立资深图形引擎架构师与 AMD RDNA2（`gfx1013`）汇编审阅者的身份，对 README、卷一 [rage9_rendering_pipeline_report.md](./rage9_rendering_pipeline_report.md)、卷二 [rage9_rdna2_decompilation_atlas.md](./rage9_rdna2_decompilation_atlas.md)、卷三 [rage9_rdna2_decompilation_atlas_vol3.md](./rage9_rdna2_decompilation_atlas_vol3.md) 与 16 个独立分章 [sections/](./sections/) 做全量复核。**唯一真值源**是 [isa_dumps/](../isa_dumps/) 中 132 枚 0 坏字 `.asm` 语料与 [manifest.json](../isa_dumps/manifest.json)；凡语料无法覆盖的结论（全库扫描统计、CPU 侧结构体、离线资产统计）只做一致性检查，并明确标注为“不可逐条复核”。

---

## 目录

1. [审计范围、方法与脚本对账结果](#1-审计范围方法与脚本对账结果)
2. [分级勘误清单（Critical / Major / Minor / Cosmetic）](#2-分级勘误清单critical--major--minor--cosmetic)
3. [8 项跨卷二进制契约矩阵](#3-8-项跨卷二进制契约矩阵)
4. [中英术语统一表](#4-中英术语统一表)
5. [总体评估与边界声明](#5-总体评估与边界声明)

---

## 1. 审计范围、方法与脚本对账结果

### 1.1 范围

- **文档**：`README.md`、卷一（14 章正文 + 第 15/16 章索引）、卷二 Part I – VIII、卷三 Part IX – XVI、`docs/sections/dir01..dir16`。
- **语料**：`isa_dumps/manifest.json` 记录的 132 枚着色器（卷二 54 枚 / 卷三 78 枚），197,156 条指令、1,051,644 B 机器码、6,852 B 嵌入式常量池、0 个坏字。
- **基线**：仓库 `main` 分支 HEAD（`214cab8`）的工作树。全部改动以审计前快照 + `difflib` 逐行核对（0 处纯删除行、代码围栏内行数只增不减），并可用 `git diff` 复核；**未执行任何 `git commit` / `git push`**。

### 1.2 方法

全部检查由只读 Python 脚本完成（临时置于仓库内 `.opus55_scratch/`，审计结束后已删除，未进入版本库）；所有文本修改均由“精确字符串替换 + 断言每个目标恰好命中 1 次”的脚本执行，卷二 / 卷三的 Part 正文由分章文件按“标题降一级”规则重新生成，保证 100% 同步。

| 脚本职能 | 检查内容 |
|---|---|
| 清单对账 | `manifest.json` 与每个 `.asm` 头部（`CODE` / `INSNS` / `BAD` / `CONST_POOL`）逐项比对；按方向、卷汇总后与 README / 卷一 / 卷二 / 卷三的全部规模表比对 |
| 章卷同步 | 16 个分章与卷二 / 卷三对应 Part 逐行 diff（标题级别归一化） |
| PC 溯源 | 3,543 处 `[0xXXXX..0xYYYY]` / `0xXXXX` 引用按所属着色器映射，校验落点是否为指令起点 / 指令边界；区分 ALIGN（区间终点指向 8 字节指令的字面量字）、SIBLING（对比段落引用同族变体 PC）等启发式类别 |
| 常量核验 | 389 处 `0xXXXXXXXX = 数值` 断言做 IEEE-754 / FP16 解码与表达式求值；统计文档中出现但不存在于任何 `.asm` 的 8 位十六进制常量 |
| ISA 画像重计 | 卷一第 13 章 17 行表、§8.1 / §10.1 子表按当前 `code_range` 逐列重计（SALU / VALU / F16 / SMEM / BUF / IMG / BVH / LDS / RFL / EXP） |
| 契约取证 | 8 项跨卷二进制契约在生产者与消费者两侧逐条取证（常量池解码、位域、步长、原子操作） |
| Markdown 体检 | 代码围栏、GFM 表格列数、KaTeX `$` 配平与花括号、GFM Alert 语法、相对链接、`#Lxxx-Lyyy` 行锚（起点必须是 `# Part` 标题行，终点为下一 Part 前一行或文件末行）、标题锚点、emoji、本地绝对路径、缓存记号 K\$ / V\$ / L1\$ / L2\$ |

### 1.3 结果汇总（修复前 → 修复后）

| 检查项 | 修复前 | 修复后 |
|---|---|---|
| 清单总量（132 核 / 197,156 指令 / 1,051,644 B / 6,852 B / 0 坏字） | 与 README、卷一、卷二、卷三一致；各 `.asm` 头部 0 差异 | 不变 |
| 分方向规模 | 1 处漂移：Part VIII 写作 `12 核 / 5,333 指令`（README 与卷一第 15 章），清单为 5,433 | 0 漂移 |
| 卷一第 13 章 17 行表 | 13 行在语料中，13/13 为 `code_range` 修正前旧值；4 行不在语料且未标注；LDS 列混入 `ds_swizzle` | 13 行按语料精确重计，4 行标 †，补列定义与新旧口径表注 |
| 分章 ↔ 卷同步 | 16/16 零差异 | 16/16 零差异（重建后复核） |
| PC 引用 | 3,519 处；3 处真实错误（区间起点落在指令中间 / 抄自同族变体） | 3,543 处；真实错误 0（剩余 24 条 ALIGN_LO 全为启发式误报，见 §5） |
| 十六进制常量断言 | 383 处，0 处数值不符；2 个常量字面量在语料中不存在 | 389 处，0 处不符；2 个错误字面量已更正 |
| GFM 表格断列 | 16 行（8 个分章行 × 卷内镜像） | 0 |
| 未转义缓存记号 K\$ / V\$ | 15 处（另 8 处是点积 L·V 等行内公式的闭合定界符，属检查器误报，已排除） | 0 |
| KaTeX 单行 `$` 奇数 | 3（卷一缓存记号所致） | 0 |
| GFM Alert 语法 | 3（卷二 / 卷三前言：标记与正文同行、两个 Alert 叠在同一引用块） | 0 |
| 标题锚点断链 | 1（卷一目录第 12 项） | 0 |
| 相对链接断链 / emoji / 本地路径 | 0 / 0 / 0 | 0 / 0 / 0 |
| `#Lxxx-Lyyy` 行锚 | 51 处全部精确（修复前基线） | 因卷二前言 +1 行、卷三前言 +2 行与 Part XII +19 行，51 处全部重算并再次精确命中 `# Part` 行 |
| 8 项跨卷契约 | — | 8/8 成立；其中 4 项附文档修正（见 §3） |

---

## 2. 分级勘误清单（Critical / Major / Minor / Cosmetic）

分级口径：**Critical** = 与汇编矛盾的跨卷二进制布局 / 公式，照做会写出错误的解码器；**Major** = 与汇编矛盾的技术结论或核心统计；**Minor** = 局部 PC / 常量 / 数字 / 遗漏同步；**Cosmetic** = 渲染与排版问题。所有修复均为“更正 + 保留原表述作对照”，未删除任何伪代码或技术细节。

### 2.1 Critical

| 编号 | 位置 | 问题 | 汇编证据 | 修复 |
|---|---|---|---|---|
| C-1 | `docs/sections/dir12_shadows_denoise_probes.md` §8.4 Stage 0（卷三 Part XII 同步） | 6 B 命中 Surfel 消费端伪代码：读法写成“1 次 Dword + 1 次 Ushort2”；反照率位域 3/8/13、法线 18/23、粗糙度 28、房间号 `b4_5 & 0x1FFF`、“水下”位 bit13 全部与汇编不符 | `CS_Primary_Shade`：`0x0528..0x0544` 索引 `6*i`；`0x0554..0x0590` 6× `buffer_load_format_x idxen`；`0x05e0..0x0618` 3× `v_lshl_or_b32` 拼字；`0x0628..0x0638` `v_bfe_u32 16/21/26, 5` × `0x3d042108`；`0x0664`、`0x0674` `bfe 11,5` / `bfe 6,5` × `0x3d842108`；`0x06f8` `bfe b0, 3, 3` × `0x3e124925`；`0x07f4..0x0810` `and 63` / `lshl 6` / `and_or 0x1fc0`；`0x17454` `v_bfe_u32 v4, v6, 7, 1` | 按汇编重写读法与全部位域，逐行补 PC；补自发光布局 `[2..11]/[12..21]/[22..31]` 5e5m 位域与“任一通道非零”有效判定；原注释与结构全部保留，勘误前的 7 行原伪代码以“原文（勘误前，保留对照）”注释形式原样保留 |
| C-2 | 卷一 §3.3 Meshlet 表 | 中心解码写作 $(q-2047)\times 2^e/16$ 米、$e\in[0..4]$、覆盖 ±2,047 m | `CS_BatchCullMeshlets_Prev`：`0x067c` `v_lshrrev_b32 v4, 28`，`0x0694` `v_add_nc_u32 v4, 7`，`0x06dc` 乘 `0x3a000801`（2/4095） | 改为 $c=(q\cdot\tfrac{2}{4095}-1)\cdot 2^{e+7}$（步长 $2^{e+8}/4095$，$e=0$ 时约 6.25 cm）；补 `count - 1` 计数编码；三角流 `[31:21]` Meshlet ID 标注为“离线解析所得，ISA 未见读取” |
| C-3 | 卷一 §8.2 512 B 光源结构体 | 同一条目混用 CPU 侧（含 16 B 头）与 GPU 侧偏移：位置 `+0x10`、标志 `+0x28`、`+0x3C` 为尺寸，与 `+0x3C[31:24]` 平面数自相矛盾 | 卷二 Part II §5.2（`CS_ClusterLightsWorldSpaceIntensityBased`）：`0x1ab8` 位置 `+0x00`；`0x1a84` 标志 `+0x18` 高 16 位（bit 21 / 24 / 27 / [31:30]）；`0x1b10..0x1b40` 胶囊长 `+0x2C`；`0x20c4..0x20e4` 平面数 `+0x3C[31:24]`；`0x20f0` 平面步长 32 B | 以 GPU 侧偏移重写；原 CPU 侧偏移保留为对照（位置 / 标志恰好整体 +0x10），Light Profile、bit 16 阴影开关、`+0x73` 阴影强度标注为“语料未读取，待证” |
| C-4 | 卷一 §7.3 `mrt2` | 编码写作 `v_sqrt_f32(1 - v_sqrt_f32(x))`，消费端“平方还原” | 卷二 Part II `0x0ce4..0x0db8`：$y=\sqrt{1-\sqrt{1-F_0}}$；精确逆 $F_0=1-(1-y^2)^2=a(2-a)$，$a=y^2$ | 更正编码与逆变换，并说明单层 `v_sqrt_f32` 实际用于 `mrt3.r` 有符号平方根视差压缩 |

### 2.2 Major

| 编号 | 位置 | 问题 | 汇编证据 | 修复 |
|---|---|---|---|---|
| M-1 | 卷一第 13 章 17 行表 | 13 行语料核全部为 `code_range` 修正前旧值（少计约 400 B 序言、69–84 条指令）；4 行不在语料却未标注；LDS 列把 `ds_swizzle_b32` 计为 LDS；无列定义 | 例：`CS_BatchCullMeshlets_Prev` 10,616 B / 2,111（旧 10.2 KB / 2,028）；`CS_ProjDecalResolve_Scalarized` 27 条 `ds_*` 全为 `ds_swizzle_b32`；`DIFFRACTION_GLOBAL_GLINTS` 18 条同理 | 13 行精确重计（字节级），4 行标 †，LDS 列标 swz，补列定义与新旧口径表注；表名“17 行”保持不变 |
| M-2 | 卷一 §8.1 微光学 `TL_PS` 子表 | “18 次 LDS 共享内存操作”“18×EXP”；超越函数列未说明含 `rcp/rsq`；4 行中 3 行不在语料 | `DIFFRACTION_GLOBAL_GLINTS`（31,692 B / 5,765）：18× `ds_swizzle_b32`、EXP = 2、89 次 `sin/cos/sqrt/exp/log` + 165 次 `rcp/rsq` = 254 | 更正表头与正文；语料行改精确值并保留旧值；3 行标 †，列出语料可复核的 6 个同族变体 |
| M-3 | 卷一 §10.1 双路径贴花表 | 规模、RFL、SALU、SMEM、BUF 全为旧值，百分比随之错误；“27×LDS”实为 `ds_swizzle` QUAD_PERM 导数守卫；缺峰值 VGPR | `Scalarized` / `Vectorized`：13,120 B / 2,529 vs 13,152 B / 2,540；RFL 83 / 52；SALU 515 / 429；SMEM 113 / 82；BUF 50 / 80；VGPR `v71` / `v116` | 全部按语料重计（+59.6% / +20.0% / +37.8% / −37.5%），补 VGPR 72 vs 117 行与双端 Tile 队列机制说明 |
| M-4 | 卷一 §8.1、第 13 章 `BLURTRANSMISSION` | 描述为“多级高斯模糊背缓冲采样” | 卷三 Part XV：`TL_PS_..._BLURTRANSMISSION_42ad1e50`（20,756 B / 3,810）为 128×128×8 时空蓝噪声 + 2×2 双边权重 WRS 采样 `R9G9B9E5` 透射缓存（`t413`） | 保留原文并追加 ISA 纠偏 |
| M-5 | 卷一第 1 章表、Mermaid、§10.3 `firevbuffer` | “独立火焰 V-Buffer” | 卷三 Part XI：`CS_EntityFireClassify`（510）+ `CS_EntityFireResolve_Scalarized`（2,940）为 V-Buffer 延迟实体焦化表面合成，读写 5-RT G-Buffer | 三处改为“延迟实体焦化 V-Buffer”，§10.3 补机制说明 |
| M-6 | 卷一第 1 章表 `cascadeshadows_rendering` | “Compute 分块级联阴影光栅化” | 卷三 Part XII：`CS_ShadowRenderTiledCascades`（5,814 条）0 循环、不读顶点 / 索引缓冲，为 16×16 延迟分块阴影接收核 | 改为 16×16 延迟分块级联阴影接收 |
| M-7 | 卷一第 1 章表、§12.1 `compute_graph_ops` | “通用 GPU 计算图原语”，未与面部 HSS 关联 | 卷三 Part XIV / XIII：`CS_MatMulOperation` 32× `v_pk_fma_f16` + 32× `v_pk_mul_f16`；`CS_SiluOperation` `0x0078` `v_pk_max_f16 ..., 0xc900`（−10.0h）；HSS 提取核 5× `v_cvt_f32_f16` + 3× `v_fma_mix_f32` | 改为原生 FP16 张量图引擎，§12.1 补 HSS 消费关系 |
| M-8 | 卷一第 1 章表、Mermaid、§2.1、§12.2 FSR | 泛称“AMD FSR” | 卷三 Part XVI：FidelityFX 4.1.1 Provider `FSR4_Int8`，29 核（24 Wave32 + 5 Wave64）、27,271 条 `v_dot4_i32_i8`，其中 89 条 `op_sel` 半字交换 | 四处统一为 FidelityFX 4.1.1（`FSR4_Int8`）并补 INT8 推理规模 |
| M-9 | 卷一 §11.1 `CS_SweepX/Y` | 仅写“求解浅水波动方程”，未同步卷三对 ADI 说法的纠偏 | 卷三 Part X：1D 维分裂守恒有限体积 HLL Riemann 求解器（`0x40485a09` = 3.130495 = $\sqrt{9.8}$，`0x40c85a09` = $2\sqrt{9.8}$ 干床波速） | 补 HLL / LeVeque 波动传播形式与干湿床说明 |
| M-10 | 卷一 §6.1 `CS_FinalGather` 16 变体 | 4 个开关被解释为“焦散 / Checkerboard / 高光 / 体素” | 卷二 Part V §5.5 `0_0_0_0` vs `1_1_1_1` 逐块 diff：A = SSS 分流 + Christensen-Burley 背光透射，B = Bent Normal + L2 SH + 镜面 AO，C = `DeferredGather` 4-Tap 双边上采样（`0x2afc..0x2f8c`），D = 6-5-5 探针高度 / 天空可见度（`0x3980..0x3ab4`） | 以 ISA 语义替换，原推测保留为对照 |
| M-11 | 卷一 §6.2 `PropagateProbeShadingSignal` | “沿邻域探针传播脏信号” | 卷二 Part V：75 条指令，仅 `0x0144` 1 条 `image_load` + `0x0164` 1 条 `image_store`（同坐标），无邻域循环；`0x011c..0x0134` 边界谓词逻辑反转 | 追加 ISA 实证边界说明 |
| M-12 | 卷一 §4 Step 4、第 13 章、§14 | `OneOver4RPP_Tiled`（137.6 KB / 26,376）为全库旧口径且不在语料；配套核名 `CS_RTDistantShadowTraceTemporalUpsample4X32`、`CS_DenoiseShadowMaskLDSPoissonDiscPacked` 与语料不符 | 语料同族 `CS_RTShadowTrace32TemporalHQ_OneOver8RPP`：78,196 B / 14,341 / 12× `image_bvh_intersect_ray` / 188× RFL / 48 条 `ds_*`；语料核名为 `CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32` 与 `CS_DenoiseShadowMaskPoissonDiscPacked`（仅 2 条 `ds_write_b32`） | 标注旧口径并给出语料同族数据；更正两个核名。审计指令中提到的“239 KB 变体”在仓库与语料中均无出处，无法证实或证伪，未写入正文 |
| M-13 | 卷一 §7 标题、§7.1、第 1 章表、Mermaid | “6-MRT / 5–6 MRT”；样本 `aa739e09` 不在语料；`mrt3.zw` 描述为两枚独立 ID | `PS_DeferredTextured_05defce3`：`0x0d78..0x0dfc` 仅 `exp mrt0..mrt4 compr`；`0x0170` `s_setreg HW_REG_MODE(2,2) = 3`（RTZ）；卷二 Part II：`mrt3.ba` = 16-bit 实体索引（stride 48 B） | 统一为 6-Surface（5 MRT + D/S）；标注样本口径并给出语料同族；更正 `mrt3` 语义；补 5 合 1 `CS_DepthProcessing` |
| M-14 | 卷一标题 9、目录、§9、第 1 章表、Mermaid、第 13 章 | `hair_resolve` “8 档分块 / 最低档 / 最高档”暗示质量分级 | 卷二 Part III：`Tiled_0` vs `Tiled_7` 逐块 diff 证实为 3 个正交特性（火焰体素 / 毛发贴花 / RMW 软混合）的 3-bit 特征分桶 | 统一改为“3-bit 特征分桶（8 变体）”，第 13 章角色描述改为 `0b000` / `0b111` |
| M-15 | README、卷一第 15 章 Part VIII | `12 核 / 5,333 指令` | 清单 `dir08_water_atmo_postfx`：12 核 / 5,433 指令 | 两处改为 5,433 |

### 2.3 Minor

| 编号 | 位置 | 问题 | 汇编证据 | 修复 |
|---|---|---|---|---|
| m-1 | `dir10` §`CS_SweepX` 伪代码（卷三 Part X） | 左干床区间 `[0x02dc..0x02f0]` 抄自 `CS_SweepY`，`0x02dc` 落在 8 字节指令中间 | `CS_SweepX`：`0x02d8` `v_mul_legacy_f32 ..., 0x40485a09`（8 B），`0x02e0` `s_and_saveexec_b64` | 改为 `[0x02e0..0x02f0]` |
| m-2 | `dir05` §5.3.3 伪代码（卷二 Part V） | `[0x02e8..0x04a4]` 起点落在 VOP3 指令中间 | `CS_DeferredGather_Shared_Wave32`：`0x02e4` `v_fma_f32`（8 B），`0x02ec` `s_waitcnt` | 改为 `[0x02ec..0x04a4]` |
| m-3 | `dir12` §7 阶段 C（卷三 Part XII） | `[0x4d38..0x5360]` 起点落在 `s_load_dwordx8` 中间 | `CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace`：`0x4d34` `s_load_dwordx8 s[44:51]` | 改为 `[0x4d34..0x5360]` |
| m-4 | `dir12` §1.2 阶段 A | 2/4095 写作 `0x3a000400`（语料中不存在） | 语料一律为 `0x3a000801`（`CS_GenerateNormalConesFirstPass` `0x00c8`、`Tiled_7` `0x3058`、`OneOver8RPP` `0x0774` 等） | 改为 `0x3a000801` |
| m-5 | `dir12` §6 阶段 B | 0.0721 写作 `0x3d93dd98`（语料中不存在） | 语料为 `0x3d93a92a`（`Tiled_0` `0x1ccc`、`CS_Primary_Shade` `0x1745c` 等） | 改为 `0x3d93a92a` |
| m-6 | 卷一 §3.1、§4、§6.1、§11.1、§12.1、§12.2、§14、Mermaid | 多处单核规模为旧值：VisHair 505、sr_tracing 25,268 B / 4,935、DeferredGather 7,672 B / 1,491、ReflectiveCaustics 7,252 B / 1,338 / 46、SSS 6,276 B / 1,243 / 15、TAA2 6,892 B / 1,181 / 32、CompressAndExtend 88 条及“14× + 14×” | 语料：580；25,684 B / 5,016；8,072 B / 1,565；7,652 B / 1,414 / 53；6,676 B / 1,312 / 20；7,296 B / 1,252 / 35；944 B / 167，18× `v_cmp_lt_f32` + 17× `v_lshl_or_b32` + 18× `image_load` | 全部更正，正文保留旧值并注明口径 |
| m-7 | 卷一 §9 | 核名笔误 `8hair_resolve_CS_ResolveToMirrorGBuffer`，且不在语料 | — | 改为 `hair_resolve:CS_ResolveToMirrorGBuffer` 并标注口径 |
| m-8 | 卷一 §10.2 `DefragHeap` | 列 8 个 Pass 而未说明语料仅还原 5 个 | 卷二 Part VII：`DefragPrepass` 106 / `ProcessFreeRequests` 313 / `ComputeRelocations` 565 / `Defrag` 307 / `RelocateAllocations` 153 | 追加注释说明其余 3 个未入语料 |
| m-9 | 卷一 §3.1、§4、§11.1 | 未同步卷三结论：`MS_` / `MSNC_` 零 LDS 零逐三角剔除、`TemporalResolve2_Water` 85 份尾部克隆、30.72 km × 34.82 km 海洋边界与 44 B 三棱柱、`alphaResolve` 2-Layer `RGB655` K-Buffer OIT、`WindNew` 6 类气动尾流 | 卷三 Part XV / XII / X / XIV / XI；生产者 `CS_SurfacePrimitivesOptimized` `0x7130` × `0x3870f0f1`（1/17408）、`0x7144` × `0x38888889`（1/15360） | 分别补入卷一对应章节 |
| m-10 | 卷一目录第 12 项 | 目录锚点与标题文本不一致（标题为“拉伸皱纹 / Material-Tile SSS / 泪膜标志”），链接失效 | — | 标题改为与目录一致的“（拉伸皱纹/Material-Tile SSS/泪膜标志位）” |
| m-11 | README 首段 | “566+ 独立命名模块”与卷一 / 卷二的“686 个官方内部 `.fx` 模块”不一致 | 全库统计，语料无法裁决 | 与三卷统一为 686 |
| m-12 | 8 个分章表格行（`dir04` ×2、`dir07`、`dir10`、`dir12`、`dir13` ×2、`dir16`）及其卷内镜像 | 代码段或公式中未转义的竖线把 GFM 表格切出多余列 | — | 代码段内改为 `\|`，公式内改为 `\lvert … \rvert` |
| m-13 | 卷一第 10 / 13 章、`dir07`（卷二 Part VII） | 未转义缓存记号 K\$ / V\$ 共 15 处，正文中会被 KaTeX 当作公式起点吞掉后续文本 | — | 统一改为 K-Cache（标量常量缓存）/ V-Cache（向量 L0 缓存） |

### 2.4 Cosmetic

| 编号 | 位置 | 问题 | 修复 |
|---|---|---|---|
| x-1 | 卷二、卷三前言 | GFM Alert：卷三 `[!IMPORTANT]` 与正文同行；两卷均把 `[!NOTE]` 叠在同一引用块内，渲染为字面文本 | 标记独占一行，两个 Alert 间插空行拆分 |
| x-2 | 卷二前言 | “共 8 卷”用词与“卷二”自身冲突 | 改为“共 8 个 Part（Part I – Part VIII）” |
| x-3 | README 文档表、卷一第 15 / 16 章 | 卷体量统计（行数 / KB）随修订失效 | 脚本按当前文件重算（行数 = 换行符数，KB = 字节 / 1024 向上取整） |
| x-4 | README 导航、卷一第 15 / 16 章、卷二 / 卷三目录 | 51 处 `#Lxxx-Lyyy` 行锚及其显示文本、“N 行”计数因行数变化失效 | 按 Part 身份（而非旧数值）映射并重算，全部精确指向 `# Part` 标题行 |

---

## 3. 8 项跨卷二进制契约矩阵

| # | 契约 | 生产者 → 消费者 | 关键汇编证据 | 结论 | 文档修正 |
|---|---|---|---|---|---|
| 1 | 6-Surface G-Buffer：24-bit `12+12` 八面体法线（量化 2047.5 / 解码 2/4095）、`sqrt(1 - sqrt(1 - F0))`、RTZ 陷阱 | `PS_DeferredTextured`（卷二 Part II）→ `CS_GenerateNormalConesFirstPass`、`hair_resolve`、`rtdirectionalshadows` 等 | `05defce3`：`0x0170` RTZ 模式、`0x0d78..0x0dfc` `exp mrt0..mrt4 compr`；消费端 `0x00c8` / `0x00d4` `v_fma_f32 ..., 0x3a000801, ..., -1.0` | PASS | 卷一 C-4、M-13（5 MRT + D/S、逆变换） |
| 2 | 16 B Meshlet 描述符：18-bit 法线锥、FP16 半径、7+7+7 三角流、中心解码 | 离线几何页 → `CS_BatchCullMeshlets_Prev`（卷二 Part I） | `0x05f4` / `0x0600` / `0x065c` `v_fma_f32 ..., 0x3d020821, ..., -1.0`；`0x067c` / `0x0694` 指数 + 7；`0x06dc` × 2/4095 | PASS | 卷一 C-2（中心公式、`count - 1`、`[31:21]` 未证实） |
| 3 | 64-bit SMH Hair V-Buffer `[depth24 \| partIdx13 \| segIdx23 \| lod3 \| isCS1]` | `CS_VisHair` / `PS_HairStrandVBuffer` → `hair_resolve:Tiled_0..7`（卷二 Part III） | `CS_VisHair`：`0x0b8c` `image_load` 软件 Early-Z 先于 `0x0bdc` `image_atomic_umax v[23:24]`（64-bit）；硬件路径 `0x015c` `exp mrt0 ... compr` | PASS | 无 |
| 4 | 离线 BVH4 与 `sr_tracing` 4,608 B 旋转 LUT / 负偏移父指针 | 离线 `core_bvh4.rpf` → `sr_tracing`（卷二 Part IV）↔ 卷三 Part XVI | 常量池 1,152 dword = 2 × 64 × 3×3，两半完全相同；$\max\lvert AA^\top - I\rvert = 1.9\times10^{-7}$、$\det = 1$；按 `idx = ix + 4iy + 16iz`、22.5° 步长拟合 $R_x R_y R_z$ 误差 $9.5\times10^{-8}$；三个遍历核 2 KB LDS 栈布局一致 | PASS | 无 |
| 5 | 6 B 命中 Surfel | `spec:CS_RaytracingResolve`（卷二 Part IV）→ `CS_Primary_Shade`（卷三 Part XII） | 生产者 `0x2b2c..0x2b94` 6× 类型化 `buffer_store_format_xyzw ... idxen`（1 B 元素视图）；消费者 `0x0554..0x0590` 6× `buffer_load_format_x idxen`；房间号与 b5 bit7 优先位两侧一致 | PASS（布局一致） | `dir12` 消费端伪代码位域整体更正（C-1） |
| 6 | 44 B 2.5D 水面三棱柱 | `CS_SurfacePrimitivesOptimized`（卷三 Part X）→ `CS_NearPlane` / `CS_ClassifyTiles` / `CS_NearPlaneTileClassification`（卷二 Part VIII） | 生产者 `0x7c28..0x7c90` 11× `buffer_store_dword` offset 0..40；`0x7128` + 4096、`0x7130` × 1/17408、`0x7144` × 1/15360、`0x7c50..` + 300.0；消费者 `0x012c` / `0x034c` / `0x015c` `s_mul_i32 ..., 44` | PASS（30.72 km × 34.82 km 成立） | 卷一 §11.1 补同步（m-9） |
| 7 | `DefragHeap` 无锁 GPU 堆（魔数、7-bit ABA、Footer 切分） | `vfx_triangleClip:CS_DefragHeap_*`（卷二 Part VII）↔ `CS_UpdateProjDecalTrails`（卷三 Part XI） | `Defrag`：`0x0138` `s_mov_b32 s39, 0xf0070000`、`0x0244` `buffer_atomic_cmpswap ... glc`、`0x0334..0x0598` `buffer_atomic_umin`；`RelocateAllocations` `0x0204` / `0x02d4` `umin`；消费者 `0x4d9c` `umin`、`0x4e18` / `0x4e74` `cmpswap glc` | PASS with notes | 卷一 §10.2 注明 8 个 Pass 中仅 5 个在语料（m-8） |
| 8 | `compute_graph_ops` FP16 张量池 → 面部 HSS | `CS_MatMulOperation` / `CS_BiasedDotOperation` / `CS_SiluOperation` / `CS_QuantizeU8Operation` / `CS_NLargestU8Technique`（卷三 Part XIV）→ `CS_BlendshapeTranslationsHSSGraphOutputExtract`（卷三 Part XIII） | MatMul 32× `v_pk_fma_f16` + 32× `v_pk_mul_f16`、`ds_write2_b32` ×8 / `ds_read2_b32` ×16；SiLU `0x0078` / `0x0084` `v_pk_max_f16 ..., 0xc900`（−10.0h）+ `0x00b8..` `v_exp_f16`；Top-K 20× `ds_add_rtn_u32`；HSS 5× `v_cvt_f32_f16` + 3× `v_fma_mix_f32` | PASS with notes | 卷一第 1 章 / §12.1 补同步（M-7）；MatMul 的 16 KB LDS 容量在 `.asm` 头部无字段可证，属文档陈述（最大 `ds_*` 偏移为 225 dword） |

---

## 4. 中英术语统一表

| 中文统一译名 | English | 使用说明 |
|---|---|---|
| 标量常量缓存（K-Cache） | scalar constant cache | 取代缓存记号 K\$，避免触发 KaTeX |
| 向量 L0 缓存（V-Cache） | vector L0 cache | 取代 V\$ |
| 本地数据共享（LDS） | Local Data Share | 仅指 `ds_read*` / `ds_write*` / `ds_*_rtn` 等真实存取 |
| 跨通道置换 | cross-lane swizzle（`ds_swizzle_b32`） | 走 DS 管线但不读写 LDS 存储，不得计入 LDS 用量 |
| 标量化提升 | scalarization（`v_readfirstlane_b32`，RFL） | — |
| 瀑布循环 | waterfall loop | — |
| 可见性缓冲 | Visibility Buffer（V-Buffer） | — |
| 延迟实体焦化 V-Buffer | deferred entity charring V-Buffer | `firevbuffer` 的统一称谓（非体积火焰） |
| 延迟分块阴影接收核 | deferred tiled shadow receiver | `CS_ShadowRenderTiledCascades`（非几何光栅化） |
| 6 表面 G-Buffer | 6-Surface G-Buffer（5 MRT + Depth/Stencil） | 取代“6-MRT / 5–6 MRT” |
| 特征分桶（8 变体） | 3-bit feature bucket | 取代 `hair_resolve` 的“8 档 / 最低档 / 最高档” |
| 加权蓄水池采样 | Weighted Reservoir Sampling（WRS） | `BLURTRANSMISSION` |
| 共享指数格式 | shared-exponent `R9G9B9E5` | — |
| 2 层 K 缓冲顺序无关透明 | 2-Layer K-Buffer OIT（`RGB655` 彩色透射率） | `alphaResolve:CS_AlphaOitResolve` |
| HLL 近似黎曼求解器 | HLL (Harten-Lax-van Leer) Riemann solver | `CS_SweepX/Y`；不得称 ADI / 三对角追赶 |
| 维分裂 | dimensional splitting | — |
| 三棱柱图元 | triangular-prism primitive（44 B，2.5D） | — |
| 八面体法线编码 | octahedral normal encoding | — |
| 法线锥 | normal cone | — |
| 父指针表（负偏移） | parent-pointer table (negative `offsetToParents`) | — |
| 重水化 | rehydration | 离线 BVH4 上传后 GPU 端重建 |
| 嵌入式常量池 | embedded constant pool（`s_getpc_b64` 相对寻址） | — |
| 坏字 | bad word（无法解码的 dword） | — |
| 代码区间 / 序言 | `code_range` / prologue | 旧统计漏计序言约 400 B |
| 尾部克隆 | tail duplication（CFG） | `CS_TemporalResolve2_Water` 85 份副本 |
| 张量图引擎 | tensor graph engine（FP16） | `compute_graph_ops` |
| INT8 点积 | INT8 4-way dot product（`v_dot4_i32_i8`） | FidelityFX 4.1.1 `FSR4_Int8` |
| 向零舍入 | Round Toward Zero（RTZ） | `v_cvt_pkrtz_f16_f32` 与 `HW_REG_MODE` |
| 压缩导出 | compressed export（`exp ... compr`） | — |
| 涡度约束 / 气动尾流 | vorticity confinement / aerodynamic wake | `WindNew` |
| 双端队列 | double-ended queue | 贴花 / 焦化 Tile 调度 |
| 旧口径（†） | legacy full-library statistic | 未进入 132 核语料、不可逐条复核的数值 |

---

## 5. 总体评估与边界声明

### 5.1 总体评估

- **卷二 / 卷三（逐条反编译部分）质量高**：389 处十六进制常量断言 0 处数值不符，3,543 处 PC 引用中真实错误仅 3 处，8 项跨卷二进制契约全部在生产者与消费者两侧的汇编中成立；分章与卷正文始终逐行一致。本次唯一的 Critical 级卷三缺陷是 `CS_Primary_Shade` 6 B Surfel 消费端伪代码的位域（布局契约本身成立，是文字还原写错）。
- **卷一是主要风险源**：它成稿早于 `code_range` 修正与卷二 / 卷三的多项 ISA 纠偏，因此出现了系统性旧统计（固定少计序言）、按函数名推测语义（`FinalGather` 开关、`firevbuffer`、`cascadeshadows_rendering`、`PropagateProbeShadingSignal`）、CPU / GPU 偏移混用以及若干公式误记。本次已逐条与卷二 / 卷三对齐，并对无法复核的数值统一加注 † 或“全库旧口径”。
- **格式层面**：修复后 0 断链、0 表格断列、0 KaTeX 错误、0 emoji、0 本地路径泄露、0 未转义缓存记号，51 处行锚全部精确。

### 5.2 边界声明

1. **语料边界**：一切结论只对 132 枚语料着色器负责。全库统计（26,503 容器、686 模块、28,164 条 PSO、全库 Wave 分布、`billboard_nobump` 84.9 KB、`OneOver4RPP_Tiled` 137.6 KB、`aa739e09` 样本等）、CPU 侧结构体字段与离线资产统计（BVH4 272,864 棵树、BCPack、TTPF 池）无法用语料逐条复核，本审计只检查其跨卷一致性。审计指令提到的“239 KB 变体”在仓库与语料中均无出处，既未证实也未证伪。
2. **语义边界**：汇编只能证明位置、宽度与数据流。例如 Surfel b4 bit6 沿用原文“水下”命名，汇编只证明它是独立标志并参与 `0x083c` 处的掩码；bit1 标志语义未定。这类条目均已在正文注明。
3. **启发式边界**：PC 检查器余下的 110 条 ALIGN 是“区间终点指向 8 字节指令的字面量字”这一书写惯例，不构成错误；59 条 SIBLING 与 7 条落在同族变体指令边界上的 ALIGN_LO 均出现在两变体对比段落；另 17 条 ALIGN_LO 是被误当作 PC 的常量缓冲 / 结构体字节偏移（如 `[0x10..0x1C]`）。上述均经抽查确认为误报，未改动正文。文档中 20 个在 `.asm` 中找不到字面量的 8 位十六进制常量，来自 BVH 头、BCPack、FSPX 等二进制数据或通用掩码（如 `0x40000000`），不属于指令常量。
4. **容量边界**：`CS_MatMulOperation` 的 16 KB LDS 来自文档陈述，`.asm` 头部无 LDS 容量字段可证。
5. **渲染边界**：Markdown 检查由自研脚本按 GFM 表格、GFM Alert 与 KaTeX 规则模拟完成，未在 GitHub 实际渲染环境中逐页目检。
6. **版本库边界**：所有修改仅为工作树文件编辑，未执行 `git commit` / `git push`；改动可用 `git diff` 审阅。
