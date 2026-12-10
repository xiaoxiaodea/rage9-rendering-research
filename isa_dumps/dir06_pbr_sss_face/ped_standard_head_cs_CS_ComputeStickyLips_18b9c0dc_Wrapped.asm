; ============================================================================
; SHADER: ped_standard_head_cs:CS_ComputeStickyLips_18b9c0dc_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0xc30 (2760B, header) | INSNS: 484 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 79 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  9 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  8 stride=1 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  5 stride=0 dw=4
;   cbv  root=constants    slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=501 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=79 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x018
;   slot= 1 type=constants      sgpr=s5..s5 base_reg=501 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s30, s5
  0018: s_mov_b32 s5, 0
  001c: s_mulk_i32 s6, 0xa0
  0020: s_load_dwordx4 s[16:19], s[4:5], null
  0028: v_add_nc_u32_e32 v11, s6, v0
  002c: v_and_b32_e32 v13, 31, v11
  0030: s_waitcnt lgkmcnt(0)
  0034: s_buffer_load_dwordx2 s[24:25], s[16:19], null
  003c: s_waitcnt lgkmcnt(0)
  0040: v_cmpx_gt_u32_e32 s24, v13
  0044: s_cbranch_execz 0x298                                ; -> L_0aa8
  0048: s_lshl_b32 s26, s25, 1
  004c: s_load_dwordx4 s[8:11], s[4:5], 32
  0054: s_add_i32 s26, s26, 2
  0058: s_load_dwordx4 s[12:15], s[4:5], 64
  0060: v_mul_lo_u32 v0, v13, s26
  0068: s_load_dwordx4 s[0:3], s[4:5], 96
  0070: v_mul_u32_u24_e32 v39, 12, v13
  0074: s_buffer_load_dwordx4 s[20:23], s[16:19], 8
  007c: v_lshlrev_b32_e32 v0, 2, v0
  0080: buffer_load_dwordx2 v[14:15], v0, s[16:19], 0 offen offset:24
  0088: s_waitcnt lgkmcnt(0)
  008c: buffer_load_dwordx3 v[22:24], v39, s[8:11], 0 offen
  0094: s_buffer_load_dword s4, s[0:3], 48
  009c: s_waitcnt vmcnt(1)
  00a0: v_bfe_u32 v0, v14, 16, 16
  00a8: v_mul_legacy_f32_e32 v17, s21, v15
  00ac: s_waitcnt lgkmcnt(0)
  00b0: v_lshl_add_u32 v10, v0, 3, s4
  00b8: v_mul_legacy_f32_e32 v12, 0x3f733333, v17            ; 0x3f733333=0.95f
  00c0: buffer_load_dwordx2 v[5:6], v10, s[12:15], 0 offen offset:28
  00c8: buffer_load_dwordx3 v[7:9], off, s[12:15], s4 offset:16
  00d0: buffer_load_dwordx4 v[1:4], off, s[12:15], s4
  00d8: v_add_nc_u32_e32 v35, 28, v10
  00dc: v_min_f32_e32 v27, s20, v12
  00e0: s_waitcnt vmcnt(2)
  00e4: v_lshlrev_b32_e32 v15, 8, v6
  00e8: v_lshrrev_b32_e32 v16, 8, v5
  00ec: v_cvt_f32_u32_sdwa v18, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  00f4: s_waitcnt vmcnt(0)
  00f8: s_mov_b32 null, 0
  00fc: v_readfirstlane_b32 s5, v4
  0100: v_perm_b32 v5, v15, v5, 0xc060500
  010c: v_cvt_f32_u32_e32 v10, v16
  0110: v_fma_f32 v18, v18, v9, v3
  0118: s_cmp_eq_u32 s5, 0
  011c: v_cvt_f32_u32_e32 v15, v5
  0120: v_fma_f32 v31, v10, v7, v1
  0128: v_fma_f32 v5, v15, v8, v2
  0130: s_cbranch_scc1 9                                     ; -> L_0158
  0134: s_cmp_eq_u32 s5, 1
  0138: s_cselect_b32 s0, exec_lo, 0
  013c: v_cndmask_b32_e64 v12, v31, v5, s0
  0144: v_cndmask_b32_e64 v5, v5, v18, s0
  014c: v_cndmask_b32_e64 v31, v18, v31, s0
  0154: v_mov_b32_e32 v18, v12
L_0158:
  0158: v_lshlrev_b32_e32 v12, 3, v14
  015c: s_add_i32 s6, s4, 16
  0160: s_cmp_eq_u32 s5, 0
  0164: v_and_b32_e32 v12, 0x7fff8, v12
  016c: v_add_nc_u32_e32 v12, s4, v12
  0170: buffer_load_dwordx2 v[14:15], v12, s[12:15], 0 offen offset:28
  0178: v_add_nc_u32_e32 v12, 28, v12
  017c: s_waitcnt vmcnt(0)
  0180: v_lshlrev_b32_e32 v16, 8, v15
  0184: v_lshrrev_b32_e32 v19, 8, v14
  0188: v_cvt_f32_u32_sdwa v6, v15 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0190: v_perm_b32 v14, v16, v14, 0xc060500
  019c: v_cvt_f32_u32_e32 v16, v19
  01a0: v_fma_f32 v15, v6, v9, v3
  01a8: v_cvt_f32_u32_e32 v19, v14
  01ac: v_fma_f32 v14, v16, v7, v1
  01b4: v_mov_b32_e32 v21, v15
  01b8: v_fma_f32 v16, v19, v8, v2
  01c0: v_mov_b32_e32 v20, v14
  01c4: v_mov_b32_e32 v19, v16
  01c8: s_cbranch_scc1 8                                     ; -> L_01ec
  01cc: s_cmp_eq_u32 s5, 1
  01d0: s_cselect_b32 s0, exec_lo, 0
  01d4: v_cndmask_b32_e64 v21, v14, v16, s0
  01dc: v_cndmask_b32_e64 v19, v16, v15, s0
  01e4: v_cndmask_b32_e64 v20, v15, v14, s0
L_01ec:
  01ec: v_sub_f32_e32 v18, v18, v21
  01f0: v_sub_f32_e32 v19, v5, v19
  01f4: v_sub_f32_e32 v20, v31, v20
  01f8: v_mul_legacy_f32_e32 v6, v18, v18
  01fc: v_cmp_le_f32_e64 s0, v20, v27
  0204: v_fmac_f32_e32 v6, v19, v19
  0208: v_fmac_f32_e32 v6, v20, v20
  020c: v_sqrt_f32_e32 v10, v6
  0210: v_cmp_le_f32_e32 vcc_lo, v10, v27
  0214: s_or_b32 s0, vcc_lo, s0
  0218: s_and_saveexec_b32 s0, s0
  021c: v_mov_b32_e32 v6, v17
  0220: v_mov_b32_e32 v5, 1.0
  0224: v_mov_b32_e32 v4, 1
  0228: s_andn2_b32 exec_lo, s0, exec_lo
  022c: s_cbranch_execz 16                                   ; -> L_0270
  0230: v_mov_b32_e32 v6, v24
  0234: v_mov_b32_e32 v4, 0
  0238: s_mov_b32 s1, exec_lo
  023c: v_cmpx_ne_u32_e32 0, v22
  0240: v_mad_f32 v4, -2.0, v27, v10
  0248: v_mul_legacy_f32_e64 v5, s23, s30
  0250: v_max_f32_e32 v4, 0, v4
  0254: v_mul_legacy_f32_e32 v27, v5, v4
  0258: v_mov_b32_e32 v4, v22
  025c: v_min_f32_e32 v27, v24, v27
  0260: v_sub_f32_e32 v6, v24, v27
  0264: v_mov_b32_e32 v17, v6
  0268: s_mov_b32 exec_lo, s1
  026c: v_mov_b32_e32 v5, v23
L_0270:
  0270: s_mov_b32 exec_lo, s0
  0274: v_cvt_f32_u32_e32 v22, s24
  0278: s_sub_i32 s0, 0, s24
  027c: v_add_nc_u32_e32 v23, 1, v13
  0280: v_cmp_ne_u32_e64 s1, 0, v4
  0288: v_add_nc_u32_e32 v26, -2, v13
  028c: v_rcp_iflag_f32_e32 v22, v22
  0290: v_and_b32_e32 v28, 1, v11
  0294: v_mul_legacy_f32_e32 v22, 0x4f7ffffe, v22
  029c: v_cvt_u32_f32_e32 v22, v22
  02a0: v_readfirstlane_b32 s3, v22
  02a4: v_add_nc_u32_e32 v22, -1, v13
  02a8: s_mul_i32 s0, s0, s3
  02ac: s_mul_hi_u32 s0, s3, s0
  02b0: s_add_i32 s3, s3, s0
  02b4: v_mul_hi_u32 v24, v23, s3
  02bc: v_mul_hi_u32 v25, v22, s3
  02c4: v_mul_hi_u32 v30, v26, s3
  02cc: v_mul_lo_u32 v24, v24, s24
  02d4: v_mul_lo_u32 v25, v25, s24
  02dc: v_sub_nc_u32_e32 v23, v23, v24
  02e0: v_sub_nc_u32_e32 v22, v22, v25
  02e4: v_subrev_nc_u32_e32 v25, s24, v23
  02e8: v_cmp_le_u32_e32 vcc_lo, s24, v23
  02ec: v_subrev_nc_u32_e32 v24, s24, v22
  02f0: v_cmp_le_u32_e64 s0, s24, v22
  02f8: v_cndmask_b32_e32 v23, v23, v25, vcc_lo
  02fc: v_cndmask_b32_e64 v22, v22, v24, s0
  0304: v_cmp_gt_f32_e64 s0, v10, v17
  030c: v_subrev_nc_u32_e32 v24, s24, v23
  0310: v_cmp_le_u32_e64 s2, s24, v23
  0318: v_subrev_nc_u32_e32 v25, s24, v22
  031c: v_cmp_le_u32_e32 vcc_lo, s24, v22
  0320: s_and_b32 s0, s0, s1
  0324: v_cndmask_b32_e64 v23, v23, v24, s2
  032c: v_cndmask_b32_e64 v4, v4, 0, s0
  0334: v_cndmask_b32_e32 v22, v22, v25, vcc_lo
  0338: v_cmp_eq_u32_e64 s0, 0, v28
  0340: v_xor_b32_e32 v28, 1, v28
  0344: v_mul_i32_i24_e32 v25, 4, v23
  0348: v_mul_i32_i24_e32 v31, 4, v23
  034c: v_mul_i32_i24_e32 v27, 4, v22
  0350: ds_bpermute_b32 v25, v25, v4
  0358: ds_bpermute_b32 v43, v27, v4
  0360: v_add_nc_u32_e32 v27, 2, v13
  0364: v_mul_hi_u32 v29, v27, s3
  036c: v_mul_lo_u32 v29, v29, s24
  0374: s_waitcnt lgkmcnt(0)
  0378: v_cmp_ne_u32_e32 vcc_lo, v43, v25
  037c: v_mul_lo_u32 v25, v30, s24
  0384: v_mul_i32_i24_e32 v30, 4, v22
  0388: v_sub_nc_u32_e32 v27, v27, v29
  038c: s_or_b32 s0, s0, vcc_lo
  0390: v_cndmask_b32_e64 v4, v43, v4, s0
  0398: v_subrev_nc_u32_e32 v29, s24, v27
  039c: v_sub_nc_u32_e32 v25, v26, v25
  03a0: v_cmp_le_u32_e64 s0, s24, v27
  03a8: v_mul_i32_i24_e32 v43, 4, v23
  03ac: ds_bpermute_b32 v24, v31, v4
  03b4: ds_bpermute_b32 v30, v30, v4
  03bc: v_subrev_nc_u32_e32 v26, s24, v25
  03c0: v_cmp_le_u32_e64 s1, s24, v25
  03c8: v_and_b32_e32 v31, 1, v11
  03cc: v_cndmask_b32_e64 v47, v25, v26, s1
  03d4: v_cndmask_b32_e64 v26, v27, v29, s0
  03dc: v_mul_i32_i24_e32 v27, 4, v22
  03e0: ds_bpermute_b32 v29, v43, v5
  03e8: v_cmp_eq_u32_e64 s0, 1, v31
  03f0: v_subrev_nc_u32_e32 v33, s24, v47
  03f4: v_cmp_le_u32_e64 s2, s24, v47
  03fc: ds_bpermute_b32 v27, v27, v5
  0404: v_subrev_nc_u32_e32 v32, s24, v26
  0408: v_cmp_le_u32_e64 s3, s24, v26
  0410: v_mul_i32_i24_e32 v22, 4, v22
  0414: v_cndmask_b32_e64 v25, v47, v33, s2
  041c: s_waitcnt lgkmcnt(2)
  0420: v_cmp_ne_u32_e64 s1, v30, v24
  0428: v_cndmask_b32_e64 v24, v26, v32, s3
  0430: v_mul_i32_i24_e32 v26, 4, v23
  0434: v_mul_i32_i24_e32 v25, 4, v25
  0438: s_or_b32 s0, s0, s1
  043c: v_mul_i32_i24_e32 v23, 4, v24
  0440: v_cndmask_b32_e64 v4, v30, v4, s0
  0448: v_cndmask_b32_e64 v30, 0, 1, vcc_lo
  0450: s_xor_b32 s0, s0, -1
  0454: ds_bpermute_b32 v24, v25, v4
  045c: ds_bpermute_b32 v25, v26, v4
  0464: ds_bpermute_b32 v26, v22, v4
  046c: ds_bpermute_b32 v23, v23, v4
  0474: s_waitcnt lgkmcnt(4)
  0478: v_add_f32_e64 v22, v29, v27 div:2
  0480: v_or_b32_e32 v27, v30, v28
  0484: v_cmp_eq_u32_e32 vcc_lo, 0, v4
  0488: v_min_f32_e32 v22, v5, v22
  048c: v_cmp_ne_u32_e64 s1, 1, v27
  0494: s_or_b32 s0, s1, s0
  0498: v_cndmask_b32_e64 v22, v5, v22, s0
  04a0: s_and_saveexec_b32 s1, vcc_lo
  04a4: s_cbranch_execz 15                                   ; -> L_04e4
  04a8: s_mov_b32 s2, exec_lo
  04ac: s_waitcnt lgkmcnt(1)
  04b0: v_cmpx_eq_u32_e32 v26, v25
  04b4: s_cbranch_execz 8                                    ; -> L_04d8
  04b8: s_waitcnt lgkmcnt(0)
  04bc: v_or_b32_e32 v23, v23, v24
  04c0: v_max_f32_e32 v24, 0x3e19999a, v22                   ; 0x3e19999a=0.15f
  04c8: v_cmp_eq_u32_e64 s0, 0, v23
  04d0: v_cndmask_b32_e64 v22, v24, v22, s0
L_04d8:
  04d8: s_andn2_b32 exec_lo, s2, exec_lo
  04dc: v_max_f32_e32 v22, 0x3ecccccd, v22                   ; 0x3ecccccd=0.4f
L_04e4:
  04e4: s_mov_b32 exec_lo, s1
  04e8: v_lshrrev_b32_e32 v11, 5, v11
  04ec: s_mov_b32 s0, exec_lo
  04f0: v_cmpx_lt_f32_e32 0x3c23d70a, v22                    ; 0x3c23d70a=0.01f
  04f8: s_cbranch_execz 0x167                                ; -> L_0a98
  04fc: s_and_saveexec_b32 s1, vcc_lo
  0500: s_cbranch_execz 10                                   ; -> L_052c
  0504: v_mul_legacy_f32_e64 v5, s22, s30
  050c: v_fma_f32 v5, v22, -v5, v22
  0514: v_cmp_gt_f32_e32 vcc_lo, 0x3c23d70a, v5              ; 0x3c23d70a=0.01f
  051c: s_waitcnt lgkmcnt(0)
  0520: v_cndmask_b32_e64 v23, 1.0, 0, vcc_lo
  0528: v_mul_legacy_f32_e32 v5, v23, v5
L_052c:
  052c: s_mov_b32 exec_lo, s1
  0530: v_min_f32_e32 v17, v10, v17
  0534: v_add_f32_e32 v21, 0x358637bd, v10                   ; 0x358637bd=1e-06f
  053c: s_mov_b32 s1, exec_lo
  0540: v_mul_legacy_f32_e32 v17, v17, v22
  0544: v_rcp_f32_e32 v21, v21
  0548: v_mul_legacy_f32_e32 v18, v17, v18
  054c: v_mul_legacy_f32_e32 v19, v17, v19
  0550: v_mul_legacy_f32_e32 v27, v17, v20
  0554: s_waitcnt lgkmcnt(0)
  0558: v_mul_legacy_f32_e32 v23, v19, v21
  055c: v_mul_legacy_f32_e32 v18, v18, v21
  0560: v_mul_legacy_f32_e32 v24, v27, v21
  0564: v_mul_legacy_f32_e32 v31, 0x3f19999a, v23            ; 0x3f19999a=0.6f
  056c: v_mul_legacy_f32_e32 v22, 0x3f19999a, v18            ; 0x3f19999a=0.6f
  0574: v_mul_legacy_f32_e32 v20, 0x3f19999a, v24            ; 0x3f19999a=0.6f
  057c: v_mul_legacy_f32_e32 v34, 0x3ecccccd, v18            ; 0x3ecccccd=0.4f
  0584: v_mul_legacy_f32_e32 v19, 0x3ecccccd, v23            ; 0x3ecccccd=0.4f
  058c: v_mul_legacy_f32_e32 v43, 0x3ecccccd, v24            ; 0x3ecccccd=0.4f
  0594: v_cmpx_gt_u32_e32 s25, v11
  0598: s_cbranch_execz 0xb0                                 ; -> L_085c
  059c: v_mul_lo_u32 v10, v13, s26
  05a4: v_lshlrev_b32_e32 v12, 1, v11
  05a8: s_cmp_eq_u32 s5, 0
  05ac: v_add_lshl_u32 v10, v12, v10, 2
  05b4: buffer_load_dwordx2 v[12:13], v10, s[16:19], 0 offen offset:32
  05bc: s_waitcnt vmcnt(0)
  05c0: v_lshlrev_b32_e32 v10, 3, v12
  05c4: v_and_b32_e32 v10, 0x7fff8, v10
  05cc: v_add_nc_u32_e32 v16, s4, v10
  05d0: buffer_load_dwordx2 v[14:15], v16, s[12:15], 0 offen offset:28
  05d8: s_waitcnt vmcnt(0)
  05dc: v_lshlrev_b32_e32 v27, 8, v15
  05e0: v_lshrrev_b32_e32 v23, 8, v14
  05e4: v_cvt_f32_u32_sdwa v26, v15 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  05ec: v_perm_b32 v10, v27, v14, 0xc060500
  05f8: v_cvt_f32_u32_e32 v14, v23
  05fc: v_fma_f32 v15, v26, v9, v3
  0604: v_cvt_f32_u32_e32 v23, v10
  0608: v_lshrrev_b32_e32 v10, 16, v12
  060c: v_add_nc_u32_e32 v12, 28, v16
  0610: v_fma_f32 v14, v14, v7, v1
  0618: v_fma_f32 v16, v23, v8, v2
  0620: s_cbranch_scc1 9                                     ; -> L_0648
  0624: s_cmp_eq_u32 s5, 1
  0628: s_cselect_b32 s2, exec_lo, 0
  062c: v_cndmask_b32_e64 v23, v14, v16, s2
  0634: v_cndmask_b32_e64 v16, v16, v15, s2
  063c: v_cndmask_b32_e64 v14, v15, v14, s2
  0644: v_mov_b32_e32 v15, v23
L_0648:
  0648: v_fmac_f32_e32 v15, v13, v22
  064c: v_fmac_f32_e32 v16, v13, v31
  0650: v_fmac_f32_e32 v14, v13, v20
  0654: s_cmp_eq_u32 s5, 0
  0658: s_cbranch_scc1 10                                    ; -> L_0684
  065c: s_cmp_eq_u32 s5, 1
  0660: s_cselect_b32 s2, exec_lo, 0
  0664: v_cndmask_b32_e64 v20, v16, v15, s2
  066c: v_cndmask_b32_e64 v21, v15, v14, s2
  0674: v_cndmask_b32_e64 v15, v14, v16, s2
  067c: v_mov_b32_e32 v16, v20
  0680: v_mov_b32_e32 v14, v21
L_0684:
  0684: v_rcp_f32_e32 v23, v8
  0688: v_subrev_f32_e32 v16, v2, v16
  068c: v_subrev_f32_e32 v14, v1, v14
  0690: v_subrev_f32_e32 v15, v3, v15
  0694: v_lshl_add_u32 v10, v10, 3, s4
  069c: v_rcp_f32_e32 v21, v7
  06a0: v_rcp_f32_e32 v22, v9
  06a4: v_mul_legacy_f32_e32 v16, v23, v16
  06a8: v_mul_legacy_f32_e32 v14, v21, v14
  06ac: v_med3_f32 v16, v16, 0, 0x4b7fffff                   ; 0x4b7fffff=1.677722e+07f
  06b8: v_mul_legacy_f32_e32 v15, v22, v15
  06bc: v_med3_f32 v14, v14, 0, 0x4b7fffff                   ; 0x4b7fffff=1.677722e+07f
  06c8: v_cvt_u32_f32_e32 v16, v16
  06cc: v_med3_f32 v15, v15, 0, 0x477fff00                   ; 0x477fff00=65535f
  06d8: v_cvt_u32_f32_e32 v14, v14
  06dc: v_lshrrev_b32_e32 v20, 8, v16
  06e0: v_cvt_u32_f32_sdwa v15, v15 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  06e8: v_perm_b32 v14, v14, v16, 0x6050400
  06f4: v_and_or_b32 v15, v20, 0xffff, v15
  0700: buffer_store_dwordx2 v[14:15], v12, s[12:15], 0 offen
  0708: buffer_load_dwordx2 v[24:25], v10, s[12:15], 0 offen offset:28
  0710: buffer_load_dwordx3 v[14:16], off, s[12:15], s6
  0718: buffer_load_dwordx4 v[20:23], off, s[12:15], s4
  0720: v_add_nc_u32_e32 v10, 28, v10
  0724: s_waitcnt vmcnt(2)
  0728: v_lshlrev_b32_e32 v27, 8, v25
  072c: v_lshrrev_b32_e32 v26, 8, v24
  0730: v_cvt_f32_u32_sdwa v25, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0738: s_waitcnt vmcnt(0)
  073c: v_readfirstlane_b32 s2, v23
  0740: v_perm_b32 v12, v27, v24, 0xc060500
  074c: v_cvt_f32_u32_e32 v27, v26
  0750: v_fma_f32 v23, v25, v16, v22
  0758: s_cmp_eq_u32 s2, 0
  075c: v_cvt_f32_u32_e32 v26, v12
  0760: v_fma_f32 v30, v27, v14, v20
  0768: v_fma_f32 v24, v26, v15, v21
  0770: s_cbranch_scc1 9                                     ; -> L_0798
  0774: s_cmp_eq_u32 s2, 1
  0778: s_cselect_b32 s3, exec_lo, 0
  077c: v_cndmask_b32_e64 v25, v30, v24, s3
  0784: v_cndmask_b32_e64 v24, v24, v23, s3
  078c: v_cndmask_b32_e64 v30, v23, v30, s3
  0794: v_mov_b32_e32 v23, v25
L_0798:
  0798: v_fmac_f32_e64 v23, -v13, v34
  07a0: v_fmac_f32_e64 v24, -v13, v19
  07a8: v_fmac_f32_e64 v30, -v13, v43
  07b0: s_cmp_eq_u32 s2, 0
  07b4: s_cbranch_scc1 10                                    ; -> L_07e0
  07b8: s_cmp_eq_u32 s2, 1
  07bc: s_cselect_b32 s2, exec_lo, 0
  07c0: v_cndmask_b32_e64 v13, v24, v23, s2
  07c8: v_cndmask_b32_e64 v17, v23, v30, s2
  07d0: v_cndmask_b32_e64 v23, v30, v24, s2
  07d8: v_mov_b32_e32 v24, v13
  07dc: v_mov_b32_e32 v30, v17
L_07e0:
  07e0: v_rcp_f32_e32 v13, v15
  07e4: v_subrev_f32_e32 v12, v20, v30
  07e8: v_subrev_f32_e32 v17, v22, v23
  07ec: v_rcp_f32_e32 v14, v14
  07f0: v_rcp_f32_e32 v15, v16
  07f4: v_subrev_f32_e32 v16, v21, v24
  07f8: v_mul_legacy_f32_e32 v12, v14, v12
  07fc: v_mul_legacy_f32_e32 v13, v13, v16
  0800: v_mul_legacy_f32_e32 v14, v15, v17
  0804: v_med3_f32 v13, v13, 0, 0x4b7fffff                   ; 0x4b7fffff=1.677722e+07f
  0810: v_med3_f32 v12, v12, 0, 0x4b7fffff                   ; 0x4b7fffff=1.677722e+07f
  081c: v_med3_f32 v14, v14, 0, 0x477fff00                   ; 0x477fff00=65535f
  0828: v_cvt_u32_f32_e32 v13, v13
  082c: v_cvt_u32_f32_e32 v12, v12
  0830: v_cvt_u32_f32_sdwa v14, v14 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0838: v_lshrrev_b32_e32 v15, 8, v13
  083c: v_perm_b32 v12, v12, v13, 0x6050400
  0848: v_and_or_b32 v13, v15, 0xffff, v14
  0854: buffer_store_dwordx2 v[12:13], v10, s[12:15], 0 offen
L_085c:
  085c: s_andn2_b32 exec_lo, s1, exec_lo
  0860: s_cbranch_execz 0x8d                                 ; -> L_0a98
  0864: s_mov_b32 s2, exec_lo
  0868: v_cmpx_eq_u32_e32 4, v11
  086c: s_cbranch_execz 0x8a                                 ; -> L_0a98
  0870: s_cmp_lg_u32 s5, 0
  0874: s_cbranch_scc0 9                                     ; -> L_089c
  0878: s_cmp_eq_u32 s5, 1
  087c: s_cselect_b32 s3, exec_lo, 0
  0880: v_cndmask_b32_e64 v13, v14, v16, s3
  0888: v_cndmask_b32_e64 v16, v16, v15, s3
  0890: v_cndmask_b32_e64 v14, v15, v14, s3
  0898: v_mov_b32_e32 v15, v13
L_089c:
  089c: v_add_f32_e32 v13, v15, v22
  08a0: v_add_f32_e32 v15, v16, v31
  08a4: v_add_f32_e32 v14, v14, v20
  08a8: s_cmp_eq_u32 s5, 0
  08ac: s_cbranch_scc1 10                                    ; -> L_08d8
  08b0: s_cmp_eq_u32 s5, 1
  08b4: s_cselect_b32 s3, exec_lo, 0
  08b8: v_cndmask_b32_e64 v16, v15, v13, s3
  08c0: v_cndmask_b32_e64 v20, v13, v14, s3
  08c8: v_cndmask_b32_e64 v13, v14, v15, s3
  08d0: v_mov_b32_e32 v15, v16
  08d4: v_mov_b32_e32 v14, v20
L_08d8:
  08d8: v_rcp_f32_e32 v8, v8
  08dc: v_subrev_f32_e32 v2, v2, v15
  08e0: v_subrev_f32_e32 v1, v1, v14
  08e4: v_subrev_f32_e32 v3, v3, v13
  08e8: v_rcp_f32_e32 v7, v7
  08ec: v_rcp_f32_e32 v9, v9
  08f0: v_mul_legacy_f32_e32 v2, v8, v2
  08f4: v_mul_legacy_f32_e32 v1, v7, v1
  08f8: v_med3_f32 v2, v2, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  0904: v_mul_legacy_f32_e32 v3, v9, v3
  0908: v_med3_f32 v1, v1, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  0914: v_cvt_u32_f32_e32 v2, v2
  0918: v_med3_f32 v3, v3, 0, 0x477fff00                     ; 0x477fff00=65535f
  0924: v_cvt_u32_f32_e32 v1, v1
  0928: v_lshrrev_b32_e32 v10, 8, v2
  092c: v_cvt_u32_f32_sdwa v3, v3 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0934: v_perm_b32 v1, v1, v2, 0x6050400
  0940: v_and_or_b32 v2, v10, 0xffff, v3
  094c: buffer_store_dwordx2 v[1:2], v12, s[12:15], 0 offen
  0954: buffer_load_dwordx2 v[7:8], v35, s[12:15], 0 offen
  095c: buffer_load_dwordx3 v[1:3], off, s[12:15], s6
  0964: buffer_load_dwordx4 v[12:15], off, s[12:15], s4
  096c: s_waitcnt vmcnt(2)
  0970: v_lshlrev_b32_e32 v9, 8, v8
  0974: v_lshrrev_b32_e32 v16, 8, v7
  0978: s_waitcnt vmcnt(0)
  097c: v_readfirstlane_b32 s3, v15
  0980: v_perm_b32 v7, v9, v7, 0xc060500
  098c: v_cvt_f32_u32_e32 v23, v16
  0990: v_cvt_f32_u32_sdwa v16, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0998: s_cmp_eq_u32 s3, 0
  099c: v_cvt_f32_u32_e32 v7, v7
  09a0: v_fma_f32 v8, v23, v1, v12
  09a8: v_fma_f32 v9, v7, v2, v13
  09b0: v_fma_f32 v7, v16, v3, v14
  09b8: s_cbranch_scc1 9                                     ; -> L_09e0
  09bc: s_cmp_eq_u32 s3, 1
  09c0: s_cselect_b32 s4, exec_lo, 0
  09c4: v_cndmask_b32_e64 v15, v8, v9, s4
  09cc: v_cndmask_b32_e64 v9, v9, v7, s4
  09d4: v_cndmask_b32_e64 v8, v7, v8, s4
  09dc: v_mov_b32_e32 v7, v15
L_09e0:
  09e0: v_sub_f32_e32 v7, v7, v34
  09e4: v_sub_f32_e32 v10, v9, v19
  09e8: v_sub_f32_e32 v17, v8, v43
  09ec: s_cmp_eq_u32 s3, 0
  09f0: s_cbranch_scc1 10                                    ; -> L_0a1c
  09f4: s_cmp_eq_u32 s3, 1
  09f8: s_cselect_b32 s3, exec_lo, 0
  09fc: v_cndmask_b32_e64 v15, v10, v7, s3
  0a04: v_cndmask_b32_e64 v16, v7, v17, s3
  0a0c: v_cndmask_b32_e64 v7, v17, v10, s3
  0a14: v_mov_b32_e32 v10, v15
  0a18: v_mov_b32_e32 v17, v16
L_0a1c:
  0a1c: v_rcp_f32_e32 v2, v2
  0a20: v_subrev_f32_e32 v9, v13, v10
  0a24: v_subrev_f32_e32 v8, v12, v17
  0a28: v_subrev_f32_e32 v7, v14, v7
  0a2c: v_rcp_f32_e32 v1, v1
  0a30: v_rcp_f32_e32 v18, v3
  0a34: v_mul_legacy_f32_e32 v2, v2, v9
  0a38: v_mul_legacy_f32_e32 v1, v1, v8
  0a3c: v_med3_f32 v2, v2, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  0a48: v_mul_legacy_f32_e32 v3, v18, v7
  0a4c: v_med3_f32 v1, v1, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  0a58: v_cvt_u32_f32_e32 v2, v2
  0a5c: v_med3_f32 v3, v3, 0, 0x477fff00                     ; 0x477fff00=65535f
  0a68: v_cvt_u32_f32_e32 v1, v1
  0a6c: v_lshrrev_b32_e32 v10, 8, v2
  0a70: v_cvt_u32_f32_sdwa v3, v3 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0a78: v_perm_b32 v1, v1, v2, 0x6050400
  0a84: v_and_or_b32 v2, v10, 0xffff, v3
  0a90: buffer_store_dwordx2 v[1:2], v35, s[12:15], 0 offen
L_0a98:
  0a98: s_mov_b32 exec_lo, s0
  0a9c: v_cmpx_eq_u32_e32 0, v11
  0aa0: s_cbranch_execz 1                                    ; -> L_0aa8
  0aa4: s_branch 2                                           ; -> L_0ab0
L_0aa8:
  0aa8: s_endpgm
  0aac: s_nop 0
L_0ab0:
  0ab0: s_nop 0
  0ab4: s_nop 0
  0ab8: s_nop 0
  0abc: buffer_store_dwordx3 v[4:6], v39, s[8:11], 0 offen
  0ac4: s_endpgm
