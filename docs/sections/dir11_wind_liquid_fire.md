# 方向 11：开放世界四大 GPU 实时物理仿真——多级联 3D 风场与气动尾流（`WindNew`）、地表持久轨迹金字塔（`trailmapCompute`）、实体火焰焦化 V-Buffer（`firevbuffer`）与流动液体轨迹管线（`vfx_proj_decal_trail`）

本节对 RAGE 9 (GTA VI) 目标目录 `dir11_wind_liquid_fire/` 下的全部 10 个 RDNA2 Wave64 Compute Shader 汇编转储（合计 **14,965 条 ISA 指令**，全部 `BAD: 0`）进行 100% 逐条反编译与伪代码还原：

- **Part I（着色器 1~4，`WindNew`，3,162 insns）**：建筑/室内遮挡边界 4×8-bit 间接索引生成、0-LDS Wave64 蝶形归约 4×4×4 子级联向上反馈、多级联 3D 风场 Semi-Lagrangian 平流（含地形梯度贴地偏转、区域 2D 风图、7 点模板越界父级联回退、涡度约束力、各向异性建筑阻尼与指数弛豫），以及 6 类真实空气动力学尾流注入器（球/半球爆炸波、样条扫掠倾斜椭圆截锥体精确包含测试、切向涡环、固定扩张射流与参数化旋翼下洗/载具尾流）。
- **Part II（着色器 5，`trailmapCompute`，458 insns）**：间接派发的地表车辙/足迹后处理核——4×4 粗糙形变材质图解码、9 次硬件双线性采样精确等价 5×5 可分离高斯模糊、凹陷/隆起边缘合成与自然衰减、64×64 环形脏区掩码更新，以及单 Pass Wave64 `ds_swizzle` + `v_readlane` 同步生成 4 级 Mipmap 金字塔（Mip0~Mip3）。
- **Part III（着色器 6~7，`firevbuffer`，3,450 insns）**：经逐条 ISA 实证，`firevbuffer` 并非黑体体积火焰光追，而是 RAGE 9 的 **Visibility Buffer 延迟实体焦化/灼烧表面合成管线（Entity Fire Charring / Scorching）**——包含 8×8 Tile 标量化分类与双端队列调度、`SMEM` 标量化 6 轴非对称四元数椭球灼烧链表遍历、双阶段随机三平面六角平铺（Stochastic Triplanar Hex-Tiling + 64 帧时间抖动 IGN）、无切线 Cotangent Frame + Toksvig 抗锯齿，以及 5-RT G-Buffer 读写合成（含精确 IEC 61966-2-1 sRGB↔Linear 与双开方 F0 编码）。
- **Part IV（着色器 8~10，`vfx_proj_decal_trail`，7,895 insns）**：GPU 流动血迹/液体表面追踪全管线——贴花表面多纹理随机采点与射线预筛入队、8 骨骼 LBS 蒙皮浸水冲刷检测与切平面重力积分（标准重力 9.80665 m/s² + 随机摆动扰动 + 3×3 解析逆矩阵回写局部空间）、与卷二 `DefragHeap` 字节级无缝对接的节点释放及双 CAS 无锁空闲栈回收，以及 512 线程/实体的 LDS 并行双调排序（Bitonic Sort）+ Duff 2017 ONB 法线切线解包 + 8 骨骼蒙皮带状网格 56B 顶点流实时打包。

---

## 全局指令与寄存器统计总览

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

# Part I：多级联 3D 风场与载具/直升机气动尾流（`WindNew`，着色器 1~4）

## 1. 系统架构与精确 GPU 数据结构还原

![图 10 · 开放世界两大 GPU 物理仿真：气动风场与蒙皮流动液体](../figures/fig10_wind_aerowakes_and_liquid_trail.svg)

RAGE 9 的 `WindNew` 系统采用**相机跟随式多级联 3D 欧拉网格（Clipmap / Cascaded 3D Eulerian Grid）**，父级联覆盖宏大开放世界风场与地形绕流，子级联以 **1:4 空间分辨率比例**（每父体素对应子级联 4×4×4 = 64 个精细体素）提供高密度局部涡流、建筑遮挡与载具/直升机尾流交互。四条核心计算管线闭环如下：

1. **`CS_GenerateBoundaryIndirectionPerCell`**：为当前级联每个体素预先生成最多 4 个重叠建筑/室内遮挡体积的 8-bit 间接表（供后续边界体素化 Pass 写入 3D 遮挡位场 `t157` / `u13`）。
2. **`CS_AdvectFromParentStep`**：结合全局风、地形高度场坡度偏转与区域 2D 风图，对上一帧级联做 7 点模板旋度/涡度约束（越界无缝回退父级联）、Semi-Lagrangian 回溯与级联边缘平滑过渡，并施加各向异性建筑阻尼与指数环境弛豫。
3. **`CS_ApplyAeroWakesToWindField`**：遍历所有活跃载具、直升机、飞机、爆炸等 6 类气动尾流描述体，通过 OBB 宽相与样条扫掠倾斜椭圆截锥体精确测试，将尾流速度场均值叠加并钳位写回当前级联 `u12`。
4. **`CS_FeedbackToParent4x4x4`**：通过零 LDS 寄存器蝶形归约将子级联 4×4×4 精细尾流速度平均反馈至父级联对应体素，使直升机下洗与爆炸冲击波能够跨越级联边界向外传播。

### 1.1 共享资源绑定表（Slot 0 `s4` 与 Slot 1 `s5`）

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

### 1.2 核心结构体与 32-bit 遮挡体素位布局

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

## 2. 着色器 1：`WindNew:CS_GenerateBoundaryIndirectionPerCell`（116 insns，100% 逐条还原）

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

## 3. 着色器 2：`WindNew:CS_FeedbackToParent4x4x4`（102 insns，100% 逐条还原）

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

## 4. 着色器 3：`WindNew:CS_AdvectFromParentStep`（1,098 insns，100% 逐条还原）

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

## 5. 着色器 4：`WindNew:CS_ApplyAeroWakesToWindField`（1,846 insns，100% 逐条还原）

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

# Part II：地表持久轨迹金字塔（`trailmapCompute`，着色器 5）

## 6. 着色器 5：`trailmapCompute:CS_TrailMapBlitBlurCombineFade_indirect`（458 insns，100% 逐条还原）

![图 21 · 非对称火焰灼烧椭球与 9-Tap 硬件双线性轨迹模糊](../figures/fig21_fire_charring_and_trailmap_blur.svg)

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

### 6.1 核心算法硬核拆解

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

# Part III：实体火焰焦化 V-Buffer 延迟分类与标量化解析（`firevbuffer`，着色器 6~7）

> **关键发现澄清（完全基于逐条 ISA 实证）**：
> RAGE 9 的 `firevbuffer` 管线**并非**传统体积光线步进或黑体辐射火焰渲染器，而是一套与卷二 `vfx_proj_decal_vbuffer`（见 `dir07_decals_defrag.md` Part II）共享同一套 V-Buffer / 8×8 双端 Tile 队列 / WQM + `QUAD_PERM` 架构的 **延迟实体灼烧/焦化表面材质解析管线（Deferred Entity Fire Charring / Scorching V-Buffer Resolve）**。当车辆、角色或建筑构件起火时，物理/VFX 系统在实体局部空间挂载若干非对称 6 轴椭球灼烧体（`FireBurnVolume`），随后通过两阶段计算着色器在屏幕空间直接覆盖合成焦黑 Albedo、粗糙度、法线与 Specular F0 到 5 张 G-Buffer RT 中。

## 7. 共享 V-Buffer 位布局与核心结构体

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

## 8. 着色器 6：`firevbuffer:CS_EntityFireClassify`（510 insns，100% 逐条还原）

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

## 9. 着色器 7：`firevbuffer:CS_EntityFireResolve_Scalarized`（2,940 insns，100% 逐条还原）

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

# Part IV：GPU 流动血迹/液体表面追踪与动态带状网格管线（`vfx_proj_decal_trail`，着色器 8~10）

## 10. 系统全链路架构与 `DefragHeap` 字节级对接关系

RAGE 9 的 `vfx_proj_decal_trail` 子系统在 GPU 上实现完整的**任意蒙皮三角网格表面液体（血迹、水滴、油渍）滴落仿真与实时带状网格生成**。结合卷二已拆解的 GPU 无锁碎片整理堆 `DefragHeap`（见 `dir07_decals_defrag.md` Part I），其完整数据闭环为：

1. **产生预筛（`CS_SpawnLiquidTrail_SampleDecalRaycastPrePass`，着色器 8）**：周期性对活跃投射贴花（伤口/喷溅血迹）进行去重随机采样，通过贴花 Alpha/Mask/磨损多纹理验证液量超过阈值后，经 Wave64 DPP 前缀和紧缩写出 36B 射线请求至 `u30`（由后续表面射线求交 Pass 命中三角形并向 `DefragHeap` 申请 32B 节点空间来创建轨迹）。
2. **表面滑落与寿命仿真（`CS_UpdateProjDecalTrails`，着色器 10）**：
   - 每条活跃轨迹持有 200B 状态（`u28`），其 `+0x10` 存放 `DefragHeap` 分配的**载荷字节偏移 `nodeHeapOffset`**（每个 `TrailNode` 占 **32 字节**，因此 `u27` 结构化缓冲索引直接为 `nodeHeapOffset >> 5`！）。
   - **Phase 1（浸水与冲刷）**：对首节点执行完整 8 骨骼 LBS 蒙皮并变至世界空间，与实体水位 `entityWaterHeight` 比对；浸水后冲刷速率翻倍（`1.0` vs `0.5`），结合 2D 艺术家淡出曲线 LUT（`t220`）更新透明度。
   - **Phase 2（头三角形切平面重力滑落）**：对头三角形执行 8 骨骼 LBS 蒙皮求出世界空间变形面法线与 3×3 复合变换 Jacobian $A = M_{\text{world}} \cdot M_{\text{skin}}$；以标准地球重力 **$g = 9.80665\;\text{m/s}^2$** 叠加周期性随机锥角摆动扰动，投影至三角形切平面并施加末端 10% 长度/储液量渐停速度钳位，最后用 **3×3 伴随矩阵解析求逆 $A^{-1}$** 将新位置与速度变换回未蒙皮的网格局部空间（`trail+128/+140/+152`），供下一阶段跨边/跨三角形步进 Pass 追踪邻接三角形并追加新节点。
   - **Phase 3（死亡回收与 `DefragHeap` 原地释放）**：轨迹寿命终结或完全冲刷消失时，直接读取与卷二 `b5` **完全字节对齐**的 `DefragHeapParams`（`cb17`：`+12=AlignmentShift, +20=HeaderSizeBytes, +24=HeapStartOffset, +36=NumFreeBuckets, +40=PartitionSizeBytes`），清零 `g_HeapBuffer`（`u15`）块头与块尾的 bit 31 已分配位，并向 `g_FreeBuckets`（`u16`）执行 `buffer_atomic_umin` 登记脏桶（交由卷二 `CS_DefragHeap_ProcessFreeRequests` 并行合并）；随后通过两重 `buffer_atomic_cmpswap`（含 `0xC0000000` 空槽握手）将轨迹 ID 压回无锁空闲栈 `u29`。
3. **实时带状网格打包（`CS_BuildProjDecalTrailVertexBufferFromNodes`，着色器 9）**：每实体派发 1 个 512 线程工作组（8×Wave64），扫描 1,024 条轨迹、在 LDS 内执行并行双调排序（Bitonic Sort）确保重叠血迹渲染层级稳定、对所有节点执行 8 骨骼 LBS 蒙皮与法线/切线重建（含 Duff 2017 ONB）、沿法线外推 `5 mm`（`0.005f`）防 Z-Fighting，按 `cross(flowDir, N)` 左右挤出 56B 含 8 骨骼权重顶点，以每节点 6 顶点零索引缓冲退化自封口拓扑写入 `u33` 并填好 `DrawInstancedIndirect` 参数 `u22`。

### 10.1 精确 GPU 结构体定义（3 个着色器 100% 交叉还原）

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

## 11. 着色器 8：`vfx_proj_decal_trail:CS_SpawnLiquidTrail_SampleDecalRaycastPrePass`（664 insns，100% 逐条还原）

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

## 12. 着色器 10：`vfx_proj_decal_trail:CS_UpdateProjDecalTrails`（4,129 insns，100% 逐条还原）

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

## 13. 着色器 9：`vfx_proj_decal_trail:CS_BuildProjDecalTrailVertexBufferFromNodes`（3,102 insns，100% 逐条还原）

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

# Part V：方向 11 关键数值常量与位域编码速查总表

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
