; ============================================================================
; SHADER: shadowmask:CS_GenerateShadowMasksCheckerboard_SampleHairScreenSpace_5e982407_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x82ac (33092B, header) | INSNS: 5756 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (36 entries):
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=21 sgpr=s0  tbl_off=0x000 (  0) reg= 20 stride=0 dw=4
;   sampler root=immediate_sampler slot= 0 sgpr=s0  tbl_off=0x000 (  0) reg= 16 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 22 stride=136 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x038 ( 56) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg=124 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d8 (216) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg=125 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x150 (336) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x170 (368) reg=128 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b0 (432) reg=120 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x248 (584) reg=115 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg=117 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x368 (872) reg=122 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x370 (880) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x3e0 (992) reg= 60 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x3e8 (1000) reg=118 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x448 (1096) reg= 50 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x490 (1168) reg=116 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x4f0 (1264) reg=119 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x570 (1392) reg=  6 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x590 (1424) reg=  5 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 72 stride=8 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 87 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 85 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 31 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 48 stride=12 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 43 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 44 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg= 38 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg= 18 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=114 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=319 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=158 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=382 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=343 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=87 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=85 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=31 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=380 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=72 tbl_off=0x018
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s25, exec_lo
  0018: s_wqm_b32 exec_lo, exec_lo
  001c: s_mov_b32 s26, s5
  0020: s_mov_b32 s27, 0
  0024: s_mov_b32 s24, s7
  0028: s_load_dwordx8 s[12:19], s[26:27], 0xa0
  0030: v_lshl_add_u32 v5, s24, 2, v0
  0038: v_lshl_add_u32 v17, s8, 3, v1
  0040: s_mov_b32 s5, 0
  0044: s_load_dwordx4 s[0:3], s[4:5], 0x300
  004c: v_bfe_u32 v6, v5, 3, 28
  0054: v_lshrrev_b32_e32 v7, 4, v17
  0058: s_waitcnt lgkmcnt(0)
  005c: image_load v6, v[6:7], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0064: s_buffer_load_dword s0, s[0:3], 0x5f0
  006c: s_waitcnt lgkmcnt(0)
  0070: v_add_nc_u32_e32 v4, s0, v17
  0074: v_and_b32_e32 v4, 1, v4
  0078: v_lshl_or_b32 v18, v5, 1, v4
  0080: s_waitcnt vmcnt(0)
  0084: v_and_b32_e32 v6, 64, v6
  0088: v_cmpx_eq_u32_e32 0, v6
  008c: s_cbranch_execz 0x202c                               ; -> L_8140
  0090: s_load_dwordx8 s[12:19], s[26:27], 0xc0
  0098: v_bfe_u32 v5, v5, 2, 29
  00a0: v_lshrrev_b32_e32 v6, 3, v17
  00a4: s_and_b32 s0, s25, exec_lo
  00a8: s_and_b32 s1, s25, exec_lo
  00ac: s_ff1_i32_b32 s0, s0
  00b0: s_ff1_i32_b32 s1, s1
  00b4: v_readlane_b32 s92, v6, s0
  00bc: v_readlane_b32 s93, v5, s1
  00c4: v_mov_b32_e32 v7, 0
  00c8: v_mov_b32_e32 v6, s92
  00cc: v_mov_b32_e32 v5, s93
  00d0: s_waitcnt lgkmcnt(0)
  00d4: image_load v5, v[5:7], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  00dc: s_waitcnt vmcnt(0)
  00e0: v_readfirstlane_b32 s9, v5
  00e4: s_cmp_eq_u32 s9, -1
  00e8: s_cbranch_scc1 0x2015                                ; -> L_8140
  00ec: s_load_dwordx4 s[0:3], s[26:27], 0x80
  00f4: v_cvt_f32_u32_e32 v41, v18
  00f8: v_cvt_f32_u32_e32 v40, v17
  00fc: s_waitcnt lgkmcnt(0)
  0100: s_buffer_load_dwordx4 s[88:91], s[0:3], 68
  0108: s_waitcnt lgkmcnt(0)
  010c: v_cmp_le_f32_e32 vcc_lo, s88, v41
  0110: s_mov_b32 null, 0
  0114: v_cmp_le_f32_e64 s0, s89, v40
  011c: s_or_b32 s0, vcc_lo, s0
  0120: s_xor_b32 s0, s0, -1
  0124: s_and_saveexec_b32 s0, s0
  0128: s_cbranch_execz 0x2005                               ; -> L_8140
  012c: s_load_dwordx8 s[52:59], s[4:5], 0x6c0
  0134: s_load_dwordx8 s[36:43], s[4:5], 0x13c0
  013c: s_load_dwordx8 s[44:51], s[4:5], 0xfa0
  0144: s_load_dwordx8 s[60:67], s[4:5], 0xbc0
  014c: s_load_dwordx8 s[68:75], s[4:5], 0x1240
  0154: s_load_dwordx8 s[76:83], s[4:5], 0x920
  015c: s_load_dwordx8 s[28:35], s[4:5], 0xf80
  0164: s_load_dwordx4 s[84:87], s[4:5], 0x1640
  016c: s_load_dwordx4 s[0:3], s[26:27], 0x80
  0174: v_add_f32_e32 v7, 0.5, v40
  0178: v_add_f32_e32 v6, 0.5, v41
  017c: v_lshlrev_b32_e32 v5, 1, v0
  0180: v_lshlrev_b32_e32 v23, 3, v1
  0184: v_mov_b32_e32 v24, 0
  0188: v_add_f32_e32 v9, v7, v7
  018c: v_add_f32_e32 v8, v6, v6
  0190: s_mov_b32 s7, 0
  0194: s_waitcnt lgkmcnt(0)
  0198: s_buffer_load_dwordx2 s[10:11], s[0:3], 76
  01a0: s_buffer_load_dword s94, s[84:87], 0x88
  01a8: s_waitcnt lgkmcnt(0)
  01ac: v_fma_f32 v9, -v9, s11, 1.0
  01b4: s_lshl_b32 s12, s94, 2
  01b8: v_fma_f32 v8, v8, s10, -1.0
  01c0: s_andn2_b32 s95, 4, s12
  01c4: s_buffer_load_dwordx8 s[12:19], s[0:3], 8
  01cc: s_buffer_load_dwordx4 s[20:23], s[0:3], 40
  01d4: s_mov_b32 s2, 0x40b84a12                             ; 0x40b84a12=5.759042f
  01dc: s_waitcnt lgkmcnt(0)
  01e0: v_fma_f32 v11, s15, v9, s16
  01e8: v_fma_f32 v13, s18, v9, s19
  01f0: v_fma_f32 v47, s21, v9, s22
  01f8: v_fmac_f32_e32 v11, s14, v8
  01fc: v_fmac_f32_e32 v13, s17, v8
  0200: v_fmac_f32_e32 v47, s20, v8
  0204: image_load v8, [v18,v17], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0210: s_waitcnt vmcnt(0)
  0214: v_and_b32_e32 v10, 0x7fffffff, v8
  021c: image_load v19, [v18,v17], s[52:59] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  0228: image_load v8, [v18,v17], s[76:83] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  0234: image_load v[14:16], [v18,v17], s[68:75] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  0240: image_load v[20:22], [v18,v17], s[60:67] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  024c: image_load v[36:39], [v18,v17], s[44:51] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0258: image_load v[29:32], [v18,v17], s[36:43] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0264: s_waitcnt vmcnt(4)
  0268: v_mul_legacy_f32_e32 v8, 0x437f0000, v8              ; 0x437f0000=255f
  0270: s_waitcnt vmcnt(3)
  0274: v_mul_legacy_f32_e32 v9, 0x437f0000, v15             ; 0x437f0000=255f
  027c: v_cvt_u32_f32_e32 v8, v8
  0280: v_cvt_u32_f32_e32 v9, v9
  0284: v_and_b32_e32 v35, 31, v8
  0288: v_lshrrev_b32_e32 v8, 7, v8
  028c: v_and_b32_e32 v8, 1, v8
  0290: v_cmp_eq_u32_e64 s0, 1, v8
  0298: v_mul_legacy_f32_e32 v8, 0x437f0000, v14             ; 0x437f0000=255f
  02a0: v_mul_legacy_f32_e32 v14, 0x437f0000, v16            ; 0x437f0000=255f
  02a8: v_cvt_u32_f32_e32 v8, v8
  02ac: v_lshl_or_b32 v8, v9, 8, v8
  02b4: v_cvt_u32_f32_e32 v9, v14
  02b8: v_lshl_or_b32 v9, v9, 16, v8
  02c0: v_and_b32_e32 v8, 0xfff, v8
  02c8: v_bfe_u32 v9, v9, 12, 12
  02d0: v_cvt_f32_u32_e32 v8, v8
  02d4: v_cvt_f32_u32_e32 v9, v9
  02d8: v_fma_f32 v8, 0x3a000801, v8, -1.0                   ; 0x3a000801=0.0004884005f
  02e4: v_fma_f32 v9, 0x3a000801, v9, -1.0                   ; 0x3a000801=0.0004884005f
  02f0: v_sub_f32_e64 v14, 1.0, |v8|
  02f8: v_cmp_le_f32_e32 vcc_lo, 0, v8
  02fc: v_cmp_le_f32_e64 s1, 0, v9
  0304: v_sub_f32_e64 v14, v14, |v9|
  030c: v_max_f32_e64 v15, -v14, -v14 clamp
  0314: v_cndmask_b32_e64 v27, v15, -v15, vcc_lo
  031c: v_cndmask_b32_e64 v15, v15, -v15, s1
  0324: s_load_dwordx4 s[36:39], s[4:5], 0x300
  032c: v_add_f32_e32 v8, v27, v8
  0330: v_add_f32_e32 v9, v15, v9
  0334: v_mul_legacy_f32_e32 v15, v9, v9
  0338: v_fmac_f32_e32 v15, v8, v8
  033c: v_fmac_f32_e32 v15, v14, v14
  0340: s_waitcnt lgkmcnt(0)
  0344: s_buffer_load_dword s1, s[36:39], 0x134
  034c: v_rsq_f32_e32 v15, v15
  0350: v_mul_legacy_f32_e32 v26, v8, v15
  0354: v_mul_legacy_f32_e32 v27, v9, v15
  0358: s_waitcnt vmcnt(1)
  035c: v_fma_f32 v8, v36, 2.0, -1.0
  0364: v_fma_f32 v9, v36, s2, 0xc0384a12                    ; 0xc0384a12=-2.879521f
  0370: v_mul_legacy_f32_e32 v28, v15, v14
  0374: v_mul_legacy_f32_e32 v14, 0x437f0000, v39            ; 0x437f0000=255f
  037c: v_mul_legacy_f32_e64 v8, v9, |v8|
  0384: v_cvt_u32_f32_e32 v14, v14
  0388: s_waitcnt lgkmcnt(0)
  038c: v_mul_legacy_f32_e32 v9, s1, v8
  0390: v_mul_legacy_f32_e32 v8, 0x437f0000, v38             ; 0x437f0000=255f
  0398: s_mov_b32 s1, exec_lo
  039c: v_cvt_u32_f32_e32 v8, v8
  03a0: v_lshl_or_b32 v8, v14, 8, v8
  03a8: v_cmpx_ne_u32_e32 0, v35
  03ac: s_cbranch_execz 0x81                                 ; -> L_05b4
  03b0: v_mov_b32_e32 v24, 1
  03b4: s_mov_b32 s2, exec_lo
  03b8: v_cmpx_ne_u32_e32 1, v35
  03bc: s_cbranch_execz 0x7d                                 ; -> L_05b4
  03c0: v_mov_b32_e32 v24, 4
  03c4: s_mov_b32 s3, exec_lo
  03c8: v_cmpx_ne_u32_e32 2, v35
  03cc: s_cbranch_execz 0x79                                 ; -> L_05b4
  03d0: v_mov_b32_e32 v24, 2
  03d4: s_mov_b32 s10, exec_lo
  03d8: v_cmpx_ne_u32_e32 3, v35
  03dc: s_cbranch_execz 0x75                                 ; -> L_05b4
  03e0: v_mov_b32_e32 v24, 64
  03e4: s_mov_b32 s11, exec_lo
  03e8: v_cmpx_ne_u32_e32 4, v35
  03ec: s_cbranch_execz 0x71                                 ; -> L_05b4
  03f0: v_mov_b32_e32 v24, 16
  03f4: s_mov_b32 s23, exec_lo
  03f8: v_cmpx_ne_u32_e32 5, v35
  03fc: s_cbranch_execz 0x6d                                 ; -> L_05b4
  0400: v_mov_b32_e32 v24, 0x80
  0408: s_mov_b32 s36, exec_lo
  040c: v_cmpx_ne_u32_e32 6, v35
  0410: s_cbranch_execz 0x68                                 ; -> L_05b4
  0414: v_mov_b32_e32 v24, 8
  0418: s_mov_b32 s37, exec_lo
  041c: v_cmpx_ne_u32_e32 7, v35
  0420: s_cbranch_execz 0x64                                 ; -> L_05b4
  0424: v_mov_b32_e32 v24, 0x1000
  042c: s_mov_b32 s38, exec_lo
  0430: v_cmpx_ne_u32_e32 8, v35
  0434: s_cbranch_execz 95                                   ; -> L_05b4
  0438: v_mov_b32_e32 v24, 0x200
  0440: s_mov_b32 s39, exec_lo
  0444: v_cmpx_ne_u32_e32 9, v35
  0448: s_cbranch_execz 90                                   ; -> L_05b4
  044c: v_mov_b32_e32 v24, 0x4000
  0454: s_mov_b32 s40, exec_lo
  0458: v_cmpx_ne_u32_e32 10, v35
  045c: s_cbranch_execz 85                                   ; -> L_05b4
  0460: v_mov_b32_e32 v24, 0x8000
  0468: s_mov_b32 s41, exec_lo
  046c: v_cmpx_ne_u32_e32 11, v35
  0470: s_cbranch_execz 80                                   ; -> L_05b4
  0474: v_mov_b32_e32 v24, 0x18000
  047c: s_mov_b32 s42, exec_lo
  0480: v_cmpx_ne_u32_e32 12, v35
  0484: s_cbranch_execz 75                                   ; -> L_05b4
  0488: v_mov_b32_e32 v24, 0x40000
  0490: s_mov_b32 s43, exec_lo
  0494: v_cmpx_ne_u32_e32 28, v35
  0498: s_cbranch_execz 70                                   ; -> L_05b4
  049c: v_mov_b32_e32 v24, 0x2020
  04a4: s_mov_b32 s44, exec_lo
  04a8: v_cmpx_ne_u32_e32 29, v35
  04ac: s_cbranch_execz 65                                   ; -> L_05b4
  04b0: v_mov_b32_e32 v24, 5
  04b4: s_mov_b32 s45, exec_lo
  04b8: v_cmpx_ne_u32_e32 13, v35
  04bc: s_cbranch_execz 61                                   ; -> L_05b4
  04c0: v_mov_b32_e32 v24, 0x8001
  04c8: s_mov_b32 s46, exec_lo
  04cc: v_cmpx_ne_u32_e32 14, v35
  04d0: s_cbranch_execz 56                                   ; -> L_05b4
  04d4: v_mov_b32_e32 v24, 0x18001
  04dc: s_mov_b32 s47, exec_lo
  04e0: v_cmpx_ne_u32_e32 15, v35
  04e4: s_cbranch_execz 51                                   ; -> L_05b4
  04e8: v_mov_b32_e32 v24, 3
  04ec: s_mov_b32 s48, exec_lo
  04f0: v_cmpx_ne_u32_e32 16, v35
  04f4: s_cbranch_execz 47                                   ; -> L_05b4
  04f8: v_mov_b32_e32 v24, 0x1001
  0500: s_mov_b32 s49, exec_lo
  0504: v_cmpx_ne_u32_e32 17, v35
  0508: s_cbranch_execz 42                                   ; -> L_05b4
  050c: v_mov_b32_e32 v24, 12
  0510: s_mov_b32 s50, exec_lo
  0514: v_cmpx_ne_u32_e32 18, v35
  0518: s_cbranch_execz 38                                   ; -> L_05b4
  051c: v_mov_b32_e32 v24, 44
  0520: s_mov_b32 s51, exec_lo
  0524: v_cmpx_ne_u32_e32 19, v35
  0528: s_cbranch_execz 34                                   ; -> L_05b4
  052c: v_mov_b32_e32 v24, 10
  0530: s_mov_b32 s52, exec_lo
  0534: v_cmpx_ne_u32_e32 20, v35
  0538: s_cbranch_execz 30                                   ; -> L_05b4
  053c: v_mov_b32_e32 v24, 0x422
  0544: s_mov_b32 s53, exec_lo
  0548: v_cmpx_ne_u32_e32 21, v35
  054c: s_cbranch_execz 25                                   ; -> L_05b4
  0550: v_mov_b32_e32 v24, 0x622
  0558: s_mov_b32 s54, exec_lo
  055c: v_cmpx_ne_u32_e32 22, v35
  0560: s_cbranch_execz 20                                   ; -> L_05b4
  0564: v_mov_b32_e32 v24, 0x240
  056c: s_mov_b32 s55, exec_lo
  0570: v_cmpx_ne_u32_e32 23, v35
  0574: s_cbranch_execz 15                                   ; -> L_05b4
  0578: v_mov_b32_e32 v24, 0x8040
  0580: s_mov_b32 s56, exec_lo
  0584: v_cmpx_ne_u32_e32 24, v35
  0588: v_mov_b32_e32 v24, 0x8200
  0590: s_mov_b32 s57, exec_lo
  0594: v_cmpx_ne_u32_e32 25, v35
  0598: v_cmp_eq_u32_e32 vcc_lo, 27, v35
  059c: v_cndmask_b32_e64 v14, 0, 0x21010, vcc_lo
  05a8: v_cmp_ne_u32_e32 vcc_lo, 26, v35
  05ac: v_cndmask_b32_e32 v24, 0x21000, v14, vcc_lo
L_05b4:
  05b4: s_mov_b32 exec_lo, s1
  05b8: v_cvt_f32_i32_e32 v14, v18
  05bc: v_add_f32_e64 v15, s88, -1.0
  05c4: v_add_f32_e64 v16, s89, -1.0
  05cc: v_cvt_f32_i32_e32 v33, v17
  05d0: v_add_f32_e64 v25, s13, 1.0
  05d8: v_mov_b32_e32 v38, v22
  05dc: v_cmp_eq_f32_e32 vcc_lo, v14, v15
  05e0: v_cvt_i32_f32_e32 v39, v16
  05e4: v_cvt_i32_f32_e32 v15, v15
  05e8: v_add_f32_e64 v14, v14, 0.5 mul:2
  05f0: v_sub_f32_e32 v10, v25, v10
  05f4: v_cndmask_b32_e64 v34, 1, -1, vcc_lo
  05fc: v_cmp_eq_f32_e32 vcc_lo, v33, v16
  0600: v_med3_i32 v44, v17, 0, v39
  0608: v_med3_i32 v45, v18, 0, v15
  0610: v_add_f32_e64 v33, v33, 0.5 mul:2
  0618: v_add_nc_u32_e32 v46, v34, v18
  061c: v_cndmask_b32_e64 v16, 1, -1, vcc_lo
  0624: v_rcp_f32_e32 v10, v10
  0628: v_fma_f32 v14, v14, s90, -1.0
  0630: v_fma_f32 v33, -v33, s91, 1.0
  0638: v_med3_i32 v43, v46, 0, v15
  0640: v_add_nc_u32_e32 v42, v16, v17
  0644: v_cmp_ne_u32_e32 vcc_lo, v34, v16
  0648: s_add_i32 s69, s95, 4
  064c: s_mov_b32 s13, exec_lo
  0650: v_med3_i32 v46, v42, 0, v39
  0658: image_load v39, v[43:44], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0660: v_mul_legacy_f32_e32 v10, s12, v10
  0664: image_load v15, v[45:46], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  066c: v_cvt_f32_i32_e64 v45, v34 mul:2
  0674: v_cvt_f32_i32_e64 v43, v16 mul:2
  067c: v_fma_f32 v44, s15, v33, s16
  0684: v_fma_f32 v46, s21, v33, s22
  068c: v_mul_legacy_f32_e32 v11, v10, v11
  0690: v_fma_f32 v42, v45, s90, v14
  0698: v_fma_f32 v45, s18, v33, s19
  06a0: v_fmac_f32_e64 v33, -v43, s91
  06a8: v_mul_legacy_f32_e32 v12, v10, v47
  06ac: v_mul_legacy_f32_e32 v13, v10, v13
  06b0: v_fmac_f32_e32 v44, s14, v42
  06b4: v_fmac_f32_e32 v45, s17, v42
  06b8: v_fma_f32 v43, s15, v33, s16
  06c0: v_fmac_f32_e32 v46, s20, v42
  06c4: v_fma_f32 v42, s21, v33, s22
  06cc: v_fma_f32 v33, s18, v33, s19
  06d4: v_cndmask_b32_e64 v16, 1.0, -1.0, vcc_lo
  06dc: v_fmac_f32_e32 v43, s14, v14
  06e0: v_sub_f32_e32 v34, 1.0, v37
  06e4: v_fmac_f32_e32 v42, s20, v14
  06e8: v_fmac_f32_e32 v33, s17, v14
  06ec: v_and_b32_e32 v37, 0x80, v24
  06f4: s_waitcnt vmcnt(1)
  06f8: v_sub_f32_e64 v39, v25, |v39|
  0700: s_waitcnt vmcnt(0)
  0704: v_sub_f32_e64 v15, v25, |v15|
  070c: v_rcp_f32_e32 v39, v39
  0710: v_rcp_f32_e32 v15, v15
  0714: v_mul_legacy_f32_e32 v39, s12, v39
  0718: v_mul_legacy_f32_e32 v15, s12, v15
  071c: v_fma_f32 v46, v46, v39, -v12
  0724: v_fma_f32 v14, v44, v39, -v11
  072c: v_fma_f32 v39, v45, v39, -v13
  0734: v_fma_f32 v43, v43, v15, -v11
  073c: v_fma_f32 v45, v42, v15, -v12
  0744: v_fma_f32 v15, v33, v15, -v13
  074c: v_mul_legacy_f32_e32 v44, v43, v46
  0750: v_mul_legacy_f32_e32 v33, v45, v39
  0754: v_fma_f32 v42, v45, v14, -v44
  075c: v_mul_legacy_f32_e32 v14, v15, v14
  0760: v_fma_f32 v15, v15, v46, -v33
  0768: v_mul_legacy_f32_e32 v33, v42, v42
  076c: v_fma_f32 v14, v43, v39, -v14
  0774: v_fmac_f32_e32 v33, v15, v15
  0778: v_fmac_f32_e32 v33, v14, v14
  077c: v_rsq_f32_e32 v33, v33
  0780: v_mul_legacy_f32_e32 v16, v33, v16
  0784: v_mul_legacy_f32_e32 v39, v16, v42
  0788: v_mul_legacy_f32_e32 v15, v16, v15
  078c: v_mul_legacy_f32_e32 v16, v16, v14
  0790: v_mul_legacy_f32_e32 v33, v39, v39
  0794: v_fmac_f32_e32 v33, v15, v15
  0798: v_fmac_f32_e32 v33, v16, v16
  079c: v_rsq_f32_e32 v42, v33
  07a0: v_and_b32_e32 v33, 7, v19
  07a4: v_cmp_eq_u32_e32 vcc_lo, 4, v33
  07a8: v_mul_legacy_f32_e32 v14, v15, v42
  07ac: v_mul_legacy_f32_e32 v15, v39, v42
  07b0: v_mul_legacy_f32_e32 v16, v16, v42
  07b4: s_and_b32 s70, vcc_lo, s0
  07b8: v_cmpx_eq_u32_e32 0, v37
  07bc: s_cbranch_execz 0x21f                                ; -> L_103c
  07c0: v_and_b32_e32 v37, 0x2400, v24
  07c8: s_mov_b32 s14, exec_lo
  07cc: v_cmpx_eq_u32_e32 0, v37
  07d0: s_cbranch_execz 0x8a                                 ; -> L_09fc
  07d4: v_and_b32_e32 v20, 5, v24
  07d8: s_mov_b32 s2, exec_lo
  07dc: v_cmpx_eq_u32_e32 5, v20
  07e0: v_mov_b32_e32 v20, 0
  07e4: v_mov_b32_e32 v42, v24
  07e8: s_andn2_b32 exec_lo, s2, exec_lo
  07ec: s_cbranch_execz 0x81                                 ; -> L_09f4
  07f0: v_and_b32_e32 v20, 0x8001, v24
  07f8: s_mov_b32 s3, exec_lo
  07fc: v_cmpx_eq_u32_e32 0x8001, v20
  0804: v_mov_b32_e32 v20, 0
  0808: v_mov_b32_e32 v42, v24
  080c: s_andn2_b32 exec_lo, s3, exec_lo
  0810: s_cbranch_execz 0x78                                 ; -> L_09f4
  0814: v_and_b32_e32 v20, 3, v24
  0818: s_mov_b32 s10, exec_lo
  081c: v_cmpx_eq_u32_e32 3, v20
  0820: v_mov_b32_e32 v20, 0
  0824: v_mov_b32_e32 v42, v24
  0828: s_andn2_b32 exec_lo, s10, exec_lo
  082c: s_cbranch_execz 0x71                                 ; -> L_09f4
  0830: v_and_b32_e32 v20, 0x1001, v24
  0838: s_mov_b32 s11, exec_lo
  083c: v_cmpx_eq_u32_e32 0x1001, v20
  0844: v_mov_b32_e32 v20, 0
  0848: v_mov_b32_e32 v42, v24
  084c: s_andn2_b32 exec_lo, s11, exec_lo
  0850: s_cbranch_execz 0x68                                 ; -> L_09f4
  0854: v_and_b32_e32 v20, 12, v24
  0858: s_mov_b32 s15, exec_lo
  085c: v_cmpx_eq_u32_e32 12, v20
  0860: v_or_b32_e32 v35, 16, v24
  0864: v_cmp_lt_f32_e64 s0, 0, v22
  086c: v_cndmask_b32_e64 v42, v24, v35, s0
  0874: s_andn2_b32 exec_lo, s15, exec_lo
  0878: s_cbranch_execz 92                                   ; -> L_09ec
  087c: v_and_b32_e32 v20, 10, v24
  0880: s_mov_b32 s16, exec_lo
  0884: v_cmpx_eq_u32_e32 10, v20
  0888: v_or_b32_e32 v35, 16, v24
  088c: v_cmp_lt_f32_e64 s0, 0, v22
  0894: v_cndmask_b32_e64 v42, v24, v35, s0
  089c: s_andn2_b32 exec_lo, s16, exec_lo
  08a0: s_cbranch_execz 82                                   ; -> L_09ec
  08a4: v_and_b32_e32 v21, 0x8040, v24
  08ac: v_mov_b32_e32 v20, 0
  08b0: v_mov_b32_e32 v42, v24
  08b4: s_mov_b32 s17, exec_lo
  08b8: v_cmpx_ne_u32_e32 0x8040, v21
  08c0: s_cbranch_execz 72                                   ; -> L_09e4
  08c4: v_and_b32_e32 v20, 0x1000, v24
  08cc: s_mov_b32 s18, exec_lo
  08d0: v_cmpx_eq_u32_e32 0, v20
  08d4: s_cbranch_execz 44                                   ; -> L_0988
  08d8: v_and_b32_e32 v20, 16, v24
  08dc: s_mov_b32 s19, exec_lo
  08e0: v_cmpx_eq_u32_e32 0, v20
  08e4: s_cbranch_execz 24                                   ; -> L_0948
  08e8: v_and_b32_e32 v21, 0x4200, v24
  08f0: v_mov_b32_e32 v20, 0
  08f4: v_mov_b32_e32 v42, v24
  08f8: s_mov_b32 s20, exec_lo
  08fc: v_cmpx_eq_u32_e32 0, v21
  0900: s_cbranch_execz 16                                   ; -> L_0944
  0904: v_and_b32_e32 v20, 1, v24
  0908: s_mov_b32 s21, exec_lo
  090c: v_cmpx_eq_u32_e32 0, v20
  0910: v_cmp_ne_u32_e64 s0, 0, v24
  0918: v_cmp_lt_f32_e64 s1, 0, v22
  0920: v_or_b32_e32 v21, 16, v24
  0924: s_and_b32 s0, s1, s0
  0928: v_cndmask_b32_e64 v20, 0, v22, s0
  0930: v_cndmask_b32_e64 v42, v24, v21, s0
  0938: s_andn2_b32 exec_lo, s21, exec_lo
  093c: v_mov_b32_e32 v20, 0
  0940: v_mov_b32_e32 v42, v24
L_0944:
  0944: s_mov_b32 exec_lo, s20
L_0948:
  0948: s_andn2_b32 exec_lo, s19, exec_lo
  094c: s_cbranch_execz 13                                   ; -> L_0984
  0950: s_mov_b32 s0, exec_lo
  0954: v_cmpx_eq_u32_e32 27, v35
  0958: v_mul_legacy_f32_e32 v20, 0x437f0000, v22            ; 0x437f0000=255f
  0960: v_cvt_u32_f32_e32 v20, v20
  0964: v_bfe_u32 v20, v20, 4, 4
  096c: v_cvt_f32_ubyte0_e32 v20, v20
  0970: v_mul_legacy_f32_e32 v38, 0x3d888889, v20            ; 0x3d888889=0.06666667f
  0978: s_mov_b32 exec_lo, s0
  097c: v_mov_b32_e32 v42, v24
  0980: v_mov_b32_e32 v20, v38
L_0984:
  0984: s_mov_b32 exec_lo, s19
L_0988:
  0988: s_andn2_b32 exec_lo, s18, exec_lo
  098c: s_cbranch_execz 21                                   ; -> L_09e4
  0990: v_and_b32_e32 v20, 0x20000, v24
  0998: v_and_b32_e32 v21, 16, v24
  099c: v_cmp_eq_u32_e64 s1, 0, v20
  09a4: v_cmp_eq_u32_e64 s0, 0, v21
  09ac: v_mov_b32_e32 v20, 0
  09b0: s_or_b32 s0, s1, s0
  09b4: s_xor_b32 s0, s0, -1
  09b8: s_and_saveexec_b32 s0, s0
  09bc: v_mul_legacy_f32_e32 v20, 0x437f0000, v22            ; 0x437f0000=255f
  09c4: v_cvt_u32_f32_e32 v20, v20
  09c8: v_bfe_u32 v20, v20, 4, 4
  09d0: v_cvt_f32_ubyte0_e32 v20, v20
  09d4: v_mul_legacy_f32_e32 v20, 0x3d888889, v20            ; 0x3d888889=0.06666667f
  09dc: s_mov_b32 exec_lo, s0
  09e0: v_mov_b32_e32 v42, v24
L_09e4:
  09e4: s_mov_b32 exec_lo, s17
  09e8: v_mov_b32_e32 v38, v20
L_09ec:
  09ec: s_mov_b32 exec_lo, s15
  09f0: v_mov_b32_e32 v20, v38
L_09f4:
  09f4: s_mov_b32 exec_lo, s2
  09f8: v_mov_b32_e32 v38, v20
L_09fc:
  09fc: s_andn2_b32 exec_lo, s14, exec_lo
  0a00: s_cbranch_execz 0x189                                ; -> L_1028
  0a04: s_load_dwordx4 s[0:3], s[4:5], 0x1a0
  0a0c: s_load_dwordx8 s[16:23], s[4:5], 0xda0
  0a14: v_fmac_f32_e32 v41, s88, v40
  0a18: s_mov_b32 s15, exec_lo
  0a1c: v_cvt_u32_f32_e32 v35, v41
  0a20: v_lshrrev_b32_e32 v37, 5, v35
  0a24: v_lshlrev_b32_e64 v35, v35, 1
  0a2c: s_waitcnt lgkmcnt(0)
  0a30: buffer_load_format_x v37, v37, s[0:3], 0 idxen
  0a38: image_load v[42:45], [v18,v17], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a44: s_waitcnt vmcnt(1)
  0a48: v_and_b32_e32 v35, v35, v37
  0a4c: s_waitcnt vmcnt(0)
  0a50: v_mul_legacy_f32_e32 v39, 0x437f0000, v43            ; 0x437f0000=255f
  0a58: v_mul_legacy_f32_e32 v38, 0x437f0000, v42            ; 0x437f0000=255f
  0a60: v_mul_legacy_f32_e32 v40, 0x437f0000, v44            ; 0x437f0000=255f
  0a68: v_and_b32_e32 v43, 0x2000, v24
  0a70: v_cvt_u32_f32_e32 v39, v39
  0a74: v_cvt_u32_f32_e32 v38, v38
  0a78: v_lshl_or_b32 v38, v39, 8, v38
  0a80: v_cvt_u32_f32_e32 v39, v40
  0a84: v_lshl_or_b32 v39, v39, 16, v38
  0a8c: v_and_b32_e32 v38, 0xfff, v38
  0a94: v_bfe_u32 v39, v39, 12, 12
  0a9c: v_cvt_f32_u32_e32 v38, v38
  0aa0: v_cvt_f32_u32_e32 v39, v39
  0aa4: v_fma_f32 v38, 0x3a000801, v38, -1.0                 ; 0x3a000801=0.0004884005f
  0ab0: v_fma_f32 v39, 0x3a000801, v39, -1.0                 ; 0x3a000801=0.0004884005f
  0abc: v_sub_f32_e64 v40, 1.0, |v38|
  0ac4: v_cmp_le_f32_e64 s0, 0, v39
  0acc: v_sub_f32_e64 v40, v40, |v39|
  0ad4: v_max_f32_e64 v41, -v40, -v40 clamp
  0adc: v_cndmask_b32_e64 v42, v41, -v41, s0
  0ae4: v_cmp_le_f32_e64 s0, 0, v38
  0aec: v_add_f32_e32 v39, v42, v39
  0af0: v_cndmask_b32_e64 v41, v41, -v41, s0
  0af8: v_add_f32_e32 v41, v41, v38
  0afc: v_mul_legacy_f32_e32 v38, v39, v39
  0b00: v_fmac_f32_e32 v38, v41, v41
  0b04: v_fmac_f32_e32 v38, v40, v40
  0b08: v_rsq_f32_e32 v42, v38
  0b0c: v_sub_f32_e32 v38, 1.0, v45
  0b10: v_mul_legacy_f32_e32 v37, v42, v40
  0b14: v_mul_legacy_f32_e32 v40, v39, v42
  0b18: v_mul_legacy_f32_e32 v39, v41, v42
  0b1c: v_cmpx_eq_u32_e32 0, v43
  0b20: s_cbranch_execz 0xf0                                 ; -> L_0ee4
  0b24: v_lshrrev_b32_e32 v41, 10, v24
  0b28: v_mov_b32_e32 v43, 0
  0b2c: v_mov_b32_e32 v42, v24
  0b30: v_mov_b32_e32 v53, v28
  0b34: v_mov_b32_e32 v52, v27
  0b38: v_and_b32_e32 v44, 1, v41
  0b3c: v_mov_b32_e32 v41, 0
  0b40: v_mov_b32_e32 v51, v26
  0b44: s_mov_b32 s32, exec_lo
  0b48: v_cmpx_eq_u32_e32 1, v44
  0b4c: s_cbranch_execz 0xe3                                 ; -> L_0edc
  0b50: v_mul_legacy_f32_e32 v9, 0x437f0000, v36             ; 0x437f0000=255f
  0b58: v_mul_legacy_f32_e32 v30, 0x437f0000, v30            ; 0x437f0000=255f
  0b60: s_load_dwordx4 s[28:31], s[4:5], 0x15c0
  0b68: v_mov_b32_e32 v47, 0
  0b6c: v_mov_b32_e32 v48, 1.0
  0b70: v_cvt_u32_f32_e32 v9, v9
  0b74: v_cvt_u32_f32_e32 v34, v30
  0b78: v_mov_b32_e32 v42, v28
  0b7c: v_mov_b32_e32 v50, v47
  0b80: v_mov_b32_e32 v46, v48
  0b84: v_bfe_u32 v41, v9, 6, 1
  0b8c: v_mul_legacy_f32_e32 v9, 0x437f0000, v29             ; 0x437f0000=255f
  0b94: v_lshlrev_b32_e32 v30, 8, v34
  0b98: v_mov_b32_e32 v45, v48
  0b9c: v_mov_b32_e32 v36, v47
  0ba0: v_mov_b32_e32 v49, v47
  0ba4: v_cvt_u32_f32_e32 v9, v9
  0ba8: v_mov_b32_e32 v44, v47
  0bac: v_mov_b32_e32 v43, v47
  0bb0: v_mov_b32_e32 v51, v27
  0bb4: v_mov_b32_e32 v52, v26
  0bb8: v_and_or_b32 v30, v30, 0x700, v9
  0bc4: v_and_b32_e32 v9, 8, v34
  0bc8: v_sub_f32_e32 v34, 1.0, v22
  0bcc: s_mov_b32 s33, exec_lo
  0bd0: v_cmp_eq_u32_e64 s0, 0, v9
  0bd8: v_cndmask_b32_e64 v9, 0, v31, s0
  0be0: v_cmpx_ne_u32_e32 0x7ff, v30
  0be8: s_cbranch_execz 89                                   ; -> L_0d50
  0bec: s_load_dwordx4 s[0:3], s[4:5], 0x3e0
  0bf4: v_mov_b32_e32 v42, v28
  0bf8: v_mov_b32_e32 v51, v27
  0bfc: v_mov_b32_e32 v52, v26
  0c00: s_mov_b32 s34, exec_lo
  0c04: s_waitcnt lgkmcnt(0)
  0c08: buffer_load_dwordx3 v[53:55], v30, s[0:3], 0 idxen
  0c10: buffer_load_dwordx3 v[43:45], v30, s[0:3], 0 idxen offset:12
  0c18: s_waitcnt vmcnt(0)
  0c1c: v_mul_legacy_f32_e32 v36, v54, v44
  0c20: v_fmac_f32_e32 v36, v53, v43
  0c24: v_fmac_f32_e32 v36, v55, v45
  0c28: v_fma_f32 v47, v44, -v36, v54
  0c30: v_fma_f32 v48, v43, -v36, v53
  0c38: v_fma_f32 v36, v45, -v36, v55
  0c40: v_mul_legacy_f32_e32 v46, v47, v47
  0c44: v_fmac_f32_e32 v46, v48, v48
  0c48: v_fmac_f32_e32 v46, v36, v36
  0c4c: v_rsq_f32_e32 v50, v46
  0c50: v_mul_legacy_f32_e32 v46, v48, v50
  0c54: v_mul_legacy_f32_e32 v48, v45, v53
  0c58: v_mul_legacy_f32_e32 v49, v47, v50
  0c5c: v_mul_legacy_f32_e32 v47, v44, v55
  0c60: v_mul_legacy_f32_e32 v36, v36, v50
  0c64: v_fma_f32 v48, v43, v55, -v48
  0c6c: v_fma_f32 v47, v45, v54, -v47
  0c74: v_mul_legacy_f32_e32 v54, v43, v54
  0c78: v_mul_legacy_f32_e32 v50, v48, v48
  0c7c: v_fma_f32 v53, v44, v53, -v54
  0c84: v_fmac_f32_e32 v50, v47, v47
  0c88: v_fmac_f32_e32 v50, v53, v53
  0c8c: v_rsq_f32_e32 v54, v50
  0c90: v_mul_legacy_f32_e32 v50, v47, v54
  0c94: v_mul_legacy_f32_e32 v48, v48, v54
  0c98: v_mul_legacy_f32_e32 v47, v53, v54
  0c9c: v_cmpx_gt_f32_e32 1.0, v31
  0ca0: s_cbranch_execz 43                                   ; -> L_0d50
  0ca4: s_buffer_load_dwordx2 s[10:11], s[28:31], 56
  0cac: s_load_dwordx8 s[16:23], s[4:5], 0x5c0
  0cb4: s_mov_b32 s40, 0
  0cb8: s_mov_b32 s41, 0xc00000
  0cc0: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0cc8: s_mov_b32 s43, 0
  0ccc: v_sub_f32_e32 v31, 1.0, v31
  0cd0: s_waitcnt lgkmcnt(0)
  0cd4: v_mul_legacy_f32_e32 v42, s11, v20
  0cd8: v_mul_legacy_f32_e32 v51, s11, v21
  0cdc: image_sample_lz v[51:52], [v42,v51], s[16:23], s[40:43] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0ce8: s_waitcnt vmcnt(0)
  0cec: v_fma_f32 v42, v52, 2.0, -1.0
  0cf4: v_fma_f32 v51, v51, 2.0, -1.0
  0cfc: v_mul_legacy_f32_e32 v42, s10, v42
  0d00: v_mul_legacy_f32_e32 v51, s10, v51
  0d04: v_mul_legacy_f32_e32 v52, v42, v48
  0d08: v_mul_legacy_f32_e32 v53, v42, v50
  0d0c: v_mul_legacy_f32_e32 v42, v42, v47
  0d10: v_fmac_f32_e32 v52, v51, v49
  0d14: v_fmac_f32_e32 v53, v51, v46
  0d18: v_fmac_f32_e32 v42, v51, v36
  0d1c: v_fma_f32 v54, v52, v31, v27
  0d24: v_fma_f32 v51, v53, v31, v26
  0d2c: v_fma_f32 v31, v42, v31, v28
  0d34: v_mul_legacy_f32_e32 v52, v54, v54
  0d38: v_fmac_f32_e32 v52, v51, v51
  0d3c: v_fmac_f32_e32 v52, v31, v31
  0d40: v_rsq_f32_e32 v42, v52
  0d44: v_mul_legacy_f32_e32 v52, v51, v42
  0d48: v_mul_legacy_f32_e32 v51, v54, v42
  0d4c: v_mul_legacy_f32_e32 v42, v31, v42
L_0d50:
  0d50: s_mov_b32 exec_lo, s33
  0d54: v_sub_f32_e32 v40, v40, v51
  0d58: v_sub_f32_e32 v31, v39, v52
  0d5c: v_sub_f32_e32 v37, v37, v42
  0d60: v_cmp_lt_f32_e64 s0, 0x3ca0a0a1, v9                  ; 0x3ca0a0a1=0.01960784f
  0d6c: v_cmp_ne_u32_e64 s1, 0x7ff, v30
  0d78: v_fmac_f32_e32 v51, v40, v38
  0d7c: v_fmac_f32_e32 v52, v31, v38
  0d80: v_fmac_f32_e32 v42, v37, v38
  0d84: v_mov_b32_e32 v53, v28
  0d88: s_and_b32 s0, s0, s1
  0d8c: v_mul_legacy_f32_e32 v31, v51, v51
  0d90: v_fmac_f32_e32 v31, v52, v52
  0d94: v_fmac_f32_e32 v31, v42, v42
  0d98: v_rsq_f32_e32 v37, v31
  0d9c: v_mul_legacy_f32_e32 v39, v37, v52
  0da0: v_mul_legacy_f32_e32 v40, v37, v51
  0da4: v_mul_legacy_f32_e32 v37, v37, v42
  0da8: v_or_b32_e32 v42, 1, v24
  0dac: v_mov_b32_e32 v52, v27
  0db0: v_mov_b32_e32 v51, v26
  0db4: s_and_saveexec_b32 s10, s0
  0db8: s_cbranch_execz 69                                   ; -> L_0ed0
  0dbc: v_fma_f32 v21, v21, 2.0, -1.0
  0dc4: v_fma_f32 v20, v20, 2.0, -1.0
  0dcc: s_waitcnt lgkmcnt(0)
  0dd0: s_buffer_load_dwordx4 s[0:3], s[28:31], 80
  0dd8: v_mul_legacy_f32_e32 v30, v21, v21
  0ddc: v_mul_legacy_f32_e32 v31, v49, v20
  0de0: v_mul_legacy_f32_e32 v42, v46, v20
  0de4: v_fmac_f32_e32 v30, v20, v20
  0de8: v_fmac_f32_e32 v31, v48, v21
  0dec: v_mul_legacy_f32_e32 v20, v36, v20
  0df0: v_fmac_f32_e32 v42, v50, v21
  0df4: v_sqrt_f32_e32 v30, v30
  0df8: v_mul_legacy_f32_e32 v36, v31, v31
  0dfc: v_fmac_f32_e32 v20, v47, v21
  0e00: v_mov_b32_e32 v47, v27
  0e04: v_fmac_f32_e32 v36, v42, v42
  0e08: s_waitcnt lgkmcnt(0)
  0e0c: v_mul_legacy_f32_e64 v21, s0, v30 clamp
  0e14: v_fmac_f32_e32 v36, v20, v20
  0e18: v_log_f32_e32 v21, v21
  0e1c: v_rsq_f32_e32 v30, v36
  0e20: v_mul_legacy_f32_e32 v21, s2, v21
  0e24: v_fma_f32 v31, -v31, v30, -v44
  0e2c: v_exp_f32_e32 v21, v21
  0e30: v_fma_f32 v36, -v42, v30, -v43
  0e38: v_fma_f32 v20, -v20, v30, -v45
  0e40: v_mul_legacy_f32_e32 v42, s1, v31
  0e44: v_fmac_f32_e32 v44, s1, v31
  0e48: v_mul_legacy_f32_e32 v30, s1, v36
  0e4c: v_fmac_f32_e32 v43, s1, v36
  0e50: v_mul_legacy_f32_e32 v31, s1, v20
  0e54: v_fmac_f32_e32 v45, s1, v20
  0e58: v_fmac_f32_e64 v44, -v21, v42
  0e60: v_fmac_f32_e64 v43, -v21, v30
  0e68: v_fmac_f32_e64 v45, -v21, v31
  0e70: v_mul_legacy_f32_e32 v20, v44, v44
  0e74: v_mov_b32_e32 v31, v26
  0e78: v_fmac_f32_e32 v20, v43, v43
  0e7c: v_fmac_f32_e32 v20, v45, v45
  0e80: v_rsq_f32_e32 v42, v20
  0e84: v_fma_f32 v30, v44, v42, -v27
  0e8c: v_fma_f32 v36, v43, v42, -v26
  0e94: v_fma_f32 v20, v45, v42, -v28
  0e9c: v_or_b32_e32 v42, 0x805, v24
  0ea4: v_fmac_f32_e32 v47, v30, v9
  0ea8: v_mov_b32_e32 v30, v28
  0eac: v_fmac_f32_e32 v31, v36, v9
  0eb0: v_mul_legacy_f32_e32 v36, v47, v47
  0eb4: v_fmac_f32_e32 v30, v20, v9
  0eb8: v_fmac_f32_e32 v36, v31, v31
  0ebc: v_fmac_f32_e32 v36, v30, v30
  0ec0: v_rsq_f32_e32 v9, v36
  0ec4: v_mul_legacy_f32_e32 v51, v31, v9
  0ec8: v_mul_legacy_f32_e32 v52, v47, v9
  0ecc: v_mul_legacy_f32_e32 v53, v30, v9
L_0ed0:
  0ed0: s_mov_b32 exec_lo, s10
  0ed4: v_mov_b32_e32 v9, 0
  0ed8: v_mov_b32_e32 v43, v38
L_0edc:
  0edc: s_mov_b32 exec_lo, s32
  0ee0: v_mov_b32_e32 v38, 0
L_0ee4:
  0ee4: s_andn2_b32 exec_lo, s15, exec_lo
  0ee8: s_cbranch_execz 47                                   ; -> L_0fa8
  0eec: v_mul_legacy_f32_e32 v9, 0x437f0000, v29             ; 0x437f0000=255f
  0ef4: v_cmp_ne_u32_e64 s0, 0, v35
  0efc: v_or_b32_e32 v42, 16, v24
  0f00: v_mov_b32_e32 v41, 0
  0f04: s_mov_b32 s1, exec_lo
  0f08: v_cvt_u32_f32_e32 v20, v9
  0f0c: v_cndmask_b32_e64 v9, 0, v38, s0
  0f14: v_and_or_b32 v20, v20, 0x80, v35
  0f20: v_cmpx_ne_u32_e32 0, v20
  0f24: v_mul_legacy_f32_e32 v20, 0x437f0000, v36            ; 0x437f0000=255f
  0f2c: v_cvt_u32_f32_e32 v20, v20
  0f30: v_bfe_u32 v41, v20, 6, 1
  0f38: s_mov_b32 exec_lo, s1
  0f3c: v_sub_f32_e32 v34, 1.0, v22
  0f40: v_mov_b32_e32 v43, 0
  0f44: s_and_saveexec_b32 s0, s0
  0f48: s_cbranch_execz 17                                   ; -> L_0f90
  0f4c: v_sub_f32_e32 v20, v40, v27
  0f50: v_sub_f32_e32 v31, v39, v26
  0f54: v_sub_f32_e32 v39, v37, v28
  0f58: v_mov_b32_e32 v43, v38
  0f5c: v_fma_f32 v20, v9, v20, v27
  0f64: v_fma_f32 v21, v9, v31, v26
  0f6c: v_fma_f32 v9, v9, v39, v28
  0f74: v_mul_legacy_f32_e32 v31, v20, v20
  0f78: v_fmac_f32_e32 v31, v21, v21
  0f7c: v_fmac_f32_e32 v31, v9, v9
  0f80: v_rsq_f32_e32 v31, v31
  0f84: v_mul_legacy_f32_e32 v39, v31, v21
  0f88: v_mul_legacy_f32_e32 v40, v31, v20
  0f8c: v_mul_legacy_f32_e32 v37, v31, v9
L_0f90:
  0f90: s_mov_b32 exec_lo, s0
  0f94: v_mov_b32_e32 v51, v26
  0f98: v_mov_b32_e32 v52, v27
  0f9c: v_mov_b32_e32 v53, v28
  0fa0: v_mov_b32_e32 v38, v32
  0fa4: v_mov_b32_e32 v9, 0
L_0fa8:
  0fa8: s_mov_b32 exec_lo, s15
  0fac: v_and_b32_e32 v20, 0x400, v42
  0fb4: s_mov_b32 s1, exec_lo
  0fb8: v_or_b32_e32 v21, v20, v35
  0fbc: v_cmpx_ne_u32_e32 0, v21
  0fc0: s_cbranch_execz 21                                   ; -> L_1018
  0fc4: v_sub_f32_e32 v21, 1.0, v22
  0fc8: v_cmp_ne_u32_e64 s0, 0, v20
  0fd0: v_cndmask_b32_e64 v34, v34, v21, s0
  0fd8: s_mov_b32 s0, exec_lo
  0fdc: v_cmpx_ne_u32_e32 0, v41
  0fe0: s_cbranch_execz 13                                   ; -> L_1018
  0fe4: v_sub_f32_e32 v22, v40, v52
  0fe8: v_sub_f32_e32 v21, v39, v51
  0fec: v_sub_f32_e32 v20, v37, v53
  0ff0: v_fmac_f32_e32 v52, v43, v22
  0ff4: v_fmac_f32_e32 v51, v43, v21
  0ff8: v_fmac_f32_e32 v53, v43, v20
  0ffc: v_mul_legacy_f32_e32 v22, v52, v52
  1000: v_fmac_f32_e32 v22, v51, v51
  1004: v_fmac_f32_e32 v22, v53, v53
  1008: v_rsq_f32_e32 v22, v22
  100c: v_mul_legacy_f32_e32 v51, v22, v51
  1010: v_mul_legacy_f32_e32 v52, v22, v52
  1014: v_mul_legacy_f32_e32 v53, v22, v53
L_1018:
  1018: s_mov_b32 exec_lo, s1
  101c: v_mov_b32_e32 v28, v53
  1020: v_mov_b32_e32 v27, v52
  1024: v_mov_b32_e32 v26, v51
L_1028:
  1028: s_mov_b32 exec_lo, s14
  102c: v_mov_b32_e32 v29, 0
  1030: v_mov_b32_e32 v30, 1.0
  1034: v_mov_b32_e32 v24, v42
  1038: v_mov_b32_e32 v31, v29
L_103c:
  103c: s_andn2_b32 exec_lo, s13, exec_lo
  1040: s_cbranch_execz 27                                   ; -> L_10b0
  1044: v_fma_f32 v20, v31, 2.0, -1.0
  104c: v_fma_f32 v21, v32, 2.0, -1.0
  1054: v_sub_f32_e64 v22, 1.0, |v20|
  105c: v_cmp_le_f32_e64 s0, 0, v21
  1064: v_sub_f32_e64 v22, v22, |v21|
  106c: v_max_f32_e64 v29, -v22, -v22 clamp
  1074: v_cndmask_b32_e64 v30, v29, -v29, s0
  107c: v_cmp_le_f32_e64 s0, 0, v20
  1084: v_add_f32_e32 v21, v30, v21
  1088: v_cndmask_b32_e64 v29, v29, -v29, s0
  1090: v_add_f32_e32 v20, v29, v20
  1094: v_mul_legacy_f32_e32 v29, v21, v21
  1098: v_fmac_f32_e32 v29, v20, v20
  109c: v_fmac_f32_e32 v29, v22, v22
  10a0: v_rsq_f32_e32 v35, v29
  10a4: v_mul_legacy_f32_e32 v31, v20, v35
  10a8: v_mul_legacy_f32_e32 v29, v21, v35
  10ac: v_mul_legacy_f32_e32 v30, v35, v22
L_10b0:
  10b0: s_mov_b32 exec_lo, s13
  10b4: s_mov_b32 s0, 0xffff
  10bc: v_mov_b32_dpp v22, v10 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  10c4: v_mov_b32_dpp v20, v10 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  10cc: v_mov_b32_dpp v21, v10 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  10d4: s_and_b32 s83, s9, s0
  10d8: s_lshr_b32 s71, s9, 16
  10dc: s_cmp_gt_u32 s83, s71
  10e0: s_cbranch_scc1 0x1c17                                ; -> L_8140
  10e4: s_waitcnt lgkmcnt(0)
  10e8: s_load_dwordx4 s[28:31], s[26:27], 0x200
  10f0: s_load_dwordx4 s[52:55], s[26:27], 0x220
  10f8: s_load_dwordx8 s[16:23], s[4:5], 0xdc0
  1100: v_add_nc_u32_e32 v18, 1, v18
  1104: v_lshlrev_b32_e32 v32, 1, v4
  1108: v_rcp_f32_e32 v36, v21
  110c: v_lshrrev_b32_e32 v21, 4, v24
  1110: v_cmp_gt_f32_e64 s0, 1.0, v34
  1118: v_and_b32_e32 v40, 0x80, v24
  1120: v_sub_nc_u32_e32 v18, v18, v32
  1124: v_rcp_f32_e32 v32, v20
  1128: v_lshrrev_b32_e32 v20, 10, v24
  112c: v_and_b32_e32 v21, 1, v21
  1130: v_and_b32_e32 v39, 0xa0, v24
  1138: v_cmp_eq_u32_e64 s11, 5, v33
  1140: v_rcp_f32_e32 v35, v22
  1144: v_and_b32_e32 v20, 1, v20
  1148: v_mul_legacy_f32_e64 v22, v34, v38 clamp
  1150: v_cmp_eq_u32_e64 s2, 1, v21
  1158: v_and_b32_e32 v34, 0x7f7ff, v24
  1160: v_cmp_ne_u32_e64 s15, 5, v33
  1168: v_cmp_eq_u32_e64 s1, 1, v20
  1170: s_waitcnt lgkmcnt(0)
  1174: image_load v41, [v18,v17], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1180: v_cndmask_b32_e64 v17, 0, v22, s2
  1188: v_cvt_u32_f32_e32 v22, v7
  118c: v_and_b32_e32 v20, 3, v19
  1190: s_and_b32 s0, s0, s1
  1194: v_cmp_eq_u32_e64 s17, 2, v33
  119c: v_cndmask_b32_e64 v34, v24, v34, s0
  11a4: v_and_b32_e32 v24, 6, v19
  11a8: v_and_b32_e32 v19, 63, v22
  11ac: v_cvt_i32_f32_e32 v33, v6
  11b0: s_buffer_load_dwordx4 s[56:59], s[84:87], 80
  11b8: v_cmp_eq_u32_e64 s16, 0, v20
  11c0: v_cmp_eq_u32_e64 s23, 1, v20
  11c8: v_cmp_eq_u32_e64 s10, 0, v40
  11d0: v_and_b32_e32 v20, 63, v33
  11d4: v_cmp_eq_u32_e64 s2, 0, v39
  11dc: v_lshrrev_b32_e32 v39, 10, v34
  11e0: v_lshrrev_b32_e32 v40, 7, v34
  11e4: s_or_b32 s10, s11, s10
  11e8: v_lshrrev_b32_e32 v42, 4, v34
  11ec: v_cndmask_b32_e64 v27, v29, v27, s10
  11f4: v_rcp_f32_e32 v37, v10
  11f8: s_buffer_load_dwordx2 s[64:65], s[84:87], 0x78
  1200: s_buffer_load_dwordx2 s[66:67], s[84:87], 0x218
  1208: v_cndmask_b32_e64 v26, v31, v26, s10
  1210: v_cndmask_b32_e64 v28, v30, v28, s10
  1218: v_cmp_eq_u32_e64 s10, 0x200, v34
  1224: v_and_b32_e32 v31, 1, v39
  1228: v_cndmask_b32_e64 v17, v38, v17, s2
  1230: s_waitcnt lgkmcnt(0)
  1234: s_buffer_load_dword s59, s[28:31], 0x1a4
  123c: v_cvt_f32_u32_e32 v18, s56
  1240: v_cndmask_b32_e64 v30, 0, 1, s10
  1248: s_and_b32 s21, s94, 8
  124c: v_cmp_lt_f32_e64 s13, 0, v17
  1254: v_cmp_lt_f32_e64 s18, 0x42960000, v10                ; 0x42960000=75f
  1260: v_rcp_iflag_f32_e32 v38, v18
  1264: v_and_b32_e32 v18, 0xc20, v34
  126c: v_mul_legacy_f32_e32 v21, 0.5, v6
  1270: s_mov_b32 s20, 0x437f0000                            ; 0x437f0000=255f
  1278: v_sub_nc_u32_e32 v46, 0, v5
  127c: v_cvt_i32_f32_e32 v44, v7
  1280: v_cmp_eq_u32_e64 s14, 0, v18
  1288: v_sub_f32_e64 v43, s65, s64
  1290: v_cvt_u32_f32_e32 v47, v21
  1294: v_add_f32_e32 v45, 0xc1200000, v10                   ; 0xc1200000=-10f
  129c: v_and_b32_e32 v0, 0x7fffffff, v0
  12a4: v_cmp_eq_u32_e64 s3, 2, v24
  12ac: v_rcp_f32_e32 v34, v43
  12b0: v_cmp_eq_u32_e64 s9, v23, v46
  12b8: v_cmp_eq_u32_e64 s0, 0xffff, v8
  12c4: v_cmp_gt_f32_e64 s1, 0xba83126f, v9                  ; 0xba83126f=-0.001f
  12d0: v_cmp_eq_u32_e64 s2, 0, v4
  12d8: v_add_nc_u32_e32 v17, -1, v1
  12dc: v_add_nc_u32_e32 v18, 1, v1
  12e0: v_and_b32_e32 v21, 63, v44
  12e4: v_add_nc_u32_e32 v23, -1, v0
  12e8: v_add_nc_u32_e32 v24, 1, v0
  12ec: v_readfirstlane_b32 s88, v34
  12f0: s_waitcnt vmcnt(0)
  12f4: v_sub_f32_e32 v22, v25, v41
  12f8: v_and_b32_e32 v25, 63, v47
  12fc: v_rcp_f32_e32 v33, v22
  1300: v_mul_legacy_f32_e32 v22, 0x3d4ccccd, v45            ; 0x3d4ccccd=0.05f
  1308: v_mul_legacy_f32_e32 v29, s12, v33
  130c: v_or3_b32 v33, v42, v40, v39
  1314: v_and_b32_e32 v39, 1, v42
  1318: v_cmp_eq_u32_e64 s12, 1, v31
  1320: v_mul_legacy_f32_e32 v31, 0x4f7ffffe, v38
  1328: v_fma_f32 v35, -v29, v35, 1.0
  1330: v_fma_f32 v32, -v29, v32, 1.0
  1338: v_fma_f32 v36, -v29, v36, 1.0
  1340: v_fma_f32 v37, -v29, v37, 1.0
  1348: v_and_or_b32 v33, v33, 1, v30
  1350: v_and_b32_e32 v35, 0x7fffffff, v35
  1358: v_and_b32_e32 v41, 0x7fffffff, v32
  1360: v_and_b32_e32 v42, 0x7fffffff, v36
  1368: v_cndmask_b32_e64 v30, 1.0, 0x41a00000, s12          ; 0x41a00000=20f
  1374: v_cmp_lt_f32_e64 s19, 0x3ccccccd, |v37|              ; 0x3ccccccd=0.025f
  1380: v_cvt_u32_f32_e32 v31, v31
  1384: v_and_b32_e32 v40, 1, v40
  1388: v_min3_f32 v35, v35, v41, v42
  1390: v_cmp_eq_u32_e64 s10, 1, v39
  1398: v_cmp_eq_u32_e64 s11, 1, v40
  13a0: v_cmp_eq_f32_e64 s12, v35, |v32|
  13a8: v_cmp_gt_f32_e64 s28, |v37|, v35
  13b0: v_cmp_eq_f32_e64 s22, v35, |v36|
  13b8: v_cndmask_b32_e64 v32, 0, 1, s12
  13c0: s_and_b32 s19, s19, s28
  13c4: v_readfirstlane_b32 s28, v31
  13c8: v_cmp_ne_u32_e64 s12, 0, v33
  13d0: v_cndmask_b32_e64 v32, v32, 0, s22
  13d8: s_and_b32 s22, s19, s22
  13dc: s_cmp_eq_u32 s21, 0
  13e0: s_cselect_b32 s21, exec_lo, 0
  13e4: s_or_b32 s16, s16, s17
  13e8: s_and_b32 s13, s14, s13
  13ec: v_cndmask_b32_e64 v31, 0, v32, s19
  13f4: v_cndmask_b32_e64 v32, 0x3e800000, 1.0, s16          ; 0x3e800000=0.25f
  1400: s_and_b32 s14, s94, 1
  1404: s_and_b32 s72, s13, s15
  1408: s_and_b32 s65, vcc_lo, s18
  140c: s_cmp_eq_u32 s14, 1
  1410: v_mul_legacy_f32_e32 v33, v10, v32
  1414: s_cselect_b32 s73, 0x41700000, s20                   ; 0x41700000=15f
  141c: s_sub_i32 s16, 0, s56
  1420: s_lshl_b32 s15, s8, 16
  1424: s_mul_i32 s16, s16, s28
  1428: s_or_b32 s74, s15, s24
  142c: s_mul_hi_u32 s15, s28, s16
  1430: v_cmp_ne_u32_e64 s13, 0, v31
  1438: s_add_i32 s68, s28, s15
  143c: v_mul_legacy_f32_e32 v31, v33, v26
  1440: v_mul_legacy_f32_e32 v32, v33, v27
  1444: v_mul_legacy_f32_e32 v33, v33, v28
  1448: s_cmp_eq_u32 s14, 0
  144c: s_cselect_b32 s75, exec_lo, 0
  1450: s_xor_b32 s14, s19, -1
  1454: s_xor_b32 s15, s22, -1
  1458: s_xor_b32 s76, s21, -1
  145c: s_branch 2                                           ; -> L_1468
L_1460:
  1460: s_mov_b32 s83, s77
  1464: s_nop 0
L_1468:
  1468: v_nop
  146c: s_load_dwordx8 s[28:35], s[26:27], 0xc0
  1474: s_add_i32 s77, s83, 1
  1478: v_mov_b32_e32 v34, s93
  147c: v_mov_b32_e32 v35, s92
  1480: v_mov_b32_e32 v36, s77
  1484: s_waitcnt lgkmcnt(0)
  1488: image_load v34, v[34:36], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  1490: s_waitcnt vmcnt(0)
  1494: v_readfirstlane_b32 s89, v34
  1498: s_cmp_eq_u32 s89, 0
  149c: s_cbranch_scc1 0x1b26                                ; -> L_8138
  14a0: s_lshl_b32 s78, s83, 5
  14a4: s_branch 2                                           ; -> L_14b0
L_14a8:
  14a8: s_xor_b32 s89, s79, s89
  14ac: s_nop 0
L_14b0:
  14b0: s_load_dwordx4 s[16:19], s[4:5], 0x360
  14b8: s_ff1_i32_b32 s21, s89
  14bc: s_add_i32 s20, s21, s78
  14c0: v_mov_b32_e32 v34, s20
  14c4: s_waitcnt lgkmcnt(0)
  14c8: buffer_load_dword v34, v34, s[16:19], 0 idxen offset:84
  14d0: v_nop
  14d4: s_movk_i32 s16, 0x1ff
  14d8: s_and_b32 s17, s21, 31
  14dc: s_lshl_b32 s79, 1, s17
  14e0: s_waitcnt vmcnt(0)
  14e4: v_readfirstlane_b32 s22, v34
  14e8: s_and_b32 s18, s22, s16
  14ec: s_cmp_lg_u32 s18, s16
  14f0: s_cbranch_scc0 0x1113                                ; -> L_5940
  14f4: s_nop 0
  14f8: s_load_dwordx4 s[36:39], s[4:5], 0x360
  1500: s_lshl_b32 s80, s20, 9
  1504: s_or_b32 s16, s80, 44
  1508: s_or_b32 s17, s80, 56
  150c: s_waitcnt lgkmcnt(0)
  1510: s_buffer_load_dwordx8 s[28:35], s[36:39], s80
  1518: s_buffer_load_dword s16, s[36:39], s16
  1520: s_buffer_load_dwordx2 s[20:21], s[36:39], s17
  1528: s_waitcnt lgkmcnt(0)
  152c: v_fma_mix_f32 v34, s33, s33, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  1534: v_sub_f32_e32 v38, s29, v13
  1538: v_sub_f32_e32 v40, s28, v11
  153c: v_sub_f32_e32 v39, s30, v12
  1540: s_lshr_b32 s32, s16, 16
  1544: v_fma_mix_f32 v34, s33, s33, v34 op_sel_hi:[1,1,0]
  154c: v_mul_legacy_f32_e32 v46, v38, v38
  1550: v_cvt_f32_f16_e32 v35, s32
  1554: v_fma_mix_f32 v49, s16, s16, 0 op_sel_hi:[1,1,0]
  155c: v_cvt_f32_f16_e32 v45, s21
  1560: v_fma_mix_f32 v34, s34, s34, v34 op_sel_hi:[1,1,0]
  1568: v_fmac_f32_e32 v46, v40, v40
  156c: v_cvt_f32_f16_e32 v44, s16
  1570: v_sub_f32_e32 v48, 0, v39
  1574: v_sub_f32_e32 v51, 0, v38
  1578: v_rsq_f32_e32 v34, v34
  157c: v_fmac_f32_e32 v46, v39, v39
  1580: v_sub_f32_e32 v50, 0, v40
  1584: v_readfirstlane_b32 s90, v35
  1588: s_cmp_gt_u32 s21, 0xffffff
  1590: v_rsq_f32_e32 v36, v46
  1594: s_cselect_b32 s28, exec_lo, 0
  1598: s_cmp_lt_u32 s21, 0x1000000
  15a0: v_fma_mix_f32 v41, v34, s33, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  15a8: v_fma_mix_f32 v42, v34, s33, 0 op_sel_hi:[0,1,0]
  15b0: v_fma_mix_f32 v43, v34, s34, 0 op_sel_hi:[0,1,0]
  15b8: v_mov_b32_e32 v34, 1.0
  15bc: v_mul_legacy_f32_e32 v47, v38, v41
  15c0: v_mul_legacy_f32_e32 v35, v36, v39
  15c4: v_mul_legacy_f32_e32 v37, v36, v38
  15c8: v_mul_legacy_f32_e32 v36, v36, v40
  15cc: v_fmac_f32_e32 v47, v40, v42
  15d0: v_fma_f32 v52, -v39, v43, -v47
  15d8: s_cbranch_scc1 27                                    ; -> L_1648
  15dc: s_nop 0
  15e0: v_mov_b32_e32 v34, 1.0
  15e4: s_lshr_b32 s29, s21, 24
  15e8: s_mov_b32 s33, 0
  15ec: s_nop 0
L_15f0:
  15f0: s_load_dwordx4 s[16:19], s[4:5], 0x360
  15f8: s_lshl_b32 s30, s33, 5
  15fc: s_movk_i32 s31, 0x90
  1600: s_or_b32 s30, s30, 16
  1604: s_add_i32 s33, s33, 1
  1608: s_add_i32 s30, s30, s31
  160c: s_add_i32 s30, s80, s30
  1610: s_cmp_ge_u32 s33, s29
  1614: s_waitcnt lgkmcnt(0)
  1618: s_buffer_load_dwordx4 s[16:19], s[16:19], s30
  1620: s_waitcnt lgkmcnt(0)
  1624: v_mul_legacy_f32_e32 v47, s17, v51
  1628: v_fmac_f32_e32 v47, s16, v50
  162c: v_fmac_f32_e32 v47, s18, v48
  1630: v_add_f32_e64 v47, v47, s19 clamp
  1638: v_mul_legacy_f32_e32 v47, v47, v47
  163c: v_mul_legacy_f32_e32 v34, v47, v34
  1640: s_cbranch_scc0 -21                                   ; -> L_15f0
  1644: s_nop 0
L_1648:
  1648: s_add_u32 s16, s80, 24
  164c: s_movk_i32 s30, 0x88
  1650: s_buffer_load_dword s16, s[36:39], s16
  1658: v_sub_f32_e32 v47, 1.0, v34
  165c: s_waitcnt lgkmcnt(0)
  1660: s_lshr_b32 s33, s16, 30
  1664: s_add_u32 s16, s80, 24
  1668: s_buffer_load_dword s29, s[36:39], s16
  1670: s_load_dwordx4 s[16:19], s[4:5], 0x360
  1678: s_waitcnt lgkmcnt(0)
  167c: s_lshr_b32 s29, s29, 27
  1680: s_and_b32 s29, 1, s29
  1684: s_cmp_eq_u32 s29, 1
  1688: s_cselect_b32 s29, exec_lo, 0
  168c: s_add_i32 s30, s80, s30
  1690: v_cndmask_b32_e64 v47, v34, v47, s29
  1698: s_buffer_load_dwordx2 s[16:17], s[16:19], s30
  16a0: v_mov_b32_e32 v34, 1.0
  16a4: v_cmp_le_f32_e32 vcc_lo, 1.0, v47
  16a8: s_waitcnt lgkmcnt(0)
  16ac: s_bfe_u32 s16, s17, 0x10002
  16b4: s_cmp_eq_u32 s16, 0
  16b8: s_cselect_b32 s17, exec_lo, 0
  16bc: s_xor_b32 s16, s28, -1
  16c0: s_or_b32 s17, s17, vcc_lo
  16c4: s_or_b32 s16, s17, s16
  16c8: s_xor_b32 s16, s16, -1
  16cc: s_and_saveexec_b32 s34, s16
  16d0: s_cbranch_execz 57                                   ; -> L_17b8
  16d4: s_nop 0
  16d8: v_mov_b32_e32 v34, 1.0
  16dc: s_lshr_b32 s21, s21, 24
  16e0: s_mov_b32 s35, 0
  16e4: s_nop 0
L_16e8:
  16e8: s_load_dwordx4 s[16:19], s[4:5], 0x360
  16f0: s_lshl_b32 s28, s35, 5
  16f4: s_movk_i32 s29, 0x90
  16f8: s_add_i32 s28, s28, s29
  16fc: s_add_i32 s28, s80, s28
  1700: s_waitcnt lgkmcnt(0)
  1704: s_buffer_load_dwordx4 s[16:19], s[16:19], s28
  170c: s_buffer_load_dwordx4 s[28:31], s[36:39], s80
  1714: s_waitcnt lgkmcnt(0)
  1718: v_mul_legacy_f32_e64 v53, -s29, s17
  1720: v_fmac_f32_e64 v53, -s28, s16
  1728: v_fmac_f32_e64 v53, -s30, s18
  1730: v_add_f32_e32 v53, s19, v53
  1734: v_cmp_le_f32_e32 vcc_lo, 0, v53
  1738: s_and_b32 s19, s76, vcc_lo
  173c: s_and_b32 vcc_lo, exec_lo, s19
  1740: s_cbranch_vccnz 25                                   ; -> L_17a8
  1744: s_nop 0
  1748: v_mul_legacy_f32_e64 v53, s17, s17
  1750: v_fmac_f32_e64 v53, s16, s16
  1758: v_fmac_f32_e64 v53, s18, s18
  1760: v_rsq_f32_e32 v53, v53
  1764: v_mul_legacy_f32_e32 v54, s17, v53
  1768: v_mul_legacy_f32_e32 v55, s16, v53
  176c: v_mul_legacy_f32_e32 v53, s18, v53
  1770: v_mul_legacy_f32_e32 v54, v54, v27
  1774: v_fma_f32 v54, -v55, v26, -v54
  177c: v_fmac_f32_e64 v54, -v53, v28
  1784: v_subrev_f32_e32 v53, s64, v54
  1788: v_mul_legacy_f32_e64 v53, v53, s88 clamp
  1790: v_mul_legacy_f32_e32 v54, v53, v53
  1794: v_madak_f32 v53, -2.0, v53, 0x40400000               ; 0x40400000=3f
  179c: v_mul_legacy_f32_e32 v34, v54, v34
  17a0: v_mul_legacy_f32_e32 v34, v34, v53
  17a4: s_nop 0
L_17a8:
  17a8: s_add_i32 s35, s35, 1
  17ac: s_cmp_ge_u32 s35, s21
  17b0: s_cbranch_scc0 -51                                   ; -> L_16e8
  17b4: s_nop 0
L_17b8:
  17b8: s_mov_b32 exec_lo, s34
  17bc: s_cmp_lg_u32 s33, 1
  17c0: s_cbranch_scc1 79                                    ; -> L_1900
  17c4: s_nop 0
  17c8: s_load_dwordx4 s[16:19], s[4:5], 0x360
  17d0: s_movk_i32 s21, 92
  17d4: v_fmac_f32_e64 v51, -v41, v52
  17dc: s_add_i32 s21, s80, s21
  17e0: v_fmac_f32_e64 v50, -v42, v52
  17e8: v_mul_legacy_f32_e32 v53, v41, v37
  17ec: v_fmac_f32_e64 v48, -v43, v52
  17f4: v_mul_legacy_f32_e32 v51, v51, v51
  17f8: v_fma_f32 v45, v46, v45, s20 clamp
  1800: v_fmac_f32_e32 v51, v50, v50
  1804: v_fma_f32 v50, v42, -v36, -v53
  180c: v_fmac_f32_e32 v51, v48, v48
  1810: v_fmac_f32_e64 v50, -v43, v35 clamp
  1818: s_waitcnt lgkmcnt(0)
  181c: s_buffer_load_dword s21, s[16:19], s21
  1824: s_buffer_load_dwordx8 s[28:35], s[36:39], s80
  182c: s_waitcnt lgkmcnt(0)
  1830: s_add_i32 s28, s80, 68
  1838: v_sqrt_f32_e32 v51, v51
  183c: s_buffer_load_dword s16, s[16:19], s28
  1844: v_fma_mix_f32 v49, v52, 1.0, -s21 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  184c: v_fma_mix_f32 v48, s31, v46, 0 op_sel_hi:[1,0,0]
  1854: v_fma_mix_f32 v50, v50, s35, s35 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  185c: s_waitcnt lgkmcnt(0)
  1860: v_fma_mix_f32 v52, s16, 1.0, -s16 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  1868: v_max_f32_e32 v49, 0, v49
  186c: v_fma_f32 v48, -v48, v48, 1.0 clamp
  1874: v_fma_mix_f32 v49, v49, s21, 0 op_sel_hi:[0,1,0] clamp
  187c: v_mul_legacy_f32_e32 v46, v48, v48
  1880: v_mul_legacy_f32_e32 v48, v50, v50
  1884: v_mul_legacy_f32_e32 v53, v49, v49
  1888: v_fma_f32 v49, v49, -2.0, 0x40400000                 ; 0x40400000=3f
  1894: v_mul_legacy_f32_e32 v46, v46, v47
  1898: v_mul_legacy_f32_e32 v47, v48, v48
  189c: v_mul_legacy_f32_e32 v52, v53, v52
  18a0: v_fma_f32 v53, -v50, v50, 0x40400000                 ; 0x40400000=3f
  18ac: v_mul_legacy_f32_e32 v45, v46, v45
  18b0: v_fma_mix_f32 v49, v52, v49, s16 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  18b8: v_fma_f32 v52, v50, -v50, v50
  18c0: v_fmac_f32_e64 v53, -v50, v50
  18c8: v_mul_legacy_f32_e32 v45, v45, v50
  18cc: v_mul_legacy_f32_e64 v48, v49, v51 clamp
  18d4: v_fmac_f32_e32 v52, v47, v53
  18d8: v_mul_legacy_f32_e32 v46, v48, v48
  18dc: v_fma_f32 v47, v48, -2.0, 0x40400000                 ; 0x40400000=3f
  18e8: v_mul_legacy_f32_e32 v45, v45, v52
  18ec: v_fma_f32 v46, -v46, v47, 1.0
  18f4: v_mul_legacy_f32_e32 v45, v45, v46
  18f8: s_branch 85                                          ; -> L_1a50
  18fc: s_nop 0
L_1900:
  1900: s_cmp_lg_u32 s33, 0
  1904: s_cbranch_scc0 50                                    ; -> L_19d0
  1908: s_cmp_lg_u32 s33, 2
  190c: s_cbranch_scc1 62                                    ; -> L_1a08
  1910: s_buffer_load_dwordx4 s[16:19], s[36:39], s80
  1918: v_mul_legacy_f32_e64 v48, s90, 0.5
  1920: v_fma_mix_f32 v46, s32, v41, 0 op_sel_hi:[1,0,0]
  1928: v_fma_mix_f32 v49, s32, v42, 0 op_sel_hi:[1,0,0]
  1930: v_fma_mix_f32 v52, s32, v43, 0 op_sel_hi:[1,0,0]
  1938: v_fmac_f32_e64 v44, s90, 0.5
  1940: v_mul_legacy_f32_e32 v50, v46, v46
  1944: v_fmac_f32_e32 v50, v49, v49
  1948: v_fmac_f32_e32 v50, v52, v52
  194c: s_waitcnt lgkmcnt(0)
  1950: v_fma_f32 v51, v41, -v48, s17
  1958: v_fma_f32 v53, v42, -v48, s16
  1960: v_fma_f32 v48, v43, -v48, s18
  1968: v_rcp_f32_e32 v50, v50
  196c: v_sub_f32_e32 v54, v13, v51
  1970: v_sub_f32_e32 v55, v11, v53
  1974: v_sub_f32_e32 v56, v12, v48
  1978: v_sub_f32_e32 v51, v51, v13
  197c: v_sub_f32_e32 v53, v53, v11
  1980: v_mul_legacy_f32_e32 v54, v54, v46
  1984: v_fmac_f32_e32 v54, v55, v49
  1988: v_fmac_f32_e32 v54, v56, v52
  198c: v_mul_legacy_f32_e64 v50, v54, v50 clamp
  1994: v_fmac_f32_e32 v51, v50, v46
  1998: v_sub_f32_e32 v46, v48, v12
  199c: v_fmac_f32_e32 v53, v50, v49
  19a0: v_mul_legacy_f32_e32 v48, v51, v51
  19a4: v_fmac_f32_e32 v46, v50, v52
  19a8: v_fmac_f32_e32 v48, v53, v53
  19ac: v_fmac_f32_e32 v48, v46, v46
  19b0: v_fma_mix_f32 v46, v48, s19, 0 op_sel_hi:[0,1,0]
  19b8: v_fma_f32 v45, v45, v48, s20 clamp
  19c0: v_fma_f32 v46, -v46, v46, 1.0 clamp
  19c8: v_mul_legacy_f32_e32 v46, v46, v46
  19cc: s_branch 28                                          ; -> L_1a40
L_19d0:
  19d0: s_add_u32 s16, s80, 12
  19d4: v_fma_f32 v45, v46, v45, s20 clamp
  19dc: s_buffer_load_dword s16, s[36:39], s16
  19e4: s_waitcnt lgkmcnt(0)
  19e8: v_fma_mix_f32 v48, s16, v46, 0 op_sel_hi:[1,0,0]
  19f0: v_fma_f32 v48, -v48, v48, 1.0 clamp
  19f8: v_mul_legacy_f32_e32 v48, v48, v48
  19fc: v_mul_legacy_f32_e32 v46, v48, v47
  1a00: s_branch 17                                          ; -> L_1a48
  1a04: s_nop 0
L_1a08:
  1a08: s_add_u32 s16, s80, 12
  1a0c: v_fmac_f32_e64 v49, s90, s90
  1a14: s_buffer_load_dword s16, s[36:39], s16
  1a1c: v_fma_f32 v45, v46, v45, s20 clamp
  1a24: v_sqrt_f32_e32 v44, v49
  1a28: s_waitcnt lgkmcnt(0)
  1a2c: v_fma_mix_f32 v48, s16, v46, 0 op_sel_hi:[1,0,0]
  1a34: v_fma_f32 v48, -v48, v48, 1.0 clamp
  1a3c: v_mul_legacy_f32_e32 v46, v48, v48
L_1a40:
  1a40: v_mul_legacy_f32_e32 v46, v46, v47
  1a44: s_nop 0
L_1a48:
  1a48: v_mul_legacy_f32_e32 v45, v46, v45
  1a4c: s_nop 0
L_1a50:
  1a50: v_mul_legacy_f32_e32 v46, v27, v38
  1a54: v_mul_legacy_f32_e32 v45, v45, v34
  1a58: v_mov_b32_e32 v48, 0
  1a5c: v_mov_b32_e32 v53, 0
  1a60: v_fmac_f32_e32 v46, v26, v40
  1a64: v_cmp_lt_f32_e32 vcc_lo, 0, v45
  1a68: v_mov_b32_e32 v50, v48
  1a6c: v_fmac_f32_e32 v46, v28, v39
  1a70: s_mov_b32 null, 0
  1a74: v_cmp_gt_f32_e64 s16, v46, -v44
  1a7c: s_or_b32 s16, s12, s16
  1a80: s_and_b32 s16, s16, vcc_lo
  1a84: s_and_saveexec_b32 s81, s16
  1a88: s_cbranch_execz 0xe39                                ; -> L_5370
  1a8c: s_nop 0
  1a90: s_add_u32 s16, s80, 16
  1a94: s_buffer_load_dword s20, s[36:39], s16
  1a9c: s_load_dwordx4 s[16:19], s[4:5], null
  1aa4: s_waitcnt lgkmcnt(0)
  1aa8: s_bfe_u32 s94, s20, 0x90009
  1ab0: s_movk_i32 s20, 0x88
  1ab4: s_mul_i32 s20, s94, s20
  1ab8: s_buffer_load_dword s16, s[16:19], s20
  1ac0: s_waitcnt lgkmcnt(0)
  1ac4: s_bfe_u32 s16, s16, 0x10003
  1acc: s_cmp_eq_u32 s16, 0
  1ad0: s_cbranch_scc1 19                                    ; -> L_1b20
  1ad4: s_nop 0
  1ad8: v_mov_b32_e32 v44, 1.0
  1adc: s_movk_i32 s16, 0x1ff
  1ae0: s_cmp_eq_u32 s94, s16
  1ae4: s_cbranch_scc1 0xd0                                  ; -> L_1e28
  1ae8: s_buffer_load_dword s16, s[84:87], 0x90
  1af0: s_mov_b32 s17, 1
  1af4: s_waitcnt lgkmcnt(0)
  1af8: s_cmp_eq_u32 s16, s94
  1afc: s_cbranch_scc1 0xce                                  ; -> L_1e38
  1b00: s_buffer_load_dwordx8 s[28:35], s[84:87], 0x90
  1b08: s_waitcnt lgkmcnt(0)
  1b0c: s_cmp_eq_u32 s94, s32
  1b10: s_cselect_b32 s17, 1, 0
  1b14: s_cselect_b32 s34, s34, 0
  1b18: s_cselect_b32 s63, s33, 0
  1b1c: s_branch 0xcc                                        ; -> L_1e50
L_1b20:
  1b20: s_add_u32 s16, s80, 24
  1b24: v_mov_b32_e32 v48, 1.0
  1b28: s_buffer_load_dword s16, s[36:39], s16
  1b30: s_mov_b32 s17, 0x10000
  1b38: v_mov_b32_e32 v50, v48
  1b3c: s_waitcnt lgkmcnt(0)
  1b40: s_and_b32 s16, s16, s17
  1b44: s_cmp_eq_u32 s16, 0
  1b48: s_cbranch_scc1 0x651                                 ; -> L_3490
  1b4c: s_nop 0
  1b50: s_load_dwordx4 s[16:19], s[4:5], 0x300
  1b58: s_load_dwordx4 s[40:43], s[4:5], 0x360
  1b60: s_load_dwordx8 s[28:35], s[4:5], 0x1120
  1b68: v_mov_b32_e32 v47, 0
  1b6c: s_load_dwordx4 s[44:47], s[26:27], 0x80
  1b74: s_movk_i32 s20, 96
  1b78: s_add_i32 s21, s80, s20
  1b7c: s_brev_b32 s20, 1
  1b80: s_waitcnt lgkmcnt(0)
  1b84: buffer_load_dword v46, off, s[16:19], 0 offset:1520
  1b8c: v_nop
  1b90: s_buffer_load_dword s18, s[40:43], s21
  1b98: image_load v47, [v20,v21,v47], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  1ba4: s_buffer_load_dwordx2 s[16:17], s[44:47], 76
  1bac: s_waitcnt lgkmcnt(0)
  1bb0: v_cvt_f32_ubyte3_e32 v48, s18
  1bb4: v_mul_legacy_f32_e32 v44, s16, v6
  1bb8: v_mul_legacy_f32_e32 v45, s17, v7
  1bbc: v_fma_f32 v48, 0xbb808081, v48, 1.0                  ; 0xbb808081=-0.003921569f
  1bc8: s_waitcnt vmcnt(1)
  1bcc: s_mov_b32 null, 0
  1bd0: v_readfirstlane_b32 s44, v46
  1bd4: s_and_b32 s16, s44, 63
  1bd8: s_add_u32 s17, s80, 24
  1bdc: v_cvt_f32_ubyte0_e32 v46, s16
  1be0: s_buffer_load_dword s16, s[36:39], s17
  1be8: s_waitcnt vmcnt(0)
  1bec: v_fmac_f32_e32 v47, 0x3f1e377a, v46                  ; 0x3f1e377a=0.618034f
  1bf4: v_fract_f32_e32 v47, v47
  1bf8: s_waitcnt lgkmcnt(0)
  1bfc: s_and_b32 s16, s16, -2.0
  1c00: s_cmp_lg_u32 s16, s20
  1c04: s_cbranch_scc1 26                                    ; -> L_1c70
  1c08: s_buffer_load_dwordx4 s[16:19], s[36:39], s80
  1c10: v_mul_legacy_f32_e64 v46, s90, -0.5
  1c18: s_waitcnt lgkmcnt(0)
  1c1c: v_subrev_f32_e32 v35, s17, v13
  1c20: v_subrev_f32_e32 v36, s16, v11
  1c24: v_subrev_f32_e32 v37, s18, v12
  1c28: v_mul_legacy_f32_e32 v35, v35, v41
  1c2c: v_fmac_f32_e32 v35, v36, v42
  1c30: v_mul_legacy_f32_e64 v36, s90, 0.5
  1c38: v_fmac_f32_e32 v35, v37, v43
  1c3c: v_med3_f32 v35, v35, v46, v36
  1c44: v_fmac_f32_e32 v38, v35, v41
  1c48: v_fmac_f32_e32 v40, v35, v42
  1c4c: v_fmac_f32_e32 v39, v35, v43
  1c50: v_mul_legacy_f32_e32 v42, v38, v38
  1c54: v_fmac_f32_e32 v42, v40, v40
  1c58: v_fmac_f32_e32 v42, v39, v39
  1c5c: v_rsq_f32_e32 v41, v42
  1c60: v_mul_legacy_f32_e32 v36, v40, v41
  1c64: v_mul_legacy_f32_e32 v37, v38, v41
  1c68: v_mul_legacy_f32_e32 v35, v39, v41
  1c6c: s_nop 0
L_1c70:
  1c70: s_load_dwordx4 s[16:19], s[26:27], 0x80
  1c78: v_fma_f32 v41, v47, 0.5, 0.5
  1c80: s_waitcnt lgkmcnt(0)
  1c84: s_buffer_load_dword s16, s[16:19], 0x104
  1c8c: s_waitcnt lgkmcnt(0)
  1c90: v_mul_legacy_f32_e32 v42, s16, v41
  1c94: s_or_b32 s16, s23, s72
  1c98: v_fma_f32 v46, v31, v42, v11
  1ca0: v_fma_f32 v43, v32, v42, v13
  1ca8: v_fma_f32 v42, v33, v42, v12
  1cb0: s_and_saveexec_b32 s16, s16
  1cb4: s_nop 0
  1cb8: v_mul_legacy_f32_e32 v41, v15, v27
  1cbc: s_mov_b32 s17, 0x3ba3d70a                            ; 0x3ba3d70a=0.005f
  1cc4: v_fma_f32 v47, 0x3ba3d70a, v47, s17                  ; 0x3ba3d70a=0.005f
  1cd0: v_fmac_f32_e32 v41, v14, v26
  1cd4: v_fmac_f32_e32 v41, v16, v28
  1cd8: v_mul_legacy_f32_e32 v41, v41, v41
  1cdc: v_fma_f32 v41, -v41, v41, 1.0 clamp
  1ce4: v_mul_legacy_f32_e32 v41, v41, v47
  1ce8: v_fmac_f32_e32 v46, v41, v26
  1cec: v_fmac_f32_e32 v43, v41, v27
  1cf0: v_fmac_f32_e32 v42, v41, v28
  1cf4: s_nop 0
  1cf8: s_mov_b32 exec_lo, s16
  1cfc: v_mov_b32_e32 v41, 0
  1d00: s_xor_b32 s16, s0, -1
  1d04: s_and_saveexec_b32 s20, s16
  1d08: s_cbranch_execz 19                                   ; -> L_1d58
  1d0c: s_nop 0
  1d10: s_load_dwordx4 s[16:19], s[4:5], 0x540
  1d18: s_waitcnt lgkmcnt(0)
  1d1c: buffer_load_dword v41, v8, s[16:19], 0 idxen offset:12
  1d24: v_nop
  1d28: s_load_dwordx4 s[16:19], s[4:5], 0xe0
  1d30: s_waitcnt vmcnt(0)
  1d34: v_lshrrev_b32_e32 v41, 16, v41
  1d38: s_waitcnt lgkmcnt(0)
  1d3c: buffer_load_dword v41, v41, s[16:19], 0 idxen offset:24
  1d44: s_waitcnt vmcnt(0)
  1d48: v_cvt_f32_ubyte3_e32 v41, v41
  1d4c: v_mul_legacy_f32_e32 v41, 0x3b808081, v41            ; 0x3b808081=0.003921569f
  1d54: s_nop 0
L_1d58:
  1d58: s_mov_b32 exec_lo, s20
  1d5c: s_load_dwordx4 s[16:19], s[4:5], 0x360
  1d64: s_load_dwordx4 s[28:31], s[26:27], 0x80
  1d6c: v_mul_legacy_f32_e32 v49, v40, v40
  1d70: s_or_b32 s20, s70, s65
  1d74: s_and_b32 s21, s25, exec_lo
  1d78: s_and_b32 s20, s20, exec_lo
  1d7c: v_fmac_f32_e32 v42, v41, v28
  1d80: v_fmac_f32_e32 v49, v38, v38
  1d84: s_and_b32 s33, s20, s21
  1d88: v_fmac_f32_e32 v43, v41, v27
  1d8c: v_fmac_f32_e32 v46, v41, v26
  1d90: v_fmac_f32_e32 v49, v39, v39
  1d94: v_sqrt_f32_e32 v47, v49
  1d98: s_waitcnt lgkmcnt(0)
  1d9c: s_buffer_load_dword s32, s[28:31], 0xf0
  1da4: s_buffer_load_dwordx2 s[20:21], s[28:31], 0x114
  1dac: s_bcnt1_i32_b32 s28, s33
  1db0: s_cselect_b32 s28, 1, 0
  1db4: s_add_i32 s29, s80, 16
  1db8: v_cmp_ne_u32_e64 vcc_lo, s28, 0
  1dc0: s_buffer_load_dword s16, s[16:19], s29
  1dc8: s_lshr_b32 s17, s22, 17
  1dcc: v_fma_mix_f32 v50, v47, 1.0, -s17 op_sel_hi:[0,0,1]
  1dd4: s_mov_b32 s17, 0x3fe00
  1ddc: v_max_f32_e32 v41, 0, v50
  1de0: s_waitcnt lgkmcnt(0)
  1de4: v_fma_f32 v51, v30, -s21, s20
  1dec: v_mul_legacy_f32_e32 v47, s21, v30
  1df0: s_and_b32 s16, s16, s17
  1df4: v_fmac_f32_e32 v47, v51, v48
  1df8: s_cmp_eq_u32 s16, s17
  1dfc: s_cbranch_scc0 0x3a8                                 ; -> L_2ca0
  1e00: s_load_dwordx4 s[16:19], s[26:27], 0x80
  1e08: v_mul_legacy_f32_e32 v48, s32, v10
  1e0c: s_waitcnt lgkmcnt(0)
  1e10: s_buffer_load_dword s16, s[16:19], 0xf4
  1e18: s_waitcnt lgkmcnt(0)
  1e1c: v_med3_f32 v51, v48, 0, s16
  1e24: s_branch 0x3a8                                       ; -> L_2cc8
L_1e28:
  1e28: v_mov_b32_e32 v53, 0
  1e2c: v_mov_b32_e32 v56, v44
  1e30: v_mov_b32_e32 v41, v53
  1e34: s_branch 0xa98                                       ; -> L_4898
L_1e38:
  1e38: s_buffer_load_dwordx8 s[28:35], s[84:87], 0x90
  1e40: s_waitcnt lgkmcnt(0)
  1e44: s_mov_b32 s34, s30
  1e48: s_mov_b32 s63, s29
  1e4c: s_nop 0
L_1e50:
  1e50: v_mov_b32_e32 v41, 0
  1e54: v_mov_b32_e32 v43, 1.0
  1e58: s_cmp_eq_u32 s17, 0
  1e5c: s_cbranch_scc1 0x66                                  ; -> L_1ff8
  1e60: s_load_dwordx4 s[28:31], s[4:5], null
  1e68: s_load_dwordx4 s[16:19], s[4:5], 0x2c0
  1e70: v_mov_b32_e32 v41, s63
  1e74: v_mov_b32_e32 v48, 1.0
  1e78: s_mov_b32 s22, exec_lo
  1e7c: s_waitcnt lgkmcnt(0)
  1e80: buffer_load_dword v45, v41, s[28:31], 0 idxen offset:40
  1e88: buffer_load_dword v46, v41, s[28:31], 0 idxen offset:44
  1e90: buffer_load_dword v44, v41, s[28:31], 0 idxen offset:48
  1e98: buffer_load_dwordx3 v[58:60], v41, s[28:31], 0 idxen offset:52
  1ea0: buffer_load_dwordx3 v[50:52], off, s[16:19], 0 offset:220
  1ea8: s_waitcnt vmcnt(1)
  1eac: v_add_f32_e32 v41, v59, v13
  1eb0: v_add_f32_e32 v42, v58, v11
  1eb4: v_add_f32_e32 v47, v60, v12
  1eb8: s_waitcnt vmcnt(0)
  1ebc: v_add_f32_e32 v43, v41, v51
  1ec0: v_add_f32_e32 v42, v42, v50
  1ec4: v_add_f32_e32 v41, v47, v52
  1ec8: v_mul_legacy_f32_e32 v47, v43, v46
  1ecc: v_fmac_f32_e32 v47, v42, v45
  1ed0: v_fmac_f32_e32 v47, v41, v44
  1ed4: v_cmpx_nle_f32_e32 0x80000000, v47                   ; 0x80000000=-0f
  1edc: s_cbranch_execz 44                                   ; -> L_1f90
  1ee0: s_load_dwordx4 s[28:31], s[4:5], null
  1ee8: s_movk_i32 s16, 0x88
  1eec: v_rcp_f32_e64 v47, -v47
  1ef4: s_mul_i32 s32, s63, s16
  1ef8: s_add_i32 s16, s32, 16
  1efc: s_add_i32 s20, s32, 32
  1f00: s_addk_i32 s32, 0x74
  1f04: s_waitcnt lgkmcnt(0)
  1f08: s_buffer_load_dwordx4 s[16:19], s[28:31], s16
  1f10: s_buffer_load_dwordx2 s[20:21], s[28:31], s20
  1f18: s_buffer_load_dwordx4 s[28:31], s[28:31], s32
  1f20: s_waitcnt lgkmcnt(0)
  1f24: v_mul_legacy_f32_e32 v48, s17, v43
  1f28: v_mul_legacy_f32_e32 v43, s20, v43
  1f2c: v_fmac_f32_e32 v48, s16, v42
  1f30: v_fmac_f32_e32 v43, s19, v42
  1f34: v_fma_f32 v42, s29, v10, s30 clamp
  1f3c: v_fmac_f32_e32 v48, s18, v41
  1f40: v_fmac_f32_e32 v43, s21, v41
  1f44: v_add_f32_e64 v41, 0xbf6ccccd, s28                   ; 0xbf6ccccd=-0.925f
  1f50: v_mul_legacy_f32_e64 v48, |v48|, |v47|
  1f58: v_mul_legacy_f32_e64 v43, |v43|, |v47|
  1f60: v_fma_f32 v47, -v42, v41, 0x3d999998                 ; 0x3d999998=0.07499999f
  1f6c: v_fma_f32 v41, -v42, v41, 0xbf6ccccd                 ; 0xbf6ccccd=-0.925f
  1f78: v_max_f32_e32 v42, v48, v43
  1f7c: v_rcp_f32_e32 v43, v47
  1f80: v_add_f32_e32 v41, v41, v42
  1f84: v_mul_legacy_f32_e64 v48, v41, v43 clamp
  1f8c: s_nop 0
L_1f90:
  1f90: s_mov_b32 exec_lo, s22
  1f94: v_add_f32_e32 v41, -1.0, v48
  1f98: s_and_b32 s16, s25, exec_lo
  1f9c: v_mov_b32_e32 v43, 1.0
  1fa0: v_fma_f32 v47, v41, s34, 1.0
  1fa8: v_mul_legacy_f32_e32 v42, s34, v41
  1fac: v_mov_b32_e32 v41, 0
  1fb0: v_cmp_gt_f32_e32 vcc_lo, 1.0, v47
  1fb4: s_and_b32 s16, vcc_lo, s16
  1fb8: s_bcnt1_i32_b32 s16, s16
  1fbc: s_cbranch_scc0 14                                    ; -> L_1ff8
  1fc0: v_cmp_gt_f32_e32 vcc_lo, 0x3c23d70a, v47             ; 0x3c23d70a=0.01f
  1fc8: s_and_b32 s16, s25, exec_lo
  1fcc: s_and_b32 s17, vcc_lo, s16
  1fd0: s_xor_b32 s16, s17, s16
  1fd4: s_bcnt1_i32_b32 s16, s16
  1fd8: s_cbranch_scc1 0x6cf                                 ; -> L_3b18
  1fdc: s_nop 0
  1fe0: v_mov_b32_e32 v41, 0
  1fe4: v_mov_b32_e32 v43, 1.0
  1fe8: v_mov_b32_e32 v44, s63
  1fec: v_mov_b32_e32 v42, v41
  1ff0: s_branch 5                                           ; -> L_2008
  1ff4: s_nop 0
L_1ff8:
  1ff8: v_mov_b32_e32 v42, v41
  1ffc: s_nop 0
L_2000:
  2000: v_mov_b32_e32 v44, s94
  2004: s_nop 0
L_2008:
  2008: v_mul_legacy_f32_e32 v49, v27, v37
  200c: s_or_b32 s16, s70, s65
  2010: v_mov_b32_e32 v46, 0
  2014: v_cndmask_b32_e64 v45, 0, 0x3e1eb852, s16            ; 0x3e1eb852=0.155f
  2020: s_xor_b32 s16, s0, -1
  2024: v_fmac_f32_e32 v49, v26, v36
  2028: v_fmac_f32_e32 v49, v28, v35
  202c: s_and_saveexec_b32 s20, s16
  2030: s_cbranch_execz 19                                   ; -> L_2080
  2034: s_nop 0
  2038: s_load_dwordx4 s[16:19], s[4:5], 0x540
  2040: s_waitcnt lgkmcnt(0)
  2044: buffer_load_dword v46, v8, s[16:19], 0 idxen offset:12
  204c: v_nop
  2050: s_load_dwordx4 s[16:19], s[4:5], 0xe0
  2058: s_waitcnt vmcnt(0)
  205c: v_lshrrev_b32_e32 v46, 16, v46
  2060: s_waitcnt lgkmcnt(0)
  2064: buffer_load_dword v46, v46, s[16:19], 0 idxen offset:24
  206c: s_waitcnt vmcnt(0)
  2070: v_cvt_f32_ubyte3_e32 v46, v46
  2074: v_mul_legacy_f32_e32 v46, 0x3b808081, v46            ; 0x3b808081=0.003921569f
  207c: s_nop 0
L_2080:
  2080: s_mov_b32 exec_lo, s20
  2084: s_load_dwordx8 s[28:35], s[4:5], 0x1120
  208c: v_mov_b32_e32 v52, 0
  2090: v_add_f32_e32 v45, v46, v45
  2094: v_mov_b32_e32 v46, 1
  2098: s_load_dwordx4 s[16:19], s[4:5], 0x300
  20a0: s_load_dwordx4 s[40:43], s[4:5], 0x360
  20a8: s_add_i32 s20, s80, 20
  20ac: v_max_f32_e64 v53, v49, v49 clamp
  20b4: v_fma_f32 v47, v45, v26, v11
  20bc: v_fma_f32 v51, v45, v27, v13
  20c4: v_fma_f32 v50, v45, v28, v12
  20cc: v_cmp_lt_f32_e32 vcc_lo, 0, v53
  20d0: s_waitcnt lgkmcnt(0)
  20d4: image_load v48, [v25,v19,v52], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  20e0: image_load v54, [v25,v19,v46], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  20ec: s_buffer_load_dwordx2 s[20:21], s[40:43], s20
  20f4: s_buffer_load_dword s16, s[16:19], 0x5f0
  20fc: s_and_b32 s17, s1, vcc_lo
  2100: s_waitcnt lgkmcnt(0)
  2104: v_fma_mix_f32 v46, s20, s20, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  210c: s_and_b32 s16, s16, 63
  2110: v_cvt_f32_ubyte0_e32 v55, s16
  2114: v_cmp_ge_f32_e64 s16, 0, v49
  211c: v_fma_mix_f32 v46, s20, s20, v46 op_sel_hi:[1,1,0]
  2124: v_fma_mix_f32 v46, s21, s21, v46 op_sel_hi:[1,1,0]
  212c: v_rsq_f32_e32 v46, v46
  2130: v_fma_mix_f32 v57, v46, s20, 0 op_sel_hi:[0,1,0]
  2138: v_fma_mix_f32 v58, v46, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2140: v_readfirstlane_b32 s63, v57
  2144: v_readfirstlane_b32 s91, v58
  2148: s_waitcnt vmcnt(1)
  214c: v_fmac_f32_e32 v48, 0x3f1e377a, v55                  ; 0x3f1e377a=0.618034f
  2154: s_waitcnt vmcnt(0)
  2158: v_fmac_f32_e32 v54, 0x3f1e377a, v55                  ; 0x3f1e377a=0.618034f
  2160: v_fract_f32_e32 v48, v48
  2164: v_trunc_f32_e32 v56, v48
  2168: v_sub_f32_e32 v48, v48, v56
  216c: v_fma_mix_f32 v56, v46, s21, 0 op_sel_hi:[0,1,0]
  2174: v_sin_f32_e32 v45, v48
  2178: v_readfirstlane_b32 s104, v56
  217c: v_cos_f32_e32 v46, v48
  2180: v_fract_f32_e32 v48, v54
  2184: v_and_b32_e32 v54, 0x7fffffff, v49
  218c: s_and_saveexec_b32 s17, s17
  2190: s_cbranch_execz 31                                   ; -> L_2210
  2194: s_nop 0
  2198: v_mul_legacy_f32_e32 v49, v51, v51
  219c: s_load_dwordx4 s[28:31], s[4:5], 0x300
  21a4: v_fmac_f32_e32 v49, v47, v47
  21a8: v_fmac_f32_e32 v49, v50, v50
  21ac: v_rsq_f32_e32 v49, v49
  21b0: s_waitcnt lgkmcnt(0)
  21b4: s_buffer_load_dword s18, s[28:31], 0x134
  21bc: v_mul_legacy_f32_e32 v52, v51, v49
  21c0: v_mul_legacy_f32_e32 v55, v47, v49
  21c4: v_mul_legacy_f32_e32 v49, v50, v49
  21c8: v_mul_legacy_f32_e32 v52, v27, v52
  21cc: v_fma_f32 v52, v26, -v55, -v52
  21d4: v_fmac_f32_e64 v52, -v28, v49
  21dc: v_max_f32_e32 v49, 0x3d000000, v53                   ; 0x3d000000=0.03125f
  21e4: s_waitcnt lgkmcnt(0)
  21e8: v_mul_legacy_f32_e64 v53, s18, 0.5
  21f0: v_mul_legacy_f32_e64 v55, s18, -0.5
  21f8: v_mul_legacy_f32_e32 v52, v52, v9
  21fc: v_rcp_f32_e32 v49, v49
  2200: v_med3_f32 v52, v52, v55, v53
  2208: v_mul_legacy_f32_e64 v52, |v52|, v49
L_2210:
  2210: s_mov_b32 exec_lo, s17
  2214: s_load_dwordx4 s[28:31], s[4:5], null
  221c: v_readfirstlane_b32 s20, v44
  2220: s_movk_i32 s17, 0x88
  2224: v_add_f32_e32 v49, 0x3d99999a, v52                   ; 0x3d99999a=0.075f
  222c: s_lshr_b32 s60, s21, 30
  2230: s_mul_i32 s20, s20, s17
  2234: s_movk_i32 s17, 0x70
  2238: s_add_i32 s17, s20, s17
  223c: s_waitcnt lgkmcnt(0)
  2240: s_buffer_load_dword s17, s[28:31], s17
  2248: s_xor_b32 s30, s16, -1
  224c: s_or_b32 s18, s3, s30
  2250: s_or_b32 s18, s23, s18
  2254: s_xor_b32 s18, s18, -1
  2258: s_and_b32 vcc_lo, s18, s10
  225c: s_brev_b32 s18, -2
  2260: v_cndmask_b32_e32 v49, v52, v49, vcc_lo
  2264: v_cmp_gt_i32_e32 vcc_lo, 0, v44
  2268: v_mov_b32_e32 v44, 0
  226c: v_cndmask_b32_e64 v52, v54, 1.0, s11
  2274: v_cndmask_b32_e64 v49, v49, 0, s11
  227c: s_waitcnt lgkmcnt(0)
  2280: s_and_b32 s22, s17, s18
  2284: s_cbranch_vccnz 10                                   ; -> L_22b0
  2288: s_load_dwordx4 s[28:31], s[4:5], null
  2290: s_waitcnt lgkmcnt(0)
  2294: s_buffer_load_dword s17, s[28:31], s20
  229c: s_waitcnt lgkmcnt(0)
  22a0: s_bfe_u32 s17, s17, 0x20000
  22a8: v_mov_b32_e32 v44, s17
  22ac: s_nop 0
L_22b0:
  22b0: v_max_f32_e64 v53, v52, v52 clamp
  22b8: v_readfirstlane_b32 s17, v44
  22bc: v_add_f32_e32 v44, -1.0, v53
  22c0: s_cmp_eq_u32 s17, 3
  22c4: s_cbranch_scc0 0x218                                 ; -> L_2b28
  22c8: s_load_dwordx4 s[44:47], s[4:5], null
  22d0: s_load_dwordx4 s[28:31], s[4:5], 0x2c0
  22d8: s_add_i32 s19, s20, 52
  22dc: v_mul_legacy_f32_e32 v53, 0.5, v46
  22e0: s_add_i32 s18, s20, 44
  22e4: s_movk_i32 s21, 92
  22e8: s_movk_i32 s32, 0x64
  22ec: s_add_i32 s17, s20, 12
  22f0: v_mul_legacy_f32_e32 v55, s22, v53
  22f4: s_add_i32 s21, s20, s21
  22f8: s_add_i32 s43, s20, s32
  22fc: v_mul_legacy_f32_e32 v57, 0x3e800000, v46            ; 0x3e800000=0.25f
  2304: v_mul_legacy_f32_e32 v54, s22, v45
  2308: v_mul_legacy_f32_e32 v59, v55, v55
  230c: v_mul_legacy_f32_e32 v56, 0.5, v45
  2310: v_mul_legacy_f32_e32 v58, 0x3e800000, v45            ; 0x3e800000=0.25f
  2318: v_mul_legacy_f32_e32 v55, s22, v57
  231c: v_mul_legacy_f32_e32 v54, v54, v54
  2320: s_movk_i32 s40, 0x3092
  2324: s_mov_b32 s41, 0xc00000
  232c: s_waitcnt lgkmcnt(0)
  2330: s_buffer_load_dword s82, s[44:47], s20
  2338: s_buffer_load_dwordx4 s[60:63], s[44:47], s19
  2340: s_buffer_load_dwordx4 s[48:51], s[28:31], 0xdc
  2348: s_buffer_load_dwordx2 s[18:19], s[44:47], s18
  2350: s_buffer_load_dwordx8 s[28:35], s[44:47], s17
  2358: s_buffer_load_dword s17, s[44:47], s21
  2360: s_buffer_load_dword s21, s[44:47], s43
  2368: s_waitcnt lgkmcnt(0)
  236c: s_movk_i32 s51, 76
  2370: v_mul_legacy_f32_e32 v60, v55, v55
  2374: s_add_i32 s20, s20, s51
  2378: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2380: s_buffer_load_dword s44, s[44:47], s20
  2388: s_mov_b32 s43, 0
  238c: s_bfe_u32 s20, s82, 0x80010
  2394: v_add_f32_e32 v51, s61, v51
  2398: s_lshl_b32 s20, s20, 7
  239c: v_add_f32_e32 v47, s60, v47
  23a0: v_cvt_f32_u32_e32 v55, s20
  23a4: s_bfe_u32 s20, s82, 0x80008
  23ac: v_add_f32_e32 v51, s49, v51
  23b0: s_lshl_b32 s20, s20, 7
  23b4: v_add_f32_e32 v62, s62, v50
  23b8: v_rcp_iflag_f32_e32 v61, v55
  23bc: v_cvt_f32_u32_e32 v50, s20
  23c0: v_mul_legacy_f32_e32 v63, s18, v51
  23c4: v_add_f32_e32 v47, s48, v47
  23c8: v_mul_legacy_f32_e32 v64, v51, v51
  23cc: v_mul_legacy_f32_e32 v65, s30, v51
  23d0: v_mul_legacy_f32_e32 v51, s33, v51
  23d4: v_add_f32_e32 v62, s50, v62
  23d8: v_fmac_f32_e32 v63, s35, v47
  23dc: v_fmac_f32_e32 v64, v47, v47
  23e0: v_mul_legacy_f32_e32 v61, v50, v61
  23e4: v_fmac_f32_e32 v65, s29, v47
  23e8: v_fmac_f32_e32 v51, s32, v47
  23ec: v_fmac_f32_e32 v63, s19, v62
  23f0: v_fmac_f32_e32 v64, v62, v62
  23f4: v_mul_legacy_f32_e32 v47, s22, v61
  23f8: s_lshl_b32 s18, s28, 5
  23fc: v_fmac_f32_e32 v65, s31, v62
  2400: v_rcp_f32_e32 v61, v63
  2404: v_fmac_f32_e32 v51, s34, v62
  2408: v_mul_legacy_f32_e32 v66, v56, v47
  240c: v_mul_legacy_f32_e32 v62, v58, v47
  2410: s_load_dwordx8 s[28:35], s[6:7], s18
  2418: v_sqrt_f32_e32 v63, v64
  241c: v_mul_legacy_f32_e32 v64, v47, v46
  2420: v_fmac_f32_e32 v59, v66, v66
  2424: v_fmac_f32_e32 v60, v62, v62
  2428: s_waitcnt lgkmcnt(0)
  242c: v_cmp_le_f32_e64 s19, s44, 0
  2434: v_fmac_f32_e32 v54, v64, v64
  2438: v_mul_legacy_f32_e32 v64, v65, v61
  243c: v_mul_legacy_f32_e32 v61, v51, v61
  2440: v_sqrt_f32_e32 v59, v59
  2444: v_sub_f32_e32 v49, v63, v49
  2448: v_fma_f32 v51, v64, -0.5, 0.5
  2450: v_sqrt_f32_e32 v63, v54
  2454: v_fma_f32 v54, v61, 0.5, 0.5
  245c: v_fma_f32 v49, s17, v49, -s21
  2464: v_fma_f32 v62, s22, -v53, v51
  246c: v_fma_f32 v61, s22, v45, v51
  2474: v_sqrt_f32_e32 v60, v60
  2478: v_fma_f32 v65, v56, v47, v54
  2480: v_fma_f32 v64, v47, v46, v54
  2488: v_fma_f32 v59, v59, v44, v49
  2490: v_fma_f32 v66, v45, -s22, v51
  2498: v_fma_f32 v63, v63, v44, v49
  24a0: v_fma_f32 v67, v46, -v47, v54
  24a8: v_fma_f32 v53, s22, v53, v51
  24b0: v_fma_f32 v56, v47, -v56, v54
  24b8: v_cmp_lt_f32_e64 s17, s44, s22
  24c0: image_sample_c_lz v61, [v63,v61,v64], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  24cc: image_sample_c_lz v62, [v59,v62,v65], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  24d8: v_fma_f32 v64, s22, v57, v51
  24e0: v_fma_f32 v65, v47, -v58, v54
  24e8: v_fma_f32 v44, v60, v44, v49
  24f0: image_sample_c_lz v60, [v63,v66,v67], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  24fc: v_fma_f32 v57, s22, -v57, v51
  2504: v_fma_f32 v47, v58, v47, v54
  250c: image_sample_c_lz v53, [v59,v53,v56], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2518: image_sample_c_lz v56, [v44,v64,v65], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2524: s_or_b32 s17, s17, s19
  2528: image_sample_c_lz v44, [v44,v57,v47], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2534: s_or_b32 s16, s16, s17
  2538: s_xor_b32 s16, s16, -1
  253c: s_waitcnt vmcnt(4)
  2540: v_add_f32_e32 v47, v62, v61
  2544: s_waitcnt vmcnt(2)
  2548: v_add_f32_e32 v53, v53, v60
  254c: s_waitcnt vmcnt(1)
  2550: v_add_f32_e32 v47, v47, v56
  2554: s_waitcnt vmcnt(0)
  2558: v_add_f32_e32 v53, v53, v44
  255c: v_mul_legacy_f32_e32 v44, 0x3eaaaaab, v47            ; 0x3eaaaaab=0.3333333f
  2564: v_mul_legacy_f32_e32 v56, 0x3eaaaaab, v53            ; 0x3eaaaaab=0.3333333f
  256c: v_mov_b32_e32 v53, 0
  2570: s_and_saveexec_b32 s40, s16
  2574: s_cbranch_execz 0x16a                                ; -> L_2b20
  2578: v_rcp_f32_e32 v53, v50
  257c: v_mul_legacy_f32_e32 v56, v50, v45
  2580: v_mul_legacy_f32_e32 v57, v50, v46
  2584: s_load_dwordx8 s[28:35], s[6:7], s18
  258c: v_mov_b32_e32 v58, v51
  2590: v_rcp_f32_e32 v55, v55
  2594: v_mul_legacy_f32_e32 v60, s44, v56
  2598: v_mov_b32_e32 v59, v54
  259c: v_mov_b32_e32 v62, v51
  25a0: v_mov_b32_e32 v63, v54
  25a4: v_mul_legacy_f32_e32 v61, v53, v57
  25a8: v_mul_legacy_f32_e32 v57, s44, v57
  25ac: v_mul_legacy_f32_e32 v56, v53, v56
  25b0: v_mov_b32_e32 v64, v51
  25b4: v_mov_b32_e32 v65, v54
  25b8: v_mul_legacy_f32_e32 v60, v60, v55
  25bc: v_mul_legacy_f32_e32 v61, s44, v61
  25c0: v_mul_legacy_f32_e32 v57, v57, v55
  25c4: v_mul_legacy_f32_e32 v56, s44, v56
  25c8: s_movk_i32 s16, 0x92
  25cc: v_fmac_f32_e32 v59, 0x3d100000, v60                  ; 0x3d100000=0.03515625f
  25d4: v_fmac_f32_e32 v63, 0xbdc80000, v60                  ; 0xbdc80000=-0.09765625f
  25dc: v_sub_f32_e32 v60, v46, v45
  25e0: v_fmac_f32_e32 v58, 0x3d100000, v61                  ; 0x3d100000=0.03515625f
  25e8: v_fmac_f32_e32 v62, 0xbdc80000, v61                  ; 0xbdc80000=-0.09765625f
  25f0: v_add_f32_e32 v61, v46, v45
  25f4: s_mov_b32 s17, 0xc00000
  25fc: s_brev_b32 s18, 40
  2600: s_mov_b32 s19, 0
  2604: v_fmac_f32_e32 v64, 0xbe440000, v56                  ; 0xbe440000=-0.1914062f
  260c: s_waitcnt lgkmcnt(0)
  2610: image_sample_lz v58, [v58,v59], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  261c: image_sample_lz v59, [v62,v63], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2628: v_mov_b32_e32 v63, v51
  262c: v_fmac_f32_e32 v65, 0x3e440000, v57                  ; 0x3e440000=0.1914062f
  2634: v_mul_legacy_f32_e32 v60, v50, v60
  2638: v_mul_legacy_f32_e32 v66, 0x3eab1811, v61            ; 0x3eab1811=0.334168f
  2640: v_sub_f32_e32 v45, v45, v46
  2644: v_fmac_f32_e32 v63, 0x3ea20000, v56                  ; 0x3ea20000=0.3164062f
  264c: image_sample_lz v62, [v64,v65], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2658: v_mov_b32_e32 v64, v54
  265c: v_mul_legacy_f32_e32 v56, v66, v50
  2660: v_mul_legacy_f32_e32 v65, v53, v60
  2664: v_mul_legacy_f32_e32 v45, v50, v45
  2668: v_mov_b32_e32 v66, v51
  266c: v_fmac_f32_e32 v64, 0xbea20000, v57                  ; 0xbea20000=-0.3164062f
  2674: v_mul_legacy_f32_e32 v56, s44, v56
  2678: v_mul_legacy_f32_e32 v46, s44, v65
  267c: v_mov_b32_e32 v57, v51
  2680: v_mul_legacy_f32_e32 v65, 0x3eeef74c, v61            ; 0x3eeef74c=0.4667305f
  2688: image_sample_lz v63, [v63,v64], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2694: v_mul_legacy_f32_e32 v64, v53, v45
  2698: v_fma_f32 v56, v56, v55, v54
  26a0: v_fmac_f32_e32 v57, 0x3eab1811, v46                  ; 0x3eab1811=0.334168f
  26a8: v_mul_legacy_f32_e32 v46, v65, v50
  26ac: v_mul_legacy_f32_e32 v65, 0x3f1f1333, v61            ; 0x3f1f1333=0.6213867f
  26b4: v_mul_legacy_f32_e32 v64, s44, v64
  26b8: v_mul_legacy_f32_e32 v61, 0x3f4c52b0, v61            ; 0x3f4c52b0=0.7981367f
  26c0: image_sample_lz v56, [v57,v56], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  26cc: v_mul_legacy_f32_e32 v46, s44, v46
  26d0: v_mul_legacy_f32_e32 v57, s44, v60
  26d4: v_mul_legacy_f32_e32 v65, v65, v50
  26d8: v_mul_legacy_f32_e32 v50, v61, v50
  26dc: v_mul_legacy_f32_e32 v45, s44, v45
  26e0: v_fmac_f32_e32 v66, 0x3eeef74c, v64                  ; 0x3eeef74c=0.4667305f
  26e8: v_fma_f32 v46, v55, -v46, v54
  26f0: v_mul_legacy_f32_e32 v60, v65, v53
  26f4: v_mul_legacy_f32_e32 v57, v55, v57
  26f8: v_mov_b32_e32 v64, v54
  26fc: v_mul_legacy_f32_e32 v45, v55, v45
  2700: image_sample_lz v46, [v66,v46], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  270c: v_fma_f32 v60, s44, -v60, v51
  2714: v_mul_legacy_f32_e32 v50, v50, v53
  2718: v_fmac_f32_e32 v64, 0x3f1f1333, v57                  ; 0x3f1f1333=0.6213867f
  2720: v_fmac_f32_e32 v54, 0x3f4c52b0, v45                  ; 0x3f4c52b0=0.7981367f
  2728: v_fma_f32 v45, |s59|, v52, s21
  2730: v_mov_b32_e32 v52, v49
  2734: v_fmac_f32_e32 v51, s44, v50
  2738: image_sample_lz v55, [v60,v64], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2744: v_mov_b32_e32 v50, v49
  2748: v_min_f32_e32 v45, 0x3ca3d70a, v45                   ; 0x3ca3d70a=0.02f
  2750: v_mov_b32_e32 v57, v49
  2754: image_sample_lz v51, [v51,v54], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2760: v_mov_b32_e32 v54, v49
  2764: v_mov_b32_e32 v61, v49
  2768: v_mul_legacy_f32_e32 v45, v45, v48
  276c: v_mov_b32_e32 v48, v49
  2770: v_fmac_f32_e64 v45, s44, s21
  2778: v_fmac_f32_e32 v48, 0xbd100000, v45                  ; 0xbd100000=-0.03515625f
  2780: v_fmac_f32_e32 v50, 0xbdc80000, v45                  ; 0xbdc80000=-0.09765625f
  2788: v_fmac_f32_e32 v52, 0xbe440000, v45                  ; 0xbe440000=-0.1914062f
  2790: v_fmac_f32_e32 v54, 0xbea20000, v45                  ; 0xbea20000=-0.3164062f
  2798: v_fmac_f32_e32 v57, 0xbf290000, v45                  ; 0xbf290000=-0.6601562f
  27a0: v_fmac_f32_e32 v61, 0xbf610000, v45                  ; 0xbf610000=-0.8789062f
  27a8: s_waitcnt vmcnt(7)
  27ac: v_cmp_gt_f32_e64 s19, v48, v58
  27b4: s_waitcnt vmcnt(6)
  27b8: v_cmp_gt_f32_e64 s18, v50, v59
  27c0: v_mov_b32_e32 v48, v49
  27c4: v_cndmask_b32_e64 v50, 0, 0x3f770000, s19            ; 0x3f770000=0.9648438f
  27d0: v_fmac_f32_e32 v48, 0xbef20000, v45                  ; 0xbef20000=-0.4726562f
  27d8: s_waitcnt vmcnt(5)
  27dc: v_cmp_gt_f32_e32 vcc_lo, v52, v62
  27e0: v_cndmask_b32_e64 v52, 0, 0x3f670000, s18            ; 0x3f670000=0.9023438f
  27ec: v_mul_legacy_f32_e32 v58, v50, v58
  27f0: v_add_f32_e32 v60, v52, v50
  27f4: v_fmac_f32_e32 v58, v52, v59
  27f8: s_waitcnt vmcnt(4)
  27fc: v_cmp_gt_f32_e64 s16, v54, v63
  2804: v_cndmask_b32_e64 v54, 0, 0x3f4f0000, vcc_lo         ; 0x3f4f0000=0.8085938f
  2810: v_add_f32_e32 v60, v60, v54
  2814: v_fmac_f32_e32 v58, v54, v62
  2818: s_waitcnt vmcnt(3)
  281c: v_cmp_gt_f32_e64 s17, v48, v56
  2824: v_cndmask_b32_e64 v48, 0, 0x3f2f0000, s16            ; 0x3f2f0000=0.6835938f
  2830: v_cndmask_b32_e64 v54, 2, 0, s18
  2838: v_add_f32_e32 v50, v60, v48
  283c: v_mov_b32_e32 v60, v49
  2840: v_fmac_f32_e32 v58, v48, v63
  2844: s_waitcnt vmcnt(2)
  2848: v_cmp_gt_f32_e64 s20, v57, v46
  2850: v_cndmask_b32_e64 v57, 0, 0x3f070000, s17            ; 0x3f070000=0.5273438f
  285c: v_fmac_f32_e32 v60, 0xbf908000, v45                  ; 0xbf908000=-1.128906f
  2864: v_add_f32_e32 v50, v50, v57
  2868: v_fmac_f32_e32 v58, v57, v56
  286c: s_waitcnt vmcnt(1)
  2870: v_cmp_gt_f32_e64 s21, v61, v55
  2878: v_cndmask_b32_e64 v61, 0, 0x3eae0000, s20            ; 0x3eae0000=0.3398438f
  2884: v_cndmask_b32_e64 v56, 8, 0, s16
  288c: s_waitcnt vmcnt(0)
  2890: v_cmp_gt_f32_e64 s22, v60, v51
  2898: v_cndmask_b32_e64 v52, 0, 0x3df80000, s21            ; 0x3df80000=0.1210938f
  28a4: v_add_f32_e32 v45, v50, v61
  28a8: v_cndmask_b32_e64 v50, 0, 1, s19
  28b0: v_fmac_f32_e32 v58, v61, v46
  28b4: v_cndmask_b32_e64 v48, 0, 0xbe040000, s22            ; 0xbe040000=-0.1289062f
  28c0: v_add_f32_e32 v45, v45, v52
  28c4: v_or_b32_e32 v50, v54, v50
  28c8: v_cndmask_b32_e64 v54, 4, 0, vcc_lo
  28d0: v_fmac_f32_e32 v58, v52, v55
  28d4: v_add_f32_e32 v45, v45, v48
  28d8: v_or3_b32 v50, v50, v54, v56
  28e0: v_cndmask_b32_e64 v54, 16, 0, s17
  28e8: v_cndmask_b32_e64 v56, 32, 0, s20
  28f0: v_max_f32_e32 v46, 0x3727c5ac, v45                   ; 0x3727c5ac=1e-05f
  28f8: v_fmac_f32_e32 v58, v48, v51
  28fc: v_cndmask_b32_e64 v48, 64, 0, s21
  2904: v_cmp_lg_f32_e64 s21, 0, v45
  290c: v_or3_b32 v50, v50, v54, v56
  2914: v_rcp_f32_e32 v46, v46
  2918: v_or_b32_e32 v51, v50, v48
  291c: v_cndmask_b32_e64 v48, 0x80, 0, s22
  2928: v_mul_legacy_f32_e32 v52, v58, v46
  292c: v_fmac_f32_e64 v49, -v58, v46
  2934: v_or_b32_e32 v48, v51, v48
  2938: v_max_f32_e32 v46, 0x38d1b717, v52                   ; 0x38d1b717=0.0001f
  2940: v_mul_legacy_f32_e32 v49, s44, v49
  2944: v_cmp_eq_u32_e64 s20, 1, v48
  294c: v_add_f32_e32 v52, v53, v53
  2950: v_rcp_f32_e32 v46, v46
  2954: v_cndmask_b32_e64 v49, 0, v49, s21
  295c: s_and_b32 s21, s25, exec_lo
  2960: s_and_b32 s20, s20, s21
  2964: s_xor_b32 s20, s20, s21
  2968: s_bcnt1_i32_b32 s20, s20
  296c: s_cselect_b32 s20, 0, 1
  2970: v_mul_legacy_f32_e32 v46, v49, v46
  2974: v_cmp_ne_u32_e64 s21, s20, 0
  297c: v_mov_b32_e32 v49, 0
  2980: v_cmp_le_f32_e64 s20, v46, v52
  2988: s_or_b32 s20, s21, s20
  298c: s_xor_b32 s21, s20, -1
  2990: s_and_saveexec_b32 s21, s21
  2994: s_cbranch_execz 88                                   ; -> L_2af8
  2998: v_rcp_f32_e32 v49, s44
  299c: v_lshrrev_b32_e32 v50, 5, v50
  29a0: v_lshrrev_b32_e32 v51, 6, v51
  29a4: v_and_b32_e32 v50, 1, v50
  29a8: v_and_b32_e32 v51, 1, v51
  29ac: v_mul_legacy_f32_e64 v49, v46, v49 clamp
  29b4: v_max_f32_e32 v49, 0x3d000000, v49                   ; 0x3d000000=0.03125f
  29bc: v_mul_legacy_f32_e32 v49, v49, v49
  29c0: v_min_f32_e32 v52, 0x3aa20000, v49                   ; 0x3aa20000=0.001235962f
  29c8: v_min_f32_e32 v53, 0x3c1c4000, v49                   ; 0x3c1c4000=0.009536743f
  29d0: v_min_f32_e32 v54, 0x3d161000, v49                   ; 0x3d161000=0.03663635f
  29d8: v_min_f32_e32 v55, 0x3dcd0800, v49                   ; 0x3dcd0800=0.1001129f
  29e0: v_add_f32_e64 v52, 0xba800000, v52 clamp             ; 0xba800000=-0.0009765625f
  29ec: v_add_f32_e64 v53, 0xbaa20000, v53 clamp             ; 0xbaa20000=-0.001235962f
  29f8: v_add_f32_e64 v54, 0xbc1c4000, v54 clamp             ; 0xbc1c4000=-0.009536743f
  2a04: v_add_f32_e64 v55, 0xbd161000, v55 clamp             ; 0xbd161000=-0.03663635f
  2a10: v_cndmask_b32_e64 v52, v52, 0, s19
  2a18: v_cndmask_b32_e64 v53, v53, 0, s18
  2a20: v_cndmask_b32_e64 v54, v54, 0, vcc_lo
  2a28: v_cndmask_b32_e64 v55, v55, 0, s16
  2a30: v_cmp_eq_u32_e32 vcc_lo, 1, v50
  2a34: v_fmac_f32_e32 v52, 0x39aaaaab, v47                  ; 0x39aaaaab=0.0003255208f
  2a3c: v_lshrrev_b32_e32 v47, 7, v48
  2a40: v_min_f32_e32 v48, 0x3e64c400, v49                   ; 0x3e64c400=0.2234039f
  2a48: v_add_f32_e32 v52, v52, v53
  2a4c: v_min_f32_e32 v53, 0x3edf2200, v49                   ; 0x3edf2200=0.4358063f
  2a54: v_add_f32_e64 v48, 0xbdcd0800, v48 clamp             ; 0xbdcd0800=-0.1001129f
  2a60: v_and_b32_e32 v47, 1, v47
  2a64: v_add_f32_e32 v52, v52, v54
  2a68: v_min_f32_e32 v54, 0x3f45c100, v49                   ; 0x3f45c100=0.7724762f
  2a70: v_add_f32_e64 v53, 0xbe64c400, v53 clamp             ; 0xbe64c400=-0.2234039f
  2a7c: v_cndmask_b32_e64 v48, v48, 0, s17
  2a84: v_add_f32_e32 v52, v52, v55
  2a88: v_min_f32_e32 v55, 0x3fa32080, v49                   ; 0x3fa32080=1.274429f
  2a90: v_cndmask_b32_e32 v50, 0, v53, vcc_lo
  2a94: v_add_f32_e64 v54, 0xbedf2200, v54 clamp             ; 0xbedf2200=-0.4358063f
  2aa0: v_cmp_eq_u32_e32 vcc_lo, 1, v51
  2aa4: v_add_f32_e32 v48, v52, v48
  2aa8: v_add_f32_e64 v52, 0xbf45c100, v55 clamp             ; 0xbf45c100=-0.7724762f
  2ab4: v_cndmask_b32_e32 v51, 0, v54, vcc_lo
  2ab8: v_add_f32_e32 v48, v48, v50
  2abc: v_cmp_eq_u32_e32 vcc_lo, 1, v47
  2ac0: v_rcp_f32_e32 v50, v49
  2ac4: v_mul_legacy_f32_e32 v49, 0x3b23d70a, v46            ; 0x3b23d70a=0.0025f
  2acc: v_add_f32_e32 v48, v48, v51
  2ad0: v_cndmask_b32_e32 v47, 0, v52, vcc_lo
  2ad4: v_cmp_le_f32_e32 vcc_lo, 0x42c80000, v46             ; 0x42c80000=100f
  2adc: v_add_f32_e32 v47, v48, v47
  2ae0: v_cndmask_b32_e32 v46, 0, v49, vcc_lo
  2ae4: v_mul_legacy_f32_e32 v49, v47, v50
  2ae8: v_fma_f32 v47, -v47, v50, 1.0
  2af0: v_fmac_f32_e32 v49, v47, v46
  2af4: s_nop 0
L_2af8:
  2af8: s_mov_b32 exec_lo, s21
  2afc: v_cmp_neq_f32_e32 vcc_lo, 0, v45
  2b00: v_cndmask_b32_e64 v45, 0, 1, s20
  2b08: v_cndmask_b32_e32 v44, 1.0, v44, vcc_lo
  2b0c: v_xor_b32_e32 v53, 1, v45
  2b10: v_cndmask_b32_e64 v44, v49, v44, s20
  2b18: v_mov_b32_e32 v56, v44
  2b1c: s_nop 0
L_2b20:
  2b20: s_mov_b32 exec_lo, s40
  2b24: s_branch 0x754                                       ; -> L_4878
L_2b28:
  2b28: s_load_dwordx4 s[40:43], s[4:5], null
  2b30: s_load_dwordx4 s[28:31], s[4:5], 0x2c0
  2b38: s_add_i32 s17, s20, 52
  2b3c: s_movk_i32 s21, 0x64
  2b40: s_add_i32 s21, s20, s21
  2b44: s_waitcnt lgkmcnt(0)
  2b48: s_buffer_load_dwordx4 s[48:51], s[40:43], s17
  2b50: s_buffer_load_dwordx4 s[44:47], s[28:31], 0xdc
  2b58: s_waitcnt lgkmcnt(0)
  2b5c: s_add_i32 s51, s20, 12
  2b60: s_add_i32 s17, s20, 44
  2b64: s_buffer_load_dwordx8 s[28:35], s[40:43], s51
  2b6c: s_buffer_load_dwordx2 s[18:19], s[40:43], s17
  2b74: s_movk_i32 s17, 92
  2b78: s_add_i32 s17, s20, s17
  2b7c: s_buffer_load_dword s17, s[40:43], s17
  2b84: s_buffer_load_dword s94, s[40:43], s21
  2b8c: v_add_f32_e32 v51, s49, v51
  2b90: v_add_f32_e32 v47, s48, v47
  2b94: v_add_f32_e32 v50, s50, v50
  2b98: s_buffer_load_dword s49, s[40:43], s20
  2ba0: v_add_f32_e32 v51, s45, v51
  2ba4: v_add_f32_e32 v47, s44, v47
  2ba8: v_add_f32_e32 v50, s46, v50
  2bac: s_waitcnt lgkmcnt(0)
  2bb0: v_mul_legacy_f32_e32 v53, s30, v51
  2bb4: v_mul_legacy_f32_e32 v54, s33, v51
  2bb8: v_mul_legacy_f32_e32 v51, s18, v51
  2bbc: v_fmac_f32_e32 v53, s29, v47
  2bc0: v_fmac_f32_e32 v54, s32, v47
  2bc4: v_fmac_f32_e32 v51, s35, v47
  2bc8: v_fmac_f32_e32 v53, s31, v50
  2bcc: v_fmac_f32_e32 v54, s34, v50
  2bd0: v_fmac_f32_e32 v51, s19, v50
  2bd4: s_bfe_u32 s21, s49, 0x10006
  2bdc: v_mul_legacy_f32_e32 v47, v53, v53
  2be0: s_cmp_lg_u32 s21, 0
  2be4: s_cselect_b32 s32, exec_lo, 0
  2be8: s_and_b32 s50, s60, 2
  2bec: v_fmac_f32_e32 v47, v54, v54
  2bf0: s_cmp_eq_u32 s50, 0
  2bf4: s_cselect_b32 s21, exec_lo, 0
  2bf8: s_cmp_lg_u32 s60, 1
  2bfc: v_fmac_f32_e32 v47, v51, v51
  2c00: s_cselect_b32 s28, exec_lo, 0
  2c04: s_and_b32 s21, s28, s21
  2c08: v_sqrt_f32_e32 v50, v47
  2c0c: s_and_b32 vcc_lo, exec_lo, s21
  2c10: v_rsq_f32_e32 v55, v47
  2c14: v_sub_f32_e32 v47, v50, v49
  2c18: v_mul_legacy_f32_e64 v49, -v51, v55
  2c20: v_fma_f32 v47, s17, v47, -s94
  2c28: v_mul_legacy_f32_e64 v50, -v54, v55
  2c30: v_mul_legacy_f32_e64 v51, -v53, v55
  2c38: s_cbranch_vccnz 0x217                                ; -> L_3498
  2c3c: s_nop 0
  2c40: s_load_dwordx4 s[28:31], s[4:5], null
  2c48: s_add_i32 s17, s20, 64
  2c4c: s_waitcnt lgkmcnt(0)
  2c50: s_buffer_load_dwordx4 s[28:31], s[28:31], s17
  2c58: s_waitcnt lgkmcnt(0)
  2c5c: v_mul_legacy_f32_e32 v53, s29, v50
  2c60: v_fmac_f32_e32 v53, s28, v51
  2c64: v_fmac_f32_e32 v53, s30, v49
  2c68: v_fma_f32 v54, -v53, v50, s29
  2c70: v_fma_f32 v55, -v53, v51, s28
  2c78: v_fma_f32 v53, -v53, v49, s30
  2c80: v_mul_legacy_f32_e32 v56, v54, v54
  2c84: v_fmac_f32_e32 v56, v55, v55
  2c88: v_fmac_f32_e32 v56, v53, v53
  2c8c: v_rsq_f32_e32 v56, v56
  2c90: v_mul_legacy_f32_e32 v57, v54, v56
  2c94: v_mul_legacy_f32_e32 v55, v55, v56
  2c98: v_mul_legacy_f32_e32 v54, v53, v56
  2c9c: s_branch 0x232                                       ; -> L_3568
L_2ca0:
  2ca0: v_max_f32_e64 v50, v22, v22 clamp
  2ca8: v_sub_f32_e64 v51, 0x3fc00000, s32                   ; 0x3fc00000=1.5f
  2cb4: v_fmac_f32_e32 v51, 0x40900000, v50                  ; 0x40900000=4.5f
  2cbc: v_fma_f32 v51, v51, v48, s32
  2cc4: s_nop 0
L_2cc8:
  2cc8: v_mov_b32_e32 v48, 1.0
  2ccc: s_mov_b32 s22, exec_lo
  2cd0: v_mov_b32_e32 v50, v48
  2cd4: v_cmpx_lt_f32_e32 0, v41
  2cd8: s_cbranch_execz 0x1eb                                ; -> L_3488
  2cdc: s_nop 0
  2ce0: v_rsq_f32_e32 v48, v49
  2ce4: s_load_dwordx4 s[16:19], s[26:27], 0x80
  2cec: s_buffer_load_dwordx16 s[28:43], s[52:55], 0x160
  2cf4: v_min_f32_e32 v49, v51, v41
  2cf8: s_add_i32 s44, s44, 1
  2cfc: v_mov_b32_e32 v53, v7
  2d00: s_and_b32 s20, s44, 63
  2d04: v_mov_b32_e32 v54, v6
  2d08: v_cvt_f32_ubyte0_e32 v52, s20
  2d0c: v_mov_b32_e32 v55, s67
  2d10: v_mul_legacy_f32_e32 v40, v48, v40
  2d14: v_mul_legacy_f32_e32 v38, v48, v38
  2d18: v_mul_legacy_f32_e32 v39, v48, v39
  2d1c: v_fmac_f32_e32 v53, 0x40b2d2d8, v52                  ; 0x40b2d2d8=5.588238f
  2d24: v_fmac_f32_e32 v54, 0x40b2d2d8, v52                  ; 0x40b2d2d8=5.588238f
  2d2c: v_fma_f32 v40, v40, v49, v46
  2d34: v_fma_f32 v38, v38, v49, v43
  2d3c: v_fma_f32 v39, v39, v49, v42
  2d44: v_cndmask_b32_e32 v55, s66, v55, vcc_lo
  2d48: v_mul_legacy_f32_e32 v37, v27, v37
  2d4c: s_waitcnt lgkmcnt(0)
  2d50: v_mul_legacy_f32_e32 v48, s31, v40
  2d54: v_mul_legacy_f32_e32 v49, s29, v40
  2d58: v_mul_legacy_f32_e32 v50, s28, v40
  2d5c: s_buffer_load_dwordx2 s[28:29], s[16:19], 68
  2d64: v_mul_legacy_f32_e32 v60, s31, v46
  2d68: v_fmac_f32_e32 v48, s35, v38
  2d6c: v_fmac_f32_e32 v49, s33, v38
  2d70: v_fmac_f32_e32 v50, s32, v38
  2d74: v_mul_legacy_f32_e32 v40, s30, v40
  2d78: v_fmac_f32_e32 v60, s35, v43
  2d7c: v_fmac_f32_e32 v48, s39, v39
  2d80: v_fmac_f32_e32 v49, s37, v39
  2d84: v_fmac_f32_e32 v50, s36, v39
  2d88: v_fmac_f32_e32 v40, s34, v38
  2d8c: v_mul_legacy_f32_e32 v38, s30, v46
  2d90: v_add_f32_e32 v48, s43, v48
  2d94: v_subrev_f32_e64 v49, v49, -s41
  2d9c: v_add_f32_e32 v50, s40, v50
  2da0: v_fmac_f32_e32 v60, s39, v42
  2da4: v_fmac_f32_e32 v38, s34, v43
  2da8: v_rcp_f32_e32 v51, v48
  2dac: v_add_f32_e64 v49, v49, v48 div:2
  2db4: v_add_f32_e64 v48, v50, v48 div:2
  2dbc: v_mul_legacy_f32_e32 v50, 0x3bbf4590, v53            ; 0x3bbf4590=0.00583715f
  2dc4: s_buffer_load_dword s32, s[16:19], 0x110
  2dcc: s_buffer_load_dwordx2 s[20:21], s[16:19], 0xfc
  2dd4: s_mov_b32 null, 0
  2dd8: v_readfirstlane_b32 s16, v55
  2ddc: v_fmac_f32_e32 v38, s38, v42
  2de0: v_fmac_f32_e32 v50, 0x3d897143, v54                  ; 0x3d897143=0.06711056f
  2de8: v_fmac_f32_e32 v40, s38, v39
  2dec: v_fma_f32 v49, v49, v51, -v45
  2df4: v_fma_f32 v48, v48, v51, -v44
  2dfc: v_add_f32_e32 v42, s43, v60
  2e00: v_fract_f32_e32 v50, v50
  2e04: s_lshl_b32 s16, s16, 5
  2e08: v_mul_legacy_f32_e32 v52, 0x3d000000, v49            ; 0x3d000000=0.03125f
  2e10: v_mul_legacy_f32_e32 v54, 0x3d000000, v48            ; 0x3d000000=0.03125f
  2e18: v_add_f32_e32 v40, s42, v40
  2e1c: v_mul_legacy_f32_e32 v50, 0x4253ee82, v50            ; 0x4253ee82=52.98292f
  2e24: s_load_dwordx8 s[44:51], s[6:7], s16
  2e2c: s_waitcnt lgkmcnt(0)
  2e30: v_mul_legacy_f32_e32 v53, s29, v52
  2e34: v_mul_legacy_f32_e32 v56, s28, v54
  2e38: v_rcp_f32_e32 v42, v42
  2e3c: v_fract_f32_e32 v50, v50
  2e40: v_add_f32_e32 v38, s42, v38
  2e44: v_mul_legacy_f32_e32 v53, v53, v53
  2e48: v_mul_legacy_f32_e32 v60, v40, v51
  2e4c: s_brev_b32 s30, 40
  2e50: v_add_f32_e32 v55, 0x3f1e377a, v50                   ; 0x3f1e377a=0.618034f
  2e58: s_mov_b32 s29, 0xc00000
  2e60: v_fmac_f32_e32 v53, v56, v56
  2e64: s_movk_i32 s28, 0x1b6
  2e68: v_fmac_f32_e64 v60, -v38, v42
  2e70: v_fract_f32_e32 v55, v55
  2e74: v_mul_legacy_f32_e32 v38, v38, v42
  2e78: v_rsq_f32_e32 v53, v53
  2e7c: s_mov_b32 s31, 0
  2e80: v_mul_legacy_f32_e32 v42, 0x3d000000, v60            ; 0x3d000000=0.03125f
  2e88: v_mul_legacy_f32_e32 v58, 0x3d266666, v49            ; 0x3d266666=0.040625f
  2e90: v_mul_legacy_f32_e32 v59, 0x3d266666, v48            ; 0x3d266666=0.040625f
  2e98: v_mul_legacy_f32_e32 v39, 0x3d5851ea, v49            ; 0x3d5851ea=0.05281249f
  2ea0: v_mul_legacy_f32_e32 v43, 0x3d5851ea, v48            ; 0x3d5851ea=0.05281249f
  2ea8: v_mul_legacy_f32_e32 v64, 0x3d8c9ba5, v49            ; 0x3d8c9ba5=0.06865624f
  2eb0: v_mul_legacy_f32_e32 v65, 0x3d8c9ba5, v48            ; 0x3d8c9ba5=0.06865624f
  2eb8: v_mul_legacy_f32_e32 v67, 0x3db6ca56, v49            ; 0x3db6ca56=0.08925311f
  2ec0: v_fmac_f32_e32 v45, v52, v53
  2ec4: v_fmac_f32_e32 v44, v54, v53
  2ec8: v_fmac_f32_e32 v38, v42, v53
  2ecc: v_mul_legacy_f32_e32 v68, 0x3db6ca56, v48            ; 0x3db6ca56=0.08925311f
  2ed4: v_mul_legacy_f32_e32 v73, 0x3deda0a2, v49            ; 0x3deda0a2=0.116029f
  2edc: v_fma_f32 v57, v55, v52, v45
  2ee4: v_fma_f32 v56, v55, v54, v44
  2eec: v_fma_f32 v54, v50, v54, v44
  2ef4: v_fma_f32 v52, v50, v52, v45
  2efc: v_fmac_f32_e32 v45, 0x3d000000, v49                  ; 0x3d000000=0.03125f
  2f04: v_fmac_f32_e32 v44, 0x3d000000, v48                  ; 0x3d000000=0.03125f
  2f0c: v_fma_f32 v40, v40, v51, -v38
  2f14: v_mul_legacy_f32_e32 v74, 0x3deda0a2, v48            ; 0x3deda0a2=0.116029f
  2f1c: image_sample_lz v52, [v54,v52], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2f28: v_fma_f32 v61, v55, v58, v45
  2f30: v_fma_f32 v46, v55, v59, v44
  2f38: v_fma_f32 v59, v50, v59, v44
  2f40: v_fma_f32 v58, v50, v58, v45
  2f48: image_sample_lz v53, [v56,v57], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2f54: v_sub_f32_e32 v51, v38, v40
  2f58: v_fmac_f32_e32 v45, 0x3d266666, v49                  ; 0x3d266666=0.040625f
  2f60: v_fmac_f32_e32 v44, 0x3d266666, v48                  ; 0x3d266666=0.040625f
  2f68: image_sample_lz v54, [v59,v58], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2f74: image_sample_lz v46, [v46,v61], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2f80: v_mul_legacy_f32_e32 v47, v51, v47
  2f84: v_fma_f32 v63, v55, v39, v45
  2f8c: v_fma_f32 v62, v55, v43, v44
  2f94: v_fma_f32 v43, v50, v43, v44
  2f9c: v_fma_f32 v39, v50, v39, v45
  2fa4: v_fmac_f32_e32 v44, 0x3d5851ea, v48                  ; 0x3d5851ea=0.05281249f
  2fac: v_max_f32_e64 v40, |v40|, v47
  2fb4: v_fma_f32 v56, v42, v50, v38
  2fbc: v_fmac_f32_e32 v45, 0x3d5851ea, v49                  ; 0x3d5851ea=0.05281249f
  2fc4: v_mov_b32_e32 v57, v38
  2fc8: image_sample_lz v62, [v62,v63], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2fd4: image_sample_lz v39, [v43,v39], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2fe0: v_fma_f32 v59, v55, v65, v44
  2fe8: v_fma_f32 v61, v50, v65, v44
  2ff0: v_fma_f32 v65, v55, v64, v45
  2ff8: v_fma_f32 v64, v50, v64, v45
  3000: v_fmac_f32_e32 v56, 0x3d000000, v40                  ; 0x3d000000=0.03125f
  3008: v_fmac_f32_e32 v44, 0x3d8c9ba5, v48                  ; 0x3d8c9ba5=0.06865624f
  3010: v_fmac_f32_e32 v57, 0x3d000000, v40                  ; 0x3d000000=0.03125f
  3018: v_fmac_f32_e32 v45, 0x3d8c9ba5, v49                  ; 0x3d8c9ba5=0.06865624f
  3020: image_sample_lz v59, [v59,v65], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  302c: v_fmac_f32_e32 v38, 0x3d000000, v60                  ; 0x3d000000=0.03125f
  3034: v_fma_f32 v47, v55, v68, v44
  303c: v_fma_f32 v63, v50, v68, v44
  3044: v_fma_f32 v68, v55, v67, v45
  304c: v_fma_f32 v67, v50, v67, v45
  3054: v_fmac_f32_e32 v45, 0x3db6ca56, v49                  ; 0x3db6ca56=0.08925311f
  305c: v_fmac_f32_e32 v44, 0x3db6ca56, v48                  ; 0x3db6ca56=0.08925311f
  3064: v_fmac_f32_e32 v57, v55, v42
  3068: image_sample_lz v47, [v47,v68], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3074: v_mul_legacy_f32_e32 v58, 0x3d266666, v60            ; 0x3d266666=0.040625f
  307c: v_fma_f32 v76, v50, v73, v45
  3084: v_fma_f32 v75, v50, v74, v44
  308c: v_fmac_f32_e32 v45, v55, v73
  3090: v_fmac_f32_e32 v44, v55, v74
  3094: v_fma_f32 v51, v58, v50, v38
  309c: v_mov_b32_e32 v66, v38
  30a0: image_sample_lz v75, [v75,v76], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  30ac: v_fmac_f32_e32 v38, 0x3d266666, v60                  ; 0x3d266666=0.040625f
  30b4: image_sample_lz v44, v[44:45], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  30bc: v_mul_legacy_f32_e32 v69, 0x3d5851ea, v60            ; 0x3d5851ea=0.05281249f
  30c4: v_fmac_f32_e32 v66, 0x3d266666, v40                  ; 0x3d266666=0.040625f
  30cc: v_mul_legacy_f32_e32 v43, 0x3d8c9ba5, v60            ; 0x3d8c9ba5=0.06865624f
  30d4: v_mov_b32_e32 v72, v38
  30d8: v_mul_legacy_f32_e32 v70, 0x3d8c9ba5, v40            ; 0x3d8c9ba5=0.06865624f
  30e0: v_fma_f32 v71, v69, v50, v38
  30e8: v_fmac_f32_e32 v51, 0x3d266666, v40                  ; 0x3d266666=0.040625f
  30f0: v_fmac_f32_e32 v38, 0x3d5851ea, v60                  ; 0x3d5851ea=0.05281249f
  30f8: v_fmac_f32_e32 v72, 0x3d5851ea, v40                  ; 0x3d5851ea=0.05281249f
  3100: v_fma_f32 v48, v43, v50, v70
  3108: v_fmac_f32_e32 v66, v55, v58
  310c: v_mov_b32_e32 v49, s20
  3110: v_mov_b32_e32 v76, v38
  3114: v_mul_legacy_f32_e32 v68, 0x3db6ca56, v60            ; 0x3db6ca56=0.08925311f
  311c: v_add_f32_e32 v48, v48, v38
  3120: v_fmac_f32_e32 v38, 0x3d8c9ba5, v60                  ; 0x3d8c9ba5=0.06865624f
  3128: v_mul_legacy_f32_e32 v42, 0x3db6ca56, v40            ; 0x3db6ca56=0.08925311f
  3130: v_fmac_f32_e32 v72, v55, v69
  3134: v_mul_legacy_f32_e32 v58, 0x3deda0a2, v60            ; 0x3deda0a2=0.116029f
  313c: v_fmac_f32_e32 v71, 0x3d5851ea, v40                  ; 0x3d5851ea=0.05281249f
  3144: v_mul_legacy_f32_e32 v73, 0x3deda0a2, v40            ; 0x3deda0a2=0.116029f
  314c: v_mul_legacy_f32_e32 v74, 0x3d266666, v40            ; 0x3d266666=0.040625f
  3154: v_mul_legacy_f32_e32 v65, 0x3d000000, v40            ; 0x3d000000=0.03125f
  315c: v_fmac_f32_e32 v76, 0x3d8c9ba5, v40                  ; 0x3d8c9ba5=0.06865624f
  3164: v_mov_b32_e32 v45, v38
  3168: v_fma_f32 v69, v68, v50, v42
  3170: v_fmac_f32_e32 v37, v26, v36
  3174: v_fmac_f32_e32 v76, v55, v43
  3178: v_fmac_f32_e32 v45, 0x3db6ca56, v40                  ; 0x3db6ca56=0.08925311f
  3180: v_fmac_f32_e32 v37, v28, v35
  3184: v_fmac_f32_e32 v45, v55, v68
  3188: v_max_f32_e32 v37, 0, v37
  318c: v_mul_legacy_f32_e64 v37, 0x41a00000, v37 clamp      ; 0x41a00000=20f
  3198: s_waitcnt vmcnt(9)
  319c: v_cmp_gt_f32_e64 s63, 0, v52
  31a4: v_sub_f32_e64 v52, v56, |v52|
  31ac: image_sample_lz v56, [v61,v64], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  31b8: s_waitcnt vmcnt(9)
  31bc: v_cmp_gt_f32_e32 vcc_lo, 0, v53
  31c0: v_sub_f32_e64 v53, v57, |v53|
  31c8: image_sample_lz v57, [v63,v67], s[44:51], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  31d4: v_cndmask_b32_e64 v61, s32, v49, s63
  31dc: s_waitcnt vmcnt(9)
  31e0: v_cmp_gt_f32_e64 s18, 0, v54
  31e8: s_waitcnt vmcnt(8)
  31ec: v_cmp_gt_f32_e64 s62, 0, v46
  31f4: v_cndmask_b32_e32 v63, s32, v49, vcc_lo
  31f8: v_sub_f32_e64 v46, v66, |v46|
  3200: v_sub_f32_e64 v51, v51, |v54|
  3208: v_cndmask_b32_e64 v64, s32, v49, s18
  3210: v_cndmask_b32_e64 v66, s32, v49, s62
  3218: v_cmp_lt_f32_e64 s17, |v52|, v65
  3220: v_cmp_lt_f32_e64 s18, |v46|, v74
  3228: v_fma_f32 v46, v58, v50, v73
  3230: v_sub_f32_e32 v63, 1.0, v63
  3234: v_cmp_lt_f32_e64 s20, |v53|, v65
  323c: s_waitcnt vmcnt(7)
  3240: v_cmp_gt_f32_e64 s62, 0, v62
  3248: s_waitcnt vmcnt(6)
  324c: v_cmp_gt_f32_e32 vcc_lo, 0, v39
  3250: v_sub_f32_e32 v66, 1.0, v66
  3254: v_sub_f32_e32 v61, 1.0, v61
  3258: v_sub_f32_e32 v64, 1.0, v64
  325c: v_cndmask_b32_e64 v54, s32, v49, s62
  3264: v_cndmask_b32_e32 v65, s32, v49, vcc_lo
  3268: v_cmp_lt_f32_e64 vcc_lo, |v51|, v74
  3270: v_mul_legacy_f32_e32 v50, 0x3d5851ea, v40            ; 0x3d5851ea=0.05281249f
  3278: v_sub_f32_e64 v39, v71, |v39|
  3280: v_sub_f32_e64 v52, v72, |v62|
  3288: v_add_f32_e32 v67, v69, v38
  328c: v_fmac_f32_e32 v38, 0x3db6ca56, v60                  ; 0x3db6ca56=0.08925311f
  3294: s_waitcnt vmcnt(5)
  3298: v_cmp_gt_f32_e64 s30, 0, v59
  32a0: v_cndmask_b32_e64 v43, 1.0, v63, s20
  32a8: v_cndmask_b32_e64 v51, 1.0, v61, s17
  32b0: v_cndmask_b32_e64 v53, 1.0, v66, s18
  32b8: v_cndmask_b32_e32 v60, 1.0, v64, vcc_lo
  32bc: v_cmp_lt_f32_e64 s17, |v39|, v50
  32c4: v_sub_f32_e32 v63, 1.0, v65
  32c8: v_cmp_lt_f32_e64 vcc_lo, |v52|, v50
  32d0: v_sub_f32_e32 v54, 1.0, v54
  32d4: v_cndmask_b32_e64 v62, s32, v49, s30
  32dc: v_add_f32_e32 v46, v46, v38
  32e0: v_fmac_f32_e32 v38, 0x3deda0a2, v40                  ; 0x3deda0a2=0.116029f
  32e8: s_waitcnt vmcnt(4)
  32ec: v_cmp_gt_f32_e64 s18, 0, v47
  32f4: v_mul_legacy_f32_e32 v39, v60, v51
  32f8: v_mul_legacy_f32_e32 v40, v53, v43
  32fc: v_cndmask_b32_e32 v51, 1.0, v54, vcc_lo
  3300: v_cndmask_b32_e64 v50, 1.0, v63, s17
  3308: v_sub_f32_e64 v43, v76, |v59|
  3310: v_fmac_f32_e32 v38, v55, v58
  3314: v_cndmask_b32_e64 v52, s32, v49, s18
  331c: v_mul_legacy_f32_e32 v36, v40, v51
  3320: v_sub_f32_e32 v54, 1.0, v62
  3324: v_cmp_lt_f32_e64 s17, |v43|, v70
  332c: v_sub_f32_e64 v43, v45, |v47|
  3334: s_waitcnt vmcnt(3)
  3338: v_cmp_gt_f32_e64 s18, 0, v75
  3340: v_mul_legacy_f32_e32 v39, v39, v50
  3344: v_sub_f32_e32 v51, 1.0, v52
  3348: v_cndmask_b32_e64 v45, 1.0, v54, s17
  3350: s_waitcnt vmcnt(2)
  3354: v_sub_f32_e64 v38, v38, |v44|
  335c: v_mul_legacy_f32_e32 v36, v36, v45
  3360: s_waitcnt vmcnt(1)
  3364: v_cmp_gt_f32_e64 s19, 0, v56
  336c: v_sub_f32_e64 v48, v48, |v56|
  3374: v_cndmask_b32_e64 v61, s32, v49, s19
  337c: s_waitcnt vmcnt(0)
  3380: v_cmp_gt_f32_e64 s30, 0, v57
  3388: v_cmp_lt_f32_e64 vcc_lo, |v48|, v70
  3390: v_sub_f32_e64 v40, v67, |v57|
  3398: v_cndmask_b32_e64 v48, s32, v49, s18
  33a0: v_sub_f32_e32 v56, 1.0, v61
  33a4: v_cndmask_b32_e64 v53, s32, v49, s30
  33ac: v_cmp_gt_f32_e64 s30, 0, v44
  33b4: v_cmp_lt_f32_e64 s16, |v40|, v42
  33bc: v_sub_f32_e32 v44, 1.0, v48
  33c0: v_cndmask_b32_e32 v47, 1.0, v56, vcc_lo
  33c4: v_cmp_lt_f32_e64 vcc_lo, |v43|, v42
  33cc: v_cndmask_b32_e64 v49, s32, v49, s30
  33d4: v_sub_f32_e32 v50, 1.0, v53
  33d8: v_mul_legacy_f32_e32 v35, v39, v47
  33dc: v_sub_f32_e64 v39, v46, |v75|
  33e4: v_cndmask_b32_e32 v42, 1.0, v51, vcc_lo
  33e8: v_cndmask_b32_e64 v40, 1.0, v50, s16
  33f0: v_sub_f32_e32 v43, 1.0, v49
  33f4: v_cmp_lt_f32_e64 s16, |v38|, v73
  33fc: v_cmp_lt_f32_e64 vcc_lo, |v39|, v73
  3404: v_mul_legacy_f32_e32 v36, v36, v42
  3408: v_mul_legacy_f32_e32 v35, v35, v40
  340c: v_cndmask_b32_e64 v38, 1.0, v43, s16
  3414: v_cndmask_b32_e32 v46, 1.0, v44, vcc_lo
  3418: v_fma_f32 v42, v36, v38, -1.0
  3420: v_fma_f32 v40, v35, v46, -1.0
  3428: v_fma_f32 v45, v42, v37, 1.0
  3430: v_fma_f32 v37, v40, v37, 1.0
  3438: v_mul_legacy_f32_e64 v40, s21, v10 clamp
  3440: v_fma_f32 v39, v36, v38, -v45
  3448: v_fma_f32 v35, v35, v46, -v37
  3450: v_fmac_f32_e64 v45, v39, v40 clamp
  3458: v_fmac_f32_e64 v37, v40, v35 clamp
  3460: v_mul_legacy_f32_e64 v35, 0x41555555, v41 clamp      ; 0x41555555=13.33333f
  346c: v_add_f32_e32 v36, -1.0, v37
  3470: v_add_f32_e32 v37, -1.0, v45
  3474: v_fma_f32 v50, v36, v35, 1.0
  347c: v_fma_f32 v48, v37, v35, 1.0
  3484: s_nop 0
L_3488:
  3488: s_mov_b32 exec_lo, s22
  348c: s_nop 0
L_3490:
  3490: v_mov_b32_e32 v53, 0
  3494: s_branch 0x7b6                                       ; -> L_5370
L_3498:
  3498: v_cmp_lt_f32_e64 s17, |v49|, |v51|
  34a0: v_cmp_lt_f32_e64 s21, |v49|, |v50|
  34a8: v_and_b32_e32 v53, 0x7fffffff, v51
  34b0: v_and_b32_e32 v54, 0x7fffffff, v50
  34b8: v_and_b32_e32 v55, 0x7fffffff, v49
  34c0: s_or_b32 s17, s17, s21
  34c4: s_and_saveexec_b32 s21, s17
  34c8: s_cbranch_execz 27                                   ; -> L_3538
  34cc: s_nop 0
  34d0: v_cmp_lt_f32_e32 vcc_lo, v54, v53
  34d4: v_cmp_lt_f32_e64 s17, v54, v55
  34dc: s_or_b32 s17, vcc_lo, s17
  34e0: s_and_saveexec_b32 s17, s17
  34e4: s_nop 0
  34e8: v_bfi_b32 v53, 0x7fffffff, 1.0, v51
  34f4: v_cmp_lg_f32_e32 vcc_lo, 0, v51
  34f8: v_mov_b32_e32 v55, 0
  34fc: v_cndmask_b32_e32 v53, 0, v53, vcc_lo
  3500: v_sub_f32_e32 v54, 0, v53
  3504: s_nop 0
  3508: s_andn2_b32 exec_lo, s17, exec_lo
  350c: s_nop 0
  3510: v_bfi_b32 v53, 0x7fffffff, 1.0, v50
  351c: v_cmp_lg_f32_e32 vcc_lo, 0, v50
  3520: v_mov_b32_e32 v54, 0
  3524: v_cndmask_b32_e32 v53, 0, v53, vcc_lo
  3528: v_sub_f32_e32 v55, 0, v53
  352c: s_nop 0
  3530: s_mov_b32 exec_lo, s17
  3534: s_nop 0
L_3538:
  3538: s_andn2_b32 exec_lo, s21, exec_lo
  353c: s_nop 0
  3540: v_bfi_b32 v53, 0x7fffffff, 1.0, v49
  354c: v_cmp_lg_f32_e32 vcc_lo, 0, v49
  3550: v_mov_b32_e32 v54, 0
  3554: v_cndmask_b32_e32 v53, 0, v53, vcc_lo
  3558: v_sub_f32_e32 v55, 0, v53
  355c: s_nop 0
  3560: s_mov_b32 exec_lo, s21
  3564: v_mov_b32_e32 v57, 0
L_3568:
  3568: v_mul_legacy_f32_e32 v53, v57, v49
  356c: s_movk_i32 s17, 76
  3570: s_movk_i32 s44, 0x3092
  3574: s_add_i32 s20, s20, s17
  3578: s_buffer_load_dword s17, s[40:43], s51
  3580: v_fma_f32 v60, v54, v50, -v53
  3588: v_mul_legacy_f32_e32 v53, v54, v51
  358c: s_load_dwordx4 s[28:31], s[4:5], null
  3594: s_mov_b32 s45, 0xc00000
  359c: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  35a4: s_mov_b32 s47, 0
  35a8: v_fma_f32 v61, v55, v49, -v53
  35b0: v_mul_legacy_f32_e32 v53, v55, v50
  35b4: v_mov_b32_e32 v77, v50
  35b8: v_mov_b32_e32 v78, v49
  35bc: v_fma_f32 v62, v57, v51, -v53
  35c4: v_mul_legacy_f32_e32 v53, v61, v61
  35c8: v_fmac_f32_e32 v53, v60, v60
  35cc: s_waitcnt lgkmcnt(0)
  35d0: s_lshl_b32 s61, s17, 5
  35d4: s_buffer_load_dwordx2 s[20:21], s[28:31], s20
  35dc: v_fmac_f32_e32 v53, v62, v62
  35e0: v_rsq_f32_e32 v63, v53
  35e4: v_add_f32_e64 v53, s22, s22
  35ec: v_mul_legacy_f32_e32 v56, v45, v53
  35f0: v_mul_legacy_f32_e32 v53, v46, v53
  35f4: v_mul_legacy_f32_e32 v64, v56, v57
  35f8: v_mul_legacy_f32_e32 v67, v53, v61
  35fc: v_mul_legacy_f32_e32 v66, v53, v60
  3600: v_mul_legacy_f32_e32 v59, v56, v55
  3604: v_mul_legacy_f32_e32 v53, v53, v62
  3608: v_mul_legacy_f32_e32 v65, v56, v54
  360c: v_fma_f32 v71, v67, v63, v64
  3614: v_mul_legacy_f32_e32 v68, v67, v63
  3618: v_fma_f32 v70, v66, v63, v59
  3620: v_mul_legacy_f32_e32 v58, v66, v63
  3624: v_fma_f32 v72, v53, v63, v65
  362c: v_add_f32_e32 v74, v71, v50
  3630: v_mul_legacy_f32_e32 v71, v71, v71
  3634: v_add_f32_e32 v73, v70, v51
  3638: v_mul_legacy_f32_e32 v69, v53, v63
  363c: v_add_f32_e32 v75, v72, v49
  3640: v_fma_f32 v68, v56, v57, -v68
  3648: v_fmac_f32_e32 v71, v70, v70
  364c: v_cubetc_f32 v76, v73, v74, v75
  3654: v_fmac_f32_e32 v71, v72, v72
  3658: v_cndmask_b32_e64 v72, 0, 1, s32
  3660: s_load_dwordx8 s[28:35], s[6:7], s61
  3668: v_sqrt_f32_e32 v70, v71
  366c: v_cubeid_f32 v71, v73, v74, v75
  3674: v_readfirstlane_b32 s62, v72
  3678: v_cubema_f32 v72, v73, v74, v75
  3680: v_cubesc_f32 v73, v73, v74, v75
  3688: v_fma_f32 v74, 0.5, v68, v50
  3690: v_cvt_u32_f32_e32 v71, v71
  3694: v_rcp_f32_e64 v72, |v72|
  369c: v_fma_f32 v70, v70, v44, v47
  36a4: v_lshrrev_b32_e32 v71, s62, v71
  36a8: v_cvt_f32_u32_e32 v71, v71
  36ac: v_fma_f32 v73, v72, v73, 0.5
  36b4: v_fma_f32 v72, v72, v76, 0.5
  36bc: s_waitcnt lgkmcnt(0)
  36c0: image_sample_c_lz v70, [v70,v73,v72,v71], s[28:35], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  36cc: v_fma_f32 v71, v56, v55, -v58
  36d4: v_fma_f32 v56, v56, v54, -v69
  36dc: v_mul_legacy_f32_e32 v69, 0.5, v68
  36e0: v_mul_legacy_f32_e32 v58, 0.5, v71
  36e4: v_mul_legacy_f32_e32 v72, 0.5, v56
  36e8: v_mul_legacy_f32_e32 v69, v69, v69
  36ec: v_fma_f32 v73, 0.5, v71, v51
  36f4: v_fma_f32 v75, 0.5, v56, v49
  36fc: v_fmac_f32_e32 v69, v58, v58
  3700: v_cubetc_f32 v76, v73, v74, v75
  3708: v_fmac_f32_e32 v69, v72, v72
  370c: v_cubema_f32 v72, v73, v74, v75
  3714: v_sqrt_f32_e32 v58, v69
  3718: v_cubeid_f32 v69, v73, v74, v75
  3720: v_cubesc_f32 v73, v73, v74, v75
  3728: v_rcp_f32_e64 v72, |v72|
  3730: v_cvt_u32_f32_e32 v69, v69
  3734: v_fma_f32 v58, v58, v44, v47
  373c: v_lshrrev_b32_e32 v69, s62, v69
  3740: v_fma_f32 v73, v72, v73, 0.5
  3748: v_fma_f32 v72, v72, v76, 0.5
  3750: v_cvt_f32_u32_e32 v69, v69
  3754: v_mov_b32_e32 v76, v51
  3758: image_sample_c_lz v58, [v58,v73,v72,v69], s[28:35], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  3764: v_fma_f32 v69, v66, v63, -v59
  376c: v_fma_f32 v72, v53, v63, -v65
  3774: v_fma_f32 v59, -v66, v63, -v59
  377c: v_fma_f32 v53, -v53, v63, -v65
  3784: v_mul_legacy_f32_e32 v73, 0x3e800000, v69            ; 0x3e800000=0.25f
  378c: v_mul_legacy_f32_e32 v75, 0x3e800000, v72            ; 0x3e800000=0.25f
  3794: v_fmac_f32_e32 v76, 0x3e800000, v69                  ; 0x3e800000=0.25f
  379c: v_fmac_f32_e32 v78, 0x3e800000, v72                  ; 0x3e800000=0.25f
  37a4: v_add_f32_e32 v65, v59, v51
  37a8: s_waitcnt vmcnt(0)
  37ac: v_add_f32_e32 v58, v58, v70
  37b0: v_fma_f32 v70, v67, v63, -v64
  37b8: v_fma_f32 v64, -v67, v63, -v64
  37c0: v_add_f32_e32 v67, v53, v49
  37c4: v_mul_legacy_f32_e32 v74, 0x3e800000, v70            ; 0x3e800000=0.25f
  37cc: v_fmac_f32_e32 v77, 0x3e800000, v70                  ; 0x3e800000=0.25f
  37d4: v_add_f32_e32 v66, v64, v50
  37d8: v_mul_legacy_f32_e32 v64, v64, v64
  37dc: v_mul_legacy_f32_e32 v74, v74, v74
  37e0: v_cubetc_f32 v79, v76, v77, v78
  37e8: v_fmac_f32_e32 v64, v59, v59
  37ec: v_cubeid_f32 v59, v65, v66, v67
  37f4: v_fmac_f32_e32 v74, v73, v73
  37f8: v_fmac_f32_e32 v64, v53, v53
  37fc: v_cvt_u32_f32_e32 v59, v59
  3800: v_fmac_f32_e32 v74, v75, v75
  3804: v_cubema_f32 v75, v76, v77, v78
  380c: v_sqrt_f32_e32 v53, v64
  3810: v_cubema_f32 v64, v65, v66, v67
  3818: v_lshrrev_b32_e32 v59, s62, v59
  381c: v_sqrt_f32_e32 v73, v74
  3820: v_cubeid_f32 v74, v76, v77, v78
  3828: v_cubesc_f32 v76, v76, v77, v78
  3830: v_cvt_f32_u32_e32 v59, v59
  3834: v_rcp_f32_e64 v75, |v75|
  383c: v_cvt_u32_f32_e32 v74, v74
  3840: v_fma_f32 v53, v53, v44, v47
  3848: v_fma_f32 v73, v73, v44, v47
  3850: v_lshrrev_b32_e32 v74, s62, v74
  3854: v_rcp_f32_e64 v64, |v64|
  385c: v_fma_f32 v76, v75, v76, 0.5
  3864: v_fma_f32 v75, v75, v79, 0.5
  386c: v_cvt_f32_u32_e32 v74, v74
  3870: image_sample_c_lz v73, [v73,v76,v75,v74], s[28:35], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  387c: s_waitcnt vmcnt(0)
  3880: v_add_f32_e32 v58, v58, v73
  3884: v_cubetc_f32 v73, v65, v66, v67
  388c: v_cubesc_f32 v65, v65, v66, v67
  3894: v_fma_f32 v66, 0.5, v69, v51
  389c: v_fma_f32 v67, 0.5, v70, v50
  38a4: v_fma_f32 v65, v64, v65, 0.5
  38ac: v_fma_f32 v64, v64, v73, 0.5
  38b4: image_sample_c_lz v53, [v53,v65,v64,v59], s[28:35], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  38c0: v_mul_legacy_f32_e32 v64, 0.5, v70
  38c4: v_mul_legacy_f32_e32 v59, 0.5, v69
  38c8: v_mul_legacy_f32_e32 v65, 0.5, v72
  38cc: v_fma_f32 v69, 0.5, v72, v49
  38d4: v_mul_legacy_f32_e32 v64, v64, v64
  38d8: v_cubetc_f32 v70, v66, v67, v69
  38e0: v_fmac_f32_e32 v64, v59, v59
  38e4: v_fmac_f32_e32 v64, v65, v65
  38e8: v_cubema_f32 v65, v66, v67, v69
  38f0: v_sqrt_f32_e32 v59, v64
  38f4: v_cubeid_f32 v64, v66, v67, v69
  38fc: v_cubesc_f32 v66, v66, v67, v69
  3904: v_mov_b32_e32 v67, v50
  3908: v_rcp_f32_e64 v65, |v65|
  3910: v_cvt_u32_f32_e32 v64, v64
  3914: v_fmac_f32_e32 v67, 0x3e800000, v68                  ; 0x3e800000=0.25f
  391c: v_fma_f32 v59, v59, v44, v47
  3924: v_lshrrev_b32_e32 v64, s62, v64
  3928: v_fma_f32 v66, v65, v66, 0.5
  3930: v_fma_f32 v65, v65, v70, 0.5
  3938: v_cvt_f32_u32_e32 v64, v64
  393c: image_sample_c_lz v59, [v59,v66,v65,v64], s[28:35], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  3948: v_mul_legacy_f32_e32 v64, 0x3e800000, v68            ; 0x3e800000=0.25f
  3950: v_mov_b32_e32 v68, v49
  3954: v_mul_legacy_f32_e32 v65, 0x3e800000, v56            ; 0x3e800000=0.25f
  395c: v_mov_b32_e32 v66, v51
  3960: v_fmac_f32_e32 v68, 0x3e800000, v56                  ; 0x3e800000=0.25f
  3968: v_mul_legacy_f32_e32 v56, v64, v64
  396c: v_fmac_f32_e32 v66, 0x3e800000, v71                  ; 0x3e800000=0.25f
  3974: v_cubetc_f32 v64, v66, v67, v68
  397c: s_waitcnt vmcnt(0)
  3980: v_add_f32_e32 v53, v59, v53
  3984: v_mul_legacy_f32_e32 v59, 0x3e800000, v71            ; 0x3e800000=0.25f
  398c: v_fmac_f32_e32 v56, v59, v59
  3990: v_cubema_f32 v59, v66, v67, v68
  3998: v_fmac_f32_e32 v56, v65, v65
  399c: v_rcp_f32_e64 v59, |v59|
  39a4: v_cubesc_f32 v65, v66, v67, v68
  39ac: v_sqrt_f32_e32 v56, v56
  39b0: v_fma_f32 v65, v59, v65, 0.5
  39b8: v_fma_f32 v59, v59, v64, 0.5
  39c0: v_fma_f32 v44, v56, v44, v47
  39c8: v_cubeid_f32 v56, v66, v67, v68
  39d0: v_cvt_u32_f32_e32 v56, v56
  39d4: v_lshrrev_b32_e32 v56, s62, v56
  39d8: v_cvt_f32_u32_e32 v56, v56
  39dc: image_sample_c_lz v44, [v44,v65,v59,v56], s[28:35], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  39e8: v_max_f32_e64 v59, s20, s21
  39f0: v_cmp_gt_f32_e32 vcc_lo, s22, v59
  39f4: v_cmp_ge_f32_e64 s17, 0, v59
  39fc: s_or_b32 s17, vcc_lo, s17
  3a00: s_or_b32 s16, s16, s17
  3a04: s_xor_b32 s16, s16, -1
  3a08: s_waitcnt vmcnt(0)
  3a0c: v_add_f32_e32 v44, v53, v44
  3a10: v_mov_b32_e32 v53, 0
  3a14: v_mul_legacy_f32_e32 v56, 0x3eaaaaab, v44            ; 0x3eaaaaab=0.3333333f
  3a1c: v_mul_legacy_f32_e32 v44, 0x3eaaaaab, v58            ; 0x3eaaaaab=0.3333333f
  3a24: s_and_saveexec_b32 s22, s16
  3a28: s_cbranch_execz 0x391                                ; -> L_4870
  3a2c: s_nop 0
  3a30: s_cmp_eq_u32 s50, 0
  3a34: v_fma_f32 v52, |s59|, v52, s94
  3a3c: s_cselect_b32 s21, s20, s21
  3a40: s_bfe_u32 s16, s49, 0x80008
  3a48: v_mov_b32_e32 v65, 0
  3a4c: s_lshl_b32 s16, s16, 7
  3a50: v_min_f32_e32 v52, 0x3ca3d70a, v52                   ; 0x3ca3d70a=0.02f
  3a58: v_cvt_f32_u32_e32 v53, s16
  3a5c: s_cmp_eq_u32 s60, 2
  3a60: s_cselect_b32 s16, exec_lo, 0
  3a64: v_mul_legacy_f32_e32 v48, v52, v48
  3a68: v_rcp_iflag_f32_e32 v56, v53
  3a6c: v_mul_legacy_f32_e32 v52, v53, v46
  3a70: v_mul_legacy_f32_e32 v64, v53, v45
  3a74: s_cmp_lg_u32 s60, 2
  3a78: s_cbranch_scc1 0x137                                 ; -> L_3f58
  3a7c: s_nop 0
  3a80: s_buffer_load_dwordx8 s[28:35], s[40:43], s51
  3a88: v_mul_legacy_f32_e64 v68, s91, s18
  3a90: s_waitcnt lgkmcnt(0)
  3a94: v_mul_legacy_f32_e64 v65, s91, s33
  3a9c: v_mul_legacy_f32_e64 v66, s91, s30
  3aa4: v_fmac_f32_e64 v68, s63, s35
  3aac: v_fmac_f32_e64 v65, s63, s32
  3ab4: v_fmac_f32_e64 v66, s63, s29
  3abc: v_fmac_f32_e64 v68, s104, s19
  3ac4: v_fmac_f32_e64 v65, s104, s34
  3acc: v_fmac_f32_e64 v66, s104, s31
  3ad4: v_mul_legacy_f32_e32 v67, v65, v57
  3ad8: v_fmac_f32_e32 v67, v66, v55
  3adc: v_fmac_f32_e32 v67, v68, v54
  3ae0: v_fmac_f32_e64 v65, -v67, v57
  3ae8: v_fmac_f32_e64 v66, -v67, v55
  3af0: v_fmac_f32_e64 v68, -v67, v54
  3af8: v_mul_legacy_f32_e32 v69, v65, v65
  3afc: v_fmac_f32_e32 v69, v66, v66
  3b00: v_fmac_f32_e32 v69, v68, v68
  3b04: v_rsq_f32_e32 v69, v69
  3b08: v_mul_legacy_f32_e32 v67, v66, v69
  3b0c: v_mul_legacy_f32_e32 v66, v65, v69
  3b10: v_mul_legacy_f32_e32 v65, v68, v69
  3b14: s_branch 0x112                                       ; -> L_3f60
L_3b18:
  3b18: s_load_dwordx4 s[16:19], s[4:5], null
  3b20: s_movk_i32 s20, 0x88
  3b24: v_mul_legacy_f32_e32 v47, v27, v37
  3b28: s_mul_i32 s62, s63, s20
  3b2c: v_mov_b32_e32 v43, 0
  3b30: v_fmac_f32_e32 v47, v26, v36
  3b34: v_fmac_f32_e32 v47, v28, v35
  3b38: s_waitcnt lgkmcnt(0)
  3b3c: s_buffer_load_dword s50, s[16:19], s62
  3b44: s_waitcnt lgkmcnt(0)
  3b48: s_bfe_u32 s16, s50, 0x10005
  3b50: s_cmp_lg_u32 s16, 0
  3b54: s_cselect_b32 s51, exec_lo, 0
  3b58: s_or_b32 s16, s70, s65
  3b5c: v_cndmask_b32_e64 v41, 0, 0x3e1eb852, s16            ; 0x3e1eb852=0.155f
  3b68: s_xor_b32 s16, s0, -1
  3b6c: s_and_saveexec_b32 s20, s16
  3b70: s_cbranch_execz 19                                   ; -> L_3bc0
  3b74: s_nop 0
  3b78: s_load_dwordx4 s[16:19], s[4:5], 0x540
  3b80: s_waitcnt lgkmcnt(0)
  3b84: buffer_load_dword v43, v8, s[16:19], 0 idxen offset:12
  3b8c: v_nop
  3b90: s_load_dwordx4 s[16:19], s[4:5], 0xe0
  3b98: s_waitcnt vmcnt(0)
  3b9c: v_lshrrev_b32_e32 v43, 16, v43
  3ba0: s_waitcnt lgkmcnt(0)
  3ba4: buffer_load_dword v43, v43, s[16:19], 0 idxen offset:24
  3bac: s_waitcnt vmcnt(0)
  3bb0: v_cvt_f32_ubyte3_e32 v43, v43
  3bb4: v_mul_legacy_f32_e32 v43, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  3bbc: s_nop 0
L_3bc0:
  3bc0: s_mov_b32 exec_lo, s20
  3bc4: s_load_dwordx4 s[40:43], s[4:5], 0x360
  3bcc: s_load_dwordx8 s[28:35], s[4:5], 0x1120
  3bd4: v_mov_b32_e32 v54, 0
  3bd8: v_mov_b32_e32 v48, 1
  3bdc: s_load_dwordx4 s[16:19], s[4:5], null
  3be4: s_load_dwordx4 s[44:47], s[4:5], 0x300
  3bec: s_movk_i32 s21, 96
  3bf0: s_add_i32 s20, s80, 20
  3bf4: s_add_i32 s22, s62, s21
  3bf8: v_max_f32_e64 v56, v47, v47 clamp
  3c00: v_add_f32_e32 v43, v43, v41
  3c04: v_cmp_lt_f32_e32 vcc_lo, 0, v56
  3c08: v_fma_f32 v41, v43, v26, v11
  3c10: v_fma_f32 v53, v43, v27, v13
  3c18: v_fma_f32 v43, v43, v28, v12
  3c20: s_waitcnt lgkmcnt(0)
  3c24: image_load v49, [v25,v19,v54], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  3c30: image_load v55, [v25,v19,v48], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  3c3c: s_buffer_load_dwordx2 s[20:21], s[40:43], s20
  3c44: v_nop
  3c48: s_buffer_load_dword s28, s[44:47], 0x5f0
  3c50: s_buffer_load_dword s40, s[16:19], s22
  3c58: s_mov_b32 null, 0
  3c5c: v_cmp_ge_f32_e64 s16, 0, v47
  3c64: s_and_b32 s17, s1, vcc_lo
  3c68: s_waitcnt lgkmcnt(0)
  3c6c: v_fma_mix_f32 v48, s20, s20, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  3c74: s_and_b32 s28, s28, 63
  3c78: v_cvt_f32_ubyte0_e32 v57, s28
  3c7c: v_fma_mix_f32 v48, s20, s20, v48 op_sel_hi:[1,1,0]
  3c84: v_fma_mix_f32 v48, s21, s21, v48 op_sel_hi:[1,1,0]
  3c8c: v_rsq_f32_e32 v48, v48
  3c90: v_fma_mix_f32 v79, v48, s20, 0 op_sel_hi:[0,1,0]
  3c98: v_fma_mix_f32 v78, v48, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  3ca0: v_fma_mix_f32 v64, v48, s21, 0 op_sel_hi:[0,1,0]
  3ca8: v_readfirstlane_b32 s60, v64
  3cac: s_waitcnt vmcnt(1)
  3cb0: v_fmac_f32_e32 v49, 0x3f1e377a, v57                  ; 0x3f1e377a=0.618034f
  3cb8: s_waitcnt vmcnt(0)
  3cbc: v_fmac_f32_e32 v55, 0x3f1e377a, v57                  ; 0x3f1e377a=0.618034f
  3cc4: v_and_b32_e32 v57, 0x7fffffff, v47
  3ccc: v_fract_f32_e32 v49, v49
  3cd0: v_fract_f32_e32 v55, v55
  3cd4: v_trunc_f32_e32 v61, v49
  3cd8: v_sub_f32_e32 v61, v49, v61
  3cdc: v_sin_f32_e32 v49, v61
  3ce0: v_cos_f32_e32 v48, v61
  3ce4: s_and_saveexec_b32 s17, s17
  3ce8: s_cbranch_execz 31                                   ; -> L_3d68
  3cec: s_nop 0
  3cf0: v_mul_legacy_f32_e32 v47, v53, v53
  3cf4: s_load_dwordx4 s[28:31], s[4:5], 0x300
  3cfc: v_fmac_f32_e32 v47, v41, v41
  3d00: v_fmac_f32_e32 v47, v43, v43
  3d04: v_rsq_f32_e32 v47, v47
  3d08: s_waitcnt lgkmcnt(0)
  3d0c: s_buffer_load_dword s18, s[28:31], 0x134
  3d14: v_mul_legacy_f32_e32 v54, v53, v47
  3d18: v_mul_legacy_f32_e32 v61, v41, v47
  3d1c: v_mul_legacy_f32_e32 v47, v43, v47
  3d20: v_mul_legacy_f32_e32 v54, v27, v54
  3d24: v_fma_f32 v54, v26, -v61, -v54
  3d2c: v_fmac_f32_e64 v54, -v28, v47
  3d34: v_max_f32_e32 v47, 0x3d000000, v56                   ; 0x3d000000=0.03125f
  3d3c: s_waitcnt lgkmcnt(0)
  3d40: v_mul_legacy_f32_e64 v56, s18, 0.5
  3d48: v_mul_legacy_f32_e64 v61, s18, -0.5
  3d50: v_mul_legacy_f32_e32 v54, v54, v9
  3d54: v_rcp_f32_e32 v47, v47
  3d58: v_med3_f32 v54, v54, v61, v56
  3d60: v_mul_legacy_f32_e64 v54, |v54|, v47
L_3d68:
  3d68: s_mov_b32 exec_lo, s17
  3d6c: s_load_dwordx4 s[28:31], s[4:5], null
  3d74: s_movk_i32 s17, 0x70
  3d78: v_cndmask_b32_e64 v57, v57, 1.0, s11
  3d80: s_add_i32 s17, s62, s17
  3d84: v_add_f32_e32 v47, 0x3d99999a, v54                   ; 0x3d99999a=0.075f
  3d8c: s_brev_b32 s19, -2
  3d90: s_lshr_b32 s44, s21, 30
  3d94: v_max_f32_e64 v56, v57, v57 clamp
  3d9c: v_add_f32_e32 v56, -1.0, v56
  3da0: s_waitcnt lgkmcnt(0)
  3da4: s_buffer_load_dword s17, s[28:31], s17
  3dac: s_xor_b32 s30, s16, -1
  3db0: s_or_b32 s18, s3, s30
  3db4: s_or_b32 s18, s23, s18
  3db8: s_xor_b32 s18, s18, -1
  3dbc: s_and_b32 vcc_lo, s18, s10
  3dc0: s_bfe_u32 s18, s50, 0x20000
  3dc8: v_cndmask_b32_e32 v47, v54, v47, vcc_lo
  3dcc: v_cndmask_b32_e64 v47, v47, 0, s11
  3dd4: s_waitcnt lgkmcnt(0)
  3dd8: s_and_b32 s45, s17, s19
  3ddc: s_cmp_gt_i32 s63, -1
  3de0: s_cselect_b32 s17, s18, 0
  3de4: s_cmp_eq_u32 s17, 3
  3de8: s_cbranch_scc0 0x7e1                                 ; -> L_5d70
  3dec: s_nop 0
  3df0: s_load_dwordx4 s[32:35], s[4:5], null
  3df8: s_add_i32 s46, s62, 32
  3dfc: s_add_i32 s30, s62, 16
  3e00: v_add_f32_e32 v53, v59, v53
  3e04: v_add_f32_e32 v41, v58, v41
  3e08: v_add_f32_e32 v43, v60, v43
  3e0c: s_movk_i32 s20, 0x64
  3e10: s_movk_i32 s17, 92
  3e14: v_add_f32_e32 v51, v53, v51
  3e18: v_add_f32_e32 v41, v41, v50
  3e1c: v_add_f32_e32 v43, v43, v52
  3e20: s_add_i32 s20, s62, s20
  3e24: s_bfe_u32 s21, s50, 0x80010
  3e2c: v_mul_legacy_f32_e32 v50, v51, v51
  3e30: v_mul_legacy_f32_e32 v46, v51, v46
  3e34: s_lshl_b32 s21, s21, 7
  3e38: s_and_b32 vcc_lo, exec_lo, s51
  3e3c: v_fmac_f32_e32 v50, v41, v41
  3e40: v_fmac_f32_e32 v46, v41, v45
  3e44: s_waitcnt lgkmcnt(0)
  3e48: s_buffer_load_dwordx4 s[28:31], s[32:35], s30
  3e50: s_buffer_load_dwordx2 s[18:19], s[32:35], s46
  3e58: s_add_i32 s46, s62, s17
  3e5c: v_fmac_f32_e32 v50, v43, v43
  3e60: v_fmac_f32_e32 v46, v43, v44
  3e64: s_buffer_load_dword s17, s[32:35], s46
  3e6c: s_buffer_load_dword s20, s[32:35], s20
  3e74: s_add_i32 s46, s62, 4
  3e78: v_sqrt_f32_e32 v52, v50
  3e7c: v_rcp_f32_e32 v46, v46
  3e80: s_waitcnt lgkmcnt(0)
  3e84: v_mul_legacy_f32_e32 v45, s29, v51
  3e88: v_mul_legacy_f32_e32 v44, s18, v51
  3e8c: s_buffer_load_dword s18, s[32:35], s46
  3e94: v_cvt_f32_u32_e32 v51, s21
  3e98: v_fmac_f32_e32 v45, s28, v41
  3e9c: v_fmac_f32_e32 v44, s31, v41
  3ea0: v_rcp_iflag_f32_e32 v41, v51
  3ea4: v_fmac_f32_e32 v45, s30, v43
  3ea8: v_fmac_f32_e32 v44, s19, v43
  3eac: s_bfe_u32 s19, s50, 0x80008
  3eb4: v_sub_f32_e32 v43, v52, v47
  3eb8: s_lshl_b32 s19, s19, 7
  3ebc: v_mul_legacy_f32_e32 v45, v45, v46
  3ec0: v_mul_legacy_f32_e32 v46, v44, v46
  3ec4: v_cvt_f32_u32_e32 v50, s19
  3ec8: v_fma_f32 v44, s17, v43, -s20
  3ed0: v_fma_f32 v47, v46, 0.5, 0.5
  3ed8: v_mul_legacy_f32_e32 v41, v50, v41
  3edc: v_fma_f32 v46, v45, -0.5, 0.5
  3ee4: s_waitcnt lgkmcnt(0)
  3ee8: s_lshl_b32 s18, s18, 5
  3eec: s_cbranch_vccz 0x878                                 ; -> L_60d0
  3ef0: s_load_dwordx8 s[28:35], s[6:7], s18
  3ef8: v_mul_legacy_f32_e32 v45, s40, v48
  3efc: v_mul_legacy_f32_e32 v43, s40, v49
  3f00: v_fma_f32 v49, s40, v49, v46
  3f08: v_fmac_f32_e64 v46, -s40, v48
  3f10: s_movk_i32 s16, 0x3092
  3f14: v_fma_f32 v45, v41, v45, v47
  3f1c: v_fmac_f32_e64 v47, -v41, v43
  3f24: s_mov_b32 s17, 0xc00000
  3f2c: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3f34: s_mov_b32 s19, 0
  3f38: s_waitcnt lgkmcnt(0)
  3f3c: image_sample_c_lz v41, [v44,v49,v45], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3f48: image_sample_c_lz v43, [v44,v46,v47], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3f54: s_branch 0x1076                                      ; -> L_8130
L_3f58:
  3f58: v_mov_b32_e32 v66, v65
  3f5c: v_mov_b32_e32 v67, v65
L_3f60:
  3f60: v_mul_legacy_f32_e32 v69, s20, v52
  3f64: s_cmp_eq_u32 s60, 3
  3f68: v_mul_legacy_f32_e32 v70, s20, v64
  3f6c: s_cselect_b32 s17, 0x3f7759df, 1.0                   ; 0x3f7759df=0.9662151f
  3f74: v_mul_legacy_f32_e32 v64, s21, v64
  3f78: v_mul_legacy_f32_e32 v60, v63, v60
  3f7c: v_mul_legacy_f32_e32 v61, v63, v61
  3f80: v_mul_legacy_f32_e32 v62, v63, v62
  3f84: v_mul_legacy_f32_e32 v69, v69, v56
  3f88: v_mul_legacy_f32_e64 v63, 0x3d100000, s17            ; 0x3d100000=0.03515625f
  3f94: v_mul_legacy_f32_e32 v64, v64, v56
  3f98: v_cndmask_b32_e64 v60, v60, v67, s16
  3fa0: v_cndmask_b32_e64 v62, v62, v65, s16
  3fa8: v_cndmask_b32_e64 v61, v61, v66, s16
  3fb0: v_mul_legacy_f32_e32 v65, v63, v69
  3fb4: v_mul_legacy_f32_e32 v63, v63, v64
  3fb8: s_load_dwordx8 s[28:35], s[6:7], s61
  3fc0: s_cselect_b32 s18, 0xbf7759df, -1.0                  ; 0xbf7759df=-0.9662151f
  3fc8: s_movk_i32 s40, 0x92
  3fcc: v_fma_f32 v66, v65, v55, v51
  3fd4: v_fma_f32 v67, v65, v57, v50
  3fdc: v_fma_f32 v65, v65, v54, v49
  3fe4: s_mov_b32 s41, 0xc00000
  3fec: s_brev_b32 s42, 40
  3ff0: v_fmac_f32_e32 v66, v60, v63
  3ff4: v_fmac_f32_e32 v67, v61, v63
  3ff8: v_fmac_f32_e32 v65, v62, v63
  3ffc: s_mov_b32 s43, 0
  4000: v_mul_legacy_f32_e32 v52, s21, v52
  4004: v_mul_legacy_f32_e32 v70, v70, v56
  4008: s_cselect_b32 s44, exec_lo, 0
  400c: v_cubeid_f32 v63, v66, v67, v65
  4014: v_cubema_f32 v72, v66, v67, v65
  401c: v_cubetc_f32 v73, v66, v67, v65
  4024: v_cubesc_f32 v65, v66, v67, v65
  402c: v_mul_legacy_f32_e32 v71, v52, v56
  4030: v_cvt_u32_f32_e32 v63, v63
  4034: v_rcp_f32_e64 v66, |v72|
  403c: v_max_f32_e64 v52, s21, s20
  4044: v_lshrrev_b32_e32 v63, s62, v63
  4048: v_rcp_f32_e64 v68, v53 mul:2
  4050: v_fmac_f32_e32 v48, s94, v52
  4054: v_cvt_f32_u32_e32 v63, v63
  4058: v_fma_f32 v65, v66, v65, 0.5
  4060: v_fma_f32 v66, v66, v73, 0.5
  4068: s_waitcnt lgkmcnt(0)
  406c: image_sample_lz v63, [v65,v66,v63], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  4078: v_mul_legacy_f32_e64 v66, 0x3dc80000, s18            ; 0x3dc80000=0.09765625f
  4084: v_mov_b32_e32 v65, v47
  4088: v_mul_legacy_f32_e32 v67, v66, v69
  408c: v_mul_legacy_f32_e32 v66, v66, v64
  4090: v_fmac_f32_e32 v65, 0xbd100000, v48                  ; 0xbd100000=-0.03515625f
  4098: v_fma_f32 v72, v67, v55, v51
  40a0: v_fma_f32 v73, v67, v57, v50
  40a8: v_fma_f32 v67, v67, v54, v49
  40b0: v_fmac_f32_e32 v72, v60, v66
  40b4: v_fmac_f32_e32 v73, v61, v66
  40b8: v_fmac_f32_e32 v67, v62, v66
  40bc: v_cubeid_f32 v66, v72, v73, v67
  40c4: v_cubema_f32 v74, v72, v73, v67
  40cc: v_cubetc_f32 v75, v72, v73, v67
  40d4: v_cubesc_f32 v67, v72, v73, v67
  40dc: v_cvt_u32_f32_e32 v66, v66
  40e0: v_rcp_f32_e64 v72, |v74|
  40e8: v_lshrrev_b32_e32 v66, s62, v66
  40ec: v_cvt_f32_u32_e32 v66, v66
  40f0: v_fma_f32 v67, v72, v67, 0.5
  40f8: v_fma_f32 v72, v72, v75, 0.5
  4100: image_sample_lz v66, [v67,v72,v66], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  410c: v_mov_b32_e32 v67, v47
  4110: v_fmac_f32_e32 v67, 0xbdc80000, v48                  ; 0xbdc80000=-0.09765625f
  4118: s_waitcnt vmcnt(1)
  411c: v_cmp_gt_f32_e32 vcc_lo, v65, v63
  4120: v_cndmask_b32_e64 v65, 0, 0x3f770000, vcc_lo         ; 0x3f770000=0.9648438f
  412c: v_mul_legacy_f32_e32 v63, v65, v63
  4130: s_waitcnt vmcnt(0)
  4134: v_cmp_gt_f32_e64 s16, v67, v66
  413c: v_cndmask_b32_e64 v67, 0, 1, vcc_lo
  4144: v_cndmask_b32_e64 v72, 2, 0, s16
  414c: v_or_b32_e32 v67, v72, v67
  4150: v_cndmask_b32_e64 v72, 0, 0x3f670000, s16            ; 0x3f670000=0.9023438f
  415c: v_fmac_f32_e32 v63, v72, v66
  4160: v_mul_legacy_f32_e64 v66, 0x3e440000, s17            ; 0x3e440000=0.1914062f
  416c: v_add_f32_e32 v65, v72, v65
  4170: v_mul_legacy_f32_e64 v72, v66, -v70
  4178: v_mul_legacy_f32_e32 v66, v66, v71
  417c: v_fma_f32 v73, v72, v55, v51
  4184: v_fma_f32 v74, v72, v57, v50
  418c: v_fma_f32 v72, v72, v54, v49
  4194: v_fmac_f32_e32 v73, v60, v66
  4198: v_fmac_f32_e32 v74, v61, v66
  419c: v_fmac_f32_e32 v72, v62, v66
  41a0: v_cubeid_f32 v66, v73, v74, v72
  41a8: v_cubema_f32 v75, v73, v74, v72
  41b0: v_cubetc_f32 v76, v73, v74, v72
  41b8: v_cubesc_f32 v72, v73, v74, v72
  41c0: v_cvt_u32_f32_e32 v66, v66
  41c4: v_rcp_f32_e64 v73, |v75|
  41cc: v_lshrrev_b32_e32 v66, s62, v66
  41d0: v_cvt_f32_u32_e32 v66, v66
  41d4: v_fma_f32 v72, v73, v72, 0.5
  41dc: v_fma_f32 v73, v73, v76, 0.5
  41e4: image_sample_lz v66, [v72,v73,v66], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  41f0: v_mov_b32_e32 v72, v47
  41f4: v_fmac_f32_e32 v72, 0xbe440000, v48                  ; 0xbe440000=-0.1914062f
  41fc: s_waitcnt vmcnt(0)
  4200: v_cmp_gt_f32_e64 s17, v72, v66
  4208: v_cndmask_b32_e64 v72, 0, 0x3f4f0000, s17            ; 0x3f4f0000=0.8085938f
  4214: v_fmac_f32_e32 v63, v72, v66
  4218: v_mul_legacy_f32_e64 v66, 0x3ea20000, s18            ; 0x3ea20000=0.3164062f
  4224: v_add_f32_e32 v65, v65, v72
  4228: v_mul_legacy_f32_e64 v72, v66, -v70
  4230: v_mul_legacy_f32_e32 v66, v66, v71
  4234: v_fma_f32 v73, v72, v55, v51
  423c: v_fma_f32 v74, v72, v57, v50
  4244: v_fma_f32 v72, v72, v54, v49
  424c: v_fmac_f32_e32 v73, v60, v66
  4250: v_fmac_f32_e32 v74, v61, v66
  4254: v_fmac_f32_e32 v72, v62, v66
  4258: v_cubeid_f32 v66, v73, v74, v72
  4260: v_cubema_f32 v75, v73, v74, v72
  4268: v_cubetc_f32 v76, v73, v74, v72
  4270: v_cubesc_f32 v72, v73, v74, v72
  4278: v_cvt_u32_f32_e32 v66, v66
  427c: v_rcp_f32_e64 v73, |v75|
  4284: v_lshrrev_b32_e32 v66, s62, v66
  4288: v_cvt_f32_u32_e32 v66, v66
  428c: v_fma_f32 v72, v73, v72, 0.5
  4294: v_fma_f32 v73, v73, v76, 0.5
  429c: image_sample_lz v66, [v72,v73,v66], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  42a8: v_mov_b32_e32 v72, v47
  42ac: v_fmac_f32_e32 v72, 0xbea20000, v48                  ; 0xbea20000=-0.3164062f
  42b4: s_waitcnt vmcnt(0)
  42b8: v_cmp_gt_f32_e64 s18, v72, v66
  42c0: v_cndmask_b32_e64 v72, 4, 0, s17
  42c8: v_cndmask_b32_e64 v73, 8, 0, s18
  42d0: v_or3_b32 v67, v67, v72, v73
  42d8: v_cndmask_b32_e64 v72, 0, 0x3f2f0000, s18            ; 0x3f2f0000=0.6835938f
  42e4: v_fmac_f32_e32 v63, v72, v66
  42e8: v_mov_b32_e32 v66, 0x3f55ff2b                        ; 0x3f55ff2b=0.8359248f
  42f0: v_add_f32_e32 v65, v65, v72
  42f4: v_sub_f32_e32 v72, v46, v45
  42f8: v_add_f32_e32 v45, v46, v45
  42fc: v_cndmask_b32_e64 v66, 0x3f34fdf4, v66, s44          ; 0x3f34fdf4=0.707f
  4308: v_mul_legacy_f32_e32 v46, 0x3ef20000, v72            ; 0x3ef20000=0.4726562f
  4310: v_mul_legacy_f32_e32 v73, 0x3ef20000, v45            ; 0x3ef20000=0.4726562f
  4318: v_mul_legacy_f32_e32 v72, 0x3f290000, v72            ; 0x3f290000=0.6601562f
  4320: v_mul_legacy_f32_e32 v45, 0x3f290000, v45            ; 0x3f290000=0.6601562f
  4328: v_mul_legacy_f32_e32 v46, v46, v66
  432c: v_mul_legacy_f32_e32 v73, v73, v66
  4330: v_mul_legacy_f32_e32 v46, s20, v46
  4334: v_mul_legacy_f32_e32 v73, s21, v73
  4338: v_mul_legacy_f32_e32 v46, v46, v53
  433c: v_mul_legacy_f32_e32 v73, v73, v53
  4340: v_mul_legacy_f32_e32 v46, v46, v56
  4344: v_mul_legacy_f32_e32 v73, v73, v56
  4348: v_fma_f32 v74, v46, v55, v51
  4350: v_fma_f32 v75, v46, v57, v50
  4358: v_fma_f32 v46, v46, v54, v49
  4360: v_fmac_f32_e32 v74, v60, v73
  4364: v_fmac_f32_e32 v75, v61, v73
  4368: v_fmac_f32_e32 v46, v62, v73
  436c: v_cubeid_f32 v73, v74, v75, v46
  4374: v_cubema_f32 v76, v74, v75, v46
  437c: v_cubetc_f32 v77, v74, v75, v46
  4384: v_cubesc_f32 v46, v74, v75, v46
  438c: v_cvt_u32_f32_e32 v73, v73
  4390: v_rcp_f32_e64 v74, |v76|
  4398: v_lshrrev_b32_e32 v73, s62, v73
  439c: v_cvt_f32_u32_e32 v73, v73
  43a0: v_fma_f32 v46, v74, v46, 0.5
  43a8: v_fma_f32 v74, v74, v77, 0.5
  43b0: image_sample_lz v46, [v46,v74,v73], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  43bc: v_mov_b32_e32 v73, v47
  43c0: v_fmac_f32_e32 v73, 0xbef20000, v48                  ; 0xbef20000=-0.4726562f
  43c8: s_waitcnt vmcnt(0)
  43cc: v_cmp_gt_f32_e64 s19, v73, v46
  43d4: v_cndmask_b32_e64 v73, 0, 0x3f070000, s19            ; 0x3f070000=0.5273438f
  43e0: v_fmac_f32_e32 v63, v73, v46
  43e4: v_add_f32_e32 v46, v65, v73
  43e8: v_mov_b32_e32 v65, 0xbf55ff2b                        ; 0xbf55ff2b=-0.8359248f
  43f0: v_cndmask_b32_e64 v65, 0xbf34fdf4, v65, s44          ; 0xbf34fdf4=-0.707f
  43fc: v_mul_legacy_f32_e32 v72, v72, v65
  4400: v_mul_legacy_f32_e32 v45, v45, v65
  4404: v_mul_legacy_f32_e32 v72, s20, v72
  4408: v_mul_legacy_f32_e32 v45, s21, v45
  440c: s_and_b32 s21, s25, exec_lo
  4410: v_mul_legacy_f32_e32 v72, v72, v53
  4414: v_mul_legacy_f32_e32 v45, v45, v53
  4418: v_mul_legacy_f32_e32 v72, v72, v56
  441c: v_mul_legacy_f32_e32 v45, v45, v56
  4420: v_fma_f32 v53, v72, v55, v51
  4428: v_fma_f32 v56, v72, v57, v50
  4430: v_fma_f32 v72, v72, v54, v49
  4438: v_fmac_f32_e32 v53, v60, v45
  443c: v_fmac_f32_e32 v56, v61, v45
  4440: v_fmac_f32_e32 v72, v62, v45
  4444: v_cubeid_f32 v45, v53, v56, v72
  444c: v_cubema_f32 v73, v53, v56, v72
  4454: v_cubetc_f32 v74, v53, v56, v72
  445c: v_cubesc_f32 v53, v53, v56, v72
  4464: v_cvt_u32_f32_e32 v45, v45
  4468: v_rcp_f32_e64 v56, |v73|
  4470: v_lshrrev_b32_e32 v45, s62, v45
  4474: v_cvt_f32_u32_e32 v45, v45
  4478: v_fma_f32 v53, v56, v53, 0.5
  4480: v_fma_f32 v56, v56, v74, 0.5
  4488: image_sample_lz v53, [v53,v56,v45], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  4494: v_mov_b32_e32 v45, v47
  4498: v_cndmask_b32_e64 v56, 16, 0, s19
  44a0: v_fmac_f32_e32 v45, 0xbf290000, v48                  ; 0xbf290000=-0.6601562f
  44a8: s_waitcnt vmcnt(0)
  44ac: v_cmp_gt_f32_e64 s20, v45, v53
  44b4: v_cndmask_b32_e64 v45, 32, 0, s20
  44bc: v_or3_b32 v45, v67, v56, v45
  44c4: v_cndmask_b32_e64 v56, 0, 0x3eae0000, s20            ; 0x3eae0000=0.3398438f
  44d0: v_fmac_f32_e32 v63, v56, v53
  44d4: v_mul_legacy_f32_e32 v53, v66, v70
  44d8: v_add_f32_e32 v46, v46, v56
  44dc: v_mul_legacy_f32_e32 v56, v71, v66
  44e0: v_fma_f32 v53, v69, v65, -v53
  44e8: v_fmac_f32_e32 v56, v64, v65
  44ec: v_mul_legacy_f32_e32 v53, 0x3f610000, v53            ; 0x3f610000=0.8789062f
  44f4: v_mul_legacy_f32_e32 v56, 0x3f610000, v56            ; 0x3f610000=0.8789062f
  44fc: v_fma_f32 v67, v53, v55, v51
  4504: v_fma_f32 v72, v53, v57, v50
  450c: v_fma_f32 v53, v53, v54, v49
  4514: v_fmac_f32_e32 v67, v60, v56
  4518: v_fmac_f32_e32 v72, v61, v56
  451c: v_fmac_f32_e32 v53, v62, v56
  4520: v_cubeid_f32 v56, v67, v72, v53
  4528: v_cubema_f32 v73, v67, v72, v53
  4530: v_cubetc_f32 v74, v67, v72, v53
  4538: v_cubesc_f32 v53, v67, v72, v53
  4540: v_cvt_u32_f32_e32 v56, v56
  4544: v_rcp_f32_e64 v67, |v73|
  454c: v_lshrrev_b32_e32 v56, s62, v56
  4550: v_cvt_f32_u32_e32 v56, v56
  4554: v_fma_f32 v53, v67, v53, 0.5
  455c: v_fma_f32 v67, v67, v74, 0.5
  4564: image_sample_lz v56, [v53,v67,v56], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  4570: v_mov_b32_e32 v53, v47
  4574: v_fmac_f32_e32 v53, 0xbf610000, v48                  ; 0xbf610000=-0.8789062f
  457c: s_waitcnt vmcnt(0)
  4580: v_cmp_gt_f32_e64 s20, v53, v56
  4588: v_cndmask_b32_e64 v67, 0, 0x3df80000, s20            ; 0x3df80000=0.1210938f
  4594: v_cndmask_b32_e64 v53, 64, 0, s20
  459c: v_fmac_f32_e32 v63, v67, v56
  45a0: v_mul_legacy_f32_e32 v56, v65, v70
  45a4: v_mul_legacy_f32_e32 v65, v71, v65
  45a8: v_add_f32_e32 v46, v46, v67
  45ac: v_or_b32_e32 v53, v45, v53
  45b0: v_fma_f32 v56, v69, v66, -v56
  45b8: v_fmac_f32_e32 v65, v64, v66
  45bc: v_mul_legacy_f32_e32 v56, 0x3f908000, v56            ; 0x3f908000=1.128906f
  45c4: v_mul_legacy_f32_e32 v64, 0x3f908000, v65            ; 0x3f908000=1.128906f
  45cc: v_fmac_f32_e32 v51, v56, v55
  45d0: v_fmac_f32_e32 v50, v56, v57
  45d4: v_fmac_f32_e32 v49, v56, v54
  45d8: v_fmac_f32_e32 v51, v60, v64
  45dc: v_fmac_f32_e32 v50, v61, v64
  45e0: v_fmac_f32_e32 v49, v62, v64
  45e4: v_cubeid_f32 v54, v51, v50, v49
  45ec: v_cubema_f32 v55, v51, v50, v49
  45f4: v_cubetc_f32 v56, v51, v50, v49
  45fc: v_cubesc_f32 v49, v51, v50, v49
  4604: v_cvt_u32_f32_e32 v54, v54
  4608: v_rcp_f32_e64 v50, |v55|
  4610: v_lshrrev_b32_e32 v54, s62, v54
  4614: v_cvt_f32_u32_e32 v51, v54
  4618: v_fma_f32 v49, v50, v49, 0.5
  4620: v_fma_f32 v50, v50, v56, 0.5
  4628: image_sample_lz v49, [v49,v50,v51], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  4634: v_mov_b32_e32 v50, v47
  4638: v_fmac_f32_e32 v50, 0xbf908000, v48                  ; 0xbf908000=-1.128906f
  4640: s_waitcnt vmcnt(0)
  4644: v_cmp_gt_f32_e64 s20, v50, v49
  464c: v_cndmask_b32_e64 v50, 0, 0xbe040000, s20            ; 0xbe040000=-0.1289062f
  4658: v_cndmask_b32_e64 v48, 0x80, 0, s20
  4664: v_add_f32_e32 v46, v46, v50
  4668: v_fmac_f32_e32 v63, v50, v49
  466c: v_or_b32_e32 v48, v53, v48
  4670: v_max_f32_e32 v49, 0x3727c5ac, v46                   ; 0x3727c5ac=1e-05f
  4678: v_cmp_lg_f32_e64 s20, 0, v46
  4680: v_rcp_f32_e32 v49, v49
  4684: v_mul_legacy_f32_e32 v50, v63, v49
  4688: v_fmac_f32_e64 v47, -v63, v49
  4690: v_max_f32_e32 v49, 0x38d1b717, v50                   ; 0x38d1b717=0.0001f
  4698: v_mul_legacy_f32_e32 v47, v47, v59
  469c: v_rcp_f32_e32 v49, v49
  46a0: v_cndmask_b32_e64 v47, 0, v47, s20
  46a8: v_cmp_eq_u32_e64 s20, 1, v48
  46b0: s_and_b32 s20, s20, s21
  46b4: s_xor_b32 s20, s20, s21
  46b8: v_mul_legacy_f32_e32 v47, v47, v49
  46bc: s_bcnt1_i32_b32 s20, s20
  46c0: s_cselect_b32 s20, 0, 1
  46c4: v_mov_b32_e32 v49, 0
  46c8: v_cmp_ne_u32_e64 s21, s20, 0
  46d0: v_cmp_le_f32_e64 s20, v47, v68
  46d8: s_or_b32 s20, s21, s20
  46dc: s_xor_b32 s21, s20, -1
  46e0: s_and_saveexec_b32 s21, s21
  46e4: s_cbranch_execz 88                                   ; -> L_4848
  46e8: v_rcp_f32_e32 v49, v52
  46ec: v_lshrrev_b32_e32 v45, 5, v45
  46f0: v_lshrrev_b32_e32 v53, 6, v53
  46f4: v_lshrrev_b32_e32 v48, 7, v48
  46f8: v_and_b32_e32 v45, 1, v45
  46fc: v_and_b32_e32 v48, 1, v48
  4700: v_mul_legacy_f32_e64 v49, v47, v49 clamp
  4708: v_max_f32_e32 v49, 0x3d000000, v49                   ; 0x3d000000=0.03125f
  4710: v_mul_legacy_f32_e32 v49, v49, v49
  4714: v_min_f32_e32 v50, 0x3aa20000, v49                   ; 0x3aa20000=0.001235962f
  471c: v_min_f32_e32 v51, 0x3c1c4000, v49                   ; 0x3c1c4000=0.009536743f
  4724: v_min_f32_e32 v52, 0x3d161000, v49                   ; 0x3d161000=0.03663635f
  472c: v_min_f32_e32 v54, 0x3dcd0800, v49                   ; 0x3dcd0800=0.1001129f
  4734: v_min_f32_e32 v55, 0x3e64c400, v49                   ; 0x3e64c400=0.2234039f
  473c: v_add_f32_e64 v50, 0xba800000, v50 clamp             ; 0xba800000=-0.0009765625f
  4748: v_add_f32_e64 v51, 0xbaa20000, v51 clamp             ; 0xbaa20000=-0.001235962f
  4754: v_add_f32_e64 v52, 0xbc1c4000, v52 clamp             ; 0xbc1c4000=-0.009536743f
  4760: v_add_f32_e64 v54, 0xbd161000, v54 clamp             ; 0xbd161000=-0.03663635f
  476c: v_add_f32_e64 v55, 0xbdcd0800, v55 clamp             ; 0xbdcd0800=-0.1001129f
  4778: v_cndmask_b32_e64 v50, v50, 0, vcc_lo
  4780: v_cndmask_b32_e64 v51, v51, 0, s16
  4788: v_cndmask_b32_e64 v52, v52, 0, s17
  4790: v_cndmask_b32_e64 v54, v54, 0, s18
  4798: v_cndmask_b32_e64 v55, v55, 0, s19
  47a0: v_fmac_f32_e32 v50, 0x39aaaaab, v58                  ; 0x39aaaaab=0.0003255208f
  47a8: v_cmp_eq_u32_e32 vcc_lo, 1, v45
  47ac: v_add_f32_e32 v50, v50, v51
  47b0: v_min_f32_e32 v51, 0x3edf2200, v49                   ; 0x3edf2200=0.4358063f
  47b8: v_add_f32_e32 v50, v50, v52
  47bc: v_and_b32_e32 v52, 1, v53
  47c0: v_min_f32_e32 v53, 0x3f45c100, v49                   ; 0x3f45c100=0.7724762f
  47c8: v_add_f32_e64 v51, 0xbe64c400, v51 clamp             ; 0xbe64c400=-0.2234039f
  47d4: v_add_f32_e32 v50, v50, v54
  47d8: v_min_f32_e32 v54, 0x3fa32080, v49                   ; 0x3fa32080=1.274429f
  47e0: v_add_f32_e64 v53, 0xbedf2200, v53 clamp             ; 0xbedf2200=-0.4358063f
  47ec: v_cndmask_b32_e32 v45, 0, v51, vcc_lo
  47f0: v_cmp_eq_u32_e32 vcc_lo, 1, v52
  47f4: v_add_f32_e32 v50, v50, v55
  47f8: v_add_f32_e64 v51, 0xbf45c100, v54 clamp             ; 0xbf45c100=-0.7724762f
  4804: v_cndmask_b32_e32 v52, 0, v53, vcc_lo
  4808: v_add_f32_e32 v45, v50, v45
  480c: v_cmp_eq_u32_e32 vcc_lo, 1, v48
  4810: v_rcp_f32_e32 v50, v49
  4814: v_mul_legacy_f32_e32 v49, 0x3b23d70a, v47            ; 0x3b23d70a=0.0025f
  481c: v_add_f32_e32 v45, v45, v52
  4820: v_cndmask_b32_e32 v48, 0, v51, vcc_lo
  4824: v_cmp_le_f32_e32 vcc_lo, 0x42c80000, v47             ; 0x42c80000=100f
  482c: v_add_f32_e32 v45, v45, v48
  4830: v_cndmask_b32_e32 v47, 0, v49, vcc_lo
  4834: v_mul_legacy_f32_e32 v49, v45, v50
  4838: v_fma_f32 v45, -v45, v50, 1.0
  4840: v_fmac_f32_e32 v49, v45, v47
  4844: s_nop 0
L_4848:
  4848: s_mov_b32 exec_lo, s21
  484c: v_cmp_neq_f32_e32 vcc_lo, 0, v46
  4850: v_cndmask_b32_e64 v45, 0, 1, s20
  4858: v_cndmask_b32_e32 v44, 1.0, v44, vcc_lo
  485c: v_xor_b32_e32 v53, 1, v45
  4860: v_cndmask_b32_e64 v44, v49, v44, s20
  4868: v_mov_b32_e32 v56, v44
  486c: s_nop 0
L_4870:
  4870: s_mov_b32 exec_lo, s22
  4874: s_nop 0
L_4878:
  4878: v_sub_f32_e32 v41, v41, v44
  487c: v_sub_f32_e32 v43, v43, v56
  4880: v_fmac_f32_e32 v44, v41, v42
  4884: v_fmac_f32_e32 v56, v43, v42
  4888: v_cmp_gt_f32_e32 vcc_lo, 0x3d000000, v44             ; 0x3d000000=0.03125f
  4890: v_cndmask_b32_e64 v41, 0, 1, vcc_lo
L_4898:
  4898: v_mov_b32_e32 v49, 1.0
  489c: s_mov_b32 s22, exec_lo
  48a0: v_mov_b32_e32 v51, v49
  48a4: v_cmpx_eq_u32_e32 0, v41
  48a8: s_cbranch_execz 0x2ad                                ; -> L_5360
  48ac: s_nop 0
  48b0: s_load_dwordx4 s[16:19], s[4:5], 0x360
  48b8: s_add_i32 s20, s80, 20
  48bc: v_mov_b32_e32 v49, 1.0
  48c0: v_mov_b32_e32 v51, v49
  48c4: s_waitcnt lgkmcnt(0)
  48c8: s_buffer_load_dwordx2 s[20:21], s[16:19], s20
  48d0: s_mov_b32 s16, 0x10000
  48d8: s_waitcnt lgkmcnt(0)
  48dc: s_and_b32 s16, s21, s16
  48e0: s_cmp_eq_u32 s16, 0
  48e4: s_cbranch_scc1 0x29e                                 ; -> L_5360
  48e8: s_load_dwordx4 s[16:19], s[4:5], 0x300
  48f0: s_load_dwordx4 s[40:43], s[4:5], 0x360
  48f8: s_load_dwordx8 s[28:35], s[4:5], 0x1120
  4900: v_mov_b32_e32 v43, 0
  4904: s_load_dwordx4 s[44:47], s[26:27], 0x80
  490c: s_movk_i32 s62, 96
  4910: s_and_b32 s49, s21, -2.0
  4914: s_add_i32 s48, s80, s62
  4918: s_brev_b32 s50, 1
  491c: s_waitcnt lgkmcnt(0)
  4920: buffer_load_dword v45, off, s[16:19], 0 offset:1520
  4928: v_nop
  492c: s_buffer_load_dword s18, s[40:43], s48
  4934: image_load v47, [v20,v21,v43], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  4940: s_buffer_load_dwordx2 s[16:17], s[44:47], 76
  4948: s_waitcnt lgkmcnt(0)
  494c: v_cvt_f32_ubyte3_e32 v46, s18
  4950: v_mul_legacy_f32_e32 v42, s16, v6
  4954: v_mul_legacy_f32_e32 v43, s17, v7
  4958: v_fma_f32 v49, 0xbb808081, v46, 1.0                  ; 0xbb808081=-0.003921569f
  4964: s_waitcnt vmcnt(1)
  4968: s_mov_b32 null, 0
  496c: v_readfirstlane_b32 s48, v45
  4970: s_and_b32 s16, s48, 63
  4974: s_cmp_lg_u32 s49, s50
  4978: v_cvt_f32_ubyte0_e32 v45, s16
  497c: s_waitcnt vmcnt(0)
  4980: v_fmac_f32_e32 v47, 0x3f1e377a, v45                  ; 0x3f1e377a=0.618034f
  4988: v_fract_f32_e32 v41, v47
  498c: s_cbranch_scc1 38                                    ; -> L_4a28
  4990: v_fma_mix_f32 v35, s20, s20, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  4998: s_buffer_load_dwordx4 s[16:19], s[36:39], s80
  49a0: v_fma_mix_f32 v35, s20, s20, v35 op_sel_hi:[1,1,0]
  49a8: v_fma_mix_f32 v35, s21, s21, v35 op_sel_hi:[1,1,0]
  49b0: v_rsq_f32_e32 v35, v35
  49b4: s_waitcnt lgkmcnt(0)
  49b8: v_subrev_f32_e32 v45, s17, v13
  49bc: v_subrev_f32_e32 v47, s16, v11
  49c0: v_subrev_f32_e32 v37, s18, v12
  49c4: v_fma_mix_f32 v46, v35, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  49cc: v_fma_mix_f32 v36, v35, s20, 0 op_sel_hi:[0,1,0]
  49d4: v_fma_mix_f32 v35, v35, s21, 0 op_sel_hi:[0,1,0]
  49dc: v_mul_legacy_f32_e32 v45, v45, v46
  49e0: v_fmac_f32_e32 v45, v47, v36
  49e4: v_mul_legacy_f32_e64 v47, s90, -0.5
  49ec: v_fmac_f32_e32 v45, v37, v35
  49f0: v_mul_legacy_f32_e64 v37, s90, 0.5
  49f8: v_med3_f32 v37, v45, v47, v37
  4a00: v_fmac_f32_e32 v38, v37, v46
  4a04: v_fmac_f32_e32 v40, v37, v36
  4a08: v_fmac_f32_e32 v39, v37, v35
  4a0c: v_mul_legacy_f32_e32 v45, v38, v38
  4a10: v_fmac_f32_e32 v45, v40, v40
  4a14: v_fmac_f32_e32 v45, v39, v39
  4a18: v_rsq_f32_e32 v45, v45
  4a1c: v_mul_legacy_f32_e32 v36, v40, v45
  4a20: v_mul_legacy_f32_e32 v37, v38, v45
  4a24: v_mul_legacy_f32_e32 v35, v39, v45
L_4a28:
  4a28: s_load_dwordx4 s[16:19], s[26:27], 0x80
  4a30: v_fma_f32 v45, v41, 0.5, 0.5
  4a38: s_waitcnt lgkmcnt(0)
  4a3c: s_buffer_load_dword s16, s[16:19], 0x104
  4a44: s_waitcnt lgkmcnt(0)
  4a48: v_mul_legacy_f32_e32 v46, s16, v45
  4a4c: s_or_b32 s16, s23, s72
  4a50: v_fma_f32 v48, v31, v46, v11
  4a58: v_fma_f32 v47, v32, v46, v13
  4a60: v_fma_f32 v46, v33, v46, v12
  4a68: s_and_saveexec_b32 s16, s16
  4a6c: s_nop 0
  4a70: v_mul_legacy_f32_e32 v45, v15, v27
  4a74: s_mov_b32 s17, 0x3ba3d70a                            ; 0x3ba3d70a=0.005f
  4a7c: v_fma_f32 v41, 0x3ba3d70a, v41, s17                  ; 0x3ba3d70a=0.005f
  4a88: v_fmac_f32_e32 v45, v14, v26
  4a8c: v_fmac_f32_e32 v45, v16, v28
  4a90: v_mul_legacy_f32_e32 v45, v45, v45
  4a94: v_fma_f32 v45, -v45, v45, 1.0 clamp
  4a9c: v_mul_legacy_f32_e32 v41, v45, v41
  4aa0: v_fmac_f32_e32 v48, v41, v26
  4aa4: v_fmac_f32_e32 v47, v41, v27
  4aa8: v_fmac_f32_e32 v46, v41, v28
  4aac: s_nop 0
  4ab0: s_mov_b32 exec_lo, s16
  4ab4: v_mov_b32_e32 v41, 0
  4ab8: s_xor_b32 s16, s0, -1
  4abc: s_and_saveexec_b32 s20, s16
  4ac0: s_cbranch_execz 19                                   ; -> L_4b10
  4ac4: s_nop 0
  4ac8: s_load_dwordx4 s[16:19], s[4:5], 0x540
  4ad0: s_waitcnt lgkmcnt(0)
  4ad4: buffer_load_dword v41, v8, s[16:19], 0 idxen offset:12
  4adc: v_nop
  4ae0: s_load_dwordx4 s[16:19], s[4:5], 0xe0
  4ae8: s_waitcnt vmcnt(0)
  4aec: v_lshrrev_b32_e32 v41, 16, v41
  4af0: s_waitcnt lgkmcnt(0)
  4af4: buffer_load_dword v41, v41, s[16:19], 0 idxen offset:24
  4afc: s_waitcnt vmcnt(0)
  4b00: v_cvt_f32_ubyte3_e32 v41, v41
  4b04: v_mul_legacy_f32_e32 v41, 0x3b808081, v41            ; 0x3b808081=0.003921569f
  4b0c: s_nop 0
L_4b10:
  4b10: s_mov_b32 exec_lo, s20
  4b14: s_load_dwordx4 s[16:19], s[4:5], 0x360
  4b1c: s_load_dwordx4 s[28:31], s[26:27], 0x80
  4b24: s_or_b32 s20, s70, s65
  4b28: s_and_b32 s21, s25, exec_lo
  4b2c: s_and_b32 s20, s20, exec_lo
  4b30: v_mul_legacy_f32_e32 v50, v40, v40
  4b34: s_and_b32 s20, s20, s21
  4b38: v_fmac_f32_e32 v46, v41, v28
  4b3c: s_bcnt1_i32_b32 s20, s20
  4b40: s_movk_i32 s20, 84
  4b44: s_cselect_b32 s33, 1, 0
  4b48: s_add_i32 s20, s80, s20
  4b4c: v_fmac_f32_e32 v50, v38, v38
  4b50: v_fmac_f32_e32 v47, v41, v27
  4b54: v_fmac_f32_e32 v48, v41, v26
  4b58: v_cmp_ne_u32_e64 vcc_lo, s33, 0
  4b60: v_fmac_f32_e32 v50, v39, v39
  4b64: s_waitcnt lgkmcnt(0)
  4b68: s_buffer_load_dword s34, s[16:19], s20
  4b70: s_buffer_load_dword s32, s[28:31], 0xf0
  4b78: s_buffer_load_dwordx2 s[20:21], s[28:31], 0x114
  4b80: s_add_i32 s28, s80, 16
  4b84: v_sqrt_f32_e32 v45, v50
  4b88: s_buffer_load_dword s16, s[16:19], s28
  4b90: s_waitcnt lgkmcnt(0)
  4b94: s_lshr_b32 s17, s34, 17
  4b98: v_fma_mix_f32 v51, v45, 1.0, -s17 op_sel_hi:[0,0,1]
  4ba0: v_fma_f32 v52, v30, -s21, s20
  4ba8: v_mul_legacy_f32_e32 v45, s21, v30
  4bac: s_mov_b32 s17, 0x3fe00
  4bb4: v_max_f32_e32 v41, 0, v51
  4bb8: s_and_b32 s16, s16, s17
  4bbc: v_fmac_f32_e32 v45, v52, v49
  4bc0: s_cmp_eq_u32 s16, s17
  4bc4: s_cbranch_scc0 10                                    ; -> L_4bf0
  4bc8: s_load_dwordx4 s[16:19], s[26:27], 0x80
  4bd0: v_mul_legacy_f32_e32 v49, s32, v10
  4bd4: s_waitcnt lgkmcnt(0)
  4bd8: s_buffer_load_dword s16, s[16:19], 0xf4
  4be0: s_waitcnt lgkmcnt(0)
  4be4: v_med3_f32 v52, v49, 0, s16
  4bec: s_branch 10                                          ; -> L_4c18
L_4bf0:
  4bf0: v_max_f32_e64 v51, v22, v22 clamp
  4bf8: v_sub_f32_e64 v52, 0x3fc00000, s32                   ; 0x3fc00000=1.5f
  4c04: v_fmac_f32_e32 v52, 0x40900000, v51                  ; 0x40900000=4.5f
  4c0c: v_fma_f32 v52, v52, v49, s32
  4c14: s_nop 0
L_4c18:
  4c18: v_mov_b32_e32 v49, 1.0
  4c1c: s_mov_b32 s62, exec_lo
  4c20: v_mov_b32_e32 v51, v49
  4c24: v_cmpx_lt_f32_e32 0, v41
  4c28: s_cbranch_execz 0x1cb                                ; -> L_5358
  4c2c: s_nop 0
  4c30: v_rsq_f32_e32 v49, v50
  4c34: s_load_dwordx4 s[44:47], s[26:27], 0x80
  4c3c: s_buffer_load_dwordx16 s[28:43], s[52:55], 0x160
  4c44: v_min_f32_e32 v50, v52, v41
  4c48: s_add_i32 s48, s48, 1
  4c4c: v_mov_b32_e32 v51, v7
  4c50: s_and_b32 s16, s48, 63
  4c54: v_mov_b32_e32 v52, v6
  4c58: v_cvt_f32_ubyte0_e32 v54, s16
  4c5c: v_mov_b32_e32 v55, s67
  4c60: v_mul_legacy_f32_e32 v40, v49, v40
  4c64: v_mul_legacy_f32_e32 v38, v49, v38
  4c68: v_mul_legacy_f32_e32 v39, v49, v39
  4c6c: v_fmac_f32_e32 v51, 0x40b2d2d8, v54                  ; 0x40b2d2d8=5.588238f
  4c74: v_fmac_f32_e32 v52, 0x40b2d2d8, v54                  ; 0x40b2d2d8=5.588238f
  4c7c: v_fma_f32 v40, v40, v50, v48
  4c84: v_fma_f32 v38, v38, v50, v47
  4c8c: v_fma_f32 v39, v39, v50, v46
  4c94: v_mul_legacy_f32_e32 v51, 0x3bbf4590, v51            ; 0x3bbf4590=0.00583715f
  4c9c: v_cndmask_b32_e32 v55, s66, v55, vcc_lo
  4ca0: v_mul_legacy_f32_e32 v37, v27, v37
  4ca4: s_waitcnt lgkmcnt(0)
  4ca8: s_buffer_load_dwordx2 s[60:61], s[44:47], 68
  4cb0: v_mul_legacy_f32_e32 v49, s31, v40
  4cb4: v_mul_legacy_f32_e32 v50, s29, v40
  4cb8: v_mul_legacy_f32_e32 v54, s28, v40
  4cbc: v_fmac_f32_e32 v51, 0x3d897143, v52                  ; 0x3d897143=0.06711056f
  4cc4: v_mul_legacy_f32_e32 v40, s30, v40
  4cc8: v_fmac_f32_e32 v49, s35, v38
  4ccc: v_fmac_f32_e32 v50, s33, v38
  4cd0: v_fmac_f32_e32 v54, s32, v38
  4cd4: s_buffer_load_dwordx2 s[20:21], s[44:47], 0xfc
  4cdc: v_fmac_f32_e32 v40, s34, v38
  4ce0: v_fmac_f32_e32 v49, s39, v39
  4ce4: v_fmac_f32_e32 v50, s37, v39
  4ce8: v_fmac_f32_e32 v54, s36, v39
  4cec: s_buffer_load_dword s63, s[44:47], 0x110
  4cf4: v_readfirstlane_b32 s18, v55
  4cf8: v_add_f32_e32 v49, s43, v49
  4cfc: v_subrev_f32_e64 v50, v50, -s41
  4d04: v_add_f32_e32 v52, s40, v54
  4d08: v_fract_f32_e32 v51, v51
  4d0c: s_lshl_b32 s18, s18, 5
  4d10: v_rcp_f32_e32 v54, v49
  4d14: v_add_f32_e64 v50, v50, v49 div:2
  4d1c: v_add_f32_e64 v49, v52, v49 div:2
  4d24: v_mul_legacy_f32_e32 v52, s31, v48
  4d28: v_mul_legacy_f32_e32 v48, s30, v48
  4d2c: v_mul_legacy_f32_e32 v51, 0x4253ee82, v51            ; 0x4253ee82=52.98292f
  4d34: s_load_dwordx8 s[44:51], s[6:7], s18
  4d3c: v_fmac_f32_e32 v37, v26, v36
  4d40: v_fmac_f32_e32 v52, s35, v47
  4d44: v_fmac_f32_e32 v48, s34, v47
  4d48: v_fma_f32 v50, v50, v54, -v43
  4d50: v_fma_f32 v49, v49, v54, -v42
  4d58: v_fract_f32_e32 v51, v51
  4d5c: v_fmac_f32_e32 v52, s39, v46
  4d60: v_fmac_f32_e32 v37, v28, v35
  4d64: v_mul_legacy_f32_e32 v38, 0x3d000000, v50            ; 0x3d000000=0.03125f
  4d6c: v_mul_legacy_f32_e32 v57, 0x3d000000, v49            ; 0x3d000000=0.03125f
  4d74: v_add_f32_e32 v55, 0x3f1e377a, v51                   ; 0x3f1e377a=0.618034f
  4d7c: s_movk_i32 s16, 0x1b6
  4d80: s_mov_b32 s17, 0xc00000
  4d88: s_waitcnt lgkmcnt(0)
  4d8c: v_mul_legacy_f32_e32 v61, s61, v38
  4d90: v_mul_legacy_f32_e32 v62, s60, v57
  4d94: v_fract_f32_e32 v55, v55
  4d98: s_brev_b32 s18, 40
  4d9c: s_mov_b32 s19, 0
  4da0: v_mul_legacy_f32_e32 v61, v61, v61
  4da4: v_fmac_f32_e32 v40, s38, v39
  4da8: v_mul_legacy_f32_e32 v58, 0x3d266666, v49            ; 0x3d266666=0.040625f
  4db0: v_mul_legacy_f32_e32 v59, 0x3d266666, v50            ; 0x3d266666=0.040625f
  4db8: v_add_f32_e32 v52, s43, v52
  4dbc: v_fmac_f32_e32 v61, v62, v62
  4dc0: v_fmac_f32_e32 v48, s38, v46
  4dc4: v_add_f32_e32 v40, s42, v40
  4dc8: v_mul_legacy_f32_e32 v60, 0x3d5851ea, v49            ; 0x3d5851ea=0.05281249f
  4dd0: v_rcp_f32_e32 v46, v52
  4dd4: v_mul_legacy_f32_e32 v63, 0x3d5851ea, v50            ; 0x3d5851ea=0.05281249f
  4ddc: v_add_f32_e32 v48, s42, v48
  4de0: v_mul_legacy_f32_e32 v52, v40, v54
  4de4: v_mul_legacy_f32_e32 v64, 0x3d8c9ba5, v49            ; 0x3d8c9ba5=0.06865624f
  4dec: v_rsq_f32_e32 v47, v61
  4df0: v_mul_legacy_f32_e32 v65, 0x3d8c9ba5, v50            ; 0x3d8c9ba5=0.06865624f
  4df8: v_mul_legacy_f32_e32 v66, 0x3db6ca56, v49            ; 0x3db6ca56=0.08925311f
  4e00: v_mul_legacy_f32_e32 v67, 0x3db6ca56, v50            ; 0x3db6ca56=0.08925311f
  4e08: v_mul_legacy_f32_e32 v68, 0x3deda0a2, v49            ; 0x3deda0a2=0.116029f
  4e10: v_fmac_f32_e64 v52, -v48, v46
  4e18: v_mul_legacy_f32_e32 v46, v48, v46
  4e1c: v_mul_legacy_f32_e32 v69, 0x3deda0a2, v50            ; 0x3deda0a2=0.116029f
  4e24: v_mov_b32_e32 v39, s20
  4e28: v_max_f32_e32 v37, 0, v37
  4e2c: v_fmac_f32_e32 v42, v57, v47
  4e30: v_fmac_f32_e32 v43, v38, v47
  4e34: v_mul_legacy_f32_e64 v37, 0x41a00000, v37 clamp      ; 0x41a00000=20f
  4e40: v_fma_f32 v35, v51, v57, v42
  4e48: v_fma_f32 v36, v51, v38, v43
  4e50: v_fma_f32 v57, v55, v57, v42
  4e58: v_fma_f32 v38, v55, v38, v43
  4e60: v_fmac_f32_e32 v42, 0x3d000000, v49                  ; 0x3d000000=0.03125f
  4e68: v_fmac_f32_e32 v43, 0x3d000000, v50                  ; 0x3d000000=0.03125f
  4e70: image_sample_lz v35, v[35:36], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4e78: image_sample_lz v36, [v57,v38], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4e84: v_fma_f32 v38, v51, v58, v42
  4e8c: v_fma_f32 v57, v51, v59, v43
  4e94: v_fma_f32 v58, v55, v58, v42
  4e9c: v_fma_f32 v59, v55, v59, v43
  4ea4: v_fmac_f32_e32 v42, 0x3d266666, v49                  ; 0x3d266666=0.040625f
  4eac: v_fmac_f32_e32 v43, 0x3d266666, v50                  ; 0x3d266666=0.040625f
  4eb4: image_sample_lz v38, [v38,v57], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4ec0: image_sample_lz v48, [v58,v59], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4ecc: v_fma_f32 v57, v51, v60, v42
  4ed4: v_fma_f32 v58, v51, v63, v43
  4edc: v_fma_f32 v59, v55, v60, v42
  4ee4: v_fma_f32 v60, v55, v63, v43
  4eec: v_fmac_f32_e32 v42, 0x3d5851ea, v49                  ; 0x3d5851ea=0.05281249f
  4ef4: v_fmac_f32_e32 v43, 0x3d5851ea, v50                  ; 0x3d5851ea=0.05281249f
  4efc: image_sample_lz v57, [v57,v58], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4f08: image_sample_lz v58, [v59,v60], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4f14: v_fma_f32 v59, v51, v64, v42
  4f1c: v_fma_f32 v60, v51, v65, v43
  4f24: v_fma_f32 v61, v55, v64, v42
  4f2c: v_fma_f32 v62, v55, v65, v43
  4f34: v_fmac_f32_e32 v42, 0x3d8c9ba5, v49                  ; 0x3d8c9ba5=0.06865624f
  4f3c: v_fmac_f32_e32 v43, 0x3d8c9ba5, v50                  ; 0x3d8c9ba5=0.06865624f
  4f44: image_sample_lz v59, [v59,v60], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4f50: image_sample_lz v60, [v61,v62], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4f5c: v_fma_f32 v61, v51, v66, v42
  4f64: v_fma_f32 v62, v51, v67, v43
  4f6c: v_fma_f32 v63, v55, v66, v42
  4f74: v_fma_f32 v64, v55, v67, v43
  4f7c: v_fmac_f32_e32 v42, 0x3db6ca56, v49                  ; 0x3db6ca56=0.08925311f
  4f84: v_fmac_f32_e32 v43, 0x3db6ca56, v50                  ; 0x3db6ca56=0.08925311f
  4f8c: image_sample_lz v61, [v61,v62], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4f98: v_mul_legacy_f32_e32 v66, 0x3d8c9ba5, v52            ; 0x3d8c9ba5=0.06865624f
  4fa0: image_sample_lz v49, [v63,v64], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4fac: v_fma_f32 v50, v51, v68, v42
  4fb4: v_fma_f32 v62, v51, v69, v43
  4fbc: v_fmac_f32_e32 v42, v55, v68
  4fc0: v_fmac_f32_e32 v43, v55, v69
  4fc4: v_mul_legacy_f32_e32 v64, 0x3d5851ea, v52            ; 0x3d5851ea=0.05281249f
  4fcc: v_mul_legacy_f32_e32 v67, 0x3db6ca56, v52            ; 0x3db6ca56=0.08925311f
  4fd4: image_sample_lz v50, [v50,v62], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4fe0: image_sample_lz v42, v[42:43], s[44:51], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4fe8: v_mul_legacy_f32_e32 v43, 0x3d000000, v52            ; 0x3d000000=0.03125f
  4ff0: v_fmac_f32_e32 v46, v43, v47
  4ff4: v_mul_legacy_f32_e32 v47, 0x3d266666, v52            ; 0x3d266666=0.040625f
  4ffc: v_fma_f32 v40, v40, v54, -v46
  5004: v_fma_f32 v54, v43, v51, v46
  500c: v_mov_b32_e32 v62, v46
  5010: v_sub_f32_e32 v63, v46, v40
  5014: v_fmac_f32_e32 v46, 0x3d000000, v52                  ; 0x3d000000=0.03125f
  501c: v_mul_legacy_f32_e32 v45, v63, v45
  5020: v_fma_f32 v63, v47, v51, v46
  5028: v_mov_b32_e32 v65, v46
  502c: v_fmac_f32_e32 v46, 0x3d266666, v52                  ; 0x3d266666=0.040625f
  5034: v_max_f32_e64 v40, |v40|, v45
  503c: v_mul_legacy_f32_e32 v45, 0x3deda0a2, v52            ; 0x3deda0a2=0.116029f
  5044: v_fma_f32 v68, v64, v51, v46
  504c: v_mov_b32_e32 v69, v46
  5050: v_mul_legacy_f32_e32 v71, 0x3d8c9ba5, v40            ; 0x3d8c9ba5=0.06865624f
  5058: v_fmac_f32_e32 v62, 0x3d000000, v40                  ; 0x3d000000=0.03125f
  5060: v_fmac_f32_e32 v65, 0x3d266666, v40                  ; 0x3d266666=0.040625f
  5068: v_fmac_f32_e32 v46, 0x3d5851ea, v52                  ; 0x3d5851ea=0.05281249f
  5070: v_mul_legacy_f32_e32 v75, 0x3db6ca56, v40            ; 0x3db6ca56=0.08925311f
  5078: v_fma_f32 v73, v66, v51, v71
  5080: v_fmac_f32_e32 v69, 0x3d5851ea, v40                  ; 0x3d5851ea=0.05281249f
  5088: v_fmac_f32_e32 v62, v55, v43
  508c: v_mov_b32_e32 v74, v46
  5090: v_fmac_f32_e32 v65, v55, v47
  5094: v_add_f32_e32 v73, v73, v46
  5098: v_mul_legacy_f32_e32 v43, 0x3deda0a2, v40            ; 0x3deda0a2=0.116029f
  50a0: v_fma_f32 v47, v67, v51, v75
  50a8: v_fmac_f32_e32 v46, 0x3d8c9ba5, v52                  ; 0x3d8c9ba5=0.06865624f
  50b0: v_fmac_f32_e32 v69, v55, v64
  50b4: v_fmac_f32_e32 v74, 0x3d8c9ba5, v40                  ; 0x3d8c9ba5=0.06865624f
  50bc: v_fma_f32 v51, v45, v51, v43
  50c4: v_mul_legacy_f32_e32 v70, 0x3d000000, v40            ; 0x3d000000=0.03125f
  50cc: v_mov_b32_e32 v64, v46
  50d0: v_add_f32_e32 v47, v47, v46
  50d4: v_fmac_f32_e32 v46, 0x3db6ca56, v52                  ; 0x3db6ca56=0.08925311f
  50dc: v_fmac_f32_e32 v54, 0x3d000000, v40                  ; 0x3d000000=0.03125f
  50e4: v_mul_legacy_f32_e32 v72, 0x3d266666, v40            ; 0x3d266666=0.040625f
  50ec: v_fmac_f32_e32 v64, 0x3db6ca56, v40                  ; 0x3db6ca56=0.08925311f
  50f4: v_fmac_f32_e32 v63, 0x3d266666, v40                  ; 0x3d266666=0.040625f
  50fc: v_add_f32_e32 v51, v51, v46
  5100: v_fmac_f32_e32 v46, 0x3deda0a2, v40                  ; 0x3deda0a2=0.116029f
  5108: v_mul_legacy_f32_e32 v52, 0x3d5851ea, v40            ; 0x3d5851ea=0.05281249f
  5110: v_fmac_f32_e32 v68, 0x3d5851ea, v40                  ; 0x3d5851ea=0.05281249f
  5118: v_fmac_f32_e32 v74, v55, v66
  511c: v_fmac_f32_e32 v64, v55, v67
  5120: v_fmac_f32_e32 v46, v55, v45
  5124: s_waitcnt vmcnt(11)
  5128: v_cmp_gt_f32_e32 vcc_lo, 0, v35
  512c: v_sub_f32_e64 v35, v54, |v35|
  5134: v_cndmask_b32_e32 v40, s63, v39, vcc_lo
  5138: s_waitcnt vmcnt(10)
  513c: v_cmp_gt_f32_e32 vcc_lo, 0, v36
  5140: v_sub_f32_e64 v36, v62, |v36|
  5148: v_sub_f32_e32 v40, 1.0, v40
  514c: v_cndmask_b32_e32 v66, s63, v39, vcc_lo
  5150: s_waitcnt vmcnt(9)
  5154: v_cmp_gt_f32_e32 vcc_lo, 0, v38
  5158: v_sub_f32_e64 v38, v63, |v38|
  5160: v_sub_f32_e32 v45, 1.0, v66
  5164: v_cndmask_b32_e32 v54, s63, v39, vcc_lo
  5168: s_waitcnt vmcnt(8)
  516c: v_cmp_gt_f32_e32 vcc_lo, 0, v48
  5170: v_sub_f32_e64 v48, v65, |v48|
  5178: v_cndmask_b32_e32 v55, s63, v39, vcc_lo
  517c: v_cmp_lt_f32_e64 vcc_lo, |v35|, v70
  5184: v_cndmask_b32_e32 v35, 1.0, v40, vcc_lo
  5188: v_cmp_lt_f32_e64 vcc_lo, |v36|, v70
  5190: v_sub_f32_e32 v40, 1.0, v54
  5194: v_cndmask_b32_e32 v36, 1.0, v45, vcc_lo
  5198: s_waitcnt vmcnt(7)
  519c: v_cmp_gt_f32_e32 vcc_lo, 0, v57
  51a0: v_sub_f32_e32 v45, 1.0, v55
  51a4: v_sub_f32_e64 v55, v68, |v57|
  51ac: s_waitcnt vmcnt(3)
  51b0: v_sub_f32_e64 v47, v47, |v61|
  51b8: v_cndmask_b32_e32 v54, s63, v39, vcc_lo
  51bc: v_cmp_gt_f32_e32 vcc_lo, 0, v58
  51c0: v_sub_f32_e64 v58, v69, |v58|
  51c8: v_cndmask_b32_e32 v57, s63, v39, vcc_lo
  51cc: v_cmp_lt_f32_e64 vcc_lo, |v38|, v72
  51d4: v_cndmask_b32_e32 v38, 1.0, v40, vcc_lo
  51d8: v_cmp_lt_f32_e64 vcc_lo, |v48|, v72
  51e0: v_sub_f32_e32 v48, 1.0, v57
  51e4: v_sub_f32_e64 v57, v73, |v59|
  51ec: v_mul_legacy_f32_e32 v35, v38, v35
  51f0: v_cndmask_b32_e32 v40, 1.0, v45, vcc_lo
  51f4: v_cmp_gt_f32_e32 vcc_lo, 0, v59
  51f8: v_sub_f32_e32 v45, 1.0, v54
  51fc: v_mul_legacy_f32_e32 v36, v40, v36
  5200: v_cndmask_b32_e32 v54, s63, v39, vcc_lo
  5204: v_cmp_gt_f32_e32 vcc_lo, 0, v60
  5208: v_sub_f32_e64 v60, v74, |v60|
  5210: v_cndmask_b32_e32 v59, s63, v39, vcc_lo
  5214: v_cmp_lt_f32_e64 vcc_lo, |v55|, v52
  521c: v_cndmask_b32_e32 v38, 1.0, v45, vcc_lo
  5220: v_cmp_lt_f32_e64 vcc_lo, |v58|, v52
  5228: v_sub_f32_e32 v45, 1.0, v54
  522c: v_mul_legacy_f32_e32 v35, v35, v38
  5230: v_cndmask_b32_e32 v40, 1.0, v48, vcc_lo
  5234: v_cmp_gt_f32_e32 vcc_lo, 0, v61
  5238: v_sub_f32_e32 v48, 1.0, v59
  523c: v_mul_legacy_f32_e32 v36, v36, v40
  5240: v_cndmask_b32_e32 v52, s63, v39, vcc_lo
  5244: s_waitcnt vmcnt(2)
  5248: v_cmp_gt_f32_e32 vcc_lo, 0, v49
  524c: v_sub_f32_e64 v49, v64, |v49|
  5254: v_cndmask_b32_e32 v54, s63, v39, vcc_lo
  5258: v_cmp_lt_f32_e64 vcc_lo, |v57|, v71
  5260: v_cndmask_b32_e32 v38, 1.0, v45, vcc_lo
  5264: v_cmp_lt_f32_e64 vcc_lo, |v60|, v71
  526c: v_sub_f32_e32 v45, 1.0, v52
  5270: v_mul_legacy_f32_e32 v35, v35, v38
  5274: v_cndmask_b32_e32 v40, 1.0, v48, vcc_lo
  5278: s_waitcnt vmcnt(1)
  527c: v_cmp_gt_f32_e32 vcc_lo, 0, v50
  5280: v_sub_f32_e32 v48, 1.0, v54
  5284: v_sub_f32_e64 v50, v51, |v50|
  528c: v_mul_legacy_f32_e32 v36, v36, v40
  5290: v_cndmask_b32_e32 v52, s63, v39, vcc_lo
  5294: s_waitcnt vmcnt(0)
  5298: v_cmp_gt_f32_e32 vcc_lo, 0, v42
  529c: v_sub_f32_e64 v42, v46, |v42|
  52a4: v_cndmask_b32_e32 v39, s63, v39, vcc_lo
  52a8: v_cmp_lt_f32_e64 vcc_lo, |v47|, v75
  52b0: v_sub_f32_e32 v39, 1.0, v39
  52b4: v_cndmask_b32_e32 v38, 1.0, v45, vcc_lo
  52b8: v_cmp_lt_f32_e64 vcc_lo, |v49|, v75
  52c0: v_sub_f32_e32 v45, 1.0, v52
  52c4: v_mul_legacy_f32_e32 v35, v35, v38
  52c8: v_cndmask_b32_e32 v47, 1.0, v48, vcc_lo
  52cc: v_cmp_lt_f32_e64 vcc_lo, |v50|, v43
  52d4: v_mul_legacy_f32_e32 v36, v36, v47
  52d8: v_cndmask_b32_e32 v38, 1.0, v45, vcc_lo
  52dc: v_cmp_lt_f32_e64 vcc_lo, |v42|, v43
  52e4: v_fma_f32 v40, v35, v38, -1.0
  52ec: v_cndmask_b32_e32 v39, 1.0, v39, vcc_lo
  52f0: v_fma_f32 v40, v40, v37, 1.0
  52f8: v_fma_f32 v42, v36, v39, -1.0
  5300: v_fma_f32 v35, v35, v38, -v40
  5308: v_fma_f32 v37, v42, v37, 1.0
  5310: v_mul_legacy_f32_e64 v42, s21, v10 clamp
  5318: v_fma_f32 v36, v36, v39, -v37
  5320: v_fmac_f32_e64 v40, v42, v35 clamp
  5328: v_mul_legacy_f32_e64 v35, 0x41555555, v41 clamp      ; 0x41555555=13.33333f
  5334: v_fmac_f32_e64 v37, v36, v42 clamp
  533c: v_add_f32_e32 v36, -1.0, v40
  5340: v_add_f32_e32 v37, -1.0, v37
  5344: v_fma_f32 v51, v36, v35, 1.0
  534c: v_fma_f32 v49, v37, v35, 1.0
  5354: s_nop 0
L_5358:
  5358: s_mov_b32 exec_lo, s62
  535c: s_nop 0
L_5360:
  5360: s_mov_b32 exec_lo, s22
  5364: v_mul_legacy_f32_e32 v50, v51, v44
  5368: v_mul_legacy_f32_e32 v48, v49, v56
  536c: s_nop 0
L_5370:
  5370: s_mov_b32 exec_lo, s81
  5374: s_load_dwordx4 s[16:19], s[4:5], 0x360
  537c: v_mul_legacy_f32_e64 v36, v50, v34 clamp
  5384: s_movk_i32 s20, 84
  5388: v_mov_b32_e32 v37, 0
  538c: s_add_i32 s30, s80, s20
  5390: s_and_b32 s20, s25, exec_lo
  5394: v_fma_f32 v34, v36, s73, 0.5
  539c: v_max_f32_e64 v35, v48, v48 clamp
  53a4: v_cvt_u32_f32_e32 v34, v34
  53a8: s_waitcnt lgkmcnt(0)
  53ac: s_buffer_load_dword s17, s[16:19], s30
  53b4: s_ff1_i32_b32 s16, s20
  53b8: v_readlane_b32 s16, v34, s16
  53c0: v_cmp_eq_u32_e32 vcc_lo, s16, v34
  53c4: s_and_b32 s16, s25, exec_lo
  53c8: s_and_b32 s18, vcc_lo, s16
  53cc: v_cmp_ne_u32_e32 vcc_lo, 0, v53
  53d0: s_xor_b32 s16, s18, s16
  53d4: s_bcnt1_i32_b32 s16, s16
  53d8: s_cbranch_scc1 27                                    ; -> L_5448
  53dc: s_nop 0
  53e0: s_and_b32 s16, s25, exec_lo
  53e4: s_and_b32 s18, s25, exec_lo
  53e8: s_ff1_i32_b32 s16, s16
  53ec: v_mov_b32_e32 v37, 0
  53f0: v_readlane_b32 s16, v35, s16
  53f8: v_cmp_eq_f32_e64 s16, s16, v35
  5400: s_and_b32 s16, s16, s18
  5404: s_xor_b32 s16, s16, s18
  5408: s_bcnt1_i32_b32 s16, s16
  540c: s_cbranch_scc1 14                                    ; -> L_5448
  5410: v_fma_f32 v37, v35, s73, 0.5
  5418: s_and_b32 s16, s25, exec_lo
  541c: s_and_b32 s18, s25, exec_lo
  5420: s_ff1_i32_b32 s16, s16
  5424: s_ff1_i32_b32 s18, s18
  5428: v_cvt_u32_f32_e32 v37, v37
  542c: v_readlane_b32 s18, v34, s18
  5434: v_readlane_b32 s16, v37, s16
  543c: s_cmp_eq_u32 s18, s16
  5440: s_cselect_b32 s16, -1, 0
  5444: v_mov_b32_e32 v37, s16
L_5448:
  5448: s_movk_i32 s16, 0x1ff
  544c: s_waitcnt lgkmcnt(0)
  5450: s_and_b32 s21, s17, s16
  5454: s_and_b32 s16, vcc_lo, exec_lo
  5458: s_and_b32 s17, s25, exec_lo
  545c: s_and_b32 s32, s16, s17
  5460: s_or_saveexec_b32 s16, -1
  5464: s_and_b32 s17, s25, s16
  5468: v_cndmask_b32_e64 v2, 0, v36, s17
  5470: v_add_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  5478: v_add_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  5480: v_add_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  5488: v_add_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  5490: v_permlanex16_b32 v3, v2, 0, 0
  5498: v_add_f32_e32 v2, v3, v2
  549c: v_readlane_b32 s22, v2, 0
  54a4: s_mov_b32 exec_lo, s16
  54a8: v_mul_legacy_f32_e32 v36, v36, v36
  54ac: s_or_saveexec_b32 s16, -1
  54b0: s_and_b32 s17, s25, s16
  54b4: v_cndmask_b32_e64 v2, 0, v36, s17
  54bc: v_add_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  54c4: v_add_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  54cc: v_add_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  54d4: v_add_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  54dc: v_permlanex16_b32 v3, v2, 0, 0
  54e4: v_add_f32_e32 v2, v3, v2
  54e8: v_readlane_b32 s33, v2, 0
  54f0: s_mov_b32 exec_lo, s16
  54f4: s_and_b32 s16, s25, exec_lo
  54f8: s_and_b32 s34, exec_lo, s16
  54fc: s_and_saveexec_b32 s20, s9
  5500: s_cbranch_execz 0xb7                                 ; -> L_57e0
  5504: s_nop 0
  5508: s_load_dwordx4 s[16:19], s[26:27], 96
  5510: s_load_dwordx4 s[28:31], s[26:27], 0xe0
  5518: v_mov_b32_e32 v36, 3
  551c: s_lshl_b32 s21, s21, 3
  5520: s_waitcnt lgkmcnt(0)
  5524: s_buffer_load_dwordx2 s[16:17], s[16:19], s21
  552c: buffer_load_format_x v38, v36, s[28:31], 0 idxen
  5534: v_nop
  5538: s_bcnt1_i32_b32 s28, s34
  553c: v_cmp_eq_u32_e64 s18, -1, v37
  5544: v_cvt_f32_ubyte0_e32 v36, s28
  5548: v_rcp_iflag_f32_e32 v36, v36
  554c: v_mul_legacy_f32_e32 v39, s33, v36
  5550: v_mul_legacy_f32_e32 v36, s22, v36
  5554: s_waitcnt lgkmcnt(0)
  5558: s_ashr_i32 s19, s16, 31
  555c: s_ashr_i32 s21, s17, 31
  5560: s_lshr_b32 s19, s19, 29
  5564: s_lshr_b32 s22, s21, 29
  5568: v_fmac_f32_e64 v39, -v36, v36
  5570: s_add_i32 s17, s17, s22
  5574: s_add_i32 s16, s16, s19
  5578: s_ashr_i32 s22, s16, 3
  557c: s_add_i32 s22, s22, s24
  5580: s_waitcnt vmcnt(0)
  5584: v_cmp_ge_f32_e32 vcc_lo, v38, v39
  5588: v_mov_b32_e32 v39, -1
  558c: s_or_b32 s21, vcc_lo, s18
  5590: s_and_b32 vcc_lo, exec_lo, s21
  5594: s_ashr_i32 s21, s17, 3
  5598: s_add_i32 s21, s21, s8
  559c: s_cbranch_vccnz 0x74                                 ; -> L_5770
  55a0: s_bcnt1_i32_b32 s16, s32
  55a4: v_mbcnt_lo_u32_b32 v42, -1, 0
  55ac: s_cmp_le_u32 s58, s16
  55b0: v_mov_b32_e32 v38, 0
  55b4: s_cselect_b32 s32, exec_lo, 0
  55b8: s_cmp_gt_u32 s58, s16
  55bc: s_mov_b32 s31, exec_lo
  55c0: s_cselect_b32 s16, exec_lo, 0
  55c4: s_and_b32 s17, s25, exec_lo
  55c8: s_or_b32 s16, s18, s16
  55cc: s_and_b32 s33, exec_lo, s17
  55d0: v_cndmask_b32_e64 v39, s22, 0, s16
  55d8: v_cndmask_b32_e64 v40, s21, 0, s16
  55e0: v_cndmask_b32_e64 v41, 0x2000000, 0, s16
  55ec: v_cndmask_b32_e64 v37, s74, 0, s16
  55f4: s_and_b32 s16, s25, exec_lo
  55f8: v_readfirstlane_b32 s29, v39
  55fc: v_readfirstlane_b32 s30, v40
  5600: v_readfirstlane_b32 s28, v41
  5604: s_ff1_i32_b32 s16, s16
  5608: v_cmpx_eq_i32_e32 s16, v42
  560c: s_cbranch_execz 10                                   ; -> L_5638
  5610: s_and_saveexec_b32 s34, s25
  5614: s_cbranch_execz 8                                    ; -> L_5638
  5618: s_load_dwordx4 s[16:19], s[26:27], 0xe0
  5620: s_bcnt1_i32_b32 s33, s33
  5624: v_mov_b32_e32 v38, s33
  5628: s_waitcnt lgkmcnt(0)
  562c: buffer_atomic_add v38, off, s[16:19], 0 glc
  5634: s_nop 0
L_5638:
  5638: s_mov_b32 exec_lo, s31
  563c: v_nop
  5640: s_and_b32 s16, s25, exec_lo
  5644: s_and_b32 s17, s25, exec_lo
  5648: s_ff1_i32_b32 s16, s16
  564c: s_and_b32 s17, exec_lo, s17
  5650: s_waitcnt vmcnt(0)
  5654: v_readlane_b32 s16, v38, s16
  565c: v_mbcnt_lo_u32_b32 v38, s17, 0
  5664: v_mov_b32_e32 v39, -1
  5668: s_mov_b32 s31, exec_lo
  566c: v_add_nc_u32_e32 v38, s16, v38
  5670: v_cmpx_gt_u32_e32 s57, v38
  5674: s_cbranch_execz 60                                   ; -> L_5768
  5678: s_and_saveexec_b32 s33, s25
  567c: s_cbranch_execz 6                                    ; -> L_5698
  5680: s_load_dwordx4 s[16:19], s[26:27], 0xe0
  5688: v_mov_b32_e32 v39, 1
  568c: s_waitcnt lgkmcnt(0)
  5690: buffer_atomic_umax v38, v39, s[16:19], 0 idxen
L_5698:
  5698: s_mov_b32 exec_lo, s33
  569c: s_andn2_b32 vcc_lo, exec_lo, s32
  56a0: s_cbranch_vccnz 47                                   ; -> L_5760
  56a4: s_nop 0
  56a8: v_mbcnt_lo_u32_b32 v40, -1, 0
  56b0: v_mov_b32_e32 v39, 0
  56b4: s_and_b32 s17, s25, exec_lo
  56b8: s_and_b32 s16, s25, exec_lo
  56bc: s_ff1_i32_b32 s17, s17
  56c0: s_and_b32 s33, exec_lo, s16
  56c4: s_mov_b32 s32, exec_lo
  56c8: v_cmpx_eq_i32_e32 s17, v40
  56cc: s_cbranch_execz 10                                   ; -> L_56f8
  56d0: s_and_saveexec_b32 s34, s25
  56d4: s_cbranch_execz 8                                    ; -> L_56f8
  56d8: s_load_dwordx4 s[16:19], s[26:27], 0xe0
  56e0: s_bcnt1_i32_b32 s33, s33
  56e4: v_mov_b32_e32 v40, 4
  56e8: v_mov_b32_e32 v39, s33
  56ec: s_waitcnt lgkmcnt(0)
  56f0: buffer_atomic_add v39, v40, s[16:19], 0 idxen glc
L_56f8:
  56f8: s_mov_b32 exec_lo, s32
  56fc: s_and_saveexec_b32 s32, s25
  5700: s_cbranch_execz 21                                   ; -> L_5758
  5704: s_nop 0
  5708: s_load_dwordx4 s[16:19], s[26:27], 0x100
  5710: s_lshl_b32 s30, s30, 14
  5714: s_and_b32 s29, s29, 0x3fff
  571c: s_and_b32 s30, s30, 0xffc000
  5724: s_waitcnt vmcnt(0)
  5728: v_readfirstlane_b32 s33, v39
  572c: v_mbcnt_lo_u32_b32 v39, exec_lo, 0
  5734: s_or_b32 s29, s30, s29
  5738: v_mov_b32_e32 v40, v37
  573c: s_or_b32 s28, s29, s28
  5740: v_mov_b32_e32 v41, 0
  5744: v_add_nc_u32_e32 v42, s33, v39
  5748: v_mov_b32_e32 v39, s28
  574c: s_waitcnt lgkmcnt(0)
  5750: buffer_store_dwordx3 v[39:41], v42, s[16:19], 0 idxen
L_5758:
  5758: s_mov_b32 exec_lo, s32
  575c: s_nop 0
L_5760:
  5760: s_waitcnt vmcnt(0)
  5764: v_mov_b32_e32 v39, v38
L_5768:
  5768: s_mov_b32 exec_lo, s31
  576c: s_nop 0
L_5770:
  5770: s_mov_b32 s16, exec_lo
  5774: v_cmpx_eq_u32_e32 -1, v39
  5778: v_fma_f32 v36, v36, s73, 0.5
  5780: v_cvt_u32_f32_e32 v36, v36
  5784: v_mov_b32_e32 v43, v36
  5788: s_andn2_b32 exec_lo, s16, exec_lo
  578c: s_nop 0
  5790: v_add_nc_u32_e32 v43, 0x100, v39
  5798: s_mov_b32 exec_lo, s16
  579c: s_and_saveexec_b32 s16, s25
  57a0: s_cbranch_execz 15                                   ; -> L_57e0
  57a4: s_nop 0
  57a8: s_load_dwordx8 s[28:35], s[26:27], 0x1c0
  57b0: v_mov_b32_e32 v40, 0
  57b4: v_mov_b32_e32 v44, v43
  57b8: v_mov_b32_e32 v45, v43
  57bc: v_mov_b32_e32 v46, v43
  57c0: v_mov_b32_e32 v41, s22
  57c4: v_mov_b32_e32 v42, s21
  57c8: ds_write_b32 v40, v43
  57d0: s_waitcnt lgkmcnt(0)
  57d4: image_store v[43:46], v[41:42], s[28:35] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  57dc: s_nop 0
L_57e0:
  57e0: s_mov_b32 exec_lo, s20
  57e4: v_mov_b32_e32 v36, 0
  57e8: s_waitcnt lgkmcnt(0)
  57ec: ds_read_b32 v36, v36
  57f4: s_waitcnt lgkmcnt(0)
  57f8: v_cmp_gt_u32_e32 vcc_lo, 0x100, v36
  5800: s_cbranch_vccnz 79                                   ; -> L_5940
  5804: s_nop 0
  5808: v_add_nc_u32_e32 v36, 0xffffff00, v36
  5810: v_mul_hi_u32 v37, v36, s68
  5818: v_mul_lo_u32 v38, v37, s56
  5820: v_add_nc_u32_e32 v39, 1, v37
  5824: v_sub_nc_u32_e32 v38, v36, v38
  5828: v_cmp_le_u32_e32 vcc_lo, s56, v38
  582c: v_subrev_nc_u32_e32 v40, s56, v38
  5830: v_cmp_le_u32_e64 s16, s56, v38
  5838: v_cndmask_b32_e32 v37, v37, v39, vcc_lo
  583c: v_cndmask_b32_e64 v38, v38, v40, s16
  5844: v_readfirstlane_b32 s16, v37
  5848: v_readfirstlane_b32 s17, v38
  584c: s_add_i32 s18, s16, 1
  5850: s_cmp_le_u32 s56, s17
  5854: s_cselect_b32 s16, s18, s16
  5858: s_and_b32 vcc_lo, exec_lo, s75
  585c: s_mul_i32 s17, s16, s56
  5860: s_lshl_b32 s16, s16, 3
  5864: v_subrev_nc_u32_e32 v36, s17, v36
  5868: v_mul_lo_u32 v46, v36, s69
  5870: s_cbranch_vccz 55                                    ; -> L_5950
  5874: s_nop 0
  5878: v_fma_f32 v35, 0x437f0000, v35, 0.5                  ; 0x437f0000=255f
  5884: v_mov_b32_dpp v37, v34 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  588c: v_mov_b32_dpp v38, v34 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5894: v_mov_b32_dpp v39, v34 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  589c: v_cvt_u32_f32_e32 v35, v35
  58a0: s_and_saveexec_b32 s17, s25
  58a4: s_cbranch_execz 36                                   ; -> L_5938
  58a8: v_cndmask_b32_e64 v38, v38, v39, s13
  58b0: s_load_dwordx8 s[28:35], s[26:27], 0x180
  58b8: s_load_dwordx8 s[36:43], s[26:27], 0x1a0
  58c0: v_add_nc_u32_e32 v39, v46, v5
  58c4: v_add_nc_u32_e32 v44, s16, v1
  58c8: v_cndmask_b32_e64 v37, v37, v38, s15
  58d0: v_or_b32_e32 v43, v39, v4
  58d4: v_cndmask_b32_e64 v37, v37, v35, s14
  58dc: v_cndmask_b32_e64 v39, v34, v37, s2
  58e4: v_cndmask_b32_e64 v35, v37, v34, s2
  58ec: v_xor_b32_e32 v34, 1, v43
  58f0: v_mov_b32_e32 v40, v39
  58f4: v_mov_b32_e32 v36, v35
  58f8: v_mov_b32_e32 v37, v35
  58fc: v_mov_b32_e32 v38, v35
  5900: v_mov_b32_e32 v41, v39
  5904: v_mov_b32_e32 v42, v39
  5908: s_waitcnt lgkmcnt(0)
  590c: image_store v[35:38], v[43:44], s[28:35] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  5914: image_store v[35:38], v[43:44], s[36:43] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  591c: image_store v[39:42], [v34,v44], s[28:35] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  5928: image_store v[39:42], [v34,v44], s[36:43] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  5934: s_nop 0
L_5938:
  5938: s_mov_b32 exec_lo, s17
  593c: s_nop 0
L_5940:
  5940: s_cmp_eq_u32 s89, s79
  5944: s_cbranch_scc0 -4392                                 ; -> L_14a8
  5948: s_branch 0x9fb                                       ; -> L_8138
  594c: s_nop 0
L_5950:
  5950: v_med3_i32 v37, v17, 0, 8
  5958: v_rcp_f32_e64 v38, |v10|
  5960: v_med3_i32 v42, v23, 0, 4
  5968: v_fma_f32 v35, 0x41700000, v35, 0.5                  ; 0x41700000=15f
  5974: s_and_b32 s17, s25, exec_lo
  5978: v_lshlrev_b32_e32 v39, 2, v37
  597c: s_and_b32 s17, exec_lo, s17
  5980: v_and_b32_e32 v37, 0x7fffffff, v29
  5988: v_cvt_u32_f32_e32 v35, v35
  598c: s_mov_b32 s18, exec_lo
  5990: v_add_nc_u32_e32 v40, v39, v42
  5994: v_fma_f32 v38, -|v29|, v38, 1.0
  599c: v_lshlrev_b32_e64 v41, v40, 1
  59a4: v_and_b32_e32 v38, 0x7fffffff, v38
  59ac: v_and_b32_e32 v41, s17, v41
  59b0: v_cmpx_ne_u32_e32 0, v41
  59b4: s_cbranch_execz 18                                   ; -> L_5a00
  59b8: v_mul_i32_i24_e32 v41, 4, v40
  59bc: v_mul_i32_i24_e32 v40, 4, v40
  59c0: ds_bpermute_b32 v41, v41, v10
  59c8: ds_bpermute_b32 v40, v40, v34
  59d0: s_waitcnt lgkmcnt(1)
  59d4: v_rcp_f32_e64 v43, |v41|
  59dc: v_fma_f32 v41, -v37, v43, 1.0
  59e4: v_cmp_lt_f32_e64 vcc_lo, |v41|, v38
  59ec: v_min_f32_e64 v38, |v41|, v38
  59f4: s_waitcnt lgkmcnt(0)
  59f8: v_cndmask_b32_e32 v35, v35, v40, vcc_lo
  59fc: s_nop 0
L_5a00:
  5a00: s_mov_b32 exec_lo, s18
  5a04: v_med3_i32 v40, v1, 0, 8
  5a0c: s_mov_b32 s18, exec_lo
  5a10: v_lshlrev_b32_e32 v40, 2, v40
  5a14: v_add_nc_u32_e32 v41, v40, v42
  5a18: v_lshlrev_b32_e64 v43, v41, 1
  5a20: v_and_b32_e32 v43, s17, v43
  5a24: v_cmpx_ne_u32_e32 0, v43
  5a28: s_cbranch_execz 19                                   ; -> L_5a78
  5a2c: s_nop 0
  5a30: v_mul_i32_i24_e32 v43, 4, v41
  5a34: v_mul_i32_i24_e32 v41, 4, v41
  5a38: ds_bpermute_b32 v43, v43, v10
  5a40: ds_bpermute_b32 v41, v41, v34
  5a48: s_waitcnt lgkmcnt(1)
  5a4c: v_rcp_f32_e64 v43, |v43|
  5a54: v_fma_f32 v43, -v37, v43, 1.0
  5a5c: v_cmp_lt_f32_e64 vcc_lo, |v43|, v38
  5a64: v_min_f32_e64 v38, |v43|, v38
  5a6c: s_waitcnt lgkmcnt(0)
  5a70: v_cndmask_b32_e32 v35, v35, v41, vcc_lo
  5a74: s_nop 0
L_5a78:
  5a78: s_mov_b32 exec_lo, s18
  5a7c: v_med3_i32 v41, v18, 0, 8
  5a84: s_mov_b32 s18, exec_lo
  5a88: v_lshlrev_b32_e32 v41, 2, v41
  5a8c: v_add_nc_u32_e32 v42, v41, v42
  5a90: v_lshlrev_b32_e64 v43, v42, 1
  5a98: v_and_b32_e32 v43, s17, v43
  5a9c: v_cmpx_ne_u32_e32 0, v43
  5aa0: s_cbranch_execz 19                                   ; -> L_5af0
  5aa4: s_nop 0
  5aa8: v_mul_i32_i24_e32 v43, 4, v42
  5aac: v_mul_i32_i24_e32 v47, 4, v42
  5ab0: ds_bpermute_b32 v43, v43, v10
  5ab8: ds_bpermute_b32 v42, v47, v34
  5ac0: s_waitcnt lgkmcnt(1)
  5ac4: v_rcp_f32_e64 v43, |v43|
  5acc: v_fma_f32 v43, -v37, v43, 1.0
  5ad4: v_cmp_lt_f32_e64 vcc_lo, |v43|, v38
  5adc: v_min_f32_e64 v38, |v43|, v38
  5ae4: s_waitcnt lgkmcnt(0)
  5ae8: v_cndmask_b32_e32 v35, v35, v42, vcc_lo
  5aec: s_nop 0
L_5af0:
  5af0: s_mov_b32 exec_lo, s18
  5af4: v_med3_i32 v42, v0, 0, 4
  5afc: s_mov_b32 s18, exec_lo
  5b00: v_add_nc_u32_e32 v43, v39, v42
  5b04: v_lshlrev_b32_e64 v44, v43, 1
  5b0c: v_and_b32_e32 v44, s17, v44
  5b10: v_cmpx_ne_u32_e32 0, v44
  5b14: s_cbranch_execz 18                                   ; -> L_5b60
  5b18: v_mul_i32_i24_e32 v44, 4, v43
  5b1c: v_mul_i32_i24_e32 v43, 4, v43
  5b20: ds_bpermute_b32 v44, v44, v10
  5b28: ds_bpermute_b32 v45, v43, v34
  5b30: s_waitcnt lgkmcnt(1)
  5b34: v_rcp_f32_e64 v44, |v44|
  5b3c: v_fma_f32 v44, -v37, v44, 1.0
  5b44: v_cmp_lt_f32_e64 vcc_lo, |v44|, v38
  5b4c: v_min_f32_e64 v38, |v44|, v38
  5b54: s_waitcnt lgkmcnt(0)
  5b58: v_cndmask_b32_e32 v35, v35, v45, vcc_lo
  5b5c: s_nop 0
L_5b60:
  5b60: s_mov_b32 exec_lo, s18
  5b64: v_add_nc_u32_e32 v42, v41, v42
  5b68: s_mov_b32 s18, exec_lo
  5b6c: v_lshlrev_b32_e64 v43, v42, 1
  5b74: v_and_b32_e32 v43, s17, v43
  5b78: v_cmpx_ne_u32_e32 0, v43
  5b7c: s_cbranch_execz 18                                   ; -> L_5bc8
  5b80: v_mul_i32_i24_e32 v43, 4, v42
  5b84: v_mul_i32_i24_e32 v47, 4, v42
  5b88: ds_bpermute_b32 v43, v43, v10
  5b90: ds_bpermute_b32 v42, v47, v34
  5b98: s_waitcnt lgkmcnt(1)
  5b9c: v_rcp_f32_e64 v43, |v43|
  5ba4: v_fma_f32 v43, -v37, v43, 1.0
  5bac: v_cmp_lt_f32_e64 vcc_lo, |v43|, v38
  5bb4: v_min_f32_e64 v38, |v43|, v38
  5bbc: s_waitcnt lgkmcnt(0)
  5bc0: v_cndmask_b32_e32 v35, v35, v42, vcc_lo
  5bc4: s_nop 0
L_5bc8:
  5bc8: s_mov_b32 exec_lo, s18
  5bcc: v_med3_i32 v42, v24, 0, 4
  5bd4: s_mov_b32 s18, exec_lo
  5bd8: v_add_nc_u32_e32 v39, v39, v42
  5bdc: v_lshlrev_b32_e64 v43, v39, 1
  5be4: v_and_b32_e32 v43, s17, v43
  5be8: v_cmpx_ne_u32_e32 0, v43
  5bec: s_cbranch_execz 18                                   ; -> L_5c38
  5bf0: v_mul_i32_i24_e32 v43, 4, v39
  5bf4: v_mul_i32_i24_e32 v39, 4, v39
  5bf8: ds_bpermute_b32 v43, v43, v10
  5c00: ds_bpermute_b32 v45, v39, v34
  5c08: s_waitcnt lgkmcnt(1)
  5c0c: v_rcp_f32_e64 v43, |v43|
  5c14: v_fma_f32 v43, -v37, v43, 1.0
  5c1c: v_cmp_lt_f32_e64 vcc_lo, |v43|, v38
  5c24: v_min_f32_e64 v38, |v43|, v38
  5c2c: s_waitcnt lgkmcnt(0)
  5c30: v_cndmask_b32_e32 v35, v35, v45, vcc_lo
  5c34: s_nop 0
L_5c38:
  5c38: s_mov_b32 exec_lo, s18
  5c3c: v_add_nc_u32_e32 v39, v40, v42
  5c40: s_mov_b32 s18, exec_lo
  5c44: v_lshlrev_b32_e64 v40, v39, 1
  5c4c: v_and_b32_e32 v40, s17, v40
  5c50: v_cmpx_ne_u32_e32 0, v40
  5c54: s_cbranch_execz 18                                   ; -> L_5ca0
  5c58: v_mul_i32_i24_e32 v40, 4, v39
  5c5c: v_mul_i32_i24_e32 v39, 4, v39
  5c60: ds_bpermute_b32 v40, v40, v10
  5c68: ds_bpermute_b32 v45, v39, v34
  5c70: s_waitcnt lgkmcnt(1)
  5c74: v_rcp_f32_e64 v40, |v40|
  5c7c: v_fma_f32 v40, -v37, v40, 1.0
  5c84: v_cmp_lt_f32_e64 vcc_lo, |v40|, v38
  5c8c: v_min_f32_e64 v38, |v40|, v38
  5c94: s_waitcnt lgkmcnt(0)
  5c98: v_cndmask_b32_e32 v35, v35, v45, vcc_lo
  5c9c: s_nop 0
L_5ca0:
  5ca0: s_mov_b32 exec_lo, s18
  5ca4: v_add_nc_u32_e32 v39, v41, v42
  5ca8: v_lshlrev_b32_e64 v40, v39, 1
  5cb0: v_and_b32_e32 v40, s17, v40
  5cb4: s_mov_b32 s17, exec_lo
  5cb8: v_cmpx_ne_u32_e32 0, v40
  5cbc: s_cbranch_execz 16                                   ; -> L_5d00
  5cc0: v_mul_i32_i24_e32 v40, 4, v39
  5cc4: v_mul_i32_i24_e32 v39, 4, v39
  5cc8: ds_bpermute_b32 v40, v40, v10
  5cd0: ds_bpermute_b32 v42, v39, v34
  5cd8: s_waitcnt lgkmcnt(1)
  5cdc: v_rcp_f32_e64 v40, |v40|
  5ce4: v_fma_f32 v37, -v37, v40, 1.0
  5cec: v_cmp_lt_f32_e64 vcc_lo, |v37|, v38
  5cf4: s_waitcnt lgkmcnt(0)
  5cf8: v_cndmask_b32_e32 v35, v35, v42, vcc_lo
  5cfc: s_nop 0
L_5d00:
  5d00: s_mov_b32 exec_lo, s17
  5d04: s_and_saveexec_b32 s17, s25
  5d08: s_cbranch_execz 21                                   ; -> L_5d60
  5d0c: s_nop 0
  5d10: s_load_dwordx8 s[28:35], s[26:27], 0x180
  5d18: s_load_dwordx8 s[36:43], s[26:27], 0x1a0
  5d20: v_lshl_or_b32 v37, v34, 4, v35
  5d28: v_lshl_or_b32 v34, v35, 4, v34
  5d30: v_add_nc_u32_e32 v38, v46, v0
  5d34: v_add_nc_u32_e32 v39, s16, v1
  5d38: v_cndmask_b32_e64 v34, v37, v34, s2
  5d40: v_mov_b32_e32 v35, v34
  5d44: v_mov_b32_e32 v36, v34
  5d48: v_mov_b32_e32 v37, v34
  5d4c: s_waitcnt lgkmcnt(0)
  5d50: image_store v[34:37], v[38:39], s[28:35] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  5d58: image_store v[34:37], v[38:39], s[36:43] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_5d60:
  5d60: s_mov_b32 exec_lo, s17
  5d64: s_cmp_eq_u32 s89, s79
  5d68: s_cbranch_scc0 -4657                                 ; -> L_14a8
  5d6c: s_branch 0x8f2                                       ; -> L_8138
L_5d70:
  5d70: s_load_dwordx4 s[28:31], s[4:5], null
  5d78: s_add_i32 s91, s62, 16
  5d7c: s_add_i32 s17, s62, 32
  5d80: v_add_f32_e32 v53, v59, v53
  5d84: v_add_f32_e32 v41, v58, v41
  5d88: v_add_f32_e32 v43, v60, v43
  5d8c: v_add_f32_e32 v51, v53, v51
  5d90: v_add_f32_e32 v41, v41, v50
  5d94: v_add_f32_e32 v43, v43, v52
  5d98: s_waitcnt lgkmcnt(0)
  5d9c: s_buffer_load_dwordx4 s[32:35], s[28:31], s91
  5da4: s_buffer_load_dwordx2 s[18:19], s[28:31], s17
  5dac: s_movk_i32 s17, 92
  5db0: s_add_i32 s17, s62, s17
  5db4: s_waitcnt lgkmcnt(0)
  5db8: v_mul_legacy_f32_e32 v50, s33, v51
  5dbc: v_mul_legacy_f32_e32 v52, s18, v51
  5dc0: v_mul_legacy_f32_e32 v51, v51, v46
  5dc4: s_movk_i32 s18, 0x64
  5dc8: v_fmac_f32_e32 v50, s32, v41
  5dcc: v_fmac_f32_e32 v52, s35, v41
  5dd0: v_fmac_f32_e32 v51, v41, v45
  5dd4: s_add_i32 s18, s62, s18
  5dd8: s_buffer_load_dword s17, s[28:31], s17
  5de0: v_fmac_f32_e32 v50, s34, v43
  5de4: v_fmac_f32_e32 v52, s19, v43
  5de8: v_fmac_f32_e32 v51, v43, v44
  5dec: s_buffer_load_dword s22, s[28:31], s18
  5df4: s_add_i32 s18, s62, 4
  5df8: v_mul_legacy_f32_e32 v41, v50, v50
  5dfc: s_buffer_load_dword s19, s[28:31], s18
  5e04: s_bfe_u32 s18, s50, 0x10006
  5e0c: s_cmp_lg_u32 s18, 0
  5e10: v_fmac_f32_e32 v41, v52, v52
  5e14: s_cselect_b32 s41, exec_lo, 0
  5e18: s_and_b32 vcc_lo, exec_lo, s51
  5e1c: v_fmac_f32_e32 v41, v51, v51
  5e20: v_sqrt_f32_e32 v46, v41
  5e24: v_rsq_f32_e32 v41, v41
  5e28: v_sub_f32_e32 v43, v46, v47
  5e2c: v_mul_legacy_f32_e64 v45, -v50, v41
  5e34: v_mul_legacy_f32_e64 v46, -v52, v41
  5e3c: v_mul_legacy_f32_e64 v47, -v51, v41
  5e44: s_waitcnt lgkmcnt(0)
  5e48: v_fma_f32 v44, s17, v43, -s22
  5e50: s_cbranch_vccz 0x25b                                 ; -> L_67c0
  5e54: s_nop 0
  5e58: v_cmp_lt_f32_e64 s16, |v47|, |v45|
  5e60: v_cmp_lt_f32_e64 s17, |v47|, |v46|
  5e68: v_and_b32_e32 v41, 0x7fffffff, v45
  5e70: v_and_b32_e32 v43, 0x7fffffff, v46
  5e78: v_and_b32_e32 v50, 0x7fffffff, v47
  5e80: s_or_b32 s16, s16, s17
  5e84: s_and_saveexec_b32 s17, s16
  5e88: s_cbranch_execz 27                                   ; -> L_5ef8
  5e8c: s_nop 0
  5e90: v_cmp_lt_f32_e32 vcc_lo, v43, v41
  5e94: v_cmp_lt_f32_e64 s16, v43, v50
  5e9c: s_or_b32 s16, vcc_lo, s16
  5ea0: s_and_saveexec_b32 s16, s16
  5ea4: s_nop 0
  5ea8: v_bfi_b32 v41, 0x7fffffff, 1.0, v45
  5eb4: v_cmp_lg_f32_e32 vcc_lo, 0, v45
  5eb8: v_cndmask_b32_e32 v41, 0, v41, vcc_lo
  5ebc: v_sub_f32_e32 v43, 0, v41
  5ec0: v_mov_b32_e32 v41, 0
  5ec4: s_nop 0
  5ec8: s_andn2_b32 exec_lo, s16, exec_lo
  5ecc: s_nop 0
  5ed0: v_bfi_b32 v41, 0x7fffffff, 1.0, v46
  5edc: v_cmp_lg_f32_e32 vcc_lo, 0, v46
  5ee0: v_mov_b32_e32 v43, 0
  5ee4: v_cndmask_b32_e32 v41, 0, v41, vcc_lo
  5ee8: v_sub_f32_e32 v41, 0, v41
  5eec: s_nop 0
  5ef0: s_mov_b32 exec_lo, s16
  5ef4: s_nop 0
L_5ef8:
  5ef8: s_andn2_b32 exec_lo, s17, exec_lo
  5efc: s_nop 0
  5f00: v_bfi_b32 v41, 0x7fffffff, 1.0, v47
  5f0c: v_cmp_lg_f32_e32 vcc_lo, 0, v47
  5f10: v_mov_b32_e32 v43, 0
  5f14: v_cndmask_b32_e32 v41, 0, v41, vcc_lo
  5f18: v_sub_f32_e32 v41, 0, v41
  5f1c: s_nop 0
  5f20: s_mov_b32 exec_lo, s17
  5f24: v_mul_legacy_f32_e32 v50, v43, v46
  5f28: v_mul_legacy_f32_e32 v43, v43, v45
  5f2c: s_lshl_b32 s16, s19, 5
  5f30: v_cndmask_b32_e64 v52, 0, 1, s41
  5f38: s_load_dwordx8 s[28:35], s[6:7], s16
  5f40: s_mov_b32 s41, 0xc00000
  5f48: v_fma_f32 v43, v41, v47, -v43
  5f50: v_mul_legacy_f32_e32 v41, v46, v41
  5f54: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  5f5c: s_mov_b32 s43, 0
  5f60: v_mul_legacy_f32_e32 v51, v43, v43
  5f64: v_fmac_f32_e32 v51, v50, v50
  5f68: v_fmac_f32_e32 v51, v41, v41
  5f6c: v_rsq_f32_e32 v51, v51
  5f70: v_mul_legacy_f32_e32 v43, v43, v51
  5f74: v_mul_legacy_f32_e32 v50, v51, v50
  5f78: v_mul_legacy_f32_e64 v51, v51, -v41
  5f80: v_mul_legacy_f32_e32 v41, v43, v45
  5f84: v_fma_f32 v53, v50, v46, -v41
  5f8c: v_mul_legacy_f32_e32 v41, v50, v47
  5f90: v_fma_f32 v54, v51, v45, -v41
  5f98: v_mul_legacy_f32_e32 v41, v51, v46
  5f9c: v_fma_f32 v55, v43, v47, -v41
  5fa4: v_mul_legacy_f32_e64 v41, 0x3fcccccd, |s40|          ; 0x3fcccccd=1.6f
  5fb0: s_movk_i32 s40, 0x3092
  5fb4: v_mul_legacy_f32_e32 v48, v41, v48
  5fb8: v_mul_legacy_f32_e32 v49, v41, v49
  5fbc: v_mul_legacy_f32_e32 v41, v48, v48
  5fc0: v_fma_f32 v57, v49, v54, v46
  5fc8: v_fma_f32 v58, v49, v53, v47
  5fd0: v_fmac_f32_e64 v46, -v49, v54
  5fd8: v_fmac_f32_e64 v47, -v49, v53
  5fe0: v_fmac_f32_e32 v41, v49, v49
  5fe4: v_fmac_f32_e32 v57, v48, v43
  5fe8: v_fmac_f32_e32 v58, v48, v51
  5fec: v_fmac_f32_e64 v46, -v48, v43
  5ff4: v_fmac_f32_e64 v47, -v48, v51
  5ffc: v_sqrt_f32_e32 v41, v41
  6000: v_mul_legacy_f32_e32 v41, v41, v56
  6004: v_fma_f32 v56, v49, v55, v45
  600c: v_fmac_f32_e64 v45, -v49, v55
  6014: v_fmac_f32_e32 v44, 0.5, v41
  6018: v_fmac_f32_e32 v56, v48, v50
  601c: v_fmac_f32_e64 v45, -v48, v50
  6024: v_cubeid_f32 v41, v56, v57, v58
  602c: v_cubeid_f32 v43, v45, v46, v47
  6034: v_cubema_f32 v59, v56, v57, v58
  603c: v_cubema_f32 v48, v45, v46, v47
  6044: v_cubetc_f32 v60, v56, v57, v58
  604c: v_cvt_u32_f32_e32 v41, v41
  6050: v_cvt_u32_f32_e32 v43, v43
  6054: v_cubesc_f32 v56, v56, v57, v58
  605c: v_rcp_f32_e64 v57, |v59|
  6064: v_cubetc_f32 v49, v45, v46, v47
  606c: v_cubesc_f32 v45, v45, v46, v47
  6074: v_lshrrev_b32_e32 v41, v52, v41
  6078: v_lshrrev_b32_e32 v43, v52, v43
  607c: v_rcp_f32_e64 v46, |v48|
  6084: v_cvt_f32_u32_e32 v41, v41
  6088: v_cvt_f32_u32_e32 v47, v43
  608c: v_fma_f32 v56, v57, v56, 0.5
  6094: v_fma_f32 v57, v57, v60, 0.5
  609c: v_fma_f32 v45, v46, v45, 0.5
  60a4: v_fma_f32 v46, v46, v49, 0.5
  60ac: s_waitcnt lgkmcnt(0)
  60b0: image_sample_c_lz v41, [v44,v56,v57,v41], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  60bc: image_sample_c_lz v43, [v44,v45,v46,v47], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  60c8: s_branch 0x819                                       ; -> L_8130
  60cc: s_nop 0
L_60d0:
  60d0: v_mul_legacy_f32_e32 v43, 0.5, v48
  60d4: v_mul_legacy_f32_e32 v41, s45, v41
  60d8: v_mul_legacy_f32_e32 v45, s45, v49
  60dc: v_mul_legacy_f32_e32 v53, 0.5, v49
  60e0: v_mul_legacy_f32_e32 v58, 0x3e800000, v48            ; 0x3e800000=0.25f
  60e8: v_mul_legacy_f32_e32 v54, s45, v43
  60ec: v_mul_legacy_f32_e32 v59, v41, v48
  60f0: v_mul_legacy_f32_e32 v45, v45, v45
  60f4: v_mul_legacy_f32_e32 v60, v53, v41
  60f8: v_mul_legacy_f32_e32 v61, 0x3e800000, v49            ; 0x3e800000=0.25f
  6100: v_mul_legacy_f32_e32 v54, v54, v54
  6104: v_mul_legacy_f32_e32 v62, s45, v58
  6108: v_fmac_f32_e32 v45, v59, v59
  610c: s_load_dwordx8 s[28:35], s[6:7], s18
  6114: v_mul_legacy_f32_e32 v59, v61, v41
  6118: v_fmac_f32_e32 v54, v60, v60
  611c: v_mul_legacy_f32_e32 v60, v62, v62
  6120: v_sqrt_f32_e32 v45, v45
  6124: v_fma_f32 v62, s45, -v43, v46
  612c: v_fma_f32 v63, v53, v41, v47
  6134: v_fma_f32 v52, s45, v49, v46
  613c: v_fmac_f32_e32 v60, v59, v59
  6140: v_sqrt_f32_e32 v54, v54
  6144: v_fma_f32 v59, v41, v48, v47
  614c: v_fma_f32 v64, v49, -s45, v46
  6154: v_fma_f32 v65, v48, -v41, v47
  615c: v_fma_f32 v43, s45, v43, v46
  6164: v_sqrt_f32_e32 v60, v60
  6168: v_fma_f32 v45, v45, v56, v44
  6170: v_fma_f32 v53, v41, -v53, v47
  6178: s_movk_i32 s40, 0x3092
  617c: s_mov_b32 s41, 0xc00000
  6184: v_fma_f32 v54, v54, v56, v44
  618c: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6194: s_mov_b32 s43, 0
  6198: s_movk_i32 s17, 76
  619c: s_waitcnt lgkmcnt(0)
  61a0: image_sample_c_lz v52, [v45,v52,v59], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  61ac: image_sample_c_lz v59, [v54,v62,v63], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  61b8: v_fma_f32 v63, v41, -v61, v47
  61c0: image_sample_c_lz v45, [v45,v64,v65], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  61cc: image_sample_c_lz v43, [v54,v43,v53], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  61d8: v_fma_f32 v62, s45, v58, v46
  61e0: v_fma_f32 v56, v60, v56, v44
  61e8: v_fma_f32 v53, s45, -v58, v46
  61f0: v_fma_f32 v41, v61, v41, v47
  61f8: s_add_i32 s49, s62, s17
  61fc: image_sample_c_lz v54, [v56,v62,v63], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6208: image_sample_c_lz v41, [v56,v53,v41], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6214: v_nop
  6218: s_load_dwordx4 s[28:31], s[4:5], null
  6220: s_waitcnt lgkmcnt(0)
  6224: s_buffer_load_dword s41, s[28:31], s49
  622c: s_waitcnt lgkmcnt(0)
  6230: v_cmp_lt_f32_e64 s17, s41, s45
  6238: v_cmp_le_f32_e64 s19, s41, 0
  6240: s_or_b32 s17, s17, s19
  6244: s_or_b32 s16, s16, s17
  6248: s_xor_b32 s16, s16, -1
  624c: s_waitcnt vmcnt(4)
  6250: v_add_f32_e32 v52, v59, v52
  6254: s_waitcnt vmcnt(2)
  6258: v_add_f32_e32 v43, v43, v45
  625c: s_waitcnt vmcnt(1)
  6260: v_add_f32_e32 v45, v52, v54
  6264: s_waitcnt vmcnt(0)
  6268: v_add_f32_e32 v43, v43, v41
  626c: v_mul_legacy_f32_e32 v41, 0x3eaaaaab, v45            ; 0x3eaaaaab=0.3333333f
  6274: v_mul_legacy_f32_e32 v43, 0x3eaaaaab, v43            ; 0x3eaaaaab=0.3333333f
  627c: s_and_saveexec_b32 s40, s16
  6280: s_cbranch_execz 0x7a9                                ; -> L_8128
  6284: s_nop 0
  6288: v_rcp_f32_e32 v52, v50
  628c: v_mul_legacy_f32_e32 v43, v50, v49
  6290: v_mul_legacy_f32_e32 v53, v50, v48
  6294: s_load_dwordx8 s[28:35], s[6:7], s18
  629c: v_mov_b32_e32 v54, v46
  62a0: v_rcp_f32_e32 v51, v51
  62a4: v_mul_legacy_f32_e32 v58, s41, v43
  62a8: v_mov_b32_e32 v56, v47
  62ac: v_mov_b32_e32 v60, v46
  62b0: v_mov_b32_e32 v61, v47
  62b4: v_mul_legacy_f32_e32 v59, v52, v53
  62b8: v_mul_legacy_f32_e32 v53, s41, v53
  62bc: v_mul_legacy_f32_e32 v43, v52, v43
  62c0: v_mov_b32_e32 v62, v46
  62c4: v_mov_b32_e32 v63, v47
  62c8: v_mul_legacy_f32_e32 v58, v58, v51
  62cc: v_mul_legacy_f32_e32 v59, s41, v59
  62d0: v_mul_legacy_f32_e32 v53, v53, v51
  62d4: v_mul_legacy_f32_e32 v43, s41, v43
  62d8: s_movk_i32 s16, 0x92
  62dc: v_fmac_f32_e32 v56, 0x3d100000, v58                  ; 0x3d100000=0.03515625f
  62e4: v_fmac_f32_e32 v61, 0xbdc80000, v58                  ; 0xbdc80000=-0.09765625f
  62ec: v_sub_f32_e32 v58, v48, v49
  62f0: v_fmac_f32_e32 v54, 0x3d100000, v59                  ; 0x3d100000=0.03515625f
  62f8: v_fmac_f32_e32 v60, 0xbdc80000, v59                  ; 0xbdc80000=-0.09765625f
  6300: v_add_f32_e32 v59, v48, v49
  6304: v_fmac_f32_e32 v62, 0xbe440000, v43                  ; 0xbe440000=-0.1914062f
  630c: v_fmac_f32_e32 v63, 0x3e440000, v53                  ; 0x3e440000=0.1914062f
  6314: v_mul_legacy_f32_e32 v58, v50, v58
  6318: s_mov_b32 s17, 0xc00000
  6320: v_mul_legacy_f32_e32 v64, 0x3eab1811, v59            ; 0x3eab1811=0.334168f
  6328: s_brev_b32 s18, 40
  632c: s_mov_b32 s19, 0
  6330: v_sub_f32_e32 v48, v49, v48
  6334: s_waitcnt lgkmcnt(0)
  6338: image_sample_lz v54, [v54,v56], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6344: v_mul_legacy_f32_e32 v49, v64, v50
  6348: image_sample_lz v56, [v60,v61], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6354: image_sample_lz v60, [v62,v63], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6360: v_mov_b32_e32 v61, v46
  6364: v_mov_b32_e32 v62, v47
  6368: v_mul_legacy_f32_e32 v63, v52, v58
  636c: v_mul_legacy_f32_e32 v49, s41, v49
  6370: v_mul_legacy_f32_e32 v48, v50, v48
  6374: v_fmac_f32_e32 v61, 0x3ea20000, v43                  ; 0x3ea20000=0.3164062f
  637c: v_fmac_f32_e32 v62, 0xbea20000, v53                  ; 0xbea20000=-0.3164062f
  6384: v_mul_legacy_f32_e32 v43, s41, v63
  6388: v_mov_b32_e32 v53, v46
  638c: v_mul_legacy_f32_e32 v63, 0x3eeef74c, v59            ; 0x3eeef74c=0.4667305f
  6394: v_fma_f32 v49, v49, v51, v47
  639c: image_sample_lz v61, [v61,v62], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  63a8: v_mul_legacy_f32_e32 v62, v52, v48
  63ac: v_fmac_f32_e32 v53, 0x3eab1811, v43                  ; 0x3eab1811=0.334168f
  63b4: v_mul_legacy_f32_e32 v43, v63, v50
  63b8: v_mul_legacy_f32_e32 v63, 0x3f1f1333, v59            ; 0x3f1f1333=0.6213867f
  63c0: v_mov_b32_e32 v64, v46
  63c4: v_mul_legacy_f32_e32 v62, s41, v62
  63c8: image_sample_lz v49, [v53,v49], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  63d4: v_mul_legacy_f32_e32 v43, s41, v43
  63d8: v_mul_legacy_f32_e32 v53, s41, v58
  63dc: v_mul_legacy_f32_e32 v63, v63, v50
  63e0: v_mul_legacy_f32_e32 v59, 0x3f4c52b0, v59            ; 0x3f4c52b0=0.7981367f
  63e8: v_mul_legacy_f32_e32 v48, s41, v48
  63ec: v_fmac_f32_e32 v64, 0x3eeef74c, v62                  ; 0x3eeef74c=0.4667305f
  63f4: v_fma_f32 v43, v51, -v43, v47
  63fc: v_mul_legacy_f32_e32 v58, v63, v52
  6400: v_mul_legacy_f32_e32 v50, v59, v50
  6404: v_mul_legacy_f32_e32 v53, v51, v53
  6408: v_mov_b32_e32 v62, v47
  640c: v_mul_legacy_f32_e32 v48, v51, v48
  6410: image_sample_lz v43, [v64,v43], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  641c: v_fma_f32 v58, s41, -v58, v46
  6424: v_mul_legacy_f32_e32 v50, v50, v52
  6428: v_fmac_f32_e32 v62, 0x3f1f1333, v53                  ; 0x3f1f1333=0.6213867f
  6430: v_fmac_f32_e32 v47, 0x3f4c52b0, v48                  ; 0x3f4c52b0=0.7981367f
  6438: v_mov_b32_e32 v48, v44
  643c: v_mov_b32_e32 v53, v44
  6440: v_fmac_f32_e32 v46, s41, v50
  6444: image_sample_lz v51, [v58,v62], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6450: v_mov_b32_e32 v50, v44
  6454: v_mov_b32_e32 v59, v44
  6458: image_sample_lz v46, [v46,v47], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6464: v_fma_f32 v47, |s59|, v57, s20
  646c: v_mov_b32_e32 v57, v44
  6470: v_min_f32_e32 v47, 0x3ca3d70a, v47                   ; 0x3ca3d70a=0.02f
  6478: v_mul_legacy_f32_e32 v47, v47, v55
  647c: v_mov_b32_e32 v55, v44
  6480: v_fmac_f32_e64 v47, s41, s20
  6488: v_fmac_f32_e32 v48, 0xbd100000, v47                  ; 0xbd100000=-0.03515625f
  6490: v_fmac_f32_e32 v50, 0xbdc80000, v47                  ; 0xbdc80000=-0.09765625f
  6498: v_fmac_f32_e32 v53, 0xbe440000, v47                  ; 0xbe440000=-0.1914062f
  64a0: v_fmac_f32_e32 v55, 0xbea20000, v47                  ; 0xbea20000=-0.3164062f
  64a8: v_fmac_f32_e32 v57, 0xbf290000, v47                  ; 0xbf290000=-0.6601562f
  64b0: v_fmac_f32_e32 v59, 0xbf610000, v47                  ; 0xbf610000=-0.8789062f
  64b8: s_waitcnt vmcnt(7)
  64bc: v_cmp_gt_f32_e64 s19, v48, v54
  64c4: v_mov_b32_e32 v48, v44
  64c8: s_waitcnt vmcnt(6)
  64cc: v_cmp_gt_f32_e64 s18, v50, v56
  64d4: s_waitcnt vmcnt(5)
  64d8: v_cmp_gt_f32_e32 vcc_lo, v53, v60
  64dc: v_cndmask_b32_e64 v50, 0, 0x3f770000, s19            ; 0x3f770000=0.9648438f
  64e8: v_fmac_f32_e32 v48, 0xbef20000, v47                  ; 0xbef20000=-0.4726562f
  64f0: v_cndmask_b32_e64 v53, 0, 0x3f670000, s18            ; 0x3f670000=0.9023438f
  64fc: v_add_f32_e32 v58, v53, v50
  6500: v_mul_legacy_f32_e32 v50, v50, v54
  6504: s_waitcnt vmcnt(4)
  6508: v_cmp_gt_f32_e64 s16, v55, v61
  6510: v_cndmask_b32_e64 v55, 0, 0x3f4f0000, vcc_lo         ; 0x3f4f0000=0.8085938f
  651c: v_fmac_f32_e32 v50, v53, v56
  6520: v_add_f32_e32 v58, v58, v55
  6524: s_waitcnt vmcnt(3)
  6528: v_cmp_gt_f32_e64 s17, v48, v49
  6530: v_cndmask_b32_e64 v48, 0, 0x3f2f0000, s16            ; 0x3f2f0000=0.6835938f
  653c: v_fmac_f32_e32 v50, v55, v60
  6540: v_cndmask_b32_e64 v55, 2, 0, s18
  6548: v_add_f32_e32 v54, v58, v48
  654c: v_mov_b32_e32 v58, v44
  6550: v_fmac_f32_e32 v50, v48, v61
  6554: v_fmac_f32_e32 v58, 0xbf908000, v47                  ; 0xbf908000=-1.128906f
  655c: s_waitcnt vmcnt(2)
  6560: v_cmp_gt_f32_e64 s20, v57, v43
  6568: v_cndmask_b32_e64 v57, 0, 0x3f070000, s17            ; 0x3f070000=0.5273438f
  6574: v_add_f32_e32 v53, v54, v57
  6578: v_fmac_f32_e32 v50, v57, v49
  657c: s_waitcnt vmcnt(1)
  6580: v_cmp_gt_f32_e64 s21, v59, v51
  6588: v_cndmask_b32_e64 v59, 0, 0x3eae0000, s20            ; 0x3eae0000=0.3398438f
  6594: v_cndmask_b32_e64 v54, 0, 1, s19
  659c: v_cndmask_b32_e64 v49, 8, 0, s16
  65a4: s_waitcnt vmcnt(0)
  65a8: v_cmp_gt_f32_e64 s22, v58, v46
  65b0: v_cndmask_b32_e64 v47, 0, 0x3df80000, s21            ; 0x3df80000=0.1210938f
  65bc: v_add_f32_e32 v53, v53, v59
  65c0: v_fmac_f32_e32 v50, v59, v43
  65c4: v_or_b32_e32 v54, v55, v54
  65c8: v_cndmask_b32_e64 v55, 4, 0, vcc_lo
  65d0: v_add_f32_e32 v48, v53, v47
  65d4: v_cndmask_b32_e64 v53, 0, 0xbe040000, s22            ; 0xbe040000=-0.1289062f
  65e0: v_fmac_f32_e32 v50, v47, v51
  65e4: v_or3_b32 v49, v54, v55, v49
  65ec: v_cndmask_b32_e64 v54, 16, 0, s17
  65f4: v_cndmask_b32_e64 v55, 32, 0, s20
  65fc: v_add_f32_e32 v48, v48, v53
  6600: v_fmac_f32_e32 v50, v53, v46
  6604: v_cndmask_b32_e64 v46, 64, 0, s21
  660c: v_cndmask_b32_e64 v51, 0x80, 0, s22
  6618: v_or3_b32 v47, v49, v54, v55
  6620: v_max_f32_e32 v43, 0x3727c5ac, v48                   ; 0x3727c5ac=1e-05f
  6628: v_cmp_lg_f32_e64 s21, 0, v48
  6630: v_add_f32_e32 v48, v52, v52
  6634: v_or_b32_e32 v46, v47, v46
  6638: v_rcp_f32_e32 v43, v43
  663c: v_mul_legacy_f32_e32 v49, v50, v43
  6640: v_fmac_f32_e64 v44, -v50, v43
  6648: v_or_b32_e32 v43, v46, v51
  664c: v_max_f32_e32 v49, 0x38d1b717, v49                   ; 0x38d1b717=0.0001f
  6654: v_mul_legacy_f32_e32 v44, s41, v44
  6658: v_cmp_eq_u32_e64 s20, 1, v43
  6660: v_rcp_f32_e32 v49, v49
  6664: v_cndmask_b32_e64 v44, 0, v44, s21
  666c: s_and_b32 s21, s25, exec_lo
  6670: s_and_b32 s20, s20, s21
  6674: s_xor_b32 s20, s20, s21
  6678: s_bcnt1_i32_b32 s20, s20
  667c: s_cselect_b32 s20, 0, 1
  6680: v_mul_legacy_f32_e32 v44, v44, v49
  6684: v_cmp_ne_u32_e64 s21, s20, 0
  668c: v_cmp_le_f32_e64 s20, v44, v48
  6694: v_mov_b32_e32 v48, 0
  6698: s_or_b32 s20, s21, s20
  669c: s_xor_b32 s21, s20, -1
  66a0: s_and_saveexec_b32 s21, s21
  66a4: s_cbranch_execz 0x69a                                ; -> L_8110
  66a8: v_rcp_f32_e32 v48, s41
  66ac: v_lshrrev_b32_e32 v46, 6, v46
  66b0: v_lshrrev_b32_e32 v43, 7, v43
  66b4: v_and_b32_e32 v46, 1, v46
  66b8: v_mul_legacy_f32_e64 v44, v44, v48 clamp
  66c0: v_max_f32_e32 v44, 0x3d000000, v44                   ; 0x3d000000=0.03125f
  66c8: v_mul_legacy_f32_e32 v44, v44, v44
  66cc: v_min_f32_e32 v48, 0x3aa20000, v44                   ; 0x3aa20000=0.001235962f
  66d4: v_min_f32_e32 v49, 0x3c1c4000, v44                   ; 0x3c1c4000=0.009536743f
  66dc: v_min_f32_e32 v50, 0x3d161000, v44                   ; 0x3d161000=0.03663635f
  66e4: v_min_f32_e32 v51, 0x3dcd0800, v44                   ; 0x3dcd0800=0.1001129f
  66ec: v_add_f32_e64 v48, 0xba800000, v48 clamp             ; 0xba800000=-0.0009765625f
  66f8: v_add_f32_e64 v49, 0xbaa20000, v49 clamp             ; 0xbaa20000=-0.001235962f
  6704: v_add_f32_e64 v50, 0xbc1c4000, v50 clamp             ; 0xbc1c4000=-0.009536743f
  6710: v_add_f32_e64 v51, 0xbd161000, v51 clamp             ; 0xbd161000=-0.03663635f
  671c: v_cndmask_b32_e64 v48, v48, 0, s19
  6724: v_cndmask_b32_e64 v49, v49, 0, s18
  672c: v_cndmask_b32_e64 v50, v50, 0, vcc_lo
  6734: v_cndmask_b32_e64 v51, v51, 0, s16
  673c: v_fmac_f32_e32 v48, 0x39aaaaab, v45                  ; 0x39aaaaab=0.0003255208f
  6744: v_lshrrev_b32_e32 v45, 5, v47
  6748: v_min_f32_e32 v47, 0x3e64c400, v44                   ; 0x3e64c400=0.2234039f
  6750: v_add_f32_e32 v48, v48, v49
  6754: v_min_f32_e32 v49, 0x3edf2200, v44                   ; 0x3edf2200=0.4358063f
  675c: v_add_f32_e64 v47, 0xbdcd0800, v47 clamp             ; 0xbdcd0800=-0.1001129f
  6768: v_and_b32_e32 v45, 1, v45
  676c: v_add_f32_e32 v48, v48, v50
  6770: v_min_f32_e32 v50, 0x3f45c100, v44                   ; 0x3f45c100=0.7724762f
  6778: v_add_f32_e64 v49, 0xbe64c400, v49 clamp             ; 0xbe64c400=-0.2234039f
  6784: v_cmp_eq_u32_e32 vcc_lo, 1, v45
  6788: v_cndmask_b32_e64 v47, v47, 0, s17
  6790: v_add_f32_e32 v48, v48, v51
  6794: v_add_f32_e64 v50, 0xbedf2200, v50 clamp             ; 0xbedf2200=-0.4358063f
  67a0: v_cndmask_b32_e32 v45, 0, v49, vcc_lo
  67a4: v_cmp_eq_u32_e32 vcc_lo, 1, v46
  67a8: v_add_f32_e32 v47, v48, v47
  67ac: v_min_f32_e32 v48, 0x3fa32080, v44                   ; 0x3fa32080=1.274429f
  67b4: v_cndmask_b32_e32 v46, 0, v50, vcc_lo
  67b8: v_add_f32_e32 v45, v47, v45
  67bc: s_branch 0x64a                                       ; -> L_80e8
L_67c0:
  67c0: s_and_b32 s18, s44, 2
  67c4: s_cmp_eq_u32 s18, 0
  67c8: s_cselect_b32 s17, exec_lo, 0
  67cc: s_cmp_lg_u32 s44, 1
  67d0: s_cselect_b32 s20, exec_lo, 0
  67d4: s_and_b32 s17, s20, s17
  67d8: s_and_b32 vcc_lo, exec_lo, s17
  67dc: s_cbranch_vccnz 24                                   ; -> L_6840
  67e0: s_load_dwordx4 s[28:31], s[4:5], null
  67e8: s_add_i32 s17, s62, 64
  67ec: s_waitcnt lgkmcnt(0)
  67f0: s_buffer_load_dwordx4 s[28:31], s[28:31], s17
  67f8: s_waitcnt lgkmcnt(0)
  67fc: v_mul_legacy_f32_e32 v41, s29, v46
  6800: v_fmac_f32_e32 v41, s28, v45
  6804: v_fmac_f32_e32 v41, s30, v47
  6808: v_fma_f32 v43, -v41, v46, s29
  6810: v_fma_f32 v50, -v41, v45, s28
  6818: v_fma_f32 v41, -v41, v47, s30
  6820: v_mul_legacy_f32_e32 v51, v43, v43
  6824: v_fmac_f32_e32 v51, v50, v50
  6828: v_fmac_f32_e32 v51, v41, v41
  682c: v_rsq_f32_e32 v51, v51
  6830: v_mul_legacy_f32_e32 v52, v50, v51
  6834: v_mul_legacy_f32_e32 v54, v43, v51
  6838: v_mul_legacy_f32_e32 v51, v41, v51
  683c: s_branch 52                                          ; -> L_6910
L_6840:
  6840: v_cmp_lt_f32_e64 s17, |v47|, |v45|
  6848: v_cmp_lt_f32_e64 s20, |v47|, |v46|
  6850: v_and_b32_e32 v41, 0x7fffffff, v45
  6858: v_and_b32_e32 v43, 0x7fffffff, v46
  6860: v_and_b32_e32 v50, 0x7fffffff, v47
  6868: s_or_b32 s17, s17, s20
  686c: s_and_saveexec_b32 s20, s17
  6870: s_cbranch_execz 27                                   ; -> L_68e0
  6874: s_nop 0
  6878: v_cmp_lt_f32_e32 vcc_lo, v43, v41
  687c: v_cmp_lt_f32_e64 s17, v43, v50
  6884: s_or_b32 s17, vcc_lo, s17
  6888: s_and_saveexec_b32 s17, s17
  688c: s_nop 0
  6890: v_bfi_b32 v41, 0x7fffffff, 1.0, v45
  689c: v_cmp_lg_f32_e32 vcc_lo, 0, v45
  68a0: v_mov_b32_e32 v52, 0
  68a4: v_cndmask_b32_e32 v41, 0, v41, vcc_lo
  68a8: v_sub_f32_e32 v51, 0, v41
  68ac: s_nop 0
  68b0: s_andn2_b32 exec_lo, s17, exec_lo
  68b4: s_nop 0
  68b8: v_bfi_b32 v41, 0x7fffffff, 1.0, v46
  68c4: v_cmp_lg_f32_e32 vcc_lo, 0, v46
  68c8: v_mov_b32_e32 v51, 0
  68cc: v_cndmask_b32_e32 v41, 0, v41, vcc_lo
  68d0: v_sub_f32_e32 v52, 0, v41
  68d4: s_nop 0
  68d8: s_mov_b32 exec_lo, s17
  68dc: s_nop 0
L_68e0:
  68e0: s_andn2_b32 exec_lo, s20, exec_lo
  68e4: s_nop 0
  68e8: v_bfi_b32 v41, 0x7fffffff, 1.0, v47
  68f4: v_cmp_lg_f32_e32 vcc_lo, 0, v47
  68f8: v_mov_b32_e32 v51, 0
  68fc: v_cndmask_b32_e32 v41, 0, v41, vcc_lo
  6900: v_sub_f32_e32 v52, 0, v41
  6904: s_nop 0
  6908: s_mov_b32 exec_lo, s20
  690c: v_mov_b32_e32 v54, 0
L_6910:
  6910: v_mul_legacy_f32_e32 v41, v54, v47
  6914: v_mul_legacy_f32_e32 v43, v52, v46
  6918: s_movk_i32 s17, 76
  691c: s_lshl_b32 s47, s19, 5
  6920: s_add_i32 s17, s62, s17
  6924: v_fma_f32 v58, v51, v46, -v41
  692c: v_mul_legacy_f32_e32 v41, v51, v45
  6930: v_fma_f32 v60, v54, v45, -v43
  6938: s_load_dwordx4 s[28:31], s[4:5], null
  6940: s_movk_i32 s40, 0x3092
  6944: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  694c: v_fma_f32 v59, v52, v47, -v41
  6954: s_mov_b32 s43, 0
  6958: v_mov_b32_e32 v75, v46
  695c: v_mov_b32_e32 v76, v47
  6960: v_mul_legacy_f32_e32 v41, v59, v59
  6964: v_fmac_f32_e32 v41, v58, v58
  6968: v_fmac_f32_e32 v41, v60, v60
  696c: s_waitcnt lgkmcnt(0)
  6970: s_buffer_load_dwordx2 s[20:21], s[28:31], s17
  6978: s_load_dwordx8 s[28:35], s[6:7], s47
  6980: v_rsq_f32_e32 v61, v41
  6984: v_add_f32_e64 v41, s45, s45
  698c: v_mul_legacy_f32_e32 v43, v49, v41
  6990: v_mul_legacy_f32_e32 v41, v48, v41
  6994: v_mul_legacy_f32_e32 v62, v43, v54
  6998: v_mul_legacy_f32_e32 v65, v41, v59
  699c: v_mul_legacy_f32_e32 v64, v41, v58
  69a0: v_mul_legacy_f32_e32 v53, v43, v52
  69a4: v_mul_legacy_f32_e32 v41, v41, v60
  69a8: v_mul_legacy_f32_e32 v63, v43, v51
  69ac: v_fma_f32 v69, v65, v61, v62
  69b4: v_mul_legacy_f32_e32 v66, v65, v61
  69b8: v_fma_f32 v68, v64, v61, v53
  69c0: v_mul_legacy_f32_e32 v50, v64, v61
  69c4: v_fma_f32 v70, v41, v61, v63
  69cc: v_add_f32_e32 v72, v69, v46
  69d0: v_mul_legacy_f32_e32 v69, v69, v69
  69d4: v_add_f32_e32 v71, v68, v45
  69d8: v_mul_legacy_f32_e32 v67, v41, v61
  69dc: v_add_f32_e32 v73, v70, v47
  69e0: v_fma_f32 v66, v43, v54, -v66
  69e8: v_fmac_f32_e32 v69, v68, v68
  69ec: v_cubetc_f32 v74, v71, v72, v73
  69f4: v_fmac_f32_e32 v69, v70, v70
  69f8: v_cndmask_b32_e64 v70, 0, 1, s41
  6a00: s_mov_b32 s41, 0xc00000
  6a08: v_sqrt_f32_e32 v68, v69
  6a0c: v_cubeid_f32 v69, v71, v72, v73
  6a14: v_readfirstlane_b32 s51, v70
  6a18: v_cubema_f32 v70, v71, v72, v73
  6a20: v_cubesc_f32 v71, v71, v72, v73
  6a28: v_fma_f32 v72, 0.5, v66, v46
  6a30: v_cvt_u32_f32_e32 v69, v69
  6a34: v_rcp_f32_e64 v70, |v70|
  6a3c: v_fma_f32 v68, v68, v56, v44
  6a44: v_lshrrev_b32_e32 v69, s51, v69
  6a48: v_cvt_f32_u32_e32 v69, v69
  6a4c: v_fma_f32 v71, v70, v71, 0.5
  6a54: v_fma_f32 v70, v70, v74, 0.5
  6a5c: s_waitcnt lgkmcnt(0)
  6a60: image_sample_c_lz v68, [v68,v71,v70,v69], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  6a6c: v_fma_f32 v69, v43, v52, -v50
  6a74: v_fma_f32 v43, v43, v51, -v67
  6a7c: v_mul_legacy_f32_e32 v67, 0.5, v66
  6a80: v_mul_legacy_f32_e32 v50, 0.5, v69
  6a84: v_mul_legacy_f32_e32 v70, 0.5, v43
  6a88: v_mul_legacy_f32_e32 v67, v67, v67
  6a8c: v_fma_f32 v71, 0.5, v69, v45
  6a94: v_fma_f32 v73, 0.5, v43, v47
  6a9c: v_fmac_f32_e32 v67, v50, v50
  6aa0: v_cubetc_f32 v74, v71, v72, v73
  6aa8: v_fmac_f32_e32 v67, v70, v70
  6aac: v_cubema_f32 v70, v71, v72, v73
  6ab4: v_sqrt_f32_e32 v50, v67
  6ab8: v_cubeid_f32 v67, v71, v72, v73
  6ac0: v_cubesc_f32 v71, v71, v72, v73
  6ac8: v_rcp_f32_e64 v70, |v70|
  6ad0: v_cvt_u32_f32_e32 v67, v67
  6ad4: v_fma_f32 v50, v50, v56, v44
  6adc: v_lshrrev_b32_e32 v67, s51, v67
  6ae0: v_fma_f32 v71, v70, v71, 0.5
  6ae8: v_fma_f32 v70, v70, v74, 0.5
  6af0: v_cvt_f32_u32_e32 v67, v67
  6af4: v_mov_b32_e32 v74, v45
  6af8: image_sample_c_lz v50, [v50,v71,v70,v67], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  6b04: v_fma_f32 v67, v64, v61, -v53
  6b0c: v_fma_f32 v70, v41, v61, -v63
  6b14: v_fma_f32 v53, -v64, v61, -v53
  6b1c: v_fma_f32 v41, -v41, v61, -v63
  6b24: v_mul_legacy_f32_e32 v71, 0x3e800000, v67            ; 0x3e800000=0.25f
  6b2c: v_mul_legacy_f32_e32 v73, 0x3e800000, v70            ; 0x3e800000=0.25f
  6b34: v_fmac_f32_e32 v74, 0x3e800000, v67                  ; 0x3e800000=0.25f
  6b3c: v_fmac_f32_e32 v76, 0x3e800000, v70                  ; 0x3e800000=0.25f
  6b44: v_add_f32_e32 v63, v53, v45
  6b48: s_waitcnt vmcnt(0)
  6b4c: v_add_f32_e32 v50, v50, v68
  6b50: v_fma_f32 v68, v65, v61, -v62
  6b58: v_fma_f32 v62, -v65, v61, -v62
  6b60: v_add_f32_e32 v65, v41, v47
  6b64: v_mul_legacy_f32_e32 v72, 0x3e800000, v68            ; 0x3e800000=0.25f
  6b6c: v_fmac_f32_e32 v75, 0x3e800000, v68                  ; 0x3e800000=0.25f
  6b74: v_add_f32_e32 v64, v62, v46
  6b78: v_mul_legacy_f32_e32 v62, v62, v62
  6b7c: v_mul_legacy_f32_e32 v72, v72, v72
  6b80: v_cubetc_f32 v77, v74, v75, v76
  6b88: v_fmac_f32_e32 v62, v53, v53
  6b8c: v_cubeid_f32 v53, v63, v64, v65
  6b94: v_fmac_f32_e32 v72, v71, v71
  6b98: v_fmac_f32_e32 v62, v41, v41
  6b9c: v_cvt_u32_f32_e32 v53, v53
  6ba0: v_fmac_f32_e32 v72, v73, v73
  6ba4: v_cubema_f32 v73, v74, v75, v76
  6bac: v_sqrt_f32_e32 v41, v62
  6bb0: v_cubema_f32 v62, v63, v64, v65
  6bb8: v_lshrrev_b32_e32 v53, s51, v53
  6bbc: v_sqrt_f32_e32 v71, v72
  6bc0: v_cubeid_f32 v72, v74, v75, v76
  6bc8: v_cubesc_f32 v74, v74, v75, v76
  6bd0: v_cvt_f32_u32_e32 v53, v53
  6bd4: v_rcp_f32_e64 v73, |v73|
  6bdc: v_cvt_u32_f32_e32 v72, v72
  6be0: v_fma_f32 v41, v41, v56, v44
  6be8: v_fma_f32 v71, v71, v56, v44
  6bf0: v_lshrrev_b32_e32 v72, s51, v72
  6bf4: v_rcp_f32_e64 v62, |v62|
  6bfc: v_fma_f32 v74, v73, v74, 0.5
  6c04: v_fma_f32 v73, v73, v77, 0.5
  6c0c: v_cvt_f32_u32_e32 v72, v72
  6c10: image_sample_c_lz v71, [v71,v74,v73,v72], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  6c1c: s_waitcnt vmcnt(0)
  6c20: v_add_f32_e32 v50, v50, v71
  6c24: v_cubetc_f32 v71, v63, v64, v65
  6c2c: v_cubesc_f32 v63, v63, v64, v65
  6c34: v_fma_f32 v64, 0.5, v67, v45
  6c3c: v_fma_f32 v65, 0.5, v68, v46
  6c44: v_fma_f32 v63, v62, v63, 0.5
  6c4c: v_fma_f32 v62, v62, v71, 0.5
  6c54: image_sample_c_lz v41, [v41,v63,v62,v53], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  6c60: v_mul_legacy_f32_e32 v62, 0.5, v68
  6c64: v_mul_legacy_f32_e32 v53, 0.5, v67
  6c68: v_mul_legacy_f32_e32 v63, 0.5, v70
  6c6c: v_fma_f32 v67, 0.5, v70, v47
  6c74: v_mul_legacy_f32_e32 v62, v62, v62
  6c78: v_cubetc_f32 v68, v64, v65, v67
  6c80: v_fmac_f32_e32 v62, v53, v53
  6c84: v_fmac_f32_e32 v62, v63, v63
  6c88: v_cubema_f32 v63, v64, v65, v67
  6c90: v_sqrt_f32_e32 v53, v62
  6c94: v_cubeid_f32 v62, v64, v65, v67
  6c9c: v_cubesc_f32 v64, v64, v65, v67
  6ca4: v_mov_b32_e32 v65, v46
  6ca8: v_rcp_f32_e64 v63, |v63|
  6cb0: v_cvt_u32_f32_e32 v62, v62
  6cb4: v_fmac_f32_e32 v65, 0x3e800000, v66                  ; 0x3e800000=0.25f
  6cbc: v_fma_f32 v53, v53, v56, v44
  6cc4: v_lshrrev_b32_e32 v62, s51, v62
  6cc8: v_fma_f32 v64, v63, v64, 0.5
  6cd0: v_fma_f32 v63, v63, v68, 0.5
  6cd8: v_cvt_f32_u32_e32 v62, v62
  6cdc: image_sample_c_lz v53, [v53,v64,v63,v62], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  6ce8: v_mul_legacy_f32_e32 v62, 0x3e800000, v66            ; 0x3e800000=0.25f
  6cf0: v_mov_b32_e32 v66, v47
  6cf4: v_mov_b32_e32 v64, v45
  6cf8: v_mul_legacy_f32_e32 v63, 0x3e800000, v43            ; 0x3e800000=0.25f
  6d00: v_fmac_f32_e32 v66, 0x3e800000, v43                  ; 0x3e800000=0.25f
  6d08: v_mul_legacy_f32_e32 v43, v62, v62
  6d0c: v_fmac_f32_e32 v64, 0x3e800000, v69                  ; 0x3e800000=0.25f
  6d14: v_cubema_f32 v62, v64, v65, v66
  6d1c: v_rcp_f32_e64 v62, |v62|
  6d24: s_waitcnt vmcnt(0)
  6d28: v_add_f32_e32 v41, v53, v41
  6d2c: v_mul_legacy_f32_e32 v53, 0x3e800000, v69            ; 0x3e800000=0.25f
  6d34: v_fmac_f32_e32 v43, v53, v53
  6d38: v_cubeid_f32 v53, v64, v65, v66
  6d40: v_fmac_f32_e32 v43, v63, v63
  6d44: v_cvt_u32_f32_e32 v53, v53
  6d48: v_cubetc_f32 v63, v64, v65, v66
  6d50: v_cubesc_f32 v64, v64, v65, v66
  6d58: v_sqrt_f32_e32 v43, v43
  6d5c: v_lshrrev_b32_e32 v53, s51, v53
  6d60: v_fma_f32 v64, v62, v64, 0.5
  6d68: v_fma_f32 v62, v62, v63, 0.5
  6d70: v_cvt_f32_u32_e32 v53, v53
  6d74: v_fma_f32 v43, v43, v56, v44
  6d7c: image_sample_c_lz v43, [v43,v64,v62,v53], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  6d88: v_max_f32_e64 v53, s20, s21
  6d90: v_cmp_gt_f32_e32 vcc_lo, s45, v53
  6d94: v_cmp_ge_f32_e64 s17, 0, v53
  6d9c: s_or_b32 s17, vcc_lo, s17
  6da0: s_or_b32 s16, s16, s17
  6da4: s_xor_b32 s16, s16, -1
  6da8: s_waitcnt vmcnt(0)
  6dac: v_add_f32_e32 v41, v41, v43
  6db0: v_mul_legacy_f32_e32 v43, 0x3eaaaaab, v41            ; 0x3eaaaaab=0.3333333f
  6db8: v_mul_legacy_f32_e32 v41, 0x3eaaaaab, v50            ; 0x3eaaaaab=0.3333333f
  6dc0: s_and_saveexec_b32 s40, s16
  6dc4: s_cbranch_execz 0x4d8                                ; -> L_8128
  6dc8: v_fma_f32 v43, |s59|, v57, s22
  6dd0: s_cmp_eq_u32 s18, 0
  6dd4: s_cselect_b32 s21, s20, s21
  6dd8: s_bfe_u32 s16, s50, 0x10004
  6de0: v_min_f32_e32 v43, 0x3ca3d70a, v43                   ; 0x3ca3d70a=0.02f
  6de8: s_cmp_eq_u32 s16, 0
  6dec: v_mul_legacy_f32_e32 v43, v43, v55
  6df0: s_cbranch_scc1 0x7b                                  ; -> L_6fe0
  6df4: s_nop 0
  6df8: v_mul_legacy_f32_e32 v55, v54, v49
  6dfc: v_mul_legacy_f32_e32 v57, v59, v48
  6e00: v_mul_legacy_f32_e32 v62, v52, v49
  6e04: v_mul_legacy_f32_e32 v63, v58, v48
  6e08: v_max_f32_e64 v64, s21, s20
  6e10: v_mul_legacy_f32_e32 v65, v60, v48
  6e14: v_fmac_f32_e32 v55, v57, v61
  6e18: v_mul_legacy_f32_e32 v57, v51, v49
  6e1c: v_fmac_f32_e32 v62, v63, v61
  6e20: v_mul_legacy_f32_e32 v66, v49, v49
  6e24: s_load_dwordx8 s[28:35], s[6:7], s47
  6e2c: v_mul_legacy_f32_e32 v63, v55, v64
  6e30: v_fmac_f32_e32 v57, v65, v61
  6e34: v_mul_legacy_f32_e32 v65, v62, v64
  6e38: v_fma_f32 v62, v62, v64, v45
  6e40: v_fma_f32 v55, v55, v64, v46
  6e48: v_mul_legacy_f32_e32 v63, v63, v63
  6e4c: v_fma_f32 v67, v57, v64, v47
  6e54: v_mul_legacy_f32_e32 v57, v57, v64
  6e58: v_fmac_f32_e32 v66, v48, v48
  6e5c: s_movk_i32 s16, 0x3092
  6e60: v_fmac_f32_e32 v63, v65, v65
  6e64: v_cubema_f32 v64, v62, v55, v67
  6e6c: s_mov_b32 s17, 0xc00000
  6e74: v_sqrt_f32_e32 v65, v66
  6e78: v_cubeid_f32 v66, v62, v55, v67
  6e80: v_fmac_f32_e32 v63, v57, v57
  6e84: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6e8c: s_mov_b32 s19, 0
  6e90: v_rcp_f32_e64 v57, |v64|
  6e98: v_cvt_u32_f32_e32 v64, v66
  6e9c: v_cubesc_f32 v66, v62, v55, v67
  6ea4: v_cubetc_f32 v55, v62, v55, v67
  6eac: v_sqrt_f32_e32 v63, v63
  6eb0: v_lshrrev_b32_e32 v62, s51, v64
  6eb4: v_fma_f32 v64, v43, -v65, v44
  6ebc: v_fma_f32 v65, v57, v66, 0.5
  6ec4: v_fma_f32 v55, v57, v55, 0.5
  6ecc: v_cvt_f32_u32_e32 v57, v62
  6ed0: v_fmac_f32_e32 v64, v63, v56
  6ed4: s_waitcnt lgkmcnt(0)
  6ed8: image_sample_c_lz v55, [v64,v65,v55,v57], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  6ee4: v_nop
  6ee8: s_and_b32 s16, s25, exec_lo
  6eec: s_ff1_i32_b32 s16, s16
  6ef0: s_waitcnt vmcnt(0)
  6ef4: v_readlane_b32 s16, v55, s16
  6efc: v_cmp_eq_f32_e32 vcc_lo, s16, v55
  6f00: s_and_b32 s16, s25, exec_lo
  6f04: s_and_b32 s17, vcc_lo, s16
  6f08: s_xor_b32 s16, s17, s16
  6f0c: s_bcnt1_i32_b32 s16, s16
  6f10: s_cbranch_scc0 0x483                                 ; -> L_8120
  6f14: s_nop 0
  6f18: s_bfe_u32 s16, s50, 0x80008
  6f20: v_mov_b32_e32 v63, 0
  6f24: s_lshl_b32 s16, s16, 7
  6f28: s_cmp_eq_u32 s44, 2
  6f2c: v_cvt_f32_u32_e32 v55, s16
  6f30: s_cselect_b32 s41, exec_lo, 0
  6f34: s_and_b32 vcc_lo, exec_lo, s41
  6f38: v_rcp_iflag_f32_e32 v56, v55
  6f3c: v_mul_legacy_f32_e32 v57, v55, v49
  6f40: v_mul_legacy_f32_e32 v62, v55, v48
  6f44: s_cbranch_vccz 0x23e                                 ; -> L_7840
  6f48: s_load_dwordx4 s[16:19], s[4:5], null
  6f50: s_add_i32 s46, s62, 48
  6f54: s_waitcnt lgkmcnt(0)
  6f58: s_buffer_load_dwordx8 s[28:35], s[16:19], s91
  6f60: s_buffer_load_dword s16, s[16:19], s46
  6f68: s_waitcnt lgkmcnt(0)
  6f6c: v_mul_legacy_f32_e32 v63, s32, v78
  6f70: v_mul_legacy_f32_e32 v64, s29, v78
  6f74: v_mul_legacy_f32_e32 v66, s35, v78
  6f78: v_fmac_f32_e32 v63, s31, v79
  6f7c: v_fmac_f32_e32 v64, s28, v79
  6f80: v_fmac_f32_e32 v66, s34, v79
  6f84: v_fmac_f32_e64 v63, s60, s33
  6f8c: v_fmac_f32_e64 v64, s60, s30
  6f94: v_fmac_f32_e64 v66, s60, s16
  6f9c: v_mul_legacy_f32_e32 v65, v63, v54
  6fa0: v_fmac_f32_e32 v65, v64, v52
  6fa4: v_fmac_f32_e32 v65, v66, v51
  6fa8: v_fmac_f32_e64 v63, -v65, v54
  6fb0: v_fmac_f32_e64 v64, -v65, v52
  6fb8: v_fmac_f32_e64 v66, -v65, v51
  6fc0: v_mul_legacy_f32_e32 v67, v63, v63
  6fc4: v_fmac_f32_e32 v67, v64, v64
  6fc8: v_fmac_f32_e32 v67, v66, v66
  6fcc: v_rsq_f32_e32 v67, v67
  6fd0: v_mul_legacy_f32_e32 v65, v64, v67
  6fd4: v_mul_legacy_f32_e32 v64, v63, v67
  6fd8: v_mul_legacy_f32_e32 v63, v66, v67
  6fdc: s_branch 0x21a                                       ; -> L_7848
L_6fe0:
  6fe0: s_bfe_u32 s16, s50, 0x80008
  6fe8: v_mov_b32_e32 v63, 0
  6fec: s_lshl_b32 s16, s16, 7
  6ff0: s_cmp_eq_u32 s44, 2
  6ff4: v_cvt_f32_u32_e32 v55, s16
  6ff8: s_cselect_b32 s41, exec_lo, 0
  6ffc: s_and_b32 vcc_lo, exec_lo, s41
  7000: v_rcp_iflag_f32_e32 v56, v55
  7004: v_mul_legacy_f32_e32 v57, v55, v49
  7008: v_mul_legacy_f32_e32 v62, v55, v48
  700c: s_cbranch_vccz 38                                    ; -> L_70a8
  7010: s_load_dwordx4 s[16:19], s[4:5], null
  7018: s_add_i32 s46, s62, 48
  701c: s_waitcnt lgkmcnt(0)
  7020: s_buffer_load_dwordx8 s[28:35], s[16:19], s91
  7028: s_buffer_load_dword s16, s[16:19], s46
  7030: s_waitcnt lgkmcnt(0)
  7034: v_mul_legacy_f32_e32 v63, s32, v78
  7038: v_mul_legacy_f32_e32 v64, s29, v78
  703c: v_mul_legacy_f32_e32 v66, s35, v78
  7040: v_fmac_f32_e32 v63, s31, v79
  7044: v_fmac_f32_e32 v64, s28, v79
  7048: v_fmac_f32_e32 v66, s34, v79
  704c: v_fmac_f32_e64 v63, s60, s33
  7054: v_fmac_f32_e64 v64, s60, s30
  705c: v_fmac_f32_e64 v66, s60, s16
  7064: v_mul_legacy_f32_e32 v65, v63, v54
  7068: v_fmac_f32_e32 v65, v64, v52
  706c: v_fmac_f32_e32 v65, v66, v51
  7070: v_fmac_f32_e64 v63, -v65, v54
  7078: v_fmac_f32_e64 v64, -v65, v52
  7080: v_fmac_f32_e64 v66, -v65, v51
  7088: v_mul_legacy_f32_e32 v67, v63, v63
  708c: v_fmac_f32_e32 v67, v64, v64
  7090: v_fmac_f32_e32 v67, v66, v66
  7094: v_rsq_f32_e32 v67, v67
  7098: v_mul_legacy_f32_e32 v65, v64, v67
  709c: v_mul_legacy_f32_e32 v64, v63, v67
  70a0: v_mul_legacy_f32_e32 v63, v66, v67
  70a4: s_branch 2                                           ; -> L_70b0
L_70a8:
  70a8: v_mov_b32_e32 v64, v63
  70ac: v_mov_b32_e32 v65, v63
L_70b0:
  70b0: v_mul_legacy_f32_e32 v66, s20, v62
  70b4: s_cmp_eq_u32 s44, 3
  70b8: v_mul_legacy_f32_e32 v67, s21, v57
  70bc: s_cselect_b32 s19, 0x3f7759df, 1.0                   ; 0x3f7759df=0.9662151f
  70c4: v_mul_legacy_f32_e32 v58, v61, v58
  70c8: v_mul_legacy_f32_e64 v68, 0x3d100000, s19            ; 0x3d100000=0.03515625f
  70d4: v_mul_legacy_f32_e32 v66, v66, v56
  70d8: v_mul_legacy_f32_e32 v59, v61, v59
  70dc: v_mul_legacy_f32_e32 v60, v61, v60
  70e0: v_mul_legacy_f32_e32 v61, v67, v56
  70e4: v_cndmask_b32_e64 v58, v58, v65, s41
  70ec: v_mul_legacy_f32_e32 v67, v68, v66
  70f0: v_cndmask_b32_e64 v59, v59, v64, s41
  70f8: v_cndmask_b32_e64 v60, v60, v63, s41
  7100: v_mul_legacy_f32_e32 v63, v68, v61
  7104: s_cselect_b32 s41, 0xbf7759df, -1.0                  ; 0xbf7759df=-0.9662151f
  710c: v_fma_f32 v64, v67, v52, v45
  7114: v_fma_f32 v65, v67, v54, v46
  711c: v_fma_f32 v67, v67, v51, v47
  7124: s_load_dwordx8 s[28:35], s[6:7], s47
  712c: v_mul_legacy_f32_e64 v69, 0x3dc80000, s41            ; 0x3dc80000=0.09765625f
  7138: v_fmac_f32_e32 v64, v58, v63
  713c: v_fmac_f32_e32 v65, v59, v63
  7140: v_fmac_f32_e32 v67, v60, v63
  7144: v_mul_legacy_f32_e32 v57, s20, v57
  7148: v_mul_legacy_f32_e32 v62, s21, v62
  714c: v_mul_legacy_f32_e64 v71, 0x3e440000, s19            ; 0x3e440000=0.1914062f
  7158: s_movk_i32 s16, 0x92
  715c: v_cubema_f32 v63, v64, v65, v67
  7164: v_cubeid_f32 v68, v64, v65, v67
  716c: v_cubesc_f32 v70, v64, v65, v67
  7174: v_cubetc_f32 v64, v64, v65, v67
  717c: v_mul_legacy_f32_e32 v67, v69, v66
  7180: v_rcp_f32_e64 v63, |v63|
  7188: v_cvt_u32_f32_e32 v68, v68
  718c: v_mul_legacy_f32_e32 v57, v57, v56
  7190: s_mov_b32 s17, 0xc00000
  7198: s_brev_b32 s18, 40
  719c: s_mov_b32 s19, 0
  71a0: v_lshrrev_b32_e32 v65, s51, v68
  71a4: v_mul_legacy_f32_e32 v62, v62, v56
  71a8: v_sub_f32_e32 v79, v48, v49
  71ac: v_mov_b32_e32 v78, 0x3f55ff2b                        ; 0x3f55ff2b=0.8359248f
  71b4: v_fma_f32 v68, v63, v70, 0.5
  71bc: v_fma_f32 v63, v63, v64, 0.5
  71c4: v_cvt_f32_u32_e32 v64, v65
  71c8: v_mul_legacy_f32_e32 v65, v69, v61
  71cc: v_fma_f32 v69, v67, v52, v45
  71d4: v_fma_f32 v70, v67, v54, v46
  71dc: v_fma_f32 v67, v67, v51, v47
  71e4: s_waitcnt lgkmcnt(0)
  71e8: image_sample_lz v63, [v68,v63,v64], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  71f4: v_mul_legacy_f32_e32 v68, v71, v62
  71f8: v_fmac_f32_e32 v69, v58, v65
  71fc: v_fmac_f32_e32 v70, v59, v65
  7200: v_fmac_f32_e32 v67, v60, v65
  7204: v_mul_legacy_f32_e64 v65, v71, -v57
  720c: v_add_f32_e32 v48, v48, v49
  7210: v_mul_legacy_f32_e32 v49, 0x3ef20000, v79            ; 0x3ef20000=0.4726562f
  7218: v_cubema_f32 v64, v69, v70, v67
  7220: v_fma_f32 v71, v65, v52, v45
  7228: v_fma_f32 v72, v65, v54, v46
  7230: v_fma_f32 v65, v65, v51, v47
  7238: v_cubeid_f32 v73, v69, v70, v67
  7240: v_rcp_f32_e64 v64, |v64|
  7248: v_fmac_f32_e32 v71, v58, v68
  724c: v_fmac_f32_e32 v72, v59, v68
  7250: v_fmac_f32_e32 v65, v60, v68
  7254: v_cvt_u32_f32_e32 v68, v73
  7258: v_cubesc_f32 v73, v69, v70, v67
  7260: v_cubetc_f32 v67, v69, v70, v67
  7268: v_mul_legacy_f32_e64 v69, 0x3ea20000, s41            ; 0x3ea20000=0.3164062f
  7274: v_cubeid_f32 v70, v71, v72, v65
  727c: v_cubema_f32 v74, v71, v72, v65
  7284: v_fma_f32 v73, v64, v73, 0.5
  728c: v_fma_f32 v64, v64, v67, 0.5
  7294: v_mul_legacy_f32_e64 v67, v69, -v57
  729c: v_cvt_u32_f32_e32 v70, v70
  72a0: v_mul_legacy_f32_e32 v69, v69, v62
  72a4: v_rcp_f32_e64 v74, |v74|
  72ac: s_cselect_b32 s41, exec_lo, 0
  72b0: v_fma_f32 v75, v67, v52, v45
  72b8: v_fma_f32 v77, v67, v54, v46
  72c0: v_fma_f32 v67, v67, v51, v47
  72c8: v_lshrrev_b32_e32 v68, s51, v68
  72cc: v_lshrrev_b32_e32 v70, s51, v70
  72d0: v_cubesc_f32 v76, v71, v72, v65
  72d8: v_cubetc_f32 v65, v71, v72, v65
  72e0: v_fmac_f32_e32 v75, v58, v69
  72e4: v_fmac_f32_e32 v77, v59, v69
  72e8: v_fmac_f32_e32 v67, v60, v69
  72ec: v_cndmask_b32_e64 v69, 0x3f34fdf4, v78, s41          ; 0x3f34fdf4=0.707f
  72f8: v_fma_f32 v71, v74, v76, 0.5
  7300: v_mul_legacy_f32_e32 v76, 0x3ef20000, v48            ; 0x3ef20000=0.4726562f
  7308: v_fma_f32 v65, v74, v65, 0.5
  7310: v_cvt_f32_u32_e32 v68, v68
  7314: v_mul_legacy_f32_e32 v49, v49, v69
  7318: v_cvt_f32_u32_e32 v70, v70
  731c: v_mul_legacy_f32_e32 v74, v76, v69
  7320: v_cubeid_f32 v72, v75, v77, v67
  7328: image_sample_lz v64, [v73,v64,v68], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7334: v_mul_legacy_f32_e32 v49, s20, v49
  7338: image_sample_lz v65, [v71,v65,v70], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7344: v_mov_b32_e32 v71, 0xbf55ff2b                        ; 0xbf55ff2b=-0.8359248f
  734c: v_mul_legacy_f32_e32 v70, s21, v74
  7350: v_mul_legacy_f32_e32 v74, 0x3f290000, v79            ; 0x3f290000=0.6601562f
  7358: v_mul_legacy_f32_e32 v49, v49, v55
  735c: v_cvt_u32_f32_e32 v72, v72
  7360: v_cndmask_b32_e64 v71, 0xbf34fdf4, v71, s41          ; 0xbf34fdf4=-0.707f
  736c: v_mul_legacy_f32_e32 v70, v70, v55
  7370: v_mul_legacy_f32_e32 v48, 0x3f290000, v48            ; 0x3f290000=0.6601562f
  7378: v_mul_legacy_f32_e32 v49, v49, v56
  737c: v_lshrrev_b32_e32 v68, s51, v72
  7380: v_mul_legacy_f32_e32 v74, v74, v71
  7384: v_cubema_f32 v72, v75, v77, v67
  738c: v_mul_legacy_f32_e32 v48, v48, v71
  7390: v_mul_legacy_f32_e32 v70, v70, v56
  7394: v_fma_f32 v76, v49, v52, v45
  739c: v_fma_f32 v78, v49, v54, v46
  73a4: v_fma_f32 v49, v49, v51, v47
  73ac: v_mul_legacy_f32_e32 v74, s20, v74
  73b0: v_mul_legacy_f32_e32 v48, s21, v48
  73b4: v_rcp_f32_e64 v72, |v72|
  73bc: v_fmac_f32_e32 v76, v58, v70
  73c0: v_fmac_f32_e32 v78, v59, v70
  73c4: v_fmac_f32_e32 v49, v60, v70
  73c8: v_mul_legacy_f32_e32 v70, v74, v55
  73cc: v_cubesc_f32 v73, v75, v77, v67
  73d4: v_cubetc_f32 v67, v75, v77, v67
  73dc: v_mul_legacy_f32_e32 v48, v48, v55
  73e0: v_cubeid_f32 v74, v76, v78, v49
  73e8: v_cubema_f32 v75, v76, v78, v49
  73f0: v_mul_legacy_f32_e32 v70, v70, v56
  73f4: v_fma_f32 v73, v72, v73, 0.5
  73fc: v_fma_f32 v67, v72, v67, 0.5
  7404: v_cvt_u32_f32_e32 v72, v74
  7408: v_rcp_f32_e64 v74, |v75|
  7410: v_mul_legacy_f32_e32 v48, v48, v56
  7414: v_fma_f32 v56, v70, v52, v45
  741c: v_fma_f32 v75, v70, v54, v46
  7424: v_fma_f32 v70, v70, v51, v47
  742c: v_cubetc_f32 v77, v76, v78, v49
  7434: v_cubesc_f32 v49, v76, v78, v49
  743c: v_fmac_f32_e32 v56, v58, v48
  7440: v_fmac_f32_e32 v75, v59, v48
  7444: v_fmac_f32_e32 v70, v60, v48
  7448: v_cvt_f32_u32_e32 v48, v68
  744c: v_lshrrev_b32_e32 v68, s51, v72
  7450: v_mul_legacy_f32_e32 v76, v69, v57
  7454: v_fma_f32 v49, v74, v49, 0.5
  745c: v_fma_f32 v72, v74, v77, 0.5
  7464: v_cubeid_f32 v74, v56, v75, v70
  746c: image_sample_lz v48, [v73,v67,v48], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7478: v_mul_legacy_f32_e32 v67, v62, v69
  747c: v_cvt_f32_u32_e32 v68, v68
  7480: v_mul_legacy_f32_e32 v57, v71, v57
  7484: v_cvt_u32_f32_e32 v73, v74
  7488: v_fma_f32 v74, v66, v71, -v76
  7490: v_fmac_f32_e32 v67, v61, v71
  7494: image_sample_lz v49, [v49,v72,v68], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  74a0: v_mul_legacy_f32_e32 v62, v62, v71
  74a4: v_lshrrev_b32_e32 v72, s51, v73
  74a8: v_mul_legacy_f32_e32 v73, 0x3f610000, v74            ; 0x3f610000=0.8789062f
  74b0: v_fma_f32 v57, v66, v69, -v57
  74b8: v_mul_legacy_f32_e32 v67, 0x3f610000, v67            ; 0x3f610000=0.8789062f
  74c0: v_fmac_f32_e32 v62, v61, v69
  74c4: v_cubema_f32 v68, v56, v75, v70
  74cc: v_fma_f32 v76, v73, v52, v45
  74d4: v_fma_f32 v77, v73, v54, v46
  74dc: v_fma_f32 v73, v73, v51, v47
  74e4: v_mul_legacy_f32_e32 v57, 0x3f908000, v57            ; 0x3f908000=1.128906f
  74ec: v_mul_legacy_f32_e32 v62, 0x3f908000, v62            ; 0x3f908000=1.128906f
  74f4: v_fmac_f32_e32 v76, v58, v67
  74f8: v_fmac_f32_e32 v77, v59, v67
  74fc: v_fmac_f32_e32 v73, v60, v67
  7500: v_fmac_f32_e32 v47, v57, v51
  7504: v_fmac_f32_e32 v45, v57, v52
  7508: v_fmac_f32_e32 v46, v57, v54
  750c: v_rcp_f32_e64 v68, |v68|
  7514: v_cubema_f32 v66, v76, v77, v73
  751c: v_cubeid_f32 v51, v76, v77, v73
  7524: v_fmac_f32_e32 v45, v58, v62
  7528: v_fmac_f32_e32 v46, v59, v62
  752c: v_fmac_f32_e32 v47, v60, v62
  7530: v_rcp_f32_e64 v52, |v66|
  7538: v_cubesc_f32 v74, v56, v75, v70
  7540: v_cvt_u32_f32_e32 v51, v51
  7544: v_cubesc_f32 v57, v76, v77, v73
  754c: v_cubema_f32 v58, v45, v46, v47
  7554: v_cubetc_f32 v56, v56, v75, v70
  755c: v_cubetc_f32 v59, v76, v77, v73
  7564: v_cubeid_f32 v60, v45, v46, v47
  756c: v_lshrrev_b32_e32 v51, s51, v51
  7570: v_fma_f32 v61, v68, v74, 0.5
  7578: v_fma_f32 v54, v68, v56, 0.5
  7580: v_cvt_f32_u32_e32 v56, v72
  7584: v_fma_f32 v57, v52, v57, 0.5
  758c: v_fma_f32 v52, v52, v59, 0.5
  7594: v_cvt_u32_f32_e32 v59, v60
  7598: v_rcp_f32_e64 v58, |v58|
  75a0: image_sample_lz v54, [v61,v54,v56], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  75ac: v_cubesc_f32 v56, v45, v46, v47
  75b4: v_cubetc_f32 v45, v45, v46, v47
  75bc: v_lshrrev_b32_e32 v46, s51, v59
  75c0: v_cvt_f32_u32_e32 v51, v51
  75c4: v_mov_b32_e32 v60, v44
  75c8: v_cvt_f32_u32_e32 v46, v46
  75cc: image_sample_lz v47, [v57,v52,v51], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  75d8: v_fma_f32 v51, v58, v56, 0.5
  75e0: v_fma_f32 v45, v58, v45, 0.5
  75e8: v_mov_b32_e32 v52, v44
  75ec: v_mov_b32_e32 v56, v44
  75f0: v_mov_b32_e32 v57, v44
  75f4: v_mov_b32_e32 v58, v44
  75f8: image_sample_lz v46, [v51,v45,v46], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7604: v_max_f32_e64 v45, s21, s20
  760c: v_mov_b32_e32 v51, v44
  7610: v_fmac_f32_e32 v43, s22, v45
  7614: v_fmac_f32_e32 v51, 0xbd100000, v43                  ; 0xbd100000=-0.03515625f
  761c: v_fmac_f32_e32 v52, 0xbdc80000, v43                  ; 0xbdc80000=-0.09765625f
  7624: v_fmac_f32_e32 v56, 0xbe440000, v43                  ; 0xbe440000=-0.1914062f
  762c: v_fmac_f32_e32 v57, 0xbea20000, v43                  ; 0xbea20000=-0.3164062f
  7634: v_fmac_f32_e32 v58, 0xbf290000, v43                  ; 0xbf290000=-0.6601562f
  763c: v_fmac_f32_e32 v60, 0xbf610000, v43                  ; 0xbf610000=-0.8789062f
  7644: s_waitcnt vmcnt(7)
  7648: v_cmp_gt_f32_e64 s19, v51, v63
  7650: v_cndmask_b32_e64 v51, 0, 0x3f770000, s19            ; 0x3f770000=0.9648438f
  765c: s_waitcnt vmcnt(6)
  7660: v_cmp_gt_f32_e64 s17, v52, v64
  7668: s_waitcnt vmcnt(5)
  766c: v_cmp_gt_f32_e32 vcc_lo, v56, v65
  7670: v_mov_b32_e32 v56, v44
  7674: v_cndmask_b32_e64 v52, 0, 0x3f670000, s17            ; 0x3f670000=0.9023438f
  7680: v_fmac_f32_e32 v56, 0xbef20000, v43                  ; 0xbef20000=-0.4726562f
  7688: v_add_f32_e32 v59, v52, v51
  768c: v_mul_legacy_f32_e32 v51, v51, v63
  7690: v_fmac_f32_e32 v51, v52, v64
  7694: s_waitcnt vmcnt(4)
  7698: v_cmp_gt_f32_e64 s16, v57, v48
  76a0: v_cndmask_b32_e64 v57, 0, 0x3f4f0000, vcc_lo         ; 0x3f4f0000=0.8085938f
  76ac: v_cndmask_b32_e64 v61, 0, 0x3f2f0000, s16            ; 0x3f2f0000=0.6835938f
  76b8: v_add_f32_e32 v59, v59, v57
  76bc: s_waitcnt vmcnt(3)
  76c0: v_cmp_gt_f32_e64 s18, v56, v49
  76c8: v_fmac_f32_e32 v51, v57, v65
  76cc: v_cndmask_b32_e64 v57, 0, 1, s19
  76d4: v_add_f32_e32 v56, v59, v61
  76d8: v_mov_b32_e32 v59, v44
  76dc: v_fmac_f32_e32 v51, v61, v48
  76e0: v_fmac_f32_e32 v59, 0xbf908000, v43                  ; 0xbf908000=-1.128906f
  76e8: s_waitcnt vmcnt(2)
  76ec: v_cmp_gt_f32_e64 s21, v58, v54
  76f4: v_cndmask_b32_e64 v58, 0, 0x3f070000, s18            ; 0x3f070000=0.5273438f
  7700: v_cndmask_b32_e64 v52, 0, 0x3eae0000, s21            ; 0x3eae0000=0.3398438f
  770c: v_add_f32_e32 v56, v56, v58
  7710: v_fmac_f32_e32 v51, v58, v49
  7714: v_cndmask_b32_e64 v49, 8, 0, s16
  771c: s_waitcnt vmcnt(1)
  7720: v_cmp_gt_f32_e64 s20, v60, v47
  7728: v_add_f32_e32 v56, v56, v52
  772c: v_fmac_f32_e32 v51, v52, v54
  7730: v_cndmask_b32_e64 v54, 16, 0, s18
  7738: v_cndmask_b32_e64 v43, 0, 0x3df80000, s20            ; 0x3df80000=0.1210938f
  7744: s_waitcnt vmcnt(0)
  7748: v_cmp_gt_f32_e64 s22, v59, v46
  7750: v_cndmask_b32_e64 v59, 2, 0, s17
  7758: v_add_f32_e32 v48, v56, v43
  775c: v_fmac_f32_e32 v51, v43, v47
  7760: v_cndmask_b32_e64 v56, 0, 0xbe040000, s22            ; 0xbe040000=-0.1289062f
  776c: v_or_b32_e32 v57, v59, v57
  7770: v_cndmask_b32_e64 v59, 4, 0, vcc_lo
  7778: v_add_f32_e32 v48, v48, v56
  777c: v_fmac_f32_e32 v51, v56, v46
  7780: v_or3_b32 v49, v57, v59, v49
  7788: v_cndmask_b32_e64 v57, 32, 0, s21
  7790: v_cndmask_b32_e64 v46, 64, 0, s20
  7798: v_max_f32_e32 v52, 0x3727c5ac, v48                   ; 0x3727c5ac=1e-05f
  77a0: v_cmp_lg_f32_e64 s21, 0, v48
  77a8: v_mov_b32_e32 v48, 0
  77ac: v_or3_b32 v47, v49, v54, v57
  77b4: v_rcp_f32_e32 v43, v52
  77b8: v_cndmask_b32_e64 v52, 0x80, 0, s22
  77c4: v_or_b32_e32 v46, v47, v46
  77c8: v_mul_legacy_f32_e32 v49, v51, v43
  77cc: v_fmac_f32_e64 v44, -v51, v43
  77d4: v_or_b32_e32 v43, v46, v52
  77d8: v_rcp_f32_e64 v51, v55 mul:2
  77e0: v_max_f32_e32 v49, 0x38d1b717, v49                   ; 0x38d1b717=0.0001f
  77e8: v_mul_legacy_f32_e32 v44, v44, v53
  77ec: v_cmp_eq_u32_e64 s20, 1, v43
  77f4: v_rcp_f32_e32 v49, v49
  77f8: v_cndmask_b32_e64 v44, 0, v44, s21
  7800: s_and_b32 s21, s25, exec_lo
  7804: s_and_b32 s20, s20, s21
  7808: s_xor_b32 s20, s20, s21
  780c: s_bcnt1_i32_b32 s20, s20
  7810: s_cselect_b32 s20, 0, 1
  7814: v_mul_legacy_f32_e32 v44, v44, v49
  7818: v_cmp_ne_u32_e64 s21, s20, 0
  7820: v_cmp_le_f32_e64 s20, v44, v51
  7828: s_or_b32 s20, s21, s20
  782c: s_xor_b32 s21, s20, -1
  7830: s_and_saveexec_b32 s21, s21
  7834: s_cbranch_execz 0x236                                ; -> L_8110
  7838: s_branch 0x1e5                                       ; -> L_7fd0
  783c: s_nop 0
L_7840:
  7840: v_mov_b32_e32 v64, v63
  7844: v_mov_b32_e32 v65, v63
L_7848:
  7848: v_mul_legacy_f32_e32 v66, s20, v62
  784c: s_cmp_eq_u32 s44, 3
  7850: v_mul_legacy_f32_e32 v67, s21, v57
  7854: s_cselect_b32 s19, 0x3f7759df, 1.0                   ; 0x3f7759df=0.9662151f
  785c: v_mul_legacy_f32_e32 v58, v61, v58
  7860: v_mul_legacy_f32_e64 v68, 0x3d100000, s19            ; 0x3d100000=0.03515625f
  786c: v_mul_legacy_f32_e32 v66, v66, v56
  7870: v_mul_legacy_f32_e32 v59, v61, v59
  7874: v_mul_legacy_f32_e32 v60, v61, v60
  7878: v_mul_legacy_f32_e32 v61, v67, v56
  787c: v_cndmask_b32_e64 v58, v58, v65, s41
  7884: v_mul_legacy_f32_e32 v67, v68, v66
  7888: v_cndmask_b32_e64 v59, v59, v64, s41
  7890: v_cndmask_b32_e64 v60, v60, v63, s41
  7898: v_mul_legacy_f32_e32 v63, v68, v61
  789c: s_cselect_b32 s41, 0xbf7759df, -1.0                  ; 0xbf7759df=-0.9662151f
  78a4: v_fma_f32 v64, v67, v52, v45
  78ac: v_fma_f32 v65, v67, v54, v46
  78b4: v_fma_f32 v67, v67, v51, v47
  78bc: s_load_dwordx8 s[28:35], s[6:7], s47
  78c4: v_mul_legacy_f32_e64 v69, 0x3dc80000, s41            ; 0x3dc80000=0.09765625f
  78d0: v_fmac_f32_e32 v64, v58, v63
  78d4: v_fmac_f32_e32 v65, v59, v63
  78d8: v_fmac_f32_e32 v67, v60, v63
  78dc: v_mul_legacy_f32_e32 v57, s20, v57
  78e0: v_mul_legacy_f32_e32 v62, s21, v62
  78e4: v_mul_legacy_f32_e64 v71, 0x3e440000, s19            ; 0x3e440000=0.1914062f
  78f0: s_movk_i32 s16, 0x92
  78f4: v_cubema_f32 v63, v64, v65, v67
  78fc: v_cubeid_f32 v68, v64, v65, v67
  7904: v_cubesc_f32 v70, v64, v65, v67
  790c: v_cubetc_f32 v64, v64, v65, v67
  7914: v_mul_legacy_f32_e32 v67, v69, v66
  7918: v_rcp_f32_e64 v63, |v63|
  7920: v_cvt_u32_f32_e32 v68, v68
  7924: v_mul_legacy_f32_e32 v57, v57, v56
  7928: s_mov_b32 s17, 0xc00000
  7930: s_brev_b32 s18, 40
  7934: s_mov_b32 s19, 0
  7938: v_lshrrev_b32_e32 v65, s51, v68
  793c: v_mul_legacy_f32_e32 v62, v62, v56
  7940: v_sub_f32_e32 v79, v48, v49
  7944: v_mov_b32_e32 v78, 0x3f55ff2b                        ; 0x3f55ff2b=0.8359248f
  794c: v_fma_f32 v68, v63, v70, 0.5
  7954: v_fma_f32 v63, v63, v64, 0.5
  795c: v_cvt_f32_u32_e32 v64, v65
  7960: v_mul_legacy_f32_e32 v65, v69, v61
  7964: v_fma_f32 v69, v67, v52, v45
  796c: v_fma_f32 v70, v67, v54, v46
  7974: v_fma_f32 v67, v67, v51, v47
  797c: s_waitcnt lgkmcnt(0)
  7980: image_sample_lz v63, [v68,v63,v64], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  798c: v_mul_legacy_f32_e32 v68, v71, v62
  7990: v_fmac_f32_e32 v69, v58, v65
  7994: v_fmac_f32_e32 v70, v59, v65
  7998: v_fmac_f32_e32 v67, v60, v65
  799c: v_mul_legacy_f32_e64 v65, v71, -v57
  79a4: v_add_f32_e32 v48, v48, v49
  79a8: v_mul_legacy_f32_e32 v49, 0x3ef20000, v79            ; 0x3ef20000=0.4726562f
  79b0: v_cubema_f32 v64, v69, v70, v67
  79b8: v_fma_f32 v71, v65, v52, v45
  79c0: v_fma_f32 v72, v65, v54, v46
  79c8: v_fma_f32 v65, v65, v51, v47
  79d0: v_cubeid_f32 v73, v69, v70, v67
  79d8: v_rcp_f32_e64 v64, |v64|
  79e0: v_fmac_f32_e32 v71, v58, v68
  79e4: v_fmac_f32_e32 v72, v59, v68
  79e8: v_fmac_f32_e32 v65, v60, v68
  79ec: v_cvt_u32_f32_e32 v68, v73
  79f0: v_cubesc_f32 v73, v69, v70, v67
  79f8: v_cubetc_f32 v67, v69, v70, v67
  7a00: v_mul_legacy_f32_e64 v69, 0x3ea20000, s41            ; 0x3ea20000=0.3164062f
  7a0c: v_cubeid_f32 v70, v71, v72, v65
  7a14: v_cubema_f32 v74, v71, v72, v65
  7a1c: v_fma_f32 v73, v64, v73, 0.5
  7a24: v_fma_f32 v64, v64, v67, 0.5
  7a2c: v_mul_legacy_f32_e64 v67, v69, -v57
  7a34: v_cvt_u32_f32_e32 v70, v70
  7a38: v_mul_legacy_f32_e32 v69, v69, v62
  7a3c: v_rcp_f32_e64 v74, |v74|
  7a44: s_cselect_b32 s41, exec_lo, 0
  7a48: v_fma_f32 v75, v67, v52, v45
  7a50: v_fma_f32 v77, v67, v54, v46
  7a58: v_fma_f32 v67, v67, v51, v47
  7a60: v_lshrrev_b32_e32 v68, s51, v68
  7a64: v_lshrrev_b32_e32 v70, s51, v70
  7a68: v_cubesc_f32 v76, v71, v72, v65
  7a70: v_cubetc_f32 v65, v71, v72, v65
  7a78: v_fmac_f32_e32 v75, v58, v69
  7a7c: v_fmac_f32_e32 v77, v59, v69
  7a80: v_fmac_f32_e32 v67, v60, v69
  7a84: v_cndmask_b32_e64 v69, 0x3f34fdf4, v78, s41          ; 0x3f34fdf4=0.707f
  7a90: v_fma_f32 v71, v74, v76, 0.5
  7a98: v_mul_legacy_f32_e32 v76, 0x3ef20000, v48            ; 0x3ef20000=0.4726562f
  7aa0: v_fma_f32 v65, v74, v65, 0.5
  7aa8: v_cvt_f32_u32_e32 v68, v68
  7aac: v_mul_legacy_f32_e32 v49, v49, v69
  7ab0: v_cvt_f32_u32_e32 v70, v70
  7ab4: v_mul_legacy_f32_e32 v74, v76, v69
  7ab8: v_cubeid_f32 v72, v75, v77, v67
  7ac0: image_sample_lz v64, [v73,v64,v68], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7acc: v_mul_legacy_f32_e32 v49, s20, v49
  7ad0: image_sample_lz v65, [v71,v65,v70], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7adc: v_mov_b32_e32 v71, 0xbf55ff2b                        ; 0xbf55ff2b=-0.8359248f
  7ae4: v_mul_legacy_f32_e32 v70, s21, v74
  7ae8: v_mul_legacy_f32_e32 v74, 0x3f290000, v79            ; 0x3f290000=0.6601562f
  7af0: v_mul_legacy_f32_e32 v49, v49, v55
  7af4: v_cvt_u32_f32_e32 v72, v72
  7af8: v_cndmask_b32_e64 v71, 0xbf34fdf4, v71, s41          ; 0xbf34fdf4=-0.707f
  7b04: v_mul_legacy_f32_e32 v70, v70, v55
  7b08: v_mul_legacy_f32_e32 v48, 0x3f290000, v48            ; 0x3f290000=0.6601562f
  7b10: v_mul_legacy_f32_e32 v49, v49, v56
  7b14: v_lshrrev_b32_e32 v68, s51, v72
  7b18: v_mul_legacy_f32_e32 v74, v74, v71
  7b1c: v_cubema_f32 v72, v75, v77, v67
  7b24: v_mul_legacy_f32_e32 v48, v48, v71
  7b28: v_mul_legacy_f32_e32 v70, v70, v56
  7b2c: v_fma_f32 v76, v49, v52, v45
  7b34: v_fma_f32 v78, v49, v54, v46
  7b3c: v_fma_f32 v49, v49, v51, v47
  7b44: v_mul_legacy_f32_e32 v74, s20, v74
  7b48: v_mul_legacy_f32_e32 v48, s21, v48
  7b4c: v_rcp_f32_e64 v72, |v72|
  7b54: v_fmac_f32_e32 v76, v58, v70
  7b58: v_fmac_f32_e32 v78, v59, v70
  7b5c: v_fmac_f32_e32 v49, v60, v70
  7b60: v_mul_legacy_f32_e32 v70, v74, v55
  7b64: v_cubesc_f32 v73, v75, v77, v67
  7b6c: v_cubetc_f32 v67, v75, v77, v67
  7b74: v_mul_legacy_f32_e32 v48, v48, v55
  7b78: v_cubeid_f32 v74, v76, v78, v49
  7b80: v_cubema_f32 v75, v76, v78, v49
  7b88: v_mul_legacy_f32_e32 v70, v70, v56
  7b8c: v_fma_f32 v73, v72, v73, 0.5
  7b94: v_fma_f32 v67, v72, v67, 0.5
  7b9c: v_cvt_u32_f32_e32 v72, v74
  7ba0: v_rcp_f32_e64 v74, |v75|
  7ba8: v_mul_legacy_f32_e32 v48, v48, v56
  7bac: v_fma_f32 v56, v70, v52, v45
  7bb4: v_fma_f32 v75, v70, v54, v46
  7bbc: v_fma_f32 v70, v70, v51, v47
  7bc4: v_cubetc_f32 v77, v76, v78, v49
  7bcc: v_cubesc_f32 v49, v76, v78, v49
  7bd4: v_fmac_f32_e32 v56, v58, v48
  7bd8: v_fmac_f32_e32 v75, v59, v48
  7bdc: v_fmac_f32_e32 v70, v60, v48
  7be0: v_cvt_f32_u32_e32 v48, v68
  7be4: v_lshrrev_b32_e32 v68, s51, v72
  7be8: v_mul_legacy_f32_e32 v76, v69, v57
  7bec: v_fma_f32 v49, v74, v49, 0.5
  7bf4: v_fma_f32 v72, v74, v77, 0.5
  7bfc: v_cubeid_f32 v74, v56, v75, v70
  7c04: image_sample_lz v48, [v73,v67,v48], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7c10: v_mul_legacy_f32_e32 v67, v62, v69
  7c14: v_cvt_f32_u32_e32 v68, v68
  7c18: v_mul_legacy_f32_e32 v57, v71, v57
  7c1c: v_cvt_u32_f32_e32 v73, v74
  7c20: v_fma_f32 v74, v66, v71, -v76
  7c28: v_fmac_f32_e32 v67, v61, v71
  7c2c: image_sample_lz v49, [v49,v72,v68], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7c38: v_mul_legacy_f32_e32 v62, v62, v71
  7c3c: v_lshrrev_b32_e32 v72, s51, v73
  7c40: v_mul_legacy_f32_e32 v73, 0x3f610000, v74            ; 0x3f610000=0.8789062f
  7c48: v_fma_f32 v57, v66, v69, -v57
  7c50: v_mul_legacy_f32_e32 v67, 0x3f610000, v67            ; 0x3f610000=0.8789062f
  7c58: v_fmac_f32_e32 v62, v61, v69
  7c5c: v_cubema_f32 v68, v56, v75, v70
  7c64: v_fma_f32 v76, v73, v52, v45
  7c6c: v_fma_f32 v77, v73, v54, v46
  7c74: v_fma_f32 v73, v73, v51, v47
  7c7c: v_mul_legacy_f32_e32 v57, 0x3f908000, v57            ; 0x3f908000=1.128906f
  7c84: v_mul_legacy_f32_e32 v62, 0x3f908000, v62            ; 0x3f908000=1.128906f
  7c8c: v_fmac_f32_e32 v76, v58, v67
  7c90: v_fmac_f32_e32 v77, v59, v67
  7c94: v_fmac_f32_e32 v73, v60, v67
  7c98: v_fmac_f32_e32 v47, v57, v51
  7c9c: v_fmac_f32_e32 v45, v57, v52
  7ca0: v_fmac_f32_e32 v46, v57, v54
  7ca4: v_rcp_f32_e64 v68, |v68|
  7cac: v_cubema_f32 v66, v76, v77, v73
  7cb4: v_cubeid_f32 v51, v76, v77, v73
  7cbc: v_fmac_f32_e32 v45, v58, v62
  7cc0: v_fmac_f32_e32 v46, v59, v62
  7cc4: v_fmac_f32_e32 v47, v60, v62
  7cc8: v_rcp_f32_e64 v52, |v66|
  7cd0: v_cubesc_f32 v74, v56, v75, v70
  7cd8: v_cvt_u32_f32_e32 v51, v51
  7cdc: v_cubesc_f32 v57, v76, v77, v73
  7ce4: v_cubema_f32 v58, v45, v46, v47
  7cec: v_cubetc_f32 v56, v56, v75, v70
  7cf4: v_cubetc_f32 v59, v76, v77, v73
  7cfc: v_cubeid_f32 v60, v45, v46, v47
  7d04: v_lshrrev_b32_e32 v51, s51, v51
  7d08: v_fma_f32 v61, v68, v74, 0.5
  7d10: v_fma_f32 v54, v68, v56, 0.5
  7d18: v_cvt_f32_u32_e32 v56, v72
  7d1c: v_fma_f32 v57, v52, v57, 0.5
  7d24: v_fma_f32 v52, v52, v59, 0.5
  7d2c: v_cvt_u32_f32_e32 v59, v60
  7d30: v_rcp_f32_e64 v58, |v58|
  7d38: image_sample_lz v54, [v61,v54,v56], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7d44: v_cubesc_f32 v56, v45, v46, v47
  7d4c: v_cubetc_f32 v45, v45, v46, v47
  7d54: v_lshrrev_b32_e32 v46, s51, v59
  7d58: v_cvt_f32_u32_e32 v51, v51
  7d5c: v_mov_b32_e32 v60, v44
  7d60: v_cvt_f32_u32_e32 v46, v46
  7d64: image_sample_lz v47, [v57,v52,v51], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7d70: v_fma_f32 v51, v58, v56, 0.5
  7d78: v_fma_f32 v45, v58, v45, 0.5
  7d80: v_mov_b32_e32 v52, v44
  7d84: v_mov_b32_e32 v56, v44
  7d88: v_mov_b32_e32 v57, v44
  7d8c: v_mov_b32_e32 v58, v44
  7d90: image_sample_lz v46, [v51,v45,v46], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  7d9c: v_max_f32_e64 v45, s21, s20
  7da4: v_mov_b32_e32 v51, v44
  7da8: v_fmac_f32_e32 v43, s22, v45
  7dac: v_fmac_f32_e32 v51, 0xbd100000, v43                  ; 0xbd100000=-0.03515625f
  7db4: v_fmac_f32_e32 v52, 0xbdc80000, v43                  ; 0xbdc80000=-0.09765625f
  7dbc: v_fmac_f32_e32 v56, 0xbe440000, v43                  ; 0xbe440000=-0.1914062f
  7dc4: v_fmac_f32_e32 v57, 0xbea20000, v43                  ; 0xbea20000=-0.3164062f
  7dcc: v_fmac_f32_e32 v58, 0xbf290000, v43                  ; 0xbf290000=-0.6601562f
  7dd4: v_fmac_f32_e32 v60, 0xbf610000, v43                  ; 0xbf610000=-0.8789062f
  7ddc: s_waitcnt vmcnt(7)
  7de0: v_cmp_gt_f32_e64 s19, v51, v63
  7de8: v_cndmask_b32_e64 v51, 0, 0x3f770000, s19            ; 0x3f770000=0.9648438f
  7df4: s_waitcnt vmcnt(6)
  7df8: v_cmp_gt_f32_e64 s17, v52, v64
  7e00: s_waitcnt vmcnt(5)
  7e04: v_cmp_gt_f32_e32 vcc_lo, v56, v65
  7e08: v_mov_b32_e32 v56, v44
  7e0c: v_cndmask_b32_e64 v52, 0, 0x3f670000, s17            ; 0x3f670000=0.9023438f
  7e18: v_fmac_f32_e32 v56, 0xbef20000, v43                  ; 0xbef20000=-0.4726562f
  7e20: v_add_f32_e32 v59, v52, v51
  7e24: v_mul_legacy_f32_e32 v51, v51, v63
  7e28: v_fmac_f32_e32 v51, v52, v64
  7e2c: s_waitcnt vmcnt(4)
  7e30: v_cmp_gt_f32_e64 s16, v57, v48
  7e38: v_cndmask_b32_e64 v57, 0, 0x3f4f0000, vcc_lo         ; 0x3f4f0000=0.8085938f
  7e44: v_cndmask_b32_e64 v61, 0, 0x3f2f0000, s16            ; 0x3f2f0000=0.6835938f
  7e50: v_add_f32_e32 v59, v59, v57
  7e54: s_waitcnt vmcnt(3)
  7e58: v_cmp_gt_f32_e64 s18, v56, v49
  7e60: v_fmac_f32_e32 v51, v57, v65
  7e64: v_cndmask_b32_e64 v57, 0, 1, s19
  7e6c: v_add_f32_e32 v56, v59, v61
  7e70: v_mov_b32_e32 v59, v44
  7e74: v_fmac_f32_e32 v51, v61, v48
  7e78: v_fmac_f32_e32 v59, 0xbf908000, v43                  ; 0xbf908000=-1.128906f
  7e80: s_waitcnt vmcnt(2)
  7e84: v_cmp_gt_f32_e64 s21, v58, v54
  7e8c: v_cndmask_b32_e64 v58, 0, 0x3f070000, s18            ; 0x3f070000=0.5273438f
  7e98: v_cndmask_b32_e64 v52, 0, 0x3eae0000, s21            ; 0x3eae0000=0.3398438f
  7ea4: v_add_f32_e32 v56, v56, v58
  7ea8: v_fmac_f32_e32 v51, v58, v49
  7eac: v_cndmask_b32_e64 v49, 8, 0, s16
  7eb4: s_waitcnt vmcnt(1)
  7eb8: v_cmp_gt_f32_e64 s20, v60, v47
  7ec0: v_add_f32_e32 v56, v56, v52
  7ec4: v_fmac_f32_e32 v51, v52, v54
  7ec8: v_cndmask_b32_e64 v54, 16, 0, s18
  7ed0: v_cndmask_b32_e64 v43, 0, 0x3df80000, s20            ; 0x3df80000=0.1210938f
  7edc: s_waitcnt vmcnt(0)
  7ee0: v_cmp_gt_f32_e64 s22, v59, v46
  7ee8: v_cndmask_b32_e64 v59, 2, 0, s17
  7ef0: v_add_f32_e32 v48, v56, v43
  7ef4: v_fmac_f32_e32 v51, v43, v47
  7ef8: v_cndmask_b32_e64 v56, 0, 0xbe040000, s22            ; 0xbe040000=-0.1289062f
  7f04: v_or_b32_e32 v57, v59, v57
  7f08: v_cndmask_b32_e64 v59, 4, 0, vcc_lo
  7f10: v_add_f32_e32 v48, v48, v56
  7f14: v_fmac_f32_e32 v51, v56, v46
  7f18: v_or3_b32 v49, v57, v59, v49
  7f20: v_cndmask_b32_e64 v57, 32, 0, s21
  7f28: v_cndmask_b32_e64 v46, 64, 0, s20
  7f30: v_max_f32_e32 v52, 0x3727c5ac, v48                   ; 0x3727c5ac=1e-05f
  7f38: v_cmp_lg_f32_e64 s21, 0, v48
  7f40: v_mov_b32_e32 v48, 0
  7f44: v_or3_b32 v47, v49, v54, v57
  7f4c: v_rcp_f32_e32 v43, v52
  7f50: v_cndmask_b32_e64 v52, 0x80, 0, s22
  7f5c: v_or_b32_e32 v46, v47, v46
  7f60: v_mul_legacy_f32_e32 v49, v51, v43
  7f64: v_fmac_f32_e64 v44, -v51, v43
  7f6c: v_or_b32_e32 v43, v46, v52
  7f70: v_rcp_f32_e64 v51, v55 mul:2
  7f78: v_max_f32_e32 v49, 0x38d1b717, v49                   ; 0x38d1b717=0.0001f
  7f80: v_mul_legacy_f32_e32 v44, v44, v53
  7f84: v_cmp_eq_u32_e64 s20, 1, v43
  7f8c: v_rcp_f32_e32 v49, v49
  7f90: v_cndmask_b32_e64 v44, 0, v44, s21
  7f98: s_and_b32 s21, s25, exec_lo
  7f9c: s_and_b32 s20, s20, s21
  7fa0: s_xor_b32 s20, s20, s21
  7fa4: s_bcnt1_i32_b32 s20, s20
  7fa8: s_cselect_b32 s20, 0, 1
  7fac: v_mul_legacy_f32_e32 v44, v44, v49
  7fb0: v_cmp_ne_u32_e64 s21, s20, 0
  7fb8: v_cmp_le_f32_e64 s20, v44, v51
  7fc0: s_or_b32 s20, s21, s20
  7fc4: s_xor_b32 s21, s20, -1
  7fc8: s_and_saveexec_b32 s21, s21
  7fcc: s_cbranch_execz 80                                   ; -> L_8110
L_7fd0:
  7fd0: v_rcp_f32_e32 v45, v45
  7fd4: v_lshrrev_b32_e32 v47, 5, v47
  7fd8: v_lshrrev_b32_e32 v46, 6, v46
  7fdc: v_lshrrev_b32_e32 v43, 7, v43
  7fe0: v_and_b32_e32 v47, 1, v47
  7fe4: v_and_b32_e32 v46, 1, v46
  7fe8: v_mul_legacy_f32_e64 v44, v44, v45 clamp
  7ff0: v_max_f32_e32 v44, 0x3d000000, v44                   ; 0x3d000000=0.03125f
  7ff8: v_mul_legacy_f32_e32 v44, v44, v44
  7ffc: v_min_f32_e32 v45, 0x3aa20000, v44                   ; 0x3aa20000=0.001235962f
  8004: v_min_f32_e32 v48, 0x3c1c4000, v44                   ; 0x3c1c4000=0.009536743f
  800c: v_min_f32_e32 v49, 0x3d161000, v44                   ; 0x3d161000=0.03663635f
  8014: v_min_f32_e32 v51, 0x3dcd0800, v44                   ; 0x3dcd0800=0.1001129f
  801c: v_add_f32_e64 v45, 0xba800000, v45 clamp             ; 0xba800000=-0.0009765625f
  8028: v_add_f32_e64 v48, 0xbaa20000, v48 clamp             ; 0xbaa20000=-0.001235962f
  8034: v_add_f32_e64 v49, 0xbc1c4000, v49 clamp             ; 0xbc1c4000=-0.009536743f
  8040: v_add_f32_e64 v51, 0xbd161000, v51 clamp             ; 0xbd161000=-0.03663635f
  804c: v_cndmask_b32_e64 v45, v45, 0, s19
  8054: v_cndmask_b32_e64 v48, v48, 0, s17
  805c: v_cndmask_b32_e64 v49, v49, 0, vcc_lo
  8064: v_cndmask_b32_e64 v51, v51, 0, s16
  806c: v_cmp_eq_u32_e32 vcc_lo, 1, v47
  8070: v_fmac_f32_e32 v45, 0x39aaaaab, v50                  ; 0x39aaaaab=0.0003255208f
  8078: v_min_f32_e32 v50, 0x3e64c400, v44                   ; 0x3e64c400=0.2234039f
  8080: v_add_f32_e32 v45, v45, v48
  8084: v_min_f32_e32 v48, 0x3edf2200, v44                   ; 0x3edf2200=0.4358063f
  808c: v_add_f32_e64 v50, 0xbdcd0800, v50 clamp             ; 0xbdcd0800=-0.1001129f
  8098: v_add_f32_e32 v45, v45, v49
  809c: v_min_f32_e32 v49, 0x3f45c100, v44                   ; 0x3f45c100=0.7724762f
  80a4: v_add_f32_e64 v48, 0xbe64c400, v48 clamp             ; 0xbe64c400=-0.2234039f
  80b0: v_cndmask_b32_e64 v50, v50, 0, s18
  80b8: v_add_f32_e32 v45, v45, v51
  80bc: v_add_f32_e64 v49, 0xbedf2200, v49 clamp             ; 0xbedf2200=-0.4358063f
  80c8: v_cndmask_b32_e32 v47, 0, v48, vcc_lo
  80cc: v_cmp_eq_u32_e32 vcc_lo, 1, v46
  80d0: v_min_f32_e32 v48, 0x3fa32080, v44                   ; 0x3fa32080=1.274429f
  80d8: v_add_f32_e32 v45, v45, v50
  80dc: v_cndmask_b32_e32 v46, 0, v49, vcc_lo
  80e0: v_add_f32_e32 v45, v45, v47
  80e4: s_nop 0
L_80e8:
  80e8: v_and_b32_e32 v43, 1, v43
  80ec: v_add_f32_e64 v47, 0xbf45c100, v48 clamp             ; 0xbf45c100=-0.7724762f
  80f8: v_rcp_f32_e32 v44, v44
  80fc: v_add_f32_e32 v45, v45, v46
  8100: v_cmp_eq_u32_e32 vcc_lo, 1, v43
  8104: v_cndmask_b32_e32 v43, 0, v47, vcc_lo
  8108: v_add_f32_e32 v43, v45, v43
  810c: v_mul_legacy_f32_e32 v48, v43, v44
L_8110:
  8110: s_mov_b32 exec_lo, s21
  8114: v_cndmask_b32_e64 v41, v48, v41, s20
  811c: s_nop 0
L_8120:
  8120: v_mov_b32_e32 v43, v41
  8124: s_nop 0
L_8128:
  8128: s_mov_b32 exec_lo, s40
  812c: s_nop 0
L_8130:
  8130: v_sub_f32_e32 v42, 0, v42
  8134: s_branch -6222                                       ; -> L_2000
L_8138:
  8138: s_cmp_eq_u32 s83, s71
  813c: s_cbranch_scc0 -6968                                 ; -> L_1460
L_8140:
  8140: s_endpgm
