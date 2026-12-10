; ============================================================================
; SHADER: PS_DeferredTextured_05defce3_Wrapped
; STAGE:  PS | WAVE: 64 | CODE: 0xf20..0x1d3c (3612B, header) | INSNS: 594 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (17 entries):
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg= 30 stride=0 dw=4
;   sampler root=immediate_sampler slot= 4 sgpr=s0  tbl_off=0x000 (  0) reg= 31 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x190 (400) reg= 21 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1b0 (432) reg=  5 stride=28 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1b8 (440) reg= 22 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x2c8 (712) reg= 16 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x310 (784) reg=219 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x510 (1296) reg=234 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x518 (1304) reg=233 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x008 (  8) reg= 18 stride=68 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x018 ( 24) reg= 25 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x028 ( 40) reg=  0 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x030 ( 48) reg=  1 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x038 ( 56) reg=  2 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x040 ( 64) reg=  3 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s9  tbl_off=0x048 ( 72) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 2 sgpr=s10 tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
; PIXEL INPUTS (5 interpolants):
;   attr0: {'semantic': 1, 'mask': 15, 'index': 0, 'slot': 1, 'flags': 2}
;   attr1: {'semantic': 2, 'mask': 3, 'index': 1, 'slot': 2, 'flags': 2}
;   attr2: {'semantic': 3, 'mask': 3, 'index': 2, 'slot': 3, 'flags': 26}
;   attr3: {'semantic': 5, 'mask': 7, 'index': 3, 'slot': 4, 'flags': 2}
;   attr4: {'semantic': 6, 'mask': 15, 'index': 4, 'slot': 5, 'flags': 2}
; ROOT LAYOUT (non-table + first slots):
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=32 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=27 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=31 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=30 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=268 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=269 tbl_off=0x008
;   slot= 0 type=table          sgpr=s8..s8 base_reg=270 tbl_off=0x010
;   slot= 0 type=table          sgpr=s8..s8 base_reg=271 tbl_off=0x018
;   slot= 0 type=table          sgpr=s8..s8 base_reg=272 tbl_off=0x020
;   slot= 0 type=table          sgpr=s8..s8 base_reg=13 tbl_off=0x028
;   slot= 0 type=table          sgpr=s8..s8 base_reg=273 tbl_off=0x030
;   slot= 0 type=table          sgpr=s8..s8 base_reg=274 tbl_off=0x038
;   slot= 1 type=table          sgpr=s9..s9 base_reg=17 tbl_off=0x000
;   slot= 1 type=table          sgpr=s9..s9 base_reg=18 tbl_off=0x008
;   slot= 1 type=table          sgpr=s9..s9 base_reg=75 tbl_off=0x010
;   slot= 1 type=table          sgpr=s9..s9 base_reg=25 tbl_off=0x018
;   slot= 1 type=table          sgpr=s9..s9 base_reg=11 tbl_off=0x020
;   slot= 1 type=table          sgpr=s9..s9 base_reg=0 tbl_off=0x028
;   slot= 1 type=table          sgpr=s9..s9 base_reg=1 tbl_off=0x030
;   slot= 1 type=table          sgpr=s9..s9 base_reg=2 tbl_off=0x038
;   slot= 2 type=table          sgpr=s10..s10 base_reg=4 tbl_off=0x000
;   slot= 3 type=descriptor     sgpr=s11..s12 base_reg=9 tbl_off=0x000
;   slot= 4 type=constants      sgpr=s13..s13 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s14..s14 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s15..s15 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b64 s[18:19], exec
  0018: s_wqm_b64 exec, exec
  001c: s_mov_b32 s90, s9
  0020: s_mov_b32 s9, 0
  0024: s_mov_b32 s91, 0
  0028: s_load_dwordx4 s[44:47], s[8:9], 0x6e0
  0030: s_load_dwordx4 s[0:3], s[8:9], 0x6c0
  0038: s_load_dwordx4 s[4:7], s[8:9], 0xb20
  0040: s_load_dwordx4 s[60:63], s[90:91], 32
  0048: s_mov_b32 m0, s16
  004c: s_mov_b32 s88, s15
  0050: v_interp_p1_f32 v11, v0, attr0.w
  0054: v_interp_p2_f32 v11, v1, attr0.w
  0058: s_waitcnt lgkmcnt(0)
  005c: s_buffer_load_dwordx4 s[52:55], s[44:47], 0x5f0
  0064: s_buffer_load_dword s17, s[60:63], 20
  006c: s_waitcnt lgkmcnt(0)
  0070: v_cvt_f32_u32_e32 v6, s54
  0074: s_mul_i32 s11, s17, 48
  0078: v_add_f32_e32 v6, v6, v3
  007c: s_add_i32 s11, s11, 32
  0080: s_buffer_load_dword s4, s[4:7], s11
  0088: v_floor_f32_e64 v6, v6 div:2
  0090: v_fract_f32_e64 v7, |v6|
  0098: v_cmp_ge_f32_e64 vcc, v6, -v6
  00a0: v_cndmask_b32_e64 v6, -v7, v7, vcc
  00a8: v_cvt_f32_u32_e32 v7, s53
  00ac: v_add_f32_e32 v7, v7, v2
  00b0: s_waitcnt lgkmcnt(0)
  00b4: s_lshr_b32 s53, s4, 16
  00b8: s_mul_i32 s53, s53, 28
  00bc: v_floor_f32_e64 v7, v7 div:2
  00c4: s_add_i32 s4, s53, 16
  00c8: s_buffer_load_dwordx2 s[92:93], s[0:3], s4
  00d0: s_mov_b64 s[4:5], exec
  00d4: v_fract_f32_e64 v8, |v7|
  00dc: v_cmp_ge_f32_e64 vcc, v7, -v7
  00e4: v_cndmask_b32_e64 v7, -v8, v8, vcc
  00ec: v_add_f32_e32 v7, v7, v7
  00f0: v_fmac_f32_e32 v7, 4.0, v6
  00f4: s_waitcnt lgkmcnt(0)
  00f8: v_max_f32_e32 v5, s93, v11
  00fc: v_cvt_i32_f32_e32 v6, v7
  0100: v_lshlrev_b32_e32 v6, 2, v6
  0104: v_and_b32_e32 v6, 28, v6
  0108: v_bfe_u32 v6, 0x1342, v6, 4
  0114: v_cvt_f32_ubyte0_e32 v6, v6
  0118: v_mul_legacy_f32_e32 v6, 0x3e4ccccd, v6              ; 0x3e4ccccd=0.2f
  0120: v_cmpx_gt_f32_e32 v6, v5
  0124: s_andn2_b64 s[18:19], s[18:19], exec
  0128: s_cbranch_scc0 0x337                                 ; -> L_0e08
  012c: s_wqm_b64 s[6:7], s[18:19]
  0130: s_and_b64 exec, s[4:5], s[6:7]
  0134: s_load_dwordx4 s[56:59], s[90:91], 96
  013c: s_mov_b32 s11, 0
  0140: s_load_dwordx8 s[28:35], s[90:91], 0xe0
  0148: s_load_dwordx4 s[64:67], s[8:9], 0x640
  0150: s_load_dwordx8 s[20:27], s[8:9], 0xc40
  0158: s_load_dwordx4 s[4:7], s[90:91], 0x120
  0160: s_load_dwordx4 s[48:51], s[10:11], null
  0168: s_mov_b32 m0, s16
  016c: v_add_f32_e32 v5, v2, v2
  0170: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 3
  0178: v_interp_p1ll_f16 v11, v0, attr2.w
  0180: v_interp_p1ll_f16 v7, v0, attr2.z
  0188: v_interp_p1ll_f16 v8, v0, attr2.z high
  0190: v_interp_p1ll_f16 v19, v0, attr2.y
  0198: v_interp_p1ll_f16 v12, v0, attr2.x high
  01a0: v_interp_p1ll_f16 v15, v0, attr2.x
  01a8: v_interp_p2_f16 v10, v1, attr2.z, v7
  01b0: v_add_f32_e32 v6, v3, v3
  01b4: v_interp_p2_f16 v14, v1, attr2.y, v19
  01bc: v_interp_p2_f16 v7, v1, attr2.x, v12 high
  01c4: v_interp_p2_f16 v11, v1, attr2.w, v11
  01cc: s_waitcnt lgkmcnt(0)
  01d0: s_buffer_load_dwordx4 s[12:15], s[56:59], 16
  01d8: s_buffer_load_dwordx4 s[36:39], s[56:59], 28
  01e0: s_buffer_load_dwordx4 s[40:43], s[56:59], 40
  01e8: s_buffer_load_dwordx4 s[56:59], s[56:59], 68
  01f0: v_interp_p2_f16 v13, v1, attr2.z, v8 high
  01f8: v_interp_p2_f16 v12, v1, attr2.x, v15
  0200: s_buffer_load_dwordx2 s[54:55], s[64:67], 0x214
  0208: v_fma_mix_f32 v8, v7, v11, 0 op_sel_hi:[1,1,0]
  0210: v_interp_p1ll_f16 v19, v0, attr2.w high
  0218: v_fma_mix_f32 v18, v14, v10, 0 op_sel_hi:[1,1,0]
  0220: v_fma_mix_f32 v16, v12, v13, 0 op_sel_hi:[1,1,0]
  0228: s_mov_b32 s89, 0
  022c: s_buffer_load_dwordx4 s[68:71], s[0:3], s53
  0234: v_interp_p2_f16 v9, v1, attr2.w, v19 high
  023c: v_fma_mix_f32 v15, v12, v11, -v18 op_sel_hi:[1,1,0]
  0244: v_fma_mix_f32 v8, v14, v13, -v8 op_sel_hi:[1,1,0]
  024c: v_fma_mix_f32 v16, v7, v10, -v16 op_sel_hi:[1,1,0]
  0254: s_load_dwordx4 s[76:79], s[88:89], 0x520
  025c: s_load_dwordx4 s[80:83], s[88:89], 0x430
  0264: s_load_dwordx4 s[84:87], s[88:89], 0x4b0
  026c: v_interp_p1_f32 v18, v0, attr3.x
  0270: v_interp_p1_f32 v24, v0, attr3.z
  0274: v_fma_mix_f32 v20, v8, v9, 0 op_sel_hi:[0,1,0]
  027c: s_waitcnt lgkmcnt(0)
  0280: v_fma_f32 v6, -v6, s59, 1.0
  0288: v_fma_f32 v23, v5, s58, -1.0
  0290: s_buffer_load_dwordx2 s[58:59], s[48:51], 0x84
  0298: s_buffer_load_dwordx4 s[72:75], s[4:7], 0xc0
  02a0: v_fma_mix_f32 v21, v15, v9, 0 op_sel_hi:[0,1,0]
  02a8: v_fma_f32 v5, v6, s13, s14
  02b0: v_fma_f32 v17, v6, s37, s38
  02b8: v_fma_f32 v6, v6, s41, s42
  02c0: v_fma_mix_f32 v22, v16, v9, 0 op_sel_hi:[0,1,0]
  02c8: v_interp_p1_f32 v9, v0, attr3.y
  02cc: v_interp_p2_f32 v18, v1, attr3.x
  02d0: v_fmac_f32_e32 v17, s36, v23
  02d4: v_interp_p1_f32 v19, v0, attr1.x
  02d8: v_fmac_f32_e32 v5, s12, v23
  02dc: v_fmac_f32_e32 v6, s40, v23
  02e0: v_interp_p1_f32 v23, v0, attr1.y
  02e4: v_interp_p2_f32 v9, v1, attr3.y
  02e8: v_interp_p2_f32 v24, v1, attr3.z
  02ec: v_mul_legacy_f32_e32 v15, v5, v4
  02f0: v_mul_legacy_f32_e32 v16, v6, v4
  02f4: v_interp_p2_f32 v19, v1, attr1.x
  02f8: v_interp_p2_f32 v23, v1, attr1.y
  02fc: v_mul_legacy_f32_e32 v17, v17, v4
  0300: s_waitcnt lgkmcnt(0)
  0304: v_subrev_f32_e32 v5, s73, v9
  0308: v_subrev_f32_e32 v6, s74, v24
  030c: v_subrev_f32_e32 v18, s72, v18
  0310: v_cvt_f32_f16_e32 v25, v10
  0314: v_cvt_f32_f16_e32 v24, v11
  0318: v_cvt_f32_f16_e32 v9, v12
  031c: v_cvt_f32_f16_e32 v8, v14
  0320: s_and_b32 s0, s54, 1
  0324: s_cmp_eq_u32 s0, 0
  0328: s_cbranch_scc0 23                                    ; -> L_0388
  032c: s_buffer_load_dwordx4 s[12:15], s[64:67], 0xa0
  0334: s_buffer_load_dwordx4 s[36:39], s[64:67], 0x94
  033c: s_load_dwordx8 s[0:7], s[8:9], 0x1460
  0344: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  034c: s_mov_b32 s9, 0xc00000
  0354: s_movk_i32 s8, 0x30b6
  0358: s_brev_b32 s11, 1
  035c: s_waitcnt lgkmcnt(0)
  0360: v_fma_f32 v18, s36, v18, s12
  0368: v_fma_f32 v6, s38, v6, s14 clamp
  0370: v_fma_f32 v5, s37, v5, s13
  0378: image_sample_c_lz v18, [v6,v18,v5], s[0:7], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0384: s_branch 62                                          ; -> L_0480
L_0388:
  0388: s_load_dwordx8 s[0:7], s[8:9], 0x1440
  0390: s_buffer_load_dwordx4 s[8:11], s[64:67], 0xac
  0398: s_buffer_load_dwordx4 s[36:39], s[64:67], 0xb8
  03a0: s_movk_i32 s12, 0xb6
  03a4: s_mov_b32 s13, 0xc00000
  03ac: s_mov_b32 s14, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  03b4: s_brev_b32 s15, 1
  03b8: s_buffer_load_dwordx2 s[40:41], s[64:67], 0x1d4
  03c0: s_waitcnt lgkmcnt(0)
  03c4: s_buffer_load_dword s11, s[64:67], 0x1f8
  03cc: v_fma_f32 v18, s8, v18, s36
  03d4: v_fma_f32 v5, s9, v5, s37
  03dc: v_fma_f32 v6, s10, v6, s38 clamp
  03e4: v_fma_mix_f32 v26, s41, 1.0, -s41 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  03ec: image_sample v5, [v18,v5], s[0:7], s[12:15] dmask:0x1 dim:SQ_RSRC_IMG_2D
  03f8: s_waitcnt lgkmcnt(0)
  03fc: v_fma_mix_f32 v18, s40, 1.0, -s11 op_sel_hi:[1,0,1]
  0404: v_rcp_f32_e32 v26, v26
  0408: v_rcp_f32_e32 v18, v18
  040c: v_and_b32_e32 v27, 0x7fffffff, v26
  0414: v_cmp_class_f32_e64 vcc, v26, 0x204
  0420: v_and_b32_e32 v28, 0x7fffffff, v18
  0428: v_cndmask_b32_e32 v26, v26, v27, vcc
  042c: v_cmp_class_f32_e64 s[0:1], v18, 0x204
  0438: v_cndmask_b32_e64 v18, v18, v28, s[0:1]
  0440: s_waitcnt vmcnt(0)
  0444: v_sub_f32_e32 v5, v6, v5
  0448: v_fma_mix_f32 v5, v5, 1.0, -s41 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0450: v_mul_legacy_f32_e64 v5, v26, v5 clamp
  0458: v_mul_legacy_f32_e32 v5, 0xbfb8aa3b, v5              ; 0xbfb8aa3b=-1.442695f
  0460: v_fma_mix_f32 v5, v5, s40, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0468: v_exp_f32_e32 v5, v5
  046c: v_fma_mix_f32 v5, v5, 1.0, -s11 op_sel_hi:[0,0,1]
  0474: v_mul_legacy_f32_e64 v18, v18, v5 clamp
  047c: s_nop 0
L_0480:
  0480: s_load_dwordx8 s[36:43], s[90:91], 0xc0
  0488: v_fma_mix_f32 v26, v13, v13, 0 op_sel_hi:[1,1,0]
  0490: s_load_dwordx8 s[8:15], s[90:91], 0x100
  0498: s_load_dwordx8 s[0:7], s[90:91], 0xa0
  04a0: v_mul_legacy_f32_e32 v28, v21, v21
  04a4: v_fma_mix_f32 v27, v7, v7, 0 op_sel_hi:[1,1,0]
  04ac: v_fmac_f32_e32 v26, v25, v25
  04b0: v_cmp_lg_f32_e64 vcc, s92, 1.0
  04b8: image_sample v[5:6], [v19,v23], s[28:35], s[80:83] dmask:0x3 dim:SQ_RSRC_IMG_2D
  04c4: v_fmac_f32_e32 v28, v20, v20
  04c8: v_fmac_f32_e32 v27, v9, v9
  04cc: v_fmac_f32_e32 v26, v24, v24
  04d0: s_buffer_load_dwordx2 s[32:33], s[48:51], 16
  04d8: s_buffer_load_dwordx4 s[28:31], s[48:51], 0x90
  04e0: v_fmac_f32_e32 v28, v22, v22
  04e4: v_fmac_f32_e32 v27, v8, v8
  04e8: v_rsq_f32_e32 v26, v26
  04ec: s_waitcnt lgkmcnt(0)
  04f0: image_sample v[24:25], [v19,v23], s[36:43], s[84:87] dmask:0x3 dim:SQ_RSRC_IMG_2D
  04fc: v_rsq_f32_e32 v28, v28
  0500: v_rsq_f32_e32 v27, v27
  0504: v_fma_mix_f32 v13, v26, v13, 0 op_sel_hi:[0,1,0]
  050c: v_fma_mix_f32 v10, v26, v10, 0 op_sel_hi:[0,1,0]
  0514: v_fma_mix_f32 v11, v26, v11, 0 op_sel_hi:[0,1,0]
  051c: v_mul_legacy_f32_e32 v21, v28, v21
  0520: v_mul_legacy_f32_e32 v20, v28, v20
  0524: v_mul_legacy_f32_e32 v22, v28, v22
  0528: v_cmp_lt_f32_e64 s[34:35], 0x3d25aee6, s28           ; 0x3d25aee6=0.04045f
  0534: v_fma_mix_f32 v26, v27, v7, 0 op_sel_hi:[0,1,0]
  053c: v_fma_mix_f32 v12, v27, v12, 0 op_sel_hi:[0,1,0]
  0544: v_fma_mix_f32 v27, v27, v14, 0 op_sel_hi:[0,1,0]
  054c: s_waitcnt vmcnt(0)
  0550: v_fma_f32 v25, v25, 2.0, -1.0
  0558: v_fma_f32 v24, v24, 2.0, -1.0
  0560: v_fma_f32 v28, -v25, v25, 1.0
  0568: v_fmac_f32_e64 v28, -v24, v24
  0570: v_max_f32_e32 v28, 0x38d1b717, v28                   ; 0x38d1b717=0.0001f
  0578: v_sqrt_f32_e32 v28, v28
  057c: v_mul_legacy_f32_e32 v29, v26, v28
  0580: v_mul_legacy_f32_e32 v26, s92, v25
  0584: v_mul_legacy_f32_e32 v12, v12, v28
  0588: v_mul_legacy_f32_e32 v28, v27, v28
  058c: v_cndmask_b32_e32 v26, v25, v26, vcc
  0590: v_mul_legacy_f32_e32 v25, s92, v24
  0594: v_fmac_f32_e32 v29, v21, v26
  0598: v_cndmask_b32_e32 v27, v24, v25, vcc
  059c: image_sample v[24:25], [v19,v23], s[8:15], s[80:83] dmask:0xc dim:SQ_RSRC_IMG_2D
  05a8: v_fmac_f32_e32 v12, v20, v26
  05ac: image_sample v[19:21], [v19,v23], s[0:7], s[76:79] dmask:0x7 dim:SQ_RSRC_IMG_2D
  05b8: v_fmac_f32_e32 v28, v22, v26
  05bc: v_fmac_f32_e32 v29, v13, v27
  05c0: s_and_b64 vcc, exec, s[34:35]
  05c4: v_fmac_f32_e32 v12, v10, v27
  05c8: v_fmac_f32_e32 v28, v11, v27
  05cc: v_mul_legacy_f32_e32 v10, v29, v29
  05d0: v_fmac_f32_e32 v10, v12, v12
  05d4: v_fmac_f32_e32 v10, v28, v28
  05d8: s_waitcnt vmcnt(1)
  05dc: v_sub_f32_e32 v13, 1.0, v25
  05e0: v_rsq_f32_e32 v25, v10
  05e4: v_fma_f32 v22, -v13, s58, 0.5 clamp mul:2
  05ec: v_fma_f32 v26, -v13, s58, 1.0
  05f4: v_sub_f32_e64 v10, v13, s58 clamp
  05fc: v_fma_f32 v11, v22, -2.0, 0x40400000                 ; 0x40400000=3f
  0608: v_mul_legacy_f32_e32 v22, v22, v22
  060c: v_add_f32_e64 v23, v26, v26 clamp
  0614: v_add_f32_e64 v13, s33, v10 clamp
  061c: v_mul_legacy_f32_e32 v10, v29, v25
  0620: v_mul_legacy_f32_e32 v11, v22, v11
  0624: v_fma_f32 v22, v23, -2.0, 0x40400000                 ; 0x40400000=3f
  0630: v_mul_legacy_f32_e32 v23, v23, v23
  0634: v_mul_legacy_f32_e32 v27, s59, v11
  0638: v_mul_legacy_f32_e32 v11, v12, v25
  063c: v_fma_f32 v23, v23, v22, -v26
  0644: v_mul_legacy_f32_e32 v12, v28, v25
  0648: v_fmac_f32_e32 v26, s59, v23
  064c: s_cbranch_vccz 10                                    ; -> L_0678
  0650: v_add_f32_e64 v22, 0x3d6147ae, s28                   ; 0x3d6147ae=0.055f
  065c: v_mul_legacy_f32_e32 v22, 0x3f72a76f, v22            ; 0x3f72a76f=0.9478673f
  0664: v_log_f32_e32 v22, v22
  0668: v_mul_legacy_f32_e32 v22, 0x4019999a, v22            ; 0x4019999a=2.4f
  0670: v_exp_f32_e32 v28, v22
  0674: s_branch 4                                           ; -> L_0688
L_0678:
  0678: v_mul_legacy_f32_e64 v28, 0x3d9e8391, s28            ; 0x3d9e8391=0.07739938f
  0684: s_nop 0
L_0688:
  0688: v_cmp_lt_f32_e64 s[0:1], 0x3d25aee6, s29             ; 0x3d25aee6=0.04045f
  0694: s_and_b64 vcc, exec, s[0:1]
  0698: s_cbranch_vccz 10                                    ; -> L_06c4
  069c: v_add_f32_e64 v22, 0x3d6147ae, s29                   ; 0x3d6147ae=0.055f
  06a8: v_mul_legacy_f32_e32 v22, 0x3f72a76f, v22            ; 0x3f72a76f=0.9478673f
  06b0: v_log_f32_e32 v22, v22
  06b4: v_mul_legacy_f32_e32 v22, 0x4019999a, v22            ; 0x4019999a=2.4f
  06bc: v_exp_f32_e32 v29, v22
  06c0: s_branch 3                                           ; -> L_06d0
L_06c4:
  06c4: v_mul_legacy_f32_e64 v29, 0x3d9e8391, s29            ; 0x3d9e8391=0.07739938f
L_06d0:
  06d0: v_cmp_lt_f32_e64 s[0:1], 0x3d25aee6, s30             ; 0x3d25aee6=0.04045f
  06dc: s_and_b64 vcc, exec, s[0:1]
  06e0: s_cbranch_vccz 10                                    ; -> L_070c
  06e4: v_add_f32_e64 v22, 0x3d6147ae, s30                   ; 0x3d6147ae=0.055f
  06f0: v_mul_legacy_f32_e32 v22, 0x3f72a76f, v22            ; 0x3f72a76f=0.9478673f
  06f8: v_log_f32_e32 v22, v22
  06fc: v_mul_legacy_f32_e32 v22, 0x4019999a, v22            ; 0x4019999a=2.4f
  0704: v_exp_f32_e32 v30, v22
  0708: s_branch 3                                           ; -> L_0718
L_070c:
  070c: v_mul_legacy_f32_e64 v30, 0x3d9e8391, s30            ; 0x3d9e8391=0.07739938f
L_0718:
  0718: s_load_dwordx4 s[12:15], s[88:89], 0x420
  0720: s_buffer_load_dword s34, s[64:67], 0x224
  0728: s_buffer_load_dwordx4 s[8:11], s[44:47], 0x138
  0730: s_buffer_load_dword s29, s[60:63], null
  0738: s_buffer_load_dword s31, s[60:63], 12
  0740: s_buffer_load_dword s0, s[64:67], 0xe8
  0748: s_buffer_load_dword s30, s[64:67], 0x1f8
  0750: v_subrev_f32_e32 v23, s73, v17
  0754: v_add_f32_e32 v22, 0xbefcfcfd, v24                   ; 0xbefcfcfd=-0.4941176f
  075c: s_mov_b32 s33, 0x3f010101                            ; 0x3f010101=0.5039216f
  0764: s_buffer_load_dwordx4 s[4:7], s[48:51], null
  076c: s_mov_b32 s28, 0x3d23d70a                            ; 0x3d23d70a=0.04f
  0774: v_fma_f32 v23, s55, v23, 0.5
  077c: s_waitcnt lgkmcnt(0)
  0780: s_lshr_b32 s35, s34, 16
  0784: v_subrev_f32_e32 v31, s8, v4
  0788: v_cmp_gt_f32_e64 s[2:3], s10, 0
  0790: s_lshr_b32 s1, s31, 11
  0794: v_fma_mix_f32 v4, -s0, 1.0, v14 op_sel_hi:[0,0,1]
  079c: v_subrev_f32_e32 v14, s72, v15
  07a0: s_and_b32 s0, 1, s1
  07a4: s_and_b64 vcc, exec, s[2:3]
  07a8: v_cmp_eq_u32_e64 s[0:1], s0, 1
  07b0: v_mul_legacy_f32_e64 v4, 0x3fc4ec4f, v4 clamp        ; 0x3fc4ec4f=1.538462f
  07bc: v_fma_f32 v14, s55, v14, 0.5
  07c4: v_cmp_le_f32_e64 s[2:3], s29, 0
  07cc: v_mul_legacy_f32_e32 v22, s4, v22
  07d0: image_sample_lz v14, [v14,v23], s[20:27], s[12:15] dmask:0x1 dim:SQ_RSRC_IMG_2D
  07dc: v_mul_legacy_f32_e32 v23, v17, v17
  07e0: v_fmac_f32_e32 v23, v15, v15
  07e4: v_fmac_f32_e32 v23, v16, v16
  07e8: v_rsq_f32_e32 v23, v23
  07ec: v_mul_legacy_f32_e64 v24, v15, -v23
  07f4: v_mul_legacy_f32_e64 v25, v17, -v23
  07fc: v_mul_legacy_f32_e64 v23, v16, -v23
  0804: v_cvt_f32_f16_e32 v15, s35
  0808: v_cvt_f32_f16_e32 v16, s34
  080c: s_waitcnt vmcnt(0)
  0810: v_med3_f32 v15, v14, v16, v15
  0818: v_add_f32_e64 v16, s70, -1.0
  0820: v_mul_legacy_f32_e32 v14, v15, v18
  0824: v_add_f32_e64 v15, s68, -1.0
  082c: v_fma_f32 v16, v26, v16, 1.0
  0834: v_mul_legacy_f32_e32 v4, v14, v4
  0838: v_fma_f32 v14, v26, v15, 1.0
  0840: v_add_f32_e64 v15, s69, -1.0
  0848: v_sub_f32_e32 v18, v30, v16
  084c: v_sub_f32_e32 v17, v28, v14
  0850: v_fma_f32 v15, v26, v15, 1.0
  0858: v_fmac_f32_e32 v16, v18, v27
  085c: v_mul_legacy_f32_e64 v26, v10, -v25
  0864: v_fma_mix_f32 v18, s33, 1.0, -s30 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  086c: v_fmac_f32_e32 v14, v17, v27
  0870: v_sub_f32_e32 v17, v29, v15
  0874: v_mul_legacy_f32_e32 v16, v16, v21
  0878: v_fma_f32 v26, v11, v24, -v26
  0880: v_mul_legacy_f32_e32 v4, v4, v18
  0884: v_mul_legacy_f32_e32 v14, v14, v19
  0888: v_fmac_f32_e32 v15, v17, v27
  088c: v_cvt_f32_ubyte0_e32 v17, s31
  0890: v_fmac_f32_e64 v26, -v12, -v23
  0898: v_cndmask_b32_e64 v4, 0, v4, s[2:3]
  08a0: v_mul_legacy_f32_e32 v15, v15, v20
  08a4: v_mul_legacy_f32_e32 v17, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  08ac: v_sub_f32_e64 v26, 1.0, v26 clamp
  08b4: v_mul_legacy_f32_e32 v18, v17, v18
  08b8: v_cndmask_b32_e64 v17, 0, v17, s[0:1]
  08c0: v_mul_legacy_f32_e32 v19, v26, v26
  08c4: v_add_f32_e64 v26, s7, 1.0
  08cc: v_cndmask_b32_e64 v18, v18, 0, s[0:1]
  08d4: v_max_f32_e32 v17, s6, v17
  08d8: v_mul_legacy_f32_e32 v20, v19, v19
  08dc: v_max_f32_e32 v4, v4, v18
  08e0: v_sub_f32_e64 v18, s9, s8
  08e8: v_mul_legacy_f32_e32 v27, v20, v20
  08ec: v_sqrt_f32_e64 v20, |s10|
  08f4: v_mad_legacy_f32 v21, 0x41200000, -v4, 1.0 clamp     ; 0x41200000=10f
  0900: v_mul_legacy_f32_e32 v19, v27, v19
  0904: v_rcp_f32_e32 v18, v18
  0908: v_fmac_f32_e64 v4, -v21, v17
  0910: v_fma_f32 v21, v26, v6, -v6
  0918: v_sub_f32_e32 v20, 1.0, v20
  091c: v_med3_f32 v4, v4, -1.0, 1.0
  0924: v_mul_legacy_f32_e32 v19, v19, v21
  0928: v_and_b32_e32 v17, 0x7fffffff, v18
  0930: v_cmp_class_f32_e64 s[0:1], v18, 0x204
  093c: v_cndmask_b32_e64 v18, v18, v17, s[0:1]
  0944: v_fma_f32 v17, s32, s28, s28 clamp
  094c: v_mul_legacy_f32_e64 v18, v18, v31 clamp
  0954: s_cbranch_vccz 1                                     ; -> L_095c
  0958: v_rcp_f32_e32 v20, v20
L_095c:
  095c: v_sub_f32_e32 v21, s11, v18
  0960: s_mov_b64 s[0:1], exec
  0964: v_mul_legacy_f32_e32 v20, v21, v20
  0968: v_cmpx_gt_f32_e32 s11, v18
  096c: v_add_f32_e32 v20, v20, v18
  0970: v_mul_legacy_f32_e32 v18, s11, v18
  0974: v_rcp_f32_e32 v20, v20
  0978: v_mul_legacy_f32_e32 v20, v18, v20
  097c: s_andn2_b64 exec, s[0:1], exec
  0980: v_sub_f32_e32 v21, 0x3f800008, v18                   ; 0x3f800008=1.000001f
  0988: v_add_f32_e32 v18, -1.0, v18
  098c: v_sub_f32_e32 v20, v21, v20
  0990: v_sub_f32_e64 v21, 1.0, s11
  0998: v_rcp_f32_e32 v20, v20
  099c: v_mul_legacy_f32_e32 v18, v21, v18
  09a0: v_fma_f32 v20, v18, v20, 1.0
  09a8: s_mov_b64 exec, s[0:1]
  09ac: buffer_load_dword v18, off, s[44:47], 0 offset:308
  09b4: s_add_i32 s0, s52, 19
  09b8: s_buffer_load_dword s2, s[44:47], 0x130
  09c0: s_and_b32 s0, s0, 63
  09c4: v_mov_b32_e32 v26, v3
  09c8: v_cvt_f32_ubyte0_e32 v21, s0
  09cc: s_andn2_b64 s[0:1], exec, s[18:19]
  09d0: v_mov_b32_e32 v28, v2
  09d4: v_cndmask_b32_e64 v27, 0, 1, s[0:1]
  09dc: s_mov_b32 m0, s16
  09e0: v_fmac_f32_e32 v26, 0x40b2d2d8, v21                  ; 0x40b2d2d8=5.588238f
  09e8: v_interp_p1_f32 v30, v0, attr4.w
  09ec: v_fmac_f32_e32 v28, 0x40b2d2d8, v21                  ; 0x40b2d2d8=5.588238f
  09f4: v_mov_b32_dpp v29, v27 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  09fc: v_fma_mix_f32 v25, v7, v25, 0 op_sel_hi:[1,0,0]
  0a04: v_mul_legacy_f32_e32 v21, 0x3bbf4590, v26            ; 0x3bbf4590=0.00583715f
  0a0c: v_interp_p2_f32 v30, v1, attr4.w
  0a10: v_add_f32_e32 v22, s5, v22
  0a14: v_add_nc_u32_e32 v26, v27, v29
  0a18: v_fmac_f32_e32 v25, v9, v24
  0a1c: v_fmac_f32_e32 v21, 0x3d897143, v28                  ; 0x3d897143=0.06711056f
  0a24: v_interp_p1_f32 v27, v0, attr4.y
  0a28: v_interp_p1_f32 v28, v0, attr4.x
  0a2c: v_mov_b32_dpp v7, v26 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0a34: v_max_f32_e64 v0, v20, v20 clamp
  0a3c: v_fract_f32_e32 v9, v21
  0a40: v_rcp_f32_e32 v24, v30
  0a44: v_interp_p2_f32 v27, v1, attr4.y
  0a48: v_sub_nc_u32_e32 v7, 0, v7
  0a4c: v_interp_p2_f32 v28, v1, attr4.x
  0a50: v_fmac_f32_e32 v25, v8, v23
  0a54: v_mul_legacy_f32_e32 v1, 0x4253ee82, v9              ; 0x4253ee82=52.98292f
  0a5c: v_cmp_ne_u32_e32 vcc, v26, v7
  0a60: v_mul_legacy_f32_e64 v7, s56, 0.5
  0a68: v_max_f32_e32 v9, 0x3e31ceaf, v25                    ; 0x3e31ceaf=0.17364f
  0a70: v_mul_legacy_f32_e32 v20, v27, v24
  0a74: v_fract_f32_e32 v8, v1
  0a78: s_waitcnt vmcnt(0), lgkmcnt(0)
  0a7c: v_subrev_f32_e32 v21, s2, v18
  0a80: v_fma_f32 v23, v21, v0, s2
  0a88: v_mul_legacy_f32_e64 v0, s57, 0.5
  0a90: v_mul_legacy_f32_e32 v21, v28, v24
  0a94: v_mul_legacy_f32_e32 v1, v23, v22
  0a98: s_cbranch_vccnz 8                                    ; -> L_0abc
  0a9c: v_mov_b32_dpp v22, v13 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0aa4: v_add_f32_e32 v22, v22, v13
  0aa8: v_mov_b32_dpp v23, v22 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ab0: v_add_f32_e32 v22, v22, v23
  0ab4: v_cmp_lt_f32_e32 vcc, 0, v22
  0ab8: s_branch 1                                           ; -> L_0ac0
L_0abc:
  0abc: v_cmp_lt_f32_e32 vcc, 0, v13
L_0ac0:
  0ac0: s_buffer_load_dword s2, s[48:51], 0x70
  0ac8: v_cndmask_b32_e64 v22, 0, 1, vcc
  0ad0: v_add_f32_e32 v6, v19, v6
  0ad4: s_waitcnt lgkmcnt(0)
  0ad8: v_cmp_le_f32_e64 s[0:1], s2, 0
  0ae0: s_and_b64 vcc, exec, s[0:1]
  0ae4: s_cbranch_vccnz 45                                   ; -> L_0b9c
  0ae8: ds_swizzle_b32 v19, v10 offset:swizzle(QUAD_PERM,0,0,0,0)
  0af0: ds_swizzle_b32 v23, v10 offset:swizzle(QUAD_PERM,1,1,1,1)
  0af8: ds_swizzle_b32 v24, v10 offset:swizzle(QUAD_PERM,2,2,2,2)
  0b00: ds_swizzle_b32 v25, v11 offset:swizzle(QUAD_PERM,0,0,0,0)
  0b08: ds_swizzle_b32 v26, v11 offset:swizzle(QUAD_PERM,1,1,1,1)
  0b10: ds_swizzle_b32 v27, v11 offset:swizzle(QUAD_PERM,2,2,2,2)
  0b18: ds_swizzle_b32 v28, v12 offset:swizzle(QUAD_PERM,0,0,0,0)
  0b20: ds_swizzle_b32 v29, v12 offset:swizzle(QUAD_PERM,1,1,1,1)
  0b28: ds_swizzle_b32 v30, v12 offset:swizzle(QUAD_PERM,2,2,2,2)
  0b30: s_buffer_load_dword s0, s[44:47], 0x620
  0b38: s_waitcnt lgkmcnt(0)
  0b3c: v_sub_f32_e32 v23, v23, v19
  0b40: v_sub_f32_e32 v19, v24, v19
  0b44: v_sub_f32_e32 v24, v26, v25
  0b48: v_sub_f32_e32 v25, v27, v25
  0b4c: v_mul_legacy_f32_e32 v23, v23, v23
  0b50: v_mul_legacy_f32_e32 v19, v19, v19
  0b54: v_sub_f32_e32 v26, v29, v28
  0b58: v_sub_f32_e32 v27, v30, v28
  0b5c: v_fmac_f32_e32 v23, v24, v24
  0b60: v_fmac_f32_e32 v19, v25, v25
  0b64: v_add_f32_e64 v24, s0, 1.0
  0b6c: v_fmac_f32_e32 v23, v26, v26
  0b70: v_fmac_f32_e32 v19, v27, v27
  0b74: v_add_f32_e32 v19, v19, v23
  0b78: v_mul_legacy_f32_e64 v23, s2, 0.15915494
  0b80: v_mul_legacy_f32_e32 v19, v23, v19
  0b84: v_mul_legacy_f32_e32 v19, v19, v24
  0b88: v_min_f32_e32 v19, 0x3e3851ec, v19                   ; 0x3e3851ec=0.18f
  0b90: v_sqrt_f32_e32 v19, v19
  0b94: v_add_f32_e64 v6, v19, v6 clamp
L_0b9c:
  0b9c: s_and_b64 exec, exec, s[18:19]
  0ba0: s_buffer_load_dwordx2 s[0:1], s[44:47], 0x6c0
  0ba8: v_mul_legacy_f32_e32 v9, 0x40384a12, v9              ; 0x40384a12=2.879521f
  0bb0: s_mov_b32 s3, 0x3c008081                             ; 0x3c008081=0.007843138f
  0bb8: v_sub_f32_e32 v19, 1.0, v6
  0bbc: v_fma_f32 v6, v8, s3, 0xbb808081                     ; 0xbb808081=-0.003921569f
  0bc8: v_sub_f32_e32 v2, v21, v2
  0bcc: v_mul_legacy_f32_e32 v8, v9, v18
  0bd0: v_add_f32_e64 v9, |v10|, |v11|
  0bd8: v_cmp_ne_u32_e32 vcc, 0, v22
  0bdc: v_sub_f32_e32 v3, v20, v3
  0be0: v_add_f32_e32 v18, v2, v7
  0be4: v_rcp_f32_e32 v7, v8
  0be8: v_add_f32_e64 v8, v9, |v12|
  0bf0: v_max3_f32 v2, v14, v15, v16
  0bf8: s_mov_b32 s2, 0x44fff000                             ; 0x44fff000=2047.5f
  0c00: v_add_f32_e32 v27, v3, v0
  0c04: v_cndmask_b32_e32 v13, 0.5, v13, vcc
  0c08: v_rcp_f32_e32 v21, v8
  0c0c: v_cvt_f32_ubyte0_e32 v8, s17
  0c10: v_add_f32_e64 v25, v6, v4 clamp
  0c18: s_waitcnt lgkmcnt(0)
  0c1c: v_subrev_f32_e32 v2, s0, v2
  0c20: v_mul_legacy_f32_e32 v23, v1, v7
  0c24: v_sub_f32_e64 v7, s1, s0
  0c2c: v_mul_legacy_f32_e64 v9, v12, -v21 clamp
  0c34: v_mul_legacy_f32_e32 v12, v11, v21
  0c38: v_rcp_f32_e32 v7, v7
  0c3c: v_cmp_le_f32_e64 s[0:1], 0, v12
  0c44: v_cndmask_b32_e64 v22, -v9, v9, s[0:1]
  0c4c: v_and_b32_e32 v12, 0x7fffffff, v7
  0c54: v_cmp_class_f32_e64 s[0:1], v7, 0x204
  0c60: v_fmac_f32_e32 v22, v11, v21
  0c64: v_cndmask_b32_e64 v7, v7, v12, s[0:1]
  0c6c: v_fma_f32 v11, 0x44fff000, v22, s2                   ; 0x44fff000=2047.5f
  0c78: v_mul_legacy_f32_e64 v2, v7, v2 clamp
  0c80: v_mul_legacy_f32_e32 v7, v10, v21
  0c84: v_cvt_u32_f32_e32 v11, v11
  0c88: v_cmp_le_f32_e64 s[0:1], 0, v7
  0c90: v_cndmask_b32_e64 v7, -v9, v9, s[0:1]
  0c98: v_sub_f32_e64 v9, 1.0, v5 clamp
  0ca0: v_fmac_f32_e32 v7, v10, v21
  0ca4: v_mul_legacy_f32_e32 v10, v9, v14
  0ca8: v_mul_legacy_f32_e32 v12, v9, v15
  0cac: v_mul_legacy_f32_e32 v20, v9, v16
  0cb0: v_fmac_f32_e64 v14, -v2, v17
  0cb8: v_fmac_f32_e64 v15, -v2, v17
  0cc0: v_fmac_f32_e64 v16, -v2, v17
  0cc8: v_fma_f32 v2, -v2, v17, 1.0
  0cd0: v_fma_f32 v7, 0x44fff000, v7, s2                     ; 0x44fff000=2047.5f
  0cdc: v_mul_legacy_f32_e32 v17, 0x3b808081, v8             ; 0x3b808081=0.003921569f
  0ce4: v_fma_f32 v9, v5, -v14, v2
  0cec: v_fma_f32 v14, v5, -v15, v2
  0cf4: v_fmac_f32_e64 v2, -v16, v5
  0cfc: v_sqrt_f32_e64 v5, |v23|
  0d04: v_cvt_u32_f32_e32 v22, v7
  0d08: v_cndmask_b32_e64 v16, 0, 0x3ca0a0a1, vcc            ; 0x3ca0a0a1=0.01960784f
  0d14: v_cvt_f32_ubyte1_e32 v15, s17
  0d18: v_cvt_f32_ubyte0_e32 v7, v11
  0d1c: v_sqrt_f32_e32 v2, v2
  0d20: v_mul_legacy_f32_e32 v15, 0x3b808081, v15            ; 0x3b808081=0.003921569f
  0d28: v_bfi_b32 v1, 0x80000000, v23, v5                    ; 0x80000000=-0f
  0d34: v_lshl_or_b32 v5, v22, 12, v11
  0d3c: v_mul_legacy_f32_e32 v23, 0x3b808081, v7             ; 0x3b808081=0.003921569f
  0d44: v_sqrt_f32_e32 v9, v9
  0d48: v_fma_f32 v1, v1, 0.5, 0.5 clamp
  0d50: v_sub_f32_e32 v2, 1.0, v2
  0d54: v_cvt_f32_ubyte1_e32 v11, v5
  0d58: v_cvt_f32_ubyte2_e32 v5, v5
  0d5c: v_sqrt_f32_e32 v14, v14
  0d60: v_add_f32_e64 v26, v1, v6 clamp
  0d68: s_nop 0
  0d6c: s_nop 0
  0d70: v_cvt_pkrtz_f16_f32_e32 v0, v10, v12
  0d74: v_cvt_pkrtz_f16_f32_e32 v1, v20, v16
  0d78: exp mrt0 v0, v0, v1, v1 compr
  0d80: v_mul_legacy_f32_e32 v11, 0x3b808081, v11            ; 0x3b808081=0.003921569f
  0d88: v_sub_f32_e32 v8, 1.0, v9
  0d8c: v_sqrt_f32_e32 v22, v2
  0d90: v_mul_legacy_f32_e32 v24, 0x3b808081, v5             ; 0x3b808081=0.003921569f
  0d98: v_sub_f32_e32 v9, 1.0, v14
  0d9c: s_nop 0
  0da0: s_nop 0
  0da4: v_cvt_pkrtz_f16_f32_e32 v2, v19, v23
  0da8: v_cvt_pkrtz_f16_f32_e32 v3, v11, v24
  0dac: exp mrt1 v2, v2, v3, v3 compr
  0db4: v_sqrt_f32_e32 v14, v8
  0db8: v_sqrt_f32_e32 v21, v9
  0dbc: s_nop 0
  0dc0: s_nop 0
  0dc4: v_cvt_pkrtz_f16_f32_e32 v4, v14, v21
  0dc8: v_cvt_pkrtz_f16_f32_e32 v5, v22, v13
  0dcc: exp mrt2 v4, v4, v5, v5 compr
  0dd4: s_nop 0
  0dd8: s_nop 0
  0ddc: v_cvt_pkrtz_f16_f32_e32 v6, v26, v25
  0de0: v_cvt_pkrtz_f16_f32_e32 v7, v17, v15
  0de4: exp mrt3 v6, v6, v7, v7 compr
  0dec: s_nop 0
  0df0: s_nop 0
  0df4: v_cvt_pkrtz_f16_f32_e32 v8, v18, v27
  0df8: s_nop 0
  0dfc: exp mrt4 v8, v8, off, off done compr vm
  0e04: s_endpgm
L_0e08:
  0e08: s_and_b64 exec, exec, s[18:19]
  0e0c: s_mov_b64 exec, s[18:19]
  0e10: exp null off, off, off, off done vm
  0e18: s_endpgm
