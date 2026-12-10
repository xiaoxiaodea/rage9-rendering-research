; ============================================================================
; SHADER: compute_graph_ops:CS_NLargestU8Technique_82be7e9f_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xb98 (2608B, header) | INSNS: 449 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 11 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  1 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  5 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  6 stride=4 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=11 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=1 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=0 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v0, s2, 8, v0
  0014: s_load_dwordx4 s[20:23], s[4:5], 32
  001c: s_load_dwordx4 s[12:15], s[4:5], 96
  0024: s_load_dwordx4 s[16:19], s[4:5], 0x80
  002c: v_cmp_eq_u32_e32 vcc, 0, v0
  0030: s_and_saveexec_b64 s[6:7], vcc
  0034: s_cbranch_execz 24                                   ; -> L_0098
  0038: s_load_dwordx4 s[0:3], s[4:5], null
  0040: s_waitcnt lgkmcnt(0)
  0044: s_buffer_load_dword s8, s[16:19], 20
  004c: v_mov_b32_e32 v3, 0
  0050: s_waitcnt lgkmcnt(0)
  0054: s_lshl_b32 s8, s8, 1
  0058: s_and_b32 s8, s8, 0x3ffffffe                         ; 0x3ffffffe=2f
  0060: v_mov_b32_e32 v1, s8
  0064: buffer_load_format_d16_xyzw v[1:2], v1, s[0:3], 0 idxen
  006c: s_waitcnt vmcnt(0)
  0070: v_lshrrev_b32_e32 v4, 16, v1
  0074: v_lshrrev_b32_e32 v5, 16, v2
  0078: v_and_b32_e32 v1, 0xffff, v1
  0080: v_and_b32_e32 v2, 0xffff, v2
  0088: ds_write2_b32 v3, v4, v1 offset0:2 offset1:3
  0090: ds_write2_b32 v3, v5, v2 offset1:1
L_0098:
  0098: s_mov_b64 exec, s[6:7]
  009c: s_waitcnt lgkmcnt(0)
  00a0: s_barrier
  00a4: s_buffer_load_dwordx4 s[8:11], s[16:19], 20
  00ac: s_buffer_load_dwordx4 s[16:19], s[16:19], null
  00b4: v_mov_b32_e32 v3, 0
  00b8: s_mov_b64 s[0:1], exec
  00bc: s_waitcnt lgkmcnt(0)
  00c0: v_add_nc_u32_e32 v1, s9, v0
  00c4: s_lshl_b32 s2, s17, 3
  00c8: v_lshlrev_b32_e32 v0, 2, v1
  00cc: v_cmpx_gt_u32_e32 s2, v0
  00d0: s_cmp_lg_u32 s10, 0
  00d4: s_cselect_b64 s[2:3], exec, 0
  00d8: v_sub_co_ci_u32_e64 v2, s[2:3], s17, 0, s[2:3]
  00e0: v_lshlrev_b32_e32 v2, 3, v2
  00e4: v_or_b32_e32 v2, s10, v2
  00e8: v_sub_nc_u32_e32 v2, v2, v0
  00ec: v_med3_u32 v3, v2, 0, 4
  00f4: s_mov_b64 exec, s[0:1]
  00f8: v_lshlrev_b32_e32 v1, 1, v1
  00fc: s_mov_b64 s[2:3], exec
  0100: v_lshl_add_u32 v2, s18, 3, v1
  0108: buffer_load_format_d16_x v1, v2, s[20:23], 0 idxen
  0110: v_or_b32_e32 v2, 1, v2
  0114: buffer_load_format_d16_x v2, v2, s[20:23], 0 idxen
  011c: v_cmpx_eq_u32_e32 4, v3
  0120: s_cbranch_execz 0xd4                                 ; -> L_0474
  0124: v_mov_b32_e32 v3, 0
  0128: s_mov_b32 s0, 0xffff
  0130: v_or_b32_e32 v4, 3, v0
  0134: s_mov_b64 s[6:7], exec
  0138: ds_read_b32 v6, v3 offset:12
  0140: s_waitcnt vmcnt(0)
  0144: v_and_b32_sdwa v3, v2, s0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
  014c: s_waitcnt lgkmcnt(0)
  0150: v_cmp_gt_u32_e64 s[0:1], v3, v6
  0158: v_cndmask_b32_e64 v5, 0, 1, s[0:1]
  0160: v_cmpx_eq_u32_e32 v3, v6
  0164: s_cbranch_execz 11                                   ; -> L_0194
  0168: v_mov_b32_e32 v5, 0
  016c: v_mov_b32_e32 v6, 1
  0170: ds_add_rtn_u32 v6, v5, v6 offset:4
  0178: ds_read_b32 v5, v5 offset:8
  0180: s_waitcnt lgkmcnt(0)
  0184: v_cmp_lt_u32_e64 s[0:1], v6, v5
  018c: v_cndmask_b32_e64 v5, 0, 1, s[0:1]
L_0194:
  0194: s_mov_b64 exec, s[6:7]
  0198: s_mov_b64 s[0:1], exec
  019c: v_cmpx_ne_u32_e32 0, v5
  01a0: s_cbranch_execz 20                                   ; -> L_01f4
  01a4: v_mov_b32_e32 v5, 2
  01a8: v_mov_b32_e32 v6, 0
  01ac: v_perm_b32 v4, v4, v4, 0x1000504
  01b8: ds_add_rtn_u32 v5, v6, v5
  01c0: v_perm_b32 v6, v3, v3, 0x1000504
  01cc: v_mov_b32_e32 v7, v6
  01d0: s_waitcnt lgkmcnt(0)
  01d4: v_lshl_add_u32 v3, s16, 3, v5
  01dc: v_mov_b32_e32 v5, v4
  01e0: v_add_nc_u32_e32 v8, 1, v3
  01e4: buffer_store_format_d16_xyzw v[4:5], v3, s[12:15], 0 idxen
  01ec: buffer_store_format_d16_xyzw v[6:7], v8, s[12:15], 0 idxen
L_01f4:
  01f4: s_mov_b64 exec, s[0:1]
  01f8: v_mov_b32_e32 v3, 0
  01fc: s_mov_b32 s0, 0xffff
  0204: s_mov_b64 s[6:7], exec
  0208: v_and_b32_sdwa v6, s0, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  0210: v_and_b32_e32 v2, 0xff, v2
  0218: ds_read_b32 v5, v3 offset:12
  0220: v_or_b32_e32 v3, 2, v0
  0224: s_waitcnt lgkmcnt(0)
  0228: v_cmp_gt_u32_e64 s[0:1], v6, v5
  0230: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
  0238: v_cmpx_eq_u32_e32 v6, v5
  023c: s_cbranch_execz 11                                   ; -> L_026c
  0240: v_mov_b32_e32 v4, 0
  0244: v_mov_b32_e32 v5, 1
  0248: ds_add_rtn_u32 v5, v4, v5 offset:4
  0250: ds_read_b32 v4, v4 offset:8
  0258: s_waitcnt lgkmcnt(0)
  025c: v_cmp_lt_u32_e64 s[0:1], v5, v4
  0264: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
L_026c:
  026c: s_mov_b64 exec, s[6:7]
  0270: s_mov_b64 s[0:1], exec
  0274: v_cmpx_ne_u32_e32 0, v4
  0278: s_cbranch_execz 20                                   ; -> L_02cc
  027c: v_mov_b32_e32 v4, 2
  0280: v_mov_b32_e32 v5, 0
  0284: v_perm_b32 v3, v3, v3, 0x1000504
  0290: ds_add_rtn_u32 v4, v5, v4
  0298: v_perm_b32 v5, v2, v2, 0x1000504
  02a4: v_mov_b32_e32 v6, v5
  02a8: s_waitcnt lgkmcnt(0)
  02ac: v_lshl_add_u32 v2, s16, 3, v4
  02b4: v_mov_b32_e32 v4, v3
  02b8: v_add_nc_u32_e32 v7, 1, v2
  02bc: buffer_store_format_d16_xyzw v[3:4], v2, s[12:15], 0 idxen
  02c4: buffer_store_format_d16_xyzw v[5:6], v7, s[12:15], 0 idxen
L_02cc:
  02cc: s_mov_b64 exec, s[0:1]
  02d0: v_mov_b32_e32 v2, 0
  02d4: s_mov_b32 s0, 0xffff
  02dc: v_or_b32_e32 v3, 1, v0
  02e0: s_mov_b64 s[6:7], exec
  02e4: ds_read_b32 v5, v2 offset:12
  02ec: v_and_b32_sdwa v2, v1, s0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
  02f4: s_waitcnt lgkmcnt(0)
  02f8: v_cmp_gt_u32_e64 s[0:1], v2, v5
  0300: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
  0308: v_cmpx_eq_u32_e32 v2, v5
  030c: s_cbranch_execz 11                                   ; -> L_033c
  0310: v_mov_b32_e32 v4, 0
  0314: v_mov_b32_e32 v5, 1
  0318: ds_add_rtn_u32 v5, v4, v5 offset:4
  0320: ds_read_b32 v4, v4 offset:8
  0328: s_waitcnt lgkmcnt(0)
  032c: v_cmp_lt_u32_e64 s[0:1], v5, v4
  0334: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
L_033c:
  033c: s_mov_b64 exec, s[6:7]
  0340: s_mov_b64 s[0:1], exec
  0344: v_cmpx_ne_u32_e32 0, v4
  0348: s_cbranch_execz 20                                   ; -> L_039c
  034c: v_mov_b32_e32 v4, 2
  0350: v_mov_b32_e32 v5, 0
  0354: v_perm_b32 v3, v3, v3, 0x1000504
  0360: ds_add_rtn_u32 v4, v5, v4
  0368: v_perm_b32 v5, v2, v2, 0x1000504
  0374: v_mov_b32_e32 v6, v5
  0378: s_waitcnt lgkmcnt(0)
  037c: v_lshl_add_u32 v2, s16, 3, v4
  0384: v_mov_b32_e32 v4, v3
  0388: v_add_nc_u32_e32 v7, 1, v2
  038c: buffer_store_format_d16_xyzw v[3:4], v2, s[12:15], 0 idxen
  0394: buffer_store_format_d16_xyzw v[5:6], v7, s[12:15], 0 idxen
L_039c:
  039c: s_mov_b64 exec, s[0:1]
  03a0: v_mov_b32_e32 v2, 0
  03a4: s_mov_b32 s0, 0xffff
  03ac: s_mov_b64 s[6:7], exec
  03b0: v_and_b32_sdwa v4, s0, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  03b8: v_and_b32_e32 v1, 0xff, v1
  03c0: ds_read_b32 v3, v2 offset:12
  03c8: s_waitcnt lgkmcnt(0)
  03cc: v_cmp_gt_u32_e64 s[0:1], v4, v3
  03d4: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
  03dc: v_cmpx_eq_u32_e32 v4, v3
  03e0: s_cbranch_execz 11                                   ; -> L_0410
  03e4: v_mov_b32_e32 v2, 0
  03e8: v_mov_b32_e32 v3, 1
  03ec: ds_add_rtn_u32 v3, v2, v3 offset:4
  03f4: ds_read_b32 v2, v2 offset:8
  03fc: s_waitcnt lgkmcnt(0)
  0400: v_cmp_lt_u32_e64 s[0:1], v3, v2
  0408: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
L_0410:
  0410: s_mov_b64 exec, s[6:7]
  0414: s_mov_b64 s[0:1], exec
  0418: v_cmpx_ne_u32_e32 0, v2
  041c: s_cbranch_execz 20                                   ; -> L_0470
  0420: v_mov_b32_e32 v2, 2
  0424: v_mov_b32_e32 v3, 0
  0428: v_perm_b32 v0, v0, v0, 0x1000504
  0434: ds_add_rtn_u32 v3, v3, v2
  043c: v_perm_b32 v2, v1, v1, 0x1000504
  0448: v_mov_b32_e32 v1, v0
  044c: s_waitcnt lgkmcnt(0)
  0450: v_lshl_add_u32 v7, s16, 3, v3
  0458: v_mov_b32_e32 v3, v2
  045c: v_add_nc_u32_e32 v5, 1, v7
  0460: buffer_store_format_d16_xyzw v[0:1], v7, s[12:15], 0 idxen
  0468: buffer_store_format_d16_xyzw v[2:3], v5, s[12:15], 0 idxen
L_0470:
  0470: s_mov_b64 exec, s[0:1]
L_0474:
  0474: s_andn2_b64 exec, s[2:3], exec
  0478: s_cbranch_execz 0x14c                                ; -> L_09ac
  047c: s_mov_b64 s[6:7], exec
  0480: v_cmpx_eq_u32_e32 3, v3
  0484: s_cbranch_execz 0xa0                                 ; -> L_0708
  0488: v_mov_b32_e32 v3, 0
  048c: s_mov_b32 s0, 0xffff
  0494: s_mov_b64 s[10:11], exec
  0498: s_waitcnt vmcnt(0)
  049c: v_and_b32_sdwa v6, s0, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  04a4: v_and_b32_e32 v2, 0xff, v2
  04ac: ds_read_b32 v5, v3 offset:12
  04b4: v_or_b32_e32 v3, 2, v0
  04b8: s_waitcnt lgkmcnt(0)
  04bc: v_cmp_gt_u32_e64 s[0:1], v6, v5
  04c4: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
  04cc: v_cmpx_eq_u32_e32 v6, v5
  04d0: s_cbranch_execz 11                                   ; -> L_0500
  04d4: v_mov_b32_e32 v4, 0
  04d8: v_mov_b32_e32 v5, 1
  04dc: ds_add_rtn_u32 v5, v4, v5 offset:4
  04e4: ds_read_b32 v4, v4 offset:8
  04ec: s_waitcnt lgkmcnt(0)
  04f0: v_cmp_lt_u32_e64 s[0:1], v5, v4
  04f8: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
L_0500:
  0500: s_mov_b64 exec, s[10:11]
  0504: s_mov_b64 s[0:1], exec
  0508: v_cmpx_ne_u32_e32 0, v4
  050c: s_cbranch_execz 20                                   ; -> L_0560
  0510: v_mov_b32_e32 v4, 2
  0514: v_mov_b32_e32 v5, 0
  0518: v_perm_b32 v3, v3, v3, 0x1000504
  0524: ds_add_rtn_u32 v4, v5, v4
  052c: v_perm_b32 v5, v2, v2, 0x1000504
  0538: v_mov_b32_e32 v6, v5
  053c: s_waitcnt lgkmcnt(0)
  0540: v_lshl_add_u32 v2, s16, 3, v4
  0548: v_mov_b32_e32 v4, v3
  054c: v_add_nc_u32_e32 v7, 1, v2
  0550: buffer_store_format_d16_xyzw v[3:4], v2, s[12:15], 0 idxen
  0558: buffer_store_format_d16_xyzw v[5:6], v7, s[12:15], 0 idxen
L_0560:
  0560: s_mov_b64 exec, s[0:1]
  0564: v_mov_b32_e32 v2, 0
  0568: s_mov_b32 s0, 0xffff
  0570: v_or_b32_e32 v3, 1, v0
  0574: s_mov_b64 s[10:11], exec
  0578: ds_read_b32 v5, v2 offset:12
  0580: v_and_b32_sdwa v2, v1, s0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
  0588: s_waitcnt lgkmcnt(0)
  058c: v_cmp_gt_u32_e64 s[0:1], v2, v5
  0594: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
  059c: v_cmpx_eq_u32_e32 v2, v5
  05a0: s_cbranch_execz 11                                   ; -> L_05d0
  05a4: v_mov_b32_e32 v4, 0
  05a8: v_mov_b32_e32 v5, 1
  05ac: ds_add_rtn_u32 v5, v4, v5 offset:4
  05b4: ds_read_b32 v4, v4 offset:8
  05bc: s_waitcnt lgkmcnt(0)
  05c0: v_cmp_lt_u32_e64 s[0:1], v5, v4
  05c8: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
L_05d0:
  05d0: s_mov_b64 exec, s[10:11]
  05d4: s_mov_b64 s[0:1], exec
  05d8: v_cmpx_ne_u32_e32 0, v4
  05dc: s_cbranch_execz 20                                   ; -> L_0630
  05e0: v_mov_b32_e32 v4, 2
  05e4: v_mov_b32_e32 v5, 0
  05e8: v_perm_b32 v3, v3, v3, 0x1000504
  05f4: ds_add_rtn_u32 v4, v5, v4
  05fc: v_perm_b32 v5, v2, v2, 0x1000504
  0608: v_mov_b32_e32 v6, v5
  060c: s_waitcnt lgkmcnt(0)
  0610: v_lshl_add_u32 v2, s16, 3, v4
  0618: v_mov_b32_e32 v4, v3
  061c: v_add_nc_u32_e32 v7, 1, v2
  0620: buffer_store_format_d16_xyzw v[3:4], v2, s[12:15], 0 idxen
  0628: buffer_store_format_d16_xyzw v[5:6], v7, s[12:15], 0 idxen
L_0630:
  0630: s_mov_b64 exec, s[0:1]
  0634: v_mov_b32_e32 v2, 0
  0638: s_mov_b32 s0, 0xffff
  0640: s_mov_b64 s[10:11], exec
  0644: v_and_b32_sdwa v4, s0, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  064c: v_and_b32_e32 v1, 0xff, v1
  0654: ds_read_b32 v3, v2 offset:12
  065c: s_waitcnt lgkmcnt(0)
  0660: v_cmp_gt_u32_e64 s[0:1], v4, v3
  0668: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
  0670: v_cmpx_eq_u32_e32 v4, v3
  0674: s_cbranch_execz 11                                   ; -> L_06a4
  0678: v_mov_b32_e32 v2, 0
  067c: v_mov_b32_e32 v3, 1
  0680: ds_add_rtn_u32 v3, v2, v3 offset:4
  0688: ds_read_b32 v2, v2 offset:8
  0690: s_waitcnt lgkmcnt(0)
  0694: v_cmp_lt_u32_e64 s[0:1], v3, v2
  069c: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
L_06a4:
  06a4: s_mov_b64 exec, s[10:11]
  06a8: s_mov_b64 s[0:1], exec
  06ac: v_cmpx_ne_u32_e32 0, v2
  06b0: s_cbranch_execz 20                                   ; -> L_0704
  06b4: v_mov_b32_e32 v2, 2
  06b8: v_mov_b32_e32 v3, 0
  06bc: v_perm_b32 v0, v0, v0, 0x1000504
  06c8: ds_add_rtn_u32 v3, v3, v2
  06d0: v_perm_b32 v2, v1, v1, 0x1000504
  06dc: v_mov_b32_e32 v1, v0
  06e0: s_waitcnt lgkmcnt(0)
  06e4: v_lshl_add_u32 v7, s16, 3, v3
  06ec: v_mov_b32_e32 v3, v2
  06f0: v_add_nc_u32_e32 v5, 1, v7
  06f4: buffer_store_format_d16_xyzw v[0:1], v7, s[12:15], 0 idxen
  06fc: buffer_store_format_d16_xyzw v[2:3], v5, s[12:15], 0 idxen
L_0704:
  0704: s_mov_b64 exec, s[0:1]
L_0708:
  0708: s_andn2_b64 exec, s[6:7], exec
  070c: s_cbranch_execz 0xa7                                 ; -> L_09ac
  0710: s_mov_b64 s[10:11], exec
  0714: v_cmpx_eq_u32_e32 2, v3
  0718: s_cbranch_execz 0x6a                                 ; -> L_08c4
  071c: s_waitcnt vmcnt(0)
  0720: v_mov_b32_e32 v2, 0
  0724: s_mov_b32 s0, 0xffff
  072c: v_or_b32_e32 v3, 1, v0
  0730: s_mov_b64 s[18:19], exec
  0734: ds_read_b32 v5, v2 offset:12
  073c: v_and_b32_sdwa v2, v1, s0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
  0744: s_waitcnt lgkmcnt(0)
  0748: v_cmp_gt_u32_e64 s[0:1], v2, v5
  0750: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
  0758: v_cmpx_eq_u32_e32 v2, v5
  075c: s_cbranch_execz 11                                   ; -> L_078c
  0760: v_mov_b32_e32 v4, 0
  0764: v_mov_b32_e32 v5, 1
  0768: ds_add_rtn_u32 v5, v4, v5 offset:4
  0770: ds_read_b32 v4, v4 offset:8
  0778: s_waitcnt lgkmcnt(0)
  077c: v_cmp_lt_u32_e64 s[0:1], v5, v4
  0784: v_cndmask_b32_e64 v4, 0, 1, s[0:1]
L_078c:
  078c: s_mov_b64 exec, s[18:19]
  0790: s_mov_b64 s[0:1], exec
  0794: v_cmpx_ne_u32_e32 0, v4
  0798: s_cbranch_execz 20                                   ; -> L_07ec
  079c: v_mov_b32_e32 v4, 2
  07a0: v_mov_b32_e32 v5, 0
  07a4: v_perm_b32 v3, v3, v3, 0x1000504
  07b0: ds_add_rtn_u32 v4, v5, v4
  07b8: v_perm_b32 v5, v2, v2, 0x1000504
  07c4: v_mov_b32_e32 v6, v5
  07c8: s_waitcnt lgkmcnt(0)
  07cc: v_lshl_add_u32 v2, s16, 3, v4
  07d4: v_mov_b32_e32 v4, v3
  07d8: v_add_nc_u32_e32 v7, 1, v2
  07dc: buffer_store_format_d16_xyzw v[3:4], v2, s[12:15], 0 idxen
  07e4: buffer_store_format_d16_xyzw v[5:6], v7, s[12:15], 0 idxen
L_07ec:
  07ec: s_mov_b64 exec, s[0:1]
  07f0: v_mov_b32_e32 v2, 0
  07f4: s_mov_b32 s0, 0xffff
  07fc: s_mov_b64 s[18:19], exec
  0800: v_and_b32_sdwa v4, s0, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  0808: v_and_b32_e32 v1, 0xff, v1
  0810: ds_read_b32 v3, v2 offset:12
  0818: s_waitcnt lgkmcnt(0)
  081c: v_cmp_gt_u32_e64 s[0:1], v4, v3
  0824: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
  082c: v_cmpx_eq_u32_e32 v4, v3
  0830: s_cbranch_execz 11                                   ; -> L_0860
  0834: v_mov_b32_e32 v2, 0
  0838: v_mov_b32_e32 v3, 1
  083c: ds_add_rtn_u32 v3, v2, v3 offset:4
  0844: ds_read_b32 v2, v2 offset:8
  084c: s_waitcnt lgkmcnt(0)
  0850: v_cmp_lt_u32_e64 s[0:1], v3, v2
  0858: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
L_0860:
  0860: s_mov_b64 exec, s[18:19]
  0864: s_mov_b64 s[0:1], exec
  0868: v_cmpx_ne_u32_e32 0, v2
  086c: s_cbranch_execz 20                                   ; -> L_08c0
  0870: v_mov_b32_e32 v2, 2
  0874: v_mov_b32_e32 v3, 0
  0878: v_perm_b32 v0, v0, v0, 0x1000504
  0884: ds_add_rtn_u32 v3, v3, v2
  088c: v_perm_b32 v2, v1, v1, 0x1000504
  0898: v_mov_b32_e32 v1, v0
  089c: s_waitcnt lgkmcnt(0)
  08a0: v_lshl_add_u32 v7, s16, 3, v3
  08a8: v_mov_b32_e32 v3, v2
  08ac: v_add_nc_u32_e32 v5, 1, v7
  08b0: buffer_store_format_d16_xyzw v[0:1], v7, s[12:15], 0 idxen
  08b8: buffer_store_format_d16_xyzw v[2:3], v5, s[12:15], 0 idxen
L_08c0:
  08c0: s_mov_b64 exec, s[0:1]
L_08c4:
  08c4: s_andn2_b64 exec, s[10:11], exec
  08c8: s_cbranch_execz 56                                   ; -> L_09ac
  08cc: s_mov_b64 s[18:19], exec
  08d0: v_cmpx_eq_u32_e32 1, v3
  08d4: s_cbranch_execz 53                                   ; -> L_09ac
  08d8: s_waitcnt vmcnt(0)
  08dc: v_mov_b32_e32 v2, 0
  08e0: s_mov_b32 s0, 0xffff
  08e8: s_mov_b64 s[20:21], exec
  08ec: v_and_b32_sdwa v4, s0, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  08f4: v_and_b32_e32 v1, 0xff, v1
  08fc: ds_read_b32 v3, v2 offset:12
  0904: s_waitcnt lgkmcnt(0)
  0908: v_cmp_gt_u32_e64 s[0:1], v4, v3
  0910: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
  0918: v_cmpx_eq_u32_e32 v4, v3
  091c: s_cbranch_execz 11                                   ; -> L_094c
  0920: v_mov_b32_e32 v2, 0
  0924: v_mov_b32_e32 v3, 1
  0928: ds_add_rtn_u32 v3, v2, v3 offset:4
  0930: ds_read_b32 v2, v2 offset:8
  0938: s_waitcnt lgkmcnt(0)
  093c: v_cmp_lt_u32_e64 s[0:1], v3, v2
  0944: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
L_094c:
  094c: s_mov_b64 exec, s[20:21]
  0950: s_mov_b64 s[0:1], exec
  0954: v_cmpx_ne_u32_e32 0, v2
  0958: s_cbranch_execz 20                                   ; -> L_09ac
  095c: v_mov_b32_e32 v2, 2
  0960: v_mov_b32_e32 v3, 0
  0964: v_perm_b32 v0, v0, v0, 0x1000504
  0970: ds_add_rtn_u32 v3, v3, v2
  0978: v_perm_b32 v2, v1, v1, 0x1000504
  0984: v_mov_b32_e32 v1, v0
  0988: s_waitcnt lgkmcnt(0)
  098c: v_lshl_add_u32 v7, s16, 3, v3
  0994: v_mov_b32_e32 v3, v2
  0998: v_add_nc_u32_e32 v5, 1, v7
  099c: buffer_store_format_d16_xyzw v[0:1], v7, s[12:15], 0 idxen
  09a4: buffer_store_format_d16_xyzw v[2:3], v5, s[12:15], 0 idxen
L_09ac:
  09ac: s_mov_b64 exec, s[2:3]
  09b0: s_waitcnt vmcnt(0), lgkmcnt(0)
  09b4: s_waitcnt_vscnt null, 0
  09b8: s_barrier
  09bc: s_and_saveexec_b64 s[0:1], vcc
  09c0: s_cbranch_execz 1                                    ; -> L_09c8
  09c4: s_branch 2                                           ; -> L_09d0
L_09c8:
  09c8: s_endpgm
  09cc: s_nop 0
L_09d0:
  09d0: v_mov_b32_e32 v0, 0
  09d4: s_load_dwordx4 s[0:3], s[4:5], 64
  09dc: s_lshl_b32 s4, s8, 3
  09e0: s_or_b32 s5, s4, 2
  09e4: ds_read2_b32 v[0:1], v0 offset1:1
  09ec: v_mov_b32_e32 v3, s5
  09f0: s_or_b32 s4, s4, 3
  09f4: s_waitcnt lgkmcnt(0)
  09f8: v_perm_b32 v1, v1, v1, 0x1000504
  0a04: v_perm_b32 v0, v0, v0, 0x1000504
  0a10: v_mov_b32_e32 v2, v1
  0a14: buffer_store_format_d16_xyzw v[1:2], v3, s[0:3], 0 idxen
  0a1c: v_mov_b32_e32 v1, v0
  0a20: v_mov_b32_e32 v2, s4
  0a24: buffer_store_format_d16_xyzw v[0:1], v2, s[0:3], 0 idxen
  0a2c: s_endpgm
