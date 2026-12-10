# 方向 3：RAGE 9 (GTA VI) SMH 亿级丝级 GPU 毛发管线全汇编反编译报告

> 逆向目标目录：`dir03_smh_hair/`（全部 6 个 RDNA2 着色器，共 6,421 条指令，0 条坏指令）
> 覆盖范围：软件细丝光栅化器 `CS_VisHair`（580 insns，100% 逐条还原）、硬件光栅化回退 `PS_HairStrandVBuffer`（69 insns，100% 逐条还原）、8 档分块 G-Buffer 解析器 `CS_ResolveToGBufferTiled_0`（1,647 insns）与 `Tiled_7`（2,466 insns，逐块差异对比）、8x8x8 3D 火焰烧焦体素计算 `CS_CalculateFireVolumes`（648 insns）、投射贴花实时剃发/剪裁与扰动 `CS_ProjDecalCut`（1,011 insns）。

---

## 0. 全局管线架构与跨着色器核心数据结构

RAGE 9 的 **SMH（Strand-based / Simulation Mesh Hair）** 系统放弃了传统多边形发片或单纯的硬件三角带渲染，构建了一套 **「模拟/修改 -> 混合软硬件 64-bit V-Buffer 光栅化 -> 3-bit 8 档分块分类 -> 延迟 G-Buffer 全属性解析」** 的四阶段全 GPU 毛发管线：

```text
[Stage 1: 实时毛发几何/属性修改 (smh_modify)]
  ├── CS_CalculateFireVolumes (648 insns, 8x8x8 3D Voxel)
  │     遍历实体火焰/高温非对称六半轴椭球链表 -> 写入 3 通道 8-bit 烧焦体素 (uav reg=1, 2048B/groom)
  └── CS_ProjDecalCut (1,011 insns, 1 thread / strand)
        遍历 128-bit 投射贴花位图 -> 根部随机整丝剃除 (tip.dw3 = 0)
                                 -> 沿发丝中段随机 3D 拨开/扰动，超阈值处原地断发并坍缩剩余顶点

[Stage 2: 混合 64-bit Reverse-Z Visibility Buffer 光栅化 (smh_draw_64)]
  ├── CS_VisHair (580 insns, Wave64, 1 thread / segment)        <-- 远景/亚像素细丝主力路径
  │     4D 齐次裁剪 -> 16 点宽度曲线 LUT -> 随机面积剔除 -> 3x 随机膨胀抗锯齿
  │     -> 2D 环形扫描 + 2x2 棋盘掩码 + image_load 软件 Early-Z -> 64-bit image_atomic_umax (bit0 = 1)
  └── PS_HairStrandVBuffer (69 insns, Wave64, HW Raster)        <-- 近景/粗发丝硬件回退路径
        2x2 棋盘掩码 + 时域 IGN Alpha-to-Coverage discard -> 相同 64-bit 位布局导出 (bit0 = 0)

[Stage 3: 16x16 屏幕分块特征分类器 (前置 Pass，输出 g_TileListBuffer)]
  └── 按 3 个正交高阶特性 (FireVolume / ProjDecal / SoftGBufferBlend) 将屏幕瓦片归入 8 个桶 (Bin 0..7)
      g_TileListBuffer[0..7] = 8 个桶的瓦片计数；g_TileListBuffer[8 + bin * maxTilesPerBin + idx] = 瓦片坐标

[Stage 4: 8 档分块延迟 G-Buffer 解析 (hair_resolve)]
  ├── CS_ResolveToGBufferTiled_0 (1,647 insns, Wave32, 0b000)   <-- 极速纯发丝不透明覆盖路径 (无火/无贴花/硬覆写)
  └── CS_ResolveToGBufferTiled_7 (2,466 insns, Wave32, 0b111)   <-- 全特效路径 (+8x8x8 火焰烧焦 +128-bit 贴花着色 +G-Buffer 软混合)
      核心解析：64-bit V-Buffer 解包 -> 场景深度反向 Z 遮挡剔除 -> Wave32 按 partIndex 标量化瀑布循环
               -> 前后帧顶点解包 + 2D 线段最近点透视正确插值 -> 屏幕速度向量重建
               -> 16 点材质/反照率 LUT + 时域 IGN 圆柱微法线抖动 + 宏观头皮法线 + 4 段 Hermite 自遮挡 + 染发调色板
               -> 雨水/积水高度潮湿 + 泥土/污垢叠层 -> 输出 9 个 G-Buffer UAV (含 Duff ONB 切线八分象限压缩)
```

### 0.1 64-bit Hair Visibility Buffer 精确位布局（`CS_VisHair` vs `PS_HairStrandVBuffer`）

两个光栅化入口写入完全一致的 `uint2`（64-bit）像素格式，仅 `bit 0` 存在区分：

| 位段（Bit Range） | 位宽 | 所属 dword | 含义 | `CS_VisHair` 写入方式 | `PS_HairStrandVBuffer` 写入方式 | `Resolve` 解包指令 |
|---|---|---|---|---|---|---|
| `[63:40]` | 24 bit | `hi[31:8]` | `depth24`（Reverse-Z 量化深度） | `uint(saturate(z * depthScale + depthBias) * 16777215.0 + 0.5)` `[0ba0..0bb8]` | `uint(saturate(SV_Position.z) * 16777215.0 + 0.5)` `[00fc..0110]` | `v_lshrrev_b32 8, v5` -> `* (1/16777215.0)` `[T0:0120..0148]` |
| `[39:27]` | 13 bit | `hi[7:0] \| lo[31:27]` | `partIndex`（毛发部位/批次 ID，最大 8,192） | `(uint64)s9 << 27` `[011c..014c]` | `s13` 左移 `23+3+1=27` `[011c..0144]` | `v_alignbit_b32 27` -> `& 0x1fff` `[T0:01c8..01e4]` |
| `[26:4]` | 23 bit | `lo[26:4]` | `globalSegmentIdx`（`= strandIdx * segsPerStrand + segIdx`，最大 8,388,607） | `(segIdx < 0x800000 ? segIdx : 0) << 4` `[012c..014c]` | `(attr0.x & 0x7fffff) << 4` `[0128..0140]` | `v_bfe_u32 4, 23` `[T0:01d8]` |
| `[3:1]` | 3 bit | `lo[3:1]` | `lodIndex`（LOD 级数 `0..7`；`0` 为主 LOD，`1..7` 为子 LOD） | `(s6 & 7) << 1` `[0148..014c]` | `(s10 & 7) << 1` `[013c..0140]` | `v_bfe_u32 1, 3` `[T0:01c0]` |
| `[0]` | 1 bit | `lo[0]` | `isComputeRasterized` 标志位 / 零值防碰撞位 | **`1`**（`v_or_b32 v23, 1, v0` `[0bc0]`） | **`0`**（`v_lshlrev_b32 v2, 1, v0` `[0140]`） | `v_cmpx_ne_u64 0, v[4:5]`（确保 CS 像素永不为全 0） |

**设计精髓**：Reverse-Z 下近平面深度为 `1.0`、远平面为 `0.0`，将 `depth24` 置于 64-bit 最高 24 位后，硬件单条 64-bit `image_atomic_umax` 即可原子化完成深度比较与 `(depth, partIdx, segIdx, lodIdx, flag)` 全负载写入；且在精确深度相等时，`CS_VisHair`（`bit0 = 1`）自然胜出或与 PS 路径区分。

### 0.2 跨着色器核心内存结构布局表

#### (1) `StrandVertex`（16 Bytes，位于 `g_StrandVertexBuffer` 字节地址缓冲 `stride=1`）
| 字节偏移 | 位段 | 类型 | 含义 | 溯源证据 |
|---|---|---|---|---|
| `0x00..0x03` | `[15:0]` / `[31:16]` | `unorm16` / `f16` | `pos.x`（相对部位包围盒量化） / `deltaPos.x`（帧间位移 `curr.x - prev.x`） | `CS_VisHair [0320..03bc]`，`T0 [0644..06bc]`，`ProjDecalCut [1280..13f0]` |
| `0x04..0x07` | `[15:0]` / `[31:16]` | `unorm16` / `f16` | `pos.y` / `deltaPos.y`（`prevPos = currPos - half3(deltaPos)`） | 同上 |
| `0x08..0x0b` | `[15:0]` / `[31:16]` | `unorm16` / `f16` | `pos.z` / `deltaPos.z` | 同上 |
| `0x0c..0x0f` | `[15:0]` | `f16` | 顶点弧长 `arcLen`（`v[0]` 强制视作 `0`；**`v[0].dw3[1:0]` 复用为 0..3 材质/丛簇变体索引**；末顶点 `v[N-1].dw3` 存储整丝总长，置 `0` 即整丝剔除） | `CS_VisHair [01f4..0210, 0678..06ac]`，`T0 [058c, 07f8..0808]`，`ProjDecalCut [00b0..00d4, 09a0..09ac]` |
| `0x0c..0x0f` | `[29:16]` / `[31:30]` | `u14` / `u2` | 发丝顶点扩展属性位（在 `CS_ProjDecalCut` 写回时完整保留） | `ProjDecalCut [12dc, 12f8, 1368..1400]` |

#### (2) `StrandRootRecord`（12 Bytes，位于 `g_StrandVertexBuffer` 偏移 `part[0x100] + strandIdx * 12`）
| 字节偏移 | 位段 | 类型 | 含义 | 溯源证据 |
|---|---|---|---|---|
| `0x00..0x03` | `[15:0]` / `[23:16]` / `[31:24]` | `u16` / `u8` / `u8` | `scalpTriIndex`（头皮网格三角形索引） / `macroNormalOct.x` / `macroNormalOct.y`（16-bit 八面体宏观法线） | `T0 [1188..11b0, 13b0]`，`ProjDecalCut [0144..0164]` |
| `0x04..0x07` | `[11:0]` / `[23:12]` / `[24]` | `u12` / `u12` / `u1` | 头皮三角形重心坐标 `u`（`/4095`）、`v`（`/4095`），`w = 1 - u - v`；`bit24=1` 时 `[23:0]` 直接作为顶点索引 | `T0 [1160..117c, 1400..1494]`，`ProjDecalCut [0154..0164, 0228..02a4]` |
| `0x08..0x0b` | `[15:0],[31:16]` 或 `u32` | `f16x2` / `u32` | 在 `Resolve` 中作为头皮纹理 UV `(u, v)`；在 `ProjDecalCut` 中作为每丝 32-bit 随机种子（`* 0x2c9277b5`） | `T0 [1760..176c]`，`ProjDecalCut [0174]` |

#### (3) `HairDrawPart`（336 Bytes = `0x150`，`srv reg=71`，`tbl_off=0x0a8` -> 字节偏移 `0x2a0`）
| 偏移 | 类型 | 字段含义 |
|---|---|---|
| `0x50` | `uint` | `flags`：`bit0` 启用实际弧长倒数归一化；`bit9(0x200)` 使用球心径向宏观法线；`bit10` 启用自发光/透射通道；`bit11` 写入 GBuffer5.g 高位标志；`bit12` 强制标准 PBR 着色模型 0（否则为毛发着色模型 6） |
| `0x54` | `uint8x4` | `b0`: 引导丝顶点数 `guideVerts`；`b2`: LOD0 顶点数 `vertsLod0`；`b3`: SubLOD 顶点数 `vertsSubLod` |
| `0x58` | `uint` | `instanceIndex`（索引 `g_HairInstances`，stride `0xb0`） |
| `0x5c` | `f16x2` | `lo`: 丝宽缩放除数 `widthDiv`（`>=0.01`）；`hi`: 固定参考长度倒数 `invRestLength` |
| `0x60..0x6b` | `f16x6` | 局部位置量化包围盒：`(minX, extX), (minY, extY), (minZ, extZ)` |
| `0x6c` | `uint` | `lod0VertBaseByteOffset`（LOD0 顶点数组在 `g_StrandVertexBuffer` 中的起始字节偏移） |
| `0x7c` / `0x80` | `uint` / `uint` | `subLodVertBaseByteOffset` / `subLodStrideBytes`（子 LOD 起始偏移与每级步幅） |
| `0x84` | `u16, u8, u8` | `[15:0]` 宽度 LUT 行号；`[23:16]` 材质参数 LUT0 行号；`[31:24]` 反照率 LUT1 行号 |
| `0x88` | `uint8x4` | 默认 `b0`: 污垢遮罩基值；`b2`: 潮湿遮罩基值；`b3`: 头发菲涅尔 F0 权重（`0.04646096 * w`） |
| `0x8c` | `uint8x4` | `b0`: 染发遮罩不透明度缩放；`b1`: 720p 基准屏幕空间 AA 膨胀系数；`b3`: **2x2 像素四元组棋盘写入掩码**（4-bit） |
| `0x90..0x97` | `f16x2, u8x4` | `0x90.hi`: 染发调色板高度倒数；`0x94.b0..b2`: 3 个染发调色板行索引（`0xff` 无效）；`0x94.b3`: 贴花混合强度上限（`/63.75`） |
| `0x98` / `0x9c` | `uint` / `uint` | 部位级贴花位图在 `reg=20` 中的字节偏移（`0x98` 用于着色贴花，`0x9c` 用于剃发/剪裁贴花） |
| `0x100` | `uint` | `strandRootRecordBaseOffset`（12B 根部记录起始字节偏移） |
| `0x104` / `0x10c` | `uint` / `uint` | `baseStrandCount` / `extraStrandCount`（总发丝数 `= base + extra`） |
| `0x120` | `uint` | 绑定的头皮网格无绑定 SRV 句柄（`<< 5` 索引 `resource_heap`） |
| `0x130` / `0x134` | `uint` / `uint` | 染发遮罩贴图 / 染发调色板 LUT 的无绑定 SRV 句柄 |
| `0x138` | `u16, u16` | `[15:0]` 贴花簇索引+1（`0` 表示无贴花）；`[31:16]` 128-bit 贴花位图子桶号 |

#### (4) `HairInstance`（176 Bytes = `0xb0`，`srv reg=72`，`tbl_off=0x090` -> 字节偏移 `0x240`）
| 偏移 | 类型 | 字段含义 |
|---|---|---|
| `0x00` | `int` | `pedEntityIdx`（`< 0` 表示非角色实体；`>= 0` 索引 `reg=7` Ped 表 stride=48） |
| `0x04` | `uint` | `fireVolumeByteOffsetPlus1`（在 `uav reg=1` 火焰体素缓冲中的 1-based 字节偏移，`0` 表示无火焰体素） |
| `0x30..0x5f` | `float3x4` | `currLocalToWorld`（当前帧局部到世界矩阵，3 行 4 列） |
| `0x60..0x8f` | `float3x4` | `prevLocalToWorld`（上一帧局部到世界矩阵，供 `Resolve` 重建运动向量） |
| `0x90..0x97` | `f16x4` | `0x90..0x95`: `CS_VisHair` 精细位移偏移；`0x94..0x99`: `Resolve` 球心径向宏观法线局部中心点 |
| `0xa0..0xab` | `f16x6` | 火焰 8x8x8 3D 体素包围盒：`(minX, maxX), (minY, maxY), (minZ, maxZ)` |

---

## 1. `smh_draw_64:CS_VisHair_969c6f85_Wrapped`（580 条指令 — 100% 逐条还原）

![图 6 · 为什么 SMH 毛发要用 580 指令 Compute 软件细丝光栅化](../figures/fig06_smh_hair_raster_vs_quad_overdraw.svg)

### 1.1 元信息与资源绑定表

- **着色器名称**：`smh_draw_64:CS_VisHair_969c6f85_Wrapped`
- **阶段 / Wave 大小 / 线程组**：`CS` | `Wave64` | `[numthreads(64, 1, 1)]`（`0038: v_lshl_add_u32 v0, s11, 6, v0`）
- **代码区间 / 指令数**：`0x168..0xd8c`（3,108 Bytes），`580` 条指令，`0` bad words，`0B` 常量池

| Root Slot | SGPR | `tbl_off` | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|---|---|
| `slot=0` | `s4` | `0x068` | `0x1a0` | SRV | `13` | `2048` | `4` | `g_FrameGlobals`（`[0x5f0]` 读取 `frameIndex` 用于时域 IGN） |
| `slot=0` | `s4` | `0x078` | `0x1e0` | SRV | `73` | `1` | `4` | `g_StrandVertexBuffer`（16B/顶点，ByteAddressBuffer） |
| `slot=0` | `s4` | `0x090` | `0x240` | SRV | `72` | `176` | `4` | `g_HairInstances`（3x4 变换矩阵 + f16 精细偏移） |
| `slot=0` | `s4` | `0x0a8` | `0x2a0` | SRV | `71` | `336` | `4` | `g_HairDrawParts`（顶点数、包围盒、LUT 行号、2x2 棋盘掩码等） |
| `slot=0` | `s4` | `0x0e8` | `0x3a0` | SRV | `74` | `4` | `8` | `g_HairWidthCurveLUT`（Texture2D，16 采样的发丝根到梢半径曲线） |
| `slot=1` | `s5->s40` | `0x000` | `0x000` | UAV | `10` | `4` | `8` | `g_HairVisBuffer`（`RWTexture2D<uint2>` 64-bit V-Buffer，支持 64-bit `image_atomic_umax`） |
| `slot=1` | `s5->s40` | `0x008` | `0x020` | CBV | `15` | `0` | `4` | `cbVisHairViewport`（`float2 vpSize; float depthScale; float depthBias;`） |
| `slot=1` | `s5->s40` | `0x010` | `0x040` | CBV | `0` | `0` | `4` | `cbCamera`（`[0x40]=proj00, [0x54]=proj11, [0x160..0x19f]=ViewProj`） |
| `slot=2` | `s6..s9` | `0x000` | `0x000` | RootConst | `500` | `0` | `4` | `s6 = lodIndex (0..7)`, `s9 = partIndex (0..8191)` |

### 1.2 100% 逐条溯源 HLSL 伪代码

```hlsl
// 辅助函数：Jorge Jimenez 时域 Interleaved Gradient Noise (IGN)
float InterleavedGradientNoise(float2 p)
{
    return frac(52.9829178f * frac(p.x * 0.06711056f + p.y * 0.00583715f));
}

[numthreads(64, 1, 1)]
void CS_VisHair(uint3 groupId : SV_GroupID, uint localId : SV_GroupThreadID)
{
    // [0x0000..0x00a8] 初始化、读取部位顶点数与总线段数，越界剔除
    uint partIdx      = rootConst.partIndex;           // s9 -> s2, s42 = s9 * 0x150
    uint lodIdx       = rootConst.lodIndex;            // s6
    uint globalSegIdx = (groupId.x << 6) + localId;    // v0

    uint packedCounts = g_HairDrawParts[partIdx].packedVertCounts; // [0x0044] off 0x54
    uint vertsLod0    = (packedCounts >> 16) & 0xff;   // s8
    uint vertsSubLod  = (packedCounts >> 24);          // s3
    uint vertsPerStrand = (lodIdx == 0) ? vertsLod0 : vertsSubLod; // [0x005c..0x0090]
    uint segsPerStrand  = vertsPerStrand - 1;          // s3 [0x0094]

    uint totalStrands = g_HairDrawParts[partIdx].baseStrandCount    // off 0x104
                      + g_HairDrawParts[partIdx].extraStrandCount;  // off 0x10c
    uint totalSegs    = totalStrands * segsPerStrand;  // s8 [0x009c..0x00a0]
    if (globalSegIdx >= totalSegs) return;             // [0x00a4..0x00a8] -> L_0c20

    // [0x00ac..0x0114] 快速无符号整数除法 (FP倒数近似 + 1次牛顿整数迭代 + 2次余数修正)
    // 得到精确的 strandIdx (v2) 与 segIdx (v3)
    uint strandIdx = globalSegIdx / segsPerStrand;     // v2
    uint segIdx    = globalSegIdx % segsPerStrand;     // v3

    // [0x0118..0x0154] 预打包 64-bit V-Buffer 载荷低 40 位 (depth24 在光栅循环内填入高 24 位)
    // bit[0]=0 (写入前再 | 1), bits[3:1]=lodIdx, bits[26:4]=globalSegIdx, bits[39:27]=partIdx
    uint clampedSeg = (globalSegIdx < 0x800000u) ? globalSegIdx : 0u; // [0x012c..0x0134]
    uint64_t payload64 = (((uint64_t)partIdx << 23) | (uint64_t)clampedSeg);
    payload64 = ((payload64 << 3) | (uint64_t)lodIdx) << 1;           // v[0:1] [0x013c..0x014c]

    // [0x0154..0x01d8] 计算当前发丝在 g_StrandVertexBuffer 中的起始字节偏移 (v6)
    uint strandBaseByteOff;
    uint actualVerts;
    if (lodIdx == 0) { // L_01a4 [0x01a4..0x01d4]
        actualVerts       = vertsLod0;
        strandBaseByteOff = g_HairDrawParts[partIdx].lod0VertBaseByteOffset // off 0x6c
                          + (strandIdx * 16u) * actualVerts;
    } else {           // [0x0158..0x01a0]
        actualVerts       = vertsSubLod;
        strandBaseByteOff = g_HairDrawParts[partIdx].subLodVertBaseByteOffset // off 0x7c
                          + (lodIdx - 1u) * g_HairDrawParts[partIdx].subLodStrideBytes // off 0x80
                          + (strandIdx * 16u) * actualVerts;
    }

    // [0x01d8..0x0218] 死发丝/已剃除发丝早出检查：读取末顶点 dword3 (f16 总弧长)
    float totalStrandLen = 0.0f;
    if (actualVerts - 1u != 0u) {
        uint tipDw3 = g_StrandVertexBuffer.Load(strandBaseByteOff + (actualVerts - 1u) * 16u + 12u);
        totalStrandLen = f16tof32(tipDw3 & 0xffffu);   // v5 [0x020c]
    }
    if (totalStrandLen <= 0.0001f) return;             // [0x0210..0x0218] -> L_0c20

    // [0x021c..0x0318] 读取线段两端点 V[segIdx] (v[6:9]) 和 V[segIdx+1] (v[10:13]) + 变换矩阵 + 包围盒
    uint4 vtx0 = g_StrandVertexBuffer.Load4(strandBaseByteOff + segIdx * 16u);        // [0x024c]
    uint4 vtx1 = g_StrandVertexBuffer.Load4(strandBaseByteOff + (segIdx + 1u) * 16u); // [0x026c]

    uint instIdx = g_HairDrawParts[partIdx].instanceIndex; // off 0x58
    float3x4 localToWorld = g_HairInstances[instIdx].currLocalToWorld; // off 0x30..0x5f
    float3   fineOffset   = f16tof32(g_HairInstances[instIdx].fineOffset_f16x3); // off 0x90..0x97
    float3   worldTrans   = float3(localToWorld[0].w, localToWorld[1].w, localToWorld[2].w) + fineOffset; // [0x0300..0x0318]

    float3 boundsMin = f16tof32(g_HairDrawParts[partIdx].boundsMin_f16x3); // off 0x60, 0x64, 0x68 lo16
    float3 boundsExt = f16tof32(g_HairDrawParts[partIdx].boundsExt_f16x3); // off 0x60, 0x64, 0x68 hi16
    float4x4 viewProj = cbCamera.viewProj; // [0x02f4] off 0x160

    // [0x031c..0x0458] 16-bit UNORM 解包 -> 世界空间 -> 4D 齐次裁剪空间 c0, c1
    float3 localP0 = (float3(vtx0.xyz & 0xffffu) * (1.0f / 65535.0f)) * boundsExt + boundsMin;
    float3 localP1 = (float3(vtx1.xyz & 0xffffu) * (1.0f / 65535.0f)) * boundsExt + boundsMin;

    float3 worldP0 = mul((float3x3)localToWorld, localP0) + worldTrans; // v6, v17, v18 [0x0394..0x041c]
    float3 worldP1 = mul((float3x3)localToWorld, localP1) + worldTrans; // v19, v20, v21 [0x03ac..0x0428]

    float4 c0 = mul(viewProj, float4(worldP0, 1.0f)); // (v6, v12, v17, v10) [0x040c..0x05c0]
    float4 c1 = mul(viewProj, float4(worldP1, 1.0f)); // (v23, v18, v26, v24)

    // [0x0464..0x064c] 精确 6 平面 4D 齐次视锥 Liang-Barsky 线段裁剪 (DX/PS5 [0, w] 深度范围)
    // 6 个裁剪平面有向距离：w-x>=0, w+x>=0, w-y>=0, w+y>=0, z>=0, w-z>=0
    float d0[6] = { c0.w - c0.x, c0.w + c0.y, c0.w + c0.x, c0.w - c0.y, c0.z, c0.w - c0.z };
    float d1[6] = { c1.w - c1.x, c1.w + c1.y, c1.w + c1.x, c1.w - c1.y, c1.z, c1.w - c1.z };
    float tMin = 0.0f, tBack = 0.0f;
    [unroll] for (int p = 0; p < 6; ++p) {
        if (d0[p] < 0.0f) tMin  = max(tMin,  saturate(-d0[p] / (d1[p] - d0[p])));
        if (d1[p] < 0.0f) tBack = max(tBack, saturate(-d1[p] / (d0[p] - d1[p])));
    }
    float tMax = 1.0f - tBack;                         // v19 [0x0630]
    if (tMin >= tMax) return;                          // [0x0648..0x064c] -> L_0c20

    // [0x0650..0x07c8] 沿裁剪子区间 [tMin, tMax] 插值端点，并查 16 点 1D 发丝宽度曲线 LUT
    uint   partFlags = g_HairDrawParts[partIdx].flags; // off 0x50
    float  widthDiv  = max(0.01f, f16tof32(g_HairDrawParts[partIdx].packedWidthInvLen & 0xffffu)); // off 0x5c.lo
    float  invRestL  = f16tof32(g_HairDrawParts[partIdx].packedWidthInvLen >> 16);                 // off 0x5c.hi
    float  invLen    = ((partFlags & 1u) != 0u) ? rcp(max(0.0001f, totalStrandLen)) : invRestL;    // [0x0658..0x06e0]

    float arc0 = (segIdx == 0u)       ? 0.0f : f16tof32(vtx0.w & 0xffffu); // [0x0678..0x068c]
    float arc1 = ((segIdx + 1u) == 0u)? 0.0f : f16tof32(vtx1.w & 0xffffu); // [0x0690..0x06ac]
    float u0   = saturate(arc0 * invLen);              // v3 [0x0700]
    float u1   = saturate(arc1 * invLen);              // v4 [0x06f8]

    uint lutRow = g_HairDrawParts[partIdx].packedLutRows & 0xffffu; // off 0x84.lo
    uint idx0 = min(14u, (uint)(u0 * 15.0f)); float f0 = saturate(u0 * 15.0f - (float)idx0);
    uint idx1 = min(14u, (uint)(u1 * 15.0f)); float f1 = saturate(u1 * 15.0f - (float)idx1);
    float rawR0 = lerp(g_HairWidthCurveLUT.Load(int3(idx0, lutRow, 0)).r,
                       g_HairWidthCurveLUT.Load(int3(idx0 + 1, lutRow, 0)).r, f0); // [0x0740..0x07b4]
    float rawR1 = lerp(g_HairWidthCurveLUT.Load(int3(idx1, lutRow, 0)).r,
                       g_HairWidthCurveLUT.Load(int3(idx1 + 1, lutRow, 0)).r, f1); // [0x074c..0x07b8]

    float r0 = rawR0 / widthDiv;                       // v8 [0x07cc]
    float r1 = rawR1 / widthDiv;
    float rClip0 = lerp(r0, r1, tMin);                 // v12 [0x07fc]
    float rClip1 = lerp(r0, r1, tMax);                 // v8  [0x0804]

    // [0x0684..0x06bc, 0x07b0..0x0880] 裁剪后齐次端点透视除法 -> NDC，并做二次严密 NDC 视锥边界守护
    float4 cc0 = lerp(c0, c1, tMin);
    float4 cc1 = lerp(c0, c1, tMax);
    float invW0 = rcp(cc0.w); float invW1 = rcp(cc1.w);
    float3 ndc0 = cc0.xyz * invW0;                     // (v4, v5, v3)
    float3 ndc1 = cc1.xyz * invW1;                     // (v6, v7, v11)

    float clipHalfW0 = 0.5f * abs(rClip0) * abs(invW0); // v13 [0x0818, 0x0830]
    float clipHalfW1 = 0.5f * abs(rClip1) * abs(invW1); // v14 [0x0820, 0x0838]

    bool ok0 = (abs(ndc0.x) <= 1.0f) && (abs(ndc0.y) <= 1.0f) && (ndc0.z > 0.0f) && (ndc0.z <= 1.0f);
    bool ok1 = (abs(ndc1.x) <= 1.0f) && (abs(ndc1.y) <= 1.0f) && (ndc1.z > 0.0f) && (ndc1.z <= 1.0f);
    if (!(ok0 && ok1)) return;                         // [0x07e8..0x0880] -> L_0c20

    // [0x0884..0x09c8] 屏幕像素投影、各向异性像素半径计算与随机亚像素面积重要性剔除
    float2 vpSize = cbVisHairViewport.vpSize;          // s8, s9
    float  proj00 = cbCamera.proj00;                   // s4 (off 0x40)
    float  proj11 = cbCamera.proj11;                   // s5 (off 0x54)
    uint   frameIdx = g_FrameGlobals.frameIndex;       // s0 (off 0x5f0)

    float2 uv0 = float2(saturate(ndc0.x * 0.5f + 0.5f), saturate(1.0f - (ndc0.y * 0.5f + 0.5f)));
    float2 uv1 = float2(saturate(ndc1.x * 0.5f + 0.5f), saturate(1.0f - (ndc1.y * 0.5f + 0.5f)));
    float2 p0  = uv0 * vpSize;                         // (v8, v9)
    float2 p1  = uv1 * vpSize;                         // (v10, v12)

    float2 segVec   = p1 - p0;
    float  invSegL  = rsqrt(dot(segVec, segVec));      // [0x0920..0x093c]
    float2 segDir   = segVec * invSegL;
    float2 segNorm  = float2(-segDir.y, segDir.x);     // (v5, v4) 垂直于线段的屏幕法向! [0x0940..0x0944]

    // 各向异性投影半径换算系数：水平丝按 proj11*vpH 缩放宽度，垂直丝按 proj00*vpW 缩放宽度
    float radiusToPx = 0.5f * (abs(segDir.x) * (proj11 * vpSize.y) + abs(segDir.y) * (proj00 * vpSize.x)); // v20 [0x094c..0x0960]

    // 端点取偶四舍五入 (round_even) 并计算屏幕像素长度
    float2 p0Snap   = round(p0);                       // (v6, v7) [0x095c, 0x0968]
    float2 p1Snap   = round(p1);                       // (v23, v18) [0x0924, 0x0928]
    float2 snapDelta = p1Snap - p0Snap;                // (v8, v9)
    float  snapLen   = length(snapDelta);              // v17 [0x0994..0x09a8]

    // 64 帧循环时域 IGN 偏移种子 (每发丝独立加盐 37)
    float temporalShift = (float)((strandIdx + frameIdx + 37u) & 63u) * 5.588238f; // v2 [0x0900..0x0934]
    float2 midPos = 0.5f * (p0Snap + p1Snap) + temporalShift;
    float  ignMid = InterleavedGradientNoise(midPos);  // v12 [0x096c..0x09bc]

    // 真实屏幕面积 (px^2) = (pxR0 + pxR1) * snapLen；若面积 < ignMid 则随机丢弃 (俄罗斯轮盘赌抗锯齿)
    float trueAreaPx = radiusToPx * (clipHalfW0 + clipHalfW1) * snapLen; // v10 [0x09ac..0x09c0]
    if (trueAreaPx < ignMid) return;                   // [0x09c4..0x09c8] -> L_0c20

    // [0x09cc..0x0a30] 720p 自适应随机宽度膨胀 (3x 膨胀上限 1.0px) 与采样迭代次数计算
    uint packedRenderParams = g_HairDrawParts[partIdx].packedRenderParams; // s12 (off 0x8c)
    float aaDilationByte    = (float)((packedRenderParams >> 8) & 0xffu);  // [0x09f4]
    uint  checkerMask2x2    = packedRenderParams >> 24;                    // s20 [0x0a7c]

    // 2.82352948f = 720.0f / 255.0f -> 低分辨率下略增膨胀便于 TAA 重建，4K 下自动收敛
    float aaBoost   = 1.0f + aaDilationByte * (2.82352948f / vpSize.y);    // v12 [0x09d0..0x0a00]
    float pxR0      = radiusToPx * clipHalfW0;         // v10
    float pxR1      = radiusToPx * clipHalfW1;         // v16
    float dilatedR0 = max(pxR0, min(1.0f, 3.0f * aaBoost * pxR0)); // v15 [0x0a04..0x0a20]
    float dilatedR1 = max(pxR1, min(1.0f, 3.0f * aaBoost * pxR1)); // v21 [0x09e0..0x0a1c]

    float numSamples = (dilatedR0 + dilatedR1) * snapLen; // v16 [0x0a24..0x0a28]
    if (numSamples <= 0.0f) return;                    // [0x0a2c..0x0a30] -> L_0c20

    // [0x0a34..0x0aa8] 2D 准随机环形光栅化初始相位：uAcross (v18), tAlong (v19)
    float stepT         = rcp(max(2.0f, snapLen));     // v17 [0x0a48, 0x0a64]
    float deltaZ        = ndc1.z - ndc0.z;             // v11 [0x0a60]
    float deltaTrueR    = pxR1 - pxR0;                 // v13 [0x0a4c, 0x0a68]
    float deltaDilatedR = dilatedR1 - dilatedR0;       // v14 [0x0a78]

    // 注意 XY 转置喂入 IGN，确保初始 (uAcross, tAlong) 彼此解相关
    float uAcross = InterleavedGradientNoise((p1Snap + temporalShift).yx); // v18 [0x0a34..0x0a9c]
    float tAlong  = InterleavedGradientNoise((p0Snap + temporalShift).yx); // v19 [0x0a3c..0x0aa8]

    // [0x0ab0..0x0c1c] 软件细丝光栅化主循环 (循环 ceil(numSamples) 次)
    do {
        // [0x0ab8..0x0b08] 在膨胀后的细丝带矩形内按 (tAlong, uAcross) 生成屏幕采样像素坐标
        float rDil = dilatedR0 + tAlong * deltaDilatedR;         // v20
        float acrossOff = (2.0f * uAcross - 1.0f) * rDil;        // v21 in [-rDil, +rDil]
        float2 samplePos = (p0Snap + tAlong * snapDelta) + acrossOff * segNorm;
        uint2  pxCoord   = (uint2)(clamp(samplePos, 0.0f, vpSize) + 0.5f); // (v21, v22)

        // [0x0b0c..0x0b50] 无偏随机覆盖率测试：补偿 3x 宽度膨胀带来的能量守恒
        float ignPx   = InterleavedGradientNoise((float2)pxCoord + temporalShift); // v23
        float rTrue   = pxR0 + tAlong * deltaTrueR;              // v24
        float covProb = aaBoost * (rTrue / rDil);                // v24: 若膨胀 3x 则 prob = 1/3

        if (covProb >= ignPx) { // [0x0b4c..0x0b50]
            // [0x0b58..0x0b7c] 2x2 像素四元组棋盘 LOD 掩码过滤
            uint quadBit = 1u << (((pxCoord.y & 1u) << 1) | (pxCoord.x & 1u));
            if ((checkerMask2x2 & quadBit) != 0u) {
                // [0x0b8c..0x0be4] 软件 Early-Z 预读 + 64-bit Reverse-Z 原子最大值写入
                uint2 existingVBuf = g_HairVisBuffer.Load(int3(pxCoord, 0)); // [0x0b8c] 延迟隐藏!

                // 利用 image_load 飞行周期并行计算深度与 64-bit V-Buffer 字
                float zClip = ndc0.z + tAlong * deltaZ;
                float zNorm = saturate(zClip * cbVisHairViewport.depthScale + cbVisHairViewport.depthBias);
                uint  depth24 = (uint)(zNorm * 16777215.0f + 0.5f); // [0x0ba8..0x0bb4]

                uint2 newVBuf;
                newVBuf.x = (uint)(payload64 & 0xffffffffull) | 1u; // bit 0 = 1 (CS 软件光栅化标记)
                newVBuf.y = (uint)(payload64 >> 32) | (depth24 << 8);

                // 仅当新深度严格更近 (Reverse-Z: new > existing) 时才发射原子操作，大幅削减 L2 原子竞争
                if (((uint64_t)existingVBuf.y << 32 | existingVBuf.x) <
                    ((uint64_t)newVBuf.y      << 32 | newVBuf.x)) { // [0x0bc8..0x0bcc]
                    InterlockedMax(g_HairVisBuffer[pxCoord], newVBuf); // [0x0bdc] image_atomic_umax dmask:0x3
                }
            }
        }

        // [0x0be8..0x0c1c] 2D 环形步进：沿宽度每次步进 0.5px，溢出后回绕并沿长度推进 stepT
        numSamples -= 1.0f;
        uAcross    += 0.5f / rDil;
        if (uAcross > 1.0f) {
            uAcross = frac(uAcross);
            tAlong  = frac(tAlong + stepT);
        }
    } while (numSamples > 0.0f); // [0x0c14..0x0c1c] -> L_0ab0
}
```

### 1.3 RDNA2 指令级黑科技剖析

1. **为什么不用传统 DDA / Bresenham 而采用 2D 准随机环形扫描（Quasi-MC Toroidal Stepping）**：
   - 传统 Bresenham 仅覆盖 1 像素细线，无法处理 **1px~4px 变宽细丝**，也无法在 **亚像素宽度（如 0.15px）** 下保持无偏抗锯齿。
   - `CS_VisHair` 将宽度膨胀为 `min(1.0, 3 * aaBoost * pxR)`，同时每像素以概率 `aaBoost * pxR / dilatedR` 执行随机 IGN 写入；且沿宽度每步固定跨 `0.5px`（`uAcross += 0.5 / rDil`），回绕时沿长度推进一步 `stepT = 1 / max(2, snapLen)`，并以 `numSamples = (dilatedR0 + dilatedR1) * snapLen` 精确匹配像素面积。配合 64 帧时域 IGN 抖动，TAA 能够无闪烁地重建远高于屏幕像素密度的亿级发丝。
2. **软件 Early-Z 预读隐藏延迟（`[0x0b8c..0x0bdc]`）**：
   - 头发像素往往存在 50~200 层严重过绘制（Overdraw），直接对 `RWTexture2D<uint2>` 发射 `image_atomic_umax` 会打爆 RDNA2 GL2 原子单元。
   - 编译器在 `0b8c` 先发射普通走 L1 缓存的 `image_load`，紧接着利用其内存延迟窗口完成 `zNorm -> depth24 -> 64-bit pack`（`0b94..0bc0`），最后在 `0bc8` 执行 `v_cmpx_lt_u64` 仅对确实击败当前最近深度的极少数像素发射 `image_atomic_umax`。
3. **2x2 像素四元组棋盘掩码（`[0x0b58..0x0b7c]`）**：
   - 仅用 4 条标量/向量位指令（`v_lshlrev`, `v_and`, `v_and_or_b32`, `v_lshlrev`, `v_and`），即可根据 `HairDrawPart[0x8c].b3` 控制任意 2x2 像素子集（如半速率棋盘 `0b1001`/`0b0110` 或 1/4 速率 `0b0001`），实现按部位/距离无开销动态降分辨率光栅化。
4. **SDWA 零移位 16-bit UNORM 解包（`[0x0320..0x0354]`）**：
   - `v_cvt_f32_u32_sdwa v8, v8 src0_sel:WORD_0` 直接取寄存器低 16 位转浮点，省去 `v_and_b32 0xffff`，紧接 `v_mul_legacy_f32 0x37800080`（`1/65535`）与 `v_fma_f32` 完成包围盒反量化。

---

## 2. `PS_HairStrandVBuffer_8e7634e5_Wrapped`（69 条指令 — 100% 逐条还原）

### 2.1 元信息与资源绑定表

- **着色器名称**：`PS_HairStrandVBuffer_8e7634e5_Wrapped`
- **阶段 / Wave 大小**：`PS` | `Wave64`
- **代码区间 / 指令数**：`0xf20..0x1098`（376 Bytes），`69` 条指令，`0` bad words，`0B` 常量池
- **像素着色器插值输入（2 个）**：
  - `attr0.x`（`flags=1`, flat/`p0`）：`uint packedSegSeed = (strandSeed9 << 23) | (globalSegIdx & 0x7fffff)`
  - `attr1.x`（`flags=2`, linear/perspective）：`float coverage`（丝带横截面覆盖率/不透明度）

| Root Slot | SGPR | `tbl_off` | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|---|---|
| `slot=0` | `s8` | `0x068` | `0x1a0` | SRV | `13` | `2048` | `4` | `g_FrameGlobals`（`[0x5f0]` 读取 `frameIndex`） |
| `slot=0` | `s8` | `0x0a8` | `0x2a0` | SRV | `71` | `336` | `4` | `g_HairDrawParts`（`[0x8c] >> 24` 读取 2x2 棋盘掩码） |
| `slot=2` | `s10..s13` | `0x000` | `0x000` | RootConst | `500` | `0` | `4` | `s10 = lodIndex (0..7)`, `s13 = partIndex (0..8191)` |

### 2.2 100% 逐条溯源 HLSL 伪代码

```hlsl
uint2 PS_HairStrandVBuffer(
    float4 svPos          : SV_Position, // v2=x, v3=y, v4=z (Reverse-Z)
    nointerpolation uint packedSegSeed : ATTR0, // attr0.x -> v5
    float coverage        : ATTR1        // attr1.x -> v0
) : SV_Target0
{
    // [0x0000..0x006c] 2x2 像素棋盘掩码测试
    uint  partIdx      = rootConst.partIndex;  // s13
    uint  lodIdx       = rootConst.lodIndex;   // s10
    uint2 pxCoord      = (uint2)svPos.xy;      // [0x001c..0x0020]
    uint  quadBit      = 1u << (((pxCoord.y & 1u) << 1) | (pxCoord.x & 1u)); // [0x0030..0x0040]
    uint  checkerMask  = g_HairDrawParts[partIdx].packedRenderParams >> 24;  // [0x004c..0x005c] off 0x8c

    bool killPixel = true; // v6 = -1 [0x0064]
    if ((checkerMask & quadBit) != 0u) { // [0x0068..0x006c] -> L_00e4
        // [0x0070..0x00e4] 时域 IGN 随机覆盖率剔除 (与 CS_VisHair 同源公式与加盐 37)
        uint  frameIdx      = g_FrameGlobals.frameIndex;         // s0 (off 0x5f0)
        uint  strandSeed9   = packedSegSeed >> 23;               // v1 [0x0084]
        float temporalShift = (float)((strandSeed9 + frameIdx + 37u) & 63u) * 5.588238f;
        float ign           = InterleavedGradientNoise(svPos.xy + temporalShift); // [0x00a8..0x00d4]
        killPixel           = (coverage < ign);                  // [0x00d8..0x00dc]
    }

    // [0x00e4..0x00f8, 0x0168..0x0174] 若整 Wave 全剔除则走 exp null 早退
    if (killPixel) discard;

    // [0x00fc..0x0144] 打包 64-bit V-Buffer (与 CS_VisHair 完全同构，唯 bit[0] = 0!)
    uint depth24 = (uint)(saturate(svPos.z) * 16777215.0f + 0.5f); // [0x00fc..0x0110]
    uint64_t vbuf64 = (uint64_t)depth24;
    vbuf64 = (vbuf64 << 13) | (uint64_t)partIdx;                   // [0x0114..0x011c]
    vbuf64 = (vbuf64 << 23) | (uint64_t)(packedSegSeed & 0x7fffffu);// [0x0120..0x0128]
    vbuf64 = (vbuf64 <<  3) | (uint64_t)lodIdx;                    // [0x0134..0x013c]
    vbuf64 = (vbuf64 <<  1);                                       // [0x0140..0x0144] bit0 = 0 (HW PS!)

    uint2 outVal = uint2((uint)(vbuf64 & 0xffffffffull), (uint)(vbuf64 >> 32)); // (v2, v3)

    // [0x014c..0x0164] 导出尾声 (详见下方 2.3 节剖析)
    return outVal;
}
```

### 2.3 与 `CS_VisHair` 对比及 RDNA2 导出尾声黑科技剖析

1. **软硬件双路径分工**：
   - `CS_VisHair` 适用于 **细、远、亚像素发丝**（绕过光栅化管线 2x2 像素四元组 75%+ 辅助通道浪费与图元装配瓶颈，直接软件扫描 + `image_atomic_umax`）。
   - `PS_HairStrandVBuffer` 适用于 **近景特写粗发丝**（屏幕宽度 > 若干像素时，硬件光栅器借助 Hi-Z、Early-Z 硬件深度测试和光栅化吞吐远高于软件逐点迭代；同时通过 `bit 0 = 0` 与 `CS_VisHair` 的 `bit 0 = 1` 严格区分）。
2. **`[0x0114]` 零成本高 32 位移出技巧**：
   - 在 `0114: v_lshlrev_b64 v[0:1], 13, v[0:1]` 之前，`v1` 中残留着浮点 `ign` 值，编译器并未插入 `v_mov_b32 v1, 0` 清零——因为后续累计左移 `13 + 23 + 3 + 1 = 40` 位（`>= 32`），`v1` 原有位全部自然移出丢弃，直接省去一条 VALU 指令。
3. **`[0x014c..0x015c]` RDNA2 / PS5 动态 MRT 导出格式补丁槽（Export Patch Slot）发现**：
   - 原始反汇编在 `0140..0144` 将原始 64-bit 整型打包结果存入 `v2`（低 32 位）和 `v3`（高 32 位）后，紧跟以下 5 条指令：
     ```asm
     014c: s_nop 0
     0150: s_nop 0
     0154: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3
     0158: s_nop 0
     015c: exp mrt0 v0, v0, off, off done compr vm
     ```
   - 若未经修改直接运行，`v_cvt_pkrtz_f16_f32` 会将 `uint2(v2, v3)` 视作两个 `float32` 压成 `fp16x2`，彻底破坏 64-bit V-Buffer。这正是 PS5 / AMD RDNA2 离线着色器编译器为 **运行时 PSO 导出格式热补丁（Dynamic `SPI_SHADER_COL_FORMAT` Export Patching）** 预留的 24 字节标准尾声槽位（前留 2 个 `s_nop` + 1 条转换 + 1 个 `s_nop` + `exp`）：离线默认填入 `16_ABGR` 压缩导出占位，在绑定实际 `R32G32_UINT`（`32_GR`）V-Buffer RenderTarget 构建 PSO 时，驱动/引擎直接将该槽位原位补丁为 `exp mrt0 v2, v3, off, off done vm`。

---

## 3. `CS_ResolveToGBufferTiled_0`（1,647 insns）vs `Tiled_7`（2,466 insns）逐块对比与 8 档分桶揭秘

![图 15 · SMH 毛发 3-bit 特征分桶与零拓扑原地断发机制](../figures/fig15_smh_3bit_bins_and_decal_cut.svg)

### 3.1 核心发现：0~7 八档的精确含义 = 3-bit 正交特性分桶掩码（`0b000` .. `0b111`）

通过直接比对 `Tiled_0` 与 `Tiled_7` 的瓦片队列索引、资源绑定表和全部指令块，彻底推翻「采样数分级或 LOD 分级」的猜测，获得 100% 汇编实证：

1. **瓦片队列索引机制实证（`[0x001c..0x006c]`）**：
   - 两者均为 `Wave32`，从 `slot=1 + 0x020`（`srv reg=238`, `g_TileListBuffer`）读取当前 16x16 屏幕瓦片坐标。
   - `g_TileListBuffer` 头部 `dword[0..7]`（字节偏移 `0..28`）存放 **8 个分桶的瓦片计数 `tileCounts[0..7]`**，紧跟 `dword[8..]` 按每桶 `maxTilesPerBin`（`cb17[2]`）步幅连续存放 8 个桶的压缩瓦片坐标 `(tileY << 16) | tileX`：
     - **`Tiled_0`**：读 `g_TileListBuffer[0]`（`0028: off null`）作为上限，读 `g_TileListBuffer[8 + groupID.x]`（`0044..004c`）。
     - **`Tiled_7`**：读 `g_TileListBuffer[7]`（`0028: off 28`）作为上限，读 `g_TileListBuffer[8 + 7 * maxTilesPerBin + groupID.x]`（`0054..0064: s_mul_i32 s5, s18, 7`）。

2. **`Tiled_0` (`0b000`) 与 `Tiled_7` (`0b111`) 的精确三大特性差异对照表**：

| 对比维度 | `CS_ResolveToGBufferTiled_0`（1,647 insns，`0b000`） | `CS_ResolveToGBufferTiled_7`（2,466 insns，`0b111`） | 差异源码块（`Tiled_7` PC） |
|---|---|---|---|
| **资源表规模** | 28 项（含 3 Sampler, 14 SRV, 9 UAV, 2 CBV） | **34 项（精确多出 5 个贴花 SRV + 1 个火焰体素 UAV）** | 见下表 3.2 |
| **正交特性 1：火焰烧焦 3D 体素** | **无**（不插值局部坐标，不读 `uav reg=1`） | **启用**：透视正确插值 `localPos`，从 `uav reg=1`（`0x440`）的 8x8x8 火焰体素手动三线性采样 `ubyte1` 烧焦度 `burn` -> 反照率拉向焦炭 `0.04`、粗糙度拉向 `1.0`、随机翻转 `shadingModel -> 0` | `[0x1f30..0x2170]`（+117 insns） |
| **正交特性 2：投射毛发贴花着色** | **无**（不加载 `reg=231, 229, 20, 228, 225`） | **启用**：在引导丝静止姿态折线上用 `v_med3_f32` 按弧长定位 3D 静止点 -> 遍历 128-bit 贴花位图 -> 球体剔除 + OBB 投影 + 多层图集采样 + 亮度保持混合贴花反照率与粗糙度 | `[0x2170..0x2d48]`（+565 insns） |
| **正交特性 3：G-Buffer 软覆盖率混合** | **硬覆写（Opaque Overwrite）**：不读现有 G-Buffer，直接将毛发属性 `image_store` 覆盖 8 个 G-Buffer 目标；GBuffer0.A 携带 `pedFlag(32)` 位 | **Read-Modify-Write 软混合**：计算 `alpha = 1 / aaBoost`，先 `image_load` 背景 Velocity / sRGB Albedo / 24-bit Oct Normal / AuxNormal / GBuffer7，执行 sRGB->Linear 混合再转 sRGB、法线球面插值归一化、F0 与 `0.04` 混合、Porter-Duff `over` 合成；仅当 `shadingModel == 6` 才写 GBuffer5 切线缓冲 | `[0x0298, 0x0e60..0x0e98, 0x2dd8..0x3434]`（+137 insns） |

> 严谨说明：当前转储集仅包含全关（Tier 0 = `0b000`）与全开（Tier 7 = `0b111`）两个端点变体，因此可 100% 确定 8 个分桶正是上述 3 个正交高阶特性的 `2^3 = 8` 组合掩码；而三个特性各自精确映射到 bit0 / bit1 / bit2 中的哪一位，需读取 Tier 1 / 2 / 4 变体方可唯一确定。

### 3.2 元信息与完整资源绑定表（含 `Tiled_7` 新增 6 项标注）

- **阶段 / Wave 大小**：`CS` | `Wave32`
- **代码大小**：`Tiled_0`: `0x168..0x2490`（9,000B, 1,647 insns） | `Tiled_7`: `0x168..0x35a0`（13,368B, 2,466 insns）

| Root Slot | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 仅 T7? | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|---|
| `slot=0 (s4)` | `0x000` | SRV | `73` | `416` | `4` | 共有 | `g_PedWetnessDirt`（角色潮湿度/积水高度/泥土参数，stride `0x1a0`） |
| `slot=0 (s4)` | `0x120` | SRV | `231` | `420` | `4` | **仅 T7** | `g_ProjDecals`（投射贴花实例数组，stride `0x1a4`） |
| `slot=0 (s4)` | `0x160` | SRV | `12` | `2044` | `4` | 共有 | `g_WeatherGlobals`（`[0x1f8].hi` 读取全局湿润高光偏置） |
| `slot=0 (s4)` | `0x1a0` | SRV | `13` | `2048` | `4` | 共有 | `g_FrameGlobals`（`[0x5a4]` 雨水缩放/偏置；`[0x5f0]` `frameIndex`） |
| `slot=0 (s4)` | `0x1c0` | SRV | `229` | `32` | `4` | **仅 T7** | `g_DecalMaterialTable`（贴花材质图集无绑定索引与平铺参数） |
| `slot=0 (s4)` | `0x1e0` | SRV | `77` | `1` | `4` | 共有 | `g_StrandVertexBuffer`（16B 顶点与 12B 根部记录） |
| `slot=0 (s4)` | `0x240` | SRV | `72` | `176` | `4` | 共有 | `g_HairInstances`（前后帧 3x4 矩阵、火焰体素偏移与包围盒） |
| `slot=0 (s4)` | `0x2a0` | SRV | `71` | `336` | `4` | 共有 | `g_HairDrawParts`（毛发部位元数据） |
| `slot=0 (s4)` | `0x2c0` | SRV | `20` | `1` | `4` | **仅 T7** | `g_PartDecalMaskBuffer`（部位级贴花启用位掩码） |
| `slot=0 (s4)` | `0x2e0` | SRV | `228` | `1472` | `4` | **仅 T7** | `g_DecalClusters`（实体贴花空间包围盒与 128-bit 桶位图，stride `0x5c0`） |
| `slot=0 (s4)` | `0x320` | SRV | `7` | `48` | `4` | 共有 | `g_PedData`（`[+28] >> 16` 映射角色潮湿/污垢索引） |
| `slot=0 (s4)` | `0x360` | SRV | `225` | `4` | `8` | **仅 T7** | `g_DecalPosTex`（`Texture2D<uint>`，`R11G10B11` 量化贴花 3D 中心） |
| `slot=0 (s4)` | `0x380` | SRV | `109` | `4` | `8` | 共有 | `g_DirtNoiseTex`（4 通道污垢噪声贴图） |
| `slot=0 (s4)` | `0x3c0` | SRV | `110` | `4` | `8` | 共有 | `g_DirtRoughnessTex`（污垢粗糙度贴图，B 通道 `dmask:0x4`） |
| `slot=0 (s4)` | `0x3e0` | SRV | `79` | `4` | `8` | 共有 | `g_HairMaterialLUT0`（16x4 变体：`R`=粗糙度, `G`=散射/次高光, `B`=透射/自发光） |
| `slot=0 (s4)` | `0x400` | SRV | `80` | `4` | `8` | 共有 | `g_HairAlbedoLUT1`（16x4 变体：毛发根到梢基础反照率 RGB） |
| `slot=0 (s4)` | `0x440` | UAV | `1` | `1` | `4` | **仅 T7** | `g_FireVolumeBuffer`（由 `CS_CalculateFireVolumes` 写入的 8x8x8 火焰烧焦体素） |
| `slot=1 (s5->s84)` | `0x020` | SRV | `238` | `4` | `4` | 共有 | `g_TileListBuffer`（8 档瓦片计数 + 压缩瓦片坐标列表） |
| `slot=1 (s5->s84)` | `0x040` | SRV | `232` | `4` | `8` | 共有 | `g_SceneDepth`（主场景硬件 Reverse-Z 深度图） |
| `slot=1 (s5->s84)` | `0x060` | SRV | `237` | `4` | `8` | 共有 | `g_HairVisBuffer`（`Texture2D<uint2>` 64-bit 毛发 V-Buffer） |
| `slot=1 (s5->s84)` | `0x080` | UAV | `15` | `4` | `8` | 共有 | `g_HairTileFlagUAV`（1/16 分辨率 16x16 活跃毛发瓦片标记图） |
| `slot=1 (s5->s84)` | `0x0a0` | UAV | `20` | `4` | `8` | 共有 | `GBuffer4_MotionVectors`（屏幕空间 2D 速度向量 `RG`） |
| `slot=1 (s5->s84)` | `0x0c0` | UAV | `22` | `4` | `8` | 共有 | `GBuffer6_AuxNormal`（次层/贴花法线叠层，毛发覆盖后重置为 `(0.5,0.5,0.5,1)`） |
| `slot=1 (s5->s84)` | `0x0e0` | UAV | `23` | `4` | `8` | 共有 | `GBuffer7_DecalMask`（贴花/覆盖率权重掩码，T7 执行 Porter-Duff `over` 合成） |
| `slot=1 (s5->s84)` | `0x100` | UAV | `18` | `4` | `8` | 共有 | `GBuffer2_F0Emissive`（`RGB`=角蛋白 F0 编码 `sqrt(1-sqrt(1-0.04646*w))`, `A`=透射/发光） |
| `slot=1 (s5->s84)` | `0x120` | UAV | `19` | `4` | `8` | 共有 | `GBuffer3_CoatPedID`（`R=0.5`, `G`=潮湿清漆/孔隙度, `BA`=16-bit `pedEntityIdx`） |
| `slot=1 (s5->s84)` | `0x140` | UAV | `21` | `4` | `8` | 共有 | `GBuffer5_HairTangentMacroN`（`RG`=Duff ONB 八分象限切线 + 4-bit AO/标志, `BA`=16-bit 宏观头皮八面体法线） |
| `slot=1 (s5->s84)` | `0x160` | UAV | `17` | `4` | `8` | 共有 | `GBuffer1_SmoothnessNormal`（`R`=湿润光滑度, `GBA`=24-bit 12+12 八面体圆柱微法线） |
| `slot=1 (s5->s84)` | `0x180` | UAV | `16` | `4` | `8` | 共有 | `GBuffer0_AlbedoShadingID`（`RGB`=IEC 61966-2-1 sRGB 反照率, `A`=ShadingModel ID `6/0` + 标志） |
| `slot=1 (s5->s84)` | `0x1a0` | CBV | `0` | `0` | `4` | 共有 | `cbCamera`（`[0xa0]` 相机朝向/视轴, `[0x160]` `currViewProj`, `[0x1a0]` `prevViewProj`） |
| `slot=1 (s5->s84)` | `0x1c0` | CBV | `17` | `0` | `4` | 共有 | `cbResolveTiles`（`uint2 vpSize; uint maxTilesPerBin;`） |

### 3.3 完整 HLSL 伪代码（统一呈现 `Tiled_0` 共享骨架与 `Tiled_7` 全部扩展块，精确双 PC 标注）

```hlsl
// 宏开关说明：
//   Tiled_0 (0b000): ENABLE_FIRE_VOL = 0, ENABLE_PROJ_DECAL = 0, ENABLE_SOFT_GBUFFER_BLEND = 0
//   Tiled_7 (0b111): ENABLE_FIRE_VOL = 1, ENABLE_PROJ_DECAL = 1, ENABLE_SOFT_GBUFFER_BLEND = 1
void CS_ResolveToGBufferTiled(uint3 groupId : SV_GroupID, uint3 localId : SV_GroupThreadID)
{
    // [T0: 0x001c..0x0090 | T7: 0x001c..0x009c] 瓦片分桶取址与视口裁剪
    uint tileCount = g_TileListBuffer[TIER_BIN_INDEX]; // T0: off 0; T7: off 28 (7*4)
    if (groupId.x >= tileCount) return;

    uint packedTile = g_TileListBuffer[8u + TIER_BIN_INDEX * cbResolveTiles.maxTilesPerBin + groupId.x];
    uint2 px = uint2((packedTile & 0xffffu) + localId.x, (packedTile >> 16) + localId.y);
    if (px.x >= cbResolveTiles.vpSize.x || px.y >= cbResolveTiles.vpSize.y) return;

    // [T0: 0x0094..0x01b4 | T7: 0x00a0..0x01c0] 64-bit V-Buffer 读取 + 主场景 Reverse-Z 遮挡早退
    uint2 vbuf = g_HairVisBuffer.Load(int3(px, 0));
    bool resolved = false;
    if ((vbuf.x | vbuf.y) != 0u) {
        float hairDepth  = saturate((float)(vbuf.y >> 8) * (1.0f / 16777215.0f));
        float sceneDepth = g_SceneDepth.Load(int3(px, 0)).r;
        // 含半 LSB 偏置 (0.5 / 16777215.0 = 0x33000001) 的 Reverse-Z 深度测试
        if (hairDepth + (0.5f / 16777215.0f) >= sceneDepth) {
            // [T0: 0x01b8..0x0294 | T7: 0x01c4..0x02a0] 解包 V-Buffer 元数据
            uint lodIdx      = (vbuf.x >> 1) & 7u;
            bool isSubLod    = (lodIdx > 0u);
            uint subLodIdx   = isSubLod ? (lodIdx - 1u) : 0u;
            uint globalSeg   = (vbuf.x >> 4) & 0x7fffffu;
            uint partIdxPlus1 = ((((vbuf.y << 5) | (vbuf.x >> 27)) & 0x1fffu)) + 1u; // 0 代表已完成
            float2 pixelCenter = (float2)px + 0.5f;
            float3 camForward  = cbCamera.camAxis; // off 0xa0

            // [T0: 0x0298..0x1ef8 | T7: 0x02a8..0x2d78] Wave32 按 partIdx 标量化瀑布循环
            // 同一个 Wave 中属于同一 HairDrawPart 的所有像素共享一次标量 SMEM 读取
            while (partIdxPlus1 != 0u) {
                uint activePartPlus1 = WaveReadLaneFirst(partIdxPlus1);
                if (partIdxPlus1 != activePartPlus1) continue;
                partIdxPlus1 = 0u;

                uint partIdx = activePartPlus1 - 1u;
                uint instIdx = g_HairDrawParts[partIdx].instanceIndex;
                int  pedIdx  = g_HairInstances[instIdx].pedEntityIdx;
                int  wetDirtIdx = (pedIdx >= 0) ? (int)(g_PedData[pedIdx].wetDirtPacked >> 16) : -1;
                uint scalpSrv   = g_HairDrawParts[partIdx].scalpMeshSrv; // << 5

                // [T0: 0x0348..0x0500 | T7: 0x0358..0x0518] 反推 strandIdx / segIdx 与顶点偏移
                uint packedCounts = g_HairDrawParts[partIdx].packedVertCounts;
                uint vertsPerStrand = isSubLod ? (packedCounts >> 24) : ((packedCounts >> 16) & 0xffu);
                uint segsPerStrand  = vertsPerStrand - 1u;
                uint strandIdx      = globalSeg / segsPerStrand;
                uint segIdx         = globalSeg % segsPerStrand;
                if (strandIdx >= g_HairDrawParts[partIdx].baseStrandCount + g_HairDrawParts[partIdx].extraStrandCount)
                    continue;

                // [T0: 0x0504..0x0a68 | T7: 0x051c..0x0aa0] 加载前后相邻顶点：重建双端点位置、上一帧位置与中心差分切线
                // 端点 0 (V[segIdx-1], V[segIdx], V[segIdx+1]) + V[0].dw3 (0..3 材质变体号) + V[last].dw3 (总弧长)
                // 端点 1 (V[segIdx], V[segIdx+1], V[segIdx+2])
                // 每个顶点: currPos = unorm16(lo16) * boundsExt + boundsMin
                //           prevPos = currPos - f16(hi16)   <-- v_fma_mix_f32 单指令还原上一帧局部坐标!
                //           T0 = normalize(pos[segIdx+1] - pos[segIdx-1])
                //           T1 = normalize(pos[segIdx+2] - pos[segIdx])
                uint variantOffset = (v0_dw3 & 3u) * 16u; // {0, 16, 32, 48} 索引 64 宽 LUT 的 4 套材质变体

                // [T0: 0x0820..0x0d68 | T7: 0x0830..0x0d98] 变换至世界/裁剪空间 + 4D 齐次 6 平面裁剪
                // currWorld0/1 = mul(currLocalToWorld, local0/1), prevWorld0/1 = mul(prevLocalToWorld, prevLocal0/1)
                // T_world0/1   = mul((float3x3)currLocalToWorld, T0/1)
                // 对 (currClip0, currClip1) 执行与 CS_VisHair 完全相同的 6 平面 Liang-Barsky 裁剪得 [tMin, tMax]

                // [T0: 0x0d68..0x0f5c | T7: 0x0da4..0x0fa8] 像素中心到 2D 屏幕线段的最近点投影 + 透视正确属性插值
                float2 scrP0 = ClipToScreen(cc0, vpSize);
                float2 scrP1 = ClipToScreen(cc1, vpSize);
                float  tScr  = saturate(dot(pixelCenter - scrP0, scrP1 - scrP0) / dot(scrP1 - scrP0, scrP1 - scrP0));

                // 以 invZ = clip.w / clip.z 为透视权重做精确有理插值
                float w0 = cc0.w / cc0.z, w1 = cc1.w / cc1.z;
                float invWInterp = rcp(lerp(w0, w1, tScr));
                float3 T_world = normalize(lerp(Tw0 * w0, Tw1 * w1, tScr) * invWInterp);
                float  arcLen  = lerp(arc0 * w0, arc1 * w1, tScr) * invWInterp;
                float  worldZ  = lerp(worldP0.z * w0, worldP1.z * w1, tScr) * invWInterp;
                #if ENABLE_FIRE_VOL // T7 额外插值局部坐标 localPos 供 8x8x8 火焰体素采样 [T7: 0x0f1c..0x0f60]
                float3 localPos = lerp(localP0 * w0, localP1 * w1, tScr) * invWInterp;
                #endif

                // 精确每像素 2D 运动向量重建 (含 v_cmp_class_f32 0x1f8 NaN/Inf 保护)
                float4 cClip = lerp(cc0, cc1, tScr);
                float4 pClip = lerp(prevClip0, prevClip1, tScr);
                float2 velPx = float2((pClip.x / pClip.w - cClip.x / cClip.w) * 0.5f * vpSize.x,
                                      (cClip.y / cClip.w - pClip.y / pClip.w) * 0.5f * vpSize.y);
                velPx = isfinite(velPx) ? velPx : 0.0f;

                #if ENABLE_SOFT_GBUFFER_BLEND // [T7: 0x0298, 0x0e60..0x0e98]
                float aaBoost = 1.0f + (float)((g_HairDrawParts[partIdx].packedRenderParams >> 8) & 0xffu)
                                     * (2.82352948f / vpSize.y);
                float blendAlpha = rcp(aaBoost); // s52 -> v29
                #endif

                // [T0: 0x0f58..0x10a8 | T7: 0x0fa4..0x10f8] 双 16 点材质 LUT 插值 (LUT0: 粗糙/次高光/发光, LUT1: Albedo)
                float uLen = saturate(arcLen * invLen);
                float uTip = saturate(arcLen / totalStrandLen);
                uint  lutIdx = min(14u, (uint)(uLen * 15.0f));
                float lutFrac = saturate(uLen * 15.0f - (float)lutIdx);
                uint  x0 = variantOffset | lutIdx, x1 = (variantOffset | 1u) + lutIdx; // 注: 实为 variantOffset + idx 与 + idx + 1

                float3 mat0 = lerp(g_HairMaterialLUT0.Load(int3(x0, row0, 0)).rgb,
                                   g_HairMaterialLUT0.Load(int3(x1, row0, 0)).rgb, lutFrac);
                float  roughness = mat0.r;
                float  specShift = mat0.g;
                float  emissive  = ((partFlags >> 10) & 1u) ? mat0.b : 0.0f;
                float3 albedo    = lerp(g_HairAlbedoLUT1.Load(int3(x0, row1, 0)).rgb,
                                        g_HairAlbedoLUT1.Load(int3(x1, row1, 0)).rgb, lutFrac);
                uint shadingModel = ((partFlags >> 12) & 1u) ? 0u : 6u; // 6 = RAGE 9 Marschner 毛发着色模型

                // [T0: 0x10a8..0x1158 | T7: 0x10ec..0x11c0] 随机圆柱截面微法线抖动 (IGN 驱动圆柱方位角)
                float3 B = normalize(cross(T_world, camForward));
                float3 N_front = cross(B, T_world);
                float  rCyl = 2.0f * InterleavedGradientNoise((float2)px + ((frameIdx + 18u) & 63u) * 5.588238f) - 1.0f;
                float3 N_strand = rCyl * B + sqrt(saturate(1.0f - rCyl * rCyl)) * N_front;

                // [T0: 0x1148..0x1390 | T7: 0x119c..0x13fc] 宏观头皮法线 (16-bit 八面体解码 OR 球心径向投影并半正交化于 T)
                StrandRootRecord root = LoadStrandRootRecord(partIdx, strandIdx);
                float3 N_macro;
                if ((partFlags & 0x200u) == 0u) {
                    N_macro = normalize(mul((float3x3)currLocalToWorld, DecodeOct16(root.macroOct)));
                } else {
                    float3 worldCenter = mul(currLocalToWorld, float4(g_HairInstances[instIdx].center_f16x3, 1.0f));
                    float3 d = worldPos - worldCenter;
                    d.z = max(0.0f, d.z);
                    N_macro = normalize(d - 0.5f * dot(d, T_world) * T_world);
                }

                // [T0: 0x1394..0x1730 | T7: 0x1400..0x17a8] 头皮网格重心插值：4 段 Hermite 根到梢自遮挡 + 潮湿/污垢遮罩
                // 若 bindless scalpHeader[0xa8] == 3：
                //   读取 4 个控制点 [0, 1/3, 2/3, 1] 的自遮挡值 (全局 + 顶点重心插值 50/50 混合)
                //   在 uTip 所在区间执行 cubic smoothstep: s^2 * (3 - 2*s) -> hairAO (默认 0.5)
                //   specShift = saturate(hairAO * specShift);
                //   dirtMask  = (0.5 * (hairAO - 1.0) + 1.0) * scalpDirtMask;
                //   wetMask   = (1.0 - 0.5 * hairAO)         * scalpWetMask;

                // [T0: 0x1730..0x1968 | T7: 0x17a8..0x19d8] 染发/挑染/调色板纹理混合
                if (g_HairDrawParts[partIdx].dyeMaskSrv != 0u) {
                    float4 dyeMask = SampleBindless(dyeMaskSrv, root.scalpUV);
                    float3 dyeCol  = dyeMask.rgb;
                    if (g_HairDrawParts[partIdx].dyePaletteSrv != 0u) {
                        // 从调色板 LUT 按 3 个行号 c0, c1, c2 采样，并用 dyeMask.r/b 混合
                        dyeCol = SampleDyePalette3Layer(dyePaletteSrv, dyeMask, part.paletteRows);
                    }
                    float dyeAlpha = dyeMask.a * (part.dyeAlphaByte / 255.0f);
                    albedo = lerp(albedo, albedo * dyeCol, dyeAlpha); // v_fma(dyeCol, albedo, -albedo) * dyeAlpha + albedo
                }

                // [T0: 0x1968..0x1ed8 | T7: 0x19d8..0x1f30] 涉水高度潮湿 + 淋雨潮湿 + 泥土/血迹/污垢叠加
                float wetness = EvaluateHeightAndRainWetness(wetDirtIdx, worldZ, wetMask);
                if (wetDirtIdx >= 0 && (g_PedWetnessDirt[wetDirtIdx].flags & 32u) != 0u) {
                    // 采样 g_DirtNoiseTex (0x380) 与 g_DirtRoughnessTex (0x3c0)
                    // 按 Rec.709 亮度 (0.2125, 0.7154, 0.0721) 做对比度保持泥土颜色与粗糙度混合
                    // 若 dirtAlpha > max(0.0001, IGN(px, frame+3))，强制 shadingModel = 0, emissive = 0
                }
                // 湿润光滑度压缩：wetSmoothness = lerp(smoothness, lerp(0.7, 1.0, smoothness), wetness)
                float smoothness = saturate(1.0f - roughness);
                float wetRoughness = saturate(roughness - (lerp(0.7f, 1.0f, smoothness) - smoothness) * wetness);
                float wetCoat = (128.5f / 255.0f - g_WeatherGlobals.wetBias_f16) * (0.99f * wetness);

                // =========================================================================
                // [仅 Tiled_7: 0x1f30..0x2170] 正交特性 1：8x8x8 3D 火焰烧焦体素手动三线性采样
                // =========================================================================
                #if ENABLE_FIRE_VOL
                uint fireVolOff = g_HairInstances[instIdx].fireVolumeByteOffsetPlus1;
                if (fireVolOff != 0u) {
                    float3 uvw = saturate((localPos - fireAabbMin) / (fireAabbMax - fireAabbMin));
                    uint3  i0  = min(6u, (uint3)(uvw * 7.0f));
                    float3 f   = saturate(uvw * 7.0f - (float3)i0);
                    uint   addr = fireVolOff + (i0.z << 8) + (i0.y << 5) + (i0.x << 2);
                    // 4 次 buffer_load_dwordx2 (一次取 x 与 x+1 共 8 字节)，偏移 -1/+31/+255/+287 对应 1-based 地址
                    // 全部提取 ubyte1 (bits[15:8] = charAmount) 并做完整 8 角点三线性插值 -> burnAmount
                    float burnAmount = TrilinearSampleFireByte1(g_FireVolumeBuffer, addr, f);
                    float ignFire    = max(1.0f / 255.0f, InterleavedGradientNoise(scrPos + ((frameIdx + 61u) & 63u) * 5.588238f));

                    albedo       = lerp(albedo, 0.04f, burnAmount);         // [0x2108..0x2158] 焦炭黑化
                    wetRoughness = lerp(wetRoughness, 1.0f, burnAmount);    // [0x2150, 0x216c] 焦灰全哑光
                    emissive    *= (1.0f - burnAmount);                     // [0x2144]
                    if (burnAmount > ignFire) {                             // [0x2140..0x2164]
                        shadingModel = 0u; // 烧焦处退化为普通哑光 PBR，关闭毛发高光
                        emissive     = 0.0f;
                    }
                }
                #endif

                // =========================================================================
                // [仅 Tiled_7: 0x2170..0x2d48] 正交特性 2：投射贴花 (血迹/油漆/泥浆) 实时发丝着色
                // =========================================================================
                #if ENABLE_PROJ_DECAL
                uint decalHeader = g_HairDrawParts[partIdx].decalHeader; // off 0x138
                if (decalHeader != 0u) {
                    // [0x21a0..0x25ac] 沿最大权重引导丝的静止姿态折线累进弧长，用 v_med3_f32(arcLen, lenPrev, lenCurr)
                    // 精确定位当前着色点对应的引导段 [nodeA, nodeB]，在头皮 3 顶点间重心+段内双线性插值出 3D restPos
                    float3 restPos = ReconstructRestPoseOnGuidePolyline(scalpSrv, root, arcLen);

                    // [0x25f0..0x2d38] 4x uint32 (128-bit) 贴花位图 s_ff1_i32_b32 位扫描遍历
                    // 对每个命中贴花：
                    //   1. 检查部位贴花位图 g_PartDecalMaskBuffer (off part[0x98])
                    //   2. 从 g_DecalPosTex 解包 R11G10B11 中心，测球体距离 distSq < 1.0
                    //   3. 投影至贴花 OBB 局部 UV，采样 RGBA 反照率 + 可选 2 路遮罩 + 镂空遮罩 + 粗糙度贴图
                    //   4. 径向衰减 saturate(1 - (distSq - 0.65) / 0.35) + 可选 Rec.709 亮度保持调制 [0x2cc0..0x2cfc]
                    //   5. 按 maxBlend = part[0x94].b3 / 63.75 将贴花 RGB 与粗糙度混合到 albedo / wetRoughness [0x25b8..0x25e8]
                }
                #endif

                resolved = true;
            } // end Wave32 scalarized partIdx loop
        }
    }

    if (!resolved) return;

    // [T0: 0x1f14..0x1f58 | T7: 0x2d94..0x2dd8] Wave 内选举唯一首活跃线程写入 16x16 毛发活跃瓦片标记
    if (WaveGetLaneIndex() == firstbitlow(WaveActiveBallot(true).x)) {
        g_HairTileFlagUAV[px >> 4] = float4(1.0f, 1.0f, 1.0f, 1.0f); // slot1 + 0x080
    }

    // =========================================================================
    // G-Buffer 写出阶段：Tiled_0 直接硬覆写 vs Tiled_7 读改写软覆盖率混合
    // =========================================================================
    #if !ENABLE_SOFT_GBUFFER_BLEND
        // [T0: 0x1f5c..0x2320] 硬覆写 8 个 G-Buffer UAV
        GBuffer0_AlbedoShadingID[px] = float4(LinearToSRGB(albedo), ((shadingModel & 31u) | (pedFlag ? 32u : 0u)) / 255.0f);
        GBuffer1_SmoothnessNormal[px] = float4(saturate(1.0f - wetRoughness), EncodeOct24_3xU8(N_strand));
        float f0Enc = sqrt(1.0f - sqrt(1.0f - 0.04646096f * f0Weight)); // 头发角蛋白 IOR ~1.55
        GBuffer2_F0Emissive[px]       = float4(f0Enc, f0Enc, f0Enc, emissive);
        GBuffer3_CoatPedID[px]        = float4(0.5f, wetCoat, (pedIdx & 0xff) / 255.0f, ((pedIdx >> 8) & 0xff) / 255.0f);
        GBuffer4_MotionVectors[px]    = float4(velPx.x, velPx.y, velPx.x, velPx.x);
        GBuffer5_HairTangentMacroN[px]= EncodeHairTangentAndMacroNormal(N_strand, T_world, N_macro, specShift, flagBit11);
        GBuffer6_AuxNormal[px]        = float4(0.5f, 0.5f, 0.5f, 1.0f);
        GBuffer7_DecalMask[px]        = float4(0.0f, 0.0f, 0.0f, 1.0f);
    #else
        // [T7: 0x2de0..0x3434] Read-Modify-Write 软覆盖率混合 (alpha = 1 / aaBoost)
        float2 bgVel = GBuffer4_MotionVectors.Load(int3(px, 0)).rg;
        bool validBg = (abs(bgVel.x) < 4096.0f) && (abs(bgVel.y) < 4096.0f);
        float alpha  = validBg ? blendAlpha : 1.0f;

        float2 outVel = lerp(validBg ? bgVel : velPx, velPx, alpha);
        GBuffer4_MotionVectors[px] = float4(outVel.x, outVel.y, outVel.x, outVel.x);

        float3 bgAlbedoLin = SRGBToLinear(GBuffer0_AlbedoShadingID.Load(int3(px, 0)).rgb);
        GBuffer0_AlbedoShadingID[px] = float4(LinearToSRGB(lerp(bgAlbedoLin, albedo, alpha)), (shadingModel & 31u) / 255.0f);

        float4 bgGB1   = GBuffer1_SmoothnessNormal.Load(int3(px, 0));
        float4 bgAuxN  = GBuffer6_AuxNormal.Load(int3(px, 0));
        float  bgMaskA = GBuffer7_DecalMask.Load(int3(px, 0)).a;
        float3 bgN     = DecodeOct24_3xU8(bgGB1.gba);
        if (1.0f - bgAuxN.a > 0.0f) bgN = normalize(bgN * bgAuxN.a + (bgAuxN.rgb * 2.0f - 1.0f));
        float3 outN    = normalize(lerp(bgN, N_strand, alpha));

        GBuffer1_SmoothnessNormal[px] = float4(lerp(bgGB1.r, saturate(1.0f - wetRoughness), alpha), EncodeOct24_3xU8(outN));
        GBuffer6_AuxNormal[px]        = float4(0.5f, 0.5f, 0.5f, 1.0f);
        GBuffer7_DecalMask[px]        = float4(0.0f, 0.0f, 0.0f, 1.0f - (1.0f - bgMaskA) * (1.0f - alpha));

        // 介电质背景 F0=0.04 (1-F0=0.96) 与毛发角蛋白 F0=0.04646096*w 在内层平方根内线性混合
        float f0Enc = sqrt(1.0f - sqrt(0.96f - alpha * (f0Weight * 0.04646096f - 0.04f)));
        GBuffer2_F0Emissive[px] = float4(f0Enc, f0Enc, f0Enc, alpha * emissive);
        GBuffer3_CoatPedID[px]  = float4(0.5f, wetCoat, (pedIdx & 0xff) / 255.0f, ((pedIdx >> 8) & 0xff) / 255.0f);

        // 仅当最终仍保持毛发着色模型 6 时，写入各向异性切线与宏观头皮法线缓冲
        if (shadingModel == 6u) { // [0x32d8..0x342c]
            GBuffer5_HairTangentMacroN[px] = EncodeHairTangentAndMacroNormal(outN, T_world, N_macro, specShift, flagBit11);
        }
    #endif
}
```

### 3.4 RDNA2 指令级黑科技剖析

1. **Wave32 标量化瀑布循环（Scalarization Waterfall，`[T0: 0x02a0..0x1ef4]`）**：
   - 一个 16x16 瓦片内往往混杂多个 `partIndex`（如头顶发丝、鬓角、睫毛、胡须）。通过 `v_readfirstlane_b32 s1, v28` 每次抽出一个唯一 `partIndex`，将整条着色链中的 `g_HairDrawParts`、`g_HairInstances`、`g_PedWetnessDirt`、贴花位图和纹理描述符全部留在 **SGPR + SMEM（标量高速缓存）** 中执行，避免 VGPR 膨胀和发散纹理句柄瀑布。
2. **Duff et al. (2017) 无分支正交基 + 3-bit 八分象限切线极限压缩（`[T0: 0x2108..0x22dc]` / `[T7: 0x32e0..0x342c]`）**：
   - 延迟管线做 Marschner / Dual-Scattering 毛发高光需要同时拥有 **微圆柱法线 `N_strand`**、**发丝切线 `T`** 与 **宏观头皮法线 `N_macro`**。
   - 因为 `T` 严格垂直于 `N_strand`，RAGE 9 直接在 `N_strand` 上用 Duff 2017 算法构造正交切平面 `(b1, b2)`，将 `T` 投影为 2D 单位圆向量 `(tx, ty)`，再以 **3-bit 八分象限索引**（`bit2=(tx<0), bit1=(ty<0), bit0=(|tx|<|ty|)`）配合 `min(|tx|, |ty|) * sqrt(2)`（`0x3fb504f3`）压缩进仅 11 bit（`GBuffer5.r` 8-bit + `GBuffer5.g[6:4]` 3-bit），顺手把 4-bit 发丝自遮挡/次高光塞进 `GBuffer5.g[3:0]`、把 1-bit 标志塞进 `GBuffer5.g[7]`、把 16-bit 宏观头皮八面体法线塞进 `GBuffer5.ba`——**单个 32-bit `RGBA8` UAV 装下了完整 Marschner + Dual-Scattering 所需的全部几何与散射属性**！
3. **Wave 级单线程写瓦片标记（`[T0: 0x1f14..0x1f50]`）**：
   - 利用 `v_mbcnt_lo_u32_b32 v3, -1, 0` 计算自身 Lane ID，与 `s_ff1_i32_b32 s0, exec_lo`（首个活跃 Lane ID）比对，仅由 1 条线程执行 `image_store` 写入 `g_HairTileFlagUAV[px >> 4]`，直接砍掉 96.9% 的冗余瓦片标记带宽。
4. **时域 IGN 驱动的圆柱截面微法线（`[T0: 0x10cc..0x1158]`）**：
   - 将像素对应的细丝截面视为面向相机的半圆柱，用 `r = 2 * IGN - 1` 随机抽样圆柱横截面偏角 `sin(theta) = r, cos(theta) = sqrt(1 - r^2)`，使单像素细丝在 TAA 积累下呈现真实的 3D 圆柱高光展宽，彻底消除卡片状扁平反光。
5. **单条 `v_fma_mix_f32` 解包上一帧局部坐标（`[T0: 0x0644, 0x06a8, 0x06bc]`）**：
   - 发丝顶点将帧间位移 `deltaPos = currPos - prevPos` 以 FP16 塞在 `dword0..2` 的高 16 位中，RDNA2 混合精度指令 `v_fma_mix_f32 dst, currPos, 1.0, -vtx op_sel:[0,0,1] op_sel_hi:[0,0,1]` 在 1 条指令内同时完成高 16 位 FP16->FP32 转换、取反与加法，零额外开销还原上一帧位置以生成丝级精确 TAA/运动模糊速度向量。

---

## 4. `smh_modify:CS_CalculateFireVolumes_a6f00f51_Wrapped`（648 条指令）

### 4.1 元信息与资源绑定表

- **着色器名称**：`smh_modify:CS_CalculateFireVolumes_a6f00f51_Wrapped`
- **阶段 / Wave 大小 / 网格规模**：`CS` | `Wave64` | `[numthreads(64, 1, 1)]` | 固定 `512` 线程 = **`8 x 8 x 8` 3D 局部体素网格**（`0080: v_cmpx_gt_u32 0x200, v0`）
- **代码区间 / 指令数**：`0x168..0xe84`（3,356 Bytes），`648` 条指令，`0` bad words

| Root Slot | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|
| `slot=0 (s4)` | `0x040` | SRV | `103` | `72` | `4` | `g_ScorchStyleTable`（Pass 2 高温焦灼噪声样式与图集配置） |
| `slot=0 (s4)` | `0x0a0` | SRV | `102` | `48` | `4` | `g_FireVolumes`（48B 非对称六半轴火焰/高温双层椭球数组） |
| `slot=0 (s4)` | `0x100` | SRV | `74` | `12` | `4` | `g_FireEntityClusterMap`（角色火焰实体 -> 火焰簇索引映射） |
| `slot=0 (s4)` | `0x140` | SRV | `73` | `60` | `4` | `g_FireClusterTable`（火焰簇头：基准体素号、链表头偏移、噪声幅度、火焰强度） |
| `slot=0 (s4)` | `0x1a0` | SRV | `13` | `2048` | `4` | `g_FrameGlobals`（`[0x5f0]` `frameIndex`, `[0x608]` `elapsedTime`） |
| `slot=0 (s4)` | `0x220` | SRV | `100` | `136` | `4` | `g_FireGlobalParams`（无绑定噪声贴图句柄、图集网格参数、`[116]` 样式索引） |
| `slot=0 (s4)` | `0x240` | SRV | `72` | `176` | `4` | `g_HairInstances`（`[0]` `pedIdx`, `[4]` 体素 UAV 偏移, `[0xa0..0xab]` 3D 包围盒） |
| `slot=0 (s4)` | `0x2c0` | SRV | `20` | `1` | `4` | `g_FireVolumeLinkedList`（压缩链表节点：`lo16=volIdx, hi16=nextNodeIdx`, `0xffff` 终止） |
| `slot=0 (s4)` | `0x320` | SRV | `7` | `48` | `4` | `g_PedData`（`[+20] >> 16` 读取角色火焰实体 ID） |
| `slot=0 (s4)` | `0x340` | SRV | `104` | `92` | `4` | `g_FireStyleTable`（Pass 1 明火噪声样式、火焰滚动速度与余烬参数） |
| `slot=0 (s4)` | `0x440` | UAV | `1` | `1` | `4` | `g_FireVolumeBuffer`（输出 8x8x8 x 4B = 2,048B 烧焦体素，由 `Tiled_7` 消费） |
| `slot=1 (s5->s6)` | `0x000` | SRV | `8` | `128` | `4` | `g_FireRuntimeParams`（`[+12]` 余烬边缘脉动强度缩放） |
| `slot=2 (s6..s9)` | `0x000` | RootConst | `500` | `0` | `4` | `s8 = instanceIdx`（索引 `g_HairInstances`） |

### 4.2 核心 48-Byte 非对称火焰/高温双层椭球结构（`reg=102`）

| 偏移 | 类型 | 字段含义 |
|---|---|---|
| `0x00..0x05` | `f16x3` | 椭球中心 `C = (cx, cy, cz)` |
| `0x06..0x07` | `f16` | `radiusFire`（Pass 1 明火内层椭球阈值半径） |
| `0x08..0x09` | `f16` | `sharpnessScorch`（Pass 2 外层高温焦灼衰减斜率，实际乘以 `100.0f`） |
| `0x0a..0x0b` | `f16` | `sharpnessFire`（Pass 1 内层明火衰减斜率，实际乘以 `100.0f`） |
| `0x0c..0x17` | `f16x6` | **6 方向非对称逆半轴长**：`(invRx+, invRx-), (invRy+, invRy-), (invRz+, invRz-)` |
| `0x18..0x19` | `f16` | `radiusScorch`（Pass 2 外层高温焦灼阈值半径） |
| `0x1c..0x1f` | `u8x4` | `b2`: `emberMask`（`/255.0`，余烬/明火边界发光权重） |

### 4.3 完整 PC 溯源 HLSL 伪代码

```hlsl
[numthreads(64, 1, 1)]
void CS_CalculateFireVolumes(uint3 groupId : SV_GroupID, uint localId : SV_GroupThreadID)
{
    // [0x001c..0x0088] 实体 -> 火焰实体映射，仅保留 0..511 (8x8x8) 个体素线程
    uint voxelIdx = (groupId.x << 6) + localId;        // v0
    uint instIdx  = rootConst.instanceIdx;             // s8
    int  pedIdx   = g_HairInstances[instIdx].pedEntityIdx;
    int  fireEntIdx = (pedIdx >= 0) ? (int)(g_PedData[pedIdx].fireEntPacked >> 16) : -1;
    if (voxelIdx >= 512u) return;                      // [0x0080..0x0088] -> L_0d18

    // [0x00c0..0x029c] 计算 8x8x8 局部体素 3D 坐标并做随机平面噪声投影
    uint3 vc = uint3(voxelIdx & 7u, (voxelIdx >> 3) & 7u, voxelIdx >> 6);
    float3 uvw = (float3)vc * (1.0f / 7.0f);           // 0x3e124925
    float3 voxelPos = lerp(g_HairInstances[instIdx].fireAabbMin_f16,
                           g_HairInstances[instIdx].fireAabbMax_f16, uvw); // (v1, v2, v3) [0x0190..0x0210]

    // 随机选定 2D 噪声采样投影面 (x, z) 或 (y, z) (由 64 帧循环时域 IGN 驱动)
    float ignPlane = frac(52.9829178f * frac((float)((g_FrameGlobals.frameIndex + 47u) & 63u) * 0.40764916f));
    float2 projUV  = (ignPlane < rsqrt(3.0f)) ? voxelPos.yz : voxelPos.xz; // (v4, v5) [0x0270..0x029c]

    // [0x02ec..0x03d4] 读取簇头并采样 Pass 1 明火噪声图集
    uint fireStyleIdx = g_FireGlobalParams.styleIdx;   // off 116
    uint clusterIdx   = g_FireEntityClusterMap[fireEntIdx].clusterIdx;
    float noise1 = SampleNoiseAtlas(g_FireGlobalParams.tex0, g_FireStyleTable[fireStyleIdx], projUV)
                 * (g_FireStyleTable[fireStyleIdx].noiseScale * g_FireClusterTable[clusterIdx].noiseAmp);
    float clusterIntensity = g_FireClusterTable[clusterIdx].intensity; // v11 (off 32)

    // [0x03b0..0x0718] PASS 1: 遍历明火椭球链表 (L_0480 / L_0600)，累加最大火焰密度与余烬权重
    float maxFireDensity = 0.0f;                       // v10
    float rawFireMask    = 0.0f;                       // v13
    float maxEmberMask   = 0.0f;                       // v12
    uint  baseVolIdx     = g_FireClusterTable[clusterIdx].baseVolumeIdx;
    int   listHead       = g_FireClusterTable[clusterIdx].linkedListHeadByteOff;
    if (listHead >= 0) {
        uint node = g_FireVolumeLinkedList.Load(listHead);
        while ((node & 0xffffu) != 0xffffu) {
            FireVolume vol = g_FireVolumes[baseVolIdx + (node & 0xffffu)];
            // 非对称六半轴椭球缩放距离 (按 delta 各分量正负选用独立 invR+ / invR-)
            float3 delta = voxelPos - vol.center;
            float3 invR  = float3(delta.x < 0 ? vol.invRxNeg : vol.invRxPos,
                                  delta.y < 0 ? vol.invRyNeg : vol.invRyPos,
                                  delta.z < 0 ? vol.invRzNeg : vol.invRzPos);
            float dist = length(delta * invR);         // [0x04a8..0x0550]
            // sharpnessFire 为负斜率，椭球内部 (dist + noise1 < radiusFire) 产出正值
            float val  = (vol.sharpnessFire * 100.0f) * (dist + noise1 - vol.radiusFire); // [0x0530..0x056c]
            maxFireDensity = max(maxFireDensity, val);
            rawFireMask    = max(rawFireMask,    val);
            if (val > 0.0f) maxEmberMask = max(maxEmberMask, vol.emberMask); // [0x0574..0x058c]

            node = g_FireVolumeLinkedList.Load(listHead + ((node >> 16) << 2));
        }
    }

    // [0x0718..0x08b8] 动态火锋余烬边缘发光带 (在 rawFireMask * intensity == 0.5 处达峰值 1.0)
    float timeCycles = g_FrameGlobals.elapsedTime * 0.15915494f; // time / (2*pi) [0x0234]
    float2 animUV    = frac(frac(g_FireStyleTable[fireStyleIdx].scrollSpeed * timeCycles)
                            + g_FireStyleTable[fireStyleIdx].animUvScale * projUV);
    float animNoise  = SampleNoiseAtlas(g_FireGlobalParams.tex1, g_FireStyleTable[fireStyleIdx], animUV);

    float intensitySq = clusterIntensity * clusterIntensity; // v9 [0x0748]
    float fireBurn    = saturate(maxFireDensity) * intensitySq; // v10 [0x074c, 0x078c]
    float flameBand   = 1.0f - 2.0f * abs(saturate(rawFireMask) * clusterIntensity - 0.5f); // v11 [0x0778, 0x0790]
    float emberGlow   = 0.0f;
    if (flameBand > 0.0f) { // [0x0798, 0x08ac]
        float mod = (1.0e-11f * g_FireStyleTable[fireStyleIdx].emberScale * animNoise * flameBand)
                  * g_FireRuntimeParams.emberPulse + 1.0f;
        emberGlow = saturate(mod * maxEmberMask);      // v11 [0x0884..0x08b0]
    }

    // [0x08b8..0x0c64] PASS 2: 遍历同链表的外层高温/焦灼椭球 (radiusScorch, sharpnessScorch, 带 >=1.0 早停!)
    float noise2 = SampleNoiseAtlas(g_FireGlobalParams.tex0, g_ScorchStyleTable[fireStyleIdx], projUV)
                 * (g_ScorchStyleTable[fireStyleIdx].noiseScale * g_FireClusterTable[clusterIdx].noiseAmp);
    float maxScorch = 0.0f;                            // v5
    if (listHead >= 0) {
        uint node = g_FireVolumeLinkedList.Load(listHead);
        while ((node & 0xffffu) != 0xffffu) {
            FireVolume vol = g_FireVolumes[baseVolIdx + (node & 0xffffu)];
            float3 delta = voxelPos - vol.center;
            float3 invR  = float3(delta.x < 0 ? vol.invRxNeg : vol.invRxPos,
                                  delta.y < 0 ? vol.invRyNeg : vol.invRyPos,
                                  delta.z < 0 ? vol.invRzNeg : vol.invRzPos);
            float dist = length(delta * invR);
            float val  = (vol.sharpnessScorch * 100.0f) * (dist + noise2 - vol.radiusScorch);
            maxScorch  = max(maxScorch, val);
            if (maxScorch >= 1.0f) break;              // [0x0ab4..0x0abc / 0x0c24..0x0c2c] 提前退出循环!

            node = g_FireVolumeLinkedList.Load(listHead + ((node >> 16) << 2));
        }
    }

    // [0x0c64..0x0d18] 打包 3 通道 8-bit 烧焦体素并写入 uav reg=1 (1-based 字节偏移减 1)
    float charAmount = max(fireBurn, intensitySq * saturate(maxScorch)); // v1 [0x0c84, 0x0c94]
    float ch0_total  = saturate(max(emberGlow, charAmount));             // bits[7:0]: 综合火热/包络遮罩
    float ch1_char   = saturate(charAmount);                             // bits[15:8]: 焦黑/哑光系数 (Tiled_7 直接读取!)
    // bits[23:16]: 灰化/烧断衰减因子——仅当烧焦度超过 90% 且离开明火边缘带后从 0 急剧拉升至 1
    float ch2_ash    = saturate((1.0f - saturate(emberGlow)) * saturate((charAmount - 0.9f) * 10.0f)); // [0x0c88, 0x0c98, 0x0cb0, 0x0ce0]

    uint packedVoxel = ((uint)(ch0_total * 255.0f + 0.5f))
                     | ((uint)(ch1_char  * 255.0f + 0.5f) << 8)
                     | ((uint)(ch2_ash   * 255.0f + 0.5f) << 16);        // [0x0cbc..0x0d08]

    uint baseOffPlus1 = g_HairInstances[instIdx].fireVolumeByteOffsetPlus1; // off 0x04
    g_FireVolumeBuffer.Store(baseOffPlus1 + voxelIdx * 4u - 1u, packedVoxel); // [0x0cd8, 0x0d10]
}
```

### 4.4 RDNA2 指令级黑科技剖析

1. **6 半轴非对称火焰椭球 SDF（`[0x04a8..0x0550]`）**：
   - 火焰受浮力与风向影响天然呈上下/左右不对称泪滴状；每个椭球仅用 12 字节存储 `(±X, ±Y, ±Z)` 6 个独立的 FP16 逆半轴长，在着色器中以 3 组 `v_cmp_gt_f32 0, delta` + `v_cndmask_b32` 零分支选轴，用 1 个图元即同时表达内层明火区与外层热焦区。
2. **体素级计算与像素级解析彻底解耦**：
   - 将昂贵的链表遍历与多次贴图采样限制在 **仅 512 个局部空间体素（8x8x8 = 2KB）** 上按帧计算；下游 `CS_ResolveToGBufferTiled_7` 只需 4 次 `buffer_load_dwordx2`（32 字节）即可完成任意百万像素发丝的三线性烧焦查询，时间复杂度与屏幕像素数和发丝根数完全解耦！
3. **硬件 `dst_sel:WORD_1` 零移位打包高字节（`[0x0d00..0x0d08]`）**：
   - 打包 `ch2_ash << 16` 时直接用 `v_cvt_u32_f32_sdwa v3, v3 dst_sel:WORD_1` 一步完成浮点转整型并左移 16 位，紧接单条 3 输入 `v_or3_b32 v1, v2, v1, v3` 完成 3 字节合包。

---

## 5. `smh_modify:CS_ProjDecalCut_6f35e8e0_Wrapped`（1,011 条指令）

### 5.1 元信息与资源绑定表

- **着色器名称**：`smh_modify:CS_ProjDecalCut_6f35e8e0_Wrapped`
- **阶段 / Wave 大小 / 线程映射**：`CS` | `Wave64` | `[numthreads(64, 1, 1)]` | **1 线程 = 1 根完整发丝**（`0028: v_lshl_add_u32 v1, s10, 6, v0`）
- **代码区间 / 指令数**：`0x168..0x1744`（5,596 Bytes），`1,011` 条指令，`0` bad words

| Root Slot | 字节偏移 | 类型 | `reg` | `stride` | `dw` | 推断逻辑名称与用途 |
|---|---|---|---|---|---|---|
| `slot=0 (s4)` | `0x120` | SRV | `225` | `420` | `4` | `g_ProjDecals`（420B = `0x1a4` 投射贴花实例，含球半径、OBB 轴、遮罩阈值） |
| `slot=0 (s4)` | `0x1c0` | SRV | `223` | `32` | `4` | `g_DecalMaterialTable`（贴花材质无绑定贴图索引与图集分格） |
| `slot=0 (s4)` | `0x2a0` | SRV | `71` | `336` | `4` | `g_HairDrawParts`（部位顶点数、量化包围盒、根记录偏移、贴花簇头） |
| `slot=0 (s4)` | `0x2c0` | SRV | `20` | `1` | `4` | `g_PartDecalMaskBuffer`（部位级裁剪贴花位图，索引自 `part[0x9c]`） |
| `slot=0 (s4)` | `0x2e0` | SRV | `222` | `1472` | `4` | `g_DecalClusters`（`[0x80]` 包围盒 min, `[0x90]` 包围盒 ext, `[0xa0]` 基址, `[0xa4]` 贴花总数, `[0x1c0..]` 128-bit 位图） |
| `slot=0 (s4)` | `0x360` | SRV | `219` | `4` | `8` | `g_DecalPosTex`（`Texture2D<uint>`，`R11G10B11` 量化贴花中心坐标） |
| `slot=0 (s4)` | `0x480` | UAV | `6` | `1` | `4` | `g_StrandVertexBufferUAV`（可读写发丝顶点缓冲，直接原位剃除/扰动/坍缩顶点！） |
| `slot=1 (s5..s8)` | `0x000` | RootConst | `500` | `0` | `4` | `s8 = partIndex`（`s67 = s8 * 0x150`） |

### 5.2 完整 PC 溯源 HLSL 伪代码（三阶段：根部整丝剃除 -> 中段随机 3D 拨开与断发判定 -> 断发点后段坍缩）

```hlsl
// 公共子流程：评估单个贴花 d 在静止空间 3D 点 pos 处的裁剪/推开权重 (在 Stage A [0x03b0..0x08fc] 和 Stage B [0x0c10..0x1184] 均内联展开)
float EvaluateProjDecalWeight(uint clusterIdx, uint decalIdx, float3 pos, out float outRadius)
{
    ProjDecal dec = g_ProjDecals[decalIdx];
    // [0x03d4..0x0490] 从 R11G10B11 贴图解码贴花 3D 中心：(X: 11b/2047, Y: 10b/1023, Z: 11b/2047, 加 0.5 格心偏置)
    uint packedCenter = g_DecalPosTex.Load(int3((int)dec.posTexX, clusterIdx, 0)).r;
    float3 center = g_DecalClusters[clusterIdx].aabbMin + g_DecalClusters[clusterIdx].aabbExt * float3(
        ((float)(packedCenter >> 21)          + 0.5f) * (1.0f / 2047.0f),
        ((float)((packedCenter >> 11) & 1023u)+ 0.5f) * (1.0f / 1023.0f),
        ((float)(packedCenter & 2047u)        + 0.5f) * (1.0f / 2047.0f)
    );
    outRadius = f16tof32(dec.radiusScale_f16) * dec.baseRadius; // off 0x178, 0x0c
    float3 dNorm = (pos - center) / outRadius;
    float  distSq = dot(dNorm, dNorm);
    if (distSq >= 1.0f) return 0.0f;                   // [0x04bc..0x04c0] 球体早剔

    // [0x04c8..0x08fc] 贴花 OBB 局部投影 UV -> 采样主 Alpha + 至多 3 层可选遮罩 + 镂空反遮罩
    float3 rel = pos - (center - dec.obbOffsetU * dec.axisU + dec.obbOffsetV * dec.axisV);
    float2 uv  = saturate(float2(dot(rel, dec.axisU) * dec.invSizeU,
                                -dot(rel, dec.axisV) * dec.invSizeV));
    float aMain  = SampleBindlessAtlas(dec.albedoTex, dec.atlasCell0, uv).a;         // dmask:0x8
    float mask1  = EvalRemappedMask(dec, 1, uv, aMain); // [0x0694..0x0734]
    float mask2  = EvalRemappedMask(dec, 2, uv, 1.0f);  // [0x0734..0x07c8]
    float mask3  = EvalEdgeFadeMask(dec, 3, uv, aMain); // [0x07c8..0x0868] [0.95*t, t] 过渡带
    float invCut = 1.0f - SampleBindlessAtlas(dec.cutoutTex, dec.atlasCell0, uv).r;  // [0x0868..0x08f8]

    // 径向边缘衰减 saturate(1 - (distSq - 0.65) / 0.35) 与距离平方衰减 1 / (1 + distSq * atten)
    float radialFade = saturate(1.0f - (distSq - 0.65f) * (1.0f / 0.35f));           // [0x08bc..0x08d0]
    float distAtten  = rcp(1.0f + distSq * dec.distAtten);                           // [0x08c4..0x08dc]
    return dec.strength * aMain * mask1 * mask2 * (1.0f - mask3 * dec.edgeWeight)
         * radialFade * distAtten * invCut;
}

[numthreads(64, 1, 1)]
void CS_ProjDecalCut(uint3 groupId : SV_GroupID, uint localId : SV_GroupThreadID)
{
    // [0x0000..0x00f4] 线程到发丝映射 + 末顶点死发丝早退
    uint partIdx   = rootConst.partIndex;              // s8
    uint strandIdx = (groupId.x << 6) + localId;       // v1
    uint totalStrands = g_HairDrawParts[partIdx].baseStrandCount + g_HairDrawParts[partIdx].extraStrandCount;
    if (strandIdx >= totalStrands) return;             // [0x0050..0x0054] -> L_15d8

    uint packedCounts   = g_HairDrawParts[partIdx].packedVertCounts; // off 0x54
    uint guideVerts     = packedCounts & 0xffu;        // s54
    uint vertsPerStrand = (packedCounts >> 16) & 0xffu;// s66 (LOD0 顶点数)
    uint strandBaseOff  = g_HairDrawParts[partIdx].lod0VertBaseByteOffset + strandIdx * vertsPerStrand * 16u;

    // 已剃光发丝 (tip.arcLen <= 0.0001) 直接跳过 [0x009c..0x00f0]
    if (vertsPerStrand > 1u) {
        float tipLen = f16tof32(g_StrandVertexBufferUAV.Load(strandBaseOff + (vertsPerStrand - 1u) * 16u + 12u) & 0xffffu);
        if (tipLen <= 0.0001f) return;
    }

    // [0x00f4..0x030c] 读取 12B 根记录，重心插值求发根静止姿态 3D 位置 rootPos
    StrandRootRecord root = LoadStrandRootRecord(g_StrandVertexBufferUAV, partIdx, strandIdx);
    uint  strandSeed = root.seed * 0x2c9277b5u;        // [0x0174]
    uint3 triVerts   = FetchScalpTriangleVerts(scalpSrv, root); // 支持直连顶点与三角形重心双模式
    float3 rootPos   = BaryInterpGuideNode(scalpSrv, triVerts, guideVerts, /*nodeIdx=*/0, root.bary);

    uint decalHeader = g_HairDrawParts[partIdx].decalHeader; // off 0x138
    uint clusterIdx  = (decalHeader & 0xffffu) - 1u;
    uint subBucket   = decalHeader >> 16;
    uint4 decalMask128 = g_DecalClusters[clusterIdx].bucketMasks[subBucket]; // off 0x1c0 + subBucket*16
    uint  decalBaseIdx = g_DecalClusters[clusterIdx].baseDecalIdx;           // off 0xa0

    // =========================================================================
    // STAGE A [0x0310..0x09b8]: 发根贴花权重累加与随机整丝剃除 (Shave / Wound Bald Spot)
    // =========================================================================
    float totalRootCut = 0.0f;                         // v8
    for (uint word = 0u; word < 4u; ++word) {          // [0x0318..0x0928] 128-bit 位扫描
        uint bits = decalMask128[word];
        while (bits != 0u) {
            uint bit = firstbitlow(bits);
            bits ^= (1u << bit);
            uint localDecal = (word << 5) + bit;
            if (!TestPartDecalMask(partIdx, /*off=0x9c*/localDecal)) continue;
            float dummyR;
            totalRootCut += EvaluateProjDecalWeight(clusterIdx, decalBaseIdx + localDecal, rootPos, dummyR);
        }
    }

    // [0x092c..0x09b8] 3 轮 24-bit 哈希 PRNG (乘子 0xc083c5，右移 12 异或混淆)
    float randRoot = Hash24ToFloat01(strandSeed + root.directOrTriHash); // [0x0930..0x0990]
    if (totalRootCut > randRoot) {                     // [0x0994..0x09b4]
        // 仅 1 条 4-byte 写入将末顶点 dword3 归零 -> 下游 CS_VisHair 在 0210 处秒级剔除整根发丝!
        g_StrandVertexBufferUAV.Store(strandBaseOff + vertsPerStrand * 16u - 4u, 0u);
        return;
    }

    // =========================================================================
    // STAGE B [0x09bc..0x1458]: 幸存发丝逐段遍历 —— 伤口边缘 3D 拨开扰动 + 中段断发判定
    // =========================================================================
    if (vertsPerStrand < 2u) return;
    uint  decalCount = g_DecalClusters[clusterIdx].decalCount; // s72 (off 0xa4)
    float guideStep  = (float)(guideVerts - 1u) / (float)(vertsPerStrand - 1u);

    float  accumDispMag = 0.0f;                        // v14: 当前段衰减后的局部拨开强度
    float3 accumDispVec = 0.0f;                        // (v11, v12, v13): 当前段 3D 随机拨开位移向量
    float  cumulCutBudget = totalRootCut;              // v8: 从发根累计至今的总扰动/剪裁能量
    uint   cutStartNode = vertsPerStrand;              // v9: 若中段断发则记录断点索引 k < vertsPerStrand
    float3 prevNodeRest = rootPos;
    float3 cutPos = 0.0f; float3 cutPrevDelta = 0.0f; float cutArcLen = 0.0f; uint cutDw3Upper = 0u;

    for (uint k = 1u; k < vertsPerStrand; ++k) {       // [0x0a48..0x1430]
        uint   gIdx     = (uint)((float)k * guideStep + 0.5f);
        float3 nodeRest = BaryInterpGuideNode(scalpSrv, triVerts, guideVerts, gIdx, root.bary);
        float  segLen   = max(1e-6f, length(nodeRest - prevNodeRest));
        // 指数衰减因子 exp(-10.0 * segLen)，利用 AMD v_exp_f32(x)=2^x -> -10/ln(2) = -14.42695f (0xc166d4ca)
        float  segDecay = exp2(-14.42695045f * segLen); // v18 [0x0b10..0x0b18]

        if (decalCount > 0u) {
            float3 midPos  = 0.5f * (nodeRest + prevNodeRest); // [0x0b40..0x0b5c]
            // 每段生成 1 个均匀球面随机 3D 单位方向 randDir (cos(phi)*sin(theta), sin(phi)*sin(theta), cos(theta))
            float3 randDir = UniformSphereDirFromHash24(strandSeed, k); // [0x0b28..0x0bbc, 0x118c..0x11f0]

            for (uint d = 0u; d < decalCount; ++d) {   // [0x0bc8..0x1200]
                if (!TestPartDecalMask(partIdx, d)) continue;
                float decRadius;
                float w = EvaluateProjDecalWeight(clusterIdx, decalBaseIdx + d, midPos, decRadius);
                float push = decRadius * (1.0f - segDecay) * w; // [0x11c8..0x11d8] 积分衰减增益
                accumDispMag += push;
                accumDispVec += push * randDir;        // 围绕伤口/贴花边缘将发丝随机拨散
            }
        }

        cumulCutBudget += accumDispMag;                // [0x1208]
        if (accumDispMag > 0.001f) {                   // [0x1210..0x1410]
            uint4 vtx = g_StrandVertexBufferUAV.Load4(strandBaseOff + k * 16u); // [0x1248]
            float3 currPos = UnpackPosU16(vtx.xyz, boundsMin, boundsExt);
            float  arcLenK = f16tof32(vtx.w & 0xffffu);
            float  maxAllowed = arcLenK * randRoot;    // [0x1298] 允许最大扰动/断发阈值与距发根弧长成正比!

            if (accumDispMag > maxAllowed) {           // [0x12e4..0x1318] 钳制位移幅值不越界
                accumDispVec *= (maxAllowed / accumDispMag);
            }
            float3 newPos = currPos + accumDispVec;    // [0x1324..0x132c]

            // [0x131c, 0x1330..0x133c] 中段断发条件：瞬时扰动或累计剪裁能量超过 maxAllowed!
            if (accumDispMag > maxAllowed || cumulCutBudget > maxAllowed) {
                cutStartNode = k;
                cutPos       = newPos;
                cutPrevDelta = f16tof32(vtx.xyz >> 16);
                cutArcLen    = arcLenK;
                cutDw3Upper  = vtx.w & 0xffff0000u;
                break;                                 // 跳出主循环进入 Stage C 坍缩尾部!
            }

            // 未断发：将拨开后的新位置重新量化为 16-bit UNORM 写回 UAV (保持 hi16 速度增量与 dw3 不变)
            uint4 packedVtx = PackPosU16PreserveHi16(newPos, vtx, boundsMin, boundsExt);
            g_StrandVertexBufferUAV.Store4(strandBaseOff + k * 16u, packedVtx); // [0x1344..0x1408]
        }

        // [0x1414..0x142c] 沿发丝向发梢指数衰减拨开偏移，继续下一段
        accumDispMag *= segDecay;
        accumDispVec *= segDecay;
        prevNodeRest  = nodeRest;
    }

    // =========================================================================
    // STAGE C [0x1480..0x15d8]: 中段断发后段顶点原地坍缩 (Tip Collapse)
    // =========================================================================
    if (cutStartNode < vertsPerStrand) {
        // 将断点 k 的 (cutPos, cutPrevDelta, cutArcLen, cutDw3Upper) 打包为标准 16B 顶点
        uint4 collapsedVtx = PackFullStrandVertex(cutPos, cutPrevDelta, cutArcLen, cutDw3Upper, boundsMin, boundsExt);
        // 覆盖写回所有剩余节点 j = cutStartNode .. vertsPerStrand - 1
        for (uint j = cutStartNode; j < vertsPerStrand; ++j) { // [0x15a8..0x15d4]
            g_StrandVertexBufferUAV.Store4(strandBaseOff + j * 16u, collapsedVtx);
        }
    }
}
```

### 5.3 RDNA2 指令级黑科技剖析

1. **零拓扑重排的「断发原地坍缩 + 末顶点置零剃除」双级机制**：
   - 实时剃发/枪伤撕裂毛发若去动态重建索引缓冲区或紧凑化顶点池，在亿级发丝下开销不可接受。
   - RAGE 9 用极简的两级数据约定彻底绕过拓扑重排：
     - **整丝剃除（Stage A）**：只往末顶点 `dword3` 写 1 个 `0`（4 字节），`CS_VisHair` 在入口处单次预读即秒杀整根发丝。
     - **中段剪断（Stage B + C）**：把断点 `k` 之后的所有顶点 `[k .. N-1]` 全部覆写为断点位置与断点弧长 `arcLenK`。由此产生两个自动红利：① `[k .. N-1]` 退化为零长度线段，被 `CS_VisHair` 自动以 `snapLen == 0` 跳过；② 末顶点 `N-1` 的弧长自动变成新的缩短后总长，发丝的根到梢渐变与自遮挡曲线无缝自适应！
2. **基于指数衰减积分的「伤口拨开」物理近似（`[0x0b10..0x0b18, 0x11c8..0x11f0, 0x1418..0x1424]`）**：
   - 通过 `segDecay = exp(-10 * segLen)`（利用 `v_exp_f32` 底数为 2 的特性，预乘 `-10/ln(2) = -14.42695f`）与增益 `decRadius * (1 - segDecay) * w`，对每个贴花作用区生成连续、与离散段数无关的指数平滑 3D 随机位移场，让发丝在枪伤、刀疤或帽子/贴花边界处呈现自然的毛躁拨开而非僵硬的齐刀切面。
3. **24-bit 硬件快速乘加哈希（`v_mad_u32_u24`）与精确四舍五入重打包（`[0x0930..0x0990, 0x1384..0x13f4]`）**：
   - 全程利用 RDNA2 单周期 24-bit 整数乘加 `v_mad_u32_u24` 构造无浮点依赖的 3 轮 24-bit PRNG（同时用于随机剃除阈值和球面均匀 3D 方向采样）。
   - 重新量化 16-bit UNORM 坐标时采用条件 `0.5` 舍入（`val >= 0.5 ? 0.5 : 0` + `val * 65535`，`[0x1394..0x13ec]`），配合 `v_lshlrev_b32_sdwa ... src1_sel:WORD_1` 零破坏保留原顶点高 16 位的帧间速度增量 `deltaPos`。

---

## 6. 全模块核心技术指标汇总表

| 着色器 | 阶段/Wave | 指令数 | 核心算法与管线职责 | 标志性 RDNA2 底层技巧 |
|---|---|---|---|---|
| `CS_VisHair` | CS / W64 | 580 | 软光栅化细丝至 64-bit V-Buffer（`bit0=1`）：4D 裁剪、16 点宽度 LUT、随机面积剔除、3x 膨胀 2D 环形扫描 | `image_load` 软件 Early-Z + `image_atomic_umax` 64-bit Reverse-Z；SDWA 无移位 UNORM16 解包；2x2 棋盘掩码 |
| `PS_HairStrandVBuffer` | PS / W64 | 69 | 近景粗发丝硬件光栅化回退写入同构 64-bit V-Buffer（`bit0=0`） | 2x2 棋盘掩码 + 时域 IGN discard；40-bit 移位省清零；24B 动态 MRT 导出格式热补丁槽 |
| `CS_ResolveToGBufferTiled_0` | CS / W32 | 1,647 | 8 档分桶中极速 `0b000` 档：硬覆写 9 个 G-Buffer UAV（无火焰/无贴花/无背景混合） | `readfirstlane` 标量化瀑布循环；Duff ONB + 3-bit 八分象限切线极限压缩；单线程写 16x16 瓦片标记；`v_fma_mix_f32` 单指令还原上一帧位置 |
| `CS_ResolveToGBufferTiled_7` | CS / W32 | 2,466 | 8 档分桶中全开 `0b111` 档：在 Tier 0 基础上叠加 8x8x8 火焰烧焦 + 128-bit 贴花着色 + G-Buffer 软覆盖率 RMW 混合 | 4x `dwordx2` 手动 3D 三线性烧焦插值；`v_med3_f32` 引导丝弧长定位；sRGB<->Linear 双向精确转换与 24-bit 八面体法线混合 |
| `CS_CalculateFireVolumes` | CS / W64 | 648 | 为每个毛发实例计算 8x8x8 3D 火焰/高温焦灼体素（总包络/焦黑度/灰化烧断 3 通道） | 6 半轴非对称双层火焰椭球链表 + `>=1.0` 早停；`dst_sel:WORD_1` + `v_or3_b32` 零移位三字节合包 |
| `CS_ProjDecalCut` | CS / W64 | 1,011 | 实时投射贴花剃发、伤口边缘 3D 拨开扰动与中段断发原地坍缩 | 末顶点 4B 置零整丝秒杀；`exp2(-14.42695*d)` 指数衰减 3D 拨散；`v_mad_u32_u24` 24-bit 球面 PRNG；零拓扑重排原地坍缩 |
