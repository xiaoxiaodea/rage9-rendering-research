; ============================================================================
; SHADER: smh_sim_0:CS_SolvePerSplineConstraint_a913d34f_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x868 (1792B, header) | INSNS: 317 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 73 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x108 (264) reg=  6 stride=36 dw=4
;   cbv  root=constants    slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=79 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=80 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=81 tbl_off=0x038
;   slot= 1 type=constants      sgpr=s5..s8 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s9..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_mul_i32 s16, s8, 0x150
  0014: s_load_dwordx4 s[20:23], s[4:5], 0x2a0
  001c: s_add_i32 s0, s16, 0x120
  0024: s_mov_b32 s6, s9
  0028: s_mov_b32 s7, 0
  002c: v_lshl_add_u32 v0, s10, 3, v0
  0034: s_waitcnt lgkmcnt(0)
  0038: s_buffer_load_dword s0, s[20:23], s0
  0040: s_waitcnt lgkmcnt(0)
  0044: s_lshl_b32 s0, s0, 5
  0048: s_load_dwordx4 s[12:15], s[6:7], s0
  0050: s_waitcnt lgkmcnt(0)
  0054: s_buffer_load_dword s0, s[12:15], 88
  005c: s_waitcnt lgkmcnt(0)
  0060: s_and_b32 s0, s0, 0xffff
  0068: v_cmpx_gt_u32_e32 s0, v0
  006c: s_cbranch_execz 0x1a3                                ; -> L_06fc
  0070: s_add_i32 s0, s16, 84
  0078: s_add_i32 s1, s16, 0x140
  0080: s_buffer_load_dword s0, s[20:23], s0
  0088: s_buffer_load_dword s24, s[20:23], s1
  0090: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  0098: s_load_dwordx4 s[4:7], s[4:5], 0x420
  00a0: s_add_i32 s3, s16, 0x68
  00a8: s_add_i32 s1, s16, 0x64
  00b0: s_waitcnt lgkmcnt(0)
  00b4: s_and_b32 s25, s0, 0xff
  00bc: s_add_i32 s0, s16, 0xf0
  00c4: v_mul_lo_u32 v5, s25, v0
  00cc: s_buffer_load_dword s26, s[20:23], s0
  00d4: s_add_i32 s0, s16, 96
  00dc: s_buffer_load_dword s0, s[20:23], s0
  00e4: s_buffer_load_dword s1, s[20:23], s1
  00ec: s_buffer_load_dword s3, s[20:23], s3
  00f4: v_lshlrev_b32_e32 v20, 4, v5
  00f8: v_add_nc_u32_e32 v9, s24, v20
  00fc: buffer_load_dwordx2 v[10:11], v9, s[8:11], 0 offen
  0104: s_waitcnt lgkmcnt(0)
  0108: v_add_nc_u32_e32 v0, s26, v5
  010c: s_lshr_b32 s19, s0, 16
  0110: s_lshr_b32 s18, s1, 16
  0114: buffer_load_dword v4, v0, s[4:7], 0 idxen offset:32
  011c: buffer_load_dwordx3 v[1:3], v0, s[4:7], 0 idxen offset:12
  0124: buffer_load_dwordx3 v[6:8], v0, s[4:7], 0 idxen
  012c: s_lshr_b32 s17, s3, 16
  0130: v_cvt_f32_f16_e32 v13, s0
  0134: v_cvt_f32_f16_e32 v18, s17
  0138: v_cvt_f32_f16_e32 v14, s1
  013c: v_cvt_f32_f16_e32 v15, s3
  0140: v_cvt_f32_f16_e32 v16, s19
  0144: v_cvt_f32_f16_e32 v17, s18
  0148: s_add_i32 s17, s25, -1
  014c: v_readfirstlane_b32 s37, v14
  0150: v_readfirstlane_b32 s36, v15
  0154: v_readfirstlane_b32 s38, v13
  0158: v_readfirstlane_b32 s39, v18
  015c: v_readfirstlane_b32 s40, v17
  0160: v_readfirstlane_b32 s41, v16
  0164: s_max_i32 s27, s17, 0
  0168: s_cmp_lt_u32 s25, 2
  016c: s_waitcnt vmcnt(3)
  0170: v_cvt_f32_u32_sdwa v12, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0178: v_cvt_f32_u32_sdwa v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0180: v_cvt_f32_u32_sdwa v10, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0188: v_mul_legacy_f32_e32 v12, 0x37800080, v12            ; 0x37800080=1.525902e-05f
  0190: v_mul_legacy_f32_e32 v11, 0x37800080, v11            ; 0x37800080=1.525902e-05f
  0198: v_mul_legacy_f32_e32 v10, 0x37800080, v10            ; 0x37800080=1.525902e-05f
  01a0: v_fma_mix_f32 v16, v12, s1, s1 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01a8: v_fma_mix_f32 v19, v11, s3, s3 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01b0: v_fma_mix_f32 v18, v10, s0, s0 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01b8: s_cbranch_scc1 0x12c                                 ; -> L_066c
  01bc: s_buffer_load_dword s28, s[12:15], 56
  01c4: v_add_nc_u32_e32 v21, 1, v5
  01c8: v_lshlrev_b32_e32 v11, 1, v5
  01cc: s_add_i32 s0, s16, 60
  01d0: v_cvt_f32_u32_e32 v24, s2
  01d4: s_buffer_load_dword s0, s[20:23], s0
  01dc: v_lshlrev_b32_e32 v10, 1, v21
  01e0: v_and_b32_e32 v11, -4, v11
  01e4: v_add_nc_u32_e32 v13, s26, v21
  01e8: v_mul_legacy_f32_e32 v24, 0x39800801, v24            ; 0x39800801=0.0002442003f
  01f0: v_cmp_ne_u32_e64 vcc_lo, s2, 0
  01f8: v_and_b32_e32 v10, -4, v10
  01fc: v_lshlrev_b32_e32 v21, 4, v21
  0200: s_add_i32 s19, s16, 0xc4
  0208: s_add_i32 s17, s16, 0xa0
  0210: s_buffer_load_dword s30, s[20:23], s19
  0218: s_add_i32 s18, s16, 16
  021c: s_add_i32 s31, s16, 32
  0220: v_and_b32_e32 v20, 16, v20
  0224: s_buffer_load_dword s29, s[20:23], s17
  022c: s_waitcnt lgkmcnt(0)
  0230: v_add_nc_u32_e32 v10, s28, v10
  0234: v_add_nc_u32_e32 v11, s28, v11
  0238: v_and_b32_e32 v21, 16, v21
  023c: s_mov_b32 s45, 1
  0240: buffer_load_dword v22, v10, s[12:15], 0 offen
  0248: buffer_load_dword v23, v11, s[12:15], 0 offen
  0250: buffer_load_dword v25, v9, s[8:11], 0 offen offset:12
  0258: buffer_load_dwordx3 v[9:11], v13, s[4:7], 0 idxen offset:12
  0260: buffer_load_dword v17, v13, s[4:7], 0 idxen offset:28
  0268: buffer_load_dword v12, v13, s[4:7], 0 idxen offset:32
  0270: buffer_load_dwordx3 v[13:15], v13, s[4:7], 0 idxen
  0278: v_cvt_f32_f16_e32 v26, s0
  027c: s_buffer_load_dwordx4 s[0:3], s[20:23], s16
  0284: s_buffer_load_dwordx4 s[16:19], s[20:23], s18
  028c: s_buffer_load_dwordx4 s[20:23], s[20:23], s31
  0294: s_mov_b32 s31, 0xc11e6667                            ; 0xc11e6667=-9.900001f
  029c: v_cndmask_b32_e32 v24, v26, v24, vcc_lo
  02a0: s_lshr_b32 s30, s30, 16
  02a4: v_max_f32_e32 v24, 0x3b360b61, v24                   ; 0x3b360b61=0.002777778f
  02ac: v_rcp_f32_e32 v26, v24
  02b0: v_fma_f32 v47, v24, s31, 0x3f951eb8 clamp            ; 0x3f951eb8=1.165f
  02bc: v_mov_b32_e32 v24, 0
  02c0: s_add_i32 s31, s26, -1
  02c4: v_readfirstlane_b32 s42, v26
  02c8: v_mul_legacy_f32_e64 v26, s42, s42
  02d0: v_rcp_f32_e32 v26, v26
  02d4: v_mul_legacy_f32_e64 v46, 0x44610000, v26 clamp      ; 0x44610000=900f
  02e0: s_waitcnt vmcnt(6)
  02e4: v_lshrrev_b32_e32 v27, v21, v22
  02e8: s_waitcnt vmcnt(5)
  02ec: v_lshrrev_b32_e32 v20, v20, v23
  02f0: s_waitcnt vmcnt(4)
  02f4: v_fma_mix_f32 v21, v27, v25, 0 op_sel_hi:[1,1,0]
  02fc: v_fma_mix_f32 v26, v20, v25, 0 op_sel_hi:[1,1,0]
  0304: v_cvt_f32_f16_e32 v20, v25
  0308: v_mov_b32_e32 v25, v24
  030c: v_max_f32_e32 v21, 0x358637bd, v21                   ; 0x358637bd=1e-06f
  0314: v_max_f32_e32 v22, 0x358637bd, v26                   ; 0x358637bd=1e-06f
  031c: s_branch 2                                           ; -> L_0328
L_0320:
  0320: s_waitcnt vmcnt(0)
  0324: v_mov_b32_e32 v12, v23
L_0328:
  0328: s_mov_b32 s35, s45
  032c: s_add_i32 s45, s45, 1
  0330: s_waitcnt vmcnt(0)
  0334: v_mov_b32_e32 v34, v13
  0338: s_min_i32 s32, s45, s27
  033c: v_mov_b32_e32 v35, v14
  0340: v_add_nc_u32_e32 v26, s32, v5
  0344: v_mov_b32_e32 v36, v15
  0348: v_add_nc_u32_e32 v31, s35, v5
  034c: v_mov_b32_e32 v29, v1
  0350: v_mov_b32_e32 v30, v2
  0354: v_lshlrev_b32_e32 v23, 1, v26
  0358: v_add_nc_u32_e32 v27, s26, v26
  035c: v_mov_b32_e32 v37, v3
  0360: v_mov_b32_e32 v38, v17
  0364: v_mov_b32_e32 v1, v9
  0368: v_and_b32_e32 v23, -4, v23
  036c: buffer_load_dwordx3 v[13:15], v27, s[4:7], 0 idxen
  0374: v_mov_b32_e32 v2, v10
  0378: v_mov_b32_e32 v3, v11
  037c: buffer_load_dwordx3 v[9:11], v27, s[4:7], 0 idxen offset:12
  0384: v_add_nc_u32_e32 v23, s28, v23
  0388: buffer_load_dword v17, v27, s[4:7], 0 idxen offset:28
  0390: v_lshlrev_b32_e32 v26, 4, v26
  0394: v_lshrrev_b32_e32 v42, 30, v12
  0398: v_mov_b32_e32 v41, v21
  039c: buffer_load_dword v28, v23, s[12:15], 0 offen
  03a4: v_lshl_add_u32 v23, v31, 4, s24
  03ac: v_and_b32_e32 v26, 16, v26
  03b0: v_rcp_f32_e32 v43, v22
  03b4: v_cmp_class_f32_e64 s33, v6, 0x1f8
  03c0: v_cmp_class_f32_e64 s34, v7, 0x1f8
  03cc: buffer_load_dwordx2 v[32:33], v23, s[8:11], 0 offen
  03d4: buffer_load_dword v23, v27, s[4:7], 0 idxen offset:32
  03dc: s_cmp_eq_u32 s32, s35
  03e0: v_cmp_class_f32_e64 s35, v8, 0x1f8
  03ec: s_cselect_b32 s32, exec_lo, 0
  03f0: s_and_b32 s33, s33, s34
  03f4: v_sub_f32_e32 v22, v22, v41
  03f8: v_max_f32_e32 v22, 0x358637bd, v22                   ; 0x358637bd=1e-06f
  0400: s_waitcnt vmcnt(5)
  0404: v_sub_f32_e32 v27, v14, v35
  0408: v_sub_f32_e32 v39, v13, v34
  040c: v_sub_f32_e32 v45, v15, v36
  0410: v_mul_legacy_f32_e32 v40, v27, v27
  0414: s_waitcnt vmcnt(2)
  0418: v_lshrrev_b32_e32 v26, v26, v28
  041c: v_fmac_f32_e32 v40, v39, v39
  0420: v_fma_mix_f32 v26, v26, v20, 0 op_sel_hi:[1,0,0]
  0428: v_fmac_f32_e32 v40, v45, v45
  042c: s_waitcnt vmcnt(1)
  0430: v_cvt_f32_u32_sdwa v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0438: v_max_f32_e32 v21, 0x358637bd, v26                   ; 0x358637bd=1e-06f
  0440: v_and_b32_e32 v26, 1, v42
  0444: v_mov_b32_e32 v42, s30
  0448: v_sqrt_f32_e32 v40, v40
  044c: v_mul_legacy_f32_e32 v33, 0x37800080, v33            ; 0x37800080=1.525902e-05f
  0454: v_cmp_eq_u32_e32 vcc_lo, 1, v26
  0458: v_rcp_f32_e32 v44, v21
  045c: v_cndmask_b32_e32 v26, s29, v42, vcc_lo
  0460: v_fma_f32 v42, -v41, v43, 1.0 clamp
  0468: s_and_b32 vcc_lo, s33, s35
  046c: s_cmp_ge_i32 s45, s25
  0470: v_cvt_f32_ubyte0_e32 v26, v26
  0474: v_add_f32_e32 v42, v42, v42
  0478: v_fma_f32 v40, v40, v44, -1.0
  0480: v_sub_f32_e32 v44, v36, v8
  0484: v_mul_f32_e32 v43, 0x3b808081, v26                   ; 0x3b808081=0.003921569f
  048c: v_mul_legacy_f32_e64 v28, v40, v42 clamp
  0494: v_sub_f32_e32 v42, v34, v6
  0498: v_fma_f32 v40, -v47, v43, 1.0 clamp
  04a0: v_mul_legacy_f32_e32 v26, v28, v46
  04a4: v_cndmask_b32_e32 v28, v19, v37, vcc_lo
  04a8: s_waitcnt lgkmcnt(0)
  04ac: v_mul_legacy_f32_e32 v37, s16, v1
  04b0: v_mul_legacy_f32_e32 v26, v26, v40
  04b4: v_sub_f32_e32 v40, v35, v7
  04b8: v_fmac_f32_e32 v37, s17, v2
  04bc: v_fmac_f32_e32 v42, v26, v39
  04c0: v_fmac_f32_e32 v40, v26, v27
  04c4: v_fmac_f32_e32 v44, v26, v45
  04c8: v_mul_legacy_f32_e32 v45, s0, v1
  04cc: v_fmac_f32_e32 v37, s18, v3
  04d0: v_mul_legacy_f32_e32 v27, v40, v40
  04d4: v_fmac_f32_e32 v45, s1, v2
  04d8: v_fmac_f32_e32 v27, v42, v42
  04dc: v_fmac_f32_e32 v45, s2, v3
  04e0: v_fmac_f32_e32 v27, v44, v44
  04e4: v_max_f32_e32 v26, 0x34000000, v27                   ; 0x34000000=1.192093e-07f
  04ec: v_cndmask_b32_e32 v27, v16, v30, vcc_lo
  04f0: v_cndmask_b32_e32 v30, v16, v7, vcc_lo
  04f4: v_rsq_f32_e32 v39, v26
  04f8: v_cndmask_b32_e32 v26, v18, v29, vcc_lo
  04fc: v_cndmask_b32_e32 v29, v18, v6, vcc_lo
  0500: v_cvt_f32_u32_sdwa v18, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0508: v_mul_legacy_f32_e32 v18, 0x37800080, v18            ; 0x37800080=1.525902e-05f
  0510: v_mul_legacy_f32_e32 v16, v39, v41
  0514: v_mul_legacy_f32_e32 v39, s20, v1
  0518: v_add_nc_u32_e32 v41, s31, v31
  051c: v_cndmask_b32_e32 v31, v19, v8, vcc_lo
  0520: v_cvt_f32_u32_sdwa v19, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0528: v_mul_f32_e32 v32, v47, v43
  052c: v_fmac_f32_e32 v39, s21, v2
  0530: v_fmac_f32_e32 v7, v16, v40
  0534: v_fmac_f32_e32 v6, v16, v42
  0538: v_mul_legacy_f32_e32 v19, 0x37800080, v19            ; 0x37800080=1.525902e-05f
  0540: v_fmac_f32_e32 v8, v16, v44
  0544: v_fmac_f32_e32 v39, s22, v3
  0548: v_mul_legacy_f32_e32 v32, s42, v32
  054c: v_subrev_f32_e64 v40, v45, -s3
  0554: v_fma_f32 v16, v19, s40, s37
  055c: v_sub_f32_e32 v19, v6, v34
  0560: v_sub_f32_e32 v34, v7, v35
  0564: v_sub_f32_e32 v35, v8, v36
  0568: v_subrev_f32_e32 v36, s23, v8
  056c: v_subrev_f32_e32 v42, s19, v7
  0570: v_mul_legacy_f32_e32 v43, v19, v32
  0574: v_fma_mixlo_f16 v19, -v19, v32, v25 op_sel_hi:[0,0,1]
  057c: v_fma_mixlo_f16 v25, -v34, v32, v25 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0584: v_sub_f32_e32 v36, v36, v39
  0588: v_mul_legacy_f32_e32 v39, v35, v32
  058c: v_mul_legacy_f32_e32 v44, v34, v32
  0590: v_add_f32_e32 v40, v40, v6
  0594: v_sub_f32_e32 v37, v42, v37
  0598: v_mul_legacy_f32_e32 v34, s42, v36
  059c: v_fma_f32 v36, v36, s42, -v39
  05a4: v_fma_mixlo_f16 v32, -v35, v32, v24 op_sel_hi:[0,0,1]
  05ac: v_lshlrev_b32_e32 v25, 16, v25
  05b0: v_mul_legacy_f32_e32 v35, s42, v37
  05b4: v_fma_f32 v39, v40, s42, -v43
  05bc: v_cndmask_b32_e64 v34, v34, v36, s32
  05c4: v_mul_legacy_f32_e32 v42, s42, v40
  05c8: v_fma_f32 v37, v37, s42, -v44
  05d0: v_and_b32_e32 v43, 0xffff, v32
  05d8: v_or_b32_sdwa v25, v25, v19 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  05e0: v_cvt_f16_f32_e32 v34, v34
  05e4: v_cndmask_b32_e64 v36, v42, v39, s32
  05ec: v_cndmask_b32_e64 v35, v35, v37, s32
  05f4: v_and_or_b32 v24, v24, 0xffff0000, v43
  0600: v_cndmask_b32_e32 v39, 0, v25, vcc_lo
  0604: v_and_b32_e32 v43, 0xffff, v34
  060c: v_cvt_f16_f32_e32 v36, v36
  0610: v_cvt_f16_f32_sdwa v35, v35 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0618: v_cndmask_b32_e32 v40, 0, v24, vcc_lo
  061c: v_fma_f32 v18, v18, s41, s38
  0624: v_fma_f32 v19, v33, s39, s36
  062c: v_and_or_b32 v24, v38, 0xffff0000, v43
  0638: v_or_b32_sdwa v25, v35, v36 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0640: buffer_store_dwordx2 v[39:40], v41, s[4:7], 0 idxen offset:24
  0648: buffer_store_dword v4, v41, s[4:7], 0 idxen offset:32
  0650: v_mov_b32_e32 v4, v12
  0654: buffer_store_dwordx3 v[29:31], v41, s[4:7], 0 idxen
  065c: buffer_store_dwordx3 v[26:28], v41, s[4:7], 0 idxen offset:12
  0664: s_cbranch_scc0 -210                                  ; -> L_0320
  0668: s_branch 3                                           ; -> L_0678
L_066c:
  066c: v_mov_b32_e32 v24, 0
  0670: v_mov_b32_e32 v25, v24
  0674: s_nop 0
L_0678:
  0678: s_waitcnt vmcnt(0)
  067c: v_cmp_class_f32_e64 s0, v6, 0x1f8
  0688: v_cmp_class_f32_e64 s1, v7, 0x1f8
  0694: v_add_nc_u32_e32 v11, s27, v0
  0698: s_and_b32 s0, s0, s1
  069c: v_cmp_class_f32_e64 s1, v8, 0x1f8
  06a8: s_and_b32 vcc_lo, s0, s1
  06ac: v_cndmask_b32_e32 v9, 0, v25, vcc_lo
  06b0: v_cndmask_b32_e32 v10, 0, v24, vcc_lo
  06b4: v_cndmask_b32_e32 v12, v18, v1, vcc_lo
  06b8: v_cndmask_b32_e32 v13, v16, v2, vcc_lo
  06bc: v_cndmask_b32_e32 v14, v19, v3, vcc_lo
  06c0: v_cndmask_b32_e32 v5, v16, v7, vcc_lo
  06c4: buffer_store_dwordx2 v[9:10], v11, s[4:7], 0 idxen offset:24
  06cc: buffer_store_dword v4, v11, s[4:7], 0 idxen offset:32
  06d4: v_cndmask_b32_e32 v4, v18, v6, vcc_lo
  06d8: v_cndmask_b32_e32 v6, v19, v8, vcc_lo
  06dc: v_mov_b32_e32 v1, 0
  06e0: v_mov_b32_e32 v2, 0
  06e4: buffer_store_dwordx3 v[4:6], v11, s[4:7], 0 idxen
  06ec: buffer_store_dwordx3 v[12:14], v11, s[4:7], 0 idxen offset:12
  06f4: buffer_store_dwordx2 v[1:2], v0, s[4:7], 0 idxen offset:24
L_06fc:
  06fc: s_endpgm
