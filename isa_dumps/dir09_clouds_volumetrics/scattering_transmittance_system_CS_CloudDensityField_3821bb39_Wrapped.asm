; ============================================================================
; SHADER: scattering_transmittance_system:CS_CloudDensityField_3821bb39_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x8f4 (1932B, header) | INSNS: 351 | BAD: 0 | CONST_POOL: 32B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d8 (472) reg=281 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1f0 (496) reg=296 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x220 (544) reg=280 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 11 stride=0 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 44 stride=4 dw=8
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=44 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s3, 0
  0010: s_load_dwordx4 s[36:39], s[4:5], 0xca0
  0018: s_load_dwordx8 s[12:19], s[2:3], null
  0020: v_lshl_add_u32 v2, s8, 2, v2
  0028: v_lshl_add_u32 v0, s6, 2, v0
  0030: v_lshl_add_u32 v1, s7, 2, v1
  0038: s_load_dwordx8 s[20:27], s[4:5], 0x880
  0040: s_load_dwordx8 s[72:79], s[4:5], 0x760
  0048: v_cvt_f32_u32_e32 v3, v2
  004c: v_cvt_f32_u32_e32 v5, v0
  0050: v_cvt_f32_u32_e32 v8, v1
  0054: v_add_f32_e32 v3, 0.5, v3
  0058: v_add_f32_e32 v11, 0.5, v5
  005c: v_add_f32_e32 v8, 0.5, v8
  0060: s_waitcnt lgkmcnt(0)
  0064: s_buffer_load_dwordx4 s[0:3], s[36:39], 0x8e4
  006c: s_buffer_load_dwordx2 s[6:7], s[36:39], 0xb18
  0074: s_waitcnt lgkmcnt(0)
  0078: s_mov_b32 s3, 0
  007c: v_cvt_f32_u32_e32 v4, s2
  0080: v_cvt_f32_u32_e32 v6, s0
  0084: v_cvt_f32_u32_e32 v7, s1
  0088: s_mov_b32 s0, 0
  008c: s_mov_b32 s1, 0xc00000
  0094: v_rcp_iflag_f32_e32 v4, v4
  0098: v_rcp_iflag_f32_e32 v9, v6
  009c: v_rcp_iflag_f32_e32 v10, v7
  00a0: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  00a8: v_mul_legacy_f32_e32 v23, v3, v4
  00ac: v_mul_legacy_f32_e32 v4, v11, v9
  00b0: v_mul_legacy_f32_e32 v5, v8, v10
  00b4: v_fmac_f32_e32 v4, s6, v23
  00b8: v_fmac_f32_e32 v5, s7, v23
  00bc: s_load_dwordx8 s[4:11], s[4:5], 0x7c0
  00c4: image_sample_lz v[12:15], v[4:5], s[20:27], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  00cc: image_sample_lz v8, v[4:5], s[72:79], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  00d4: s_waitcnt vmcnt(1)
  00d8: v_max_f32_e64 v22, v12, v12 clamp
  00e0: v_max_f32_e64 v13, v13, v13 clamp
  00e8: s_waitcnt vmcnt(0)
  00ec: v_max_f32_e64 v9, v8, v8 clamp
  00f4: v_max_f32_e64 v14, v14, v14 clamp
  00fc: v_max_f32_e64 v12, v15, v15 clamp
  0104: v_cmp_lt_f32_e32 vcc, 0, v22
  0108: v_cmp_lt_f32_e64 s[0:1], 0, v13
  0110: v_mov_b32_e32 v8, 0
  0114: s_or_b64 s[0:1], vcc, s[0:1]
  0118: s_and_saveexec_b64 s[40:41], s[0:1]
  011c: s_cbranch_execz 15                                   ; -> L_015c
  0120: s_movk_i32 s0, 0x92
  0124: s_mov_b32 s1, 0xc00000
  012c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  0134: s_mov_b32 s3, 0
  0138: s_waitcnt lgkmcnt(0)
  013c: image_sample_lz v8, [v22,v23], s[4:11], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0148: image_sample_lz v10, [v13,v23], s[4:11], s[0:3] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0154: s_waitcnt vmcnt(0)
  0158: v_max_f32_e32 v8, v8, v10
L_015c:
  015c: s_mov_b64 exec, s[40:41]
  0160: v_mov_b32_e32 v10, 0
  0164: s_mov_b64 s[40:41], exec
  0168: v_cmpx_lt_f32_e32 0, v14
  016c: s_cbranch_execz 10                                   ; -> L_0198
  0170: s_movk_i32 s0, 0x92
  0174: s_mov_b32 s1, 0xc00000
  017c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  0184: s_mov_b32 s3, 0
  0188: s_waitcnt lgkmcnt(0)
  018c: image_sample_lz v10, [v14,v23], s[4:11], s[0:3] dmask:0x4 dim:SQ_RSRC_IMG_2D
L_0198:
  0198: s_mov_b64 exec, s[40:41]
  019c: v_cmp_gt_f32_e64 s[0:1], 0.5, v23
  01a4: s_and_saveexec_b64 s[2:3], s[0:1]
  01a8: s_cbranch_execz 16                                   ; -> L_01ec
  01ac: v_mov_b32_e32 v11, 0
  01b0: s_mov_b64 s[44:45], exec
  01b4: v_cmpx_lt_f32_e32 0, v12
  01b8: s_cbranch_execz 10                                   ; -> L_01e4
  01bc: s_movk_i32 s40, 0x92
  01c0: s_mov_b32 s41, 0xc00000
  01c8: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  01d0: s_mov_b32 s43, 0
  01d4: s_waitcnt lgkmcnt(0)
  01d8: image_sample_lz v11, [v12,v23], s[4:11], s[40:43] dmask:0x8 dim:SQ_RSRC_IMG_2D
L_01e4:
  01e4: s_mov_b64 exec, s[44:45]
  01e8: v_mov_b32_e32 v12, 0
L_01ec:
  01ec: s_andn2_b64 exec, s[2:3], exec
  01f0: s_cbranch_execz 17                                   ; -> L_0238
  01f4: v_mov_b32_e32 v12, 0
  01f8: s_mov_b64 s[44:45], exec
  01fc: v_cmpx_lt_f32_e32 0, v9
  0200: s_cbranch_execz 10                                   ; -> L_022c
  0204: s_movk_i32 s40, 0x92
  0208: s_mov_b32 s41, 0xc00000
  0210: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0218: s_mov_b32 s43, 0
  021c: s_waitcnt lgkmcnt(0)
  0220: image_sample_lz v12, [v9,v23], s[4:11], s[40:43] dmask:0x8 dim:SQ_RSRC_IMG_2D
L_022c:
  022c: s_mov_b64 exec, s[44:45]
  0230: s_waitcnt vmcnt(0)
  0234: v_mov_b32_e32 v11, 0
L_0238:
  0238: s_mov_b64 exec, s[2:3]
  023c: s_buffer_load_dword s54, s[36:39], 0xc34
  0244: s_buffer_load_dword s55, s[36:39], 0xca4
  024c: s_buffer_load_dword s2, s[36:39], 0xbc4
  0254: s_buffer_load_dword s56, s[36:39], 0xd14
  025c: v_rcp_f32_e32 v6, v6
  0260: s_mov_b32 s57, 0
  0264: s_getpc_b64 s[40:41]
  0268: s_add_u32 s40, s40, 0x528
  0270: s_addc_u32 s41, s41, 0
  0274: v_rcp_f32_e32 v7, v7
  0278: s_branch 5                                           ; -> L_0290
  027c: s_nop 0
L_0280:
  0280: s_cmp_eq_u32 s57, 2
  0284: s_cselect_b32 s2, s55, s54
  0288: s_cmp_eq_u32 s57, 3
  028c: s_cselect_b32 s2, s56, s2
L_0290:
  0290: s_waitcnt lgkmcnt(0)
  0294: v_mov_b32_e32 v3, s2
  0298: v_cmp_ge_f32_e32 vcc, 0, v3
  029c: s_and_b64 vcc, exec, vcc
  02a0: s_cbranch_vccnz 0x12f                                ; -> L_0760
  02a4: s_nop 0
  02a8: s_cmp_eq_u32 s57, 1
  02ac: s_mov_b32 s58, 0
  02b0: s_cselect_b64 s[42:43], exec, 0
  02b4: s_cmp_eq_u32 s57, 2
  02b8: s_cselect_b64 s[44:45], exec, 0
  02bc: s_cmp_eq_u32 s57, 3
  02c0: s_cselect_b64 s[46:47], exec, 0
  02c4: s_cmp_eq_u32 s57, 0
  02c8: s_cselect_b64 s[48:49], exec, 0
  02cc: s_nop 0
L_02d0:
  02d0: s_lshl_b32 s50, s58, 1
  02d4: s_mov_b32 s36, 0
  02d8: s_ashr_i32 s51, s50, 31
  02dc: s_mov_b32 s37, 0xc00000
  02e4: s_lshl_b64 s[2:3], s[50:51], 2
  02e8: s_mov_b32 s38, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  02f0: s_add_u32 s2, s2, s40
  02f4: s_addc_u32 s3, s3, s41
  02f8: s_mov_b32 s39, 0
  02fc: s_load_dwordx2 s[2:3], s[2:3], null
  0304: s_waitcnt lgkmcnt(0)
  0308: v_cvt_f32_i32_e32 v13, s2
  030c: v_cvt_f32_i32_e32 v14, s3
  0310: v_mul_legacy_f32_e32 v13, v13, v3
  0314: v_mul_legacy_f32_e32 v14, v14, v3
  0318: v_fma_f32 v13, v13, v6, v4
  0320: v_fma_f32 v14, v14, v7, v5
  0328: image_sample_lz v[17:20], v[13:14], s[20:27], s[36:39] dmask:0xf dim:SQ_RSRC_IMG_2D
  0330: image_sample_lz v13, v[13:14], s[72:79], s[36:39] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0338: s_waitcnt vmcnt(1)
  033c: v_max_f32_e64 v22, v17, v17 clamp
  0344: v_max_f32_e64 v18, v18, v18 clamp
  034c: s_waitcnt vmcnt(0)
  0350: v_max_f32_e64 v21, v13, v13 clamp
  0358: v_max_f32_e64 v17, v19, v19 clamp
  0360: v_max_f32_e64 v16, v20, v20 clamp
  0368: v_cmp_lt_f32_e32 vcc, 0, v22
  036c: s_mov_b32 null, 0
  0370: v_cmp_lt_f32_e64 s[2:3], 0, v18
  0378: v_mov_b32_e32 v13, 0
  037c: s_or_b64 s[2:3], vcc, s[2:3]
  0380: s_and_saveexec_b64 s[2:3], s[2:3]
  0384: s_cbranch_execz 14                                   ; -> L_03c0
  0388: s_movk_i32 s60, 0x92
  038c: s_mov_b32 s61, 0xc00000
  0394: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  039c: s_mov_b32 s63, 0
  03a0: image_sample_lz v13, [v22,v23], s[4:11], s[60:63] dmask:0x1 dim:SQ_RSRC_IMG_2D
  03ac: image_sample_lz v14, [v18,v23], s[4:11], s[60:63] dmask:0x2 dim:SQ_RSRC_IMG_2D
  03b8: s_waitcnt vmcnt(0)
  03bc: v_max_f32_e32 v13, v13, v14
L_03c0:
  03c0: s_mov_b64 exec, s[2:3]
  03c4: v_mov_b32_e32 v14, 0
  03c8: s_mov_b64 s[2:3], exec
  03cc: v_cmpx_lt_f32_e32 0, v17
  03d0: s_cbranch_execz 11                                   ; -> L_0400
  03d4: s_nop 0
  03d8: s_movk_i32 s60, 0x92
  03dc: s_mov_b32 s61, 0xc00000
  03e4: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  03ec: s_mov_b32 s63, 0
  03f0: image_sample_lz v14, [v17,v23], s[4:11], s[60:63] dmask:0x4 dim:SQ_RSRC_IMG_2D
  03fc: s_nop 0
L_0400:
  0400: s_mov_b64 exec, s[2:3]
  0404: s_and_saveexec_b64 s[2:3], s[0:1]
  0408: s_cbranch_execz 17                                   ; -> L_0450
  040c: s_nop 0
  0410: v_mov_b32_e32 v15, 0
  0414: s_mov_b64 s[52:53], exec
  0418: v_cmpx_lt_f32_e32 0, v16
  041c: s_cbranch_execz 10                                   ; -> L_0448
  0420: s_movk_i32 s60, 0x92
  0424: s_mov_b32 s61, 0xc00000
  042c: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0434: s_mov_b32 s63, 0
  0438: image_sample_lz v15, [v16,v23], s[4:11], s[60:63] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0444: s_nop 0
L_0448:
  0448: s_mov_b64 exec, s[52:53]
  044c: v_mov_b32_e32 v16, 0
L_0450:
  0450: s_andn2_b64 exec, s[2:3], exec
  0454: s_cbranch_execz 18                                   ; -> L_04a0
  0458: v_mov_b32_e32 v16, 0
  045c: s_mov_b64 s[52:53], exec
  0460: v_cmpx_lt_f32_e32 0, v21
  0464: s_cbranch_execz 10                                   ; -> L_0490
  0468: s_movk_i32 s60, 0x92
  046c: s_mov_b32 s61, 0xc00000
  0474: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  047c: s_mov_b32 s63, 0
  0480: image_sample_lz v16, [v21,v23], s[4:11], s[60:63] dmask:0x8 dim:SQ_RSRC_IMG_2D
  048c: s_nop 0
L_0490:
  0490: s_mov_b64 exec, s[52:53]
  0494: s_waitcnt vmcnt(0)
  0498: v_mov_b32_e32 v15, 0
  049c: s_nop 0
L_04a0:
  04a0: s_mov_b64 exec, s[2:3]
  04a4: s_add_i32 s2, s50, 2
  04a8: s_mov_b32 s38, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  04b0: s_ashr_i32 s3, s2, 31
  04b4: s_mov_b32 s37, 0xc00000
  04bc: s_lshl_b64 s[2:3], s[2:3], 2
  04c0: s_mov_b32 s36, 0
  04c4: s_add_u32 s2, s2, s40
  04c8: s_addc_u32 s3, s3, s41
  04cc: s_mov_b32 s39, 0
  04d0: s_load_dwordx2 s[2:3], s[2:3], null
  04d8: s_waitcnt vmcnt(0)
  04dc: v_cndmask_b32_e64 v13, v13, v14, s[42:43]
  04e4: v_cndmask_b32_e64 v13, v13, v15, s[44:45]
  04ec: v_cndmask_b32_e64 v13, v13, v16, s[46:47]
  04f4: s_waitcnt lgkmcnt(0)
  04f8: v_cvt_f32_i32_e32 v17, s2
  04fc: v_cvt_f32_i32_e32 v18, s3
  0500: v_mul_legacy_f32_e32 v17, v17, v3
  0504: v_mul_legacy_f32_e32 v18, v18, v3
  0508: v_fma_f32 v21, v17, v6, v4
  0510: v_fma_f32 v22, v18, v7, v5
  0518: image_sample_lz v[17:20], v[21:22], s[20:27], s[36:39] dmask:0xf dim:SQ_RSRC_IMG_2D
  0520: image_sample_lz v21, v[21:22], s[72:79], s[36:39] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0528: v_cndmask_b32_e64 v22, v8, v10, s[42:43]
  0530: v_cndmask_b32_e64 v14, v22, v11, s[44:45]
  0538: v_cndmask_b32_e64 v15, v14, v12, s[46:47]
  0540: s_waitcnt vmcnt(1)
  0544: v_max_f32_e64 v22, v17, v17 clamp
  054c: v_max_f32_e64 v18, v18, v18 clamp
  0554: v_add_f32_e32 v17, v15, v13
  0558: v_mov_b32_e32 v13, 0
  055c: s_waitcnt vmcnt(0)
  0560: v_max_f32_e64 v21, v21, v21 clamp
  0568: s_mov_b32 null, 0
  056c: v_cmp_lt_f32_e64 s[2:3], 0, v22
  0574: v_cmp_lt_f32_e32 vcc, 0, v18
  0578: v_cndmask_b32_e64 v12, v12, v17, s[46:47]
  0580: v_cndmask_b32_e64 v11, v11, v17, s[44:45]
  0588: v_cndmask_b32_e64 v10, v10, v17, s[42:43]
  0590: v_cndmask_b32_e64 v8, v8, v17, s[48:49]
  0598: v_max_f32_e64 v16, v20, v20 clamp
  05a0: v_max_f32_e64 v17, v19, v19 clamp
  05a8: s_or_b64 s[2:3], s[2:3], vcc
  05ac: s_and_saveexec_b64 s[2:3], s[2:3]
  05b0: s_cbranch_execz 15                                   ; -> L_05f0
  05b4: s_nop 0
  05b8: s_movk_i32 s60, 0x92
  05bc: s_mov_b32 s61, 0xc00000
  05c4: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  05cc: s_mov_b32 s63, 0
  05d0: image_sample_lz v13, [v22,v23], s[4:11], s[60:63] dmask:0x1 dim:SQ_RSRC_IMG_2D
  05dc: image_sample_lz v14, [v18,v23], s[4:11], s[60:63] dmask:0x2 dim:SQ_RSRC_IMG_2D
  05e8: s_waitcnt vmcnt(0)
  05ec: v_max_f32_e32 v13, v13, v14
L_05f0:
  05f0: s_mov_b64 exec, s[2:3]
  05f4: v_mov_b32_e32 v14, 0
  05f8: s_add_i32 s52, s58, 1
  05fc: s_mov_b64 s[2:3], exec
  0600: v_cmpx_lt_f32_e32 0, v17
  0604: s_cbranch_execz 10                                   ; -> L_0630
  0608: s_movk_i32 s60, 0x92
  060c: s_mov_b32 s61, 0xc00000
  0614: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  061c: s_mov_b32 s63, 0
  0620: image_sample_lz v14, [v17,v23], s[4:11], s[60:63] dmask:0x4 dim:SQ_RSRC_IMG_2D
  062c: s_nop 0
L_0630:
  0630: s_mov_b64 exec, s[2:3]
  0634: s_and_saveexec_b64 s[2:3], s[0:1]
  0638: s_cbranch_execz 17                                   ; -> L_0680
  063c: s_nop 0
  0640: v_mov_b32_e32 v15, 0
  0644: s_mov_b64 s[50:51], exec
  0648: v_cmpx_lt_f32_e32 0, v16
  064c: s_cbranch_execz 10                                   ; -> L_0678
  0650: s_movk_i32 s60, 0x92
  0654: s_mov_b32 s61, 0xc00000
  065c: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0664: s_mov_b32 s63, 0
  0668: image_sample_lz v15, [v16,v23], s[4:11], s[60:63] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0674: s_nop 0
L_0678:
  0678: s_mov_b64 exec, s[50:51]
  067c: v_mov_b32_e32 v16, 0
L_0680:
  0680: s_andn2_b64 exec, s[2:3], exec
  0684: s_cbranch_execz 18                                   ; -> L_06d0
  0688: v_mov_b32_e32 v16, 0
  068c: s_mov_b64 s[50:51], exec
  0690: v_cmpx_lt_f32_e32 0, v21
  0694: s_cbranch_execz 10                                   ; -> L_06c0
  0698: s_movk_i32 s60, 0x92
  069c: s_mov_b32 s61, 0xc00000
  06a4: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  06ac: s_mov_b32 s63, 0
  06b0: image_sample_lz v16, [v21,v23], s[4:11], s[60:63] dmask:0x8 dim:SQ_RSRC_IMG_2D
  06bc: s_nop 0
L_06c0:
  06c0: s_mov_b64 exec, s[50:51]
  06c4: s_waitcnt vmcnt(0)
  06c8: v_mov_b32_e32 v15, 0
  06cc: s_nop 0
L_06d0:
  06d0: s_mov_b64 exec, s[2:3]
  06d4: s_waitcnt vmcnt(0)
  06d8: v_cndmask_b32_e64 v13, v13, v14, s[42:43]
  06e0: v_cndmask_b32_e64 v14, v8, v10, s[42:43]
  06e8: s_add_i32 s58, s52, 1
  06ec: s_cmp_eq_u32 s58, 4
  06f0: v_cndmask_b32_e64 v13, v13, v15, s[44:45]
  06f8: v_cndmask_b32_e64 v14, v14, v11, s[44:45]
  0700: v_cndmask_b32_e64 v13, v13, v16, s[46:47]
  0708: v_cndmask_b32_e64 v14, v14, v12, s[46:47]
  0710: v_add_f32_e32 v13, v14, v13
  0714: v_cndmask_b32_e64 v8, v8, v13, s[48:49]
  071c: v_cndmask_b32_e64 v10, v10, v13, s[42:43]
  0724: v_cndmask_b32_e64 v11, v11, v13, s[44:45]
  072c: v_cndmask_b32_e64 v12, v12, v13, s[46:47]
  0734: s_cbranch_scc0 -282                                  ; -> L_02d0
  0738: v_mul_legacy_f32_e32 v9, 0x3e4ccccd, v13             ; 0x3e4ccccd=0.2f
  0740: v_cndmask_b32_e64 v8, v8, v9, s[48:49]
  0748: v_cndmask_b32_e64 v10, v10, v9, s[42:43]
  0750: v_cndmask_b32_e64 v11, v11, v9, s[44:45]
  0758: v_cndmask_b32_e64 v12, v12, v9, s[46:47]
L_0760:
  0760: s_add_i32 s57, s57, 1
  0764: s_cmp_eq_u32 s57, 4
  0768: s_cbranch_scc0 -315                                  ; -> L_0280
  076c: s_waitcnt vmcnt(0)
  0770: v_mov_b32_e32 v9, v10
  0774: v_mov_b32_e32 v10, v11
  0778: v_mov_b32_e32 v11, v12
  077c: image_store v[8:11], v[0:2], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  0784: s_endpgm
  0788: s_endpgm

; === EMBEDDED CONSTANT POOL (32 bytes / 8 dwords) ===
;   +0000: 0x00000001 0x00000001 0xffffffff 0x00000001  | f32: 1.4013e-45 1.4013e-45 NaN/Inf 1.4013e-45
;   +0010: 0xffffffff 0xffffffff 0x00000001 0xffffffff  | f32: NaN/Inf NaN/Inf 1.4013e-45 NaN/Inf
