; ============================================================================
; SHADER: ped_standard_head_cs:CS_AccumStretchMeshlet_9d4e88ab_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x880 (1816B, header) | INSNS: 318 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 76 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 78 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  8 stride=1 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=66 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_lshl_b32 s0, s2, 4
  0010: s_load_dwordx4 s[20:23], s[4:5], 32
  0018: s_or_b32 s0, s0, 12
  001c: s_waitcnt lgkmcnt(0)
  0020: s_buffer_load_dwordx2 s[0:1], s[20:23], s0
  0028: s_waitcnt lgkmcnt(0)
  002c: s_bfe_u32 s2, s0, 0x70007
  0034: s_add_i32 s2, s2, 1
  0038: v_cmpx_gt_u32_e32 s2, v0
  003c: s_cbranch_execz 0x1b5                                ; -> L_0714
  0040: s_load_dwordx4 s[12:15], s[4:5], null
  0048: s_load_dwordx4 s[8:11], s[4:5], 0x80
  0050: s_buffer_load_dwordx2 s[2:3], s[20:23], null
  0058: s_lshl_b32 s16, s0, 1
  005c: s_mov_b32 s6, 0x10000
  0064: s_lshr_b32 s7, s1, 16
  0068: s_and_b32 s16, s16, s6
  006c: s_lshl_b32 s0, s0, 2
  0070: s_or_b32 s7, s16, s7
  0074: s_and_b32 s0, s0, s6
  0078: v_add_nc_u32_e32 v0, s7, v0
  007c: s_and_b32 s1, s1, 0xffff
  0084: s_or_b32 s0, s0, s1
  0088: s_lshl_b32 s0, s0, 1
  008c: s_waitcnt lgkmcnt(0)
  0090: s_buffer_load_dword s1, s[8:11], 12
  0098: s_lshl_b32 s6, s2, 4
  009c: s_lshl_b32 s2, s3, 2
  00a0: s_and_b32 s3, s6, 0x1ffff0
  00a8: s_buffer_load_dwordx4 s[16:19], s[8:11], 16
  00b0: s_or_b32 s3, s3, 12
  00b4: v_lshl_add_u32 v0, v0, 2, s3
  00bc: s_add_i32 s2, s3, s2
  00c0: s_add_i32 s0, s2, s0
  00c4: buffer_load_dword v0, v0, s[20:23], 0 offen
  00cc: s_waitcnt lgkmcnt(0)
  00d0: s_and_b32 s1, s1, 1
  00d4: s_cmp_eq_u32 s1, 0
  00d8: s_cselect_b64 s[24:25], exec, 0
  00dc: s_and_b64 vcc, exec, s[24:25]
  00e0: s_waitcnt vmcnt(0)
  00e4: v_lshlrev_b32_e32 v1, 1, v0
  00e8: v_lshrrev_b32_e32 v3, 6, v0
  00ec: v_lshrrev_b32_e32 v0, 13, v0
  00f0: v_and_b32_e32 v1, 0xfe, v1
  00f8: v_and_b32_e32 v3, 0xfe, v3
  0100: v_and_b32_e32 v0, 0xfe, v0
  0108: v_add_nc_u32_e32 v1, s0, v1
  010c: v_add_nc_u32_e32 v3, s0, v3
  0110: v_add_nc_u32_e32 v0, s0, v0
  0114: v_and_b32_e32 v2, 0x7ffffffc, v1
  011c: v_and_b32_e32 v4, 0x7ffffffc, v3
  0124: v_and_b32_e32 v5, 0x7ffffffc, v0
  012c: v_lshrrev_b32_e32 v1, 1, v1
  0130: v_lshrrev_b32_e32 v3, 1, v3
  0134: buffer_load_dword v2, v2, s[20:23], 0 offen
  013c: buffer_load_dword v4, v4, s[20:23], 0 offen
  0144: buffer_load_dword v5, v5, s[20:23], 0 offen
  014c: v_and_b32_e32 v1, 1, v1
  0150: v_lshrrev_b32_e32 v0, 1, v0
  0154: v_and_b32_e32 v3, 1, v3
  0158: v_cmp_eq_u32_e64 s[0:1], 1, v1
  0160: v_and_b32_e32 v6, 1, v0
  0164: s_waitcnt vmcnt(2)
  0168: v_lshrrev_b32_e32 v0, 16, v2
  016c: v_and_b32_e32 v2, 0xffff, v2
  0174: s_waitcnt vmcnt(1)
  0178: v_lshrrev_b32_e32 v1, 16, v4
  017c: v_cndmask_b32_e64 v7, v2, v0, s[0:1]
  0184: v_and_b32_e32 v2, 0xffff, v4
  018c: v_cmp_eq_u32_e64 s[0:1], 1, v3
  0194: s_waitcnt vmcnt(0)
  0198: v_lshrrev_b32_e32 v4, 16, v5
  019c: v_and_b32_e32 v5, 0xffff, v5
  01a4: v_mul_lo_u32 v0, s19, v7
  01ac: v_cndmask_b32_e64 v10, v2, v1, s[0:1]
  01b4: v_cmp_eq_u32_e64 s[0:1], 1, v6
  01bc: v_mul_lo_u32 v6, s17, v7
  01c4: v_mul_lo_u32 v1, s19, v10
  01cc: v_cndmask_b32_e64 v9, v5, v4, s[0:1]
  01d4: v_add_nc_u32_e32 v0, s18, v0
  01d8: v_add_nc_u32_e32 v6, s16, v6
  01dc: v_mul_lo_u32 v2, s19, v9
  01e4: buffer_load_dword v0, v0, s[12:15], 0 offen offset:4
  01ec: v_add_nc_u32_e32 v1, s18, v1
  01f0: v_add_nc_u32_e32 v3, s18, v2
  01f4: buffer_load_dword v2, v1, s[12:15], 0 offen offset:4
  01fc: buffer_load_dword v1, v3, s[12:15], 0 offen offset:4
  0204: s_waitcnt vmcnt(2)
  0208: v_lshrrev_b32_e32 v5, 16, v0
  020c: s_waitcnt vmcnt(1)
  0210: v_lshrrev_b32_e32 v4, 16, v2
  0214: s_waitcnt vmcnt(0)
  0218: v_lshrrev_b32_e32 v3, 16, v1
  021c: s_cbranch_vccz 3                                     ; -> L_022c
  0220: buffer_load_dwordx3 v[6:8], v6, s[12:15], 0 offen
  0228: s_branch 35                                          ; -> L_02b8
L_022c:
  022c: buffer_load_dwordx2 v[6:7], v6, s[12:15], 0 offen
  0234: s_buffer_load_dwordx4 s[20:23], s[12:15], 0x70
  023c: s_buffer_load_dwordx4 s[0:3], s[12:15], 96
  0244: s_waitcnt lgkmcnt(0)
  0248: s_cmp_eq_u32 s3, 0
  024c: s_waitcnt vmcnt(0)
  0250: v_lshlrev_b32_e32 v8, 8, v7
  0254: v_cvt_f32_u32_sdwa v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  025c: v_perm_b32 v8, v8, v6, 0xc060500
  0268: v_lshrrev_b32_e32 v6, 8, v6
  026c: v_cvt_f32_u32_e32 v11, v8
  0270: v_cvt_f32_u32_e32 v8, v6
  0274: v_fma_f32 v6, v7, s22, s2
  027c: v_fma_f32 v7, v11, s21, s1
  0284: v_fma_f32 v8, v8, s20, s0
  028c: s_cbranch_scc1 10                                    ; -> L_02b8
  0290: s_cmp_eq_u32 s3, 1
  0294: s_cselect_b64 s[0:1], exec, 0
  0298: v_cndmask_b32_e64 v11, v8, v7, s[0:1]
  02a0: v_cndmask_b32_e64 v7, v7, v6, s[0:1]
  02a8: v_cndmask_b32_e64 v8, v6, v8, s[0:1]
  02b0: v_mov_b32_e32 v6, v11
  02b4: s_nop 0
L_02b8:
  02b8: s_load_dwordx4 s[0:3], s[4:5], 96
  02c0: v_mul_lo_u32 v10, s17, v10
  02c8: s_and_b64 vcc, exec, s[24:25]
  02cc: v_add_nc_u32_e32 v10, s16, v10
  02d0: s_cbranch_vccz 3                                     ; -> L_02e0
  02d4: buffer_load_dwordx3 v[16:18], v10, s[12:15], 0 offen
  02dc: s_branch 34                                          ; -> L_0368
L_02e0:
  02e0: buffer_load_dwordx2 v[10:11], v10, s[12:15], 0 offen
  02e8: s_buffer_load_dwordx4 s[28:31], s[12:15], 0x70
  02f0: s_buffer_load_dwordx4 s[4:7], s[12:15], 96
  02f8: s_waitcnt lgkmcnt(0)
  02fc: s_cmp_eq_u32 s7, 0
  0300: s_waitcnt vmcnt(0)
  0304: v_lshlrev_b32_e32 v12, 8, v11
  0308: v_cvt_f32_u32_sdwa v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0310: v_perm_b32 v12, v12, v10, 0xc060500
  031c: v_lshrrev_b32_e32 v10, 8, v10
  0320: v_fma_f32 v16, v11, s30, s6
  0328: v_cvt_f32_u32_e32 v12, v12
  032c: v_cvt_f32_u32_e32 v10, v10
  0330: v_fma_f32 v17, v12, s29, s5
  0338: v_fma_f32 v18, v10, s28, s4
  0340: s_cbranch_scc1 9                                     ; -> L_0368
  0344: s_cmp_eq_u32 s7, 1
  0348: s_cselect_b64 s[4:5], exec, 0
  034c: v_cndmask_b32_e64 v10, v18, v17, s[4:5]
  0354: v_cndmask_b32_e64 v17, v17, v16, s[4:5]
  035c: v_cndmask_b32_e64 v18, v16, v18, s[4:5]
  0364: v_mov_b32_e32 v16, v10
L_0368:
  0368: v_mul_lo_u32 v9, s17, v9
  0370: s_and_b64 vcc, exec, s[24:25]
  0374: v_add_nc_u32_e32 v9, s16, v9
  0378: s_cbranch_vccz 3                                     ; -> L_0388
  037c: buffer_load_dwordx3 v[19:21], v9, s[12:15], 0 offen
  0384: s_branch 34                                          ; -> L_0410
L_0388:
  0388: buffer_load_dwordx2 v[9:10], v9, s[12:15], 0 offen
  0390: s_buffer_load_dwordx4 s[16:19], s[12:15], 0x70
  0398: s_buffer_load_dwordx4 s[4:7], s[12:15], 96
  03a0: s_waitcnt lgkmcnt(0)
  03a4: s_cmp_eq_u32 s7, 0
  03a8: s_waitcnt vmcnt(0)
  03ac: v_lshlrev_b32_e32 v11, 8, v10
  03b0: v_cvt_f32_u32_sdwa v10, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  03b8: v_perm_b32 v11, v11, v9, 0xc060500
  03c4: v_lshrrev_b32_e32 v9, 8, v9
  03c8: v_fma_f32 v19, v10, s18, s6
  03d0: v_cvt_f32_u32_e32 v11, v11
  03d4: v_cvt_f32_u32_e32 v9, v9
  03d8: v_fma_f32 v20, v11, s17, s5
  03e0: v_fma_f32 v21, v9, s16, s4
  03e8: s_cbranch_scc1 9                                     ; -> L_0410
  03ec: s_cmp_eq_u32 s7, 1
  03f0: s_cselect_b64 s[4:5], exec, 0
  03f4: v_cndmask_b32_e64 v9, v21, v20, s[4:5]
  03fc: v_cndmask_b32_e64 v20, v20, v19, s[4:5]
  0404: v_cndmask_b32_e64 v21, v19, v21, s[4:5]
  040c: v_mov_b32_e32 v19, v9
L_0410:
  0410: s_buffer_load_dwordx4 s[4:7], s[8:11], 48
  0418: s_waitcnt vmcnt(0)
  041c: v_sub_f32_e32 v21, v21, v8
  0420: v_sub_f32_e32 v8, v18, v8
  0424: s_waitcnt lgkmcnt(0)
  0428: v_lshl_add_u32 v5, v5, 3, s4
  0430: buffer_load_dwordx2 v[22:23], v5, s[0:3], 0 offen offset:28
  0438: buffer_load_dwordx3 v[9:11], off, s[0:3], s4 offset:16
  0440: buffer_load_dwordx4 v[12:15], off, s[0:3], s4
  0448: v_sub_f32_e32 v5, v19, v6
  044c: v_sub_f32_e32 v19, v20, v7
  0450: v_sub_f32_e32 v7, v17, v7
  0454: v_sub_f32_e32 v6, v16, v6
  0458: v_mul_legacy_f32_e32 v16, v5, v7
  045c: v_mul_legacy_f32_e32 v18, v21, v6
  0460: v_fma_f32 v6, v19, v6, -v16
  0468: v_mul_legacy_f32_e32 v16, v19, v8
  046c: v_fma_f32 v5, v5, v8, -v18
  0474: v_mul_legacy_f32_e32 v6, v6, v6
  0478: v_fma_f32 v7, v21, v7, -v16
  0480: v_fmac_f32_e32 v6, v5, v5
  0484: v_fmac_f32_e32 v6, v7, v7
  0488: v_sqrt_f32_e32 v5, v6
  048c: s_waitcnt vmcnt(2)
  0490: v_lshlrev_b32_e32 v19, 8, v23
  0494: v_lshrrev_b32_e32 v7, 8, v22
  0498: v_cvt_f32_u32_sdwa v16, v23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  04a0: s_waitcnt vmcnt(0)
  04a4: v_readfirstlane_b32 s5, v15
  04a8: v_perm_b32 v6, v19, v22, 0xc060500
  04b4: v_cvt_f32_u32_e32 v7, v7
  04b8: s_cmp_eq_u32 s5, 0
  04bc: v_cvt_f32_u32_e32 v8, v6
  04c0: v_fma_f32 v6, v7, v9, v12
  04c8: v_fma_f32 v7, v8, v10, v13
  04d0: v_fma_f32 v8, v16, v11, v14
  04d8: s_cbranch_scc1 9                                     ; -> L_0500
  04dc: s_cmp_eq_u32 s5, 1
  04e0: s_cselect_b64 s[8:9], exec, 0
  04e4: v_cndmask_b32_e64 v15, v6, v7, s[8:9]
  04ec: v_cndmask_b32_e64 v7, v7, v8, s[8:9]
  04f4: v_cndmask_b32_e64 v6, v8, v6, s[8:9]
  04fc: v_mov_b32_e32 v8, v15
L_0500:
  0500: v_lshl_add_u32 v4, v4, 3, s4
  0508: s_cmp_eq_u32 s5, 0
  050c: buffer_load_dwordx2 v[15:16], v4, s[0:3], 0 offen offset:28
  0514: s_waitcnt vmcnt(0)
  0518: v_lshlrev_b32_e32 v4, 8, v16
  051c: v_lshrrev_b32_e32 v17, 8, v15
  0520: v_perm_b32 v4, v4, v15, 0xc060500
  052c: v_cvt_f32_u32_e32 v15, v17
  0530: v_cvt_f32_u32_sdwa v17, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0538: v_cvt_f32_u32_e32 v19, v4
  053c: v_fma_f32 v21, v15, v9, v12
  0544: v_fma_f32 v15, v17, v11, v14
  054c: v_fma_f32 v16, v19, v10, v13
  0554: s_cbranch_scc1 9                                     ; -> L_057c
  0558: s_cmp_eq_u32 s5, 1
  055c: s_cselect_b64 s[8:9], exec, 0
  0560: v_cndmask_b32_e64 v17, v21, v16, s[8:9]
  0568: v_cndmask_b32_e64 v16, v16, v15, s[8:9]
  0570: v_cndmask_b32_e64 v21, v15, v21, s[8:9]
  0578: v_mov_b32_e32 v15, v17
L_057c:
  057c: v_lshl_add_u32 v3, v3, 3, s4
  0584: s_cmp_eq_u32 s5, 0
  0588: buffer_load_dwordx2 v[17:18], v3, s[0:3], 0 offen offset:28
  0590: s_waitcnt vmcnt(0)
  0594: v_lshlrev_b32_e32 v3, 8, v18
  0598: v_lshrrev_b32_e32 v19, 8, v17
  059c: v_perm_b32 v3, v3, v17, 0xc060500
  05a8: v_cvt_f32_u32_e32 v23, v19
  05ac: v_cvt_f32_u32_sdwa v17, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  05b4: v_cvt_f32_u32_e32 v19, v3
  05b8: v_fma_f32 v3, v23, v9, v12
  05c0: v_fma_f32 v9, v19, v10, v13
  05c8: v_fma_f32 v10, v17, v11, v14
  05d0: s_cbranch_scc1 9                                     ; -> L_05f8
  05d4: s_cmp_eq_u32 s5, 1
  05d8: s_cselect_b64 s[8:9], exec, 0
  05dc: v_cndmask_b32_e64 v11, v3, v9, s[8:9]
  05e4: v_cndmask_b32_e64 v9, v9, v10, s[8:9]
  05ec: v_cndmask_b32_e64 v3, v10, v3, s[8:9]
  05f4: v_mov_b32_e32 v10, v11
L_05f8:
  05f8: v_sub_f32_e32 v13, v10, v8
  05fc: v_sub_f32_e32 v12, v16, v7
  0600: v_sub_f32_e32 v7, v9, v7
  0604: v_sub_f32_e32 v10, v3, v6
  0608: v_sub_f32_e32 v8, v15, v8
  060c: v_sub_f32_e32 v4, v21, v6
  0610: v_mul_legacy_f32_e32 v9, v13, v12
  0614: s_mov_b64 s[8:9], exec
  0618: v_mul_legacy_f32_e32 v6, v10, v8
  061c: v_fma_f32 v8, v7, v8, -v9
  0624: v_mul_legacy_f32_e32 v7, v7, v4
  0628: v_fma_f32 v4, v13, v4, -v6
  0630: v_mul_legacy_f32_e32 v6, v8, v8
  0634: v_fma_f32 v3, v10, v12, -v7
  063c: v_fmac_f32_e32 v6, v4, v4
  0640: v_rcp_f32_e32 v4, v5
  0644: v_fmac_f32_e32 v6, v3, v3
  0648: v_sqrt_f32_e32 v3, v6
  064c: v_mul_legacy_f32_e32 v3, v3, v4
  0650: v_cmpx_lt_f32_e32 1.0, v3
  0654: v_add_f32_e32 v3, -1.0, v3
  0658: s_andn2_b64 exec, s[8:9], exec
  065c: v_rcp_f32_e32 v3, v3
  0660: v_sub_f32_e32 v3, 1.0, v3
  0664: s_mov_b64 exec, s[8:9]
  0668: v_add_f32_e32 v3, v3, v3
  066c: s_mov_b32 s5, 0x42ff0000                             ; 0x42ff0000=127.5f
  0674: v_lshrrev_b32_e32 v4, 15, v0
  0678: s_add_i32 s4, s6, s4
  067c: v_med3_f32 v3, v3, -1.0, 1.0
  0684: v_and_b32_e32 v4, 0x1fffc, v4
  068c: v_fma_f32 v3, 0x42ff0000, v3, s5                     ; 0x42ff0000=127.5f
  0698: s_mov_b32 s5, 4
  069c: v_add_nc_u32_e32 v7, s4, v4
  06a0: v_lshlrev_b32_sdwa v0, s5, v0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  06a8: v_cvt_u32_f32_e32 v3, v3
  06ac: v_and_b32_e32 v0, 16, v0
  06b0: v_or_b32_e32 v3, 0x1000, v3
  06b8: v_lshlrev_b32_e32 v0, v0, v3
  06bc: buffer_atomic_add v0, v7, s[0:3], 0 offen
  06c4: v_lshrrev_b32_e32 v0, 15, v2
  06c8: v_lshlrev_b32_sdwa v2, s5, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  06d0: v_and_b32_e32 v0, 0x1fffc, v0
  06d8: v_and_b32_e32 v2, 16, v2
  06dc: v_add_nc_u32_e32 v0, s4, v0
  06e0: v_lshlrev_b32_e32 v2, v2, v3
  06e4: buffer_atomic_add v2, v0, s[0:3], 0 offen
  06ec: v_lshrrev_b32_e32 v0, 15, v1
  06f0: v_lshlrev_b32_sdwa v1, s5, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  06f8: v_and_b32_e32 v0, 0x1fffc, v0
  0700: v_and_b32_e32 v1, 16, v1
  0704: v_add_nc_u32_e32 v0, s4, v0
  0708: v_lshlrev_b32_e32 v1, v1, v3
  070c: buffer_atomic_add v1, v0, s[0:3], 0 offen
L_0714:
  0714: s_endpgm
