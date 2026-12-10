# 方向 15：高特色微光学 PBR 扩展（眼球逆反射 / 模糊透射 / 清漆各向异性）与原生 Mesh Shader（MS / MSNC）逐条汇编反编译

本节对 RAGE 9 (GTA VI) 五枚核心 RDNA2 着色器（合计 `15,295` 条指令、`0` 坏字、`0B` 常量池）进行 100% 汇编实证反编译与 HLSL 伪代码还原，彻底揭秘两大核心子系统：

1. **原生 Mesh Shader 底层执行模型（`MS_` 与 `MSNC_` 双变体架构）**：通过逐条通读 `MS_VS_PedTransformFire`（593 insns）与 `MSNC_VS_MirrorReflectionPedTransformSkinD`（1,954 insns），实锤 GTA VI 10,726 条原生 Mesh Shader 真正的硬件拓扑与派发机制——**Mesh Shader 内部不做逐三角形剔除**，主相机剔除全部前置在 Compute Shader（`CS_BatchCullMeshlets_Prev`）完成，通过根常量 `cb500`（`s21`）bit 28 标志 + Bindless `ResourceHeap` 间接索引可见 Meshlet；而 **`MSNC_` = Mesh Shader No-Cull**，彻底剥离 `cb500` 与 Bindless 间接查询，面向镜像反射等独立相机 Pass 顺序直通全量 Meshlet，并导出 `exp pos1` 硬件 `SV_ClipDistance[0]`。
2. **三枚高特色微光学延迟 PBR 内核（相对 `RETROREFLECTION` 基线精准块级 Diff）**：
   - **`EYE_RETROREFLECTION`**（5,277 insns，+1,792 insns / +12 资源）：在延迟单 Pass 内融合 **5 重物理光学层**——3D 眼球正交基与巩膜泪膜微法线扰动（`t128`）、虹膜圆锥内凹法线与径向纤维各向异性、巩膜 SSS 与固定 `n=1.5` 角膜内反射变暗、**Bindless 物种照膜光谱 LUT（`Tapetum Lucidum`）+ 瞳孔孔径 `smoothstep` 光阑截断逆反射**（含车灯 `t412` + 相机同轴闪光 `cb5[0x1c0]` 双路虚拟光源）、以及 **水膜 `n=1.33` Belcour-Barla 薄膜干涉（`t94`/`t74`）**。
   - **`BLURTRANSMISSION`**（3,810 insns，+325 insns）：颠覆传统屏幕空间 Mip 模糊方案，实测为 **128x128x8 时空蓝噪声（`t37`）+ 2x2 空间双边几何权重（法线 + 共面距离 + 线性深度）+ Weighted Reservoir Sampling（含 Efraimidis-Spirakis 残留结构）+ `R9G9B9E5_SHAREDEXP` 下采样透射辐射度缓存（`t413`）+ `(1 - F_spec_ibl)` 严格能量守恒合成**。
   - **`CLEARCOAT_ANISOTROPY`**（3,661 insns，+176 insns）：实现 **1-bit 双 IOR 清漆（`F0=0.04` 聚氨酯 vs `F0=0.08` 陶瓷镀膜）动态反演 $\eta$ 通用 Lekner-Dorf 内反射基底变暗 + 切空间菱形编码独立清漆法线 $N_{\text{coat}}$ + Heitz 高度相关各向异性 GGX + 4 类面积光双路代表点 + IGN 双环境图（`t40`/`t41`）随机层路由**。

---

## 15.0 五枚着色器全景总账表

| 编号 | 着色器名称 | 阶段 / Wave | 代码区间与大小 | 指令数 | 绑定资源数 | 定位与核心特征 |
| :--- | :--- | :--- | :--- | ---: | ---: | :--- |
| 1 | `MS_VS_PedTransformFire_8aeae56d_Wrapped` | `MS` / `Wave64` | `0x588..0x123c` (3,252B) | 593 | 11 | 标准原生 Mesh Shader（支持 `cb500` bit28 间接剔除列表）、24+24+16b 主轴量化位置、双模法线/切线、256-bit 肢体/服装区域隐藏、火焰高度权重 |
| 2 | `MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped` | `MS` / `Wave64` | `0x588..0x2cc4` (10,044B) | 1,954 | 18 | 无剔除直通 Mesh Shader（`MSNC`）、LBS/DQS 双模 4-Bone 当前帧+上一帧蒙皮、6-分量蒙皮法线/切线张力校正、10 区伤痕贴花矩阵、2 组纹身 UV 矩阵、`exp pos1` 镜像平面裁剪 |
| 3 | `TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x7f60` (28,736B) | 5,277 | 64 | 五重眼球微光学延迟光照核（相对基线 `+1,792` insns / `+12` 资源）：眼球坐标系、虹膜凹面与各向异性、泪膜 `n=1.33` 薄膜干涉、照膜 Bindless 光谱 LUT 逆反射 + 瞳孔光阑、双路车灯/相机同轴反光 |
| 4 | `TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x6034` (20,756B) | 3,810 | 55 | 模糊透射延迟光照核（相对基线 `+325` insns / `+4,-1` 资源）：128x128x8 时空蓝噪声 + 2x2 空间双边几何权重 Reservoir 重采样 + `R9G9B9E5` 透射辐射度能量守恒合成 |
| 5 | `TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x5d14` (19,956B) | 3,661 | 53 | 车漆清漆 + 拉丝各向异性延迟光照核（相对基线 `+176` insns / `+2,-1` 资源）：双 IOR 动态 $\eta$ 内反射变暗、独立清漆法线、Heitz 各向异性 GGX、双路面积光代表点、IGN 随机反射层 |
| 基线 | `TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION_42ad1e50_Wrapped` | `PS` / `Wave32` | `0xf20..0x5928` (18,952B) | 3,485 | 52 | 卷二 `dir06` 玻璃微珠逆反射对照基线（52 资源、含 `t412` 车灯逆反射） |

---

## 15.1 标准原生 Mesh Shader：`MS_VS_PedTransformFire_8aeae56d_Wrapped`（593 insns）

![图 2 · 零 Amplification Shader 几何管线与 16 B Meshlet 布局](../figures/fig02_meshlet_cull_and_16b_packing.svg)

### 15.1.1 元信息、Root Signature 槽位与 `MS_` 间接剔除派发契约

| 属性 | 实测值 |
| :--- | :--- |
| Shader 名称 | `MS_VS_PedTransformFire_8aeae56d_Wrapped` |
| 管线阶段 / Wave / 线程模型 | `MS`（RDNA2 NGG Mesh Shader）/ `Wave64` / 每 Meshlet 最多 128 顶点、128 图元（2x Wave64 = 128 线程组，`v0 = (s3[27:24] << 6) \| laneId`） |
| 代码区间 / 指令数 / 常量池 | `0x588..0x123c`（header 3,252B，指令 `0x0000..0x0cb0`）/ `593` insns / `0` bad / `0B` |
| 系统寄存器输入 | `s3[27:24]` = `waveIdInTG`；`v5`（取 firstlane 右移 7 位 `s14 = v5 >> 7`）= Meshlet 派发组号 `dispatchMeshletIdx`；`s23` = `resource_heap`（Bindless SRV 堆基址） |

| Root 槽位 | 类型 | SGPR | `tbl_off` (dw -> byte) | 寄存器 | Stride / DW | 实测语义 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 0 | `srv` (table) | `s16` (`s[16:17]`) | `0x008` -> `0x0020` (32) | `t29` | 416B / 4 | `PedInstanceBuffer`（每角色 416B = `0x1a0`：`+0xa0` 服装遮蔽行号，`+0xf0` 火焰烧灼强度，`+0x16c` bit1 火焰开关） |
| slot 0 | `srv` (table) | `s16` (`s[16:17]`) | `0x1c0` -> `0x0700` (1792) | `t19` | 1280B / 4 | `PedVisibilityBitmaskTable`（20 槽 x 256-bit x 2 表 = `20 * 32 * 2 = 1280B`，表 0 偏移 `0`，表 1 偏移 `640`） |
| slot 0 | `srv` (table) | `s16` (`s[16:17]`) | `0x2c8` -> `0x0b20` (2848) | `t7` | 48B / 4 | `EntityDrawMetadata`（按 `drawIdx * 48 + 28` 读高 16 位得 `pedInstanceIdx = dw >> 16`） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x000` -> `0x0000` (0) | `t8` | 128B / 4 | `DrawItemConfig`（`+88` bit1 为第一人称/隐藏标志，`+0x64` 为两个 20 槽位遮蔽索引 `(slotA, slotB)`） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x010` -> `0x0040` (64) | `t9` | 68B / 4 | `PerDrawContext`（`+20` 存放 `entityDrawIdx`） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x018` -> `0x0060` (96) | `t80` | 1B / 4 | **`MeshletBuffer`**（ByteAddressBuffer，与卷二 `dir01` `t66` 100% 共享二进制布局！） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x020` -> `0x0080` (128) | `t16` | 288B / 4 | `ViewportScreenBuffer`（`+68` 存 `(viewportW, viewportH)` 或抖动缩放参数） |
| slot 1 | `srv` (table) | `s17` -> `s18` | `0x028` -> `0x00a0` (160) | `t2` | 64B / 4 | `ObjectTransformBuffer`（`+0..+48` 当前帧 `WorldMatrix` 3x4；`+64..+112` 上一帧 `PrevWorldMatrix` 3x4） |
| slot 1 | `cbv` (table) | `s17` -> `s18` | `0x040` -> `0x0100` (256) | `b0` | 0 / 4 | `CameraMatrixCB`（`+0x160` 当前帧 `ViewProj` 4x4；`+0x1a0` 上一帧 `PrevViewProj` 4x4） |
| slot 3 | `srv` (desc) | `s19..s20` -> `s[8:11]` | `0x000` | `t0` | 1B / 4 | **`UnifiedVertexMegaBuffer`**（64-bit GPU 地址内联构造 Raw Buffer SRV，`+0..+96` 存本网格的 **Vertex Stream Descriptor Table**，`+96..+127` 存量化包围盒/UV 缩放常量） |
| slot 4 | `cbv` (root const) | `s21..s22` | `0x000` | `cb500` | 0 / 4 | **`MS_` 专属可见 Meshlet 间接派发控制字**：`bit[28]` = 启用前置 Compute 剔除间接列表；`bits[9:0]` = Bindless SRV 索引；`bits[26:10]` (`(s21 >> 6) & 0x1ffff0`) = 列表起始元素偏移（16 对齐） |

### 15.1.2 核心底层机制实证剖析

1. **`MS_` 间接可见 Meshlet 索引解析（`[0x0058..0x0120]`）**：
   - `s_and_b32 s11, s21, 0x10000000` 检测 `cb500.x` 的 bit 28：
     - **直通路径（`bit28 == 0`，`[0x00b8..0x00d4]`）**：直接读取 `MeshletBuffer[0]` 的低 17 位 `meshletCount = hdr0 & 0x1ffff`，`meshletIdx = (dispatchIdx < meshletCount) ? dispatchIdx : 0`。
     - **剔除间接路径（`bit28 == 1`，`[0x00d8..0x0118]`）**：从 `ResourceHeap`（`s[12:13]`, 即 `s23`）按 `(s21 & 0x3ff) * 32` 加载 4-dw SRV 描述符，再以 `((s21 >> 6) & 0x1ffff0) + dispatchIdx` 执行 `buffer_load_format_x`，取低 16 位得 `meshletIdx = VisibleMeshletList[base + dispatchIdx] & 0xffff`！
2. **多态动态 Vertex Stream Descriptor Table（`s[8:11]`，`[0x0198..0x0360]`）**：
   - 根描述符 `s19..s20` 被内联拼成 4-dw RDNA2 Raw Buffer 描述符 `s[8:11]`（`W1 = s20 | 0x10000`, `W2 = 0xffffffff`, `W3 = 0x11014fac` 即 `DST_SEL=XYZW, NUM_FORMAT=UINT, DATA_FORMAT=32`）。
   - 该缓冲起始 `0..95B` 存放**每属性 32-bit 紧凑流描述符**（实测位域编码）：
     - `bits[3:0]`：`formatCode`（动态选择 `tbuffer_load_format` 还是 `buffer_load_dwordxN`！例如颜色 `6 = R8G8B8A8_UNORM` 否则 `RGBA32F`；UV `2 = RG32F` 否则 `R16G16_SNORM * uvScale`；骨骼索引 `5 = R8G8B8A8_UINT` 否则 `RGBA32_UINT`）
     - `(dw >> 3) & 60`（即 `bits[8:5] << 2`）：4 字节对齐的**顶点步长 `strideBytes`**（范围 `0..60B`）
     - `(dw >> 7) & 0x1fffffc`（即 `bits[31:9] << 2`）：4 字节对齐的**流起始字节偏移 `streamByteOffset`**（最高寻址 32MB！）
   - 实测各偏移属性槽位（结合 15.1 与 15.2 交叉印证）：
     - `+0` (`s12`)：Position（64-bit 自适应量化）
     - `+4` (`s13`)：Vertex Color 0（火焰权重在 `.r`，湿润/遮罩在 `.gba`）
     - `+8` (`s14`)：Normal + Tangent（32-bit 双模打包）
     - `+12` (`s15`)：UV0
     - `+16`：UV1（见 15.2）
     - `+24`：Bone Weights（`8_8_8_8_UNORM`，见 15.2）
     - `+32`：Bone Indices（`8_8_8_8_UINT` / `32x4`，见 15.2）
     - `+44`：Secondary Tangent / Wrinkle Basis（`2_10_10_10_UNORM`，见 15.2）
     - `+52`：Part Visibility ID Pair（`8_8_8_8_UNORM` `.xy` -> 两个 8-bit 区域 ID）
     - `+56, +60`：UV2, UV3（见 15.2）
     - `+68`：8-byte 蒙皮张力微偏移（`fp16 scale + 6x ubyte8`，见 15.2）
     - `+96..+127` (`s[0:7]`): `bboxMin.xyz (s0..s2)`, `shortAxisMode (s3: 0/1/2)`, `bboxStep.xyz (s4..s6)`, `uvSnormScale (s7)`。
3. **64-bit `24+24+16`-bit 自适应主轴重排顶点位置压缩（`[0x0214..0x0280]`）**：
   - 每个顶点位置仅占 8 字节 `(dw0, dw1)`，通过 `v_perm_b32(..., 0x0c060500)` 与 `sdwa src0_sel:WORD_1` 零移位拆出三个无符号量化整数：
     - `qA = dw0 >> 8`（24-bit，`dw0[31:8]`）
     - `qB = ((dw1 & 0xffff) << 8) | (dw0 & 0xff)`（24-bit，跨 DWORD 拼接！）
     - `qC = dw1 >> 16`（16-bit，`dw1[31:16]`）
   - 反量化得 `p = (qA * s4 + s0, qB * s5 + s1, qC * s6 + s2)`，再按 `s3`（`0/1/2`）循环置换三轴坐标，把包围盒最短轴分配给 16-bit 通道，其余两轴独享 24-bit 精度！
4. **双模式 32-bit 法线+切线压缩（`[0x0364..0x0588]`）**：
   - `bit[31] == 1`（`int(packed) < 0`，`[0x036c..0x0484]`）：`10b+10b` 八面体法线（`2/1023 = 0.001955034f`）+ **Duff/Frisvad 无分支 ONB** + `10b` 切线旋转角 $\theta \in [-\pi, \pi]$（`2*pi/1023 = 0.006141922f`）+ `bit[30]` 副切线手性符号。
   - `bit[31] == 0`（`[0x0490..0x0584]`）：`8b+8b` 八面体法线（`2/255 = 0.007843138f`）+ `7b+7b` 八面体切线（`2/127 = 0.01574803f`）+ `bit[30]` 手性符号。
5. **256-bit 角色部位/服装遮蔽零 DrawCall 剔除（`[0x0788..0x0ab4]`）**：
   - 顶点携带 2 个 8-bit 区域编号 `(partId0, partId1)`（`uint(unorm * 255.002f)`，1-based，`0` 为常显）。
   - 若 `slotA < 20` 且 `(partId0 - 1) < 256`，从 `t19[pedVisRow, slotA * 32 + ((partId0 - 1) >> 7) * 16]` 读取 128-bit 掩码，检查对应 bit 是否置 1；表 1（偏移 `+640B`）同理测试 `partId1`，并额外判定 `partId1 == 59 && (drawFlags & 2)`（第一人称隐藏头部部位 ID 59）。
   - 任一命中隐藏，则将输出裁剪空间位置强行覆写为 `(0, 0, -1.0, 1.0)`（近平面外退化点），硬件光栅化自动丢弃整片被衣袖/头盔遮挡或第一人称隐藏的几何体！
6. **RDNA2 NGG 硬件分配与零内部剔除拓扑导出（`[0x0ad4..0x0cb0]`）**：
   - 图元索引解码（`[0x0ae4..0x0b2c]`）：从 `MeshletBuffer` 读取 32-bit 打包索引，将 `7b+7b+7b` 扩展为 RDNA2 `exp prim` 要求的 **`10b+10b+10b`** 格式（`i0 | (i1 << 10) | (i2 << 20)`）。
   - **安全保护与 `MSG_GS_ALLOC_REQ`（`[0x0b34..0x0bdc]`）**：检验 `invalid = (vertCount==0 || primCount==0 || vertCount>128 || primCount>128)`；由 lane 0 将 `m0 = (allocPrimCount << 12) | allocVertCount` 发出 `s_sendmsg(MSG_GS_ALLOC_REQ)`；若非法则 lane 0 直接导出空 `pos0` 与 Null-Prim `0x80000000`（`v_bfrev_b32 1`）。
   - **越界保护与并行导出（`[0x0be8..0x0cb0]`）**：对每个有效图元检查 `i0 >= vertCount || i1 >= vertCount || i2 >= vertCount`，越界则替换为 `0x80000000` Null-Prim 掩码后执行 `exp prim`；随后各有效顶点并行执行 `exp pos0` + `exp param0..7`（FP16 打包切空间矩阵、火焰权重、UV、世界位置与运动矢量）。**全程无任何 LDS 写入与逐三角形背面/视锥剔除！**

### 15.1.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// MS_VS_PedTransformFire_8aeae56d_Wrapped [0x0000..0x0cb0]
// Wave64 x 2 = 128 threads per Meshlet (max 128 verts, 128 prims), NO per-triangle culling

struct MeshVertOut {
    float4 clipPos   : SV_Position;     // [0x0c98] exp pos0 (v36..v39), hidden -> (0,0,-1,1)
    uint4  param0    : TEXCOORD0;       // [0x0c70] half2(uv0), half2(1.0, col.g), half2(col.b, col.a), half2(fireW1, fireW0)
    uint4  param1    : TEXCOORD1;       // [0x0c68] half2(worldN.xy), half(worldN.z), half2(worldT.xy), half(worldT.z)
    float4 param2    : TEXCOORD2;       // [0x0c88] float4(worldPos.xyz, 0.0)
    uint4  param3    : TEXCOORD3;       // [0x0c78] half2(worldB.xy), half(worldB.z), half2(1,1), half(1)
    float4 param4    : TEXCOORD4;       // [0x0c90] prevClipPosScaled(0.5*x*vpW, -0.5*y*vpH, prevZ, prevW)
    uint2  param5    : TEXCOORD5;       // [0x0c80] half2(1,1), half(1)
    float3 param6    : TEXCOORD6;       // [0x0ca0] objectNormal.xyz
    float3 param7    : TEXCOORD7;       // [0x0ca8] objectPos.xyz
};

// Decode 32-bit packed stream entry in UnifiedVertexMegaBuffer[0..95] [0x01dc..0x034c]
uint GetStreamByteAddr(uint streamDesc, uint vertIdx) {
    uint stride  = (streamDesc >> 3) & 60u;          // 4B aligned stride
    uint baseOff = (streamDesc >> 7) & 0x01fffffcu;  // 4B aligned byte offset
    return stride * vertIdx + baseOff;
}

[numthreads(128, 1, 1)]
[outputtopology("triangle")]
void MS_VS_PedTransformFire(
    uint tidInTG : SV_GroupIndex,                    // [0x0028..0x0064] (s3[27:24] << 6) | mbcnt
    uint dispatchMeshletIdx : SV_GroupID,            // [0x0030..0x004c] readfirstlane(v5) >> 7
    out vertices MeshVertOut outVerts[128],
    out indices  uint3       outPrims[128])
{
    // [0x006c..0x00b4] Fetch MeshletBuffer (t80), DrawContext (t9), EntityMeta (t7)
    uint drawIdx       = g_PerDrawContext.Load(20);                   // t9[20]
    uint pedInstIdx    = g_EntityDrawMeta[drawIdx].dw7 >> 16;         // t7[drawIdx*48 + 28] >> 16

    // [0x0058..0x0120] MS_ Dual-Mode Meshlet Index Resolution via cb500 (s21)
    uint meshletIdx;
    if ((cb500_x & 0x10000000u) == 0u) {
        // [0x00b8..0x00d4] Direct unculled path
        uint meshletCount = g_MeshletBuf.Load(0) & 0x1ffffu;
        meshletIdx = (dispatchMeshletIdx < meshletCount) ? dispatchMeshletIdx : 0u;
    } else {
        // [0x00d8..0x0118] Compute-culled Visible Meshlet Indirection List via Bindless ResourceHeap (s23)
        uint heapHandle = cb500_x & 0x3ffu;                           // 10-bit SRV index
        uint listBase   = (cb500_x >> 6) & 0x1ffff0u;                 // 16-aligned offset
        Buffer<uint> visList = ResourceDescriptorHeap[heapHandle];
        meshletIdx = visList[listBase + dispatchMeshletIdx] & 0xffffu;
    }

    // [0x0120..0x0178] Load Meshlet Header & 16B Descriptor (matches dir01 t66 format)
    uint2 hdr       = g_MeshletBuf.Load2(0);                          // hdr.x[16:0]=meshletCount, hdr.y=primDwordCount
    uint2 desc01    = g_MeshletBuf.Load2((meshletIdx << 4) | 12u);    // 12 + meshletIdx * 16
    uint  vertCount = (desc01.x & 0x7fu) + 1u;                        // s86
    uint  primCount = ((desc01.x >> 7) & 0x7fu) + 1u;                 // s88 (+1 at 0x0ad8)
    uint  primStart = ((desc01.x << 1) & 0x10000u) | (desc01.y >> 16);
    uint  primBase  = ((hdr.x << 4) & 0x1ffff0u) | 12u;               // s94

    // ================= VERTEX STAGE [0x017c..0x0ad0] =================
    MeshVertOut vout;
    if (tidInTG < vertCount)
    {
        // [0x0184..0x0208] Load uint16 vertex index from VertRemap table
        uint vertRemapStart = ((desc01.x << 2) & 0x10000u) | (desc01.y & 0xffffu);
        uint remapByteAddr  = primBase + (hdr.y << 2) + (vertRemapStart << 1) + (tidInTG << 1);
        uint remapWord      = g_MeshletBuf.Load(remapByteAddr & 0x7ffffffcu);
        uint vIdx           = ((remapByteAddr >> 1) & 1u) ? (remapWord >> 16) : (remapWord & 0xffffu);

        // [0x0198..0x0280] Decode 64-bit 24+24+16-bit Axis-Swizzled Quantized Position
        uint4  sd03   = g_VertexMegaBuf.Load4(0);                     // pos, color, normTan, uv0
        float4 quant0 = asfloat(g_VertexMegaBuf.Load4(96));           // bboxMin.xyz, shortAxisMode(uint)
        float4 quant1 = asfloat(g_VertexMegaBuf.Load4(112));          // bboxStep.xyz, uvSnormScale
        uint2  posRaw = g_VertexMegaBuf.Load2(GetStreamByteAddr(sd03.x, vIdx));
        uint   qA     = posRaw.x >> 8;                                // 24-bit
        uint   qB     = ((posRaw.y & 0xffffu) << 8) | (posRaw.x & 0xffu); // 24-bit (v_perm_b32 0x0c060500)
        uint   qC     = posRaw.y >> 16;                               // 16-bit
        float3 objPos = float3(qA * quant1.x + quant0.x, qB * quant1.y + quant0.y, qC * quant1.z + quant0.z);
        uint   axisMode = asuint(quant0.w);
        if (axisMode == 1u)      objPos = objPos.zxy;                 // [0x0260..0x0280]
        else if (axisMode != 0u) objPos = objPos.yzx;

        // [0x0284..0x0338] Load Color0, PartVisIDs (+52), and UV0 (float2 or SNORM16 * scale)
        uint colAddr = GetStreamByteAddr(sd03.y, vIdx);
        float4 col0  = ((sd03.y & 15u) == 6u) ? LoadUNORM8x4(colAddr) : asfloat(g_VertexMegaBuf.Load4(colAddr));
        float2 visID = LoadUNORM8x2(GetStreamByteAddr(g_VertexMegaBuf.Load(52), vIdx));
        uint uvAddr  = GetStreamByteAddr(sd03.w, vIdx);
        float2 uv0   = ((sd03.w & 15u) == 2u) ? asfloat(g_VertexMegaBuf.Load2(uvAddr))
                                              : LoadSNORM16x2(uvAddr) * quant1.w;

        // [0x0338..0x0588] Dual-Mode 32-bit Normal + Tangent Unpack
        uint ntPack = g_VertexMegaBuf.Load(GetStreamByteAddr(sd03.z, vIdx));
        float3 objN, objT;
        if (int(ntPack) < 0) {
            // [0x036c..0x0484] Mode A (bit31=1): 10+10b Oct Normal + Duff ONB + 10b Tangent Angle
            float2 octN = float2(ntPack & 0x3ffu, (ntPack >> 10) & 0x3ffu) * (2.0f / 1023.0f) - 1.0f;
            objN = DecodeOctahedral(octN);
            float  ang  = float((ntPack >> 20) & 0x3ffu) * (6.2831853f / 1023.0f) - 3.14159265f;
            float  sgn  = (objN.z >= 0.0f) ? 1.0f : -1.0f;
            float  a    = -1.0f / (sgn + objN.z);
            float  b    = objN.x * objN.y * a;
            float3 b1   = float3(1.0f + sgn * objN.x * objN.x * a, sgn * b, -sgn * objN.x);
            float3 b2   = float3(b, sgn + objN.y * objN.y * a, -objN.y);
            objT        = cos(ang) * b1 + sin(ang) * b2;
        } else {
            // [0x0490..0x0584] Mode B (bit31=0): 8+8b Oct Normal + 7+7b Oct Tangent
            float2 octN = float2(ntPack & 0xffu, (ntPack >> 8) & 0xffu) * (2.0f / 255.0f) - 1.0f;
            float2 octT = float2((ntPack >> 16) & 0x7fu, (ntPack >> 23) & 0x7fu) * (2.0f / 127.0f) - 1.0f;
            objN = DecodeOctahedral(octN);
            objT = DecodeOctahedral(octT);
        }
        float bitanSign = ((ntPack >> 30) & 1u) ? -1.0f : 1.0f;       // [0x059c..0x05d4]

        // [0x05e0..0x06cc] Transform N, T, B to World Space (t2 WorldMatrix rows 0..2)
        float3 worldN = mul(objN, (float3x3)g_ObjectTransform.world);
        float3 worldT = mul(objT, (float3x3)g_ObjectTransform.world);
        float3 worldB = cross(worldN, worldT) * bitanSign;

        // [0x06d4..0x073c] Ped Fire / Burn Intensity Ramp from col0.r (t29 +0x16c bit1, +0xf0)
        float fireW0 = 0.0f, fireW1 = 0.0f;
        if ((g_PedInst[pedInstIdx].flags_16c & 2u) != 0u) {
            float pedFire = g_PedInst[pedInstIdx].fireLevel_f0;
            fireW1 = saturate(pedFire * saturate((col0.r - 0.25f)    * (16.0f / 11.0f))); // 1.454545f
            fireW0 = saturate(pedFire * saturate((col0.r - 0.03125f) * (32.0f / 7.0f)));  // 4.571429f
        }

        // [0x0740..0x08fc] Current & Previous Clip-Space Projection (t2 + b0 ViewProj / PrevViewProj)
        float3 worldPos     = mul(float4(objPos, 1.0f), g_ObjectTransform.world).xyz;
        float3 prevWorldPos = mul(float4(objPos, 1.0f), g_ObjectTransform.prevWorld).xyz;
        float4 clipPos      = mul(float4(worldPos, 1.0f), g_CameraCB.viewProj);
        float4 prevClip     = mul(float4(prevWorldPos, 1.0f), g_CameraCB.prevViewProj);
        float4 prevMotion   = float4(0.5f * prevClip.x * g_Viewport.w,
                                    -0.5f * prevClip.y * g_Viewport.h, prevClip.z, prevClip.w);

        // [0x0788..0x0ac0] 256-bit Ped Clothing/Body-Part Visibility Cutout (t19 stride=1280B)
        uint partId0 = uint(visID.x * 255.002f);
        uint partId1 = uint(visID.y * 255.002f);
        uint visRow  = g_PedInst[pedInstIdx].visMaskRow_a0;
        uint2 visSlot = g_DrawItemConfig.visSlots_64;                 // t8[0x64]
        bool hidden  = TestPedVisBit256(g_PedVisTable, visRow, visSlot.x, 0,   partId0);
        if (!hidden) {
            hidden   = TestPedVisBit256(g_PedVisTable, visRow, visSlot.y, 640, partId1)
                    || ((partId1 == 59u) && ((g_DrawItemConfig.flags_58 & 2u) != 0u)); // FP Head Hide
        }
        if (hidden) clipPos = float4(0.0f, 0.0f, -1.0f, 1.0f);        // [0x0a84..0x0ab4] Cull vertex

        // Pack outputs into vout (FP16 via v_pack_b32_f16 / v_fma_mixlo_f16)
        vout = PackPedFireVertexOut(clipPos, worldPos, prevMotion, worldN, worldT, worldB,
                                    objN, objPos, uv0, col0, fireW0, fireW1);
    }

    // ================= PRIMITIVE & NGG EXPORT STAGE [0x0ad4..0x0cb0] =================
    uint packedPrim = 0u;
    if (tidInTG < primCount) {
        // [0x0ae4..0x0b2c] Expand 7+7+7-bit Meshlet triangle indices -> 10+10+10-bit RDNA2 exp prim
        uint rawTri = g_MeshletBuf.Load(primBase + ((primStart + tidInTG) << 2));
        packedPrim  = (rawTri & 0x7fu) | ((rawTri << 3) & 0x1fc00u) | ((rawTri << 6) & 0x7f00000u);
    }

    // [0x0b34..0x0bdc] Guard degenerate counts & send MSG_GS_ALLOC_REQ from lane 0
    bool invalidMeshlet = (vertCount == 0u || primCount == 0u || vertCount > 128u || primCount > 128u);
    uint allocV = invalidMeshlet ? 1u : vertCount;
    uint allocP = invalidMeshlet ? 1u : primCount;
    SetMeshOutputCounts(allocV, allocP);                              // [0x0ba0..0x0bb8] m0=(allocP<<12)|allocV; s_sendmsg
    if (invalidMeshlet) {
        // [0x0bc4..0x0bd4] Emit single culled null-primitive (0x80000000) & exit
        return;
    }

    // [0x0be8..0x0c40] Bounds-checked Primitive Export (out-of-range -> 0x80000000 Null-Prim)
    if (tidInTG < primCount) {
        uint i0 = packedPrim & 0x3ffu, i1 = (packedPrim >> 10) & 0x3ffu, i2 = (packedPrim >> 20) & 0x3ffu;
        if (i0 >= vertCount || i1 >= vertCount || i2 >= vertCount)
            packedPrim = 0x80000000u;                                 // [0x0c2c] RDNA2 Null-Prim bit
        outPrims[tidInTG] = uint3(i0, i1, i2);                        // [0x0c38] exp prim
    }

    // [0x0c48..0x0cb0] Vertex Export (exp pos0 + exp param0..7)
    if (tidInTG < vertCount) {
        outVerts[tidInTG] = vout;
    }
}
```

### 15.1.4 RDNA2 底层指令级黑科技剖析

- **`v_perm_b32(..., 0x0c060500)` 单周期跨 DWORD 24-bit 解包**（`[0x0228]`）：对 8 字节压缩位置，将 `dw1 << 8` 与 `dw0` 喂入字节重排指令，用选择器 `0x0c` 填零、`0x06/0x05` 取 `dw1[15:0]`、`0x00` 取 `dw0[7:0]`，1 条 VALU 周期完成跨 32-bit 边界的 24-bit 整数重组。
- **`v_fma_mixlo_f16` 零转码导出 FP16 切空间矩阵**（`[0x0668..0x06cc]`）：计算世界空间法线/切线/副切线的最后一步 FMA 直接采用混合精度指令 `v_fma_mixlo_f16`，将 FP32 乘加结果单周期四舍五入输出为 FP16，紧接 `v_pack_b32_f16` 塞入 `exp param0..3`，节省 9 条 `v_cvt_f16_f32` 指令。
- **`v_bfrev_b32 v8, 1` 单字构造 `0x80000000` Null-Prim 掩码**（`[0x0bc8]`）：避免 64-bit 立即数编码，用 32-bit 位翻转 `bitrev(1) = 0x80000000`（RDNA2 硬件图元空掩码位）压缩代码体积。

---

## 15.2 镜像反射蒙皮特化 Mesh Shader：`MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped`（1,954 insns）

### 15.2.1 元信息、资源绑定表与 `MSNC` = No-Cull 实证

对比 `MS_VS_PedTransformFire`（`[0x0058..0x0118]`）与本着色器入口（`[0x0028..0x00a8]`），**`MSNC` 前缀的底层真实含义彻底水落石出**：
- `MSNC` **完全移除**了 `slot=4 cb500`（root constants）与 `resource_heap`（`s23`）的可见 Meshlet 间接查询路径；
- 入口 `[0x0048..0x0088]` 仅用 9 条指令直接拿 `dispatchIdx = v5 >> 7` 与 `meshletCount = hdr0 & 0x1ffff` 比较，顺序直通全量 Meshlet（**Mesh Shader No-Cull**），专门用于镜像反射等不共享主相机 Compute 剔除结果队列的副视角渲染 Pass！

| Root 槽位 | 类型 | SGPR | byte 偏移 | 寄存器 | Stride | 实测语义 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| slot 0 | `srv` | `s16` | `0x0020` | `t28` | 416B | `PedInstanceBuffer`（`+0x00..0x0c` 高度渐湿/积水参数，`+0x10` 打包 4x ubyte8 第二渐变层，`+0x4c` 高度渐变倒数，`+0xa0` 服装遮蔽行号，`+0xf0` 火焰强度，`+0x160` 湿润灭焰系数，`+0x16c` bit1 开关，`+0x190` 最小潮湿下限） |
| slot 0 | `srv` | `s16` | `0x00a0` | `t4` | 48B | **`GlobalBonePaletteBuffer`**（每骨骼 48B：LBS 模式为 `float3x4` 矩阵；DQS 模式为 `float4 qReal (16B) + float4 qDual (16B) + float3 scale (12B)`！） |
| slot 0 | `srv` | `s16` | `0x0280` | `t260` | 1B | **`PedDamageDecalProjBuffer`**（`+0xe10` 存 32-bit 启用位掩码；`+528..+1680` 每步 `128B` 共 10 组仿射 UV 投影行向量，按 8 个部位槽 `slot * 16` 索引） |
| slot 0 | `srv` | `s16` | `0x0300` | `t155` | 100B | **`PedOverlayUVTransformTable`**（每项 `0x64 = 100B`，支持 2 套连续纹身/血迹/叠加层 UV 2x3 仿射矩阵与 UV0/UV1 选择位 `dw24 & 0xff0000`） |
| slot 0 | `srv` | `s16` | `0x06e0` | `t13` | 2048B | `GlobalRenderParams`（`+0x2cc` 存 2D 运动矢量屏幕缩放系数 `s[0:1]`） |
| slot 0 | `srv` | `s16` | `0x0760` | `t19` | 1280B | `PedVisibilityBitmaskTable`（同 15.1：20 槽 x 256-bit x 2 表） |
| slot 0 | `srv` | `s16` | `0x0a40` | `t152` | 256B | `PedOverlayLookupIndexTable`（按 `(overlayGroup << 8) + (drawOverlaySlot << 2)` 查 `int32` 索引，`< 0` 表示禁用） |
| slot 0 | `srv` | `s16` | `0x0b20` | `t7` | 48B | `EntityDrawMetadata`（`+4` 低 16 位 `overlayGroup` + 低 4 位 `skinCorrectMode == 11` 开关；`+28` 高 16 位 `pedInstIdx`） |
| slot 1 | `srv` | `s17`->`s18` | `0x0000` | `t8` | 128B | `DrawItemConfig`（`+48` 当前帧骨骼偏移，`+52` 上一帧骨骼偏移，`+72` overlay 槽号，`+88` bit0 静止跳过上帧蒙皮 / bit1 第一人称隐头，`+0x64` 遮蔽槽对，`+0x74`/`+0x78` 当前/上帧骨骼重映射表偏移） |
| slot 1 | `srv` | `s17`->`s18` | `0x0020` | `t20` | 4B | `BoneRemapIndexBuffer`（仅当 `boneRemapOffset != -1` 时启用间接骨骼重映射） |
| slot 1 | `srv` | `s17`->`s18` | `0x0040` | `t9` | 68B | `PerDrawContext`（`+20` `entityDrawIdx`，`+24` `damageZoneBitIdx`） |
| slot 1 | `srv` | `s17`->`s18` | `0x0080` | `t78` | 1B | `MeshletBuffer`（与 15.1 相同二进制结构） |
| slot 1 | `srv` | `s17`->`s18` | `0x00a0` | `t16` | 288B | `ViewportScreenBuffer`（`+68` 屏幕尺寸） |
| slot 1 | `srv` | `s17`->`s18` | `0x00c0` | `t2` | 64B | `ObjectTransformBuffer`（当前帧 & 上一帧世界矩阵） |
| slot 1 | `cbv` | `s17`->`s18` | `0x00e0` | `b0` | 0 | `CameraMatrixCB`（`+0x160` 镜像相机 `MirrorViewProj`；`+0x1a0` 上一帧 `PrevMirrorViewProj`） |
| slot 1 | `cbv` | `s17`->`s18` | `0x0100` | `b1` | 0 | **`MirrorClipPlaneCB`**（`+0x00` 存 `float4 mirrorClipPlane` 用于硬件 `SV_ClipDistance[0]`！） |
| slot 1 | `cbv` | `s17`->`s18` | `0x0120` | `b4` | 0 | `SkinningFeatureCB`（`+8` bit 24 `0x1000000`：**LBS vs DQS 运行时切换位**！`+28` 伤痕投影基准偏移 `damageBaseOff`） |
| slot 3 | `srv` | `s19..s20` | `0x0000` | `t0` | 1B | `UnifiedVertexMegaBuffer`（含 4 组 UV0..UV3、骨骼权重/索引、第二切空间 `2_10_10_10_UNORM`、8B 蒙皮张力微偏移） |

### 15.2.2 五重角色几何变换与镜像裁剪流水线剖析

1. **双模式 4-Bone 蒙皮 + 6-分量蒙皮法线/切线张力校正（`[0x02b0..0x0370]`, `[0x07d4..0x1630]`）**：
   - 顶点流 `+68` 存 8 字节压缩张力属性：`half scale = max(0, f16(dw0[15:0]))`，后 6 字节 `ubyte` 映射到 `[-0.5019608, +0.4980392]` 乘 `scale`，形成两组 3D 骨骼差分权重 `deltaW_T(v39, v38, v36)` 与 `deltaW_B(v35, v34, v33)`（仅当 `(t7[4] & 15) == 11` 时激活）。
   - 根据 `b4[8] & 0x1000000` 运行时分流：
     - **分支 A：4-Bone 线性混合蒙皮（LBS，`[0x08c8..0x0d3c]`）**：加载 4 个 48B 骨骼 `3x4` 矩阵 `M0..M3`，以骨骼 0 位置 `P0` 为基准算差值 `dP_i = P_i - P0`（`i=1,2,3`），得到蒙皮位置 `P_skin = P0 + sum(w_i * dP_i)`，同时用 `deltaW_T` / `deltaW_B` 组合 `dP_i` 形成**切线/副切线皱纹张力偏移**（钳位幅度系数 `min(1.0, 0.9 / length(corr))`，`0x3f666666 = 0.9f`！），再经叉积重正交化得高精度蒙皮法线、切线与第二切线（毛发/衣物各向异性基）。
     - **分支 B：4-Bone 对偶四元数蒙皮 + 非均匀缩放（DQS + Scale，`[0x0d40..0x162c]`）**：每骨骼 48B 为 `(qReal, qDual, scaleXYZ)`；先对 `q1, q2, q3` 与 `q0` 做点积半球符号对齐（`dot(q0, q_i) < 0 ? -1 : +1`，消除最短路径翻转撕裂），混合 `(qR, qD, S)`，按标准对偶四元数旋转平移公式 $p' = S \odot p + 2(q_r \times (q_r \times (S \odot p) + q_{r,w}(S \odot p))) + 2(q_{r,w} q_d - q_{d,w} q_r + q_r \times q_d)$ 变换位置，并逐骨骼算差分 `dP_i` 驱动相同的 `0.9f` 钳位法线/切线张力校正！
2. **双模式上一帧蒙皮与镜像运动矢量（`[0x1630..0x1f28]`）**：
   - 当 `t8[88] & 1 == 0`（动态角色）时，使用上一帧骨骼偏移 `t8[52]` 与上一帧重映射偏移 `t8[0x78]`，严格匹配当前帧的 LBS（`[0x1840..0x19c8]`）或 DQS（`[0x19cc..0x1c64]`）算上一帧局部坐标，经 `PrevWorldMatrix` 和 `PrevMirrorViewProj` 投影后，再乘 `t13[0x2cc] / viewport` 缩放系数（`[0x24a4..0x2524]`）输出精确 2D 镜像运动矢量！
3. **双层高度渐湿与火焰消焰耦合（`[0x1c68..0x1e8c]`）**：
   - 利用角色模型空间 Z 高度（`v3`）计算下身涉水/积水渐变湿度 `wetness = max(minWet, lerp(wLow, wHigh, saturate((z - zMin)/h)) * saturate(1 - (z - zTop)/h))`；在火焰开启时（`t28[0x16c] & 2`），用 `pedWetSuppress * wetness`（`t28[0x160]`）实时抵消火焰烧灼权重 `fireW = saturate(fireW - wetSuppress * wetness)`！
4. **10 通道角色伤痕/血液贴花投影与 2 组纹身/叠加 UV 变换（`[0x1f2c..0x22e0]`）**：
   - 若 `t260[damageBase + 0xe10]` 中对应 `drawBit = (t9[24] + 1) & 31` 未置屏蔽位，以 `zoneIdx = min(7, uint(col0.g * 63.0))` 从 `t260[damageBase + zoneIdx*16 + 528 + k*128]`（`k = 0..9`）加载 10 组 `float3` 仿射系数，对 UV1 计算 `a * u + b * v + c`，输出 10 通道伤痕/血迹/弹孔投影坐标（`param0.zw`, `param7`, `param10`）。
   - 随后查 `t152` 索引 `t155`（stride=100B），连续计算 2 组服装/纹身叠加层 UV（支持按 `dw24 & 0xff0000` 切换 UV0/UV1，按 `dw20 & 0x100` 启用 2x3 仿射矩阵变换），打包输出至 `param2`。
5. **硬件镜像裁剪平面 `SV_ClipDistance[0]`（`[0x24a4..0x252c]`, `[0x2720..0x2728]`）**：
   - 从 `b1[0]` 加载镜像平面方程 `float4 clipPlane`，对最终裁剪空间位置 `clipPos` 计算 `clipDist = dot(clipPos, clipPlane)`，**同时导出硬件光栅化裁剪槽 `exp pos1 clipDist, off, off, off done` 与片元插值槽 `exp param14 clipDist`**，保证角色穿过镜面后方的几何体被硬件精确齐平裁剪！

### 15.2.3 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped [0x0000..0x2738]
// MSNC = Mesh Shader No-Cull (direct sequential meshlet indexing, no cb500 / Bindless vis-list)

struct MirrorPedVertOut {
    float4 clipPos   : SV_Position;     // [0x26b0] exp pos0 (v61..v64), hidden -> (0,0,-1,1)
    float  clipDist0 : SV_ClipDistance0;// [0x2728] exp pos1 (v17) = dot(clipPos, b1.mirrorClipPlane)
    float4 param0    : TEXCOORD0;       // [0x26b8] (uv0.xy, dmgProj[0], dmgProj[1])
    float4 param1    : TEXCOORD1;       // [0x26c0] (worldN.xyz, bitanSign)
    float4 param2    : TEXCOORD2;       // [0x26c8] (overlayUV0.xy, overlayUV1.xy)
    float4 param3    : TEXCOORD3;       // [0x26d0] (1.0, col0.g, col0.b, heightGrad2)
    float4 param4    : TEXCOORD4;       // [0x26d8] (worldPos.xyz, tangent2Sign)
    float4 param5    : TEXCOORD5;       // [0x26e0] (worldT.xyz, fireW0)
    float4 param6    : TEXCOORD6;       // [0x26f0] (worldB.xyz, motionX_scaled)
    float4 param7    : TEXCOORD7;       // [0x26e8] (dmgProj[2..5])
    float4 param8    : TEXCOORD8;       // [0x26f8] (objPos.xyz, motionY_scaled)
    float4 param9    : TEXCOORD9;       // [0x2700] (worldT2.xyz, prevClipW)
    float4 param10   : TEXCOORD10;      // [0x2708] (dmgProj[6..9])
    float4 param11   : TEXCOORD11;      // [0x2710] (uv2.xy, uv3.xy)
    float3 param12   : TEXCOORD12;      // [0x2718] (worldB2.xyz)
    float  param13   : TEXCOORD13;      // [0x2730] (damageZoneIdx_u32)
    float  param14   : TEXCOORD14;      // [0x2720] (clipDist0 copy for PS)
};

[numthreads(128, 1, 1)]
[outputtopology("triangle")]
void MSNC_VS_MirrorReflectionPedTransformSkinD(
    uint tidInTG : SV_GroupIndex,                    // [0x0034..0x005c]
    uint dispatchMeshletIdx : SV_GroupID,            // [0x0028..0x0048] readfirstlane(v5) >> 7
    out vertices MirrorPedVertOut outVerts[128],
    out indices  uint3            outPrims[128])
{
    // [0x0068..0x00d4] MSNC Direct Sequential Meshlet Indexing (NO cb500 / NO Bindless culling)
    uint2 hdr        = g_MeshletBuf.Load2(0);
    uint  meshletCnt = hdr.x & 0x1ffffu;
    uint  descOff    = (dispatchMeshletIdx < meshletCnt) ? ((dispatchMeshletIdx << 4) | 12u) : 12u;
    uint2 desc01     = g_MeshletBuf.Load2(descOff);
    uint  vertCount  = (desc01.x & 0x7fu) + 1u;
    uint  primCount  = ((desc01.x >> 7) & 0x7fu) + 1u;
    uint  primStart  = ((desc01.x << 1) & 0x10000u) | (desc01.y >> 16);
    uint  primBase   = ((hdr.x << 4) & 0x1ffff0u) | 12u;

    MirrorPedVertOut vout;
    if (tidInTG < vertCount)
    {
        // [0x00d8..0x0234] Remap uint16 vIdx & Unpack 24+24+16-bit Axis-Swizzled Position
        uint vIdx = FetchVertRemapIndex(g_MeshletBuf, primBase, hdr.y, desc01, tidInTG);
        float3 objPos = UnpackPos64(g_VertexMegaBuf, vIdx);

        // [0x0234..0x07d4] Load Skin Weights (t0+24), Bone Indices (t0+32), 8B Wrinkle Delta (t0+68),
        //                  UV0..UV3, Dual-Mode Normal/Tangent, 2_10_10_10 Secondary Tangent, Color, VisID
        float4 boneW   = LoadUNORM8x4(GetStreamByteAddr(g_VertexMegaBuf.Load(24), vIdx));
        boneW         /= (boneW.x + boneW.y + boneW.z + boneW.w);     // [0x07d4..0x0854] Normalize
        uint4  boneIdx = LoadBoneIndices4(g_VertexMegaBuf, vIdx);
        float3 deltaWT = 0.0f, deltaWB = 0.0f;
        if ((g_EntityDrawMeta[drawIdx].dw1 & 15u) == 11u) {           // [0x02b0..0x0370, 0x07d8..0x0814]
            UnpackWrinkleDelta6(g_VertexMegaBuf, vIdx, deltaWT, deltaWB);
        }
        float2 uv0, uv1, uv2, uv3; float3 objN, objT, objT2, col0; float2 visID;
        float  bitanSign, bitan2Sign;
        UnpackPedAttributes(g_VertexMegaBuf, vIdx, uv0, uv1, uv2, uv3,
                            objN, objT, bitanSign, objT2, bitan2Sign, col0, visID);
        float3 objB  = cross(objN, objT)  * bitanSign;                // [0x0838..0x0884]
        float3 objB2 = cross(objN, objT2) * bitan2Sign;

        // [0x087c..0x1630] Dual-Mode 4-Bone Skinning (b4[8] bit 24: 0=LBS, 1=DQS+Scale)
        bool useLBS = ((g_SkinCB.flags_08 & 0x01000000u) == 0u);
        uint4 curBones = RemapBonesIfValid(boneIdx, g_DrawItemConfig.boneRemapOff_74)
                       + g_DrawItemConfig.curBoneBase_30;
        float3 skinPos, skinN, skinT, skinT2;
        if (useLBS) {
            // [0x08c8..0x0d3c] 4-Bone Linear Blend Skinning (3x4 matrices, stride=48B)
            float3x4 M0 = g_BonePalette.LoadMat3x4(curBones.x);
            float3x4 M1 = g_BonePalette.LoadMat3x4(curBones.y);
            float3x4 M2 = g_BonePalette.LoadMat3x4(curBones.z);
            float3x4 M3 = g_BonePalette.LoadMat3x4(curBones.w);
            float3 p0 = mul(float4(objPos, 1.0f), M0);
            float3 d1 = mul(float4(objPos, 1.0f), M1) - p0;
            float3 d2 = mul(float4(objPos, 1.0f), M2) - p0;
            float3 d3 = mul(float4(objPos, 1.0f), M3) - p0;
            skinPos = p0 + boneW.y * d1 + boneW.z * d2 + boneW.w * d3;

            float3x3 R = (float3x3)M0 * boneW.x + (float3x3)M1 * boneW.y
                       + (float3x3)M2 * boneW.z + (float3x3)M3 * boneW.w;
            // Wrinkle tangent/bitangent tension correction clamped to max 0.9 magnitude [0x0adc..0x0d38]
            float3 cT = d1 * deltaWT.x + d2 * deltaWT.y + d3 * deltaWT.z;
            float3 cB = d1 * deltaWB.x + d2 * deltaWB.y + d3 * deltaWB.z;
            cT *= min(1.0f, 0.9f * rsqrt(dot(cT, cT)));
            cB *= min(1.0f, 0.9f * rsqrt(dot(cB, cB)));
            skinT  = normalize(mul(objT,  R) + cT);
            float3 sB = normalize(mul(objB,  R) - cB);
            skinN  = normalize(cross(sB, skinT));
            skinT2 = normalize(mul(objT2, R) + cT);
        } else {
            // [0x0d40..0x162c] 4-Bone Dual Quaternion Skinning + Non-Uniform Scale (48B/bone)
            // Hemisphere sign flip: s_i = (dot(q0, q_i) < 0) ? -1 : +1 [0x0e54..0x0f3c]
            DualQuatScale B0 = g_BonePalette.LoadDQS(curBones.x);
            DualQuatScale B1 = g_BonePalette.LoadDQS(curBones.y);
            DualQuatScale B2 = g_BonePalette.LoadDQS(curBones.z);
            DualQuatScale B3 = g_BonePalette.LoadDQS(curBones.w);
            float s1 = (dot(B0.qR, B1.qR) < 0.0f) ? -1.0f : 1.0f;
            float s2 = (dot(B0.qR, B2.qR) < 0.0f) ? -1.0f : 1.0f;
            float s3 = (dot(B0.qR, B3.qR) < 0.0f) ? -1.0f : 1.0f;
            float4 qR = B0.qR*boneW.x + B1.qR*(boneW.y*s1) + B2.qR*(boneW.z*s2) + B3.qR*(boneW.w*s3);
            float4 qD = B0.qD*boneW.x + B1.qD*(boneW.y*s1) + B2.qD*(boneW.z*s2) + B3.qD*(boneW.w*s3);
            float3 sc = B0.sc*boneW.x + B1.sc*boneW.y + B2.sc*boneW.z + B3.sc*boneW.w;
            skinPos = TransformDQS(objPos * sc, qR, qD);
            // Per-bone DQS delta positions for identical 0.9f clamped wrinkle correction [0x11c0..0x162c]
            ApplyDQSWrinkleCorrection(objPos, objT, objB, objT2, B0, B1, B2, B3, qR, deltaWT, deltaWB,
                                      skinN, skinT, skinT2);
        }

        // [0x1630..0x1c64] World Transform & Previous-Frame Skinning (LBS [0x1840..0x19c8] / DQS [0x19cc..0x1c64])
        float3 worldPos = mul(float4(skinPos, 1.0f), g_ObjectTransform.world).xyz;
        float3 worldN   = mul(skinN * bitanSign, (float3x3)g_ObjectTransform.world);
        float3 worldT   = mul(skinT,  (float3x3)g_ObjectTransform.world);
        float3 worldT2  = mul(skinT2, (float3x3)g_ObjectTransform.world);
        float3 worldB   = cross(worldT,  worldN) * bitanSign;
        float3 worldB2  = cross(worldT2, worldN) * bitan2Sign;

        float3 prevSkinPos = EvalPrevFrameSkin(useLBS, objPos, boneW, boneIdx, g_DrawItemConfig);

        // [0x1c68..0x1e8c] Height Wetness Ramp, Wet-Suppressed Fire Weight & Mirror ViewProj
        float wetness = EvalHeightWetness(g_PedInst[pedInstIdx], objPos.z);
        float fireW0 = 0.0f, fireW1 = 0.0f;
        if ((g_PedInst[pedInstIdx].flags_16c & 2u) != 0u) {
            float pedFire = g_PedInst[pedInstIdx].fireLevel_f0;
            float wetSupp = g_PedInst[pedInstIdx].wetFireSuppress_160;
            fireW1 = saturate(saturate(pedFire * saturate((col0.r - 0.25f)    * 1.454545f)) - wetSupp * wetness);
            fireW0 = saturate(saturate(pedFire * saturate((col0.r - 0.03125f) * 4.571429f)) - wetSupp * wetness);
        }
        float4 clipPos  = mul(float4(worldPos, 1.0f), g_CameraCB.mirrorViewProj);
        float4 prevClip = ((g_DrawItemConfig.flags_58 & 1u) == 0u)
                        ? mul(mul(float4(prevSkinPos, 1.0f), g_ObjectTransform.prevWorld), g_CameraCB.prevMirrorViewProj)
                        : clipPos;

        // [0x1f2c..0x20c4] 10-Channel Ped Damage/Blood Decal Affine UV Projection (t260)
        uint  dmgZone   = min(7u, uint(col0.g * 63.0f));
        float dmgProj[10] = { uv1.x, uv1.y, 0,0,0,0,0,0,0,0 };
        if ((g_PedDamageBuf.Load(g_SkinCB.dmgBase + 0xe10) & (1u << ((g_PerDrawCtx.dmgBit + 1u) & 31u))) == 0u) {
            [unroll] for (uint k = 0; k < 10; ++k) {
                float3 row = asfloat(g_PedDamageBuf.Load3(g_SkinCB.dmgBase + dmgZone * 16 + 528 + k * 128));
                dmgProj[k] = row.x * uv1.x + row.y * uv1.y + row.z;
            }
        }

        // [0x20c4..0x22e0] Dual Ped Overlay/Tattoo UV Affine Transforms (t152 -> t155, stride=100B)
        float2 ovUV0 = EvalOverlayUV(g_OverlayIdxTbl, g_OverlayTable, overlayGroup, slot, 0, uv0, uv1);
        float2 ovUV1 = EvalOverlayUV(g_OverlayIdxTbl, g_OverlayTable, overlayGroup, slot, 1, uv0, uv1);

        // [0x22e0..0x24f0] 256-bit Ped Visibility Cutout (identical to 15.1, hidden -> (0,0,-1,1))
        if (IsPedPartHidden(visID, pedInstIdx, g_DrawItemConfig, g_PedVisTable))
            clipPos = float4(0.0f, 0.0f, -1.0f, 1.0f);

        // [0x24a4..0x252c] Hardware Mirror Clip Plane SV_ClipDistance[0] (b1[0]) & Motion Scaling
        float clipDist0 = dot(clipPos, g_MirrorClipPlaneCB.plane0);   // [0x250c..0x252c]
        float2 motionXY = float2(0.5f * prevClip.x * (g_GlobalParams.motionScaleX / g_Viewport.w) * g_Viewport.w,
                                -0.5f * prevClip.y * (g_GlobalParams.motionScaleY / g_Viewport.h) * g_Viewport.h);
        vout = PackMirrorPedOut(clipPos, clipDist0, ...);
    }

    // [0x2530..0x2738] Identical NGG 7b->10b prim expand, MSG_GS_ALLOC_REQ, 0x80000000 Null-Prim,
    //                  exp pos0, exp pos1 (SV_ClipDistance0!), exp param0..14
    ExportMeshletAndMirrorClip(tidInTG, vertCount, primCount, primBase, primStart, vout, outVerts, outPrims);
}
```

### 15.2.4 RDNA2 底层指令级黑科技剖析

- **单着色器运行期 LBS / DQS 双内核共享与极简分支预测**：通过 `b4[8] & 0x1000000` 在 Wave 内保持完全一致的标量分支（`s_cbranch_vccz`），使远景低 LOD 角色走 4-Bone LBS、近景/高精度关节（肩部/手腕）走 4-Bone DQS+Scale，无需两倍管线状态对象（PSO）爆炸。
- **双路导出 `exp pos1`（硬件 ClipDistance）+ `exp param14`**：`[0x2720..0x2728]` 将同一个 `v17` 既写入 `pos1.x` 触发 RDNA2 光栅化前硬件裁剪器，又写入 `param14.x` 供片元着色器做镜面边缘羽化/深度偏移，零额外计算。

---

## 15.3 微光学 PBR 延迟着色三路结构对齐 Diff 矩阵（相对 `RETROREFLECTION` 基线）

基于 Python Opcode 序列宏块对齐，3 枚新着色器均编译自卷二 `dir06` 同一套 RAGE 9 `TL_PS_NoDir_PBR_MATERIAL_*` 延迟 Uber-Shader（公共骨架含：12+12b 八面体法线解包、级联大气雾、16-Slice 环境 LUT、水下双层流动焦散、8x8 3D Light-Tile Wave32 DPP 标量化循环、4 类面积光 + 虚拟阴影图块、弯折法线锥交集遮蔽与双 MRT 输出）。下表精准剥离 3 枚变体相对于基线 `RETROREFLECTION`（3,485 insns, 52 资源）的全部独占注入点：

| 管线注入阶段 | 基线 `RETROREFLECTION` | `EYE_RETROREFLECTION` (5,277, `+1,792`) | `BLURTRANSMISSION` (3,810, `+325`) | `CLEARCOAT_ANISOTROPY` (3,661, `+176`) |
| :--- | :--- | :--- | :--- | :--- |
| **独占资源增量** | 基线（含 `slot1 t412` 车灯） | **`+12`**：`b6`, `s7`, `t127`, `t125`, `t126`, `t93`, `t128`, `t41`, `t94`, `t50`, `t74`, `t119` | **`+4,-1`**：`+t164`, `+t37`, `+t119`, `+slot1 t413`, `-slot1 t412` | **`+2,-1`**：`+t41`, `+t119`, `-slot1 t412` |
| **注入点 A：材质解包与光学预处理** | `0x04c8..0x05fc` (Rodrigues 旋转) | **`0x04b4..0x0eb4` (+420)**：眼球 3D 基 + `t128` 泪膜法线 + 虹膜圆锥 + `t50` 死分支 9-tap + 瞳孔压暗；**`0x1120..0x1ad8` (+265)**：各向异性 + `t93` SSS + `n=1.5` 内反射变暗 | `0x0104` 读 `t119` 透射色；移除 Rodrigues 旋转（`-62`）；恢复 Sheen（`0x0890..0x091c`） | **`0x04ec..0x0680`** + **`0x089c..0x0e6c` (+136)**：切线 + 独立清漆法线 + 双 IOR 动态 $\eta$ 变暗 + IGN 随机层 |
| **注入点 B：光源循环内多代表点与粗糙度偏置** | 单反射代表点 | **`0x282c..0x4a18` (+429 累计)**：同步更新基底/角膜/照膜/泪膜粗糙度；面积光 3~4 路代表点 | 基本一致（保留基础单代表点 + 面积光 Sheen 系数） | **`0x1c4c..0x1e64`, `0x2a90..0x2fd4` (+33)**：更新各向异性+清漆粗糙度；面积光双路代表点 |
| **注入点 C：直接光微光学 BRDF 核** | `0x3aac..0x3f98` (玻璃微珠逆反射) | **`0x522c..0x5e40` (+347)**：Burley + 虹膜各向异性 GGX + 角膜清漆 + **Bindless 照膜 LUT 逆反射 + 瞳孔光阑** + **`n=1.33` 泪膜 Belcour-Barla 干涉** | `0x3c60..0x3f3c` (-40)：纯基础 PBR + Sheen（移除逆反射） | **`0x3f2c..0x44c4` (+36)**：Heitz 各向异性 GGX + 独立法线清漆双瓣 + `1 - F_coat` 能量守恒 |
| **注入点 D：间接 IBL、虚拟补光与透射合成** | `0x42d4..0x4530` (单路车灯逆反射) | **`0x5e9c..0x63bc` (+148)**：`t74/t94` 泪膜 IBL + `t41`；**`0x64e0..0x6b14` (+192)**：眼睑 AO + **车灯 & 相机同轴双路照膜逆反射**；`0x6ec4..0x7004` SSS 分离输出 | **`0x4624..0x50e0` (+468)**：移除车灯（`-106`），新增 **128x128x8 蓝噪声 + 2x2 双边 Reservoir 重采样 + `R9G9B9E5` 透射能量守恒合成** | **`0x4514..0x47e4` (+60)**：双 BRDF LUT + `t40/t41` IGN 随机层清漆/基底 IBL；移除车灯（`-106`） |

---

## 15.4 眼球五重微光学与视网膜照膜逆反射内核：`TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION`（5,277 insns）

![图 8 · 四大微光学 PBR 物理光路对比图](../figures/fig08_micro_optics_pbr_4models.svg)

### 15.4.1 独占资源映射表（+12 项全解）

| 资源 | 槽位与字节偏移 | Stride / DW | 实测语义与字段布局 |
| :--- | :--- | :--- | :--- |
| `GBuffer_EyeExt` (`t119`) | `slot0 0x13c0` (`tbl_off=0x4f0`) | 4 / 8 (2D) | `.r,.g` 拼出 **11-bit `eyeInstanceId = ((g_u8 & 7) << 8) \| r_u8`**（`0x7ff` = 非眼球）；`g_u8 & 8` 控制 `irisMask` 屏蔽；`.b` = `irisMask`（角膜/虹膜权重） |
| `EyeInstanceBuf` (`t125`) | `slot0 0x03e0` (`tbl_off=0x0f8`) | 32B / 4 | 每眼球 32B：`+0` `float3 eyeSideRef`；`+12` `float3 eyeForward`（光轴）；`+24` `int eyeTapetumIdx`（`-1` 禁用）；`+28` `float pupilRetroEnable`（`>0` 激活） |
| `EyeTapetumLUTBuf` (`t126`) | `slot0 0x0420` (`tbl_off=0x108`) | 16B / 4 | `+8` `uint tapetumTexBindlessHandle`（Bindless 2D 物种光谱 LUT 句柄，`0` 禁用）；`+12` `float speciesLUT_U`（物种行 U 坐标） |
| `EyeSpeciesParamBuf` (`t127`) | `slot0 0x0120` (`tbl_off=0x048`) | 324B / 4 | `+312` `float tapetumAngleScale`（`(1 - LdotV)` 映射至 LUT V 坐标的缩放系数）；`+316` `float tapetumIntensity`（物种照膜反光强度） |
| `EyeMicroNormalTex` (`t128`) | `slot0 0x05c0` (`tbl_off=0x170`) | 4 / 8 (2D) | 巩膜/眼表泪膜微扰法线细节图（仅在 `irisMask < 1.0` 巩膜区域采样） |
| `EyeOpticalCB` (`b6`) | `slot0 0x15c0` (`tbl_off=0x570`) | CBV / 4 | `+16` 全局照膜增益；`+48` 泪膜干涉权重；`+56` `(normalStrength, normalUVScale)`；`+64` `(irisRoughness, irisAniso, irisF0Tint, tearFilmThicknessNm)`；`+80` `(irisRadiusScale, irisConcavity, irisCurvePow)`；`+92` `eyeRetroRoughness` |
| `SSSProfileTable` (`t93`) | `slot0 0x05a0` (`tbl_off=0x168`) | 48B / 4 | 由 `t13[0x5dc]` 索引：`+16` 3 通道散射半径 `radiusRGB`；`+32` `sssAlbedoSplitMode`（0/1/2）；`+44` 吸收系数 `absorbScale` |
| `BlueNoiseArray` (`t50`) | `slot0 0x1120` (`tbl_off=0x448`) | 4 / 8 (2DArr) | 64x64 2D 蓝噪声数组，用于 `[0x0b14..0x0e14]` 9-tap 屏幕空间 Albedo 散射模糊（见下述死分支实证） |
| `ThinFilmSpecLUT` (`t94`) | `slot0 0x10e0` (`tbl_off=0x438`) | 4 / 8 (2D) | Belcour-Barla 2-行傅里叶 CIE 薄膜干涉光谱 LUT（用于泪膜 `n=1.33` 直接光与 IBL 虹彩） |
| `ThinFilmIBLLUT` (`t74`) | `slot0 0x1300` (`tbl_off=0x4c0`) | 4 / 8 (2D) | Belcour-Barla IBL 预积分粗糙度/角度 LUT |
| `SecondaryReflTex` (`t41`) | `slot0 0x0640` (`tbl_off=0x190`) | 4 / 8 (2D) | 第二层反射环境贴图（给外层泪膜/角膜镜面反射路由） |
| `HeadlightRetroBuf` (`t412`) | `slot1 0x0040` (`tbl_off=0x010`) | 16B / 4 | 玩家/载具车灯色彩 `(rgb, intensity)`（同基线，但此处驱动物种照膜 LUT 逆反射） |

### 15.4.2 五重物理光学方程逐层拆解

1. **眼球局部坐标系、巩膜微法线与虹膜凹面重建（`[0x05dc..0x0a38]`）**：
   - 当 `eyeInstanceId != 0x7ff` 时，对 `(eyeSideRef, eyeForward)` 执行 Gram-Schmidt 正交化得到右轴 `eyeRight` 与上轴 `eyeUp`。
   - **巩膜泪膜扰动**（`[0x06a0..0x075c]`）：在 `irisMask < 1.0` 处按 `b6[56]` 采样 `t128`，将扰动法线按 `1 - irisMask` 叠加到 `N_cornea` 上。
   - **虹膜圆锥碗面与径向纤维切线**（`[0x0898..0x0a38]`）：当 `irisMask > 5/255`（`0x3ca0a0a1 = 0.01960784f`），将虹膜局部坐标 `uv = GBuffer2.gb * 2 - 1` 映射至径向单位矢量 $R_{\text{dir}} = \text{normalize}(u \cdot \text{eyeRight} + v \cdot \text{eyeUp})$，以径向幂次曲线 $t = \text{saturate}(s_0 \cdot \|uv\|)^{s_2}$ 将虹膜法线向瞳孔中心弯折：
     $$N_{\text{iris}} = \text{normalize}\!\Big(N_{\text{eye}} + s_1 (1 - t)\cdot (-R_{\text{dir}} - N_{\text{eye}})\Big), \qquad N_{\text{base}} = \text{normalize}\big(\text{lerp}(N_{\text{surface}}, N_{\text{iris}}, \text{irisMask})\big)$$
     同时重正交化径向切线 $T_{\text{iris}} = \text{normalize}(-R_{\text{dir}} - (-R_{\text{dir}}\cdot N_{\text{iris}})N_{\text{iris}})$，将表面特性字设为 `0xe27`（激活虹膜纤维各向异性 `b6[64].y` 与虹膜 F0 染色 `b6[64].z`）。
2. **编译器静态常量折叠的 9-Tap 蓝噪声 Albedo 模糊模板（`[0x0a88..0x0e1c]`）**：
   - 汇编 `[0x0aa0]` 实测出现 `v_log_f32 v34, 0; v_mul v34, 0.2, v34; v_exp v34, v34`（即 HLSL 中某标量模糊强度常量在当前变体编译期被设为 `0.0`，经 `pow(0.0, 0.2) = 0.0` 传播后使 `0x0af8: v_cmp_lt_f32 0, v34` 恒假）；分支体内完整保留了基于 `t50`（64x64 蓝噪声数组）+ LCG 哈希 + 2 轮 x 4 路展开的 8+1=9-tap 屏幕空间 Albedo 散射模糊循环（乘 `0x3de38e39 = 1/9`）。
3. **瞳孔吸光压暗、`n=1.5` 固定角膜内反射变暗与巩膜 SSS（`[0x0e20..0x1ad8]`）**：
   - **瞳孔压暗**（`[0x0e3c..0x0eb4]`）：用 Rec.709 亮度算 `pupilMask = saturate((luma - 0.002) * 333.3333)`，防止极黑瞳孔产生异常漫反射与基底高光，并将虹膜 `F0` 按 `b6[64].z * irisMask` 向 `albedo` 染色。
   - **固定 $n = 1.5$ 角膜内反射变暗**（`[0x1714..0x17f0]`）：使用 Lekner-Dorf 折射率 $\eta = 1.5$ 闭式公式（$\eta+1 = 2.5, 1-\eta = -0.5$）：
     $$F_{0,\text{cornea}} = \text{lerp}\!\left(F_0,\; \text{saturate}\!\left(\frac{2.5\sqrt{F_0} - 0.5}{2.5 - 0.5\sqrt{F_0}}\right)^2,\; 1 - \text{wetMask}\right)$$
   - **巩膜次表面轮廓**（`[0x158c..0x1640]`）：由 `t93` 计算三通道归一化散射因子 $e_c = \exp\!\left(-\frac{s_0}{3 r_c}\right)$（`0xbef6384f = -1/(3\ln 2)`）及 $\frac{1}{4}e_c(e_c^2 + 3)$；并通过 `t93[+32]` 控制 `MRT0 / MRT1` 的 Albedo Split 模式（`0/1/2`）。
4. **动物/人眼视网膜照膜（Tapetum Lucidum）Bindless LUT 逆反射 + 瞳孔孔径光阑截断（`[0x55a0..0x5878]`, `[0x654c..0x6b14]`）**：
   - 在直接光、车灯（`cb5[0x1a0]`, `t412`）与**相机同轴闪光（`cb5[0x1c0]`，光线方向 $L = V$）**三处完全复现同一物理核：
   - 沿眼球光轴 $N_{\text{eye}}$ 执行与基线相同的 $n = 1.5$ 晶状体折反射微珠模型（Snell $\cos\theta_t = \sqrt{\max(0, 1 - \frac{4}{9}(1 - (N_{\text{eye}}\cdot L)^2))}$、以 $L\cdot V$ 为中心的 GGX 分布与三项 Smith $G_1$、双界面透射 $T = 0.96(1 - (1-c)^5)$）。
   - **核心差异（`[0x5790..0x5874]`, `[0x6714..0x67f8]`, `[0x6a18..0x6b00]`）**：当 `tapetumHandle != 0` 时，通过 Wave32 Waterfall 循环从 `ResourceHeap` 采样 2D 物种光谱 LUT：
     $$C_{\text{tapetum}} = \text{TapetumLUT}\big(u = \text{speciesU},\; v = \text{saturate}((1 - L\cdot V) \cdot \text{angleScale})\big)$$
     再以瞳孔正弦参数 $r_p = \text{t125[+28]}$（`v10`）算出临界余弦 $c_{\min} = \sqrt{\max(0, 1 - r_p^2)}$，对入射折射角与出射视角同时施加**双向光阑 Smoothstep 截断**：
     $$C_{\text{eff}} = C_{\text{tapetum}} \cdot \text{smoothstep}(c_{\min}, 1.0, N_{\text{eye}}\cdot V) \cdot \text{smoothstep}(c_{\min}, 1.0, \cos\theta_t)$$
     精准刻画“仅当光源与视线同时落在瞳孔张角锥内时，猫眼/鹿眼/鳄鱼眼/人眼红眼才会骤然亮起”的真实几何光学现象！
5. **眼表水膜 $n = 1.33$ Belcour-Barla 薄膜干涉与眼睑 AO（`[0x5b70..0x5e30]`, `[0x5f44..0x614c]`, `[0x64e0..0x6544]`）**：
   - 将水折射率 $n = 1.33$ 写死为常量：$-1/n^2 = -0.5653231$（`0xbf10b903`），空气-水 $F_0 = \left(\frac{1.33-1}{1.33+1}\right)^2 = 0.02005932$（`0x3ca45370`），角膜-水内反射使用 `0.02` + `0.98 * F5`，调用 `t94` 2-行傅里叶 CIE LUT 并乘 `XYZ_TO_CIERGB` 矩阵合成泪膜彩色光泽；IBL 阶段同步采样 `t74` + `t94`。
   - 眼睑环境光遮蔽（`v26 = (GBuffer3.r & 63) / 63.0`，`0x3c820821 = 1/63`）：直接光乘 `saturate(ao + 0.2)`（`[0x5ebc]`），间接漫反射乘 `saturate(ao + 0.5)`（`[0x64e4]`），间接镜面乘 `saturate(ao^{1.5} + 0.25)`（`[0x64e0..0x6538]`）。

### 15.4.3 带精确 PC 溯源的完整 HLSL 伪代码（独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION_42ad1e50_Wrapped
// Hook A [0x04b4..0x1ad8], Hook B [0x5210..0x5e64], Hook C [0x5e98..0x6b14]

// [0x5790..0x5874] / [0x6714..0x67f8] / [0x6a18..0x6b00] Tapetum Lucidum LUT + Pupil Aperture Cutoff
float3 EvalTapetumSpectrumAndAperture(
    uint   bindlessTexHandle, float speciesU, float angleScale,
    float  pupilSinRadius, float LdotV, float NeyeDotV, float cosThetaT)
{
    if (bindlessTexHandle == 0u) return float3(0.0f, 0.0f, 0.0f);
    // Wave32 Waterfall Scalarization over Bindless ResourceHeap [0x57c8..0x57f8]
    Texture2D<float3> lutTex = ResourceDescriptorHeap[bindlessTexHandle];
    float  vCoord  = saturate((1.0f - LdotV) * angleScale);
    float3 specCol = lutTex.SampleLevel(g_LinearClampSampler, float2(speciesU, vCoord), 0.0f);

    // Dual-pass pupil aperture smoothstep cutoff [0x5804..0x5870]
    float cMin = sqrt(saturate(1.0f - pupilSinRadius * pupilSinRadius));
    float wV   = smoothstep(cMin, 1.0f, NeyeDotV);
    float wT   = smoothstep(cMin, 1.0f, cosThetaT);
    return specCol * (wV * wT);
}

// [0x5b70..0x5e30] Water Tear-Film (n = 1.33) Belcour-Barla Airy Thin-Film Interference
void ApplyTearFilmIridescence(
    float3 N_tear, float3 L_tear, float3 H_tear, float NdotV_tear,
    float  alpha_tear, float lightAreaTerm, float filmThicknessNm,
    float  filmBlend, float filmWeight, float3 lightColor,
    inout float3 diffBRDF, inout float3 specBRDF, inout float3 sheenBRDF)
{
    float LdotH = saturate(dot(L_tear, H_tear));
    float NdotH = saturate(dot(N_tear, H_tear));
    float NdotL = saturate(dot(N_tear, L_tear));

    // Snell in water tear film: 1 / n_water^2 = 1 / 1.33^2 = 0.5653231 [0x5b78..0x5bd4]
    float cosTheta2 = sqrt(max(0.0f, 1.0f - 0.5653231f * (1.0f - LdotH * LdotH)));
    float opdUV     = (filmThicknessNm * cosTheta2) * (1.0f / 3.0f);  // [0x5c0c..0x5c24]

    // Sample 2-row Fourier CIE spectral LUT t94 (0x10e0) [0x5c48..0x5c54]
    float3 S0 = g_ThinFilmSpecLUT.SampleLevel(g_LinearClampSampler, float2(opdUV, 0.0f), 0.0f).rgb * 4.0f - 2.0f;
    float3 S1 = g_ThinFilmSpecLUT.SampleLevel(g_LinearClampSampler, float2(opdUV, 1.0f), 0.0f).rgb * 4.0f - 2.0f;

    // Air-water Fresnel F0 = 0.02005932 (n=1.33), water-cornea F0 = 0.02 [0x5c74..0x5cdc]
    float F5_out = pow(1.0f - LdotH, 5.0f);
    float F5_in  = pow(1.0f - cosTheta2, 5.0f);
    float R12    = 0.02005932f + (1.0f - 0.02005932f) * F5_out;       // 0x3ca45370
    float T12    = 1.0f - R12;
    float R23    = 0.02f + 0.98f * F5_in;                             // 0x3ca3d70a, 0x3f7ae148
    float rProd  = sqrt(R12 * R23);
    float R_avg  = R12 + (T12 * T12 * R23) / (1.0f - R12 * R23);
    float amp    = ((T12 * T12 * R23) / (1.0f - R12 * R23) - T12) * rProd;

    // Airy XYZ -> CIE RGB (2.370674, -0.9000405, -0.4706338 ...) [0x5d3c..0x5d90]
    float3 xyz   = R_avg + amp * (S0 + rProd * S1);
    float3 F_rgb = saturate(mul(XYZ_TO_CIERGB, xyz));
    float3 F_eff = lerp(0.02f + 0.98f * F5_out, F_rgb, filmBlend);

    // Tear-film GGX specular lobe + energy-conserving attenuation of underlying layers [0x5da8..0x5e2c]
    float  D_V_norm = EvalIsotropicGGX_AreaNorm(NdotL, NdotV_tear, NdotH, LdotH, alpha_tear, lightAreaTerm);
    float3 T_film   = 1.0f - F_eff * filmWeight;
    specBRDF  = specBRDF * T_film + (F_eff * filmWeight * D_V_norm) * lightColor;
    diffBRDF *= T_film;
    sheenBRDF *= T_film;
}

// [0x6820..0x6b14] Camera-Coaxial Eye Retroreflection Source (cb5[0x1c0], L = V)
void EvalCameraCoaxialEyeRetro(
    float3 camToPos, float3 N_eye, float3 V, float NeyeDotV,
    float  alpha_eye, float retroStrength, float globalGain,
    uint   tapetumHandle, float speciesU, float angleScale, float pupilSinRadius,
    inout float3 specAccum)
{
    if (globalGain <= 0.0f) return;                                   // [0x6820..0x682c]
    float  dist   = length(camToPos);
    float3 L      = -camToPos / dist;                                 // Coaxial with camera ray (L == V)
    float4 rangeP = g_LightingCB.eyeCamRetroParams;                   // cb5[0x1c0]: (dMin, dMax, intMin, intMax)
    float  fade   = lerp(rangeP.z, rangeP.w, saturate((dist - rangeP.x) / (rangeP.y - rangeP.x)));

    float  NdotL_e = saturate(dot(N_eye, L));
    float  LdotV   = saturate(dot(L, V));
    float  cosT    = sqrt(max(0.0f, 1.0f - 0.4444445f * (1.0f - NdotL_e * NdotL_e)));
    float  brdf    = EvalGlassBeadRetroreflection(N_eye, V, L, NeyeDotV, alpha_eye, retroStrength, 0.0f);
    float3 tapCol  = EvalTapetumSpectrumAndAperture(tapetumHandle, speciesU, angleScale,
                                                    pupilSinRadius, LdotV, NeyeDotV, cosT);
    specAccum += (globalGain * fade * brdf) * tapCol;                 // [0x6b04..0x6b10]
}
```

### 15.4.4 RDNA2 底层指令级黑科技剖析

- **Wave32 Waterfall Bindless 标量化采样**（`[0x57c8..0x57f8]`, `[0x6750..0x6780]`, `[0x6a58..0x6a88]`）：当同一 32 像素 Wave 同时覆盖不同动物/角色的眼球（各自拥有不同的 Bindless 照膜 LUT 句柄 `v12`）时，编译器生成经典 `v_readfirstlane -> v_cmpx_eq -> s_load_dwordx8(ResourceHeap) -> image_sample_lz -> s_andn2_wrexec_b32` 瀑布循环，确保非一致描述符也能无崩溃、最高带宽采样。
- **单分支位掩码双态共用（`v96 = 0x623` 巩膜 vs `0xe27` 虹膜）**：用一个寄存器中的 bit 2（各向异性 GGX 开关）和 bit 11（瞳孔吸光/虹膜 F0 染色开关）驱动整段 5,277 指令的眼球微光学，使巩膜与虹膜共享同一光栅化 DrawCall 而零接缝过渡。

---

## 15.5 空间双边蓄水池重采样模糊透射内核：`TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION`（3,810 insns）

### 15.5.1 独占资源映射表（+4 / -1 项）

| 资源 | 槽位与字节偏移 | Stride / DW | 实测语义与数据结构 |
| :--- | :--- | :--- | :--- |
| `TransmissionAlbedoTex` (`t119`) | `slot0 0x13c0` (`tbl_off=0x4f0`) | 4 / 8 (2D) | `.rgb` (`v[2:4]`) = 磨砂玻璃/毛玻璃/半透明介质的**透射吸收染色 `transmissionColor.rgb`** |
| `BlueNoise3DBuf` (`t37`) | `slot0 0x0520` (`tbl_off=0x148`) | 4B / 4 | **128x128x8 时空蓝噪声缓冲**，索引为 `(x & 0x7f) \| ((y & 0x7f) << 7) \| ((frameIdx & 7) << 14)`，每字低 3 字节为 `(jitterX, jitterY, rngSeed)` |
| `TransSampleGeomBuf` (`t164`) | `slot0 0x0380` (`tbl_off=0x0e0`) | 12B / 4 | 下采样网格（尺寸 `gridW x gridH` 来自 `t12[0x704]`）的候选透射表面几何缓存（12B = 3x `uint32`）：`dw0[12:0]` = 13-bit 候选像素 X；`dw0[25:13]` = 13-bit 候选像素 Y；`dw1` = `float candLinearZ`（`<=0` 无效）；`dw2` = `R8G8B8_SNORM` 候选法线 |
| `TransRadianceRGBEBuf` (`t413`) | `slot1 0x00a0` (`tbl_off=0x028`) | 4B / 4 | 与 `t164` 一一对应的下采样透射辐射度缓存，采用 **`R9G9B9E5_SHAREDEXP`**（`exp = dw[31:27] - 24`, `r=dw[8:0]`, `g=dw[17:9]`, `b=dw[26:18]`）打包存储由上游 Pass 追踪/预滤波好的模糊透射 HDR 光照 |

### 15.5.2 真实算法拆解：2x2 双边几何权重 + Weighted Reservoir Sampling + 能量守恒透射

与传统在片元阶段采样预滤波颜色 Mip 链不同，RAGE 9 将**模糊透射（磨砂玻璃/毛玻璃/玉石/冰块折射模糊）**拆分为上游低分辨率追踪/卷积 Pass（写入 `t164` 几何 + `t413` `R9G9B9E5` 辐射度）与本着色器末尾 `[0x4624..0x50e0]` 的**全分辨率双边随机重采样上采样器**：

1. **时空蓝噪声抖动网格坐标（`[0x4634..0x47b8]`）**：
   - 从 `t12[0x704]` 读 `(gridW, gridH, downsampleFactor)`，从 `t37` 读 3 字节蓝噪声，映射 `jitterXY = (ubyte + 0.5) / 128.0 - 1.0`（`0x3c000000 = 1/128`）叠加到 `(svPos.xy + 0.5) / downsampleFactor`，得连续采样中心 `(fx, fy)`，并记基准左上角 `floor(fx - 0.5, fy - 0.5)`。
2. **2x2 邻域四重双边几何权重（`[0x47c0..0x49ec]`）**：
   - 对 2x2 邻格逐个读取 `t164[gy * gridW + gx]`，若 `candLinearZ > 0`，重建候选点相机相对位置 `candPos = candLinearZ * RayDir(candPixelXY)` 与法线 `candN`，计算 4 项连乘权重：
     - **空间高斯权重**：$w_{\text{spatial}} = 2^{-2.88539 \cdot \|\text{candGridXY} - (fx, fy)\|^2} = e^{-2 \cdot d^2}$（`0xc038aa3b = -2 / \ln 2 = -2.88539f`）
     - **法线平方权重**：$w_{\text{norm}} = \max(0, N \cdot N_{\text{cand}})^2$
     - **切平面共面距离高斯权重**：$w_{\text{plane}} = 2^{-500000 \cdot \left(\frac{|(\text{candPos} - P)\cdot N|}{Z}\right)^2}$（`0xc8f42400 = -500000.0f`！极严苛的共面检测，彻底杜绝玻璃边缘背景漏色！）
     - **相对深度线性截断权重**：$w_{\text{depth}} = \text{saturate}\!\left(1.0 - \frac{4}{3} \frac{|Z_{\text{cand}} - Z|}{\max(10^{-5}, Z)}\right)$（`0x3faaaaab = 4/3 = 1.333333f`）
   - 同步维护纯几何兜底评分 `fallbackScore = max(0.5, max(0, N·candN)) / (1.0 + |Z_cand - Z|)`，记录最高分候选索引 `bestFallbackIdx`（`v16`）。
3. **3-Round 24-bit 哈希 + Weighted Reservoir Sampling（`[0x49ec..0x4b10]`）**：
   - 若总权重 $w > 0$，累加 `wSum += w`，以 `candIdx + seed` 经 3 轮 24-bit 乘加异或哈希（乘数 `0xc083c5`，加数 `0x3c6ef35f / 0x4cdf5a75 / 0x61c88639`，每次 `x ^= x >> 12`）生成均匀随机数 $u \in [0, 1)$（乘 `0x33800000 = 2^{-24}`），按标准蓄水池条件 `if (u < w / wSum) selectedIdx = candIdx` 更新被选样本（同时内嵌 4-slot Efraimidis-Spirakis `u^(1/w)` 模板维护逻辑 `v44..v47`）。
4. **双轴自适应越界回退（`[0x4b44..0x4ffc]`）**：
   - 若 2x2 循环结束后 `wSum == 0`（薄玻璃边角或大视角掠射），按 `(fx, fy)` 小数部分偏离 0.5 的方向自动先探测 X 外侧近邻（`[0x4b4c..0x4dbc]`），若仍为 0 再探测 Y 外侧近邻（`[0x4dc4..0x4ffc]`），最终若仍未命中则回退至 `bestFallbackIdx`（`v16`）。
5. **`R9G9B9E5` 解包与严格能量守恒透射合成（`[0x5008..0x50dc]`）**：
   - 读取 `t413[finalIdx]` 并手动解包 DXGI `R9G9B9E5_SHAREDEXP`（`exp2(int(bits[31:27]) - 24) * float3(bits[8:0], bits[17:9], bits[26:18])`）。
   - 结合 IBL 阶段预存的基底镜面反射率 $F_{\text{spec,ibl}} = F_0 \cdot \text{BRDF}_y + (F_{90} - F_0) \cdot \text{BRDF}_x$（`[0x4068..0x4130]`），将透射光照按严格能量守恒系数 $(1 - F_{\text{spec,ibl}})$ 叠加到 `MRT0`：
     $$L_{\text{out}} = L_{\text{spec}} + L_{\text{diff}} \cdot \text{albedo} + (1 - F_{\text{spec,ibl}}) \cdot \frac{\text{transmissionColor}}{\pi} \cdot L_{\text{trans,R9G9B9E5}}$$

### 15.5.3 带精确 PC 溯源的完整 HLSL 伪代码（独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION_42ad1e50_Wrapped
// Bilateral Spatial Reservoir Resampling [0x4624..0x50e0]

float Hash24ToFloat(uint seed) // [0x49f8..0x4a90]
{
    uint h = seed;
    h = (h * 0xc083c5u + 0x3c6ef35fu); h ^= (h >> 12);
    h = (h * 0xc083c5u + 0x4cdf5a75u); h ^= (h >> 12);
    h = (h * 0xc083c5u + 0x61c88639u); h  = (h & 0xffffffu) ^ (h >> 12);
    return float(h) * exp2(-24.0f);                                   // 0x33800000 = 2^-24
}

float EvalBilateralTransWeight(
    uint candIdx, float2 centerGridXY, float3 N, float linearZ, float planeD,
    float2 invScreenSize, float2 gridSize, inout float bestFallbackScore, inout int fallbackIdx)
{
    // [0x4824..0x49ec] Load 12B candidate geometry (t164)
    uint3 raw   = g_TransSampleGeom.Load3(candIdx * 12);
    float candZ = asfloat(raw.y);
    if (candZ <= 0.0f) return 0.0f;

    // Decode 13+13b candidate full-res pixel coords & 8-8-8 SNORM normal [0x4870..0x4914]
    float2 candUV = (float2(raw.x & 0x1fffu, (raw.x >> 13) & 0x1fffu) + 0.5f) * invScreenSize;
    float3 candN  = normalize(float3(raw.z & 0xffu, (raw.z >> 8) & 0xffu, (raw.z >> 16) & 0xffu)
                              * (2.0f / 255.0f) - 1.0f);
    float3 candPos = ReconstructCamRelPos(candUV, candZ);

    // 4-factor bilateral weight: spatial exp(-2*d^2), normal^2, plane-dist exp2(-500000*e^2), relDepth [0x4920..0x49dc]
    float2 dg      = candUV * gridSize - centerGridXY;
    float  wSpat   = exp2(-2.885390f * dot(dg, dg));                  // 0xc038aa3b = -2 / ln(2)
    float  ndotc   = max(0.0f, dot(N, candN));
    float  planeE  = abs(dot(candPos, N) - planeD) / linearZ;
    float  wPlane  = exp2(-500000.0f * planeE * planeE);              // 0xc8f42400
    float  relZ    = abs(candZ - linearZ) / max(1e-5f, linearZ);
    float  wDepth  = saturate(1.0f - 1.3333333f * relZ);              // 0x3faaaaab = 4/3

    float fbScore  = max(0.5f, ndotc) / (1.0f + abs(candZ - linearZ));
    if (fbScore > bestFallbackScore) { bestFallbackScore = fbScore; fallbackIdx = int(candIdx); }
    return (ndotc * ndotc) * wSpat * wPlane * wDepth;
}

float3 UnpackR9G9B9E5(uint packed) // [0x5088..0x50d0]
{
    int   expUnbiased = int(packed >> 27) - 24;
    float scale       = exp2(float(expUnbiased));
    return float3(packed & 0x1ffu, (packed >> 9) & 0x1ffu, (packed >> 18) & 0x1ffu) * scale;
}

void CompositeBlurTransmission(
    uint2 pixCoord, float3 N, float3 camRelPos, float linearZ,
    float3 transColor, float3 F_spec_ibl, inout float3 hdrColor)
{
    // [0x4634..0x47b8] 128x128x8 Spatiotemporal Blue Noise (t37)
    uint3 gridParams = g_MaterialGlobalCB.transGridParams_704;        // (gridW, gridH, downsampleFactor)
    uint  bnIdx      = (pixCoord.x & 0x7fu) | ((pixCoord.y & 0x7fu) << 7) | ((g_FrameIdx & 7u) << 14);
    uint  bnWord     = g_BlueNoise3D[bnIdx];
    float2 jitter    = (float2(bnWord & 0xffu, (bnWord >> 8) & 0xffu) + 0.5f) * (1.0f / 128.0f) - 1.0f;
    float  seedVal   = (float((bnWord >> 16) & 0xffu) + 0.5f) * (1.0f / 256.0f);
    float2 centerXY  = (float2(pixCoord) + 0.5f) / float(gridParams.z) + jitter;
    int2   baseCell  = int2(centerXY - 0.5f);
    float  planeD    = dot(camRelPos, N);

    // [0x47c0..0x4b28] 2x2 Spatial Bilateral Weighted Reservoir Sampling
    float wSum = 0.0f, bestFB = 0.0f;
    int   selIdx = -1, fbIdx = -1;
    for (int dy = 0; dy < 2; ++dy) {
        for (int dx = 0; dx < 2; ++dx) {
            int2 c = clamp(baseCell + int2(dx, dy), int2(0, 0), int2(gridParams.xy) - 1);
            uint idx = uint(c.y) * gridParams.x + uint(c.x);
            float w  = EvalBilateralTransWeight(idx, centerXY, N, linearZ, planeD,
                                                g_InvScreenSize, float2(gridParams.xy), bestFB, fbIdx);
            if (w > 0.0f) {
                wSum += w;
                float u = Hash24ToFloat(idx + asuint(seedVal));
                if (u < w / wSum) selIdx = int(idx);                  // [0x4ad0..0x4adc] WRS update
            }
        }
    }

    // [0x4b44..0x4ffc] Cross-Neighbor X/Y Fallback if 2x2 wSum == 0
    if (wSum == 0.0f) {
        int2 cX = clamp(int2(int(centerXY.x) + ((frac(centerXY.x) < 0.5f) ? -1 : 1), int(centerXY.y)),
                        int2(0, 0), int2(gridParams.xy) - 1);
        float wX = TrySingleFallbackTap(cX, ...);
        if (wX == 0.0f) {
            int2 cY = clamp(int2(int(centerXY.x), int(centerXY.y) + ((frac(centerXY.y) < 0.5f) ? -1 : 1)),
                            int2(0, 0), int2(gridParams.xy) - 1);
            TrySingleFallbackTap(cY, ...);
        }
    }

    // [0x5008..0x50dc] Fetch R9G9B9E5 Radiance (slot1 t413) & Energy-Conserving Composite
    uint   finalIdx = uint((selIdx != -1) ? selIdx : fbIdx);
    float3 transRad = UnpackR9G9B9E5(g_TransRadianceRGBE[finalIdx]);
    hdrColor += (1.0f - F_spec_ibl) * (transColor * (1.0f / 3.14159265f)) * transRad;
}
```

### 15.5.4 RDNA2 底层指令级黑科技剖析

- **纯 ALU 手动解码 `R9G9B9E5_SHAREDEXP`**（`[0x5088..0x50c4]`）：将下采样模糊透射缓冲存为 `R32_UINT` 标量缓冲而非格式纹理，片元端用 `v_lshrrev`/`v_bfe_u32`/`v_exp_f32`（`exp2(exp5 - 24)`）6 条 VALU 完成 HDR 共享指数解压，既支持跨线程随机索引 `buffer_load_format_x`，又仅消耗 4 字节/格（带宽只有 `RGBA16F` 的一半）。
- **24-bit 乘加指令 `v_mad_u32_u24` 极速 PRNG**（`[0x4a10..0x4a60]`）：RDNA2 的 `v_mad_u32_u24` 是全速率（1 cycle/wave）整数乘加指令，RAGE 9 刻意设计 24-bit 乘数 `0xc083c5` + 3 轮 12-bit 右移异或，比 32-bit `v_mul_lo_u32`（四分之一速率）快 **4 倍**！

---

## 15.6 车漆清漆双 IOR + 独立法线 + 拉丝各向异性内核：`TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY`（3,661 insns）

### 15.6.1 独占资源与 GBuffer 编码布局

| 资源 / 通道 | 槽位与字节偏移 | 实测位域编码与物理语义 |
| :--- | :--- | :--- |
| `GBuffer_CoatAniso` (`t119`) | `slot0 0x13c0` (`tbl_off=0x4f0`) | `.r` (`v11`)：`q = uint(r * 3.984375 + 1/255)`，bit0 = 切线象限 `sin/cos` 交换位，bit1 = **各向异性符号**（`+0.8` 纵向 vs `-0.8` 横向），低 6 位 = `rem * (255/63) * sqrt(2)/2`（切线角 $\sin\theta$）；`.g` (`v12`) = **清漆粗糙度 `coatRoughness`**；`.ba` (`v13, v14`) = **切空间菱形编码独立清漆法线 $N_{\text{coat}}$** |
| `GBuffer2.w` (`v30`) | `slot0 0x0bc0` | 高 1 位 `iorFlag = uint(w * 1.992187 + 1/255)`：**`0 -> F0_coat = 0.04`（$n=1.5$ 标准聚氨酯车漆清漆），`1 -> F0_coat = 0.08`（$n \approx 1.789$ 高折陶瓷/水晶镀膜）**；低 7 位 = `coatWeight = saturate((w - iorFlag * 128/255) * 255/127)` |
| `SecondaryReflTex` (`t41`) | `slot0 0x0640` (`tbl_off=0x190`) | 清漆/基底双路反射环境贴图，与 `t40` (`0x720`) 配合 IGN 蓝噪声随机层路由 |

### 15.6.2 真实物理方程与四阶段拆解

1. **切空间菱形独立清漆法线 + Duff ONB 切线重建（`[0x04ec..0x0674]`）**：
   - 将 `t119.ba` 映射至 `[-1, 1]`，经 45 度旋转菱形投影 $x_d = \frac{u + v}{2}, y_d = \frac{u - v}{2}, z_d = 1 - |x_d| - |y_d|$ 归一化后，乘以基底法线 Duff ONB 矩阵还原世界空间独立清漆法线 $N_{\text{coat}}$（允许车漆表面划痕/橘皮或碳纤维透明树脂层拥有独立于底层拉丝金属的宏观法线）。
2. **动态任意 IOR 反演的 Lekner-Dorf 物理清漆基底变暗（`[0x0c5c..0x0d90]`）**：
   - 从运行时 `F0_coat`（`0.04` 或 `0.08`）动态反演清漆折射率 $\eta = \frac{1 + \sqrt{F_{0,\text{coat}}}}{1 - \sqrt{F_{0,\text{coat}}}}$，令 $a = \eta + 1,\; b = 1 - \eta$，对基底三通道 $F_0$（金属/车漆底层）执行精确多重内反射变暗：
     $$F_{0,\text{coated}} = \text{lerp}\!\left(F_0,\; \text{saturate}\!\left(\frac{a\sqrt{F_0} + b}{b\sqrt{F_0} + a}\right)^2,\; \text{coatWeight}\right)$$
   - 若处于水下/湿润状态（`[0x0d94..0x0e74]`），再对清漆与基底叠加一层水折射率 `n=1.33`（`2.33, -0.33`）内反射变暗，且按 `1 - coatWeight` 衰减基底湿润效应，保证涂有防水清漆的部位不重复变暗！
3. **Disney/Filament 各向异性弯折反射法线与 Heitz 高度相关各向异性 GGX（`[0x0948..0x0b9c]`, `[0x3f2c..0x44c4]`）**：
   - 预计算各向异性粗糙度 $\alpha_T = \max(0.001, \alpha(1 + a)),\; \alpha_B = \max(0.001, \alpha(1 - a))$（其中 $a = \text{clamp}(\pm 0.8, -0.95, 0.95) \cdot \text{anisoMask}$）。
   - 直接光基底镜面采用零除法形式 Heitz (2014) 高度相关各向异性 GGX + 4 阶解析多散射补偿 `M_ms`：
     $$D_{\text{aniso}}(H) = \frac{\alpha_T \alpha_B}{\pi \Big((\alpha_B (T\cdot H))^2 + (\alpha_T (B\cdot H))^2 + (\alpha_T \alpha_B (N\cdot H))^2\Big)^2}$$
     $$V_{\text{aniso}}(L, V) = \frac{0.5}{(N\cdot L)\sqrt{\alpha_T^2(T\cdot V)^2 + \alpha_B^2(B\cdot V)^2 + (N\cdot V)^2} + (N\cdot V)\sqrt{\alpha_T^2(T\cdot L)^2 + \alpha_B^2(B\cdot L)^2 + (N\cdot L)^2}}$$
   - 清漆层使用独立法线 $N_{\text{coat}}$ 与独立代表点 $L_{\text{coat}}$ 计算各向同性 GGX 镜面反射，并以清漆透射率 $T_{\text{coat}} = 1 - F_{\text{coat}}(L_{\text{coat}}\cdot H_{\text{coat}}) \cdot \text{coatWeight}$ 严格衰减底层漫反射、底层各向异性镜面高光与 Sheen。
4. **IGN 蓝噪声双通道随机层切换 IBL（`[0x0bf0..0x0c58]`, `[0x44fc..0x47e4]`）**：
   - 使用 Interleaved Gradient Noise 比较 `saturate(2 * coatWeight)` 生成每像素交错路由标志 `layerSel in {0, 2}`，分别采样 BRDF LUT 两次（基底 `(NdotV, baseRough)` 与清漆 `(NdotV_coat, coatRough)`），并在 `t40` (`0x720`) 与 `t41` (`0x640`) 间交错读取两层环境反射，最终按 `specIBL = (1 - F_coat_ibl) * baseSpecIBL + F_coat_ibl * coatSpecIBL` 能量守恒合成（经 TAA 时域滤波还原双层完美反射）。

### 15.6.3 带精确 PC 溯源的完整 HLSL 伪代码（独占核心）

```hlsl
// TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY_42ad1e50_Wrapped
// Hook A [0x04ec..0x0e74], Hook B [0x3f2c..0x44c4], Hook C [0x44fc..0x47e4]

void DecodeClearcoatAndAnisotropy(
    float4 gbExt, float gb2W, float3 N, float3 V, float baseRough, float wetnessMask,
    inout float3 F0_base, out float3 T, out float3 B, out float3 N_coat,
    out float anisoVal, out float coatWeight, out float coatRough, out float F0_coat,
    out float alphaT, out float alphaB, out float lambdaV_aniso, out uint reflLayerSel)
{
    // [0x04ec..0x0680] Duff ONB, Tangent Angle, Diamond-Encoded Coat Normal & Dual-IOR F0_coat
    uint   qT       = uint(gbExt.r * 3.984375f + (1.0f / 255.0f));
    float  sinA     = saturate((gbExt.r - float(qT) * (64.0f / 255.0f)) * (255.0f / 63.0f)) * 0.70710678f;
    float  cosA     = sqrt(1.0f - sinA * sinA);
    float2 sc       = ((qT & 1u) != 0u) ? float2(cosA, sinA) : float2(sinA, cosA);
    float3x3 onb    = BuildDuffONB(N);
    T = sc.x * onb[0] + sc.y * onb[1];
    B = normalize(cross(T, N));                                       // [0x0948..0x09d8]

    // Independent Clearcoat Normal from diamond tangent-space encoding [0x051c..0x0674]
    float2 dUV = gbExt.ba * 2.0f - 1.0f;
    float3 cTS = normalize(float3(0.5f * (dUV.x + dUV.y), 0.5f * (dUV.x - dUV.y),
                                  1.0f - abs(0.5f * (dUV.x + dUV.y)) - abs(0.5f * (dUV.x - dUV.y))));
    N_coat     = cTS.x * onb[0] + cTS.y * onb[1] + cTS.z * N;

    // Dual-IOR F0_coat (0.04 or 0.08) & 7-bit coatWeight [0x0508..0x067c]
    uint iorBit = uint(gb2W * 1.992187f + (1.0f / 255.0f));
    F0_coat     = (iorBit != 0u) ? 0.08f : 0.04f;                     // 0x3da3d70a / 0x3d23d70a
    coatWeight  = saturate((gb2W - float(iorBit) * (128.0f / 255.0f)) * (255.0f / 127.0f)) * wetnessMask;
    coatRough   = gbExt.g;
    anisoVal    = clamp(((qT & 2u) != 0u) ? -0.8f : 0.8f, -0.95f, 0.95f) * wetnessMask; // [0x097c..0x09b4]

    // [0x0c5c..0x0d90] Generalized Lekner-Dorf Internal Reflection Darkening for arbitrary F0_coat -> IOR eta
    float sqF0c = sqrt(F0_coat);
    float eta   = (1.0f + sqF0c) / (1.0f - sqF0c);                    // 1.50 (F0=0.04) or 1.789 (F0=0.08)
    float a = eta + 1.0f, b = 1.0f - eta;
    float3 s    = sqrt(F0_base);
    float3 dark = saturate((a * s + b) / (b * s + a));
    F0_base     = lerp(F0_base, dark * dark, coatWeight);

    // [0x0c60..0x0d48] Anisotropic alphaT, alphaB & precomputed Smith Lambda_V
    float alpha = max(0.001f, baseRough * baseRough);
    alphaT = max(0.001f, alpha * (1.0f + anisoVal));
    alphaB = max(0.001f, alpha * (1.0f - anisoVal));
    float TdotV = dot(T, V), BdotV = dot(B, V), NdotV = max(0.0001f, abs(dot(N, V)));
    lambdaV_aniso = sqrt((alphaT * TdotV) * (alphaT * TdotV) + (alphaB * BdotV) * (alphaB * BdotV) + NdotV * NdotV);

    // [0x0bf0..0x0c58] IGN Stochastic Clearcoat/Base EnvMap Routing
    reflLayerSel = (coatWeight > 0.0f && EvalIGN(pixPos, frameIdx) < saturate(2.0f * coatWeight)) ? 2u : 0u;
}

// [0x4178..0x44c4] Direct Lighting: Heitz Anisotropic GGX + Multi-Scatter + Independent-Normal Clearcoat
void EvalClearcoatAnisoDirectBRDF(
    float3 N, float3 T, float3 B, float3 N_coat, float3 V,
    float3 L_base, float3 L_coat, float3 H_base, float3 H_coat,
    float  alphaBase, float alphaT, float alphaB, float lambdaV_aniso,
    float  alphaCoat, float lambdaV_coat, float coatWeight, float F0_coat,
    float3 F0_base, float F90, float lightAreaTerm, float3 lightColBase, float3 lightColCoat,
    inout float3 diffAccum, inout float3 specAccum)
{
    float NdotL = saturate(dot(N, L_base)), NdotH = saturate(dot(N, H_base)), LdotH = saturate(dot(L_base, H_base));
    float TdotH = dot(T, H_base), BdotH = dot(B, H_base), TdotL = dot(T, L_base), BdotL = dot(B, L_base);
    float NdotV = max(0.0001f, abs(dot(N, V)));

    // Heitz Anisotropic GGX D & Height-Correlated V [0x4180..0x4310]
    float aTb   = alphaT * alphaB;
    float dDen  = (alphaB * TdotH) * (alphaB * TdotH) + (alphaT * BdotH) * (alphaT * BdotH) + (aTb * NdotH) * (aTb * NdotH);
    float D_ani = (aTb / (3.14159265f * dDen * dDen)) * aTb;
    float lamL  = sqrt((alphaT * TdotL) * (alphaT * TdotL) + (alphaB * BdotL) * (alphaB * BdotL) + NdotL * NdotL);
    float V_ani = 0.5f / max(0.0001f, NdotL * lambdaV_aniso + NdotV * lamL);
    float normB = ((LdotH + 0.001f) * alphaBase * alphaBase) / ((LdotH + 0.001f) * alphaBase * alphaBase + 0.25f * lightAreaTerm * (3.0f * alphaBase + lightAreaTerm));
    float3 F_b  = lerp(F0_base, F90, pow(1.0f - LdotH, 5.0f));
    float3 M_ms = EvalMultiScatterComp4thOrder(alphaBase, NdotL, F0_base); // [0x422c..0x443c]

    // Clearcoat Isotropic GGX Lobe with Independent Normal N_coat [0x42ec..0x441c]
    float NcL = saturate(dot(N_coat, L_coat)), NcH = saturate(dot(N_coat, H_coat)), LcH = saturate(dot(L_coat, H_coat));
    float F_c = lerp(F0_coat, 1.0f, pow(1.0f - LcH, 5.0f));
    float T_c = 1.0f - F_c * coatWeight;                              // Energy-conserving coat transmission [0x43b0]
    float specCoat = EvalIsotropicGGX_AreaNorm(NcL, NdotV_coat, NcH, LcH, alphaCoat, lightAreaTerm) * (F_c * coatWeight);

    // Energy-conserving two-layer accumulation [0x4444..0x44c0]
    specAccum += (T_c * (F_b * (D_ani * V_ani * NdotL * normB) * M_ms)) * lightColBase
               + (specCoat * (1.0f + (1.0f / E_ms - 1.0f) * F0_coat)) * lightColCoat;
    diffAccum += (T_c * EvalBurleyDiffuse(NdotL, NdotV, LdotH, alphaBase) * (1.0f - F_b)) * lightColBase;
}
```

### 15.6.4 RDNA2 底层指令级黑科技剖析

- **`div:2` VOP3 修饰符融合 Smith 可见性分子 0.5**（`[0x42ac]`, `[0x43c4]`）：`v_rcp_f32_e64 v88, v88 div:2` 直接单指令算 $\frac{0.5}{N\cdot L\,\Lambda_V + N\cdot V\,\Lambda_L}$，基底各向异性层与清漆层两处同时免去额外乘法。
- **反演任意折射率无分支闭式**：`[0x0c5c..0x0d10]` 直接通过 `sqrt(F0_coat)` 构造 $\eta+1$ 和 $1-\eta$，既避免清漆 IOR 查表，又无缝统一了 `n=1.5` 聚氨酯漆与 `n=1.79` 陶瓷漆的光学变暗物理公式。

---

## 15.7 跨着色器架构耦合总结

1. **几何前端（`MS_` / `MSNC_`）与 Compute 剔除的极简解耦**：RAGE 9 将所有复杂遮挡/视锥/法线锥剔除全部集中在 Compute Shader（`CS_BatchCullMeshlets_Prev`），Mesh Shader 自身零 LDS、零逐三角形剔除，仅通过 `cb500` bit 28 在 `MS_`（剔除间接表）与 `MSNC_`（镜像直通无剔除）间切换，将 Wave64 寄存器和执行吞吐全部倾注于高精度角色变换（24+24+16b 位置、双模 LBS/DQS + 皱纹张力校正、256-bit 肢体隐身、10 区血迹投影与 `exp pos1` 硬件镜像裁剪）。
2. **微光学 PBR 延迟 Uber-Shader 的模块化复用**：三枚高特色材质着色器在完全统一的 Clustered 光源标量化循环与 `MRT0/MRT1`（供 `CS_SSSResolveVarianceReduction` 消费）骨架之上，通过 G-Buffer 扩展槽 `t119` 与少量独占资源分别激活“五重眼球+照膜光谱逆反射”、“时空蓝噪声双边 Reservoir 模糊透射”与“双 IOR 清漆+拉丝各向异性”，实现了极高的着色器代码复用度与物理真实感。
