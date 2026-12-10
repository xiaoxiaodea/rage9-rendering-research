; ============================================================================
; SHADER: smh_sim_0:CS_SolvePerVertConstraint_de9d2ad2_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1d3c (7124B, header) | INSNS: 1375 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 73 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 20 stride=1 dw=4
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
  000c: s_mul_i32 s58, s8, 0x150
  0014: s_load_dwordx4 s[12:15], s[4:5], 0x2a0
  001c: s_add_i32 s0, s58, 0x120
  0024: s_mov_b32 s6, s9
  0028: s_mov_b32 s7, 0
  002c: v_lshl_add_u32 v19, s10, 6, v0
  0034: s_waitcnt lgkmcnt(0)
  0038: s_buffer_load_dword s0, s[12:15], s0
  0040: s_waitcnt lgkmcnt(0)
  0044: s_lshl_b32 s0, s0, 5
  0048: s_load_dwordx4 s[20:23], s[6:7], s0
  0050: s_waitcnt lgkmcnt(0)
  0054: s_buffer_load_dword s0, s[20:23], 84
  005c: s_waitcnt lgkmcnt(0)
  0060: s_lshr_b32 s0, s0, 8
  0064: v_cmpx_gt_u32_e32 s0, v19
  0068: s_cbranch_execz 0x6d9                                ; -> L_1bd0
  006c: s_add_i32 s1, s58, 84
  0074: s_add_i32 s0, s58, 0xf0
  007c: s_buffer_load_dword s3, s[12:15], s1
  0084: s_buffer_load_dword s0, s[12:15], s0
  008c: s_add_i32 s1, s58, 0xf4
  0094: s_load_dwordx4 s[32:35], s[4:5], 0x1e0
  009c: s_add_i32 s6, s58, 16
  00a0: s_buffer_load_dword s1, s[12:15], s1
  00a8: s_load_dwordx4 s[16:19], s[4:5], 0x420
  00b0: v_cvt_f32_u32_e32 v1, s2
  00b4: s_buffer_load_dwordx4 s[8:11], s[12:15], s6
  00bc: s_buffer_load_dwordx4 s[24:27], s[12:15], s58
  00c4: s_add_i32 s7, s58, 32
  00c8: s_add_i32 s6, s58, 48
  00cc: v_mul_legacy_f32_e32 v8, 0x39800801, v1              ; 0x39800801=0.0002442003f
  00d4: s_buffer_load_dwordx4 s[28:31], s[12:15], s7
  00dc: s_buffer_load_dwordx4 s[36:39], s[12:15], s6
  00e4: s_add_i32 s6, s58, 60
  00e8: s_add_i32 s7, s58, 64
  00ec: s_buffer_load_dword s6, s[12:15], s6
  00f4: s_waitcnt lgkmcnt(0)
  00f8: s_add_i32 s39, s58, 76
  0100: s_buffer_load_dwordx4 s[40:43], s[12:15], s7
  0108: s_and_b32 s45, s3, 0xff
  0110: v_add_nc_u32_e32 v0, s0, v19
  0114: v_cvt_f32_ubyte0_e32 v6, s45
  0118: s_waitcnt lgkmcnt(0)
  011c: s_buffer_load_dword s43, s[12:15], s39
  0124: v_cmp_ne_u32_e64 vcc, s2, 0
  012c: v_add_nc_u32_e32 v7, s1, v19
  0130: buffer_load_dwordx3 v[1:3], v0, s[16:19], 0 idxen offset:12
  0138: buffer_load_dwordx2 v[4:5], v0, s[16:19], 0 idxen offset:24
  0140: buffer_load_dword v9, v0, s[16:19], 0 idxen offset:32
  0148: v_rcp_iflag_f32_e32 v6, v6
  014c: buffer_load_dwordx2 v[11:12], v7, s[16:19], 0 idxen offset:24
  0154: s_sub_i32 s3, 0, s45
  0158: s_add_i32 s39, s58, 0xa8
  0160: v_cvt_f32_f16_e32 v7, s6
  0164: v_mul_legacy_f32_e32 v6, 0x4f7ffffe, v6
  016c: s_lshr_b32 s6, s42, 16
  0170: s_lshr_b32 s0, s41, 16
  0174: v_cndmask_b32_e32 v7, v7, v8, vcc
  0178: s_waitcnt lgkmcnt(0)
  017c: s_and_b32 s2, s43, 2
  0180: v_cvt_u32_f32_e32 v6, v6
  0184: v_cvt_f32_f16_e32 v8, s6
  0188: s_lshr_b32 s7, s40, 16
  018c: v_max_f32_e32 v17, 0x3b360b61, v7                    ; 0x3b360b61=0.002777778f
  0194: v_cvt_f32_f16_e32 v10, s0
  0198: v_readfirstlane_b32 s6, v6
  019c: v_cmp_eq_u32_e64 s[0:1], s2, 0
  01a4: v_cvt_f32_f16_e32 v7, s7
  01a8: v_mul_legacy_f32_e32 v18, 0.5, v17
  01ac: v_cvt_f32_f16_e32 v13, s41
  01b0: s_mul_i32 s3, s3, s6
  01b4: v_cndmask_b32_e64 v23, v8, 0, s[0:1]
  01bc: v_cndmask_b32_e64 v14, v10, 0, s[0:1]
  01c4: v_cndmask_b32_e64 v16, v7, 0, s[0:1]
  01cc: s_mul_hi_u32 s0, s6, s3
  01d0: v_cvt_f32_f16_e32 v15, s40
  01d4: s_add_i32 s6, s6, s0
  01d8: s_cmp_eq_u32 s2, 0
  01dc: v_mul_hi_u32 v10, v19, s6
  01e4: s_cselect_b64 s[6:7], exec, 0
  01e8: v_cvt_f32_f16_e32 v22, s42
  01ec: v_mul_lo_u32 v6, v10, s45
  01f4: v_sub_nc_u32_e32 v6, v19, v6
  01f8: v_cmp_le_u32_e64 s[0:1], s45, v6
  0200: v_subrev_nc_u32_e32 v7, s45, v6
  0204: v_cndmask_b32_e64 v6, v6, v7, s[0:1]
  020c: v_cmp_le_u32_e64 s[2:3], s45, v6
  0214: v_subrev_nc_u32_e32 v7, s45, v6
  0218: v_cndmask_b32_e64 v21, v6, v7, s[2:3]
  0220: v_cmp_ne_u32_e32 vcc, 0, v21
  0224: v_subrev_co_ci_u32_e32 v24, vcc, 0, v0, vcc
  0228: s_waitcnt vmcnt(3)
  022c: v_mul_legacy_f32_e32 v25, s8, v1
  0230: v_mul_legacy_f32_e32 v27, s24, v1
  0234: v_mul_legacy_f32_e32 v28, s28, v1
  0238: s_waitcnt vmcnt(0)
  023c: v_fma_mix_f32 v8, s8, v11, 0 op_sel_hi:[0,1,0]
  0244: v_fmac_f32_e32 v25, s9, v2
  0248: v_fmac_f32_e32 v27, s25, v2
  024c: v_fmac_f32_e32 v28, s29, v2
  0250: v_fma_mix_f32 v8, s9, v11, v8 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0258: v_fmac_f32_e32 v25, s10, v3
  025c: v_fmac_f32_e32 v27, s26, v3
  0260: v_fmac_f32_e32 v28, s30, v3
  0264: v_fma_mix_f32 v8, s10, v12, v8 op_sel_hi:[0,1,0]
  026c: v_add_f32_e32 v6, s11, v25
  0270: v_add_f32_e32 v7, s27, v27
  0274: v_fma_mix_f32 v20, v18, s37, v8 op_sel_hi:[0,1,0]
  027c: v_fma_mix_f32 v8, s37, 1.0, -v6 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0284: v_fma_mix_f32 v29, s36, 1.0, -v7 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  028c: v_fma_mix_f32 v26, v8, s37, 0 op_sel_hi:[0,1,0]
  0294: v_add_f32_e32 v8, s31, v28
  0298: v_fma_mix_f32 v26, v29, s36, v26 op_sel_hi:[0,1,0]
  02a0: v_fma_mix_f32 v29, s38, 1.0, -v8 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  02a8: v_fma_mix_f32 v30, v29, s38, v26 op_sel_hi:[0,1,0]
  02b0: v_cmp_gt_f32_e32 vcc, 0, v30
  02b4: s_or_b64 s[6:7], s[6:7], vcc
  02b8: v_cndmask_b32_e64 v13, v13, v14, s[6:7]
  02c0: v_cndmask_b32_e64 v14, v15, v16, s[6:7]
  02c8: v_cndmask_b32_e64 v15, v22, v23, s[6:7]
  02d0: s_mov_b64 s[6:7], exec
  02d4: v_sub_f32_e32 v16, v13, v20
  02d8: v_fma_mix_f32 v13, s24, v11, 0 op_sel_hi:[0,1,0]
  02e0: v_fma_mix_f32 v13, s25, v11, v13 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  02e8: v_fma_mix_f32 v13, s26, v12, v13 op_sel_hi:[0,1,0]
  02f0: v_fma_mix_f32 v23, v18, s36, v13 op_sel_hi:[0,1,0]
  02f8: v_fma_mix_f32 v13, s28, v11, 0 op_sel_hi:[0,1,0]
  0300: v_sub_f32_e32 v22, v14, v23
  0304: v_fma_mix_f32 v11, s29, v11, v13 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  030c: v_mul_legacy_f32_e32 v13, v16, v16
  0310: v_fma_mix_f32 v11, s30, v12, v11 op_sel_hi:[0,1,0]
  0318: v_fmac_f32_e32 v13, v22, v22
  031c: v_fma_mix_f32 v26, v18, s38, v11 op_sel_hi:[0,1,0]
  0324: v_sub_f32_e32 v15, v15, v26
  0328: v_fmac_f32_e32 v13, v15, v15
  032c: v_sqrt_f32_e32 v31, v13
  0330: v_max_f32_e32 v11, 0x34000000, v31                   ; 0x34000000=1.192093e-07f
  0338: v_rcp_f32_e32 v14, v11
  033c: buffer_load_dwordx3 v[11:13], v24, s[16:19], 0 idxen offset:12
  0344: v_mul_legacy_f32_e32 v32, v16, v14
  0348: v_cndmask_b32_e32 v16, v32, v16, vcc
  034c: s_waitcnt vmcnt(0)
  0350: v_mul_legacy_f32_e32 v24, s24, v11
  0354: v_fmac_f32_e32 v24, s25, v12
  0358: v_fmac_f32_e32 v24, s26, v13
  035c: v_sub_f32_e32 v24, v27, v24
  0360: v_mul_legacy_f32_e32 v27, s8, v11
  0364: v_mul_legacy_f32_e32 v11, s28, v11
  0368: v_fmac_f32_e32 v27, s9, v12
  036c: v_fmac_f32_e32 v11, s29, v12
  0370: s_buffer_load_dword s9, s[20:23], 0x6c
  0378: s_buffer_load_dword s40, s[20:23], 0x74
  0380: s_buffer_load_dword s8, s[12:15], s39
  0388: v_fmac_f32_e32 v27, s10, v13
  038c: v_fmac_f32_e32 v11, s30, v13
  0390: v_sub_f32_e32 v25, v25, v27
  0394: v_sub_f32_e32 v12, v28, v11
  0398: v_mul_legacy_f32_e32 v11, v24, v24
  039c: v_mul_legacy_f32_e32 v28, v22, v14
  03a0: v_mul_legacy_f32_e32 v27, v15, v14
  03a4: v_fmac_f32_e32 v11, v25, v25
  03a8: v_cndmask_b32_e32 v22, v28, v22, vcc
  03ac: v_cndmask_b32_e32 v15, v27, v15, vcc
  03b0: v_fmac_f32_e32 v11, v12, v12
  03b4: v_sqrt_f32_e32 v11, v11
  03b8: v_max_f32_e32 v13, 0x358637bd, v11                   ; 0x358637bd=1e-06f
  03c0: v_rcp_f32_e32 v13, v13
  03c4: v_mul_legacy_f32_e32 v25, v25, v13
  03c8: v_mul_legacy_f32_e32 v24, v24, v13
  03cc: v_mul_legacy_f32_e32 v13, v12, v13
  03d0: v_mul_legacy_f32_e32 v14, v25, v27
  03d4: v_mul_legacy_f32_e32 v12, v13, v28
  03d8: v_fma_f32 v14, v13, v32, -v14
  03e0: v_fma_f32 v33, v24, v27, -v12
  03e8: v_mul_legacy_f32_e32 v12, v24, v32
  03ec: v_fma_f32 v34, v25, v28, -v12
  03f4: v_mul_legacy_f32_e32 v12, v33, v13
  03f8: v_fma_f32 v12, v34, v25, -v12
  0400: v_mul_legacy_f32_e32 v34, v34, v24
  0404: v_fma_f32 v13, v14, v13, -v34
  040c: v_mul_legacy_f32_e32 v14, v14, v25
  0410: v_mov_b32_e32 v25, 0x3d4ccccd                        ; 0x3d4ccccd=0.05f
  0418: v_mul_legacy_f32_e32 v16, v16, v13
  041c: v_fma_f32 v14, v33, v24, -v14
  0424: v_fmac_f32_e32 v16, v22, v12
  0428: v_cvt_f32_ubyte1_e32 v22, s43
  042c: v_fmac_f32_e32 v16, v15, v14
  0430: v_min_f32_e32 v15, 0x42480000, v31                   ; 0x42480000=50f
  0438: v_mul_legacy_f32_e32 v22, 0x3c008081, v22            ; 0x3c008081=0.007843138f
  0440: v_mul_legacy_f32_e32 v15, v16, v15
  0444: v_cvt_f32_ubyte2_e32 v16, s43
  0448: v_mul_legacy_f32_e32 v16, 0x40fafafc, v16            ; 0x40fafafc=7.843138f
  0450: v_cndmask_b32_e32 v24, v22, v16, vcc
  0454: v_mul_legacy_f32_e32 v16, v15, v15
  0458: v_cndmask_b32_e32 v16, v16, v15, vcc
  045c: v_med3_f32 v15, v29, 0, 0x3d4ccccd                   ; 0x3d4ccccd=0.05f
  0468: v_mul_legacy_f32_e32 v15, 0x41a00000, v15            ; 0x41a00000=20f
  0470: v_cndmask_b32_e32 v22, 1.0, v15, vcc
  0474: s_waitcnt lgkmcnt(0)
  0478: v_cvt_f32_ubyte3_e32 v15, s9
  047c: v_cmpx_le_f32_e32 0, v30
  0480: s_cbranch_execz 17                                   ; -> L_04c8
  0484: v_add_nc_u32_e32 v25, 1, v10
  0488: s_buffer_load_dword s10, s[20:23], null
  0490: v_cndmask_b32_e64 v10, v10, v25, s[0:1]
  0498: v_add_nc_u32_e32 v25, 1, v10
  049c: v_cndmask_b32_e64 v10, v10, v25, s[2:3]
  04a4: s_waitcnt lgkmcnt(0)
  04a8: v_lshl_add_u32 v10, v10, 2, s10
  04b0: buffer_load_dword v10, v10, s[20:23], 0 offen
  04b8: s_waitcnt vmcnt(0)
  04bc: v_cvt_f32_ubyte2_e32 v10, v10
  04c0: v_mul_legacy_f32_e32 v25, 0x394d9a68, v10            ; 0x394d9a68=0.0001960784f
L_04c8:
  04c8: s_mov_b64 exec, s[6:7]
  04cc: v_mov_b32_e32 v10, s9
  04d0: v_mov_b32_e32 v27, 0x43af0000                        ; 0x43af0000=350f
  04d8: v_mov_b32_e32 v30, 0
  04dc: s_lshr_b32 s45, s8, 24
  04e0: v_cndmask_b32_e32 v10, s8, v10, vcc
  04e4: v_cndmask_b32_e32 v27, 0x45000000, v27, vcc          ; 0x45000000=2048f
  04ec: v_mov_b32_e32 v34, v30
  04f0: v_mov_b32_e32 v33, v30
  04f4: v_cvt_f32_ubyte0_e32 v10, v10
  04f8: v_mul_legacy_f32_e32 v24, v27, v24
  04fc: v_mul_f32_e32 v10, 0x3c40c0c2, v10                   ; 0x3c40c0c2=0.01176471f
  0504: v_mul_legacy_f32_e32 v10, v24, v10
  0508: v_mul_legacy_f32_e32 v10, v10, v11
  050c: v_mul_legacy_f32_e32 v11, v10, v12
  0510: v_mul_legacy_f32_e32 v13, v10, v13
  0514: v_mul_legacy_f32_e32 v10, v10, v14
  0518: v_mul_legacy_f32_e32 v11, v11, v16
  051c: v_mul_legacy_f32_e32 v12, v13, v16
  0520: v_mul_legacy_f32_e32 v10, v10, v16
  0524: v_mul_legacy_f32_e32 v11, v11, v22
  0528: v_mul_legacy_f32_e32 v12, v12, v22
  052c: v_mul_legacy_f32_e32 v10, v10, v22
  0530: v_mul_legacy_f32_e32 v35, v11, v25
  0534: v_mul_legacy_f32_e32 v32, v12, v25
  0538: v_mul_legacy_f32_e32 v31, v10, v25
  053c: s_and_saveexec_b64 s[0:1], vcc
  0540: v_mul_legacy_f32_e32 v10, 0xbc40c0c2, v15            ; 0xbc40c0c2=-0.01176471f
  0548: v_fma_mix_f32 v34, s36, v10, 0 op_sel_hi:[1,0,0]
  0550: v_fma_mix_f32 v33, s37, v10, 0 op_sel_hi:[1,0,0]
  0558: v_fma_mix_f32 v30, s38, v10, 0 op_sel_hi:[1,0,0]
  0560: s_mov_b64 exec, s[0:1]
  0564: s_add_i32 s0, s58, 0x140
  056c: s_add_i32 s1, s58, 0x64
  0574: s_buffer_load_dword s0, s[12:15], s0
  057c: s_add_i32 s2, s58, 0x68
  0584: s_buffer_load_dword s1, s[12:15], s1
  058c: s_buffer_load_dword s2, s[12:15], s2
  0594: v_and_b32_e32 v9, 0x80000000, v9                     ; 0x80000000=-0f
  059c: s_waitcnt lgkmcnt(0)
  05a0: v_lshl_add_u32 v10, v19, 4, s0
  05a8: s_add_i32 s0, s58, 96
  05b0: s_lshr_b32 s3, s1, 16
  05b4: s_buffer_load_dword s0, s[12:15], s0
  05bc: s_lshr_b32 s7, s2, 16
  05c0: buffer_load_dwordx3 v[27:29], v10, s[32:35], 0 offen
  05c8: v_cndmask_b32_e64 v10, 0, 2.0, vcc
  05d0: v_cvt_f32_f16_e32 v12, s1
  05d4: v_cvt_f32_f16_e32 v13, s2
  05d8: v_cvt_f32_f16_e32 v24, s3
  05dc: v_cvt_f32_f16_e32 v22, s7
  05e0: s_waitcnt lgkmcnt(0)
  05e4: s_lshr_b32 s6, s0, 16
  05e8: v_cvt_f32_f16_e32 v11, s0
  05ec: v_cvt_f32_f16_e32 v25, s6
  05f0: s_waitcnt vmcnt(0)
  05f4: v_cvt_f32_u32_sdwa v14, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  05fc: v_cvt_f32_u32_sdwa v16, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0604: v_cvt_f32_u32_sdwa v15, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  060c: v_mul_legacy_f32_e32 v14, 0x37800080, v14            ; 0x37800080=1.525902e-05f
  0614: v_mul_legacy_f32_e32 v36, 0x37800080, v16            ; 0x37800080=1.525902e-05f
  061c: v_mul_legacy_f32_e32 v29, 0x37800080, v15            ; 0x37800080=1.525902e-05f
  0624: v_fma_mix_f32 v15, v14, s0, s0 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  062c: v_fma_mix_f32 v14, v36, s2, s2 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0634: v_fma_mix_f32 v16, v29, s1, s1 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  063c: s_mov_b64 s[0:1], exec
  0640: v_cmpx_ne_u32_e32 0, v21
  0644: s_cbranch_execz 0x8e                                 ; -> L_0880
  0648: s_buffer_load_dword s2, s[20:23], 68
  0650: v_lshl_or_b32 v21, v19, 3, 4
  0658: v_add_f32_e32 v30, v30, v31
  065c: v_add_f32_e32 v32, v33, v32
  0660: s_mov_b32 s3, 0x43800000                             ; 0x43800000=256f
  0668: v_rcp_f32_e32 v31, v17
  066c: v_med3_f32 v30, v30, 0xc3800000, s3                  ; 0xc3800000=-256f
  0678: v_med3_f32 v32, v32, 0xc3800000, s3                  ; 0xc3800000=-256f
  0684: v_fmac_f32_e32 v26, v18, v30
  0688: v_fmac_f32_e32 v20, v18, v32
  068c: v_fmac_f32_e32 v26, s31, v31
  0690: v_fmac_f32_e32 v20, s11, v31
  0694: s_waitcnt lgkmcnt(0)
  0698: v_add_nc_u32_e32 v21, s2, v21
  069c: s_add_i32 s2, s58, 0xa4
  06a4: s_buffer_load_dword s2, s[12:15], s2
  06ac: buffer_load_dword v29, v21, s[20:23], 0 offen
  06b4: v_add_f32_e32 v21, v34, v35
  06b8: v_med3_f32 v21, v21, 0xc3800000, s3                  ; 0xc3800000=-256f
  06c4: v_fmac_f32_e32 v23, v18, v21
  06c8: v_fmac_f32_e32 v23, s27, v31
  06cc: s_waitcnt lgkmcnt(0)
  06d0: v_cvt_f32_f16_e32 v21, s2
  06d4: v_fma_mix_f32 v20, s2, v20, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  06dc: v_fma_mix_f32 v18, s2, v23, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  06e4: v_fma_mix_f32 v23, s2, v26, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  06ec: s_mov_b32 s2, 0x461c4000                             ; 0x461c4000=10000f
  06f4: v_med3_f32 v20, v20, -v21, v21
  06fc: v_med3_f32 v18, v18, -v21, v21
  0704: v_med3_f32 v21, v23, -v21, v21
  070c: v_fmac_f32_e64 v20, v31, -s11
  0714: v_fmac_f32_e64 v18, v31, -s27
  071c: v_fmac_f32_e64 v21, v31, -s31
  0724: v_med3_f32 v20, v20, 0xc61c4000, s2                  ; 0xc61c4000=-10000f
  0730: v_med3_f32 v18, v18, 0xc61c4000, s2                  ; 0xc61c4000=-10000f
  073c: v_med3_f32 v23, v21, 0xc61c4000, s2                  ; 0xc61c4000=-10000f
  0748: v_mul_legacy_f32_e32 v21, v31, v31
  074c: v_fma_f32 v20, v20, v17, v6
  0754: v_fma_f32 v18, v18, v17, v7
  075c: v_fma_f32 v17, v23, v17, v8
  0764: s_waitcnt vmcnt(0)
  0768: v_cvt_f32_f16_sdwa v23, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0770: s_and_saveexec_b64 s[2:3], vcc
  0774: s_cbranch_execz 6                                    ; -> L_0790
  0778: s_add_i32 s6, s58, 0xb8
  0780: s_buffer_load_dword s6, s[12:15], s6
  0788: s_waitcnt lgkmcnt(0)
  078c: v_mov_b32_e32 v26, s6
L_0790:
  0790: s_andn2_b64 exec, s[2:3], exec
  0794: s_cbranch_execz 6                                    ; -> L_07b0
  0798: s_add_i32 s6, s58, 0xac
  07a0: s_buffer_load_dword s6, s[12:15], s6
  07a8: s_waitcnt lgkmcnt(0)
  07ac: v_mov_b32_e32 v26, s6
L_07b0:
  07b0: s_mov_b64 exec, s[2:3]
  07b4: s_buffer_load_dword s2, s[20:23], 52
  07bc: v_fma_mix_f32 v23, v26, v23, v26 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  07c4: v_sub_f32_e32 v15, v15, v18
  07c8: v_sub_f32_e32 v16, v16, v20
  07cc: v_sub_f32_e32 v14, v14, v17
  07d0: v_max_f32_e32 v23, 0x358637bd, v23                   ; 0x358637bd=1e-06f
  07d8: v_rcp_f32_e32 v23, v23
  07dc: s_waitcnt lgkmcnt(0)
  07e0: v_lshl_add_u32 v29, v19, 2, s2
  07e8: buffer_load_dword v29, v29, s[20:23], 0 offen
  07f0: s_waitcnt vmcnt(0)
  07f4: v_cvt_f32_f16_e32 v26, v29
  07f8: v_max_f32_e32 v26, 0, v26
  07fc: s_and_saveexec_b64 s[2:3], vcc
  0800: s_cbranch_execz 6                                    ; -> L_081c
  0804: s_add_i32 s6, s58, 0xbc
  080c: s_buffer_load_dword s6, s[12:15], s6
  0814: s_waitcnt lgkmcnt(0)
  0818: v_mov_b32_e32 v29, s6
L_081c:
  081c: s_andn2_b64 exec, s[2:3], exec
  0820: s_cbranch_execz 6                                    ; -> L_083c
  0824: s_add_i32 s6, s58, 0xb0
  082c: s_buffer_load_dword s6, s[12:15], s6
  0834: s_waitcnt lgkmcnt(0)
  0838: v_mov_b32_e32 v29, s6
L_083c:
  083c: s_mov_b64 exec, s[2:3]
  0840: v_fma_mix_f32 v26, v29, v26, v29 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  0848: v_fma_f32 v21, v21, v26, v23
  0850: v_max_f32_e32 v21, 0x358637bd, v21                   ; 0x358637bd=1e-06f
  0858: v_rcp_f32_e32 v21, v21
  085c: v_mul_legacy_f32_e32 v14, v14, v21
  0860: v_mul_legacy_f32_e32 v16, v16, v21
  0864: v_mul_legacy_f32_e32 v21, v15, v21
  0868: v_fmac_f32_e32 v17, v14, v23
  086c: v_fmac_f32_e32 v20, v16, v23
  0870: v_fmac_f32_e32 v18, v21, v23
  0874: v_mov_b32_e32 v14, v17
  0878: v_mov_b32_e32 v16, v20
  087c: v_mov_b32_e32 v15, v18
L_0880:
  0880: s_mov_b64 exec, s[0:1]
  0884: s_cmp_eq_u32 s40, 0
  0888: v_mov_b32_e32 v17, 0
  088c: s_cselect_b64 s[0:1], exec, 0
  0890: s_cmp_eq_u32 s45, 0
  0894: v_mov_b32_e32 v18, 0
  0898: s_cselect_b64 s[2:3], exec, 0
  089c: s_or_b64 s[0:1], s[0:1], s[2:3]
  08a0: s_and_b64 vcc, exec, s[0:1]
  08a4: s_cbranch_vccnz 0x4a5                                ; -> L_1b3c
  08a8: s_buffer_load_dword s6, s[20:23], 80
  08b0: s_buffer_load_dword s1, s[20:23], 92
  08b8: s_load_dwordx4 s[20:23], s[4:5], 0x2c0
  08c0: v_cvt_f32_u32_sdwa v20, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  08c8: v_cvt_f32_u32_sdwa v21, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  08d0: v_cvt_f32_u32_sdwa v23, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  08d8: s_mov_b32 s0, 0xbb808081                             ; 0xbb808081=-0.003921569f
  08e0: v_mov_b32_e32 v18, 0
  08e4: v_mul_legacy_f32_e32 v20, 0x37800080, v20            ; 0x37800080=1.525902e-05f
  08ec: v_mul_legacy_f32_e32 v21, 0x37800080, v21            ; 0x37800080=1.525902e-05f
  08f4: v_mul_legacy_f32_e32 v23, 0x37800080, v23            ; 0x37800080=1.525902e-05f
  08fc: v_fmac_f32_e32 v11, v20, v25
  0900: v_fmac_f32_e32 v12, v21, v24
  0904: v_fmac_f32_e32 v13, v23, v22
  0908: s_waitcnt lgkmcnt(0)
  090c: s_lshr_b32 s2, s6, 8
  0910: s_and_b32 s1, s1, 0xff
  0918: s_and_b32 s2, 1, s2
  091c: v_cvt_f32_ubyte0_e32 v17, s1
  0920: s_sub_i32 s3, 0, s1
  0924: v_rcp_iflag_f32_e32 v17, v17
  0928: v_mul_legacy_f32_e32 v17, 0x4f7ffffe, v17
  0930: v_cvt_u32_f32_e32 v17, v17
  0934: v_readfirstlane_b32 s4, v17
  0938: s_mul_i32 s3, s3, s4
  093c: s_mul_hi_u32 s3, s4, s3
  0940: s_add_i32 s4, s4, s3
  0944: s_cmp_eq_u32 s2, 1
  0948: v_mul_hi_u32 v17, v19, s4
  0950: s_cselect_b64 s[2:3], exec, 0
  0954: s_add_i32 s5, s58, 0xa0
  095c: s_lshr_b32 s4, s6, 9
  0960: s_buffer_load_dword s5, s[12:15], s5
  0968: s_and_b32 s6, 1, s4
  096c: v_mul_lo_u32 v17, v17, s1
  0974: v_sub_nc_u32_e32 v19, v19, v17
  0978: v_mov_b32_e32 v17, 0
  097c: v_subrev_nc_u32_e32 v26, s1, v19
  0980: v_cmp_le_u32_e32 vcc, s1, v19
  0984: s_waitcnt lgkmcnt(0)
  0988: s_lshr_b32 s4, s5, 24
  098c: s_cmp_eq_u32 s6, 1
  0990: v_cvt_f32_ubyte2_e32 v27, s5
  0994: s_cselect_b64 s[24:25], exec, 0
  0998: s_add_i32 s6, s58, 0x114
  09a0: v_cndmask_b32_e32 v19, v19, v26, vcc
  09a4: s_buffer_load_dword s6, s[12:15], s6
  09ac: s_add_i32 s10, s58, 0xf8
  09b4: v_mul_legacy_f32_e32 v25, 0x39cd9a68, v27            ; 0x39cd9a68=0.0003921569f
  09bc: s_buffer_load_dword s41, s[12:15], s10
  09c4: v_subrev_nc_u32_e32 v26, s1, v19
  09c8: v_cmp_le_u32_e32 vcc, s1, v19
  09cc: s_xor_b64 s[26:27], s[2:3], -1
  09d0: v_cndmask_b32_e32 v19, v19, v26, vcc
  09d4: v_cmp_le_u32_e32 vcc, s4, v19
  09d8: s_waitcnt lgkmcnt(0)
  09dc: v_cvt_f32_ubyte2_e32 v20, s6
  09e0: v_fma_f32 v21, v20, s0, 0x3efae148 clamp             ; 0x3efae148=0.49f
  09ec: v_cmp_ne_u32_e64 s[0:1], 0, v19
  09f4: v_cndmask_b32_e32 v20, 0, v25, vcc
  09f8: v_mov_b32_e32 v19, v17
  09fc: v_readfirstlane_b32 s46, v21
  0a00: s_branch 3                                           ; -> L_0a10
  0a04: s_nop 0
L_0a08:
  0a08: s_mov_b32 s45, s42
  0a0c: s_nop 0
L_0a10:
  0a10: s_add_i32 s42, s45, -1
  0a14: s_mul_i32 s2, s42, 80
  0a1c: s_add_i32 s34, s41, s2
  0a20: s_buffer_load_dwordx4 s[4:7], s[20:23], s34
  0a28: s_add_i32 s2, s34, 28
  0a2c: s_add_i32 s3, s34, 76
  0a34: s_buffer_load_dword s43, s[20:23], s2
  0a3c: s_buffer_load_dword s8, s[20:23], s3
  0a44: s_waitcnt lgkmcnt(0)
  0a48: v_cvt_f32_ubyte1_e32 v25, s7
  0a4c: v_cvt_f32_ubyte2_e32 v26, s7
  0a50: v_cvt_f32_ubyte3_e32 v27, s7
  0a54: s_lshr_b32 s2, s7, 7
  0a58: s_and_b32 s44, s7, 63
  0a5c: v_mul_legacy_f32_e32 v25, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  0a64: v_mul_legacy_f32_e32 v26, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  0a6c: s_and_b32 s2, 1, s2
  0a70: v_mul_legacy_f32_e32 v29, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  0a78: s_cmp_eq_u32 s2, 1
  0a7c: v_max_f32_e32 v25, 0x34000000, v25                   ; 0x34000000=1.192093e-07f
  0a84: v_readfirstlane_b32 s35, v26
  0a88: s_cselect_b64 s[28:29], exec, 0
  0a8c: s_cmp_gt_u32 s44, 19
  0a90: v_rcp_f32_e32 v28, v25
  0a94: s_cbranch_scc1 10                                    ; -> L_0ac0
  0a98: v_mov_b32_e32 v39, 0
  0a9c: v_mov_b32_e32 v30, 1.0
  0aa0: v_mov_b32_e32 v35, s4
  0aa4: v_mov_b32_e32 v36, s5
  0aa8: v_mov_b32_e32 v33, s6
  0aac: v_mov_b32_e32 v31, v39
  0ab0: v_mov_b32_e32 v42, v39
  0ab4: v_mov_b32_e32 v41, v39
  0ab8: s_branch 35                                          ; -> L_0b48
  0abc: s_nop 0
L_0ac0:
  0ac0: s_cmp_lg_u32 s44, 20
  0ac4: s_cbranch_scc1 12                                    ; -> L_0af8
  0ac8: s_lshr_b32 s2, s4, 16
  0acc: v_cvt_f32_f16_e32 v35, s4
  0ad0: v_cvt_f32_f16_e32 v36, s2
  0ad4: s_lshr_b32 s2, s5, 16
  0ad8: v_cvt_f32_f16_e32 v30, s5
  0adc: v_cvt_f32_f16_e32 v41, s2
  0ae0: s_lshr_b32 s2, s6, 16
  0ae4: v_cvt_f32_f16_e32 v33, s6
  0ae8: v_cvt_f32_f16_e32 v42, s2
  0aec: v_mov_b32_e32 v39, v35
  0af0: v_mov_b32_e32 v31, v36
  0af4: s_branch 20                                          ; -> L_0b48
L_0af8:
  0af8: v_mov_b32_e32 v42, 0
  0afc: s_cmp_lg_u32 s44, 21
  0b00: v_mov_b32_e32 v31, v42
  0b04: v_mov_b32_e32 v39, v42
  0b08: v_mov_b32_e32 v33, v42
  0b0c: v_mov_b32_e32 v36, v42
  0b10: v_mov_b32_e32 v35, v42
  0b14: s_cbranch_scc1 10                                    ; -> L_0b40
  0b18: s_lshr_b32 s2, s4, 16
  0b1c: s_lshr_b32 s3, s5, 16
  0b20: s_lshr_b32 s7, s6, 16
  0b24: v_cvt_f32_f16_e32 v31, s3
  0b28: v_cvt_f32_f16_e32 v42, s7
  0b2c: v_cvt_f32_f16_e32 v39, s2
  0b30: v_cvt_f32_f16_e32 v33, s6
  0b34: v_cvt_f32_f16_e32 v36, s5
  0b38: v_cvt_f32_f16_e32 v35, s4
  0b3c: s_nop 0
L_0b40:
  0b40: v_mov_b32_e32 v30, 1.0
  0b44: v_mov_b32_e32 v41, 0
L_0b48:
  0b48: s_and_b32 s2, s43, s40
  0b4c: s_cmp_eq_u32 s2, 0
  0b50: s_cselect_b64 s[2:3], exec, 0
  0b54: s_and_b32 s4, 1, s8
  0b58: s_cmp_eq_u32 s4, 1
  0b5c: s_cselect_b64 s[4:5], exec, 0
  0b60: s_and_b64 s[4:5], s[26:27], s[4:5]
  0b64: s_or_b64 s[2:3], s[2:3], s[4:5]
  0b68: s_and_b64 vcc, exec, s[2:3]
  0b6c: s_cbranch_vccnz 0x3f0                                ; -> L_1b30
  0b70: s_and_b32 s2, s8, 2
  0b74: v_mov_b32_e32 v40, 0
  0b78: s_cmp_eq_u32 s2, 0
  0b7c: v_mov_b32_e32 v38, 0xff7fffff
  0b84: s_cselect_b64 s[30:31], exec, 0
  0b88: s_cmp_gt_u32 s44, 6
  0b8c: v_mov_b32_e32 v32, v40
  0b90: s_cselect_b64 s[2:3], exec, 0
  0b94: v_mov_b32_e32 v34, v40
  0b98: v_mov_b32_e32 v37, v40
  0b9c: s_and_b64 s[2:3], s[24:25], s[2:3]
  0ba0: s_or_b64 s[2:3], s[0:1], s[2:3]
  0ba4: s_and_saveexec_b64 s[32:33], s[2:3]
  0ba8: s_cbranch_execz 0x3af                                ; -> L_1a68
  0bac: s_nop 0
  0bb0: s_add_i32 s2, s34, 16
  0bb4: s_buffer_load_dwordx4 s[4:7], s[20:23], s2
  0bbc: s_add_i32 s2, s34, 32
  0bc0: s_cmp_lg_u32 s44, 2
  0bc4: s_buffer_load_dwordx8 s[8:15], s[20:23], s2
  0bcc: s_waitcnt lgkmcnt(0)
  0bd0: v_subrev_f32_e32 v27, s5, v16
  0bd4: v_subrev_f32_e32 v26, s4, v15
  0bd8: v_subrev_f32_e32 v25, s6, v14
  0bdc: v_mul_legacy_f32_e32 v38, s8, v27
  0be0: v_mul_legacy_f32_e32 v32, s10, v26
  0be4: v_mul_legacy_f32_e32 v34, s9, v25
  0be8: v_fma_f32 v38, v26, s9, -v38
  0bf0: v_fma_f32 v32, v25, s8, -v32
  0bf8: v_fma_f32 v34, v27, s10, -v34
  0c00: v_fmac_f32_e32 v38, s11, v25
  0c04: v_fmac_f32_e32 v32, s11, v27
  0c08: v_fmac_f32_e32 v34, s11, v26
  0c0c: v_mul_legacy_f32_e32 v40, s9, v38
  0c10: v_mul_legacy_f32_e32 v37, s10, v34
  0c14: v_fma_f32 v40, v32, s10, -v40
  0c1c: v_mul_legacy_f32_e32 v32, s8, v32
  0c20: v_fmac_f32_e32 v26, 2.0, v40
  0c24: v_fma_f32 v32, v34, s9, -v32
  0c2c: v_fmac_f32_e32 v25, 2.0, v32
  0c30: v_fma_f32 v32, v38, s8, -v37
  0c38: v_fmac_f32_e32 v27, 2.0, v32
  0c3c: s_cbranch_scc1 42                                    ; -> L_0ce8
  0c40: v_add_f32_e32 v29, v36, v20
  0c44: s_mov_b64 s[2:3], exec
  0c48: v_cmpx_gt_f32_e32 v27, v33
  0c4c: s_nop 0
  0c50: v_sub_f32_e32 v30, v27, v33
  0c54: s_nop 0
  0c58: s_andn2_b64 exec, s[2:3], exec
  0c5c: s_cbranch_execz 18                                   ; -> L_0ca8
  0c60: v_add_f32_e32 v31, v35, v20
  0c64: v_add_f32_e32 v30, v33, v27
  0c68: s_mov_b64 s[4:5], exec
  0c6c: v_cmpx_ge_f32_e64 v27, -v33
  0c74: s_nop 0
  0c78: v_add_f32_e32 v27, v33, v33
  0c7c: v_rcp_f32_e32 v27, v27
  0c80: v_mul_legacy_f32_e32 v32, v30, v27
  0c84: v_fma_f32 v27, -v30, v27, 1.0
  0c8c: v_mov_b32_e32 v30, 0
  0c90: v_mul_legacy_f32_e32 v29, v32, v29
  0c94: v_fmac_f32_e32 v29, v27, v31
  0c98: v_mov_b32_e32 v31, v29
  0c9c: s_nop 0
  0ca0: s_mov_b64 exec, s[4:5]
  0ca4: v_mov_b32_e32 v29, v31
L_0ca8:
  0ca8: s_mov_b64 exec, s[2:3]
  0cac: v_mul_legacy_f32_e32 v27, v26, v26
  0cb0: v_fmac_f32_e32 v27, v25, v25
  0cb4: v_fmac_f32_e32 v27, v30, v30
  0cb8: v_sqrt_f32_e32 v27, v27
  0cbc: v_add_f32_e32 v31, 0x34000000, v27                   ; 0x34000000=1.192093e-07f
  0cc4: v_sub_f32_e32 v38, v29, v27
  0cc8: v_rcp_f32_e32 v31, v31
  0ccc: v_fma_f32 v40, v38, v28, 1.0 clamp
  0cd4: v_mul_legacy_f32_e32 v37, v26, v31
  0cd8: v_mul_legacy_f32_e32 v34, v30, v31
  0cdc: v_mul_legacy_f32_e32 v32, v25, v31
  0ce0: s_branch 0x349                                       ; -> L_1a08
  0ce4: s_nop 0
L_0ce8:
  0ce8: s_add_i32 s34, s34, 64
  0cec: s_cmp_lg_u32 s44, 4
  0cf0: s_buffer_load_dwordx4 s[4:7], s[20:23], s34
  0cf8: s_cbranch_scc1 0x12f                                 ; -> L_11b8
  0cfc: s_nop 0
  0d00: s_waitcnt lgkmcnt(0)
  0d04: v_subrev_f32_e32 v29, s6, v8
  0d08: v_subrev_f32_e32 v33, s5, v6
  0d0c: v_subrev_f32_e32 v28, s4, v7
  0d10: v_mov_b32_e32 v32, 0
  0d14: v_mov_b32_e32 v38, 0xff7fffff
  0d1c: v_mul_legacy_f32_e32 v30, s13, v29
  0d20: v_mul_legacy_f32_e32 v31, s12, v33
  0d24: v_mov_b32_e32 v37, v32
  0d28: v_mov_b32_e32 v34, v32
  0d2c: v_fma_f32 v40, v33, s14, -v30
  0d34: v_fma_f32 v39, v28, s13, -v31
  0d3c: v_fmac_f32_e32 v40, s15, v28
  0d40: v_fmac_f32_e32 v39, s15, v29
  0d44: v_mul_legacy_f32_e32 v30, s14, v40
  0d48: v_fma_f32 v31, v39, s12, -v30
  0d50: v_add_f32_e32 v30, v36, v20
  0d54: v_fma_f32 v31, 2.0, v31, v33
  0d5c: v_cmp_gt_f32_e32 vcc, v27, v30
  0d60: v_cmp_gt_f32_e64 s[2:3], v31, v30
  0d68: s_and_b64 s[2:3], s[2:3], vcc
  0d6c: s_xor_b64 s[2:3], s[2:3], -1
  0d70: s_and_saveexec_b64 s[4:5], s[2:3]
  0d74: s_cbranch_execz 0x10c                                ; -> L_11a8
  0d78: v_mov_b32_e32 v32, 0
  0d7c: v_cmp_lt_f32_e64 s[2:3], v31, -v30
  0d84: v_cmp_lt_f32_e64 s[6:7], v27, -v30
  0d8c: v_mov_b32_e32 v38, 0xff7fffff
  0d94: v_mov_b32_e32 v34, v32
  0d98: v_mov_b32_e32 v37, v32
  0d9c: s_and_b64 s[2:3], s[2:3], s[6:7]
  0da0: s_xor_b64 s[2:3], s[2:3], -1
  0da4: s_and_saveexec_b64 s[6:7], s[2:3]
  0da8: s_cbranch_execz 0xff                                 ; -> L_11a8
  0dac: s_nop 0
  0db0: v_mul_legacy_f32_e64 v32, -s12, v29
  0db8: s_mov_b64 s[2:3], exec
  0dbc: v_fma_f32 v32, v28, -s14, -v32
  0dc4: v_fmac_f32_e32 v32, s15, v33
  0dc8: v_mul_legacy_f32_e64 v33, -s13, v40
  0dd0: v_mul_legacy_f32_e64 v34, -s14, v32
  0dd8: v_fma_f32 v33, v32, -s12, -v33
  0de0: v_add_f32_e32 v32, v35, v20
  0de4: v_fma_f32 v34, v39, -s13, -v34
  0dec: v_fmac_f32_e32 v29, 2.0, v33
  0df0: v_fmac_f32_e32 v28, 2.0, v34
  0df4: v_and_b32_e32 v34, 0x7fffffff, v31
  0dfc: v_cmpx_lt_f32_e64 |v31|, |v30|
  0e04: s_cbranch_execz 48                                   ; -> L_0ec8
  0e08: v_mul_legacy_f32_e32 v33, v29, v29
  0e0c: s_mov_b64 s[12:13], exec
  0e10: v_fmac_f32_e32 v33, v28, v28
  0e14: v_sqrt_f32_e32 v33, v33
  0e18: v_cmpx_lt_f32_e64 v33, |v32|
  0e20: s_cbranch_execz 27                                   ; -> L_0e90
  0e24: s_nop 0
  0e28: v_sub_f32_e32 v35, v30, v34
  0e2c: v_sub_f32_e32 v36, v32, v33
  0e30: s_mov_b64 s[14:15], exec
  0e34: v_cmpx_lt_f32_e32 v35, v36
  0e38: v_bfi_b32 v33, 0x7fffffff, 1.0, v31
  0e44: v_cmp_lg_f32_e32 vcc, 0, v31
  0e48: v_mov_b32_e32 v37, v29
  0e4c: v_cndmask_b32_e32 v33, 0, v33, vcc
  0e50: v_mul_legacy_f32_e32 v35, v33, v30
  0e54: v_mov_b32_e32 v33, v28
  0e58: s_andn2_b64 exec, s[14:15], exec
  0e5c: s_nop 0
  0e60: v_max_f32_e32 v33, 0x358637bd, v33                   ; 0x358637bd=1e-06f
  0e68: v_rcp_f32_e32 v33, v33
  0e6c: v_mul_legacy_f32_e32 v36, v29, v33
  0e70: v_mul_legacy_f32_e32 v35, v28, v33
  0e74: v_mul_legacy_f32_e32 v37, v36, v32
  0e78: v_mul_legacy_f32_e32 v33, v35, v32
  0e7c: v_mov_b32_e32 v35, v31
  0e80: s_mov_b64 exec, s[14:15]
  0e84: v_mov_b32_e32 v38, 1
  0e88: v_mov_b32_e32 v36, 0
  0e8c: s_nop 0
L_0e90:
  0e90: s_andn2_b64 exec, s[12:13], exec
  0e94: s_nop 0
  0e98: v_mov_b32_e32 v33, v22
  0e9c: v_mov_b32_e32 v35, v23
  0ea0: v_mov_b32_e32 v37, v21
  0ea4: v_mov_b32_e32 v38, v24
  0ea8: v_mov_b32_e32 v36, 1
  0eac: s_nop 0
  0eb0: s_mov_b64 exec, s[12:13]
  0eb4: v_mov_b32_e32 v24, v38
  0eb8: v_mov_b32_e32 v21, v37
  0ebc: v_mov_b32_e32 v23, v35
  0ec0: v_mov_b32_e32 v22, v33
  0ec4: s_nop 0
L_0ec8:
  0ec8: s_andn2_b64 exec, s[2:3], exec
  0ecc: s_nop 0
  0ed0: v_mov_b32_e32 v36, 1
  0ed4: s_nop 0
  0ed8: s_mov_b64 exec, s[2:3]
  0edc: s_mov_b64 s[12:13], exec
  0ee0: v_cmpx_ne_u32_e32 0, v36
  0ee4: s_cbranch_execz 0x98                                 ; -> L_1148
  0ee8: v_sub_f32_e32 v21, v27, v31
  0eec: v_sub_f32_e32 v23, v34, v30
  0ef0: v_sub_f32_e32 v33, v26, v28
  0ef4: v_sub_f32_e32 v34, v25, v29
  0ef8: v_mul_legacy_f32_e32 v32, v32, v32
  0efc: v_rcp_f32_e64 v21, |v21|
  0f04: s_mov_b64 s[14:15], exec
  0f08: v_mul_legacy_f32_e64 v22, |v23|, v33
  0f10: v_mul_legacy_f32_e64 v24, |v23|, v34
  0f18: v_fma_f32 v22, v22, v21, v28
  0f20: v_fma_f32 v21, v24, v21, v29
  0f28: v_cmpx_lt_f32_e32 0, v23
  0f2c: s_cbranch_execz 74                                   ; -> L_1058
  0f30: v_mul_legacy_f32_e32 v23, v21, v21
  0f34: s_mov_b64 s[34:35], exec
  0f38: v_fmac_f32_e32 v23, v22, v22
  0f3c: v_cmpx_lt_f32_e32 v23, v32
  0f40: v_bfi_b32 v23, 0x7fffffff, 1.0, v31
  0f4c: v_cmp_lg_f32_e32 vcc, 0, v31
  0f50: v_mov_b32_e32 v24, 1
  0f54: v_cndmask_b32_e32 v23, 0, v23, vcc
  0f58: v_mul_legacy_f32_e32 v23, v23, v30
  0f5c: s_nop 0
  0f60: s_andn2_b64 exec, s[34:35], exec
  0f64: s_cbranch_execz 58                                   ; -> L_1050
  0f68: v_mul_legacy_f32_e32 v23, v34, v34
  0f6c: v_mov_b32_e32 v24, 0
  0f70: s_mov_b64 s[36:37], exec
  0f74: v_fmac_f32_e32 v23, v33, v33
  0f78: v_sqrt_f32_e32 v23, v23
  0f7c: v_max_f32_e32 v23, 0x358637bd, v23                   ; 0x358637bd=1e-06f
  0f84: v_rcp_f32_e32 v23, v23
  0f88: v_mul_legacy_f32_e32 v35, v34, v23
  0f8c: v_mul_legacy_f32_e32 v36, v33, v23
  0f90: v_mul_legacy_f32_e32 v23, v29, v35
  0f94: v_fmac_f32_e32 v23, v28, v36
  0f98: v_fmac_f32_e64 v29, -v23, v35
  0fa0: v_fmac_f32_e64 v28, -v23, v36
  0fa8: v_mov_b32_e32 v23, 0
  0fac: v_mul_legacy_f32_e32 v37, v29, v29
  0fb0: v_fmac_f32_e32 v37, v28, v28
  0fb4: v_cmpx_lt_f32_e32 v37, v32
  0fb8: s_cbranch_execz 37                                   ; -> L_1050
  0fbc: s_nop 0
  0fc0: v_sub_f32_e32 v21, v32, v37
  0fc4: v_rcp_f32_e32 v22, v33
  0fc8: v_cmp_lt_f32_e64 vcc, 0x358637bd, |v33|              ; 0x358637bd=1e-06f
  0fd4: v_sqrt_f32_e32 v21, v21
  0fd8: v_rcp_f32_e32 v23, v34
  0fdc: v_fmac_f32_e64 v29, -v21, v35
  0fe4: v_fmac_f32_e64 v28, -v21, v36
  0fec: v_sub_f32_e32 v24, v25, v29
  0ff0: v_sub_f32_e32 v21, v26, v28
  0ff4: v_mul_legacy_f32_e32 v21, v21, v22
  0ff8: v_mul_legacy_f32_e32 v22, v24, v23
  0ffc: v_mov_b32_e32 v23, 0
  1000: v_mov_b32_e32 v24, 0
  1004: v_cndmask_b32_e32 v21, v22, v21, vcc
  1008: v_cmp_lt_f32_e32 vcc, 0, v21
  100c: v_cmp_gt_f32_e64 s[2:3], 1.0, v21
  1014: s_and_b64 s[2:3], vcc, s[2:3]
  1018: s_and_saveexec_b64 s[2:3], s[2:3]
  101c: s_nop 0
  1020: v_sub_f32_e32 v22, v31, v27
  1024: v_fma_f32 v23, v21, v22, v27
  102c: v_cmp_le_f32_e64 s[38:39], |v23|, v30
  1034: v_cndmask_b32_e64 v24, 0, 1, s[38:39]
  103c: s_nop 0
  1040: s_mov_b64 exec, s[2:3]
  1044: v_mov_b32_e32 v21, v29
  1048: v_mov_b32_e32 v22, v28
  104c: s_nop 0
L_1050:
  1050: s_mov_b64 exec, s[34:35]
  1054: s_nop 0
L_1058:
  1058: s_andn2_b64 exec, s[14:15], exec
  105c: s_cbranch_execz 58                                   ; -> L_1148
  1060: v_mul_legacy_f32_e32 v23, v34, v34
  1064: v_mov_b32_e32 v24, 0
  1068: s_mov_b64 s[34:35], exec
  106c: v_fmac_f32_e32 v23, v33, v33
  1070: v_sqrt_f32_e32 v23, v23
  1074: v_max_f32_e32 v23, 0x358637bd, v23                   ; 0x358637bd=1e-06f
  107c: v_rcp_f32_e32 v23, v23
  1080: v_mul_legacy_f32_e32 v35, v34, v23
  1084: v_mul_legacy_f32_e32 v36, v33, v23
  1088: v_mul_legacy_f32_e32 v23, v29, v35
  108c: v_fmac_f32_e32 v23, v28, v36
  1090: v_fmac_f32_e64 v29, -v23, v35
  1098: v_fmac_f32_e64 v28, -v23, v36
  10a0: v_mov_b32_e32 v23, 0
  10a4: v_mul_legacy_f32_e32 v37, v29, v29
  10a8: v_fmac_f32_e32 v37, v28, v28
  10ac: v_cmpx_lt_f32_e32 v37, v32
  10b0: s_cbranch_execz 37                                   ; -> L_1148
  10b4: s_nop 0
  10b8: v_sub_f32_e32 v21, v32, v37
  10bc: v_rcp_f32_e32 v22, v33
  10c0: v_cmp_lt_f32_e64 vcc, 0x358637bd, |v33|              ; 0x358637bd=1e-06f
  10cc: v_sqrt_f32_e32 v21, v21
  10d0: v_rcp_f32_e32 v23, v34
  10d4: v_fmac_f32_e64 v29, -v21, v35
  10dc: v_fmac_f32_e64 v28, -v21, v36
  10e4: v_sub_f32_e32 v24, v25, v29
  10e8: v_sub_f32_e32 v21, v26, v28
  10ec: v_mul_legacy_f32_e32 v21, v21, v22
  10f0: v_mul_legacy_f32_e32 v22, v24, v23
  10f4: v_mov_b32_e32 v23, 0
  10f8: v_mov_b32_e32 v24, 0
  10fc: v_cndmask_b32_e32 v21, v22, v21, vcc
  1100: v_cmp_lt_f32_e32 vcc, 0, v21
  1104: v_cmp_gt_f32_e64 s[2:3], 1.0, v21
  110c: s_and_b64 s[2:3], vcc, s[2:3]
  1110: s_and_saveexec_b64 s[2:3], s[2:3]
  1114: s_nop 0
  1118: v_sub_f32_e32 v22, v31, v27
  111c: v_fma_f32 v23, v21, v22, v27
  1124: v_cmp_le_f32_e64 s[36:37], |v23|, v30
  112c: v_cndmask_b32_e64 v24, 0, 1, s[36:37]
  1134: s_nop 0
  1138: s_mov_b64 exec, s[2:3]
  113c: v_mov_b32_e32 v21, v29
  1140: v_mov_b32_e32 v22, v28
  1144: s_nop 0
L_1148:
  1148: s_mov_b64 exec, s[12:13]
  114c: v_mov_b32_e32 v32, 0
  1150: v_mov_b32_e32 v38, 0xff7fffff
  1158: s_mov_b64 s[2:3], exec
  115c: v_mov_b32_e32 v34, v32
  1160: v_mov_b32_e32 v37, v32
  1164: v_cmpx_ne_u32_e32 0, v24
  1168: s_cbranch_execz 15                                   ; -> L_11a8
  116c: s_nop 0
  1170: v_sub_f32_e32 v26, v22, v26
  1174: v_sub_f32_e32 v27, v23, v27
  1178: v_sub_f32_e32 v25, v21, v25
  117c: v_mul_legacy_f32_e32 v28, v26, v26
  1180: v_fmac_f32_e32 v28, v27, v27
  1184: v_fmac_f32_e32 v28, v25, v25
  1188: v_sqrt_f32_e32 v38, v28
  118c: v_max_f32_e32 v28, 0x358637bd, v38                   ; 0x358637bd=1e-06f
  1194: v_rcp_f32_e32 v28, v28
  1198: v_mul_legacy_f32_e32 v37, v26, v28
  119c: v_mul_legacy_f32_e32 v34, v27, v28
  11a0: v_mul_legacy_f32_e32 v32, v25, v28
  11a4: s_nop 0
L_11a8:
  11a8: s_mov_b64 exec, s[4:5]
  11ac: v_mov_b32_e32 v40, 0
  11b0: s_branch 0x215                                       ; -> L_1a08
  11b4: s_nop 0
L_11b8:
  11b8: s_cmp_lg_u32 s44, 6
  11bc: s_cbranch_scc1 0x102                                 ; -> L_15c8
  11c0: s_waitcnt lgkmcnt(0)
  11c4: v_subrev_f32_e32 v29, s5, v6
  11c8: v_subrev_f32_e32 v32, s6, v8
  11cc: v_subrev_f32_e32 v31, s4, v7
  11d0: v_add_f32_e32 v35, v35, v20
  11d4: v_add_f32_e32 v33, v33, v20
  11d8: v_mul_legacy_f32_e32 v30, s12, v29
  11dc: v_mul_legacy_f32_e32 v34, s13, v32
  11e0: v_mul_legacy_f32_e32 v37, s14, v31
  11e4: v_fma_f32 v38, v31, s13, -v30
  11ec: v_fma_f32 v39, v29, s14, -v34
  11f4: v_fma_f32 v37, v32, s12, -v37
  11fc: v_and_b32_e32 v34, 0x7fffffff, v26
  1204: v_and_b32_e32 v30, 0x7fffffff, v27
  120c: v_fmac_f32_e32 v38, s15, v32
  1210: v_fmac_f32_e32 v39, s15, v31
  1214: v_fmac_f32_e32 v37, s15, v29
  1218: v_mul_legacy_f32_e32 v40, s13, v38
  121c: v_mul_legacy_f32_e32 v41, s14, v39
  1220: v_mul_legacy_f32_e32 v42, s12, v37
  1224: v_fma_f32 v40, v37, s14, -v40
  122c: v_fma_f32 v38, v38, s12, -v41
  1234: v_fma_f32 v39, v39, s13, -v42
  123c: v_add_f32_e32 v37, v36, v20
  1240: v_and_b32_e32 v36, 0x7fffffff, v25
  1248: v_fmac_f32_e32 v31, 2.0, v40
  124c: v_fmac_f32_e32 v29, 2.0, v38
  1250: v_fmac_f32_e32 v32, 2.0, v39
  1254: v_cmp_lt_f32_e64 s[2:3], |v31|, v35
  125c: v_cmp_lt_f32_e64 s[4:5], |v29|, v37
  1264: v_cmp_lt_f32_e64 s[6:7], |v32|, v33
  126c: v_and_b32_e32 v41, 0x7fffffff, v31
  1274: v_and_b32_e32 v40, 0x7fffffff, v29
  127c: v_and_b32_e32 v38, 0x7fffffff, v32
  1284: s_and_b64 s[2:3], s[2:3], s[4:5]
  1288: s_and_b64 s[2:3], s[2:3], s[6:7]
  128c: s_and_saveexec_b64 s[6:7], s[2:3]
  1290: s_cbranch_execz 41                                   ; -> L_1338
  1294: s_nop 0
  1298: v_sub_f32_e32 v39, v35, v41
  129c: v_sub_f32_e32 v40, v37, v40
  12a0: v_sub_f32_e32 v38, v33, v38
  12a4: v_cmp_gt_f32_e32 vcc, 0x7f7fffff, v39
  12ac: v_cndmask_b32_e32 v41, 0x7f7fffff, v39, vcc
  12b4: v_cmp_le_f32_e32 vcc, 0x7f7fffff, v39
  12bc: v_min_f32_e32 v42, v40, v41
  12c0: v_cndmask_b32_e64 v39, 0, -1, vcc
  12c8: v_cmp_ge_f32_e32 vcc, v40, v41
  12cc: v_cndmask_b32_e32 v39, 1, v39, vcc
  12d0: v_cmp_lt_f32_e32 vcc, v38, v42
  12d4: v_cndmask_b32_e64 v38, v39, 2, vcc
  12dc: v_cmp_eq_u32_e64 s[2:3], 1, v38
  12e4: v_cndmask_b32_e64 v39, v31, v29, s[2:3]
  12ec: v_cndmask_b32_e64 v40, v35, v37, s[2:3]
  12f4: v_cndmask_b32_e32 v39, v39, v32, vcc
  12f8: v_cndmask_b32_e32 v40, v40, v33, vcc
  12fc: v_bfi_b32 v41, 0x7fffffff, 1.0, v39
  1308: v_cmp_lg_f32_e64 s[4:5], 0, v39
  1310: v_cndmask_b32_e64 v39, 0, v41, s[4:5]
  1318: v_cmp_eq_u32_e64 s[4:5], 0, v38
  1320: v_mul_legacy_f32_e32 v39, v39, v40
  1324: v_cndmask_b32_e64 v31, v31, v39, s[4:5]
  132c: v_cndmask_b32_e64 v29, v29, v39, s[2:3]
  1334: v_cndmask_b32_e32 v32, v32, v39, vcc
L_1338:
  1338: s_andn2_b64 exec, s[6:7], exec
  133c: s_cbranch_execz 90                                   ; -> L_14a8
  1340: v_cmp_gt_f32_e32 vcc, v31, v35
  1344: v_cmp_lt_f32_e64 s[2:3], v26, v35
  134c: s_and_b64 s[2:3], vcc, s[2:3]
  1350: s_and_saveexec_b64 s[2:3], s[2:3]
  1354: s_nop 0
  1358: v_sub_f32_e32 v39, v31, v26
  135c: v_sub_f32_e32 v41, v41, v35
  1360: v_rcp_f32_e64 v39, |v39|
  1368: v_mul_legacy_f32_e32 v39, v41, v39
  136c: s_nop 0
  1370: s_andn2_b64 exec, s[2:3], exec
  1374: s_nop 0
  1378: v_cmp_lt_f32_e64 s[4:5], v31, -v35
  1380: v_cmp_gt_f32_e64 s[12:13], v26, -v35
  1388: v_mov_b32_e32 v39, 0
  138c: s_and_b64 s[4:5], s[4:5], s[12:13]
  1390: s_and_saveexec_b64 s[4:5], s[4:5]
  1394: s_nop 0
  1398: v_sub_f32_e32 v39, v31, v26
  139c: v_sub_f32_e32 v41, v41, v35
  13a0: v_rcp_f32_e64 v39, |v39|
  13a8: v_mul_legacy_f32_e32 v39, v41, v39
  13ac: s_nop 0
  13b0: s_mov_b64 exec, s[2:3]
  13b4: v_cmp_gt_f32_e32 vcc, v29, v37
  13b8: v_cmp_lt_f32_e64 s[2:3], v27, v37
  13c0: s_and_b64 s[2:3], vcc, s[2:3]
  13c4: s_and_saveexec_b64 s[2:3], s[2:3]
  13c8: v_sub_f32_e32 v41, v29, v27
  13cc: v_sub_f32_e32 v40, v40, v37
  13d0: v_rcp_f32_e64 v41, |v41|
  13d8: v_mul_legacy_f32_e32 v40, v40, v41
  13dc: v_max_f32_e32 v39, v39, v40
  13e0: s_andn2_b64 exec, s[2:3], exec
  13e4: s_nop 0
  13e8: v_cmp_lt_f32_e64 s[4:5], v29, -v37
  13f0: v_cmp_gt_f32_e64 s[12:13], v27, -v37
  13f8: s_and_b64 s[4:5], s[4:5], s[12:13]
  13fc: s_and_saveexec_b64 s[4:5], s[4:5]
  1400: v_sub_f32_e32 v41, v29, v27
  1404: v_sub_f32_e32 v40, v40, v37
  1408: v_rcp_f32_e64 v41, |v41|
  1410: v_mul_legacy_f32_e32 v40, v40, v41
  1414: v_max_f32_e32 v39, v39, v40
  1418: s_mov_b64 exec, s[2:3]
  141c: v_cmp_gt_f32_e32 vcc, v32, v33
  1420: v_cmp_lt_f32_e64 s[2:3], v25, v33
  1428: s_and_b64 s[2:3], vcc, s[2:3]
  142c: s_and_saveexec_b64 s[2:3], s[2:3]
  1430: v_sub_f32_e32 v40, v32, v25
  1434: v_sub_f32_e32 v38, v38, v33
  1438: v_rcp_f32_e64 v40, |v40|
  1440: v_mul_legacy_f32_e32 v38, v38, v40
  1444: v_max_f32_e32 v39, v39, v38
  1448: s_andn2_b64 exec, s[2:3], exec
  144c: s_nop 0
  1450: v_cmp_lt_f32_e64 s[4:5], v32, -v33
  1458: v_cmp_gt_f32_e64 s[12:13], v25, -v33
  1460: s_and_b64 s[4:5], s[4:5], s[12:13]
  1464: s_and_saveexec_b64 s[4:5], s[4:5]
  1468: v_sub_f32_e32 v40, v32, v25
  146c: v_sub_f32_e32 v38, v38, v33
  1470: v_rcp_f32_e64 v40, |v40|
  1478: v_mul_legacy_f32_e32 v38, v38, v40
  147c: v_max_f32_e32 v39, v39, v38
  1480: s_mov_b64 exec, s[2:3]
  1484: v_max_f32_e64 v38, v39, v39 clamp
  148c: v_sub_f32_e32 v39, v26, v31
  1490: v_sub_f32_e32 v40, v27, v29
  1494: v_sub_f32_e32 v41, v25, v32
  1498: v_fmac_f32_e32 v31, v39, v38
  149c: v_fmac_f32_e32 v29, v40, v38
  14a0: v_fmac_f32_e32 v32, v41, v38
  14a4: s_nop 0
L_14a8:
  14a8: s_mov_b64 exec, s[6:7]
  14ac: v_add_f32_e32 v38, 0x38d1b717, v35                   ; 0x38d1b717=0.0001f
  14b4: v_add_f32_e32 v39, 0x38d1b717, v37                   ; 0x38d1b717=0.0001f
  14bc: v_add_f32_e32 v40, 0x38d1b717, v33                   ; 0x38d1b717=0.0001f
  14c4: v_cmp_le_f32_e64 s[2:3], |v31|, v38
  14cc: v_cmp_le_f32_e64 s[4:5], |v29|, v39
  14d4: v_cmp_le_f32_e64 s[6:7], |v32|, v40
  14dc: s_and_b64 s[2:3], s[2:3], s[4:5]
  14e0: s_and_b64 s[2:3], s[2:3], s[6:7]
  14e4: s_and_saveexec_b64 s[6:7], s[2:3]
  14e8: s_cbranch_execz 15                                   ; -> L_1528
  14ec: s_nop 0
  14f0: v_sub_f32_e32 v26, v31, v26
  14f4: v_sub_f32_e32 v27, v29, v27
  14f8: v_sub_f32_e32 v25, v32, v25
  14fc: v_mov_b32_e32 v40, 1.0
  1500: v_mul_legacy_f32_e32 v28, v26, v26
  1504: v_fmac_f32_e32 v28, v27, v27
  1508: v_fmac_f32_e32 v28, v25, v25
  150c: v_max_f32_e32 v29, 0x34000000, v28                   ; 0x34000000=1.192093e-07f
  1514: v_sqrt_f32_e32 v38, v28
  1518: v_rsq_f32_e32 v29, v29
  151c: v_mul_legacy_f32_e32 v37, v29, v26
  1520: v_mul_legacy_f32_e32 v34, v29, v27
  1524: v_mul_legacy_f32_e32 v32, v29, v25
L_1528:
  1528: s_andn2_b64 exec, s[6:7], exec
  152c: s_cbranch_execz 36                                   ; -> L_15c0
  1530: v_sub_f32_e32 v29, v35, v34
  1534: v_sub_f32_e32 v30, v37, v30
  1538: v_sub_f32_e32 v32, v33, v36
  153c: v_mov_b32_e32 v38, 0
  1540: v_cmp_gt_f32_e32 vcc, 0x7f7fffff, v29
  1548: v_cndmask_b32_e32 v31, 0x7f7fffff, v29, vcc
  1550: v_cmp_le_f32_e32 vcc, 0x7f7fffff, v29
  1558: v_min_f32_e32 v33, v30, v31
  155c: v_cndmask_b32_e64 v29, 0, -1, vcc
  1564: v_cmp_ge_f32_e32 vcc, v30, v31
  1568: v_cndmask_b32_e32 v29, 1, v29, vcc
  156c: v_cmp_lt_f32_e32 vcc, v32, v33
  1570: v_cndmask_b32_e64 v29, v29, 2, vcc
  1578: v_cmp_eq_u32_e64 s[2:3], 1, v29
  1580: v_cmp_eq_u32_e64 s[4:5], 0, v29
  1588: v_cndmask_b32_e64 v26, v26, v27, s[2:3]
  1590: v_min_f32_e32 v27, v32, v33
  1594: v_cndmask_b32_e32 v25, v26, v25, vcc
  1598: v_fma_f32 v40, v27, v28, 1.0 clamp
  15a0: v_rcp_f32_e64 v26, |v25|
  15a8: v_mul_legacy_f32_e32 v25, v25, v26
  15ac: v_cndmask_b32_e64 v37, 0, v25, s[4:5]
  15b4: v_cndmask_b32_e64 v34, 0, v25, s[2:3]
  15bc: v_cndmask_b32_e32 v32, 0, v25, vcc
L_15c0:
  15c0: s_mov_b64 exec, s[6:7]
  15c4: s_branch 0x110                                       ; -> L_1a08
L_15c8:
  15c8: s_cmp_lg_u32 s44, 16
  15cc: s_cbranch_scc1 72                                    ; -> L_16f0
  15d0: v_cmp_le_f32_e64 vcc, s35, 0
  15d8: v_sub_f32_e32 v32, v35, v20
  15dc: v_sub_f32_e32 v34, v36, v20
  15e0: v_sub_f32_e32 v31, v33, v20
  15e4: v_fma_f32 v30, v26, v28, 1.0 clamp
  15ec: s_and_b64 vcc, exec, vcc
  15f0: s_cbranch_vccnz 9                                    ; -> L_1618
  15f4: s_nop 0
  15f8: v_subrev_f32_e64 v33, s35, 1.0
  1600: v_fma_f32 v33, v34, v33, -v27
  1608: v_fma_f32 v33, v33, v28, 1.0 clamp
  1610: v_min_f32_e32 v30, v30, v33
  1614: s_nop 0
L_1618:
  1618: v_cmp_ge_f32_e32 vcc, 0, v29
  161c: s_and_b64 vcc, exec, vcc
  1620: s_cbranch_vccnz 7                                    ; -> L_1640
  1624: s_nop 0
  1628: v_sub_f32_e32 v29, 1.0, v29
  162c: v_fma_f32 v29, v34, v29, v27
  1634: v_fma_f32 v28, v29, v28, 1.0 clamp
  163c: v_min_f32_e32 v30, v30, v28
L_1640:
  1640: v_rcp_f32_e32 v28, v32
  1644: v_max_f32_e32 v26, 0, v26
  1648: v_mov_b32_e32 v40, 0
  164c: v_cmp_lt_f32_e32 vcc, 0, v30
  1650: v_mov_b32_e32 v38, 0xff7fffff
  1658: v_rcp_f32_e32 v29, v34
  165c: v_mov_b32_e32 v32, v40
  1660: v_mov_b32_e32 v34, v40
  1664: v_mov_b32_e32 v37, v40
  1668: v_rcp_f32_e32 v31, v31
  166c: v_mul_legacy_f32_e32 v28, v26, v28
  1670: v_mul_legacy_f32_e32 v29, v27, v29
  1674: v_mul_legacy_f32_e32 v28, v28, v28
  1678: v_mul_legacy_f32_e32 v31, v25, v31
  167c: v_fmac_f32_e32 v28, v29, v29
  1680: v_fmac_f32_e32 v28, v31, v31
  1684: v_sqrt_f32_e32 v28, v28
  1688: v_cmp_lt_f32_e64 s[2:3], 1.0, v28
  1690: s_and_b64 s[2:3], vcc, s[2:3]
  1694: s_and_saveexec_b64 s[2:3], s[2:3]
  1698: s_cbranch_execz 0xd9                                 ; -> L_1a00
  169c: s_nop 0
  16a0: v_mul_legacy_f32_e32 v29, v27, v27
  16a4: v_rcp_f32_e32 v28, v28
  16a8: v_mul_legacy_f32_e32 v32, v30, v30
  16ac: v_mov_b32_e32 v40, v30
  16b0: v_fmac_f32_e32 v29, v25, v25
  16b4: v_fmac_f32_e32 v29, v26, v26
  16b8: v_sub_f32_e32 v28, 1.0, v28
  16bc: v_sqrt_f32_e32 v29, v29
  16c0: v_add_f32_e32 v31, 0x34000000, v29                   ; 0x34000000=1.192093e-07f
  16c8: v_mul_legacy_f32_e32 v29, v32, v29
  16cc: v_rcp_f32_e32 v31, v31
  16d0: v_mul_legacy_f32_e32 v38, v29, v28
  16d4: v_mul_legacy_f32_e64 v37, -v26, v31
  16dc: v_mul_legacy_f32_e64 v34, -v27, v31
  16e4: v_mul_legacy_f32_e64 v32, -v25, v31
  16ec: s_branch 0xc4                                        ; -> L_1a00
L_16f0:
  16f0: s_cmp_lg_u32 s44, 17
  16f4: s_cbranch_scc1 84                                    ; -> L_1848
  16f8: v_sub_f32_e32 v35, v35, v20
  16fc: v_fma_f32 v30, v26, v28, 1.0 clamp
  1704: s_mov_b64 s[2:3], exec
  1708: v_cmpx_gt_f32_e32 v27, v33
  170c: s_cbranch_execz 14                                   ; -> L_1748
  1710: v_cmp_le_f32_e64 vcc, s35, 0
  1718: v_sub_f32_e32 v31, v27, v33
  171c: s_and_b64 vcc, exec, vcc
  1720: s_cbranch_vccnz 9                                    ; -> L_1748
  1724: s_nop 0
  1728: v_subrev_f32_e64 v27, s35, 1.0
  1730: v_fma_f32 v27, v35, v27, -v31
  1738: v_fma_f32 v27, v27, v28, 1.0 clamp
  1740: v_min_f32_e32 v30, v30, v27
  1744: s_nop 0
L_1748:
  1748: s_andn2_b64 exec, s[2:3], exec
  174c: s_cbranch_execz 32                                   ; -> L_17d0
  1750: v_sub_f32_e32 v32, v36, v20
  1754: v_add_f32_e32 v31, v33, v27
  1758: s_waitcnt lgkmcnt(0)
  175c: s_mov_b64 s[4:5], exec
  1760: v_cmpx_lt_f32_e64 v27, -v33
  1768: s_cbranch_execz 11                                   ; -> L_1798
  176c: s_nop 0
  1770: v_cmp_ge_f32_e32 vcc, 0, v29
  1774: s_and_b64 vcc, exec, vcc
  1778: s_cbranch_vccnz 7                                    ; -> L_1798
  177c: s_nop 0
  1780: v_sub_f32_e32 v27, 1.0, v29
  1784: v_fma_f32 v27, v32, v27, v31
  178c: v_fma_f32 v27, v27, v28, 1.0 clamp
  1794: v_min_f32_e32 v30, v30, v27
L_1798:
  1798: s_andn2_b64 exec, s[4:5], exec
  179c: s_nop 0
  17a0: v_add_f32_e32 v27, v33, v33
  17a4: v_rcp_f32_e32 v27, v27
  17a8: v_mul_legacy_f32_e32 v28, v31, v27
  17ac: v_fma_f32 v27, -v31, v27, 1.0
  17b4: v_mov_b32_e32 v31, 0
  17b8: v_mul_legacy_f32_e32 v28, v28, v35
  17bc: v_fmac_f32_e32 v28, v27, v32
  17c0: v_mov_b32_e32 v32, v28
  17c4: s_nop 0
  17c8: s_mov_b64 exec, s[4:5]
  17cc: v_mov_b32_e32 v35, v32
L_17d0:
  17d0: s_mov_b64 exec, s[2:3]
  17d4: v_max_f32_e32 v26, 0, v26
  17d8: v_mul_legacy_f32_e32 v27, v25, v25
  17dc: v_mov_b32_e32 v40, 0
  17e0: v_cmp_lt_f32_e32 vcc, 0, v30
  17e4: v_mov_b32_e32 v38, 0xff7fffff
  17ec: v_fmac_f32_e32 v27, v26, v26
  17f0: v_mov_b32_e32 v32, v40
  17f4: v_mov_b32_e32 v34, v40
  17f8: v_mov_b32_e32 v37, v40
  17fc: v_fmac_f32_e32 v27, v31, v31
  1800: v_sqrt_f32_e32 v27, v27
  1804: v_cmp_gt_f32_e64 s[2:3], v27, v35
  180c: s_and_b64 s[2:3], vcc, s[2:3]
  1810: s_and_saveexec_b64 s[2:3], s[2:3]
  1814: s_cbranch_execz 0x7a                                 ; -> L_1a00
  1818: v_sub_f32_e32 v28, 0xb4000000, v27                   ; 0xb4000000=-1.192093e-07f
  1820: v_sub_f32_e32 v27, v27, v35
  1824: v_mul_legacy_f32_e32 v29, v30, v30
  1828: v_mov_b32_e32 v40, v30
  182c: v_rcp_f32_e32 v28, v28
  1830: v_mul_legacy_f32_e32 v38, v29, v27
  1834: v_mul_legacy_f32_e32 v37, v26, v28
  1838: v_mul_legacy_f32_e32 v34, v31, v28
  183c: v_mul_legacy_f32_e32 v32, v25, v28
  1840: s_branch 0x6f                                        ; -> L_1a00
  1844: s_nop 0
L_1848:
  1848: v_mov_b32_e32 v32, 0
  184c: v_mov_b32_e32 v38, 0xff7fffff
  1854: v_mov_b32_e32 v40, 1.0
  1858: s_cmp_lg_u32 s44, 20
  185c: v_mov_b32_e32 v34, v32
  1860: v_mov_b32_e32 v37, v32
  1864: s_cbranch_scc1 0x68                                  ; -> L_1a08
  1868: v_sub_f32_e32 v32, v35, v20
  186c: v_sub_f32_e32 v35, v36, v20
  1870: v_sub_f32_e32 v33, v33, v20
  1874: v_sub_f32_e32 v34, v42, v20
  1878: s_waitcnt lgkmcnt(0)
  187c: s_mov_b64 s[4:5], exec
  1880: v_cmp_gt_f32_e64 s[2:3], v35, v32
  1888: v_mul_legacy_f32_e32 v32, v41, v32
  188c: v_sub_f32_e64 v26, v33, |v26|
  1894: v_sub_f32_e32 v33, v39, v20
  1898: v_cndmask_b32_e64 v32, 0, v32, s[2:3]
  18a0: v_fma_f32 v26, v26, v28, 1.0 clamp
  18a8: v_add_f32_e32 v32, v32, v34
  18ac: v_cmpx_gt_f32_e32 v27, v32
  18b0: s_cbranch_execz 15                                   ; -> L_18f0
  18b4: s_nop 0
  18b8: v_cmp_le_f32_e64 vcc, s35, 0
  18c0: v_sub_f32_e32 v27, v27, v34
  18c4: s_and_b64 vcc, exec, vcc
  18c8: s_cbranch_vccnz 9                                    ; -> L_18f0
  18cc: s_nop 0
  18d0: v_subrev_f32_e64 v29, s35, 1.0
  18d8: v_fma_f32 v29, v33, v29, -v27
  18e0: v_fma_f32 v28, v29, v28, 1.0 clamp
  18e8: v_min_f32_e32 v26, v26, v28
  18ec: s_nop 0
L_18f0:
  18f0: s_andn2_b64 exec, s[4:5], exec
  18f4: s_cbranch_execz 38                                   ; -> L_1990
  18f8: v_mul_legacy_f32_e64 v35, v41, -v35
  1900: v_sub_f32_e32 v31, v31, v20
  1904: s_mov_b64 s[6:7], exec
  1908: v_cndmask_b32_e64 v35, v35, 0x80000000, s[2:3]       ; 0x80000000=-0f
  1914: v_sub_f32_e32 v35, v35, v34
  1918: v_cmpx_lt_f32_e32 v27, v35
  191c: s_cbranch_execz 10                                   ; -> L_1948
  1920: v_cmp_ge_f32_e32 vcc, 0, v29
  1924: v_add_f32_e32 v27, v34, v27
  1928: s_and_b64 vcc, exec, vcc
  192c: s_cbranch_vccnz 6                                    ; -> L_1948
  1930: v_sub_f32_e32 v29, 1.0, v29
  1934: v_fma_f32 v29, v31, v29, v27
  193c: v_fma_f32 v28, v29, v28, 1.0 clamp
  1944: v_min_f32_e32 v26, v26, v28
L_1948:
  1948: s_andn2_b64 exec, s[6:7], exec
  194c: s_nop 0
  1950: v_sub_f32_e32 v28, v32, v35
  1954: v_mul_legacy_f32_e32 v29, v30, v33
  1958: v_mul_legacy_f32_e32 v30, v30, v31
  195c: v_sub_f32_e32 v27, v27, v35
  1960: v_rcp_f32_e32 v28, v28
  1964: v_cndmask_b32_e64 v29, v33, v29, s[2:3]
  196c: v_cndmask_b32_e64 v31, v30, v31, s[2:3]
  1974: v_sub_f32_e32 v29, v29, v31
  1978: v_mul_legacy_f32_e32 v27, v27, v28
  197c: v_fmac_f32_e32 v31, v27, v29
  1980: v_mov_b32_e32 v27, 0
  1984: s_nop 0
  1988: s_mov_b64 exec, s[6:7]
  198c: v_mov_b32_e32 v33, v31
L_1990:
  1990: s_mov_b64 exec, s[4:5]
  1994: v_mul_legacy_f32_e32 v28, v25, v25
  1998: v_mov_b32_e32 v40, 0
  199c: v_cmp_lt_f32_e32 vcc, 0, v26
  19a0: v_mov_b32_e32 v38, 0xff7fffff
  19a8: v_fmac_f32_e32 v28, v27, v27
  19ac: v_mov_b32_e32 v32, v40
  19b0: v_mov_b32_e32 v34, v40
  19b4: v_mov_b32_e32 v37, v40
  19b8: v_sqrt_f32_e32 v28, v28
  19bc: v_cmp_gt_f32_e64 s[2:3], v28, v33
  19c4: s_and_b64 s[2:3], vcc, s[2:3]
  19c8: s_and_saveexec_b64 s[2:3], s[2:3]
  19cc: s_nop 0
  19d0: v_add_f32_e32 v29, 0x34000000, v28                   ; 0x34000000=1.192093e-07f
  19d8: v_sub_f32_e32 v28, v28, v33
  19dc: v_mul_legacy_f32_e32 v30, v26, v26
  19e0: v_bfrev_b32_e32 v37, 1
  19e4: v_mov_b32_e32 v40, v26
  19e8: v_rcp_f32_e32 v29, v29
  19ec: v_mul_legacy_f32_e32 v38, v30, v28
  19f0: v_mul_legacy_f32_e64 v34, -v27, v29
  19f8: v_mul_legacy_f32_e64 v32, -v25, v29
L_1a00:
  1a00: s_mov_b64 exec, s[2:3]
  1a04: s_nop 0
L_1a08:
  1a08: v_mul_legacy_f32_e32 v25, s8, v32
  1a0c: v_mul_legacy_f32_e32 v26, s9, v37
  1a10: v_mul_legacy_f32_e32 v27, s10, v34
  1a14: v_fma_f32 v25, v37, s10, -v25
  1a1c: v_fma_f32 v26, v34, s8, -v26
  1a24: v_fma_f32 v27, v32, s9, -v27
  1a2c: v_fmac_f32_e32 v25, s11, v34
  1a30: v_fmac_f32_e32 v26, s11, v32
  1a34: v_fmac_f32_e32 v27, s11, v37
  1a38: v_mul_legacy_f32_e32 v28, s10, v25
  1a3c: v_mul_legacy_f32_e32 v29, s8, v26
  1a40: v_mul_legacy_f32_e32 v30, s9, v27
  1a44: v_fma_f32 v26, v26, s9, -v28
  1a4c: v_fma_f32 v27, v27, s10, -v29
  1a54: v_fma_f32 v25, v25, s8, -v30
  1a5c: v_fmac_f32_e32 v37, 2.0, v26
  1a60: v_fmac_f32_e32 v34, 2.0, v27
  1a64: v_fmac_f32_e32 v32, 2.0, v25
L_1a68:
  1a68: s_mov_b64 exec, s[32:33]
  1a6c: v_add_f32_e32 v25, -1.0, v40
  1a70: s_cmp_gt_u32 s44, 14
  1a74: s_cselect_b64 s[2:3], exec, 0
  1a78: s_waitcnt lgkmcnt(0)
  1a7c: v_cmp_gt_f32_e64 s[4:5], 0x3e4ccccd, |v25|           ; 0x3e4ccccd=0.2f
  1a88: v_max_f32_e32 v25, 0, v38
  1a8c: s_and_b64 s[2:3], s[2:3], s[4:5]
  1a90: v_cmp_eq_f32_e32 vcc, 0, v25
  1a94: v_cndmask_b32_e64 v18, v18, 1, s[2:3]
  1a9c: v_cmp_eq_f32_e64 s[2:3], 1.0, v40
  1aa4: s_and_b64 s[2:3], s[2:3], vcc
  1aa8: v_cndmask_b32_e64 v26, v40, 0, s[2:3]
  1ab0: s_and_b32 s2, s43, 0x80100
  1ab8: s_cmp_eq_u32 s2, 0
  1abc: v_max_f32_e32 v27, v19, v26
  1ac0: v_cndmask_b32_e64 v19, v27, v19, s[30:31]
  1ac8: s_cbranch_scc1 7                                     ; -> L_1ae8
  1acc: s_nop 0
  1ad0: v_mul_legacy_f32_e32 v27, v26, v26
  1ad4: v_mul_legacy_f32_e32 v27, v27, v27
  1ad8: v_mul_legacy_f32_e32 v27, v27, v27
  1adc: v_mul_legacy_f32_e32 v28, s46, v27
  1ae0: v_max_f32_e32 v17, v17, v27
  1ae4: v_max_f32_e32 v19, v19, v28
L_1ae8:
  1ae8: v_cmp_lt_f32_e32 vcc, 0, v26
  1aec: s_and_b64 s[2:3], s[28:29], vcc
  1af0: s_and_saveexec_b64 s[2:3], s[2:3]
  1af4: s_nop 0
  1af8: v_sub_f32_e32 v25, v11, v15
  1afc: v_sub_f32_e32 v27, v12, v16
  1b00: v_sub_f32_e32 v28, v13, v14
  1b04: v_fmac_f32_e32 v15, v26, v25
  1b08: v_fmac_f32_e32 v16, v26, v27
  1b0c: v_fmac_f32_e32 v14, v26, v28
  1b10: s_andn2_b64 exec, s[2:3], exec
  1b14: s_nop 0
  1b18: v_fmac_f32_e32 v15, v25, v37
  1b1c: v_fmac_f32_e32 v16, v25, v34
  1b20: v_fmac_f32_e32 v14, v25, v32
  1b24: s_nop 0
  1b28: s_mov_b64 exec, s[2:3]
  1b2c: s_nop 0
L_1b30:
  1b30: s_cmp_lt_i32 s45, 2
  1b34: s_cbranch_scc0 -1100                                 ; -> L_0a08
  1b38: s_branch 1                                           ; -> L_1b40
L_1b3c:
  1b3c: v_mov_b32_e32 v19, v17
L_1b40:
  1b40: v_max_f32_e32 v7, 0, v17
  1b44: v_fma_f32 v8, 0x437f0000, v19, 0.5                   ; 0x437f0000=255f
  1b50: v_cmp_ne_u32_e32 vcc, 0, v18
  1b54: v_and_b32_e32 v5, 0xffff, v5
  1b5c: v_mov_b32_e32 v17, v14
  1b60: v_fma_f32 v7, 0x42fe0000, v7, 0.5                    ; 0x42fe0000=127f
  1b6c: v_cvt_u32_f32_sdwa v8, v8 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  1b74: v_cndmask_b32_e64 v6, 0, 1, vcc
  1b7c: buffer_store_dwordx3 v[15:17], v0, s[16:19], 0 idxen
  1b84: v_cvt_u32_f32_sdwa v7, v7 dst_sel:BYTE_3 dst_unused:UNUSED_PAD src0_sel:DWORD
  1b8c: v_lshl_or_b32 v5, v6, 31, v5
  1b94: v_and_b32_e32 v6, 0xff0000, v8
  1b9c: v_and_b32_e32 v7, 0x7f000000, v7
  1ba4: v_or3_b32 v5, v5, v6, v7
  1bac: v_or3_b32 v6, v9, v10, 0x80200
  1bb8: buffer_store_dwordx3 v[1:3], v0, s[16:19], 0 idxen offset:12
  1bc0: buffer_store_dwordx2 v[4:5], v0, s[16:19], 0 idxen offset:24
  1bc8: buffer_store_dword v6, v0, s[16:19], 0 idxen offset:32
L_1bd0:
  1bd0: s_endpgm
