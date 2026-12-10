# 方向 12：级联阴影延迟接收、发丝屏幕空间阴影掩码、远距 RT 阴影 4x 上采样/漏光封堵、78 KB 水面反射降噪巨核与 95.6 KB 世界探针着光巨兽核

> 本章基于对目录 `dir12_shadows_denoise_probes/` 下全部 **8 个 RDNA2 Compute Shader 反汇编文件（合计 51,088 条指令、0 bad words、192 字节内嵌常量池）** 的直接逐条 ISA 反编译与 Python 控制流/克隆率/资源图谱剖析完成。1~4 号着色器实现 **100% 逐条指令通读还原**；5~8 号巨核完成 **全量 CFG、回边循环、资源绑定与克隆根因数学验证**，并对所有核心数学段逐条读取原始汇编还原。所有结论均严格以 ISA 指令为唯一事实依据。

---

## 0. 全局资产总览、架构纠偏与 192B 内嵌常量池精确解码

### 0.1 八个计算着色器总表与跨着色器数据流拓扑

| 编号 | Shader 名称（简称） | Wave | 指令数 | 代码字节 | 常量池 | 资源数 | 回边循环数 | 16-insn 重复率 | 真实职责（基于 ISA 实证） |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | `rtdirectionalshadows:CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32` (`2af62e7a`) | 32 | 1,537 | 8,296 B | 0 B | 12 | 0 | — | 远距 RT 方向光阴影 4x4->2x2 漏光封堵时域上采样（**5 号上游生产者**） |
| 2 | `sr_denoising:CS_SpatialFilter_Std` (`be0b86ce`) | 64 | 1,018 | 5,320 B | 0 B | 18 | 3 | — | 镜面反射 ReSTIR/GGX 重要性加权各向异性空间复用滤波器 |
| 3 | `sr_denoising:CS_TemporalResolve1_Water` (`68979fba`) | 64 | 1,065 | 6,056 B | **32 B** | 20 | 2 | — | 水面镜面反射第一阶段时域解析（LDS 8x8 缓存 + FP16 YCoCg 方差钳制 + 软件 R9G9B9E5） |
| 4 | `shadowmask:CS_DenoiseShadowMaskPoissonDiscPacked` (`e4fc30f2`) | 64 | 1,759 | 9,252 B | **64 B** | 15 | 0 | — | 局部光动态 8x8 阴影掩码图集 8-Tap 双模各向异性泊松盘/高斯降噪（**6 号下游消费者**） |
| 5 | `cascadeshadows_rendering:CS_ShadowRenderTiledCascades` (`9945271c`) | 64 | 5,814 | 32,348 B | 0 B | 50 | 0 | **82.0%** | **延迟分块级联阴影接收器**（非几何光栅化！双 14 KB 克隆半区 + 12-Tap 环面积 PCSS + 消费 1 号 RT 输出 + 32 步接触阴影） |
| 6 | `shadowmask:CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace` (`5e982407`) | 32 | 5,756 | 33,092 B | 0 B | 36 | 6 | 31.4% | 棋盘格 3D 簇化局部光阴影掩码 + **发丝屏幕空间双抖动 6 步步进阴影** + Wave32 DPP 方差压缩/动态页表分配（**4 号上游生产者**） |
| 7 | `sr_denoising:CS_TemporalResolve2_Water` (`357e0818`) | 64 | 16,774 | 78,276 B | **64 B** | 17 | 8 | **93.1%** | 水面反射第二阶段法线感知 3x3 时域解析（**78 KB 膨胀根因：4 邻域补洞循环发生 85 份指数级尾部克隆**） |
| 8 | `indirect_light_probes:CS_Primary_Shade` (`e186f854`) | 32 | 17,365 | 95,384 B | **32 B** | 75 | 40 | **46.7%** | 世界空间 GI 探针主射线着光巨兽核（6B 紧凑命中 G-Buffer + 无限反弹 8 角探针笼 + L2 SH 远景回退 + **3x 内联 19 KB 大气/云/雾/体积光散射引擎** + 原子优先重追踪计数） |
| **合计** | **8 个 Compute Shaders（0 bad words）** | — | **51,088** | **268,064 B** | **192 B** | **243** | **59** | — | 覆盖方向光/局部光阴影、发丝自阴影、镜面/水面反射降噪与世界探针 GI 着光四条核心管线 |

### 0.2 四项颠覆命名的核心 ISA 实证发现

1. **常量池实际分布勘误（192 B 精确分布）**：总常量池确实精确为 **192 B**，但并非仅集中在 4 号（64 B）与 8 号（128 B），而是分布在 **4 个文件**中：3 号 `32 B` + 4 号 `64 B` + 7 号 `64 B` + 8 号 `32 B` = **192 B**。其中仅 **7 号**在运行时通过 `s_getpc_b64` 动态索引常量池，其余 3 份均已被编译器折叠为立即数（成为死只读数据）。
2. **5 号并非软件三角形光栅化器**：尽管名为 `CS_ShadowRenderTiledCascades`，其内部 0 个循环、不读顶点/索引缓冲，实为 **16x16 延迟分块主光阴影接收与混合内核**。其 82.0% 代码重复率源自编译器按 `(materialFlags & 0x490) == 0` 将整条 14 KB 阴影管线克隆成两份完全平行的半区（不透明材质背面剔除路径 vs 次表面/植被/发丝双面绕过路径，4-gram Jaccard 相似度高达 **94.1%**）。
3. **7 号 78 KB 膨胀并非复杂物理，而是 85 份指数级 CFG 克隆灾难**：`CS_TemporalResolve2_Water` 真正的有效算法仅约 **1,600 条指令（9.5%）**；其余 **15,175 条指令（90.5%，`[0x06bc..0x1150c]`）** 源于一个 4 邻域早期跳出补洞循环被 DXC/LLVM 沿每层 4 条失败分支指数级尾部复制为 $1 + 4 + 16 + 64 = 85$ 份完整副本（精确对应 85 次曝光读取与 255 次纹理加载）。
4. **8 号是“主射线着光核”而非“Chebyshev 深度矩更新核”**：`CS_Primary_Shade` 不写入 Chebyshev 深度矩（矩更新位于下游独立积分核），而是**消费**上一帧探针可见性深度纹理（`SRV 127`，4-tap `image_gather4_lz`）配合 13-bit 室内房间号进行多反弹防漏光滤波，再将单条射线的完整直光 + 多反弹 GI + 3 套内联体积雾/大气/云/水下散射结果打包为 `R9G9B9E5`（或 `FP16`）写回探针射线图集，并递增原子优先级队列计数器（`UAV 45`）。

### 0.3 跨着色器数据流契约图

```text
[方向光阴影链]
  Shader #1 (CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32)
     |-- UAV 44 (半分辨率 12-bit: (histLen4 << 8) | round(sqrt(shadow)*255), bit13=漏光标志)
     v
  Shader #5 (CS_ShadowRenderTiledCascades)
     |-- 4-Tap 双边上采样融合 + 12-Tap 环面积 CSM PCSS + 云阴影 + 彩色半透明阴影 + 32步接触阴影
     v
  UAV 30 (sqrt(shadow)) + UAV 31 (彩色阴影 RGB) + UAV 17 (Tile元信息 bit14=半影标志)

[局部光与发丝阴影链]
  Shader #6 (CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace)
     |-- Wave32 棋盘格 8-Tap 环面积局部光 PCSS + 6步 IGN 发丝屏幕空间阴影 + Wave32 DPP 方差压缩
     |-- 写入 UAV 38 (Tile 间接页表: <256 常量值, >=256 动态页号)
     |-- 写入 UAV 43/44 (8x8 动态图集页: 8-bit 或 4-bit 双像素打包)
     |-- 追加 UAV 48 (12B 工作队列: tileAtlasXY + screenTileXY)
     v
  Shader #4 (CS_DenoiseShadowMaskPoissonDiscPacked)
     |-- 消费 UAV 48 队列 + SRV 370 (页表) + SRV 369 (打包图集)
     |-- 8-Tap 双模各向异性泊松盘/高斯滤波 + radius>10 Wave64 跨通道瀑布归约
     v
  UAV 44 (降噪后 8-bit: (min(3,count)<<6) | round(sqrt(shadow)*63))

[镜面/水面反射降噪链]
  Shader #2 (CS_SpatialFilter_Std) ----> 常规表面 GGX BRDF 重要性空间复用 (UAV 31/32)
  Shader #3 (CS_TemporalResolve1_Water) -> 水面 1 阶 LDS 8x8 + FP16 YCoCg 时域解析 (UAV 31/36)
  Shader #7 (CS_TemporalResolve2_Water) -> 水面 2 阶法线感知 3x3 反射方向重投影解析 (UAV 31/36)

[世界空间 GI 探针链]
  Shader #8 (CS_Primary_Shade)
     |-- 消费 SRV 370 (6B 紧凑命中 G-Buffer) + SRV 371 (命中距离) + SRV 138/127 (历史探针辐照度/可见性)
     |-- 消费 SRV 34 (7切片 L2 SH 远景) + SRV 44/47/353 (局部光/面光) + SRV 248/CBV 12 (3D 雾体)
     v
  UAV 31/36 (探针射线图集 R9G9B9E5 / FP16) + UAV 45 (原子优先重追踪计数)
```

### 0.4 全部 192 字节内嵌常量池逐字精确解码

| 所属 Shader | 池大小 | 原始十六进制（Little-Endian `uint32`） | 精确语义解码 | 运行时引用状态 |
|---|---:|---|---|---|
| **#3** `CS_TemporalResolve1_Water` | **32 B** (8 dw) | `+0000: 0, 1, 1, 0`<br>`+0010: 1, 1, 0, 0` | `int dx[4] = {0, 1, 1, 0}`, `int dy[4] = {1, 1, 0, 0}` —— 严格匹配 HLSL `Gather` 四角顺序 `(0,1), (1,1), (1,0), (0,0)` | 已被编译器内联折叠，未在指令流中寻址（死 rodata） |
| **#4** `CS_DenoiseShadowMaskPoissonDiscPacked` | **64 B** (16 dw) | `+0000: -2, +2, 0, 0, -2, +2, -2, +2`<br>`+0020: 0, 0, +2, -2, -2, +2, +2, -2` | 8-Tap 步长 2 的 3x3 邻域偏移表：`(-2,0), (+2,0), (0,+2), (0,-2), (-2,-2), (+2,+2), (-2,+2), (+2,-2)`，对应 `[0x21fc..0x23c8]` 瀑布归约的 8 个邻居坐标 | 已被编译器折叠为立即数，未动态寻址（死 rodata） |
| **#7** `CS_TemporalResolve2_Water` | **64 B** (16 dw) | `+0000: (0,0), (1,0), (0,1), (1,1)`<br>`+0020: (-1,0), (+1,+1), (-1,+1), (0,-1)` | 前 32B：2x2 全分辨率子像素 `int2` 偏移表；<br>后 32B：空间补洞回退 4 邻域 `int2` 偏移表（触发 85 份 CFG 爆炸的源头数组） | **前 32B 在 `[0x01c0..0x01ec]` 被 `s_getpc_b64 + 0x13000 + s74*8` 动态索引**；后 32B 被完全展开折叠 |
| **#8** `CS_Primary_Shade` | **32 B** (8 dw) | `+0000: 0, 1, 0, 1`<br>`+0010: 0, 0, 1, 1` | `int dx[4] = {0, 1, 0, 1}`, `int dy[4] = {0, 0, 1, 1}` —— 2x2 双线性四角偏移 `(0,0), (1,0), (0,1), (1,1)`（用于局部天空探针网格采样 `[0x16f30..0x17064]` 等） | 已被编译器折叠为位运算立即数，未动态寻址（死 rodata） |

---

## 1. Shader #1：远距 RT 方向光阴影 4x 漏光封堵时域上采样（100% 逐条还原）

- **文件**：`rtdirectionalshadows_CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32_2af62e7a_Wrapped.asm`
- **规格**：Wave32 | 1,537 条指令 | 8,296 B (`0x0000..0x2064`) | 0 B 常量池 | 0 回边循环 | 12 项资源
- **线程映射**：每个 Wave32 组织为 `8x4` 线程；每条线程负责一个 **4x4 全分辨率像素块** `baseFull = (gx*8 + tx)*4, (gy*4 + ty)*4`，将其下采样/上采样并写出 **2x2 半分辨率像素** `(2*tid.x + dx, 2*tid.y + dy)` 到 `UAV 44`。

### 1.1 资源绑定表（`tbl_off * 4` 字节偏移精确定位）

| 根目录 | 字节偏移 | 类型/寄存器 | Stride | 用途（经指令实证） |
|---|---:|---|---:|---|
| `slot0 (s4)` | `0x140` | `SRV 13` (Buffer) | 2048 B | 帧全局状态，偏移 `+1520` 读取 `frameIndex` |
| `slot0 (s4)` | `0x320` | `SRV 209` (Tex2D) | 4 B | 材质/表面标志纹理（`dmask:0x2`，低 3 位 `== 3` 表示植被/特殊半透） |
| `slot0 (s4)` | `0x680` | `SRV 205` (Tex2D) | 4 B | G-Buffer 12+12-bit 八面体法线（`dmask:0xe`） |
| `slot0 (s4)` | `0x8c0` | `CBV 33` | — | `+0x00..0x3f` 上一帧逆视图投影矩阵 `prevInvViewProj`；`+0xdc` 帧抖动索引 `jitterIdx` |
| `slot1 (s5)` | `0x000` | `SRV 10` (Buffer) | 340 B | `+0x110..0x11b` 太阳光反方向向量 `-L`（`s[84:86]`） |
| `slot1 (s5)` | `0x060` | `SRV 16` (Buffer) | 288 B | `+4` 深度线性化系数 `s[80:83]`；`+16,+28,+40` 视锥射线基向量 `s[88:99]`；`+68` 分辨率与倒数 `s[72:75]` |
| `slot1 (s5)` | `0x0a0` | `SRV 366` (Tex2D) | 4 B | 上一帧半分辨率打包 RT 阴影历史 `(histLen4 << 8) \| sqrtShadow8` |
| `slot1 (s5)` | `0x0c0` | `SRV 364` (Tex2D) | 4 B | 当前帧全分辨率硬件深度 |
| `slot1 (s5)` | `0x0e0` | `SRV 365` (Tex2D) | 4 B | 上一帧半分辨率线性深度 |
| `slot1 (s5)` | `0x100` | `SRV 363` (Tex2D) | 4 B | 2D 屏幕运动矢量（`dmask:0x3`） |
| `slot1 (s5)` | `0x120` | `UAV 44` (RWTexture2D) | 4 B | 输出半分辨率打包 RT 阴影（**直接供 Shader #5 在 `[0x26cc..0x2a88]` 读取**） |

### 1.2 核心算法与逐阶段伪代码还原

#### 阶段 A：代表像素极值选择与法线掠射角容差建模 `[0x0000..0x0514]`

```hlsl
// [0x0000..0x00e0] 4x4 全分辨率块坐标计算与时间抖动子像素选择
uint2 blockIdx = uint2(gid.x * 8 + tid.x, gid.y * 4 + tid.y);
uint2 baseFull = blockIdx * 4;
if (baseFull.x >= fullWidth || baseFull.y >= fullHeight) return; // -> L_2064

uint jitterIdx = CBV33[0xdc];               // 0..15 或 2x2 象限抖动索引
uint2 subQuadBase = baseFull + uint2((jitterIdx & 1) * 2, (jitterIdx & 2));
uint2 samplePx = subQuadBase + uint2((jitterIdx >> 2) & 1, (jitterIdx >> 3) & 1);
uint frameParity = (SRV13[1520] ^ ((blockIdx.x ^ blockIdx.y) & 1)) & 1;

// [0x00e4..0x0310] 奇偶帧交替 Min/Max 极值深度吸附（防止薄片漏光或空洞）
float4 d4 = Load2x2Depth(SRV364, subQuadBase); // 0x0138..0x0158
float sentinel = (frameParity != 0) ? +FLT_MAX : -FLT_MAX;
for (int i = 0; i < 4; ++i) d4[i] = (d4[i] == 0.0f) ? sentinel : LinearizeDepth(d4[i]);
int extIdx = (frameParity != 0) ? ArgMin4(d4) : ArgMax4(d4);
float zCur = d4[LocalIdx(samplePx)];
float zExt = d4[extIdx];
if (abs(1.0f - abs(zCur) / abs(zExt)) >= 0.025f) { // 0x02e4: 0x3ccccccd
    samplePx = subQuadBase + QuadOffset(extIdx);
}

// [0x0310..0x0514] 材质标志、12+12-bit 八面体法线与掠射角自适应阈值
uint matFlags = SRV209.Load(samplePx).g;
float3 N = DecodeOctNormal12x12(SRV205.Load(samplePx), 2.0f / 4095.0f); // 0x03c0..0x04a0, 0x3a000801=0.0004884005f
float3 V = normalize(ComputeViewRay(samplePx));
float grazing = sqr(1.0f - abs(dot(V, N)));

bool isFoliageOrSpecial = ((matFlags & 7) == 3);
float depthSnapThresh = isFoliageOrSpecial ? 0.035f : (0.025f + 0.01f * grazing); // 0x04e8..0x0508
float reprojTolScale  = isFoliageOrSpecial ? 10.0f  : (1.0f + 5.0f * grazing);
```

#### 阶段 B：4 象限完全展开的太阳射线垂直脱遮挡重投影与 LeakPlug 封堵 `[0x0330..0x2064]`

四个 2x2 子象限被完全展开，PC 边界依次为：
- 象限 `(0,0)`：`[0x0330..0x0bf8]`
- 象限 `(1,0)`：`[0x0b74..0x12d8]`
- 象限 `(0,1)`：`[0x1268..0x19b8]`
- 象限 `(1,1)`：`[0x195c..0x2058]`

其最精妙的数学位于 **`[0x081c..0x09e4]`（其余三象限同构）**：它**并非**使用常规的法线平面距离来拒绝历史样本，而是将当前点与历史点的三维世界偏移量 `dP` **沿太阳光方向 `-L` 做正交投影消元**，计算点到太阳光线的**横向垂直距离** $|dP \times L| = \sqrt{|dP|^2 - (dP \cdot (-L))^2}$！由于沿光线方向的深度微差不改变阴影遮挡关系，这一指标能精准区分真正的阴影漏光与掠射角深度误差。

```hlsl
// [0x0518..0x0bf8] 象限 (qx, qy) 完整反编译逻辑（Q00/Q10/Q01/Q11 四次同构展开）
for (int q = 0; q < 4; ++q) { // 编译期完全展开
    uint2 qBase = baseFull + uint2((q & 1) * 2, (q >> 1) * 2);
    float4 qz = LoadAndLinearize2x2Depth(SRV364, qBase);
    int extIdx = (frameParity != 0) ? ArgMin4(qz) : ArgMax4(qz);
    uint2 repPx = qBase + ((abs(1.0f - abs(qz[0]) / abs(qz[extIdx])) >= depthSnapThresh)
                           ? QuadOffset(extIdx) : uint2(0, 0));
    float zRep = qz[LocalIdx(repPx)];

    // 运动矢量重投影并 Gather 上一帧 2x2 深度与历史阴影
    float2 mv = SRV363.Load(repPx).xy;
    float2 prevUV = PixelToUV(repPx) + mv;
    float4 prevZ4    = SRV365.Gather(prevUV);
    uint4  prevPack4 = SRV366.Gather(prevUV); // (histLen4 << 8) | round(sqrt(shadow)*255)

    // [0x081c..0x09e4] 沿太阳光线垂直距离脱遮挡测试
    float3 P_cur = ReconstructWorldPos(repPx, zRep);
    float maxPerpDist = reprojTolScale * (isFoliageOrSpecial ? 48.0f : 8.0f) * abs(zRep) * s80 / fullHeight;
    float wSum = 0.0f, shadowSum = 0.0f, histSum = 0.0f;

    for (int k = 0; k < 4; ++k) {
        uint  hLen = (prevPack4[k] >> 8) & 0xF;
        float sh   = sqr(float(prevPack4[k] & 0xFF) * (1.0f / 255.0f)); // 0x3b808081
        float3 P_prev = ReconstructPrevWorldPos(prevCornerUV[k], prevZ4[k], CBV33.prevInvViewProj);
        float3 dP = P_cur - P_prev;
        float projAlongSun = dot(dP, sunNegDir);                         // s[84:86]
        float perpDistSq = max(0.0f, dot(dP, dP) - projAlongSun * projAlongSun); // |dP x L|^2
        float valid = (hLen > 0 && sqrt(perpDistSq) < maxPerpDist) ? 1.0f : 0.0f;
        float w = bilinearW[k] * valid;
        wSum += w; shadowSum += w * sh; histSum += w * float(hLen);
    }
    float histShadow = (wSum > 0.0f) ? (shadowSum / wSum) : 0.0f;
    float histLen    = (wSum > 0.0f) ? (histSum / wSum)   : 0.0f;

    // [0x0b40..0x0b80] 关键 ISA 实证：LeakPlug 变体的 maxHistory = 0 强制封堵！
    // 0b40: v_add_f32 v15, 1.0, histLen
    // 0b50: v_min_f32 v21, 0, v15        <-- 编译期常量 cMaxHistory = 0.0f!
    // 0b5c: v_max_f32 v10, 1.0, v21      <-- 恒为 1.0f
    // 0b64: v_rcp_f32 v10, v10           <-- alpha = 1.0f
    // 0b68: v_sub_f32 v12, 1.0, histShadow
    // 0b6c: v_fmac_f32 histShadow, alpha, v12  <-- histShadow = lerp(histShadow, 1.0, 1.0) = 1.0!
    // 0b7c: v_sqrt_f32 v14, histShadow   <-- sqrt(1.0) = 1.0 -> 255
    // 0b80: v_add_f32 v18, 0.5, v21      <-- round(0.0) = 0
    float clampedHist = min(0.0f, histLen + 1.0f);
    float alpha = rcp(max(1.0f, clampedHist));
    float outShadow = histShadow + alpha * (1.0f - histShadow);
    uint  packed = (min(15u, uint(clampedHist + 0.5f)) << 8) | uint(round(sqrt(outShadow) * 255.0f));
    UAV44[blockIdx * 2 + uint2(q & 1, q >> 1)] = packed;
}
```

> **工程剖析**：上述 `[0x0b40..0x0b80]`（以及 Q10 `[0x1230..0x1260]`、Q01 `[0x1918..0x194c]`、Q11 `[0x2004..0x2024]`）证明该变体通过统一模板编译，但在 `LeakPlug`（未追踪射线时的漏光安全封堵）排列中将 `cMaxHistory` 宏置为 `0` 且当前新样本常数为 `1.0`（全亮），编译器保留了整个重投影依赖链（或在无新射线输入时仅用此路径将历史重置为安全状态），最终向 `UAV 44` 写入 `(0 << 8) | 255` 并在 Shader #5 中可按标志位识别。

---

## 2. Shader #2：镜面反射 GGX BRDF 重要性空间复用滤波器（100% 逐条还原）

- **文件**：`sr_denoising_CS_SpatialFilter_Std_be0b86ce_Wrapped.asm`
- **规格**：Wave64 | 1,018 条指令 | 5,320 B (`0x0000..0x14c4`) | 0 B 常量池 | 3 回边循环 | 18 项资源
- **真实定位**：标准的 **ReSTIR / Stochastic Specular BRDF Spatial Reuse Denoiser** —— 并非简单的屏幕空间模糊，而是把邻域反射命中点重新连接回中心像素，按 `D_GGX * G2_Smith * (N·L) / (pi * sourcePDF)` 重算解析 BRDF 复用权重，并投影切空间椭圆到屏幕空间控制各向异性采样核！

### 2.1 资源绑定表

| 根目录 | 字节偏移 | 类型/寄存器 | 用途 |
|---|---:|---|---|
| `slot0 (s4)` | `0x2c0` | `SRV 90` (16B) | 当前曝光（`+0`）与逆曝光（`+4`） |
| `slot0 (s4)` | `0xac0` | `SRV 65` (Tex2D) | 1x1 自动曝光增益 |
| `slot0 (s4)` | `0xbc0 / 0xca0` | `SRV 59 / SRV 60` | 全分辨率 / 半分辨率深度纹理（按 `s74` 分支选择） |
| `slot0 (s4)` | `0x1020` | `CBV 17` | 渲染分辨率、逆分辨率、帧随机种子、最大采样数 `s0`、平面权重系数 `s78` |
| `slot1 (s5)` | `0x000` | `SRV 409` (Buffer) | 活跃反射 Tile 间接调度列表 |
| `slot1 (s5)` | `0x020` | `SRV 16` (Buffer) | 相机视锥基向量与深度线性化参数 |
| `slot1 (s5)` | `0x040` | `SRV 388` (Tex2D) | 射线命中距离 `hitDist`（R）与采样 `pdf`（G）（`dmask:0x3`） |
| `slot1 (s5)` | `0x060` | `SRV 394` (Tex2D) | 自定义 **32-bit 有符号共享指数向量（Signed RGBE）** |
| `slot1 (s5)` | `0x080` | `SRV 330` (Tex2D) | 打包反射射线状态：12+12 八面体法线 + bits `[25:24]` 2x2 子像素偏移 + bit `29` (`0x20000000`) 无效标志 |
| `slot1 (s5)` | `0x0a0` | `SRV 242` (Tex2D) | 反射分类掩码（`dmask:0x2`，`==0` 无反射，bit 2 `& 4` 表示镜面跳过路径） |
| `slot1 (s5)` | `0x0c0` | `SRV 410` (Tex2D) | G-Buffer 12+12 八面体法线 + 粗糙度（`dmask:0xf`） |
| `slot1 (s5)` | `0x0e0` | `SRV 331` (Tex2D) | 射线采样点线性深度 |
| `slot1 (s5)` | `0x100` | `SRV 387` (Tex2D) | 原始含噪镜面反射辐射度 RGB |
| `slot1 (s5)` | `0x120` | `UAV 31` (RWTexture2D) | 输出降噪后的全分辨率（2x2 散射写入）镜面反射 RGB |
| `slot1 (s5)` | `0x140` | `UAV 32` (RWTexture2D) | 输出半分辨率 `(signedHitDist, decodedVec.xyz)` |
| `slot1 (s5)` | `0x160` | `CBV 0` | `+0x160` 当前帧 `viewProj` 矩阵 |

### 2.2 逐阶段反编译伪代码

#### 阶段 A：Tile 间接寻址、分类剪枝与 Duff 切空间屏幕椭圆投影 `[0x0000..0x05dc]`

```hlsl
// [0x0000..0x0284] 活跃 Tile 寻址、半分辨率随机子像素挑选与 2x2 分类剪枝
uint packedTile = SRV409[gid.x];
uint2 px = UnpackTileCoord(packedTile, tid, isHalfRes); // s56 < s68 判定半分辨率
uint seed = LCG(px.x, px.y, CBV17.frameSeed);           // 0x19660d, 0x3c6ef35f, v_xad_u32
uint2 fullPx = isHalfRes ? (px * 2 + uint2(seed & 1, (seed >> 1) & 1)) : px;

uint4 classMask4 = SRV242.Gather(fullPx);               // 0x01e0..0x0260
if (AllZero(classMask4) || AllHaveBit(classMask4, 4)) return; // 全天空或全完美镜面跳过

// [0x0288..0x04cc] 加载 G-Buffer 法线、粗糙度并构建 Duff et al. 2017 正交切空间基 (T, B, N)
float3 N = DecodeOctNormal12x12(SRV410.Load(fullPx));
float rough = SRV410.Load(fullPx).w;
float alpha = max(0.001f, rough * rough);
float z = LinearizeDepth((s74 != 0) ? SRV60.Load(fullPx) : SRV59.Load(fullPx));
float3 P = ReconstructWorldPos(fullPx, z);
float3 V = normalize(-P);

// Duff 无分支正交基 [0x0440..0x04cc]
float sgn = (N.z >= 0.0f) ? 1.0f : -1.0f;
float a   = -1.0f / (sgn + N.z);
float b   = N.x * N.y * a;
float3 T  = float3(1.0f + sgn * N.x * N.x * a, sgn * b, -sgn * N.x);
float3 B  = float3(b, sgn + N.y * N.y * a, -N.y);

// [0x04d0..0x05dc] 将世界空间切向量 (P + T, P + B) 经 viewProj (CBV0+0x160) 投影为屏幕空间各向异性椭圆轴
float2 screenT = normalize(ProjectToScreen(P + T, CBV0.viewProj) - fullPx); // v26, v27
float2 screenB = normalize(ProjectToScreen(P + B, CBV0.viewProj) - fullPx); // v24, v25
```

#### 阶段 B：中心样本评估与 Shirley-Chiu 椭圆盘 GGX BRDF 空间复用主循环 `[0x05e0..0x10e8]`

```hlsl
// [0x05e0..0x0a48] 动态采样数、中心样本 Smith-GGX 可见性与 Reinhard-Karis 色调映射权重
int   numSamples = int(lerp(2.0f, float(CBV17.maxSamples), saturate(rough / CBV17.roughMax)));
float filterRad  = ComputeFilterRadius(rough, hitDistCenter, z);
float autoExp    = SRV65.Load(0).x * CBV17.karisScale; // s76

// 中心样本：hitDist, pdf, Smith G1 Ratio [0x0938..0x09e4]
float3 radSum = float3(0, 0, 0);
float  wTotal = 0.0f;
{
    float3 cRGB = SRV387.Load(px).rgb * SRV90.exposure;
    float  lum  = dot(cRGB, float3(0.2125f, 0.7154f, 0.0721f)); // 0x3e59999a, 0x3f372474, 0x3d93a92a
    float  karisW = rcp(1.0f + lum * autoExp);
    float  gVis   = (1.0f + Lambda_GGX(NdotV, alpha)) / (1.0f + Lambda_GGX(NdotV, alpha) + Lambda_GGX(NdotL_c, alpha));
    radSum = cRGB * (karisW * gVis);
    wTotal = gVis;
}

// [0x0a4c..0x1034] 主空间复用循环（s74 = 0 .. numSamples - 1）
for (int i = 0; i < numSamples; ++i) {
    // 2D 低差异序列：LCG (0x915f77f5, 0x3c6ef35f) + 硬件位反转 s_brev_b32 [0x0b38]
    float u1 = float(NextLCG(seed)) * exp2(-32.0f);
    float u2 = float(bitreverse(i + seed)) * exp2(-32.0f);

    // [0x0b70..0x0bd4] Shirley-Chiu 同心圆盘映射 (pi/4 = 0.7853982f, pi/2 = 1.570796f)
    float2 disk = ShirleyChiuConcentricDisk(u1 * 2.0f - 1.0f, u2 * 2.0f - 1.0f);
    int2 nbPx = int2(round(px + filterRad * (disk.x * screenT + disk.y * screenB)));
    if (OutOfBounds(nbPx)) continue;

    uint packedState = SRV330.Load(nbPx);
    if ((packedState & 0x20000000u) != 0u) continue; // 无效射线标志

    float2 hitPdf = SRV388.Load(nbPx).xy;
    float  nbZ    = SRV331.Load(nbPx).x;
    uint2  subOff = uint2((packedState >> 24) & 1, (packedState >> 25) & 1);
    float3 P_nb   = ReconstructWorldPos(nbPx * 2 + subOff, nbZ);

    // 关键防视差畸变钳制：将邻域命中点沿邻域反射向量钳制在 min(hitDist_nb, hitDist_center)
    float3 R_nb   = DecodeOctNormal12x12(packedState);
    float3 P_hit  = P_nb + min(hitPdf.x, hitDistCenter) * R_nb;
    float3 L      = normalize(P_hit - P);
    float3 H      = normalize(L + V);
    float  NdotL  = max(0.0f, dot(N, L));
    float  NdotH  = max(0.0f, dot(N, H));

    // [0x0e58..0x0f80] 精确 GGX BRDF / 源 PDF * 切平面高斯双边权重
    float planeDist = abs(dot(P_nb - P, N)) / max(z, 1e-4f);
    float wPlane    = exp(-CBV17.planeWeight * planeDist * planeDist); // s78
    float D_ggx     = (alpha * alpha) / (PI * sqr(NdotH * NdotH * (alpha * alpha - 1.0f) + 1.0f));
    float G2_smith  = G2_HeightCorrelated_GGX(NdotV, NdotL, alpha);
    float wBRDF     = (D_ggx * G2_smith * NdotL) / max(PI * hitPdf.y, 1e-6f);
    float w         = wBRDF * wPlane;

    float3 nbRGB  = SRV387.Load(nbPx).rgb * SRV90.exposure;
    float  nbLum  = dot(nbRGB, float3(0.2125f, 0.7154f, 0.0721f));
    float  nbKaris = rcp(1.0f + nbLum * autoExp);
    radSum += nbRGB * (nbKaris * w);
    wTotal += w;
}

// [0x1038..0x10e8] 归一化 + 逆 Karis 色调映射 + 逆曝光 + 1e-5f 下界防零
float3 finalRGB = InverseKaris(radSum / max(wTotal, 1e-6f), autoExp) * SRV90.invExposure;
finalRGB = max(finalRGB, (any(finalRGB > 0.0f) ? 1e-5f : 0.0f));
```

#### 阶段 C：命中距离 3x3 回退搜索与自定义有符号 RGBE 解码写出 `[0x10ec..0x14c4]`

在 `[0x11ec..0x126c]` 与 `[0x1304..0x1384]` 发现一种 **RAGE 9 特有的 32-bit Signed-RGBE 向量编码**（用于打包有符号次级法线或偏移向量到单 32-bit 纹素 `SRV 394`）：
- **低 27 位**：3 个通道各占 9 bit —— 每通道 `bit 0` 为符号位、`bits [8:1]` 为 8-bit 尾数；
- **高 5 位（`bits [31:27]`）**：无符号共享指数 `e`，偏置 `-24`，比例因子 `ldexp(1.0, e - 24)`。

```hlsl
// [0x10ec..0x1388] 若中心 hitDist == 10000.0f (天空/未命中)，遍历 3x3 邻域 (s40, s41 in [-1,1]) 查找最近有效命中
float outHitDist = hitDistCenter;
uint  rawVec32   = SRV394.Load(px);
if (outHitDist >= 10000.0f) {
    for (int dy = -1; dy <= 1; ++dy) {
        for (int dx = -1; dx <= 1; ++dx) {
            float d = SRV388.Load(px + int2(dx, dy)).x;
            if (d < 10000.0f) { outHitDist = d; rawVec32 = SRV394.Load(px + int2(dx, dy)); goto FOUND; }
        }
    }
}
FOUND:
float3 decodedVec = UnpackSignedRGBE_9_9_9_5(rawVec32); // 9b/ch (1 sign + 8 mant), 5b exp bias -24

// [0x138c..0x14c4] 按 2x2 分类掩码条件散射写回全分辨率 UAV 31，并写半分辨率 UAV 32
for (int k = 0; k < 4; ++k) {
    if (classMask4[k] != 0 && (classMask4[k] & 4) == 0)
        UAV31[px * 2 + QuadOffset(k)] = finalRGB;
}
UAV32[px] = float4(signedHitDist, decodedVec);
```

---

## 3. Shader #3：水面反射第一阶段时域解析（100% 逐条还原）

- **文件**：`sr_denoising_CS_TemporalResolve1_Water_68979fba_Wrapped.asm`
- **规格**：Wave64 | 1,065 条指令 | 6,056 B (`0x0000..0x17a0`) | **32 B 常量池** | 2 回边循环 | 20 项资源
- **核心亮点**：(1) **LDS 8x8 共享 tile 预加载**（消除 3x3 滤波的重复纹理读）；(2) **IEEE FP16 混合精度（`v_fma_mix_f32` + `0x4500 = 5.0h`）空间双边矩计算**；(3) **虚像反射点重投影 + 16x16 水面位图（`SRV 392`）四角落校验**；(4) **无分支软件 `R9G9B9E5` 共享指数编码器**。

### 3.1 逐阶段反编译伪代码

```hlsl
// [0x0000..0x01b8] 16x16 活跃水面 Tile 拆分为 4 个 8x8 子块 (Wave64 每线程 1 像素)
uint tileInfo = SRV409[gid.x >> 2];
uint subTile  = gid.x & 3;
uint2 tileOrigin = UnpackTile(tileInfo) * 16 + uint2((subTile & 1) * 8, (subTile >> 1) * 8);
uint2 px = tileOrigin + uint2(tid & 7, tid >> 3);

// [0x01bc..0x0388] Loop 1: LDS 8x8 共享缓存预加载 (Offset 0: f16x2 全分坐标, Offset 256+: 12B YCoCg)
// 每步 stride += 64，覆盖 8x8 及其 1 圈边界所需半分辨率输入
for (uint idx = tid; idx < totalLDSCount; idx += 64) {
    uint2 halfCoord = LDSIndexToHalfCoord(idx);
    uint  state     = SRV330.Load(halfCoord);
    float2 fullPos  = float2(halfCoord * 2 + uint2((state >> 24) & 1, (state >> 25) & 1));
    float3 rgb      = SRV387.Load(halfCoord).rgb * SRV90.exposure;
    float  karisW   = rcp(1.0f + Luminance709(rgb) * autoExp * CBV17.karisScale);
    float3 ycocg    = RGB_to_YCoCg(rgb * karisW); // Y=0.25(R+B)+0.5G, Co=0.5(R-B), Cg=0.5G-0.25(R+B)
    lds_coord_f16x2[idx] = f16x2(fullPos);        // ds_write_b32 offset:0
    lds_ycocg[idx]       = ycocg;                 // ds_write2_b32 / ds_write_b32 offset:256+
}
GroupMemoryBarrierWithGroupSync(); // s_barrier

// [0x038c..0x0498] 天空深度早退：直接向 UAV 31 (R9G9B9E5) 或 UAV 36 (FP16) 写 0
float zWater = SRV_WaterDepth.Load(px);
if (zWater == 0.0f) { WriteBlackAndReturn(px); }

// [0x04a0..0x0698] 2x2 Gather 最小有效 hitDist 构建虚像反射距离 + 随机追踪掩码
float4 hitDist4 = SRV388.Gather(px);
uint4  state4   = SRV330.Gather(px);
float  minHit   = MinValidHitDist4(hitDist4, state4);
float  virtDist = zWater + minHit;                // 虚像反射点沿视线的总距离 v1
bool   isTraced = MatchesStochasticTraceSubpixel(px, CBV17.frameSeed); // LCG 0x19660d / 0x3c6ef35f
float3 centerYCoCg = isTraced ? ReadCenterFromLDS(tid) : float3(0, 0, 0);

// [0x0698..0x0d44] Loop 2 (s7 = -1..1, 内层 3-Tap 展开): FP16 空间加权 3x3 YCoCg 一阶/二阶矩
float3 N_cur = DecodeOctNormal(SRV_WaterNormal.Load(px));
float  R_cur = float(SRV_WaterNormal.Load(px).w & 63) / 63.0f + CBV17.roughBias;
float3 M1 = 0, M2 = 0; float wSum = 0;
for (int dy = -1; dy <= 1; ++dy) { // [0x0820..0x0d40] 内层 dx=-1,0,+1 完全展开
    for (int dx = -1; dx <= 1; ++dx) {
        float2 nbPos = float2(lds_coord_f16x2[ldsIdx(dx, dy)]);
        float2 dpx   = nbPos - float2(px);
        // 关键 FP16 优化：0x4500 = 5.0h, w = rcp_f16(1.0h + 5.0h * (dx^2 + dy^2))
        float16_t w = rcp(float16_t(1.0) + float16_t(5.0) * dot(f16x2(dpx), f16x2(dpx)));
        float3 c = lds_ycocg[ldsIdx(dx, dy)];
        M1 = fma_mix(float(w), c, M1);
        M2 = fma_mix(float(w), c * c, M2);
        wSum += float(w);
    }
}
float3 meanYCoCg  = M1 / wSum;
float3 sigmaYCoCg = sqrt(max(0.0f, M2 / wSum - meanYCoCg * meanYCoCg));

// [0x0d44..0x1234] 虚像点重投影 (CBV0+0x1a0 prevViewProj) + 16x16 水面位图与法线/粗糙度置信度
float3 P_virt   = ReconstructWorldRay(px) * virtDist;
float2 prevUV   = ProjectToUV(P_virt, CBV0.prevViewProj);
float4 biW      = ComputeBilinearWeights(prevUV);
// 检验 4 个双线性角点在 SRV 392（每 uint32 编码 8x4 水面像素掩码位图）中的有效位
uint4  waterBit = TestWaterMaskBitfield4(SRV392, prevUV);
biW *= float4(waterBit);
float  biSum = dot(biW, float4(1, 1, 1, 1));

float3 N_prev = DecodeOctNormal(SRV411.Load(round(prevUV * res)));
float  R_prev = DecodeRough6(SRV411.Load(round(prevUV * res)));
float  confN  = saturate(100.0f * (dot(N_cur, N_prev) - 0.99f));
float  confR  = saturate(-50.0f * (abs(R_cur - R_prev) - 0.02f));
float  conf   = confN * confR; // v26

// [0x1238..0x146c] 3x Gather 读取历史 RGB (SRV 393)，跳过全黑角点，曝光/Karis 转换至 YCoCg
float3 histRGB = WeightedGatherNonZeroRGB(SRV393, prevUV, biW / max(biSum, 1e-6f)) * SRV91.prevExposure;
float3 histYCoCg = RGB_to_YCoCg(histRGB * rcp(1.0f + Luminance709(histRGB) * autoExp * CBV17.karisScale));

// [0x1470..0x15d0] 置信度自适应混合权重 + 速度加权方差钳制松弛
float baseMaxAlpha = 1.0f - rcp(min(float(s5), float(1u << (s5 - 1))));
float lumConf = saturate(1.0f - (abs(histYCoCg.x - meanYCoCg.x) - (1.0f + conf) * sigmaYCoCg.x)
                                / max((1.0f + conf) * sigmaYCoCg.x, 1e-5f));
float alpha = max(isTraced ? 0.25f : 0.98f, baseMaxAlpha * lumConf);

float3 clampedHist = clamp(histYCoCg, meanYCoCg - s0 * sigmaYCoCg, meanYCoCg + s0 * sigmaYCoCg);
float  stillWeight = saturate(1.0f - 50.0f * length(prevUV - curUV)) * lumConf;
float3 finalHist   = lerp(clampedHist, histYCoCg, stillWeight); // 静止区域松弛钳制抑制闪烁
float3 resolvedYCoCg = lerp(isTraced ? centerYCoCg : meanYCoCg, finalHist, alpha);

// [0x15d0..0x17a0] YCoCg->RGB + 逆 Karis + 逆曝光 + 无分支软件 R9G9B9E5 编码写出
float3 outRGB = InverseKaris(YCoCg_to_RGB(resolvedYCoCg), autoExp) * SRV90.invExposure;
if (useR9G9B9E5) UAV31[px] = EncodeR9G9B9E5_Software(outRGB); // clamp[0,65408], max(2^-16), +0x07804000, +0x10000000
else             UAV36[px] = half4(outRGB, 1.0h);
```

---

## 4. Shader #4：打包阴影掩码双模 8-Tap 泊松盘/高斯降噪（100% 逐条还原）

- **文件**：`shadowmask_CS_DenoiseShadowMaskPoissonDiscPacked_e4fc30f2_Wrapped.asm`
- **规格**：Wave64 | 1,759 条指令 | 9,252 B (`0x0000..0x23cc`) | **64 B 常量池** | 0 回边循环 | 15 项资源
- **上下游契约**：直接消费 **Shader #6** 追加到 `UAV 48` 的 12 字节动态阴影页工作队列、读取 Tile 间接页表 `SRV 370` 与 8x8 动态图集 `SRV 369`，将降噪后的 8-bit 阴影写回 `UAV 44`。

### 4.1 8-Bit 阴影纹素与动态页表格式

- **页表值 `val = SRV370[tileXY]`**：
  - `val < 256`：常量 Tile（无需图集显存，阴影值为 `val / 255.0` 或 4-bit 模式 `val / 15.0`）；
  - `val >= 256`：动态图集页号 `pageIdx = val - 256`，映射到图集 2D 坐标 `((pageIdx % cols) * pageStride + localX, (pageIdx / cols) * 8 + localY)`。
- **动态图集 8-bit 纹素格式（`SRV 369` / `UAV 44`）**：
  - `bits [5:0]`：6-bit 感知编码阴影 `u6 = round(sqrt(shadow) * 63)`，解码为 `sqr(u6 * 0.01587302f)`；
  - `bits [7:6]`：2-bit 采样历史/置信计数 `count ∈ {0, 1, 2, 3}`。

### 4.2 精确 8-Tap 双模核参数表（实测核对全部浮点立即数）

每个 Tap 在 ISA 中同时携带两套偏移与权重，由条件 `(baseRadius > 3.0f || count == 0)` 动态切换：
- **模式 A（旋转 8-Tap 泊松盘）**：偏移向量按每像素 3x3 蓝噪抖动角 $\theta$ 旋转后乘各向异性半径 `(rx, ry)`；所有 8 个 Tap 严格满足 `w_A + zTolScale = 1.1`（即近核权重高、深度容差紧；远核权重低、深度容差宽）！
- **模式 B（固定 8-Tap 轴向/对角高斯核）**：在 `baseRadius <= 3.0f && count > 0` 时退化为固定整数步长十字+对角核，采用**可分离高斯指数权重** $\max(0, c - 2^{-1.082021 r^2}) = \max(0, c - e^{-0.75 r^2})$，其中常数 `0xbf8a7fac = -1.082021f = -0.75 / ln(2)`，截断基准 `0x3d4bed88 = 0.04978707f = e^{-3.0}`（轴向距离 2），`0x3ef1da08 = 0.4723666f = e^{-0.75}`（对角距离 1）。

| Tap | PC 区间 | 模式 A：泊松盘坐标 `(px, py)` | 模式 A 权重 `w_A` | 深度容差系数 `zTolScale = 1.1 - w_A` | 模式 B：固定偏移 `(dx, dy)` | 模式 B 高斯截断基准 `c` |
|---:|---|---|---:|---:|---|---:|
| 0 | `[0x0684..0x09e4]` | `(+0.313111, +0.1013445)` | `0.7708964` | `0.3291036` | `(-2, 0)` | `1.0 / 0.04978707` ($e^{-3}$) |
| 1 | `[0x09e8..0x0d48]` | `(-0.6039432, +0.04987056)` | `0.4940013` | `0.6059988` | `(+2, 0)` | `0.04978707` ($e^{-3}$) |
| 2 | `[0x0d4c..0x10ac]` | `(+0.8396389, +0.5264143)` | `0.1089877` | `0.9910123` | `(0, -2)` | `1.0 / 0.04978707` ($e^{-3}$) |
| 3 | `[0x10b0..0x1410]` | `(+0.4471256, +0.8756673)` | `0.1167836` | `0.9832164` | `(0, +2)` | `1.0 / 0.04978707` ($e^{-3}$) |
| 4 | `[0x1414..0x1778]` | `(-0.02762224, +0.7964371)` | `0.3030840` | `0.7969160` | `(-1, -1)` | `0.4723666` ($e^{-0.75}$) |
| 5 | `[0x177c..0x1ae4]` | `(-0.4681285, +0.5690078)` | `0.3631729` | `0.7368271` | `(+1, +1)` | `0.4723666` ($e^{-0.75}$) |
| 6 | `[0x1ae8..0x1e4c]` | `(-0.5475724, +0.8035190)` | `0.1276429` | `0.9723572` | `(+1, -1)` | `0.4723666` ($e^{-0.75}$) |
| 7 | `[0x1e50..0x2190]` | `(+0.05009294, +0.5373612)` | `0.5603091` | `0.5396910` | `(-1, +1)` | `0.4723666` ($e^{-0.75}$) |

### 4.3 完整反编译伪代码

```hlsl
// [0x0000..0x02a0] Wave64 = 8x8 Tile 工作项解析与中心纹素加载
uint2 local = uint2(tid & 7, tid >> 3);
uint3 workItem = UAV48.Load3(gid.x * 12); // stride = 12B
uint2 atlasTile = uint2(bfe(workItem.x, 0, 14), bfe(workItem.x, 14, 10));
uint2 screenTile = uint2(workItem.y & 0xFFFF, workItem.y >> 16);
uint2 screenPx = screenTile * 8 + local;

uint  indVal = SRV370.Load(atlasTile);
float centerShadow; uint count;
if (indVal < 256) {
    centerShadow = DecodeConstantTile(indVal); count = 3;
} else {
    uint  raw8 = LoadAtlasTexel(SRV369, indVal - 256, local);
    centerShadow = sqr(float(raw8 & 63) * 0.01587302f); // 1/63
    count = (raw8 >> 6) & 3;
}
// 同时检查辅通道掩码 SRV365 bit2 与 SRV377 < 256 决定有效滤波半径 baseRadius

// [0x02a4..0x036c] 3x3 模抖动旋转角（0x18476352 4-bit LUT: [2,5,3,6,7,4,8,1,9] * 0.1f）
uint ditherIdx = (screenPx.x % 3) + (screenPx.y % 3) * 3;
float jitter   = float((0x18476352u >> (ditherIdx * 4)) & 0xF) * 0.1f; // 映射到 [0.0556..1.0556]
float theta    = jitter * TWO_PI;
float2 rotCS   = float2(cos(theta), sin(theta));

// [0x0370..0x05c4] G-Buffer 八面体法线 + 4 阶 Horner acos 多项式计算切平面各向异性半径
float3 N = DecodeOctNormal(SRV116.Load(screenPx));
// 与相机双切向量 (CBV0+0x80) 点积，按近似 acos(|d|) = sqrt(1-|d|)*(1.570729 - 0.2121144x + 0.074261x^2 - 0.0187293x^3)
float angX = FastAcosHorner4(abs(dot(N, CBV0.camTangentX)));
float angY = FastAcosHorner4(abs(dot(N, CBV0.camTangentY)));
float2 anisoRadius = baseRadius * (0.25f + 0.75f * (2.0f / PI) * float2(angX, angY)); // v20, v19

// [0x05c8..0x0664] 零半径快路径：直接写 LDS (f16(shadow), f16(z)) 与输出 UAV 44
if (baseRadius == 0.0f) { WriteBypassAndReturn(centerShadow, zCenter, count); }

// [0x066c..0x2190] 8-Tap 完全展开双模双边滤波（跨 8x8 Tile 边界自动重载页表）
bool usePoisson = (baseRadius > 3.0f || count == 0);
float zTolBase  = 0.000625f * max(anisoRadius.x, anisoRadius.y); // 0x3a23d70a
float shSum = centerShadow, wSum = 1.0f;

for (int t = 0; t < 8; ++t) { // 编译期完全展开
    int2 offPx = usePoisson
        ? int2(round(Rotate2D(POISSON_POS[t], rotCS) * anisoRadius))
        : GAUSS_OFF[t];
    float wSpatial = usePoisson ? POISSON_W[t] : EvalSeparableGaussWeight(t, offPx, anisoRadius);
    float zTol     = zTolBase * (usePoisson ? (1.1f - POISSON_W[t]) : 1.0f);

    // 跨 Tile 寻址：自动按 floor_div8 / mod8 解析相邻 Tile 页号并读 SRV369
    int2  nbLocal  = int2(local) + offPx;
    int2  tileStep = nbLocal >> 3; // 算术右移
    uint2 nbInTile = uint2(nbLocal & 7);
    float nbShadow = SampleAtlasCrossTile(SRV370, SRV369, atlasTile + tileStep, nbInTile);
    float nbZ      = LoadLinearDepth(screenPx + offPx);

    if (abs(1.0f - zCenter / nbZ) < zTol) {
        shSum += wSpatial * nbShadow;
        wSum  += wSpatial;
    }
}
float filteredShadow = shSum / wSum;

// [0x2194..0x23cc] 超大半径 (baseRadius > 10.0f && count == 0) Wave64 跨通道瀑布二次平滑
// 使用 64B 常量池同款步长 2 的 8 邻域偏移 (-2,0)..(+2,-2)，通过 v_readfirstlane / v_readlane 归约 9 点均值
if (baseRadius > 10.0f && count == 0) {
    float waveSum = filteredShadow;
    float waveCnt = 1.0f;
    // [0x2220..0x23c0] 8 次 Wave64 跨通道读邻域（受 8x8 Tile 内边界约束与深度双边检验）
    for (int k = 0; k < 8; ++k) {
        int2 nb = int2(local) + STRIDE2_OFFSETS[k];
        if (all(nb >= 0) && all(nb < 8)) {
            uint nbLane = nb.y * 8 + nb.x;
            float nbVal = WaveReadLane(filteredShadow, nbLane); // v_readfirstlane + v_readlane 瀑布
            float nbZ   = WaveReadLane(zCenter, nbLane);
            if (abs(1.0f - zCenter / nbZ) < zTolWave) { waveSum += nbVal; waveCnt += 1.0f; }
        }
    }
    filteredShadow = waveSum / waveCnt;
}

uint outByte = (min(3u, count) << 6) | uint(round(sqrt(saturate(filteredShadow)) * 63.0f));
UAV44[WriteAtlasCoord(indVal - 256, local)] = outByte;
```

---

## 5. Shader #5：延迟分块级联阴影接收与混合内核（32.3 KB 深度剖析）

- **文件**：`cascadeshadows_rendering_CS_ShadowRenderTiledCascades_9945271c_Wrapped.asm`
- **规格**：Wave64 | 5,814 条指令 | 32,348 B (`0x0000..0x7e58`) | 0 B 常量池 | **0 个回边循环（全流水线完全展开）** | 50 项资源
- **结构纠偏**：此核**不是**计算光栅化器，而是整个主方向光（太阳/月亮）的 **Deferred Tiled Shadow Receiver**，一次 Pass 内完成 G-Buffer 法线重建 -> 体积云深阴影 -> 4 级 CSM 选择与 12-Tap 环面积 PCSS -> 彩色半透明阴影 -> **Shader #1 远距 RT 阴影双边融合** -> 6/32 步指数步长屏幕空间接触阴影 -> Tile 半影标志位输出。

### 5.1 82.0% 代码重复率根因：双 14 KB 材质分支克隆架构

Python 16-insn n-gram 与 4-gram Jaccard 相似度剖析揭示了此 32 KB 巨核的精确内部结构：

| 区域 | PC 区间 | 指令数 | 字节大小 | 职责说明 |
|---|---|---:|---:|---|
| 序言 + G-Buffer + 32 项材质 LUT | `[0x0000..0x0ff8]` | 802 | 4,088 B | 间接 16x16 Tile 寻址、全 G-Buffer 解包、深度导数几何法线混合、32 项材质标志 LUT（`0x03c8..0x05d4`） |
| **克隆判定分支** | `[0x0ff8..0x1008]` | 4 | 16 B | 判断 `(materialFlags & 0x490) == 0` 分别路由至两份平行阴影管线 |
| **Half 1：标准不透明路径** | `[0x1008..0x46dc]` | 2,496 | 14,036 B | 执行背面提前剔除 `dot(N, -L) + 0.01f <= 0`（`0x1058` 跳出），随后运行完整 CSM+PCSS+RT+接触阴影 |
| **Half 2：次表面/植被/发丝路径** | `[0x46dc..0x7d60]` | 2,480 | 13,956 B | 绕过背面剔除（允许背光面接收透射/次表面阴影），与 Half 1 的 **4-gram Jaccard 相似度高达 94.1%** |
| 尾声 + Tile 元信息写出 | `[0x7d60..0x7e58]` | 32 | 248 B | 写出 `UAV 30` (`sqrt(shadow)`)、`UAV 31` (彩色阴影 RGB) 与 `UAV 17` (Tile 半影标志位 `bit 14`) |

### 5.2 核心数学阶段逐条反编译（以 Half 1 `[0x1008..0x46dc]` 为基准，Half 2 同构）

#### 阶段 A：Tile 解包、材质 LUT、体积云深阴影与 4 级级联抖动选择 `[0x0000..0x1af0]`

```hlsl
// [0x0000..0x0124] 间接 16x16 Tile 列表寻址
uint packedTile = TileList[gid.x];
uint2 tileOrigin = uint2(bfe(packedTile, 0, 8) << 4, bfe(packedTile, 8, 8) << 4);
uint  tileFlags  = bfe(packedTile, 16, 16);

// [0x0128..0x0fc8] G-Buffer 解包 + 32 项材质着色模型标志表 (0x03c8..0x05d4)
// 结合地形/贴花/植被法线与深度差分几何法线得到阴影接收法线 N_shadow
uint matFlags = MaterialFlagLUT32[gbufShadingModel]; // 0x03c8..0x05d4
bool isOpaqueStandard = ((matFlags & 0x490u) == 0u); // 0x0ff8

// [0x1008..0x105c] Half 1 独有的背面剔除
if (isOpaqueStandard && (dot(N_shadow, sunNegDir) + 0.01f <= 0.0f)) {
    shadow = 0.0f; goto WRITE_OUT; // 0x1058
}

// [0x1104..0x1238] 体积云深阴影图（Deep Cloud Shadow Map, image_sample_l RGB）
float3 cloudDeep = CloudDeepShadowMap.SampleLevel(cloudUV, 0).rgb;
float  cloudAttn = exp2(-clamp(cloudDeep.r * worldZ - cloudDeep.g, 0.0f, cloudDeep.b)); // 实际为 exp(-clamp*ln2)

// [0x1238..0x1668] 64x64xN 蓝噪 (+ 0.618034*(frame&63) 黄金比例时域旋转) + 4 级联抖动过渡
float blueNoise = fract(BlueNoiseTex.Load(uint3(px & 63, slice)) + 0.618034f * float(frame & 63));
int   cascadeIdx = SelectCascadeWithDitheredOverlap(worldPos, blueNoise); // 0..3，可选检测 Cascade-0 像素掩码

// [0x17fc..0x1af0] 双层天气/大尺度云影贴图衰减混合
float weatherShadow = BlendDualCloudMaps(worldPos);
```

#### 阶段 B：12-Tap 螺旋 PCSS 遮挡搜索 + 解析环面积积分 + 彩色阴影 `[0x1c14..0x259c]`

在 `[0x2364..0x2540]` 中发现了 RAGE 9 极具特色的**解析同心圆环面积积分 PCSS 算法**：它先做可选的 Min/Max Hi-Z 级联快退与 3-Tap 旋转 PCF 预测试（`image_sample_c_lz` x 3），仅当像素处于半影边界时才展开 12 个螺旋 Tap（半径 $r_0 = 0.03125 \dots r_{12} = 1.06315$），并用每个环形区域的精确累积圆盘面积 $r_k^2$ 与当前半影半径平方 $R_{\text{penumbra}}^2$ 求交集作为环权重 $\Delta A_k = \text{saturate}(\min(r_{k+1}^2, R_{\text{penumbra}}^2) - r_k^2)$！

```hlsl
// [0x1c14..0x1d64] Hi-Z Min/Max 级联早退 + 3-Tap 旋转 PCF 预探测 (全黑或全亮跳过重型 PCSS)
float3 pcf3 = Sample3TapRotatedPCF(csmUV, rotCS);
if (all(pcf3 == 0.0f) || all(pcf3 == 1.0f)) { shadow = pcf3.x; goto AFTER_PCSS; }
waveHasPenumbra = true; // 后续 s_bcnt1 置位 Tile 元信息 bit 14

// [0x1d68..0x2368] 12-Tap 螺旋遮挡深度搜索 + 接收器比较采样 (r_k 从 0.0442 递增至 1.0631)
// [0x2364..0x2540] 精确环面积权重累加（表项均为精确的 r_k^2 平方常量）
static const float RING_R2[13] = {
    0.0009765625f, // (1/32)^2        = 0.03125^2  (0x3a800000)
    0.0019531250f, // (sqrt(2)/32)^2  = 0.04419^2  (0x3affffff)
    0.0090422460f, // 0.09509^2                    (0x3c1425ee)
    0.0248119200f, // 0.15752^2                    (0x3ccb425e)
    0.0527343800f, // 0.22964^2                    (0x3d580000)
    0.0962818300f, // 0.31029^2                    (0x3dc52f69)
    0.1589265000f, // 0.39866^2                    (0x3e22bda2)
    0.2441406000f, // 0.49411^2                    (0x3e79ffff)
    0.3553964000f, // 0.59615^2                    (0x3eb5f683)
    0.4961661000f, // 0.70439^2                    (0x3efe097c)
    0.6699219000f, // 0.81849^2                    (0x3f2b8001)
    0.8801359000f, // 0.93816^2                    (0x3f615096)
    1.1302800000f  // 1.06315^2                    (0x3f90ad07)
};
float R_pen = max(0.03125f, saturate(blockerDist * penumbraScale)); // 0x2370..0x2378
float R_pen2 = R_pen * R_pen;                                       // 0x2380
float areaNum = tapVis[0] * RING_R2[0], areaDen = RING_R2[0];
for (int k = 0; k < 12; ++k) { // 完全展开 [0x2390..0x2510]
    float dArea = saturate(min(RING_R2[k + 1], R_pen2) - RING_R2[k]);
    areaNum += dArea * tapVis[k + 1];
    areaDen += dArea;
}
float x = areaNum / areaDen;
// [0x2528..0x2540] 按半影宽度在 x^2 与三次 Hermite smoothstep x^2*(3-2x) 之间平滑插值
float smoothBlend = saturate(3.0f * R_pen) * softFactor; // 0x2384, 0x239c
float x2 = x * x;
shadow = x2 + smoothBlend * (x2 * (3.0f - 2.0f * x) - x2);

// [0x2554..0x259c] 彩色半透明阴影贴图采样 (image_sample_lz RGB)
float3 coloredShadow = ColoredTranslucentShadowMap.SampleLevel(csmUV, 0).rgb;
```

#### 阶段 C：消费 Shader #1 远距 RT 阴影 + 6/32 步指数屏幕空间接触阴影 + 写出 `[0x26cc..0x7e58]`

```hlsl
// [0x26cc..0x2a88] 直接消费 Shader #1 输出 (半分辨率打包 RT 阴影)：4-Tap 旋转双边上采样
// 解码格式：bits[7:0] = round(sqrt(rtShadow)*255), bit 13 = 无效/漏光标志位
float rtSum = 0.0f, rtW = 0.0f;
for (int i = 0; i < 4; ++i) {
    uint  packed = RTDistantShadowTex.Load(halfBase + ROT_TAP4[i]);
    float nbZ    = HalfResDepthTex.Load(halfBase + ROT_TAP4[i]);
    if (((packed & (1u << 13)) == 0u) && (abs(1.0f - zCur / nbZ) < 0.075f)) {
        float rtSh = sqr(float(packed & 0xFF) * (1.0f / 255.0f));
        rtSum += rtSh * biWeight[i]; rtW += biWeight[i];
    }
}
if (rtW > 0.0f) shadow = BlendCascadeAndRTDistantShadow(shadow, rtSum / rtW, distFade);

// [0x2ab8..0x4674] 完全展开的指数步长屏幕空间接触阴影步进（通过 s[6:7] Bindless Heap 访问深度）
// 常规模式展开 6 步或 32 步（几何步长倍率 1.15f 或 1.25f）
// [0x3f70] Wave 级 s_bcnt1 投票检测深度负号（发丝/植被薄片标记），命中则触发扩展高精步进 [0x3f78..0x4674]
shadow *= ScreenSpaceContactShadow_ExpMarch(worldPos, sunNegDir, blueNoise, bindlessDepthHandle);

// [0x7d60..0x7e58] 最终写出与 Tile 半影元数据回标
UAV30[px] = sqrt(saturate(shadow * cloudAttn * weatherShadow)); // 感知编码 sqrt(shadow)
UAV31[px] = coloredShadow;
if (WaveActiveAnyTrue(waveHasPenumbra)) { // s_bcnt1
    TileMetaBuffer[gid.x] |= (1u << 14);  // UAV 17 (0x780), s_bitset1_b32 s4, 14
}
```

---

## 6. Shader #6：棋盘格多光源阴影掩码 + 发丝屏幕空间自阴影 + 动态页表分配（33.1 KB 深度剖析）

- **文件**：`shadowmask_CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace_5e982407_Wrapped.asm`
- **规格**：Wave32 | 5,756 条指令 | 33,092 B (`0x0000..0x814c`) | 0 B 常量池 | **6 个回边循环** | 36 项资源
- **真实定位**：GTA VI 局部光源（Point / Spot / Capsule / Area）统一阴影掩码生成核 —— 每 Wave32 组织为 **4x8 线程覆盖 8x8 像素的棋盘格奇偶半数像素**（`x = 2*tx + ((frame + y) & 1)`），对簇化局部光依次执行 8-Tap 环面积聚光/全向立方体阵列 PCSS 与 **双抖动 6 步发丝感知屏幕空间步进阴影**，再用 **Wave32 DPP 方差归约** 实现“常量 Tile 零显存、过渡 Tile 原子分配 8x8 图集页并入队交由 Shader #4 降噪”的动态稀疏页表架构！

### 6.1 全部 6 个回边循环精确图谱

| 循环 ID | 精确 PC 区间 | 循环字节 | 控制流语义 |
|---|---|---:|---|
| `L01` | `[0x015f0..0x01640]` | 84 B | 局部光视锥裁剪平面（Frustum Clipping Planes）测试循环 |
| `L02` | `[0x016e8..0x017b0]` | 204 B | 局部光背面/法线朝向裁剪平面测试循环 |
| `L03` | `[0x014a8..0x05944]` | 17,568 B | 3D 光照簇内活跃光源位图（`s_ff1_i32_b32`）主循环（8-bit 棋盘格写回路径回边） |
| `L04` | `[0x014a8..0x05d68]` | 18,628 B | 同上活跃光源主循环（4-bit `ds_bpermute` 双像素打包写回路径回边） |
| `L05` | `[0x02000..0x08134]` | 24,888 B | 全向 Cube-Array（`v_cubeid/cubema/cubesc/cubetc`）独立 8-Tap 环面积 PCSS 分支回跳主循环 |
| `L06` | `[0x01460..0x0813c]` | 27,872 B | 最外层 3D 簇化光照网格桶（`SRV 85`, `SQ_RSRC_IMG_3D`）遍历循环 |

### 6.2 核心算法逐段反编译伪代码

#### 阶段 A：Wave32 棋盘格映射、DPP 四邻深度采集与簇化局部光筛选 `[0x0000..0x17b0]`

```hlsl
// [0x0000..0x0128] 8x8 Tile 棋盘格映射（Wave32 仅 32 线程，按帧奇偶交错采样半数像素）
uint2 tileXY = GetTileCoord(gid);
if ((SRV87.Load(tileXY) & (1u << 6)) == 0u) return; // Tile 无局部光早退
uint tx = tid & 3, ty = tid >> 2;                   // 4x8 棋盘格线程排布
uint2 px = tileXY * 8 + uint2(tx * 2 + ((frame + ty) & 1), ty);

// [0x012c..0x145c] G-Buffer 解包、32 项材质 LUT 与 DPP quad_perm 2x2 深度交换 [0x10bc..0x10cc]
float zCur = LoadLinearDepth(px);
float zQuadH = QuadSwapX(zCur); // v_mov_b32_dpp quad_perm:[1,0,3,2]
float zQuadV = QuadSwapY(zCur); // v_mov_b32_dpp quad_perm:[2,3,0,1]

// [0x1460..0x17b0] L06 外层 3D 光照簇 (SRV 85) + L03/L04 活跃光位图 (s_ff1_i32_b32)
// 加载 512B 局部光结构体 (SRV 47, s0+0x360)，运行 L01/L02 裁剪平面循环，评估 4 种光源衰减：
//   type 0 = Point, type 1 = Spot, type 2 = Capsule, type 3 = Area
```

#### 阶段 B：Bindless 8-Tap 环面积局部光 PCSS（Spot + 全向 Cube-Array）`[0x1e50..0x2000]`, `[0x3df0..0x4898]`, `[0x5d70..0x8134]`

与 Shader #5 的 12-Tap 太阳光 PCSS 师出同源，Shader #6 对局部聚光灯（`[0x3df0..0x4898]`）与全向立方体阵列点光源（`[0x5d70..0x8134]`，`v_cubeid_f32` / `v_cubema_f32` / `v_cubesc_f32` / `v_cubetc_f32`）均通过 `s[6:7]` Bindless 堆采样阴影图，并采用 **8-Tap 解析环面积 PCSS**：
- 半径序列从 `0.03515625` 递增至 `1.128906`；
- 对应的精确累积面积平方表 $r_k^2$ 范围为 `0.001236 .. 1.274429`。

#### 阶段 C：发丝感知双抖动 6 步屏幕空间阴影步进（IGN + 负深度发丝标记）`[0x4898..0x5360]`

这是此 Shader 中名字里 `SampleHairScreenSpace` 的精确 ISA 落地：它在屏幕空间中为当前棋盘格像素**沿两个互成黄金比例共轭相位的抖动偏移**发射 2 条 6 步几何递增射线（共展开 **12 次 `image_sample_lz`**），并利用 Wave 投票在标准深度与**包含发丝微几何的专用深度缓冲**之间无缝切换！

```hlsl
// [0x4898..0x4c98] Jorge Jimenez 交错梯度噪声 (IGN) + 黄金比例双射线相位
float2 jitterCoord = float2(px) + 5.588238f * float(frame & 63);
float  ign1 = fract(52.98292f * fract(0.06711056f * jitterCoord.x + 0.00583715f * jitterCoord.y));
float  ign2 = fract(ign1 + 0.618034f); // 第二条棋盘格伴随射线的黄金共轭抖动

// [0x4c9c..0x4d34] Wave 投票动态选择 Bindless 深度缓冲句柄 (s[6:7] 堆)
//   s66 = 标准不透明场景深度；s67 = 含发丝深度缓冲 (Hair-Inclusive Depth Buffer)
uint depthHandle = WaveActiveAnyTrue(pixelNeedsHairSS) ? s67 : s66;

// [0x4d34..0x5360] 展开 6 步几何级数 x 2 射线 = 12 次 image_sample_lz
// 精确步长比例数组（公比精确为 1.3x）：
static const float HAIR_STEP_T[6] = {
    0.03125000f, // t0
    0.04062500f, // t0 * 1.3
    0.05281250f, // t0 * 1.3^2
    0.06865625f, // t0 * 1.3^3
    0.08925313f, // t0 * 1.3^4
    0.11602906f  // t0 * 1.3^5
};
float hairShadowRay1 = 1.0f, hairShadowRay2 = 1.0f;
for (int s = 0; s < 6; ++s) { // 编译期完全展开
    float2 uv1 = rayOriginUV + rayDirUV * (HAIR_STEP_T[s] * (0.5f + ign1));
    float  rawZ1 = BindlessDepthTex(depthHandle).SampleLevel(uv1, 0).x;
    // 关键编码：深度符号位 < 0 标记该屏幕纹素属于发丝 (Hair)，改用发丝透射不透明度 s63 而非实体不透明度 s20！
    bool   isHairHit = (rawZ1 < 0.0f);
    float  sampleZ   = abs(rawZ1);
    float  hitThick  = rayExpectedZ1[s] - sampleZ;
    if (hitThick > 0.0f && hitThick < maxThickness) {
        hairShadowRay1 *= (isHairHit ? (1.0f - s63) : (1.0f - s20));
    }
    // 射线 2 (使用 ign2) 对称展开 ...
}
float combinedShadow = min(pcssShadow, 0.5f * (hairShadowRay1 + hairShadowRay2));
```

#### 阶段 D：Wave32 DPP 方差稀疏压缩、原子动态页表分配与 8-bit/4-bit 写回 `[0x5370..0x5d68]`

```hlsl
// [0x5370..0x57d0] Wave32 DPP 零 LDS 均值/方差归约 (v_add_f32_dpp + v_permlanex16_b32)
float sumX  = Wave32ReduceSum_DPP(combinedShadow);
float sumX2 = Wave32ReduceSum_DPP(combinedShadow * combinedShadow);
float mean  = sumX  * (1.0f / 32.0f);
float var   = max(0.0f, sumX2 * (1.0f / 32.0f) - mean * mean);

// 若整个 8x8 Tile 阴影均匀或方差低于阈值 -> 零图集分配，直接将 0..255 (或 0..15) 常量写入页表 UAV 38！
if (var <= varianceThreshold) {
    if (WaveIsFirstLane()) UAV38[tileAtlasCoord] = EncodeConstantByte(mean); // [0x57d4]
    continue; // 进入下一盏局部光
}

// [0x57dc..0x5870] 动态分配 8x8 图集页 + 记录显存高水位 + 推入 12B 降噪工作队列 UAV 48 (供 Shader #4 消费)
uint pageIdx = 0;
if (WaveIsFirstLane()) {
    pageIdx = buffer_atomic_add(UAV31[pageAllocCounter], 1);
    buffer_atomic_umax(UAV31[highWaterMark], pageIdx + 1);
    UAV38[tileAtlasCoord] = pageIdx + 256u; // >=256 表示动态页表索引
    uint qIdx = buffer_atomic_add(UAV48_Counter, 1);
    UAV48.Store3(qIdx * 12, uint3(PackAtlasTile(tileAtlasCoord), PackScreenTile(tileXY), meta));
}
pageIdx = WaveReadLaneFirst(pageIdx);

// 写回分支 1 [0x5874..0x5938]：8-bit 棋盘格模式 -> v_mov_b32_dpp quad_perm 重建邻像素，4 次 image_store 写 UAV 43/44
// 写回分支 2 [0x5950..0x5d60]：4-bit 双像素打包模式 -> 8 对 ds_bpermute_b32 在 3x3 Wave 邻域中挑选最小 |1 - z_cur/z_nb|
//   的未追踪棋盘格邻居，将两像素 4-bit 阴影打包为 ((hi4 << 4) | lo4) 单字节写入图集！
```

---

## 7. Shader #7：78 KB 水面反射第二阶段时域解析巨核剖析（CFG 指数爆炸实证 + 真实核心还原）

![图 12 · 编译器 85× 克隆奇观与 TAA2 视觉感知抗鬼影机制](../figures/fig12_shadows_water_clone_and_taa2.svg)

- **文件**：`sr_denoising_CS_TemporalResolve2_Water_357e0818_Wrapped.asm`
- **规格**：Wave64 | **16,774 条指令** | **78,276 B (`0x0000..0x131bc`)** | **64 B 常量池** | 8 个回边循环 | 17 项资源 | **93.1% 16-insn 重复率**

### 7.1 数学实证：为什么一个 1,600 条指令的 Shader 膨胀成了 78 KB 巨核？

通过 Python 对全文件 16,774 条指令的区块切片、基本块克隆计数和指令直方图分析，定位出 RAGE 9 此次编译中一例极其典型的 **DXC/LLVM 控制流尾部复制（Tail-Duplication）指数级代码膨胀事故**：

| 区块 | 精确 PC 区间 | 指令数 | 占比 | 内容本质 |
|---|---|---:|---:|---|
| 序言 + 2x2 全分法线/深度加载 (`L01`) | `[0x00000..0x006bc]` | 368 | 2.2% | 活跃 Tile 寻址、通过 **`s_getpc_b64 + 0x13000`** 动态索引 64B 常量池前 32B 加载 4 个全分辨率子像素、加载中心反射与 hitDist |
| **指数级克隆区（85 份副本！）** | **`[0x006bc..0x1150c]`** | **15,175** | **90.5%** | **4 邻域空间补洞早退循环被完全展开并沿 4 叉失败树复制成 $1 + 4 + 16 + 64 = 85$ 份完整副本** |
| 真实重投影 + 3x3 法线搜索 + YCoCg 混合 (`L02..L08`) | `[0x11510..0x131bc]` | 1,231 | 7.3% | 虚像点重投影、波面法线感知 3x3 最佳反射方向历史搜索、3x3 YCoCg 方差钳制、50/50 融合与 4x 软件 `R9G9B9E5` 输出 |
| **总计** | `[0x00000..0x131bc]` | **16,774** | **100.0%** | **去除克隆冗余后，算法真实规模仅 1,599 条指令（9.5%）** |

**85 份拷贝的精确数学推导（ISA 计数 100% 吻合）**：
源 HLSL 代码在中心半分辨率反射像素无效时，意图遍历常量池后 32B（`+0x20..+0x3f`）定义的 **4 个空间邻域偏移**：
`OFF[0] = (-1, 0)`、`OFF[1] = (+1, +1)`、`OFF[2] = (-1, +1)`、`OFF[3] = (0, -1)`，寻找第一个有效的半分辨率邻居并 `break`：
- 每个邻域检查产生 **4 条独立失败路径**：(1) 坐标 `< 0`；(2) 坐标 `>= dim`；(3) `SRV 330` 标志位 `& 0x20000000 != 0`；(4) `SRV 387` 辐射度为全黑 `0`。
- 编译器将 4 次循环完全展开后，未合并失败汇合块（merge block），而是把“检查下一邻居并加载/解码曝光颜色的整段后续子树”分别尾部复制到了上一层全部 4 条失败分支之下：
  - 第 0 层（中心像素）：$4^0 = 1$ 份；
  - 第 1 层（邻居 `(-1,0)`）：$4^1 = 4$ 份；
  - 第 2 层（邻居 `(+1,+1)`）：$4^2 = 16$ 份；
  - 第 3 层（邻居 `(-1,+1)` / `(0,-1)`）：$4^3 = 64$ 份；
  - **总副本数**：$1 + 4 + 16 + 64 = \mathbf{85}$ **份**！
- **ISA 硬件计数直接印证**：在 `[0x006bc..0x1150c]` 区间内，恰好出现 **85 次** `s_buffer_load_dword`（曝光读取）、**86 次** `SRV 330` 标志读取、**85 次** `SRV 387` RGB 读取、**84 次** `SRV 388` hitDist 读取（合计 **255 次 `image_load`**），与等比数列和 85 丝毫不差！

### 7.2 全部 8 个真实回边循环与核心水面算法还原

| 循环 ID | 精确 PC 区间 | 字节大小 | 真实算法语义 |
|---|---|---:|---|
| `L01` | `[0x001c0..0x005b0]` | 1,012 B | 4 次循环动态读取常量池 `(0,0),(1,0),(0,1),(1,1)`，加载 4 个全分辨率水面法线（`SRV 399`）、深度（`SRV 395`）、视向量与随机追踪掩码 |
| `L02` | `[0x11750..0x11d7c]` | 1,584 B | 对 4 个全分像素分别将虚像反射点 `(z_water + hitDist) * V` 经 `prevViewProj`（`CBV0+0x1a0`）重投影，检验 `SRV 392` 水面位图与 `SRV 411` 上一帧法线并计算 `dot(R_cur, R_prev)` |
| `L03` | `[0x11db0..0x121a4]` | 1,016 B | 波面法线感知 3x3 历史搜索内层循环（`dx = -1..1`） |
| `L04` | `[0x11da0..0x121b0]` | 1,044 B | 波面法线感知 3x3 历史搜索外层循环（`dy = -1..1`），为 4 个全分像素独立寻找最大化 `dot(R_cur, R_cand)` 的历史坐标 |
| `L05` | `[0x12218..0x125b4]` | 928 B | 3x3 YCoCg 邻域矩盒空洞二级回退分支（`+2dx,+2dy` / `+2dx,+dy` / `+dx,+2dy`） |
| `L06` | `[0x12218..0x1265c]` | 1,096 B | 3x3 YCoCg 矩盒内层循环（`dx = -1..1`） |
| `L07` | `[0x121f8..0x12668]` | 1,140 B | 3x3 YCoCg 矩盒外层循环（`dy = -1..1`），输出 `mean +/- s6 * stddev` |
| `L08` | `[0x12748..0x12d3c]` | 1,528 B | 4 个全分像素逐一从最优历史坐标加载 `SRV 393`，做 YCoCg 方差钳制与 50/50 时域混合 |

```hlsl
// [0x00000..0x006bc] L01: 半分辨率线程认领 2x2 全分辨率水面像素 (动态索引 64B 常量池前 32B)
uint2 halfPx = UnpackActiveTileHalfCoord(SRV409, gid, tid);
for (int i = 0; i < 4; ++i) { // s_getpc_b64 + 0x13000 + i*8 -> (0,0),(1,0),(0,1),(1,1)
    uint2 qPx   = halfPx * 2 + CPOOL_QUAD[i];
    N_full[i]   = DecodeOctNormal(SRV399.Load(qPx));
    Z_full[i]   = LoadWaterLinearDepth(SRV395, qPx);
    V_full[i]   = ComputeViewRay(qPx);
    R_full[i]   = reflect(V_full[i], N_full[i]);
    traced[i]   = MatchesLCGSubpixel(qPx, frameSeed); // 0x19660d / 0x3c6ef35f
}

// [0x005b4..0x1150c] 中心反射颜色加载 + 4 邻域空间补洞（原 HLSL 仅 10 行，被编译器克隆 85 份！）
float3 curRGB = SRV387.Load(halfPx).rgb;
float  hitDist = SRV388.Load(halfPx).x;
if (InvalidOrBlack(SRV330.Load(halfPx), curRGB)) {
    static const int2 FALLBACK4[4] = { {-1,0}, {+1,+1}, {-1,+1}, {0,-1} }; // cpool +0x20..+0x3f
    for (int k = 0; k < 4; ++k) {
        int2 nb = int2(halfPx) + FALLBACK4[k];
        if (InBounds(nb) && (SRV330.Load(nb) & 0x20000000u) == 0u) {
            float3 c = SRV387.Load(nb).rgb;
            if (any(c > 0.0f)) { curRGB = c; hitDist = SRV388.Load(nb).x; break; }
        }
    }
}
float3 curYCoCg = RGB_to_YCoCg(KarisTonemap(curRGB * SRV90.exposure));

// [0x11510..0x121b0] L02 + L03/L04: 波面法线感知 3x3 最佳反射方向历史坐标搜索
// 关键工程创新：波浪法线高频摆动会导致常规双线性历史严重拖影；本核用 PCG 哈希 (0x2c9277b5/0x108ef2d9)
// 选定基准重投影点后，遍历其 3x3 历史水面像素，为 4 个全分辨率像素各自挑选最大化 dot(R_cur[i], R_prev) 的历史像素！
float2 basePrevPx = ReprojectVirtualPoint(halfPx, Z_full, hitDist, CBV0.prevViewProj); // L02
float  bestDot[4] = { -1, -1, -1, -1 };
int2   bestPx[4];
for (int dy = -1; dy <= 1; ++dy) {     // L04
    for (int dx = -1; dx <= 1; ++dx) { // L03
        int2 candPx = int2(basePrevPx) + int2(dx, dy);
        if (!TestWaterBitmask(SRV392, candPx)) continue;
        float3 N_prev = DecodeOctNormal(SRV411.Load(candPx));
        float3 R_prev = reflect(prevViewRay, N_prev);
        for (int i = 0; i < 4; ++i) {
            float d = dot(R_full[i], R_prev);
            if (d > bestDot[i]) { bestDot[i] = d; bestPx[i] = candPx; }
        }
    }
}

// [0x121b4..0x12668] L05/L06/L07: 带二级跳跃补洞的 3x3 YCoCg 统计矩盒 (mean +/- s6 * sigma)
// 若邻域 (dx,dy) 为全黑，依次探测 (+2dx,+2dy), (+2dx,+dy), (+dx,+2dy) 避免黑洞拉低均值
float3 boxMean, boxSigma;
ComputeHoleFilled3x3YCoCgMoments(halfPx, boxMean, boxSigma);

// [0x12748..0x131bc] L08 + 尾声: 4 像素独立方差钳制 + 50/50 时域混合 + 4x 软件 R9G9B9E5 写出
for (int i = 0; i < 4; ++i) {
    float3 resolvedYCoCg;
    if (bestDot[i] > threshold) {
        float3 hYCoCg = RGB_to_YCoCg(KarisTonemap(SRV393.Load(bestPx[i]).rgb * SRV91.prevExposure));
        hYCoCg = clamp(hYCoCg, boxMean - s6 * boxSigma, boxMean + s6 * boxSigma);
        resolvedYCoCg = 0.5f * (curYCoCg + hYCoCg);
    } else {
        resolvedYCoCg = 0.5f * (curYCoCg + boxMean);
    }
    float3 outRGB = InverseKaris(YCoCg_to_RGB(resolvedYCoCg)) * SRV90.invExposure;
    if (useR9G9B9E5) UAV31[halfPx * 2 + CPOOL_QUAD[i]] = EncodeR9G9B9E5_Software(outRGB);
    else             UAV36[halfPx * 2 + CPOOL_QUAD[i]] = half4(outRGB, 1.0h);
}
```

---

## 8. Shader #8：95.6 KB 世界空间 GI 探针主射线着光巨兽核（全量解剖）

![图 16 · 内联光追分桶管线与 6 字节紧凑 Surfel 位布局](../figures/fig16_rt_vbuffer_binning_and_6b_surfel.svg)

- **文件**：`indirect_light_probes_CS_Primary_Shade_e186f854_Wrapped.asm`
- **规格**：Wave32 | **17,365 条指令** | **95,384 B (`0x00000..0x17494`)** | **32 B 常量池** | **40 个回边循环** | **75 项资源** | **46.7% 16-insn 重复率**

### 8.1 95.6 KB 巨兽核五阶段宏观地图与 3x 内联散射引擎解剖

为什么它是整套引擎最大的 GI 探针着光核？Python CFG 切片与三路 Jaccard 相似度证实：**RAGE 9 将一整套约 19 KB 的“行星球壳大气与体积云 + 双层 3D 簇化局部雾体 + 8 角体积探针 GI 注入 + 体积局部光散射 + 水下菲涅尔散射”引擎，分别内联了整整 3 次**，对应三条射线终点路径（不透明正面命中 `Stage 3A`、双面/植被背面命中 `Stage 3B`、天空未命中 `Stage 3C`）：

| 阶段 | 精确 PC 区间 | 大小 | 包含循环 | 核心职责 |
|---|---|---:|---|---|
| **Stage 0：探针派发与 6B 命中解包** | `[0x00000..0x00994]` | 2.4 KB | 无 | 活跃探针队列（`SRV 339`）、12-bit 探针房间号（`SRV 123`）、Clarberg 等面积八面体射线生成、**6 字节紧凑命中 G-Buffer 解包（`SRV 370`）**、水面 Z 平面与 Bindless 地形高度图 |
| **Stage 1：无限反弹探针笼与 L2 SH 回退** | `[0x00994..0x047b4]` | 15.5 KB | `L01..L06` | 三路探针采样（背面、命中漫反射多反弹、透射）、**6 阶多项式 `atan` 等面积八面体编码**、8 角三线性探针笼（`SRV 142/138`）+ **4-Tap 深度可见性防漏光（`SRV 127`）** + **7 切片 L2 9 阶球谐远景回退（`SRV 34`）** |
| **Stage 2：命中点完整直接光照** | `[0x047b4..0x08218]` | 14.6 KB | `L07..L12` | 6 级 Clipmap 3D 光照簇（`SRV 44`）、太阳+云深阴影+CSM、**1,549 条指令簇化局部光主循环（`L10/L11`，512B `SRV 47`）**、**面光/门户/投影 Gobo/自发光公告板循环（`L12`，92B `SRV 353`）**、地形遮挡天空半球补光 |
| **Stage 3A：不透明命中体积/大气散射** | `[0x0821c..0x0ce2c]` | 19.0 KB | `L13..L21` | `hitDist < 10000 && !twoSided` 路径：内联第 1 份完整行星大气/云壳 + 双层 3D 雾体 + 体积探针 GI + 体积局部光散射 |
| **Stage 3B：双面/植被命中体积散射** | `[0x0ce2c..0x11b34]` | 19.3 KB | `L22..L30` | `hitDist < 10000 && twoSided` 路径：内联第 2 份完整体积散射引擎（与 3A 同构） |
| **Stage 3C：天空未命中 + 海洋 + 散射** | `[0x11b70..0x17280]` | 21.8 KB | `L31..L40` | `hitDist >= 10000` 路径：向下射线采样地面/海洋与环境立方体（`SRV 261/262`）；向上射线采样 **4-Tap 局部天空探针网格（`SRV 259`）+ 远景天空盒（`SRV 260`）**；内联第 3 份完整体积散射引擎；水下射线应用 **Schlick 菲涅尔反射** |
| **Stage 4：图集写出与原子优先重追踪** | `[0x17280..0x17494]` | 0.5 KB | 无 | 曝光缩放 -> LDS 残留写出 -> **软件 `R9G9B9E5`（`UAV 31`）或 `FP16`（`UAV 36`）** 写回 1-texel 填充的探针射线图集 -> **原子递增高优重追踪计数（`UAV 45`）** |

### 8.2 75 项资源消费分类表（关键槽位实证）

| 资源组 | 核心寄存器与 Stride | 用途 |
|---|---|---|
| **即时采样器（11 项）** | `s0` 根即时采样器（reg `0,1,2,3,4,5,8,12,13,15,20`） | 点采样、双线性、三线性、阴影比较、Clamp/Wrap 采样组合 |
| **探针拓扑与命中缓冲** | `SRV 339`（活跃探针列表）、`SRV 123`（12-bit 探针房间号）、`SRV 370`（6B 命中 G-Buffer）、`SRV 371`（命中距离）、`SRV 90`（每探针水面 Z） | 驱动探针射线坐标重建、表面反照率/法线/房间号解包与水下判定 |
| **无限反弹 GI 探针池** | `SRV 142`（探针索引页表）、`SRV 141`（房间/状态）、`SRV 125`（56B 探针级联元数据）、`SRV 138`（10x10 填充历史辐照度图集）、`SRV 127`（探针可见性深度图集） | Stage 1 表面多反弹与 Stage 3 体积雾 8 角探针 GI 注入 |
| **远景与天空/环境** | `SRV 34`（7 切片 `2D_ARRAY` L2 SH 远景辐照度）、`SRV 259`（局部天空探针网格）、`SRV 260`（远景天空立方体）、`SRV 261/262`（地面/海洋环境立方体） | 探针笼无有效覆盖或天空未命中时的平滑远景回退 |
| **直接光照与面光/Gobo** | `SRV 44`（6 级 Clipmap 3D 光照簇）、`SRV 47`（512B 局部光数组）、`SRV 353`（92B 面光/门户/投影体）、`SRV 79`（2D LTC/球面面积光 LUT）、`SRV 344`（Gobo `2D_ARRAY`）、`SRV 62/63`（公告板反照率/透明） | Stage 2 表面直光与 Stage 3 体积局部光内散射（$1/(4\pi) = 0.07957747$） |
| **3D 体积雾体与大气云** | `SRV 248`（3D 雾体簇网格）、`CBV 12`（144B 锥台 OBB/椭球 SDF 雾体数组）、`SRV 12`（2044B 相机/大气全局参数）、`SRV 13`（2048B 帧全局参数）、`SRV 22`（136B 云/天体参数） | Stage 3A/3B/3C 三份内联行星球壳云/大气与双层局部雾体积分 |
| **输出目标（3 项 UAV）** | `UAV 31`（`R9G9B9E5` 探针射线图集，`0x1c0`）、`UAV 36`（`FP16` 备用图集，`0x1a0`）、`UAV 45`（探针优先级原子计数缓冲） | 输出每条探针射线的最终着色辐射度并驱动自适应重追踪调度 |

### 8.3 全部 40 个回边循环完整目录

| 循环组 | 循环 ID 与精确 PC 区间 | 所属阶段 | 语义 |
|---|---|---|---|
| **多反弹探针采样（6 个）** | `L01 [0x00d58..0x00e44]`, `L02 [0x015b8..0x01a6c]`<br>`L03 [0x01d68..0x01e54]`, `L04 [0x027f8..0x02e64]`<br>`L05 [0x03270..0x0331c]`, `L06 [0x03c48..0x042ac]` | Stage 1 | 三路探针池采样：每路一对“级联层查找（`L01/L03/L05`）+ 8 角三线性探针笼遍历（`L02/L04/L06`，`s46 = 0..7`）” |
| **直接局部光与面光（6 个）** | `L07 [0x05cd0..0x05d78]`, `L08 [0x05ff8..0x060a0]`, `L09 [0x06228..0x062d0]`<br>`L10 [0x05a18..0x079c4]`, `L11 [0x05960..0x079d8]`<br>`L12 [0x07b58..0x07ce4]` | Stage 2 | `L07..L09` 为 3 组最多 7 裁剪平面循环；`L10/L11` 为 3D 簇化局部光内外循环（8.3 KB）；`L12` 为面光/门户/Gobo 循环 |
| **3A 体积散射（9 个）** | `L13 [0x08d48..0x08ff4]`, `L14 [0x08cb8..0x09000]`<br>`L15 [0x09aa8..0x09d4c]`, `L16 [0x09a18..0x09d58]`<br>`L17 [0x0a940..0x0a9ec]`, `L18 [0x0ae00..0x0b044]`<br>`L19 [0x0bcb0..0x0bd0c]`, `L20 [0x0bb08..0x0c68c]`, `L21 [0x0ba50..0x0c698]` | Stage 3A | `L13..L16` 双层 3D 簇化雾体（2 层 x 内外循环）；`L17/L18` 体积 8 角探针 GI 注入；`L19..L21` 体积局部光裁剪与散射循环 |
| **3B 体积散射（9 个）** | `L22 [0x0d9d8..0x0dc7c]`, `L23 [0x0d948..0x0dc88]`<br>`L24 [0x0e6b8..0x0e95c]`, `L25 [0x0e630..0x0e968]`<br>`L26 [0x0f548..0x0f62c]`, `L27 [0x0fa80..0x0fcc4]`<br>`L28 [0x109f8..0x10aa4]`, `L29 [0x107a8..0x1140c]`, `L30 [0x106f0..0x11418]` | Stage 3B | 与 3A 完全同构：双层雾体（`L22..L25`）、体积探针 GI（`L26..L27`）、体积局部光（`L28..L30`） |
| **3C 天空与体积散射（10 个）** | `L31 [0x12ca8..0x12f4c]`, `L32 [0x12c18..0x12f58]`<br>`L33 [0x13988..0x13c2c]`, `L34 [0x13900..0x13c38]`<br>`L35 [0x14638..0x1471c]`, `L36 [0x14b70..0x14db4]`<br>`L37 [0x15a00..0x15a58]`, `L38 [0x15870..0x15de4]`, `L39 [0x15d70..0x16364]`, `L40 [0x157b8..0x16370]` | Stage 3C | 与 3A/3B 同构，外加 `L39` 天空远距体积光分支回边，共 10 条回边 |

### 8.4 核心数学段逐条汇编还原

#### 1) Stage 0：Clarberg 等面积八面体射线与 6 字节紧凑命中 G-Buffer 解包 `[0x00000..0x00994]`

```hlsl
// [0x00000..0x00488] 活跃探针派发、1-Texel 填充图集寻址与 3D 24-bit 哈希射线抖动
uint probeEntry = SRV339[gid.x];
uint clipLevel  = probeEntry >> 29;               // 探针级联层级
uint gridIdx    = probeEntry & 0x0FFFFFFFu;       // 3D 网格线性索引
uint atlasSlot  = s51;                            // 探针图集槽位
uint2 atlasBase = uint2(atlasSlot & 0x7F, atlasSlot >> 7) * (probeRes + 2) + 1; // 1-texel 边界填充
uint probeRoomID = SRV123.Load(gridIdx) & 0xFFFu; // 12-bit 室内房间号

// 24-bit 空间哈希抖动 (乘数 0xc083c5)，生成探针八面体网格内子像素 UV
float2 octUV = (float2(rayXY) + Hash24Jitter(gridIdx, frame, 0xc083c5u)) / float(probeRes);

// [0x0048c..0x00610] Clarberg 2008 同心等面积八面体解码 (Octahedral -> Unit Sphere)
// 相比普通八面体映射，等面积映射消除了极区与赤道的立体角扭曲，保证探针积分无偏
float3 rayDir = ClarbergEqualAreaOctDecode(octUV * 2.0f - 1.0f);

// [0x00614..0x00994] 6 字节超紧凑射线命中 G-Buffer 解包 (SRV 370, 6 x 1B) + 命中距离 (SRV 371)
// 勘误（Opus 5.5 审计，逐条对照汇编）：并非“1 次 Dword + 1 次 Ushort2”读取，而是 6 次 1B 类型化
// buffer_load_format_x idxen（元素索引 6*i+0..5），再由 3 条 v_lshl_or_b32 在寄存器内拼出字节 0..3。
// 原文（勘误前，保留对照）：uint  b0_3    = SRV370.LoadDword0(rayAtlasCoord); // 字节 0..3
//                           uint  b4_5    = SRV370.LoadUshort2(rayAtlasCoord); // 字节 4..5
uint  hitIdx  = rayLinearIdx * 6u;                  // [0x0528..0x0544] v_lshlrev_b32(1) + v_lshl_add_u32(<<2) = 6*i
float hitDist = SRV371.Load(rayAtlasCoord).x;       // [0x0580] image_load dmask:0x1 (v15)
uint  b0 = SRV370[hitIdx + 0u], b1 = SRV370[hitIdx + 1u], b2 = SRV370[hitIdx + 2u]; // [0x0554..0x0590] 6 x buffer_load_format_x
uint  b3 = SRV370[hitIdx + 3u], b4 = SRV370[hitIdx + 4u], b5 = SRV370[hitIdx + 5u]; // b5 (v6) 一直存活到 Stage 4 [0x17454]
uint  b0_3    = b0 | (b1 << 8) | (b2 << 16) | (b3 << 24); // 字节 0..3   [0x05e0..0x0618] v_lshl_or_b32 x 3
uint  b4_5    = b4 | (b5 << 8);                           // 字节 4..5（汇编中 b4/b5 按字节独立使用，见下）
bool  isEmissiveOnly = ((b0_3 & 1u) != 0u);                // [0x05f4] v_and_b32 1 + [0x0620] v_cmpx_eq_u32 0
bool  isTwoSided     = false;
bool  isValidHit     = ((b0_3 >> 31) != 0u);               // [0x06d8] v_cmp_gt_i32 0, D（仅不透明布局分支内生成）

if (!isEmissiveOnly) {
    // 不透明/漫反射布局：RGB555 反照率 (* 1/31) + 5+5 八面体法线 (* 2/31 - 1) + bit2 双面 + 3-bit 粗糙/次表面 (* 1/7)
    // 勘误后的精确位域：bit0=0 | bit1 未名标志 | bit2 双面 | [3..5] 粗糙/次表面 | [6..10] 法线 Y | [11..15] 法线 X
    //                   | [16..20] / [21..25] / [26..30] RGB555 反照率 | bit31 有效命中
    // 原文（勘误前，保留对照）：
    //   albedo     = float3(bfe(b0_3, 3, 5), bfe(b0_3, 8, 5), bfe(b0_3, 13, 5)) * (1.0f / 31.0f);
    //   hitNormal  = OctDecode5x5(bfe(b0_3, 18, 5), bfe(b0_3, 23, 5));
    //   roughSSS   = float(bfe(b0_3, 28, 3)) * (1.0f / 7.0f);
    albedo     = float3(bfe(b0_3, 16, 5), bfe(b0_3, 21, 5), bfe(b0_3, 26, 5)) * (1.0f / 31.0f); // [0x0628..0x067c] 0x3d042108=1/31
    hitNormal  = OctDecode5x5(bfe(b0_3, 11, 5), bfe(b0_3, 6, 5)); // [0x0664..0x06d0] 0x3d842108=2/31, -1；1-|x|-|y| 折叠 + [0x06f0] rsq 归一化
    isTwoSided = ((b0_3 & 4u) != 0u); // v33，用于 Stage 3A vs 3B 分流   [0x0648] v_bfe_u32 v33, b0, 2, 1
    flagBit1   = ((b0_3 & 2u) != 0u); // v19，[0x0640] v_bfe_u32 b0, 1, 1；于 [0x09b8] 生成 s3 掩码（语义未定）
    roughSSS   = float(bfe(b0_3, 3, 3)) * (1.0f / 7.0f);         // [0x06f8..0x071c] 0x3e124925=1/7
} else {
    // 纯自发光高动态布局：3 x 10-bit 无符号 FP10 (掩码 0x7fe0 经 v_fma_mix_f32 直接转 FP16/FP32!)
    // 精确位域：[2..11] / [12..21] / [22..31] 分别经 <<3 / >>7 / >>17 对齐到 FP16 的 [5..14]（5e5m）  [0x0740..0x0764]
    emissive   = Unpack3xFP10_ViaFmaMix(b0_3);                   // [0x07a0..0x07b0] v_fma_mix_f32 x s1（CB +0x08），[0x07b8..0x07c0] 再 x s0（CB +0x724）
    isValidHit = any(emissive != 0.0f);                          // [0x07c4..0x07e4] 自发光布局以“任一通道非零”判定有效
}
// 字节 4..5：13-bit 命中点室内房间/门户 ID（0, 0x1ffd, 0x1ffe, 0x1fff 为室外/特殊哨兵）、水下标志、优先重追踪标志
// 勘误：13-bit ID 并非 b4_5 & 0x1FFF，而是 b4[0..5] | b5[0..6] << 6；b4 bit6 才是独立标志位（原文误作 bit13，bit13 实属房间号）
// 原文（勘误前，保留对照）：uint hitRoomID    = b4_5 & 0x1FFFu;
//                           bool isUnderwater = ((b4_5 & (1u << 13)) != 0u);
uint hitRoomID    = (b4 & 0x3Fu) | ((b5 & 0x7Fu) << 6);      // [0x07f4..0x0810] v_and 63 / v_lshlrev 6 / v_and_or 0x1fc0；[0x0828..0x0834] 与 0x1ffd、0 比较
bool isUnderwater = (((b4 >> 6) & 1u) != 0u);                // [0x0800..0x081c] -> s8（[0x083c]）；“水下”语义沿用原文标注，汇编仅证实位置
bool highPrioBit  = ((b4_5 & (1u << 15)) != 0u); // 对应 byte5 bit7 -> 触发 Stage 4 原子优先计数   [0x17454] v_bfe_u32 v4, v6(b5), 7, 1
float waterPlaneZ = SRV90[gridIdx];              // -1000.0f 表示无水面哨兵
```

#### 2) Stage 1：6 阶 `atan` 等面积编码、8 角探针笼可见性防漏光与 7 切片 L2 SH 回退 `[0x00994..0x047b4]`

```hlsl
// [0x015b8..0x042ac] 6 阶极小极大逼近多项式实现 (2/pi)*atan(t) 精确等面积八面体编码
// 实测精确系数：-0.0251391, +0.04190388, +0.08817707, -0.2473337, +0.006157202, +0.6362265, +4.067585e-6
float FastAtan2OverPi_Poly6(float t) {
    float p = -0.0251391f;
    p = fma(p, t, +0.04190388f);
    p = fma(p, t, +0.08817707f);
    p = fma(p, t, -0.24733370f);
    p = fma(p, t, +0.006157202f);
    p = fma(p, t, +0.63622650f);
    return fma(p, t, +4.067585e-6f);
}

// [0x027f8..0x02e64] L04 (以及 L02/L06): 8 角三线性探针笼无限反弹多级采样
float3 bounceIrrad = 0.0f; float wTotal = 0.0f;
for (int corner = 0; corner < 8; ++corner) { // s46 = 0..7
    uint probeID = SRV142[cageCoord + CORNER_OFF[corner]];
    if (probeID == INVALID_PROBE) continue;
    // 1. 房间 ID 防室内外漏光检验
    if (!RoomIDsCompatible(hitRoomID, GetProbeRoomID(SRV141, probeID))) continue;
    // 2. 背面法线权重与三线性空间权重
    float wTri  = TrilinearCornerWeight(fracPos, corner);
    float wBack = sqr(0.5f * (dot(dirToProbe, hitNormal) + 1.0f));
    // 3. 4-Tap image_gather4_lz 探针可见性深度 (SRV 127) 防墙体漏光
    float4 visDepth4 = SRV127.Gather(EncodeEqualAreaOct(dirFromProbeToHit));
    float  wVis      = EvaluateVisibilityBilinear4(visDepth4, distToProbe);
    float  w         = wTri * wBack * wVis;
    // 4. 低权重立方压碎：当 w 极小时乘以 25 * w^3（实测指令常数 25.0f），彻底根除低权漏光鬼影
    if (w < 0.2f) w *= (25.0f * w * w);
    // 5. 从 10x10 填充历史探针辐照度图集 SRV 138 采样上一帧反弹光
    bounceIrrad += w * SRV138.SampleLevel(ProbeIrradAtlasUV(probeID, EncodeEqualAreaOct(hitNormal)), 0).rgb;
    wTotal      += w;
}

// [0x04378..0x0458c] Ramamoorthi L2 9 阶球谐远景辐照度回退（SRV 34, 7 切片 2D_ARRAY = 27 浮点）
// 当 8 角探针笼权重不足或超出级联覆盖范围时，平滑混合远景世界球谐图：
// 实测精确 L2 SH 基函数常量：
//   Y00 = 0.8862275 (sqrt(pi)/2)
//   Y1m = -1.023328 * {y, z, x}
//   Y2m = +0.8580852 * xy, -0.8580852 * yz, -0.8580852 * xz, +0.4290426 * (x^2 - y^2)
//   Y20 = 0.7853982 * (-0.946176 * z^2 - 0.315392)  (即 (pi/4) * (-3z^2 + 1) * const)
float3 distantSH = EvalRamamoorthiL2SH_7Slices(SRV34, worldXZ, hitNormal);
float3 totalIndirect = BlendProbeCageAndDistantSH(bounceIrrad, wTotal, distantSH);
// [0x045a4..0x047b0] 地形与树冠宏观遮挡系数调制
```

#### 3) Stage 2~4：直光、3x 内联散射引擎、软件 `R9G9B9E5` 与原子优先重追踪 `[0x047b4..0x17494]`

```hlsl
// [0x047b4..0x08218] Stage 2: 命中表面直接光照
//   - 6 级 Clipmap 3D 光照簇 (log2(max|dP| * s42) < 6 -> SRV 44)
//   - 太阳直光 + 云深阴影 [0x49a0..0x4af0] + CSM [0x4b40..0x5280]
//   - L10/L11 [0x05960..0x079d8]: Wave32 DPP OR 合并 (v_or_b32_dpp) 局部光掩码 -> 512B SRV 47 + 最多 7 裁剪面 (L07..L09)
//   - L12 [0x07b58..0x08038]: 92B 面光/门户/Gobo/公告板 (SRV 353 + SRV 79 LTC + SRV 344 Gobo + SRV 62/63)
//   - [0x0803c..0x08218]: 地形遮挡天空半球补光

// [0x0821c..0x17280] Stage 3A / 3B / 3C: 三份内联完整体积散射引擎（每份 ~19 KB）
//   - 若为 Stage 3C (hitDist >= 10000 天空未命中):
//       向下射线 -> 地面/海洋反射 + 环境立方体 SRV 261/262
//       向上射线 -> 4-Tap 双线性局部天空探针网格 SRV 259 [0x1200c..0x12034] + 远景天空盒 SRV 260
//       水下射线 -> Schlick 菲涅尔 F = 0.02 + 0.98 * (1 - cosTheta)^5 [0x1721c..0x17260]
//   - 三路共享的物理散射核心：
//       1) 行星双层云壳与大气球体交点积分（km 缩放系数 0.001f / 1000.0f）
//       2) 双层 3D 簇化局部雾体循环（SRV 248 + CBV 12 144B 锥台 OBB/椭球解析 SDF）
//       3) 沿视线中点 8 角体积探针 GI 注入（SRV 142/141/125/138）
//       4) 体积局部光各向同性/相位函数内散射（相因子 1/(4*pi) = 0.07957747f，SRV 44/47）
//   最终合成：rayRadiance = surfaceRadiance * transmittance + inScatter;

// [0x17280..0x17494] Stage 4: 曝光缩放、LDS 残留写、探针图集打包写回与原子优先级重追踪计数
float3 finalRad = rayRadiance * CBV_Exposure;
// [0x172b0..0x17300] ds_write2_b32 / ds_write_b32 写 RGB 与 Rec.709 亮度至 LDS（全核无对应 ds_read，系共享宏裁剪残留）
if (useR9G9B9E5) UAV31[rayAtlasCoord] = EncodeR9G9B9E5_Software(finalRad); // 0x1c0
else             UAV36[rayAtlasCoord] = half4(finalRad, 1.0h);             // 0x1a0

// [0x17408..0x17488] 原子探针优先级重追踪触发器（驱动下一帧高频更新门户/自发光/跨房间探针！）
bool needPriorityRetrace = (hitRoomID != probeRoomID)
                        || highPrioBit
                        || (Luminance709(emissive * autoExp) > 0.25f);
if (needPriorityRetrace) {
    buffer_atomic_add(UAV45[probePrioritySlot], 1u);
}
```

---

## 9. 方向 12 架构总评：RAGE 9 的硬件压榨哲学与编译器陷阱

1. **统一感知编码与共享指数格式体系**：整组 8 个 Shader 高度统一地采用了“感知非线性编码 + 无硬件支持时的无分支软件浮点打包”：
   - 阴影值统一使用 $\sqrt{\text{shadow}}$ 存储（Shader #1 8-bit `255`、Shader #4/#6 6-bit `63`、Shader #5 全精度 `UAV 30`），在暗部半影处获得双倍量化分辨率；
   - 高动态辐射度输出（Shader #3、#7、#8）统一使用同一套无分支软件 `R9G9B9E5` 编码器（`clamp[0, 65408] -> max(2^-16) -> +0x07804000 -> +0x10000000`），并配合 Shader #2 独创的 32-bit `Signed-RGBE (9b/ch + 5b exp-24)` 实现有符号向量高动态压缩。
2. **极致的 Wave 原语与稀疏内存虚拟化**：
   - Shader #6 将 **Wave32 棋盘格 + DPP 方差归约 + 动态 8x8 图集页表分配 + 4-bit `ds_bpermute` 双像素打包** 结合，彻底消灭大面积全亮/全黑区域的显存与带宽开销，只把含噪半影页推入 12B 工作队列交由 Shader #4 精细滤波；
   - Shader #5 和 #6 在主光（12-Tap）与局部光（8-Tap）上共用一套 **解析同心环面积 PCSS**，保证软阴影过渡无阶梯伪影且与半影半径严格面积守恒；
   - Shader #8 用 **6 字节紧凑命中 G-Buffer** + **13-bit 室内房间号** + **4-Tap 深度可见性 + $25 w^3$ 低权压碎** + **原子优先级重追踪队列**，实现了室外大世界到复杂室内门户的无缝无限反弹实时探针 GI。
3. **三处鲜明的编译器代码膨胀代价**：
   - Shader #5 因材质位分支克隆出两份 94.1% 相同的 14 KB 管线（+14 KB 冗余 I-Cache 压力）；
   - Shader #7 因 4 邻域补洞 `break` 循环未汇合控制流，触发 $1+4+16+64 = 85$ 份指数级尾部克隆，单核暴涨至 78 KB（其中 90.5% 为纯冗余）；
   - Shader #8 为避免单次着光循环中的分支分歧，将 19 KB 体积/大气/云/雾散射引擎在 3 条射线路径上完整内联了 3 份，推高代码体量至 95.6 KB，并残留无读者的 LDS 写出指令。
