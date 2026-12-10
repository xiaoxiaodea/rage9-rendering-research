; ============================================================================
; SHADER: smh_sim_0:CS_WavePerSplineConstraint_32_a913d34f_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x7c4 (1628B, header) | INSNS: 284 | BAD: 0 | CONST_POOL: 0B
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
  000c: s_mul_i32 s26, s8, 0x150
  0014: s_load_dwordx4 s[12:15], s[4:5], 0x2a0
  001c: s_add_i32 s0, s26, 0x120
  0024: s_mov_b32 s6, s9
  0028: s_mov_b32 s7, 0
  002c: s_waitcnt lgkmcnt(0)
  0030: s_buffer_load_dword s0, s[12:15], s0
  0038: s_waitcnt lgkmcnt(0)
  003c: s_lshl_b32 s0, s0, 5
  0040: s_load_dwordx4 s[16:19], s[6:7], s0
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dword s0, s[16:19], 88
  0054: s_waitcnt lgkmcnt(0)
  0058: s_and_b32 s0, s0, 0xffff
  0060: s_cmp_ge_u32 s10, s0
  0064: s_cbranch_scc1 0x17c                                 ; -> L_0658
  0068: s_add_i32 s0, s26, 84
  0070: s_buffer_load_dword s0, s[12:15], s0
  0078: s_waitcnt lgkmcnt(0)
  007c: s_and_b32 s24, s0, 0xff
  0084: v_cmpx_gt_i32_e32 s24, v0
  0088: s_cbranch_execz 0x173                                ; -> L_0658
  008c: v_add_nc_u32_e32 v1, -1, v0
  0090: s_add_i32 s3, s24, -1
  0094: s_add_i32 s0, s26, 0x140
  009c: s_max_i32 s25, s3, 0
  00a0: s_buffer_load_dword s1, s[12:15], s0
  00a8: v_max_i32_e32 v1, 0, v1
  00ac: s_buffer_load_dword s0, s[16:19], 56
  00b4: s_mul_i32 s27, s24, s10
  00b8: s_load_dwordx4 s[20:23], s[4:5], 0x1e0
  00c0: s_add_i32 s3, s26, 0xf0
  00c8: v_add_nc_u32_e32 v1, 1, v1
  00cc: s_buffer_load_dword s3, s[12:15], s3
  00d4: v_add_nc_u32_e32 v2, s27, v0
  00d8: s_load_dwordx4 s[4:7], s[4:5], 0x420
  00e0: s_add_i32 s8, s26, 0x68
  00e8: v_min_i32_e32 v1, s25, v1
  00ec: v_mov_b32_e32 v14, 0
  00f0: s_mov_b32 s32, 1
  00f4: v_add_nc_u32_e32 v12, s27, v1
  00f8: s_waitcnt lgkmcnt(0)
  00fc: v_lshl_add_u32 v3, v2, 4, s1
  0104: v_lshlrev_b32_e32 v1, 1, v12
  0108: s_add_i32 s1, s26, 96
  0110: v_lshlrev_b32_e32 v12, 4, v12
  0114: v_and_b32_e32 v1, -4, v1
  0118: v_add_nc_u32_e32 v46, s3, v2
  011c: buffer_load_dword v15, v3, s[20:23], 0 offen offset:12
  0124: s_add_i32 s3, s26, 0x64
  012c: s_buffer_load_dword s1, s[12:15], s1
  0134: v_add_nc_u32_e32 v1, s0, v1
  0138: buffer_load_dwordx2 v[10:11], v3, s[20:23], 0 offen
  0140: s_buffer_load_dword s3, s[12:15], s3
  0148: s_buffer_load_dword s8, s[12:15], s8
  0150: v_and_b32_e32 v12, 16, v12
  0154: buffer_load_dword v13, v1, s[16:19], 0 offen
  015c: buffer_load_dwordx3 v[6:8], v46, s[4:7], 0 idxen
  0164: buffer_load_dwordx3 v[3:5], v46, s[4:7], 0 idxen offset:12
  016c: buffer_load_dword v9, v46, s[4:7], 0 idxen offset:28
  0174: buffer_load_dword v44, v46, s[4:7], 0 idxen offset:32
  017c: s_cmp_lt_u32 s24, 2
  0180: s_waitcnt vmcnt(5)
  0184: v_cvt_f32_u32_sdwa v16, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  018c: v_cvt_f32_u32_sdwa v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0194: v_cvt_f32_u32_sdwa v10, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  019c: s_waitcnt vmcnt(4)
  01a0: v_lshrrev_b32_e32 v12, v12, v13
  01a4: v_mul_legacy_f32_e32 v13, 0x37800080, v16            ; 0x37800080=1.525902e-05f
  01ac: v_mul_legacy_f32_e32 v17, 0x37800080, v11            ; 0x37800080=1.525902e-05f
  01b4: v_mul_legacy_f32_e32 v16, 0x37800080, v10            ; 0x37800080=1.525902e-05f
  01bc: s_waitcnt vmcnt(3)
  01c0: v_readlane_b32 s20, v6, 0
  01c8: v_fma_mix_f32 v15, v12, v15, 0 op_sel_hi:[1,1,0]
  01d0: s_waitcnt lgkmcnt(0)
  01d4: v_fma_mix_f32 v1, v13, s1, s1 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01dc: v_fma_mix_f32 v11, v17, s8, s8 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01e4: v_fma_mix_f32 v10, v16, s3, s3 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01ec: v_readlane_b32 s21, v7, 0
  01f4: v_max_f32_e32 v13, 0x358637bd, v15                   ; 0x358637bd=1e-06f
  01fc: v_readlane_b32 s22, v8, 0
  0204: v_readlane_b32 s23, v6, 1
  020c: v_readlane_b32 s28, v7, 1
  0214: v_readlane_b32 s29, v8, 1
  021c: v_readlane_b32 s30, v13, 0
  0224: s_cbranch_scc1 0xd7                                  ; -> L_0584
  0228: s_add_i32 s1, s26, 60
  022c: v_cvt_f32_u32_e32 v14, s2
  0230: s_buffer_load_dword s3, s[12:15], s1
  0238: s_add_i32 s1, s26, 0xc4
  0240: v_cmp_ne_u32_e64 vcc_lo, s2, 0
  0248: s_buffer_load_dword s1, s[12:15], s1
  0250: v_mul_legacy_f32_e32 v14, 0x39800801, v14            ; 0x39800801=0.0002442003f
  0258: s_lshl_b32 s2, s27, 1
  025c: s_add_i32 s8, s26, 16
  0260: s_and_b32 s2, s2, -4
  0264: v_mov_b32_e32 v45, s20
  0268: s_add_i32 s46, s2, s0
  026c: v_mov_b32_e32 v41, s21
  0270: s_buffer_load_dword s16, s[16:19], s46
  0278: s_lshl_b32 s17, s27, 4
  027c: v_mov_b32_e32 v47, s22
  0280: s_and_b32 s18, s17, 16
  0284: s_mov_b32 s17, 0xc11e6667                            ; 0xc11e6667=-9.900001f
  028c: v_mov_b32_e32 v27, s23
  0290: v_mov_b32_e32 v25, s29
  0294: v_mov_b32_e32 v35, s30
  0298: s_waitcnt lgkmcnt(0)
  029c: v_cvt_f32_f16_e32 v15, s3
  02a0: s_add_i32 s3, s26, 0xa0
  02a8: s_buffer_load_dword s31, s[12:15], s3
  02b0: s_lshr_b32 s0, s1, 16
  02b4: v_cndmask_b32_e32 v14, v15, v14, vcc_lo
  02b8: v_mov_b32_e32 v17, s0
  02bc: s_add_i32 s0, s26, 32
  02c0: v_mov_b32_e32 v15, s28
  02c4: s_buffer_load_dwordx4 s[0:3], s[12:15], s0
  02cc: v_max_f32_e32 v16, 0x3b360b61, v14                   ; 0x3b360b61=0.002777778f
  02d4: s_waitcnt vmcnt(0)
  02d8: v_lshrrev_b32_e32 v14, 30, v44
  02dc: s_buffer_load_dwordx4 s[8:11], s[12:15], s8
  02e4: s_buffer_load_dwordx4 s[12:15], s[12:15], s26
  02ec: s_lshr_b32 s16, s16, s18
  02f0: v_rcp_f32_e32 v42, v16
  02f4: v_and_b32_e32 v14, 1, v14
  02f8: v_cvt_f32_f16_e32 v19, s16
  02fc: v_fma_f32 v29, v16, s17, 0x3f951eb8 clamp            ; 0x3f951eb8=1.165f
  0308: v_cmp_eq_u32_e32 vcc_lo, 1, v14
  030c: v_max_f32_e32 v20, 0x358637bd, v19                   ; 0x358637bd=1e-06f
  0314: s_waitcnt lgkmcnt(0)
  0318: v_cndmask_b32_e32 v14, s31, v17, vcc_lo
  031c: v_mul_legacy_f32_e32 v17, v42, v42
  0320: v_cvt_f32_ubyte0_e32 v18, v14
  0324: v_rcp_f32_e32 v21, v17
  0328: v_mov_b32_e32 v14, 0
  032c: v_mul_f32_e32 v30, 0x3b808081, v18                   ; 0x3b808081=0.003921569f
  0334: v_add_nc_u32_e32 v18, 1, v0
  0338: v_mov_b32_e32 v17, v14
  033c: v_mov_b32_e32 v16, v14
  0340: v_mul_f32_e32 v19, v29, v30
  0344: v_mul_legacy_f32_e64 v21, 0x44610000, v21 clamp      ; 0x44610000=900f
  0350: s_branch 5                                           ; -> L_0368
  0354: s_nop 0
L_0358:
  0358: v_mov_b32_e32 v35, s19
  035c: v_mov_b32_e32 v25, s18
  0360: v_mov_b32_e32 v15, s17
  0364: v_mov_b32_e32 v27, s16
L_0368:
  0368: s_mov_b32 s26, s32
  036c: s_add_i32 s32, s32, 1
  0370: v_readlane_b32 s21, v19, s26
  0378: s_min_u32 s20, s32, s25
  037c: v_mov_b32_e32 v29, v45
  0380: v_readlane_b32 s16, v6, s20
  0388: v_readlane_b32 s17, v7, s20
  0390: v_readlane_b32 s18, v8, s20
  0398: v_readlane_b32 s19, v13, s20
  03a0: v_mov_b32_e32 v30, v41
  03a4: v_sub_f32_e32 v23, s16, v27
  03a8: v_sub_f32_e32 v24, s17, v15
  03ac: v_sub_f32_e32 v32, s18, v25
  03b0: v_rcp_f32_e32 v22, s19
  03b4: v_mov_b32_e32 v31, v47
  03b8: v_mul_legacy_f32_e32 v33, v23, v23
  03bc: v_readlane_b32 s22, v4, s26
  03c4: v_readlane_b32 s23, v5, s26
  03cc: s_cmp_eq_u32 s26, s20
  03d0: v_sub_f32_e32 v37, v25, v31
  03d4: v_fmac_f32_e32 v33, v24, v24
  03d8: s_cselect_b32 s20, exec_lo, 0
  03dc: v_cmp_eq_u32_e32 vcc_lo, s26, v0
  03e0: s_cmp_eq_u32 s32, s24
  03e4: v_fmac_f32_e32 v33, v32, v32
  03e8: v_sqrt_f32_e32 v33, v33
  03ec: v_fma_f32 v22, v33, v22, -1.0
  03f4: v_rcp_f32_e32 v33, v20
  03f8: v_sub_f32_e32 v20, v20, v35
  03fc: v_max_f32_e32 v20, 0x358637bd, v20                   ; 0x358637bd=1e-06f
  0404: v_fma_f32 v33, -v35, v33, 1.0 clamp
  040c: v_add_f32_e32 v33, v33, v33
  0410: v_mul_legacy_f32_e64 v22, v22, v33 clamp
  0418: v_sub_f32_e64 v33, 1.0, s21 clamp
  0420: v_mul_legacy_f32_e32 v22, v22, v21
  0424: v_mul_legacy_f32_e32 v22, v22, v33
  0428: v_sub_f32_e32 v33, v27, v29
  042c: v_fmac_f32_e32 v37, v22, v32
  0430: v_fmac_f32_e32 v33, v22, v23
  0434: v_sub_f32_e32 v23, v15, v30
  0438: v_fmac_f32_e32 v23, v22, v24
  043c: v_mul_legacy_f32_e32 v22, v23, v23
  0440: v_fmac_f32_e32 v22, v33, v33
  0444: v_fmac_f32_e32 v22, v37, v37
  0448: v_max_f32_e32 v22, 0x34000000, v22                   ; 0x34000000=1.192093e-07f
  0450: v_rsq_f32_e32 v22, v22
  0454: v_mul_legacy_f32_e32 v28, v22, v35
  0458: v_fma_f32 v45, v28, v33, v29
  0460: v_fma_f32 v41, v28, v23, v30
  0468: v_fma_f32 v47, v28, v37, v31
  0470: v_mul_legacy_f32_e32 v28, s21, v42
  0474: v_readlane_b32 s21, v3, s26
  047c: v_subrev_f32_e32 v38, s15, v45
  0480: v_sub_f32_e32 v27, v45, v27
  0484: v_sub_f32_e32 v26, v41, v15
  0488: v_sub_f32_e32 v25, v47, v25
  048c: v_mul_legacy_f32_e64 v35, s21, s12
  0494: v_mul_legacy_f32_e64 v36, s21, s8
  049c: v_mul_legacy_f32_e64 v37, s21, s0
  04a4: v_mul_legacy_f32_e32 v32, v27, v28
  04a8: v_mul_legacy_f32_e32 v33, v26, v28
  04ac: v_fmac_f32_e64 v35, s13, s22
  04b4: v_fmac_f32_e64 v36, s9, s22
  04bc: v_fmac_f32_e64 v37, s1, s22
  04c4: v_mul_legacy_f32_e32 v15, v25, v28
  04c8: v_cndmask_b32_e32 v6, v6, v45, vcc_lo
  04cc: v_fmac_f32_e64 v35, s14, s23
  04d4: v_fmac_f32_e64 v36, s10, s23
  04dc: v_fmac_f32_e64 v37, s2, s23
  04e4: v_cndmask_b32_e32 v7, v7, v41, vcc_lo
  04e8: v_cndmask_b32_e32 v8, v8, v47, vcc_lo
  04ec: v_sub_f32_e32 v35, v38, v35
  04f0: v_subrev_f32_e32 v38, s11, v41
  04f4: v_fma_f32 v32, v35, v42, -v32
  04fc: v_sub_f32_e32 v36, v38, v36
  0500: v_subrev_f32_e32 v38, s3, v47
  0504: v_mul_legacy_f32_e32 v39, v36, v42
  0508: v_sub_f32_e32 v37, v38, v37
  050c: v_fma_f32 v33, v36, v42, -v33
  0514: v_mul_legacy_f32_e32 v38, v35, v42
  0518: v_mul_legacy_f32_e32 v40, v37, v42
  051c: v_fma_f32 v34, v37, v42, -v15
  0524: v_cndmask_b32_e64 v32, v38, v32, s20
  052c: v_cndmask_b32_e64 v33, v39, v33, s20
  0534: v_cndmask_b32_e64 v43, v40, v34, s20
  053c: v_cndmask_b32_e32 v17, v17, v32, vcc_lo
  0540: v_cndmask_b32_e32 v35, v16, v33, vcc_lo
  0544: v_cndmask_b32_e32 v14, v14, v43, vcc_lo
  0548: v_cmp_eq_u32_e32 vcc_lo, s26, v18
  054c: v_fma_f32 v27, v28, -v27, v17
  0554: v_fma_f32 v26, v28, -v26, v35
  055c: v_fma_f32 v25, v28, -v25, v14
  0564: v_cndmask_b32_e32 v6, v6, v29, vcc_lo
  0568: v_cndmask_b32_e32 v7, v7, v30, vcc_lo
  056c: v_cndmask_b32_e32 v8, v8, v31, vcc_lo
  0570: v_cndmask_b32_e32 v17, v17, v27, vcc_lo
  0574: v_cndmask_b32_e32 v16, v35, v26, vcc_lo
  0578: v_cndmask_b32_e32 v14, v14, v25, vcc_lo
  057c: s_cbranch_scc0 -138                                  ; -> L_0358
  0580: s_branch 3                                           ; -> L_0590
L_0584:
  0584: v_mov_b32_e32 v16, v14
  0588: v_mov_b32_e32 v17, v14
  058c: s_nop 0
L_0590:
  0590: v_cmp_eq_u32_e64 s0, 0, v0
  0598: v_cmp_class_f32_e64 s1, v6, 0x1f8
  05a4: v_cmp_class_f32_e64 s2, v7, 0x1f8
  05b0: v_cndmask_b32_e64 v0, v17, 0, s0
  05b8: v_cndmask_b32_e64 v13, v16, 0, s0
  05c0: s_and_b32 s1, s1, s2
  05c4: v_cmp_class_f32_e64 s2, v8, 0x1f8
  05d0: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  05d8: v_cvt_f16_f32_e32 v0, v0
  05dc: v_cvt_f16_f32_sdwa v13, v13 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  05e4: s_and_b32 vcc_lo, s1, s2
  05e8: s_waitcnt vmcnt(2)
  05ec: v_cndmask_b32_e32 v3, v1, v3, vcc_lo
  05f0: v_or_b32_sdwa v0, v13, v0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  05f8: v_cndmask_b32_e32 v4, v10, v4, vcc_lo
  05fc: v_cndmask_b32_e32 v5, v11, v5, vcc_lo
  0600: v_cndmask_b32_e32 v15, 0, v0, vcc_lo
  0604: v_cndmask_b32_e64 v0, v14, 0, s0
  060c: buffer_store_dwordx3 v[3:5], v46, s[4:7], 0 idxen offset:12
  0614: v_cndmask_b32_e32 v3, v1, v6, vcc_lo
  0618: v_cndmask_b32_e32 v4, v10, v7, vcc_lo
  061c: v_cndmask_b32_e32 v5, v11, v8, vcc_lo
  0620: v_cvt_f16_f32_e32 v0, v0
  0624: buffer_store_dwordx3 v[3:5], v46, s[4:7], 0 idxen
  062c: v_and_b32_e32 v0, 0xffff, v0
  0634: s_waitcnt vmcnt(0)
  0638: buffer_store_dword v44, v46, s[4:7], 0 idxen offset:32
  0640: v_and_or_b32 v0, v9, 0xffff0000, v0
  064c: v_cndmask_b32_e32 v16, 0, v0, vcc_lo
  0650: buffer_store_dwordx2 v[15:16], v46, s[4:7], 0 idxen offset:24
L_0658:
  0658: s_endpgm
