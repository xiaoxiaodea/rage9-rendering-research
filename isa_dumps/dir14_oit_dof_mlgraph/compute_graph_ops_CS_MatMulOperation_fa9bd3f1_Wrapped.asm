; ============================================================================
; SHADER: compute_graph_ops:CS_MatMulOperation_fa9bd3f1_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x15b4 (5196B, header) | INSNS: 937 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg=  1 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  2 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  6 stride=4 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  9 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=2 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x018
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_load_dwordx4 s[20:23], s[4:5], 96
  0014: s_waitcnt lgkmcnt(0)
  0018: s_buffer_load_dwordx4 s[56:59], s[20:23], 16
  0020: s_load_dwordx4 s[12:15], s[4:5], 64
  0028: s_waitcnt lgkmcnt(0)
  002c: s_lshl_b32 s42, s59, 8
  0030: s_add_i32 s0, s42, 0x100
  0038: s_min_u32 s19, s0, s57
  003c: s_cmp_ge_u32 s42, s19
  0040: s_cbranch_scc1 0x3cd                                 ; -> L_0f78
  0044: v_lshlrev_b32_e32 v11, 2, v1
  0048: s_buffer_load_dwordx2 s[8:9], s[20:23], 4
  0050: v_lshlrev_b32_e32 v14, 6, v1
  0054: s_load_dwordx4 s[24:27], s[4:5], null
  005c: s_load_dwordx4 s[28:31], s[4:5], 32
  0064: v_lshl_add_u32 v2, s2, 6, v11
  006c: v_lshlrev_b32_e32 v13, 2, v0
  0070: v_or_b32_e32 v16, 16, v14
  0074: v_or_b32_e32 v20, 32, v14
  0078: v_or_b32_e32 v24, 48, v14
  007c: v_or_b32_e32 v3, 1, v2
  0080: v_or_b32_e32 v4, 2, v2
  0084: v_or_b32_e32 v5, 3, v2
  0088: v_lshl_add_u32 v1, s6, 6, v13
  0090: v_add_lshl_u32 v15, v0, v14, 3
  0098: v_add_lshl_u32 v19, v0, v16, 3
  00a0: v_add_lshl_u32 v25, v0, v20, 3
  00a8: v_add_lshl_u32 v27, v0, v24, 3
  00b0: v_cmp_le_u32_e64 s[0:1], s56, v3
  00b8: v_mul_lo_u32 v22, s57, v3
  00c0: v_mov_b32_e32 v3, 0
  00c4: v_mul_lo_u32 v17, s57, v2
  00cc: v_mul_lo_u32 v26, s57, v4
  00d4: v_mul_lo_u32 v29, s57, v5
  00dc: v_cmp_le_u32_e64 s[2:3], s56, v4
  00e4: s_mov_b32 null, 0
  00e8: v_cmp_le_u32_e64 s[4:5], s56, v5
  00f0: v_cmp_le_u32_e32 vcc, s56, v2
  00f4: v_add_nc_u32_e32 v18, 0x2000, v15
  00fc: v_add_nc_u32_e32 v23, 0x2000, v19
  0104: v_add_nc_u32_e32 v28, 0x2000, v25
  010c: v_add_nc_u32_e32 v30, 0x2000, v27
  0114: v_cmp_le_u32_e64 s[6:7], s58, v1
  011c: v_mov_b32_e32 v4, v3
  0120: v_mov_b32_e32 v5, v3
  0124: v_mov_b32_e32 v6, v3
  0128: v_mov_b32_e32 v7, v3
  012c: v_mov_b32_e32 v8, v3
  0130: v_mov_b32_e32 v9, v3
  0134: v_mov_b32_e32 v10, v3
  0138: v_mov_b32_e32 v12, v3
  013c: v_mov_b32_e32 v21, v3
  0140: v_mov_b32_e32 v31, v3
  0144: v_mov_b32_e32 v32, v3
  0148: v_mov_b32_e32 v33, v3
  014c: v_mov_b32_e32 v34, v3
  0150: v_mov_b32_e32 v35, v3
  0154: v_mov_b32_e32 v36, v3
  0158: s_waitcnt lgkmcnt(0)
  015c: s_lshl_b32 s40, s8, 3
  0160: s_lshl_b32 s41, s9, 3
  0164: s_nop 0
L_0168:
  0168: v_add_nc_u32_e32 v47, s42, v13
  016c: v_mov_b32_e32 v43, 0
  0170: v_add_nc_u32_e32 v37, s42, v11
  0174: v_cmp_le_u32_e64 s[8:9], s57, v47
  017c: v_mov_b32_e32 v41, v43
  0180: v_mov_b32_e32 v40, v43
  0184: v_mov_b32_e32 v39, v43
  0188: s_or_b64 s[10:11], vcc, s[8:9]
  018c: s_xor_b64 s[10:11], s[10:11], -1
  0190: s_and_saveexec_b64 s[10:11], s[10:11]
  0194: s_cbranch_execz 74                                   ; -> L_02c0
  0198: v_sub_nc_u32_e32 v39, s57, v47
  019c: v_add_nc_u32_e32 v40, v47, v17
  01a0: s_mov_b64 s[32:33], exec
  01a4: v_min_u32_e32 v41, 4, v39
  01a8: v_cmpx_eq_u32_e32 4, v41
  01ac: s_cbranch_execz 14                                   ; -> L_01e8
  01b0: v_add_nc_u32_e32 v42, s40, v40
  01b4: v_or_b32_e32 v40, 1, v42
  01b8: v_or_b32_e32 v41, 2, v42
  01bc: buffer_load_format_d16_x v39, v42, s[24:27], 0 idxen
  01c4: v_or_b32_e32 v42, 3, v42
  01c8: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  01d0: buffer_load_format_d16_x v41, v41, s[24:27], 0 idxen
  01d8: buffer_load_format_d16_x v43, v42, s[24:27], 0 idxen
  01e0: s_waitcnt vmcnt(2)
  01e4: s_waitcnt vmcnt(1)
L_01e8:
  01e8: s_andn2_b64 exec, s[32:33], exec
  01ec: s_cbranch_execz 52                                   ; -> L_02c0
  01f0: s_mov_b64 s[34:35], exec
  01f4: v_cmpx_eq_u32_e32 3, v41
  01f8: s_cbranch_execz 13                                   ; -> L_0230
  01fc: s_nop 0
  0200: v_add_nc_u32_e32 v41, s40, v40
  0204: v_or_b32_e32 v40, 1, v41
  0208: s_nop 0
  020c: buffer_load_format_d16_x v39, v41, s[24:27], 0 idxen
  0214: v_or_b32_e32 v41, 2, v41
  0218: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0220: buffer_load_format_d16_x v41, v41, s[24:27], 0 idxen
  0228: s_waitcnt vmcnt(1)
  022c: s_waitcnt vmcnt(0)
L_0230:
  0230: s_andn2_b64 exec, s[34:35], exec
  0234: s_cbranch_execz 30                                   ; -> L_02b0
  0238: s_mov_b64 s[36:37], exec
  023c: v_cmpx_eq_u32_e32 2, v41
  0240: s_cbranch_execz 11                                   ; -> L_0270
  0244: s_nop 0
  0248: v_add_nc_u32_e32 v40, s40, v40
  024c: s_nop 0
  0250: s_nop 0
  0254: buffer_load_format_d16_x v39, v40, s[24:27], 0 idxen
  025c: v_or_b32_e32 v40, 1, v40
  0260: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0268: s_waitcnt vmcnt(0)
  026c: s_nop 0
L_0270:
  0270: s_andn2_b64 exec, s[36:37], exec
  0274: s_cbranch_execz 12                                   ; -> L_02a8
  0278: v_mov_b32_e32 v39, 0
  027c: s_mov_b64 s[38:39], exec
  0280: v_cmpx_eq_u32_e32 1, v41
  0284: s_cbranch_execz 6                                    ; -> L_02a0
  0288: v_add_nc_u32_e32 v39, s40, v40
  028c: s_nop 0
  0290: s_nop 0
  0294: buffer_load_format_d16_x v39, v39, s[24:27], 0 idxen
  029c: s_nop 0
L_02a0:
  02a0: s_mov_b64 exec, s[38:39]
  02a4: v_mov_b32_e32 v40, 0
L_02a8:
  02a8: s_mov_b64 exec, s[36:37]
  02ac: v_mov_b32_e32 v41, 0
L_02b0:
  02b0: s_mov_b64 exec, s[34:35]
  02b4: s_waitcnt vmcnt(0)
  02b8: v_mov_b32_e32 v43, 0
  02bc: s_nop 0
L_02c0:
  02c0: s_mov_b64 exec, s[10:11]
  02c4: v_mov_b32_e32 v42, 0
  02c8: s_waitcnt vmcnt(2)
  02cc: v_pack_b32_f16 v44, v39, v40
  02d4: s_waitcnt vmcnt(0)
  02d8: v_pack_b32_f16 v43, v41, v43
  02e0: s_or_b64 s[10:11], s[0:1], s[8:9]
  02e4: v_mov_b32_e32 v41, v42
  02e8: v_mov_b32_e32 v40, v42
  02ec: v_mov_b32_e32 v39, v42
  02f0: s_xor_b64 s[10:11], s[10:11], -1
  02f4: ds_write2_b32 v18, v44, v43 offset1:1
  02fc: s_and_saveexec_b64 s[10:11], s[10:11]
  0300: s_cbranch_execz 75                                   ; -> L_0430
  0304: s_nop 0
  0308: v_sub_nc_u32_e32 v39, s57, v47
  030c: v_add_nc_u32_e32 v40, v47, v22
  0310: s_mov_b64 s[32:33], exec
  0314: v_min_u32_e32 v41, 4, v39
  0318: v_cmpx_eq_u32_e32 4, v41
  031c: s_cbranch_execz 14                                   ; -> L_0358
  0320: v_add_nc_u32_e32 v42, s40, v40
  0324: v_add_nc_u32_e32 v40, 1, v42
  0328: v_add_nc_u32_e32 v41, 2, v42
  032c: buffer_load_format_d16_x v39, v42, s[24:27], 0 idxen
  0334: v_add_nc_u32_e32 v42, 3, v42
  0338: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0340: buffer_load_format_d16_x v41, v41, s[24:27], 0 idxen
  0348: buffer_load_format_d16_x v42, v42, s[24:27], 0 idxen
  0350: s_waitcnt vmcnt(2)
  0354: s_waitcnt vmcnt(1)
L_0358:
  0358: s_andn2_b64 exec, s[32:33], exec
  035c: s_cbranch_execz 52                                   ; -> L_0430
  0360: s_mov_b64 s[34:35], exec
  0364: v_cmpx_eq_u32_e32 3, v41
  0368: s_cbranch_execz 13                                   ; -> L_03a0
  036c: s_nop 0
  0370: v_add_nc_u32_e32 v41, s40, v40
  0374: v_add_nc_u32_e32 v40, 1, v41
  0378: s_nop 0
  037c: buffer_load_format_d16_x v39, v41, s[24:27], 0 idxen
  0384: v_add_nc_u32_e32 v41, 2, v41
  0388: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0390: buffer_load_format_d16_x v41, v41, s[24:27], 0 idxen
  0398: s_waitcnt vmcnt(1)
  039c: s_waitcnt vmcnt(0)
L_03a0:
  03a0: s_andn2_b64 exec, s[34:35], exec
  03a4: s_cbranch_execz 30                                   ; -> L_0420
  03a8: s_mov_b64 s[36:37], exec
  03ac: v_cmpx_eq_u32_e32 2, v41
  03b0: s_cbranch_execz 11                                   ; -> L_03e0
  03b4: s_nop 0
  03b8: v_add_nc_u32_e32 v40, s40, v40
  03bc: s_nop 0
  03c0: s_nop 0
  03c4: buffer_load_format_d16_x v39, v40, s[24:27], 0 idxen
  03cc: v_add_nc_u32_e32 v40, 1, v40
  03d0: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  03d8: s_waitcnt vmcnt(0)
  03dc: s_nop 0
L_03e0:
  03e0: s_andn2_b64 exec, s[36:37], exec
  03e4: s_cbranch_execz 12                                   ; -> L_0418
  03e8: v_mov_b32_e32 v39, 0
  03ec: s_mov_b64 s[38:39], exec
  03f0: v_cmpx_eq_u32_e32 1, v41
  03f4: s_cbranch_execz 6                                    ; -> L_0410
  03f8: v_add_nc_u32_e32 v39, s40, v40
  03fc: s_nop 0
  0400: s_nop 0
  0404: buffer_load_format_d16_x v39, v39, s[24:27], 0 idxen
  040c: s_nop 0
L_0410:
  0410: s_mov_b64 exec, s[38:39]
  0414: v_mov_b32_e32 v40, 0
L_0418:
  0418: s_mov_b64 exec, s[36:37]
  041c: v_mov_b32_e32 v41, 0
L_0420:
  0420: s_mov_b64 exec, s[34:35]
  0424: s_waitcnt vmcnt(0)
  0428: v_mov_b32_e32 v42, 0
  042c: s_nop 0
L_0430:
  0430: s_mov_b64 exec, s[10:11]
  0434: v_mov_b32_e32 v43, 0
  0438: s_waitcnt vmcnt(2)
  043c: v_pack_b32_f16 v44, v39, v40
  0444: s_waitcnt vmcnt(0)
  0448: v_pack_b32_f16 v42, v41, v42
  0450: s_or_b64 s[10:11], s[2:3], s[8:9]
  0454: v_mov_b32_e32 v41, v43
  0458: v_mov_b32_e32 v40, v43
  045c: v_mov_b32_e32 v39, v43
  0460: s_xor_b64 s[10:11], s[10:11], -1
  0464: ds_write2_b32 v23, v44, v42 offset1:1
  046c: s_and_saveexec_b64 s[10:11], s[10:11]
  0470: s_cbranch_execz 75                                   ; -> L_05a0
  0474: s_nop 0
  0478: v_sub_nc_u32_e32 v39, s57, v47
  047c: v_add_nc_u32_e32 v40, v47, v26
  0480: s_mov_b64 s[32:33], exec
  0484: v_min_u32_e32 v41, 4, v39
  0488: v_cmpx_eq_u32_e32 4, v41
  048c: s_cbranch_execz 14                                   ; -> L_04c8
  0490: v_add_nc_u32_e32 v42, s40, v40
  0494: v_or_b32_e32 v40, 1, v42
  0498: v_add_nc_u32_e32 v41, 2, v42
  049c: buffer_load_format_d16_x v39, v42, s[24:27], 0 idxen
  04a4: v_add_nc_u32_e32 v42, 3, v42
  04a8: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  04b0: buffer_load_format_d16_x v41, v41, s[24:27], 0 idxen
  04b8: buffer_load_format_d16_x v43, v42, s[24:27], 0 idxen
  04c0: s_waitcnt vmcnt(1)
  04c4: s_nop 0
L_04c8:
  04c8: s_andn2_b64 exec, s[32:33], exec
  04cc: s_cbranch_execz 52                                   ; -> L_05a0
  04d0: s_mov_b64 s[34:35], exec
  04d4: v_cmpx_eq_u32_e32 3, v41
  04d8: s_cbranch_execz 13                                   ; -> L_0510
  04dc: s_nop 0
  04e0: v_add_nc_u32_e32 v41, s40, v40
  04e4: v_or_b32_e32 v40, 1, v41
  04e8: s_nop 0
  04ec: buffer_load_format_d16_x v39, v41, s[24:27], 0 idxen
  04f4: v_add_nc_u32_e32 v41, 2, v41
  04f8: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0500: buffer_load_format_d16_x v41, v41, s[24:27], 0 idxen
  0508: s_waitcnt vmcnt(0)
  050c: s_nop 0
L_0510:
  0510: s_andn2_b64 exec, s[34:35], exec
  0514: s_cbranch_execz 30                                   ; -> L_0590
  0518: s_mov_b64 s[36:37], exec
  051c: v_cmpx_eq_u32_e32 2, v41
  0520: s_cbranch_execz 11                                   ; -> L_0550
  0524: s_nop 0
  0528: v_add_nc_u32_e32 v40, s40, v40
  052c: s_nop 0
  0530: s_nop 0
  0534: buffer_load_format_d16_x v39, v40, s[24:27], 0 idxen
  053c: v_or_b32_e32 v40, 1, v40
  0540: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0548: s_waitcnt vmcnt(0)
  054c: s_nop 0
L_0550:
  0550: s_andn2_b64 exec, s[36:37], exec
  0554: s_cbranch_execz 12                                   ; -> L_0588
  0558: v_mov_b32_e32 v39, 0
  055c: s_mov_b64 s[38:39], exec
  0560: v_cmpx_eq_u32_e32 1, v41
  0564: s_cbranch_execz 6                                    ; -> L_0580
  0568: v_add_nc_u32_e32 v39, s40, v40
  056c: s_nop 0
  0570: s_nop 0
  0574: buffer_load_format_d16_x v39, v39, s[24:27], 0 idxen
  057c: s_nop 0
L_0580:
  0580: s_mov_b64 exec, s[38:39]
  0584: v_mov_b32_e32 v40, 0
L_0588:
  0588: s_mov_b64 exec, s[36:37]
  058c: v_mov_b32_e32 v41, 0
L_0590:
  0590: s_mov_b64 exec, s[34:35]
  0594: s_waitcnt vmcnt(0)
  0598: v_mov_b32_e32 v43, 0
  059c: s_nop 0
L_05a0:
  05a0: s_mov_b64 exec, s[10:11]
  05a4: v_mov_b32_e32 v42, 0
  05a8: s_waitcnt vmcnt(2)
  05ac: v_pack_b32_f16 v46, v39, v40
  05b4: s_waitcnt vmcnt(0)
  05b8: v_pack_b32_f16 v43, v41, v43
  05c0: s_or_b64 s[8:9], s[4:5], s[8:9]
  05c4: v_mov_b32_e32 v41, v42
  05c8: v_mov_b32_e32 v40, v42
  05cc: v_mov_b32_e32 v39, v42
  05d0: s_xor_b64 s[8:9], s[8:9], -1
  05d4: ds_write2_b32 v28, v46, v43 offset1:1
  05dc: s_and_saveexec_b64 s[8:9], s[8:9]
  05e0: s_cbranch_execz 77                                   ; -> L_0718
  05e4: s_nop 0
  05e8: v_sub_nc_u32_e32 v39, s57, v47
  05ec: v_add_nc_u32_e32 v38, v47, v29
  05f0: s_mov_b64 s[10:11], exec
  05f4: v_min_u32_e32 v40, 4, v39
  05f8: v_cmpx_eq_u32_e32 4, v40
  05fc: s_cbranch_execz 14                                   ; -> L_0638
  0600: v_add_nc_u32_e32 v38, s40, v38
  0604: v_add_nc_u32_e32 v40, 1, v38
  0608: v_add_nc_u32_e32 v41, 2, v38
  060c: buffer_load_format_d16_x v39, v38, s[24:27], 0 idxen
  0614: v_add_nc_u32_e32 v38, 3, v38
  0618: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0620: buffer_load_format_d16_x v41, v41, s[24:27], 0 idxen
  0628: buffer_load_format_d16_x v42, v38, s[24:27], 0 idxen
  0630: s_waitcnt vmcnt(2)
  0634: s_nop 0
L_0638:
  0638: s_andn2_b64 exec, s[10:11], exec
  063c: s_cbranch_execz 54                                   ; -> L_0718
  0640: s_mov_b64 s[32:33], exec
  0644: v_cmpx_eq_u32_e32 3, v40
  0648: s_cbranch_execz 13                                   ; -> L_0680
  064c: s_nop 0
  0650: v_add_nc_u32_e32 v38, s40, v38
  0654: v_add_nc_u32_e32 v40, 1, v38
  0658: s_nop 0
  065c: buffer_load_format_d16_x v39, v38, s[24:27], 0 idxen
  0664: v_add_nc_u32_e32 v38, 2, v38
  0668: buffer_load_format_d16_x v40, v40, s[24:27], 0 idxen
  0670: buffer_load_format_d16_x v41, v38, s[24:27], 0 idxen
  0678: s_waitcnt vmcnt(1)
  067c: s_nop 0
L_0680:
  0680: s_andn2_b64 exec, s[32:33], exec
  0684: s_cbranch_execz 32                                   ; -> L_0708
  0688: s_mov_b64 s[34:35], exec
  068c: v_cmpx_eq_u32_e32 2, v40
  0690: s_cbranch_execz 11                                   ; -> L_06c0
  0694: s_nop 0
  0698: v_add_nc_u32_e32 v38, s40, v38
  069c: s_nop 0
  06a0: s_nop 0
  06a4: buffer_load_format_d16_x v39, v38, s[24:27], 0 idxen
  06ac: v_add_nc_u32_e32 v38, 1, v38
  06b0: buffer_load_format_d16_x v40, v38, s[24:27], 0 idxen
  06b8: s_waitcnt vmcnt(0)
  06bc: s_nop 0
L_06c0:
  06c0: s_andn2_b64 exec, s[34:35], exec
  06c4: s_cbranch_execz 12                                   ; -> L_06f8
  06c8: v_mov_b32_e32 v39, 0
  06cc: s_mov_b64 s[36:37], exec
  06d0: v_cmpx_eq_u32_e32 1, v40
  06d4: s_cbranch_execz 6                                    ; -> L_06f0
  06d8: v_add_nc_u32_e32 v38, s40, v38
  06dc: s_nop 0
  06e0: s_nop 0
  06e4: buffer_load_format_d16_x v39, v38, s[24:27], 0 idxen
  06ec: s_nop 0
L_06f0:
  06f0: s_mov_b64 exec, s[36:37]
  06f4: v_mov_b32_e32 v40, 0
L_06f8:
  06f8: s_mov_b64 exec, s[34:35]
  06fc: s_waitcnt vmcnt(0)
  0700: v_mov_b32_e32 v41, 0
  0704: s_nop 0
L_0708:
  0708: s_mov_b64 exec, s[32:33]
  070c: s_waitcnt vmcnt(0)
  0710: v_mov_b32_e32 v42, 0
  0714: s_nop 0
L_0718:
  0718: s_mov_b64 exec, s[8:9]
  071c: v_mov_b32_e32 v38, 0
  0720: v_cmp_le_u32_e64 s[8:9], s57, v37
  0728: s_waitcnt vmcnt(0)
  072c: v_pack_b32_f16 v45, v41, v42
  0734: v_pack_b32_f16 v39, v39, v40
  073c: v_mov_b32_e32 v41, v38
  0740: v_mov_b32_e32 v42, v38
  0744: v_mov_b32_e32 v40, v38
  0748: s_or_b64 s[8:9], s[6:7], s[8:9]
  074c: ds_write2_b32 v30, v39, v45 offset1:1
  0754: s_xor_b64 s[8:9], s[8:9], -1
  0758: s_and_saveexec_b64 s[8:9], s[8:9]
  075c: s_cbranch_execz 16                                   ; -> L_07a0
  0760: v_mul_lo_u32 v38, v37, s58
  0768: v_add3_u32 v38, v38, v1, s41
  0770: v_or_b32_e32 v39, 1, v38
  0774: buffer_load_format_d16_x v40, v38, s[28:31], 0 idxen
  077c: buffer_load_format_d16_x v42, v39, s[28:31], 0 idxen
  0784: v_or_b32_e32 v39, 2, v38
  0788: v_or_b32_e32 v38, 3, v38
  078c: buffer_load_format_d16_x v41, v39, s[28:31], 0 idxen
  0794: buffer_load_format_d16_x v38, v38, s[28:31], 0 idxen
  079c: s_nop 0
L_07a0:
  07a0: s_mov_b64 exec, s[8:9]
  07a4: v_or_b32_e32 v43, 1, v37
  07a8: v_mov_b32_e32 v39, 0
  07ac: s_waitcnt vmcnt(0)
  07b0: v_pack_b32_f16 v46, v41, v38
  07b8: v_pack_b32_f16 v40, v40, v42
  07c0: v_cmp_le_u32_e64 s[8:9], s57, v43
  07c8: v_mov_b32_e32 v38, v39
  07cc: v_mov_b32_e32 v41, v39
  07d0: v_mov_b32_e32 v42, v39
  07d4: ds_write2_b32 v15, v40, v46 offset1:1
  07dc: s_or_b64 s[8:9], s[6:7], s[8:9]
  07e0: s_xor_b64 s[8:9], s[8:9], -1
  07e4: s_and_saveexec_b64 s[8:9], s[8:9]
  07e8: s_cbranch_execz 17                                   ; -> L_0830
  07ec: s_nop 0
  07f0: v_mul_lo_u32 v38, v43, s58
  07f8: v_add3_u32 v39, v38, v1, s41
  0800: v_add_nc_u32_e32 v40, 1, v39
  0804: buffer_load_format_d16_x v38, v39, s[28:31], 0 idxen
  080c: buffer_load_format_d16_x v41, v40, s[28:31], 0 idxen
  0814: v_add_nc_u32_e32 v40, 2, v39
  0818: v_add_nc_u32_e32 v39, 3, v39
  081c: buffer_load_format_d16_x v42, v40, s[28:31], 0 idxen
  0824: buffer_load_format_d16_x v39, v39, s[28:31], 0 idxen
  082c: s_nop 0
L_0830:
  0830: s_mov_b64 exec, s[8:9]
  0834: v_or_b32_e32 v43, 2, v37
  0838: v_mov_b32_e32 v40, 0
  083c: s_waitcnt vmcnt(2)
  0840: v_pack_b32_f16 v44, v38, v41
  0848: s_waitcnt vmcnt(0)
  084c: v_pack_b32_f16 v42, v42, v39
  0854: v_cmp_le_u32_e64 s[8:9], s57, v43
  085c: v_mov_b32_e32 v38, v40
  0860: v_mov_b32_e32 v39, v40
  0864: v_mov_b32_e32 v41, v40
  0868: ds_write2_b32 v19, v44, v42 offset1:1
  0870: s_or_b64 s[8:9], s[6:7], s[8:9]
  0874: s_xor_b64 s[8:9], s[8:9], -1
  0878: s_and_saveexec_b64 s[8:9], s[8:9]
  087c: s_cbranch_execz 16                                   ; -> L_08c0
  0880: v_mul_lo_u32 v38, v43, s58
  0888: v_add_nc_u32_e32 v39, v38, v1
  088c: v_add_nc_u32_e32 v40, s41, v39
  0890: v_or_b32_e32 v39, 1, v39
  0894: v_add_nc_u32_e32 v41, 2, v40
  0898: v_add_nc_u32_e32 v39, s41, v39
  089c: buffer_load_format_d16_x v38, v40, s[28:31], 0 idxen
  08a4: v_add_nc_u32_e32 v40, 3, v40
  08a8: buffer_load_format_d16_x v41, v41, s[28:31], 0 idxen
  08b0: buffer_load_format_d16_x v39, v39, s[28:31], 0 idxen
  08b8: buffer_load_format_d16_x v40, v40, s[28:31], 0 idxen
L_08c0:
  08c0: s_mov_b64 exec, s[8:9]
  08c4: v_or_b32_e32 v42, 3, v37
  08c8: v_mov_b32_e32 v46, 0
  08cc: s_waitcnt vmcnt(1)
  08d0: v_pack_b32_f16 v44, v38, v39
  08d8: s_waitcnt vmcnt(0)
  08dc: v_pack_b32_f16 v43, v41, v40
  08e4: v_cmp_le_u32_e64 s[8:9], s57, v42
  08ec: v_mov_b32_e32 v37, v46
  08f0: v_mov_b32_e32 v38, v46
  08f4: v_mov_b32_e32 v39, v46
  08f8: ds_write2_b32 v25, v44, v43 offset1:1
  0900: s_or_b64 s[8:9], s[6:7], s[8:9]
  0904: s_xor_b64 s[8:9], s[8:9], -1
  0908: s_and_saveexec_b64 s[8:9], s[8:9]
  090c: s_cbranch_execz 16                                   ; -> L_0950
  0910: v_mul_lo_u32 v39, v42, s58
  0918: v_add3_u32 v40, v39, v1, s41
  0920: v_add_nc_u32_e32 v38, 1, v40
  0924: v_add_nc_u32_e32 v39, 2, v40
  0928: buffer_load_format_d16_x v37, v40, s[28:31], 0 idxen
  0930: v_add_nc_u32_e32 v40, 3, v40
  0934: buffer_load_format_d16_x v38, v38, s[28:31], 0 idxen
  093c: buffer_load_format_d16_x v39, v39, s[28:31], 0 idxen
  0944: buffer_load_format_d16_x v46, v40, s[28:31], 0 idxen
  094c: s_nop 0
L_0950:
  0950: s_mov_b64 exec, s[8:9]
  0954: s_waitcnt vmcnt(0)
  0958: v_pack_b32_f16 v42, v39, v46
  0960: v_pack_b32_f16 v37, v37, v38
  0968: s_mov_b32 s9, 0
  096c: ds_write2_b32 v27, v37, v42 offset1:1
  0974: s_waitcnt lgkmcnt(0)
  0978: s_barrier
  097c: s_nop 0
L_0980:
  0980: v_add_lshl_u32 v47, s9, v14, 3
  0988: s_lshl_b32 s8, s9, 6
  098c: v_mov_b32_e32 v50, 0x1000504
  0994: v_add_lshl_u32 v49, v0, s8, 3
  099c: v_add_nc_u32_e32 v45, 0x2000, v47
  09a4: v_add_nc_u32_e32 v47, 0x2008, v47
  09ac: ds_read2_b32 v[37:38], v49 offset1:1
  09b4: ds_read2_b32 v[39:40], v49 offset0:32 offset1:33
  09bc: ds_read2_b32 v[45:46], v45 offset1:1
  09c4: ds_read2_b32 v[43:44], v49 offset0:64 offset1:65
  09cc: ds_read2_b32 v[60:61], v49 offset0:96 offset1:97
  09d4: ds_read2_b32 v[47:48], v47 offset1:1
  09dc: s_waitcnt lgkmcnt(3)
  09e0: v_perm_b32 v51, v45, v46, v50
  09e8: v_perm_b32 v45, v45, v46, 0x3020706
  09f4: s_waitcnt lgkmcnt(1)
  09f8: v_perm_b32 v46, v39, v60, v50
  0a00: v_perm_b32 v52, v37, v43, v50
  0a08: v_perm_b32 v55, v40, v61, v50
  0a10: v_perm_b32 v57, v38, v44, 0x3020706
  0a1c: v_pk_mul_f16 v53, v45, v46
  0a24: v_pk_fma_f16 v53, v51, v52, v53
  0a2c: v_add_f16_sdwa v53, v53, v53 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0a34: v_add_f16_e32 v36, v53, v36
  0a38: v_perm_b32 v53, v37, v43, 0x3020706
  0a44: v_perm_b32 v43, v39, v60, 0x3020706
  0a50: v_pk_mul_f16 v54, v45, v43
  0a58: v_pk_fma_f16 v37, v51, v53, v54
  0a60: v_perm_b32 v54, v38, v44, v50
  0a68: v_perm_b32 v44, v40, v61, 0x3020706
  0a74: v_add_f16_sdwa v37, v37, v37 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0a7c: v_add_f16_e32 v35, v37, v35
  0a80: v_pk_mul_f16 v37, v45, v55
  0a88: v_pk_fma_f16 v37, v51, v54, v37
  0a90: v_add_f16_sdwa v37, v37, v37 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0a98: v_add_f16_e32 v56, v37, v34
  0a9c: v_pk_mul_f16 v34, v45, v44
  0aa4: v_add_lshl_u32 v37, s9, v16, 3
  0aac: v_pk_fma_f16 v34, v51, v57, v34
  0ab4: v_add_f16_sdwa v34, v34, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0abc: v_add_f16_e32 v45, v34, v33
  0ac0: v_add_nc_u32_e32 v33, 0x2000, v37
  0ac8: v_add_nc_u32_e32 v37, 0x2008, v37
  0ad0: ds_read2_b32 v[33:34], v33 offset1:1
  0ad8: ds_read2_b32 v[37:38], v37 offset1:1
  0ae0: s_waitcnt lgkmcnt(1)
  0ae4: v_perm_b32 v39, v33, v34, v50
  0aec: v_perm_b32 v33, v33, v34, 0x3020706
  0af8: v_pk_mul_f16 v34, v33, v46
  0b00: v_pk_mul_f16 v41, v33, v55
  0b08: v_pk_fma_f16 v34, v39, v52, v34
  0b10: v_add_f16_sdwa v34, v34, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0b18: v_add_f16_e32 v51, v34, v32
  0b1c: v_pk_mul_f16 v32, v33, v43
  0b24: v_pk_mul_f16 v34, v33, v44
  0b2c: v_add_lshl_u32 v33, s9, v20, 3
  0b34: v_pk_fma_f16 v32, v39, v53, v32
  0b3c: v_add_f16_sdwa v32, v32, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0b44: v_add_f16_e32 v58, v32, v31
  0b48: v_pk_fma_f16 v31, v39, v54, v41
  0b50: v_add_f16_sdwa v31, v31, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0b58: v_add_f16_e32 v21, v31, v21
  0b5c: v_pk_fma_f16 v31, v39, v57, v34
  0b64: v_add_f16_sdwa v31, v31, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0b6c: v_add_f16_e32 v63, v31, v12
  0b70: v_add_nc_u32_e32 v31, 0x2000, v33
  0b78: v_add_nc_u32_e32 v33, 0x2008, v33
  0b80: ds_read2_b32 v[31:32], v31 offset1:1
  0b88: ds_read2_b32 v[39:40], v33 offset1:1
  0b90: s_waitcnt lgkmcnt(1)
  0b94: v_perm_b32 v41, v31, v32, 0x3020706
  0ba0: v_perm_b32 v33, v31, v32, v50
  0ba8: v_pk_mul_f16 v59, v41, v46
  0bb0: v_pk_mul_f16 v12, v41, v55
  0bb8: v_pk_fma_f16 v32, v33, v52, v59
  0bc0: v_add_f16_sdwa v32, v32, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0bc8: v_add_f16_e32 v59, v32, v10
  0bcc: v_pk_mul_f16 v10, v41, v43
  0bd4: v_perm_b32 v32, v47, v48, 0x3020706
  0be0: v_pk_fma_f16 v10, v33, v53, v10
  0be8: v_add_f16_sdwa v10, v10, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0bf0: v_add_f16_e32 v60, v10, v9
  0bf4: v_pk_fma_f16 v9, v33, v54, v12
  0bfc: v_add_f16_sdwa v9, v9, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0c04: v_add_f16_e32 v61, v9, v8
  0c08: v_pk_mul_f16 v8, v41, v44
  0c10: v_add_lshl_u32 v9, s9, v24, 3
  0c18: s_add_i32 s9, s9, 2
  0c1c: s_cmp_eq_u32 s9, 16
  0c20: v_pk_fma_f16 v8, v33, v57, v8
  0c28: v_add_f16_sdwa v8, v8, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0c30: v_add_f16_e32 v62, v8, v7
  0c34: v_add_nc_u32_e32 v7, 0x2000, v9
  0c3c: v_add_nc_u32_e32 v9, 0x2008, v9
  0c44: ds_read2_b32 v[7:8], v7 offset1:1
  0c4c: ds_read2_b32 v[41:42], v9 offset1:1
  0c54: s_waitcnt lgkmcnt(1)
  0c58: v_perm_b32 v33, v7, v8, 0x3020706
  0c64: v_perm_b32 v9, v7, v8, v50
  0c6c: v_pk_mul_f16 v31, v33, v46
  0c74: v_pk_fma_f16 v8, v9, v52, v31
  0c7c: v_pk_mul_f16 v31, v33, v55
  0c84: v_add_f16_sdwa v8, v8, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0c8c: v_add_f16_e32 v46, v8, v6
  0c90: v_pk_mul_f16 v6, v33, v43
  0c98: v_pk_fma_f16 v6, v9, v53, v6
  0ca0: v_add_f16_sdwa v6, v6, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0ca8: v_add_f16_e32 v43, v6, v5
  0cac: v_pk_fma_f16 v5, v9, v54, v31
  0cb4: v_perm_b32 v31, v47, v48, v50
  0cbc: v_add_f16_sdwa v5, v5, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0cc4: v_add_f16_e32 v52, v5, v4
  0cc8: v_pk_mul_f16 v4, v33, v44
  0cd0: v_pk_fma_f16 v4, v9, v57, v4
  0cd8: v_add_f16_sdwa v4, v4, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0ce0: v_add_f16_e32 v44, v4, v3
  0ce4: ds_read2_b32 v[3:4], v49 offset0:128 offset1:129
  0cec: ds_read2_b32 v[5:6], v49 offset0:160 offset1:161
  0cf4: ds_read2_b32 v[8:9], v49 offset0:192 offset1:193
  0cfc: ds_read2_b32 v[54:55], v49 offset0:224 offset1:225
  0d04: s_waitcnt lgkmcnt(1)
  0d08: v_perm_b32 v49, v3, v8, v50
  0d10: s_waitcnt lgkmcnt(0)
  0d14: v_perm_b32 v47, v5, v54, v50
  0d1c: v_perm_b32 v5, v5, v54, 0x3020706
  0d28: v_perm_b32 v3, v3, v8, 0x3020706
  0d34: v_perm_b32 v53, v6, v55, v50
  0d3c: v_perm_b32 v55, v6, v55, 0x3020706
  0d48: v_pk_mul_f16 v34, v32, v47
  0d50: v_perm_b32 v57, v4, v9, v50
  0d58: v_perm_b32 v54, v4, v9, 0x3020706
  0d64: v_perm_b32 v6, v37, v38, 0x3020706
  0d70: v_pk_mul_f16 v4, v32, v55
  0d78: v_pk_fma_f16 v33, v31, v49, v34
  0d80: v_pk_mul_f16 v34, v32, v5
  0d88: v_pk_fma_f16 v4, v31, v54, v4
  0d90: v_add_f16_sdwa v33, v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0d98: v_pk_fma_f16 v7, v31, v3, v34
  0da0: v_add_f16_sdwa v4, v4, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0da8: v_add_f16_e32 v36, v33, v36
  0dac: v_add_f16_sdwa v34, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0db4: v_add_f16_e32 v33, v4, v45
  0db8: v_perm_b32 v4, v37, v38, v50
  0dc0: v_add_f16_e32 v35, v34, v35
  0dc4: v_pk_mul_f16 v34, v32, v53
  0dcc: v_pk_fma_f16 v7, v31, v57, v34
  0dd4: v_add_f16_sdwa v7, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0ddc: v_add_f16_e32 v34, v7, v56
  0de0: v_pk_mul_f16 v7, v6, v47
  0de8: v_pk_fma_f16 v7, v4, v49, v7
  0df0: v_add_f16_sdwa v10, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0df8: v_add_f16_e32 v32, v10, v51
  0dfc: v_pk_mul_f16 v10, v6, v5
  0e04: v_pk_fma_f16 v7, v4, v3, v10
  0e0c: v_add_f16_sdwa v7, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0e14: v_add_f16_e32 v31, v7, v58
  0e18: v_pk_mul_f16 v7, v6, v53
  0e20: v_pk_fma_f16 v7, v4, v57, v7
  0e28: v_add_f16_sdwa v7, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0e30: v_add_f16_e32 v21, v7, v21
  0e34: v_pk_mul_f16 v7, v6, v55
  0e3c: v_perm_b32 v6, v39, v40, 0x3020706
  0e48: v_pk_fma_f16 v4, v4, v54, v7
  0e50: v_pk_mul_f16 v7, v6, v47
  0e58: v_pk_mul_f16 v38, v6, v5
  0e60: v_add_f16_sdwa v4, v4, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0e68: v_add_f16_e32 v12, v4, v63
  0e6c: v_perm_b32 v4, v39, v40, v50
  0e74: v_perm_b32 v50, v41, v42, v50
  0e7c: v_pk_fma_f16 v7, v4, v49, v7
  0e84: v_add_f16_sdwa v10, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0e8c: v_pk_fma_f16 v7, v4, v3, v38
  0e94: v_perm_b32 v38, v41, v42, 0x3020706
  0ea0: v_add_f16_e32 v10, v10, v59
  0ea4: v_add_f16_sdwa v7, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0eac: v_add_f16_e32 v9, v7, v60
  0eb0: v_pk_mul_f16 v7, v6, v53
  0eb8: v_pk_fma_f16 v7, v4, v57, v7
  0ec0: v_add_f16_sdwa v7, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0ec8: v_add_f16_e32 v8, v7, v61
  0ecc: v_pk_mul_f16 v7, v6, v55
  0ed4: v_pk_fma_f16 v4, v4, v54, v7
  0edc: v_add_f16_sdwa v4, v4, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0ee4: v_add_f16_e32 v7, v4, v62
  0ee8: v_pk_mul_f16 v4, v38, v47
  0ef0: v_pk_fma_f16 v4, v50, v49, v4
  0ef8: v_add_f16_sdwa v4, v4, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0f00: v_add_f16_e32 v6, v4, v46
  0f04: v_pk_mul_f16 v4, v38, v5
  0f0c: v_pk_fma_f16 v3, v50, v3, v4
  0f14: v_add_f16_sdwa v42, v3, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0f1c: v_pk_mul_f16 v3, v38, v53
  0f24: v_add_f16_e32 v5, v42, v43
  0f28: v_pk_fma_f16 v3, v50, v57, v3
  0f30: v_add_f16_sdwa v3, v3, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0f38: v_add_f16_e32 v4, v3, v52
  0f3c: v_pk_mul_f16 v3, v38, v55
  0f44: v_pk_fma_f16 v3, v50, v54, v3
  0f4c: v_add_f16_sdwa v3, v3, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0f54: v_add_f16_e32 v3, v3, v44
  0f58: s_cbranch_scc0 -375                                  ; -> L_0980
  0f5c: s_nop 0
  0f60: s_waitcnt lgkmcnt(0)
  0f64: s_barrier
  0f68: s_add_i32 s42, s42, 64
  0f6c: s_cmp_ge_u32 s42, s19
  0f70: s_cbranch_scc0 -899                                  ; -> L_0168
  0f74: s_branch 22                                          ; -> L_0fd0
L_0f78:
  0f78: v_mov_b32_e32 v3, 0
  0f7c: v_lshlrev_b32_e32 v1, 2, v1
  0f80: v_lshlrev_b32_e32 v0, 2, v0
  0f84: v_mov_b32_e32 v4, v3
  0f88: v_lshl_add_u32 v2, s2, 6, v1
  0f90: v_lshl_add_u32 v1, s6, 6, v0
  0f98: v_mov_b32_e32 v5, v3
  0f9c: v_mov_b32_e32 v6, v3
  0fa0: v_mov_b32_e32 v7, v3
  0fa4: v_mov_b32_e32 v8, v3
  0fa8: v_mov_b32_e32 v9, v3
  0fac: v_mov_b32_e32 v10, v3
  0fb0: v_mov_b32_e32 v12, v3
  0fb4: v_mov_b32_e32 v21, v3
  0fb8: v_mov_b32_e32 v31, v3
  0fbc: v_mov_b32_e32 v32, v3
  0fc0: v_mov_b32_e32 v33, v3
  0fc4: v_mov_b32_e32 v34, v3
  0fc8: v_mov_b32_e32 v35, v3
  0fcc: v_mov_b32_e32 v36, v3
L_0fd0:
  0fd0: v_cmp_le_u32_e64 s[0:1], s56, v2
  0fd8: v_cmp_le_u32_e32 vcc, s58, v1
  0fdc: s_or_b64 s[0:1], s[0:1], vcc
  0fe0: s_xor_b64 s[0:1], s[0:1], -1
  0fe4: s_and_saveexec_b64 s[0:1], s[0:1]
  0fe8: s_cbranch_execz 63                                   ; -> L_10e8
  0fec: s_buffer_load_dword s2, s[20:23], null
  0ff4: v_mul_lo_u32 v0, s58, v2
  0ffc: v_or_b32_e32 v15, 1, v1
  1000: v_add_nc_u32_e32 v0, v0, v1
  1004: s_waitcnt lgkmcnt(0)
  1008: s_lshl_b32 s8, s2, 3
  100c: s_mov_b64 s[2:3], exec
  1010: v_add_nc_u32_e32 v11, s8, v0
  1014: buffer_load_format_d16_x v13, v11, s[12:15], 0 idxen
  101c: s_waitcnt vmcnt(0)
  1020: v_add_f16_e32 v13, v13, v36
  1024: v_pack_b32_f16 v13, v13, v13
  102c: v_mov_b32_e32 v14, v13
  1030: buffer_store_format_d16_xyzw v[13:14], v11, s[12:15], 0 idxen
  1038: v_cmpx_gt_u32_e32 s58, v15
  103c: s_cbranch_execz 42                                   ; -> L_10e8
  1040: v_or_b32_e32 v11, 1, v0
  1044: v_or_b32_e32 v16, 2, v1
  1048: s_mov_b64 s[4:5], exec
  104c: v_add_nc_u32_e32 v15, s8, v11
  1050: buffer_load_format_d16_x v13, v15, s[12:15], 0 idxen
  1058: s_waitcnt vmcnt(0)
  105c: v_add_f16_e32 v13, v13, v35
  1060: v_pack_b32_f16 v13, v13, v13
  1068: v_mov_b32_e32 v14, v13
  106c: buffer_store_format_d16_xyzw v[13:14], v15, s[12:15], 0 idxen
  1074: v_cmpx_gt_u32_e32 s58, v16
  1078: s_cbranch_execz 27                                   ; -> L_10e8
  107c: v_add3_u32 v11, s8, v11, 1
  1084: v_or_b32_e32 v15, 3, v1
  1088: s_mov_b64 s[6:7], exec
  108c: buffer_load_format_d16_x v13, v11, s[12:15], 0 idxen
  1094: s_waitcnt vmcnt(0)
  1098: v_add_f16_e32 v13, v13, v34
  109c: v_pack_b32_f16 v13, v13, v13
  10a4: v_mov_b32_e32 v14, v13
  10a8: buffer_store_format_d16_xyzw v[13:14], v11, s[12:15], 0 idxen
  10b0: v_cmpx_gt_u32_e32 s58, v15
  10b4: s_cbranch_execz 12                                   ; -> L_10e8
  10b8: v_or_b32_e32 v0, 3, v0
  10bc: v_add_nc_u32_e32 v0, s8, v0
  10c0: s_nop 0
  10c4: buffer_load_format_d16_x v11, v0, s[12:15], 0 idxen
  10cc: s_waitcnt vmcnt(0)
  10d0: v_add_f16_e32 v11, v11, v33
  10d4: v_pack_b32_f16 v13, v11, v11
  10dc: v_mov_b32_e32 v14, v13
  10e0: buffer_store_format_d16_xyzw v[13:14], v0, s[12:15], 0 idxen
L_10e8:
  10e8: s_mov_b64 exec, s[0:1]
  10ec: v_or_b32_e32 v0, 1, v2
  10f0: v_cmp_le_u32_e64 s[0:1], s56, v0
  10f8: s_or_b64 s[0:1], s[0:1], vcc
  10fc: s_xor_b64 s[0:1], s[0:1], -1
  1100: s_and_saveexec_b64 s[0:1], s[0:1]
  1104: s_cbranch_execz 65                                   ; -> L_120c
  1108: s_buffer_load_dword s2, s[20:23], null
  1110: v_mul_lo_u32 v0, s58, v0
  1118: v_or_b32_e32 v15, 1, v1
  111c: v_add_nc_u32_e32 v0, v0, v1
  1120: s_waitcnt lgkmcnt(0)
  1124: s_lshl_b32 s8, s2, 3
  1128: s_mov_b64 s[2:3], exec
  112c: v_add_nc_u32_e32 v11, s8, v0
  1130: buffer_load_format_d16_x v13, v11, s[12:15], 0 idxen
  1138: s_waitcnt vmcnt(0)
  113c: v_add_f16_e32 v13, v13, v32
  1140: v_pack_b32_f16 v13, v13, v13
  1148: v_mov_b32_e32 v14, v13
  114c: buffer_store_format_d16_xyzw v[13:14], v11, s[12:15], 0 idxen
  1154: v_cmpx_gt_u32_e32 s58, v15
  1158: s_cbranch_execz 44                                   ; -> L_120c
  115c: v_add3_u32 v11, s8, v0, 1
  1164: v_or_b32_e32 v15, 2, v1
  1168: s_mov_b64 s[4:5], exec
  116c: buffer_load_format_d16_x v13, v11, s[12:15], 0 idxen
  1174: s_waitcnt vmcnt(0)
  1178: v_add_f16_e32 v13, v13, v31
  117c: v_pack_b32_f16 v13, v13, v13
  1184: v_mov_b32_e32 v14, v13
  1188: buffer_store_format_d16_xyzw v[13:14], v11, s[12:15], 0 idxen
  1190: v_cmpx_gt_u32_e32 s58, v15
  1194: s_cbranch_execz 29                                   ; -> L_120c
  1198: v_add3_u32 v11, s8, v0, 2
  11a0: s_mov_b64 s[6:7], exec
  11a4: s_nop 0
  11a8: buffer_load_format_d16_x v15, v11, s[12:15], 0 idxen
  11b0: s_waitcnt vmcnt(0)
  11b4: v_add_f16_e32 v13, v15, v21
  11b8: v_or_b32_e32 v15, 3, v1
  11bc: v_pack_b32_f16 v13, v13, v13
  11c4: v_mov_b32_e32 v14, v13
  11c8: buffer_store_format_d16_xyzw v[13:14], v11, s[12:15], 0 idxen
  11d0: v_cmpx_gt_u32_e32 s58, v15
  11d4: s_cbranch_execz 13                                   ; -> L_120c
  11d8: v_add3_u32 v14, s8, v0, 3
  11e0: s_nop 0
  11e4: s_nop 0
  11e8: buffer_load_format_d16_x v11, v14, s[12:15], 0 idxen
  11f0: s_waitcnt vmcnt(0)
  11f4: v_add_f16_e32 v11, v11, v12
  11f8: v_pack_b32_f16 v11, v11, v11
  1200: v_mov_b32_e32 v12, v11
  1204: buffer_store_format_d16_xyzw v[11:12], v14, s[12:15], 0 idxen
L_120c:
  120c: s_mov_b64 exec, s[0:1]
  1210: v_or_b32_e32 v0, 2, v2
  1214: v_cmp_le_u32_e64 s[0:1], s56, v0
  121c: s_or_b64 s[0:1], s[0:1], vcc
  1220: s_xor_b64 s[0:1], s[0:1], -1
  1224: s_and_saveexec_b64 s[0:1], s[0:1]
  1228: s_cbranch_execz 64                                   ; -> L_132c
  122c: s_buffer_load_dword s2, s[20:23], null
  1234: v_mul_lo_u32 v0, s58, v0
  123c: v_or_b32_e32 v13, 1, v1
  1240: v_add_nc_u32_e32 v0, v0, v1
  1244: s_waitcnt lgkmcnt(0)
  1248: s_lshl_b32 s8, s2, 3
  124c: s_mov_b64 s[2:3], exec
  1250: v_add_nc_u32_e32 v12, s8, v0
  1254: buffer_load_format_d16_x v11, v12, s[12:15], 0 idxen
  125c: s_waitcnt vmcnt(0)
  1260: v_add_f16_e32 v10, v11, v10
  1264: v_pack_b32_f16 v10, v10, v10
  126c: v_mov_b32_e32 v11, v10
  1270: buffer_store_format_d16_xyzw v[10:11], v12, s[12:15], 0 idxen
  1278: v_cmpx_gt_u32_e32 s58, v13
  127c: s_cbranch_execz 43                                   ; -> L_132c
  1280: v_or_b32_e32 v0, 1, v0
  1284: v_or_b32_e32 v12, 2, v1
  1288: s_mov_b64 s[4:5], exec
  128c: v_add_nc_u32_e32 v11, s8, v0
  1290: buffer_load_format_d16_x v10, v11, s[12:15], 0 idxen
  1298: s_waitcnt vmcnt(0)
  129c: v_add_f16_e32 v9, v10, v9
  12a0: v_pack_b32_f16 v9, v9, v9
  12a8: v_mov_b32_e32 v10, v9
  12ac: buffer_store_format_d16_xyzw v[9:10], v11, s[12:15], 0 idxen
  12b4: v_cmpx_gt_u32_e32 s58, v12
  12b8: s_cbranch_execz 28                                   ; -> L_132c
  12bc: v_add3_u32 v10, s8, v0, 1
  12c4: v_or_b32_e32 v11, 3, v1
  12c8: s_mov_b64 s[6:7], exec
  12cc: buffer_load_format_d16_x v9, v10, s[12:15], 0 idxen
  12d4: s_waitcnt vmcnt(0)
  12d8: v_add_f16_e32 v8, v9, v8
  12dc: v_pack_b32_f16 v8, v8, v8
  12e4: v_mov_b32_e32 v9, v8
  12e8: buffer_store_format_d16_xyzw v[8:9], v10, s[12:15], 0 idxen
  12f0: v_cmpx_gt_u32_e32 s58, v11
  12f4: s_cbranch_execz 13                                   ; -> L_132c
  12f8: v_add3_u32 v10, s8, v0, 2
  1300: s_nop 0
  1304: s_nop 0
  1308: buffer_load_format_d16_x v8, v10, s[12:15], 0 idxen
  1310: s_waitcnt vmcnt(0)
  1314: v_add_f16_e32 v7, v8, v7
  1318: v_pack_b32_f16 v7, v7, v7
  1320: v_mov_b32_e32 v8, v7
  1324: buffer_store_format_d16_xyzw v[7:8], v10, s[12:15], 0 idxen
L_132c:
  132c: s_mov_b64 exec, s[0:1]
  1330: v_or_b32_e32 v0, 3, v2
  1334: v_cmp_le_u32_e64 s[0:1], s56, v0
  133c: s_or_b64 s[0:1], s[0:1], vcc
  1340: s_xor_b64 s[0:1], s[0:1], -1
  1344: s_and_saveexec_b64 s[0:1], s[0:1]
  1348: s_cbranch_execz 63                                   ; -> L_1448
  134c: s_buffer_load_dword s0, s[20:23], null
  1354: v_mul_lo_u32 v0, s58, v0
  135c: v_or_b32_e32 v8, 1, v1
  1360: v_add_nc_u32_e32 v0, v0, v1
  1364: s_waitcnt lgkmcnt(0)
  1368: s_lshl_b32 s0, s0, 3
  136c: v_add_nc_u32_e32 v9, s0, v0
  1370: buffer_load_format_d16_x v7, v9, s[12:15], 0 idxen
  1378: s_waitcnt vmcnt(0)
  137c: v_add_f16_e32 v6, v7, v6
  1380: v_pack_b32_f16 v6, v6, v6
  1388: v_mov_b32_e32 v7, v6
  138c: buffer_store_format_d16_xyzw v[6:7], v9, s[12:15], 0 idxen
  1394: v_cmpx_gt_u32_e32 s58, v8
  1398: s_cbranch_execz 43                                   ; -> L_1448
  139c: v_add3_u32 v11, s0, v0, 1
  13a4: v_or_b32_e32 v7, 2, v1
  13a8: s_nop 0
  13ac: buffer_load_format_d16_x v6, v11, s[12:15], 0 idxen
  13b4: s_waitcnt vmcnt(0)
  13b8: v_add_f16_e32 v5, v6, v5
  13bc: v_pack_b32_f16 v5, v5, v5
  13c4: v_mov_b32_e32 v6, v5
  13c8: buffer_store_format_d16_xyzw v[5:6], v11, s[12:15], 0 idxen
  13d0: v_cmpx_gt_u32_e32 s58, v7
  13d4: s_cbranch_execz 28                                   ; -> L_1448
  13d8: v_add3_u32 v2, s0, v0, 2
  13e0: v_or_b32_e32 v1, 3, v1
  13e4: s_nop 0
  13e8: buffer_load_format_d16_x v5, v2, s[12:15], 0 idxen
  13f0: s_waitcnt vmcnt(0)
  13f4: v_add_f16_e32 v4, v5, v4
  13f8: v_pack_b32_f16 v4, v4, v4
  1400: v_mov_b32_e32 v5, v4
  1404: buffer_store_format_d16_xyzw v[4:5], v2, s[12:15], 0 idxen
  140c: v_cmpx_gt_u32_e32 s58, v1
  1410: s_cbranch_execz 13                                   ; -> L_1448
  1414: v_add3_u32 v2, s0, v0, 3
  141c: s_nop 0
  1420: s_nop 0
  1424: buffer_load_format_d16_x v0, v2, s[12:15], 0 idxen
  142c: s_waitcnt vmcnt(0)
  1430: v_add_f16_e32 v0, v0, v3
  1434: v_pack_b32_f16 v0, v0, v0
  143c: v_mov_b32_e32 v1, v0
  1440: buffer_store_format_d16_xyzw v[0:1], v2, s[12:15], 0 idxen
L_1448:
  1448: s_endpgm
