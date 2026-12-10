; ============================================================================
; SHADER: scattering_transmittance_system:CS_DensityShadowMapTimeSlice2x2_7a7c304b_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0xb5c (2548B, header) | INSNS: 459 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (10 entries):
;   sampler root=immediate_sampler slot= 4 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=16 sgpr=s0  tbl_off=0x000 (  0) reg= 21 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg=291 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d0 (208) reg=288 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x258 (600) reg= 50 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 11 stride=0 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 20 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 18 stride=0 dw=4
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=18 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=20 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s56, s5
  0008: s_mov_b32 s57, 0
  000c: s_mov_b32 s5, 0
  0010: s_load_dwordx4 s[16:19], s[56:57], 32
  0018: s_load_dwordx4 s[24:27], s[4:5], 0x100
  0020: s_load_dwordx4 s[40:43], s[4:5], 0xca0
  0028: v_lshl_add_u32 v1, s7, 3, v1
  0030: s_waitcnt lgkmcnt(0)
  0034: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dword s11, s[40:43], 0x40c
  0048: s_buffer_load_dwordx4 s[0:3], s[40:43], 0x440
  0050: s_waitcnt lgkmcnt(0)
  0054: s_lshl_b32 s1, s6, 3
  0058: s_buffer_load_dwordx4 s[20:23], s[40:43], 0x4e0
  0060: v_add_lshl_u32 v0, v0, s1, 1
  0068: s_buffer_load_dwordx2 s[6:7], s[24:27], 0x258
  0070: s_buffer_load_dwordx4 s[24:27], s[16:19], 0x230
  0078: s_buffer_load_dword s58, s[40:43], 0x918
  0080: s_buffer_load_dwordx4 s[44:47], s[40:43], 0x3e0
  0088: v_mul_legacy_f32_e64 v2, s9, s9
  0090: v_and_or_b32 v0, s11, 1, v0
  0098: s_lshr_b32 s1, s11, 1
  009c: v_fmac_f32_e64 v2, s8, s8
  00a4: v_lshl_add_u32 v1, v1, 1, s1
  00ac: v_cvt_f32_i32_e32 v3, v0
  00b0: v_fmac_f32_e64 v2, s10, s10
  00b8: v_cvt_f32_i32_e32 v4, v1
  00bc: v_add_f32_e32 v3, 0.5, v3
  00c0: v_rsq_f32_e32 v10, v2
  00c4: v_add_f32_e64 v2, s0, s0
  00cc: v_add_f32_e32 v4, 0.5, v4
  00d0: v_fma_f32 v3, v2, v3, -1.0
  00d8: v_fma_f32 v4, v2, v4, -1.0
  00e0: v_mul_legacy_f32_e32 v5, s9, v10
  00e4: v_mul_legacy_f32_e32 v6, s8, v10
  00e8: v_mul_legacy_f32_e32 v7, s12, v10
  00ec: v_mul_legacy_f32_e32 v8, s10, v10
  00f0: v_mul_legacy_f32_e32 v15, s14, v10
  00f4: v_mul_legacy_f32_e32 v11, v5, v3
  00f8: v_mul_legacy_f32_e32 v5, s13, v10
  00fc: v_mul_legacy_f32_e32 v9, v6, v3
  0100: s_waitcnt lgkmcnt(0)
  0104: v_mul_legacy_f32_e64 v6, s25, s25
  010c: v_fmac_f32_e64 v11, v5, v4 div:2
  0114: v_mul_legacy_f32_e32 v5, v8, v3
  0118: v_fmac_f32_e64 v9, v7, v4 div:2
  0120: v_mov_b32_e32 v3, s22
  0124: v_fmac_f32_e64 v6, s24, s24
  012c: v_fma_f32 v19, v11, v10, s21
  0134: v_fmac_f32_e64 v5, v15, v4 div:2
  013c: v_fma_f32 v4, v9, v10, s20
  0144: v_fmac_f32_e64 v6, s26, s26
  014c: v_subrev_f32_e32 v7, s7, v19
  0150: v_fmac_f32_e32 v3, v5, v10
  0154: v_subrev_f32_e32 v8, s6, v4
  0158: v_mul_legacy_f32_e32 v18, 4.0, v6
  015c: v_mul_legacy_f32_e32 v11, v7, v7
  0160: v_add_f32_e32 v12, s58, v3
  0164: v_mul_legacy_f32_e32 v5, s25, v7
  0168: v_cmp_eq_f32_e32 vcc_lo, 0, v6
  016c: v_fmac_f32_e32 v11, v8, v8
  0170: v_fmac_f32_e32 v5, s24, v8
  0174: v_fmac_f32_e32 v11, v12, v12
  0178: v_fmac_f32_e64 v5, v12, s26 mul:2
  0180: v_rcp_f32_e32 v12, s0
  0184: v_fmac_f32_e64 v11, -s47, s47
  018c: v_mul_legacy_f32_e32 v7, v18, v11
  0190: v_mov_b32_e32 v11, s26
  0194: v_fma_f32 v13, v5, v5, -v7
  019c: v_mov_b32_e32 v7, -1.0
  01a0: v_cmp_gt_f32_e64 s0, 0, v13
  01a8: v_mov_b32_e32 v8, v7
  01ac: s_or_b32 s0, vcc_lo, s0
  01b0: s_xor_b32 s0, s0, -1
  01b4: s_and_saveexec_b32 s0, s0
  01b8: v_sqrt_f32_e32 v7, v13
  01bc: v_add_f32_e32 v8, v6, v6
  01c0: v_rcp_f32_e32 v13, v8
  01c4: v_sub_f32_e64 v8, -v5, v7
  01cc: v_sub_f32_e32 v7, v7, v5
  01d0: v_mul_legacy_f32_e32 v8, v8, v13
  01d4: v_mul_legacy_f32_e32 v7, v7, v13
  01d8: s_mov_b32 exec_lo, s0
  01dc: v_mov_b32_e32 v13, 0
  01e0: v_min_f32_e32 v5, v8, v7
  01e4: s_mov_b32 s45, exec_lo
  01e8: v_mov_b32_e32 v14, v13
  01ec: v_mov_b32_e32 v15, v13
  01f0: v_cmpx_lg_f32_e32 -1.0, v5
  01f4: s_cbranch_execz 0x1f7                                ; -> L_09d4
  01f8: v_rcp_f32_e32 v10, v10
  01fc: v_fmac_f32_e32 v4, s24, v5
  0200: v_fmac_f32_e32 v19, s25, v5
  0204: s_load_dwordx8 s[8:15], s[4:5], 0x960
  020c: s_mov_b32 s0, 0xc2c80000                             ; 0xc2c80000=-100f
  0214: v_rcp_f32_e32 v13, v12
  0218: v_fmac_f32_e32 v3, s26, v5
  021c: v_mul_legacy_f32_e32 v14, v4, v10
  0220: v_mul_legacy_f32_e32 v10, v19, v10
  0224: v_mul_legacy_f32_e32 v14, v14, v12
  0228: v_mul_legacy_f32_e32 v10, v10, v12
  022c: v_mul_f32_e32 v15, v14, v13
  0230: v_mul_f32_e32 v13, v10, v13
  0234: v_trunc_f32_e32 v15, v15
  0238: v_trunc_f32_e32 v13, v13
  023c: v_mac_f32_e64 v14, v12, -v15
  0244: v_mac_f32_e64 v10, v12, -v13
  024c: v_mul_legacy_f32_e64 v15, 0x3e800000, s26            ; 0x3e800000=0.25f
  0258: v_cvt_i32_f32_e32 v12, v14
  025c: v_cvt_i32_f32_e32 v10, v10
  0260: v_mov_b32_e32 v14, 0
  0264: v_and_b32_e32 v12, 63, v12
  0268: v_and_b32_e32 v13, 63, v10
  026c: v_fma_f32 v10, |v11|, s0, 0x43960000                 ; 0x43960000=300f
  0278: v_mul_legacy_f32_e64 v11, 0x3e800000, s24            ; 0x3e800000=0.25f
  0284: s_waitcnt lgkmcnt(0)
  0288: image_load v12, v[12:14], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  0290: v_mul_legacy_f32_e64 v13, 0x3e800000, s25            ; 0x3e800000=0.25f
  029c: v_mul_legacy_f32_e32 v11, v11, v10
  02a0: v_mul_legacy_f32_e32 v13, v13, v10
  02a4: s_waitcnt vmcnt(0)
  02a8: v_fract_f32_e32 v2, v12
  02ac: v_fmac_f32_e64 v19, -v13, v2
  02b4: v_mul_legacy_f32_e32 v13, v15, v10
  02b8: v_fmac_f32_e64 v4, -v11, v2
  02c0: v_add_f32_e64 v15, s44, s58
  02c8: v_subrev_f32_e32 v11, s7, v19
  02cc: v_fmac_f32_e64 v3, -v13, v2
  02d4: v_subrev_f32_e32 v12, s6, v4
  02d8: v_mul_legacy_f32_e32 v13, v11, v11
  02dc: v_add_f32_e32 v14, s58, v3
  02e0: v_mul_legacy_f32_e32 v11, s25, v11
  02e4: v_fmac_f32_e32 v13, v12, v12
  02e8: v_fmac_f32_e32 v11, s24, v12
  02ec: v_fmac_f32_e32 v13, v14, v14
  02f0: v_fmac_f32_e64 v11, v14, s26 mul:2
  02f8: v_fmac_f32_e64 v13, -v15, v15
  0300: v_mul_legacy_f32_e32 v9, v18, v13
  0304: v_fma_f32 v13, v11, v11, -v9
  030c: v_mov_b32_e32 v9, -1.0
  0310: v_cmp_gt_f32_e64 s0, 0, v13
  0318: v_mov_b32_e32 v12, v9
  031c: s_or_b32 s0, vcc_lo, s0
  0320: s_xor_b32 s0, s0, -1
  0324: s_and_saveexec_b32 s0, s0
  0328: v_add_f32_e32 v6, v6, v6
  032c: v_sqrt_f32_e32 v9, v13
  0330: v_rcp_f32_e32 v6, v6
  0334: v_sub_f32_e64 v12, -v11, v9
  033c: v_sub_f32_e32 v9, v9, v11
  0340: v_mul_legacy_f32_e32 v12, v12, v6
  0344: v_mul_legacy_f32_e32 v9, v9, v6
  0348: s_mov_b32 exec_lo, s0
  034c: s_load_dwordx4 s[8:11], s[4:5], 0x120
  0354: v_mov_b32_e32 v15, 0x461c4000                        ; 0x461c4000=10000f
  035c: v_mov_b32_e32 v14, 1.0
  0360: s_mov_b32 s47, exec_lo
  0364: s_waitcnt lgkmcnt(0)
  0368: s_buffer_load_dword s0, s[8:11], 0x6d0
  0370: s_waitcnt lgkmcnt(0)
  0374: v_cmpx_le_f32_e32 s0, v3
  0378: s_cbranch_execz 0x194                                ; -> L_09cc
  037c: v_min_f32_e32 v6, v12, v9
  0380: v_max_f32_e32 v7, v8, v7
  0384: v_cmp_ge_f32_e64 s1, s26, 0
  038c: v_cmp_eq_f32_e32 vcc_lo, -1.0, v6
  0390: v_cndmask_b32_e32 v6, v6, v7, vcc_lo
  0394: s_and_b32 vcc_lo, exec_lo, s1
  0398: s_cbranch_vccnz 7                                    ; -> L_03b8
  039c: v_max_f32_e64 v7, 0x358637bd, -s26                   ; 0x358637bd=1e-06f
  03a8: v_subrev_f32_e32 v8, s0, v3
  03ac: v_rcp_f32_e32 v7, v7
  03b0: v_mul_legacy_f32_e32 v7, v8, v7
  03b4: v_min_f32_e32 v6, v6, v7
L_03b8:
  03b8: v_rcp_f32_e32 v7, v10
  03bc: v_min_f32_e32 v6, s3, v6
  03c0: s_buffer_load_dwordx4 s[48:51], s[40:43], 0x950
  03c8: s_buffer_load_dwordx4 s[52:55], s[40:43], 0xbe0
  03d0: s_buffer_load_dwordx16 s[8:23], s[40:43], 0xba0
  03d8: s_waitcnt lgkmcnt(0)
  03dc: s_buffer_load_dword s10, s[40:43], 0xc00
  03e4: v_mov_b32_e32 v10, 0
  03e8: v_mov_b32_e32 v12, 1.0
  03ec: v_mul_legacy_f32_e32 v7, v6, v7
  03f0: v_mov_b32_e32 v43, v10
  03f4: v_mov_b32_e32 v9, v10
  03f8: v_cvt_i32_f32_e32 v7, v7
  03fc: v_max_i32_e32 v7, 2, v7
  0400: v_sub_f32_e64 v14, s51, s50
  0408: v_sub_f32_e64 v15, s13, s9
  0410: v_cvt_f32_i32_e32 v7, v7
  0414: v_sub_f32_e64 v16, s12, s8
  041c: v_sub_f32_e64 v13, s55, s23
  0424: v_sub_f32_e64 v17, s15, s11
  042c: s_mov_b32 s13, exec_lo
  0430: v_rcp_iflag_f32_e32 v8, v7
  0434: s_mov_b32 s12, exec_lo
  0438: v_mul_legacy_f32_e32 v11, v6, v8
  043c: v_mov_b32_e32 v8, -1.0
  0440: v_mul_legacy_f32_e32 v18, 0xbfb8aa3b, v11            ; 0xbfb8aa3b=-1.442695f
  0448: v_mul_legacy_f32_e32 v44, s26, v11
  044c: v_mul_legacy_f32_e32 v20, s25, v11
  0450: v_mul_legacy_f32_e32 v21, s24, v11
  0454: s_branch 2                                           ; -> L_0460
L_0458:
  0458: s_and_b32 exec_lo, s0, s13
  045c: s_nop 0
L_0460:
  0460: v_fma_f32 v25, v20, v10, v19
  0468: v_fma_f32 v23, v21, v10, v4
  0470: v_mov_b32_e32 v24, 0
  0474: v_subrev_f32_e32 v26, s7, v25
  0478: v_subrev_f32_e32 v22, s6, v23
  047c: v_mov_b32_e32 v28, v24
  0480: v_mul_legacy_f32_e32 v27, v26, v26
  0484: v_fma_f32 v26, v44, v10, v3
  048c: v_fmac_f32_e32 v27, v22, v22
  0490: v_add_f32_e32 v22, s58, v26
  0494: v_fmac_f32_e32 v27, v22, v22
  0498: v_sqrt_f32_e32 v22, v27
  049c: v_mov_b32_e32 v27, v24
  04a0: v_subrev_f32_e32 v22, s58, v22
  04a4: v_subrev_f32_e32 v22, s44, v22
  04a8: v_mul_legacy_f32_e64 v38, v22, s46 clamp
  04b0: v_cmp_lt_f32_e32 vcc_lo, 0, v38
  04b4: v_cmp_gt_f32_e64 s0, 1.0, v38
  04bc: s_and_b32 s0, vcc_lo, s0
  04c0: s_and_saveexec_b32 s14, s0
  04c4: s_cbranch_execz 0x112                                ; -> L_0910
  04c8: s_buffer_load_dword s0, s[40:43], 0x3f0
  04d0: s_load_dwordx8 s[24:31], s[4:5], 0x340
  04d8: s_mov_b32 s3, 0
  04dc: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  04e4: s_mov_b32 s1, 0xc00000
  04ec: v_mov_b32_e32 v24, 0
  04f0: s_waitcnt lgkmcnt(0)
  04f4: v_fma_f32 v37, s0, v25, 0.5
  04fc: v_fma_f32 v36, s0, v23, 0.5
  0504: s_movk_i32 s0, 0x180
  0508: image_sample_lz v[29:32], v[36:38], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_3D
  0510: s_waitcnt vmcnt(0)
  0514: v_cmp_lt_f32_e32 vcc_lo, 0, v30
  0518: v_cmp_lt_f32_e64 s2, 0, v29
  0520: v_cmp_lt_f32_e64 s0, 0, v31
  0528: v_cmp_lt_f32_e64 s1, 0, v32
  0530: s_or_b32 s2, s2, vcc_lo
  0534: s_or_b32 s0, s0, s2
  0538: s_or_b32 s0, s1, s0
  053c: s_and_saveexec_b32 s15, s0
  0540: s_cbranch_execz 0xe9                                 ; -> L_08e8
  0544: s_nop 0
  0548: s_buffer_load_dwordx8 s[32:39], s[40:43], 0x7b0
  0550: s_buffer_load_dwordx2 s[62:63], s[40:43], 0x960
  0558: s_load_dwordx8 s[24:31], s[4:5], 0x300
  0560: v_mov_b32_e32 v42, 2.0
  0564: s_mov_b32 s0, 0
  0568: s_mov_b32 s1, 0xc00000
  0570: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0578: s_mov_b32 s3, 0
  057c: s_waitcnt lgkmcnt(0)
  0580: v_fma_f32 v39, s62, v23, s32
  0588: v_fma_f32 v40, s62, v25, s33
  0590: v_fma_f32 v41, s62, v26, s34
  0598: v_fma_f32 v23, s63, v23, s36
  05a0: v_fma_f32 v33, s63, v25, s37
  05a8: v_fma_f32 v24, s63, v26, s38
  05b0: image_sample_l v[25:26], v[39:42], s[24:31], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  05b8: image_sample_l v[34:35], [v23,v33,v24,v42], s[24:31], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  05c4: v_mul_legacy_f32_e64 v23, 0x42000000, v38 clamp      ; 0x42000000=32f
  05d0: v_mov_b32_e32 v24, 0
  05d4: s_mov_b32 s0, exec_lo
  05d8: v_mul_legacy_f32_e32 v39, v23, v29
  05dc: v_mul_legacy_f32_e32 v30, v23, v30
  05e0: v_mul_legacy_f32_e32 v29, v23, v31
  05e4: v_mul_legacy_f32_e32 v41, v23, v32
  05e8: s_waitcnt vmcnt(1)
  05ec: v_fma_f32 v25, v25, 2.0, -1.0
  05f4: v_fma_f32 v26, v26, 2.0, -1.0
  05fc: s_waitcnt vmcnt(0)
  0600: v_fma_f32 v28, v34, 2.0, -1.0
  0608: v_fma_f32 v27, v35, 2.0, -1.0
  0610: v_cmpx_lt_f32_e32 0, v39
  0614: s_cbranch_execz 30                                   ; -> L_0690
  0618: v_fma_f32 v22, v38, s19, s18 clamp
  0620: v_mul_legacy_f32_e32 v45, s21, v28
  0624: v_mul_legacy_f32_e32 v35, s20, v25
  0628: v_fma_f32 v32, v13, v39, s23
  0630: v_mul_legacy_f32_e64 v23, s16, v39 clamp
  0638: v_fma_f32 v6, v15, v22, s9
  0640: v_fmac_f32_e32 v45, s53, v27
  0644: v_fma_f32 v24, v17, v22, s11
  064c: v_fma_f32 v37, v16, v22, s8
  0654: v_fmac_f32_e32 v35, s52, v26
  0658: v_fmac_f32_e32 v32, v45, v6
  065c: v_mul_legacy_f32_e32 v23, v24, v23
  0660: v_fmac_f32_e32 v32, v35, v37
  0664: v_mul_legacy_f32_e32 v24, v23, v32
  0668: v_max_f32_e32 v24, 0, v24
  066c: v_fmac_f32_e64 v39, -v24, s10
  0674: v_mul_legacy_f32_e32 v24, s10, v24
  0678: v_fma_f32 v31, |v39|, s49, s48 clamp
  0680: v_fma_f32 v31, v14, v31, s50
  0688: v_mul_legacy_f32_e32 v24, v31, v24
  068c: v_max_f32_e32 v24, 0, v24
L_0690:
  0690: s_mov_b32 exec_lo, s0
  0694: s_mov_b32 s17, exec_lo
  0698: v_cmpx_lt_f32_e32 0, v30
  069c: s_cbranch_execz 46                                   ; -> L_0758
  06a0: s_buffer_load_dwordx4 s[0:3], s[40:43], 0xc50
  06a8: s_buffer_load_dwordx16 s[24:39], s[40:43], 0xc10
  06b0: s_waitcnt lgkmcnt(0)
  06b4: s_buffer_load_dword s2, s[40:43], 0xc70
  06bc: v_sub_f32_e64 v31, s31, s27
  06c4: v_fma_f32 v32, v38, s35, s34 clamp
  06cc: v_mul_legacy_f32_e64 v33, s32, v30 clamp
  06d4: v_sub_f32_e64 v34, s29, s25
  06dc: v_sub_f32_e64 v35, s3, s39
  06e4: v_fma_f32 v31, v31, v32, s27
  06ec: v_fma_f32 v35, v35, v30, s39
  06f4: v_mul_legacy_f32_e32 v22, v31, v33
  06f8: v_sub_f32_e64 v33, s28, s24
  0700: v_fma_f32 v33, v33, v32, s24
  0708: v_fma_f32 v32, v34, v32, s25
  0710: v_mul_legacy_f32_e32 v34, s37, v28
  0714: v_fmac_f32_e32 v34, s1, v27
  0718: v_fmac_f32_e32 v35, v34, v32
  071c: v_mul_legacy_f32_e32 v32, s36, v25
  0720: v_fmac_f32_e32 v32, s0, v26
  0724: v_fmac_f32_e32 v35, v32, v33
  0728: v_mul_legacy_f32_e32 v31, v22, v35
  072c: v_max_f32_e32 v31, 0, v31
  0730: s_waitcnt lgkmcnt(0)
  0734: v_fmac_f32_e64 v30, -v31, s2
  073c: v_mul_legacy_f32_e32 v31, s2, v31
  0740: v_fma_f32 v23, |v30|, s49, s48 clamp
  0748: v_fma_f32 v30, v14, v23, s50
  0750: v_mul_legacy_f32_e32 v30, v30, v31
  0754: v_max_f32_e32 v24, v24, v30
L_0758:
  0758: s_mov_b32 exec_lo, s17
  075c: s_mov_b32 s17, exec_lo
  0760: v_cmpx_lt_f32_e32 0, v29
  0764: s_cbranch_execz 46                                   ; -> L_0820
  0768: s_buffer_load_dwordx4 s[0:3], s[40:43], 0xcc0
  0770: s_buffer_load_dwordx16 s[24:39], s[40:43], 0xc80
  0778: s_waitcnt lgkmcnt(0)
  077c: s_buffer_load_dword s2, s[40:43], 0xce0
  0784: v_sub_f32_e64 v30, s31, s27
  078c: v_fma_f32 v31, v38, s35, s34 clamp
  0794: v_mul_legacy_f32_e64 v32, s32, v29 clamp
  079c: v_sub_f32_e64 v33, s29, s25
  07a4: v_sub_f32_e64 v34, s3, s39
  07ac: v_fma_f32 v30, v30, v31, s27
  07b4: v_fma_f32 v34, v34, v29, s39
  07bc: v_mul_legacy_f32_e32 v23, v30, v32
  07c0: v_sub_f32_e64 v32, s28, s24
  07c8: v_fma_f32 v32, v32, v31, s24
  07d0: v_fma_f32 v31, v33, v31, s25
  07d8: v_mul_legacy_f32_e32 v33, s37, v28
  07dc: v_fmac_f32_e32 v33, s1, v27
  07e0: v_fmac_f32_e32 v34, v33, v31
  07e4: v_mul_legacy_f32_e32 v31, s36, v25
  07e8: v_fmac_f32_e32 v31, s0, v26
  07ec: v_fmac_f32_e32 v34, v31, v32
  07f0: v_mul_legacy_f32_e32 v30, v23, v34
  07f4: v_max_f32_e32 v30, 0, v30
  07f8: s_waitcnt lgkmcnt(0)
  07fc: v_fmac_f32_e64 v29, -v30, s2
  0804: v_mul_legacy_f32_e32 v30, s2, v30
  0808: v_fma_f32 v29, |v29|, s49, s48 clamp
  0810: v_fma_f32 v29, v14, v29, s50
  0818: v_mul_legacy_f32_e32 v29, v29, v30
  081c: v_max_f32_e32 v24, v24, v29
L_0820:
  0820: s_mov_b32 exec_lo, s17
  0824: s_mov_b32 s17, exec_lo
  0828: v_cmpx_lt_f32_e32 0, v41
  082c: s_cbranch_execz 46                                   ; -> L_08e8
  0830: s_buffer_load_dwordx4 s[0:3], s[40:43], 0xd30
  0838: s_buffer_load_dwordx16 s[24:39], s[40:43], 0xcf0
  0840: s_waitcnt lgkmcnt(0)
  0844: s_buffer_load_dword s2, s[40:43], 0xd50
  084c: v_fma_f32 v32, v38, s35, s34 clamp
  0854: v_sub_f32_e64 v31, s29, s25
  085c: v_sub_f32_e64 v29, s31, s27
  0864: v_mul_legacy_f32_e32 v28, s37, v28
  0868: v_mul_legacy_f32_e64 v30, s32, v41 clamp
  0870: v_fma_f32 v22, v31, v32, s25
  0878: v_sub_f32_e64 v31, s3, s39
  0880: v_fma_f32 v29, v29, v32, s27
  0888: v_fmac_f32_e32 v28, s1, v27
  088c: v_fma_f32 v31, v31, v41, s39
  0894: v_mul_legacy_f32_e32 v29, v29, v30
  0898: v_sub_f32_e64 v30, s28, s24
  08a0: v_fmac_f32_e32 v31, v28, v22
  08a4: v_mul_legacy_f32_e32 v28, s36, v25
  08a8: v_fma_f32 v33, v30, v32, s24
  08b0: v_fmac_f32_e32 v28, s0, v26
  08b4: v_fmac_f32_e32 v31, v28, v33
  08b8: v_mul_legacy_f32_e32 v22, v29, v31
  08bc: v_max_f32_e32 v22, 0, v22
  08c0: s_waitcnt lgkmcnt(0)
  08c4: v_fmac_f32_e64 v41, -v22, s2
  08cc: v_mul_legacy_f32_e32 v22, s2, v22
  08d0: v_fma_f32 v23, |v41|, s49, s48 clamp
  08d8: v_fma_f32 v23, v14, v23, s50
  08e0: v_mul_legacy_f32_e32 v22, v23, v22
  08e4: v_max_f32_e32 v24, v24, v22
L_08e8:
  08e8: s_mov_b32 exec_lo, s15
  08ec: s_buffer_load_dwordx4 s[0:3], s[40:43], 0x3b0
  08f4: v_max_f32_e64 v22, v24, v24 clamp
  08fc: s_waitcnt lgkmcnt(0)
  0900: v_mul_legacy_f32_e32 v27, s0, v22
  0904: v_mul_legacy_f32_e32 v28, s1, v22
  0908: v_mul_legacy_f32_e32 v24, s2, v22
  090c: s_nop 0
L_0910:
  0910: s_mov_b32 exec_lo, s14
  0914: v_mul_legacy_f32_e32 v22, v18, v27
  0918: v_mul_legacy_f32_e32 v23, v18, v28
  091c: v_mul_legacy_f32_e32 v25, v18, v24
  0920: v_cmp_gt_f32_e32 vcc_lo, 0, v8
  0924: v_fma_f32 v26, v10, v11, v5
  092c: v_exp_f32_e32 v22, v22
  0930: v_exp_f32_e32 v23, v23
  0934: v_exp_f32_e32 v25, v25
  0938: v_max3_f32 v25, v22, v23, v25
  0940: v_mul_legacy_f32_e32 v22, 0x3ea8f5c3, v28            ; 0x3ea8f5c3=0.33f
  0948: v_mul_legacy_f32_e32 v23, v10, v11
  094c: v_add_f32_e32 v10, 1.0, v10
  0950: v_cmp_gt_f32_e64 s0, 0x3f7d70a4, v25                 ; 0x3f7d70a4=0.99f
  095c: v_fmac_f32_e32 v22, 0x3ea8f5c3, v27                  ; 0x3ea8f5c3=0.33f
  0964: v_mul_legacy_f32_e32 v12, v25, v12
  0968: s_and_b32 vcc_lo, vcc_lo, s0
  096c: v_fmac_f32_e32 v22, 0x3ea8f5c3, v24                  ; 0x3ea8f5c3=0.33f
  0974: v_cndmask_b32_e32 v8, v8, v26, vcc_lo
  0978: v_add_f32_e32 v24, 1.0, v9
  097c: v_cmp_ge_f32_e64 s0, v10, v7
  0984: v_cmp_ge_f32_e64 s1, 0x3c23d70a, v12                 ; 0x3c23d70a=0.01f
  0990: v_add_f32_e32 v25, v22, v43
  0994: v_cmp_lg_f32_e32 vcc_lo, 0, v8
  0998: s_or_b32 s0, s1, s0
  099c: v_cndmask_b32_e32 v9, v9, v24, vcc_lo
  09a0: v_cndmask_b32_e32 v43, v43, v25, vcc_lo
  09a4: s_and_saveexec_b32 s0, s0
  09a8: s_andn2_b32 s13, s13, exec_lo
  09ac: s_cbranch_scc1 -342                                  ; -> L_0458
  09b0: s_mov_b32 exec_lo, s12
  09b4: v_rcp_f32_e32 v2, v9
  09b8: v_cmp_lt_f32_e32 vcc_lo, 0, v9
  09bc: v_mul_legacy_f32_e32 v15, v23, v22
  09c0: v_mul_legacy_f32_e32 v2, v43, v2
  09c4: v_cndmask_b32_e32 v14, v43, v2, vcc_lo
  09c8: v_mul_legacy_f32_e32 v5, v14, v8
L_09cc:
  09cc: s_mov_b32 exec_lo, s47
  09d0: v_mov_b32_e32 v13, v5
L_09d4:
  09d4: s_mov_b32 exec_lo, s45
  09d8: s_load_dwordx8 s[0:7], s[56:57], null
  09e0: v_mov_b32_e32 v16, 0
  09e4: s_waitcnt lgkmcnt(0)
  09e8: image_store v[13:16], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  09f0: s_endpgm
