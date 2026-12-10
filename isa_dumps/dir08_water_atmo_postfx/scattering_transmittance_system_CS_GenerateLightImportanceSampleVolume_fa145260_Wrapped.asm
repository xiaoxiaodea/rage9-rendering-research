; ============================================================================
; SHADER: scattering_transmittance_system:CS_GenerateLightImportanceSampleVolume_fa145260_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x994 (2092B, header) | INSNS: 381 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (10 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 46 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x050 ( 80) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x060 ( 96) reg= 55 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x070 (112) reg= 44 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b0 (432) reg= 45 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 11 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 44 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 47 stride=4 dw=8
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=29 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=18 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=47 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=44 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s10, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s11, 0
  0010: v_mov_b32_e32 v3, 0x400
  0018: s_load_dwordx8 s[16:23], s[10:11], 64
  0020: s_load_dwordx4 s[40:43], s[4:5], 96
  0028: s_load_dwordx4 s[0:3], s[4:5], 0x120
  0030: s_load_dwordx4 s[48:51], s[4:5], 0xca0
  0038: s_load_dwordx4 s[44:47], s[10:11], null
  0040: v_lshl_add_u32 v0, s6, 2, v0
  0048: v_lshl_add_u32 v1, s7, 2, v1
  0050: v_lshl_add_u32 v2, s8, 2, v2
  0058: s_load_dwordx4 s[32:35], s[4:5], 0x1c0
  0060: s_load_dwordx8 s[24:31], s[4:5], 0x6c0
  0068: v_cvt_f32_u32_e32 v4, v0
  006c: v_cvt_f32_u32_e32 v5, v1
  0070: v_cvt_f32_u32_e32 v6, v2
  0074: s_load_dwordx8 s[8:15], s[10:11], 32
  007c: s_load_dwordx4 s[36:39], s[4:5], 0x140
  0084: v_add_f32_e32 v4, 0.5, v4
  0088: v_add_f32_e32 v5, 0.5, v5
  008c: v_mul_legacy_f32_e32 v6, 0x3ca00000, v6              ; 0x3ca00000=0.01953125f
  0094: v_mov_b32_e32 v16, 0
  0098: s_mov_b32 s54, 0
  009c: s_waitcnt lgkmcnt(0)
  00a0: buffer_load_format_x v3, v3, s[40:43], 0 idxen
  00a8: v_exp_f32_e32 v6, v6
  00ac: s_buffer_load_dwordx2 s[52:53], s[48:51], 0x9c0
  00b4: s_buffer_load_dwordx4 s[40:43], s[44:47], 40
  00bc: s_buffer_load_dwordx2 s[6:7], s[44:47], 68
  00c4: s_buffer_load_dwordx4 s[48:51], s[0:3], 0x510
  00cc: v_add_f32_e32 v6, -1.0, v6
  00d0: v_mul_legacy_f32_e32 v20, 0x411ad6b5, v6             ; 0x411ad6b5=9.677419f
  00d8: s_waitcnt lgkmcnt(0)
  00dc: v_mul_legacy_f32_e32 v8, s52, v4
  00e0: v_mul_legacy_f32_e32 v6, s53, v5
  00e4: v_cvt_f32_u32_e32 v4, s50
  00e8: s_sub_i32 s0, 0, s50
  00ec: v_mul_legacy_f32_e32 v5, s6, v8
  00f0: v_mul_legacy_f32_e32 v7, s7, v6
  00f4: v_cvt_f32_u32_e32 v9, s49
  00f8: v_rcp_iflag_f32_e32 v4, v4
  00fc: v_fma_f32 v8, v8, 2.0, -1.0
  0104: v_cvt_u32_f32_e32 v5, v5
  0108: v_cvt_u32_f32_e32 v7, v7
  010c: v_mul_legacy_f32_e32 v4, 0x4f7ffffe, v4
  0114: v_cvt_u32_f32_e32 v4, v4
  0118: v_readfirstlane_b32 s1, v4
  011c: s_mul_i32 s0, s0, s1
  0120: s_mul_hi_u32 s0, s1, s0
  0124: s_add_i32 s1, s1, s0
  0128: v_mul_hi_u32 v11, v5, s1
  0130: v_mul_hi_u32 v10, v7, s1
  0138: v_mul_lo_u32 v12, v11, s50
  0140: v_mul_lo_u32 v13, v10, s50
  0148: v_sub_nc_u32_e32 v5, v5, v12
  014c: v_sub_nc_u32_e32 v7, v7, v13
  0150: v_add_nc_u32_e32 v12, 1, v11
  0154: v_add_nc_u32_e32 v13, 1, v10
  0158: v_cmp_le_u32_e32 vcc, s50, v5
  015c: v_subrev_nc_u32_e32 v14, s50, v5
  0160: v_cmp_le_u32_e64 s[0:1], s50, v7
  0168: v_cndmask_b32_e32 v4, v11, v12, vcc
  016c: v_subrev_nc_u32_e32 v12, s50, v7
  0170: v_cndmask_b32_e32 v5, v5, v14, vcc
  0174: v_cndmask_b32_e64 v10, v10, v13, s[0:1]
  017c: v_add_nc_u32_e32 v13, 1, v4
  0180: v_cndmask_b32_e64 v7, v7, v12, s[0:1]
  0188: v_cmp_le_u32_e32 vcc, s50, v5
  018c: v_add_nc_u32_e32 v12, 1, v10
  0190: v_cndmask_b32_e32 v13, v4, v13, vcc
  0194: v_cmp_le_u32_e32 vcc, s50, v7
  0198: v_cndmask_b32_e32 v14, v10, v12, vcc
  019c: v_mul_lo_u32 v10, s49, v13
  01a4: image_load v5, v[13:14], s[24:31] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  01ac: v_nop
  01b0: s_load_dwordx4 s[24:27], s[4:5], 0x180
  01b8: s_buffer_load_dwordx4 s[0:3], s[44:47], 16
  01c0: s_buffer_load_dwordx4 s[4:7], s[44:47], 28
  01c8: v_mul_lo_u32 v12, s49, v14
  01d0: v_mul_lo_u32 v10, v10, s48
  01d8: s_waitcnt lgkmcnt(0)
  01dc: s_add_i32 s7, s49, -1
  01e0: v_fma_f32 v14, v6, -2.0, 1.0
  01e8: s_movk_i32 s3, 0xff
  01ec: v_mov_b32_e32 v6, v16
  01f0: v_mov_b32_e32 v4, s3
  01f4: v_mov_b32_e32 v7, s3
  01f8: v_mov_b32_e32 v11, s3
  01fc: v_fma_f32 v15, v14, s5, s6
  0204: v_fmac_f32_e32 v15, s4, v8
  0208: s_waitcnt vmcnt(1)
  020c: v_cvt_f32_f16_e32 v3, v3
  0210: s_waitcnt vmcnt(0)
  0214: v_med3_f32 v3, v5, s43, v3
  021c: v_mov_b32_e32 v5, s3
  0220: v_rcp_f32_e32 v3, v3
  0224: v_mul_legacy_f32_e64 v3, v20, v3 clamp
  022c: v_mul_legacy_f32_e32 v3, v9, v3
  0230: v_mov_b32_e32 v9, s3
  0234: v_cvt_u32_f32_e32 v3, v3
  0238: v_min_u32_e32 v13, s7, v3
  023c: v_mov_b32_e32 v3, v16
  0240: v_add3_u32 v12, v12, v13, v10
  0248: v_fma_f32 v13, v14, s1, s2
  0250: v_fma_f32 v14, s41, v14, s42
  0258: v_mov_b32_e32 v10, v16
  025c: v_lshl_add_u32 v17, v12, 2, v12
  0264: v_fmac_f32_e32 v13, s0, v8
  0268: v_fmac_f32_e32 v14, s40, v8
  026c: v_mov_b32_e32 v8, v16
  0270: v_lshl_add_u32 v17, v12, 3, v17
  0278: v_mul_legacy_f32_e32 v12, v20, v13
  027c: v_mul_legacy_f32_e32 v13, v20, v15
  0280: v_mul_legacy_f32_e32 v14, v20, v14
  0284: v_add_nc_u32_e32 v15, 1, v17
L_0288:
  0288: v_add_nc_u32_e32 v17, s54, v15
  028c: s_mov_b64 s[28:29], exec
  0290: buffer_load_format_x v17, v17, s[32:35], 0 idxen
  0298: s_waitcnt vmcnt(0)
  029c: v_cmpx_ne_u32_e32 0, v17
  02a0: s_cbranch_execz 0x9f                                 ; -> L_0520
  02a4: s_nop 0
  02a8: s_lshl_b32 s46, s54, 5
  02ac: s_mov_b64 s[30:31], exec
  02b0: s_mov_b64 s[40:41], exec
  02b4: s_branch 2                                           ; -> L_02c0
L_02b8:
  02b8: s_and_b64 exec, s[0:1], s[40:41]
  02bc: v_mov_b32_e32 v17, v18
L_02c0:
  02c0: v_ffbl_b32_e32 v18, v17
  02c4: v_add_nc_u32_e32 v20, s46, v18
  02c8: v_lshlrev_b32_e64 v19, v18, 1
  02d0: v_cmp_ne_u32_e32 vcc, v11, v20
  02d4: v_cmp_ne_u32_e64 s[4:5], v9, v20
  02dc: v_cmp_ne_u32_e64 s[0:1], v7, v20
  02e4: v_cmp_ne_u32_e64 s[2:3], v4, v20
  02ec: v_xor_b32_e32 v18, v19, v17
  02f0: s_and_b64 s[4:5], vcc, s[4:5]
  02f4: v_cmp_ne_u32_e32 vcc, v5, v20
  02f8: s_and_b64 s[4:5], s[4:5], s[0:1]
  02fc: v_cmp_gt_u32_e64 s[0:1], 0x100, v20
  0308: s_and_b64 s[2:3], s[4:5], s[2:3]
  030c: s_and_b64 s[2:3], vcc, s[2:3]
  0310: s_and_b64 s[0:1], s[0:1], s[2:3]
  0314: s_and_saveexec_b64 s[42:43], s[0:1]
  0318: s_cbranch_execz 0x79                                 ; -> L_0500
  031c: s_nop 0
  0320: buffer_load_dwordx4 v[27:30], v20, s[36:39], 0 idxen
  0328: buffer_load_dwordx4 v[21:24], v20, s[36:39], 0 idxen offset:16
  0330: s_mov_b64 s[0:1], exec
  0334: s_waitcnt vmcnt(1)
  0338: v_sub_f32_e32 v28, v28, v13
  033c: s_waitcnt vmcnt(0)
  0340: v_and_b32_e32 v21, 0x1ff, v21
  0348: v_sub_f32_e32 v26, v29, v14
  034c: v_sub_f32_e32 v27, v27, v12
  0350: v_mul_legacy_f32_e32 v29, v28, v28
  0354: buffer_load_dword v21, v21, s[24:27], 0 idxen offset:12
  035c: v_fmac_f32_e32 v29, v27, v27
  0360: v_fmac_f32_e32 v29, v26, v26
  0364: v_max_f32_e32 v25, 0x3c23d70a, v29                   ; 0x3c23d70a=0.01f
  036c: v_fma_mix_f32 v30, v29, v30, 0 op_sel_hi:[0,1,0]
  0374: v_rcp_f32_e32 v25, v25
  0378: v_sub_f32_e64 v30, 1.0, v30 clamp
  0380: v_mul_legacy_f32_e32 v25, v30, v25
  0384: v_and_b32_e32 v30, -2.0, v23
  0388: v_cmpx_eq_u32_e32 2.0, v30
  038c: s_cbranch_execz 38                                   ; -> L_0428
  0390: v_fma_mix_f32 v30, v22, v22, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  0398: v_rsq_f32_e32 v29, v29
  039c: v_fma_mix_f32 v30, v22, v22, v30 op_sel_hi:[1,1,0]
  03a4: v_fma_mix_f32 v30, v23, v23, v30 op_sel_hi:[1,1,0]
  03ac: v_mul_legacy_f32_e32 v28, v28, v29
  03b0: v_mul_legacy_f32_e32 v27, v27, v29
  03b4: v_mul_legacy_f32_e32 v26, v26, v29
  03b8: v_rsq_f32_e32 v30, v30
  03bc: v_fma_mix_f32 v31, v30, v22, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  03c4: v_fma_mix_f32 v22, v30, v22, 0 op_sel_hi:[0,1,0]
  03cc: v_fma_mix_f32 v23, v30, v23, 0 op_sel_hi:[0,1,0]
  03d4: v_mul_legacy_f32_e32 v28, v28, v31
  03d8: v_fma_f32 v22, -v27, v22, -v28
  03e0: v_fmac_f32_e64 v22, -v26, v23
  03e8: v_fma_mix_f32 v22, v22, v24, v24 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  03f0: v_mul_legacy_f32_e32 v23, v22, v22
  03f4: v_fma_f32 v24, -v22, v22, 0x40400000                 ; 0x40400000=3f
  0400: v_fma_f32 v26, v22, -v22, v22
  0408: v_mul_legacy_f32_e32 v23, v23, v23
  040c: v_fmac_f32_e64 v24, -v22, v22
  0414: v_fmac_f32_e32 v26, v23, v24
  0418: v_fma_f32 v22, v26, v22, 0x3c23d70a                  ; 0x3c23d70a=0.01f
  0424: v_mul_legacy_f32_e32 v25, v22, v25
L_0428:
  0428: s_mov_b64 exec, s[0:1]
  042c: v_cmp_lt_f32_e64 s[2:3], v10, v8
  0434: s_waitcnt vmcnt(0)
  0438: v_mul_legacy_f32_e32 v23, v25, v21
  043c: s_mov_b64 s[44:45], exec
  0440: v_cndmask_b32_e64 v24, v8, v10, s[2:3]
  0448: v_cmp_gt_f32_e64 s[0:1], v23, v16
  0450: v_max_f32_e32 v22, v23, v16
  0454: v_min_f32_e32 v16, v23, v16
  0458: v_min_f32_e32 v25, v3, v24
  045c: v_cndmask_b32_e64 v21, v5, v20, s[0:1]
  0464: v_cmp_lt_f32_e64 s[4:5], v3, v24
  046c: v_min_f32_e32 v23, v6, v25
  0470: v_cmp_lt_f32_e32 vcc, v6, v25
  0474: v_cmpx_gt_f32_e32 v16, v23
  0478: s_cbranch_execz 29                                   ; -> L_04f0
  047c: s_nop 0
  0480: v_cndmask_b32_e64 v23, 0, 1, s[2:3]
  0488: v_cndmask_b32_e64 v5, v20, v5, s[0:1]
  0490: v_cndmask_b32_e32 v6, v6, v16, vcc
  0494: v_cndmask_b32_e64 v23, v23, 2, s[4:5]
  049c: v_cndmask_b32_e32 v4, v4, v5, vcc
  04a0: v_cndmask_b32_e64 v23, v23, 3, vcc
  04a8: v_cmp_eq_u32_e64 s[2:3], 0, v23
  04b0: v_cmp_eq_u32_e64 s[4:5], 1, v23
  04b8: v_cmp_eq_u32_e64 s[6:7], 2, v23
  04c0: v_cndmask_b32_e64 v8, v8, v16, s[2:3]
  04c8: v_cndmask_b32_e64 v10, v10, v16, s[4:5]
  04d0: v_cndmask_b32_e64 v3, v3, v16, s[6:7]
  04d8: v_cndmask_b32_e64 v11, v11, v5, s[2:3]
  04e0: v_cndmask_b32_e64 v9, v9, v5, s[4:5]
  04e8: v_cndmask_b32_e64 v7, v7, v5, s[6:7]
L_04f0:
  04f0: s_mov_b64 exec, s[44:45]
  04f4: v_mov_b32_e32 v16, v22
  04f8: v_mov_b32_e32 v5, v21
  04fc: s_nop 0
L_0500:
  0500: s_mov_b64 exec, s[42:43]
  0504: s_mov_b64 s[0:1], exec
  0508: v_cmpx_eq_u32_e32 v17, v19
  050c: s_nop 0
  0510: s_andn2_b64 s[40:41], s[40:41], exec
  0514: s_cbranch_scc1 -152                                  ; -> L_02b8
  0518: s_mov_b64 exec, s[30:31]
  051c: s_nop 0
L_0520:
  0520: s_mov_b64 exec, s[28:29]
  0524: s_add_i32 s46, s54, 1
  0528: s_mov_b64 s[28:29], exec
  052c: v_add_nc_u32_e32 v17, s46, v15
  0530: buffer_load_format_x v17, v17, s[32:35], 0 idxen
  0538: s_waitcnt vmcnt(0)
  053c: v_cmpx_ne_u32_e32 0, v17
  0540: s_cbranch_execz 0x9d                                 ; -> L_07b8
  0544: s_nop 0
  0548: s_lshl_b32 s47, s46, 5
  054c: s_mov_b64 s[30:31], exec
  0550: s_mov_b64 s[40:41], exec
  0554: s_branch 2                                           ; -> L_0560
L_0558:
  0558: s_and_b64 exec, s[0:1], s[40:41]
  055c: v_mov_b32_e32 v17, v18
L_0560:
  0560: v_ffbl_b32_e32 v18, v17
  0564: v_add_nc_u32_e32 v20, s47, v18
  0568: v_lshlrev_b32_e64 v19, v18, 1
  0570: v_cmp_eq_u32_e32 vcc, v11, v20
  0574: v_cmp_eq_u32_e64 s[4:5], v9, v20
  057c: v_cmp_eq_u32_e64 s[0:1], v7, v20
  0584: v_cmp_eq_u32_e64 s[2:3], v4, v20
  058c: v_xor_b32_e32 v18, v19, v17
  0590: s_or_b64 s[4:5], vcc, s[4:5]
  0594: v_cmp_eq_u32_e32 vcc, v5, v20
  0598: s_or_b64 s[4:5], s[4:5], s[0:1]
  059c: v_cmp_lt_u32_e64 s[0:1], 0xff, v20
  05a8: s_or_b64 s[2:3], s[4:5], s[2:3]
  05ac: s_or_b64 s[2:3], vcc, s[2:3]
  05b0: s_or_b64 s[0:1], s[0:1], s[2:3]
  05b4: s_xor_b64 s[0:1], s[0:1], -1
  05b8: s_and_saveexec_b64 s[42:43], s[0:1]
  05bc: s_cbranch_execz 0x78                                 ; -> L_07a0
  05c0: buffer_load_dwordx4 v[27:30], v20, s[36:39], 0 idxen
  05c8: buffer_load_dwordx4 v[21:24], v20, s[36:39], 0 idxen offset:16
  05d0: s_mov_b64 s[0:1], exec
  05d4: s_waitcnt vmcnt(1)
  05d8: v_sub_f32_e32 v28, v28, v13
  05dc: s_waitcnt vmcnt(0)
  05e0: v_and_b32_e32 v21, 0x1ff, v21
  05e8: v_sub_f32_e32 v26, v29, v14
  05ec: v_sub_f32_e32 v27, v27, v12
  05f0: v_mul_legacy_f32_e32 v29, v28, v28
  05f4: buffer_load_dword v21, v21, s[24:27], 0 idxen offset:12
  05fc: v_fmac_f32_e32 v29, v27, v27
  0600: v_fmac_f32_e32 v29, v26, v26
  0604: v_max_f32_e32 v25, 0x3c23d70a, v29                   ; 0x3c23d70a=0.01f
  060c: v_fma_mix_f32 v30, v29, v30, 0 op_sel_hi:[0,1,0]
  0614: v_rcp_f32_e32 v25, v25
  0618: v_sub_f32_e64 v30, 1.0, v30 clamp
  0620: v_mul_legacy_f32_e32 v25, v30, v25
  0624: v_and_b32_e32 v30, -2.0, v23
  0628: v_cmpx_eq_u32_e32 2.0, v30
  062c: s_cbranch_execz 38                                   ; -> L_06c8
  0630: v_fma_mix_f32 v30, v22, v22, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  0638: v_rsq_f32_e32 v29, v29
  063c: v_fma_mix_f32 v30, v22, v22, v30 op_sel_hi:[1,1,0]
  0644: v_fma_mix_f32 v30, v23, v23, v30 op_sel_hi:[1,1,0]
  064c: v_mul_legacy_f32_e32 v28, v28, v29
  0650: v_mul_legacy_f32_e32 v27, v27, v29
  0654: v_mul_legacy_f32_e32 v26, v26, v29
  0658: v_rsq_f32_e32 v30, v30
  065c: v_fma_mix_f32 v31, v30, v22, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0664: v_fma_mix_f32 v22, v30, v22, 0 op_sel_hi:[0,1,0]
  066c: v_fma_mix_f32 v23, v30, v23, 0 op_sel_hi:[0,1,0]
  0674: v_mul_legacy_f32_e32 v28, v28, v31
  0678: v_fma_f32 v22, -v27, v22, -v28
  0680: v_fmac_f32_e64 v22, -v26, v23
  0688: v_fma_mix_f32 v22, v22, v24, v24 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  0690: v_mul_legacy_f32_e32 v23, v22, v22
  0694: v_fma_f32 v24, -v22, v22, 0x40400000                 ; 0x40400000=3f
  06a0: v_fma_f32 v26, v22, -v22, v22
  06a8: v_mul_legacy_f32_e32 v23, v23, v23
  06ac: v_fmac_f32_e64 v24, -v22, v22
  06b4: v_fmac_f32_e32 v26, v23, v24
  06b8: v_fma_f32 v22, v26, v22, 0x3c23d70a                  ; 0x3c23d70a=0.01f
  06c4: v_mul_legacy_f32_e32 v25, v22, v25
L_06c8:
  06c8: s_mov_b64 exec, s[0:1]
  06cc: v_cmp_lt_f32_e64 s[2:3], v10, v8
  06d4: s_waitcnt vmcnt(0)
  06d8: v_mul_legacy_f32_e32 v23, v25, v21
  06dc: s_mov_b64 s[44:45], exec
  06e0: v_cndmask_b32_e64 v24, v8, v10, s[2:3]
  06e8: v_cmp_gt_f32_e64 s[0:1], v23, v16
  06f0: v_max_f32_e32 v22, v23, v16
  06f4: v_min_f32_e32 v16, v23, v16
  06f8: v_min_f32_e32 v25, v3, v24
  06fc: v_cndmask_b32_e64 v21, v5, v20, s[0:1]
  0704: v_cmp_lt_f32_e64 s[4:5], v3, v24
  070c: v_min_f32_e32 v23, v6, v25
  0710: v_cmp_lt_f32_e32 vcc, v6, v25
  0714: v_cmpx_gt_f32_e32 v16, v23
  0718: s_cbranch_execz 29                                   ; -> L_0790
  071c: s_nop 0
  0720: v_cndmask_b32_e64 v23, 0, 1, s[2:3]
  0728: v_cndmask_b32_e64 v5, v20, v5, s[0:1]
  0730: v_cndmask_b32_e32 v6, v6, v16, vcc
  0734: v_cndmask_b32_e64 v23, v23, 2, s[4:5]
  073c: v_cndmask_b32_e32 v4, v4, v5, vcc
  0740: v_cndmask_b32_e64 v23, v23, 3, vcc
  0748: v_cmp_eq_u32_e64 s[2:3], 0, v23
  0750: v_cmp_eq_u32_e64 s[4:5], 1, v23
  0758: v_cmp_eq_u32_e64 s[6:7], 2, v23
  0760: v_cndmask_b32_e64 v8, v8, v16, s[2:3]
  0768: v_cndmask_b32_e64 v10, v10, v16, s[4:5]
  0770: v_cndmask_b32_e64 v3, v3, v16, s[6:7]
  0778: v_cndmask_b32_e64 v11, v11, v5, s[2:3]
  0780: v_cndmask_b32_e64 v9, v9, v5, s[4:5]
  0788: v_cndmask_b32_e64 v7, v7, v5, s[6:7]
L_0790:
  0790: s_mov_b64 exec, s[44:45]
  0794: v_mov_b32_e32 v16, v22
  0798: v_mov_b32_e32 v5, v21
  079c: s_nop 0
L_07a0:
  07a0: s_mov_b64 exec, s[42:43]
  07a4: s_mov_b64 s[0:1], exec
  07a8: v_cmpx_eq_u32_e32 v17, v19
  07ac: s_nop 0
  07b0: s_andn2_b64 s[40:41], s[40:41], exec
  07b4: s_cbranch_scc1 -152                                  ; -> L_0558
L_07b8:
  07b8: s_mov_b64 exec, s[28:29]
  07bc: s_add_i32 s54, s46, 1
  07c0: s_cmp_eq_u32 s54, 12
  07c4: s_cbranch_scc0 -336                                  ; -> L_0288
  07c8: v_mov_b32_e32 v12, v9
  07cc: v_mov_b32_e32 v14, v4
  07d0: v_mov_b32_e32 v13, v7
  07d4: v_add_f32_e32 v4, v8, v10
  07d8: v_add_f32_e32 v6, v3, v6
  07dc: v_mov_b32_e32 v9, 0
  07e0: s_mov_b64 s[0:1], exec
  07e4: image_store v[11:14], v[0:2], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  07ec: v_add_f32_e32 v6, v4, v6
  07f0: v_mov_b32_e32 v10, v9
  07f4: v_mov_b32_e32 v11, v9
  07f8: v_cmpx_lt_f32_e32 0, v6
  07fc: v_rcp_f32_e32 v6, v6
  0800: v_add_f32_e32 v3, v3, v4
  0804: v_mul_legacy_f32_e32 v9, v8, v6
  0808: v_mul_legacy_f32_e32 v10, v4, v6
  080c: v_mul_legacy_f32_e32 v11, v3, v6
  0810: s_mov_b64 exec, s[0:1]
  0814: v_cvt_f32_u32_e32 v3, v5
  0818: v_mul_legacy_f32_e32 v12, 0x3b808081, v3             ; 0x3b808081=0.003921569f
  0820: image_store v[9:12], v[0:2], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  0828: s_endpgm
