; ============================================================================
; SHADER: ped_standard_head_cs:CS_BlendshapeTranslationsHSSGraphOutputExtract_d48f874f_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x910 (1960B, header) | INSNS: 348 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (9 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 72 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 76 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 75 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 74 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg= 71 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=  6 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg=  8 stride=1 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x038 ( 56) reg=  5 stride=0 dw=4
;   cbv  root=constants    slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x038
;   slot= 1 type=constants      sgpr=s5..s6 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s2, s5
  0018: s_mov_b32 s5, 0
  001c: v_lshl_add_u32 v4, s7, 10, v0
  0024: s_load_dwordx4 s[12:15], s[4:5], 32
  002c: s_load_dwordx4 s[8:11], s[4:5], 0xc0
  0034: s_mov_b64 s[0:1], exec
  0038: s_waitcnt lgkmcnt(0)
  003c: s_buffer_load_dwordx4 s[24:27], s[12:15], 96
  0044: s_buffer_load_dwordx4 s[20:23], s[12:15], 0x70
  004c: s_load_dwordx4 s[16:19], s[4:5], 0xe0
  0054: s_waitcnt lgkmcnt(0)
  0058: v_mov_b32_e32 v1, s24
  005c: v_mov_b32_e32 v3, s25
  0060: v_mov_b32_e32 v2, s26
  0064: v_fmac_f32_e64 v1, 0xc9cccccc, s20                   ; 0xc9cccccc=-1677722f
  0070: v_fmac_f32_e64 v3, 0xc9cccccc, s21                   ; 0xc9cccccc=-1677722f
  007c: v_fmac_f32_e64 v2, 0xc5cccc00, s22                   ; 0xc5cccc00=-6553.5f
  0088: v_cmpx_eq_u32_e32 0, v4
  008c: s_cbranch_execz 2                                    ; -> L_0098
  0090: s_branch 31                                          ; -> L_0110
  0094: s_nop 0
L_0098:
  0098: s_mov_b64 exec, s[0:1]
  009c: s_buffer_load_dwordx4 s[28:31], s[16:19], null
  00a4: s_waitcnt lgkmcnt(0)
  00a8: v_cmpx_gt_u32_e32 s29, v4
  00ac: s_cbranch_execz 0x1bd                                ; -> L_07a4
  00b0: s_load_dwordx4 s[32:35], s[4:5], 96
  00b8: v_lshlrev_b32_e32 v0, 2, v4
  00bc: s_and_b32 s0, s31, 1
  00c0: s_cmp_eq_u32 s0, 0
  00c4: s_waitcnt lgkmcnt(0)
  00c8: buffer_load_dword v9, v0, s[32:35], 0 offen
  00d0: v_nop
  00d4: s_buffer_load_dwordx4 s[32:35], s[16:19], 16
  00dc: s_waitcnt vmcnt(0)
  00e0: v_and_b32_e32 v5, 0xffff, v9
  00e8: v_lshrrev_b32_e32 v10, 16, v9
  00ec: s_waitcnt lgkmcnt(0)
  00f0: v_mul_lo_u32 v6, s33, v5
  00f8: v_add_nc_u32_e32 v6, s32, v6
  00fc: s_cbranch_scc0 0x6a                                  ; -> L_02a8
  0100: buffer_load_dwordx3 v[17:19], v6, s[12:15], 0 offen
  0108: s_branch 0x85                                        ; -> L_0320
  010c: s_nop 0
L_0110:
  0110: s_buffer_load_dword s3, s[16:19], 48
  0118: v_readfirstlane_b32 s7, v1
  011c: v_readfirstlane_b32 s23, v3
  0120: v_readfirstlane_b32 s28, v2
  0124: v_mul_legacy_f32_e64 v0, 0x3f99999a, s22             ; 0x3f99999a=1.2f
  0130: v_mul_legacy_f32_e64 v9, 0x3f99999a, s21             ; 0x3f99999a=1.2f
  013c: v_mul_legacy_f32_e64 v10, 0x3f99999a, s20            ; 0x3f99999a=1.2f
  0148: v_mov_b32_e32 v5, s7
  014c: v_mov_b32_e32 v6, s23
  0150: v_mov_b32_e32 v7, s28
  0154: v_mov_b32_e32 v8, s27
  0158: s_cmp_eq_u32 s6, 0
  015c: s_waitcnt lgkmcnt(0)
  0160: buffer_store_dwordx4 v[5:8], off, s[8:11], s3
  0168: v_mov_b32_e32 v5, v10
  016c: v_mov_b32_e32 v6, v9
  0170: v_mov_b32_e32 v7, v0
  0174: buffer_store_dwordx3 v[5:7], off, s[8:11], s3 offset:16
  017c: s_cbranch_scc1 -58                                   ; -> L_0098
  0180: v_nop
  0184: s_buffer_load_dword s3, s[16:19], null
  018c: s_waitcnt lgkmcnt(0)
  0190: s_cmp_eq_u32 s3, 0
  0194: s_cbranch_scc1 -64                                   ; -> L_0098
  0198: s_load_dwordx4 s[28:31], s[4:5], null
  01a0: s_load_dwordx4 s[32:35], s[4:5], 0xa0
  01a8: s_buffer_load_dwordx2 s[36:37], s[16:19], 24
  01b0: s_lshl_b32 s23, s6, 1
  01b4: s_mov_b32 s40, 0
  01b8: s_add_i32 s23, s23, -6
  01bc: s_nop 0
L_01c0:
  01c0: s_waitcnt lgkmcnt(0)
  01c4: s_mul_i32 s6, s40, s37
  01c8: s_add_i32 s6, s6, s36
  01cc: s_add_i32 s6, s6, 4
  01d0: s_buffer_load_dwordx2 s[6:7], s[12:15], s6
  01d8: s_waitcnt lgkmcnt(0)
  01dc: s_lshr_b32 s6, s6, 16
  01e0: s_bfe_u32 s38, s6, 0x180000
  01e8: s_mul_i32 s46, s38, 6
  01ec: s_add_u32 s38, s23, s46
  01f0: s_and_b32 s39, 2, s38
  01f4: s_cmp_eq_u32 s39, 0
  01f8: s_cselect_b64 vcc, exec, 0
  01fc: s_cbranch_vccz 12                                    ; -> L_0230
  0200: s_buffer_load_dwordx2 s[38:39], s[28:31], s38
  0208: s_waitcnt lgkmcnt(0)
  020c: v_cvt_f32_f16_e32 v0, s38
  0210: s_lshr_b32 s38, s38, 16
  0214: v_readfirstlane_b32 s41, v0
  0218: v_cvt_f32_f16_e32 v0, s38
  021c: s_and_b32 s38, s39, 0xffff
  0224: v_readfirstlane_b32 s42, v0
  0228: s_branch 11                                          ; -> L_0258
  022c: s_nop 0
L_0230:
  0230: s_and_b32 s38, -4, s38
  0234: s_buffer_load_dwordx2 s[38:39], s[28:31], s38
  023c: s_waitcnt lgkmcnt(0)
  0240: s_lshr_b32 s38, s38, 16
  0244: v_cvt_f32_f16_e32 v5, s39
  0248: v_cvt_f32_f16_e32 v0, s38
  024c: s_lshr_b32 s38, s39, 16
  0250: v_readfirstlane_b32 s42, v5
  0254: v_readfirstlane_b32 s41, v0
L_0258:
  0258: v_cvt_f32_f16_e32 v0, s38
  025c: s_add_i32 s39, s6, 0xfffff9f4
  0264: s_lshr_b32 s6, s7, 16
  0268: s_cmp_lt_u32 s39, 24
  026c: v_readfirstlane_b32 s38, v0
  0270: s_cselect_b32 s7, 0, s41
  0274: s_cselect_b32 s39, 0, s42
  0278: v_mul_u32_u24_e64 v0, s6, 12
  0280: v_mov_b32_e32 v6, s39
  0284: s_cselect_b32 s38, 0, s38
  0288: v_mov_b32_e32 v5, s7
  028c: v_mov_b32_e32 v7, s38
  0290: s_add_i32 s40, s40, 1
  0294: s_cmp_eq_u32 s40, s3
  0298: buffer_store_dwordx3 v[5:7], v0, s[32:35], 0 offen offset:20
  02a0: s_cbranch_scc0 -57                                   ; -> L_01c0
  02a4: s_branch -132                                        ; -> L_0098
L_02a8:
  02a8: buffer_load_dwordx2 v[6:7], v6, s[12:15], 0 offen
  02b0: s_cmp_eq_u32 s27, 0
  02b4: s_waitcnt vmcnt(0)
  02b8: v_lshlrev_b32_e32 v8, 8, v7
  02bc: v_lshrrev_b32_e32 v11, 8, v6
  02c0: v_perm_b32 v6, v8, v6, 0xc060500
  02cc: v_cvt_f32_u32_e32 v8, v11
  02d0: v_cvt_f32_u32_sdwa v11, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  02d8: v_cvt_f32_u32_e32 v6, v6
  02dc: v_fma_f32 v19, s20, v8, s24
  02e4: v_fma_f32 v17, s22, v11, s26
  02ec: v_fma_f32 v18, s21, v6, s25
  02f4: s_cbranch_scc1 10                                    ; -> L_0320
  02f8: s_cmp_eq_u32 s27, 1
  02fc: s_cselect_b64 s[0:1], exec, 0
  0300: v_cndmask_b32_e64 v11, v19, v18, s[0:1]
  0308: v_cndmask_b32_e64 v18, v18, v17, s[0:1]
  0310: v_cndmask_b32_e64 v19, v17, v19, s[0:1]
  0318: v_mov_b32_e32 v17, v11
  031c: s_nop 0
L_0320:
  0320: s_mov_b32 s3, 0xffff
  0328: s_mov_b64 s[0:1], exec
  032c: v_cmpx_ne_u32_sdwa v9, s3 src0_sel:WORD_1 src1_sel:DWORD
  0334: s_cbranch_execz 24                                   ; -> L_0398
  0338: s_load_dwordx4 s[36:39], s[4:5], 64
  0340: s_buffer_load_dword s3, s[16:19], 60
  0348: s_waitcnt lgkmcnt(0)
  034c: v_mad_u32_u24 v10, v10, 3, s3
  0354: v_add_nc_u32_e32 v12, 1, v10
  0358: buffer_load_format_x v11, v10, s[36:39], 0 idxen
  0360: v_add_nc_u32_e32 v10, 2, v10
  0364: buffer_load_format_x v12, v12, s[36:39], 0 idxen
  036c: buffer_load_format_x v10, v10, s[36:39], 0 idxen
  0374: s_waitcnt vmcnt(2)
  0378: v_fma_mix_f32 v17, v11, 1.0, v17 op_sel_hi:[1,0,0]
  0380: s_waitcnt vmcnt(1)
  0384: v_fma_mix_f32 v18, v12, 1.0, v18 op_sel_hi:[1,0,0]
  038c: s_waitcnt vmcnt(0)
  0390: v_fma_mix_f32 v19, v10, 1.0, v19 op_sel_hi:[1,0,0]
L_0398:
  0398: s_mov_b64 exec, s[0:1]
  039c: s_cmp_eq_u32 s2, 0
  03a0: s_cbranch_scc1 71                                    ; -> L_04c0
  03a4: v_mov_b32_e32 v10, 0xffff
  03ac: s_mov_b64 s[0:1], exec
  03b0: v_cmpx_lt_u32_sdwa v9, s28 src0_sel:WORD_0 src1_sel:DWORD
  03b8: s_cbranch_execz 9                                    ; -> L_03e0
  03bc: v_mul_lo_u32 v9, s35, v5
  03c4: s_mov_b32 s2, -1
  03c8: v_add_nc_u32_e32 v9, s34, v9
  03cc: buffer_load_dword v9, v9, s[12:15], 0 offen offset:8
  03d4: s_waitcnt vmcnt(0)
  03d8: v_add_nc_u32_sdwa v10, s2, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
L_03e0:
  03e0: s_mov_b64 exec, s[0:1]
  03e4: s_mov_b64 s[24:25], exec
  03e8: v_cmpx_ne_u32_e32 0xffff, v10
  03f0: s_cbranch_execz 50                                   ; -> L_04bc
  03f4: v_mov_b32_e32 v13, 0
  03f8: s_mov_b64 s[28:29], exec
  03fc: v_mov_b32_e32 v12, v13
  0400: v_mov_b32_e32 v11, v13
  0404: v_cmpx_gt_u32_e32 0xffff, v10
  040c: s_cbranch_execz 38                                   ; -> L_04a8
  0410: s_load_dwordx4 s[4:7], s[4:5], 0x80
  0418: s_waitcnt lgkmcnt(0)
  041c: s_buffer_load_dwordx4 s[0:3], s[4:7], null
  0424: s_waitcnt lgkmcnt(0)
  0428: s_cmp_lg_u32 s0, 0
  042c: s_cselect_b32 s23, 8, 12
  0430: s_cmp_eq_u32 s0, 0
  0434: v_mul_lo_u32 v9, s23, v10
  043c: v_add_nc_u32_e32 v9, 32, v9
  0440: s_cbranch_scc1 23                                    ; -> L_04a0
  0444: buffer_load_dwordx2 v[9:10], v9, s[4:7], 0 offen
  044c: v_nop
  0450: s_buffer_load_dwordx4 s[4:7], s[4:7], 16
  0458: s_waitcnt vmcnt(0)
  045c: v_lshlrev_b32_e32 v12, 8, v10
  0460: v_lshrrev_b32_e32 v11, 8, v9
  0464: v_perm_b32 v9, v12, v9, 0xc060500
  0470: v_cvt_f32_u32_e32 v11, v11
  0474: v_cvt_f32_u32_e32 v9, v9
  0478: s_waitcnt lgkmcnt(0)
  047c: v_fma_f32 v11, v11, s4, s1
  0484: v_fma_f32 v12, v9, s5, s2
  048c: v_cvt_f32_u32_sdwa v9, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0494: v_fma_f32 v13, v9, s6, s3
  049c: s_branch 2                                           ; -> L_04a8
L_04a0:
  04a0: buffer_load_dwordx3 v[11:13], v9, s[4:7], 0 offen
L_04a8:
  04a8: s_mov_b64 exec, s[28:29]
  04ac: s_waitcnt vmcnt(0)
  04b0: v_add_f32_e32 v17, v11, v17
  04b4: v_add_f32_e32 v18, v12, v18
  04b8: v_add_f32_e32 v19, v13, v19
L_04bc:
  04bc: s_mov_b64 exec, s[24:25]
L_04c0:
  04c0: s_buffer_load_dwordx2 s[4:5], s[16:19], 48
  04c8: v_lshlrev_b32_e32 v4, 3, v4
  04cc: s_cmp_eq_u32 s27, 0
  04d0: s_waitcnt lgkmcnt(0)
  04d4: v_add3_u32 v4, v4, s4, 28
  04dc: s_cbranch_scc1 11                                    ; -> L_050c
  04e0: s_cmp_eq_u32 s27, 1
  04e4: s_cselect_b64 s[0:1], exec, 0
  04e8: s_waitcnt vmcnt(0)
  04ec: v_cndmask_b32_e64 v9, v18, v17, s[0:1]
  04f4: v_cndmask_b32_e64 v10, v17, v19, s[0:1]
  04fc: v_cndmask_b32_e64 v17, v19, v18, s[0:1]
  0504: v_mov_b32_e32 v18, v9
  0508: v_mov_b32_e32 v19, v10
L_050c:
  050c: v_rcp_f32_e32 v9, s21
  0510: s_waitcnt vmcnt(0)
  0514: v_sub_f32_e32 v3, v18, v3
  0518: v_sub_f32_e32 v1, v19, v1
  051c: v_sub_f32_e32 v2, v17, v2
  0520: s_buffer_load_dwordx4 s[0:3], s[16:19], 32
  0528: v_rcp_f32_e32 v10, s20
  052c: v_rcp_f32_e32 v11, s22
  0530: v_mul_legacy_f32_e32 v14, 0x3f555555, v9             ; 0x3f555555=0.8333333f
  0538: v_mul_legacy_f32_e32 v6, 0x3f555555, v10             ; 0x3f555555=0.8333333f
  0540: v_mul_legacy_f32_e32 v3, v14, v3
  0544: v_mul_legacy_f32_e32 v8, 0x3f555555, v11             ; 0x3f555555=0.8333333f
  054c: v_mul_legacy_f32_e32 v1, v6, v1
  0550: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  055c: s_waitcnt lgkmcnt(0)
  0560: s_cmp_lg_u32 s2, 0
  0564: v_mul_legacy_f32_e32 v2, v8, v2
  0568: v_med3_f32 v1, v1, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  0574: v_cvt_u32_f32_e32 v3, v3
  0578: v_med3_f32 v2, v2, 0, 0x477fff00                     ; 0x477fff00=65535f
  0584: v_cvt_u32_f32_e32 v1, v1
  0588: v_lshrrev_b32_e32 v8, 8, v3
  058c: v_cvt_u32_f32_sdwa v7, v2 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0594: v_mov_b32_e32 v2, 0
  0598: v_perm_b32 v6, v1, v3, 0x6050400
  05a4: v_and_or_b32 v7, v8, 0xffff, v7
  05b0: v_mov_b32_e32 v3, v2
  05b4: v_mov_b32_e32 v1, v2
  05b8: buffer_store_dwordx2 v[6:7], v4, s[8:11], 0 offen
  05c0: s_cbranch_scc1 97                                    ; -> L_0748
  05c4: v_mul_lo_u32 v1, s1, v5
  05cc: v_add_nc_u32_e32 v1, s0, v1
  05d0: s_and_b32 s0, s31, 2
  05d4: s_cmp_eq_u32 s0, 0
  05d8: buffer_load_dword v1, v1, s[12:15], 0 offen
  05e0: s_cbranch_scc0 20                                    ; -> L_0634
  05e4: s_waitcnt vmcnt(0)
  05e8: v_and_b32_e32 v2, 0x3ff, v1
  05f0: v_bfe_u32 v3, v1, 10, 10
  05f8: v_bfe_u32 v1, v1, 20, 10
  0600: v_cvt_f32_u32_e32 v2, v2
  0604: v_cvt_f32_u32_e32 v3, v3
  0608: v_cvt_f32_u32_e32 v4, v1
  060c: v_fma_f32 v1, 0x3b002008, v2, -1.0                   ; 0x3b002008=0.001955034f
  0618: v_fma_f32 v3, 0x3b002008, v3, -1.0                   ; 0x3b002008=0.001955034f
  0624: v_fma_f32 v2, 0x3b002008, v4, -1.0                   ; 0x3b002008=0.001955034f
  0630: s_branch 69                                          ; -> L_0748
L_0634:
  0634: s_mov_b64 s[0:1], exec
  0638: s_waitcnt vmcnt(0)
  063c: v_cmpx_gt_i32_e32 0, v1
  0640: s_cbranch_execz 33                                   ; -> L_06c8
  0644: v_and_b32_e32 v2, 0x3ff, v1
  064c: v_bfe_u32 v1, v1, 10, 10
  0654: v_cvt_f32_u32_e32 v2, v2
  0658: v_cvt_f32_u32_e32 v1, v1
  065c: v_fma_f32 v2, 0x3b002008, v2, -1.0                   ; 0x3b002008=0.001955034f
  0668: v_fma_f32 v1, 0x3b002008, v1, -1.0                   ; 0x3b002008=0.001955034f
  0674: v_sub_f32_e64 v3, 1.0, |v2|
  067c: v_cmp_le_f32_e32 vcc, 0, v1
  0680: v_sub_f32_e64 v4, v3, |v1|
  0688: v_max_f32_e64 v3, -v4, -v4 clamp
  0690: v_cndmask_b32_e64 v7, v3, -v3, vcc
  0698: v_cmp_le_f32_e32 vcc, 0, v2
  069c: v_add_f32_e32 v5, v7, v1
  06a0: v_cndmask_b32_e64 v3, v3, -v3, vcc
  06a8: v_add_f32_e32 v1, v3, v2
  06ac: v_mul_legacy_f32_e32 v2, v5, v5
  06b0: v_fmac_f32_e32 v2, v1, v1
  06b4: v_fmac_f32_e32 v2, v4, v4
  06b8: v_rsq_f32_e32 v2, v2
  06bc: v_mul_legacy_f32_e32 v1, v1, v2
  06c0: v_mul_legacy_f32_e32 v3, v5, v2
  06c4: v_mul_legacy_f32_e32 v2, v2, v4
L_06c8:
  06c8: s_andn2_b64 exec, s[0:1], exec
  06cc: s_cbranch_execz 29                                   ; -> L_0744
  06d0: v_cvt_f32_ubyte0_e32 v2, v1
  06d4: v_cvt_f32_ubyte1_e32 v1, v1
  06d8: v_fma_f32 v2, 0x3c008081, v2, -1.0                   ; 0x3c008081=0.007843138f
  06e4: v_fma_f32 v1, 0x3c008081, v1, -1.0                   ; 0x3c008081=0.007843138f
  06f0: v_sub_f32_e64 v3, 1.0, |v2|
  06f8: v_cmp_le_f32_e32 vcc, 0, v1
  06fc: v_sub_f32_e64 v4, v3, |v1|
  0704: v_max_f32_e64 v3, -v4, -v4 clamp
  070c: v_cndmask_b32_e64 v7, v3, -v3, vcc
  0714: v_cmp_le_f32_e32 vcc, 0, v2
  0718: v_add_f32_e32 v5, v7, v1
  071c: v_cndmask_b32_e64 v3, v3, -v3, vcc
  0724: v_add_f32_e32 v1, v3, v2
  0728: v_mul_legacy_f32_e32 v2, v5, v5
  072c: v_fmac_f32_e32 v2, v1, v1
  0730: v_fmac_f32_e32 v2, v4, v4
  0734: v_rsq_f32_e32 v2, v2
  0738: v_mul_legacy_f32_e32 v1, v1, v2
  073c: v_mul_legacy_f32_e32 v3, v5, v2
  0740: v_mul_legacy_f32_e32 v2, v2, v4
L_0744:
  0744: s_mov_b64 exec, s[0:1]
L_0748:
  0748: v_fma_f32 v3, v3, 0.5, 0.5 clamp
  0750: v_fma_f32 v2, v2, 0.5, 0.5 clamp
  0758: v_fma_f32 v1, v1, 0.5, 0.5 clamp
  0760: s_add_i32 s0, s5, s4
  0764: v_mul_legacy_f32_e32 v3, 0x447fc000, v3              ; 0x447fc000=1023f
  076c: v_mul_legacy_f32_e32 v2, 0x447fc000, v2              ; 0x447fc000=1023f
  0774: v_mul_legacy_f32_e32 v1, 0x447fc000, v1              ; 0x447fc000=1023f
  077c: v_add_nc_u32_e32 v0, s0, v0
  0780: v_cvt_u32_f32_e32 v3, v3
  0784: v_cvt_u32_f32_e32 v2, v2
  0788: v_cvt_u32_f32_e32 v1, v1
  078c: v_lshlrev_b32_e32 v3, 10, v3
  0790: v_lshlrev_b32_e32 v2, 20, v2
  0794: v_add3_u32 v1, v3, v1, v2
  079c: buffer_store_dword v1, v0, s[8:11], 0 offen
L_07a4:
  07a4: s_endpgm
