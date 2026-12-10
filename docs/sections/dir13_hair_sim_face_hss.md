# 方向 13：SMH 毛发物理约束求解、双四元数子丝插值、GPU 发饰绑定、角色面部 HSS 闭环与主蒙皮核（RAGE 9 RDNA2 逐条反编译报告）

本报告对目录 `dir13_hair_sim_face_hss/` 内的全部 **11 个 RDNA2 Compute Shader 汇编转储文件**（合计 **9,394 条指令**，0 bad words，外加 `smh_gen_16` 内嵌的 **512B 常量池**）进行 100% 逐条通读与算法级伪代码还原。所有结构偏移、浮点常量、位域布局与 PC 区间 `[0xXXXX..0xYYYY]` 均严格对照原始 ISA 指令验证。

---

## 一、11 核全局总览与数据流架构

### 1.1 着色器清单（精确 Header 统计）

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

### 1.2 两大管线闭环拓扑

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

## 二、SMH 共享数据结构逆向布局（跨 `smh_sim_0` / `smh_gen_16` / `smh_accessory`）

### 2.1 `SMHInstanceData`（SRV `reg=71`，`s4 + 0x2a0`，步长 `0x150` = 336 字节）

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

### 2.2 `SimVertex`（UAV `reg=6`，`s4 + 0x420`，步长 36 字节）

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

### 2.3 `GuideSkinVertex`（SRV `reg=73`，`s4 + 0x1e0`，步长 16 字节）

```c
struct GuideSkinVertex {        // 16 bytes (4 dwords)
    uint16 safePos[3];          // +0x00..+0x05: UNORM16x3 安全回退/贴合位置（NaN 恢复 & 碰撞回弹目标）
    uint16 targetPos[3];        // +0x06..+0x0b: UNORM16x3 蒙皮目标引导位置（XPBD 锚定目标）
    half   splineLengthScale;   // +0x0c..+0x0d: 引导丝长度缩放因子（乘以每段 fp16 静息长度）
    uint16 pad;                 // +0x0e..+0x0f
};
```

### 2.4 `ColliderDesc`（SRV `reg=20`，`s4 + 0x2c0`，步长 80 字节 = `0x50`）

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

## 三、SMH 毛发物理约束求解器 4 核逐条反编译

![图 22 · 单波发丝 DFTL 求解器与面部零邻接表法线 / 皱纹机制](../figures/fig22_smh_wave32_dftl_and_facial_wrinkle.svg)

### 3.1 `smh_sim_0:CS_WavePerSplineConstraint_32`（284 insns，Wave32，零 LDS 跨 Lane 求解）

这是本方向最具架构亮点的核心着色器。**重要事实核验**：逐条检查全部 284 条指令后确认，该核**完全未使用任何 LDS (`ds_*`) 或 `ds_bpermute_b32`**，而是利用 RDNA2 **Wave32 单波 32 通道对齐单根引导丝（`numVertsPerSpline <= 32`）**的特性，将整根发丝的全部顶点常驻于 32 个 Lane 的 VGPR 中，通过 **`v_readlane_b32`** 将当前步 `k` 和下一步 `k+1` 的顶点状态以 1 周期开销广播至 SGPR，全波无分支同步执行 **Dynamic Follow-The-Leader (DFTL，Müller et al. 2012) + 双向子段拉伸张力回传**，仅用 **`v_cndmask_b32`** 写回 Lane `k` 与父 Lane `k-1` 的 VGPR，最终合并为一次 32-wide 连续内存写回。

#### 关键算法细节与常量解码
1. **自适应时间步长 (`[0x0228..0x02cc]`)**：`dt = max(1/360.0, root_dt_u12 != 0 ? root_dt_u12 / 4095.0 : f16(inst[0x3c]))`（`0x39800801 = 1/4095`，`0x3b360b61 = 1/360`）。
2. **帧率自适应 DFTL 阻尼增益 (`[0x02fc..0x0344]`)**：
   - `fpsScale = saturate(1.165 - 9.9 * dt)`（`0x3f951eb8 = 1.165`，`0xc11e6667 = -9.9`；注意 60Hz `dt=1/60` 时恰好为 `1.000`，30Hz 时为 `0.835`）。
   - 依据 `SimVertex.flags` 的 **bit 30 (`bIsUnderwater`)** 为每个顶点选择水下阻尼 `wetDamping = inst[0xc4]>>16` 或空气阻尼 `dryDamping = inst[0xa0]&0xff`，得到 `alpha[i] = fpsScale * (damping / 255.0)`。
   - **双向子段拉伸反馈系数**：`pullGain = saturate(900.0 * dt^2) = saturate((30.0 * dt)^2)`（`0x44610000 = 900.0`，30Hz 为 `1.0`，60Hz 为 `0.25`）。
3. **NaN / Inf 硬件分类自愈 (`[0x0598..0x0650]`)**：
   - 使用 `v_cmp_class_f32 ..., 0x1f8`（掩码 `0x1f8 = ±Normal | ±Subnormal | ±Zero`，即精确 `isfinite()`）检查 `pos.xyz`；只要任意分量出现 NaN/Inf，立即将 `pos` 与 `prevPos` 重置为 `GuideSkinVertex.safePos` 并清零 `vel` 与权重。

#### 完整伪代码还原（标注精确 PC 区间）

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

### 3.2 `smh_sim_0:CS_SolvePerSplineConstraint`（317 insns，Wave32，标量回退核）

该核以 `(8,1,1)` 线程组派发（`002c: v_lshl_add_u32 v0, s10, 3, v0`），**1 线程串行处理 1 整根引导丝**（适用于超过 32 顶点的超长发丝或小批次调度）。其物理公式与 `CS_WavePerSplineConstraint_32` 完全逐项一致：
- `[0x0000..0x01b8]`：边界检查 + 解包根顶点 `safePos[0]` + 加载根 `SimVertex[0]`。
- `[0x01bc..0x031c]`：准备 `dt`, `invDt`, `fpsScale = saturate(1.165 - 9.9*dt)`, `pullGain = saturate(900*dt^2)`, `L_total`, `L_1`, `M_prevToCurr`；并预加载 `SimVertex[1]`。
- `[0x0320..0x0664]`：循环 `k = 1 .. numVerts - 1`：
  - 每轮直接从 VRAM 加载 `SimVertex[k+1]`、段长 `L_{k+1}` 及 `safePos[k]`（`036c..03d4`），随后对顶点 `k` 执行完全相同的双向拉扯 + 距离投影 + DFTL 速度修正（`0404..0638`）。
  - 利用 `v_fma_mixlo_f16`（`0574, 057c, 05a4`）直接以 FP16 对上一轮暂存的父顶点速度 `vel[k-1]` 施加 `-(alpha_k/dt) * deltaP_k` 冲量，并立即流式写回 `SimStateUAV[k-1]`（`0640..065c`）。
- `[0x066c..0x06fc]`：写回末尾发梢顶点 `numVerts - 1`（带 `v_cmp_class_f32 0x1f8` NaN 自愈），并将根顶点 `SimStateUAV[root].vel`（`offset:24`）写 0。

**与核 2 的架构对比**：核 3 在循环内部每顶点产生 5 次非合并 VRAM 读 + 4 次 VRAM 写，且存在跨迭代内存依赖链；核 2 通过 Wave32 `v_readlane_b32` 消除全部中间内存读写，将访存压缩到首尾各 1 次 32-wide 合并事务。

### 3.3 `smh_sim_0:CS_EstimateStartPosition`（918 insns，Wave32，初始/重置姿态估计器）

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

### 3.4 `smh_sim_0:CS_SolvePerVertConstraint`（1,375 insns，Wave64，XPBD 外力 + 连续扫掠 CCD）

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

#### 6 类碰撞体原语与 CCD 扫掠解析（`[0x0884..0x1b3c]`）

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

## 四、`smh_gen_16:CS_InterpolateStrands`（2,021 insns + 512B 常量池破译）

该核以 `(32,1,1)` 派发（`v30 = (s10 << 5) + v0`），**1 线程生成 1 根完整渲染子发丝**（支持高达亿级发丝的按需生成），直接输出对接卷二方向 3 `CS_VisHair` 的 12B `StrandHeader` 与 16B `StrandVertex`。

### 4.1 内嵌 512B 常量池精确破译

指令 `[0x0960..0x096c]` 通过 `s_getpc_b64 s[0:1]; s_add_u32 s0, s0, 0x2128` 寻址代码末尾的 **512 字节（128 dword = 64 个 `float2`）内嵌常量池**，全核在两处以 **`(pcg_hash(seed) & 63) * 8`** 进行 `global_load_dwordx2` 查表：

- **数据结构**：`static const float2 g_Rand2D[64]`，所有 128 个浮点分量均严格分布于 `[-0.998047, +0.974120]`（由 `rand() / 32767.0 * 2.0 - 1.0` 生成的 `[-1, 1]^2` 均匀 2D 随机向量表，64 对中 16 对模长 `r > 1.0`，符合均匀正方形 `1 - pi/4 = 21.5%` 理论占比，最大模长 `1.385332`，最小模长 `0.072586`）。
- **前 8 项解码样本**：
  - `[0] = (-0.610766, +0.449018)`, `[1] = (-0.343364, -0.941099)`, `[2] = (+0.897336, -0.923521)`, `[3] = (-0.072298, +0.386516)`
  - `[4] = (+0.270974, -0.138036)`, `[5] = (+0.267190, -0.874813)`, `[6] = (-0.757622, -0.492110)`, `[7] = (-0.995300, +0.096774)`
- **两处精确用途**：
  1. **`[0x0a6c..0x0ad0]`（子丝横截面 2D 散射/簇偏移）**：以子丝种子经 **PCG-RXS-M-XS-32**（`pcg_hash`，常量 `0x2c9277b5 = 747796405`, `0xac564b05 = 2891336453`, `0x108ef2d9 = 277803737`，与 Jarzynski & Olano JCGT 2020 逐位一致）取出 `g_Rand2D[idx]`，作为头皮切面局部坐标 `(u, v)` 乘以毛囊半径 `follicleRadius = byte1 * 0.001m` 及各向异性缩放 `(spreadScaleU, spreadScaleV)`，决定子丝相对主引导丝的径向离散位置。
  2. **`[0x19d8..0x1a84]`（扁平丝带随机法线朝向）**：当 `AssetBuf[32] != 0` 且扭转模式 `(AssetBuf[80] & 7) == 2` 或 `3` 时，再次用 `pcg_hash` 索引 `g_Rand2D[idx2]`，在引导丝法平面内构造随机单位丝带法线 `normalize(rx * T_guide + ry * B_guide)`，并取下一轮 `pcg_hash & 1` 作为 1-bit 丝带翻转标志（写入根顶点 `dword3` bit 4）。

### 4.2 逐阶段算法与精确伪代码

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

### 4.3 16 字节 `StrandVertex` 输出位布局（直连卷二方向 3 `CS_VisHair`）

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

## 五、`smh_accessory:CS_GenerateAccessories0`（1,043 insns，Wave64，GPU 发饰实时绑定）

该核为附着在动态头发上的发夹、发圈、发珠等刚体发饰实时生成**当前帧 + 上帧双帧刚体变换**（支持 TAA 与运动模糊）。

### 5.1 核心机制与正交帧构造（非 Bishop Frame，采用 8 骨骼 Gram-Schmidt 稳定参考轴！）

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

## 六、角色面部 HSS 表情图提取 / 无邻接法线重构 / 皱纹拉伸闭环（`ped_standard_head_cs` 4 核）

### 6.1 共享 24-24-16 轴向置换量化格式（跨 `ped_standard_head_cs` 与 `ped_skinning_cs`）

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

### 6.2 `CS_BlendshapeTranslationsHSSGraphOutputExtract`（348 insns，Wave64）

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

### 6.3 `CS_ReconstructBlendshapeNormals`（211 insns，Wave64，无邻接表 O(1) 实时法线重构）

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

### 6.4 `CS_AccumStretchMeshlet`（318 insns）与 `CS_FinalizeStretch`（129 insns）— 动态皱纹图拉伸/压缩闭环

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

## 七、`ped_skinning_cs:CS_PedStandardSkinning_0`（2,430 insns，Wave32，角色主蒙皮核）

### 7.1 架构特征与代码体量说明
- **蒙皮算法**：**纯 4 骨骼 `float3x4` 双帧线性混合蒙皮 (LBS)**（非双四元数，也无 BlendShape——面部 BlendShape 由独立 `ped_standard_head_cs` 管线处理）。对骨骼 1、2、3 使用嵌套 `s_and_saveexec_b32` + `v_cmpx_lg_f32 0, w_i` 零权重早退跳过显存读取。
- **2,430 指令成因验证**：通过脚本逐指令比对确认，LLVM 编译器将服装遮挡剔除的 4 个分支出口（`s29 < 0` 无遮挡表、`cb[8]==0` 无剔除属性、`slotA&slotB==-1` 无激活槽、以及通过遮挡测试的存活顶点）全部**尾部克隆**（`L_0404`, `L_0710`, `L_104c`, `L_2740` 四个完整蒙皮块指令逐条 100% 相同）。

### 7.2 完整伪代码还原（含服装剔除、双模式 TBN 解码与三档输出格式）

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

## 八、关键架构结论与跨方向接口核对

1. **SMH 物理求解器（`smh_sim_0`）**：采用 **“局部空间 XPBD 外力/锚定 + 扫掠 CCD（核 4）→ 零 LDS 单波 Wave32 DFTL 约束（核 2）”** 两段式架构。不仅完整内置了**空气二次压差横流风阻 `(T×U)×T`**，还内置了完整的**水下物理模型（5cm 水面过渡斜坡 + 浮力 + 线性粘性水阻 + 水面高度钳制 + 独立干/湿阻尼）**与 6 类外排斥/内包容（帽檐/头盔）碰撞原语。核 2 依靠 `v_readlane_b32` 替代 LDS 与 `ds_bpermute_b32`，在 32 顶点以内实现每顶点 1 读 1 写的零 LDS 吞吐上限。
2. **亿级子丝插值（`smh_gen_16`）**：512B 内嵌常量池被完全破译为 **64 项 `[-1, 1]^2` 2D 随机向量 LUT (`g_Rand2D[64]`)**，配合 **PCG-RXS-M-XS-32** 哈希与 16 关键帧 `u8` 簇化曲线、**并行输运双四元数混合蒙皮 (DQ-PTS)** 和 4 关键帧丝带扭转，生成严格 16 字节对齐的 `StrandVertex`（交错 `u16_unorm` 位置与 `fp16` 引导帧间速度增量 + `fp16` 累积弧长 + 14-bit 八面体丝带法线 + 2-bit 属性），与卷二方向 3 `CS_VisHair` 无缝对接。
3. **发饰绑定（`smh_accessory`）**：采用 3 级剔除（256-bit 位图 + 剪发长度图 + 动态遮罩纹理链）+ 多引导丝弧长插值 + **8 骨骼双帧 Gram-Schmidt 正交帧**，输出 44 字节双帧刚体矩阵（4 个 12+12 bit 八面体轴）。
4. **面部 HSS 与动态皱纹闭环（`ped_standard_head_cs`）**：直接读取方向 14 `compute_graph_ops` 产出的 FP16x3 关节与顶点表情张量；以 1.2x 膨胀 24-24-16 重压缩防裁剪；首创 **2 线程/顶点 + LDS 预选双跨边叉乘** 实现无邻接表 O(1) 动态法线重构；并以 **Meshlet 三角形对称面积比应变 + 单条 `buffer_atomic_add` 16-bit 打包（12-bit 和 + 4-bit 计数）** 驱动实时面部皱纹图。
5. **角色主蒙皮（`ped_skinning_cs`）**：在 32B 缓存头写入 `0xdeadbeef` 哨兵；以双层 20x256-bit 服装掩码写出 `0xffffffff` 退化顶点剔除被遮挡躯干；输入支持 **10-10-10 Frisvad ONB 旋转角** 与 **8-8-7-7 双八面体** 双模式 32-bit TBN，执行双帧 4 骨骼零权重早退 LBS，并按角色重要度自适应输出 FP32 (12B) / 24-24-16 (8B) / 10-10-10-2 (4B) 三档位置精度。
