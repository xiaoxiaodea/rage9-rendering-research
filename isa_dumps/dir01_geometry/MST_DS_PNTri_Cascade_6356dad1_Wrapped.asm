; ============================================================================
; SHADER: MST_DS_PNTri_Cascade_6356dad1_Wrapped
; STAGE:  MS | WAVE: 64 | CODE: 0x588..0x1bbc (5684B, header) | INSNS: 1114 | BAD: 0 | CONST_POOL: 16B
; ----------------------------------------------------------------------------
; USED RESOURCES (15 entries):
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x068 (104) reg= 67 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x0d0 (208) reg= 68 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x0f8 (248) reg=214 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x190 (400) reg= 13 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x1b8 (440) reg= 14 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x2c8 (712) reg=  8 stride=48 dw=4
;   uav  root=table        slot= 0 sgpr=s16 tbl_off=0x5d0 (1488) reg=  7 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x000 (  0) reg= 10 stride=68 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x008 (  8) reg= 66 stride=1 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x010 ( 16) reg= 17 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x018 ( 24) reg=  3 stride=64 dw=4
;   cbv  root=table        slot= 1 sgpr=s17 tbl_off=0x020 ( 32) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 2 sgpr=s18 tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   srv  root=descriptor   slot= 3 sgpr=s19 tbl_off=0x000 (  0) reg=  1 stride=1 dw=4
;   cbv  root=constants    slot= 4 sgpr=s21 tbl_off=0x000 (  0) reg=501 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s8..s8 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s8..s8 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s8..s8 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s8..s8 base_reg=21 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s8..s8 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s8..s8 base_reg=15 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s8..s8 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s8..s8 base_reg=18 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s8..s8 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s8..s8 base_reg=20 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s8..s8 base_reg=5 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s8..s8 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s8..s8 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s8..s8 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s8..s8 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s8..s8 base_reg=14 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s8..s8 base_reg=17 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s8..s8 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s8..s8 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s8..s8 base_reg=4 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s8..s8 base_reg=1 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s8..s8 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s16..s16 base_reg=347 tbl_off=0x000
;   slot= 0 type=table          sgpr=s16..s16 base_reg=240 tbl_off=0x008
;   slot= 0 type=table          sgpr=s16..s16 base_reg=241 tbl_off=0x010
;   slot= 0 type=table          sgpr=s16..s16 base_reg=348 tbl_off=0x018
;   slot= 0 type=table          sgpr=s16..s16 base_reg=242 tbl_off=0x020
;   slot= 0 type=table          sgpr=s16..s16 base_reg=5 tbl_off=0x028
;   slot= 0 type=table          sgpr=s16..s16 base_reg=243 tbl_off=0x030
;   slot= 0 type=table          sgpr=s16..s16 base_reg=244 tbl_off=0x038
;   slot= 1 type=table          sgpr=s17..s17 base_reg=0 tbl_off=0x020
;   slot= 1 type=table          sgpr=s17..s17 base_reg=25 tbl_off=0x028
;   slot= 1 type=table          sgpr=s17..s17 base_reg=66 tbl_off=0x008
;   slot= 1 type=table          sgpr=s17..s17 base_reg=17 tbl_off=0x010
;   slot= 1 type=table          sgpr=s17..s17 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s17..s17 base_reg=3 tbl_off=0x018
;   slot= 2 type=table          sgpr=s18..s18 base_reg=4 tbl_off=0x000
;   slot= 3 type=descriptor     sgpr=s19..s20 base_reg=1 tbl_off=0x000
;   slot= 4 type=constants      sgpr=s21..s22 base_reg=501 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s23..s23 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s23, s20
  0018: s_mov_b32 s22, s19
  001c: s_mov_b32 s48, s17
  0020: s_mov_b64 exec, -1
  0024: v_mbcnt_lo_u32_b32 v0, -1, 0
  002c: v_readfirstlane_b32 s0, v5
  0030: s_mov_b32 s17, 0
  0034: s_bfe_u32 s1, s3, 0x40018
  003c: s_and_b32 s24, s21, 0xffff
  0044: v_mbcnt_hi_u32_b32 v0, -1, v0
  004c: s_lshr_b32 s20, s0, 7
  0050: s_add_i32 s4, s24, 1
  0054: v_mov_b32_e32 v2, s24
  0058: v_mov_b32_e32 v1, s4
  005c: v_lshl_add_u32 v0, s1, 6, v0
  0064: s_load_dwordx4 s[0:3], s[16:17], 0x340
  006c: s_mov_b32 s49, 0
  0070: s_load_dwordx4 s[8:11], s[16:17], 0xb20
  0078: s_load_dwordx4 s[12:15], s[48:49], null
  0080: s_load_dwordx4 s[4:7], s[48:49], 96
  0088: s_waitcnt lgkmcnt(0)
  008c: buffer_load_format_x v1, v1, s[0:3], 0 idxen
  0094: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  009c: s_buffer_load_dword s12, s[12:15], 20
  00a4: s_waitcnt lgkmcnt(0)
  00a8: s_mul_i32 s12, s12, 48
  00ac: s_buffer_load_dword s19, s[8:11], s12
  00b4: s_waitcnt vmcnt(1)
  00b8: s_mov_b32 null, 0
  00bc: v_readfirstlane_b32 s8, v1
  00c0: s_waitcnt vmcnt(0)
  00c4: v_readfirstlane_b32 s9, v2
  00c8: s_add_i32 s11, s8, 15
  00cc: s_add_i32 s10, s9, 31
  00d0: s_sub_i32 s11, s11, s9
  00d4: s_lshr_b32 s10, s10, 5
  00d8: s_lshr_b32 s11, s11, 4
  00dc: s_add_i32 s11, s11, s10
  00e0: s_cmp_lt_u32 s20, s11
  00e4: s_cbranch_scc0 11                                    ; -> L_0114
  00e8: s_cmp_lt_u32 s20, s10
  00ec: s_cbranch_scc0 26                                    ; -> L_0158
  00f0: s_add_i32 s8, s24, 3
  00f4: s_mov_b32 s56, 2
  00f8: v_mov_b32_e32 v1, s8
  00fc: buffer_load_format_x v1, v1, s[0:3], 0 idxen
  0104: s_waitcnt vmcnt(0)
  0108: v_readfirstlane_b32 s0, v1
  010c: s_add_i32 s1, s9, s0
  0110: s_branch 27                                          ; -> L_0180
L_0114:
  0114: s_add_i32 s9, s24, 5
  0118: s_sub_i32 s20, s20, s11
  011c: v_mov_b32_e32 v1, s9
  0120: s_add_i32 s9, s24, 2
  0124: s_mov_b32 s56, 4
  0128: v_mov_b32_e32 v2, s9
  012c: buffer_load_format_x v1, v1, s[0:3], 0 idxen
  0134: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  013c: s_waitcnt vmcnt(1)
  0140: v_readfirstlane_b32 s0, v1
  0144: s_waitcnt vmcnt(0)
  0148: v_readfirstlane_b32 s1, v2
  014c: s_add_i32 s1, s1, s0
  0150: s_sub_i32 s1, s1, s8
  0154: s_branch 10                                          ; -> L_0180
L_0158:
  0158: s_add_i32 s11, s24, 4
  015c: s_sub_i32 s20, s20, s10
  0160: v_mov_b32_e32 v1, s11
  0164: s_mov_b32 s56, 3
  0168: buffer_load_format_x v1, v1, s[0:3], 0 idxen
  0170: s_waitcnt vmcnt(0)
  0174: v_readfirstlane_b32 s0, v1
  0178: s_add_i32 s8, s8, s0
  017c: s_sub_i32 s1, s8, s9
L_0180:
  0180: s_load_dwordx4 s[8:11], s[48:49], 0x80
  0188: s_xor_b32 s2, s56, 7
  018c: v_mov_b32_e32 v4, 0
  0190: s_lshl_b32 s2, s20, s2
  0194: v_lshrrev_b32_e32 v1, s56, v0
  0198: s_add_i32 s2, s2, s0
  019c: v_bfe_u32 v2, v0, 0, s56
  01a4: s_sub_i32 s0, s1, s2
  01a8: s_lshr_b32 s1, 0x80, s56
  01b0: v_mov_b32_e32 v3, v4
  01b4: s_min_u32 s57, s0, s1
  01b8: v_mov_b32_e32 v38, v4
  01bc: v_cmp_gt_u32_e64 s[0:1], s57, v1
  01c4: s_and_saveexec_b64 s[50:51], s[0:1]
  01c8: s_cbranch_execz 0x1be                                ; -> L_08c4
  01cc: s_load_dwordx4 s[12:15], s[16:17], 0x1740
  01d4: v_add_nc_u32_e32 v3, s2, v1
  01d8: s_lshl_b32 s2, 10, s56
  01dc: s_mov_b64 s[52:53], exec
  01e0: s_lshr_b32 s2, s2, 3
  01e4: s_waitcnt lgkmcnt(0)
  01e8: buffer_load_format_x v6, v3, s[12:15], 0 idxen
  01f0: s_waitcnt vmcnt(0)
  01f4: v_lshlrev_b32_e32 v3, 2, v6
  01f8: v_lshrrev_b32_e32 v5, 18, v6
  01fc: v_bfe_u32 v38, v6, 18, 2
  0204: v_and_b32_e32 v3, 0xffffc, v3
  020c: v_add_nc_u32_e32 v4, 0x80000, v3
  0214: v_add_nc_u32_e32 v3, s2, v4
  0218: v_cmpx_gt_u32_e32 3, v2
  021c: s_cbranch_execz 0x1a9                                ; -> L_08c4
  0220: s_load_dwordx4 s[28:31], s[48:49], 32
  0228: v_lshrrev_b32_e32 v6, 27, v6
  022c: s_or_b32 s25, s23, 0x10000
  0234: s_lshr_b32 s2, s21, 16
  0238: s_mov_b32 s27, 0x11014fac                            ; 0x11014fac=f16(30.688,0.00061083)
  0240: s_mov_b32 s26, -1
  0244: v_add_lshl_u32 v6, v6, s2, 4
  024c: s_mov_b32 s24, s22
  0250: v_and_b32_e32 v5, 0x1fc, v5
  0258: s_buffer_load_dwordx4 s[12:15], s[24:27], null
  0260: v_cmp_eq_u32_e32 vcc, 1, v2
  0264: s_waitcnt lgkmcnt(0)
  0268: buffer_load_dwordx2 v[6:7], v6, s[28:31], 0 offen offset:12
  0270: s_buffer_load_dwordx2 s[2:3], s[28:31], null
  0278: s_waitcnt lgkmcnt(0)
  027c: s_lshl_b32 s2, s2, 4
  0280: s_lshl_b32 s3, s3, 2
  0284: s_and_b32 s2, s2, 0x1ffff0
  028c: s_or_b32 s2, s2, 12
  0290: s_waitcnt vmcnt(0)
  0294: v_lshlrev_b32_e32 v8, 1, v6
  0298: v_lshrrev_b32_e32 v9, 16, v7
  029c: v_lshlrev_b32_e32 v6, 2, v6
  02a0: v_and_b32_e32 v7, 0xffff, v7
  02a8: v_and_or_b32 v8, v8, 0x10000, v9
  02b4: v_and_or_b32 v6, v6, 0x10000, v7
  02c0: v_lshlrev_b32_e32 v8, 2, v8
  02c4: v_lshlrev_b32_e32 v6, 1, v6
  02c8: v_add3_u32 v5, s2, v5, v8
  02d0: s_add_i32 s2, s2, s3
  02d4: s_lshr_b32 s3, s12, 3
  02d8: s_lshr_b32 s12, s12, 7
  02dc: s_and_b32 s3, s3, 60
  02e0: buffer_load_dword v5, v5, s[28:31], 0 offen
  02e8: s_waitcnt vmcnt(0)
  02ec: v_bfe_u32 v8, v5, 7, 7
  02f4: v_and_b32_e32 v9, 0x7f, v5
  02fc: v_bfe_u32 v5, v5, 14, 7
  0304: v_cndmask_b32_e32 v8, v9, v8, vcc
  0308: v_cmp_eq_u32_e32 vcc, 2, v2
  030c: v_cndmask_b32_e32 v5, v8, v5, vcc
  0310: v_lshlrev_b32_e32 v5, 1, v5
  0314: v_add3_u32 v5, s2, v6, v5
  031c: s_mov_b32 s2, 0x1fffffc
  0324: s_and_b32 s12, s12, s2
  0328: v_and_b32_e32 v6, 0x7ffffffc, v5
  0330: v_lshrrev_b32_e32 v5, 1, v5
  0334: buffer_load_dword v6, v6, s[28:31], 0 offen
  033c: v_and_b32_e32 v5, 1, v5
  0340: v_cmp_eq_u32_e32 vcc, 1, v5
  0344: s_waitcnt vmcnt(0)
  0348: v_and_b32_e32 v7, 0xffff, v6
  0350: v_lshrrev_b32_e32 v6, 16, v6
  0354: v_cndmask_b32_e32 v6, v7, v6, vcc
  0358: v_mad_u32_u24 v5, s3, v6, s12
  0360: s_lshr_b32 s3, s14, 3
  0364: s_lshr_b32 s12, s14, 7
  0368: s_and_b32 s3, s3, 60
  036c: s_and_b32 s2, s12, s2
  0370: buffer_load_dwordx3 v[10:12], v5, s[24:27], 0 offen
  0378: v_lshl_add_u32 v5, v1, 1, v1
  0380: v_mad_u32_u24 v7, s3, v6, s2
  0388: s_and_b32 s12, s14, 15
  038c: s_cmp_lg_u32 s12, 7
  0390: v_add_nc_u32_e32 v5, v2, v5
  0394: s_cbranch_scc1 3                                     ; -> L_03a4
  0398: tbuffer_load_format_xyz v[18:20], v7, s[24:27], 0 format:[BUF_FMT_2_10_10_10_UNORM] offen
  03a0: s_branch 3                                           ; -> L_03b0
L_03a4:
  03a4: buffer_load_dwordx3 v[18:20], v7, s[24:27], 0 offen
  03ac: s_nop 0
L_03b0:
  03b0: s_lshr_b32 s2, s13, 3
  03b4: s_lshr_b32 s3, s13, 7
  03b8: s_and_b32 s2, s2, 60
  03bc: s_and_b32 s3, s3, 0x1fffffc
  03c4: v_mad_u32_u24 v7, s2, v6, s3
  03cc: s_and_b32 s3, s13, 15
  03d0: s_lshr_b32 s2, s19, 16
  03d4: s_cmp_lg_u32 s3, 6
  03d8: s_mov_b32 s19, 0
  03dc: s_cbranch_scc1 3                                     ; -> L_03ec
  03e0: tbuffer_load_format_xy v[15:16], v7, s[24:27], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen
  03e8: s_branch 3                                           ; -> L_03f8
L_03ec:
  03ec: buffer_load_dwordx2 v[15:16], v7, s[24:27], 0 offen
  03f4: s_nop 0
L_03f8:
  03f8: s_lshr_b32 s3, s15, 3
  03fc: s_lshr_b32 s12, s15, 7
  0400: s_load_dwordx4 s[20:23], s[18:19], null
  0408: s_and_b32 s18, s12, 0x1fffffc
  0410: s_and_b32 s30, s3, 60
  0414: s_load_dwordx4 s[40:43], s[16:17], 0x3e0
  041c: v_mad_u32_u24 v6, s30, v6, s18
  0424: s_load_dwordx4 s[12:15], s[16:17], 0x6e0
  042c: s_waitcnt vmcnt(1)
  0430: v_mul_legacy_f32_e32 v7, v19, v19
  0434: s_buffer_load_dwordx4 s[36:39], s[4:7], null
  043c: s_buffer_load_dwordx4 s[32:35], s[4:7], 16
  0444: buffer_load_dwordx2 v[13:14], v6, s[24:27], 0 offen
  044c: s_buffer_load_dwordx4 s[28:31], s[4:7], 32
  0454: v_fmac_f32_e32 v7, v18, v18
  0458: s_buffer_load_dwordx4 s[44:47], s[4:7], 48
  0460: s_lshl_b32 s2, s2, 3
  0464: s_waitcnt lgkmcnt(0)
  0468: s_buffer_load_dword s47, s[8:11], 84
  0470: v_fmac_f32_e32 v7, v20, v20
  0474: s_buffer_load_dwordx4 s[20:23], s[20:23], null
  047c: v_rsq_f32_e32 v9, v7
  0480: s_waitcnt lgkmcnt(0)
  0484: s_buffer_load_dword s21, s[40:43], s2
  048c: s_buffer_load_dwordx2 s[54:55], s[12:15], 0xcc
  0494: s_buffer_load_dwordx2 s[18:19], s[12:15], 0xf4
  049c: v_mul_legacy_f32_e32 v22, v9, v18
  04a0: v_fma_f32 v6, s36, v10, s44
  04a8: v_fma_f32 v8, s37, v10, s45
  04b0: v_fma_f32 v7, s38, v10, s46
  04b8: v_mul_legacy_f32_e32 v21, v9, v19
  04bc: v_mul_legacy_f32_e32 v18, s36, v22
  04c0: v_mul_legacy_f32_e32 v23, s37, v22
  04c4: v_mul_legacy_f32_e32 v24, s38, v22
  04c8: v_fmac_f32_e32 v6, s32, v11
  04cc: v_fmac_f32_e32 v8, s33, v11
  04d0: v_fmac_f32_e32 v7, s34, v11
  04d4: v_mul_legacy_f32_e32 v20, v9, v20
  04d8: v_fmac_f32_e32 v18, s32, v21
  04dc: v_fmac_f32_e32 v23, s33, v21
  04e0: v_fmac_f32_e32 v24, s34, v21
  04e4: s_waitcnt lgkmcnt(0)
  04e8: v_mul_legacy_f32_e64 v19, s20, s55
  04f0: s_mov_b32 null, 0
  04f4: v_cmp_eq_f32_e64 s[2:3], s21, 0
  04fc: v_fmac_f32_e32 v6, s28, v12
  0500: v_fmac_f32_e32 v8, s29, v12
  0504: v_fmac_f32_e32 v7, s30, v12
  0508: v_fmac_f32_e32 v18, s28, v20
  050c: s_and_b64 vcc, exec, s[2:3]
  0510: v_fmac_f32_e32 v23, s29, v20
  0514: v_fmac_f32_e32 v24, s30, v20
  0518: v_mul_legacy_f32_e64 v17, s54, s47
  0520: v_cmp_lg_f32_e64 s[20:21], s21, 0
  0528: s_waitcnt vmcnt(0)
  052c: v_mul_legacy_f32_e64 v9, v19, |v13|
  0534: v_cmp_lt_f32_e64 s[2:3], 0, v13
  053c: s_cbranch_vccnz 34                                   ; -> L_05c8
  0540: s_buffer_load_dwordx4 s[24:27], s[12:15], 0xdc
  0548: s_waitcnt lgkmcnt(0)
  054c: v_add_f32_e32 v13, s25, v16
  0550: v_add_f32_e32 v19, s24, v15
  0554: v_trunc_f32_e32 v25, v13
  0558: v_trunc_f32_e32 v26, v19
  055c: v_sub_f32_e32 v13, v13, v25
  0560: v_sub_f32_e32 v19, v19, v26
  0564: v_mul_legacy_f32_e64 v25, s22, s27
  056c: v_mul_legacy_f32_e64 v26, s22, s26
  0574: v_sin_f32_e32 v13, v13
  0578: v_sin_f32_e32 v19, v19
  057c: v_mul_legacy_f32_e32 v13, v25, v13
  0580: v_mul_legacy_f32_e32 v19, v26, v19
  0584: v_mul_legacy_f32_e32 v25, 0.15915494, v13
  0588: v_mul_legacy_f32_e32 v26, 0.15915494, v19
  058c: v_trunc_f32_e32 v25, v25
  0590: v_trunc_f32_e32 v26, v26
  0594: v_fma_f32 v13, v13, 0.15915494, -v25
  059c: v_fma_f32 v19, v19, 0.15915494, -v26
  05a4: v_sin_f32_e32 v13, v13
  05a8: v_sin_f32_e32 v19, v19
  05ac: v_mul_legacy_f32_e32 v13, s19, v13
  05b0: v_mul_legacy_f32_e32 v19, s19, v19
  05b4: v_mul_legacy_f32_e32 v25, v13, v13
  05b8: v_fmac_f32_e32 v8, v13, v14
  05bc: v_fmac_f32_e32 v6, v19, v14
  05c0: v_fmac_f32_e32 v25, v19, v19
  05c4: v_fmac_f32_e32 v7, v25, v14
L_05c8:
  05c8: s_buffer_load_dwordx4 s[24:27], s[8:11], 0xa0
  05d0: v_mul_legacy_f32_e32 v25, v6, v24
  05d4: v_mul_legacy_f32_e32 v26, v8, v18
  05d8: v_mul_legacy_f32_e32 v13, v7, v23
  05dc: s_buffer_load_dword s46, s[8:11], 0x134
  05e4: s_buffer_load_dwordx4 s[36:39], s[4:7], 64
  05ec: v_fma_f32 v18, v7, v18, -v25
  05f4: v_fma_f32 v23, v6, v23, -v26
  05fc: v_fma_f32 v24, v8, v24, -v13
  0604: s_buffer_load_dwordx4 s[40:43], s[4:7], 0x70
  060c: s_buffer_load_dwordx4 s[28:31], s[4:7], 80
  0614: v_mul_legacy_f32_e32 v26, v18, v18
  0618: v_mul_legacy_f32_e32 v28, s18, v18
  061c: v_min_f32_e32 v19, 0x3ca3d70a, v9                    ; 0x3ca3d70a=0.02f
  0624: v_mul_legacy_f32_e32 v29, s18, v23
  0628: s_buffer_load_dwordx4 s[32:35], s[4:7], 96
  0630: v_fmac_f32_e32 v26, v24, v24
  0634: v_mov_b32_e32 v27, 0x3f666666                        ; 0x3f666666=0.9f
  063c: s_andn2_b64 vcc, exec, s[20:21]
  0640: s_waitcnt lgkmcnt(0)
  0644: v_mul_legacy_f32_e32 v18, s25, v8
  0648: v_fmac_f32_e32 v26, v23, v23
  064c: v_cndmask_b32_e64 v13, 0xbf666666, v27, s[2:3]       ; 0xbf666666=-0.9f
  0658: v_mul_legacy_f32_e32 v27, s18, v24
  065c: v_fma_f32 v18, v6, -s24, -v18
  0664: v_rsq_f32_e32 v26, v26
  0668: v_mul_legacy_f32_e32 v24, s36, v22
  066c: v_mul_legacy_f32_e32 v25, s38, v22
  0670: v_fmac_f32_e64 v18, -v7, s26
  0678: v_fmac_f32_e32 v24, s28, v21
  067c: v_fmac_f32_e32 v25, s30, v21
  0680: v_max_f32_e32 v18, 0x3c23d70a, v18                   ; 0x3c23d70a=0.01f
  0688: v_fmac_f32_e32 v24, s32, v20
  068c: v_fmac_f32_e32 v25, s34, v20
  0690: v_rcp_f32_e32 v18, v18
  0694: v_mul_legacy_f32_e32 v23, v17, v18
  0698: v_fma_f32 v17, s36, v10, s40
  06a0: v_fma_f32 v18, s37, v10, s41
  06a8: v_fma_f32 v10, s38, v10, s42
  06b0: v_max_f32_e32 v31, 0x322bcc77, v23                   ; 0x322bcc77=f16(-17.859,0.19275)
  06b8: v_mul_legacy_f32_e32 v30, v19, v23
  06bc: v_mul_legacy_f32_e32 v23, s37, v22
  06c0: v_fmac_f32_e32 v17, s28, v11
  06c4: v_fmac_f32_e32 v18, s29, v11
  06c8: v_rcp_f32_e32 v31, v31
  06cc: v_max_f32_e64 v32, v30, v30 clamp
  06d4: v_fmac_f32_e32 v10, s30, v11
  06d8: v_fmac_f32_e32 v23, s29, v21
  06dc: v_fmac_f32_e32 v17, s32, v12
  06e0: v_fmac_f32_e32 v18, s33, v12
  06e4: v_fmac_f32_e32 v30, 0.5, v32
  06e8: v_fmac_f32_e32 v10, s34, v12
  06ec: v_mul_legacy_f32_e32 v12, v27, v26
  06f0: v_mul_legacy_f32_e32 v21, v28, v26
  06f4: v_mul_legacy_f32_e32 v26, v29, v26
  06f8: v_mul_legacy_f32_e32 v11, v30, v31
  06fc: v_mul_legacy_f32_e64 v22, s54, s46
  0704: v_fmac_f32_e32 v23, s33, v20
  0708: v_mul_legacy_f32_e32 v11, v13, v11
  070c: v_fmac_f32_e32 v6, v12, v11
  0710: v_fmac_f32_e32 v8, v21, v11
  0714: v_fmac_f32_e32 v7, v26, v11
  0718: s_cbranch_vccnz 34                                   ; -> L_07a4
  071c: s_buffer_load_dwordx4 s[12:15], s[12:15], 0x11c
  0724: s_waitcnt lgkmcnt(0)
  0728: v_add_f32_e32 v21, s13, v16
  072c: v_add_f32_e32 v12, s12, v15
  0730: v_trunc_f32_e32 v15, v21
  0734: v_trunc_f32_e32 v16, v12
  0738: v_sub_f32_e32 v11, v21, v15
  073c: v_sub_f32_e32 v12, v12, v16
  0740: v_mul_legacy_f32_e64 v21, s22, s15
  0748: v_mul_legacy_f32_e64 v15, s22, s14
  0750: v_sin_f32_e32 v11, v11
  0754: v_sin_f32_e32 v12, v12
  0758: v_mul_legacy_f32_e32 v21, v21, v11
  075c: v_mul_legacy_f32_e32 v12, v15, v12
  0760: v_mul_legacy_f32_e32 v15, 0.15915494, v21
  0764: v_mul_legacy_f32_e32 v16, 0.15915494, v12
  0768: v_trunc_f32_e32 v15, v15
  076c: v_trunc_f32_e32 v16, v16
  0770: v_fma_f32 v11, v21, 0.15915494, -v15
  0778: v_fma_f32 v12, v12, 0.15915494, -v16
  0780: v_sin_f32_e32 v11, v11
  0784: v_sin_f32_e32 v12, v12
  0788: v_mul_legacy_f32_e32 v11, s19, v11
  078c: v_mul_legacy_f32_e32 v12, s19, v12
  0790: v_mul_legacy_f32_e32 v15, v11, v11
  0794: v_fmac_f32_e32 v18, v11, v14
  0798: v_fmac_f32_e32 v17, v12, v14
  079c: v_fmac_f32_e32 v15, v12, v12
  07a0: v_fmac_f32_e32 v10, v15, v14
L_07a4:
  07a4: s_load_dwordx4 s[12:15], s[48:49], 64
  07ac: v_mul_legacy_f32_e64 v11, -s25, v18
  07b4: v_mul_legacy_f32_e32 v15, v17, v25
  07b8: v_mul_legacy_f32_e32 v20, v10, v23
  07bc: v_mul_legacy_f32_e64 v16, -s25, v8
  07c4: v_lshlrev_b32_e32 v5, 4, v5
  07c8: v_fmac_f32_e64 v11, -s24, v17
  07d0: v_fma_f32 v12, v10, v24, -v15
  07d8: v_mul_legacy_f32_e32 v15, v18, v24
  07dc: v_fma_f32 v14, v18, v25, -v20
  07e4: v_fmac_f32_e64 v16, -s24, v6
  07ec: v_fmac_f32_e64 v11, -s26, v10
  07f4: v_mul_legacy_f32_e32 v21, v12, v12
  07f8: v_fma_f32 v15, v17, v23, -v15
  0800: v_fmac_f32_e64 v16, -s26, v7
  0808: v_max_f32_e32 v11, 0x3c23d70a, v11                   ; 0x3c23d70a=0.01f
  0810: v_fmac_f32_e32 v21, v14, v14
  0814: v_mul_legacy_f32_e32 v14, s18, v14
  0818: s_waitcnt lgkmcnt(0)
  081c: s_buffer_load_dword s2, s[12:15], 72
  0824: v_rcp_f32_e32 v11, v11
  0828: v_fmac_f32_e32 v21, v15, v15
  082c: v_mul_legacy_f32_e32 v15, s18, v15
  0830: v_mul_legacy_f32_e32 v22, v22, v11
  0834: v_max_f32_e32 v11, 0x322bcc77, v22                   ; 0x322bcc77=f16(-17.859,0.19275)
  083c: v_mul_legacy_f32_e32 v19, v19, v22
  0840: s_waitcnt lgkmcnt(0)
  0844: v_mul_legacy_f32_e64 v20, s2, s47
  084c: v_rcp_f32_e32 v11, v11
  0850: v_max_f32_e64 v22, v19, v19 clamp
  0858: v_rcp_f32_e32 v23, v20
  085c: v_fmac_f32_e32 v19, 0.5, v22
  0860: v_rsq_f32_e32 v20, v21
  0864: v_mul_legacy_f32_e32 v11, v19, v11
  0868: v_mul_legacy_f32_e32 v19, s18, v12
  086c: v_mul_legacy_f32_e32 v16, v16, v23
  0870: v_mul_legacy_f32_e32 v11, v13, v11
  0874: v_max_f32_e32 v16, v16, v9
  0878: v_mul_legacy_f32_e32 v13, v15, v20
  087c: v_mul_legacy_f32_e32 v12, v19, v20
  0880: v_mul_legacy_f32_e32 v14, v14, v20
  0884: v_mov_b32_e32 v15, 1.0
  0888: v_rcp_f32_e32 v16, v16
  088c: v_add_nc_u32_e32 v19, 0x600, v5
  0894: v_fmac_f32_e32 v10, v13, v11
  0898: v_fmac_f32_e32 v17, v14, v11
  089c: v_fmac_f32_e32 v18, v12, v11
  08a0: ds_write2_b32 v19, v6, v8 offset1:1
  08a8: v_mul_legacy_f32_e32 v9, v9, v16
  08ac: ds_write2_b32 v5, v10, v15 offset0:2 offset1:3
  08b4: ds_write2_b32 v19, v7, v9 offset0:2 offset1:3
  08bc: ds_write2_b32 v5, v17, v18 offset1:1
L_08c4:
  08c4: s_mov_b64 exec, s[50:51]
  08c8: s_waitcnt lgkmcnt(0)
  08cc: s_barrier
  08d0: s_lshl_b32 s38, s57, s56
  08d4: s_and_saveexec_b64 s[36:37], s[0:1]
  08d8: s_cbranch_execz 0x30f                                ; -> L_1518
  08dc: v_lshlrev_b32_e32 v7, 4, v1
  08e0: s_buffer_load_dwordx4 s[12:15], s[4:7], null
  08e8: s_buffer_load_dwordx4 s[24:27], s[4:7], 32
  08f0: s_buffer_load_dwordx4 s[0:3], s[4:7], 16
  08f8: s_buffer_load_dwordx4 s[28:31], s[4:7], 48
  0900: v_lshl_add_u32 v40, v1, 5, v7
  0908: s_load_dwordx4 s[4:7], s[16:17], 0x640
  0910: v_add_nc_u32_e32 v5, 0x600, v40
  0918: v_add_nc_u32_e32 v8, 0x610, v40
  0920: v_add_nc_u32_e32 v9, 0x618, v40
  0928: v_add_nc_u32_e32 v12, 0x620, v40
  0930: ds_read_b32 v7, v40 offset:1544
  0938: ds_read2_b32 v[5:6], v5 offset1:1
  0940: ds_read2_b32 v[10:11], v8 offset1:1
  0948: ds_read2_b32 v[8:9], v9 offset1:4
  0950: ds_read2_b32 v[12:13], v12 offset1:1
  0958: s_waitcnt lgkmcnt(0)
  095c: s_buffer_load_dwordx4 s[32:35], s[4:7], 0x3b0
  0964: s_buffer_load_dwordx4 s[20:23], s[8:11], 0xc0
  096c: s_load_dwordx4 s[16:19], s[16:17], 0x1a0
  0974: v_sub_f32_e32 v25, v5, v10
  0978: v_sub_f32_e32 v35, v7, v9
  097c: v_sub_f32_e32 v29, v7, v8
  0980: v_sub_f32_e32 v34, v6, v13
  0984: v_sub_f32_e32 v27, v6, v11
  0988: v_sub_f32_e32 v36, v5, v12
  098c: v_mul_legacy_f32_e32 v15, v35, v25
  0990: v_sub_f32_e32 v18, v13, v6
  0994: v_mul_legacy_f32_e32 v14, v34, v29
  0998: v_sub_f32_e32 v37, v13, v11
  099c: v_sub_f32_e32 v42, v11, v6
  09a0: v_fma_f32 v31, v36, v29, -v15
  09a8: v_sub_f32_e32 v15, v10, v12
  09ac: v_fma_f32 v30, v35, v27, -v14
  09b4: v_sub_f32_e32 v14, v11, v13
  09b8: v_sub_f32_e32 v39, v12, v10
  09bc: v_mul_legacy_f32_e32 v28, v31, v18
  09c0: v_mul_legacy_f32_e32 v33, v31, v27
  09c4: v_sub_f32_e32 v43, v10, v5
  09c8: v_mul_legacy_f32_e32 v16, v31, v14
  09cc: v_mul_legacy_f32_e32 v14, v31, v34
  09d0: v_mul_legacy_f32_e32 v44, v31, v42
  09d4: v_sub_f32_e32 v41, v9, v8
  09d8: v_fma_f32 v23, 2.0, v12, v5
  09e0: v_fmac_f32_e32 v16, v30, v15
  09e4: v_sub_f32_e32 v15, v12, v5
  09e8: v_fmac_f32_e32 v14, v30, v36
  09ec: v_fma_f32 v24, 2.0, v13, v6
  09f4: v_fma_f32 v26, 2.0, v9, v7
  09fc: v_fmac_f32_e32 v33, v30, v25
  0a00: v_fmac_f32_e32 v28, v30, v15
  0a04: v_mul_legacy_f32_e32 v15, v36, v27
  0a08: v_fmac_f32_e32 v44, v30, v43
  0a0c: v_sub_f32_e32 v45, v8, v7
  0a10: v_fma_f32 v17, 2.0, v10, v12
  0a18: v_fma_f32 v18, 2.0, v11, v13
  0a20: v_fma_f32 v32, v34, v25, -v15
  0a28: v_sub_f32_e32 v15, v8, v9
  0a2c: v_fma_f32 v20, 2.0, v8, v9
  0a34: v_fma_f32 v19, 2.0, v12, v10
  0a3c: v_fma_f32 v21, 2.0, v13, v11
  0a44: v_fmac_f32_e32 v14, v32, v35
  0a48: v_fmac_f32_e32 v16, v32, v15
  0a4c: v_sub_f32_e32 v15, v9, v7
  0a50: v_fma_f32 v22, 2.0, v9, v8
  0a58: v_fmac_f32_e32 v33, v32, v29
  0a5c: v_fma_f32 v29, 2.0, v10, v5
  0a64: v_fmac_f32_e64 v23, -v14, v30
  0a6c: v_fmac_f32_e32 v28, v32, v15
  0a70: v_mul_legacy_f32_e32 v15, v31, v37
  0a74: v_fmac_f32_e64 v24, -v14, v31
  0a7c: v_fmac_f32_e64 v26, -v14, v32
  0a84: v_fma_f32 v14, 2.0, v5, v12
  0a8c: v_fmac_f32_e32 v44, v32, v45
  0a90: v_fmac_f32_e32 v15, v30, v39
  0a94: v_fma_f32 v25, 2.0, v5, v10
  0a9c: v_fma_f32 v27, 2.0, v6, v11
  0aa4: v_fmac_f32_e64 v19, -v16, v30
  0aac: v_fmac_f32_e64 v21, -v16, v31
  0ab4: v_fmac_f32_e32 v15, v32, v41
  0ab8: v_fmac_f32_e64 v22, -v16, v32
  0ac0: v_fma_f32 v16, 2.0, v7, v9
  0ac8: v_fmac_f32_e64 v14, -v28, v30
  0ad0: v_fmac_f32_e64 v25, -v44, v30
  0ad8: v_fmac_f32_e64 v17, -v15, v30
  0ae0: v_fmac_f32_e64 v29, -v33, v30
  0ae8: v_fma_f32 v30, 2.0, v11, v6
  0af0: v_fmac_f32_e64 v18, -v15, v31
  0af8: v_fmac_f32_e64 v20, -v15, v32
  0b00: v_fma_f32 v15, 2.0, v6, v13
  0b08: v_fmac_f32_e64 v16, -v28, v32
  0b10: v_fmac_f32_e64 v27, -v44, v31
  0b18: v_fmac_f32_e64 v30, -v33, v31
  0b20: v_add_f32_e32 v46, v11, v6
  0b24: v_fmac_f32_e64 v15, -v28, v31
  0b2c: v_fma_f32 v28, 2.0, v7, v8
  0b34: v_fma_f32 v31, 2.0, v8, v7
  0b3c: v_add_f32_e64 v50, v13, v11 div:2
  0b44: v_add_f32_e32 v47, v46, v13
  0b48: s_waitcnt lgkmcnt(0)
  0b4c: v_sub_f32_e64 v51, s28, s32
  0b54: v_fmac_f32_e64 v28, -v44, v32
  0b5c: v_fmac_f32_e64 v31, -v33, v32
  0b64: v_add_f32_e32 v32, v19, v17
  0b68: v_add_f32_e32 v44, v10, v5
  0b6c: v_mul_legacy_f32_e32 v47, 0x3eaaaaab, v47            ; 0x3eaaaaab=0.3333333f
  0b74: v_add_f32_e64 v53, v13, v6 div:2
  0b7c: v_mul_legacy_f32_e32 v36, v36, v36
  0b80: v_add_f32_e32 v32, v32, v23
  0b84: v_add_f32_e32 v33, v44, v12
  0b88: v_fmac_f32_e32 v36, v34, v34
  0b8c: v_add_f32_e32 v32, v32, v14
  0b90: v_mul_legacy_f32_e32 v33, 0x3eaaaaab, v33            ; 0x3eaaaaab=0.3333333f
  0b98: v_mul_legacy_f32_e32 v34, 0.5, v44
  0b9c: v_mul_legacy_f32_e32 v44, 0.5, v46
  0ba0: v_fmac_f32_e32 v36, v35, v35
  0ba4: v_add_f32_e32 v32, v32, v25
  0ba8: v_mul_legacy_f32_e32 v46, s12, v34
  0bac: v_sqrt_f32_e32 v36, v36
  0bb0: v_add_f32_e32 v32, v32, v29
  0bb4: v_fmac_f32_e32 v46, s0, v44
  0bb8: v_fma_f32 v33, 0x3d638e39, v32, -v33                 ; 0x3d638e39=0.05555556f
  0bc4: v_mul_legacy_f32_e32 v32, 0x3d638e39, v32            ; 0x3d638e39=0.05555556f
  0bcc: v_fmac_f32_e32 v32, 0.5, v33
  0bd0: v_add_f32_e32 v33, v21, v18
  0bd4: v_add_f32_e32 v33, v33, v24
  0bd8: v_add_f32_e32 v33, v33, v15
  0bdc: v_add_f32_e32 v33, v33, v27
  0be0: v_add_f32_e32 v33, v33, v30
  0be4: v_fma_f32 v47, 0x3d638e39, v33, -v47                 ; 0x3d638e39=0.05555556f
  0bf0: v_mul_legacy_f32_e32 v33, 0x3d638e39, v33            ; 0x3d638e39=0.05555556f
  0bf8: v_fmac_f32_e32 v33, 0.5, v47
  0bfc: v_add_f32_e64 v47, v12, v10 div:2
  0c04: v_mul_legacy_f32_e32 v48, s12, v47
  0c08: v_mul_legacy_f32_e32 v49, s13, v47
  0c0c: v_mul_legacy_f32_e32 v47, s14, v47
  0c10: v_fmac_f32_e32 v48, s0, v50
  0c14: v_fmac_f32_e32 v49, s1, v50
  0c18: v_fmac_f32_e32 v47, s2, v50
  0c1c: v_add_f32_e64 v50, v9, v8 div:2
  0c24: v_fmac_f32_e32 v48, s24, v50
  0c28: v_fmac_f32_e32 v49, s25, v50
  0c2c: v_fmac_f32_e32 v47, s26, v50
  0c30: v_sub_f32_e64 v50, s29, s33
  0c38: v_add_f32_e32 v48, v51, v48
  0c3c: v_add_f32_e32 v49, v50, v49
  0c40: v_subrev_f32_e32 v48, s20, v48
  0c44: v_subrev_f32_e32 v49, s21, v49
  0c48: v_mul_legacy_f32_e32 v49, v49, v49
  0c4c: v_fmac_f32_e32 v49, v48, v48
  0c50: v_mul_legacy_f32_e32 v48, v39, v39
  0c54: v_fmac_f32_e32 v48, v37, v37
  0c58: v_sub_f32_e64 v37, s30, s34
  0c60: v_fmac_f32_e32 v48, v41, v41
  0c64: v_add_f32_e32 v39, v37, v47
  0c68: v_add_f32_e32 v41, v8, v7
  0c6c: v_sqrt_f32_e32 v48, v48
  0c70: v_subrev_f32_e32 v39, s22, v39
  0c74: v_add_f32_e32 v47, v41, v9
  0c78: v_mul_legacy_f32_e32 v41, 0.5, v41
  0c7c: v_fmac_f32_e32 v49, v39, v39
  0c80: v_add_f32_e32 v39, v22, v20
  0c84: v_mul_legacy_f32_e32 v47, 0x3eaaaaab, v47            ; 0x3eaaaaab=0.3333333f
  0c8c: v_fmac_f32_e32 v46, s24, v41
  0c90: v_add_f32_e32 v39, v39, v26
  0c94: v_add_f32_e32 v35, v51, v46
  0c98: v_add_f32_e32 v39, v39, v16
  0c9c: v_subrev_f32_e32 v35, s20, v35
  0ca0: v_add_f32_e32 v39, v39, v28
  0ca4: v_add_f32_e32 v39, v39, v31
  0ca8: v_fma_f32 v47, 0x3d638e39, v39, -v47                 ; 0x3d638e39=0.05555556f
  0cb4: v_mul_legacy_f32_e32 v39, 0x3d638e39, v39            ; 0x3d638e39=0.05555556f
  0cbc: v_fmac_f32_e32 v39, 0.5, v47
  0cc0: v_rsq_f32_e32 v47, v49
  0cc4: v_mul_legacy_f32_e32 v47, v48, v47
  0cc8: v_add_f32_e64 v48, v12, v5 div:2
  0cd0: v_mul_legacy_f32_e32 v49, s12, v48
  0cd4: v_mul_legacy_f32_e32 v52, s13, v48
  0cd8: v_mul_legacy_f32_e32 v48, s14, v48
  0cdc: v_fmac_f32_e32 v49, s0, v53
  0ce0: v_fmac_f32_e32 v52, s1, v53
  0ce4: v_fmac_f32_e32 v48, s2, v53
  0ce8: v_add_f32_e64 v53, v9, v7 div:2
  0cf0: v_fmac_f32_e32 v52, s25, v53
  0cf4: v_fmac_f32_e32 v49, s24, v53
  0cf8: v_fmac_f32_e32 v48, s26, v53
  0cfc: v_add_f32_e32 v52, v50, v52
  0d00: v_add_f32_e32 v49, v51, v49
  0d04: v_and_b32_e32 v51, 2, v38
  0d08: v_subrev_f32_e32 v52, s21, v52
  0d0c: v_subrev_f32_e32 v49, s20, v49
  0d10: v_mul_legacy_f32_e32 v52, v52, v52
  0d14: v_fmac_f32_e32 v52, v49, v49
  0d18: v_mul_legacy_f32_e32 v49, s13, v34
  0d1c: v_mul_legacy_f32_e32 v34, s14, v34
  0d20: v_fmac_f32_e32 v49, s1, v44
  0d24: v_fmac_f32_e32 v34, s2, v44
  0d28: v_add_f32_e32 v44, v37, v48
  0d2c: s_buffer_load_dwordx2 s[0:1], s[4:7], 0x368
  0d34: s_mov_b64 s[6:7], exec
  0d38: v_fmac_f32_e32 v49, s25, v41
  0d3c: v_fmac_f32_e32 v34, s26, v41
  0d40: v_subrev_f32_e32 v44, s22, v44
  0d44: v_add_f32_e32 v41, v50, v49
  0d48: v_add_f32_e32 v34, v37, v34
  0d4c: v_fmac_f32_e32 v52, v44, v44
  0d50: v_subrev_f32_e32 v37, s21, v41
  0d54: v_subrev_f32_e32 v34, s22, v34
  0d58: v_mul_legacy_f32_e32 v37, v37, v37
  0d5c: v_fmac_f32_e32 v37, v35, v35
  0d60: v_mul_legacy_f32_e32 v35, v43, v43
  0d64: v_fmac_f32_e32 v37, v34, v34
  0d68: v_fmac_f32_e32 v35, v42, v42
  0d6c: v_rsq_f32_e32 v34, v52
  0d70: v_fmac_f32_e32 v35, v45, v45
  0d74: v_sqrt_f32_e32 v35, v35
  0d78: v_mul_legacy_f32_e32 v34, v36, v34
  0d7c: v_rsq_f32_e32 v36, v37
  0d80: v_mul_legacy_f32_e32 v34, 0x3d2aaaab, v34            ; 0x3d2aaaab=0.04166667f
  0d88: s_waitcnt lgkmcnt(0)
  0d8c: v_mul_legacy_f32_e32 v34, s0, v34
  0d90: v_mul_legacy_f32_e32 v35, v35, v36
  0d94: v_mul_legacy_f32_e32 v36, 0x3d2aaaab, v47            ; 0x3d2aaaab=0.04166667f
  0d9c: v_med3_f32 v50, v34, 1.0, s1
  0da4: v_mul_legacy_f32_e32 v35, 0x3d2aaaab, v35            ; 0x3d2aaaab=0.04166667f
  0dac: v_mul_legacy_f32_e32 v36, s0, v36
  0db0: v_mul_legacy_f32_e32 v35, s0, v35
  0db4: v_med3_f32 v48, v36, 1.0, s1
  0dbc: v_med3_f32 v49, v35, 1.0, s1
  0dc4: ds_read2_b32 v[36:37], v40 offset1:1
  0dcc: ds_read2_b32 v[34:35], v40 offset0:2 offset1:3
  0dd4: ds_read2_b32 v[46:47], v40 offset0:4 offset1:5
  0ddc: ds_read2_b32 v[44:45], v40 offset0:6 offset1:7
  0de4: ds_read2_b32 v[42:43], v40 offset0:8 offset1:9
  0dec: ds_read2_b32 v[40:41], v40 offset0:10 offset1:11
  0df4: v_cmpx_eq_u32_e32 0, v51
  0df8: s_cbranch_execz 0x143                                ; -> L_1308
  0dfc: v_and_b32_e32 v38, 1, v38
  0e00: v_max3_f32 v51, v48, v50, v49
  0e08: v_med3_f32 v50, v50, 1.0, 0x427c0000                 ; 0x427c0000=63f
  0e14: v_med3_f32 v48, v48, 1.0, 0x427c0000                 ; 0x427c0000=63f
  0e20: s_mov_b64 s[0:1], exec
  0e24: v_cmp_eq_u32_e32 vcc, 1, v38
  0e28: v_med3_f32 v38, v49, 1.0, 0x427c0000                 ; 0x427c0000=63f
  0e34: v_fma_f32 v49, v50, 0.5, 0.5
  0e3c: v_fma_f32 v48, v48, 0.5, 0.5
  0e44: v_cndmask_b32_e32 v50, 1.0, v51, vcc
  0e48: v_cndmask_b32_e64 v51, 1.0, 0x3f8020c5, vcc          ; 0x3f8020c5=1.001f
  0e54: v_fma_f32 v38, v38, 0.5, 0.5
  0e5c: v_cndmask_b32_e32 v49, 1.0, v49, vcc
  0e60: v_cndmask_b32_e32 v48, 1.0, v48, vcc
  0e64: v_med3_f32 v51, v50, v51, 0x427c0000                 ; 0x427c0000=63f
  0e70: v_cndmask_b32_e32 v50, 1.0, v38, vcc
  0e74: v_ceil_f32_e32 v53, v49
  0e78: v_ceil_f32_e32 v55, v48
  0e7c: v_floor_f32_e32 v52, v49
  0e80: v_add_f32_e64 v38, v51, 1.0 div:2
  0e88: v_ceil_f32_e32 v54, v50
  0e8c: v_floor_f32_e32 v57, v50
  0e90: v_floor_f32_e32 v58, v48
  0e94: v_cvt_i32_f32_e32 v51, v53
  0e98: v_ceil_f32_e32 v56, v38
  0e9c: v_floor_f32_e32 v59, v38
  0ea0: v_cvt_i32_f32_e32 v60, v54
  0ea4: v_cvt_i32_f32_e32 v62, v55
  0ea8: v_cvt_i32_f32_e32 v61, v56
  0eac: v_cmpx_eq_f32_e32 v53, v52
  0eb0: v_add_nc_u32_e32 v51, 1, v51
  0eb4: s_andn2_b64 exec, s[0:1], exec
  0eb8: s_cbranch_execz 20                                   ; -> L_0f0c
  0ebc: s_mov_b64 s[2:3], exec
  0ec0: v_cmpx_eq_f32_e32 1.0, v52
  0ec4: v_mov_b32_e32 v51, 0
  0ec8: s_andn2_b64 exec, s[2:3], exec
  0ecc: s_cbranch_execz 15                                   ; -> L_0f0c
  0ed0: v_cvt_i32_f32_e32 v51, v52
  0ed4: s_mov_b64 s[4:5], exec
  0ed8: v_add_nc_u32_e32 v51, -1, v51
  0edc: v_ffbh_u32_e32 v63, v51
  0ee0: v_cmp_ne_u32_e32 vcc, 0, v51
  0ee4: v_cndmask_b32_e32 v63, 32, v63, vcc
  0ee8: v_sub_nc_u32_e32 v63, 31, v63
  0eec: v_cmpx_lt_i32_e32 -1, v63
  0ef0: v_lshlrev_b32_e64 v63, v63, 1
  0ef8: v_not_b32_e32 v63, v63
  0efc: v_and_b32_e32 v51, v51, v63
  0f00: s_mov_b64 exec, s[4:5]
  0f04: v_lshl_or_b32 v51, v51, 1, 1
L_0f0c:
  0f0c: s_mov_b64 exec, s[0:1]
  0f10: s_mov_b64 s[0:1], exec
  0f14: v_cmpx_eq_f32_e32 v54, v57
  0f18: v_add_nc_u32_e32 v60, 1, v60
  0f1c: s_andn2_b64 exec, s[0:1], exec
  0f20: s_cbranch_execz 20                                   ; -> L_0f74
  0f24: s_mov_b64 s[2:3], exec
  0f28: v_cmpx_eq_f32_e32 1.0, v57
  0f2c: v_mov_b32_e32 v60, 0
  0f30: s_andn2_b64 exec, s[2:3], exec
  0f34: s_cbranch_execz 15                                   ; -> L_0f74
  0f38: v_cvt_i32_f32_e32 v60, v57
  0f3c: s_mov_b64 s[4:5], exec
  0f40: v_add_nc_u32_e32 v60, -1, v60
  0f44: v_ffbh_u32_e32 v63, v60
  0f48: v_cmp_ne_u32_e32 vcc, 0, v60
  0f4c: v_cndmask_b32_e32 v63, 32, v63, vcc
  0f50: v_sub_nc_u32_e32 v63, 31, v63
  0f54: v_cmpx_lt_i32_e32 -1, v63
  0f58: v_lshlrev_b32_e64 v63, v63, 1
  0f60: v_not_b32_e32 v63, v63
  0f64: v_and_b32_e32 v60, v60, v63
  0f68: s_mov_b64 exec, s[4:5]
  0f6c: v_lshl_or_b32 v60, v60, 1, 1
L_0f74:
  0f74: s_mov_b64 exec, s[0:1]
  0f78: s_mov_b64 s[0:1], exec
  0f7c: v_cmpx_eq_f32_e32 v55, v58
  0f80: v_add_nc_u32_e32 v62, 1, v62
  0f84: s_andn2_b64 exec, s[0:1], exec
  0f88: s_cbranch_execz 20                                   ; -> L_0fdc
  0f8c: s_mov_b64 s[2:3], exec
  0f90: v_cmpx_eq_f32_e32 1.0, v58
  0f94: v_mov_b32_e32 v62, 0
  0f98: s_andn2_b64 exec, s[2:3], exec
  0f9c: s_cbranch_execz 15                                   ; -> L_0fdc
  0fa0: v_cvt_i32_f32_e32 v62, v58
  0fa4: s_mov_b64 s[4:5], exec
  0fa8: v_add_nc_u32_e32 v62, -1, v62
  0fac: v_ffbh_u32_e32 v63, v62
  0fb0: v_cmp_ne_u32_e32 vcc, 0, v62
  0fb4: v_cndmask_b32_e32 v63, 32, v63, vcc
  0fb8: v_sub_nc_u32_e32 v63, 31, v63
  0fbc: v_cmpx_lt_i32_e32 -1, v63
  0fc0: v_lshlrev_b32_e64 v63, v63, 1
  0fc8: v_not_b32_e32 v63, v63
  0fcc: v_and_b32_e32 v62, v62, v63
  0fd0: s_mov_b64 exec, s[4:5]
  0fd4: v_lshl_or_b32 v62, v62, 1, 1
L_0fdc:
  0fdc: s_mov_b64 exec, s[0:1]
  0fe0: s_mov_b64 s[0:1], exec
  0fe4: v_cmpx_eq_f32_e32 v56, v59
  0fe8: v_add_nc_u32_e32 v61, 1, v61
  0fec: s_andn2_b64 exec, s[0:1], exec
  0ff0: s_cbranch_execz 20                                   ; -> L_1044
  0ff4: s_mov_b64 s[2:3], exec
  0ff8: v_cmpx_eq_f32_e32 1.0, v59
  0ffc: v_mov_b32_e32 v61, 0
  1000: s_andn2_b64 exec, s[2:3], exec
  1004: s_cbranch_execz 15                                   ; -> L_1044
  1008: v_cvt_i32_f32_e32 v61, v59
  100c: s_mov_b64 s[4:5], exec
  1010: v_add_nc_u32_e32 v61, -1, v61
  1014: v_ffbh_u32_e32 v63, v61
  1018: v_cmp_ne_u32_e32 vcc, 0, v61
  101c: v_cndmask_b32_e32 v63, 32, v63, vcc
  1020: v_sub_nc_u32_e32 v63, 31, v63
  1024: v_cmpx_lt_i32_e32 -1, v63
  1028: v_lshlrev_b32_e64 v63, v63, 1
  1030: v_not_b32_e32 v63, v63
  1034: v_and_b32_e32 v61, v61, v63
  1038: s_mov_b64 exec, s[4:5]
  103c: v_lshl_or_b32 v61, v61, 1, 1
L_1044:
  1044: s_mov_b64 exec, s[0:1]
  1048: v_lshlrev_b32_e32 v64, 3, v4
  104c: v_lshlrev_b32_e32 v63, 1, v2
  1050: v_and_b32_e32 v4, 0x1ffffc, v4
  1058: v_add_f32_e32 v55, v55, v55
  105c: v_add_f32_e32 v54, v54, v54
  1060: v_and_b32_e32 v64, 24, v64
  1064: v_lshl_add_u32 v63, v2, 3, v63
  106c: v_add_f32_e32 v53, v53, v53
  1070: v_cvt_i32_f32_e32 v55, v55
  1074: v_add_f32_e32 v56, v56, v56
  1078: v_cvt_i32_f32_e32 v54, v54
  107c: v_add_nc_u32_e32 v65, v64, v63
  1080: v_cvt_i32_f32_e32 v53, v53
  1084: v_add_nc_u32_e32 v55, -1, v55
  1088: v_cvt_i32_f32_e32 v56, v56
  108c: v_add_nc_u32_e32 v54, -1, v54
  1090: v_lshrrev_b32_e32 v63, 3, v65
  1094: v_add_nc_u32_e32 v53, -1, v53
  1098: s_mov_b64 s[12:13], exec
  109c: v_add_nc_u32_e32 v56, -1, v56
  10a0: v_cvt_f32_i32_e32 v54, v54
  10a4: v_and_b32_e32 v63, 0x1ffffffc, v63
  10ac: v_cvt_f32_i32_e32 v53, v53
  10b0: v_cvt_f32_i32_e32 v56, v56
  10b4: v_add_nc_u32_e32 v4, v63, v4
  10b8: v_rcp_iflag_f32_e32 v56, v56
  10bc: buffer_load_dwordx2 v[63:64], v4, s[16:19], 0 offen
  10c4: v_add_f32_e32 v4, v52, v52
  10c8: v_add_f32_e32 v52, v57, v57
  10cc: v_add_f32_e32 v57, v58, v58
  10d0: v_add_f32_e32 v58, v59, v59
  10d4: v_sub_nc_u32_e32 v59, 0, v65
  10d8: v_cvt_i32_f32_e32 v4, v4
  10dc: v_cvt_i32_f32_e32 v52, v52
  10e0: v_cvt_i32_f32_e32 v57, v57
  10e4: v_cvt_i32_f32_e32 v58, v58
  10e8: v_and_b32_e32 v59, 30, v59
  10ec: v_add_nc_u32_e32 v4, -1, v4
  10f0: v_add_nc_u32_e32 v52, -1, v52
  10f4: v_add_nc_u32_e32 v57, -1, v57
  10f8: v_add_nc_u32_e32 v58, -1, v58
  10fc: v_cvt_f32_i32_e32 v4, v4
  1100: v_cvt_f32_i32_e32 v52, v52
  1104: v_cvt_f32_i32_e32 v57, v57
  1108: v_cvt_f32_i32_e32 v66, v58
  110c: v_and_b32_e32 v58, 30, v65
  1110: v_rcp_iflag_f32_e32 v65, v53
  1114: v_mov_b32_e32 v53, 0.5
  1118: v_rcp_iflag_f32_e32 v57, v57
  111c: v_cmp_ne_u32_e32 vcc, 0, v58
  1120: s_waitcnt vmcnt(0)
  1124: v_lshlrev_b32_e32 v59, v59, v64
  1128: v_cvt_f32_i32_e32 v64, v55
  112c: v_lshrrev_b32_e32 v55, v58, v63
  1130: v_rcp_iflag_f32_e32 v58, v4
  1134: v_cndmask_b32_e32 v63, 0, v59, vcc
  1138: v_rcp_iflag_f32_e32 v59, v52
  113c: v_or_b32_e32 v4, v63, v55
  1140: v_rcp_iflag_f32_e32 v55, v66
  1144: v_rcp_iflag_f32_e32 v66, v54
  1148: v_rcp_iflag_f32_e32 v63, v64
  114c: v_and_b32_e32 v54, 7, v4
  1150: v_bfe_u32 v52, v4, 8, 2
  1158: v_bfe_u32 v64, v4, 3, 4
  1160: v_cmp_eq_u32_e32 vcc, 0, v54
  1164: v_cndmask_b32_e32 v67, 3, v52, vcc
  1168: v_cmpx_gt_u32_e32 9, v64
  116c: s_cbranch_execz 44                                   ; -> L_1220
  1170: v_cmp_eq_u32_e64 s[2:3], 1, v67
  1178: v_cmp_eq_u32_e64 s[0:1], 2, v67
  1180: v_cmp_eq_u32_e32 vcc, 3, v67
  1184: v_lshrrev_b32_e32 v4, 7, v4
  1188: v_cndmask_b32_e64 v51, v51, v60, s[2:3]
  1190: v_cndmask_b32_e64 v53, v58, v59, s[2:3]
  1198: v_cndmask_b32_e64 v49, v49, v50, s[2:3]
  11a0: v_and_b32_e32 v4, 1, v4
  11a4: v_cndmask_b32_e64 v51, v51, v62, s[0:1]
  11ac: v_cndmask_b32_e64 v50, v53, v57, s[0:1]
  11b4: v_cndmask_b32_e64 v48, v49, v48, s[0:1]
  11bc: v_cndmask_b32_e32 v51, v51, v61, vcc
  11c0: v_cndmask_b32_e32 v49, v50, v55, vcc
  11c4: v_cndmask_b32_e32 v48, v48, v38, vcc
  11c8: v_cmp_gt_i32_e64 s[4:5], v64, v51
  11d0: v_cndmask_b32_e64 v51, v65, v66, s[2:3]
  11d8: v_fract_f32_e32 v48, v48
  11dc: v_subrev_co_ci_u32_e64 v53, s[2:3], 0, v64, s[4:5]
  11e4: v_cndmask_b32_e64 v51, v51, v63, s[0:1]
  11ec: v_cvt_f32_u32_e32 v50, v53
  11f0: v_cndmask_b32_e32 v51, v51, v56, vcc
  11f4: v_cvt_f32_ubyte0_e32 v53, v64
  11f8: v_cmp_eq_u32_e32 vcc, 1, v4
  11fc: v_mul_legacy_f32_e32 v57, v50, v49
  1200: v_fma_f32 v49, -v50, v49, 1.0
  1208: v_fma_f32 v51, v51, v53, -v57
  1210: v_fmac_f32_e32 v57, v51, v48
  1214: v_fmac_f32_e64 v49, -v51, v48
  121c: v_cndmask_b32_e32 v53, v57, v49, vcc
L_1220:
  1220: s_mov_b64 exec, s[12:13]
  1224: s_mov_b64 s[0:1], exec
  1228: v_cmpx_eq_u32_e32 0, v54
  122c: s_cbranch_execz 13                                   ; -> L_1264
  1230: v_mov_b32_e32 v48, v53
  1234: v_mov_b32_e32 v4, 0
  1238: s_mov_b64 s[2:3], exec
  123c: v_cmpx_ne_u32_e32 0, v52
  1240: s_cbranch_execz 7                                    ; -> L_1260
  1244: s_mov_b64 s[4:5], exec
  1248: v_cmpx_eq_u32_e32 1, v52
  124c: v_mov_b32_e32 v48, 0
  1250: s_andn2_b64 exec, s[4:5], exec
  1254: v_sub_f32_e32 v48, 1.0, v53
  1258: s_mov_b64 exec, s[4:5]
  125c: v_mov_b32_e32 v4, v53
L_1260:
  1260: s_mov_b64 exec, s[2:3]
L_1264:
  1264: s_andn2_b64 exec, s[0:1], exec
  1268: s_cbranch_execz 38                                   ; -> L_1304
  126c: v_mov_b32_e32 v48, 0x3eaaaaab                        ; 0x3eaaaaab=0.3333333f
  1274: s_mov_b64 s[2:3], exec
  1278: v_mov_b32_e32 v4, v48
  127c: v_cmpx_ne_u32_e32 3, v52
  1280: s_cbranch_execz 32                                   ; -> L_1304
  1284: v_cmp_gt_i32_e32 vcc, v54, v61
  1288: v_fract_f32_e32 v38, v38
  128c: s_mov_b64 s[4:5], exec
  1290: v_subrev_co_ci_u32_e32 v4, vcc, 0, v54, vcc
  1294: v_cvt_f32_u32_e32 v4, v4
  1298: v_mul_legacy_f32_e32 v48, v4, v55
  129c: v_cvt_f32_ubyte0_e32 v4, v54
  12a0: v_fma_f32 v4, v4, v56, -v48
  12a8: v_fmac_f32_e32 v48, v38, v4
  12ac: v_mul_legacy_f32_e32 v4, 0x3f2aaaab, v48             ; 0x3f2aaaab=0.6666667f
  12b4: v_cmpx_eq_u32_e32 0, v52
  12b8: v_fmac_f32_e32 v53, 0xbeaaaaab, v48                  ; 0xbeaaaaab=-0.3333333f
  12c0: s_andn2_b64 exec, s[4:5], exec
  12c4: s_cbranch_execz 13                                   ; -> L_12fc
  12c8: v_mov_b32_e32 v38, v53
  12cc: v_mul_legacy_f32_e32 v49, 0x3eaaaaab, v48            ; 0x3eaaaaab=0.3333333f
  12d4: s_mov_b64 s[12:13], exec
  12d8: v_fmac_f32_e32 v38, 0xbeaaaaab, v48                  ; 0xbeaaaaab=-0.3333333f
  12e0: v_cmpx_ne_u32_e32 1, v52
  12e4: v_sub_f32_e32 v48, 1.0, v53
  12e8: v_add_f32_e32 v48, v48, v49
  12ec: v_sub_f32_e32 v4, v48, v4
  12f0: s_mov_b64 exec, s[12:13]
  12f4: v_mov_b32_e32 v53, v4
  12f8: v_mov_b32_e32 v4, v38
L_12fc:
  12fc: s_mov_b64 exec, s[4:5]
  1300: v_mov_b32_e32 v48, v53
L_1304:
  1304: s_mov_b64 exec, s[0:1]
L_1308:
  1308: s_andn2_b64 exec, s[6:7], exec
  130c: v_mov_b32_e32 v4, 0
  1310: v_mov_b32_e32 v48, 1.0
  1314: s_mov_b64 s[0:1], exec
  1318: v_cmpx_ne_u32_e32 0, v2
  131c: v_cmp_eq_u32_e32 vcc, 1, v2
  1320: v_mov_b32_e32 v48, 0
  1324: v_cndmask_b32_e64 v4, 1.0, 0, vcc
  132c: s_mov_b64 exec, s[6:7]
  1330: v_mul_legacy_f32_e32 v38, 0x40c00000, v39            ; 0x40c00000=6f
  1338: v_lshlrev_b32_e32 v39, s56, v1
  133c: v_lshlrev_b32_e32 v1, 2, v2
  1340: v_mul_legacy_f32_e32 v50, v4, v4
  1344: v_mul_legacy_f32_e32 v32, 0x40c00000, v32            ; 0x40c00000=6f
  134c: v_mul_legacy_f32_e32 v33, 0x40c00000, v33            ; 0x40c00000=6f
  1354: s_buffer_load_dwordx16 s[0:15], s[8:11], 0x160
  135c: v_lshl_add_u32 v1, v2, 3, v1
  1364: v_lshlrev_b32_e32 v2, 3, v3
  1368: v_and_b32_e32 v3, 0x3ffffffc, v3                     ; 0x3ffffffc=2f
  1370: v_and_b32_e32 v2, 24, v2
  1374: v_add_nc_u32_e32 v49, v2, v1
  1378: v_sub_f32_e32 v1, 1.0, v4
  137c: v_mul_legacy_f32_e32 v2, v50, v48
  1380: v_sub_f32_e32 v51, v1, v48
  1384: v_lshrrev_b32_e32 v1, 3, v49
  1388: v_mul_legacy_f32_e32 v17, v2, v17
  138c: v_mul_legacy_f32_e32 v18, v2, v18
  1390: v_mul_legacy_f32_e32 v20, v2, v20
  1394: v_and_b32_e32 v1, 0x1ffffffc, v1
  139c: v_add_nc_u32_e32 v1, v1, v3
  13a0: v_mul_legacy_f32_e32 v3, v48, v48
  13a4: buffer_load_dwordx2 v[1:2], v1, s[16:19], 0 offen
  13ac: v_mul_legacy_f32_e32 v52, v3, v4
  13b0: v_fmac_f32_e32 v17, v52, v19
  13b4: v_mul_legacy_f32_e32 v19, v50, v4
  13b8: v_fmac_f32_e32 v18, v52, v21
  13bc: v_fmac_f32_e32 v20, v52, v22
  13c0: v_mul_legacy_f32_e32 v22, v3, v51
  13c4: v_mul_legacy_f32_e32 v21, v50, v51
  13c8: v_mul_legacy_f32_e32 v3, v3, v48
  13cc: v_mul_legacy_f32_e32 v10, v19, v10
  13d0: v_mul_legacy_f32_e32 v11, v19, v11
  13d4: v_fmac_f32_e32 v17, v22, v23
  13d8: v_fmac_f32_e32 v18, v22, v24
  13dc: v_fmac_f32_e32 v20, v22, v26
  13e0: v_fmac_f32_e32 v10, v3, v12
  13e4: v_mul_legacy_f32_e32 v12, v19, v8
  13e8: v_fmac_f32_e32 v17, v21, v29
  13ec: v_fmac_f32_e32 v18, v21, v30
  13f0: v_fmac_f32_e32 v20, v21, v31
  13f4: v_mul_legacy_f32_e32 v21, v51, v51
  13f8: v_fmac_f32_e32 v12, v3, v9
  13fc: v_fmac_f32_e32 v11, v3, v13
  1400: s_waitcnt lgkmcnt(0)
  1404: v_mul_legacy_f32_e32 v8, v4, v45
  1408: v_mul_legacy_f32_e32 v3, v21, v4
  140c: v_mul_legacy_f32_e32 v9, v21, v51
  1410: v_fmac_f32_e32 v8, v48, v41
  1414: v_fmac_f32_e32 v17, v3, v25
  1418: v_fmac_f32_e32 v18, v3, v27
  141c: v_fmac_f32_e32 v20, v3, v28
  1420: v_mul_legacy_f32_e32 v3, v21, v48
  1424: v_fmac_f32_e32 v12, v9, v7
  1428: v_fmac_f32_e32 v10, v9, v5
  142c: v_fmac_f32_e32 v11, v9, v6
  1430: v_mul_legacy_f32_e32 v5, v4, v46
  1434: v_fmac_f32_e32 v17, v3, v14
  1438: v_mul_legacy_f32_e32 v14, v48, v4
  143c: v_fmac_f32_e32 v18, v3, v15
  1440: v_fmac_f32_e32 v20, v3, v16
  1444: v_and_b32_e32 v15, 28, v49
  1448: v_mul_legacy_f32_e32 v6, v4, v47
  144c: v_mul_legacy_f32_e32 v3, v14, v51
  1450: v_mul_legacy_f32_e32 v7, v4, v44
  1454: v_fmac_f32_e32 v5, v48, v42
  1458: v_cmp_ne_u32_e32 vcc, 0, v15
  145c: v_fmac_f32_e32 v6, v48, v43
  1460: v_fmac_f32_e32 v10, v32, v3
  1464: v_fmac_f32_e32 v11, v33, v3
  1468: v_fmac_f32_e32 v12, v38, v3
  146c: v_sub_nc_u32_e32 v3, 0, v49
  1470: v_fmac_f32_e32 v7, v48, v40
  1474: v_add_f32_e32 v4, v10, v17
  1478: v_add_f32_e32 v19, v11, v18
  147c: v_add_f32_e32 v11, v12, v20
  1480: v_and_b32_e32 v3, 28, v3
  1484: v_fmac_f32_e32 v5, v51, v36
  1488: v_mul_legacy_f32_e32 v12, s0, v4
  148c: v_mul_legacy_f32_e32 v13, s1, v4
  1490: v_mul_legacy_f32_e32 v14, s2, v4
  1494: v_mul_legacy_f32_e32 v4, s3, v4
  1498: v_fmac_f32_e32 v6, v51, v37
  149c: v_fmac_f32_e32 v12, s4, v19
  14a0: v_fmac_f32_e32 v13, s5, v19
  14a4: v_fmac_f32_e32 v14, s6, v19
  14a8: v_fmac_f32_e32 v4, s7, v19
  14ac: v_fmac_f32_e32 v7, v51, v34
  14b0: v_fmac_f32_e32 v12, s8, v11
  14b4: v_fmac_f32_e32 v13, s9, v11
  14b8: v_fmac_f32_e32 v14, s10, v11
  14bc: v_fmac_f32_e32 v4, s11, v11
  14c0: v_fmac_f32_e32 v8, v51, v35
  14c4: v_add_f32_e32 v9, s12, v12
  14c8: v_add_f32_e32 v10, s13, v13
  14cc: v_add_f32_e32 v11, s14, v14
  14d0: v_add_f32_e32 v12, s15, v4
  14d4: s_waitcnt vmcnt(0)
  14d8: v_lshlrev_b32_e32 v2, v3, v2
  14dc: v_lshrrev_b32_e32 v1, v15, v1
  14e0: v_cndmask_b32_e32 v2, 0, v2, vcc
  14e4: v_or_b32_e32 v1, v2, v1
  14e8: v_and_b32_e32 v2, 15, v1
  14ec: v_bfe_u32 v18, v1, 4, 4
  14f4: v_bfe_u32 v1, v1, 8, 4
  14fc: v_add_nc_u32_e32 v2, v2, v39
  1500: v_add_lshl_u32 v3, v18, v39, 10
  1508: v_add_lshl_u32 v1, v1, v39, 20
  1510: v_or3_b32 v13, v2, v3, v1
L_1518:
  1518: s_mov_b64 exec, s[36:37]
  151c: s_cmp_eq_u32 s38, 0
  1520: s_cselect_b64 s[0:1], exec, 0
  1524: s_cmpk_gt_u32 s38, 0x80
  1528: s_cselect_b64 s[2:3], exec, 0
  152c: s_or_b64 s[0:1], s[0:1], s[0:1]
  1530: s_or_b64 s[2:3], s[2:3], s[2:3]
  1534: s_or_b64 s[0:1], s[2:3], s[0:1]
  1538: v_cndmask_b32_e64 v1, 0, 1, s[0:1]
  1540: v_readfirstlane_b32 s0, v1
  1544: s_and_b32 s0, 1, s0
  1548: s_cmp_eq_u32 s0, 1
  154c: s_mov_b64 s[0:1], exec
  1550: s_cselect_b64 s[2:3], exec, 0
  1554: v_cndmask_b32_e64 v1, s38, 1, s[2:3]
  155c: s_xor_b64 s[4:5], s[2:3], -1
  1560: v_readfirstlane_b32 s6, v1
  1564: v_cmpx_eq_u32_e32 0, v0
  1568: s_cbranch_execz 13                                   ; -> L_15a0
  156c: s_lshl_b32 s7, s6, 12
  1570: s_andn2_b64 vcc, exec, s[2:3]
  1574: s_or_b32 s6, s7, s6
  1578: s_mov_b32 m0, s6
  157c: s_sendmsg sendmsg(MSG_GS_ALLOC_REQ)
  1580: s_waitcnt vmcnt(0), expcnt(0), lgkmcnt(0)
  1584: s_cbranch_vccnz 6                                    ; -> L_15a0
  1588: s_barrier
  158c: v_bfrev_b32_e32 v1, 1
  1590: exp pos0 off, off, off, off done
  1598: exp prim v1, off, off, off done
L_15a0:
  15a0: s_waitcnt expcnt(0)
  15a4: s_mov_b64 exec, s[0:1]
  15a8: s_barrier
  15ac: v_cmp_gt_u32_e32 vcc, s38, v0
  15b0: s_and_b64 s[0:1], vcc, s[4:5]
  15b4: s_and_saveexec_b64 s[6:7], s[0:1]
  15b8: s_cbranch_execz 18                                   ; -> L_1604
  15bc: v_bfe_u32 v1, v13, 10, 10
  15c4: v_bfe_u32 v2, v13, 20, 10
  15cc: v_and_b32_e32 v3, 0x3ff, v13
  15d4: v_cmp_le_u32_e32 vcc, s38, v1
  15d8: v_cmp_le_u32_e64 s[2:3], s38, v2
  15e0: v_cmp_le_u32_e64 s[0:1], s38, v3
  15e8: s_or_b64 s[2:3], vcc, s[2:3]
  15ec: s_or_b64 s[0:1], s[0:1], s[2:3]
  15f0: v_cndmask_b32_e64 v1, v13, 0x80000000, s[0:1]        ; 0x80000000=-0f
  15fc: exp prim v1, off, off, off done
L_1604:
  1604: s_waitcnt expcnt(0)
  1608: s_mov_b64 exec, s[6:7]
  160c: v_cmp_gt_u32_e32 vcc, s38, v0
  1610: s_and_b64 s[0:1], vcc, s[4:5]
  1614: s_and_saveexec_b64 s[0:1], s[0:1]
  1618: s_cbranch_execz 4                                    ; -> L_162c
  161c: exp pos0 v9, v10, v11, v12 done
  1624: exp param0 v5, v6, v7, v8
L_162c:
  162c: s_endpgm
  1630: s_endpgm

; === EMBEDDED CONSTANT POOL (16 bytes / 4 dwords) ===
;   +0000: 0x00000001 0x00000001 0x00000001 0x00000001  | f32: 1.4013e-45 1.4013e-45 1.4013e-45 1.4013e-45
