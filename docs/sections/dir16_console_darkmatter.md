# 方向 16：Xbox Series X/S 主机侧底层“暗物质”全栈闭环

本章节完成 RAGE 9（GTA VI, Xbox Series X/S 零售包 1.0.2.1）游离于 `shaders.rpf` 常规图形着色器库之外的**五大主机底层子系统**全栈逆向与跨层对账：
1. `game_scarlett_master.exe` 内嵌 **10 枚原生 RDNA2 着色器**（136 条指令 100% 逐条反汇编与 HLSL 还原，外加 2 枚 SGD5 压缩清除核）；
2. AMD FidelityFX 4.1.1 **`amd_fidelityfx_upscaler_xbox.dll`** 29 枚 `FSPX` 神经超分计算核与 **27,271 条 INT8 4-way 点积指令**（重点破解 89 条被 LLVM 拒识的 `v_dot4_i32_i8 op_sel:[0,1,0] op_sel_hi:[1,0,1]` 硬件语义）；
3. **D3D12X (`d3d12_xs`) Console ABI** 与主机独有帧提交管线（内联命令包、槽 71-74 管线底部内存写/跨队列无锁等待、`PRIV`/`RTS0` 根签名与槽 57/62/67 原生 PSO 反序列化）；
4. **`XCRDAPI.dll` DirectStorage** 与 Xbox 固定功能 **BCPack**（12/16 通道交错 16-bit 分段指数 rANS + 8B/cycle 预取仲裁 + 256 块历史字典 + BC1/3/4/5/6H/7 六种模式位级重建）；
5. **121 GiB 离线脱水 BVH4**（`core_bvh4.rpf` 等 272,874 流）与 `XboxBvhBuilder.dll`（52 核）GPU 重水化算法，并完成与**卷二方向 4/5 GPU 内联光追着色器（`sr_tracing` 4,608B 旋转 LUT、2KB LDS 栈溢空无栈父指针回溯、64B 压缩叶子）的逐位闭环对账**。

---

## 1. 主机端“暗物质”着色器与容器版图总盘点

常规 `shaders.rpf` 仅包含游戏本体的 26,503 枚 `FSSM` 着色器与离线管线库（25,471 图形 + 2,693 计算 `FSPX` 记录）。在 `shaders.rpf` 之外，零售包内的可执行文件与两个核心 DLL 另行内嵌了 **91 枚明文 DXBC 容器 + 2 枚 SGD5 压缩像素着色器**：

| 宿主镜像 | 容器数 | 原始总字节 | 单容器大小 (min/med/max) | DXBC Chunk 结构 | 二进制程序格式 | 运行时加载通道 |
|---|---:|---:|---:|---|---|---|
| `game_scarlett_master.exe` (明文) | 10 (1 VS + 9 PS) | 9,520 B | 924 / 936 / 992 B | `SFI0 ISG1 OSG1 PSV0 HASH DXIL PRIV` | 仅主机 `XBCH` (`XDAT` tag `0x0d`) -> `FSSM` + `NOBC` (tag `0x07`, 28B)；无 bitcode/ILDN/STAT/RTS0 | 内联传入 `CreatePipelineState`；按 `fssm_sha256` 索引 |
| `game_scarlett_master.exe` (SGD5 压缩) | 2 PS | 1,324 / 1,052 B (解压后) | — | 12B SGD5 头 + raw deflate -> 完整 DXBC | 同上 `XBCH` -> `FSSM`（含 `PS_ClearMulti4_f05fef9c_Wrapped`） | 同上；与明文 VS `exe_embedded_01` 配对组成多 RT 清除管线 |
| `XboxBvhBuilder.dll` | 52 CS | 674,404 B | 4,072 / 7,454 / 74,508 B | `SFI0 ISG1 OSG1 PSV0 RTS0 STAT ILDN HASH DXIL` | 双轨共存：PC LLVM bitcode + 主机 `XBCH` (`XDAT 0x0d` -> `FSSM`, 716B..101KB) + 独立反射用 `STAT` bitcode | 构造函数经 **Device Slot 62** 创建 **53** 个计算 PSO（`GetBVHCompactedSize` 重复创建于 #47 与 #53） |
| `amd_fidelityfx_upscaler_xbox.dll` | 29 CS | 289,656 B | 1,764 / 5,176 / 42,616 B | `SFI0 ISG1 OSG1 PSV0 RTS0 HASH ACCC` | 无 `DXIL`/`FSSM`；`ACCC` 携带未压缩 **`FSPX`** 原生 RDNA2 (`gfx1030` DP4A) 目录 | 优先经 **Device Slot 67** (`DeserializeComputePipelineStateX`, ACO)；失败则置 `FFX_FSR4_XBOX_ACO_ACTIVE=0` 退回 **Slot 62** (NewBE) |
| 其余 14 个随包 DLL | 0 | 0 | — | — | 无内嵌着色器 | — |

> **关键工程发现**：`XboxBvhBuilder.dll` 的 52 枚内核与 `shaders.rpf` 的 26,501 条主索引零重叠（0/52 哈希重合），全部可通过同一套 `XBCH -> FSSM -> RDNA2` 管线解码；而 `amd_fidelityfx_upscaler_xbox.dll` 与 `shaders.rpf` 管线库共用 `FSPX` 原生目录格式，但前者依赖 RDNA2 `gfx1030` 级 INT8 点积扩展（游戏常规着色器仅需 `gfx1013`）。

---

## 2. `game_scarlett_master.exe` 全部 10 枚内嵌 RDNA2 着色器逐条反汇编与功能定论

从零售主程序（120,181,760 字节，SHA-256 `e95020b2fa4a721db3df59fdecf75621730ac559d8835252f6c3b658d5a08993`）文件偏移 `0x688cd3c..0x688fdf6` 切出的 10 枚 0-bad-word 原生 RDNA2 着色器（全部 Wave64，合计 **136 条指令**）构成一套完整的**拉取式顶点（Pull-Model Vertex Fetch）纯色平面图元与着色器辅助清除（Shader-Assisted Clear / Immediate-Mode Flat-Color Quad）管线**。

### 2.1 总表与功能判定（彻底排除 Blit/Resolve/SwapChain/Bink）

| 编号 | 文件偏移 | 阶段 | FSSM 代码段 | 指令数 | 输入/输出特征 | 归类与确凿功能判定 |
|---:|---|---|---|---:|---|---|
| 01 | `0x688cd3c` | **VS** | `0x320..0x3f4` (212B) | 41 | Root SRV `s[8:9]` (stride=1) + `SV_VertexID (v0)`；无 IA 顶点缓冲 | **统一拉取式顶点着色器**（FSSM `01ac7810...0d426f`）：按 Root SRV 头部 4-slot 流描述表分别条件拉取 Slot 0 (`float3` 裁剪空间坐标，`w=1.0`) 与 Slot 3 (`float4` 颜色) |
| 02 | `0x688d208` | **PS** | `0xf20..0xf48` (40B) | 9 | 0 资源；`attr0.x` (`p0` flat) -> `pkrtz(x,x)` -> `mrt0` (`en=0x3 compr`) | **Group A (1 通道平直色直通)**：单通道 RT (`R8`/`R16F`/`R32F`/`A8`) 着色器辅助清除/纯色填充变体 #1 |
| 03 | `0x688d66f` | **PS** | `0xf20..0xf48` (40B) | 9 | 与 02 逐字节一致 | **Group A (1 通道平直色直通)** 变体 #2（区分 `OSG1`/`PSV0`/`PRIV` 输出格式或导出补丁槽） |
| 04 | `0x688dad6` | **PS** | `0xf20..0xf4c` (44B) | 10 | 0 资源；`attr0.xy` (`p0` flat) -> `pkrtz(x,y)` -> `mrt0` (`en=0x3 compr`) | **Group B (2 通道平直色直通)**：双通道 RT (`RG8`/`RG16F`/`RG32F`) 清除/纯色填充变体 #1 |
| 05 | `0x688df46` | **PS** | `0xf20..0xf54` (52B) | 12 | 0 资源；`attr0.xyzw` (`p0` flat) -> `pkrtz(x,y), pkrtz(z,w)` -> `mrt0` (`en=0xf compr`) | **Group C (4 通道 RGBA 平直色直通)** 变体 #1 |
| 06 | `0x688e3de` | **PS** | `0xf20..0xf54` (52B) | 12 | 与 05 逐字节一致 | **Group C (4 通道 RGBA 平直色直通)** 变体 #2 |
| 07 | `0x688e86f` | **PS** | `0xf20..0xf54` (52B) | 12 | 与 05 逐字节一致 | **Group C (4 通道 RGBA 平直色直通)** 变体 #3（即 `exe/container_06`，与 VS 01 配对构成开机 14 个图形 PSO） |
| 08 | `0x688f535` | **PS** | `0xf20..0xf48` (40B) | 9 | 与 02 逐字节一致（位于 `0xCC6` 字节间隙之后） | **Group A (1 通道平直色直通)** 变体 #3 |
| 09 | `0x688f991` | **PS** | `0xf20..0xf4c` (44B) | 10 | 与 04 逐字节一致 | **Group B (2 通道平直色直通)** 变体 #2 |
| 10 | `0x688fdf6` | **PS** | `0xf20..0xf54` (52B) | 12 | 与 05 逐字节一致 | **Group C (4 通道 RGBA 平直色直通)** 变体 #4 |

**为何 100% 排除纹理 Blit / MSAA Resolve / SwapChain 合成 / Bink 视频解码**：
1. 全部 136 条指令中 **0 条** `image_sample*` / `image_load*` 纹理指令，**0 个**采样器绑定，9 枚 PS 的 `USED RESOURCES` 全部为 0；
2. 9 枚 PS 全部使用 **`v_interp_mov_f32 vN, p0, attr0.*`**（硬件激发顶点常量读取，对应 HLSL `nointerpolation` 修饰符），完全没有透视插值指令（`v_interp_p1_f32` / `v_interp_p2_f32` 计数为 0）；
3. 同区段内的 2 枚 SGD5 压缩 PS 中第一枚已确认为 **`PS_ClearMulti4_f05fef9c_Wrapped`**（多 RT 清除），且开机启动阶段缺失 VS 01 时恰好导致 14 个图形 PSO 创建失败（覆盖 `R8G8B8A8_UNORM(_SRGB)`、`R11G11B10_FLOAT`、`R10G10B10A2_UNORM`、`A8_UNORM`、`B8G8R8A8_UNORM` 含/不含 `D32_FLOAT_S8X24_UINT` 及 1 个 5-RT 布局，全部配对 Group C 的 4 通道直通 PS `exe/container_06`）。

> **深度解析：为何 9 枚 PS 代码仅 40~52B、却从 FSSM 偏移 `0xf20` (3,872B) 开始，且多枚 ISA 完全相同？**
> 在 Xbox RDNA2 D3D12X 中，像素着色器的 FSSM 头部（`+0x25C` 至 `+0xf1F`）内嵌了**多格式导出变体补丁表（Export-Variant Patch Table）**，针对不同目标格式（`FP16_ABGR`、`UNORM16_ABGR`、`SNORM16_ABGR`、`UINT16_ABGR`、`SINT16_ABGR`、`32_R`、`32_GR`、`32_ABGR`）预存 `SPI_SHADER_COL_FORMAT` 对应的末尾转换与 `exp mrt0` 指令替换段。`0xf20` 处的 9~12 条指令仅为默认 `FP16_ABGR` (`v_cvt_pkrtz_f16_f32` + `exp compr`) 入口，两条 `s_nop 0` 既满足 `v_interp_mov` 延迟槽又为补丁槽对齐留白。9 枚 PS 的差异位于 DXBC `OSG1`/`PSV0`/`PRIV` 签名及导出格式家族（如 UNORM / FLOAT / SRGB / 含深度或不同 MRT 掩码）与 `0x688e86f..0x688f535` 间 `0xCC6` 字节区段中可能穿插的整型/压缩变体。

---

### 2.2 着色器 01 (`exe_embedded_01_off_688cd3c`, VS, 41 insns) 逐条反汇编与位级解析

#### RDNA2 `V#` 描述符手工拼装逐位解码 (`0004..0014`)
着色器从 Root SRV 槽 0 (`s[8:9]`) 获取统一内存 48-bit GPU 虚拟地址，在标量寄存器 `s[0:3]` 内联构造 128-bit Raw Buffer 描述符（`SQ_BUF_RSRC_WORD0..3`）：

- `s0 = s8`：`BASE_ADDRESS_LO` (VA `[31:0]`)
- `s1 = s9 | 0x00010000`：`BASE_ADDRESS_HI` (`[15:0]`) | **`STRIDE = 1`** (`[29:16] = 1` 字节步长)
- `s2 = 0xFFFFFFFF` (`-1`)：`NUM_RECORDS = 4 GiB - 1`（无界字节缓冲）
- `s3 = 0x11014FAC`：
  - `[11:0] = 0xFAC`：`DST_SEL_X=4(X), Y=5(Y), Z=6(Z), W=7(W)`（直通 `XYZW`）
  - `[18:12] = 0x14 (20)`：`FORMAT = GFX10_FORMAT_32_UINT`
  - `[24] = 1`：`RESOURCE_LEVEL = 1`（GFX10 L1 缓存层级）
  - `[29:28] = 1`：`OOB_SELECT = 1`（按 `NUM_RECORDS` 越界判定，因 `s2=-1, STRIDE=1` 故 4 GiB 内全有效）
  - `[31:30] = 0`：`TYPE = SQ_RSRC_BUF`

#### 统一内存 32-bit 拉取流描述符结构体（逆向还原）
`0020` 读取偏移 `+0` (`streamDesc[0]` = 位置流)，`0068` 读取偏移 `+12` (`streamDesc[3]` = 颜色流，跳过 `+4` 法线与 `+8` 纹理坐标槽)：

```cpp
// 位于 Root SRV (s[8:9]) 起始处的 4-Slot 顶点流描述头（16 字节）
struct RagePullStreamDesc {
    uint32_t componentCount : 4;   // [3:0]  分量数：Slot 0 要求 == 3 (float3)，Slot 3 要求 == 4 (float4)
    uint32_t reserved       : 1;   // [4]    保留位（被掩码跳过）
    uint32_t strideDwords   : 4;   // [8:5]  步长（以 4B DWORD 计）：byteStride = ((w >> 3) & 60) = strideDwords * 4 (0..60B)
    uint32_t offsetDwords   : 23;  // [31:9] 基址偏移（以 4B DWORD 计）：byteOffset = ((w >> 7) & 0x1FFFFFC) = offsetDwords * 4 (最大 32 MiB)
};

struct RageImmediateVertexHeader {
    RagePullStreamDesc position;   // +0x00: 若 componentCount==3 则拉取 float3 裁剪空间位置，否则默认 (0,0,0)
    RagePullStreamDesc slot1;      // +0x04: 未使用（常规管线为 Normal）
    RagePullStreamDesc slot2;      // +0x08: 未使用（常规管线为 TexCoord）
    RagePullStreamDesc color;      // +0x0C: 若 componentCount==4 则拉取 float4 颜色，否则默认 (0,0,0,0)
};
```

> **零冗余广播技巧**：当 `color.strideDwords == 0` 且 `color.componentCount == 4` 时，`v_mul_lo_u32 v0, 0, SV_VertexID` 恒为 0，所有顶点自动从同一 16B 地址读取常量清除色（无需逐顶点复制颜色）；当 `strideDwords == 4` 时即无缝切换为逐顶点颜色 UI/调试四边形绘制。

#### 41 条指令 100% 逐行注解

```asm
; --- [0000..001c] 构造 4 GiB Raw ByteAddressBuffer V# 描述符 s[0:3] ---
0000: s_inst_prefetch 3                     ; 预取 3 条缓存行指令
0004: s_mov_b32 s3, 0x11014fac              ; V#.w3: DST_SEL=XYZW, FMT=32_UINT, RSRC_LVL=1, OOB=1
000c: s_mov_b32 s2, -1                      ; V#.w2: NUM_RECORDS = 0xFFFFFFFF
0010: s_mov_b32 s0, s8                      ; V#.w0: Root SRV VA[31:0]
0014: s_or_b32 s1, s9, 0x10000              ; V#.w1: Root SRV VA[47:32] | STRIDE=1
001c: v_mov_b32_e32 v1, 0                   ; pos.x = 0.0f (默认回退值)
; --- [0020..0060] 拉取 Stream 0 (Position, 偏移 +0) ---
0020: s_buffer_load_dword s4, s[0:3], null  ; s4 = *(uint32*)(base + 0)
0028: v_mov_b32_e32 v2, 0                   ; pos.y = 0.0f
002c: v_mov_b32_e32 v3, 0                   ; pos.z = 0.0f
0030: s_waitcnt lgkmcnt(0)                  ; 等待 s4 返回
0034: s_and_b32 s5, s4, 15                  ; s5 = s4[3:0] (componentCount)
0038: s_cmp_lg_u32 s5, 3                    ; componentCount != 3 ?
003c: s_cbranch_scc1 10                     ; 若 != 3 跳至 L_0068，保持 pos=(0,0,0)
0040: s_lshr_b32 s5, s4, 3                  ; s5 = s4 >> 3
0044: s_lshr_b32 s4, s4, 7                  ; s4 = s4 >> 7
0048: s_and_b32 s5, s5, 60                  ; byteStride = ((s4 >> 5) & 0xF) * 4
004c: s_and_b32 s4, s4, 0x1fffffc           ; byteOffset = ((s4 >> 9) & 0x7FFFFF) * 4
0054: v_mul_lo_u32 v1, s5, v0               ; v1 = byteStride * SV_VertexID (v0)
005c: v_add_nc_u32_e32 v1, s4, v1           ; v1 = byteOffset + byteStride * SV_VertexID
0060: buffer_load_dwordx3 v[1:3], v1, s[0:3], 0 offen ; pos.xyz = RawLoad3F(v1)
; --- [0068..00b0] 拉取 Stream 3 (Color, 偏移 +12) ---
L_0068:
0068: s_buffer_load_dword s4, s[0:3], 12    ; s4 = *(uint32*)(base + 12)
0070: v_mov_b32_e32 v4, 0                   ; col.r = 0.0f (默认回退值)
0074: v_mov_b32_e32 v5, 0                   ; col.g = 0.0f
0078: v_mov_b32_e32 v6, 0                   ; col.b = 0.0f
007c: v_mov_b32_e32 v7, 0                   ; col.a = 0.0f
0080: s_waitcnt lgkmcnt(0)                  ; 等待 s4 返回
0084: s_and_b32 s5, s4, 15                  ; s5 = s4[3:0] (componentCount)
0088: s_cmp_lg_u32 s5, 4                    ; componentCount != 4 ?
008c: s_cbranch_scc1 10                     ; 若 != 4 跳至 L_00b8，保持 col=(0,0,0,0)
0090: s_lshr_b32 s5, s4, 3                  ; s5 = s4 >> 3
0094: s_lshr_b32 s4, s4, 7                  ; s4 = s4 >> 7
0098: s_and_b32 s5, s5, 60                  ; byteStride = ((s4 >> 5) & 0xF) * 4
009c: s_and_b32 s4, s4, 0x1fffffc           ; byteOffset = ((s4 >> 9) & 0x7FFFFF) * 4
00a4: v_mul_lo_u32 v0, s5, v0               ; v0 = byteStride * SV_VertexID (复用 v0)
00ac: v_add_nc_u32_e32 v0, s4, v0           ; v0 = byteOffset + byteStride * SV_VertexID
00b0: buffer_load_dwordx4 v[4:7], v0, s[0:3], 0 offen ; col.rgba = RawLoad4F(v0)
; --- [00b8..00d0] 导出裁剪空间位置与颜色参数 ---
L_00b8:
00b8: v_mov_b32_e32 v0, 1.0                 ; pos.w = 1.0f
00bc: s_waitcnt vmcnt(0)                    ; 等待所有向量内存加载完成
00c0: exp pos0 v1, v2, v3, v0 done          ; SV_Position = float4(pos.xyz, 1.0f)
00c8: exp param0 v4, v5, v6, v7             ; COLOR0 (attr0) = col.rgba
00d0: s_endpgm                              ; 着色器结束
```

### 2.3 着色器 02..10（9 枚 PS，合计 95 insns）逐条反汇编与完整 HLSL 还原

三组逐字节等价的像素着色器汇编（所有 9 枚均以 `m0 = s10` 设置参数缓存基址，无任何资源访问）：

```asm
; === Group A: exe_embedded_02 (0x688d208), 03 (0x688d66f), 08 (0x688f535) — 各 9 insns (40B) ===
0000: s_inst_prefetch 3                         ; 指令预取
0004: s_mov_b32 m0, s10                         ; LDS 参数缓存基址 M0 = s10
0008: v_interp_mov_f32 v2, p0, attr0.x          ; 读取激发顶点平直属性 color.r (nointerpolation)
000c: s_nop 0                                   ; 延迟/补丁槽填充
0010: s_nop 0                                   ; 延迟/补丁槽填充
0014: v_cvt_pkrtz_f16_f32_e32 v0, v2, v2        ; 向零舍入打包 FP16x2: {color.r, color.r}
0018: s_nop 0                                   ; 导出前对齐槽
001c: exp mrt0 v0, v0, off, off done compr vm   ; 压缩模式导出 RG 槽 (en=0x3, 仅 R 有效) 至 MRT0
0024: s_endpgm                                  ; 结束

; === Group B: exe_embedded_04 (0x688dad6), 09 (0x688f991) — 各 10 insns (44B) ===
0000: s_inst_prefetch 3
0004: s_mov_b32 m0, s10
0008: v_interp_mov_f32 v2, p0, attr0.x          ; color.r (flat)
000c: v_interp_mov_f32 v3, p0, attr0.y          ; color.g (flat)
0010: s_nop 0
0014: s_nop 0
0018: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3        ; 打包 FP16x2: {color.r, color.g}
001c: s_nop 0
0020: exp mrt0 v0, v0, off, off done compr vm   ; 压缩模式导出 RG 至 MRT0
0028: s_endpgm

; === Group C: exe_embedded_05 (0x688df46), 06 (0x688e3de), 07 (0x688e86f), 10 (0x688fdf6) — 各 12 insns (52B) ===
0000: s_inst_prefetch 3
0004: s_mov_b32 m0, s10
0008: v_interp_mov_f32 v2, p0, attr0.x          ; color.r (flat)
000c: v_interp_mov_f32 v3, p0, attr0.y          ; color.g (flat)
0010: v_interp_mov_f32 v4, p0, attr0.z          ; color.b (flat)
0014: v_interp_mov_f32 v5, p0, attr0.w          ; color.a (flat)
0018: s_nop 0
001c: s_nop 0
0020: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3        ; 打包 FP16x2: {color.r, color.g}
0024: v_cvt_pkrtz_f16_f32_e32 v1, v4, v5        ; 打包 FP16x2: {color.b, color.a}
0028: exp mrt0 v0, v0, v1, v1 done compr vm     ; 压缩模式导出 RGBA 至 MRT0
0030: s_endpgm
```

#### 完整等价 HLSL 源码还原（VS + 三组 PS）

```hlsl
ByteAddressBuffer g_PullVertexBuffer : register(t0); // Root SRV (s[8:9])

struct VSOut {
    float4               pos   : SV_Position;
    nointerpolation float4 color : COLOR0;
};

// exe_embedded_01 (0x688cd3c): Pull-Model Immediate / Clear Vertex Shader
VSOut VS_ExePullFlatQuad(uint vid : SV_VertexID) {
    VSOut o;
    float3 pos = float3(0.0f, 0.0f, 0.0f);
    uint desc0 = g_PullVertexBuffer.Load(0);
    if ((desc0 & 0xFu) == 3u) {
        uint byteStride = ((desc0 >> 3) & 60u);
        uint byteOffset = ((desc0 >> 7) & 0x1FFFFFCu);
        pos = asfloat(g_PullVertexBuffer.Load3(byteOffset + byteStride * vid));
    }

    float4 col = float4(0.0f, 0.0f, 0.0f, 0.0f);
    uint desc3 = g_PullVertexBuffer.Load(12);
    if ((desc3 & 0xFu) == 4u) {
        uint byteStride = ((desc3 >> 3) & 60u);
        uint byteOffset = ((desc3 >> 7) & 0x1FFFFFCu);
        col = asfloat(g_PullVertexBuffer.Load4(byteOffset + byteStride * vid));
    }

    o.pos   = float4(pos, 1.0f);
    o.color = col;
    return o;
}

// Group A (exe_embedded_02, 03, 08): 1-Channel Flat Clear / Passthrough
float  PS_ExeFlatClear_R(VSOut i)    : SV_Target0 { return i.color.x; }

// Group B (exe_embedded_04, 09): 2-Channel Flat Clear / Passthrough
float2 PS_ExeFlatClear_RG(VSOut i)   : SV_Target0 { return i.color.xy; }

// Group C (exe_embedded_05, 06, 07, 10): 4-Channel Flat Clear / Passthrough
float4 PS_ExeFlatClear_RGBA(VSOut i) : SV_Target0 { return i.color.xyzw; }
```

---

## 3. FidelityFX 4.1.1 FSPX (`FSR4_Int8`) 神经超分架构与 `v_dot4_i32_i8` 硬件语义

![图 11 · RAGE 9 双轨 GPU 深度学习架构：面部张量引擎与 FSR4_Int8](../figures/fig11_ml_compute_graph_and_fsr4_int8.svg)

`amd_fidelityfx_upscaler_xbox.dll`（SHA-256 `faff02f2...a75fa`，Provider `FSR4_Int8`）内嵌 **29 枚**未压缩原生 RDNA2 计算着色器，使用 AMD 主机专属 **`ACCC`/`FSPX`** 格式，核心神经网络推理完全构建在 RDNA2 **INT8 4-way 点积指令（DP4A）**之上。

### 3.1 `FSPX` 二进制容器格式与 Kind 0/1/6/7 位级结构体

```cpp
struct FspxEntry {
    uint32_t kind;      // 0=DispatchState(28B), 1=Unknown(20B), 6=RDNA2Code(768..41536B), 7=Records(152..696B)
    uint32_t offset;    // 相对 FSPX 起始偏移（Kind 6 在全部 29 核中恒为 0x100）
    uint32_t size;      // 负载字节数
    uint32_t reserved;  // 恒为 0
};

struct FspxHeader {
    uint32_t  magic;     // 'FSPX' (0x58505346)
    uint32_t  version;   // 恒为 1（DLL 读取器 RVA 0x1a20 不检查）
    uint32_t  count;     // 恒为 4（Kind 0, 1, 6, 7 各 1 项；解析器按顺序取同类最后一项）
    uint32_t  totalSize; // 等于 ACCC Chunk 大小
    FspxEntry entries[]; // count * 16B
};

// Kind 0: 28 字节调度状态（DLL 强制必需，决定 Wave 宽度与硬件资源分配）
struct FspxDispatchState {
    uint32_t unknown0;          // +0x00: 29 核恒定值
    uint32_t unknown1;          // +0x04: 29 核恒定值
    uint32_t zero2;             // +0x08: 恒为 0
    uint16_t numThreadsX;       // +0x0C [15:0]  与 PSV0 线程组 X 100% 一致
    uint16_t numThreadsY;       // +0x0E [31:16] 与 PSV0 线程组 Y 100% 一致
    uint32_t numThreadsZ_Wave;  // +0x10 [15:0]=NumThreadsZ; [20]=isWave32 (24/29 置 1=Wave32, 5/29 清 0=Wave64)
    uint32_t computePgmRsrc1;   // +0x14 FLOAT_MODE=0xC0, DX10_CLAMP, MEM_ORDERED; VGPR 分配粒度: Wave32=8, Wave64=4
    uint32_t computePgmRsrc2;   // +0x18 LDS_SIZE 覆盖全部 ds_* 偏移; USER_SGPR (8 或 14) + TGID 使能
};
```

**核心位级机制与实测特征**：
- **Word 4 bit 20（Wave 宽度权威真值）**：29 核中 24 枚为 Wave32（17 枚线程组仅 32 线程）、5 枚为 Wave64（64 或 256 线程）。所有 21 枚无拒识指令核的最高 VGPR 均严格落于对应粒度（8 vs 4）的 `COMPUTE_PGM_RSRC1` 分配内；注意 3 枚 Wave32 核因将 `vcc` 作普通标量对用 `s_mov_b64` 写入，不能凭 `s_mov_b64 vcc` 启发式误判为 Wave64。
- **Kind 6 的 36B / 24B 硬件空操作 Prologue**：
  - 29 枚 FSPX 核头部均有 **36 字节（3 条 12 字节带字面量的 VOP3 opcode `0x180`，高 16 位 `0xD580`）**，其第 0、3 字低半字及第 2、5 字面量拼接恰好等于 `HASH` Chunk 与 Kind 7 `0x43` 记录后的 16 字节着色器摘要。
  - 在真实 RDNA2 硬件（`gfx1031` RX 6700 XT，50 正例 + 8 负控）上直接执行证实：该 36 字节序列对 VGPR、SGPR、`M0`、`VCC`、`EXEC`（含非活跃通道）、`SCC` 均**完全无副作用**，硬件无缝从 `+36` 字节继续执行。
  - 另在 `shaders.rpf` 管线库的 2,684 个计算核中，有 50 枚携带 **24 字节短 Prologue**（仅前两条 `0x180` 字，次字满足 `w1 & 0xFFFE0100 == 0x03FE0100`，有效代码从字 6 `s_inst_prefetch` 起）。
- **Kind 7 资源与哈希记录**：起始字 `0x403`，包含 `0x41` / `0x42`（字 +3 为寄存器编号，121/121 匹配 `RTS0` 声明）与 `0x43`（后接 16B `HASH` 摘要）。

### 3.2 DLL 运行时管线创建双路径（Slot 67 ACO vs Slot 62 NewBE）与图形 Slot 57

```cpp
// Device Slot 67: DeserializeComputePipelineStateX ("ACO" 路径, 72 字节描述符)
// 由 amd_fidelityfx_upscaler_xbox.dll (RVA 0x4aa0) 与 shaders.rpf 2,693 条计算管线库共同调用
struct D3D12X_DESERIALIZE_COMPUTE_PSO_DESC {
    ID3D12RootSignature* pRootSignature; // +0x00
    const void* pKind0State;             // +0x08 (28B DispatchState)
    uint64_t    kind0Size;               // +0x10
    const void* pKind1Meta;              // +0x18 (20B)
    uint64_t    kind1Size;               // +0x20
    const void* pKind6CodeCopy;          // +0x28 (XMemAlloc 按 256B 对齐分配, attr=0xa8004000)
    uint64_t    kind6OrigSize;           // +0x30 (保留原始长度而非对齐后长度，用于 fspx_code_sha256)
    const void* pKind7Records;           // +0x38
    uint64_t    kind7Size;               // +0x40
};
```

- **计算管线双键路由**：运行时以 `(fspx_code_sha256, fspx_state_sha256)` 双哈希索引（防止同代码不同线程组大小冲突）；若 Slot 67 失败，FSR DLL 打印回退到 `"NewBE"`、置环境变量 `FFX_FSR4_XBOX_ACO_ACTIVE=0`，并改以完整 DXBC 容器重试 **Slot 62**；创建成功后调用 PSO **Slot 11** 查询计算 Scratch 大小（返回 dword `0` 则不分配额外暂存缓冲）。
- **图形管线反序列化（Device Slot 57 `DeserializeGraphicsPipelineStateX`, 104 字节）**：零售主程序用其加载 `shaders.rpf` 管线库的 **25,471 条图形记录**，其 `state_blob` 直接序列化 RDNA2 硬件上下文寄存器（顶点管线 `380 + 8k` B；Mesh 管线 `464 + 8k` B，偏移 `+0x28` 后整体 `+84` 字节）：

| `state_blob` 偏移 (VS / MS) | RDNA2 硬件寄存器 | 位域语义与 25,471 条记录实测值 |
|---|---|---|
| `+0x78` / `+0xcc` | `CB_SHADER_MASK` | PS 导出掩码（每 RT 4-bit RGBA）；1,937 条单目标双源混合（Dual-Source Blend）管线置 `0xFF`（同时启用 Target 0/1） |
| `+0x7C` / `+0xd0` | `CB_COLOR_CONTROL` | `ROP3=0xCC` (COPY，无逻辑运算)；`MODE[6:4]=0` (`CB_DISABLE`) 仅 4 条，其余 `1` (`CB_NORMAL`) |
| `+0x9C` / `+0xf0` | `PA_CL_CLIP_CNTL` | `DX_CLIP_SPACE_DEF` 全置 1；960 条关闭近/远 Z 裁剪 |
| `+0xA0` / `+0xf4` | `PA_SU_SC_MODE_CNTL` | 剔除模式（无 13,534 / 背面 11,873 / 正面 62）；`FACE` 决定 `FrontCounterClockwise = !FACE`；bits 11-12 (`POLY_OFFSET_*_ENABLE`) 全置 1 |
| `+0xAC` / `+0x100` | `PA_SU_POLY_OFFSET_CLAMP` | IEEE FP32 `DepthBiasClamp`（851 条非零，全为 `D16_UNORM`） |
| `+0xB0` / `+0x104` | `PA_SU_POLY_OFFSET_FRONT_SCALE` | IEEE FP32 **`16.0f * SlopeScaledDepthBias`**（1,484 条非零；还原时除以 `16.0f`） |
| `+0xB4` / `+0x108` | `PA_SU_POLY_OFFSET_FRONT_OFFSET` | IEEE FP32 `DepthBias` 整数 ULP 偏移（631 条非零，全为 `D32*`） |
| `+0xB8` / `+0x10c` | `DB_DEPTH_CONTROL` | `BACKFACE_ENABLE` 全置 1；`DEPTH_BOUNDS_ENABLE` 全清 0；深度测试以 `GEQUAL`（反向 Z）为主 |
| `+0xBC..+0xC4` | `DB_STENCIL_CONTROL` / `REFMASK(_BF)` | 6,213 条模板管线中 `STENCILTESTVAL[7:0]` 全为 0（参考值完全由 `OMSetStencilRef` 动态给出） |
| `+0xCC` / `+0x120` | `CB_TARGET_MASK` | D3D12 `RenderTargetWriteMask`；有效写掩码 = `(CB_COLOR_CONTROL.MODE==0) ? 0 : (CB_SHADER_MASK & CB_TARGET_MASK)`（9,997 条收窄写掩码） |
| `+0xD0..+0xEC` | `CB_BLEND0..7_CONTROL` | 34 种有效混合配置（10,135 条启用混合；含 `0xe5010504` 标准 Alpha 混合 3,456 条、`0xf1010f01` `ONE/SRC1_COLOR` 双源混合 1,931 条） |
| `+0x100..+0x11C` | `SX_MRTn_BLEND_OPT` | 硬件混合快速路径优化字（混合关闭时 `0x06000600`） |

### 3.3 `FSR4_Int8` 核心计算指令：`v_dot4_i32_i8` 与 89 条 `op_sel` 半字交换机制

29 枚 FSPX 核中有 13 枚神经推理核密集使用 RDNA2 INT8 4-way 点积指令：
- **`v_dot4c_i32_i8`**（VOP2 32-bit 紧凑原地累加形式）：**25,813 次**
- **`v_dot4_i32_i8`**（VOP3P 64-bit 三操作数形式，opcode `0x16`）：**1,458 次**（含 89 条非常规 `op_sel` 编码）

#### 89 条被 `llvm-mc` (`gfx1030`) 拒识的 VOP3P 指令位级解码与硬件验证
在 8 个 FSPX 程序中，存在 **89 条** VOP3P opcode `0x16` 指令被 LLVM 23.1.5 拒识。逐位解析其 64-bit VOP3P 机器码发现它们全部精确满足：
- `opcode = 0x16` (`v_dot4_i32_i8`)，`clamp = 0`，`neg = 0`，`neg_hi = 0`
- **`op_sel = 2` (`0b010` -> `op_sel:[0, 1, 0]`)**
- **`op_sel_hi = 5` (`0b101` -> `op_sel_hi:[1, 0, 1]`)**

在真实 RDNA2 硬件（`gfx1036` via `tools/hw_oracle`，5 组输入向量全覆盖）上执行原始 64-bit 机器码，实测证明 `op_sel`/`op_sel_hi` 按标准 VOP3P 打包 16-bit 语义作用于 `src1`（第二操作数），**硬件零周期原地交换 `src1` 的高低两个 16-bit 半字**后再执行 4 路有符号 INT8 点积累加：

```cpp
// RDNA2 VOP3P opcode 0x16 硬件语义：v_dot4_i32_i8 vD, src0, src1, src2 [op_sel] [op_sel_hi]
inline int32_t RDNA2_v_dot4_i32_i8(uint32_t a, uint32_t b, int32_t c,
                                   uint8_t op_sel, uint8_t op_sel_hi) {
    // 提取 src0 (a) 的高低 16-bit 半字（默认 op_sel[0]=0 -> lo16, op_sel_hi[0]=1 -> hi16）
    uint16_t a_lo16 = (op_sel    & 1u) ? uint16_t(a >> 16) : uint16_t(a & 0xFFFFu);
    uint16_t a_hi16 = (op_sel_hi & 1u) ? uint16_t(a >> 16) : uint16_t(a & 0xFFFFu);

    // 提取 src1 (b) 的高低 16-bit 半字：
    // 当 op_sel = [0,1,0] (2), op_sel_hi = [1,0,1] (5) 时：
    //   b_lo16 选 b[31:16] = (b2, b3)
    //   b_hi16 选 b[15:0]  = (b0, b1)
    // 等价于无指令开销的 rotr32(b, 16) 半字交换！
    uint16_t b_lo16 = (op_sel    & 2u) ? uint16_t(b >> 16) : uint16_t(b & 0xFFFFu);
    uint16_t b_hi16 = (op_sel_hi & 2u) ? uint16_t(b >> 16) : uint16_t(b & 0xFFFFu);

    int32_t a0 = int8_t(a_lo16 & 0xFFu), a1 = int8_t(a_lo16 >> 8);
    int32_t a2 = int8_t(a_hi16 & 0xFFu), a3 = int8_t(a_hi16 >> 8);
    int32_t b0 = int8_t(b_lo16 & 0xFFu), b1 = int8_t(b_lo16 >> 8);
    int32_t b2 = int8_t(b_hi16 & 0xFFu), b3 = int8_t(b_hi16 >> 8);

    // 标准 (op_sel=0, op_sel_hi=7): c + a0*b0 + a1*b1 + a2*b2 + a3*b3
    // 89 条特殊字 (op_sel=2, op_sel_hi=5): c + a0*b2 + a1*b3 + a2*b0 + a3*b1
    return c + a0 * b0 + a1 * b1 + a2 * b2 + a3 * b3;
}
```

- **编译器工程意图**：FSR4 INT8 卷积/GEMM 内循环将 4 个有符号权重或特征字节打包于单个 32-bit VGPR（两组 16-bit 通道对）。利用 `op_sel:[0,1,0] op_sel_hi:[1,0,1]`，单个寄存器可直接在两条相邻 `v_dot4_i32_i8` 中分别以正序 `(b0,b1,b2,b3)` 和半字交换序 `(b2,b3,b0,b1)` 参与点积，省去额外的 `v_alignbit_b32` / `v_perm_b32` 重排指令。
- **内联整数陷阱**：当 `src1` 为内联整数常量时，LLVM 可能打印默认高位选择器而隐藏存储的低半字复制位，转译器需按原始字节恢复低半字复制语义。
- **端到端精度验证**：全部 29 对 `(code, state)` 均通过 Vulkan 1.2 SPIR-V 验证；在 RTX 4070 上，Pass 1, 2, 7, 9, 10, 11, 12 输出的 **32 MiB 张量与原生 `gfx1036` 参考值逐字节 100% 一致**，Postpass 全部 81,920 个输出图像分量最大绝对误差仅 `5.96e-8`（1 FP32 ULP）。

---

## 4. Xbox Series X/S D3D12X (`d3d12_xs`) Console ABI 与帧提交底层管线

![图 24 · Xbox 主机硬件 BCPack 纹理流送与 D3D12X 无 Fence 同步](../figures/fig24_console_bcpk_rans_and_d3d12x_sync.svg)

Xbox Series 的 `d3d12_xs.dll` 虽在概念上继承 PC D3D12，但在 **ABI 调用约定、统一内存直通、内联命令录制、无锁 GPU 内存写/等、以及原生管线反序列化** 上与 PC 存在根本分歧。以下依据零售包实测（`Package`）与跨标题验证（`Sibling`）整理核心差异。

### 4.1 D3D12X 主机 ABI vs PC D3D12 核心差异总表

| 维度 | PC D3D12 (`d3d12.dll`) | Xbox Series D3D12X (`d3d12_xs.dll`) | 实测依据与工程影响 |
|---|---|---|---|
| **设备入口** | `D3D12CreateDevice` | `D3D12ConsCreateDevice`（SDK 名 `D3D12XboxCreateDevice`，24-word 参数块） | GDK 公开文档隐去，无标准 DXGI Adapter 枚举链 |
| **统一内存与描述符句柄** | CPU 堆/GPU 堆分离；`Get*DescriptorHandleForHeapStart` 按 x64 隐藏出参返回 | **CPU 指针 == GPU VA == 描述符句柄**；`Slot 9/10` 直接在 **`RAX`** 返回 8B 句柄；CBV/SRV/UAV 槽固定 **32B**（含 8-dw T# 或 4-dw V#），Sampler 固定 **16B** | 列表 Slot 148 (`AllocateUploadMemory`) 返回的 CPU 指针直接作 Root SRV GPU 地址传入；PC 兼容层须用 4 GiB 对齐 `VirtualAlloc2(PLACEHOLDER)` + `OpenExistingHeapFromAddress`（单堆上限 4,095 MiB） |
| **Device 关键分叉槽位** | Slot 62=`CreateStateObject`; Slot 27=`CreateCommittedResource` | **Slot 57**=`DeserializeGraphicsPipelineStateX` (104B); **Slot 62**=`CreateComputePipelineState(desc, NULL, NULL, riid, ppv)` (多 2 空参); **Slot 67**=`DeserializeComputePipelineStateX` (72B); **Slot 76**=`CreateCommittedResource` (desc > 52B, `+44 Layout=0x101` 表示 2D 纹理, `+52` 写 `3`); **Slot 78-81**=帧步调 `SetFrameIntervalX/ScheduleFrameEventX/WaitFrameEventX/GetFrameStatisticsX` | `XboxBvhBuilder.dll` 经 Slot 62 创建 53 个 PSO；FSR DLL 经 Slot 67 创建 29 个 ACO PSO；零售主程序经 Slot 57 加载 25,471 图形库 PSO |
| **Queue / List 双版本 +2 漂移** | 单一稳定 vtable | 存在旧/新两套 Game OS 布局，Queue 与 List 尾部槽位相差 **+2**（如 `Signal/Wait/SignalX/PresentX`: 旧 `14/15/23/30` -> 新 `16/17/25/32`；`write32..wait64`: 旧 `69..72` -> 新 `71..74`；`CopyTextureRegionX`: 旧 `83` -> 新 `85`） | 探测规则：若向 Queue 槽 16/17 传入 Fence 对象则为新版（旧版槽 16/17 为 `GetTimestampFrequency`/`GetClockCalibration`）；零售 1.0.2.1 实测为**新版布局** |
| **命令录制机制** | 每次 `Dispatch`/`SetRoot*` 走虚函数调用 | **SDK 内联二进制写指针**直接向命令列表对象 `+0x18` 缓冲区写入紧凑命令包，仅当缓冲满（`>= +0x30`）才回退虚表 | 极大压缩 CPU 录制开销；另零售 1.0.2.1 在 `Close` (槽 9) 后通过 **Slot 139** 调用 `Reset(allocator, pso)`，增强屏障在 **Slot 146**（单 `D3D12_BARRIER_GROUP`，对应 PC GCL7 槽 80） |
| **跨队列同步与计时** | `ID3D12Fence` + `EndQuery(TIMESTAMP)` | **命令列表 Slot 71-74 管线底部内存写/等待**（`write32/64`, `wait32/64`）直接对统一内存地址执行比较阻塞与原子标签写入 | 彻底省去 CPU 侧 Fence 往返；GTA VI 故事加载后 **5 条异步计算队列 + 1 条 Direct 队列**全靠 `write64/wait64` 编织无锁任务链 |
| **根签名载体** | `RTS0` 序列化 Blob | 零售主程序 `FUN_14247fc40` 仅序列化空 Version 1.1 + `Flags=0x80` (`LOCAL_ROOT_SIGNATURE`) 信封，真实绑定藏于 DXBC **`PRIV`** 压缩块（`0xDC 0xE2` + `FUN_1455ac630` 展开）；而 BVH/FSR DLL 沿用 **`RTS0`**（体偏移 +20 含 `0x03000000` 主机高位标志） | 兼容层 `clear_high_byte(~0xFF000000)` 仅过滤 `RTS0` 而不改 `PRIV` 的 `0x80` |
| **呈现与屏障** | `IDXGISwapChain::Present`；别名屏障要求有效资源指针 | 队列 **Slot 30/32 `PresentX`** 直接呈递追踪中的 RTV（无 DXGI SwapChain）；Slot 26 别名屏障允许 `(NULL, NULL)` 全局别名屏障，且携带主机独有状态位 | 转发至 PC 前须剥离主机状态位，否则 `Close` 返回 `E_INVALIDARG` |
| **硬件着色器接口** | 驱动隐藏寄存器布局 | Graphics User SGPR 固定 **`s8..s31`**（24 个；`s0..s7` 保留，VS `s[4:5]` 为 Fetch Shader），Compute 从 **`s4`** 顺序内联，溢出走 **`s[0:1]`** 40-bit 指针打包数组；GS 片上运行（ES 写 LDS `s2+([s8+0xB8]<<8)`，64B/顶点 + `s_setpc` + `s_sendmsg`）；图元拓扑 **`17`** = 矩形列表（Rectangle List） | 跨 Quad 导数直接用 DPP `quad_perm`/`ds_swizzle` 读 Helper Lane；平坦内存缓冲依赖硬件 `GLC` (`globallycoherent`) 否则自底向上 BVH 原子构建出错 |

### 4.2 命令列表内联写缓冲布局与二进制命令包编码

```cpp
// ID3D12GraphicsCommandListX 对象内存布局（由 Package + Sibling 双重测量确认）
struct D3D12X_CommandListLayout {
    void**    vtable;               // +0x000
    uint8_t   pad0[0x10];
    uint32_t* pWritePtr;            // +0x018: SDK 内联记录当前写指针
    uint8_t   pad1[0x08];
    uint32_t* pDispatchLimit;       // +0x028: 调度记录上限
    uint32_t* pBufferEnd;           // +0x030: 写缓冲结束边界（越界触发虚表回退）
    uint8_t   pad2[0x108];
    uint8_t   dirtyFlag;            // +0x140: 记录头 bits[31:30]==0 时置位
    uint8_t   pipelineFlag;         // +0x141: 取自当前 PSO 记录 +0x20 字的 bit 20
    uint8_t   pad3;
    uint8_t   runtimeFlag;          // +0x143: 仅由运行时写入、游戏只读（31+1 处读点）
    uint8_t   pad4[0x200];
    uint32_t  rootParamHeaders[128];// +0x344 + 4*i: 0xC0000000 | (i<<10) | ((constOff*4)&0x3FC) | ((count-1)<<16)
    uint8_t   curPipelineRecord[16];// +0x544: 当前绑定管线记录
};
```

**内联二进制记录包格式（写入 `*pWritePtr++`）**：

| 命令类型 | 总长度 | 二进制字布局 |
|---|---:|---|
| `SetPipelineState` | 28 B | `[u64 psoPtr][u64 d3d12CorePtr][u64 flags][u32 extra]` |
| `Set*RootDescriptor` (CBV/SRV/UAV) | 12 B | `[u32 rootParamHeaders[i]][u64 gpuVA]` |
| `Set*Root32BitConstants` ($n$ 个) | $4 + 4n$ B | `[u32 rootParamHeaders[i] \| ((n-1)<<16)][u32 val_0 .. val_{n-1}]` |
| `Set*RootDescriptorTable` | 8 B | `[u32 rootParamHeaders[i]][u32 firstDescriptorGpuVA32]` |
| `Dispatch(x, y, z)` | 16 B | `[0x4002C400 (或 (0x1000BA00\|flag)<<2)][u32 x][u32 y][u32 z]` |
| `DispatchIndirect` | 20 B | `[0x4003CC00][4 x u32 参数，含 W=0x8020/0x20]` |
| `IASetPrimitiveTopology(topo)` | 4 B | `[0xC000B600 \| (topo & 0xFF)]`（`topo=17` 为 Xbox 矩形列表） |

### 4.3 管线底部内存写与跨队列无锁等待（Slot 71-74）驱动的多队列执行模型

零售 1.0.2.1 实测显示，启动前 150 秒内共发出约 **12,000 次 `write32`**（72B 环形记录计数器）、**16,000 次 `write64`**（全部 `flags=1` 成对 GPU 时间戳）与 **4,100 次 `wait64`**（每帧 1 次，比较码 `7 = D3D12_COMPARISON_FUNC_GREATER_EQUAL`，等待 CPU 写入递增帧号）。进入故事世界后，**Direct 队列与 5 条异步 Compute 队列**彻底采用 `write64(flags=0)` 与 `wait64(>=)` 形成跨队列流水线：
- **Direct 列表**：开头 `write64(addr, tag, flags=0)` 通知计算队列启动 -> 执行图形阶段 -> 队中或队尾 `wait64(computeDoneAddr, >=, tag)` 阻塞等待计算结果；
- **Compute 列表**：开头 `wait64(gfxTagAddr, >=, tag)` -> 执行 5 路并行异步计算（光追/物理/体积/粒子等） -> 队尾 `write64(computeDoneAddr, tag, flags=0)` 唤醒 Direct 队列；
- **队列重映射协同**：Queue Slot 31 (`CopyPageMappingsBatchX`) 与页表更新严格串行于写围栏之后；当 `wait64` 插在录制好的工作之后，兼容层须**切分底层命令列表**（关闭当前子列表、重放全部绑定状态到新子列表、在提交期对未满足的等待挂入 GPU 队列门控 Fence，并由死锁检测器按 `cycle -> present -> stalled(2s)` 规则防活锁）。

---

## 5. DirectStorage (`XCRDAPI.dll`) 与硬件 BCPack 纹理流送解码全栈

### 5.1 `XCRDAPI.dll` 主机 ABI 与三段式硬件解压流水线

零售主程序对 DirectStorage 的全部调用汇聚于唯一静态导入 **`XCRDAPI.dll!DStorageGetFactory`**（调用点 VA `0x141D8E4F0`，Thunk `0x145F3FF80`，IAT `0x146793FB8`；不导入 `dstorage.dll` 或 `dstorage_xs.dll`）：
1. 以主机工厂 IID **`{62959D11-D45F-4884-A0A3-F7862EA243AE}`**（VA `0x1462FC7D8`）创建进程单例工厂；
2. 紧接着调用工厂虚表 **Slot 8 (`+0x40`, `SetStagingBufferSize`)** 传入 **`0x02000000` (32 MiB)**（证实主机工厂在 `CreateStatusArray` [Slot 5] 与 `SetStagingBufferSize` [Slot 8] 之间比 PC 多出 `SetCpuAffinity` 与 `SetDebugFlags` 两个槽位）。

```cpp
// DSTORAGE_REQUEST_OPTIONS (64-bit 位图, 嵌于 72 字节 DSTORAGE_REQUEST 内)
struct DStorageRequestOptionsX {
    uint64_t ZlibDecompress   : 1;  // bit  [0]     RFC 1950 zlib/DEFLATE + Adler-32 (错码 0x89240031..33)
    uint64_t BcpackMode       : 4;  // bits [4:1]   0=None, 1=BC1, 2=BC2(未用), 3=BC3, 4=BC4, 5=BC5, 6=BC6H, 7=BC7
    uint64_t SwizzleMode      : 16; // bits [20:5]  0=None, 1=16KiB 宏组, 2..4=32KiB 宏组 (条带交织反洗牌)
    uint64_t DestIsPageList   : 1;  // bit  [21]    1=64KiB 物理页列表 + 首页字节偏移 (突破 32MiB 上限至 1GiB)
    uint64_t SourceType       : 1;  // bit  [22]    0=File, 1=Memory (内存队列强制 REALTIME 优先级)
    uint64_t SrcIsPageList    : 1;  // bit  [23]    1=源为 64KiB 物理页列表
    uint64_t Reserved         : 40; // bits [63:24] 必须为 0，否则 E_DSTORAGE_RESERVED_FIELDS
};
```

**三段式硬件解压与物理页提交栅栏**：
- **流水线顺序**：`File/Memory (16B 对齐偏移)` -> **① Zlib Inflate**（若同时启用 BCPack，须精确膨胀至 `IntermediateSize`）-> **② BCPack 硬件解码**（还原标准 8B/16B BCn 块）-> **③ Macro-Unshuffle**（按 16/32 KiB 组把分量平面条带交织复原为硬件平铺块布局，再由游戏 Compute Shader 做组内洗牌）。
- **物理页列表自动提交屏障**：DirectStorage 队列默认在半满时触发 Auto-Submit，但**必须在首个 `DestIsPageList == 1` 请求处停住**，等待游戏显式调用 `Submit`——因为游戏常在 `Submit` 路径才回填物理页号表，提前提交会写入 0 号页或陈旧页。

---

### 5.2 Xbox 硬件 BCPack 熵层：12/16 通道交错 16-bit 分段指数 rANS

BCPack 芯片将每个 8 字节单元（`ELEMENT_BYTES = 8`，故 8B 的 BC1/BC4 每块产出 1 组符号，16B 的 BC3/BC5/BC6H/BC7 每块产出 2 组符号，`nsym = out_size / 8`）拆分到 **12 或 16 条独立 rANS 通道**，并共用一条字节流按**每周期 8 字节上限（`PREFETCH_BUDGET = 8`）**循环仲裁预取。

#### 5.2.1 常量与 6 种激活编解码器的默认通道位宽

| `DSTORAGE_BCPACK_MODE` | 格式 | 块大小 | 元素/块 | 通道数 | 各通道默认位宽 `LANE_WIDTHS[0..nl-1]` (bits) |
|---:|---|---:|---:|---:|---|
| 1 | BC1 | 8 B | 1 | 12 | `(8, 8, 5, 6, 5, 5, 6, 5, 8, 8, 8, 8)` |
| 3 | BC3 | 16 B | 2 | 12 | `(4, 4, 8, 6, 6, 6, 6, 5, 6, 5, 8, 8)` |
| 4 | BC4 | 8 B | 1 | 12 | `(8, 8, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6)` |
| 5 | BC5 | 16 B | 2 | 12 | `(4, 4, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6)` |
| 6 | BC6H | 16 B | 2 | 16 | `(4, 4, 8, 8, 8, 5, 5, 5, 6, 6, 6, 8, 8, 8, 8, 5)` |
| 7 | BC7 | 16 B | 2 | 16 | `(4, 4, 8, 8, 8, 8, 8, 7, 7, 5, 6, 8, 8, 8, 8, 5)` |

#### 5.2.2 16-bit 分段指数概率模型（`_Model`）与 Home-State 修正公式

对于每个 `(w, q)`（`w` 为有效位宽 `1..10`，`q` 为 4-bit 概率表号 `0..15`），硬件仅存储 `w + 1` 个分段频数 `freq[0..w]`：
- 第 `p = 0` 段仅含符号 `0`（频数 `freq[0]`）；
- 第 `p >= 1` 段包含所有位长为 `p` 的符号 $[2^{p-1},\, 2^p - 1]$，共 $2^{p-1}$ 个符号共享同一频数 `freq[p]`；
- 归一化守恒式：
  $$\text{base}[p] = \sum_{k=0}^{p-1} \text{freq}[k] \cdot \max(1,\, 2^{k-1}), \qquad \sum_{k=0}^{w} \text{freq}[k] \cdot \max(1,\, 2^{k-1}) = 65536 = 2^{16}$$

- **符号查表 `lookup(cf)`**（`cf = state & 0xFFFF`）：找到最大 `p` 使 `base[p] <= cf`：
  $$s = \begin{cases} 0, & p = 0 \\ 2^{p-1} + \left\lfloor \dfrac{\text{cf} - \text{base}[p]}{\text{freq}[p]} \right\rfloor, & p \ge 1 \end{cases}$$
- **状态步进 `advance(s, x)`（含 `c == 0` 哨兵槽修正）**：
  令 $p = \text{bit\_length}(s)$，$f = \text{freq}[p]$，$c = \text{base}[p] + f \cdot \big(s - (p==0 \text{ ? } 0 : 2^{p-1})\big)$。
  **硬件关键规则**：若 $c = 0$（即符号 `0` 占据累积起点 `0`），强制令 **`f = f - 1; c = 1;`**，把累积槽 `0` 留作不可达边界，使得刷新结束时唯一收敛到固定点 **`RANS_L = 1 << 24 (0x01000000)`**：
  $$x' = f \cdot (x \gg 16) + (x \ \& \ \text{0xFFFF}) - c$$

#### 5.2.3 硬件周期准确三阶段交错解码状态机（精确 C++ 伪代码）

每个通道的分片头为 2 或 3 字节：`HDR0` 的 `[3:0]=q`, `[4]=flush`, `[5]=h3`, `[7:6]=widthDelta`（`w = default_w - widthDelta`）；若 `h3==0`，`HDR1` 给出 `in_rem = b1 + 1`（1..256B）；若 `h3==1`，`HDR1..2` 给出 `in_rem = ((b2 << 8) | b1) + 257`（257..65,792B）。

```cpp
// Xbox Scarlett BCPack 固定功能硬件三阶段周期准确解码器 (RANS_L = 1<<24, PREFETCH_BUDGET = 8)
void BcpackDecodeLanes(const uint8_t* raw, size_t nraw, const uint8_t* widths,
                       int nl, int nsym, std::vector<uint16_t> out[16]) {
    constexpr uint32_t RANS_L = 1u << 24;
    enum Ctrl { HDR0, HDR1, HDR2, PROC };
    Ctrl ctrl[16] = {};
    int out_rem[16], in_rem[16] = {}, w[16] = {}, q[16] = {}, h3[16] = {}, flush[16] = {}, vz[16] = {};
    bool done[16], full[16] = {}, held[16] = {}, slotfull[16] = {}, stall[16] = {};
    uint8_t inbuf[16] = {};
    uint16_t sym[16] = {}, slotval[16] = {};
    uint32_t p0[16] = {}, p1[16] = {};
    const RansModel* model[16] = {};
    for (int i = 0; i < nl; ++i) { out_rem[i] = nsym; done[i] = (nsym <= 0); }
    size_t pos = 0;

    while (true) {
        bool allDone = true;
        for (int i = 0; i < nl; ++i) if (!done[i] || slotfull[i]) { allDone = false; break; }
        if (allDone) break; // 校验 raw[pos..nraw) 全为 0

        // Phase 1: 状态推进 + 每周期最多 8 字节轮询预取仲裁 + 已持有符号释出至同步槽
        int budget = 8;
        for (int i = 0; i < nl; ++i) {
            if (done[i] || (held[i] && slotfull[i])) { stall[i] = true; continue; }
            stall[i] = false;
            if (ctrl[i] == PROC)
                p0[i] = held[i] ? model[i]->advance(sym[i], p1[i]) : p1[i];
            if (!full[i] && (ctrl[i] != PROC || in_rem[i] > 0)) {
                if (budget == 0) { stall[i] = true; continue; } // 预取带宽耗尽，该通道本周期停顿
                inbuf[i] = raw[pos++]; full[i] = true; --budget;
            }
            if (held[i]) { slotfull[i] = true; slotval[i] = sym[i]; held[i] = false; }
        }

        // Phase 2: 分片头解析 / 字节移入重归一化 / Flush 虚拟零填充(<=8B) / 查表译码
        for (int i = 0; i < nl; ++i) {
            if (done[i] || stall[i]) continue;
            if (ctrl[i] == HDR0 && full[i]) {
                uint8_t h = inbuf[i]; full[i] = false;
                q[i] = h & 15; flush[i] = (h >> 4) & 1; h3[i] = (h >> 5) & 1;
                w[i] = widths[i] - (h >> 6); vz[i] = 0; ctrl[i] = HDR1;
            } else if (ctrl[i] == HDR1 && full[i]) {
                full[i] = false; model[i] = GetModel(w[i], q[i]);
                if (h3[i]) { in_rem[i] = inbuf[i]; ctrl[i] = HDR2; }
                else       { in_rem[i] = inbuf[i] + 1; ctrl[i] = PROC; }
            } else if (ctrl[i] == HDR2 && full[i]) {
                in_rem[i] = ((inbuf[i] << 8) | (in_rem[i] & 0xFF)) + 257;
                full[i] = false; ctrl[i] = PROC;
            } else if (ctrl[i] == PROC) {
                uint32_t st = p0[i];
                if (st < RANS_L) {
                    if (in_rem[i] > 0 && full[i]) {
                        st = (st << 8) | inbuf[i]; --in_rem[i]; full[i] = false;
                        if (in_rem[i] == 0 && flush[i])
                            while (st < RANS_L && st != 0 && vz[i] < 8) { st <<= 8; ++vz[i]; }
                    } else if (in_rem[i] == 0 && flush[i]) {
                        // 无剩余输入且 flush=1：最多补 8 个虚拟零字节将状态推回 RANS_L
                        while (st < RANS_L && st != 0 && vz[i] < 8) { st <<= 8; ++vz[i]; }
                    } else if (in_rem[i] == 0) {
                        p1[i] = st;
                        if (out_rem[i] > 0) ctrl[i] = HDR0; else done[i] = true;
                        continue;
                    }
                }
                bool nxt = (st > RANS_L && out_rem[i] > 0);
                if (nxt) { sym[i] = model[i]->lookup(st & 0xFFFFu); --out_rem[i]; }
                held[i] = nxt; p1[i] = st;
                // 校验：flush 结束必须精准停在 st == RANS_L（若 out_rem>0 则重置 p0=p1=0 读下一分片）
                if (in_rem[i] == 0 && flush[i] && st == RANS_L) {
                    if (out_rem[i] > 0) { ctrl[i] = HDR0; p0[i] = p1[i] = 0; }
                    else done[i] = true;
                } else if (in_rem[i] == 0 && !flush[i] && out_rem[i] == 0 && !nxt) {
                    done[i] = true;
                }
            }
        }

        // Phase 3: 全通道同步栅栏提交（每条活跃通道均填满 slotfull 时统一吐出一个 8B 单元的符号元组）
        bool ready = true, anyfull = false;
        for (int i = 0; i < nl; ++i) {
            if (slotfull[i]) anyfull = true;
            else if (!(done[i] && !held[i])) { ready = false; break; }
        }
        if (ready && anyfull)
            for (int i = 0; i < nl; ++i)
                if (slotfull[i]) { out[i].push_back(slotval[i]); slotfull[i] = false; }
        for (int i = 0; i < nl; ++i)
            if (done[i] && held[i] && !slotfull[i]) {
                slotfull[i] = true; slotval[i] = sym[i]; held[i] = false;
            }
    }
}
```

### 5.3 256 块滑动预测窗口 + 固化硬件历史字典与全部 6 种 BC 块重建流程

#### 公共位算子与历史字典寻址规则
- **有符号 ZigZag 反编码**：`unzig(v) = (v & 1) ? -((v + 1) >> 1) : (v >> 1)`
- **位交织与反交织**：`inter(a, b, n)` 将 `a` 的 `n` 位放偶数位 `2k`、`b` 的 `n` 位放奇数位 `2k+1`；`DEINT0[s]` / `DEINT1[s]` 分别抽取 8-bit 符号 `s` 的偶数位 `{0,2,4,6}` 与奇数位 `{1,3,5,7}` 构成两个 4-bit 索引差分。
- **256 块滑动窗口 + Xbox 硬件内置初始历史表**：对第 $i$ 个 BC 块、回溯距离 $d \in [0, 255]$：
  - $d = 0$：采用该格式固定中性基值（BC1 全 0；BC3/BC4/BC5 灰度/Alpha 端 128、RGB 端 0；BC6H 端点 `(0x8000, 0x200, 0x20, 0x20)`、索引 `8`；BC7 全 0）；
  - $0 < d \le i$：直接取本流前面已重建的第 $i - d$ 块状态 `hist[i - d]`；
  - **$d > i$**：查 Xbox BCPack 硬件片上固化的 **256 项预置初始历史字典**，索引 **`entry = 256 + i - d`**！（当流前 256 块中引用了初始字典时，PC 离线拟合器通过相邻 raw/zlib mip 联合锚点与共享 p-bit 约束生成 `history.bcph`；在零售 1.0.2.1 包上多级迭代拟合已覆盖 BC6H `226/256` 端点行、`251/256` 索引行 [0/268 拒绝] 与 BC7 `4,406/6,144` 端点字段 [仅 8/5,167 拒绝]）。

#### 6 种激活 BC 模式通道映射与块重建全表

| 模式 | 预测距离公式（`a=2i, b=2i+1`） | 端点通道与取模规则 | 索引通道、查表与硬件位排布关键细节 |
|---|---|---|---|
| **BC1** (8B, 12L) | `d = (l0[i]&1) ? 256-((l0[i]+1)>>1) : (l0[i]>>1)` (`l1==0`) | `l2..l7` -> 6 路 `unzig` 差分 mod `(32,64,32, 32,64,32)` -> RGB565 `(c0, c1)` | `l8..l11` 经 `BC1_QUADRANT[256]` 映射 4 个 2x2 象限字节 `(a,b,c,dd)`，拼为 4 行 2-bit 索引：`(a&15)\|(b&15)<<4`, `(a>>4)\|(b>>4)<<4`, `(c&15)\|(dd&15)<<4`, `(c>>4)\|(dd>>4)<<4` |
| **BC3** (16B, 12L) | `d = unzig(inter8(l0[a], l0[b])) & 255` (`l1==0`) | `l2(a,b)` -> Alpha `(a0,a1)` mod 256；`l7..l9(a,b)` -> RGB565 `(c0,c1)` mod `(32,64,32)` | `l3..l6(a,b)` 经 `BC3_ALPHA_PAIR` 生成 4 行 12-bit (共 48-bit 3-bit Alpha 索引)；`l10..l11(a,b)` 经 `BC3_COLOUR_QUADRANT` 生成 4B 颜色索引 |
| **BC4** (8B, 12L) | 同 BC1 (`l1==0`) | `l2[i], l3[i]` -> `(a0, a1)` mod 256（基值 `(128,128)`） | `l4..l11[i]` (每行 2 通道 x 4 行) 经 `BC4_PAIR` 拼 48-bit 3-bit 索引 |
| **BC5** (16B, 12L) | 同 BC3 (`l1==0`) | `l2(a,b)` -> `(r0,r1)`、`l3(a,b)` -> `(g0,g1)` mod 256（基值全 128） | `l4..l7(a,b)` -> R 通道 48-bit、`l8..l11(a,b)` -> G 通道 48-bit（经 `BC5_PAIR`） |
| **BC6H** (16B, 16L) | **双距离联动**：`di = inter8(l1[a], l1[b])` (索引距离)；**`de = (di + unzig(inter8(l0[a], l0[b]))) & 255`** (端点距离相对 `di` 编码!) | `l15[a]` = mode `0..13` (14 种标准模式 `0x00..0x0F`)，`l15[b]` = 5-bit `part`。`l2..l4` (8-bit 交织)=基端点 `w` (左对齐存 16-bit)；`l5..l7` (5-bit 交织)=差分 `x` (左对齐存 10-bit)；`l8..l10(a,b)`=2-region 差分 `y, z` (左对齐存 6-bit)。1-region 模式历史回填合成 `low_y = ((w & mD) ^ (trans ? 1<<(dc-1) : 0))` 缩放值与 `x10 >> 4`；Mode 13/14 需按 `_bc6h_stream_w` 位反转高位 | `l11..l14(a,b)` 4 行索引（2-reg 3b / 1-reg 4b 左对齐存 4-bit）。**硬件反交织行序奇癖**：第 `0..2` 行按 **`(DEINT1, DEINT0)`**（先奇后偶），第 `3` 行按 **`(DEINT0, DEINT1)`**（先偶后奇）！须校验锚点像素 `0` 与 `anchor2[part]` 的最高位为 0，随后按 D3D11 `_BC6H_LAYOUT` 打包 128-bit |
| **BC7** (16B, 16L) | 同 BC6H：**`di = inter8(l1)`**, **`de = (di + unzig(inter8(l0))) & 255`** | `l15(a,b)` 查 `rank_of[a*16+b]` 得 `(mode 0..7, part, rot 0..3, isel)`。最多 3 个子集映射 `_B7_LANE = ((2,3,4,5), (6,7,8,9), (10,5,9,-1))`，旋转 `rot` 交换通道 `rot-1 <-> A`。**p-bit 嵌入通道 0 最低位**：`bits = wc + (pk && c==0 ? 1 : 0)`，左对齐至 8-bit 写入 24B 端点历史（不足 3 子集则复制子集 0）；共享 p-bit (`pk==2`) 校验两段 LSB 一致 | 主索引 `l11..l14(a,b)`（同 BC6H：`y<3` 用 `(DEINT1, DEINT0)`，`y==3` 用 `(DEINT0, DEINT1)`）；Mode 4/5 副索引在 `l6, l7, l8, l10`（Mode 4 交换主=2b `s2` / 副=3b `s1`，Mode 5 主=2b `s1` / 副=2b `s2`）。校验各子集锚点最高位为 0 后精确拼装 128-bit 块（`pos == 128`） |

---

## 6. 121 GiB 离线脱水 BVH4、GPU 重水化与卷二 GPU Shader 跨层逐位对账

### 6.1 `*_bvh4.rpf` 档案组成与离线裁剪规则（全量 272,874 流实测）

| 档案 | 原始字节 | zlib 流数 | 膨胀后总字节 | BVH4 流数 | 实例描述符 | 表描述符 | 备注 |
|---|---:|---:|---:|---:|---:|---:|---|
| `core_bvh4.rpf` | 8.30 GB | 565,596 | **129.93 GB (121.0 GiB)** | **271,637** (271,627 完整 + 10 个 8 MiB 分片/续片) | 269,106 (`N=1`, 208B) + 2,531 (`N=2..89`, 共含 6,701 BLAS) | 22,301 | 含 1,282 个嵌套 `9FPR` 区块/室内包；99.95% 膨胀字节属 BVH 家族；90.15% 节点区为预留零填充（实料 ~12 GB） |
| `shared_minigame000_bvh4.rpf` | 61.99 MB | 2,560 | 970.04 MB | 1,237 | 1,233 (`N=1`) + 4 (`N>1`) | 81 | 90.4% 零填充 |
| `story000_bvh4.rpf` | 5.63 KB | 4 | 16.68 KB | 0 | 0 | 0 | 纯 XML 元数据，仅注册按区块命名的 `*_bvh.rpf` |

**`core_bvh4.rpf` 全图元复杂度（`bvh_packing_check.py` 272,874 / 272,874 100% 树结构通过）**：
- **内部 Box 节点**：413,539,798 个（4-child 295.36M / 3-child 63.96M / 2-child 54.22M / **1-child 0**；子指针含 BOX16 `48.22M`、BOX32 `365.05M`、TRI0 `1,068.49M`，无任何其它类型；树深 **1..19 层，众数 7 层**；根节点中 271,594 为 BOX16、27 为 BOX32、16 为单 TRI0 叶子）；
- **叶子节点**：1,068,494,700 个（存储 AABB 收紧覆盖值 `17,082,560` 个，根节点均无覆盖）；
- **前置描述符配对与几何过滤规则**：
  - 每个 `bvh4` 流严格紧跟在一个页字 `0x101` 的实例描述符之后（`+0x40` 64-bit 对象键，`+0x50` 为 `N` 个 3x4 几何预变换矩阵 `x' = M * x`，`+0xA0` 低 32 位为 BLAS 按 256B 向上取整的长度；`N > 1` 时多个 BLAS 在同一膨胀流内背靠背串联）；
  - 网格筛选遵循 **材质渲染桶规则（ASSET-349）**：仅保留 `RenderBucket & 0x7F` 为 **`0` 或 `3`** 的几何体（剔除透明/贴花桶 `1, 2`），且对室内模型测试表明 **101/124 个原型从 LOD1 (`+0x58`) 构建离线 BLAS** 而非 LOD0 (`+0x50`)；构建好的 BLAS 最终经室内实体变换放置于 `I * E * M^-1`。

### 6.2 `XboxBvh4Header` 64B 结构体、离线脱水布局与 `XboxBvhBuilder.dll` 52 核盘点

每个 `bvh4` 膨胀流头部有 256 字节封装（`u32@0x20 = 0x140 + 64 * totalSizeIn64BNodes`，`u32@0x28 = u32@0x20 - 0x100`），**64 字节 `XboxBvh4Header` 始于负载偏移 `+0x100`**，所有内部偏移均相对该头计算：

```cpp
// Xbox Series XDXR BVH4 头部结构体（64 字节，位于 bvh4 流 +0x100）
struct XboxBvh4Header {
    uint32_t flags;               // +0x00: 离线态恒为 0x81020006:
                                  //        [15:0]=6 (XDXR_VERSION_2403), bit16=COMPRESSED(0),
                                  //        bit17=OFFLINE(1), bit18=UPDATABLE(0),
                                  //        bit24=DEHYDRATED(1, 重水化清零), bit31=BOTTOM_LEVEL(1)
    uint32_t totalSizeIn64BNodes; // +0x04: 64B 节点单元数（不含自身 64B 头）；总字节 = 64 * (N + 1)
    uint32_t crc32;               // +0x08: 结构校验和
    uint32_t numElements;         // +0x0C: 叶子数量（每叶含 1 或 2 个共享边三角形）
    float    sceneBoundsMin[3];   // +0x10: 预变换后物体空间 AABB 最小值
    float    sceneBoundsMax[3];   // +0x1C: 预变换后物体空间 AABB 最大值
    uint32_t offsetToNodes;       // +0x28: Box 节点区起始偏移（128B 对齐；offsetToNodes - offsetToElements == align128(numElements*64)）
    int32_t  offsetToPrimRemap;   // +0x2C: 图元重映射表偏移（272,864/272,864 流全为 0）
    uint32_t rootNodePtr;         // +0x30: 根节点指针: type = ptr & 7 (0..3=TRI, 4=BOX16, 5=BOX32, 6=INST, 7=AABB), addr = (ptr>>3)*64
    uint32_t offsetToElements;    // +0x34 (+52): 叶子元素区起始偏移（128B 对齐）
    int32_t  offsetToParents;     // +0x38 (+56): 父指针表虚拟起点（有符号！237,347/272,864 流为负）
                                  //              = 0x40 - (((offsetToNodes - offsetToElements) / 16) & ~127)
    uint32_t compressionParams;   // +0x3C (+60): 叶子 OBB 局部坐标系压缩参数（0x007F7F7F = 无变换）:
                                  //        [7:0]=exp_x, [15:8]=exp_y, [23:16]=exp_z (缩放 s_c = 2^(e_c - 127))
                                  //        [29:24]=rotIdx (0..63, 64 种 22.5° 欧拉旋转)
                                  //        [30]=enableTranslation (非跨零轴平移至 sceneBounds 中心)
                                  //        [31]=enableScale
};

// 运行时 64B / 128B 硬件节点布局（重水化产出，供 RDNA2 image_bvh*_intersect_ray 直接消费）
struct XboxBvh4Node16 { uint32_t child[4]; uint16_t boundsFp16[4][6]; };                  // 64B (min xyz, max xyz)
struct XboxBvh4Node32 { uint32_t child[4]; float    boundsFp32[4][6]; uint32_t pad[4]; }; // 128B
struct XboxBvh4Leaf   {
    float    v[4][3];              // +0x00..+0x2F: 4 个顶点 (TRI0 用 0,1,2; TRI1 用 1,3,2; 无第二三角形时 v[3]=NaN)
    uint32_t geometryIndexAndFlags;// +0x30 (+48): (geomIdx << 8) | flags; bit7(0x80) == 1 表示存在配对 TRI1!
    uint32_t basePrimitiveIndex;   // +0x34 (+52): TRI0 图元索引
    uint32_t primitiveIndex2;      // +0x38 (+56): TRI1 图元索引 (0xFFFFFFFF 表示无)
    uint32_t baryRemap;            // +0x3C (+60): (order & 0xF) | ((order << 4) & 0xF00) 重心坐标与顶点轮换掩码
};
```

**`XboxBvhBuilder.dll` 全部 52 枚内嵌计算核（分 9 大阶段，53 次 Slot 62 创建）**：
- **排序 (11)**：`CalculateMortonCodes(64)`, `Bitonic{Pre,Inner,Outer}Sort(64)CS`, `Radix{Reset,Count,Alloc}`
- **前缀和 (7)**：`PrefixSum{64,128,256,512,1024,2048,4096}`（`PrefixSum64` 经 5 步 `ds_swizzle_b32` 归约）
- **k-DOP (3)**：`ResetKDOP`, `BuildKDOP`, `BuildApexPointMap`
- **构建与重构 (7)**：`ConstructBVH4`, `BuildBVHSplits(64)`, `SplitInstances`, `FindTreelets`, `RearrangeBVHs`, `RearrangeTriangles`
- **动态更新 (2)**：`CopyForBVHUpdate`, `RefitBVH4`
- **几何装载 (6)**：`LoadTriangles`, `ReloadTriangles`, `LoadInstances`, `LoadProceduralGeometry`, `ReloadProcedurals`, `ResetToIndexBuffer`
- **路径追踪分区 (6)**：`PT_BeginPass`, `PT_LoadInstances`, `PT_WriteInstances`, `PT_WritePartitions`, `PT_WriteOfflinePartition`, `PT_ConstructBVH4`
- **核心重水化三核 (3)**：**`LeafRehydration`**（依赖 `tbuffer_load_format_x GFX10_FORMAT_8_UINT`）、**`Box32Rehydration`**（依赖 `buffer_load_ushort`）、**`Box16Rehydration`**（依赖 `buffer_load_ushort` + `buffer_store_short`）
- **头与工具 (7)**：`DecompressHeader`, `InitHeaders`, `InitPartitionedHeaders`, `GetBVHCompactedSize`（重复创建于 #47 与 #53）, `CopyCounters`, `ResetCounterValues`, `CopyAndCompactBVH`

### 6.3 CPU/GPU 位精确重水化核心算法（复现 `XboxBvhBuilder.dll` 零字节误差）

离线脱水包中 `[0x40, offsetToElements)` 父指针区全零；叶子区按每 128 KiB 容纳 2,048 叶以 5 条 SoA 紧凑数组存放（`geomIdx[3B]`, `flags[1B]`, `prim0[3B]`, `prim1[3B]`, `vertexOrder[1B]` = 11B/叶）；Box 区尾部附带自底向上 **Level Table**（末字 `levelCount`，前接每层 `(box32End, box16End)`），每层每 64 个节点打成 8 KiB (BOX32) / 4 KiB (BOX16) 压缩组，仅存子节点数 + 24-bit 覆盖掩码 + 紧致子指针 + 被掩码指定的收紧边界覆盖分量。

```cpp
// 与 XboxBvhBuilder.dll RehydrateRaytracingAccelerationStructureX 逐字节 100% 一致的重水化算法
// (实测在 8 个 384B..2.51MB 零售 BLAS 样本上 0 字节差异)
inline uint16_t HalfRoundDown(float x) { // BOX16 最小值向 -inf 外向舍入（杜绝 denormal 刷零缩盒）
    if (std::isnan(x)) return FloatToHalf(x);
    uint32_t b = FloatBits(x);
    float y = (x < 0.0f) ? MinNum(FromBits((b + 0x1FFFu) & ~0x1FFFu), -0.00006103515625f) // -2^-14
                         : ((FromBits(b & ~0x1FFFu) < 0.00006103515625f) ? 0.0f : FromBits(b & ~0x1FFFu));
    return FloatToHalf(y); // 溢出至 -inf (0xFC00)
}
inline uint16_t HalfRoundUp(float x) {   // BOX16 最大值向 +inf 外向舍入（溢出至 +inf = 0x7C00）
    if (std::isnan(x)) return FloatToHalf(x);
    uint32_t b = FloatBits(x);
    float y = (x > 0.0f) ? MaxNum(FromBits((b + 0x1FFFu) & ~0x1FFFu), +0.00006103515625f)
                         : ((FromBits(b & ~0x1FFFu) > -0.00006103515625f) ? 0.0f : FromBits(b & ~0x1FFFu));
    return FloatToHalf(y);
}

void RehydrateBvh4(const uint8_t* src, uint8_t* dst, const Geometry* geoms) {
    const auto& hdr = *reinterpret_cast<const XboxBvh4Header*>(src);
    // 1. 拷贝保留头字节，清除 DEHYDRATED (0x01000000)，置根节点父表项为 0xFFFFFFFF
    uint32_t kept = hdr.offsetToPrimRemap ? hdr.offsetToParents
                    : ((16u * (9u * ((hdr.flags >> 20) & 15u) * ((hdr.flags >> 20) & 15u) + 4u) + 15u) & ~15u);
    memcpy(dst, src, kept);
    reinterpret_cast<XboxBvh4Header*>(dst)->flags = hdr.flags & ~0x01000000u;
    WriteParentIfInRange(dst, hdr, (hdr.rootNodePtr >> 3) << 6, 0xFFFFFFFFu);

    // 2. 构造 LeafFrame: v_leaf = (R(rotIdx) * (M * v_mesh) - t) * s
    //    R = Rz(iz*pi/8) * Ry(iy*pi/8) * Rx(ix*pi/8), ix=idx&3, iy=(idx>>2)&3, iz=(idx>>4)&3
    //    其中 rx={{1,0,0},{0,cx,sx},{0,-sx,cx}}, ry={{cy,0,-sy},{0,1,0},{sy,0,cy}}, rz={{cz,sz,0},{-sz,cz,0},{0,0,1}}
    LeafFrame frame = BuildLeafFrame(hdr.compressionParams, hdr.sceneBoundsMin, hdr.sceneBoundsMax);

    // 3. LeafRehydration: 解包每 128KiB 区块的 2,048 条 11B SoA 记录 -> 64B XboxBvh4Leaf
    //    SLOT_OF_ORDER = {2, 0, 1}; a = order & 3, b = (order >> 2) & 3, c = (a ^ 3) - b
    //    若 prim1 != 0xFFFFFF，第 4 顶点取 prim1 的 j[order&0x20 ? 0 : (order&0x80 ? 1 : 2)]，否则 NaN
    //    写出 +48 = (gi<<8)|flags, +52 = prim0, +56 = prim1_or_INVALID, +60 = (order&0xF)|((order<<4)&0xF00)
    RehydrateAllLeaves(src, dst, hdr, geoms, frame);

    // 4. Box32Rehydration & Box16Rehydration: 按尾部 Level Table 自底向上逐层重算 AABB
    //    每 64 节点组: [n * u32 (kids<<24 | mask24)] [sum(kids) * u32 childPtrs] [popcnt(mask) * (f32 or f16)]
    //    先合并已重水化子节点精确包围盒 (BOX16 用 HalfRoundDown/Up；空槽填 +FLT_MAX/-FLT_MAX 或 0x7C00/0xFC00)
    //    再用掩码位 bit = 6*slot + comp 覆写离线收紧的边界分量
    //    同时为每个 Box 子节点 (及 UPDATABLE 标志下的 TRI0) 写入父指针表条目：
    //      unit  = (childByteOffset - hdr.offsetToElements) >> 6
    //      entry = hdr.offsetToParents + 4 * unit  (仅当 64 <= entry && entry + 4 <= offsetToElements 时写入)
    RehydrateAllBoxLevelsBottomUp(src, dst, hdr);
}
```

---

### 6.4 跨层逐位闭环对账表：离线脱水 BVH4 <-> `bvh_rehydrate.py` <-> 卷二方向 4/5 GPU 内联光追

以下三大闭环将离线磁盘上的 121 GiB `core_bvh4.rpf`、`XboxBvhBuilder.dll` / `bvh_rehydrate.py` 重水化器，与**卷二方向 4 (`sr_tracing` 镜面反射核、`deferred_tiled` 激光阴影核) 和方向 5 (`gi_tracing` 漫反射 GI 核)** 的真实 RDNA2 ISA 逐比特咬合：

#### 闭环一：`compressionParams` (`+0x3C`) <-> 卷二 `sr_tracing` 4,608B 双份 `64x3x3` 旋转矩阵常量池

| 校验项 | 离线重水化端 (`bvh_rehydrate.py:189-240`) | 卷二 GPU 追踪端 (`sr_tracing` `0x1f1c..0x21d4` & `0x35d8..0x3894`) | 逐位实测对账结论 |
|---|---|---|---|
| **Header 读取偏移** | `hdr.compression` @ BLAS `+0x3C` (`+60`) | `uint blasQuantRotWord = *(uint*)(blasBase + 60);` (`0x1f1c` / `0x35d8`) | **100% 偏移一致**；无变换哨兵 `0x007F7F7F <= 0xFFFFFF` 被 GPU 门控 `> 0xFFFFFF` 零成本跳过 |
| **3 轴 2 的幂次缩放** | `bits[23:0]` 存 `(e_x, e_y, e_z)`；前向乘 $s_c = 2^{e_c - 127}$ (`from_bits32(e_c << 23)`) | `invExp = 0xFEFEFE - (word & 0xFFFFFF)` -> 提取 3 字节左移至 FP32 指数位，乘 $2^{(254 - e_c) - 127} = 2^{-(e_c - 127)} = s_c^{-1}$ 还原三顶点 | **代数精确互逆**；平移 $t$ 在边向量 $(p_1-p_0)\times(p_2-p_0)$ 中自然消去，GPU 无需读取 `sceneBounds` |
| **6-bit 旋转索引** | `(word >> 24) & 0x3F` -> `ix=idx&3, iy=(idx>>2)&3, iz=(idx>>4)&3` | `v_bfe_u32 v25, v25, 24, 6` (`0x37e8`)；若 `!= 0` 乘 9 乘 4 (`36B/矩阵`) 偏移查常量池 | **100% 位域一致**（4,608B = `2 x 64 x 9 x 4B`，两份逐比特相同表分别服务 `s6==0/1` (`+0x0000`) 与 `s6==2` (`+0x0900`)） |
| **矩阵元素与符号约定** | `rx={{1,0,0},{0,c,s},{0,-s,c}}`, `ry={{c,0,-s},{0,1,0},{s,0,c}}`, `rz={{c,s,0},{-s,c,0},{0,0,1}}`; $R = R_z R_y R_x$ | `sr_tracing` 常量池实测十六进制：`Mat[1]` (`+0x0024`) 为 `1,0,0, 0, 0x3f6c835e(+c), 0x3ec3ef15(+s), 0, 0xbec3ef15(-s), 0x3f6c835e(+c)`；`Mat[5]` (`+0x00b4`) 为 `0x3f6c835e, 0x3e15f619(+s^2), 0xbeb504f3(-sc), 0, 0x3f6c835e, 0x3ec3ef15, 0x3ec3ef15, 0xbeb504f3, 0x3f5a8279(c^2)` | **与 `bvh_rehydrate.py` 逐比特 100% 吻合**（精确到末位十六进制 `0x3e15f619` / `0x3f5a8279`） |
| **前向 vs 逆向乘法方向** | 叶子顶点前向行乘：`v_leaf[row] = dot(R[row], v_obj)` | `sr_tracing` `0x3860..0x3888` 以 `v[42..49], v25` 载入 `R` 全部 9 元，计算 `out.x = nx*m00 + ny*m10 + nz*m20`, `out.y = nx*m01 + ny*m11 + nz*m21`, `out.z = nx*m02 + ny*m12 + nz*m22` = **$R^T \cdot n_{\text{leaf}}$** | **正交逆闭环**：因 $R \in SO(3)$ ($\det=+1$, 正交误差 $\le 1.91\times 10^{-7}$)，$R^T (R \cdot n_{\text{obj}}) = n_{\text{obj}}$，前向重水化与 GPU 逆向法线还原**零符号误差闭合** |

#### 闭环二：负偏移 `offsetToParents < 0` <-> 卷二方向 4/5 2KB LDS 环形短栈溢空无栈父指针回溯

- **结构根因**：离线 BLAS 深度高达 **19 层**（`core_bvh4.rpf` 实测），而卷二方向 4 (`deferred_tiled`) 与方向 5 (`gi_tracing`) 为保高 Occupancy 仅分配 **2,048B LDS**（`[0..1023]` Wave 共享 TLAS 栈 + `[1024..2047]` 每 Lane 8-entry 步长 128B 零 Bank 冲突 BLAS 环形栈；`sr_tracing` 为 16-entry 统一环形栈）。树深超 8/16 层时环形覆写旧槽，弹栈指令 `ds_wrxchg_rtn_b32 dst, addr, -1` 命中 `-1` 哨兵即切换**无栈父指针回溯**。
- **内存省流设计**：离线 BLAS（非 `UPDATABLE`）只为 Box 节点存 4B 父指针，跳过全部 10.68 亿叶子（全库节省 ~4.27 GB），将虚拟表基址负向平移至 `offsetToParents = 0x40 - (((offsetToNodes - offsetToElements) / 16) & ~127)`，使首个 Box 节点父表项精准落入 `[0x40, 0xC0)`，末项止于 `offsetToElements`。
- **公式逐项对账与实测样本验算**（以 `shared_minigame000_bvh4.rpf @ 0x4050` 为例：`offsetToElements = 0x4280`, `offsetToNodes = 0x59480`, `offsetToParents = 0xFFFFAB40 (-21,696)`, `rootNodePtr = 0x136AC`）：
  1. **重水化写入**（`bvh_rehydrate.py:177-178`）：
     $$\text{entry\_byte} = \text{offsetToParents} + 4 \cdot \frac{\text{node\_byte} - \text{offsetToElements}}{64}$$
     - 首个 Box 节点（`0x59480`, 单元 `5714`）：$-21696 + 4 \cdot (5714 - 266) = 96 = \text{0x60} \in [\text{0x40}, \text{0xC0})$；
     - 根节点（`rootNodePtr >> 3 = 9941`）：$-21696 + 4 \cdot (9941 - 266) = 17004 = \text{0x426C} < \text{0x4280}$，写入哨兵 **`0xFFFFFFFF`**。
  2. **卷二 GPU 回溯读取**（`dir04_inline_rt.md:189, 289-291` & `dir05_hybrid_gi.md:258`）：
     $$\text{blasParentDelta} = (\text{u32}[+52] \gg 6) - (\text{i32}[+56] \gg_{\text{arith}} 2) = 266 - (-5424) = 5690$$
     $$\text{parent\_byte} = 4 \cdot \big((\text{lastNode} \gg 3) - \text{blasParentDelta}\big)$$
     - 首个 Box 节点：$4 \cdot (5714 - 5690) = 96 = \text{0x60}$；
     - 根节点：$4 \cdot (9941 - 5690) = 17004 = \text{0x426C}$（读出 `-1` 即知退穿 BLAS 根，切回 TLAS 实例 `+0x74` `ParentNode`！）。
  - **两公式恒等，字节地址零偏差。**

#### 闭环三：硬件 BVH 求交描述符、压缩叶子与 716 站点静态普查闭环

| 跨层接口 | 离线/重水化/构建端 (`bvh.md` & `bvh_rehydrate.py`) | 卷二 GPU 追踪端 (`dir04` / `dir05` & 716 站点普查) |
|---|---|---|
| **256B 基址编码** | 实例记录 BLAS 地址存 `ptr >> 8`；硬件 `image_bvh*_intersect_ray` `S# dword0 = base >> 8`，物理寻址 `base * 256 + (node & ~7) * 8`（`gfx1036` 硬件实测） | `dir04:185-186`：`blasBaseShr8 = nodeData.w`; 64-bit 模式 `nodePtr64 = (uint64(curBvhBaseShr8) << 5) + curNode`（`sr_tracing:1185`） |
| **硬件描述符标志** | 1.0.2.1 全包 64 个 CS 的 **716 个站点**（638 条 `image_bvh_intersect_ray` + 78 条 `image_bvh64_intersect_ray`）100% 统一：`box_grow=0, box_sort_en=1, size=all_ones, triangle_return_mode=1, llc_noalloc=0, big_page=1, type=8` | `sr_tracing` 固定 `S# = {0, 0x80000000, -1, 0x890003FF}`；直接利用硬件按距离排序的 4 子节点返回值与 `v_min3/med3/max3` 无分支紧缩 |
| **配对三角形叶子 `TRI0/TRI1`** | `Leaf +48` (`GeometryIndexAndFlags`) 的 **`bit 7 (0x80)`** 置位表示存在配对 `TRI1`（共用边顶点放槽 1,2，第四顶点放槽 3）；`+60` 存 `baryRemap` | `dir04:236, 254-255`：`triMeta = *(uint*)(leafAddr + 48); hasPairTri = (curType==0) && ((triMeta>>7)&1); nextSibling = hasPairTri ? (curNode\|1) : -1;`；`sr_tracing:1241-1243` 读 `+60` 配合魔数 `0x43312210 / 0x422 / 0x10218` 解出顶点槽 |
| **返回字与 SDWA 剔除** | RDNA2 原生返回 `k*(T, det, b_i, b_j)` ($k = \lvert d[k_z]\rvert^3$)；397 站点取 `w0 * v_rcp_f32(w1)` 并用 `sext(w1[31:16])` 送 `v_mul_i32_i24` 做单周期背面剔除 | `dir04:259-263`：`denomHighSigned = int(int16_t(res.y >> 16)); passCull = (denomHighSigned * cullMode) >= 0; tHit = asfloat(res.x) * rcp(asfloat(res.y));` |
| **BOX16 尾节点保护单元** | 硬件/转译求交先按 BOX32 预读 112B 再判类型，故 BOX16 构建末尾强制追加 1 个全零 64B 保护单元并计入 `totalSizeIn64BNodes` | 彻底消除最后一个 64B BOX16 节点被 112B 宽加载读穿压缩缓冲区边界的页故障风险 |
