# 方向 10：动态水体物理仿真（ShallowWaterSim）、微几何水块生成与 Compute 水面图元管线（water_micro_geom_renderer）、水下体积透射与动态白沫

本节基于 RAGE 9 (GTA VI) RDNA2 ISA 汇编转储目录 `dir10_water_sim_microgeom/` 中的全部 **11 个 Compute Shader**（合计 **10,092 条指令 + 124 字节嵌入式常量池**，全部 0 bad words），逐条反编译还原其资源绑定、LDS 内存布局、数值格式、常量池编码与算法伪代码。

---

## 0. 全局管线架构与核心发现总览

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

## 1. ShallowWaterSim 动态浅水方程物理仿真管线（Shaders 1–5）

![图 20 · 浅水 HLL 黎曼求解器与海洋 Hex-Tiling 消平铺](../figures/fig20_shallow_water_hll_and_hex_tiling.svg)

`ShallowWaterSim` 维护一张 4 通道 2D 仿真状态纹理（UAV `reg=12` / SRV `reg=81`，格式为 `float4`）：
- `.x`（`R`）：水深 $h \ge 0$
- `.y`（`G`）：X 方向动量通量 $hu$（或交错面速度 $u$）
- `.z`（`B`）：Y 方向动量通量 $hv$（或交错面速度 $v$）
- `.w`（`A`）：底床高程 $b$（边界外填充为 $-h_{\text{default}}$，使水面高程 $h + b = 0$）

值得强调的是，反编译结果显示 RAGE 9 的 `ShallowWaterSim` 同时包含**两套数值求解路径**：
1. **高度场平流-积分路径**（`CS_AdvectionStep` + `CS_IntegrateHeight`）：采用经典 Matthias Müller（GDC 2008）高度场浅水方程的 Semi-Lagrangian 平流 + 迎风 Donor-Cell 深水 CFL 钳位高度积分，由稀疏活跃瓦片表（SRV `reg=109`，`stride=16`）驱动 16x16 瓦片分派。
2. **守恒型有限体积 HLL 维分裂路径**（`CS_SweepX` + `CS_SweepY`）：采用 1D 有限体积 **HLL Riemann 求解器**（LeVeque 波动形式）分别沿 X、Y 做完整 Saint-Venant 浅水守恒方程推进，带干湿床处理、障碍物/边界反射标志纹理（SRV `reg=83`）、二次底床摩阻与 NaN 自愈。

### 1.1 `ShallowWaterSim:CS_AdvectionStep_8fa7070f_Wrapped`（170 insns，Wave64）

#### 资源绑定与 CBV 偏移
- `s[4:5]` + `0x00`（`srv reg=109`, stride=16）：活跃瓦片列表 `TileList[]`，以 `groupID.x`（`s2`）索引读取 `uint2 tileCoord`（`s[0:1]`），左移 4 得瓦片像素原点 `(tileX*16, tileY*16)`。
- `s[4:5]` + `0x20`（`srv reg=92`）：1x1 动态时间步长纹理 `dtTex`，通过 `image_load(coord=0, a16)` 读取标量 $\Delta t$。
- `s[4:5]` + `0x40`（`srv reg=81`）：输入状态纹理 `StateIn`（`float4(h, u, v, bed)`）。
- `s[4:5]` + `0x60`（`uav reg=12`）：输出状态纹理 `StateOut`。
- `s[4:5]` + `0x80`（`cbv reg=9`）：仿真参数 CBV：
  - `+16`（`uint2`）：网格尺寸 `(gridW, gridH)`
  - `+24`（`float2`）：单元物理尺寸 `(dx, dy)`
  - `+52`（`float`）：默认边界水深 `defaultH`（越界时构造 `float4(defaultH, 0, 0, -defaultH)`）

#### LDS 布局与核心反编译伪代码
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

### 1.2 `ShallowWaterSim:CS_IntegrateHeight_8fa7070f_Wrapped`（170 insns，Wave64）

前段 `[0x0000..0x025c]` 与 `CS_AdvectionStep` 完全共用同一套 18x18 LDS Halo 加载模板（因此两者的符号签名哈希均为 `8fa7070f`）。核心计算位于 `[0x0260..0x0394]`，实现 **Matthias Müller 迎风 Donor-Cell 高度积分 + 深水 CFL 稳定性钳位**。

#### 关键 LDS 地址偏移验证（`[0x0280..0x02f0]`）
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

### 1.3 `ShallowWaterSim:CS_SweepX_5143d5cc`（303 insns）与 `CS_SweepY_891577b3`（309 insns）

**核心反编译揭秘**：尽管命名为 `SweepX` / `SweepY`，这两个 Shader **并不是** ADI 或 Thomas 三对角追赶法，而是 **1D 维分裂守恒有限体积（Finite Volume）HLL（Harten-Lax-van Leer）Riemann 求解器**，并写成 **LeVeque 波动传播（Wave-Propagation Fluctuation）形式** $\Delta Q = -\frac{\Delta t}{\Delta x} (A^+ \Delta Q_{i-1/2} + A^- \Delta Q_{i+1/2})$！

#### 资源与线程组几何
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

#### LDS 布局（双分区，精确到字节）
- `CS_SweepX` 线程组为 `16x16`，每组处理 **15 列 x 16 行**（`s36 = GroupID.x * 15`, `s37 = GroupID.y * 16`；`GTid.x == 15` 仅负责计算右界面通量，最终 `[0x0474]` 仅 `GTid.x < 15` 写回 UAV）。
- **LDS 分区 0（`0x0000..0x10ff`，`4,352 B`）**：`16 行 x 17 列` 的 `float4(h, hu, hv, bed)` 状态数组（索引 `row * 17 + col`，其中 `col = 0` 由前 17 个线程加载左 Halo `x = GroupID.x*15 - 1`，`col = 1..16` 为当前组 16 列）。
- **LDS 分区 1（`0x1100..0x1cff`，`3,072 B`）**：`16x16` 个 `float3` 左行波涨落通量 $A^- \Delta Q$（每元素 `12 B`：`[0x0448..0x0464]` 写入 `0x1100 + linearId * 12`，`+8` 即 `4360`；更新时 `[0x04b8..0x04c0]` 读 `linearId + 1` 的 `+12..+20`，即 `offset0:3, offset1:4` 与 `4372`）。
- `CS_SweepY` 将 X/Y 转置（`s36 = GroupID.x * 16`, `s37 = GroupID.y * 15`，列优先索引 `GTid.x * 17 + GTid.y`，`GTid.y < 15` 写回），法向动量与切向动量角色由 `(hu, hv)` 互换为 `(hv, hu)`。

#### 关键物理常量实锤
- `0x40485a09 = 3.1304953f` = $\sqrt{g} = \sqrt{9.8}$
- `0x40c85a09 = 6.2609906f` = $2\sqrt{g} = 2\sqrt{9.8}$（干床稀疏波波前速度 $u \pm 2\sqrt{gh}$）
- `0x409ccccd = 4.9f` = $\frac{1}{2}g$（静水压力通量项 $\frac{1}{2}gh^2$）
- `0xc47a0000 = -1000.0f`（干床/无效底床哨兵阈值）

#### `CS_SweepX` 完整逐段反编译伪代码（`CS_SweepY` 仅轴向与法切动量互换）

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

### 1.4 `ShallowWaterSim:CS_ApplyDisturb_1cb9a44e_Wrapped`（503 insns，Wave32）

该 Shader 将最多 **64 个刚体（船体、载具、角色碰撞体等）** 的三角形网格动态速度与排开水体效应注入浅水模拟状态纹理。工作组为 `Wave32`（32 线程），每个线程处理 1 个三角形（`triIdx = GroupID.x * 32 + GTid.x`），启动阶段由 32 线程分两轮（`GTid.x` 与 `GTid.x + 32`）将全部 64 个刚体属性缓存到 LDS。

#### 资源绑定与 LDS 布局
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

#### 核心反编译伪代码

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

## 2. 水下折射路径估计与时序体积透射过滤（`water_shading`, Shaders 6–7）

RAGE 9 渲染管线采用 **Reverse-Z 深度缓冲**（近平面 `d = 1.0`，远平面/天空/无水面 `d = 0.0`），并统一使用如下线性深度变换：
$$z_{\text{lin}}(d) = \frac{s_0}{(s_1 + 1.0) - d}$$
在 Reverse-Z 下 $s_0 = -\frac{n f}{f - n} < 0$、$s_1 = -1.0 - \frac{n}{f - n}$，从而 $(s_1 + 1.0) - d = -(d + \frac{n}{f - n})$，使 $z_{\text{lin}}(d) = \frac{n f / (f - n)}{d + n/(f - n)} > 0$（深度值 $d$ 越大越靠近相机，$z_{\text{lin}}$ 越小）。

### 2.1 `water_shading:CS_RefractionRayEstimation_69af729e_Wrapped`（78 insns，Wave64）

#### 资源绑定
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

### 2.2 `water_shading:CS_TransmissionVolumetricsTemporal_Tiled_60c4612a_Wrapped`（540 insns + 96B cpool，Wave64）

该 Shader 对水下体积光透射缓冲执行 **Tile 列表驱动的时序抗锯齿（TAA）与双边空间邻域钳位**，并支持将 HDR 结果直接打包为无分支 **RGB9E5** 共享指数格式。

#### 96 字节嵌入式常量池完整解析（`0x0b30..0x0b90`）

| 常量池偏移 | 4x32-bit 十六进制 | 解码含义 | 实锤汇编定位与发现 |
| :--- | :--- | :--- | :--- |
| `+0x00..+0x0f` | `0, 1, 0, 1` | 2x2 子块/四点 X 偏移表 `dx[4] = {0,1,0,1}` | 静态表头（本变体循环未索引此段） |
| `+0x10..+0x1f` | `0, 0, 1, 1` | 2x2 子块/四点 Y 偏移表 `dy[4] = {0,0,1,1}` | 静态表头 |
| `+0x20..+0x2f` | `(+1, 0), (-1, 0)` | 8 邻域 `[0] = (+1, 0)`, `[1] = (-1, 0)` | `[0x03e8..0x03f4]` `s_getpc + 0x768` 指向基址，`L_0460` 2x 展开循环遍历 `s53 = 0,2,4,6`（共 8 对） |
| `+0x30..+0x3f` | `(0, +1), (0, -1)` | 8 邻域 `[2] = (0, +1)`, `[3] = (0, -1)` | 上下正交邻域 |
| `+0x40..+0x4f` | `(+1, +1), (-1, +1)` | 8 邻域 `[4] = (+1, +1)`, `[5] = (-1, +1)` | 对角邻域 |
| `+0x50..+0x5f` | `(-1, +1), (-1, -1)` | 8 邻域 `[6] = (-1, +1)`, `[7] = (-1, -1)` | **实锤源码缺陷**：`+0x50` 为 `(-1, +1)` 重复条目，缺失 `(+1, -1)` 右下角邻域 |

#### 资源绑定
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

#### 完整反编译伪代码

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

## 3. 动态白沫场更新（`WaterSimMgr`, Shader 9）

### 3.1 `WaterSimMgr:CS_UpdateDynamicFoam_aa2f6abb_Wrapped`（313 insns，Wave32）

工作组为 `16x16`（按 `Wave32` 执行），为动态水模拟区域的每个网格单元遍历其关联的动态白沫发射器列表，累加**白沫生成强度**与**白沫表面平流速度**。

#### 资源绑定与 `FoamEmitter` 112 字节结构布局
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

#### 三类白沫发射器解析几何与衰减公式（完整反编译）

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

## 4. 水面细分误差提示与 LOD 缝合水块生成（Shaders 8 & 10）

### 4.1 `water_tessellation_textures:CS_CalcPatchErrorHints5x5_PerspectiveHeightRange_aa16e5d3_Wrapped`（261 insns，Wave32）

该 Shader 评估每个 5x5 单元（6x6 = 36 采样点）水体 Patch 相对其 4 角双三角形近似平面的**屏幕空间透视高度误差**，输出细分提示图与量化误差图。

#### 线程组与 LDS 布局
- 每个线程组处理 **28 个 Patch**（`patchLinear = GroupID.x * 28 + GTid.x`，`GTid.x ∈ 0..27`），`GTid.y ∈ 0..35` 映射为 6x6 网格坐标（利用魔数 `0xaaaaaaab >> 2` 无除法拆为 `sy = GTid.y / 6`, `sx = GTid.y % 6`）。
- **LDS `0x00..0x6f`（28 dwords）**：每 Patch 的最大透视误差累加器（`ds_max_u32` 对非负 IEEE-754 float 直接做原子最大值归约）。
- **LDS `0x70..0x22f`（28 x `float4`）**：`GTid.y == 0` 线程预先加载每个 Patch 四个角点 `(0,0), (step,0), (0,step), (step,step)` 的高度 `h00, h10, h01, h11`。

#### 核心反编译伪代码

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

### 4.2 `water_micro_geom_renderer:CS_GenerateWaterPatches_WithLODStitching_a1e1507e_Wrapped`（1,464 insns，Wave64）

该 Shader 负责为每个可见水体工作项生成细粒度的微几何水面 Patch 列表，同时完成 **水体掩码/轮廓剔除 -> 6 平面视锥剔除 -> 4x4 Gather Hi-Z 遮挡剔除 -> 透视缩短感知 LOD 计算 -> 跨级 4 邻域 LOD 缝合边掩码编码 -> Wave64 DPP 归约与原子间接参数发射**。

#### 84 字节水体描述符 `WaterBodyDesc`（`srv reg=309`, stride=84B）完整字段布局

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

#### 关键算法模块逐段反编译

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

## 5. 微几何水块位移求值与 2.5D 水面图元 Compute 生成器（Shader 11）

![图 9 · 44 B Compute 水面三棱柱与半沉水面遮罩闭环](../figures/fig09_water_44b_prism_and_underwater_mask.svg)

### 5.1 `water_micro_geom_renderer:CS_SurfacePrimitivesOptimized_12e6e205_Wrapped`（5,981 insns + 28B cpool，Wave32）

这是整个水体目录中最核心、最庞大的 Compute Shader（32,500B 机器码，47 个资源绑定，3 个 `s_barrier`）。反编译彻底揭开了 Rockstar 用 Compute Shader 驱动微几何水体的秘密：

- 它**不是**直接做屏幕像素级软件光栅化，而是为每个可见 8x8 Quad 水块（**9x9 = 81 顶点**）在 Compute 中运行 RAGE 9 完整的 **11 层物理+程序化水面位移栈**（涵盖动态浅水 3 环双二次滤波、海岸碎浪双三次 B-Spline + 双相位卷浪 LUT、8 扇区方向涌浪、4 组 Hex-Tiling 六边形平铺、河流流场双相位平流、船体挖空与建筑凸多边形边界裁剪）；
- 然后在 LDS 中交换 9x9 顶点坐标，对重叠查询/裁剪盒的每个 Quad 生成最多 **2 个 44 字节的 2.5D 世界空间水面三角形图元**（打包 3D 平面方程 $(N_x, N_y, N_z, D)$ + 基准深度 `baseZ` + 3 条 XY 平面半空间边方程 $(A_i, B_i, C_i)$），并通过 `+300.0f` 偏置 IEEE-754 无符号整数原子操作维护全局精确 Z 包围盒！
- 这种 44B 图元格式专供下游 **2.5D 垂直投影/水体相交查询、浮力物理采样、水下裁剪体或软件 Tile 光栅/光线求交**（只需对任意 $(x, y)$ 测试 3 条 XY 边方程 $A_i x + B_i y + C_i$ 并直接由平面方程求 $z = -(N_x x + N_y y + D)/N_z$）。

---

#### 5.1.1 28 字节嵌入式常量池完整解析（`0x7ef4..0x7f10`）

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

#### 5.1.2 全局 LDS 布局（总计 1,732 字节）

| LDS 字节区间 | 大小 | 写入 PC | 读取 PC | 内容 |
| :--- | :---: | :---: | :---: | :--- |
| `0x000..0x003` | 4 B | `[0x0270]`, `[0x05ec]` | `[0x0608]` | 活跃重叠 Quad 原子计数器（初始 `0`，`ds_add_u32` 累加；若为 `0` 整组早退至 `L_7608`） |
| `0x004..0x06f` | 108 B | `[0x007c..0x0268]` | `[0x0298..0x0368]` | 线程 `(0,0)` 解包缓存的 64-bit Patch 描述符 + 84B `WaterBodyDesc` 全部字段（含 FP16 解包的 `zBias` 于 `+24/+28`） |
| `0x070..0x1b3` | 324 B | `[0x75fc]` (`off0:28`) | `[0x7684..0x7690]` | `uint clipFlag[81]`（9x9 顶点是否被轮廓/多边形裁剪，索引 `v0*9 + v1`） |
| `0x1b4..0x2f7` | 324 B | `[0x75fc]` (`off1:109`) | `[0x762c..0x7634]` | `uint validFlag[81]`（9x9 顶点水体有效性标志 `v15 != 0`） |
| `0x2f8..0x6c3` | 972 B | `[0x75ec..0x75f4]` (`off0:190`) | `[0x767c..0x76c0]` | `float3 pos[81]`（9x9 顶点位移后坐标，每顶点 12B，`offset 760, 764, 768`） |

---

#### 5.1.3 完整基本块阶段划分与核心算法伪代码

##### 阶段 A：Patch/水体解包至 LDS 与 8x8 Quad 查询盒预剔除（`[0x0000..0x0618]`）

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

##### 阶段 B：9x9 顶点水体基准高度、属性、轮廓与 3 环动态浅水双二次滤波（`[0x061c..0x2d68]`）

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

##### 阶段 C：海岸双三次 B-Spline 碎浪场与双相位卷浪 LUT 求解器（`[0x2d70..0x4b10]`）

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

##### 阶段 D：3 级联开阔海域 FFT/涌浪与 4 组 Hex-Tiling 六边形平铺高频浪（`[0x4b18..0x6470]`）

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

##### 阶段 E：动态浅水/河流流场、船体挖空、世界边界衰减与凸多边形裁剪（`[0x6478..0x75b8]`）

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

##### 阶段 F：LDS 9x9 顶点同步 -> 8x8 Quad 精确剔除 -> 44 字节 2.5D 水面三角形图元发射（`[0x75b8..0x7ed4]`）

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

## 6. 关键数值常量与工程实锤汇总表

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
