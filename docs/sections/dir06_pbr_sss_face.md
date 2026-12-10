# 方向 6：微光学 PBR 延迟光照矩阵、时域方差缩减皮肤 SSS 与角色面部粘连嘴唇计算核

本节对 RAGE 9 (GTA VI) 管线中 6 个零错词（`BAD: 0`）、全量 RDNA2 Wave32 汇编着色器（合计 18,374 条 ISA 指令）进行逐指令级反编译、物理公式溯源与 HLSL 伪代码完整还原，涵盖三大核心子系统：

1. **角色面部粘连嘴唇计算核**（`CS_ComputeStickyLips`，484 条指令，100% 逐条还原）：基于 RDNA2 Wave32 `ds_bpermute_b32` 零 LDS 跨通道通信实现的 32 唇对 5 邻域迟滞粘连状态机、60%/40% 上下唇非对称拉丝权重，以及 24-24-16 自适应窄轴量化顶点实时回写。
2. **Material-Tile 时域方差缩减次表面散射解析核**（`CS_SSSResolveVarianceReduction`，1,312 条指令，100% 逐条还原）：完整解析由 `TL_PS_NoDir_*` 的 `MRT1` 导出的自定义 `R10G10B10_FLOAT_U2`（5e5m 截断 FP16）漫反射辐照度缓冲，结合 30 项材质特征位表、9-tap Hammersley 预平滑、4x4/2x2 Tile Bitmask 剔除、Mip 级方差缩减选择、以及 Christensen-Burley 归一化扩散的解析三次方根逆 CDF 重要性采样与 3D 视空间欧氏距离双边核。
3. **四路同源微光学 PBR 延迟光照矩阵**（`TL_PS_NoDir_PBR_MATERIAL_*`，合计 16,578 条指令）：通过指令级结构对齐 diff 剥离公共延迟光照/Clustered 光源循环骨架，逐条还原四大独立微光学内核——**1D/2D 夫琅禾费光栅波动光学衍射（DIFFRACTION）**、**Belcour & Barla (2017) 薄膜干涉虹彩（IRIDESCENCE）**、**折射率 1.5 玻璃微珠逆反射与专属车灯虚拟光源（RETROREFLECTION）**，以及**Deliot & Belcour (2023) 无查表解析二项分布各向异性微表面闪片 + 2x2 Quad DPP 分摊计算与雨天清漆层（DIFFRACTION_GLOBAL_GLINTS）**。

---

## 6.1 角色面部粘连嘴唇计算核：`ped_standard_head_cs:CS_ComputeStickyLips`

![图 18 · 零 exp Cardano 皮肤次表面散射与粘连嘴唇形变](../figures/fig18_cardano_sss_and_sticky_lips.svg)

### 6.1.1 元信息与资源绑定表

| 字段 | 值 |
| :--- | :--- |
| 着色器名称 | `ped_standard_head_cs:CS_ComputeStickyLips_18b9c0dc_Wrapped` |
| 阶段 / Wave 宽度 | `CS` / `Wave32` |
| 代码区间 / 指令数 | `0x168..0xc30`（2,760B）/ 484 insns / `BAD: 0` / `CONST_POOL: 0B` |
| 线程组拓扑 | `[numthreads(160, 1, 1)]`（`0x001c: s_mulk_i32 s6, 0xa0` = `5 * 32` 线程 = 5 个 Wave32） |
| 线程分工映射 | `lipPairIdx = tid & 31`（每 Wave 映射最多 32 对上下唇锚点）；`passIdx = tid >> 5`（`0..3` 处理每对唇点的辅助影响顶点，`4` 处理主唇锚点本身，`0` 额外写出持久状态） |

| 类型 | Root 槽位 | SGPR 基址 | `tbl_off` (dw) | 字节偏移 (`s_load`) | `reg` | `stride` | 语义与数据结构 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `SRV` | `table slot=0` | `s[4:5]` | `0x000` (0) | `0x00` (0) | `t79` | `1B` (Raw) | `StickyLipsConfigBuf`：头 24B 为全局参数 `[0]: uint numLipPairs`, `[4]: uint numInflPerPair`, `[8]: float maxSnapDist`, `[12]: float baseBudgetScale`, `[16]: float weightDecayRate`, `[20]: float budgetDecayRate`；偏移 `24` 起按 `stride = (numInflPerPair * 2 + 2) * 4` 存储每对唇点记录：`(u16 lowerVert, u16 upperVert, float pairMaxDist)` 后跟 `numInflPerPair` 组 `(u16 lowerInflVert, u16 upperInflVert, float inflWeight)` |
| `UAV` | `table slot=0` | `s[4:5]` | `0x008` (8) | `0x20` (32) | `u9` | `1B` (Raw) | `StickyLipsStateBuf`（`stride = 12B/pair`）：持久跨帧状态 `struct { uint isSticky; float adhesionWeight; float stickBudget; }` |
| `UAV` | `table slot=0` | `s[4:5]` | `0x010` (16) | `0x40` (64) | `u8` | `1B` (Raw) | `PedHeadQuantizedVB`（Raw 字节缓冲）：自偏移 `vbBase = cb5[48]` 起：前 28B 为量化头 `[0..11]: float3 bias`, `[12]: uint narrowAxis (0/1/2)`, `[16..27]: float3 scale`；偏移 `28` 起为每顶点 8B（`uint2`）的 24-24-16 量化坐标数组 |
| `CBV` | `table slot=0` | `s[4:5]` | `0x018` (24) | `0x60` (96) | `b5` | `0` | `HeadMeshCB`：`[48]` (`s4`) 存放当前头部网格在 `u8` 中的字节基址 `vbBase` |
| `CBV` | `constants slot=1` | `s5` -> `s30` | `0x000` (0) | 根常量 | `b501` | `0` | `float deltaTime`（`s30`，直接通过标量根常量传入） |

### 6.1.2 核心算法与物理/数值公式

1. **RAGE 9 自适应窄轴 24-24-16 顶点压缩格式**（`[0x00c0..0x01ec]`, `[0x0654..0x0700]`）：
   每个头部网格顶点仅占 64 bit（`uint2 (dw0, dw1)`），将三个坐标分量量化为 `(24-bit, 24-bit, 16-bit)`，通过 `narrowAxis = header.w`（`0/1/2`）将网格包围盒最窄轴分配给 16-bit 槽位，另外两轴享有 $2^{24}-1 = 16,777,215$ 级高精度：
   $$\text{dw0} = (q_0 \ll 8) \mid (q_1 \ \& \ \text{0xFF}), \qquad \text{dw1} = (q_2 \ll 16) \mid (q_1 \gg 8)$$
   解码：`q0 = dw0 >> 8`，`q1 = (dw0 & 0xFF) | ((dw1 & 0xFFFF) << 8)`，`q2 = dw1 >> 16`，随后做 `raw = q * scale + bias`，最后按 `narrowAxis` 重排：
   - `narrowAxis == 0`：`pos = (raw0, raw1, raw2)`（Z 轴 16-bit）
   - `narrowAxis == 1`：`pos = (raw0, raw2, raw1)`（Y 轴 16-bit）
   - `narrowAxis == 2`：`pos = (raw2, raw1, raw0)`（X 轴 16-bit）

2. **上下唇闭合判定与黏滞拉丝松弛状态机**（`[0x01ec..0x0334]`）：
   设上唇锚点为 $P_U$、下唇锚点为 $P_L$，位移差 $\Delta = P_U - P_L$，欧氏距离 $d = \|\Delta\|$。
   - **最大拉丝预算基准**：$B_{\text{init}} = s_{21} \cdot \text{pairMaxDist}$；**闭合吸附阈值**：$T_{\text{snap}} = \min(s_{20},\; 0.95 \cdot B_{\text{init}})$（`0x3f733333 = 0.95f`）。
   - **闭合判定条件**（`[0x01fc..0x0218]`）：在头部骨骼局部坐标系中（`+X` 沿头部向上轴），只要满足**任一条件**：
     $$\Delta_x \le T_{\text{snap}} \quad \lor \quad d \le T_{\text{snap}}$$
     （即上下唇发生穿插/垂直闭拢，或三维欧氏距离进入吸附半径），即触发完全黏连：`isSticky = 1`，`adhesionWeight = 1.0`，`stickBudget = B_init`。
   - **张口拉伸预算衰减**（`[0x0228..0x0270]`）：若当前未闭合但上一帧处于黏连态（`prev.isSticky != 0`），超过双倍吸附距离的拉伸量按时间积分消耗拉丝预算：
     $$\text{drain} = \min\!\Big(\text{prev.stickBudget},\;\; (\text{budgetDecayRate} \cdot \Delta t) \cdot \max(0,\; d - 2 T_{\text{snap}})\Big)$$
     $$\text{stickBudget} = \text{prev.stickBudget} - \text{drain}, \qquad \text{breakThresh} = \text{stickBudget}$$
   - **断裂判定**（`[0x0304..0x0330]`）：若当前仍标记黏连且 $d > \text{breakThresh}$，则发生口水拉丝断裂：`isSticky = 0`。

3. **无 LDS 的 Wave32 5-邻域奇偶中值滤波与边缘梯度过渡**（`[0x0338..0x052c]`）：
   使用 `ds_bpermute_b32` 在单个 Wave32 内直接读取环形索引 `(i - 1) % N`, `(i + 1) % N`, `(i - 2) % N`, `(i + 2) % N` 通道的寄存器：
   - **Pass 1（奇数通道去孤立毛刺）**：若 `i` 为奇数且 `isSticky[i-1] == isSticky[i+1]`，令 `isSticky[i] = isSticky[i-1]`。
   - **Pass 2（偶数通道去孤立毛刺）**：若 `i` 为偶数且 `isSticky[i-1] == isSticky[i+1]`，令 `isSticky[i] = isSticky[i-1]`。
   - **翻转权重平滑**：凡在 Pass 1 或 Pass 2 被邻域翻转的通道，将其权重钳制为 `w = min(w, 0.5 * (w[i-1] + w[i+1]))`。
   - **Pass 3（断裂边缘 2-环柔化斜坡）**：对 `isSticky[i] == 0` 的已断开通道：
     - 若一阶邻域仅一侧粘连（`isSticky[i-1] != isSticky[i+1]`）：`w = max(0.4f, w)`（`0x3ecccccd`）；
     - 否则若二阶邻域任一侧粘连（`(isSticky[i-2] | isSticky[i+2]) != 0`）：`w = max(0.15f, w)`（`0x3e19999a`）。
   - **指数松弛回弹**（`[0x04f0..0x052c]`）：仅对 `w > 0.01f` 执行形变与衰减；若 `isSticky == 0`，写出到下一帧的权重按 `w_next = w * (1 - weightDecayRate * dt)` 衰减（低于 `0.01f` 直接归零）。

4. **60% 下唇 / 40% 上唇非对称拉合形变公式**（`[0x0530..0x0a90]`）：
   总拉合位移向量：
   $$\vec{\delta}_{\text{pull}} = \frac{\min(d,\; \text{breakThresh}) \cdot w}{d + 10^{-6}} \cdot (P_U - P_L)$$
   非对称分配（下唇主动性高于上唇，模拟下颌运动惯性与人中刚度）：
   $$P_L^{\text{new}} = P_L + 0.6 \cdot \alpha_{\text{infl}} \cdot \vec{\delta}_{\text{pull}}, \qquad P_U^{\text{new}} = P_U - 0.4 \cdot \alpha_{\text{infl}} \cdot \vec{\delta}_{\text{pull}}$$
   其中主唇锚点（`passIdx == 4`）的 $\alpha_{\text{infl}} = 1.0$，周围肌肉过渡影响顶点（`passIdx < numInflPerPair`）使用配置缓冲读取的权重 $\alpha_{\text{infl}}$。

### 6.1.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// ped_standard_head_cs:CS_ComputeStickyLips_18b9c0dc_Wrapped
// RDNA2 Wave32, 484 insns [0x0000..0x0ac4]

struct LipPairHeader { uint packedVerts; float pairMaxDist; };         // lower = bits[15:0], upper = bits[31:16]
struct LipInflEntry  { uint packedVerts; float inflWeight;  };         // lower = bits[15:0], upper = bits[31:16]
struct LipPairState  { uint isSticky; float adhesionWeight; float stickBudget; };

ByteAddressBuffer   g_StickyConfig : register(t79); // slot0 off=0x00
RWByteAddressBuffer g_StickyState  : register(u9);  // slot0 off=0x20
RWByteAddressBuffer g_HeadMeshVB   : register(u8);  // slot0 off=0x40
cbuffer HeadMeshCB                 : register(b5)   { uint _pad[12]; uint g_VBBaseOffset; }; // off=48
cbuffer RootConstCB                : register(b501) { float g_DeltaTime; };                  // s5 -> s30

// [0x00c0..0x0158] 24-24-16 Quantized Vertex Unpack with Adaptive Narrow-Axis Swizzle
float3 UnpackQuantizedVert(uint vbBase, uint vertByteOff, out float3 outBias, out float3 outScale, out uint outAxis)
{
    uint4 hdr0 = g_HeadMeshVB.Load4(vbBase + 0);   // [0x00d0] bias.xyz + narrowAxis
    uint3 hdr1 = g_HeadMeshVB.Load3(vbBase + 16);  // [0x00c8] scale.xyz
    outBias  = asfloat(hdr0.xyz);
    outAxis  = hdr0.w;                             // [0x00fc] Wave-uniform axis (v_readfirstlane)
    outScale = asfloat(hdr1.xyz);

    uint2 raw = g_HeadMeshVB.Load2(vertByteOff);   // [0x00c0 / 0x0170]
    uint q0 = raw.x >> 8;                          // [0x00e8] 24-bit [0..16777215]
    uint q1 = (raw.x & 0xFFu) | ((raw.y & 0xFFFFu) << 8); // [0x00e4, 0x0100: v_perm_b32 0x0c060500]
    uint q2 = raw.y >> 16;                         // [0x00ec: SDWA WORD_1] 16-bit [0..65535]

    float p0 = (float)q0 * outScale.x + outBias.x; // [0x0120]
    float p1 = (float)q1 * outScale.y + outBias.y; // [0x0128]
    float p2 = (float)q2 * outScale.z + outBias.z; // [0x0110]

    // [0x0130..0x0158] Axis un-swizzle
    if (outAxis == 0) return float3(p0, p1, p2);
    if (outAxis == 1) return float3(p0, p2, p1);
    return float3(p2, p1, p0);                     // outAxis == 2
}

// [0x0654..0x0700] Inverse Swizzle & 24-24-16 Quantized Vertex Repack
void PackQuantizedVert(uint vertByteOff, float3 pos, float3 bias, float3 scale, uint axis)
{
    float3 r = pos;
    if (axis == 1)      r = float3(pos.x, pos.z, pos.y); // [0x065c..0x0680]
    else if (axis == 2) r = float3(pos.z, pos.y, pos.x);

    // [0x0684..0x06d8] Quantize & clamp to 24b / 24b / 16b
    uint q0 = (uint)clamp((r.x - bias.x) / scale.x, 0.0f, 16777215.0f); // 0x4b7fffff
    uint q1 = (uint)clamp((r.y - bias.y) / scale.y, 0.0f, 16777215.0f); // 0x4b7fffff
    uint q2 = (uint)clamp((r.z - bias.z) / scale.z, 0.0f, 65535.0f);    // 0x477fff00

    // [0x06dc..0x0700] v_perm_b32(0x06050400) + v_and_or_b32
    uint dw0 = (q0 << 8) | (q1 & 0xFFu);
    uint dw1 = (q2 << 16) | ((q1 >> 8) & 0xFFFFu);
    g_HeadMeshVB.Store2(vertByteOff, uint2(dw0, dw1));
}

[numthreads(160, 1, 1)]
void CS_ComputeStickyLips(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    // [0x0014..0x0044] Dispatch indexing: 5 waves of 32 lanes per threadgroup
    uint tid        = groupID.x * 160u + groupIndex; // [0x001c..0x0028]
    uint lipPairIdx = tid & 31u;                     // [0x002c] lane within Wave32
    uint2 counts    = g_StickyConfig.Load2(0);       // [0x0034] s24=numLipPairs, s25=numInflPerPair
    if (lipPairIdx >= counts.x) return;              // [0x0040..0x0044 -> L_0aa8]

    uint numPairs = counts.x;
    uint numInfl  = counts.y;

    // [0x0048..0x00b8] Load global params, per-pair anchor indices, and previous-frame state
    uint   recordDwords = numInfl * 2u + 2u;                                    // [0x0048..0x0054]
    float4 gParams      = asfloat(g_StickyConfig.Load4(8));                     // [0x0074] s[20:23]
    // s20 = maxSnapDist, s21 = baseBudgetScale, s22 = weightDecayRate, s23 = budgetDecayRate
    uint2  pairHdrRaw   = g_StickyConfig.Load2(24u + lipPairIdx * recordDwords * 4u); // [0x0080]
    uint3  prevStateRaw = g_StickyState.Load3(lipPairIdx * 12u);                // [0x008c]
    uint   vbBase       = g_VBBaseOffset;                                       // [0x0094]

    uint  upperVertIdx = pairHdrRaw.x >> 16;                                    // [0x00a0]
    uint  lowerVertIdx = pairHdrRaw.x & 0xFFFFu;                                // [0x0158..0x0164]
    float baseBudget   = gParams.y * asfloat(pairHdrRaw.y);                     // [0x00a8] v17
    float snapThresh   = min(gParams.x, 0.95f * baseBudget);                    // [0x00b8, 0x00dc] v27

    // [0x00c0..0x01ec] Unpack upper & lower anchor lip vertex positions
    float3 bias, scale; uint axis;
    uint upperByteOff = vbBase + upperVertIdx * 8u + 28u;                       // [0x00b0, 0x00d8] v35
    uint lowerByteOff = vbBase + lowerVertIdx * 8u + 28u;                       // [0x0158..0x0178] v12
    float3 posUpper = UnpackQuantizedVert(vbBase, upperByteOff, bias, scale, axis);
    float3 posLower = UnpackQuantizedVert(vbBase, lowerByteOff, bias, scale, axis);

    // [0x01ec..0x0270] Closure detection & stretch budget decay
    float3 delta = posUpper - posLower;                                         // [0x01ec..0x01f4]
    float  dist  = length(delta);                                               // [0x01f8..0x020c] v10

    uint  isSticky;
    float weight;
    float stickBudget;
    float breakThresh = baseBudget;                                             // v17

    if (delta.x <= snapThresh || dist <= snapThresh)                            // [0x01fc..0x0218]
    {
        isSticky    = 1u;                                                       // [0x0224]
        weight      = 1.0f;                                                     // [0x0220]
        stickBudget = baseBudget;                                               // [0x021c]
    }
    else                                                                        // [0x0228..0x0270]
    {
        uint  prevSticky = prevStateRaw.x;
        float prevWeight = asfloat(prevStateRaw.y);
        float prevBudget = asfloat(prevStateRaw.z);
        isSticky    = 0u;
        weight      = prevWeight;
        stickBudget = prevBudget;
        if (prevSticky != 0u)                                                   // [0x023c]
        {
            float excess = max(0.0f, dist - 2.0f * snapThresh);                 // [0x0240..0x0250]
            float drain  = min(prevBudget, (gParams.w * g_DeltaTime) * excess); // [0x0248..0x025c]
            stickBudget  = prevBudget - drain;                                  // [0x0260]
            breakThresh  = stickBudget;                                         // [0x0264]
            isSticky     = prevSticky;                                          // [0x0258]
        }
    }

    // [0x0274..0x0334] Snap-break check & unsigned modulo neighbor indices (idx +/- 1, idx +/- 2) % numPairs
    if (isSticky != 0u && dist > breakThresh)                                   // [0x0280, 0x0304..0x032c]
        isSticky = 0u;

    uint idxM1 = (lipPairIdx - 1u) % numPairs;                                  // [0x02a4..0x0334] (magic recip s3)
    uint idxP1 = (lipPairIdx + 1u) % numPairs;
    uint idxM2 = (lipPairIdx - 2u) % numPairs;                                  // [0x0288..0x0414]
    uint idxP2 = (lipPairIdx + 2u) % numPairs;                                  // [0x0360..0x0428]
    uint parity = tid & 1u;                                                     // [0x0290]

    // [0x0344..0x0498] Wave32 register-only 2-pass checkerboard 1D median filter via ds_bpermute_b32
    uint left1  = WaveReadLaneAt(isSticky, idxM1);                              // [0x0358]
    uint right1 = WaveReadLaneAt(isSticky, idxP1);                              // [0x0350]
    bool oddFlip = (parity == 1u) && (left1 == right1);                         // [0x0338..0x038c]
    if (oddFlip) isSticky = left1;                                              // [0x0390]

    uint left2  = WaveReadLaneAt(isSticky, idxM1);                              // [0x03b4]
    uint right2 = WaveReadLaneAt(isSticky, idxP1);                              // [0x03ac]
    bool evenFlip = (parity == 0u) && (left2 == right2);                        // [0x03e8..0x0438]
    if (evenFlip) isSticky = left2;                                             // [0x0440]

    float wLeft  = WaveReadLaneAt(weight, idxM1);                               // [0x03fc]
    float wRight = WaveReadLaneAt(weight, idxP1);                               // [0x03e0]
    float activeW = weight;
    if (oddFlip || evenFlip)                                                    // [0x0478..0x0498]
        activeW = min(weight, 0.5f * (wLeft + wRight));

    // [0x0454..0x04e4] Pass 3: 2-ring boundary ramp for non-sticky pairs adjacent to sticky zone
    uint sM2 = WaveReadLaneAt(isSticky, idxM2);                                 // [0x0454]
    uint sP1 = WaveReadLaneAt(isSticky, idxP1);                                 // [0x045c]
    uint sM1 = WaveReadLaneAt(isSticky, idxM1);                                 // [0x0464]
    uint sP2 = WaveReadLaneAt(isSticky, idxP2);                                 // [0x046c]
    if (isSticky == 0u)                                                         // [0x0484, 0x04a0]
    {
        if (sM1 != sP1)                                                         // [0x04b0, 0x04d8..0x04dc]
            activeW = max(0.4f, activeW);                                       // 1-hop neighbor ramp
        else if ((sP2 | sM2) != 0u)                                             // [0x04bc..0x04d0]
            activeW = max(0.15f, activeW);                                      // 2-hop neighbor ramp
    }

    // [0x04e8..0x0590] Weight exponential relaxation & 60%/40% pull displacement vectors
    uint  passIdx    = tid >> 5;                                                // [0x04e8] 0..4
    float nextWeight = weight;
    if (activeW > 0.01f)                                                        // [0x04f0] 0x3c23d70a
    {
        if (isSticky == 0u)                                                     // [0x04fc..0x052c]
        {
            nextWeight = activeW - activeW * (gParams.z * g_DeltaTime);
            if (nextWeight < 0.01f) nextWeight = 0.0f;                          // [0x0514..0x0528]
        }

        float  pullLen  = min(dist, breakThresh) * activeW;                     // [0x0530, 0x0540]
        float3 pullVec  = delta * (pullLen / (dist + 1e-6f));                   // [0x0534..0x0560]
        float3 pullLow  = 0.6f * pullVec;                                       // [0x0564..0x0574] 0x3f19999a
        float3 pullHigh = 0.4f * pullVec;                                       // [0x057c..0x058c] 0x3ecccccd

        // [0x0594..0x0858] Waves 0..numInfl-1: deform secondary lip influence vertex pairs
        if (passIdx < numInfl)
        {
            uint  inflOff  = 32u + (lipPairIdx * recordDwords + passIdx * 2u) * 4u; // [0x059c..0x05b4]
            uint2 inflRaw  = g_StickyConfig.Load2(inflOff);
            uint  loIdx    = inflRaw.x & 0xFFFFu;
            uint  hiIdx    = inflRaw.x >> 16;
            float inflW    = asfloat(inflRaw.y);

            uint   loOff = vbBase + loIdx * 8u + 28u;
            float3 loPos = UnpackQuantizedVert(vbBase, loOff, bias, scale, axis);
            PackQuantizedVert(loOff, loPos + inflW * pullLow, bias, scale, axis);  // [0x0648..0x0700]

            uint   hiOff = vbBase + hiIdx * 8u + 28u;
            float3 hiPos = UnpackQuantizedVert(vbBase, hiOff, bias, scale, axis);
            PackQuantizedVert(hiOff, hiPos - inflW * pullHigh, bias, scale, axis); // [0x0798..0x0854]
        }
        // [0x085c..0x0a94] Wave 4: deform primary lip anchor vertex pair (full weight 1.0)
        else if (passIdx == 4u)
        {
            PackQuantizedVert(lowerByteOff, posLower + pullLow,  bias, scale, axis); // [0x089c..0x094c]
            float3 curUpper = UnpackQuantizedVert(vbBase, upperByteOff, bias, scale, axis);
            PackQuantizedVert(upperByteOff, curUpper - pullHigh, bias, scale, axis); // [0x09e0..0x0a90]
        }
    }

    // [0x0a98..0x0ac4] Wave 0 only: persist updated per-lip-pair state to UAV u9
    if (passIdx == 0u)
        g_StickyState.Store3(lipPairIdx * 12u, uint3(isSticky, asuint(nextWeight), asuint(stickBudget)));
}
```

### 6.1.4 RDNA2 指令级黑科技剖析

- **5-Wave 重复计算换取零 LDS / 零 Barrier**：`[numthreads(160,1,1)]` 拆成 5 个并行 Wave32，每个 Wave 独立在 VGPR 中完成相同的 `ds_bpermute_b32` 5-邻域滤波，彻底避免使用 LDS 和 `s_barrier` 同步，使 5 个 Wave 各自并行写入不重叠的顶点对（4 个影响层 + 1 个主锚点层），仅 Wave 0 写回持久状态缓冲。
- **单指令字节重排实现 24-24-16 非对齐压缩**：`v_perm_b32`（选择码 `0x0c060500` 解包、`0x06050400` 打包）与 `v_cvt_*_sdwa src0_sel:WORD_1 / dst_sel:WORD_1` 配合 `v_med3_f32`，仅 7 条 VALU 指令完成跨双字非字节对齐的 64-bit 顶点编解码。
- **标量魔数倒数无分支求模**（`[0x0274..0x0334]`）：针对动态 `numLipPairs`（`s24`），利用 `v_rcp_iflag_f32` + `0x4f7ffffe` ($2^{32}-512$) 配合一步牛顿迭代（`s_mul_i32` / `s_mul_hi_u32`）与两次条件减法，在 10 余条指令内算出 `(idx +/- 1) % N` 与 `(idx +/- 2) % N`，直接驱动 `ds_bpermute_b32` 的字节偏移 `4 * laneIdx`。

---

## 6.2 Material-Tile 时域方差缩减皮肤 SSS：`subsurfacescatter:CS_SSSResolveVarianceReduction`

### 6.2.1 元信息与资源绑定表

| 字段 | 值 |
| :--- | :--- |
| 着色器名称 | `subsurfacescatter:CS_SSSResolveVarianceReduction_ae6aa4fe_Wrapped` |
| 阶段 / Wave 宽度 | `CS` / `Wave32` |
| 代码区间 / 指令数 | `0x168..0x1b7c`（6,676B）/ 1,312 insns / `BAD: 0` / `CONST_POOL: 0B` |
| 线程组拓扑 | `[numthreads(8, 8, 1)]`（`0x000c..0x001c: v_lshl_add_u32 v0, s6, 3, v0`） |

| 类型 | Root 槽位 | 字节偏移 (`s_load`) | `reg` | `stride` | 语义与用途 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `Sampler` | `imm slot=17` | 立即数 `s[0:3]` | `s1` | `0` | 线性钳位采样器（`0x92, 0xc00000, 0x18500000, 0`），用于采样 `t240` 辐照度/深度 Mip 金字塔 |
| `SRV` | `slot=0 (s4)` | `0x01a0` | `t212` | `4B` | 逐像素 1-bit 位图（`pixelLinearIdx >> 5`，`idxen`），标记启用微表面/皮肤预平滑或特殊 SSS 标志的像素 |
| `SRV` | `slot=0 (s4)` | `0x02a0` | `t90` | `16B` | `ExposureBuf`：`[0]` 曝光乘子 `s0`、`[4]` 全局缩放 `s1` |
| `SRV` | `slot=0 (s4)` | `0x02c0` | `t12` | `2044B` | 材质全局配置缓冲（`0x140` 去饱和度权重、`0x1f8` FP16 水面衰减系数） |
| `SRV` | `slot=0 (s4)` | `0x0300` | `t13` | `2048B` | 帧渲染全局缓冲（`0x370` 水深兜底、`0x384` 水面位图尺寸、`0x5dc/5e0/5e4` 默认 SSS Profile ID、`0x5f0` 帧计数 `frameIdx`） |
| `SRV` | `slot=0 (s4)` | `0x05a0` | `t93` | `48B` | **`SSSProfileTable`**：按 `profileID` 索引，每条 48B：`[0..11]: float3 invMeanFreePath_mm` ($1/d_{\text{rgb}}$)，`[12]: float maxMeanFreePath_mm` ($d_{\max}$)，`[32]: uint albedoMode`（`0`=纯辐照度，`1`=线性 Albedo，`2`=分半 `sqrt(Albedo)`） |
| `SRV` | `slot=0 (s4)` | `0x07a0` | `t94` | `4B` (2D) | 水下像素位图（每 16 行压缩为 16-bit 掩码） |
| `SRV` | `slot=0 (s4)` | `0x0920` | `t203` | `4B` (2D) | `GBuffer0`：`RGB` = 漫反射 Albedo，`A` = `(materialID & 31) / 255` |
| `SRV` | `slot=0 (s4)` | `0x0a60` | `t143` | `4B` (2D) | 水体次级深度图 |
| `SRV` | `slot=0 (s4)` | `0x0bc0` | `t205` | `4B` (2D) | `GBuffer1`：`RGB` = F0/Specular（压缩编码 $x^2(2-x^2)$），`A` = 额外掩码/粗糙度标志 |
| `SRV` | `slot=0 (s4)` | `0x0da0` | `t210` | `4B` (2D) | `GBuffer_SSSStrength`：`A` 通道为 `1 - sssStrength` |
| `SRV` | `slot=0 (s4)` | `0x0dc0` | `t59` | `4B` (2D) | `SceneDepth`（反向 Z 硬件深度） |
| `SRV` | `slot=0 (s4)` | `0x0fa0` | `t206` | `4B` (2D) | `GBuffer2`：`R` = 金属/特性字节，`G` = 湿润度/覆层掩码（`v14 = 1 - g`） |
| `SRV` | `slot=0 (s4)` | `0x1120` | `t50` | `4B` (2DArray) | 64x64 蓝噪声纹理数组（用于 9-tap Albedo 预平滑随机相位） |
| `SRV` | `slot=0 (s4)` | `0x13c0` | `t207` | `4B` (2D) | `GBuffer_Extra`：`RGBA` 携带按材质类复用的 5-5-5 sRGB Tint、SSS Profile ID 及半径缩放 |
| `SRV` | `slot=0 (s4)` | `0x1480` | `t142` | `4B` (2D) | 水面主深度图 |
| `CBV` | `slot=0 (s4)` | `0x15c0` / `0x1620` | `b5` / `b13` | `0` | 皮肤/毛发 SSS 半径映射区间（`b5[48..52, 72]`）与水面高度兜底（`b13[0x74c, 0x930]`） |
| `SRV` | `slot=1 (s5)` | `0x0000` | `t16` | `288B` | `ViewCameraBuf`：`[0..15]` 投影反线性化参数 `(projX, projY, projZ, projW)`，`[16..55]` 视空间射线重建矩阵，`[68..83]` `(screenW, screenH, rcpW, rcpH)` |
| `SRV` | `slot=1 (s5)` | `0x0020` | `t241` | `4B` (2D `R32_UINT`) | **`PackedDiffuseIrradiance`（与 `TL_PS_NoDir_*` 的 `MRT1` 直接对接！）**：bits `[31:22]`=R、`[21:12]`=G、`[11:2]`=B（均是截断 FP16 的高 10 位 `5e5m` 浮点），bits `[1:0]`=SSS 激活标志 |
| `SRV` | `slot=1 (s5)` | `0x0080` | `t251` | `4B` (2D `R16/32_UINT`) | **2x2 Fine Material-ID Sub-Tile Bitmask**：标记同质/跨材质边界，用于抑制皮肤与衣物/背景间的串色 |
| `SRV` | `slot=1 (s5)` | `0x00a0` | `t240` | `4B` (2D `RGBA16F` Mip) | **`IrradianceDepthMipPyramid`**：预生成 Mip 0..4 金字塔，`RGB` = 漫反射辐照度，`A` = 线性视空间深度 `linearZ` |
| `SRV` | `slot=1 (s5)` | `0x00c0` | `t250` | `4B` (2D `R16_UINT`) | **4x4 Coarse SSS-Tile Presence Bitmask**：每 texel 16 bit 对应 4x4 屏幕像素是否含 SSS 材质，用于采样前零开销跳过无效 tap |
| `UAV` | `slot=1 (s5)` | `0x0100` | `u17` | `4B` (2D `RGBA16F`) | `SceneColorHDR`：最终执行 `SceneColor.rgb += SSSResolved.rgb` 累加写出 |
| `CBV` | `slot=1 (s5)` | `0x0120` / `0x0140` | `b0` / `b26` | `0` | `b0[0xc8]` 相机 Z 高度；`b26` 为 **`SSSResolveCB`**：`[0]` 最小像素半径、`[4..8]` 淡入斜率与偏置、`[12..16]` 4-tap/8-tap 半径阈值、`[20..24]` 屏幕宽高 uint2、`[28]` 边界检测开关、`[32]` 时域帧索引、`[40..44]` 跨材质边界惩罚权重 |

### 6.2.2 材质特征位映射与核心物理公式

1. **G-Buffer 5-bit `materialID` 到 19-bit 材质特征掩码 LUT**（`[0x01d4..0x03ec]`）：
   `matID = uint(GBuffer0.a * 255.0) & 31` 经由 30 路编译展开分支映射为特征位掩码 `matFlags`（典型值：`matID=1 -> 0x1`, `matID=6 -> 0x80`（特殊 F0 旁路）, `matID=18 -> 0x0c`（5-5-5 sRGB Tint 皮肤/植被）, `matID=19 -> 0x2c`（带自定义 SSS Profile ID）, `matID=21 -> 0x422`, `matID=22 -> 0x622`（启用 9-tap 预平滑 + 皮肤半径重映射）, `matID=29 -> 0x2020`（通用 SSS 分支））。

2. **5-5-5 打包 sRGB-to-Linear Albedo Tint 解码**（`[0x0668..0x0780]`，当 `(matFlags & 12) == 12`）：
   从 `GBuffer_Extra.ba` 拼出 16-bit 整数 `p = (uint(b*255) << 8) | uint(a*255)`，提取 3 组 5-bit（bits `[4:0]`, `[9:5]`, `[14:10]`）及 bit 15（去饱和标志），按 IEC 61966-2-1 精确分段曲线转线性：
   $$c_{\text{lin}}(q) = \begin{cases} \left(\dfrac{q}{31 \cdot 1.055} + \dfrac{0.055}{1.055}\right)^{2.4} = (0.03057637\,q + 0.0521327)^{2.4}, & \dfrac{q}{31} > 0.04045 \\ \dfrac{q}{31 \cdot 12.92} = 0.002496754\,q, & \text{otherwise} \end{cases}$$

3. **9-Tap Hammersley + 蓝噪声 Albedo 预平滑核**（`[0x0af8..0x0e38]`）：
   对满足 `(matFlags & 0x400) || pixelBitmask` 的高细节皮肤/植被像素，以 $r_{\text{px}} = \text{screenDim} \cdot \frac{0.0003 \cdot s^{0.2}}{2\sqrt{2}\cdot Z_{\text{lin}} \cdot \text{projScale}}$ 为屏幕半径（`0x403504f3 = 2*sqrt(2)`, `0x399d4952 = 0.0003f`），用 64x64 蓝噪声与 LCG（`0x19660d`, `0x3c6ef35f`）扰动 Van der Corput 反转位序列（`s_brev_b32` 乘 `0x30000000 = 2^-31`），展开为 2 轮 x 4-tap（共 8 邻域 + 中心 = 9-tap，乘 `0x3de38e39 = 1/9`）平均 Albedo，用于消除皮肤高光毛孔的高频色度走样。

4. **自定义 `R10G10B10_FLOAT_U2`（5e5m）辐照度解包**（`[0x11b0..0x1214]`）：
   `t241` 中 32-bit 整数低 2 位为激活标志（`valid = (raw & 3) != 0`）；高 30 位为 3 个 10-bit 无符号浮点（FP16 去掉符号位和低 5 位尾数，动态范围 `0..65504`）：
   - `R = f16tof32((raw >> 17) & 0x7FE0)`
   - `G = f16tof32((raw >>  7) & 0x7FE0)`
   - `B = f16tof32((raw <<  3) & 0x7FE0)`

5. **Christensen-Burley (2015) 归一化扩散与 Golubev (2018) 解析三次方根逆 CDF 重要性采样**（`[0x12b8..0x1990]`）：
   - **99.9% 能量包络屏幕半径**（`[0x1318..0x134c]`）：
     由 Burley 径向 CDF 在 $u = 0.999$ 处的精确解析半径 $r_{0.999} = 19.86022\,d$，转换为米并投影到屏幕：
     $$R_{\text{world}} = 0.01986026 \cdot d_{\max,\text{mm}}, \qquad R_{\text{px}} = \left\|\left\lfloor \frac{R_{\text{world}}}{2\sqrt{2}\,Z_{\text{lin}} \cdot \text{projScale}_{xy}} \cdot \text{screenDim}_{xy} \right\rfloor\right\|$$
     自适应采样数：`R_px <= minRad` -> `N = 0`（跳过卷积）；`R_px <= midRad` -> `N = 4` 且平滑淡入 `blend = saturate(R_px * s0 + s1)`；否则 `N = 8`, `blend = 1.0`。
   - **基于样本覆盖面积比的 Mip 级方差缩减公式**（`[0x1440..0x1628]`）：
     当卷积盘较大而采样数仅 `4/8` 时，为抑制蒙特卡洛颗粒方差，直接从采样面积比推导预滤波金字塔 `t240` 的连续 Mip 级：
     $$\text{mip}_{\text{var}} = -\frac{1}{2} \log_2\!\left(\frac{0.0625 \cdot N}{10^{-6} \cdot d_{\max,\text{mm}}^2 \cdot \text{invProj}_x \cdot \text{invProj}_y}\right), \qquad \text{LOD} = \text{clamp}\!\Big(\max\big(\text{mip}_{\text{var}},\; \min(2.0,\; 0.15\cdot \text{invProj}_x)\big),\; 0,\; 4\Big)$$
   - **双相位时域 Interleaved Gradient Noise (Jimenez 2014)**（`[0x14ac..0x15b0]`）：
     用 `(frame + 9) & 63` 与 `(frame + 5) & 63` 驱动两组 IGN（系数 `5.588238`, `0.06711056`, `0.00583715`, `52.98292`），分别产生径向分层抖动 $j_r = 0.4 + 0.2\,\text{IGN}_1 \in [0.4, 0.6]$ 和方位角随机旋转 $j_\theta = \text{IGN}_2 \in [0, 1)$。
   - **解析逆 CDF 与无 `exp` 精确雅可比权值**（`[0x1670..0x1904]`）：
     对第 $i \in \{0, \dots, N-1\}$ 个样本，令 $u_i = 1 - \frac{i + j_r}{N}$，$\theta_i = 2\pi \cdot \text{fract}(\frac{i}{N} + j_\theta)$：
     $$G = 1 + 4 u_i \left(2 u_i + \sqrt{1 + 4 u_i^2}\right), \qquad g = G^{-1/3}, \qquad V = 1 + g + g^2 G = 1 + G^{-1/3} + G^{1/3}$$
     $$r_{\text{sample,m}} = 0.001 \cdot d_{\max,\text{mm}} \cdot 3 \ln\!\left(\frac{V}{4 u_i}\right) = 0.001 \cdot d_{\max,\text{mm}} \cdot \Big(-6\ln 2 - 3\ln 2 \cdot \log_2(u_i) + 3\ln 2 \cdot \log_2(V)\Big)$$
     在 `t240` 中采样 `(L_sample.rgb, Z_sample)` 后，重建采样点与中心点的真实 3D 视空间欧氏距离（单位：毫米）：
     $$r_{\text{3D,mm}} = 1000 \cdot \|P_{\text{view}}(\text{uv}_i, Z_{\text{sample}}) - P_{\text{view}}(\text{uv}_0, Z_{\text{center}})\|$$
     利用 Cardano 代数恒等式 $t = e^{-r/(3d_{\max})} = \frac{4u_i}{V} \implies t^3 + t = \frac{4 u_i (V^2 + 16 u_i^2)}{V^3}$，将 $1/r$ 奇点在分子分母间解析抵消，得到**零 `exp` 的精确逆 PDF 权重**和 **RGB 三通道色度分离 Burley 扩散权重**：
     $$W_{\text{invPDF}} = \frac{8\pi d_{\max,\text{mm}} \cdot V^3}{4 u_i (V^2 + 16 u_i^2)}, \qquad W_c(r_{\text{3D}}) = W_{\text{invPDF}} \cdot \frac{1}{8\pi d_c}\left(2^{-\log_2(e)\cdot r_{\text{3D}}/d_c} + 2^{-\frac{\log_2(e)}{3}\cdot r_{\text{3D}}/d_c}\right)$$
   - **能量归一化与跨材质边界缩减**（`[0x1920..0x1990]`）：
     累计跨材质惩罚因子 $M = 1 + \sum_i m_i$（其中同材质样本 $m_i = 1.0$，经 `t251` 2x2 Bitmask 判定跨材质边界时 $m_i = \text{mismatchScale}$），最终卷积结果：
     $$L_{\text{conv}, c} = \frac{M}{N + 1} \cdot \frac{\sum_i W_{c,i} L_{\text{sample}, c, i}}{\sum_i W_{c,i}}, \qquad L_{\text{out}, c} = L_{\text{center}, c} + \text{blend} \cdot (L_{\text{conv}, c} - L_{\text{center}, c})$$
     再乘以经 `albedoMode`（`1.0` / `albedo` / `sqrt(albedo)`）处理后的漫反射反照率及曝光因子，**累加写回** `SceneColorHDR`（`u17`）。

### 6.2.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// subsurfacescatter:CS_SSSResolveVarianceReduction_ae6aa4fe_Wrapped
// RDNA2 Wave32, 1,312 insns [0x0000..0x1a10]

[numthreads(8, 8, 1)]
void CS_SSSResolveVarianceReduction(uint3 groupID : SV_GroupID, uint3 tid : SV_GroupThreadID)
{
    // [0x0000..0x0060] Pixel coordinate & viewport bounds guard
    uint2  px     = groupID.xy * 8u + tid.xy;
    float4 vp     = g_ViewCamBuf.LoadFloat4(68);        // (W, H, rcpW, rcpH)
    float3 accumOut = 0.0f;
    uint   writeMask = 0u;
    if ((float)px.x >= vp.x || (float)px.y >= vp.y) goto L_WriteOutput; // [0x004c..0x0060 -> L_19d4]

    // [0x0064..0x01d4] Fetch GBuffer0..2, SceneDepth, WaterMask; reconstruct view ray
    float4 gb0 = g_GBuffer0_AlbedoMat.Load(int3(px, 0));         // t203 [0x00c4]
    float4 gb1 = g_GBuffer1_F0.Load(int3(px, 0));                // t205 [0x00cc]
    float  rawDepth = g_SceneDepth.Load(int3(px, 0)).x;          // t59  [0x0104]
    float2 gb2 = g_GBuffer2_Props.Load(int3(px, 0)).xy;          // t206 [0x010c]
    uint   waterBits = g_WaterMask.Load(int3(min(px.x, wW-1), min(px.y >> 4, wH-1), 0)).x; // t94 [0x00fc]
    bool   isUnderwater = (waterBits & (1u << (px.y & 15u))) != 0u;

    float2 ndc = float2(((float)px.x + 0.5f) * 2.0f * vp.z - 1.0f,
                        1.0f - ((float)px.y + 0.5f) * 2.0f * vp.w); // [0x0130..0x0158]
    float3 viewRay = ReconstructViewRay(g_ViewCamBuf, ndc);      // [0x0160..0x0180] (v3, v4, v2)

    float3 albedo = gb0.rgb;
    // RAGE smooth F0 decode: f(x) = x^2 * (2 - x^2) [0x0194..0x01d0]
    float3 f0     = (gb1.rgb * gb1.rgb) * (2.0f - gb1.rgb * gb1.rgb);
    uint   matID  = (uint)(gb0.a * 255.0f) & 31u;                // [0x0188, 0x01b0, 0x01c4]

    // [0x01d4..0x03ec] 30-entry MaterialID -> 19-bit feature bitmask LUT
    uint matFlags = DecodeMaterialFeatureFlagsLUT(matID);        // 0..29 -> bitmask (see table above)

    // [0x03f8..0x0528] Linearize depth & compute underwater column thickness if underwater
    float  sssStrength = 1.0f - g_GBuffer_SSSStrength.Load(int3(px, 0)).a; // t210 [0x03f8, 0x0430]
    float4 projParams  = g_ViewCamBuf.LoadFloat4(0);             // (projX, projY, projZ, projW)
    float  linearZ     = projParams.z / ((projParams.w + 1.0f) - rawDepth); // [0x0418..0x0428]
    float  dryFactor   = 1.0f - gb2.y;                           // [0x0410]
    float  waterDepth  = 0.0f;
    if (isUnderwater)                                            // [0x0434..0x0528]
        waterDepth = ComputeWaterColumnDepth(px, linearZ, viewRay.z, projParams);

    // [0x052c..0x118c] Decode GBuffer_Extra, 5-5-5 sRGB Tint, SSS ProfileID, Radius & 9-tap Albedo Pre-Blur
    uint  profileID = 0u;
    float sssRadiusScale = 0.0f;
    if ((matFlags & 0x80u) == 0u)                                // [0x052c..0x0f00]
    {
        float4 gbExtra = g_GBufferExtra.Load(int3(px, 0));       // t207 [0x054c]
        if ((matFlags & 0x2400u) == 0u)
        {
            // [0x0568..0x08ec] Standard / 5-5-5 sRGB Tint / Wet-Albedo / Metallic paths
            DecodeStandardMaterialSSSParams(matFlags, gbExtra, gb1.a, albedo, f0, profileID, sssRadiusScale);
        }
        else
        {
            // [0x08f0..0x0ef4] Dedicated Skin / Foliage SSS Path (0x400 / 0x2000)
            uint linIdx  = (uint)(vp.x * (float)px.y + (float)px.x);
            bool pxFlag  = (g_PixelSSSBitmask.Load(linIdx >> 5) & (1u << (linIdx & 31u))) != 0u; // t212 [0x092c]
            DecodeSkinFoliageProfile(matFlags, pxFlag, gbExtra, gb2.x, sssStrength,
                                     profileID, sssRadiusScale, /*out*/ preBlurScale);

            // [0x0af8..0x0e38] 9-Tap Hammersley + BlueNoise Albedo Pre-Blur (pore/micro-chroma anti-aliasing)
            if (ShouldPreBlurAlbedo(matFlags, pxFlag, isUnderwater))
            {
                float2 blurRadPx = vp.xy * (0.0003f * pow(preBlurScale, 0.2f)) /
                                   (2.828427f * linearZ * projParams.xy); // [0x0af8..0x0b3c]
                if (blurRadPx.x > 0.0f && blurRadPx.y > 0.0f)
                {
                    float bn = g_BlueNoise64.Load(int4(px & 63u, 0, 0)).x; // t50 [0x0b78]
                    uint seed = LcgHashBlueNoise(g_FrameIdx, (uint)(bn * 8.0f)); // [0x0b84..0x0c20]
                    float rOff = (float)(seed & 0xFFFFu) * 1.525879e-5f;   // 2^-16
                    float3 sumAlb = albedo;
                    // [0x0c28..0x0e1c] 2 iterations x 4 unrolled taps (s = 1..8)
                    for (uint s = 1u; s < 9u; s += 4u)
                    {
                        [unroll] for (uint k = 0u; k < 4u; ++k)
                        {
                            uint idx = s + k;
                            float2 jitter = float2(
                                frac(rOff + ((float)idx + 0.5f) * (1.0f / 9.0f)) * 2.0f - 1.0f,
                                (float)(reversebits(idx) ^ seed2) * 4.656613e-10f - 1.0f // 2^-31
                            );
                            int2 spx = int2(clamp(float2(px) + jitter * blurRadPx, 0.0f, vp.xy - 1.0f));
                            sumAlb += g_GBuffer0_AlbedoMat.Load(int3(spx, 0)).rgb;
                        }
                    }
                    albedo = sumAlb * (1.0f / 9.0f);              // [0x0e20..0x0e30] 0x3de38e39
                }
            }
            // [0x0e3c..0x0edc] Optional luminance-weighted tint/desaturation (bit 11)
        }
    }
    else                                                          // [0x0f04..0x0f48] Special F0 bypass (0x80)
    {
        f0 = isUnderwater ? 0.005835262f : 0.04646096f;
    }
    // [0x0f4c..0x118c] Water attenuation, dielectric F0 clamping & diffuse energy conservation (1 - max3(F0))
    ApplyDiffuseEnergyConservation(matFlags, dryFactor, waterDepth, albedo, f0);

    // =========================================================================
    // [0x1198..0x1994] CORE SSS VARIANCE-REDUCTION BURLEY RESOLVE
    // =========================================================================
    uint packedIrr = g_PackedDiffuseIrradiance.Load(int3(px, 0)).x; // t241 [0x1198]
    writeMask = ((packedIrr & 3u) != 0u) ? 1u : 0u;                 // [0x11b0..0x11b8]
    if (writeMask == 0u) goto L_WriteOutput;                        // [0x11c0..0x11c4 -> L_19d4]

    // [0x11d8..0x1214] Unpack custom R10G10B10_FLOAT_U2 (5e5m top 10 bits of FP16)
    float3 centerIrr = float3(
        f16tof32((packedIrr >> 17) & 0x7FE0u),                      // R -> v11
        f16tof32((packedIrr >>  7) & 0x7FE0u),                      // G -> v10
        f16tof32((packedIrr <<  3) & 0x7FE0u)                       // B -> v9
    );
    float2 centerUV = (float2(px) + 0.5f) * vp.zw;                  // [0x11e8, 0x1204]

    // [0x121c..0x129c] Fetch SSS Profile albedoMode (0=1.0, 1=albedo, 2=sqrt(albedo))
    uint albedoMode = g_SSSProfiles[profileID].albedoMode;          // t93 off=32
    if (albedoMode == 2u)      albedo = sqrt(albedo);               // [0x1268..0x1274]
    else if (albedoMode == 0u) albedo = 1.0f;                       // [0x127c..0x1294]

    if (sssRadiusScale > 0.0f)                                      // [0x12a4..0x12a8 -> L_1994]
    {
        // [0x12b8..0x134c] Fetch invMeanFreePath (1/d_rgb) & maxMeanFreePath_mm; compute 99.9% disk radius
        float3 invD_mm   = g_SSSProfiles[profileID].invMeanFreePath_mm / sssRadiusScale; // v40, v39, v38
        float  dMax_mm   = g_SSSProfiles[profileID].maxMeanFreePath_mm * sssRadiusScale; // v32
        float3 centerPos = viewRay * linearZ;                       // [0x12dc..0x12ec] 3D view-space pos (m)
        float2 invProj   = 1.0f / (2.828427f * linearZ * projParams.xy); // [0x12c8..0x12fc]

        // 0x3ca2b1fd = 0.01986026 = Burley_r_invCDF(0.999) / 1000.0 (mm -> m)
        float2 maxRadPx  = float2(int2(vp.xy * invProj * (0.01986026f * dMax_mm))); // [0x1318..0x133c]
        uint   pixelRad  = (uint)length(maxRadPx);                  // [0x1340..0x134c]

        // [0x1350..0x13e0] Adaptive sample count (0 / 4 / 8) and fade-in blend factor
        uint  midRadThresh = SelectMidRadiusThresh(matFlags, b26);  // b26[12] or b26[16]
        uint  numSamples   = 0u;
        float blend        = 1.0f;
        if (pixelRad > b26.minRadius)                               // [0x13a4]
        {
            if ((float)pixelRad <= (float)midRadThresh)             // [0x13c0]
            {
                numSamples = 4u;                                    // [0x13d0]
                blend      = saturate((float)pixelRad * b26.fadeSlope + b26.fadeBias); // [0x13d8]
            }
            else
            {
                numSamples = 8u;                                    // [0x13b8]
            }
        }

        float3 resolvedIrr = centerIrr;
        if (numSamples > 0u)                                        // [0x13f4..0x196c]
        {
            // [0x1430..0x1628] Variance-Reduction Mip Level + Dual-Phase Temporal IGN
            float  areaScale = 1e-6f * (dMax_mm * dMax_mm) * invProj.x * invProj.y;
            float  mipVar    = -0.5f * log2((0.0625f * (float)numSamples) / areaScale); // [0x144c..0x153c]
            float  mipClamp  = clamp(max(mipVar, min(2.0f, 0.15f * invProj.x)), 0.0f, 4.0f); // [0x14fc..0x1620]

            float  tR   = (float)((b26.frameIdx + 9u) & 63u) * 5.588238f; // [0x14ac..0x14d8]
            float  tA   = (float)((b26.frameIdx + 5u) & 63u) * 5.588238f; // [0x14b8..0x14ec]
            float  ignR = frac(52.98292f * frac(0.06711056f * ((float)px.x + tR) + 0.00583715f * ((float)px.y + tR)));
            float  ignA = frac(52.98292f * frac(0.06711056f * ((float)px.x + tA) + 0.00583715f * ((float)px.y + tA)));
            float  uJitter   = 0.4f + 0.2f * ignR;                  // [0x15a0] [0.4, 0.6]
            float  phiJitter = ignA;                                // [0x15ac] [0, 1)

            // Precompute per-channel Burley constants [0x15d0..0x1618]
            float3 norm8PiInvD = invD_mm * 0.03978873f;             // 1/(8*pi*d_c)
            float3 log2e_invD  = invD_mm * 1.442695f;               // log2(e)/d_c
            float3 log2e_inv3D = invD_mm * 0.4808984f;              // log2(e)/(3*d_c)
            float  dMax_m      = dMax_mm * 0.001f;                  // mm -> m
            float  eightPiDMax = dMax_mm * 25.13274f;               // 8*pi*d_max
            float  rcpN        = rcp((float)numSamples);

            float3 sumColor  = 0.0f;
            float3 sumWeight = 0.0f;
            float  sumMatch  = 1.0f;                                // center pixel weight

            // [0x1668..0x191c] Burley Importance-Sampled Disk Convolution Loop
            for (uint i = 0u; i < numSamples; ++i)
            {
                float u     = 1.0f - ((float)i + uJitter) * rcpN;   // [0x1678..0x1684]
                float turns = frac((float)i * rcpN + phiJitter);    // [0x167c..0x168c]

                // Exact Cardano inverse CDF for Burley Normalized Diffusion [0x1690..0x16f8]
                float G   = 1.0f + 4.0f * u * (2.0f * u + sqrt(1.0f + 4.0f * u * u));
                float g   = pow(G, -1.0f / 3.0f);                   // 0xbeaaaaab = -1/3
                float V   = 1.0f + g + (g * g) * G;                 // 1 + G^(-1/3) + G^(1/3)
                float r_m = dMax_m * (-4.158883f - 2.079442f * log2(u) + 2.079442f * log2(V));
                // (-6*ln2 - 3*ln2*log2(u) + 3*ln2*log2(V)) == 3 * ln(V / (4*u))

                float2 dir = float2(cos(turns * 6.283185f), sin(turns * 6.283185f));
                float2 uv  = centerUV + dir * invProj * r_m;        // [0x16f8..0x1710]

                // [0x1714..0x1764] 4x4 Coarse SSS-Tile Bitmask Rejection (t250)
                uint2 tilePx   = uint2(floor(uv * float2(b26.maskDim)));
                uint  mask4x4  = g_CoarseSSSTileMask.Load(int3(tilePx >> 2, 0)).x;
                uint  bit4x4   = 1u << (((tilePx.y & 3u) << 2) | (tilePx.x & 3u));
                if ((mask4x4 & bit4x4) == 0u) continue;             // Zero-bandwidth skip!

                // [0x1774] Sample pre-filtered Irradiance.rgb + LinearDepth.a at variance-reduction LOD
                float4 samp = g_IrradianceDepthMip.SampleLevel(s_LinearClamp, uv, mipClamp); // t240

                // [0x1784..0x17e8] 2x2 Fine Material-ID Cross-Boundary Detection (t251)
                bool matMismatch = false;
                if (enableMatIsolation)
                {
                    uint2 sp = uint2(uv * vp.xy);
                    uint  m2 = g_FineMatSubTileMask.Load(int3(min(sp >> 1, fineMax), 0)).x;
                    uint  b2 = matBitPattern << (((sp.x & 1u) << 1) | ((sp.y & 1u) << 2));
                    matMismatch = (m2 & b2) != 0u;
                }

                // [0x17ec..0x187c] Reconstruct 3D view-space sample position & true 3D Euclidean distance (mm)
                float2 sNdc = float2(uv.x * 2.0f - 1.0f, 1.0f - uv.y * 2.0f);
                float3 sPos = ReconstructViewRay(g_ViewCamBuf, sNdc) * samp.a;
                float  r3D_mm = length(sPos - centerPos) * 1000.0f; // [0x1840..0x187c]

                // [0x17fc, 0x1838..0x1878] Exact zero-exp Jacobian inverse PDF: 8*pi*dMax * V^3 / (4*u*(V^2 + 16*u^2))
                float invPDF = (eightPiDMax * V * V * V) / ((4.0f * u) * (V * V + 16.0f * u * u));

                // [0x1884..0x1904] RGB-separated Burley Normalized Diffusion evaluation
                float3 burley = norm8PiInvD * (exp2(-r3D_mm * log2e_invD) + exp2(-r3D_mm * log2e_inv3D));
                float3 w = (samp.a > 0.0f) ? (burley * invPDF) : 0.0f;

                sumColor  += samp.rgb * w;
                sumWeight += w;
                sumMatch  += matMismatch ? b26.mismatchWeight : 1.0f; // [0x18e8, 0x18fc]
            }

            // [0x1920..0x196c] Normalize per channel with cross-boundary energy factor
            float matchScale = sumMatch / ((float)numSamples + 1.0f);
            resolvedIrr.r = (sumWeight.r == 0.0f) ? centerIrr.r : (sumColor.r * matchScale / sumWeight.r);
            resolvedIrr.g = (sumWeight.g == 0.0f) ? centerIrr.g : (sumColor.g * matchScale / sumWeight.g);
            resolvedIrr.b = (sumWeight.b == 0.0f) ? centerIrr.b : (sumColor.b * matchScale / sumWeight.b);
        }

        // [0x1970..0x1990] Blend resolved irradiance with center irradiance (v_fma_mix_f32 directly on FP16 center!)
        centerIrr = lerp(centerIrr, resolvedIrr, blend);
    }

    // [0x1994..0x19d0] Multiply by final albedo & dual exposure scale
    float2 expScale = g_ExposureBuf.LoadFloat2(0);                  // t90
    accumOut = (centerIrr * albedo) * (expScale.x * expScale.y);

L_WriteOutput:
    // [0x19d4..0x1a10] Additive composite into HDR SceneColor UAV (u17)
    if (writeMask != 0u)
    {
        float4 dst = g_SceneColorHDR[px];
        dst.rgb += accumOut;
        g_SceneColorHDR[px] = dst;
    }
}
```

### 6.2.4 RDNA2 指令级黑科技剖析

- **自定义 3x10-bit 浮点缓冲与 `v_fma_mix_f32` 混合精度直连**：在 `[0x1970..0x1980]` 处，RDNA2 使用 `v_fma_mix_f32 v2, v26, 1.0, -v12 op_sel_hi:[0,0,1]` 直接把寄存于 `v12/v14/v15` 中的**原始未转换 16-bit FP16 中心辐照度**与 FP32 卷积结果做减法（硬件自动将 `src2` 作为 FP16 提升至 FP32），零成本省去 3 条 `v_cvt_f32_f16` 寄存器保活。
- **Cardano 解析逆 CDF 的零 `exp()` 逆 PDF 雅可比消元**：传统 Burley 重要性采样在计算权重时必须重新对 $d_{\max}$ 求两次 `exp()` 以得到 $p(r)$；RAGE 9 直接复用逆 CDF 求解过程中的中间量 $V = 1 + G^{-1/3} + G^{1/3}$，通过 $W_{\text{invPDF}} = \frac{8\pi d_{\max} V^3}{4u(V^2 + 16u^2)}$ 省去每 tap 两次超越函数调用并彻底消除 $r \to 0$ 除零奇点。
- **双级位图提前剔除（4x4 Coarse + 2x2 Fine）**：4x4 粗位图在 `image_sample_l` 之前就拦截非 SSS 背景像素，避免发出无用纹理请求与 3D 视空间距离计算；2x2 细位图仅对命中像素执行跨材质边界检测，防止角色面部边缘出现背景黑边或衣物色渗。

---

## 6.3 微光学 PBR 延迟光照矩阵：四路着色器结构对齐 Diff 与公共骨架

![图 8 · 四大微光学 PBR 物理光路对比图](../figures/fig08_micro_optics_pbr_4models.svg)

四份 `TL_PS_NoDir_PBR_MATERIAL_*` 着色器均源自同一套 RAGE 9 延迟片元光照 Uber-Shader（`NoDir` 表示处理非定向局部 Clustered 光源 + 间接 IBL + 水体焦散 + 后处理混合；太阳定向光在独立 Pass 中完成）。

### 6.3.1 四路着色器元信息、资源差异与指令级结构 Diff 矩阵

| 着色器变体 | 指令数 | 代码大小 | 绑定资源数 | 相对 `DIFFRACTION` 的独占资源差异 | 逆向循环数 | 专属浮点常量数 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `DIFFRACTION` (`42ad1e50`) | 3,806 | 20,760B | 53 | 基准：`+cbv b8 (0x15e0)`（光栅配置表），`+srv t119 (0x13c0)`（切线/衍射 GBuffer） | 5（含 2D/1D 衍射级次循环） | 64（含 CIE XYZ 7-高斯参数） |
| `IRIDESCENCE` (`42ad1e50`) | 3,522 | 19,296B | 54 | `+srv t94 (0x10e0)`（Belcour-Barla 2-行傅里叶 CIE 光谱 LUT），`+srv t74 (0x1300)`（IBL 薄膜预积分 LUT），`-cbv b8` | 3 | 16（含 `XYZ_TO_CIERGB`） |
| `RETROREFLECTION` (`42ad1e50`) | 3,485 | 18,952B | 52 | `+srv t412 (slot1 0x040)`（车灯/手电逆反射专属光源色彩），`-cbv b8`, `-srv t119` | 3 | 4（`-4/9`, `0.96`, `1.001`, `-0.51/1.51`） |
| `DIFFRACTION_GLOBAL_GLINTS` (`27310b67`) | 5,765 | 31,692B | 55 | `+srv t22 (0x0000, stride=136)`（光源闪片属性表），`+srv t41 (0x0640)`（雨天清漆环境贴图） | 5 | 101（含 Deliot-Belcour 解析 Probit/多项式 + 衍射） |

Python 序列对齐（抽象寄存器编号，保留操作码与浮点常量）精确划分出**公共骨架**与**四大独占微光学注入点**（PC 以各文件实际地址标注）：

| 管线阶段 | `DIFFRACTION` | `IRIDESCENCE` | `RETROREFLECTION` | `DIFFRACTION_GLINTS` | 差异性质 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. G-Buffer 读取与 12+12 八面体法线解包** | `0x0000..0x04e8` | `0x0000..0x04cc` | `0x0000..0x04c4` | `0x0000..0x0524` | 公共（`GLINTS` 首部开启 `s_wqm_b32` 全四像素模式） |
| **2. 注入点 A：材质参数与光学预处理** | `0x04ec..0x0624`（Duff ONB + 11b 切线角 + 光栅表） | `0x04d0..0x0508`, `0x0800..0x08c4`（膜厚/IOR 解码） | `0x04c8..0x0600`（Rodrigues 法线旋转） | `0x0528..0x06a8`（衍射）+ `0x0c48..0x1e54`（**Glints 2x2 Quad 足迹 + 四面体单形采样 + 雨天清漆**） | **四路独占** |
| **3. 级联大气雾散射 + 16-Slice 环境 LUT + 微纤维 Sheen + 湿润孔隙变暗** | `0x062c..0x0bb0` | `0x0558..0x0a94` | `0x0604..0x0b1c`（无 Sheen） | `0x06ac..0x0c44`, `0x1e58..0x1ef8` | 公共（`RETROREFLECTION` 省略 Sheen） |
| **4. 水下焦散双层流动采样 + 4-tap 深度双边上采样 + 水下太阳透射** | `0x0bb4..0x17a8` | `0x0a98..0x1690` | `0x0b20..0x1714` | `0x1efc..0x2ae8` | 100% 公共 |
| **5. 3D Light-Tile 集群光源 Wave32 标量化循环 + 4 类面积光（Spot/Capsule/Point/Quad）+ 虚拟阴影图块** | `0x17ac..0x3dc8` | `0x1694..0x3c80` | `0x1718..0x3bf8` | `0x2aec..0x58f0`（内含 `0x5564..0x5874` Glints 距离/光照淡出） | 公共骨架 + `GLINTS` 距离淡出 |
| **6. 注入点 B：直接光微光学 BRDF 核心** | `0x3dd0..0x4074`（基础 PBR）+ **`0x4078..0x48c0`（2D/1D 波动衍射）** | `0x3c84..0x3e24` + **`0x3e28..0x4028`（薄膜 Airy 干涉）** | **`0x3a90..0x3fb8`（玻璃微珠逆反射 BRDF）** | `0x58f4..0x5a9c` + **`0x5aa0..0x6670`（解析二项闪片 NDF）** + **`0x68dc..0x7138`（衍射）** + **`0x713c..0x7248`（雨天清漆）** | **四路独占** |
| **7. 注入点 C：间接光 IBL 与专属补光** | `0x4930..0x4c08`（标准 Split-Sum + 多散射 IBL） | **`0x41a0..0x4414`（IBL 薄膜 LUT `t74` + `t94`）** | **`0x42d4..0x4530`（车灯/手电专属逆反射虚拟光源）** | **`0x72b8..0x7598`（雨天清漆 IBL + IGN 随机切换 `t41`）** | 公共 + **三路专属扩展** |
| **8. 弯折法线锥交集镜面遮蔽 + 高亮脉冲 + 曝光 + 双 MRT 输出** | `0x4c0c..0x5114` | `0x4654..0x4b5c` | `0x4530..0x4a38` | `0x76c0..0x7bc8` | 100% 公共 |

### 6.3.2 公共延迟光照与 Clustered 光源循环骨架（含核心物理公式与 HLSL 伪代码）

所有 4 个着色器共享以下高精度渲染基础设施（PC 锚点引自 `DIFFRACTION`）：

1. **12+12-bit 八面体法线解包**（`[0x0138..0x02d0]`）：从 `GBuffer_Normal`（`t116`）的 3 个 8-bit 通道拼成 24-bit，拆为两个 12-bit 整数乘 `0x3a000801 = 2/4095` 减 `1.0` 映射至 `[-1, 1]`，还原单位法线 $N$。
2. **Frostbite 能量守恒 Disney/Burley 漫反射**（`[0x3dd8..0x3e74]`）：
   $$F_{d, \text{retro}} = 2 \alpha (L\cdot H)^2 \Big(F_{5}(N\cdot L) + F_{5}(N\cdot V) + (2\alpha(L\cdot H)^2 - 1) F_5(N\cdot L) F_5(N\cdot V)\Big)$$
   $$f_d = \frac{1 - \frac{0.51}{1.51}\alpha}{\pi} \cdot \Big( (1 + (0.5\alpha - 1)F_5(N\cdot L))(1 + (0.5\alpha - 1)F_5(N\cdot V)) + F_{d,\text{retro}} \Big)$$
   其中 $F_5(x) = (1 - x)^5$，`0xbddc2d7d = -0.51 / (1.51 * pi) = -0.1075086f`（`RETROREFLECTION` 显式写成 `(1 - 0.3377483 * a) / pi`，`0xbeaced5a = -0.51 / 1.51`）。
3. **微纤维织物/灰尘 Sheen 瓣（Henyey-Greenstein 相函数）**（`[0x0a28..0x0aa4]`, `[0x3e78..0x3ee4]`）：
   由 `y = saturate((1 - wetness) * fuzz)` 计算：
   $$u = \min(2y, 1), \quad e = \exp\!\left(-\frac{1 - 0.95 u^2}{3 y}\right), \quad s_{\text{amp}} = \frac{1}{4} e (e^2 + 3), \quad g = 0.9\,\text{saturate}(2y - 1)$$
   $$f_{\text{sheen}} = \frac{s_{\text{amp}}}{\pi}(1 - 0.9204226\,g)\cdot F_{\text{diffBase}} \cdot \left(2 + \frac{1 - g^2}{(1 + g^2 + 2 g (L\cdot V))^{3/2}}\right)$$
4. **GGX 镜面微表面与 4 阶解析多散射能量补偿**（`[0x3eec..0x4074]`）：
   对 Smith-Height-Correlated GGX 乘以 Turquin / Kulla-Conty 形式的解析多散射补偿项 $1 + F_0 \cdot (1/E(\alpha, N\cdot L) - 1)$，其中方向反照率拟合多项式为：
   $$P_\alpha(\alpha) = -1.4594\,\alpha \Big(((0.73343\,\alpha - 2.61748)\,\alpha + 2.77203)\,\alpha - 0.20276\Big)$$
   $$P_\mu(\mu) = \mu \Big((((4.51786\,\mu - 13.70343)\,\mu + 15.88844)\,\mu - 9.11368)\,\mu + 3.09507\Big)$$
   $$E(\alpha, \mu) = 1 + P_\alpha(\alpha) \cdot P_\mu(\mu), \qquad M_{\text{ms}} = 1 + F_0 \cdot \left(\frac{1}{E(\alpha, \mu)} - 1\right)$$
5. **湿润孔隙反照率变暗**（`[0x0b14..0x0bb0]`，Lekner-Dorf / Lagarde 折射率 $n = 1.33$ 内部反射曲线）：
   $$s = \sqrt{\text{albedo}}, \qquad \text{albedo}_{\text{wet}} = \text{saturate}\!\left(\frac{2.33\,s - 0.33}{2.33 - 0.33\,s}\right)^2$$
6. **Clustered 3D 光源位图 Wave32 标量化循环与 4 类面积光**（`[0x17ac..0x3dc8]`）：
   8x8 屏幕瓦片在 `t83`（3D `R32_UINT`）第 0 层存放 `[minWord : 16 | maxWord : 16]`，Wave 内经 5 步 `v_min/max/or_u32_dpp` + `v_permlanex16_b32` 归约至标量，逐字用 `s_ff1_i32_b32` 弹出光源索引（每光源 512B 结构体存于 `t47`）。支持 **Spot/Disk（`type=1`）**、**Capsule/Tube（`type=2`）**、**Point/Sphere（`type=0`）** 以及基于 **Girard 球面超角定理 + 5 阶 `acos` 多项式**（系数 `-0.004360132, 0.01946747, -0.04513027, 0.08797309, -0.2145329, pi/2`）的**矩形面光（`type=3`）**，并结合 `t231`/`t232` 两级稀疏虚拟阴影图块和 `s[14:15]` Bindless Resource Heap 采样 Gobo/IES 贴图。
7. **弯折法线锥交集镜面遮蔽与双 MRT 导出**（`[0x4c0c..0x5114]`）：
   读取 `t43` 弯折法线，使用 Jiménez/Lagarde 解析锥交集公式（`acos` 拟合 `-0.698131 * x^2 - 0.872664`）抑制暗角漏光；最终：
   - **`MRT0`**：`RGBA16F` = `(TotalHDR.rgb, WeightedLuma)`（Rec.709 亮度 `0.2125, 0.7154, 0.0721`）；
   - **`MRT1`**：自定义 `R10G10B10_FLOAT_U2`（将 `DiffuseIrradiance.rgb` 钳位至 `65504.0` 转 FP16 后分别取高 10 位拼入 `[31:22]`, `[21:12]`, `[11:2]`），直供 `CS_SSSResolveVarianceReduction` 消费！

```hlsl
// Common Deferred PBR Lighting Skeleton (TL_PS_NoDir_PBR_MATERIAL_*, PC refs from DIFFRACTION)
struct PSOut {
    float4 sceneColorLuma : SV_Target0; // [0x50e4..0x50ec] RGBA16F
    uint   packedDiffIrr  : SV_Target1; // [0x50f4..0x510c] Custom R10G10B10_FLOAT_U2 (5e5m) for SSS
};

PSOut TL_PS_NoDir_PBR_CommonSkeleton(float4 svPos : SV_Position)
{
    // [0x0000..0x04e8] Unpack 12+12 Octahedral Normal, Albedo, F0, Roughness, Depth, Underwater Depth
    SurfaceData S = UnpackGBufferAndDepth(uint2(svPos.xy));

    // [HOOK A] Material-specific decode (Diffraction ONB / Iridescence ThinFilm / Retro Rodrigues / Glints Quad-SVD)
    MaterialOptics M = InitMaterialOptics(S, svPos);

    // [0x062c..0x0bb0] Aerial perspective fog, 16-slice ambient LUT, Fabric Sheen params, Wet porosity darkening
    EvalAtmosphereAndSurfacePrep(S);

    // [0x0bb4..0x17a8] Underwater animated dual-layer caustics (4-tap depth bilateral upsample) & sun transmittance
    float3 directDiff = 0.0f, directSpec = 0.0f, directFuzz = 0.0f;
    AccumulateUnderwaterCaustics(S, directDiff);

    // [0x17ac..0x199c] Clustered 8x8 Tile 3D Bitmask with Wave32 DPP Scalarization
    uint2 tileCoord = uint2(svPos.xy) >> 3;
    uint  rangePack = g_LightTileGrid.Load(int4(tileCoord, 0, 0)).x; // t83
    if (rangePack != 0xFFFFFFFFu)
    {
        uint wMin = WaveActiveMin(rangePack & 0xFFFFu);              // [0x1810..0x1850]
        uint wMax = WaveActiveMax(rangePack >> 16);                  // [0x1854..0x1894]
        for (uint w = wMin; w <= wMax; ++w)                          // [0x18f0..0x4914]
        {
            uint laneMask = g_LightTileGrid.Load(int4(tileCoord, w + 1u, 0)).x;
            uint waveMask = WaveActiveBitOr(laneMask);               // [0x191c..0x1960]
            while (waveMask != 0u)                                   // [0x1978..0x490c]
            {
                uint bit      = firstbitlow(waveMask);               // [0x1988] s_ff1_i32_b32
                waveMask     ^= (1u << bit);
                if ((laneMask & (1u << bit)) == 0u) continue;        // [0x1994..0x199c]

                uint lightIdx = (w << 5) + bit;
                LightEval L   = EvalClusteredLightAndShadow(lightIdx, S); // [0x19a0..0x3dc8] (Spot/Capsule/Point/Quad)
                if (L.attenuation <= 0.0f) continue;

                // [HOOK B: 0x3dd0..0x4900] Material-specific Direct BRDF (Diffuse + Sheen + GGX-MS + Micro-Optics)
                EvalMaterialDirectBRDF(S, M, L, directDiff, directSpec, directFuzz);
            }
        }
    }

    // [HOOK C: 0x4930..0x4c08] Indirect Split-Sum + Multi-Scatter IBL + Material IBL / Headlight Extension
    float3 totalDiff, totalSpec;
    EvalIndirectIBLAndMaterialExtension(S, M, directDiff, directSpec, directFuzz, totalDiff, totalSpec);

    // [0x4c0c..0x5114] Bent-Normal Specular Occlusion, Pulse Highlight, Exposure & Dual MRT Export
    ApplyBentNormalSpecularOcclusion(S, totalSpec);
    ApplyHighlightAndExposure(S, totalDiff, totalSpec);

    PSOut o;
    float3 hdrFinal = totalSpec + totalDiff * S.albedo;
    float  luma     = dot(totalSpec + g_DiffLumaWeight * totalDiff, float3(0.2125f, 0.7154f, 0.0721f));
    o.sceneColorLuma = float4(hdrFinal, luma);

    // Custom 3x10-bit 5e5m float packing for CS_SSSResolveVarianceReduction [0x5048..0x50f4]
    uint r10 = (f32tof16(min(65504.0f, totalDiff.r)) << 17) & 0xFFC00000u;
    uint g10 = (f32tof16(min(65504.0f, totalDiff.g)) <<  7) & 0x003FF000u;
    uint b10 = (f32tof16(min(65504.0f, totalDiff.b)) >>  3) & 0x00000FFCu;
    o.packedDiffIrr = r10 | g10 | b10;
    return o;
}
```

---

## 6.4 波动光学光栅衍射内核：`TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION`

### 6.4.1 独占资源与 G-Buffer 切线/光栅预设解码

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `GBuffer_Diffraction` (`t119`) | `slot=0 (s8)` | `0x13c0` (`tbl_off=0x4f0`) | `.r` (`v12`): 衍射强度 `diffractionStrength`；`.g` (`v13 * 255`): 低 3 位为切线角八分圆符号/交换位，高 5 位（`(byte >> 2) & 62`）为 32 组光栅预设表索引 `profileSlot = 2 * id`；`.b` (`v14`): 11-bit 八分圆切线角基值 $\sin\theta = \text{b} \cdot \frac{\sqrt{2}}{2} \in [0, 0.7071068]$ |
| `DiffractionGratingCB` (`b8`) | `slot=0 (s8)` | `0x15e0` (`tbl_off=0x578`) | 每组光栅预设占 32B（2 个 `float4`）：`[2*id + 0]` (`[0x18e4]`) = `(gapX_um, gapY_um, slitWidthX_um, slitWidthY_um)`（微米）；`[2*id + 1]` (`[0x054c]`) = `(uint numSlits_N, uint gratingMode)`（`gratingMode == 0` 启用波动衍射） |

**11-bit 八分圆切线帧重建**（`[0x04ec..0x0604]`, `[0x0888..0x0974]`）：
将 `GBuffer_Diffraction.b` 乘 `0x3f3504f3` ($\frac{\sqrt{2}}{2}$)，结合 `GBuffer_Diffraction.g` 的 bits `[2:0]` 还原全圆 `[0, 2*pi)` 的 $(\cos\phi, \sin\phi)$，在 Duff et al. (2017) 无分支正交基 `branchlessONB(N)` 中旋转得到世界空间光栅主轴 $T$，再由 $B = \text{normalize}(N \times T)$ 构成正交切线框架 $(T, B, N)$。

### 6.4.2 真实物理方程：1D/2D 夫琅禾费多缝光栅 + Wyman-Sloan-Shirley (2013) CIE XYZ 解析谱积分

进入 `[0x4078..0x48c0]` 后，计算光栅平面投影光程差分量：
$$u_x = (L + V) \cdot T, \qquad u_y = (L + V) \cdot B$$
$$\varepsilon(N) = 0.0002 \cdot \Big(1 - \text{saturate}\big(\tfrac{N}{30}\big)\Big), \qquad \tilde{u}_x = \sqrt{u_x^2 + \varepsilon(N)}, \qquad \tilde{u}_y = \sqrt{u_y^2 + \varepsilon(N)}$$
光栅周期（微米转纳米，乘 `1000.0`）：
$$d_x = 1000\,(\text{slitWidth}_x + \text{gap}_x), \qquad d_y = 1000\,(\text{slitWidth}_y + \text{gap}_y), \qquad w_x = 1000\,\text{slitWidth}_x, \qquad w_y = 1000\,\text{slitWidth}_y$$

#### 分支 1：2D 正交交叉光栅（`gapY_um > 0`，`[0x40dc..0x452c]`）
总有效光程差 $\text{OPD} = \tilde{u}_x d_x + \tilde{u}_y d_y$（nm）。求落入可见光谱 **`[375 nm, 725 nm]`** 的全部整数衍射级次（`0x3ab4c9fa = 1/725`, `0x3b2ec33e = 1/375`），并限制单像素最多迭代 13 个级次以防极高周期光栅拖垮 GPU：
$$m_{\min} = \left\lceil \frac{\text{OPD}}{725} \right\rceil, \qquad m_{\max} = \min\!\left(\left\lfloor \frac{\text{OPD}}{375} \right\rfloor,\;\; m_{\min} + 12\right)$$
对每一级次 $m \in [m_{\min}, m_{\max}]$：
$$\lambda_m = \frac{\text{OPD}}{m} \text{ (nm)}, \qquad k_m = \frac{2\pi}{\lambda_m}$$
$$\alpha_x = \frac{1}{2} k_m \tilde{u}_x w_x, \quad \beta_x = \frac{1}{2} k_m \tilde{u}_x d_x, \qquad \alpha_y = \frac{1}{2} k_m \tilde{u}_y w_y, \quad \beta_y = \frac{1}{2} k_m \tilde{u}_y d_y$$
每轴计算经典的**夫琅禾费单缝衍射包络 $\times$ $N$-缝相干干涉因子**：
$$I_x = \left(\text{sinc}(\alpha_x) \cdot \frac{\sin(N\beta_x)}{N\sin(\beta_x)}\right)^2, \qquad I_y = \left(\text{sinc}(\alpha_y) \cdot \frac{\sin(N\beta_y)}{N\sin(\beta_y)}\right)^2, \qquad I_m = I_x \cdot I_y$$
（其中 $|\alpha| < 10^{-4}$ 时 $\text{sinc}(\alpha) = 1$；$|\sin\beta| < 10^{-4}$ 时主极大限值 $\frac{\sin(N\beta)}{N\sin\beta} \to 1$，直接退化为 $\text{sinc}^2(\alpha)$）。

#### 分支 2：1D 线性光栅（`gapY_um <= 0`，`[0x4530..0x4824]`）
仅沿主光栅轴计算 $\text{OPD} = \tilde{u}_x d_x$，在严格主极大条件 $\beta_x = m\pi$ 处 $N$-缝干涉因子恒为 $1$，直接化简为单缝包络：
$$I_m = \text{sinc}^2\!\left(m \cdot \frac{1000\pi \cdot \text{slitWidth}_x}{d_x}\right) = \text{sinc}^2\!\left(\pi m \frac{w_x}{d_x}\right) \qquad (\text{0x4544597c} = 1000\pi = 3141.593)$$

#### Wyman, Sloan & Shirley (JCGT 2013) 7-高斯分段 CIE 1931 光谱匹配函数与色彩空间矩阵（`[0x4308..0x4528]`, `[0x4604..0x4820]`）
对所有满足 $I_m \ge 10^{-4}$ 的级次，以权重 $\frac{I_m}{m \cdot N}$ 累加 7 个非对称分段高斯拟合的 CIE $(\bar{x}(\lambda), \bar{y}(\lambda), \bar{z}(\lambda))$（利用 `0xbf38aa3b = -1/(2*ln2) = -0.7213475` 适配 RDNA2 `v_exp_f32` 即 $2^x$）：

| CIE 分量 | 高斯项 | 峰值波长 $\lambda_0$ (nm) | 振幅 $A$ | 短波斜率 ($\lambda < \lambda_0$) | 长波斜率 ($\lambda \ge \lambda_0$) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| $\bar{x}(\lambda)$ | $g_{x1}$ | `442.0` | `0.362` | `0.0624` | `0.0374` |
| $\bar{x}(\lambda)$ | $g_{x2}$ | `599.8` | `1.056` | `0.0264` | `0.0323` |
| $\bar{x}(\lambda)$ | $g_{x3}$ | `501.1` | `-0.065` | `0.0490` | `0.0382` |
| $\bar{y}(\lambda)$ | $g_{y1}$ | `568.8` | `0.821` | `0.0213` | `0.0247` |
| $\bar{y}(\lambda)$ | $g_{y2}$ | `530.9` | `0.286` | `0.0613` | `0.0322` |
| $\bar{z}(\lambda)$ | $g_{z1}$ | `437.0` | `1.217` | `0.0845` | `0.0278` |
| $\bar{z}(\lambda)$ | $g_{z2}$ | `459.0` | `0.681` | `0.0385` | `0.0725` |

累加完成后，乘以 **$2 \times M_{\text{XYZ}\to\text{CIERGB}}$**（Belcour & Barla 2017 等能白点 E 转换矩阵的精确 2.0 倍，因为对称正负衍射级次 $\pm m$ 合并计入能量）：
$$\mathbf{M}_{\text{diff}} = 2 \cdot \begin{pmatrix} 2.3706743 & -0.9000405 & -0.4706338 \\ -0.5138850 & 1.4253036 & 0.0885814 \\ 0.0052982 & -0.0146949 & 1.0093968 \end{pmatrix} = \begin{pmatrix} 4.741349 & -1.800081 & -0.9412676 \\ -1.027770 & 2.850607 & 0.1771628 \\ 0.0105964 & -0.0293898 & 2.018794 \end{pmatrix}$$

#### Kirchhoff-Beckmann 倾斜因子与菲涅尔平方调制（`[0x4828..0x48c0]`）
$$L_{\text{spec}} \mathrel{+}= \text{saturate}(\text{RGB}_{\text{diff}}) \cdot F_{\text{Schlick}}(F_0, L\cdot H)^2 \cdot L_{\text{color}} \cdot \Big(4\pi^2 \cdot (1 - \text{wetness}) \cdot \text{diffractionStrength} \cdot (N\cdot L) \cdot \frac{(1 + V\cdot L)^2}{\max(0.01,\; (N\cdot L)(N\cdot V))}\Big)$$
其中 `0x421de9e7 = 4 * pi^2 = 39.47842f`，且 $F_{\text{Schlick}}$ 取平方模拟微槽双界面反射或高对比金属光泽。

### 6.4.3 带精确 PC 溯源的 HLSL 伪代码（DIFFRACTION 独占块）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_42ad1e50_Wrapped
// Unique Diffraction Decode [0x04ec..0x0624] & Direct BRDF Core [0x4078..0x48c0]

float3 WymanSloanShirley_CIE_XYZ(float lambda_nm) // [0x4308..0x44c4] & [0x4604..0x47c4]
{
    float t1 = (lambda_nm - 442.0f) * ((lambda_nm < 442.0f) ? 0.0624f : 0.0374f);
    float t2 = (lambda_nm - 599.8f) * ((lambda_nm < 599.8f) ? 0.0264f : 0.0323f);
    float t3 = (lambda_nm - 501.1f) * ((lambda_nm < 501.1f) ? 0.0490f : 0.0382f);
    float x  = 0.362f * exp2(-0.7213475f * t1 * t1)
             + 1.056f * exp2(-0.7213475f * t2 * t2)
             - 0.065f * exp2(-0.7213475f * t3 * t3);

    float y1 = (lambda_nm - 568.8f) * ((lambda_nm < 568.8f) ? 0.0213f : 0.0247f);
    float y2 = (lambda_nm - 530.9f) * ((lambda_nm < 530.9f) ? 0.0613f : 0.0322f);
    float y  = 0.821f * exp2(-0.7213475f * y1 * y1)
             + 0.286f * exp2(-0.7213475f * y2 * y2);

    float z1 = (lambda_nm - 437.0f) * ((lambda_nm < 437.0f) ? 0.0845f : 0.0278f);
    float z2 = (lambda_nm - 459.0f) * ((lambda_nm < 459.0f) ? 0.0385f : 0.0725f);
    float z  = 1.217f * exp2(-0.7213475f * z1 * z1)
             + 0.681f * exp2(-0.7213475f * z2 * z2);
    return float3(x, y, z);
}

float FraunhoferAxisIntensity(float u, float k, float slitW_nm, float pitch_nm, float N) // [0x4198..0x423c]
{
    float alpha = 0.5f * k * u * slitW_nm;
    float beta  = 0.5f * k * u * pitch_nm;
    float sincA = (abs(alpha) >= 1e-4f) ? (sin(alpha) / alpha) : 1.0f;
    float sinB  = sin(beta);
    if (abs(sinB) < 1e-4f)
        return sincA * sincA;
    float inter = sin(N * beta) / (N * sinB);
    float amp   = inter * sincA;
    return amp * amp;
}

void EvalDiffractionLobe(
    float3 N, float3 T, float3 B, float3 V, float3 L,
    float NdotV, float NdotL, float LoH_pow5, float3 F0, float3 lightColor,
    float dryFactor, float diffStrength, float4 gratingUm, float numSlitsN, uint gratingMode,
    inout float3 specAccum)
{
    if (gratingMode != 0u) return;                                       // [0x0624, 0x4078]

    // [0x4080..0x40d8] Projected grating vectors & small-N regularization epsilon
    float uT = dot(L, T) + dot(V, T);                                    // v96
    float uB = dot(L, B) + dot(V, B);                                    // v97
    float eps = 0.0002f * (1.0f - saturate(numSlitsN * (1.0f / 30.0f))); // [0x408c..0x40b8]
    float ux  = sqrt(uT * uT + eps);                                     // v95 (swapped if aniso < 0)
    float dx  = 1000.0f * (gratingUm.z + gratingUm.x);                   // (slitWidthX + gapX) in nm
    float dy_check = 1000.0f * gratingUm.y;                              // gapY in nm

    float3 sumXYZ = 0.0f;
    if (dy_check > 0.0f)                                                 // [0x40d4..0x452c] 2D Crossed Grating
    {
        float uy  = sqrt(uB * uB + eps);
        float dy  = 1000.0f * (gratingUm.w + gratingUm.y);
        float opd = ux * dx + uy * dy;                                   // [0x40fc..0x4100]
        int mMin  = (int)ceil(opd * (1.0f / 725.0f));                    // [0x4104..0x411c]
        int mMax  = (int)floor(opd * (1.0f / 375.0f));                   // [0x410c..0x4120]
        mMax      = mMax - max(0, (mMax - mMin) - 12);                   // [0x4124..0x4134] cap at 13 orders

        float wx = 1000.0f * gratingUm.z;
        float wy = 1000.0f * gratingUm.w;
        for (int m = mMin; m <= mMax; ++m)                               // [0x4170..0x44dc]
        {
            float lambda = opd / (float)m;                               // [0x4184..0x4188]
            float k      = 6.283185f / lambda;                           // [0x418c..0x4190]
            float Im     = FraunhoferAxisIntensity(ux, k, wx, dx, numSlitsN)
                         * FraunhoferAxisIntensity(uy, k, wy, dy, numSlitsN); // [0x42f4]
            if (Im >= 1e-4f)                                             // [0x42fc]
                sumXYZ += WymanSloanShirley_CIE_XYZ(lambda) * (Im / ((float)m * numSlitsN));
        }
    }
    else                                                                 // [0x4530..0x4824] 1D Linear Grating
    {
        float opd = ux * dx;
        int mMin  = (int)ceil(opd * (1.0f / 725.0f));
        int mMax  = (int)floor(opd * (1.0f / 375.0f));
        mMax      = mMax - max(0, (mMax - mMin) - 12);
        float phaseStep = (3141.5927f * gratingUm.z) / dx;               // [0x4588..0x459c] pi * wx / dx

        for (int m = mMin; m <= mMax; ++m)                               // [0x45b0..0x47d4]
        {
            float lambda = opd / (float)m;
            float arg    = (float)m * phaseStep;
            float sincA  = (abs(arg) >= 1e-4f) ? (sin(arg) / arg) : 1.0f;
            float Im     = sincA * sincA;
            sumXYZ += WymanSloanShirley_CIE_XYZ(lambda) * (Im / ((float)m * numSlitsN));
        }
    }

    // [0x44e4..0x4528 / 0x47dc..0x4820] 2 * XYZ_TO_CIERGB (Illuminant E)
    static const float3x3 M_DIFF_XYZ2RGB = {
         4.741349f, -1.800081f, -0.9412676f,
        -1.027770f,  2.850607f,  0.1771628f,
         0.0105964f,-0.0293898f, 2.018794f
    };
    float3 diffRGB = saturate(mul(M_DIFF_XYZ2RGB, sumXYZ));

    // [0x4828..0x48bc] Kirchhoff-Beckmann obliquity & F_Schlick^2 weighting
    float3 F     = lerp(F0, 1.0f, LoH_pow5);                             // [0x4838, 0x4858..0x4868]
    float  obliq = ((1.0f + saturate(dot(V, L))) * (1.0f + saturate(dot(V, L))))
                 / max(0.01f, NdotL * NdotV);                            // [0x482c..0x4898]
    float  scale = (39.47842f * dryFactor * diffStrength) * NdotL * obliq; // 4*pi^2 * dry * str * NoL * obliq
    specAccum   += (diffRGB * (F * F) * lightColor) * scale;
}
```

### 6.4.4 RDNA2 指令级黑科技剖析

- **分支最小化的分段高斯求值**：Wyman-Sloan-Shirley 7 个分段高斯每个都只需 1 条 `v_cmp_gt_f32` + 1 条 `v_cndmask_b32` 选出左/右斜率，然后共享 `-0.7213475f` 乘以平方再直接喂给 RDNA2 硬件单周期 `v_exp_f32`（$2^x$），14 条指令即完成完整 CIE 1931 光谱响应积分。
- **硬件 `v_sin_f32` 弧度约简**：每次调用 `sin(x)` 前均用 `v_mul_legacy_f32 0.15915494`（$1/(2\pi)$）+ `v_trunc_f32` + `v_fma_f32` 将大相位角（如 $N \beta$）精确折叠到 `[-1, 1)` 周期内，保证高阶光栅（大 $N$）下无相位精度漂移。

---

## 6.5 薄膜干涉虹彩内核：`TL_PS_NoDir_PBR_MATERIAL_IRIDESCENCE`

### 6.5.1 独占资源与 G-Buffer 参数解码

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `IridescenceSpectralLUT` (`t94`) | `slot=0 (s8)` | `0x10e0` (`tbl_off=0x438`) | **Belcour & Barla (2017) 2-行傅里叶 CIE XYZ 光谱灵敏度 2D LUT**：`v = 0.0` 存储 1 阶谐波 $S_1(\text{OPD})$，`v = 1.0` 存储 2 阶谐波 $S_2(\text{OPD})$，UNORM `[0, 1]` 经 `4.0 * tex - 2.0` 线性解包至 `[-2, +2]` |
| `IridescenceIBLPreintLUT` (`t74`) | `slot=0 (s8)` | `0x1300` (`tbl_off=0x4c0`) | **IBL 预积分薄膜 LUT**（`RG` 两通道，索引 `[NdotV, roughness]`）：`R` = 预积分顶面 Fresnel $F_{\text{env}}$，`G` = 有效微表面入射余弦 $\overline{\cos\theta_1}$ |

**参数解码**（`[0x04d0..0x0508]`, `[0x0800..0x08c4]`）：
从 `GBuffer_Extra`（`v[29:32]`）读取：
- `thicknessParam = 3.0 * v30`（`v27`，对应最大光学厚度 $3\,\mu\text{m}$）；
- `iorDelta = 2.0 * v31`（`v26`），薄膜折射率 $n_{\text{film}} = 1.0 + 2.0 \cdot v_{31} \in [1.0, 3.0]$（`v28`）；
- `iridEnable = (v32 != 0.0)`（`s0`）；
- `iridWeight = (v29 * (1 - wetness)) * smoothstep(0, 1, v30 / s2)`（`v30`，当厚度趋零时经三次 Hermite `t^2(3-2t)` 平滑退回标准菲涅尔，消除极薄膜的色带突变）。

### 6.5.2 真实物理方程：Belcour & Barla (SIGGRAPH 2017) Airy 无限次反射傅里叶展开

直接光（`[0x3e28..0x4028]`）与间接 IBL（`[0x421c..0x4414]`）使用同一套精确解析方程：

1. **Snell 折射定律**（`[0x3e30..0x3e88]`）：
   $$\cos\theta_2 = \sqrt{\max\!\left(0,\; 1 - \frac{1 - \cos^2\theta_1}{n_{\text{film}}^2}\right)}$$
   其中直接光取 $\cos\theta_1 = V\cdot H$；间接 IBL 取 `t74` 采样返回的 $\overline{\cos\theta_1}$。
2. **空气-薄膜顶面 Fresnel $R_{12}$ 与薄膜-基底底面 Fresnel $R_{23}$**（`[0x3e64..0x3ee0]`）：
   $$R_0 = \left(\frac{n_{\text{film}} - 1}{n_{\text{film}} + 1}\right)^2 = \left(\frac{\text{iorDelta}}{2 + \text{iorDelta}}\right)^2, \qquad R_{12} = R_0 + (1 - R_0)(1 - \cos\theta_1)^5$$
   $$R_{23,\text{rgb}} = F_{0,\text{rgb}} + (1 - F_{0,\text{rgb}})(1 - \cos\theta_2)^5$$
   （IBL 路径将 $(1 - \cos\theta_1)^5$ 替换为 `t74.r` 预积分值）。
3. **Airy 无限次腔内反射级数的 DC 项 $C_0$ 与谐波衰减系数 $C_1, C_2$**（`[0x3ee8..0x3fb8]`）：
   令透射率 $T_{12} = 1 - R_{12}$，单次往返几何衰减 $R_* = \sqrt{R_{12} \cdot R_{23}}$：
   $$C_0 = R_{12} + \frac{T_{12}^2 R_{23}}{1 - R_{12} R_{23}}$$
   $$C_m = (C_0 - 1) \cdot R_*^m = \left(\frac{T_{12}^2 R_{23}}{1 - R_{12} R_{23}} - T_{12}\right) R_*^m, \qquad m \in \{1, 2\}$$
4. **2-阶傅里叶 CIE XYZ 谱求和与等能白点 `XYZ_TO_CIERGB` 变换**（`[0x3eb0..0x4024]`）：
   以 `u = (1/3) * (thicknessParam * cosTheta2)` 采样 `t94` 两行（`v = 0` 和 `v = 1`），解包 `S1 = 4*tex0 - 2`、`S2 = 4*tex1 - 2`（含因子 $2$）：
   $$\vec{I}_{\text{XYZ}} = C_0 + (C_0 - 1) \cdot R_* \cdot \big(\vec{S}_1(u) + R_* \cdot \vec{S}_2(u)\big)$$
   $$F_{\text{irid}} = \text{saturate}\!\Big(\mathbf{M}_{\text{XYZ}\to\text{CIERGB}} \cdot \vec{I}_{\text{XYZ}}\Big), \qquad F_{\text{final}} = \text{lerp}\!\big(F_{\text{Schlick}},\; F_{\text{irid}},\; \text{iridWeight}\big)$$
   其中矩阵 $\mathbf{M}_{\text{XYZ}\to\text{CIERGB}}$ 与 Belcour & Barla (2017) 附录代码完全一致（逐元素为 `DIFFRACTION` 矩阵的精确 `0.5` 倍）：
   $$\mathbf{M}_{\text{XYZ}\to\text{CIERGB}} = \begin{pmatrix} 2.3706743 & -0.9000405 & -0.4706338 \\ -0.5138850 & 1.4253036 & 0.0885814 \\ 0.0052982 & -0.0146949 & 1.0093968 \end{pmatrix}$$

### 6.5.3 带精确 PC 溯源的 HLSL 伪代码（IRIDESCENCE 独占块）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_IRIDESCENCE_42ad1e50_Wrapped
// Direct Light Thin-Film Airy Interference [0x3e28..0x4028] & IBL Path [0x421c..0x4414]

float3 EvalThinFilmAiryFresnel(
    float cosTheta1, float fresnelTerm1, float3 F0_base,
    float iorDelta, float nFilm, float thickness3um) // [0x3e30..0x4010]
{
    // Snell's law inside film
    float sin2_t1  = 1.0f - cosTheta1 * cosTheta1;
    float cosTheta2 = sqrt(max(0.0f, 1.0f - sin2_t1 / (nFilm * nFilm))); // [0x3e30..0x3e88]

    // Air-to-Film Fresnel R12 & Film-to-Base Fresnel R23
    float r0_12 = (iorDelta / (2.0f + iorDelta));
    r0_12 *= r0_12;
    float R12   = r0_12 + (1.0f - r0_12) * fresnelTerm1;                 // [0x3e64..0x3e90]
    float T12   = 1.0f - R12;                                            // [0x3e9c]

    float f5_2  = pow(1.0f - cosTheta2, 5.0f);                           // [0x3e98, 0x3ea8..0x3ecc]
    float3 R23  = lerp(F0_base, 1.0f, f5_2);                             // [0x3ed0..0x3ee0]

    // Sample 2-row Fourier-basis CIE XYZ spectral sensitivity LUT (t94 at 0x10e0)
    float  u  = (1.0f / 3.0f) * (cosTheta2 * thickness3um);              // [0x3e94, 0x3ea0]
    float3 S1 = g_IridescenceSpectralLUT.SampleLevel(s_LinClamp, float2(u, 0.0f), 0).rgb * 4.0f - 2.0f; // [0x3eb0, 0x3f6c..]
    float3 S2 = g_IridescenceSpectralLUT.SampleLevel(s_LinClamp, float2(u, 1.0f), 0).rgb * 4.0f - 2.0f; // [0x3ebc, 0x3f78..]

    // Infinite-bounce Airy summation: I = C0 + (C0 - 1) * Rstar * (S1 + Rstar * S2) [0x3ee8..0x3fb8]
    float3 Rstar  = sqrt(R12 * R23);
    float3 ratio  = (T12 * T12 * R23) / (1.0f - R12 * R23);
    float3 C0     = R12 + ratio;
    float3 C0_m1  = ratio - T12;                                         // == C0 - 1
    float3 I_xyz  = C0 + (C0_m1 * Rstar) * (S1 + Rstar * S2);            // [0x3fa0..0x3fb8]

    // Belcour & Barla (2017) XYZ -> CIE RGB (Illuminant E) [0x3fbc..0x400c]
    static const float3x3 XYZ_TO_CIERGB = {
         2.3706743f, -0.9000405f, -0.4706338f,
        -0.5138850f,  1.4253036f,  0.0885814f,
         0.0052982f, -0.0146949f,  1.0093968f
    };
    return saturate(mul(XYZ_TO_CIERGB, I_xyz));
}

// Direct light hook [0x3e28..0x4028]:
//   if (iridEnable) F_spec = lerp(F_schlick, EvalThinFilmAiryFresnel(VdotH, pow5(1-VdotH), F0, ...), iridWeight);
//
// Indirect IBL hook [0x421c..0x4414]:
//   if (iridEnable) {
//       float2 envLut = g_IridescenceIBLPreintLUT.SampleLevel(s_LinClamp, float2(NdotV, rough), 0).rg; // t74
//       float3 F_ibl  = EvalThinFilmAiryFresnel(envLut.g, envLut.r, F0, ...);
//       iblFresnel    = lerp(iblFresnel, F_ibl, iridWeight);
//   }
```

### 6.5.4 RDNA2 指令级黑科技剖析

- **双阶谐波霍纳嵌套消除三次幂**：在 `[0x3fa0..0x3fb8]` 中将 $C_1 S_1 + C_2 S_2$ 重写为 `(C0 - 1) * Rstar * (S1 + Rstar * S2)`，省去 $R_*^2$ 乘法；并把 `XYZ_TO_CIERGB` 矩阵最后三列 `v_fmac_f32_e64 ... clamp` 直接融合饱和钳位，零额外 `min/max` 指令。
- **IBL 预积分复用同一解析式**：通过 `t74` 仅存 2 个标量 `(F_env, avg_cosTheta1)`，把粗糙表面上的微表面积分退化为单次 `EvalThinFilmAiryFresnel` 调用，避免 4D LUT 内存爆炸。

---

## 6.6 逆反射微棱镜/微珠内核：`TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION`

### 6.6.1 独占资源与 Rodrigues 掠射法线旋转

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `RetroHeadlightColorBuf` (`t412`) | `slot=1 (s9)` | `0x0040` (`tbl_off=0x10`) | 4-float 结构体 `(color.rgb, intensity)`，驱动独立于 Clustered 光源循环之外的**玩家/载具车灯专属逆反射虚拟光源** |
| `MaterialGlobalCB` (`t12`) | `slot=0 (s8)` | `0x02c0` | `[0x124]` (`s65`) = 逆反射微珠粗糙度 `retroRough`（`alpha_r = max(0.001, retroRough^2)`）；`[0x12c]` (`s2`/`s3`) = 全局逆反射亮度增益 `retroGain` |
| `LightingGlobalCB` (`b5`) | `slot=0 (s8)` | `0x1640` | `[0x1a0]` = 车灯位置与强度缩放 `(pos.xyz, falloffScale)`；`[0x1b0]` = 车灯照射方向 `spotDir.xyz` |

1. **Rodrigues 掠射角法线偏移**（`[0x04c8..0x0600]`）：
   对特定逆反射标牌/反光条表面（`(stencil & 7) != 2 && (gbufFlag & 0x9f) == 0x89`），绕轴 $\vec{k} = \vec{V}_{\text{ray}} \times \vec{N}$ 将法线 $N$ 旋转角度 $\phi = \theta_{\max} \cdot \big(1 - \text{saturate}(-\vec{V}_{\text{ray}} \cdot \vec{N})\big)^{10}$（`[0x0550..0x0568]`：平方 -> 四次 -> 八次 -> 再乘平方 = 10 次幂！），由精确 Rodrigues 公式生成有效逆反射法线 $N_{\text{retro}}$：
   $$N_{\text{retro}} = N\cos\phi + (\vec{k}\times N)\sin\phi + \vec{k}(\vec{k}\cdot N)(1 - \cos\phi)$$
   用于在大倾角下仍维持路牌/反光衣对迎面车灯的有效回射角。

### 6.6.2 真实物理方程：折射率 $n = 1.5$ 玻璃微珠反光器 BRDF（直接光 + 专属车灯）

在直接光循环 `[0x3a90..0x3fb8]` 以及循环外的专属车灯补光 `[0x42d4..0x4530]` 中，RAGE 9 实现了完整的**折反射（Catadioptric）玻璃微珠逆反射模型**：

1. **玻璃微珠内折射角（Snell 定律，$n_{\text{glass}} = 1.5$）**（`[0x3aec..0x3b74]`, `[0x43d0..0x43f4]`）：
   $$\cos\theta_t = \sqrt{\max\!\left(0,\; 1 - \frac{4}{9}\big(1 - (N_{\text{retro}} \cdot L)^2\big)\right)} \qquad \left(\text{0xbee38e3a} = -\frac{1}{1.5^2} = -0.4444445\right)$$
2. **以背向散射角 $L \cdot V$ 为中心的 GGX/Trowbridge-Reitz 回射瓣**（`[0x3c6c..0x3d40]`）：
   常规镜面反射以半程向量 $N\cdot H$ 为中心，而逆反射将光线沿入射反方向打回相机，因此以 $\cos\theta_{LV} = \text{saturate}(L \cdot V)$ 替代 $N\cdot H$：
   $$D_{\text{retro}}(L\cdot V, \alpha_r) = \left(\frac{\alpha_r}{1 - (L\cdot V)^2 + (\alpha_r \cdot L\cdot V)^2}\right)^2$$
3. **三项 Smith GGX 几何遮挡因子 $G_1$**（`[0x3cb8..0x3d68]`）：
   对入射角 $N_{\text{retro}}\cdot L$、出射角 $N_{\text{retro}}\cdot V$ 以及微珠内折射角 $\cos\theta_t$ **同时**应用 Smith $G_1(c, \alpha_r) = \frac{2}{1 + \sqrt{1 + \alpha_r^2 \frac{1-c^2}{c^2}}}$（`v_rcp_f32_e64 ... mul:2`！）：
   $$G_{\text{3-way}} = G_1(\cos\theta_t, \alpha_r)^2 \cdot G_1(N_{\text{retro}}\cdot L, \alpha_r) \cdot G_1(N_{\text{retro}}\cdot V, \alpha_r)$$
   （注意 `[0x3d2c..0x3d40]` 将 $G_1(\cos\theta_t)$ 与 $\frac{\alpha_r}{\text{denom}}$ 合并平方，对应光线**进出微珠两次**穿过同一折射路径！）。
4. **双界面玻璃 Fresnel 透射率（$F_0 = 0.04 \implies 1 - F_0 = 0.96$）**（`[0x3d20..0x3d80]`）：
   折射率 $n = 1.5$ 的空气-玻璃界面垂直反射率 $F_0 = \left(\frac{1.5-1}{1.5+1}\right)^2 = 0.04$，光线进入微珠再穿出微珠需乘两次透射率 `0x3f75c28f = 0.96f`：
   $$T(c) = 1 - F_{\text{Schlick}}(0.04, c) = 0.96 \cdot \big(1 - (1 - c)^5\big)$$
   $$f_{\text{retro}} = \frac{\text{retroMask}}{\pi} \cdot T(N_{\text{retro}}\cdot V) \cdot T(N_{\text{retro}}\cdot L) \cdot \frac{N_{\text{retro}}\cdot L}{N_{\text{retro}}\cdot V} \cdot D_{\text{retro}}(L\cdot V, \alpha_r) \cdot G_{\text{3-way}}$$
   再乘以光源立体角衰减因子 $\frac{1.001\,\alpha_r^2}{1.001\,\alpha_r^2 + 0.25\,r_{\text{light}}(3\alpha_r + r_{\text{light}})}$（`0x3f8020c5 = 1.001f`）、基底反照率 $(1 - F)\cdot \text{albedo}$ 以及 `retroGain` 累加至镜面高光通道。
5. **专属玩家/载具车灯虚拟补光**（`[0x42d4..0x4530]`）：
   在 Clustered 光源循环结束后，若 `headlightColor.a * falloffScale > 0`，计算到车灯的距离衰减 `1 / max(1.0, distSq)` 及四次聚光灯锥形衰减 $\text{saturate}(L_{\text{head}} \cdot (-\text{spotDir}))^4$，调用完全相同的玻璃微珠逆反射公式，确保远距离超出现实 Clustered 光源剔除半径的路牌、高速反光柱和反光马甲仍能被车灯清晰点亮。

### 6.6.3 带精确 PC 溯源的 HLSL 伪代码（RETROREFLECTION 独占块）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION_42ad1e50_Wrapped
// Rodrigues Normal Tilt [0x04c8..0x0600], Direct Glass-Bead BRDF [0x3a90..0x3fb8], Virtual Headlight [0x42d4..0x4530]

float SmithG1_GlassBead(float cosTheta, float alphaSq) // [0x3cb8..0x3d24]
{
    float tan2 = (1.0f - cosTheta * cosTheta) / (cosTheta * cosTheta);
    return 2.0f / (1.0f + sqrt(1.0f + alphaSq * tan2));                  // v_rcp_f32_e64 ... mul:2
}

float EvalGlassBeadRetroreflection(
    float3 N_retro, float3 V, float3 L, float NdotV_retro,
    float alpha_r, float retroMask, float lightSolidAngleTerm) // [0x3ae0..0x3ec0]
{
    float NdotL_r = saturate(dot(N_retro, L));                           // [0x3aac..0x3ad4]
    float LdotV   = saturate(dot(L, V));                                 // [0x3ae8..0x3b44]
    float a2      = alpha_r * alpha_r;

    // Snell refraction inside n=1.5 glass micro-bead: 1/n^2 = 4/9 = 0.4444445 [0x3aec..0x3b74]
    float cosThetaT = sqrt(max(0.0f, 1.0f - 0.4444445f * (1.0f - NdotL_r * NdotL_r)));

    // GGX retroreflective lobe centered on LdotV + double-pass internal G1(cosThetaT) [0x3c9c..0x3d40]
    float denom   = (1.0f - LdotV * LdotV) + (alpha_r * LdotV) * (alpha_r * LdotV);
    float G1_t    = SmithG1_GlassBead(cosThetaT, a2);
    float lobe    = (alpha_r / denom) * G1_t;
    lobe         *= lobe;                                                // D_retro * G1(cosThetaT)^2

    // Entry & exit Smith G1 masking/shadowing [0x3cc0..0x3d68]
    float G1_L = SmithG1_GlassBead(NdotL_r, a2);
    float G1_V = SmithG1_GlassBead(NdotV_retro, a2);

    // Double Fresnel transmission for n=1.5 glass (1 - F0 = 0.96) [0x3d20..0x3d80]
    float T_L = 0.96f - 0.96f * pow(1.0f - NdotL_r, 5.0f);
    float T_V = 0.96f - 0.96f * pow(1.0f - NdotV_retro, 5.0f);

    float retro = (retroMask * (1.0f / 3.14159265f)) * T_V * NdotL_r * T_L
                * lobe * G1_L * G1_V / NdotV_retro;                      // [0x3d80..0x3de4]

    // Area-light roughness energy normalization (0x3f8020c5 = 1.001f) [0x3cec, 0x3df4..0x3ec0]
    float a2_eps = 1.001f * a2;
    float norm   = a2_eps / (a2_eps + 0.25f * lightSolidAngleTerm * (3.0f * alpha_r + lightSolidAngleTerm));
    return retro * norm;
}

// [0x42d4..0x4530] Dedicated Player / Vehicle Headlight Retroreflection Virtual Source
void EvalHeadlightRetroSource(
    float3 worldPos, float3 N_retro, float3 V, float NdotV_retro,
    float3 albedo, float alpha_r, float retroMask, float retroGain, inout float3 specAccum)
{
    float4 headPosScale = g_LightingCB.headlightPosScale;                // cb5[0x1a0]
    float4 headColorInt = g_RetroHeadlightColor.LoadFloat4(0);           // slot1 t412
    float  effIntensity = headPosScale.w * headColorInt.w;
    if (effIntensity <= 0.0f) return;                                    // [0x4320..0x4338]

    float3 toHead = headPosScale.xyz - worldPos;
    float  dist2  = dot(toHead, toHead);
    float3 L      = toHead * rsqrt(dist2);
    float  spot   = saturate(dot(L, -g_LightingCB.headlightDir.xyz));    // [0x4448..0x4498]
    float  atten  = (spot * spot * spot * spot) * (effIntensity / max(1.0f, dist2)); // [0x4480..0x4500]

    float  brdf   = EvalGlassBeadRetroreflection(N_retro, V, L, NdotV_retro, alpha_r, retroMask, 0.0f);
    specAccum    += (headColorInt.rgb * albedo * atten * retroGain) * brdf; // [0x4508..0x452c]
}
```

### 6.6.4 RDNA2 指令级黑科技剖析

- **`v_rcp_f32_e64 ... mul:2` 单周期融合 $G_1$**：Smith $G_1 = \frac{2}{1 + \sqrt{\dots}}$ 的分子 `2.0` 通过 VOP3 输出修饰符 `mul:2` 直接融合到 `v_rcp_f32_e64` 指令中，每个 $G_1$ 省下 1 条乘法指令；同时将 $G_1(\cos\theta_t)$ 合并入 $\frac{\alpha_r}{\text{denom}}$ 后再平方，一次性完成双程内折射遮挡与 GGX 分布平方。
- **独立于 Tile Grid 的远距车灯旁路**：将车灯逆反射放在 Clustered 循环外单独求值（`t412`），使得车灯在数百米外无需扩大 Clustered 光源包围盒即可精确点亮所有远景路标与道路反光猫眼。

---

## 6.7 全局多尺度随机微表面闪片 + 波动衍射 + 雨天清漆内核：`TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS`

这是本组最复杂、指令数最多（5,765 条指令）的超级着色器，在完整包含 `DIFFRACTION`（`[0x68dc..0x7138]`）的基础上，叠加了 **Deliot & Belcour (HPG 2023) 无 LUT 纯解析二项分布各向异性微表面闪片（Global Glints）**（可用于金属车漆颗粒、沥青反光石英、湿沙滩/积雪晶体闪烁）以及 **雨天湿润清漆双瓣模型（Rain Clearcoat，$F_0 = 0.02$）**。

### 6.7.1 独占资源与全四像素（WQM）Quad 分摊架构

| 资源 | 绑定槽位 | 偏移 | 语义与数据布局 |
| :--- | :--- | :--- | :--- |
| `GlintsLightMetaBuf` (`t22`) | `slot=0 (s8)` | `0x0000` (`stride=136B = 0x88`) | 每光源扩展元数据（按 `s7` 索引，`[0x5598..0x55c8]`）：提取 bit 5 判断该光源是否允许激发微表面闪片并据此选择淡出参数 `t13[0x65c / 0x660 / 0x664]` |
| `ClearcoatEnvMap` (`t41`) | `slot=0 (s8)` | `0x0640` (`tbl_off=0x190`) | 雨天/湿润清漆层专用高频反射环境贴图；由时域 IGN 噪声（`[0x1cd4..0x1d2c]`）在干/湿两层环境图（`t40` vs `t41`）之间执行随机单次采样切换，保持每像素仅 1 次环境采样开销 |

- **全四像素模式（`0x0018: s_wqm_b32 exec_lo, exec_lo`）**：因延迟片元着色器需要借助 2x2 硬件像素 Quad 的 `ds_swizzle_b32(QUAD_PERM)` 与 `v_mov_b32_dpp` 计算屏幕导数并把四面体 4 顶点分摊给 4 个像素，着色器入口强制打开 Whole-Quad-Mode，直至末尾 `[0x759c]` 才还原原始 `s82` 活动掩码。

### 6.7.2 真实物理方程与算法全链路还原

#### 阶段 1：无 UV 延迟管线的三平面世界空间投影与 2x2 Quad 足迹特征分解（`[0x0dd8..0x134c]`）
延迟 G-Buffer 不保存网格 UV，因此着色器利用 2x2 Quad 的 `ds_swizzle_b32(QUAD_PERM, 0/1/2)` 求 `dPdx = P(1)-P(0)` 与 `dPdy = P(2)-P(0)`，叉积求几何面法线 $\vec{n}_g = \text{normalize}(dPdx \times dPdy)$，按 $\max(|n_{gx}|, |n_{gy}|, |n_{gz}|)$ 自动选择三平面投影坐标 `st`（XY / XZ / YZ），再用 `v_mov_b32_dpp quad_perm:[1,0,3,2]` + `[2,3,0,1]` 乘 `0.25` 将 2x2 Quad 的 `(st, dst/dx, dst/dy)` 统一到 Quad 均值。

随后对 $2\times 2$ 雅可比矩阵 $J = [\partial st/\partial x,\; \partial st/\partial y]$ 求逆转置度规张量 $M = J^{-T} J^{-1}$，解析求解特征值与主轴倾角：
- **特征值与各向异性比**（`[0x10f0..0x11c4]`）：
  $$\lambda_{\max,\min} = 0.5000006\,\text{tr}(M) \pm \sqrt{(0.5000006\,\text{tr}(M))^2 - \det(M)}$$
  $$a_{\text{ratio}} = \min\!\left(1024.0,\; \sqrt{\frac{\lambda_{\max}}{\lambda_{\min}}}\right), \qquad a_{\text{bin}} = \max\!\big(1.0,\; 2^{\lfloor\log_2 a_{\text{ratio}}\rfloor}\big), \qquad l_{\text{lod}} = \log_2\!\Big(\max\big(10^{-4},\; \frac{s_{\text{density}}}{2\sqrt{\lambda_{\max}}}\big)\Big)$$
  （`0x3f00000a = 0.5000006f` 为防负数开方的微偏置 `0.5`）。
- **5 阶 Minimax `atan2` 主轴方位角**（`[0x11d4..0x12bc]`）：
  $$\text{atan}(x) \approx x \cdot \Big((((0.0208351\,x^2 - 0.085133)\,x^2 + 0.180141)\,x^2 - 0.3302995)\,x^2 + 0.999866\Big)$$
  将主轴角 $\theta$ 量化到步长 $\Delta\theta = \frac{\pi/2}{\max(2, a_{\text{bin}})}$ 的离散角格，得到三维连续坐标 `(lodFrac, anisoFrac, thetaFrac)`。

#### 阶段 2：2x2 Quad 分摊的四面体分解 + 旋转等边三角单形网格 + 解析 Probit 对数正态微面计数（`[0x134c..0x1c90]`）
- **4x 降本的 Quad 四面体分摊**（`[0x1610..0x1730]`）：Deliot & Belcour (2023) 在 `(lod, aniso, theta)` 三维参数盒内划分四面体，原论文每像素需算 4 个四面体顶点；Rockstar 按 `laneInQuad = ((uint)floor(y) % 2) * 2 + ((uint)floor(x) % 2)`（`0..3`）让 2x2 Quad 内 4 个像素**各自只算 1 个顶点**，并解析求解该顶点的重心权重 `w_tetra`（`v60`），到光照循环内再用 DPP 聚合！
- **Dave Hoskins `hash13` 网格种子 + 旋转等边三角形（Simplex）网格**（`[0x176c..0x18a8]`）：
  对 `(anisoLevel, theta mod 2*pi, lodLevel)` 执行 `hash13`（常数 `0.1031f`, `33.33f`）；将 `st` 旋转 $\theta$、按 `(1/gridScale, 1/(gridScale * aniso))` 缩放后，乘以等边三角形斜交变换矩阵 $\begin{pmatrix} 1 & -1/\sqrt{3} \\ 0 & 2/\sqrt{3} \end{pmatrix}$（`0xbf13cd3a = -0.5773503`, `0x3f93cd3a = 1.154701`），确定当前点所属单形三角形的 3 个顶点与重心坐标 `(b0, b1, b2)`。
- **24-bit 硬件原生 `v_mad_u32_u24` PRNG**（`[0x1894..0x19d8]`）：
  利用 RDNA2 单周期 24-bit 乘加 `v_mad_u32_u24`（乘子 `0xc083c5 = 12,616,645`，增量 `0x3c6ef35f`，右移 12 位异或 `x ^= x >> 12`，掩码 `0xffffff`），为 3 个单形顶点分别生成高熵均匀随机数 $u_k \in [-1, 1]$（`2^-23 * rand24 - 1.0`，`0x34000000 = 1.192093e-7f`）及斜率偏移 `(ox, oy)`（`2^-15 * rand24`，`0x38000000`）。
- **Deliot & Belcour 解析高斯逆 CDF（Probit 近似，误差 < 0.0025）**（`[0x1a14..0x1b60]`）：
  $$Z(u) = \text{sign}(u) \cdot \left(\sqrt{\frac{\pi}{2}}\,|u| - 0.256091 \cdot \log_2\!\Big(1 - 1.76662 \cdot \max(0,\; |u| - 0.247836)^2\Big)\right)$$
  （`0x3fa06c99 = sqrt(pi/2) = 1.253314f`, `0x3e831e5c = 0.256091f`, `0xbfe2209b = -1.76662f`, `0xbe7dc8b8 = -0.247836f`）。
- **对数正态微面总数采样**（`[0x1050..0x1078]`, `[0x1b38..0x1c8c]`）：
  $$\mu_{\log N} = 32 \cdot \big(1 + (\rho_{\text{quad}} - 1)\cdot \text{dry}\big), \qquad \sigma_{\log N} = 12.5 \cdot \text{dry} \cdot \text{screenDensity}$$
  $$N_k = \max\!\Big(10^{-4},\;\; \exp\!\big(\text{clamp}(\mu_{\log N} + \sigma_{\log N} Z_k,\; 0,\; 50)\big) \cdot \text{cellArea}\Big)$$

#### 阶段 3：光照循环内解析二项分布闪片 NDF 与 2x2 Quad DPP 聚合（`[0x5aa0..0x6670]`）
1. **Quad 共享半程向量平均与有效粗糙度**（`[0x5af0..0x5c84]`）：
   通过 3 轮 `v_mov_b32_dpp`（`[1,0,3,2]`, `[2,3,0,1]`, `[3,2,1,0]`）对 2x2 Quad 内有效像素的 `(D_max, D_GGX(H), alpha_eff)` 求均值，定义单个微面命中的伯努利概率：
   $$p = \alpha_{\text{eff}} \cdot \frac{\overline{D_{\text{GGX}}(H)}}{\overline{D_{\max}}}, \qquad q = 1 - p$$
2. **三顶点二项分布 $B(N_k, p)$ 解析近似 + 斜率空间 2x2 双线性网格**（`[0x5c90..0x65dc]`）：
   对 $k \in \{0, 1, 2\}$ 三个单形顶点，分别计算：
   - 零命中概率 $P_{0,k} = (1 - p)^{N_k} = 2^{N_k \log_2(1 - p)}$；
   - 条件期望与标准差 $\mu_k = (N_k - 1) p$，$\sigma_k = \sqrt{(N_k - 1) p (1 - p)}$；
   - 过渡平滑宽度 $w_{\text{smooth}, k} = 0.1 \cdot \text{saturate}(10 P_{0,k}) \cdot \text{saturate}(10 (1 - P_{0,k}))$；
   - 将切线空间半程斜率 $(|H_T| / \alpha_{\text{eff}},\; |H_B| / \alpha_{\text{eff}})$ 加上该顶点随机抖动 `(ox_k, oy_k)`，映射到 2D 整数斜率单元，用 24-bit PRNG（种子常量 `0x61c88639` + `123` (`0x7b`) 与 `456` (`0x1c8`)！）对单元 4 个角点各生成两个随机量：$r_{\text{hit}} \in [0, 1)$（`2^-24`）和 $r_{\text{cnt}} \in [-1, 1]$（`2^-23 - 1`）；
   - 每个角点的微面命中计数为：
     $$c_{ij} = \Big(1 + \text{clamp}(\lfloor \mu_k + \sigma_k r_{\text{cnt}, ij} \rfloor,\; 0,\; N_k)\Big) \cdot \text{smoothHit}(r_{\text{hit}, ij},\; 1 - P_{0,k},\; w_{\text{smooth}, k})$$
     其中当 $w_{\text{smooth}, k} > 10^{-7}$ 时执行线性平滑门限 $\text{saturate}\!\left(\frac{(1 - P_{0,k} + w) - r_{\text{hit}}}{2 w}\right)$，否则退化为硬阶跃 `r_hit < (1 - P0)`；
   - 对 4 角点执行双线性插值并乘以权重 `bary_k / N_k`，求和得到本像素分摊的四面体顶点闪片响应 `glintLane`。
3. **2x2 Quad DPP 聚合并与平滑 GGX 融合**（`[0x65dc..0x6670]`）：
   再经 3 轮 `v_mov_b32_dpp` 求 Quad 平均 $\overline{\text{glint}}$，缩放还原 NDF：
   $$D_{\text{glint}} = \frac{4\,\overline{D_{\max}}}{\alpha_{\text{eff}}} \cdot \overline{\text{glint}}, \qquad D_{\text{final}} = \text{lerp}\!\big(D_{\text{glint}},\; D_{\text{GGX}},\; \text{glintFade}\big)$$
   其中 `glintFade`（`v133`，`[0x5564..0x57bc]`）综合光源元数据 `t22` 开关、像素距离（`v7 / (s17 * s18)`）与远近阈值 `t13[0x668..0x670]` 实现平滑退场。

#### 阶段 4：雨天/湿润清漆双瓣层（`[0x0c48..0x0d18]`, `[0x1c94..0x1e54]`, `[0x713c..0x7248]`, `[0x7338..0x7598]`）
当 `wetness > 0`（`v36`）：
- 清漆粗糙度在雨滴/水洼间按 `smoothstep(0.99, 1.0, wetness)` 平滑过渡；
- 直接光中在基础金属/衍射镜面之上额外叠加一层介质清漆 GGX 瓣（固定 $F_0 = 0.02$，即 $F_{\text{coat}} = 0.02 + 0.98(1 - L\cdot H)^5$，按 `1 - F_coat * wetness` 能量守恒衰减底层漫反射与镜面反射）；
- 间接光中利用时域 IGN 随机决定本像素采样干/湿哪张环境图（`t40` vs `t41`），并在 `[0x7338..0x7598]` 按 `0.02 * envBRDF.g + 0.98 * envBRDF.r` 叠加清漆环境反射。

### 6.7.3 带精确 PC 溯源的 HLSL 伪代码（GLOBAL_GLINTS 独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS_27310b67_Wrapped
// Analytic Deliot & Belcour (2023) Glints w/ 2x2 Quad DPP Sharing [0x0dd8..0x1c90] & [0x5aa0..0x6670]

uint Hash24Step(uint x) { return x * 0x00C083C5u + 0x3C6EF35Fu; } // v_mad_u32_u24 (24-bit ALU native)

float AnalyticProbit(float u) // [0x1a14..0x1b60] Deliot & Belcour inverse normal CDF (u in [-1, 1])
{
    float a = abs(u);
    float t = max(0.0f, a - 0.247836f);
    float z = 1.253314f * a - 0.256091f * log2(1.0f - 1.76662f * t * t); // sqrt(pi/2) = 1.253314
    return (u == 0.0f) ? 0.0f : (sign(u) * z);
}

// [0x0dd8..0x1c90] Pre-Loop: Triplanar Quad Footprint SVD + 2x2 Quad Tetrahedral Vertex Assignment
GlintQuadPrecomp PrecomputeGlobalGlints(float3 worldPos, float2 screenPos, float dryFactor, float glintDensity, float glintRoughBias)
{
    // 1. Triplanar dominant axis via coarse quad cross product [0x0dd8..0x0f98]
    float3 dPdx = QuadReadLaneAt(worldPos, 1) - QuadReadLaneAt(worldPos, 0);
    float3 dPdy = QuadReadLaneAt(worldPos, 2) - QuadReadLaneAt(worldPos, 0);
    float3 nAbs = abs(normalize(cross(dPdx, dPdy)));
    float2 st, dst_dx, dst_dy;
    SelectDominantTriplanarPlane(worldPos, dPdx, dPdy, nAbs, st, dst_dx, dst_dy);

    // Average footprint across 2x2 quad via DPP quad_perm:[1,0,3,2] + [2,3,0,1] [0x0f48..0x10b8]
    st     = QuadAverage(st);
    dst_dx = QuadAverage(dst_dx);
    dst_dy = QuadAverage(dst_dy);

    // 2. 2x2 Jacobian inverse-transpose metric eigendecomposition & 5th-order atan2 [0x10c4..0x134c]
    float det = dst_dx.x * dst_dy.y - dst_dx.y * dst_dy.x;
    if (det == 0.0f) return EmptyGlintPrecomp();
    float2x2 JinvT = float2x2(dst_dy.y, -dst_dy.x, -dst_dx.y, dst_dx.x) / det;
    float m00 = dot(JinvT[0], JinvT[0]), m11 = dot(JinvT[1], JinvT[1]), m01 = dot(JinvT[0], JinvT[1]);
    float halfTr = 0.5000006f * (m00 + m11);
    float disc   = sqrt(max(0.0f, halfTr * halfTr - (m00 * m11 - m01 * m01)));
    float eigMax = halfTr + disc, eigMin = halfTr - disc;

    float anisoRatio = min(1024.0f, sqrt(eigMax / eigMin));              // [0x1148..0x1178]
    float anisoBin   = max(1.0f, exp2(floor(log2(anisoRatio))));         // [0x1188..0x1224]
    float theta      = Atan2Poly5(eigMin - m11, m01);                    // [0x11c4..0x12b8]
    float lodVal     = log2(max(1e-4f, g_GlintScale / (2.0f * sqrt(eigMax))));

    // 3. Tetrahedral vertex selection: 1 vertex per lane in 2x2 quad [0x134c..0x1730]
    uint quadLane = (((uint)floor(screenPos.y) & 1u) << 1) | ((uint)floor(screenPos.x) & 1u);
    float laneLod, laneAniso, laneTheta, tetraBaryWeight;
    PickQuadTetrahedronCorner(quadLane, lodVal, anisoBin, theta, laneLod, laneAniso, laneTheta, tetraBaryWeight);

    // 4. Rotated equilateral triangular (simplex) lattice + log-normal facet counts [0x176c..0x1c90]
    float  gridSeed = DaveHoskinsHash13(float3(laneAniso, fmod(laneTheta, 6.283185f), laneLod)); // 0.1031, 33.33
    float2 rotUV    = Rotate2D(st, laneTheta) / float2(exp2(laneLod), exp2(laneLod) * laneAniso);
    // Transform to equilateral simplex lattice (-1/sqrt(3) = -0.5773503, 2/sqrt(3) = 1.154701)
    float2 simpUV   = float2(rotUV.x - 0.5773503f * rotUV.y, 1.154701f * rotUV.y);
    int2   baseCell = int2(floor(simpUV));
    float2 f        = frac(simpUV);
    bool   upperTri = (1.0f - f.x - f.y) < 0.0f;

    GlintQuadPrecomp G;
    float muLogN    = 32.0f * (1.0f + (QuadAverage(glintRoughBias) - 1.0f) * dryFactor); // [0x1058..0x1074]
    float sigmaLogN = 12.5f * dryFactor * QuadAverage(glintDensity);                     // [0x1050, 0x1070]
    float cellArea  = exp2(laneLod) * exp2(laneLod) * laneAniso;

    [unroll] for (int k = 0; k < 3; ++k)
    {
        int2  vtx = GetSimplexVertex(baseCell, upperTri, k);
        uint3 rng = Prng24_Vertex(vtx, (uint)(gridSeed * 4294967296.0f)); // [0x1864..0x19d8]
        float u   = (float)(rng.x & 0xFFFFFFu) * 1.192093e-7f - 1.0f;     // 2^-23 * r - 1
        float Z   = AnalyticProbit(u);                                    // [0x1a14..0x1b60]
        float Nk  = max(1e-4f, exp(clamp(muLogN + sigmaLogN * Z, 0.0f, 50.0f)) * cellArea); // [0x1b68..0x1c54]
        G.baryDivN[k]   = GetSimplexBary(f, upperTri, k) / Nk;            // [0x1c3c..0x1c8c]
        G.N_weighted[k] = Nk * tetraBaryWeight;                           // [0x1c5c..0x1c70]
        G.slopeOff[k]   = float2(rng.y & 0xFFFFFFu, rng.z & 0xFFFFFFu) * 3.051758e-5f; // 2^-15
    }
    return G;
}

// [0x5aa0..0x6670] Per-Light Distributed Binomial Glint NDF Evaluation
float EvalAnalyticBinomialGlintNDF(
    GlintQuadPrecomp G, float2 H_tan_abs, float alpha, float D_ggx, float glintFade)
{
    // 1. Quad-average (D_max, D_ggx, alpha_eff) across valid lanes via 3x DPP swaps [0x5af0..0x5c40]
    float alphaEff = min(0.9999f, alpha);
    float D_max    = 1.0f / (3.14159265f * alpha * alpha);               // [0x5af0..0x5b24]
    float3 qAvg    = QuadAverageActive(float3(D_max, D_ggx, alphaEff));  // [0x5b2c..0x5c40]

    float p    = qAvg.z * (qAvg.y / qAvg.x);                             // per-microfacet hit probability
    float q    = 1.0f - p;
    float logQ = log2(q);                                                // [0x5c90]
    float2 slopeBase = H_tan_abs / qAvg.z;                               // [0x5c6c, 0x5cfc]

    // 2. Evaluate Binomial B(N_k, p) over 3 simplex vertices x 2x2 slope-space bilinear grid [0x5c94..0x65dc]
    float glintLane = 0.0f;
    [unroll] for (int k = 0; k < 3; ++k)
    {
        float Nk     = G.N_weighted[k];
        float P0     = exp2(Nk * logQ);                                  // (1 - p)^Nk
        float mu     = (Nk - 1.0f) * p;
        float sigma  = sqrt(mu * q);
        float smooth = 0.1f * saturate(10.0f * P0) * saturate(10.0f * (1.0f - P0)); // [0x5d28..0x5e1c]

        float2 sCoord = slopeBase + G.slopeOff[k];
        uint2  sCell  = uint2(floor(sCoord));
        float2 sFrac  = frac(sCoord);

        // 24-bit PRNG for 4 bilinear slope corners (seeds 0x61c88639, 123, 456) [0x5cac..0x5ef0]
        float4 rHit, rCnt; // rHit in [0, 1) via 2^-24, rCnt in [-1, 1] via 2^-23 - 1
        Prng24_SlopeQuad(sCell, rHit, rCnt);

        float4 hitMask;
        if (smooth > 1e-7f)                                              // [0x5f0c..0x5f54]
            hitMask = saturate(((1.0f - P0 + smooth) - rHit) / (2.0f * smooth));
        else                                                             // [0x5f58..0x5f88]
            hitMask = float4(rHit < (1.0f - P0));

        float4 cnt  = (1.0f + clamp(floor(mu + sigma * rCnt), 0.0f, Nk)) * hitMask;
        float  bili = lerp(lerp(cnt.x, cnt.y, sFrac.x), lerp(cnt.z, cnt.w, sFrac.x), sFrac.y);
        glintLane  += bili * G.baryDivN[k];
    }

    // 3. Quad-average glint responses & rescale to NDF [0x65dc..0x6670]
    float glintAvg = QuadAverageActive(glintLane);
    float D_glint  = (4.0f * qAvg.x / qAvg.z) * glintAvg;                // [0x6650..0x665c]
    return lerp(D_glint, D_ggx, glintFade);                              // [0x6664..0x666c]
}
```

### 6.7.4 RDNA2 指令级黑科技剖析

- **用 2x2 Quad DPP 把 4-顶点各向异性四面体开销砍为 1/4**：Deliot & Belcour (2023) 的瓶颈是每像素 4 顶点 $\times$ 3 单形顶点 $= 12$ 次二项采样；RAGE 9 利用硬件 `v_mov_b32_dpp`（`quad_perm:[1,0,3,2]`, `[2,3,0,1]`, `[3,2,1,0]`）将 4 个四面体顶点静态分派到 2x2 Quad 的 4 条像素通道上，每像素仅执行 **3 次单形采样**，最后通过 3 次寄存器内 DPP 归约还原全四面体插值结果，几乎零带宽开销。
- **全管线 `v_mad_u32_u24` 24-bit 哈希替代 32-bit 整数乘法**：RDNA2 的 `v_mul_lo_u32` 为 1/4 吞吐量（4 周期），而 `v_mad_u32_u24` 为全速率单周期指令；整个 Glints 模块用 24-bit 乘加 `0xc083c5` + `>> 12` 异或 + `0xffffff` 掩码替代所有 32-bit PCG/XXHash，同时在光照内循环省去约 70% 的随机哈希算力。
- **零显存 LUT 的纯解析 Probit 与二项分布**：彻底省去 HPG 2023 原论文中的预计算边际分布纹理，全部在寄存器内通过 `sqrt(pi/2)*|u| - 0.256091*log2(...)` 与 `exp2(N * log2(1-p))` 求解，避免在 Clustered 多光源循环中引发严重的纹理缓存抖动。

---

## 6.8 跨着色器管线耦合与 RAGE 9 架构总览

将本方向 6 个着色器串联后，可清晰看出 RAGE 9 (GTA VI) 微观材质与人物皮肤/面部的端到端数据流：

1. **几何前端（Compute Skinning/Deform Pass）**：`CS_ComputeStickyLips` 在 160-线程 5-Wave 零 LDS 计算核中，直接就地读写 24-24-16 自适应窄轴量化头部顶点缓冲，输出带 5-邻域迟滞与 60%/40% 上下唇非对称拉丝的实时面部网格。
2. **延迟光照矩阵（Deferred Lighting Pass）**：所有 `TL_PS_NoDir_PBR_MATERIAL_*` 变体共享 Wave32 标量化 3D Clustered 光源循环、4 类面积光（含 Girard 球面超角矩形光）、虚拟阴影图块、Frostbite 能量守恒漫反射与 4 阶解析 GGX 多散射补偿，并在三个精确 Hook 点注入波动光学衍射、薄膜 Airy 干涉、折射率 1.5 玻璃微珠逆反射（+专属车灯）及 Deliot-Belcour 解析二项闪片（+雨天清漆）。
3. **光照-SSS 零带宽自定义编码桥梁**：`TL_PS_NoDir_*` 在 `MRT0` 输出 `RGBA16F` 镜面+漫反射总 HDR 色彩的同时，在 `MRT1` 写出自定义 **`R10G10B10_FLOAT_U2`（5e5m 高 10 位 FP16 + 2-bit 标志）** 漫反射辐照度；紧随其后的 `CS_SSSResolveVarianceReduction` 精确解包该格式，利用 4x4/2x2 Material-Tile Bitmask 剔除、样本覆盖面积 Mip 级方差缩减、Cardano 零 `exp` 逆 PDF 雅可比 Burley 扩散卷积，将皮肤色度分离次表面散射结果累加回 `SceneColorHDR`（`u17`）。
