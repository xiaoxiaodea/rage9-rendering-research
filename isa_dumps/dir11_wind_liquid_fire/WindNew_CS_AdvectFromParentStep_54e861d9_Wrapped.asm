; ============================================================================
; SHADER: WindNew:CS_AdvectFromParentStep_54e861d9_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1814 (5804B, header) | INSNS: 1098 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (16 entries):
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=15 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot=16 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg= 14 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 71 stride=680 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 72 stride=144 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 73 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=151 stride=312 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=159 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=157 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=154 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=158 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=160 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 12 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 15 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 13 stride=4 dw=8
; ROOT LAYOUT (non-table + first slots):
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=86 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=138 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=87 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=20 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=159 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=157 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=151 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=154 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=158 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=160 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=12 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x038
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s72, s5
  0008: s_mov_b32 s73, 0
  000c: v_lshl_add_u32 v0, s7, 2, v0
  0014: s_load_dwordx4 s[56:59], s[72:73], null
  001c: s_load_dwordx8 s[24:31], s[72:73], 32
  0024: v_lshl_add_u32 v2, s9, 2, v2
  002c: v_lshl_add_u32 v1, s8, 2, v1
  0034: v_cvt_f32_i32_e32 v8, v0
  0038: s_load_dwordx8 s[40:47], s[72:73], 0xa0
  0040: v_mov_b32_e32 v19, 0
  0044: v_cvt_f32_i32_e32 v7, v2
  0048: v_cvt_f32_i32_e32 v6, v1
  004c: v_add_f32_e32 v15, 0.5, v8
  0050: s_mov_b32 s5, 0
  0054: v_add_f32_e32 v7, 0.5, v7
  0058: v_add_f32_e32 v6, 0.5, v6
  005c: s_waitcnt lgkmcnt(0)
  0060: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x78
  0068: s_buffer_load_dwordx8 s[32:39], s[56:59], 0x90
  0070: s_buffer_load_dwordx2 s[74:75], s[56:59], null
  0078: s_buffer_load_dwordx4 s[12:15], s[56:59], 12
  0080: s_waitcnt lgkmcnt(0)
  0084: s_buffer_load_dword s3, s[56:59], 0xb8
  008c: s_mov_b32 s35, 0
  0090: s_buffer_load_dwordx2 s[76:77], s[56:59], 0x108
  0098: s_add_i32 s10, s32, -1
  009c: s_add_i32 s11, s34, -1
  00a0: s_add_i32 s15, s33, -1
  00a4: v_cvt_f32_u32_e32 v4, s11
  00a8: v_cvt_f32_u32_e32 v3, s15
  00ac: v_cvt_f32_u32_e32 v5, s10
  00b0: s_mov_b32 s34, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  00b8: s_mov_b32 s33, 0xc00000
  00c0: v_rcp_iflag_f32_e32 v4, v4
  00c4: v_rcp_iflag_f32_e32 v3, v3
  00c8: v_rcp_iflag_f32_e32 v5, v5
  00cc: s_mov_b32 s32, 0
  00d0: v_fma_f32 v9, s38, v15, s0
  00d8: v_fma_f32 v8, s38, v6, s1
  00e0: s_and_b32 s0, 1, s75
  00e4: s_cmp_eq_u32 s0, 1
  00e8: v_fma_f32 v4, v7, v4, s14
  00f0: v_fma_f32 v3, v6, v3, s13
  00f8: v_fma_f32 v5, v15, v5, s12
  0100: s_buffer_load_dwordx16 s[8:23], s[56:59], 0xc8
  0108: v_mov_b32_e32 v15, v19
  010c: s_waitcnt lgkmcnt(0)
  0110: v_mul_legacy_f32_e32 v12, s3, v4
  0114: v_mul_legacy_f32_e32 v11, s3, v3
  0118: v_mul_legacy_f32_e32 v10, s3, v5
  011c: v_fma_f32 v3, s38, v7, s2
  0124: s_cselect_b64 s[0:1], exec, 0
  0128: s_and_b64 vcc, exec, s[0:1]
  012c: image_sample_lz v4, v[10:12], s[40:47], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_3D
  0134: v_nop
  0138: s_load_dwordx8 s[32:39], s[72:73], 96
  0140: v_mov_b32_e32 v11, v19
  0144: v_subrev_f32_e32 v5, s12, v9
  0148: v_subrev_f32_e32 v6, s13, v8
  014c: v_subrev_f32_e32 v7, s14, v3
  0150: v_mul_legacy_f32_e32 v5, s77, v5
  0154: v_mul_legacy_f32_e32 v6, s77, v6
  0158: v_mul_legacy_f32_e32 v7, s77, v7
  015c: v_floor_f32_e32 v12, v5
  0160: v_floor_f32_e32 v6, v6
  0164: v_floor_f32_e32 v5, v7
  0168: v_cvt_i32_f32_e32 v7, v12
  016c: v_cvt_i32_f32_e32 v6, v6
  0170: v_cvt_i32_f32_e32 v5, v5
  0174: s_cbranch_vccnz 0x120                                ; -> L_05f8
  0178: s_load_dwordx4 s[52:55], s[4:5], null
  0180: s_load_dwordx8 s[40:47], s[4:5], 0x1e0
  0188: s_movk_i32 s64, 0x92
  018c: s_mov_b32 s65, 0xc00000
  0194: s_brev_b32 s66, 40
  0198: s_mov_b32 s67, 0
  019c: v_mov_b32_e32 v10, 0
  01a0: v_mov_b32_e32 v11, v10
  01a4: s_waitcnt lgkmcnt(0)
  01a8: s_buffer_load_dwordx2 s[12:13], s[52:55], 0xb0
  01b0: s_buffer_load_dwordx4 s[0:3], s[52:55], 0xec
  01b8: s_buffer_load_dwordx4 s[48:51], s[52:55], 0x100
  01c0: s_buffer_load_dwordx4 s[60:63], s[52:55], 0x10c
  01c8: s_lshr_b32 s7, s41, 30
  01cc: s_lshl_b32 s14, s42, 2
  01d0: s_waitcnt lgkmcnt(0)
  01d4: s_bfe_u32 s3, s43, 0x4000c
  01dc: s_or_b32 s7, s7, s14
  01e0: s_bfe_u32 s14, s42, 0x10000e
  01e8: s_and_b32 s7, s7, 0xffff
  01f0: s_add_i32 s14, s14, 1
  01f4: s_add_i32 s7, s7, 1
  01f8: s_lshr_b32 s14, s14, s3
  01fc: s_lshr_b32 s3, s7, s3
  0200: v_cvt_f32_i32_e32 v23, s14
  0204: v_cvt_f32_i32_e32 v12, s3
  0208: s_buffer_load_dword s14, s[52:55], null
  0210: s_buffer_load_dwordx4 s[52:55], s[52:55], 0xa0
  0218: v_sub_f32_e64 v17, s13, s12
  0220: v_subrev_f32_e32 v13, s0, v9
  0224: v_subrev_f32_e32 v14, s1, v8
  0228: v_add_f32_e64 v19, s61, s61
  0230: v_add_f32_e64 v22, s60, s60
  0238: v_mul_legacy_f32_e64 v18, s60, -2.0
  0240: v_mul_legacy_f32_e32 v13, s49, v13
  0244: v_fma_f32 v20, -v14, s50, 1.0
  024c: v_mul_legacy_f32_e32 v21, v19, v22
  0250: v_fma_f32 v22, v12, v13, -0.5
  0258: image_gather4_lz v[12:15], [v13,v20], s[40:47], s[64:67] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0264: v_fma_f32 v16, v23, v20, -0.5
  026c: v_fract_f32_e32 v20, v22
  0270: s_waitcnt lgkmcnt(0)
  0274: v_mul_legacy_f32_e64 v22, s55, v3 clamp
  027c: v_fract_f32_e32 v16, v16
  0280: s_cmp_eq_u32 s14, 0
  0284: v_fma_f32 v17, v17, v22, s12
  028c: s_waitcnt vmcnt(0)
  0290: v_sub_f32_e32 v22, v13, v14
  0294: v_sub_f32_e32 v23, v12, v15
  0298: v_sub_f32_e32 v14, v14, v15
  029c: v_mul_legacy_f32_e32 v24, s62, v12
  02a0: v_sub_f32_e32 v22, v22, v23
  02a4: v_mul_legacy_f32_e32 v23, s62, v23
  02a8: v_fma_f32 v24, -s62, v14, -v24
  02b0: v_mul_legacy_f32_e32 v25, s62, v14
  02b4: v_fma_f32 v14, v14, v20, v15
  02bc: v_mul_legacy_f32_e32 v22, s62, v22
  02c0: v_fmac_f32_e32 v24, s62, v13
  02c4: v_sub_f32_e32 v13, v13, v12
  02c8: v_fmac_f32_e32 v23, v22, v20
  02cc: v_fmac_f32_e32 v25, v24, v16
  02d0: v_fmac_f32_e32 v12, v13, v20
  02d4: v_mul_legacy_f32_e32 v22, v18, v23
  02d8: v_mul_legacy_f32_e32 v19, v19, v25
  02dc: v_sub_f32_e32 v15, v12, v14
  02e0: v_mul_legacy_f32_e32 v18, v22, v22
  02e4: v_fmac_f32_e32 v14, v15, v16
  02e8: v_mul_legacy_f32_e32 v15, s52, v17
  02ec: v_fmac_f32_e32 v18, v19, v19
  02f0: v_mul_legacy_f32_e32 v16, s54, v17
  02f4: v_fma_f32 v12, s48, v14, s2
  02fc: v_fmac_f32_e32 v18, v21, v21
  0300: v_rsq_f32_e32 v20, v18
  0304: v_mul_legacy_f32_e32 v18, s53, v17
  0308: v_mul_legacy_f32_e32 v13, v19, v20
  030c: v_mul_legacy_f32_e32 v17, v22, v20
  0310: v_mul_legacy_f32_e64 v14, v20, -v21
  0318: v_mov_b32_e32 v19, v10
  031c: s_cbranch_scc1 0x84                                  ; -> L_0530
  0320: v_mov_b32_e32 v10, 0
  0324: v_sub_f32_e32 v20, v3, v12
  0328: v_sub_f32_e32 v21, v12, v3
  032c: s_mov_b32 s75, 0
  0330: s_mov_b32 s7, 0
  0334: v_mov_b32_e32 v11, v10
  0338: v_mov_b32_e32 v19, v10
  033c: s_nop 0
L_0340:
  0340: s_load_dwordx4 s[48:51], s[4:5], 0xc0
  0348: s_mul_i32 s78, s75, 0x90
  0350: s_add_i32 s46, s78, 0x80
  0358: s_add_i32 s12, s78, 24
  035c: s_waitcnt lgkmcnt(0)
  0360: s_buffer_load_dwordx4 s[0:3], s[48:51], s46
  0368: s_buffer_load_dwordx4 s[52:55], s[48:51], s78
  0370: s_buffer_load_dwordx2 s[12:13], s[48:51], s12
  0378: s_waitcnt lgkmcnt(0)
  037c: s_mov_b32 s55, 0
  0380: s_lshl_b32 s3, s3, 5
  0384: v_subrev_f32_e32 v22, s52, v9
  0388: s_load_dwordx8 s[40:47], s[6:7], s3
  0390: v_subrev_f32_e32 v23, s53, v8
  0394: v_subrev_f32_e32 v24, s54, v3
  0398: s_movk_i32 s52, 0x92
  039c: v_mul_legacy_f32_e32 v22, s12, v22
  03a0: s_mov_b32 s53, 0xc00000
  03a8: v_fma_f32 v23, -v23, s13, 1.0
  03b0: v_mul_legacy_f32_e32 v24, s1, v24
  03b4: s_mov_b32 s54, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  03bc: s_waitcnt lgkmcnt(0)
  03c0: image_sample_l v[22:24], [v22,v23,v24], s[40:47], s[52:55] dmask:0x7 dim:SQ_RSRC_IMG_2D
  03cc: v_nop
  03d0: s_add_i32 s46, s78, 64
  03d4: s_add_i32 s47, s78, 96
  03dc: s_buffer_load_dwordx4 s[64:67], s[48:51], s46
  03e4: s_add_i32 s46, s78, 80
  03ec: s_buffer_load_dwordx4 s[52:55], s[48:51], s46
  03f4: s_add_i32 s46, s78, 0x70
  03fc: s_buffer_load_dwordx4 s[60:63], s[48:51], s47
  0404: s_buffer_load_dwordx4 s[68:71], s[48:51], s46
  040c: s_add_i32 s46, s78, 36
  0410: s_add_i32 s78, s78, 52
  0414: s_buffer_load_dwordx4 s[40:43], s[48:51], s46
  041c: s_buffer_load_dwordx4 s[44:47], s[48:51], s78
  0424: s_cmp_lg_u32 s2, 1
  0428: s_waitcnt vmcnt(0), lgkmcnt(0)
  042c: v_subrev_f32_e32 v22, s64, v22
  0430: v_subrev_f32_e32 v24, s66, v24
  0434: v_subrev_f32_e32 v23, s65, v23
  0438: v_mul_legacy_f32_e64 v22, v22, s52 clamp
  0440: v_mul_legacy_f32_e64 v24, v24, s54 clamp
  0448: v_mul_legacy_f32_e64 v25, v23, s53 clamp
  0450: v_fma_f32 v23, v22, s68, s60
  0458: v_fma_f32 v24, v24, s70, s62
  0460: v_fma_f32 v22, v25, s69, s61
  0468: s_cbranch_scc1 11                                    ; -> L_0498
  046c: s_nop 0
  0470: v_mul_legacy_f32_e32 v25, v22, v22
  0474: v_fmac_f32_e32 v25, v23, v23
  0478: v_rsq_f32_e32 v26, v25
  047c: v_cmp_lt_f32_e32 vcc, 0x38d1b717, v25                ; 0x38d1b717=0.0001f
  0484: v_cndmask_b32_e32 v25, 0, v26, vcc
  0488: v_mul_legacy_f32_e32 v23, v25, v23
  048c: v_mul_legacy_f32_e32 v22, v25, v22
  0490: s_branch 13                                          ; -> L_04c8
  0494: s_nop 0
L_0498:
  0498: s_cmp_lg_u32 s2, 2
  049c: s_cbranch_scc1 10                                    ; -> L_04c8
  04a0: v_mul_legacy_f32_e32 v25, v22, v22
  04a4: v_fmac_f32_e32 v25, v23, v23
  04a8: v_fmac_f32_e32 v25, v24, v24
  04ac: v_rsq_f32_e32 v26, v25
  04b0: v_cmp_lt_f32_e32 vcc, 0x38d1b717, v25                ; 0x38d1b717=0.0001f
  04b8: v_cndmask_b32_e32 v25, 0, v26, vcc
  04bc: v_mul_legacy_f32_e32 v23, v25, v23
  04c0: v_mul_legacy_f32_e32 v22, v25, v22
  04c4: v_mul_legacy_f32_e32 v24, v25, v24
L_04c8:
  04c8: v_subrev_f32_e32 v25, s45, v20
  04cc: v_add_f32_e32 v26, s43, v21
  04d0: v_mul_legacy_f32_e32 v24, s42, v24
  04d4: s_add_i32 s75, s75, 1
  04d8: v_mul_legacy_f32_e64 v25, v25, s46 clamp
  04e0: v_mul_legacy_f32_e64 v26, v26, s44 clamp
  04e8: s_cmp_eq_u32 s75, s14
  04ec: v_cmp_gt_f32_e32 vcc, 1.0, v25
  04f0: v_mul_legacy_f32_e32 v28, s40, v26
  04f4: v_max_f32_e32 v26, v25, v26
  04f8: v_mul_legacy_f32_e32 v27, s41, v25
  04fc: v_cndmask_b32_e64 v29, 0, 1.0, vcc
  0504: v_cmp_lt_f32_e32 vcc, 0, v25
  0508: v_sub_f32_e32 v26, 1.0, v26
  050c: v_cndmask_b32_e32 v25, v28, v27, vcc
  0510: v_mul_legacy_f32_e32 v27, s0, v29
  0514: v_mul_legacy_f32_e32 v24, v24, v26
  0518: v_mul_legacy_f32_e32 v23, v25, v23
  051c: v_mul_legacy_f32_e32 v22, v25, v22
  0520: v_fmac_f32_e32 v10, v24, v27
  0524: v_fmac_f32_e32 v19, v23, v27
  0528: v_fmac_f32_e32 v11, v22, v27
  052c: s_cbranch_scc0 -124                                  ; -> L_0340
L_0530:
  0530: v_add_f32_e32 v11, v11, v18
  0534: v_add_f32_e32 v15, v19, v15
  0538: v_add_f32_e32 v19, v10, v16
  053c: s_mov_b64 s[0:1], exec
  0540: v_mul_legacy_f32_e32 v8, v17, v11
  0544: v_fmac_f32_e32 v8, v13, v15
  0548: v_fmac_f32_e32 v8, v14, v19
  054c: v_fma_f32 v9, v17, -v8, v11
  0554: v_fma_f32 v13, v13, -v8, v15
  055c: v_fma_f32 v23, v14, -v8, v19
  0564: v_mov_b32_e32 v8, 0
  0568: v_mul_legacy_f32_e32 v18, v9, v9
  056c: v_mov_b32_e32 v16, v8
  0570: v_mov_b32_e32 v17, v8
  0574: v_fmac_f32_e32 v18, v13, v13
  0578: v_fmac_f32_e32 v18, v23, v23
  057c: v_cmpx_lt_f32_e32 0x3a83126f, v18                    ; 0x3a83126f=0.001f
  0584: v_mul_legacy_f32_e32 v8, v15, v15
  0588: v_rsq_f32_e32 v16, v18
  058c: v_fmac_f32_e32 v8, v11, v11
  0590: v_fmac_f32_e32 v8, v19, v19
  0594: v_mul_legacy_f32_e32 v13, v16, v13
  0598: v_mul_legacy_f32_e32 v9, v16, v9
  059c: v_mul_legacy_f32_e32 v14, v16, v23
  05a0: v_sqrt_f32_e32 v8, v8
  05a4: v_mul_legacy_f32_e32 v17, v13, v8
  05a8: v_mul_legacy_f32_e32 v16, v9, v8
  05ac: v_mul_legacy_f32_e32 v8, v14, v8
  05b0: s_mov_b64 exec, s[0:1]
  05b4: s_load_dwordx4 s[0:3], s[4:5], null
  05bc: v_sub_f32_e32 v9, v12, v3
  05c0: v_sub_f32_e32 v12, v17, v15
  05c4: v_sub_f32_e32 v8, v8, v19
  05c8: s_waitcnt lgkmcnt(0)
  05cc: s_buffer_load_dwordx4 s[0:3], s[0:3], 0xe0
  05d4: s_waitcnt lgkmcnt(0)
  05d8: v_add_f32_e32 v9, s0, v9
  05dc: v_mul_legacy_f32_e64 v9, v9, s1 clamp
  05e4: v_mul_legacy_f32_e32 v9, s2, v9
  05e8: v_fmac_f32_e32 v15, v9, v12
  05ec: v_sub_f32_e32 v12, v16, v11
  05f0: v_fmac_f32_e32 v19, v9, v8
  05f4: v_fmac_f32_e32 v11, v9, v12
L_05f8:
  05f8: s_load_dwordx4 s[0:3], s[4:5], null
  0600: v_or_b32_e32 v21, v6, v7
  0604: s_mov_b64 s[6:7], exec
  0608: v_or_b32_e32 v12, v21, v5
  060c: s_waitcnt lgkmcnt(0)
  0610: s_buffer_load_dword s0, s[0:3], 0x118
  0618: s_waitcnt lgkmcnt(0)
  061c: v_mul_legacy_f32_e32 v8, s0, v15
  0620: v_mul_legacy_f32_e32 v9, s0, v11
  0624: v_mul_legacy_f32_e32 v10, s0, v19
  0628: v_cmpx_gt_i32_e32 0, v12
  062c: s_cbranch_execz 38                                   ; -> L_06c8
  0630: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0638: v_cvt_f32_i32_e32 v11, v6
  063c: v_cvt_f32_i32_e32 v12, v5
  0640: v_cvt_f32_i32_e32 v13, v7
  0644: s_waitcnt lgkmcnt(0)
  0648: s_buffer_load_dword s3, s[56:59], 76
  0650: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0658: v_add_f32_e32 v11, 0.5, v11
  065c: v_add_f32_e32 v12, 0.5, v12
  0660: v_add_f32_e32 v13, 0.5, v13
  0664: v_fma_f32 v11, s76, v11, s16
  066c: v_fma_f32 v12, s76, v12, s17
  0674: v_fma_f32 v13, s76, v13, s15
  067c: v_subrev_f32_e32 v13, s0, v13
  0680: v_subrev_f32_e32 v12, s2, v12
  0684: v_subrev_f32_e32 v11, s1, v11
  0688: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0690: s_mov_b32 s1, 0xc00000
  0698: s_waitcnt lgkmcnt(0)
  069c: v_mul_legacy_f32_e32 v13, s3, v13
  06a0: v_mul_legacy_f32_e32 v12, s3, v12
  06a4: v_mul_legacy_f32_e32 v11, s3, v11
  06a8: s_movk_i32 s0, 0x1b6
  06ac: s_mov_b32 s3, 0
  06b0: v_mul_legacy_f32_e32 v13, s40, v13
  06b4: v_mul_legacy_f32_e32 v15, s42, v12
  06b8: v_mul_legacy_f32_e32 v14, s41, v11
  06bc: v_mov_b32_e32 v12, 0
  06c0: image_sample_lz v[13:15], v[13:15], s[24:31], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_3D
L_06c8:
  06c8: s_andn2_b64 exec, s[6:7], exec
  06cc: s_cbranch_execz 67                                   ; -> L_07dc
  06d0: v_cmp_le_u32_e32 vcc, s18, v7
  06d4: v_cmp_le_u32_e64 s[0:1], s19, v6
  06dc: v_cmp_le_u32_e64 s[2:3], s20, v5
  06e4: s_or_b64 s[0:1], vcc, s[0:1]
  06e8: s_or_b64 s[0:1], s[0:1], s[2:3]
  06ec: s_and_saveexec_b64 s[12:13], s[0:1]
  06f0: s_cbranch_execz 39                                   ; -> L_0790
  06f4: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  06fc: v_cvt_f32_i32_e32 v11, v6
  0700: v_cvt_f32_i32_e32 v12, v5
  0704: s_waitcnt vmcnt(0)
  0708: v_cvt_f32_i32_e32 v13, v7
  070c: s_waitcnt lgkmcnt(0)
  0710: s_buffer_load_dword s3, s[56:59], 76
  0718: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0720: v_add_f32_e32 v11, 0.5, v11
  0724: v_add_f32_e32 v12, 0.5, v12
  0728: v_add_f32_e32 v13, 0.5, v13
  072c: v_fma_f32 v11, s76, v11, s16
  0734: v_fma_f32 v12, s76, v12, s17
  073c: v_fma_f32 v13, s76, v13, s15
  0744: v_subrev_f32_e32 v13, s0, v13
  0748: v_subrev_f32_e32 v12, s2, v12
  074c: v_subrev_f32_e32 v11, s1, v11
  0750: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0758: s_mov_b32 s1, 0xc00000
  0760: s_waitcnt lgkmcnt(0)
  0764: v_mul_legacy_f32_e32 v13, s3, v13
  0768: v_mul_legacy_f32_e32 v12, s3, v12
  076c: v_mul_legacy_f32_e32 v11, s3, v11
  0770: s_movk_i32 s0, 0x1b6
  0774: s_mov_b32 s3, 0
  0778: v_mul_legacy_f32_e32 v13, s40, v13
  077c: v_mul_legacy_f32_e32 v15, s42, v12
  0780: v_mul_legacy_f32_e32 v14, s41, v11
  0784: v_mov_b32_e32 v12, 0
  0788: image_sample_lz v[13:15], v[13:15], s[24:31], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_3D
L_0790:
  0790: s_andn2_b64 exec, s[12:13], exec
  0794: s_cbranch_execz 17                                   ; -> L_07dc
  0798: s_waitcnt vmcnt(0)
  079c: image_load v[13:15], [v7,v6,v5], s[32:39] dmask:0x7 dim:SQ_RSRC_IMG_3D unorm
  07a8: s_buffer_load_dword s0, s[56:59], 0x134
  07b0: v_mov_b32_e32 v12, 0
  07b4: s_waitcnt lgkmcnt(0)
  07b8: s_and_b32 s0, s0, 2.0
  07bc: s_cmp_eq_u32 s0, 0
  07c0: s_cbranch_scc1 6                                     ; -> L_07dc
  07c4: s_load_dwordx8 s[40:47], s[72:73], 64
  07cc: s_waitcnt lgkmcnt(0)
  07d0: image_load v12, [v7,v6,v5], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_07dc:
  07dc: s_mov_b64 exec, s[6:7]
  07e0: v_add_nc_u32_e32 v11, -1, v7
  07e4: s_mov_b64 s[6:7], exec
  07e8: v_or3_b32 v16, v11, v6, v5
  07f0: v_cmpx_gt_i32_e32 0, v16
  07f4: s_cbranch_execz 38                                   ; -> L_0890
  07f8: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0800: v_cvt_f32_i32_e32 v16, v6
  0804: v_cvt_f32_i32_e32 v17, v5
  0808: v_cvt_f32_i32_e32 v11, v11
  080c: s_waitcnt lgkmcnt(0)
  0810: s_buffer_load_dword s3, s[56:59], 76
  0818: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0820: v_add_f32_e32 v16, 0.5, v16
  0824: v_add_f32_e32 v17, 0.5, v17
  0828: v_add_f32_e32 v11, 0.5, v11
  082c: v_fma_f32 v16, s76, v16, s16
  0834: v_fma_f32 v17, s76, v17, s17
  083c: v_fma_f32 v11, s76, v11, s15
  0844: v_subrev_f32_e32 v11, s0, v11
  0848: v_subrev_f32_e32 v17, s2, v17
  084c: v_subrev_f32_e32 v16, s1, v16
  0850: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0858: s_mov_b32 s1, 0xc00000
  0860: s_waitcnt lgkmcnt(0)
  0864: v_mul_legacy_f32_e32 v11, s3, v11
  0868: v_mul_legacy_f32_e32 v17, s3, v17
  086c: v_mul_legacy_f32_e32 v16, s3, v16
  0870: s_movk_i32 s0, 0x1b6
  0874: s_mov_b32 s3, 0
  0878: v_mul_legacy_f32_e32 v18, s40, v11
  087c: v_mul_legacy_f32_e32 v20, s42, v17
  0880: v_mul_legacy_f32_e32 v19, s41, v16
  0884: v_mov_b32_e32 v11, 0
  0888: image_sample_lz v[16:17], v[18:20], s[24:31], s[0:3] dmask:0x6 dim:SQ_RSRC_IMG_3D
L_0890:
  0890: s_andn2_b64 exec, s[6:7], exec
  0894: s_cbranch_execz 60                                   ; -> L_0988
  0898: v_cmp_le_u32_e32 vcc, s18, v11
  089c: v_cmp_le_u32_e64 s[0:1], s19, v6
  08a4: v_cmp_le_u32_e64 s[2:3], s20, v5
  08ac: s_or_b64 s[0:1], vcc, s[0:1]
  08b0: s_or_b64 s[0:1], s[0:1], s[2:3]
  08b4: s_and_saveexec_b64 s[12:13], s[0:1]
  08b8: s_cbranch_execz 39                                   ; -> L_0958
  08bc: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  08c4: s_waitcnt vmcnt(0)
  08c8: v_cvt_f32_i32_e32 v16, v6
  08cc: v_cvt_f32_i32_e32 v17, v5
  08d0: v_cvt_f32_i32_e32 v11, v11
  08d4: s_waitcnt lgkmcnt(0)
  08d8: s_buffer_load_dword s3, s[56:59], 76
  08e0: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  08e8: v_add_f32_e32 v16, 0.5, v16
  08ec: v_add_f32_e32 v17, 0.5, v17
  08f0: v_add_f32_e32 v11, 0.5, v11
  08f4: v_fma_f32 v16, s76, v16, s16
  08fc: v_fma_f32 v17, s76, v17, s17
  0904: v_fma_f32 v11, s76, v11, s15
  090c: v_subrev_f32_e32 v11, s0, v11
  0910: v_subrev_f32_e32 v17, s2, v17
  0914: v_subrev_f32_e32 v16, s1, v16
  0918: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0920: s_mov_b32 s1, 0xc00000
  0928: s_waitcnt lgkmcnt(0)
  092c: v_mul_legacy_f32_e32 v11, s3, v11
  0930: v_mul_legacy_f32_e32 v17, s3, v17
  0934: v_mul_legacy_f32_e32 v16, s3, v16
  0938: s_movk_i32 s0, 0x1b6
  093c: s_mov_b32 s3, 0
  0940: v_mul_legacy_f32_e32 v18, s40, v11
  0944: v_mul_legacy_f32_e32 v20, s42, v17
  0948: v_mul_legacy_f32_e32 v19, s41, v16
  094c: v_mov_b32_e32 v11, 0
  0950: image_sample_lz v[16:17], v[18:20], s[24:31], s[0:3] dmask:0x6 dim:SQ_RSRC_IMG_3D
L_0958:
  0958: s_andn2_b64 exec, s[12:13], exec
  095c: s_cbranch_execz 10                                   ; -> L_0988
  0960: s_load_dwordx8 s[40:47], s[72:73], 0x80
  0968: s_waitcnt vmcnt(0)
  096c: image_load v[16:17], [v11,v6,v5], s[32:39] dmask:0x6 dim:SQ_RSRC_IMG_3D unorm
  0978: s_waitcnt lgkmcnt(0)
  097c: image_load v11, [v11,v6,v5], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_0988:
  0988: s_mov_b64 exec, s[6:7]
  098c: v_add_nc_u32_e32 v20, 1, v7
  0990: s_mov_b64 s[6:7], exec
  0994: v_or3_b32 v18, v20, v6, v5
  099c: v_cmpx_gt_i32_e32 0, v18
  09a0: s_cbranch_execz 39                                   ; -> L_0a40
  09a4: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  09ac: v_cvt_f32_i32_e32 v18, v6
  09b0: v_cvt_f32_i32_e32 v19, v5
  09b4: v_cvt_f32_i32_e32 v20, v20
  09b8: s_waitcnt lgkmcnt(0)
  09bc: s_buffer_load_dword s3, s[56:59], 76
  09c4: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  09cc: v_add_f32_e32 v18, 0.5, v18
  09d0: v_add_f32_e32 v19, 0.5, v19
  09d4: v_add_f32_e32 v20, 0.5, v20
  09d8: v_fma_f32 v18, s76, v18, s16
  09e0: v_fma_f32 v19, s76, v19, s17
  09e8: v_fma_f32 v20, s76, v20, s15
  09f0: v_subrev_f32_e32 v20, s0, v20
  09f4: v_subrev_f32_e32 v19, s2, v19
  09f8: v_subrev_f32_e32 v18, s1, v18
  09fc: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0a04: s_mov_b32 s1, 0xc00000
  0a0c: s_waitcnt lgkmcnt(0)
  0a10: v_mul_legacy_f32_e32 v20, s3, v20
  0a14: v_mul_legacy_f32_e32 v19, s3, v19
  0a18: v_mul_legacy_f32_e32 v18, s3, v18
  0a1c: s_movk_i32 s0, 0x1b6
  0a20: s_mov_b32 s3, 0
  0a24: v_mul_legacy_f32_e32 v20, s40, v20
  0a28: v_mul_legacy_f32_e32 v19, s42, v19
  0a2c: v_mul_legacy_f32_e32 v18, s41, v18
  0a30: image_sample_lz v[18:19], [v20,v18,v19], s[24:31], s[0:3] dmask:0x6 dim:SQ_RSRC_IMG_3D
  0a3c: v_mov_b32_e32 v20, 0
L_0a40:
  0a40: s_andn2_b64 exec, s[6:7], exec
  0a44: s_cbranch_execz 61                                   ; -> L_0b3c
  0a48: v_cmp_le_u32_e32 vcc, s18, v20
  0a4c: v_cmp_le_u32_e64 s[0:1], s19, v6
  0a54: v_cmp_le_u32_e64 s[2:3], s20, v5
  0a5c: s_or_b64 s[0:1], vcc, s[0:1]
  0a60: s_or_b64 s[0:1], s[0:1], s[2:3]
  0a64: s_and_saveexec_b64 s[12:13], s[0:1]
  0a68: s_cbranch_execz 40                                   ; -> L_0b0c
  0a6c: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0a74: s_waitcnt vmcnt(0)
  0a78: v_cvt_f32_i32_e32 v18, v6
  0a7c: v_cvt_f32_i32_e32 v19, v5
  0a80: v_cvt_f32_i32_e32 v20, v20
  0a84: s_waitcnt lgkmcnt(0)
  0a88: s_buffer_load_dword s3, s[56:59], 76
  0a90: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0a98: v_add_f32_e32 v18, 0.5, v18
  0a9c: v_add_f32_e32 v19, 0.5, v19
  0aa0: v_add_f32_e32 v20, 0.5, v20
  0aa4: v_fma_f32 v18, s76, v18, s16
  0aac: v_fma_f32 v19, s76, v19, s17
  0ab4: v_fma_f32 v20, s76, v20, s15
  0abc: v_subrev_f32_e32 v20, s0, v20
  0ac0: v_subrev_f32_e32 v19, s2, v19
  0ac4: v_subrev_f32_e32 v18, s1, v18
  0ac8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0ad0: s_mov_b32 s1, 0xc00000
  0ad8: s_waitcnt lgkmcnt(0)
  0adc: v_mul_legacy_f32_e32 v20, s3, v20
  0ae0: v_mul_legacy_f32_e32 v19, s3, v19
  0ae4: v_mul_legacy_f32_e32 v18, s3, v18
  0ae8: s_movk_i32 s0, 0x1b6
  0aec: s_mov_b32 s3, 0
  0af0: v_mul_legacy_f32_e32 v20, s40, v20
  0af4: v_mul_legacy_f32_e32 v19, s42, v19
  0af8: v_mul_legacy_f32_e32 v18, s41, v18
  0afc: image_sample_lz v[18:19], [v20,v18,v19], s[24:31], s[0:3] dmask:0x6 dim:SQ_RSRC_IMG_3D
  0b08: v_mov_b32_e32 v20, 0
L_0b0c:
  0b0c: s_andn2_b64 exec, s[12:13], exec
  0b10: s_cbranch_execz 10                                   ; -> L_0b3c
  0b14: s_load_dwordx8 s[40:47], s[72:73], 0x80
  0b1c: s_waitcnt vmcnt(0)
  0b20: image_load v[18:19], [v20,v6,v5], s[32:39] dmask:0x6 dim:SQ_RSRC_IMG_3D unorm
  0b2c: s_waitcnt lgkmcnt(0)
  0b30: image_load v20, [v20,v6,v5], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_0b3c:
  0b3c: s_mov_b64 exec, s[6:7]
  0b40: v_add_nc_u32_e32 v24, 1, v5
  0b44: s_mov_b64 s[6:7], exec
  0b48: v_or_b32_e32 v22, v21, v24
  0b4c: v_cmpx_gt_i32_e32 0, v22
  0b50: s_cbranch_execz 39                                   ; -> L_0bf0
  0b54: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0b5c: v_cvt_f32_i32_e32 v23, v24
  0b60: v_cvt_f32_i32_e32 v22, v6
  0b64: v_cvt_f32_i32_e32 v24, v7
  0b68: s_waitcnt lgkmcnt(0)
  0b6c: s_buffer_load_dword s3, s[56:59], 76
  0b74: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0b7c: v_add_f32_e32 v23, 0.5, v23
  0b80: v_add_f32_e32 v22, 0.5, v22
  0b84: v_add_f32_e32 v24, 0.5, v24
  0b88: v_fma_f32 v23, s76, v23, s17
  0b90: v_fma_f32 v22, s76, v22, s16
  0b98: v_fma_f32 v24, s76, v24, s15
  0ba0: v_subrev_f32_e32 v24, s0, v24
  0ba4: v_subrev_f32_e32 v23, s2, v23
  0ba8: v_subrev_f32_e32 v22, s1, v22
  0bac: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0bb4: s_mov_b32 s1, 0xc00000
  0bbc: s_waitcnt lgkmcnt(0)
  0bc0: v_mul_legacy_f32_e32 v24, s3, v24
  0bc4: v_mul_legacy_f32_e32 v23, s3, v23
  0bc8: v_mul_legacy_f32_e32 v22, s3, v22
  0bcc: s_movk_i32 s0, 0x1b6
  0bd0: s_mov_b32 s3, 0
  0bd4: v_mul_legacy_f32_e32 v24, s40, v24
  0bd8: v_mul_legacy_f32_e32 v23, s42, v23
  0bdc: v_mul_legacy_f32_e32 v22, s41, v22
  0be0: image_sample_lz v[22:23], [v24,v22,v23], s[24:31], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  0bec: v_mov_b32_e32 v24, 0
L_0bf0:
  0bf0: s_andn2_b64 exec, s[6:7], exec
  0bf4: s_cbranch_execz 61                                   ; -> L_0cec
  0bf8: v_cmp_le_u32_e32 vcc, s18, v7
  0bfc: v_cmp_le_u32_e64 s[0:1], s19, v6
  0c04: v_cmp_le_u32_e64 s[2:3], s20, v24
  0c0c: s_or_b64 s[0:1], vcc, s[0:1]
  0c10: s_or_b64 s[0:1], s[0:1], s[2:3]
  0c14: s_and_saveexec_b64 s[12:13], s[0:1]
  0c18: s_cbranch_execz 40                                   ; -> L_0cbc
  0c1c: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0c24: s_waitcnt vmcnt(0)
  0c28: v_cvt_f32_i32_e32 v23, v24
  0c2c: v_cvt_f32_i32_e32 v22, v6
  0c30: v_cvt_f32_i32_e32 v24, v7
  0c34: s_waitcnt lgkmcnt(0)
  0c38: s_buffer_load_dword s3, s[56:59], 76
  0c40: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0c48: v_add_f32_e32 v23, 0.5, v23
  0c4c: v_add_f32_e32 v22, 0.5, v22
  0c50: v_add_f32_e32 v24, 0.5, v24
  0c54: v_fma_f32 v23, s76, v23, s17
  0c5c: v_fma_f32 v22, s76, v22, s16
  0c64: v_fma_f32 v24, s76, v24, s15
  0c6c: v_subrev_f32_e32 v24, s0, v24
  0c70: v_subrev_f32_e32 v23, s2, v23
  0c74: v_subrev_f32_e32 v22, s1, v22
  0c78: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0c80: s_mov_b32 s1, 0xc00000
  0c88: s_waitcnt lgkmcnt(0)
  0c8c: v_mul_legacy_f32_e32 v24, s3, v24
  0c90: v_mul_legacy_f32_e32 v23, s3, v23
  0c94: v_mul_legacy_f32_e32 v22, s3, v22
  0c98: s_movk_i32 s0, 0x1b6
  0c9c: s_mov_b32 s3, 0
  0ca0: v_mul_legacy_f32_e32 v24, s40, v24
  0ca4: v_mul_legacy_f32_e32 v23, s42, v23
  0ca8: v_mul_legacy_f32_e32 v22, s41, v22
  0cac: image_sample_lz v[22:23], [v24,v22,v23], s[24:31], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  0cb8: v_mov_b32_e32 v24, 0
L_0cbc:
  0cbc: s_andn2_b64 exec, s[12:13], exec
  0cc0: s_cbranch_execz 10                                   ; -> L_0cec
  0cc4: s_load_dwordx8 s[40:47], s[72:73], 0x80
  0ccc: s_waitcnt vmcnt(0)
  0cd0: image_load v[22:23], [v7,v6,v24], s[32:39] dmask:0x3 dim:SQ_RSRC_IMG_3D unorm
  0cdc: s_waitcnt lgkmcnt(0)
  0ce0: image_load v24, [v7,v6,v24], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_0cec:
  0cec: s_mov_b64 exec, s[6:7]
  0cf0: v_add_nc_u32_e32 v27, -1, v5
  0cf4: s_mov_b64 s[6:7], exec
  0cf8: v_or_b32_e32 v21, v21, v27
  0cfc: v_cmpx_gt_i32_e32 0, v21
  0d00: s_cbranch_execz 39                                   ; -> L_0da0
  0d04: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0d0c: v_cvt_f32_i32_e32 v21, v6
  0d10: v_cvt_f32_i32_e32 v25, v27
  0d14: v_cvt_f32_i32_e32 v26, v7
  0d18: s_waitcnt lgkmcnt(0)
  0d1c: s_buffer_load_dword s3, s[56:59], 76
  0d24: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0d2c: v_add_f32_e32 v21, 0.5, v21
  0d30: v_add_f32_e32 v25, 0.5, v25
  0d34: v_add_f32_e32 v26, 0.5, v26
  0d38: v_fma_f32 v21, s76, v21, s16
  0d40: v_fma_f32 v25, s76, v25, s17
  0d48: v_fma_f32 v26, s76, v26, s15
  0d50: v_subrev_f32_e32 v26, s0, v26
  0d54: v_subrev_f32_e32 v25, s2, v25
  0d58: v_subrev_f32_e32 v21, s1, v21
  0d5c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0d64: s_mov_b32 s1, 0xc00000
  0d6c: s_waitcnt lgkmcnt(0)
  0d70: v_mul_legacy_f32_e32 v26, s3, v26
  0d74: v_mul_legacy_f32_e32 v25, s3, v25
  0d78: v_mul_legacy_f32_e32 v21, s3, v21
  0d7c: s_movk_i32 s0, 0x1b6
  0d80: s_mov_b32 s3, 0
  0d84: v_mul_legacy_f32_e32 v26, s40, v26
  0d88: v_mul_legacy_f32_e32 v25, s42, v25
  0d8c: v_mul_legacy_f32_e32 v21, s41, v21
  0d90: image_sample_lz v[25:26], [v26,v21,v25], s[24:31], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  0d9c: v_mov_b32_e32 v21, 0
L_0da0:
  0da0: s_andn2_b64 exec, s[6:7], exec
  0da4: s_cbranch_execz 61                                   ; -> L_0e9c
  0da8: v_cmp_le_u32_e32 vcc, s18, v7
  0dac: v_cmp_le_u32_e64 s[0:1], s19, v6
  0db4: v_cmp_le_u32_e64 s[2:3], s20, v27
  0dbc: s_or_b64 s[0:1], vcc, s[0:1]
  0dc0: s_or_b64 s[0:1], s[0:1], s[2:3]
  0dc4: s_and_saveexec_b64 s[12:13], s[0:1]
  0dc8: s_cbranch_execz 40                                   ; -> L_0e6c
  0dcc: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0dd4: v_cvt_f32_i32_e32 v21, v6
  0dd8: s_waitcnt vmcnt(0)
  0ddc: v_cvt_f32_i32_e32 v25, v27
  0de0: v_cvt_f32_i32_e32 v26, v7
  0de4: s_waitcnt lgkmcnt(0)
  0de8: s_buffer_load_dword s3, s[56:59], 76
  0df0: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0df8: v_add_f32_e32 v21, 0.5, v21
  0dfc: v_add_f32_e32 v25, 0.5, v25
  0e00: v_add_f32_e32 v26, 0.5, v26
  0e04: v_fma_f32 v21, s76, v21, s16
  0e0c: v_fma_f32 v25, s76, v25, s17
  0e14: v_fma_f32 v26, s76, v26, s15
  0e1c: v_subrev_f32_e32 v26, s0, v26
  0e20: v_subrev_f32_e32 v25, s2, v25
  0e24: v_subrev_f32_e32 v21, s1, v21
  0e28: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0e30: s_mov_b32 s1, 0xc00000
  0e38: s_waitcnt lgkmcnt(0)
  0e3c: v_mul_legacy_f32_e32 v26, s3, v26
  0e40: v_mul_legacy_f32_e32 v25, s3, v25
  0e44: v_mul_legacy_f32_e32 v21, s3, v21
  0e48: s_movk_i32 s0, 0x1b6
  0e4c: s_mov_b32 s3, 0
  0e50: v_mul_legacy_f32_e32 v26, s40, v26
  0e54: v_mul_legacy_f32_e32 v25, s42, v25
  0e58: v_mul_legacy_f32_e32 v21, s41, v21
  0e5c: image_sample_lz v[25:26], [v26,v21,v25], s[24:31], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  0e68: v_mov_b32_e32 v21, 0
L_0e6c:
  0e6c: s_andn2_b64 exec, s[12:13], exec
  0e70: s_cbranch_execz 10                                   ; -> L_0e9c
  0e74: s_load_dwordx8 s[40:47], s[72:73], 0x80
  0e7c: s_waitcnt vmcnt(0)
  0e80: image_load v[25:26], [v7,v6,v27], s[32:39] dmask:0x3 dim:SQ_RSRC_IMG_3D unorm
  0e8c: s_waitcnt lgkmcnt(0)
  0e90: image_load v21, [v7,v6,v27], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_0e9c:
  0e9c: s_mov_b64 exec, s[6:7]
  0ea0: v_add_nc_u32_e32 v29, 1, v6
  0ea4: s_mov_b64 s[6:7], exec
  0ea8: v_or3_b32 v27, v29, v7, v5
  0eb0: v_cmpx_gt_i32_e32 0, v27
  0eb4: s_cbranch_execz 39                                   ; -> L_0f54
  0eb8: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0ec0: v_cvt_f32_i32_e32 v27, v29
  0ec4: v_cvt_f32_i32_e32 v28, v5
  0ec8: v_cvt_f32_i32_e32 v29, v7
  0ecc: s_waitcnt lgkmcnt(0)
  0ed0: s_buffer_load_dword s3, s[56:59], 76
  0ed8: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0ee0: v_add_f32_e32 v27, 0.5, v27
  0ee4: v_add_f32_e32 v28, 0.5, v28
  0ee8: v_add_f32_e32 v29, 0.5, v29
  0eec: v_fma_f32 v27, s76, v27, s16
  0ef4: v_fma_f32 v28, s76, v28, s17
  0efc: v_fma_f32 v29, s76, v29, s15
  0f04: v_subrev_f32_e32 v29, s0, v29
  0f08: v_subrev_f32_e32 v28, s2, v28
  0f0c: v_subrev_f32_e32 v27, s1, v27
  0f10: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0f18: s_mov_b32 s1, 0xc00000
  0f20: s_waitcnt lgkmcnt(0)
  0f24: v_mul_legacy_f32_e32 v29, s3, v29
  0f28: v_mul_legacy_f32_e32 v28, s3, v28
  0f2c: v_mul_legacy_f32_e32 v27, s3, v27
  0f30: s_movk_i32 s0, 0x1b6
  0f34: s_mov_b32 s3, 0
  0f38: v_mul_legacy_f32_e32 v29, s40, v29
  0f3c: v_mul_legacy_f32_e32 v28, s42, v28
  0f40: v_mul_legacy_f32_e32 v27, s41, v27
  0f44: image_sample_lz v[27:28], [v29,v27,v28], s[24:31], s[0:3] dmask:0x5 dim:SQ_RSRC_IMG_3D
  0f50: v_mov_b32_e32 v29, 0
L_0f54:
  0f54: s_andn2_b64 exec, s[6:7], exec
  0f58: s_cbranch_execz 61                                   ; -> L_1050
  0f5c: v_cmp_le_u32_e32 vcc, s18, v7
  0f60: v_cmp_le_u32_e64 s[0:1], s19, v29
  0f68: v_cmp_le_u32_e64 s[2:3], s20, v5
  0f70: s_or_b64 s[0:1], vcc, s[0:1]
  0f74: s_or_b64 s[0:1], s[2:3], s[0:1]
  0f78: s_and_saveexec_b64 s[12:13], s[0:1]
  0f7c: s_cbranch_execz 40                                   ; -> L_1020
  0f80: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  0f88: s_waitcnt vmcnt(0)
  0f8c: v_cvt_f32_i32_e32 v27, v29
  0f90: v_cvt_f32_i32_e32 v28, v5
  0f94: v_cvt_f32_i32_e32 v29, v7
  0f98: s_waitcnt lgkmcnt(0)
  0f9c: s_buffer_load_dword s3, s[56:59], 76
  0fa4: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  0fac: v_add_f32_e32 v27, 0.5, v27
  0fb0: v_add_f32_e32 v28, 0.5, v28
  0fb4: v_add_f32_e32 v29, 0.5, v29
  0fb8: v_fma_f32 v27, s76, v27, s16
  0fc0: v_fma_f32 v28, s76, v28, s17
  0fc8: v_fma_f32 v29, s76, v29, s15
  0fd0: v_subrev_f32_e32 v29, s0, v29
  0fd4: v_subrev_f32_e32 v28, s2, v28
  0fd8: v_subrev_f32_e32 v27, s1, v27
  0fdc: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0fe4: s_mov_b32 s1, 0xc00000
  0fec: s_waitcnt lgkmcnt(0)
  0ff0: v_mul_legacy_f32_e32 v29, s3, v29
  0ff4: v_mul_legacy_f32_e32 v28, s3, v28
  0ff8: v_mul_legacy_f32_e32 v27, s3, v27
  0ffc: s_movk_i32 s0, 0x1b6
  1000: s_mov_b32 s3, 0
  1004: v_mul_legacy_f32_e32 v29, s40, v29
  1008: v_mul_legacy_f32_e32 v28, s42, v28
  100c: v_mul_legacy_f32_e32 v27, s41, v27
  1010: image_sample_lz v[27:28], [v29,v27,v28], s[24:31], s[0:3] dmask:0x5 dim:SQ_RSRC_IMG_3D
  101c: v_mov_b32_e32 v29, 0
L_1020:
  1020: s_andn2_b64 exec, s[12:13], exec
  1024: s_cbranch_execz 10                                   ; -> L_1050
  1028: s_load_dwordx8 s[40:47], s[72:73], 0x80
  1030: s_waitcnt vmcnt(0)
  1034: image_load v[27:28], [v7,v29,v5], s[32:39] dmask:0x5 dim:SQ_RSRC_IMG_3D unorm
  1040: s_waitcnt lgkmcnt(0)
  1044: image_load v29, [v7,v29,v5], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_1050:
  1050: s_mov_b64 exec, s[6:7]
  1054: v_add_nc_u32_e32 v32, -1, v6
  1058: s_mov_b64 s[6:7], exec
  105c: v_or3_b32 v30, v32, v7, v5
  1064: v_cmpx_gt_i32_e32 0, v30
  1068: s_cbranch_execz 39                                   ; -> L_1108
  106c: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  1074: v_cvt_f32_i32_e32 v30, v32
  1078: v_cvt_f32_i32_e32 v31, v5
  107c: v_cvt_f32_i32_e32 v32, v7
  1080: s_waitcnt lgkmcnt(0)
  1084: s_buffer_load_dword s3, s[56:59], 76
  108c: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  1094: v_add_f32_e32 v30, 0.5, v30
  1098: v_add_f32_e32 v31, 0.5, v31
  109c: v_add_f32_e32 v32, 0.5, v32
  10a0: v_fma_f32 v30, s76, v30, s16
  10a8: v_fma_f32 v31, s76, v31, s17
  10b0: v_fma_f32 v32, s76, v32, s15
  10b8: v_subrev_f32_e32 v32, s0, v32
  10bc: v_subrev_f32_e32 v31, s2, v31
  10c0: v_subrev_f32_e32 v30, s1, v30
  10c4: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  10cc: s_mov_b32 s1, 0xc00000
  10d4: s_waitcnt lgkmcnt(0)
  10d8: v_mul_legacy_f32_e32 v32, s3, v32
  10dc: v_mul_legacy_f32_e32 v31, s3, v31
  10e0: v_mul_legacy_f32_e32 v30, s3, v30
  10e4: s_movk_i32 s0, 0x1b6
  10e8: s_mov_b32 s3, 0
  10ec: v_mul_legacy_f32_e32 v32, s40, v32
  10f0: v_mul_legacy_f32_e32 v31, s42, v31
  10f4: v_mul_legacy_f32_e32 v30, s41, v30
  10f8: image_sample_lz v[30:31], [v32,v30,v31], s[24:31], s[0:3] dmask:0x5 dim:SQ_RSRC_IMG_3D
  1104: v_mov_b32_e32 v32, 0
L_1108:
  1108: s_andn2_b64 exec, s[6:7], exec
  110c: s_cbranch_execz 61                                   ; -> L_1204
  1110: v_cmp_le_u32_e32 vcc, s18, v7
  1114: v_cmp_le_u32_e64 s[0:1], s19, v32
  111c: v_cmp_le_u32_e64 s[2:3], s20, v5
  1124: s_or_b64 s[0:1], vcc, s[0:1]
  1128: s_or_b64 s[0:1], s[2:3], s[0:1]
  112c: s_and_saveexec_b64 s[12:13], s[0:1]
  1130: s_cbranch_execz 40                                   ; -> L_11d4
  1134: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  113c: s_waitcnt vmcnt(0)
  1140: v_cvt_f32_i32_e32 v30, v32
  1144: v_cvt_f32_i32_e32 v31, v5
  1148: v_cvt_f32_i32_e32 v32, v7
  114c: s_waitcnt lgkmcnt(0)
  1150: s_buffer_load_dword s3, s[56:59], 76
  1158: s_buffer_load_dwordx4 s[40:43], s[56:59], 60
  1160: v_add_f32_e32 v30, 0.5, v30
  1164: v_add_f32_e32 v31, 0.5, v31
  1168: v_add_f32_e32 v32, 0.5, v32
  116c: v_fma_f32 v30, s76, v30, s16
  1174: v_fma_f32 v31, s76, v31, s17
  117c: v_fma_f32 v32, s76, v32, s15
  1184: v_subrev_f32_e32 v32, s0, v32
  1188: v_subrev_f32_e32 v31, s2, v31
  118c: v_subrev_f32_e32 v30, s1, v30
  1190: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  1198: s_mov_b32 s1, 0xc00000
  11a0: s_waitcnt lgkmcnt(0)
  11a4: v_mul_legacy_f32_e32 v32, s3, v32
  11a8: v_mul_legacy_f32_e32 v31, s3, v31
  11ac: v_mul_legacy_f32_e32 v30, s3, v30
  11b0: s_movk_i32 s0, 0x1b6
  11b4: s_mov_b32 s3, 0
  11b8: v_mul_legacy_f32_e32 v32, s40, v32
  11bc: v_mul_legacy_f32_e32 v31, s42, v31
  11c0: v_mul_legacy_f32_e32 v30, s41, v30
  11c4: image_sample_lz v[30:31], [v32,v30,v31], s[24:31], s[0:3] dmask:0x5 dim:SQ_RSRC_IMG_3D
  11d0: v_mov_b32_e32 v32, 0
L_11d4:
  11d4: s_andn2_b64 exec, s[12:13], exec
  11d8: s_cbranch_execz 10                                   ; -> L_1204
  11dc: s_load_dwordx8 s[40:47], s[72:73], 0x80
  11e4: s_waitcnt vmcnt(0)
  11e8: image_load v[30:31], [v7,v32,v5], s[32:39] dmask:0x5 dim:SQ_RSRC_IMG_3D unorm
  11f4: s_waitcnt lgkmcnt(0)
  11f8: image_load v32, [v7,v32,v5], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_1204:
  1204: s_mov_b64 exec, s[6:7]
  1208: v_nop
  120c: s_buffer_load_dwordx8 s[40:47], s[56:59], 0x90
  1214: s_waitcnt vmcnt(0)
  1218: v_sub_f32_e32 v29, v29, v32
  121c: v_sub_f32_e32 v11, v20, v11
  1220: v_sub_f32_e32 v20, v24, v21
  1224: s_mov_b64 s[0:1], exec
  1228: s_waitcnt lgkmcnt(0)
  122c: v_mul_legacy_f32_e64 v33, s47, 0.5
  1234: v_readfirstlane_b32 s2, v33
  1238: v_mul_legacy_f32_e32 v29, s2, v29
  123c: v_mul_legacy_f32_e32 v24, s2, v11
  1240: v_mul_legacy_f32_e32 v32, s2, v20
  1244: v_mov_b32_e32 v20, 0
  1248: v_mul_legacy_f32_e32 v33, v29, v29
  124c: v_mov_b32_e32 v21, v20
  1250: v_mov_b32_e32 v11, v20
  1254: v_fmac_f32_e32 v33, v24, v24
  1258: v_fmac_f32_e32 v33, v32, v32
  125c: v_cmpx_lt_f32_e32 0x3a83126f, v33                    ; 0x3a83126f=0.001f
  1264: v_rsq_f32_e32 v20, v33
  1268: v_mul_legacy_f32_e32 v11, v20, v24
  126c: v_mul_legacy_f32_e32 v21, v20, v29
  1270: v_mul_legacy_f32_e32 v20, v20, v32
  1274: s_mov_b64 exec, s[0:1]
  1278: s_buffer_load_dwordx8 s[40:47], s[56:59], 0x90
  1280: v_sub_f32_e32 v17, v17, v19
  1284: v_sub_f32_e32 v16, v18, v16
  1288: v_sub_f32_e32 v23, v26, v23
  128c: s_load_dwordx8 s[48:55], s[72:73], 0xe0
  1294: v_cvt_f32_i32_e32 v7, v7
  1298: v_add_f32_e32 v19, v17, v22
  129c: v_sub_f32_e32 v16, v16, v27
  12a0: v_add_f32_e32 v23, v23, v28
  12a4: v_cvt_f32_i32_e32 v5, v5
  12a8: v_cvt_f32_i32_e32 v6, v6
  12ac: v_sub_f32_e32 v17, v19, v25
  12b0: v_add_f32_e32 v16, v16, v30
  12b4: v_sub_f32_e32 v23, v23, v31
  12b8: v_add_f32_e32 v7, 0.5, v7
  12bc: v_add_f32_e32 v5, 0.5, v5
  12c0: v_mul_legacy_f32_e32 v17, s2, v17
  12c4: v_mul_legacy_f32_e32 v18, s2, v16
  12c8: v_mul_legacy_f32_e32 v23, s2, v23
  12cc: v_mul_legacy_f32_e32 v13, s74, v13
  12d0: s_waitcnt lgkmcnt(0)
  12d4: v_rcp_f32_e64 v24, s46 div:2
  12dc: v_mul_legacy_f32_e32 v19, v17, v24
  12e0: v_mul_legacy_f32_e32 v16, v18, v24
  12e4: v_mul_legacy_f32_e32 v23, v23, v24
  12e8: v_mul_legacy_f32_e32 v14, s74, v14
  12ec: v_mul_legacy_f32_e32 v15, s74, v15
  12f0: v_mul_legacy_f32_e32 v18, v19, v20
  12f4: v_mul_legacy_f32_e64 v24, s77, s23
  12fc: s_movk_i32 s88, 0x92
  1300: s_mov_b32 s89, 0xc00000
  1308: s_mov_b32 s90, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1310: v_fma_f32 v17, v16, v21, -v18
  1318: v_mul_legacy_f32_e32 v18, v16, v11
  131c: s_mov_b32 s91, 0
  1320: v_mul_legacy_f32_e64 v25, s43, 0.5
  1328: v_mul_legacy_f32_e64 v26, s44, 0.5
  1330: v_mul_legacy_f32_e64 v27, s45, 0.5
  1338: v_fma_f32 v20, v23, v20, -v18
  1340: v_mul_legacy_f32_e32 v18, v23, v21
  1344: v_rcp_f32_e32 v25, v25
  1348: s_mov_b64 s[6:7], exec
  134c: v_fma_f32 v21, v19, v11, -v18
  1354: v_mul_legacy_f32_e64 v11, s8, s74
  135c: v_rcp_f32_e32 v26, v26
  1360: v_mul_legacy_f32_e32 v22, s46, v11
  1364: v_rcp_f32_e32 v27, v27
  1368: v_mul_legacy_f32_e32 v18, v22, v17
  136c: v_mul_legacy_f32_e32 v11, v22, v20
  1370: v_mul_legacy_f32_e32 v17, v22, v21
  1374: v_mul_legacy_f32_e32 v22, v19, v19
  1378: v_fmac_f32_e32 v22, v23, v23
  137c: v_add_f32_e32 v23, 0.5, v6
  1380: v_fmac_f32_e32 v22, v16, v16
  1384: v_sqrt_f32_e32 v19, v22
  1388: v_mov_b32_e32 v20, v19
  138c: v_mov_b32_e32 v21, v19
  1390: v_mov_b32_e32 v22, v19
  1394: image_store v[19:22], v[0:2], s[48:55] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  139c: v_fma_f32 v20, v23, s76, -v14
  13a4: v_mul_legacy_f32_e64 v23, s77, s22
  13ac: v_fma_f32 v19, v7, s76, -v13
  13b4: v_fma_f32 v21, v5, s76, -v15
  13bc: v_mul_legacy_f32_e64 v22, s77, s21
  13c4: v_mul_legacy_f32_e32 v6, v23, v20
  13c8: v_fma_f32 v20, v23, v20, -0.5
  13d0: v_mul_legacy_f32_e32 v7, v24, v21
  13d4: v_mul_legacy_f32_e32 v5, v22, v19
  13d8: v_fma_f32 v19, v22, v19, -0.5
  13e0: v_fma_f32 v21, v24, v21, -0.5
  13e8: v_add_f32_e64 v20, |v20|, -0.5
  13f0: v_fma_f32 v22, s45, 0.5, -0.5
  13f8: image_sample_lz v[13:16], v[5:7], s[32:39], s[88:91] dmask:0xf dim:SQ_RSRC_IMG_3D
  1400: v_add_f32_e64 v19, |v19|, -0.5
  1408: v_fmac_f32_e64 v20, s44, 0.5
  1410: v_add_f32_e64 v21, v22, |v21|
  1418: v_fmac_f32_e64 v19, s43, 0.5
  1420: v_mul_legacy_f32_e32 v20, v20, v26
  1424: v_mul_legacy_f32_e32 v21, v21, v27
  1428: v_mul_legacy_f32_e32 v19, v19, v25
  142c: v_max3_f32 v19, v19, v20, v21
  1434: v_cmpx_lt_f32_e32 0, v19
  1438: s_cbranch_execz 48                                   ; -> L_14fc
  143c: s_buffer_load_dwordx4 s[0:3], s[56:59], 36
  1444: v_cvt_f32_u32_e32 v21, s20
  1448: v_cvt_f32_u32_e32 v20, s19
  144c: v_cvt_f32_u32_e32 v22, s18
  1450: s_waitcnt lgkmcnt(0)
  1454: s_buffer_load_dword s3, s[56:59], 76
  145c: s_buffer_load_dwordx4 s[20:23], s[56:59], 60
  1464: v_mul_legacy_f32_e32 v21, s76, v21
  1468: v_mul_legacy_f32_e32 v20, s76, v20
  146c: v_mul_legacy_f32_e32 v22, s76, v22
  1470: v_fma_f32 v7, v21, v7, s17
  1478: v_fma_f32 v6, v20, v6, s16
  1480: v_fma_f32 v5, v22, v5, s15
  1488: v_subrev_f32_e32 v5, s0, v5
  148c: v_subrev_f32_e32 v7, s2, v7
  1490: v_subrev_f32_e32 v6, s1, v6
  1494: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  149c: s_mov_b32 s1, 0xc00000
  14a4: s_waitcnt lgkmcnt(0)
  14a8: v_mul_legacy_f32_e32 v5, s3, v5
  14ac: v_mul_legacy_f32_e32 v7, s3, v7
  14b0: v_mul_legacy_f32_e32 v6, s3, v6
  14b4: s_movk_i32 s0, 0x1b6
  14b8: s_mov_b32 s3, 0
  14bc: v_mul_legacy_f32_e32 v5, s20, v5
  14c0: v_mul_legacy_f32_e32 v7, s22, v7
  14c4: v_mul_legacy_f32_e32 v6, s21, v6
  14c8: image_sample_lz v[20:23], v[5:7], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_3D
  14d0: v_max_f32_e64 v5, v19, v19 clamp
  14d8: s_waitcnt vmcnt(0)
  14dc: v_sub_f32_e32 v6, v20, v13
  14e0: v_sub_f32_e32 v7, v21, v14
  14e4: v_sub_f32_e32 v22, v22, v15
  14e8: v_sub_f32_e32 v19, v23, v16
  14ec: v_fmac_f32_e32 v13, v6, v5
  14f0: v_fmac_f32_e32 v14, v7, v5
  14f4: v_fmac_f32_e32 v15, v22, v5
  14f8: v_fmac_f32_e32 v16, v19, v5
L_14fc:
  14fc: s_mov_b64 exec, s[6:7]
  1500: s_waitcnt vmcnt(0)
  1504: v_add_f32_e32 v6, v14, v11
  1508: v_mul_legacy_f32_e32 v11, s10, v4
  150c: s_load_dwordx4 s[12:15], s[4:5], null
  1514: v_add_f32_e32 v5, v13, v18
  1518: v_lshrrev_b32_e32 v13, 5, v12
  151c: s_load_dwordx8 s[0:7], s[72:73], 0xc0
  1524: v_fmac_f32_e32 v16, s74, v11
  1528: v_mul_legacy_f32_e32 v11, v9, v9
  152c: v_add_f32_e32 v7, v15, v17
  1530: v_lshrrev_b32_e32 v15, 6, v12
  1534: v_and_b32_e32 v13, 1, v13
  1538: v_bfe_u32 v14, v12, 12, 3
  1540: v_fmac_f32_e32 v11, v8, v8
  1544: s_and_b32 s8, s11, 2.0
  1548: v_and_b32_e32 v15, 1, v15
  154c: s_cmp_eq_u32 s8, 0
  1550: v_cvt_f32_ubyte0_e32 v14, v14
  1554: v_fmac_f32_e32 v11, v10, v10
  1558: v_mul_legacy_f32_e32 v14, 0x3e124925, v14            ; 0x3e124925=0.1428571f
  1560: v_sqrt_f32_e32 v4, v11
  1564: v_lshrrev_b32_e32 v11, 4, v12
  1568: s_waitcnt lgkmcnt(0)
  156c: s_buffer_load_dwordx4 s[16:19], s[12:15], 8
  1574: s_buffer_load_dwordx4 s[12:15], s[12:15], 24
  157c: v_and_b32_e32 v11, 1, v11
  1580: v_add_f32_e32 v4, -0.5, v4
  1584: v_cmp_eq_u32_e32 vcc, 1, v11
  1588: v_sub_f32_e64 v4, 1.0, v4 clamp
  1590: v_cndmask_b32_e64 v11, 0, 1.0, vcc
  1598: v_cmp_eq_u32_e32 vcc, 1, v13
  159c: v_mul_legacy_f32_e32 v4, 0xbfb8aa3b, v4              ; 0xbfb8aa3b=-1.442695f
  15a4: v_mul_legacy_f32_e32 v18, v14, v11
  15a8: v_cndmask_b32_e64 v13, 0, 1.0, vcc
  15b0: v_cmp_eq_u32_e32 vcc, 1, v15
  15b4: s_waitcnt lgkmcnt(0)
  15b8: v_fma_mix_f32 v17, s16, 1.0, -v12 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  15c0: v_subrev_f32_e32 v3, s19, v3
  15c4: v_mul_legacy_f32_e32 v4, s74, v4
  15c8: v_mul_legacy_f32_e32 v13, v14, v13
  15cc: v_cndmask_b32_e64 v15, 0, 1.0, vcc
  15d4: v_exp_f32_e64 v4, v4 clamp
  15dc: v_mul_legacy_f32_e32 v14, v14, v15
  15e0: v_rcp_f32_e32 v15, s17
  15e4: v_mul_legacy_f32_e64 v15, v17, v15 clamp
  15ec: v_sub_f32_e64 v17, s18, s19
  15f4: v_mul_legacy_f32_e32 v18, v18, v15
  15f8: v_rcp_f32_e32 v17, v17
  15fc: v_mul_legacy_f32_e32 v13, v13, v15
  1600: v_mul_legacy_f32_e32 v14, v14, v15
  1604: v_mul_legacy_f32_e64 v3, v3, v17 clamp
  160c: v_sub_f32_e64 v17, s13, s12
  1614: v_fma_f32 v3, v17, v3, s12
  161c: v_mul_legacy_f32_e32 v11, v18, v3
  1620: v_mul_legacy_f32_e32 v3, v13, v3
  1624: v_fma_f32 v13, -v14, s14, 1.0
  162c: v_fma_f32 v11, -v11, s14, 1.0
  1634: v_fma_f32 v3, -v3, s14, 1.0
  163c: v_fma_f32 v7, v13, v7, -v10
  1644: v_fma_f32 v5, v11, v5, -v8
  164c: v_fma_f32 v3, v3, v6, -v9
  1654: v_mul_legacy_f32_e64 v6, 0xbfb8aa3b, s9              ; 0xbfb8aa3b=-1.442695f
  1660: v_fmac_f32_e32 v10, v4, v7
  1664: v_fmac_f32_e32 v8, v4, v5
  1668: v_fmac_f32_e32 v9, v4, v3
  166c: v_mul_legacy_f32_e32 v6, s74, v6
  1670: v_exp_f32_e32 v6, v6
  1674: v_mul_legacy_f32_e32 v11, v6, v16
  1678: image_store v[8:11], v[0:2], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  1680: s_cbranch_scc1 9                                     ; -> L_16a8
  1684: v_nop
  1688: s_load_dwordx8 s[0:7], s[72:73], 0x100
  1690: v_mov_b32_e32 v13, v12
  1694: v_mov_b32_e32 v14, v12
  1698: v_mov_b32_e32 v15, v12
  169c: s_waitcnt lgkmcnt(0)
  16a0: image_store v[12:15], v[0:2], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
L_16a8:
  16a8: s_endpgm
