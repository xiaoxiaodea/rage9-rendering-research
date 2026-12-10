# 方向 7：GPU 无锁堆碎片整理器 `DefragHeap`（5-Pass）与 RDNA2 Scalarized / Vectorized 双路径 V-Buffer 投射贴花解析

本节对 RAGE 9 (GTA VI) 目标目录 `dir07_decals_defrag/` 下的全部 7 个 RDNA2 Wave64 Compute Shader 汇编转储（共计 6,513 条 ISA 指令，全部 `BAD: 0`）进行逐条反编译与伪代码还原：

- **Part I（着色器 1~5，`vfx_triangleClip:CS_DefragHeap_*`）**：完整 100% 逐条还原一整套 GPU 实时无锁堆碎片整理系统（Knuth 边界标记双向堆 + 7-bit ABA 版本号 + 间接句柄表 + 分区最小偏移桶 + 并行二叉树空闲块合并 + 全局/LDS 双模式重定位管线）。
- **Part II（着色器 6~7，`vfx_proj_decal_vbuffer:CS_ProjDecalResolve_{Scalarized,Vectorized}`）**：逐行结构 diff 精确对比同源双变体（2,529 vs 2,540 insns），完整还原双端 8x8 Tile 调度队列、WQM + `QUAD_PERM` 计算着色器导数守卫、SMEM 标量常量缓存（K-Cache）标量化替换 VMEM 机制、两种 RDNA2 Waterfall Loop 形态（含 `Scalarized` 路径中因 `if/else` PHI 溢出的 256-bit `T#` 编译器代码生成现象），以及完整的 V-Buffer 几何重建、磨损裁剪、无切线 Cotangent Frame、四元数部分法线贴合、Toksvig 抗锯齿与 6-RT G-Buffer 合成公式。

---

## 全局指令与寄存器统计总览

| # | 着色器名称 | 指令数 | 代码范围 | Max VGPR | Max SGPR | SMEM | VMEM | IMG | DS (LDS) | 原子指令 |
|---|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | `CS_DefragHeap_DefragPrepass` (`41a47230`) | 106 | `0x0000..0x0200` | `v4` (5) | `s30` (31) | 11 | 9 | 0 | 0 | 0 |
| 2 | `CS_DefragHeap_ProcessFreeRequests` (`e72cb06f`) | 313 | `0x0000..0x0678` | `v23` (24) | `s35` (36) | 8 | 12 | 0 | 14 | 0 |
| 3 | `CS_DefragHeap_ComputeRelocations` (`9e6def81`) | 565 | `0x0000..0x0a90` | `v25` (26) | `s31` (32) | 7 | 15 | 0 | 38 | 2 (LDS) |
| 4 | `CS_DefragHeap_Defrag` (`8607a609`) | 307 | `0x0000..0x05a4` | `v8` (9) | `s60` (61) | 8 | 22 | 0 | 8 | 4 (VRAM) |
| 5 | `CS_DefragHeap_RelocateAllocations` (`8e9fa4c4`) | 153 | `0x0000..0x02e0` | `v8` (9) | `s31` (32) | 8 | 15 | 0 | 5 | 2 (VRAM) |
| 6 | `CS_ProjDecalResolve_Scalarized` (`466256e5`) | 2,529 | `0x0000..0x333c` | `v71` (72) | `s95` (96) | 113 | 50 | 30 | 27 | 0 |
| 7 | `CS_ProjDecalResolve_Vectorized` (`466256e5`) | 2,540 | `0x0000..0x335c` | `v116` (117) | `s83` (84) | 82 | 80 | 30 | 27 | 0 |

---

# Part I：GPU 实时无锁堆碎片整理器 `DefragHeap`（5-Pass 全量 100% 逐条还原）

## 1. 系统架构与核心 GPU 堆元数据结构体

![图 7 · GPU 无锁堆整理器 DefragHeap 与双端队列贴花调度](../figures/fig07_defrag_heap_and_dual_ended_decal.svg)

该子系统隶属 `vfx_triangleClip`（GPU 裁剪三角形网格/动态贴花几何体池），管理一块由 GPU 直接动态分配、释放与在线紧缩的原始字节堆（`uav u6`）。通过对全部 5 个着色器的交叉验证，其底层内存模型为 **Knuth 双向边界标记堆（Boundary-Tag Heap）+ 7-bit ABA 版本号 + 间接句柄表 + 分区最小脏偏移桶**。

### 1.1 常量缓冲区与 7 个全局 UAV 绑定全表

所有 `DefragHeap` 着色器共用统一的寄存器编号体系（注：RDNA2 描述符表每槽占 8 DWORD = 32 字节，`s_load_dwordx4` 字节偏移为 `tbl_off * 4`）：

| 寄存器 | 类型 / Stride | 使用着色器 | 语义名称与数据结构 |
|---|---|---|---|
| `cbv b5` | CBV (`stride=0`) | 全部 5 个 | `DefragHeapParams` 堆全局参数（偏移 `0x0c..0x2b` 完整还原） |
| `uav u6` | `RWByteAddressBuffer` (`stride=1`) | 全部 5 个 | `g_HeapBuffer`：原始字节堆，存放交错的 `[Header \| Payload \| Footer]` 块 |
| `uav u7` | `RWByteAddressBuffer` (`stride=1`) | `ProcessFreeRequests`, `Defrag`, `RelocateAllocations` | `g_FreeBuckets`：分区脏块最小偏移数组（`NumFreeBuckets` 个 `uint`，空闲/分裂块通过 `InterlockedMin` 登记所在分区的最小块头偏移；无脏块为 `0xFFFFFFFF`） |
| `uav u8` | `RWStructuredBuffer<uint2>` (`stride=8`) | `ComputeRelocations`, `RelocateAllocations` | `g_RelocationQueue`：重定位任务队列，每项为 `uint2(oldPayloadOffset, newPayloadOffset)` |
| `uav u9` | `RWStructuredBuffer<uint3>` (`stride=12`) | `DefragPrepass`, `ComputeRelocations` | `g_DispatchIndirectArgs`：间接派发参数 `uint3(groupCountX, 1, 1)` |
| `uav u10` | `RWByteAddressBuffer` (`stride=1`) | `Defrag`, `RelocateAllocations` | `g_HandleTable`：句柄间接表，`g_HandleTable[handleByteOffset] = currentPayloadByteOffset` |
| `uav u11` | `RWStructuredBuffer<uint>` (`stride=4`) | `DefragPrepass`, `Defrag` | `g_FreeBlockFooterList`：`[0..MaxCandidates-1]` 存前向扫描得到的空闲块 **Footer** 偏移，`[MaxCandidates]` 存有效计数 |
| `uav u12` | `RWStructuredBuffer<uint>` (`stride=4`) | `DefragPrepass`, `Defrag` | `g_UsedBlockHeaderList`：`[0..MaxCandidates-1]` 存逆向扫描得到的已分配块 **Header** 偏移，`[MaxCandidates]` 存有效计数 |

### 1.2 精确字节级元数据结构体还原

```hlsl
// ============================================================================
// DefragHeap 完整 GPU 元数据结构 (从 5 个着色器 100% 交叉还原)
// ============================================================================

cbuffer DefragHeapParams : register(b5)
{
    uint3 _Pad0;                  // +0x00..+0x0b (本 5 个 Pass 未读取)
    uint  AlignmentShift;         // +0x0c: 载荷单位位移 (实际取 & 31, payloadBytes = SizeUnits << AlignmentShift)
    uint  HeaderFooterSizeUnits;  // +0x10: (2 * HeaderSizeBytes) >> AlignmentShift, 合并/切分时的开销单位数
    uint  HeaderSizeBytes;        // +0x14: 单个 Header 或 Footer 的字节大小 (Header 与 Footer 等长, >= 8B, 对齐载荷为 16B)
    uint  HeapStartOffset;        // +0x18: 堆首块 Header 的字节偏移
    uint  HeapEndFooterOffset;    // +0x1c: 堆末块 Footer 的字节偏移
    uint  MaxCandidates;          // +0x20: 候选列表最大容量 (<= 1024; 亦作 u11/u12 尾端计数槽索引)
    uint  NumFreeBuckets;         // +0x24: 分区桶数量 (2 的幂次, 如 256/512/1024, 供 s_ff1_i32_b32 计算树深度)
    uint  PartitionSizeBytes;     // +0x28: 每个分区桶覆盖的堆字节跨度, bucket = (addr - HeapStartOffset) / PartitionSizeBytes
};

// 边界标记字 (32-bit Tag, 同时位于 BlockHeader[+0] 与 BlockFooter[+0])
//   [23:0]  SizeUnits   (24-bit): 载荷单位数, payloadBytes = SizeUnits << AlignmentShift
//   [30:24] Generation  ( 7-bit): ABA 防护版本号, 每次无锁 CAS 切分/占坑递增 +1 (模 128)
//   [31]    IsAllocated ( 1-bit): 1 (0x80000000, 有符号 < 0) = 已分配; 0 = 空闲
#define TAG_SIZE_MASK     0x00FFFFFFu
#define TAG_GEN_MASK      0x7F000000u
#define TAG_GEN_STEP      0x01000000u
#define TAG_ALLOC_BIT     0x80000000u
#define TAG_CLEAR_ALLOC   0x7FFFFFFFu   // ISA 中使用 s_brev_b32 dst, -2 在 4B 内联常量中零成本构造!

// Rockstar 内部调试/哨兵魔数 (在 ComputeRelocations 与 Defrag 中明文写入 VRAM)
#define BLOCK_FOOTER_MAGIC      0xF0070000u  // "FOOT0000": 块尾 Footer[+4] 校验魔数
#define BLOCK_RELOC_SENTINEL    0x010CA7E0u  // "10CA7E0" ("LOCATE0"): 待搬运新块 Header[+4] 占位魔数

struct HeapBlockHeader // 位于 headerOffset (占 HeaderSizeBytes 字节)
{
    uint Tag;              // +0x00: (IsAllocated << 31) | (Gen7 << 24) | SizeUnits
    uint HandleByteOffset; // +0x04: 指向 g_HandleTable(u10) 的字节偏移; 搬运前暂填 0x010CA7E0
};

struct HeapBlockFooter // 位于 headerOffset + HeaderSizeBytes + (SizeUnits << AlignmentShift)
{
    uint Tag;              // +0x00: 与 Header.Tag 镜像同步; 空闲块列表索引指向 Footer 以支持低端无锁切分!
    uint FooterMagic;      // +0x04: 0xF0070000 ("FOOT0000")
};

// 物理块布局:
//   [ Header @ H ][ Payload @ H + HeaderSize (SizeUnits << AlignShift B) ][ Footer @ F ]
//   其中:
//     F         = H + HeaderSize + (SizeUnits << AlignmentShift)
//     NextBlock = F + HeaderSize = H + 2 * HeaderSize + (SizeUnits << AlignmentShift)
//     PrevFooter= H - HeaderSize
//     H         = F - (SizeUnits << AlignmentShift) - HeaderSize
```

### 1.3 两套碎片整理执行模式与五 Pass 串联管线

通过对 5 个着色器资源依赖图的严格比对，发现这 5 个 Pass 构成了**两种并行的碎片整理模式**加**一个共享的并行合并后处理 Pass**：

1. **模式 A（全局 VRAM 原子模式：`DefragPrepass` -> `Defrag` -> `ProcessFreeRequests`）**：
   - `Pass A1`：`CS_DefragHeap_DefragPrepass`（`Dispatch(2, 1, 1)`，`[numthreads(1,1,1)]`）—— 组 1 从堆头前向收集空闲块 Footer 到 `u11`；组 0 从堆尾逆向收集已分配块 Header 到 `u12` 并写 `u9 = (numUsed, 1, 1)`。
   - `Pass A2`：`CS_DefragHeap_Defrag`（`DispatchIndirect(u9)`，`[numthreads(64,1,1)]`）—— 每组处理 1 个已分配块，Lane 0 用全局 `buffer_atomic_cmpswap` 对 `u6[freeFooter]` 切分低端空间、释放旧块、更新 `u10` 句柄并向 `u7` 登记脏桶，随后 64 Lane 以 `dwordx4` 并行搬运载荷。
2. **模式 B（单组 LDS 批量规划模式：`ComputeRelocations` -> `RelocateAllocations` -> `ProcessFreeRequests`）**：
   - `Pass B1`：`CS_DefragHeap_ComputeRelocations`（`Dispatch(1, 1, 1)`，`[numthreads(128,1,1)]`）—— 双 Wave64 分工（Wave 0 前向扫空闲块进 LDS，Wave 1 逆向扫已分配块进 LDS），全部 128 线程在 **LDS 内执行 `ds_cmpst_rtn_b32`** 零全局竞争完成首次适应（First-Fit）+ 碎片吞并（`< 3` 单位整块吸收），统一写回剩余空闲块的最终 Header/Footer，并输出 `u8` 重定位队列与 `u9` 间接参数。
   - `Pass B2`：`CS_DefragHeap_RelocateAllocations`（`DispatchIndirect(u9)`，`[numthreads(64,1,1)]`）—— 每组处理 `u8[tgid]`，Lane 0 释放旧块、将旧块的 `HandleByteOffset` 转移给新块（覆盖 `0x010CA7E0`）并更新 `u10` 与 `u7`，随后 64 Lane 并行拷贝载荷。
3. **共享合并 Pass（`ProcessFreeRequests`）**：
   - `CS_DefragHeap_ProcessFreeRequests`（`Dispatch(1, 1, 1)`，`[numthreads(1024,1,1)]`）—— 读取 `u7` 各分区最小脏偏移，Phase 1 各线程并行执行分区内顺序合并，Phase 2 在 LDS 上执行 $O(\log_2 N)$ **并行二叉树跨分区边界合并**，最终写回更新后的 `u7`。

**核心算法洞见——为什么空闲块列表存 `Footer` 偏移并从“低端”无锁切分？**
设空闲块位于 `[H .. F]`，大小为 $S$ 单位。若线程 A 通过原子 CAS 将 `Heap[F].Tag` 从 $S$ 减为 $S_1 = S - \text{need}_A$，再设线程 B 随后将同一个 `Heap[F].Tag` 从 $S_1$ 减为 $S_2 = S_1 - \text{need}_B$：
- 线程 A 算出的新块尾部为 $F - S_1 \cdot U - 2H = H + H + \text{alloc}_A \cdot U$，新块头部恰好在 **$H$**；
- 线程 B 算出的新块尾部为 $F - S_2 \cdot U - 2H$，新块头部恰好在 **$H + 2H + \text{alloc}_A \cdot U$**（紧贴线程 A 尾部之后！）；
- 最终剩余空闲块恰好落在最右侧 `[H + A + B .. F]`，其尾部 **依然是原始的 $F$**，且 `Heap[F].Tag` 已经由最后一次 CAS 原子地更新为最终剩余大小 $S_2$！
这意味着多个并发线程可同时从同一个大空闲块中无锁、零重叠地自左向右连续切分多个新块，而无需移动或锁住空闲块索引指针！

---

## 2. 着色器 1：`CS_DefragHeap_DefragPrepass`（106 insns，100% 逐条还原）

### 2.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_DefragPrepass_41a47230_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x0200` (516B) | 106 insns | 5 VGPR / 31 SGPR | `Dispatch(2, 1, 1)`, `[numthreads(1, 1, 1)]`
- **绑定表（Root Table `slot=0`, `s[4:5]`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u11` (`stride=4`) — `g_FreeBlockFooterList`
  - `offset 0x20` (`tbl_off=0x008`): `uav u12` (`stride=4`) — `g_UsedBlockHeaderList`
  - `offset 0x40` (`tbl_off=0x010`): `uav u6`  (`stride=1`) — `g_HeapBuffer`
  - `offset 0x60` (`tbl_off=0x018`): `uav u9`  (`stride=12`) — `g_DispatchIndirectArgs`
  - `offset 0x80` (`tbl_off=0x020`): `cbv b5`  (`stride=0`) — `DefragHeapParams`

### 2.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x0200] vfx_triangleClip:CS_DefragHeap_DefragPrepass
[numthreads(1, 1, 1)]
void CS_DefragHeap_DefragPrepass(uint3 groupID : SV_GroupID)
{
    // [0x0000..0x0040] 加载 CBV 参数与 Heap 描述符; 根据 groupID.x (s2 = s5) 分发双扫描线程组
    uint alignShift    = AlignmentShift & 31u; // [0x001c..0x0038]
    uint headerSize    = HeaderSizeBytes;      // [0x002c] s16
    uint heapStart     = HeapStartOffset;      // [0x002c] s17
    uint heapEndFooter = HeapEndFooterOffset;  // [0x002c] s18
    uint count         = 0u;                   // [0x000c] s20

    if (groupID.x != 0u) // [0x003c..0x0040] Group 1: 前向扫描空闲块
    {
        // [0x0044..0x007c] 读取堆末块 Footer, 回推末块 Header 作为前向上界 (末块本身无需被当作迁移目标)
        uint lastTag    = g_HeapBuffer.Load(heapEndFooter);
        uint lastHeader = heapEndFooter - ((lastTag & 0x00FFFFFFu) << alignShift) - headerSize;
        if (heapStart < lastHeader) // [0x0078..0x007c]
        {
            uint maxCand   = MaxCandidates; // [0x0080] s22
            uint curHeader = heapStart;     // [0x008c] s4
            // [0x0090..0x0100] L_0090: 前向链表遍历
            do
            {
                uint tag       = g_HeapBuffer.Load(curHeader);                         // [0x0090..0x00a0] s6
                uint sizeUnits = tag & 0x00FFFFFFu;                                    // [0x00a4] s5
                uint curFooter = curHeader + headerSize + (sizeUnits << alignShift);   // [0x0098..0x00ac] s17

                // [0x00b0..0x00d0] 过滤条件: 未分配 ((int)tag >= 0) 且 sizeUnits >= 2
                // 注: (tag & 0xFFFFFE) < 2 等价于 24-bit sizeUnits < 2 (0 或 1 单位无法容纳任何新块)
                bool isAllocated = ((int)tag < 0);
                bool tooSmall    = ((tag & 0x00FFFFFEu) < 2u);
                if (!isAllocated && !tooSmall)
                {
                    // [0x00d8..0x00f4] 记录空闲块 Footer 偏移到 u11
                    g_FreeBlockFooterList[count] = curFooter;
                    count++;
                    if (count >= maxCand) break; // [0x00e8..0x00f4] -> L_0104
                }
                curHeader = curFooter + headerSize; // [0x00f8] 跳至下一块 Header
            } while (curHeader < lastHeader);       // [0x00fc..0x0100]
        }

        // [0x0104..0x0124] L_0104: 将实际收集数写入尾部计数槽 u11[MaxCandidates]
        uint maxCandFinal = MaxCandidates;
        g_FreeBlockFooterList[maxCandFinal] = min(count, maxCandFinal);
    }
    else // [0x0128..0x0200] L_0128: Group 0: 逆向扫描已分配块
    {
        // [0x0128..0x0168] 读取堆首块 Header, 计算首块 Footer 作为逆向下界 (首块已在最低地址, 无需迁移)
        uint firstTag    = g_HeapBuffer.Load(heapStart);
        uint firstFooter = heapStart + headerSize + ((firstTag & 0x00FFFFFFu) << alignShift);
        if (heapEndFooter > firstFooter) // [0x0164..0x0168]
        {
            uint maxCand   = MaxCandidates; // [0x016c] s22
            uint curFooter = heapEndFooter; // s18
            // [0x0178..0x01c8] L_0178: 逆向边界标记遍历
            do
            {
                uint tag       = g_HeapBuffer.Load(curFooter);                         // [0x0178..0x0184] s23
                uint sizeUnits = tag & 0x00FFFFFFu;                                    // [0x0188] s24
                uint curHeader = curFooter - (sizeUnits << alignShift) - headerSize;   // [0x018c..0x0194] s18

                // [0x0198..0x01bc] 若已分配 ((int)tag < 0, 即 bit31 == 1), 收集其 Header 偏移
                if ((int)tag < 0)
                {
                    g_UsedBlockHeaderList[count] = curHeader;
                    count++;
                    if (count >= maxCand) break; // [0x01b0..0x01bc] -> L_01cc
                }
                curFooter = curHeader - headerSize; // [0x01c0] 跳至前一块 Footer
            } while (curFooter > firstFooter);      // [0x01c4..0x01c8]
        }

        // [0x01cc..0x0200] L_01cc: 写回计数槽 u12[MaxCandidates] 并生成 Defrag 间接派发参数 u9
        uint maxCandFinal = MaxCandidates;
        g_UsedBlockHeaderList[maxCandFinal] = min(count, maxCandFinal);
        g_DispatchIndirectArgs[0]           = uint3(count, 1u, 1u); // [0x01f8] buffer_store_dwordx3
    }
}
```

### 2.3 RDNA2 指令级黑科技剖析
- **全标量 SALU 指针追踪**：虽然底层 `u6` 是非统一 UAV 必须经由 `buffer_load_dword`（VMEM）取回 `v0`，但紧接一条 `v_readfirstlane_b32`（`0064`, `00a0`, `0154`, `0184`）立即把块头/块尾标记提拔回 SGPR，所有地址加减、位掩码、比较和循环控制全部走 SALU，仅消耗 5 个 VGPR。
- **双组反向并发**：仅以 `Dispatch(2, 1, 1)` 将堆的前向空闲收集与后向高地址已分配收集解耦到两个独立工作组并行执行，提前截断无意义的边界块（首块不可再下移，末块不可作下移目标）。

---

## 3. 着色器 2：`CS_DefragHeap_ProcessFreeRequests`（313 insns，100% 逐条还原）

### 3.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_ProcessFreeRequests_e72cb06f_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x0678` (1660B) | 313 insns | 24 VGPR / 36 SGPR | `Dispatch(1, 1, 1)`, `[numthreads(1024, 1, 1)]`
- **绑定表（Root Table `slot=1`, `s[2:3]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u6` (`stride=1`) — `g_HeapBuffer`
  - `offset 0x20` (`tbl_off=0x008`): `uav u7` (`stride=1`) — `g_FreeBuckets`
  - `offset 0x40` (`tbl_off=0x010`): `cbv b5` (`stride=0`) — `DefragHeapParams`
- **LDS 内存布局（12 KB = 3 组 1024-uint 数组）**：
  - `LDS[0x0000..0x0FFF]`：`g_RightmostFree[1024]`（该分区/子树内最右侧空闲块的 Header 偏移，无则为 `0xFFFFFFFF`）
  - `LDS[0x1000..0x1FFF]`：`g_LeftmostFree[1024]`（该分区/子树内最左侧空闲块的 Header 偏移，无则为 `0xFFFFFFFF`）
  - `LDS[0x2000..0x2FFF]`：`g_BucketMinOff[1024]`（缓存 `g_FreeBuckets`；跨分区合并消除右侧块头后就地更新并最终回写）

### 3.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x0678] vfx_triangleClip:CS_DefragHeap_ProcessFreeRequests
groupshared uint g_RightmostFree[1024]; // LDS +0x0000
groupshared uint g_LeftmostFree[1024];  // LDS +0x1000 (ds_*st64 offset1:16)
groupshared uint g_BucketMinOff[1024];  // LDS +0x2000 (ds_*st64 offset1:32 / offset:8192)

// [0x00f8..0x013c] & [0x0158..0x01b4]: RDNA2 硬件无 udiv, 编译器内联 1-步牛顿倒数 + 2-步余数修正
uint ComputeBucketIndex(uint byteOffset)
{
    return (byteOffset - HeapStartOffset) / PartitionSizeBytes;
}

[numthreads(1024, 1, 1)]
void CS_DefragHeap_ProcessFreeRequests(uint tid : SV_GroupIndex)
{
    uint numBuckets = NumFreeBuckets;     // [0x001c] s20
    uint partSize   = PartitionSizeBytes; // [0x001c] s21

    // ------------------------------------------------------------------------
    // Phase 1 [0x0038..0x00b8]: 并行初始化 LDS 边界数组并加载 FreeBuckets
    // ------------------------------------------------------------------------
    for (uint i = tid; i < numBuckets; i += 1024u) // [0x0068..0x00a4] stride 0x400
    {
        uint minOff = g_FreeBuckets.Load(i * 4u);  // [0x007c]
        g_RightmostFree[i] = 0xFFFFFFFFu;          // [0x0084]
        g_LeftmostFree[i]  = 0xFFFFFFFFu;          // [0x0090] ds_write2st64 offset0:16
        g_BucketMinOff[i]  = minOff;               // [0x0090] ds_write2st64 offset1:32
    }
    GroupMemoryBarrierWithGroupSync();             // [0x00b8]

    // ------------------------------------------------------------------------
    // Phase 2 [0x00bc..0x0368]: 分区内顺序扫描与相邻空闲块合并 (每线程负责 1 个分区)
    // ------------------------------------------------------------------------
    if (tid < numBuckets)
    {
        uint startOff = g_BucketMinOff[tid];       // [0x00d0]
        if (startOff != 0xFFFFFFFFu)               // [0x00dc]
        {
            uint alignShift  = AlignmentShift & 31u;     // [0x00fc..0x0128] s19
            uint hfUnits     = HeaderFooterSizeUnits;    // [0x0104] s16
            uint hdrSize     = HeaderSizeBytes;          // [0x0104] s17
            uint twoHdrSize  = hdrSize * 2u;             // [0x012c] s34

            uint curTag      = g_HeapBuffer.Load(startOff);                        // [0x00f0] v1
            uint runUnits    = curTag & 0x00FFFFFFu;                               // [0x0144] v6
            uint nextHdr     = startOff + (runUnits << alignShift) + twoHdrSize;   // [0x014c..0x0150] v2
            uint nextBucket  = ComputeBucketIndex(nextHdr);                        // [0x0158..0x01b0] v7

            // [0x0190..0x01b8] 若 startOff 本身为空闲块 ((int)curTag >= 0), 开启合并游程;
            // 若因并发切分导致 startOff 现为已分配块, 则 runStart = -1 继续向后跨过它!
            bool startIsFree = ((int)curTag >= 0);
            uint runStart    = startIsFree ? startOff : 0xFFFFFFFFu; // v11
            uint lastFree    = runStart;                             // v3 (分区最右空闲块头)
            uint firstFree   = runStart;                             // v4 (分区最左空闲块头)
            uint runHdrTag   = curTag;                               // v1

            // [0x01bc..0x030c] L_01e0: 只要下一块 Header 仍在当前分区 tid 内, 持续推进
            while (nextBucket == tid)
            {
                uint nextTag = g_HeapBuffer.Load(nextHdr);           // [0x01e0] v7
                if ((int)nextTag < 0) // [0x01f8..0x024c] 遇到已分配块 -> 截断并提交当前空闲游程
                {
                    if (runStart != 0xFFFFFFFFu) // [0x0200..0x0238]
                    {
                        uint finalUnits  = runUnits & 0x00FFFFFFu;
                        uint mergedTag   = (runHdrTag & 0xFF000000u) | finalUnits;
                        uint mergedFoot  = runStart + hdrSize + (finalUnits << alignShift);
                        g_HeapBuffer.Store(runStart,   mergedTag);   // [0x0230]
                        g_HeapBuffer.Store(mergedFoot, mergedTag);   // [0x0238]
                    }
                    runStart = 0xFFFFFFFFu; // [0x0244]
                    runUnits = 0u;          // [0x0248]
                }
                else // [0x0250..0x0298] 遇到空闲块 -> 合并或新开游程
                {
                    uint nextUnits = nextTag & 0x00FFFFFFu; // [0x0258] v8
                    if (firstFree == 0xFFFFFFFFu) firstFree = runStart; // [0x0260..0x0280]
                    if (runStart == 0xFFFFFFFFu)
                    {
                        runHdrTag = nextTag;   // [0x0268]
                        lastFree  = nextHdr;   // [0x0270]
                        runStart  = nextHdr;   // [0x0288]
                        runUnits  = nextUnits; // [0x0290]
                    }
                    else
                    {
                        // 吃掉中间的 Footer + Header, 合并单位数 += HeaderFooterSizeUnits
                        runUnits = runUnits + nextUnits + hfUnits; // [0x0278] v_add3_u32
                    }
                }
                // [0x029c..0x030c] 步进至下一块并重新判定分区归属
                uint stepUnits = nextTag & 0x00FFFFFFu;
                nextHdr    = nextHdr + (stepUnits << alignShift) + twoHdrSize;
                nextBucket = ComputeBucketIndex(nextHdr);
            }

            // [0x0310..0x034c] 若末尾仍有未提交空闲游程, 反推最终跨度并写回 Header/Footer
            if (runStart != 0xFFFFFFFFu)
            {
                uint lastFooter = nextHdr - hdrSize;                                   // [0x0320]
                uint totalUnits = (lastFooter - runStart - hdrSize) >> alignShift;     // [0x0324..0x032c]
                // [0x0330] v_perm_b32(runHdrTag, totalUnits, 0x07020100) 保留高 8 位, 填入低 24 位
                uint mergedTag  = (runHdrTag & 0xFF000000u) | (totalUnits & 0x00FFFFFFu);
                g_HeapBuffer.Store(runStart,   mergedTag); // [0x033c]
                g_HeapBuffer.Store(lastFooter, mergedTag); // [0x0344]
            }

            // [0x0350..0x0354] 将本分区的最右/最左空闲块头写入 LDS 供树归约使用
            g_RightmostFree[tid] = lastFree;
            g_LeftmostFree[tid]  = firstFree;
        }
    }
    AllMemoryBarrierWithGroupSync(); // [0x0360..0x0368]

    // ------------------------------------------------------------------------
    // Phase 3 [0x036c..0x0620]: O(log2(NumFreeBuckets)) 并行二叉树跨分区边界合并
    // ------------------------------------------------------------------------
    uint treeLevels = firstbitlow(numBuckets); // [0x036c] s_ff1_i32_b32 (要求 numBuckets 为 2 的幂)
    for (uint level = 1u; level <= treeLevels; level++) // [0x0390..0x0620] s26 = level
    {
        uint idxL = tid << (level & 31u); // [0x03d0]
        if (idxL < numBuckets)            // [0x03d4]
        {
            uint halfStride     = 1u << ((level - 1u) & 31u);      // [0x03e4..0x03f8]
            uint idxR           = idxL + halfStride;
            uint leftRightmost  = g_RightmostFree[idxL];           // [0x0404] v19
            uint leftLeftmost   = g_LeftmostFree[idxL];            // [0x0404] v20
            uint rightLeftmost  = g_LeftmostFree[idxR];            // [0x040c] v23
            uint rightRightmost = g_RightmostFree[idxR];           // [0x0418] v4
            uint mergeState     = 0u;                              // [0x03e8] v7 (0=未合并, 1=合并, 3=合并且吞空右子树)

            // [0x0424..0x0598] 检查左子树最右空闲块与右子树最左空闲块是否物理紧邻
            if (leftRightmost != 0xFFFFFFFFu && rightLeftmost != 0xFFFFFFFFu)
            {
                uint tagL          = g_HeapBuffer.Load(leftRightmost); // [0x0448] v6
                uint nextAfterLeft = leftRightmost + 2u * HeaderSizeBytes
                                   + ((tagL & 0x00FFFFFFu) << (AlignmentShift & 31u)); // [0x045c..0x0468]
                if (nextAfterLeft == rightLeftmost) // [0x0474] 跨分区物理紧邻!
                {
                    uint tagR         = g_HeapBuffer.Load(rightLeftmost);               // [0x048c] v7
                    uint mergedUnits  = (tagL + tagR + HeaderFooterSizeUnits) & 0x00FFFFFFu; // [0x04d8..0x04e0]
                    uint mergedTag    = (tagL & 0xFF000000u) | mergedUnits;             // [0x04f0]
                    uint mergedFooter = leftRightmost + HeaderSizeBytes
                                      + (mergedUnits << (AlignmentShift & 31u));        // [0x04e8] v8
                    g_HeapBuffer.Store(leftRightmost, mergedTag);                       // [0x0500]
                    g_HeapBuffer.Store(mergedFooter,  mergedTag);                       // [0x0508]

                    // [0x0494..0x0588] rightLeftmost 已被吞并消除, 更新其所在桶的 g_BucketMinOff:
                    // 若合并后的下一块仍在同一桶 bucketR, 指向该下一块; 否则清空为 0xFFFFFFFF
                    uint bucketR         = ComputeBucketIndex(rightLeftmost);           // [0x0494..0x0550] v10
                    uint nextAfterMerged = mergedFooter + HeaderSizeBytes;              // [0x04fc] v9
                    uint nextBucketAfter = ComputeBucketIndex(nextAfterMerged);         // [0x0510..0x0564] v11
                    g_BucketMinOff[bucketR] = (nextBucketAfter == bucketR) ? nextAfterMerged : 0xFFFFFFFFu; // [0x0588]

                    // 若右子树的首尾空闲块是同一块, 合并后整个合并子树的 rightmost 退化为 leftRightmost
                    mergeState = (rightLeftmost == rightRightmost) ? 3u : 1u;           // [0x0580..0x0590]
                }
            }

            // [0x0598..0x0608] 写回当前树节点的 (Leftmost, Rightmost) 边界
            if (mergeState == 0u)
            {
                // 利用 0xFFFFFFFF 在无符号下为最大值、在有符号下为 -1 (< 0) 的哨兵特性无分支归约!
                g_LeftmostFree[idxL]  = min(leftLeftmost, rightLeftmost);                  // [0x05a8] v_min_u32
                g_RightmostFree[idxL] = (uint)max((int)leftRightmost, (int)rightRightmost);// [0x05b0] v_max_i32
            }
            else
            {
                g_LeftmostFree[idxL]  = leftLeftmost;                                      // [0x05d8]
                g_RightmostFree[idxL] = ((mergeState & 2u) != 0u) ? leftRightmost : rightRightmost; // [0x05ec..0x0600]
            }
        }
        AllMemoryBarrierWithGroupSync(); // [0x060c..0x0614]
    }

    // ------------------------------------------------------------------------
    // Phase 4 [0x0624..0x0678]: 回写更新后的 FreeBuckets 到 UAV u7
    // ------------------------------------------------------------------------
    GroupMemoryBarrierWithGroupSync();
    for (uint j = tid; j < numBuckets; j += 1024u) // [0x0648..0x0674]
    {
        g_FreeBuckets.Store(j * 4u, g_BucketMinOff[j]);
    }
}
```

### 3.3 RDNA2 指令级黑科技剖析
- **有符号/无符号混合哨兵归约（`05a8..05b0`）**：`0xFFFFFFFF` 无符号等于 $2^{32}-1$、有符号等于 $-1$（堆偏移均 $< 2\text{GB}$ 为正）。因此 `v_min_u32(leftLeftmost, rightLeftmost)` 与 `v_max_i32(leftRightmost, rightRightmost)` 两条单周期指令即可完成带无效哨兵的边界合并，零条件分支。
- **单指令位域拼装（`0330`）**：`v_perm_b32 v1, v1, v6, 0x07020100` 直接取 `v1` 第 3 字节（高 8 位分配标志 + 7-bit 版本号）与 `v6` 低 3 字节（24-bit 大小），替代 `and + and + or` 三条指令。
- **双路 64-DWORD 跨步 LDS 访问（`0090`, `0354`, `0404`）**：`ds_write2st64_b32` / `ds_read2st64_b32` 借助 `offset:16`（$=16 \times 256\text{B} = 4096\text{B}$）与 `offset:32`（$=8192\text{B}$）在单条指令内并发读写两个相距 4KB 的数组槽位，消除 Bank 冲突并减半 LDS 发射数。
- **无硬件 `udiv` 的全精度倒数合成（`00f8..013c`）**：利用 `v_rcp_iflag_f32` $\times$ `0x4f7ffffe` ($2^{32}-512$) 产生初值，再经 1 步 SGPR 牛顿迭代 `r += mul_hi(r, -d * r)` 提升至 32-bit 精度，随后每次除法仅需 `v_mul_hi_u32` + 两次余数校正。

---

## 4. 着色器 3：`CS_DefragHeap_ComputeRelocations`（565 insns，100% 逐条还原）

### 4.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_ComputeRelocations_9e6def81_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x0a90` (2708B) | 565 insns | 26 VGPR / 32 SGPR | `Dispatch(1, 1, 1)`, `[numthreads(128, 1, 1)]` (2 个 Wave64)
- **绑定表（Root Table `slot=1`, `s[16:17]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u6` (`stride=1`) — `g_HeapBuffer`
  - `offset 0x20` (`tbl_off=0x008`): `uav u9` (`stride=12`) — `g_DispatchIndirectArgs`
  - `offset 0x40` (`tbl_off=0x010`): `uav u8` (`stride=8`) — `g_RelocationQueue`
  - `offset 0x60` (`tbl_off=0x018`): `cbv b5` (`stride=0`) — `DefragHeapParams`
- **LDS 内存布局（16,420 B $\approx 16.04$ KB）**：
  - `LDS[0x0000]`：`g_NumUsed`；`LDS[0x0004]`：`g_NumFree`；`LDS[0x0008]`：`g_NumRelocs`
  - `LDS[0x000C..0x0020]`：CBV 参数副本（`MaxCandidates`, `HeapEndFooter`, `HeapStart`, `HeaderSize`, `HeaderFooterUnits`, `AlignmentShift`）
  - `LDS[0x0024..0x1023]` (`+36`)：`g_UsedTag[1024]`
  - `LDS[0x1024..0x2023]` (`+4132`)：`g_UsedHeader[1024]`
  - `LDS[0x2024..0x3023]` (`+8228`)：`g_FreeTag[1024]`（**LDS 原子 CAS 目标数组**）
  - `LDS[0x3024..0x4023]` (`+12324`)：`g_FreeFooter[1024]`

### 4.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x0a90] vfx_triangleClip:CS_DefragHeap_ComputeRelocations
groupshared uint g_NumUsed;          // LDS +0x0000
groupshared uint g_NumFree;          // LDS +0x0004
groupshared uint g_NumRelocs;        // LDS +0x0008
groupshared uint g_CB_MaxCand;       // LDS +0x000C
groupshared uint g_CB_HeapEndFooter; // LDS +0x0010
groupshared uint g_CB_HeapStart;     // LDS +0x0014
groupshared uint g_CB_HeaderSize;    // LDS +0x0018
groupshared uint g_CB_HFUnits;       // LDS +0x001C
groupshared uint g_CB_AlignShift;    // LDS +0x0020
groupshared uint g_UsedTag[1024];    // LDS +0x0024 (36)
groupshared uint g_UsedHeader[1024]; // LDS +0x1024 (4132)
groupshared uint g_FreeTag[1024];    // LDS +0x2024 (8228)
groupshared uint g_FreeFooter[1024]; // LDS +0x3024 (12324)

[numthreads(128, 1, 1)]
void CS_DefragHeap_ComputeRelocations(uint tid : SV_GroupIndex)
{
    // ------------------------------------------------------------------------
    // Stage 1 [0x0000..0x0098]: Thread 0 将计数器清零并将 CBV 缓存至 LDS
    // ------------------------------------------------------------------------
    if (tid == 0u)
    {
        g_NumUsed = 0u; g_NumFree = 0u; g_NumRelocs = 0u; // [0x0068, 0x0088]
        g_CB_MaxCand       = MaxCandidates;               // [0x0080]
        g_CB_HeapEndFooter = HeapEndFooterOffset;         // [0x0080]
        g_CB_HeapStart     = HeapStartOffset;             // [0x0078]
        g_CB_HeaderSize    = HeaderSizeBytes;             // [0x0078]
        g_CB_HFUnits       = HeaderFooterSizeUnits;       // [0x0070]
        g_CB_AlignShift    = AlignmentShift;              // [0x0070]
    }
    GroupMemoryBarrierWithGroupSync(); // [0x0098]

    uint maxCand    = g_CB_MaxCand;
    uint hdrSize    = g_CB_HeaderSize;
    uint hfUnits    = g_CB_HFUnits;
    uint alignShift = g_CB_AlignShift;

    // ------------------------------------------------------------------------
    // Stage 2A [0x009c..0x0330]: Wave 0 (tid 0..63) 协作前向扫描空闲块进 LDS
    // ------------------------------------------------------------------------
    if (tid < 64u)
    {
        uint curHdr = g_CB_HeapStart;
        if (curHdr != 0xFFFFFFFFu)
        {
            uint endFooter = g_CB_HeapEndFooter;
            uint curTag    = g_HeapBuffer.Load(curHdr);                                   // [0x00d8]
            uint curFooter = curHdr + hdrSize + ((curTag & 0x00FFFFFFu) << alignShift);   // [0x00f0..0x010c]

            // [0x0118..0x0330] L_0118: 每轮 64 线程协作拉取连续 64 个堆块
            while (curHdr != 0xFFFFFFFFu)
            {
                uint laneHdr = curHdr, laneTag = curTag, laneFooter = curFooter;
                if (tid != 0u) // [0x0124..0x01f8] 剥离式 Wave 协作步进: 第 k 步用 1 次标量读喂给 lane k
                {
                    uint walkHdr = curFooter + hdrSize;
                    if (walkHdr <= endFooter)
                    {
                        uint step = 0u;
                        bool captured = false;
                        // [0x0158..0x01b8] L_0158: 所有剩余 lane 共享 s19 = WaveReadLaneFirst(walkHdr)
                        while (walkHdr <= endFooter)
                        {
                            uint t = g_HeapBuffer.Load(WaveReadLaneFirst(walkHdr)); // [0x0168]
                            uint f = walkHdr + hdrSize + ((t & 0x00FFFFFFu) << alignShift);
                            step++;
                            if (step >= tid) // [0x0194] lane == step 捕获当前块并退出内循环
                            {
                                laneHdr = walkHdr; laneTag = t; laneFooter = f;
                                captured = true;
                                break;
                            }
                            walkHdr = f + hdrSize;
                        }
                        if (!captured) laneHdr = 0xFFFFFFFFu; // [0x01c8..0x01e8]
                    }
                    else
                    {
                        laneHdr = 0xFFFFFFFFu; // [0x0134]
                    }
                }

                // [0x01fc..0x0280] Wave 级流紧缩 (s_bcnt1_i32_b64 + v_mbcnt_lo/hi_u32_b32)
                bool isValidFree = (laneHdr != 0xFFFFFFFFu)
                                && ((int)laneTag >= 0)
                                && ((laneTag & 0x00FFFFFEu) > 1u); // sizeUnits >= 2
                uint waveMatches = WaveActiveCountBits(isValidFree); // [0x0224] s14
                if (isValidFree)
                {
                    uint slot = g_NumFree + WavePrefixCountBits(true); // [0x0234..0x0254]
                    if (slot < maxCand)
                    {
                        g_FreeTag[slot]    = laneTag;    // [0x0270] ds_write2st64
                        g_FreeFooter[slot] = laneFooter;
                    }
                    else
                    {
                        laneHdr = 0xFFFFFFFFu;           // [0x0258..0x027c] 已满, 通知 lane 63 停止
                    }
                }

                // [0x0288..0x0330] Lane 63 更新 g_NumFree 并预取下一批 64 块的首块广播给全 Wave
                if (tid == 63u)
                {
                    uint newCount = g_NumFree + waveMatches;
                    g_NumFree = newCount; // [0x02ac]
                    uint nextHdr = laneFooter + hdrSize;
                    if (laneHdr != 0xFFFFFFFFu && newCount < maxCand && nextHdr <= endFooter)
                    {
                        laneHdr    = nextHdr;
                        laneTag    = g_HeapBuffer.Load(nextHdr); // [0x02e8]
                        laneFooter = nextHdr + hdrSize + ((laneTag & 0x00FFFFFFu) << alignShift);
                    }
                    else
                    {
                        laneHdr = 0xFFFFFFFFu;
                    }
                }
                curHdr    = WaveReadLaneAt(laneHdr,    63); // [0x0314] v_readlane_b32
                curTag    = WaveReadLaneAt(laneTag,    63); // [0x031c]
                curFooter = WaveReadLaneAt(laneFooter, 63); // [0x0324]
            }
        }
    }
    // ------------------------------------------------------------------------
    // Stage 2B [0x0334..0x05c4]: Wave 1 (tid 64..127) 并发逆向扫描已分配块进 LDS
    // ------------------------------------------------------------------------
    else if (tid < 128u)
    {
        uint localTid  = tid - 64u;
        uint curFooter = g_CB_HeapEndFooter;
        if (curFooter != 0xFFFFFFFFu)
        {
            uint startHdr = g_CB_HeapStart;
            uint curTag   = g_HeapBuffer.Load(curFooter);                                 // [0x0368]
            uint curHdr   = curFooter - hdrSize - ((curTag & 0x00FFFFFFu) << alignShift); // [0x0388..0x03ac]

            // [0x03b8..0x05c0] L_03b8: 与 Wave 0 镜像对称的逆向 64 块协作扫描
            while (curFooter != 0xFFFFFFFFu)
            {
                uint laneFooter = curFooter, laneTag = curTag, laneHdr = curHdr;
                if (localTid != 0u) // [0x03c4..0x0498]
                {
                    int walkFoot = (int)(curHdr - hdrSize);
                    if (walkFoot >= (int)startHdr)
                    {
                        uint step = 0u;
                        bool captured = false;
                        while (walkFoot >= (int)startHdr) // [0x03f8..0x0458]
                        {
                            uint t = g_HeapBuffer.Load(WaveReadLaneFirst((uint)walkFoot)); // [0x0408]
                            uint h = (uint)walkFoot - ((t & 0x00FFFFFFu) << alignShift) - hdrSize;
                            step++;
                            if (step >= localTid)
                            {
                                laneFooter = (uint)walkFoot; laneTag = t; laneHdr = h;
                                captured = true;
                                break;
                            }
                            walkFoot = (int)(h - hdrSize);
                        }
                        if (!captured) laneFooter = 0xFFFFFFFFu;
                    }
                    else
                    {
                        laneFooter = 0xFFFFFFFFu;
                    }
                }

                // [0x049c..0x0510] 仅收集已分配块 ((int)laneTag < 0)
                bool isAlloc     = (laneFooter != 0xFFFFFFFFu) && ((int)laneTag < 0);
                uint waveMatches = WaveActiveCountBits(isAlloc); // [0x04b0] s20
                if (isAlloc)
                {
                    uint slot = g_NumUsed + WavePrefixCountBits(true); // [0x04c4..0x04e4]
                    if (slot < maxCand)
                    {
                        g_UsedTag[slot]    = laneTag; // [0x04fc] ds_write2st64
                        g_UsedHeader[slot] = laneHdr;
                    }
                    else
                    {
                        laneFooter = 0xFFFFFFFFu;
                    }
                }

                // [0x0514..0x05c0] Local Lane 63 更新 g_NumUsed 并向下一批推进
                if (localTid == 63u)
                {
                    uint newCount = g_NumUsed + waveMatches;
                    g_NumUsed = newCount; // [0x053c]
                    int prevFoot = (int)(laneHdr - hdrSize);
                    if (laneFooter != 0xFFFFFFFFu && newCount < maxCand && prevFoot >= (int)startHdr)
                    {
                        laneFooter = (uint)prevFoot;
                        laneTag    = g_HeapBuffer.Load((uint)prevFoot); // [0x0578]
                        laneHdr    = (uint)prevFoot - hdrSize - ((laneTag & 0x00FFFFFFu) << alignShift);
                    }
                    else
                    {
                        laneFooter = 0xFFFFFFFFu;
                    }
                }
                curFooter = WaveReadLaneAt(laneFooter, 63); // [0x05a4]
                curTag    = WaveReadLaneAt(laneTag,    63); // [0x05ac]
                curHdr    = WaveReadLaneAt(laneHdr,    63); // [0x05b4]
            }
        }
    }
    GroupMemoryBarrierWithGroupSync(); // [0x05cc]

    // [0x05d0..0x0600] Thread 0 截断计数 <= MaxCandidates
    if (tid == 0u)
    {
        g_NumUsed = min(g_NumUsed, maxCand);
        g_NumFree = min(g_NumFree, maxCand);
    }
    GroupMemoryBarrierWithGroupSync(); // [0x0600]

    // ------------------------------------------------------------------------
    // Stage 3 [0x0604..0x08dc]: 128 线程在 LDS 上无锁 CAS 匹配空闲块并切分/整块吞并
    // ------------------------------------------------------------------------
    for (uint uIdx = tid; uIdx < g_NumUsed; uIdx += 128u) // [0x0658..0x08cc] stride 0x80
    {
        uint usedHdr    = g_UsedHeader[uIdx];                 // [0x0664] v7
        uint oldPayload = usedHdr + hdrSize;                  // [0x0678] v6
        uint newPayload = oldPayload;                         // [0x0680] v11

        if (g_NumFree != 0u)
        {
            uint usedTag     = g_UsedTag[uIdx];               // [0x0688] v8
            uint allocUnits  = usedTag & 0x00FFFFFFu;         // [0x069c] v9
            uint neededUnits = allocUnits + hfUnits;          // [0x06a4] v8

            // [0x06a8..0x0858] L_06a8: 首次适应遍历低地址空闲块
            for (uint fIdx = 0u; fIdx < g_NumFree; fIdx++)
            {
                uint freeFooter = g_FreeFooter[fIdx];         // [0x06b4] v21
                if (freeFooter >= usedHdr) break;             // [0x06c0] 单调性守卫: 只允许向低地址搬移!

                // [0x06f8..0x07a8] L_06f8: LDS 原子 CAS 重试循环 (ds_cmpst_rtn_b32)
                bool claimed     = false;
                bool absorbWhole = false;
                uint availUnits  = 0u;
                uint remOrWhole  = 0u;
                uint nextGenRaw  = 0u;

                while (true)
                {
                    uint freeTag = g_FreeTag[fIdx];           // [0x0700] v15
                    // [0x070c..0x0718] 若 bit31 == 1 (已被整块吞并耗尽), 无分支清零 availUnits!
                    availUnits = ((int)freeTag >= 0) ? (freeTag & 0x00FFFFFFu) : 0u;
                    if (availUnits < neededUnits) break;      // [0x0720] 容量不足 -> 试下一个空闲块

                    uint remUnits = availUnits - neededUnits; // [0x073c] v13
                    // [0x0744..0x0760] 反碎片阈值: 若切分后剩余 < 3 单位, 则整块吸收避免产生死碎片!
                    absorbWhole   = (remUnits < 3u);
                    remOrWhole    = absorbWhole ? availUnits : remUnits;                 // [0x0748] v14
                    nextGenRaw    = (freeTag & 0x7F000000u) + 0x01000000u;               // [0x0770] v13
                    uint desired  = (absorbWhole ? 0x80000000u : 0u)
                                  | (nextGenRaw & 0x7F000000u)
                                  | (remOrWhole & 0x00FFFFFFu);                          // [0x0780] v16

                    uint prevTag;
                    InterlockedCompareExchange(g_FreeTag[fIdx], freeTag, desired, prevTag); // [0x078c] ds_cmpst_rtn_b32
                    if (prevTag == freeTag) { claimed = true; break; }                   // [0x0798]
                }

                if (claimed) // [0x07cc..0x0818] 切分成功: 在 VRAM 中落盘新块 Header 与 Footer
                {
                    uint finalAllocUnits = absorbWhole ? availUnits : allocUnits;        // [0x07dc] v9
                    uint newFooter       = absorbWhole
                                         ? freeFooter
                                         : (freeFooter - (remOrWhole << alignShift) - 2u * hdrSize); // [0x07d0..0x07ec]
                    newPayload           = newFooter - (finalAllocUnits << alignShift);  // [0x07fc..0x0804] v11
                    uint newHeader       = newPayload - hdrSize;                         // [0x0814] v14
                    uint newBlockTag     = 0x80000000u | nextGenRaw | (finalAllocUnits & 0x00FFFFFFu); // [0x07f0]

                    // 写新块 Footer (含 "FOOT0000" 魔数) 与 Header (暂写 "10CA7E0" 占位, 待 RelocateAllocations 填句柄)
                    g_HeapBuffer.Store2(newFooter, uint2(newBlockTag, 0xF0070000u));     // [0x0808]
                    g_HeapBuffer.Store2(newHeader, uint2(newBlockTag, 0x010CA7E0u));     // [0x0818]
                    break; // [0x0828] 匹配成功退出 fIdx 循环
                }
            }
        }

        // [0x0868..0x08a0] 若成功找到更低地址目标块, 原子追加到重定位队列 u8
        if (newPayload != oldPayload)
        {
            uint relocIdx;
            InterlockedAdd(g_NumRelocs, 1u, relocIdx); // [0x0880] ds_add_rtn_u32
            g_RelocationQueue[relocIdx] = uint2(oldPayload, newPayload); // [0x088c..0x0894]
        }
    }
    AllMemoryBarrierWithGroupSync(); // [0x08d4..0x08dc]

    // ------------------------------------------------------------------------
    // Stage 4 [0x08e0..0x0a50]: 将 LDS 中最终切分后的所有空闲块 Footer/Header 同步回 VRAM
    // ------------------------------------------------------------------------
    // 4A [0x08e0..0x0950]: 写回所有空闲块最终 Footer Tag (整块吸收者 bit31==1, 亦恰好与已分配 Footer 一致!)
    for (uint i = tid; i < g_NumFree; i += 128u)
    {
        g_HeapBuffer.Store(g_FreeFooter[i], g_FreeTag[i]); // [0x093c]
    }
    // 4B [0x0954..0x09c0]: 对称刷新所有已分配块 Header Tag
    for (uint i = tid; i < g_NumUsed; i += 128u)
    {
        g_HeapBuffer.Store(g_UsedHeader[i], g_UsedTag[i]); // [0x09a8]
    }
    AllMemoryBarrierWithGroupSync(); // [0x09c4..0x09cc]

    // 4C [0x09d0..0x0a50]: 根据最终剩余空闲块 Footer 反推新空闲块 Header 并一次性落盘 (零并发冲突!)
    for (uint i = tid; i < g_NumFree; i += 128u)
    {
        uint fOff = g_FreeFooter[i];
        uint tag  = g_HeapBuffer.Load(fOff); // [0x0a1c]
        uint hOff = fOff - hdrSize - ((tag & 0x00FFFFFFu) << alignShift); // [0x0a24..0x0a38]
        g_HeapBuffer.Store(hOff, tag);       // [0x0a3c]
    }

    // ------------------------------------------------------------------------
    // Stage 5 [0x0a54..0x0a90]: Thread 0 输出 RelocateAllocations 的间接派发参数 u9
    // ------------------------------------------------------------------------
    if (tid == 0u)
    {
        g_DispatchIndirectArgs[0] = uint3(g_NumRelocs, 1u, 1u); // [0x0a88]
    }
}
```

### 4.3 RDNA2 指令级黑科技剖析
- **双 Wave64 对向协作链表扫描 + `v_mbcnt` 流紧缩（`0118..05c0`）**：单线程组 128 线程天然拆分为 2 个无交叉 Wave64（Wave 0 扫空闲、Wave 1 扫占用）同时执行；每 64 个块利用 `v_readfirstlane_b32` 令 64 个 Lane 共享标量读并逐 Lane 剥离，再以 `s_bcnt1_i32_b64` + `v_mbcnt_lo/hi_u32_b32` 在零原子争抢下批量压入 LDS。
- **LDS 原子 CAS + 延迟单次头写回（`078c`, `093c`, `0a3c`）**：把所有竞争热点完全转移到片上 LDS `ds_cmpst_rtn_b32`（延迟仅数周期，带宽远高于全局 L2 原子），且切分期间**绝不修改剩余空闲块 Header**，直到 Stage 4 屏障后才从最终 Footer 反推精确剩余 Header 位置写回一次，彻底根除了“多核同时切分同一空闲块导致新 Header 被后续切分覆盖”的经典竞态。
- **无分支耗尽屏蔽（`070c..0718`）**：`v_not_b32` + `v_ashrrev_i32(..., 31)` 将 `bit31 == 0` 映射为 `0xFFFFFFFF`、`bit31 == 1` 映射为 `0`，一条 `v_and_b32` 即可把被整块吸收的空闲块容量清零，同时其低 24 位仍保留原始整块大小供 Stage 4A 直接写回 Footer！

---

## 5. 着色器 4：`CS_DefragHeap_Defrag`（307 insns，100% 逐条还原）

### 5.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_Defrag_8607a609_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x05a4` (1448B) | 307 insns | 9 VGPR / 61 SGPR | `DispatchIndirect(u9)`, `[numthreads(64, 1, 1)]` (单 Wave64，**无 `s_barrier`**，直接依靠单 Wave `exec` 分叉与重聚隐式同步！)
- **绑定表（Root Table `slot=1`, `s[4:5]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u11` (`stride=4`) — `g_FreeBlockFooterList`
  - `offset 0x20` (`tbl_off=0x008`): `uav u12` (`stride=4`) — `g_UsedBlockHeaderList`
  - `offset 0x40` (`tbl_off=0x010`): `uav u6`  (`stride=1`) — `g_HeapBuffer`
  - `offset 0x60` (`tbl_off=0x018`): `uav u7`  (`stride=1`) — `g_FreeBuckets`
  - `offset 0x80` (`tbl_off=0x020`): `uav u10` (`stride=1`) — `g_HandleTable`
  - `offset 0xa0` (`tbl_off=0x028`): `cbv b5`  (`stride=0`) — `DefragHeapParams`
- **LDS 内存布局（16 B）**：`LDS[0]` = `g_CopyBytes`，`LDS[4]` = `g_AlignShift`（写入但未读，属共用结构字段），`LDS[8]` = `g_DstPayload`，`LDS[12]` = `g_SrcPayload`。

### 5.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x05a4] vfx_triangleClip:CS_DefragHeap_Defrag
groupshared uint g_CopyBytes;  // LDS +0x00
groupshared uint g_AlignShift; // LDS +0x04
groupshared uint g_DstPayload; // LDS +0x08
groupshared uint g_SrcPayload; // LDS +0x0C

[numthreads(64, 1, 1)]
void CS_DefragHeap_Defrag(uint tid : SV_GroupIndex, uint3 groupID : SV_GroupID)
{
    // [0x001c..0x0024] 单 Wave64 隐式屏障: 仅 Lane 0 执行 L_00b0..L_05a0, 完成后跳回 L_0028 恢复全部 64 Lane!
    if (tid == 0u)
    {
        // [0x00b0..0x0108] 加载 CBV 与空闲块计数
        uint alignShift   = AlignmentShift & 31u;
        uint hfUnits      = HeaderFooterSizeUnits;
        uint hdrSize      = HeaderSizeBytes;
        uint heapStart    = HeapStartOffset;
        uint maxCand      = MaxCandidates;
        uint numBuckets   = NumFreeBuckets;
        uint partSize     = PartitionSizeBytes;

        g_CopyBytes  = 0u;             // [0x00e8] ds_write2_b32 offset0:0
        g_AlignShift = AlignmentShift; // [0x00e8] ds_write2_b32 offset1:1
        // 注 [ISA 审计发现]: 此处未显式初始化 g_DstPayload = 0xFFFFFFFFu; 若 numFree==0 或未找到空位,
        // L_04d4 会读取 LDS[8]; 拷贝阶段仍受 g_CopyBytes == 0 保护不发生越界写.

        uint numFree = g_FreeBlockFooterList[maxCand]; // [0x00f4] s37
        if (numFree != 0u) // [0x0104..0x0108]
        {
            uint  usedHeader = g_UsedBlockHeaderList[groupID.x]; // [0x0154] s7
            uint2 usedInfo   = g_HeapBuffer.Load2(usedHeader);   // [0x0198] s12=Tag, s11=HandleByteOffset
            uint  allocUnits = usedInfo.x & 0x00FFFFFFu;         // [0x01ac] s60
            uint  allocBytes = allocUnits << alignShift;         // [0x01b0] s12
            uint  needed     = allocUnits + hfUnits;             // [0x01b4] s8
            uint  newPayload = 0xFFFFFFFFu;
            bool  found      = false;

            // [0x01c0..0x0378] L_01c0: 遍历候选空闲块列表, 用全局 VRAM CAS 争抢空间
            for (uint i = 0u; i < numFree; i++)
            {
                uint freeFooter = g_FreeBlockFooterList[i]; // [0x01c4] s44
                if (freeFooter >= usedHeader) break;        // [0x01d4..0x01d8] 只向低地址紧缩

                // [0x01f8..0x0260] L_01f8: 全局 VRAM buffer_atomic_cmpswap (glc) 循环
                bool casOk = false;
                uint oldFreeUnits = 0u, nextGenRaw = 0u;
                while (true)
                {
                    uint freeTag = g_HeapBuffer.Load(freeFooter); // [0x01f8] s45
                    oldFreeUnits = freeTag & 0x00FFFFFFu;         // [0x0208] s34
                    if (oldFreeUnits < needed) break;             // [0x0210..0x0214] -> L_0380

                    nextGenRaw   = (freeTag & 0x7F000000u) + 0x01000000u;     // [0x0220] s34
                    uint remU    = (freeTag - needed) & 0x00FFFFFFu;          // [0x021c..0x0228] s35
                    uint desired = (nextGenRaw & 0x7F000000u) | remU;         // [0x022c..0x0234]

                    uint prev;
                    g_HeapBuffer.InterlockedCompareExchange(freeFooter, freeTag, desired, prev); // [0x0244]
                    if (prev == freeTag) { casOk = true; break; } // [0x0250]
                }

                if (casOk) // [0x0284..0x02c4] CAS 成功: 从该空闲块低端切出新块
                {
                    uint remUnits  = oldFreeUnits - needed;
                    uint newFooter = freeFooter - (remUnits << alignShift) - 2u * hdrSize; // [0x0288..0x02a4]
                    newPayload     = newFooter - allocBytes;                               // [0x02a8] v1
                    uint newHeader = newPayload - hdrSize;                                 // [0x02b8] v5
                    uint newTag    = 0x80000000u | nextGenRaw | allocUnits;                // [0x028c..0x0298]

                    g_HeapBuffer.Store2(newFooter, uint2(newTag, 0xF0070000u));            // [0x02ac]
                    g_HeapBuffer.Store2(newHeader, uint2(newTag, usedInfo.y));             // [0x02bc] 直接继承句柄!

                    // [0x02d4..0x0344] 将切分后剩余空闲块头位置登记到对应 FreeBucket
                    uint remHeader = newPayload + allocBytes + hdrSize;                    // [0x02e0]
                    uint bucket    = (remHeader - heapStart) / partSize;                   // [0x02e8..0x031c]
                    if (bucket < numBuckets)
                        g_FreeBuckets.InterlockedMin(bucket * 4u, remHeader);              // [0x0334]
                    found = true;
                    break;
                }
            }

            if (found) // [0x03d4..0x04d0] 释放旧块 + 更新句柄表 + 广播拷贝参数到 LDS
            {
                // [0x03e8..0x0480] 清除旧块 Header 与 Footer 的 bit31 (s_brev_b32 s22, -2 -> 0x7FFFFFFF)
                uint clrMask = 0x7FFFFFFFu;
                uint hTag = g_HeapBuffer.Load(usedHeader) & clrMask;
                g_HeapBuffer.Store(usedHeader, hTag);                                      // [0x0408]
                uint hTagReload = g_HeapBuffer.Load(usedHeader);                           // [0x0410]
                uint oldPayload = usedHeader + hdrSize;                                    // [0x0428] s8
                uint oldFooter  = oldPayload + ((hTagReload & 0x00FFFFFFu) << alignShift); // [0x042c..0x0434] s15
                uint fTag = g_HeapBuffer.Load(oldFooter) & clrMask;
                g_HeapBuffer.Store(oldFooter, fTag);                                       // [0x0478]

                // [0x0430..0x0494] 登记旧块所在脏桶
                uint oldBucket = (usedHeader - heapStart) / partSize;
                if (oldBucket < numBuckets)
                    g_FreeBuckets.InterlockedMin(oldBucket * 4u, usedHeader);              // [0x0494]

                // [0x04a8..0x04c8] 写入拷贝参数到 LDS 并立即更新间接句柄表 u10
                g_DstPayload = newPayload; // [0x04b4] LDS[8]
                g_SrcPayload = oldPayload; // [0x04b4] LDS[12]
                g_CopyBytes  = allocBytes; // [0x04bc] LDS[0]
                g_HandleTable.Store(usedInfo.y, newPayload); // [0x04c8]
            }
        }

        // [0x04d4..0x05a0] L_04d4: 复用共享尾函数 NotifyNextBlockFreeBucket (与 RelocateAllocations 0260..02dc 同源)
        uint dstPay = g_DstPayload;
        if (dstPay != 0xFFFFFFFFu)
        {
            uint dstTag  = g_HeapBuffer.Load(dstPay - hdrSize);
            uint nextHdr = dstPay + hdrSize + ((dstTag & 0x00FFFFFFu) << alignShift);
            uint bkt     = (nextHdr - heapStart) / partSize;
            if (bkt < numBuckets)
                g_FreeBuckets.InterlockedMin(bkt * 4u, nextHdr); // [0x0598]
        }
    } // -> 跳转回 L_0028 恢复全部 64 Lane

    // ------------------------------------------------------------------------
    // [0x0028..0x00ac] & [0x0388..0x03c8] 全部 64 Lane 并行 16B 向量化搬运载荷 (每轮 1 KB)
    // ------------------------------------------------------------------------
    uint dstBase = g_DstPayload; // [0x0034]
    if (dstBase == 0xFFFFFFFFu) return; // [0x0040..0x0044]
    uint totalBytes = g_CopyBytes;      // [0x0048]
    uint srcBase    = g_SrcPayload;     // [0x0068]
    for (uint off = tid * 16u; off < totalBytes; off += 1024u) // [0x0050..0x0098], [0x0390..0x03c4]
    {
        uint4 data = g_HeapBuffer.Load4(srcBase + off); // [0x0080, 0x03a4] buffer_load_dwordx4
        g_HeapBuffer.Store4(dstBase + off, data);       // [0x008c, 0x03b0] buffer_store_dwordx4
    }
}
```

### 5.3 RDNA2 指令级黑科技剖析
- **`s_brev_b32 s22, -2` 零成本常量合成（`03f0`）**：`-2` (`0xFFFFFFFE`) 为 RDNA2 内联整数常量，位反转后恰为 `0x7FFFFFFF`，把原本需要 8 字节的 32-bit 立即数指令压缩为 4 字节单周期 SALU 指令。
- **单 Wave64 零屏障同步（`0018..0028`）**：因为 `[numthreads(64,1,1)]` 恰好占满 1 个 Wave64，编译器彻底省略了 `s_barrier`，直接用 `v_cmpx_eq_u32 0, v0` 将其余 63 Lane 屏蔽在 `L_0028` 之前，等 Lane 0 跑完 `L_00b0..L_05a0` 跳回 `L_0028` 后 `s_mov_b64 exec, s[28:29]` 立即全速展开 1024B/轮的 `dwordx4` 拷贝。
- **编译器循环首轮剥离（Loop Peeling，`0060..00ac` + `0390..03c4`）**：首个 1 KB（覆盖绝大多数小几何块）直接在直线代码中完成，仅当 `totalBytes > 1024` 才跳入主拷贝循环 `L_0390`。

---

## 6. 着色器 5：`CS_DefragHeap_RelocateAllocations`（153 insns，100% 逐条还原）

### 6.1 元信息与资源绑定
- **文件**：`vfx_triangleClip_CS_DefragHeap_RelocateAllocations_8e9fa4c4_Wrapped.asm`
- **规格**：CS | Wave64 | `0x0000..0x02e0` (740B) | 153 insns | 9 VGPR / 32 SGPR | `DispatchIndirect(u9)`, `[numthreads(64, 1, 1)]` (单 Wave64，同样零 `s_barrier`)
- **绑定表（Root Table `slot=1`, `s[18:19]` = `{s5, 0}`）**：
  - `offset 0x00` (`tbl_off=0x000`): `uav u6`  (`stride=1`) — `g_HeapBuffer`
  - `offset 0x20` (`tbl_off=0x008`): `uav u7`  (`stride=1`) — `g_FreeBuckets`
  - `offset 0x40` (`tbl_off=0x010`): `uav u10` (`stride=1`) — `g_HandleTable`
  - `offset 0x60` (`tbl_off=0x018`): `uav u8`  (`stride=8`) — `g_RelocationQueue`
  - `offset 0x80` (`tbl_off=0x020`): `cbv b5`  (`stride=0`) — `DefragHeapParams`
- **LDS 布局（16 B）**：`LDS[0]` = `g_DstPayload`，`LDS[4]` = `g_SrcPayload`，`LDS[8]` = `g_AlignShift`（未读），`LDS[12]` = `g_CopyBytes`。

### 6.2 带精确 PC 溯源的完整 HLSL 伪代码

```hlsl
// [0x0000..0x02e0] vfx_triangleClip:CS_DefragHeap_RelocateAllocations
groupshared uint g_DstPayload; // LDS +0x00
groupshared uint g_SrcPayload; // LDS +0x04
groupshared uint g_AlignShift; // LDS +0x08
groupshared uint g_CopyBytes;  // LDS +0x0C

[numthreads(64, 1, 1)]
void CS_DefragHeap_RelocateAllocations(uint tid : SV_GroupIndex, uint3 groupID : SV_GroupID)
{
    if (tid == 0u) // [0x0018..0x0020] -> L_00a8..L_02dc
    {
        // [0x00a8..0x0114] 读取重定位对 (oldPayload, newPayload) 与 CBV 参数
        uint2 reloc      = g_RelocationQueue[groupID.x]; // [0x00c4..0x00cc] s24=oldPayload, s18=newPayload
        uint  oldPayload = reloc.x;
        uint  newPayload = reloc.y;
        uint  alignShift = AlignmentShift & 31u;         // [0x00d4..0x00f0] s31
        uint  hdrSize    = HeaderSizeBytes;              // [0x00dc] s16
        uint  heapStart  = HeapStartOffset;              // [0x00dc] s17
        uint  numBuckets = NumFreeBuckets;               // [0x00e4] s14
        uint  partSize   = PartitionSizeBytes;           // [0x00e4] s15
        uint  clrMask    = 0x7FFFFFFFu;                  // [0x00bc] s_brev_b32 s26, -2

        // [0x0114..0x0204] 1) 释放旧块: 清除旧 Header 与旧 Footer 的 bit31, 并登记旧块脏桶
        uint oldHeader = oldPayload - hdrSize;                                   // [0x0114] s22
        uint hTag      = g_HeapBuffer.Load(oldHeader) & clrMask;
        g_HeapBuffer.Store(oldHeader, hTag);                                     // [0x0138]
        uint hTag2     = g_HeapBuffer.Load(oldHeader);                           // [0x0140]
        uint oldFooter = oldPayload + ((hTag2 & 0x00FFFFFFu) << alignShift);     // [0x0150..0x0160] s25
        uint fTag      = g_HeapBuffer.Load(oldFooter) & clrMask;
        g_HeapBuffer.Store(oldFooter, fTag);                                     // [0x01e4]

        g_DstPayload = newPayload;     // [0x01ec] LDS[0]
        g_SrcPayload = oldPayload;     // [0x01d8] LDS[4]
        g_AlignShift = AlignmentShift; // [0x01d8] LDS[8]

        uint oldBucket = (oldHeader - heapStart) / partSize;                     // [0x0188..0x01d4]
        if (oldBucket < numBuckets)
            g_FreeBuckets.InterlockedMin(oldBucket * 4u, oldHeader);             // [0x0204]

        // [0x020c..0x0264] 2) 转移句柄所有权: 旧 Header[+4] -> u10[handle] & 新 Header[+4] (覆盖 0x010CA7E0!)
        uint2 oldHeaderDW2     = g_HeapBuffer.Load2(oldHeader);                  // [0x020c] s19=Tag, s22=HandleByteOffset
        uint  handleByteOffset = oldHeaderDW2.y;
        uint  newHeader        = newPayload - hdrSize;                           // [0x0244] s8
        g_HandleTable.Store(handleByteOffset, newPayload);                       // [0x0230] u10
        g_HeapBuffer.Store(newHeader + 4u, handleByteOffset);                    // [0x024c] 替换 0x010CA7E0
        g_CopyBytes = (oldHeaderDW2.x & 0x00FFFFFFu) << alignShift;              // [0x0248..0x0264] LDS[12]

        // [0x0260..0x02dc] 3) 读取新块实际 Tag (可能因吞并 <3 单位碎片而比旧块更大!) 并登记紧邻下一块的脏桶
        if (newPayload != 0xFFFFFFFFu)
        {
            uint dstTag  = g_HeapBuffer.Load(newHeader);                         // [0x0270]
            uint nextHdr = newPayload + hdrSize + ((dstTag & 0x00FFFFFFu) << alignShift); // [0x0280..0x028c]
            uint bkt     = (nextHdr - heapStart) / partSize;                     // [0x0290..0x02c0]
            if (bkt < numBuckets)
                g_FreeBuckets.InterlockedMin(bkt * 4u, nextHdr);                 // [0x02d4]
        }
    } // -> 跳回 L_0028 恢复全部 64 Lane

    // ------------------------------------------------------------------------
    // [0x0028..0x00a0] 全部 64 Lane 并行 16B 向量化搬运载荷 (stride = 1024B)
    // ------------------------------------------------------------------------
    uint totalBytes = g_CopyBytes;  // [0x0038]
    uint dstBase    = g_DstPayload; // [0x0054]
    uint srcBase    = g_SrcPayload; // [0x0054]
    for (uint off = tid * 16u; off < totalBytes; off += 1024u) // [0x0034..0x009c]
    {
        uint4 data = g_HeapBuffer.Load4(srcBase + off); // [0x0080]
        g_HeapBuffer.Store4(dstBase + off, data);       // [0x008c]
    }
}
```

### 6.3 RDNA2 指令级黑科技剖析
- **隐藏延迟的指令交错（`0158..01e4`）**：Lane 0 在等待 `oldFooter` 访存（`0168`）返回期间，完全重叠执行牛顿倒数修正（`015c..017c`）、`u7`/`u10` 描述符表加载（`0174..0180`）以及 `oldBucket` 除法（`0188..0194`），把单线程控制流延迟压缩到极致。
- **吞并尺寸感知（`0270..028c`）**：搬运载荷字节数 `g_CopyBytes` 使用的是**旧块大小** `oldHeaderDW2.x`（不拷贝多余的吞并填充字节），而计算紧邻后继块地址 `nextHdr` 时则重新读取**新块大小** `g_HeapBuffer.Load(newHeader)`，完美兼容 `ComputeRelocations` 的 `< 3` 单位反碎片整块吸收机制。

---

# Part II：RDNA2 Scalarized vs Vectorized 双路径 V-Buffer 投射贴花解析（着色器 6 & 7）

## 7. 同源双变体 Python 结构 Diff 与 RDNA2 微架构深度对比

目标着色器对：
- **着色器 6（Scalarized）**：`vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Scalarized_466256e5_Wrapped` — 2,529 insns，代码 `0x0000..0x333c` (13,120B)，**72 VGPR / 96 SGPR**
- **着色器 7（Vectorized）**：`vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Vectorized_466256e5_Wrapped` — 2,540 insns，代码 `0x0000..0x335c` (13,152B)，**117 VGPR / 84 SGPR**

二者拥有完全相同的 Shader Hash (`466256e5`)、完全一致的 23 项资源绑定表与完全一致的着色数学，仅由编译宏 `SCALARIZED` 控制核心贴花循环是否做 Wave 统一标量化。

### 7.1 核心指令类别 Diff 统计与 RDNA2 占用率影响

| 指标 / 指令类别 | Scalarized (`S`) | Vectorized (`V`) | 差值 (`V - S`) | 微架构含义 |
|---|---:|---:|---:|---|
| 总指令数 | 2,529 | 2,540 | +11 | 总体代码体积几乎持平（13,120B vs 13,152B） |
| 峰值 VGPR 占用 | `v71` (**72** VGPR) | `v116` (**117** -> 对齐 120) | **+45 VGPR** | RDNA2 每 SIMD32 共 512 Wave64-VGPR：**7 Waves vs 4 Waves (+75% Occupancy!)** |
| 峰值 SGPR 占用 | `s95` (96 SGPR) | `s83` (84 SGPR) | -12 SGPR | RDNA2 每 Wave 独立 106 SGPR，不限制 Occupancy |
| `s_buffer_load_dword[x2/x4/x8]` (SMEM K-Cache) | **36** (16/5/13/2) | **9** (2/4/2/1) | **-27** | `S` 将所有 `DecalReceiver`/`DecalInstance`/`DecalMaterial` 读迁入 16KB L0 标量常量缓存（K-Cache） |
| `buffer_load_dword[x2/x3/x4]` (VMEM) | **47** (32/5/7/3) | **77** (49/9/13/6) | **+30** | `V` 退回每 Lane 向量访存，带宽与 L0 向量缓存（V-Cache）压力激增 |
| `s_andn2_wrexec_b64` (1-DW Waterfall) | **37** | **51** | **+14** | `V` 为全部 6 张贴花纹理（含 `sample` / `sample_l` 双支）包裹 14 处额外 Waterfall Loop |
| `v_cmp_eq_u64` + `s_xor_b64 exec` (8-DW Waterfall) | **16** + **4** | **0** + **0** | **-16 / -4** | `S` 因 Mask 1 分支 PHI 将 256-bit `T#` 溢出到 `v[57:64]` 触发的编译器 8-DW Waterfall 现象（详见 7.3 节） |
| `v_readfirstlane_b32` | **83** | **52** | -31 | `S` 多出的 32 次恰来自 4 处 8-DW `T#` Waterfall（$4 \times 8 = 32$）与 4 次 Tile Bitmask 标量化 |
| SALU 位操作 (`s_add`/`s_lshr`/`s_lshl`/`s_and`) | 79 | 5 | **-74** | `S` 将所有结构体偏移、半精度解包、图集行列移位和 `s_ff1` 循环全部卸载到空闲的 SALU |
| `v_ffbl_b32` / `v_xor_b32` vs `s_ff1_i32_b32` / `s_xor_b32` | SALU 标量 | VALU 向量 | — | `S` 标量遍历 128-bit 贴花位图；`V` 每 Lane 独立遍历自身贴花位图 |

### 7.2 逐块结构 Diff 映射总表

| 阶段 | Scalarized PC 范围 | Vectorized PC 范围 | 结构关系 | 分歧核心 |
|---|---|---|---|---|
| 1. 双端 Tile 队列出队 & 8x8 Quad 坐标解包 | `0x0000..0x016c` | `0x0000..0x0158` | **关键分歧 #1** | `S` 读队列前端 `TileQueue[TGID.x]` 并 `v_readfirstlane` 标量化 4x32-bit Tile Bitmask；`V` 读队列尾端 `TileQueue[totalTiles - 1 - TGID.x]`，Bitmask 保留在 `v113..v116` |
| 2. V-Buffer + 深度重建 + Receiver/Layer 解包 | `0x0170..0x0370` | `0x015c..0x0368` | 基本同构（指令调度微调） | 完全一致的 V-Buffer 位解包、8-bit 八面体法线、线性深度与视空间位置重建 |
| 3. Bindless 索引/顶点拉取与重心插值 | `0x0374..0x18a4` | `0x036c..0x1894` | **完全同构（1,160+ insns）** | 均含压缩 Meshlet 索引与 24:24:16 量化顶点解码，所有 bindless `V#` 使用 `s_andn2_wrexec_b64` Waterfall |
| 4. G-Buffer Albedo 解码与材质 ID 分类 | `0x18a8..0x1a10` | `0x1898..0x1a00` | **完全同构** | sRGB->Linear 精确曲线 + MaterialID 位掩码分类 |
| 5. Receiver 元数据读取 & 128-bit 贴花主循环 | **`0x1a18..0x2c78`** | **`0x1a08..0x2ca4`** | **核心分歧 #2（~800 insns）** | `S`: `v_readlane` 提拔三元组 + `s_ff1` 标量循环 + SMEM `s_buffer_load` + 4/6 纹理直采 + 2/6 Mask 意外 8-DW `T#` Waterfall；`V`: `v_ffbl` 向量循环 + VMEM `buffer_load` + 6/6 纹理全 1-DW `s_andn2_wrexec_b64` Waterfall |
| 6. 法线归一化、部分最短弧四元数旋转、Toksvig 与 6-RT G-Buffer 合成 | `0x2c7c..0x333c` | `0x2ca8..0x335c` | **完全同构** | 共享全部四元数 RNM、12-bit 八面体往返、Toksvig AA、双开方 F0 编码与 6 张 UAV 写回 |

### 7.3 RDNA2 双路径黑科技剖析（6 大核心机制）

#### 机制 1：单缓冲双端 8x8 Tile 分类队列（Zero-Waste Dual-Ended Work Queue）
前置 Tile 分类 Pass 将每个屏幕 8x8 Tile 判定为 **Receiver-Uniform（全 64 像素属于同一物体/槽位/层）** 或 **Divergent（跨边缘/多物体）**，写入同一张 `TileQueue` (`u26`) 与 `TileDecalBitmask` (`u29`) 的两端：
- **`Scalarized` (`0014..0030`)**：`idx = WorkGroupID.x`（从队头 `0, 1, 2, ...` 向后取）；
- **`Vectorized` (`0014..0050`)**：`s_not_b32 s5, s8`（即 `~TGID.x = -1 - TGID.x`）+ `s_mul_i32 s2, NumTilesY, NumTilesX` + `s_add_i32 s5, s2, s5` $\Rightarrow$ `idx = totalTiles - 1 - WorkGroupID.x`（从队尾逆向取）！
无需分配两套 Tile 缓冲，显存占用零膨胀，且保证 85%+ 屏幕内部平滑区域进入高占用率的 `Scalarized` 路径。

#### 机制 2：Compute Shader WQM + 2x2 Quad 排布 + `WaveActiveAllEqual` 导数守卫
- **入口强制开启 Whole Quad Mode (`0004..0008`)**：`s_mov_b64 s[50:51], exec; s_wqm_b64 exec, exec`，直到最终 `image_store` 前（`3198` / `31d4`）才通过 `s_and_saveexec_b64 s[0:1], s[50:51]` 屏蔽辅助像素写回。
- **2x2 Quad 莫顿重排 (`0044..0094`)**：将 1D `SV_GroupIndex` (`0..63`) 映射为 8x8 Tile 内的 2x2 像素 Quad：
  `localX = (tid & 1) | ((tid >> 1) & 6)`，`localY = ((tid >> 1) & 1) | ((tid >> 3) & ~1)`。
  使连续 4 个 Lane `[4q..4q+3]` 严格对应 `(0,0),(1,0),(0,1),(1,1)` 像素块，从而在 Compute Shader 中直接通过 `ds_swizzle_b32 offset:swizzle(QUAD_PERM, ...)` 计算 `ddx_coarse`/`ddy_coarse` 并合法发射带隐式 Mipmap 导数的 `image_sample`！
- **动态导数合法性检测 (`1c80..1cc4` S / `1c18..1c60` V)**：进入贴花循环前记录有效非辅助 Lane 总数 `s62 = popcount(origExec & exec)`；循环每轮广播首个有效 Lane 的 `decalBitIdx` 并统计匹配 Lane 数 `s0 = popcount((decalBitIdx == firstLaneDecal) & origExec & exec)`：
  - 若 `s0 == s62`（全 Wave 同贴花，Quad 导数完全连续）$\Rightarrow$ 走 `image_sample`（硬件隐式各向异性/三线性 Mip 选择）；
  - 若 `s0 != s62`（Wave 内发生贴花发散或边界裁剪）$\Rightarrow$ 切至 `image_sample_l` 并以显式 `lod = 0.0`（或 `-1.0`）采样，彻底避免跨贴花 UV 跳变导致 Mipmap 崩坏成最高模糊级！

#### 机制 3：SMEM K-Cache 标量化替换 VMEM（`Scalarized` 核心加速路径）
在 `Scalarized` `1a18..1a80`，Shader 通过 3 次 `v_readlane_b32` 从首个有效像素提取 Wave 统一三元组：
- `s63 = decalReceiverGroupIdx`（计算 `s30 = s63 * 0x5c0`）
- `s27 = receiverSlotIdx`（计算槽位位图偏移 `s28 = (s27 << 4) + 0x1c0`）
- `s9  = layerType`（计算层参数基址 `s71 = s9 * 92`）

随后所有 `DecalReceiver` (`t252`)、`DecalInstance` (`t256`, `s76 = globalDecalIdx * 0x1a4`) 与 `DecalMaterial` (`t254`, `s19 = matID << 5`) 读取全部编译为 **`s_buffer_load_dword / x2 / x4 / x8`**，直接命中 16 KB 标量 L0 常量缓存（K-Cache），并且所有 `half2` 偏移解包、图集行列移位都在 SALU 上并行完成，把 30 条昂贵的 `buffer_load` VMEM 与 45 个 VGPR 彻底消除。

#### 机制 4：两种 RDNA2 Waterfall Loop 形态与 `Scalarized` 的 256-bit `T#` PHI 溢出实证
对比两份汇编可以精准观察到 RDNA2 上**两种完全不同的 Waterfall Loop 代码形态**：

1. **标准 1-DWORD Bindless 索引 Waterfall（`s_andn2_wrexec_b64` 形态）**—— 见于两变体所有 V-Buffer 几何拉取（`03c8..1888`）以及 **`Vectorized` 全部 6 张贴花纹理采样**（`2070..2b00`）：
   ```asm
   ; 以 Vectorized Albedo 采样 [0x2060..0x20a4] 为例 (s[52:53]保存原exec, s[54:55]维护剩余未处理Lane)
   L_2070:
     v_readfirstlane_b32 s36, v38               ; 取当前首个活跃 Lane 的 bindless 索引 (texIdx << 5)
     v_cmpx_eq_u32_e32   s36, v38               ; 仅保留拥有相同纹理索引的 Lane 写入 EXEC
     s_load_dwordx8      s[36:43], s[6:7], s36  ; 从全局 Bindless Heap 加载 256-bit T#
     s_waitcnt           lgkmcnt(0)
     image_sample_l      v[88:91], [v59,v79,v101], s[36:43], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
     s_andn2_wrexec_b64  s[54:55], s[54:55]     ; RDNA2 专属复合指令: rem = rem & ~EXEC; EXEC = rem!
     s_cbranch_execnz    L_2070                 ; 只要还有剩余不同纹理索引的 Lane, 继续剥离下一批
   ```
   `Vectorized` 之所以在每张贴花纹理处都保留轻量的 1-DWORD 索引 Waterfall，正是为了**容忍跨物体边缘的高发散 Tile**：同材质像素在同一次迭代中合并发射，最坏仅按 Wave 内**不同贴花纹理种类数**串行（而非按 64 像素串行），且无需把整个 256-bit `T#` 搬进 VGPR。

2. **`Scalarized` 中的意外 8-DWORD 256-bit `T#` Waterfall（`v_cmp_eq_u64` + `s_and_saveexec_b64` + `s_xor_b64 exec` 形态）**—— 见于 `Scalarized` 的 Mask 2（`2350..2438`）与 Mask 3（`2540..2628`）：
   - 在 `Scalarized` 中，Albedo（`2120`）、Mask 1（`2264`）、Roughness/Metallic（`2734`）、Normal（`27cc`）与 AO（`2ad0`）**全部消除了 Waterfall Loop**，直接 `s_load_dwordx8` + 单次 `image_sample(_l)`！
   - 唯独在 Mask 1 分支（`2200..22d8`）中，编译器在 `if (useDedicatedMaskTex)` 两条路径里都加载了 `s[8:15] = BindlessHeap[maskTexIdx]`，并在合流点 `L_22d8` 将 `s[8:15]` 通过一个 **8-VGPR PHI 节点拷贝进了 `v[57:64]`**（`22dc..22f8`）！
   - 这导致后端分歧分析误判该 256-bit `T#` 描述符具有向量发散性，因而在随后的 Mask 2 与 Mask 3 采样处生成了重型 256-bit 描述符比较 Waterfall：
     ```asm
     L_2350:
       v_readfirstlane_b32 s12..s19, v57..v64       ; 8 次跨通道读取 256-bit T#
       v_cmp_eq_u64_e32/e64 ..., s[12:19], v[57:64] ; 4 次 64-bit 向量相等比较
       s_and_b64           s[0:1], ...              ; 合并为全 256-bit 匹配掩码
       s_and_saveexec_b64  s[0:1], s[0:1]           ; 切入匹配子集并保存旧 EXEC 到 s[0:1]
       image_sample_l      v66, [v54,v65,v69], s[12:19], s[44:47] ...
       s_xor_b64           exec, exec, s[0:1]       ; 从旧 EXEC 中异或清除已完成 Lane
       s_cbranch_execnz    L_2350                   ; 实际上因为所有 Lane 描述符相同, 仅循环 1 次即退出!
     ```
   - 这一底层实证不仅直接展示了 RDNA2 `v_readfirstlane_b32` + `s_and_saveexec_b64` + `s_xor_b64` 经典 Waterfall 范式，也揭示了在 HLSL/PSSL 中避免在分支两侧重复绑定同一个 `Texture2D` 对象（而应提升至分支外或传递索引）对消除冗余 8-VGPR PHI 与 `v_cmp_eq_u64` 开销的真实工程价值！

#### 机制 5：内联立即数 128-bit `S#` 静态采样器合成（Zero-SMEM Sampler）
两变体所有贴花采样均未从 `s7` Sampler Heap 访存加载 `S#`，而是直接用 4 条 SALU 立即数指令（`s_movk_i32 s0, 0x92; s_mov_b32 s1, 0xc00000; s_mov_b32 s2, 0x14500000; s_mov_b32 s3, 0`）就地合成 128-bit RDNA2 `SQ_IMG_SAMP_WORD0..3`：
- `WORD0 = 0x00000092`：`CLAMP_X = CLAMP_Y = CLAMP_Z = 2`（`CLAMP_LAST_TEXEL` / Clamp-to-Edge），`MAX_ANISO = 0`；
- `WORD1 = 0x00C00000`：`MIN_LOD = 0.0`，`MAX_LOD = 12.0`（`0xC00 / 256`）；
- `WORD2 = 0x14500000`：`XY_MAG = 1 (LINEAR)`，`XY_MIN = 1 (LINEAR)`，`Z_FILTER = 0 (NONE)`，`MIP_FILTER = 1 (POINT)`，`ANISO_OVERRIDE = 1`；
- `WORD3 = 0x00000000`：透明黑边界色。

#### 机制 6：无切线 Cotangent Frame + 部分最短弧四元数法线贴合 + 极端精度 G-Buffer 编码
- **11:10:11 量化贴花中心**（`t249`）：用 1 个 `R32_UINT` 存每张贴花在 Receiver AABB 内的三维中心，配合球形 `distSq >= 1.0` 早剔除与 `distSq in [0.65, 1.0]` 平滑径向衰减（`slope = 1 / 0.35 = 2.857143`）。
- **双磨损阈值曲线**：`mask1` / `mask2` 均经 `saturate((saturate(m + s - 1)/s - lo) / (hi - lo))` 陡化，再由 `mask3` 经 5% 边缘窗（`0.95 * th` 与 `0.05 * th`）生成剥落/磨损遮罩。
- **部分最短弧四元数法线贴合（RNM Normal Conformance，`2cd0..2e50`）**：构造从 8-bit V-Buffer 几何法线旋转至 12-bit G-Buffer 精细法线的最短弧四元数 $q$，按贴花最小覆盖厚度权重 $t = \min(1 - \text{thickness})$ 对 $(0,0,0,1)$ 与 $q$ 做 NLERP 并旋转贴花法线，实现“薄漆/污渍贴合底层砖缝，厚泥/弹孔覆盖底层凹凸”。
- **Toksvig 粗糙度抗锯齿（`2e5c..30c8`）**：利用 2x2 Quad Swizzle 计算旋转后法线的屏幕梯度能量 $(|\partial_x N|^2 + |\partial_y N|^2) / (2\pi) \cdot (\text{scale} + 1)$，钳位 $\le 0.18$ 后取平方根累加至粗糙度。
- **双开方反射率编码（`301c..30d0`）**：`enc(F0) = sqrt(1 - sqrt(1 - F0))`，解码仅需 `a = e*e; F0 = a*(2 - a)`，把 8-bit UNORM 在 `[0.00, 0.08]` 电介质区间的有效量化阶数提升 3.5 倍！

---

## 8. 23 项完整资源绑定表与核心结构布局（着色器 6 & 7 共用）

### 8.1 Table 0（`s[4:5]` — 全局场景 / 几何 / 贴花资源表）

| 字节偏移 (`tbl_off`) | 寄存器 | 类型 / Stride / DW | 语义名称与已验证字段偏移 |
|---|---|---|---|
| `0x020` (`0x008`) | `srv t8` | Structured (`416B`, 4dw) | `g_ObjectMaterialTable`：`+0x164 (356)` = `uint baseColorLutIdx`（索引 `t138`） |
| `0x180` (`0x060`) | `srv t138` | Structured (`60B`, 4dw) | `g_UnderlyingSurfaceColorLUT`：`+0x00` = `float3 referenceColor`（取倒数参与 BT.709 亮度调制） |
| `0x220` (`0x088`) | `srv t256` | Structured (`420B = 0x1a4`, 4dw) | `g_DecalInstanceBuffer`：见下方 `DecalInstance` 完整结构体 |
| `0x2e0` (`0x0b8`) | `srv t15` | Structured (`2048B`, 4dw) | `g_GlobalShadingParams`：`+0x134`=`u23Scale`, `+0x620`=`toksvigScale`, `+0x6c0`=`float2 f0MinMax` |
| `0x300` (`0x0c0`) | `srv t254` | Structured (`32B`, 4dw) | `g_DecalMaterialBuffer`：`[0]`=AlbedoIdx, `[4]`=NormalIdx, `[8]`=RoughMetalIdx, `[16]`=MaskAtlasIdx, `[20]`=AOIdx, `[24]`=AlbedoAtlasPack, `[28]`=MaskAtlasPack |
| `0x3c0` (`0x0f0`) | `srv t9` | Structured (`8B`, 4dw) | `g_ReceiverDecalGroupMap`：`+0x00` = `uint decalReceiverGroupIdx`（`0xFFFFFFFF` 剔除） |
| `0x500` (`0x140`) | `srv t252` | Structured (`1472B = 0x5c0`, 4dw) | `g_DecalReceiverBuffer`：`+0x80`=`BoundsMin`, `+0x90`=`BoundsExtent`, `+0xa0`=`DecalBaseIdx`, `+0xc0`=`float PerSlotNormalScale[64]`, `+0x1c0`=`uint4 PerSlotDecalMask[64]` |
| `0x560` (`0x158`) | `srv t7` | Structured (`48B`, 4dw) | `g_DrawInstanceTable`：`+0x1c` 高 16 位 = `ObjectMatIdx`，`+0x20` 低 16 位 = `ReceiverLookupIdx` |
| `0x760` (`0x1d8`) | `srv t249` | `Texture2D<uint>` (8dw) | `g_DecalPosQuantizedTex`：11:10:11 位打包贴花中心，坐标 `[int(posTexU), receiverGroupIdx]` |
| `0x940` (`0x250`) | `srv t70` | `Texture2D<float>` (8dw) | `g_SceneDepthTex`：硬件深度缓冲，用于重建视空间像素位置 |
| `0xd80` (`0x360`) | `uav u10` | Structured (`12B`, 4dw) | `g_DrawMeshInfoBuffer`：`+0x00`=`idxBufBindless`（`<0`为压缩Meshlet），`+0x04`=`vtxBufBindless`，`+0x08`=`flags`（含 `ReceiverSlotIdx` 与 `LayerType`） |

### 8.2 Table 1（`s[48:49]` in S / `s[56:57]` in V — Pass 视图 / Tile / G-Buffer 表）

| 字节偏移 (`tbl_off`) | 寄存器 | 类型 / Stride / DW | 语义名称与已验证字段偏移 |
|---|---|---|---|
| `0x040` (`0x010`) | `srv t18` | Structured (`288B`, 4dw) | `g_CameraViewParams`：`+0x08`=`projZScale`, `+0x0c`=`projZBias`, `+0x10..0x33`=`InvViewProjRayXYZ`, `+0x44`=`depthRes`, `+0x4c`=`invScreenRes` |
| `0x060` (`0x018`) | `srv t145` | `Texture2D<uint4>` (8dw) | `g_VBufferTex`：`x[18:0]`=PrimID，`y[15:0]-1`=DrawMeshIdx，`y[31:16]`=InstanceID，`z/w[23:0]`=24b 重心，`z/w[31:24]`=8b 八面体法线 |
| `0x080` (`0x020`) | `uav u29` | Structured (`16B`, 4dw) | `g_TileDecalBitmask`：每 8x8 Tile 的 128-bit 贴花可见性位图 (`uint4`) |
| `0x0a0` (`0x028`) | `uav u26` | Structured (`4B`, 4dw) | `g_TileQueue`：双端 Tile 坐标队列 `(tileY << 16) \| tileX`（`-1` 退出） |
| `0x0c0` (`0x030`) | `uav u24` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_Normal_Trans`：`.rgb = lerp(old, N*0.5+0.5, alphaN)`，`.a *= (1 - alphaN)` |
| `0x0e0` (`0x038`) | `uav u22` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_SpecularF0`：`.rgb = lerp(old, encF0, alphaAlbedo)`，双开方 F0 编码 |
| `0x100` (`0x040`) | `uav u23` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_SignedDetail`：`.r` 有符号二次曲线 `2.879521*\|x\|*x` 按 `(1 - cavityAtten)` 衰减 |
| `0x120` (`0x048`) | `uav u25` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_AuxLayer`：`.rgba *= (1 - alphaRoughMetal)`（压制底层次表面/清漆/自发光） |
| `0x140` (`0x050`) | `uav u21` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_Smooth_OctN`：读 `.gba` 24-bit(12+12) 八面体基底法线；写 `.r = lerp(old, Smoothness, alphaRoughMetal)` |
| `0x160` (`0x058`) | `uav u20` | `RWTexture2D<float4>` (8dw) | `g_GBuffer_Albedo_MatID`：`.rgb` sRGB Diffuse Albedo (`(1-metallic)*albedo`)，保留 `.a` MaterialID |
| `0x1a0` (`0x068`) | `cbv b31` | CBV (`stride=0`, 4dw) | `g_ResolveCB`：`[0]`=ScreenW, `[4]`=ScreenH, `[8]`=TilesX, `[12]`=TilesY, `[16]`=SlotMask, `[20]`=LayerMask |

### 8.3 `DecalInstance` (420 B = `0x1a4`) 与 `DecalLayerParams` (92 B = `0x5c`) 结构体还原

```hlsl
struct DecalLayerParams // 92 bytes (0x5c), 位于 DecalInstance + 0x90 + LayerType * 92
{
    uint   MaterialTypeID;    // +0x00 (base+0x90): 索引 g_DecalMaterialBuffer (t254)
    uint   LayerFlags;        // +0x04 (base+0x94): bit0==0 采样独立 Mask1 贴图; bit0==1 复用 Albedo.a
    uint   AtlasTileIndices;  // +0x08 (base+0x98): byte0=AlbedoTile, byte1=Mask1Tile, byte2=Mask2Tile, byte3=Mask3Tile
    uint   _Pad0;             // +0x0c
    // +0x10..+0x1f (base+0xa0..0xaf): half8
    half2  AlbedoScaleRG;     // +0x10: 乘 1/255 后调制 Albedo.rg
    half   AlbedoScaleB;      // +0x14: 乘 1/255 后调制 Albedo.b
    half   OpacityScale;      // +0x16: 乘 AoScale 后作为 Albedo 透明度倍率
    half   RoughnessBias;     // +0x18: 加到 Roughness 贴图 .x 上 (clamp [0,1])
    half   MetallicBias;      // +0x1a: 加到 Metallic 贴图 .y 上 (clamp [0,1])
    uint   _Pad1;             // +0x1c
    // +0x20..+0x3f (base+0xb0..0xcf): half16
    half   Mask1Scale;        // +0x20
    half   Mask1Min;          // +0x22
    half   Mask1Max;          // +0x24
    half   Mask1AlphaMul;     // +0x26: 乘 Albedo.a
    half   Mask2Scale;        // +0x28
    half   Mask2Min;          // +0x2a
    half   Mask2Max;          // +0x2c
    half   Mask2Enable;       // +0x2e: != 0 时启用第二重遮罩 Mask2
    half   RadiusScale;       // +0x30: decalRadius = RadiusScale * BaseRadius
    half   _Pad2;             // +0x32
    half   WearThreshold1;    // +0x34: 若 > 0.95*WearMax1 则跳过 Wear1 渐变
    half   WearFactor;        // +0x36: 决定法线厚度覆盖权重 v43 = 1 - combinedMask * WearFactor * wearMod1
    half   AoOpacityMul;      // +0x38: 与 OpacityScale 相乘
    half   RoughMetalMul;     // +0x3a: 统一缩放 Roughness / Metallic / RoughMetalAlpha
    half   NormalStrength;    // +0x3c: 若 Flags&8 则被 PerSlotNormalScale[slot] * f16_hi 覆盖
    half   WearStrength;      // +0x3e: 磨损剥落强度
    // +0x40..+0x4b (base+0xd0..0xdb)
    half   NormalMapXYScale;  // +0x40: 切线空间法线 XY 强度
    half   SubLumaThreshHi;   // +0x42: 基底亮度调制阈值上限
    half   SubLumaFloorHi;    // +0x44: 基底亮度调制下限
    half   WearThreshold2;    // +0x46: 第二重磨损阈值 (与 0.95*th2 比较)
    uint   TintColor1_RGBA8;  // +0x48: .rgb 为混合目标色, .a 为混合因子 lerp(albedo*Tint0, Tint1.rgb, Tint1.a)
    // +0x4c..+0x5b (base+0xdc..0xeb): float4
    float4 UVRect;            // +0x4c: (offsetU, offsetV, invSizeU, invSizeV)
};

struct DecalInstance // 420 bytes (0x1a4)
{
    float  PosTexU;               // +0x00: 转 int 索引 g_DecalPosQuantizedTex.x
    float2 _Pad0;                 // +0x04..0x0b
    float  BaseRadius;            // +0x0c: 球形包围基准半径
    float3 ProjectionNormal;      // +0x10..0x1b: 投射方向法线 (用于角度衰减)
    uint   Flags;                 // +0x1c: bit3(8)=使用 PerSlotNormalScale; bit4(16)=AO 调制 RoughMetalAlpha
    float3 ProjTangentU;          // +0x20..0x2b: 投射 U 轴基向量
    float  _Pad1;                 // +0x2c
    float3 ProjBitangentV;        // +0x30..0x3b: 投射 V 轴基向量
    // ... +0x3c..+0x8b (本 Shader 未读取)
    uint   TintColor0_RGBA8;      // +0x8c (140): 乘性着色 RGB8 (与 AlbedoScale*1/255 联乘)
    DecalLayerParams Layers[2];   // +0x90..+0x12b (偏移 144 + LayerType * 92)
    half2  SubLumaThreshBase;     // +0x12c (300): 高 16 位为基底亮度阈值下限
    half2  SubLumaFloorBase;      // +0x130 (304): 低 16 位为基底亮度底色下限
    // ... +0x134..+0x1a3
};
```

---

## 9. 着色器 6 & 7 完整 HLSL 伪代码（精确 `[S:0xXXXX / V:0xYYYY]` 双路径 PC 溯源）

由于两变体在阶段 1~4 及阶段 6 共享 98% 的逻辑、在阶段 5 形成完整的 Scalarized vs Vectorized 分叉，以下按执行流完整还原全部 6 个阶段，并对每个分支显式标出 **`Scalarized` (`S:`)** 与 **`Vectorized` (`V:`)** 两份汇编的精确 PC 区间。

```hlsl
// ============================================================================
// vfx_proj_decal_vbuffer:CS_ProjDecalResolve_{Scalarized, Vectorized}
// 编译宏: #define SCALARIZED (1 -> 着色器 6 [0x0000..0x333c], 0 -> 着色器 7 [0x0000..0x335c])
// ============================================================================

float3 DecodeOctahedral(float2 e)
{
    float3 n = float3(e.x, e.y, 1.0f - abs(e.x) - abs(e.y));
    float  t = saturate(-n.z);
    n.x += (n.x >= 0.0f) ? -t : t;
    n.y += (n.y >= 0.0f) ? -t : t;
    return normalize(n);
}

float3 SRGBToLinear(float3 c) // [S:0x18d4..0x1980 / V:0x18c4..0x1970]
{
    return (c > 0.04045f) ? pow((c + 0.055f) * 0.9478673f, 2.4f) : (c * 0.07739938f);
}

float3 LinearToSRGB(float3 c) // [S:0x30dc..0x3194 / V:0x3118..0x31d0]
{
    return (c > 0.0031308f) ? (1.055f * pow(c, 0.4166667f) - 0.055f) : (12.92f * c);
}

// 统一的内联静态采样器 (S# = {0x92, 0x00C00000, 0x14500000, 0}: ClampEdge, LinearXY, PointMip, MaxLOD=12)
static SamplerState s_InlineClampLinearMipPoint;

[numthreads(64, 1, 1)] // 8x8 Tile = 16 个 2x2 Quad, 开启 WQM (s_wqm_b64)
void CS_ProjDecalResolve(uint tid : SV_GroupIndex, uint3 groupID : SV_GroupID)
{
    // ------------------------------------------------------------------------
    // Stage 1 [S:0x0000..0x016c | V:0x0000..0x0158]:
    //   开启 WQM, 从双端 TileQueue 出队, 莫顿解包 2x2 Quad 像素坐标, 读取 V-Buffer 与 Tile Bitmask
    // ------------------------------------------------------------------------
#if SCALARIZED
    // [S:0x0014..0x0038] 从双端队列前端正向读取
    uint tileQueueIdx = groupID.x;
#else
    // [V:0x0014..0x0058] 从双端队列尾端逆向读取: totalTiles - 1 - groupID.x
    uint tileQueueIdx = (g_ResolveCB.NumTilesX * g_ResolveCB.NumTilesY) + (~groupID.x);
#endif

    uint tilePacked = g_TileQueue[tileQueueIdx];
    if (tilePacked == 0xFFFFFFFFu) return; // 空槽提前退出 -> L_3330 / L_3350

    // [S:0x0044..0x00b4 | V:0x005c..0x00bc] 2x2 Quad-ordered 8x8 局部坐标解包 & 屏幕边界裁剪
    uint localX = (tid & 1u) | ((tid >> 1u) & 6u);
    uint localY = ((tid >> 1u) & 1u) | ((tid >> 3u) & ~1u);
    uint2 px    = uint2(((tilePacked & 0xFFFFu) << 3u) | localX,
                        ((tilePacked >> 16u) << 3u) + localY);
    if (px.x >= g_ResolveCB.ScreenWidth || px.y >= g_ResolveCB.ScreenHeight) return;

    // [S:0x0100..0x0168 | V:0x0100..0x0158] 加载 128-bit Tile 贴花位图 & V-Buffer (t145)
    // 注: S 路径在 [S:0x0148..0x0160] 立即用 4x v_readfirstlane_b32 将 tileMask 提拔进 SGPR s[58:61]!
    uint4 tileDecalMask = g_TileDecalBitmask[tileQueueIdx];
    uint4 vbuf          = g_VBufferTex.Load(int3(px, 0));
    if (vbuf.y == 0u) return; // 天空/无效像素早退

    // ------------------------------------------------------------------------
    // Stage 2 [S:0x0170..0x0370 | V:0x015c..0x0368]:
    //   解包 V-Buffer (PrimID / DrawID / InstanceID / 24b Bary / 8b OctNormal) 与深度重建视空间位置
    // ------------------------------------------------------------------------
    uint   primID      = vbuf.x & 0x7FFFFu;                      // 19-bit 三角形 ID
    uint   drawMeshIdx = (vbuf.y & 0xFFFFu) - 1u;                // 16-bit DrawMeshInfo 索引 (1-based)
    uint   instanceID  = vbuf.y >> 16u;                          // 16-bit Instance 索引
    float  b0          = saturate((float)(vbuf.z & 0xFFFFFFu) * (1.0f / 16777215.0f)); // 0x33800001
    float  b1          = saturate((float)(vbuf.w & 0xFFFFFFu) * (1.0f / 16777215.0f));
    float  b2          = saturate(1.0f - b0) - b1;
    float3 vbufNormal  = DecodeOctahedral(float2((float)(vbuf.z >> 24u), (float)(vbuf.w >> 24u))
                                          * (2.0f / 255.0f) - 1.0f); // 0x3c008081

    // [S:0x01c4..0x034c | V:0x0198..0x0348] 采样深度缓冲 (t70) 并重建像素视空间位置 viewPos
    float2 screenUV    = (float2(px) + 0.5f) * g_CameraViewParams.InvScreenRes;
    float2 ndc         = float2(px.x * 2.0f * g_CameraViewParams.InvScreenRes.x - 1.0f,
                                1.0f - px.y * 2.0f * g_CameraViewParams.InvScreenRes.y);
    float  rawDepth    = g_SceneDepthTex.Load(int3(uint2(screenUV * g_CameraViewParams.DepthRes), 0));
    float  linearDepth = g_CameraViewParams.ProjZScale / ((g_CameraViewParams.ProjZBias + 1.0f) - rawDepth);
    float3 viewPos     = linearDepth * float3(dot(g_CameraViewParams.RayX, float3(ndc, 1.0f)),
                                              dot(g_CameraViewParams.RayY, float3(ndc, 1.0f)),
                                              dot(g_CameraViewParams.RayZ, float3(ndc, 1.0f)));

    // [S:0x0228..0x0370 | V:0x01f0..0x0368] 解析 ReceiverGroup / Slot / Layer 并做早期剔除
    uint meshFlags        = g_DrawMeshInfoBuffer[drawMeshIdx].Flags;
    uint receiverSlotIdx  = (meshFlags & g_ResolveCB.ReceiverSubmeshMask) >> firstbitlow(g_ResolveCB.ReceiverSubmeshMask);
    uint layerType        = (meshFlags & g_ResolveCB.DecalLayerMask)      >> firstbitlow(g_ResolveCB.DecalLayerMask);
    uint objMatIdx        = g_DrawInstanceTable[instanceID].ObjMatPacked >> 16u;
    uint recvLookupIdx    = g_DrawInstanceTable[instanceID].RecvLookupPacked & 0xFFFFu;
    uint recvGroupIdx     = g_ReceiverDecalGroupMap[recvLookupIdx].DecalReceiverGroupIdx;
    if (recvLookupIdx == 0u || recvGroupIdx == 0xFFFFFFFFu || receiverSlotIdx > 63u) return;

    // [S:0x0388 | V:0x0380] 统计当前 Wave 内所有进入着色循环的有效非辅助 Lane 总数 (供导数守卫使用!)
    uint numValidActiveLanes = WaveActiveCountBits(IsNonHelperLane());

    // ------------------------------------------------------------------------
    // Stage 3 [S:0x0374..0x18a4 | V:0x036c..0x1894]: (双路径 100% 同构)
    //   Bindless 索引/顶点缓冲拉取 (全程 1-DW s_andn2_wrexec_b64 Waterfall) + 重心插值
    // ------------------------------------------------------------------------
    uint idxBufBindless = g_DrawMeshInfoBuffer[drawMeshIdx].IndexBufferBindless;
    uint vtxBufBindless = g_DrawMeshInfoBuffer[drawMeshIdx].VertexBufferBindless;
    uint i0, i1, i2;
    if ((int)idxBufBindless < 0) // [S:0x0490..0x0754] 压缩 Meshlet 三角形: 11b MeshletID + 3x 7b 局部索引
    {
        uint hdr0        = BindlessRawLoad(idxBufBindless, 0u);
        uint packedTri   = BindlessRawLoad(idxBufBindless, (((hdr0 << 4u) & 0x1FFFF0u) | 12u) + primID * 4u);
        uint meshletOff  = (packedTri >> 17u) & 0x7FF0u; // (packedTri >> 21) * 16
        uint2 hdrMeta    = BindlessRawLoad2(idxBufBindless, 0u);
        uint2 mlDesc     = BindlessRawLoad2(idxBufBindless, meshletOff + 12u);
        uint remapBase   = (((hdrMeta.x << 4u) & 0x1FFFF0u) | 12u) + (hdrMeta.y << 2u)
                         + (((mlDesc.x << 2u) & 0x10000u) | (mlDesc.y & 0xFFFFu)) * 2u;
        i0 = BindlessLoadU16(idxBufBindless, remapBase + ((packedTri & 0x7Fu) * 2u));
        i1 = BindlessLoadU16(idxBufBindless, remapBase + (((packedTri >> 7u) & 0x7Fu) * 2u));
        i2 = BindlessLoadU16(idxBufBindless, remapBase + (((packedTri >> 14u) & 0x7Fu) * 2u));
    }
    else // [S:0x03b0..0x048c] 标准非压缩索引缓冲 (buffer_load_format_x)
    {
        i0 = BindlessTypedLoadU32(idxBufBindless, primID * 3u + 0u);
        i1 = BindlessTypedLoadU32(idxBufBindless, primID * 3u + 1u);
        i2 = BindlessTypedLoadU32(idxBufBindless, primID * 3u + 2u);
    }

    // [S:0x0758..0x1574] 分别拉取三顶点位置 (fmt==3: float3; fmt==2: 24:24:16-bit 轴置换 AABB 量化)
    // 与法线 (fmt==1: bit31 选 10+10b 或 8+8b 八面体; fmt==7: 10:10:10 SNORM), 用 (b0, b1, b2) 重心插值
    // 顶点流描述符位布局: fmt = desc & 31, stride = ((desc >> 5) & 15) * 4, baseOff = ((desc >> 9) & 0x7FFFFF) * 4
    float3 objPos    = InterpolateVertexPositions(vtxBufBindless, i0, i1, i2, b0, b1, b2); // v17, v18, v19
    float3 objNormal = normalize(InterpolateVertexNormals(vtxBufBindless, i0, i1, i2, b0, b1, b2));

    // [S:0x1580..0x18a4] 拉取顶点贴花遮罩权重 (offset 4: fmt==6 取 ubyte3/255; fmt==4 取 offset 12 float)
    float vertexDecalMask = InterpolateVertexDecalMask(vtxBufBindless, i0, i1, i2, b0, b1, b2);
    if (vertexDecalMask <= 0.0f) return; // 美术顶点刷制的"禁止贴花区"早退 -> L_3330

    // ------------------------------------------------------------------------
    // Stage 4 [S:0x18a8..0x1a10 | V:0x1898..0x1a00]:
    //   读取基底 G-Buffer Albedo (u20) & 高精度 12+12b 八面体基底法线 (u21.gba) & 基底参考色 (t138)
    // ------------------------------------------------------------------------
    float4 gbuf0Raw     = g_GBuffer_Albedo_MatID[px];
    float3 accumAlbedo  = SRGBToLinear(gbuf0Raw.rgb);        // 作为多贴花叠混的初始基底色
    uint   matID        = (uint)(gbuf0Raw.a * 255.0f) & 31u;
    // [S:0x1984..0x19f4] 材质旗标分类: ID 29 -> 0x2000; ID 21..22 -> 0x400; 其余(0..12等) -> 0
    uint   matFlags     = ClassifyMaterialFlags(matID);

    float3 gbuf1GBA     = g_GBuffer_Smooth_OctN[px].gba;     // [S:0x1a78 | V:0x1ae0] dmask:0xe
    uint   packedOct24  = ((uint)(gbuf1GBA.x * 255.0f))
                        | ((uint)(gbuf1GBA.y * 255.0f) << 8u)
                        | ((uint)(gbuf1GBA.z * 255.0f) << 16u);
    float3 gbufBaseNorm = DecodeOctahedral(float2((float)(packedOct24 & 0xFFFu),
                                                  (float)((packedOct24 >> 12u) & 0xFFFu))
                                           * (2.0f / 4095.0f) - 1.0f); // 0x3a000801

    uint   lutIdx       = g_ObjectMaterialTable[objMatIdx].BaseColorLutIdx;
    float3 invSurfColor = rcp(g_UnderlyingSurfaceColorLUT[lutIdx].RefColor);
    float3 albedoMinusInvSurf = accumAlbedo - invSurfColor;  // 供 BT.709 基底亮度调制插值用

    // ------------------------------------------------------------------------
    // Stage 5 [S:0x1a18..0x2c78 | V:0x1a08..0x2ca4]: *** 双路径核心分歧区 ***
    //   128-bit 贴花位图循环 + 球形剔除 + 多层磨损裁剪 + 无切线 TBN 法线混合
    // ------------------------------------------------------------------------
#if SCALARIZED
    // [S:0x1a18..0x1b10] 标量化提拔: 从首个有效非辅助 Lane 读取统一三元组进 SGPR!
    uint  firstLane   = WaveFirstActiveNonHelperLane();
    uint  sRecvGrp    = WaveReadLaneAt(recvGroupIdx,    firstLane); // s63
    uint  sSlotIdx    = WaveReadLaneAt(receiverSlotIdx, firstLane); // s27
    uint  sLayerType  = WaveReadLaneAt(layerType,       firstLane); // s9
    float nonLayer1   = (sLayerType != 1u) ? 1.0f : 0.0f;           // s72
    // SMEM K-Cache 读取 (s_buffer_load_dwordx4 / dword):
    uint4 slotMask    = g_DecalReceiverBuffer[sRecvGrp].PerSlotDecalMask[sSlotIdx]; // s[20:23]
    uint  decalBase   = g_DecalReceiverBuffer[sRecvGrp].DecalBaseIdx;               // s64
    uint4 activeMask  = tileDecalMask & slotMask; // 全在 SGPR 中位与!
#else
    // [V:0x1a18..0x1c08] 向量化路径: 全部保留在 VGPR 中, 走 VMEM buffer_load
    float nonLayer1   = (layerType != 1u) ? 1.0f : 0.0f;            // v31
    uint4 slotMask    = g_DecalReceiverBuffer[recvGroupIdx].PerSlotDecalMask[receiverSlotIdx]; // v[22:25]
    uint  decalBase   = g_DecalReceiverBuffer[recvGroupIdx].DecalBaseIdx;                      // v26
    uint4 activeMask  = tileDecalMask & slotMask; // 每 Lane 独立的 128-bit 掩码!
#endif

    // 初始化 7 组贴花累计器
    float  accumRough      = 0.0f, accumMetal      = 0.0f;
    float3 accumNormal     = float3(0.0f, 0.0f, 0.0f);
    float  transAlbedo     = 1.0f, transRoughMetal = 1.0f, transNormal = 1.0f;
    float  minNormalConf   = 1.0f; // 最小基底法线贴合度 (1=完全贴合基底法线, 0=完全覆盖)

    // 128-bit 位图迭代 (4 个 32-bit 字, S 用 s_ff1_i32_b32 标量驱动, V 用 v_ffbl_b32 向量驱动)
    for (uint wordIdx = 0u; wordIdx < 4u; wordIdx++)
    {
        uint maskWord = activeMask[wordIdx];
        while (maskWord != 0u)
        {
            uint bitIdx = firstbitlow(maskWord);       // S:[0x1c80] s_ff1_i32_b32 | V:[0x1c18] v_ffbl_b32
            maskWord   ^= (1u << bitIdx);              // S:[0x1cf0] s_xor_b32     | V:[0x1c30] v_xor_b32
            uint localDecalIdx  = (wordIdx << 5u) + bitIdx;

            // [S:0x1c88..0x1cc4 | V:0x1c1c..0x1c60] 动态导数合法性守卫 (WaveActiveAllEqual)
            uint firstDecalInWave = WaveReadLaneAt(localDecalIdx, WaveFirstActiveNonHelperLane());
            uint matchCount       = WaveActiveCountBits(IsNonHelperLane() && (localDecalIdx == firstDecalInWave));
            bool waveIsUniform    = (matchCount == numValidActiveLanes);
            bool waveIsDivergent  = !waveIsUniform;
            // 下文所有 SampleDecalTex(texIdx, uv) 在 !waveIsDivergent 时发射 image_sample (隐式导数),
            // 在 waveIsDivergent 时发射 image_sample_l(lod = waveIsUniform ? -1.0f : 0.0f)!
            // 并且在 S 路径中: Albedo/Mask1/RoughMetal/Normal/AO 直接 s_load_dwordx8 无 Waterfall;
            //   (Mask2/Mask3 因编译器 PHI 溢出 v[57:64] 走 8-DW v_cmp_eq_u64 + s_xor_b64 Waterfall);
            // 在 V 路径中: 全部 6 次纹理采样均走 1-DW v_readfirstlane + s_andn2_wrexec_b64 Waterfall!

#if SCALARIZED
            uint gDecalIdx = localDecalIdx + decalBase;  // SALU * 0x1a4 -> 全程 s_buffer_load (SMEM K-Cache)!
#else
            uint gDecalIdx = localDecalIdx + decalBase;  // VALU idxen -> 全程 buffer_load (VMEM)!
#endif
            DecalInstance inst  = g_DecalInstanceBuffer[gDecalIdx];
            DecalLayerParams lp = inst.Layers[layerType];

            // [S:0x1d54..0x1ee4 | V:0x1d58..0x1e64] 11:10:11 量化贴花中心解码 & 球形包围剔除
            uint   posPacked   = g_DecalPosQuantizedTex.Load(int3((int)inst.PosTexU, recvGroupIdx, 0));
            float3 boundsMin   = g_DecalReceiverBuffer[recvGroupIdx].BoundsMin;
            float3 boundsExt   = g_DecalReceiverBuffer[recvGroupIdx].BoundsExtent;
            float3 decalCenter = boundsMin + float3(
                ((float)(posPacked >> 21u)           + 0.5f) * (boundsExt.x / 2047.0f), // 0x3a001002
                ((float)((posPacked >> 11u) & 0x3FFu)+ 0.5f) * (boundsExt.y / 1023.0f), // 0x3a802008
                ((float)(posPacked & 0x7FFu)         + 0.5f) * (boundsExt.z / 2047.0f));
            float  decalRadius = (float)lp.RadiusScale * inst.BaseRadius;
            float3 relNorm     = (objPos - decalCenter) * rcp(decalRadius);
            float  distSq      = dot(relNorm, relNorm);
            if (distSq >= 1.0f) continue; // 球外像素剔除 -> L_2c68 / L_2c38

            // [S:0x1ee8..0x20f8 | V:0x1e68..0x2040] Quad Swizzle 计算物体空间位置导数 & 投射 UV + UV 导数
            float3 posDx       = objPos + QuadDdxCoarse(objPos); // QUAD_PERM(1,1,1,1) - QUAD_PERM(0,0,0,0)
            float3 posDy       = objPos + QuadDdyCoarse(objPos); // QUAD_PERM(2,2,2,2) - QUAD_PERM(0,0,0,0)
            float3 decalOrigin = decalCenter - lp.UVRect.y * inst.ProjTangentU + lp.UVRect.x * inst.ProjBitangentV;
            float  localU      = saturate( dot(objPos - decalOrigin, inst.ProjTangentU)   * lp.UVRect.z);
            float  localV      = saturate(-dot(objPos - decalOrigin, inst.ProjBitangentV) * lp.UVRect.w);
            // 计算精确 UV 屏幕空间偏导供 Cotangent Frame 使用:
            float2 dUVdx       = float2( dot(posDx - decalOrigin, inst.ProjTangentU)   * lp.UVRect.z - localU,
                                        -dot(posDx - decalOrigin, inst.ProjBitangentV) * lp.UVRect.w - localV);
            float2 dUVdy       = float2( dot(posDy - decalOrigin, inst.ProjTangentU)   * lp.UVRect.z - localU,
                                        -dot(posDy - decalOrigin, inst.ProjBitangentV) * lp.UVRect.w - localV);

            // [S:0x2030..0x219c | V:0x1f34..0x2160] 1) Albedo Atlas UV 映射与采样 (dmask:0xf)
            DecalMaterial mat  = g_DecalMaterialBuffer[lp.MaterialTypeID];
            float2 albedoUV    = MapAtlasTile(float2(localU, localV), lp.AtlasTileIndices & 0xFFu, mat.AlbedoAtlasPack);
            float4 albedoTex   = SampleDecalTex4(mat.AlbedoTexIdx, albedoUV, waveIsDivergent, waveIsUniform);

            // [S:0x21a4..0x24e0 | V:0x2168..0x2434] 2) Mask 1 & Mask 2 采样与双重线性陡化裁剪曲线
            float rawMask1 = ((lp.LayerFlags & 1u) == 0u)
                           ? SampleDecalTex1(mat.MaskAtlasIdx, MapAtlasTile(float2(localU, localV), (lp.AtlasTileIndices >> 8u) & 0xFFu, mat.MaskAtlasPack), waveIsDivergent, waveIsUniform)
                           : albedoTex.a;
            float rawMask2 = SampleDecalTex1(mat.MaskAtlasIdx, MapAtlasTile(float2(localU, localV), (lp.AtlasTileIndices >> 16u) & 0xFFu, mat.MaskAtlasPack), waveIsDivergent, waveIsUniform);
            float mask1 = saturate((saturate((rawMask1 + (float)lp.Mask1Scale - 1.0f) * rcp((float)lp.Mask1Scale)) - (float)lp.Mask1Min)
                                   * rcp((float)lp.Mask1Max - (float)lp.Mask1Min));
            float mask2 = ((float)lp.Mask2Enable == 0.0f) ? 1.0f :
                          saturate((saturate((rawMask2 + (float)lp.Mask2Scale - 1.0f) * rcp((float)lp.Mask2Scale)) - (float)lp.Mask2Min)
                                   * rcp((float)lp.Mask2Max - (float)lp.Mask2Min));
            float combinedMask = mask1 * mask2; // [S:0x24e0 | V:0x2434]

            // [S:0x24e4..0x26b0 | V:0x2438..0x2590] 3) Mask 3 (磨损/剥落噪声图) 与 Wear1 5% 边缘阈值窗
            float rawMask3 = ((lp.LayerFlags & 1u) == 0u)
                           ? SampleDecalTex1(mat.MaskAtlasIdx, MapAtlasTile(float2(localU, localV), lp.AtlasTileIndices >> 24u, mat.MaskAtlasPack), waveIsDivergent, waveIsUniform)
                           : albedoTex.a;
            float wearRamp1 = ((float)lp.WearThreshold1 <= 0.95f * (float)lp.WearThreshold1_Hi) ? 1.0f
                            : saturate(((float)lp.WearThreshold1_Hi - rawMask3) * rcp(0.05f * (float)lp.WearThreshold1_Hi));
            float wearMod1  = 1.0f - wearRamp1 * (float)lp.WearStrength;

            // [S:0x26bc..0x26f4 | V:0x259c..0x25d0] 可选 Per-Slot 法线强度覆盖 (inst.Flags & 8)
            float normalStrength = (float)lp.NormalStrength;
            if ((inst.Flags & 8u) != 0u)
                normalStrength = g_DecalReceiverBuffer[recvGroupIdx].PerSlotNormalScale[receiverSlotIdx] * (float)lp.NormalStrength;

            // [S:0x26f8..0x2804 | V:0x25dc..0x2798] 4) Roughness/Metallic (dmask:0x3) & 5) Normal (dmask:0x3)
            float2 rmTex    = SampleDecalTex2(mat.RoughMetalTexIdx, albedoUV, waveIsDivergent, waveIsUniform);
            float  dMetal   = saturate(rmTex.x + (float)lp.RoughnessBias); // 后乘 RoughMetalMul 归入 metallic
            float  dRough   = saturate(rmTex.y + (float)lp.MetallicBias);  // 后乘 RoughMetalMul 归入 roughness
            float2 normTex  = SampleDecalTex2(mat.NormalTexIdx, albedoUV, waveIsDivergent, waveIsUniform) * 2.0f - 1.0f;

            // [S:0x2808..0x2a14 | V:0x27c0..0x29d0] 6) Christian Schuler 无切线 Cotangent Frame 重建世界/视空间贴花法线
            float3 dp1      = QuadDdxCoarse(viewPos);
            float3 dp2      = QuadDdyCoarse(viewPos);
            float3 dp2perp  = cross(dp2, vbufNormal);
            float3 dp1perp  = cross(vbufNormal, dp1);
            float3 T        = dp2perp * dUVdx.x + dp1perp * dUVdy.x;
            float3 B        = dp2perp * dUVdx.y + dp1perp * dUVdy.y;
            float  invMax   = rsqrt(max(dot(T, T), dot(B, B)));
            if (isinf(invMax)) invMax = 0.0f; // [S:0x2980 | V:0x2968] v_cmp_class_f32(..., 0x204) 防 +-Inf NaN!
            float2 mapNxy   = normTex * (float)lp.NormalMapXYScale;
            float  mapNz    = max(1e-4f, sqrt(max(1e-4f, 1.0f - dot(normTex, normTex))) * combinedMask);
            float3 decalN   = normalize(T * (invMax * mapNxy.x) + B * (invMax * mapNxy.y) + vbufNormal * mapNz);

            // [S:0x2864..0x2a50 | V:0x2808..0x2a38] 7) 球形径向衰减 (0.65..1.0) x 投射角度衰减 x 遮罩透明度
            float radialFade = saturate(1.0f - (distSq - 0.65f) * 2.857143f); // 1 / 0.35
            float angleFade  = saturate(2.0f * saturate(dot(inst.ProjectionNormal, objNormal)));
            float baseAlpha  = (albedoTex.a * (float)lp.Mask1AlphaMul) * combinedMask * radialFade * angleFade;

            // [S:0x2a1c..0x2b74 | V:0x2a78..0x2b50] 8) AO/Cavity 贴图采样 (dmask:0x1) & 三通道独立不透明度
            float aoTex         = SampleDecalTex1(mat.AOTexIdx, albedoUV, waveIsDivergent, waveIsUniform);
            float invAO         = 1.0f - aoTex;
            float alphaAlbedo   = baseAlpha * ((float)lp.AoOpacityMul * (float)lp.OpacityScale) * invAO;
            float alphaRMBase   = baseAlpha * (float)lp.RoughMetalMul;
            float alphaRM       = ((inst.Flags & 16u) != 0u) ? (alphaRMBase * invAO) : alphaRMBase;
            float alphaNormal   = baseAlpha * normalStrength;
            float normalConf    = 1.0f - (combinedMask * (float)lp.WearFactor) * wearMod1; // 基底法线保留权重

            // [S:0x2a3c..0x2a9c | V:0x29e0..0x2a34] 9) 双重 Tint 着色: lerp(albedo * scale/255 * Tint0, Tint1.rgb, Tint1.a)
            float3 scaledAlbedo = albedoTex.rgb * (float3(lp.AlbedoScaleRG, lp.AlbedoScaleB) / 255.0f) * UnpackRGB8(inst.TintColor0_RGBA8);
            float4 tint1        = UnpackRGBA8_UNORM(lp.TintColor1_RGBA8);
            float3 decalAlbedo  = lerp(scaledAlbedo, tint1.rgb, tint1.a);

            // [S:0x2b28..0x2c60 | V:0x2b48..0x2c30] 10) Wear2 边缘窗 & BT.709 基底亮度调制
            float wearRamp2     = ((float)lp.WearThreshold2 <= 0.95f * (float)lp.WearThreshold2_Hi) ? 1.0f
                                : saturate(((float)lp.WearThreshold2_Hi - rawMask3) * rcp(0.05f * (float)lp.WearThreshold2_Hi));
            float wearMod2      = 1.0f - (1.0f - wearRamp2 * (float)lp.WearStrength) * combinedMask;
            float subWeight     = nonLayer1 * wearMod2;
            float subLumaThresh = lerp((float)inst.SubLumaThreshBase.y, (float)lp.SubLumaThreshHi, subWeight);
            float subLumaFloor  = lerp((float)inst.SubLumaFloorBase.x,  (float)lp.SubLumaFloorHi,  subWeight);
            if (subLumaThresh > 0.0f)
            {
                float3 refRGB = invSurfColor + subWeight * albedoMinusInvSurf; // lerp(invSurfColor, gbufAlbedo, subWeight)
                float  luma   = saturate(dot(refRGB, float3(0.2125f, 0.7154f, 0.0721f))); // BT.709 亮度!
                float  mod    = lerp(subLumaFloor, 1.0f, saturate(luma * rcp(subLumaThresh)));
                decalAlbedo  *= mod;
            }

            // [S:0x1c20..0x1c7c | V:0x2c48..0x2ca4] 11) Porter-Duff 叠混更新 7 组累计器
            accumAlbedo     = lerp(accumAlbedo, decalAlbedo,               alphaAlbedo);
            transAlbedo    *= (1.0f - alphaAlbedo);
            accumMetal      = lerp(accumMetal,  dMetal * (float)lp.RoughMetalMul, alphaRM);
            accumRough      = lerp(accumRough,  dRough * (float)lp.RoughMetalMul, alphaRM);
            transRoughMetal*= (1.0f - alphaRM);
            accumNormal     = lerp(accumNormal, decalN,                    alphaNormal);
            transNormal    *= (1.0f - alphaNormal);
            minNormalConf   = min(minNormalConf, normalConf);
        }
    }

    // ------------------------------------------------------------------------
    // Stage 6 [S:0x2c7c..0x333c | V:0x2ca8..0x335c]: (双路径 100% 同构)
    //   部分最短弧四元数法线贴合 -> 12-bit 八面体往返 + Toksvig 粗糙度 AA -> 6-RT G-Buffer 合成
    // ------------------------------------------------------------------------
    float finalAlphaAlbedo = (1.0f - transAlbedo)     * vertexDecalMask; // v7
    float finalAlphaRM     = (1.0f - transRoughMetal) * vertexDecalMask; // v5
    float finalAlphaNormal = (1.0f - transNormal)     * vertexDecalMask; // v6
    float conformWeight    = minNormalConf            * vertexDecalMask; // v17 / v8

    float normLenSq        = dot(accumNormal, accumNormal);
    float3 decalNormUnit   = (normLenSq > 1e-5f) ? (accumNormal * rsqrt(normLenSq)) : float3(0, 0, 0);

    // [S:0x2cd0..0x2e50 | V:0x2d08..0x2e98] 最短弧四元数 q = FromTo(vbufNormal -> gbufBaseNorm),
    //   按 conformWeight 做 NLERP(Identity, q, conformWeight), 旋转 decalNormUnit 实现精细底层凹凸贴合!
    float  cosTheta = dot(vbufNormal, gbufBaseNorm);
    float4 q = float4(0.0f, 0.0f, 0.0f, 0.0f); // (xyz, w-1 偏移表示)
    if (abs(cosTheta - 1.0f) >= 1e-4f)
    {
        if (abs(cosTheta + 1.0f) < 1e-4f) // 180 度反平行奇异点安全正交轴
        {
            float3 ortho = (abs(vbufNormal.z) > abs(vbufNormal.x) && abs(vbufNormal.z) > abs(vbufNormal.y))
                         ? float3(0.0f, 1.0f, 0.0f) : float3(0.0f, 0.0f, 1.0f);
            q = float4(cross(vbufNormal, ortho), -1.0f); // w = 0 -> w-1 = -1
        }
        else
        {
            q = float4(cross(vbufNormal, gbufBaseNorm), cosTheta); // w = 1 + cosTheta -> w-1 = cosTheta
        }
    }
    float4 qPartial = normalize(float4(q.xyz * conformWeight, 1.0f + q.w * conformWeight));
    float  cavityAtten = (matFlags == 0u) ? (1.0f - conformWeight) : 0.0f; // [S:0x2d9c, 0x30b4]
    // Hamilton 四元数旋转: v' = v + 2 * cross(q.xyz, cross(q.xyz, v) + q.w * v)
    float3 rotNormal = decalNormUnit + 2.0f * cross(qPartial.xyz, cross(qPartial.xyz, decalNormUnit) + qPartial.w * decalNormUnit);

    // [S:0x2e48..0x30d8 | V:0x2e84..0x3114] 12+12-bit 八面体往返量化 (对齐 G-Buffer 精度) + Quad Toksvig 粗糙度抗锯齿
    float3 quantNormal = RoundTripOct12x12(rotNormal);
    float3 dNdx        = QuadDdxCoarse(rotNormal);
    float3 dNdy        = QuadDdyCoarse(rotNormal);
    float  normVar     = min(0.18f, (dot(dNdx, dNdx) + dot(dNdy, dNdy)) * 0.15915494f * (g_GlobalShadingParams.ToksvigScale + 1.0f));
    float  finalSmooth = saturate(1.0f - (accumRough + sqrt(normVar)));

    // [S:0x2fac..0x30d0] 电介质/金属分离: Diffuse = (1-metal)*albedo; F0 = sqrt(1 - sqrt(1 - lerp(0.0416*s, albedo, metal)))
    float3 diffuseLinear = saturate(1.0f - accumMetal) * accumAlbedo;
    float  f0RangeInv    = rcp(g_GlobalShadingParams.F0MinMax.y - g_GlobalShadingParams.F0MinMax.x);
    float  f0Scale       = saturate((max3(accumAlbedo.r, accumAlbedo.g, accumAlbedo.b) - g_GlobalShadingParams.F0MinMax.x)
                                    * (isinf(f0RangeInv) ? abs(f0RangeInv) : f0RangeInv));
    float3 specF0        = lerp(0.0416f * f0Scale, accumAlbedo, accumMetal);
    float3 encSpecF0     = sqrt(1.0f - sqrt(1.0f - specF0));

    // [S:0x30dc..0x3194] Diffuse 线性转 sRGB
    float3 diffuseSRGB   = LinearToSRGB(diffuseLinear);

    // [S:0x3198..0x3328 | V:0x31d4..0x3348] 关闭 WQM 辅助 Lane (恢复原始 EXEC), 顺序更新 6 张 G-Buffer UAV!
    if (!IsNonHelperLane()) return;

    // RT0 (u20): Diffuse Albedo (sRGB) + 保留原 MaterialID
    g_GBuffer_Albedo_MatID[px] = float4(diffuseSRGB, gbuf0Raw.a);

    // RT1 (u21): .r = Smoothness 混合, 保留 .gba 原 24b 基底八面体法线
    float4 gb1 = g_GBuffer_Smooth_OctN[px];
    gb1.r      = lerp(gb1.r, finalSmooth, finalAlphaRM);
    g_GBuffer_Smooth_OctN[px] = gb1;

    // RT2 (u22): .rgb = 双开方 Specular F0 混合
    float4 gb2 = g_GBuffer_SpecularF0[px];
    gb2.rgb    = lerp(gb2.rgb, encSpecF0, finalAlphaAlbedo);
    g_GBuffer_SpecularF0[px] = gb2;

    // RT3 (u23): .r = 有符号二次曲线 (2.879521 * |x| * x) 按 (1 - cavityAtten) 衰减后 copysign(sqrt) 重编码
    float4 gb3 = g_GBuffer_SignedDetail[px];
    float  s3x = gb3.r * 2.0f - 1.0f;
    float  s3v = 2.879521f * abs(s3x) * s3x;
    float  gSc = g_GlobalShadingParams.U23Scale;
    float  s3n = (s3v * gSc * (1.0f - cavityAtten)) * rcp(2.879521f * gSc);
    gb3.r      = saturate(copysign(sqrt(abs(s3n)), s3n) * 0.5f + 0.5f); // v_bfi_b32 拷贝符号位!
    g_GBuffer_SignedDetail[px] = gb3;

    // RT4 (u24): .rgb = 贴花法线 (N*0.5+0.5) 混合, .a = 剩余法线透射率衰减
    float4 gb4 = g_GBuffer_Normal_Trans[px];
    gb4.rgb    = lerp(gb4.rgb, quantNormal * 0.5f + 0.5f, finalAlphaNormal);
    gb4.a     *= (1.0f - finalAlphaNormal);
    g_GBuffer_Normal_Trans[px] = gb4;

    // RT5 (u25): 底层辅助材质通道全体按 (1 - finalAlphaRM) 衰减
    g_GBuffer_AuxLayer[px] = g_GBuffer_AuxLayer[px] * (1.0f - finalAlphaRM);
}
```

---

## 10. 关键常量与数学公式校验索引

| 十六进制字面量 | 精确浮点/位域值 | 出现位置 | 物理/数学意义 |
|---|---|---|---|
| `0xF0070000` | `"FOOT0000"` | `ComputeRelocations` `0638`, `Defrag` `0138` | Knuth 堆块 `BlockFooter[+4]` 校验魔数 |
| `0x010CA7E0` | `"10CA7E0"` | `ComputeRelocations` `0644` | 待搬运新块 `BlockHeader[+4]` 占位哨兵 |
| `0x33800001` | $1 / (2^{24}-1) = 5.960465\times 10^{-8}$ | `ProjDecalResolve` `01f0`, `02b8` | 24-bit UNORM V-Buffer 重心坐标反量化系数 |
| `0x3c008081` | $2 / 255 = 0.007843138$ | `ProjDecalResolve` `01e4`, `0b24` | 8-bit Octahedral 法线 `[-1, 1]` 反量化系数 |
| `0x3b002008` | $2 / 1023 = 0.001955034$ | `ProjDecalResolve` `0aa0`, `0c44` | 10-bit Octahedral / SNORM 顶点法线反量化系数 |
| `0x3a000801` | $2 / 4095 = 0.0004884005$ | `ProjDecalResolve` `1b70`, `2f80` | 12+12-bit G-Buffer 高精度八面体法线反量化系数 |
| `0x3a001002` / `0x3a802008` | $1/2047$ & $1/1023$ | `ProjDecalResolve` `1dd4`, `1e40` | 11:10:11-bit `t249` 贴花中心坐标反量化系数 |
| `0xbf266666` / `0x4036db6e` | $-0.65$ & $1/0.35 = 2.857143$ | `ProjDecalResolve` `2864`, `2878` | 球形贴花径向边缘平滑衰减 `distSq in [0.65, 1.0]` |
| `0x3f733333` / `0x3d4cccd0` | $0.95$ & $0.05$ | `ProjDecalResolve` `2634`, `2664` | 磨损剥落 5% 边缘软过渡窗口 |
| `0x3e59999a` / `0x3f372474` / `0x3d93a92a` | $(0.2125, 0.7154, 0.0721)$ | `ProjDecalResolve` `2c24..2c34` | Rec.709 (BT.709) 基底表面亮度调制权重 |
| `0.15915494` / `0x3e3851ec` | $1 / (2\pi)$ & $0.18$ | `ProjDecalResolve` `3048`, `307c` | Toksvig 法线方差粗糙度抗锯齿系数与方差上限 |
| `0xbd2a64c3` | $-0.0416$ | `ProjDecalResolve` `301c..3038` | 电介质基础反射率 $F_0 = 0.0416$（配合双开方编码） |
| `0x40384a12` | $2.879521$ | `ProjDecalResolve` `3250..3264` | `u23.r` 有符号二次曲线动态范围常量 |
