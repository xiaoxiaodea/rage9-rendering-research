; ============================================================================
; SHADER: MS_VS_PedTransformFire_8aeae56d_Wrapped
; STAGE:  MS | WAVE: 64 | CODE: 0x588..0x123c (3252B, header) | INSNS: 593 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (11 entries):
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x008 (  8) reg= 29 stride=416 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x1c0 (448) reg= 19 stride=1280 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x2c8 (712) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x000 (  0) reg=  8 stride=128 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x010 ( 16) reg=  9 stride=68 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x018 ( 24) reg= 80 stride=1 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x020 ( 32) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x028 ( 40) reg=  2 stride=64 dw=4
;   cbv  root=table        slot= 1 sgpr=s17 tbl_off=0x040 ( 64) reg=  0 stride=0 dw=4
;   srv  root=descriptor   slot= 3 sgpr=s19 tbl_off=0x000 (  0) reg=  0 stride=1 dw=4
;   cbv  root=constants    slot= 4 sgpr=s21 tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=18 type=immediate_sampler sgpr=s8..s8 base_reg=26 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s8..s8 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s8..s8 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s8..s8 base_reg=21 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s8..s8 base_reg=8 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s8..s8 base_reg=25 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s8..s8 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s8..s8 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s8..s8 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s8..s8 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s8..s8 base_reg=12 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s8..s8 base_reg=13 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s8..s8 base_reg=24 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s8..s8 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s8..s8 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s8..s8 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s8..s8 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s8..s8 base_reg=18 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s8..s8 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s16..s16 base_reg=36 tbl_off=0x000
;   slot= 0 type=table          sgpr=s16..s16 base_reg=29 tbl_off=0x008
;   slot= 0 type=table          sgpr=s16..s16 base_reg=26 tbl_off=0x010
;   slot= 0 type=table          sgpr=s16..s16 base_reg=154 tbl_off=0x018
;   slot= 0 type=table          sgpr=s16..s16 base_reg=4 tbl_off=0x020
;   slot= 0 type=table          sgpr=s16..s16 base_reg=286 tbl_off=0x028
;   slot= 0 type=table          sgpr=s16..s16 base_reg=287 tbl_off=0x030
;   slot= 0 type=table          sgpr=s16..s16 base_reg=288 tbl_off=0x038
;   slot= 1 type=table          sgpr=s17..s17 base_reg=80 tbl_off=0x018
;   slot= 1 type=table          sgpr=s17..s17 base_reg=16 tbl_off=0x020
;   slot= 1 type=table          sgpr=s17..s17 base_reg=2 tbl_off=0x028
;   slot= 1 type=table          sgpr=s17..s17 base_reg=166 tbl_off=0x030
;   slot= 1 type=table          sgpr=s17..s17 base_reg=25 tbl_off=0x038
;   slot= 1 type=table          sgpr=s17..s17 base_reg=8 tbl_off=0x000
;   slot= 1 type=table          sgpr=s17..s17 base_reg=10 tbl_off=0x008
;   slot= 1 type=table          sgpr=s17..s17 base_reg=9 tbl_off=0x010
;   slot= 2 type=table          sgpr=s18..s18 base_reg=7 tbl_off=0x000
;   slot= 3 type=descriptor     sgpr=s19..s20 base_reg=0 tbl_off=0x000
;   slot= 4 type=constants      sgpr=s21..s22 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s23..s23 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s24..s24 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s12, s23
  0018: s_mov_b32 s11, s20
  001c: s_mov_b32 s10, s19
  0020: s_mov_b32 s18, s17
  0024: s_mov_b64 exec, -1
  0028: v_mbcnt_lo_u32_b32 v0, -1, 0
  0030: v_readfirstlane_b32 s0, v5
  0034: s_bfe_u32 s1, s3, 0x40018
  003c: s_mov_b32 s17, 0
  0040: s_mov_b32 s19, 0
  0044: v_mbcnt_hi_u32_b32 v0, -1, v0
  004c: s_lshr_b32 s14, s0, 7
  0050: s_or_b32 s9, s20, 0x10000
  0058: s_and_b32 s11, s21, 0x10000000                       ; 0x10000000=f16(0,0.00048828)
  0060: s_mov_b32 s8, s10
  0064: v_lshl_add_u32 v0, s1, 6, v0
  006c: s_load_dwordx4 s[32:35], s[18:19], 96
  0074: s_load_dwordx4 s[0:3], s[16:17], 0xb20
  007c: s_load_dwordx4 s[4:7], s[18:19], 64
  0084: s_mov_b32 s10, -1
  0088: s_waitcnt lgkmcnt(0)
  008c: s_buffer_load_dword s4, s[4:7], 20
  0094: s_waitcnt lgkmcnt(0)
  0098: s_mul_i32 s4, s4, 48
  009c: s_add_i32 s4, s4, 28
  00a0: s_cmp_eq_u32 s11, 0
  00a4: s_buffer_load_dword s4, s[0:3], s4
  00ac: s_mov_b32 s11, 0x11014fac                            ; 0x11014fac=f16(30.688,0.00061083)
  00b4: s_cbranch_scc0 8                                     ; -> L_00d8
  00b8: s_buffer_load_dword s0, s[32:35], null
  00c0: s_waitcnt lgkmcnt(0)
  00c4: s_and_b32 s0, s0, 0x1ffff
  00cc: s_cmp_gt_u32 s0, s14
  00d0: s_cselect_b32 s0, s14, 0
  00d4: s_branch 18                                          ; -> L_0120
L_00d8:
  00d8: s_and_b32 s0, s21, 0x3ff
  00e0: s_mov_b32 s13, 0
  00e4: s_lshl_b32 s0, s0, 5
  00e8: s_lshr_b32 s5, s21, 6
  00ec: s_load_dwordx4 s[0:3], s[12:13], s0
  00f4: s_and_b32 s5, s5, 0x1ffff0
  00fc: s_add_i32 s5, s5, s14
  0100: v_mov_b32_e32 v1, s5
  0104: s_waitcnt lgkmcnt(0)
  0108: buffer_load_format_x v1, v1, s[0:3], 0 idxen
  0110: s_waitcnt vmcnt(0)
  0114: v_readfirstlane_b32 s0, v1
  0118: s_and_b32 s0, s0, 0xffff
L_0120:
  0120: s_lshl_b32 s2, s0, 4
  0124: s_buffer_load_dwordx2 s[0:1], s[32:35], null
  012c: s_or_b32 s14, s2, 12
  0130: s_lshr_b32 s20, s4, 16
  0134: s_buffer_load_dwordx2 s[2:3], s[32:35], s14
  013c: s_mov_b64 s[84:85], exec
  0140: s_waitcnt lgkmcnt(0)
  0144: s_lshl_b32 s4, s0, 4
  0148: s_mov_b32 s0, 0x10000
  0150: s_and_b32 s4, s4, 0x1ffff0
  0158: s_and_b32 s86, s2, 0x7f
  0160: s_lshl_b32 s5, s2, 1
  0164: s_bfe_u32 s88, s2, 0x70007
  016c: s_lshr_b32 s89, s3, 16
  0170: s_add_i32 s86, s86, 1
  0174: s_and_b32 s90, s5, s0
  0178: s_or_b32 s94, s4, 12
  017c: v_cmpx_gt_u32_e32 s86, v0
  0180: s_cbranch_execz 0x254                                ; -> L_0ad4
  0184: s_lshl_b32 s21, s1, 2
  0188: s_lshl_b32 s1, s2, 2
  018c: s_and_b32 s22, s3, 0xffff
  0194: s_and_b32 s23, s1, s0
  0198: s_buffer_load_dwordx4 s[12:15], s[8:11], null
  01a0: s_or_b32 s22, s23, s22
  01a4: s_buffer_load_dwordx8 s[0:7], s[8:11], 96
  01ac: s_lshl_b32 s22, s22, 1
  01b0: s_add_i32 s22, s22, s94
  01b4: s_add_i32 s22, s22, s21
  01b8: v_lshl_add_u32 v1, v0, 1, s22
  01c0: v_and_b32_e32 v2, 0x7ffffffc, v1
  01c8: v_lshrrev_b32_e32 v1, 1, v1
  01cc: buffer_load_dword v2, v2, s[32:35], 0 offen
  01d4: v_and_b32_e32 v1, 1, v1
  01d8: s_waitcnt lgkmcnt(0)
  01dc: s_lshr_b32 s21, s12, 3
  01e0: s_lshr_b32 s22, s12, 7
  01e4: s_and_b32 s12, s21, 60
  01e8: s_and_b32 s21, s22, 0x1fffffc
  01f0: v_cmp_eq_u32_e32 vcc, 1, v1
  01f4: s_cmp_eq_u32 s3, 0
  01f8: s_waitcnt vmcnt(0)
  01fc: v_lshrrev_b32_e32 v3, 16, v2
  0200: v_and_b32_e32 v2, 0xffff, v2
  0208: v_cndmask_b32_e32 v4, v2, v3, vcc
  020c: v_mad_u32_u24 v1, s12, v4, s21
  0214: buffer_load_dwordx2 v[1:2], v1, s[8:11], 0 offen
  021c: s_waitcnt vmcnt(0)
  0220: v_lshlrev_b32_e32 v3, 8, v2
  0224: v_lshrrev_b32_e32 v5, 8, v1
  0228: v_perm_b32 v1, v3, v1, 0xc060500
  0234: v_cvt_f32_u32_e32 v3, v5
  0238: v_cvt_f32_u32_sdwa v5, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0240: v_cvt_f32_u32_e32 v1, v1
  0244: v_fma_f32 v3, v3, s4, s0
  024c: v_fma_f32 v2, v1, s5, s1
  0254: v_fma_f32 v1, v5, s6, s2
  025c: s_cbranch_scc1 9                                     ; -> L_0284
  0260: s_cmp_eq_u32 s3, 1
  0264: s_cselect_b64 s[0:1], exec, 0
  0268: v_cndmask_b32_e64 v5, v3, v2, s[0:1]
  0270: v_cndmask_b32_e64 v2, v2, v1, s[0:1]
  0278: v_cndmask_b32_e64 v3, v1, v3, s[0:1]
  0280: v_mov_b32_e32 v1, v5
L_0284:
  0284: s_lshr_b32 s0, s13, 3
  0288: s_lshr_b32 s1, s13, 7
  028c: s_and_b32 s0, s0, 60
  0290: s_and_b32 s1, s1, 0x1fffffc
  0298: v_mad_u32_u24 v5, s0, v4, s1
  02a0: s_and_b32 s0, s13, 15
  02a4: s_cmp_lg_u32 s0, 6
  02a8: s_cbranch_scc1 3                                     ; -> L_02b8
  02ac: tbuffer_load_format_xyzw v[10:13], v5, s[8:11], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen
  02b4: s_branch 2                                           ; -> L_02c0
L_02b8:
  02b8: buffer_load_dwordx4 v[10:13], v5, s[8:11], 0 offen
L_02c0:
  02c0: s_buffer_load_dword s1, s[8:11], 52
  02c8: s_mov_b32 s0, 0x1fffffc
  02d0: s_waitcnt lgkmcnt(0)
  02d4: s_lshr_b32 s2, s1, 3
  02d8: s_lshr_b32 s3, s1, 7
  02dc: s_and_b32 s1, s2, 60
  02e0: s_and_b32 s2, s3, s0
  02e4: v_mad_u32_u24 v5, s1, v4, s2
  02ec: s_lshr_b32 s1, s15, 3
  02f0: s_lshr_b32 s2, s15, 7
  02f4: s_and_b32 s1, s1, 60
  02f8: s_and_b32 s0, s2, s0
  02fc: tbuffer_load_format_xy v[8:9], v5, s[8:11], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen
  0304: v_mad_u32_u24 v5, s1, v4, s0
  030c: s_and_b32 s0, s15, 15
  0310: s_cmp_lg_u32 s0, 2
  0314: s_cbranch_scc1 3                                     ; -> L_0324
  0318: buffer_load_dwordx2 v[15:16], v5, s[8:11], 0 offen
  0320: s_branch 5                                           ; -> L_0338
L_0324:
  0324: tbuffer_load_format_xy v[5:6], v5, s[8:11], 0 format:[BUF_FMT_16_16_SNORM] offen
  032c: s_waitcnt vmcnt(0)
  0330: v_mul_legacy_f32_e32 v15, s7, v5
  0334: v_mul_legacy_f32_e32 v16, s7, v6
L_0338:
  0338: s_lshr_b32 s0, s14, 3
  033c: s_lshr_b32 s1, s14, 7
  0340: s_and_b32 s0, s0, 60
  0344: s_and_b32 s1, s1, 0x1fffffc
  034c: v_mad_u32_u24 v4, s0, v4, s1
  0354: s_mov_b64 s[0:1], exec
  0358: buffer_load_dword v4, v4, s[8:11], 0 offen
  0360: s_waitcnt vmcnt(0)
  0364: v_cmpx_gt_i32_e32 0, v4
  0368: s_cbranch_execz 71                                   ; -> L_0488
  036c: v_and_b32_e32 v5, 0x3ff, v4
  0374: v_bfe_u32 v6, v4, 10, 10
  037c: v_bfe_u32 v18, v4, 20, 10
  0384: s_mov_b32 s2, 0x3bc9422c                             ; 0x3bc9422c=0.006141922f
  038c: v_cvt_f32_u32_e32 v5, v5
  0390: v_cvt_f32_u32_e32 v6, v6
  0394: v_cvt_f32_u32_e32 v18, v18
  0398: v_fma_f32 v5, 0x3b002008, v5, -1.0                   ; 0x3b002008=0.001955034f
  03a4: v_fma_f32 v6, 0x3b002008, v6, -1.0                   ; 0x3b002008=0.001955034f
  03b0: v_fma_f32 v18, v18, s2, 0xc0490fdb                   ; 0xc0490fdb=-3.141593f
  03bc: v_sub_f32_e64 v7, 1.0, |v5|
  03c4: v_cmp_le_f32_e32 vcc, 0, v6
  03c8: v_mul_legacy_f32_e32 v20, 0.15915494, v18
  03cc: v_sub_f32_e64 v14, v7, |v6|
  03d4: v_trunc_f32_e32 v20, v20
  03d8: v_max_f32_e64 v7, -v14, -v14 clamp
  03e0: v_fma_f32 v18, v18, 0.15915494, -v20
  03e8: v_cndmask_b32_e64 v17, v7, -v7, vcc
  03f0: v_cmp_le_f32_e32 vcc, 0, v5
  03f4: v_sin_f32_e32 v20, v18
  03f8: v_add_f32_e32 v6, v17, v6
  03fc: v_cndmask_b32_e64 v7, v7, -v7, vcc
  0404: v_add_f32_e32 v22, v7, v5
  0408: v_mul_legacy_f32_e32 v7, v6, v6
  040c: v_fmac_f32_e32 v7, v22, v22
  0410: v_fmac_f32_e32 v7, v14, v14
  0414: v_rsq_f32_e32 v17, v7
  0418: v_mul_legacy_f32_e32 v7, v17, v14
  041c: v_mul_legacy_f32_e32 v6, v6, v17
  0420: v_mul_legacy_f32_e32 v5, v22, v17
  0424: v_cmp_le_f32_e32 vcc, 0, v7
  0428: v_cndmask_b32_e64 v19, -1.0, 1.0, vcc
  0430: v_fma_f32 v14, v17, v14, v19
  0438: v_mul_legacy_f32_e32 v21, v19, v5
  043c: v_rcp_f32_e32 v23, v14
  0440: v_mul_legacy_f32_e32 v17, v6, v23
  0444: v_mul_legacy_f32_e32 v14, v23, v5
  0448: v_cos_f32_e32 v23, v18
  044c: v_mul_legacy_f32_e32 v22, v17, v5
  0450: v_fma_f32 v17, v17, v6, -v19
  0458: v_fma_f32 v14, v14, v21, -1.0
  0460: v_mul_legacy_f32_e32 v18, v19, v22
  0464: v_mul_legacy_f32_e32 v19, v22, v20
  0468: v_mul_legacy_f32_e32 v17, v17, v20
  046c: v_mul_legacy_f32_e32 v20, v6, v20
  0470: v_fma_f32 v19, v14, v23, -v19
  0478: v_fma_f32 v18, v18, v23, -v17
  0480: v_fma_f32 v14, v21, v23, -v20
L_0488:
  0488: s_andn2_b64 exec, s[0:1], exec
  048c: s_cbranch_execz 62                                   ; -> L_0588
  0490: v_bfe_u32 v5, v4, 16, 7
  0498: v_cvt_f32_ubyte0_e32 v6, v4
  049c: v_bfe_u32 v7, v4, 23, 7
  04a4: v_cvt_f32_ubyte1_e32 v14, v4
  04a8: v_cvt_f32_ubyte0_e32 v5, v5
  04ac: v_fma_f32 v6, 0x3c008081, v6, -1.0                   ; 0x3c008081=0.007843138f
  04b8: v_cvt_f32_ubyte0_e32 v7, v7
  04bc: v_fma_f32 v14, 0x3c008081, v14, -1.0                 ; 0x3c008081=0.007843138f
  04c8: v_fma_f32 v5, 0x3c810204, v5, -1.0                   ; 0x3c810204=0.01574803f
  04d4: v_sub_f32_e64 v17, 1.0, |v6|
  04dc: v_fma_f32 v7, 0x3c810204, v7, -1.0                   ; 0x3c810204=0.01574803f
  04e8: v_cmp_le_f32_e32 vcc, 0, v14
  04ec: v_sub_f32_e64 v18, 1.0, |v5|
  04f4: v_sub_f32_e64 v17, v17, |v14|
  04fc: v_sub_f32_e64 v20, v18, |v7|
  0504: v_max_f32_e64 v18, -v17, -v17 clamp
  050c: v_max_f32_e64 v19, -v20, -v20 clamp
  0514: v_cndmask_b32_e64 v21, v18, -v18, vcc
  051c: v_cmp_le_f32_e32 vcc, 0, v7
  0520: v_add_f32_e32 v14, v21, v14
  0524: v_cndmask_b32_e64 v22, v19, -v19, vcc
  052c: v_cmp_le_f32_e32 vcc, 0, v6
  0530: v_add_f32_e32 v21, v22, v7
  0534: v_cndmask_b32_e64 v23, v18, -v18, vcc
  053c: v_cmp_le_f32_e32 vcc, 0, v5
  0540: v_mul_legacy_f32_e32 v7, v14, v14
  0544: v_add_f32_e32 v6, v23, v6
  0548: v_cndmask_b32_e64 v19, v19, -v19, vcc
  0550: v_fmac_f32_e32 v7, v6, v6
  0554: v_add_f32_e32 v19, v19, v5
  0558: v_mul_legacy_f32_e32 v5, v21, v21
  055c: v_fmac_f32_e32 v7, v17, v17
  0560: v_fmac_f32_e32 v5, v19, v19
  0564: v_rsq_f32_e32 v7, v7
  0568: v_fmac_f32_e32 v5, v20, v20
  056c: v_rsq_f32_e32 v22, v5
  0570: v_mul_legacy_f32_e32 v5, v6, v7
  0574: v_mul_legacy_f32_e32 v6, v14, v7
  0578: v_mul_legacy_f32_e32 v7, v7, v17
  057c: v_mul_legacy_f32_e32 v19, v19, v22
  0580: v_mul_legacy_f32_e32 v18, v21, v22
  0584: v_mul_legacy_f32_e32 v14, v22, v20
L_0588:
  0588: s_mov_b64 exec, s[0:1]
  058c: s_load_dwordx4 s[36:39], s[16:17], 32
  0594: s_load_dwordx4 s[0:3], s[18:19], 0xa0
  059c: v_lshrrev_b32_e32 v17, 30, v4
  05a0: v_cvt_f16_f32_e32 v4, v11
  05a4: v_cvt_f16_f32_e32 v11, v12
  05a8: v_cvt_f16_f32_e32 v10, v10
  05ac: s_mul_i32 s91, s20, 0x1a0
  05b4: v_and_b32_e32 v12, 1, v17
  05b8: s_add_i32 s14, s91, 0x16c
  05c0: v_cvt_f16_f32_e32 v13, v13
  05c4: v_cvt_f32_f16_e32 v17, v10
  05c8: v_cvt_f16_f32_e32 v15, v15
  05cc: v_cmp_eq_u32_e32 vcc, 1, v12
  05d0: v_cvt_f16_f32_e32 v16, v16
  05d4: v_cndmask_b32_e64 v23, 1.0, -1.0, vcc
  05dc: s_waitcnt lgkmcnt(0)
  05e0: s_buffer_load_dword s4, s[36:39], s14
  05e8: s_buffer_load_dwordx4 s[52:55], s[0:3], null
  05f0: s_buffer_load_dwordx4 s[48:51], s[0:3], 16
  05f8: s_buffer_load_dwordx4 s[44:47], s[0:3], 32
  0600: s_waitcnt lgkmcnt(0)
  0604: s_and_b32 s4, s4, 2
  0608: v_mul_legacy_f32_e32 v10, s52, v5
  060c: v_mul_legacy_f32_e32 v24, s53, v5
  0610: v_mul_legacy_f32_e32 v25, s54, v5
  0614: v_mul_legacy_f32_e32 v12, s52, v19
  0618: v_mul_legacy_f32_e32 v20, s53, v19
  061c: v_mul_legacy_f32_e32 v19, s54, v19
  0620: v_fmac_f32_e32 v24, s49, v6
  0624: v_fmac_f32_e32 v25, s50, v6
  0628: v_fmac_f32_e32 v12, s48, v18
  062c: v_fmac_f32_e32 v20, s49, v18
  0630: v_fmac_f32_e32 v19, s50, v18
  0634: v_fmac_f32_e32 v10, s48, v6
  0638: v_fma_f32 v26, s45, v7, v24
  0640: v_fma_f32 v27, s46, v7, v25
  0648: v_fma_f32 v29, s44, v14, v12
  0650: v_fma_f32 v28, s46, v14, v19
  0658: v_fma_f32 v18, s44, v7, v10
  0660: v_fma_f32 v30, s45, v14, v20
  0668: v_fma_mixlo_f16 v21, v14, s44, v12
  0670: v_mul_legacy_f32_e32 v32, v29, v27
  0674: v_mul_legacy_f32_e32 v31, v28, v26
  0678: v_fma_mixlo_f16 v22, v14, s45, v20
  0680: v_mul_legacy_f32_e32 v33, v30, v18
  0684: v_fma_mixlo_f16 v12, v14, s46, v19
  068c: v_fma_f32 v18, v28, v18, -v32
  0694: v_fma_f32 v14, v30, v27, -v31
  069c: v_fma_mixlo_f16 v20, v7, s44, v10
  06a4: v_fma_f32 v19, v29, v26, -v33
  06ac: v_fma_mixlo_f16 v29, v7, s45, v24
  06b4: v_fma_mixlo_f16 v10, v7, s46, v25
  06bc: v_fma_mixlo_f16 v27, v14, v23, 0
  06c4: v_fma_mixlo_f16 v28, v18, v23, 0
  06cc: v_fma_mixlo_f16 v14, v19, v23, 0
  06d4: s_cmp_eq_u32 s4, 0
  06d8: s_cbranch_scc1 22                                    ; -> L_0734
  06dc: s_add_i32 s14, s91, 0xf0
  06e4: v_add_f32_e32 v18, 0xbe800000, v17                   ; 0xbe800000=-0.25f
  06ec: s_buffer_load_dword s4, s[36:39], s14
  06f4: v_add_f32_e32 v17, 0xbd000000, v17                   ; 0xbd000000=-0.03125f
  06fc: v_mul_legacy_f32_e64 v18, 0x3fba2e8c, v18 clamp      ; 0x3fba2e8c=1.454545f
  0708: v_mul_legacy_f32_e64 v17, 0x40924925, v17 clamp      ; 0x40924925=4.571429f
  0714: s_waitcnt lgkmcnt(0)
  0718: v_mul_legacy_f32_e64 v18, s4, v18 clamp
  0720: v_mul_legacy_f32_e64 v17, s4, v17 clamp
  0728: v_cvt_f16_f32_e32 v31, v18
  072c: v_cvt_f16_f32_e32 v30, v17
  0730: s_branch 3                                           ; -> L_0740
L_0734:
  0734: v_mov_b32_e32 v30, 0
  0738: v_mov_b32_e32 v31, v30
  073c: s_nop 0
L_0740:
  0740: s_load_dwordx4 s[60:63], s[18:19], 0x80
  0748: s_load_dwordx4 s[20:23], s[18:19], 0x100
  0750: s_load_dwordx4 s[40:43], s[16:17], 0x700
  0758: s_load_dwordx4 s[64:67], s[18:19], null
  0760: s_buffer_load_dwordx4 s[56:59], s[0:3], 48
  0768: s_buffer_load_dwordx4 s[76:79], s[0:3], 0x70
  0770: s_buffer_load_dwordx4 s[80:83], s[0:3], 64
  0778: s_buffer_load_dwordx4 s[72:75], s[0:3], 80
  0780: s_buffer_load_dwordx4 s[68:71], s[0:3], 96
  0788: v_mul_legacy_f32_e32 v8, 0x437f0080, v8              ; 0x437f0080=255.002f
  0790: v_mov_b32_e32 v40, 0
  0794: v_mul_legacy_f32_e32 v9, 0x437f0080, v9              ; 0x437f0080=255.002f
  079c: v_cvt_u32_f32_e32 v35, v8
  07a0: v_mov_b32_e32 v37, v40
  07a4: v_mov_b32_e32 v38, v40
  07a8: v_mov_b32_e32 v39, v40
  07ac: v_add_nc_u32_e32 v36, -1, v35
  07b0: s_waitcnt lgkmcnt(0)
  07b4: s_buffer_load_dwordx16 s[0:15], s[20:23], 0x1a0
  07bc: s_buffer_load_dword s47, s[64:67], 88
  07c4: s_buffer_load_dwordx16 s[16:31], s[20:23], 0x160
  07cc: v_fma_f32 v17, s52, v1, s56
  07d4: v_fma_f32 v23, s80, v1, s76
  07dc: v_fma_f32 v24, s81, v1, s77
  07e4: v_fma_f32 v25, s82, v1, s78
  07ec: v_fma_f32 v18, s53, v1, s57
  07f4: v_fmac_f32_e32 v17, s48, v2
  07f8: v_fmac_f32_e32 v23, s72, v2
  07fc: v_fmac_f32_e32 v24, s73, v2
  0800: v_fmac_f32_e32 v25, s74, v2
  0804: s_buffer_load_dwordx2 s[56:57], s[60:63], 68
  080c: s_buffer_load_dwordx2 s[52:53], s[64:67], 0x64
  0814: v_fmac_f32_e32 v23, s68, v3
  0818: v_fmac_f32_e32 v24, s69, v3
  081c: v_fmac_f32_e32 v17, s44, v3
  0820: v_fma_f32 v19, s54, v1, s58
  0828: v_fmac_f32_e32 v18, s49, v2
  082c: s_waitcnt lgkmcnt(0)
  0830: v_mul_legacy_f32_e32 v26, s1, v23
  0834: v_mul_legacy_f32_e32 v32, s0, v23
  0838: s_lshr_b32 s1, s47, 1
  083c: v_fmac_f32_e32 v25, s70, v3
  0840: s_and_b32 s1, 1, s1
  0844: v_fmac_f32_e32 v26, s5, v24
  0848: s_cmp_eq_u32 s1, 1
  084c: v_mul_legacy_f32_e32 v43, s2, v23
  0850: s_cselect_b64 s[0:1], exec, 0
  0854: s_addk_i32 s91, 0xa0
  0858: v_fmac_f32_e32 v32, s4, v24
  085c: v_fmac_f32_e32 v19, s50, v2
  0860: v_mul_legacy_f32_e32 v23, s3, v23
  0864: v_fmac_f32_e32 v18, s45, v3
  0868: v_mul_legacy_f32_e32 v34, s16, v17
  086c: v_mul_legacy_f32_e32 v33, s17, v17
  0870: v_mul_legacy_f32_e32 v42, s18, v17
  0874: v_mul_legacy_f32_e32 v8, s19, v17
  0878: s_buffer_load_dword s4, s[36:39], s91
  0880: v_fmac_f32_e32 v26, s9, v25
  0884: v_fmac_f32_e32 v23, s7, v24
  0888: v_fmac_f32_e32 v43, s6, v24
  088c: v_fmac_f32_e32 v32, s8, v25
  0890: v_fmac_f32_e32 v19, s46, v3
  0894: v_fmac_f32_e32 v8, s23, v18
  0898: v_fmac_f32_e32 v42, s22, v18
  089c: v_fmac_f32_e32 v33, s21, v18
  08a0: v_fmac_f32_e32 v34, s20, v18
  08a4: v_add_f32_e32 v24, s13, v26
  08a8: v_ashrrev_i32_e32 v41, 7, v36
  08ac: v_fmac_f32_e32 v8, s27, v19
  08b0: v_fmac_f32_e32 v33, s25, v19
  08b4: v_fmac_f32_e32 v34, s24, v19
  08b8: v_mul_legacy_f32_e32 v24, -0.5, v24
  08bc: v_fmac_f32_e32 v23, s11, v25
  08c0: v_fmac_f32_e32 v43, s10, v25
  08c4: v_add_f32_e64 v44, v32, s12 div:2
  08cc: v_fmac_f32_e32 v42, s26, v19
  08d0: v_cmp_gt_u32_e32 vcc, 2, v41
  08d4: s_cmp_lt_u32 s52, 20
  08d8: v_cvt_u32_f32_e32 v32, v9
  08dc: v_add_f32_e32 v26, s15, v23
  08e0: v_add_f32_e32 v25, s14, v43
  08e4: v_add_f32_e32 v8, s31, v8
  08e8: v_add_f32_e32 v9, s30, v42
  08ec: v_add_f32_e32 v33, s29, v33
  08f0: v_add_f32_e32 v34, s28, v34
  08f4: v_mul_legacy_f32_e32 v23, s56, v44
  08f8: v_mul_legacy_f32_e32 v24, s57, v24
  08fc: s_cselect_b64 s[2:3], exec, 0
  0900: s_and_b64 s[2:3], vcc, s[2:3]
  0904: s_and_saveexec_b64 s[2:3], s[2:3]
  0908: s_cbranch_execz 7                                    ; -> L_0928
  090c: v_lshlrev_b32_e32 v37, 4, v41
  0910: v_lshl_add_u32 v38, s52, 5, v37
  0918: s_waitcnt lgkmcnt(0)
  091c: v_mov_b32_e32 v37, s4
  0920: buffer_load_dwordx4 v[37:40], v[37:38], s[40:43], 0 idxen offen
L_0928:
  0928: s_mov_b64 exec, s[2:3]
  092c: v_add_nc_u32_e32 v45, -1, v32
  0930: v_mov_b32_e32 v44, 0
  0934: s_cmp_lt_u32 s53, 20
  0938: s_cselect_b64 s[2:3], exec, 0
  093c: v_ashrrev_i32_e32 v46, 7, v45
  0940: v_mov_b32_e32 v41, v44
  0944: v_mov_b32_e32 v42, v44
  0948: v_mov_b32_e32 v43, v44
  094c: v_cmp_gt_u32_e32 vcc, 2, v46
  0950: s_and_b64 s[2:3], vcc, s[2:3]
  0954: s_and_saveexec_b64 s[2:3], s[2:3]
  0958: s_cbranch_execz 7                                    ; -> L_0978
  095c: s_lshl_b32 s5, s53, 5
  0960: s_waitcnt lgkmcnt(0)
  0964: v_mov_b32_e32 v41, s4
  0968: v_lshl_add_u32 v42, v46, 4, s5
  0970: buffer_load_dwordx4 v[41:44], v[41:42], s[40:43], 0 idxen offen offset:640
L_0978:
  0978: s_mov_b64 exec, s[2:3]
  097c: v_mov_b32_e32 v46, 0
  0980: s_mov_b64 s[2:3], exec
  0984: v_cmpx_gt_u32_e32 0x100, v36
  098c: s_cbranch_execz 16                                   ; -> L_09d0
  0990: v_add_nc_u32_e32 v35, -1, v35
  0994: v_bfe_u32 v36, v35, 5, 2
  099c: v_lshlrev_b32_e64 v35, v35, 1
  09a4: v_cmp_eq_u32_e32 vcc, 1, v36
  09a8: s_waitcnt vmcnt(0)
  09ac: v_cndmask_b32_e32 v37, v37, v38, vcc
  09b0: v_cmp_eq_u32_e32 vcc, 2, v36
  09b4: v_cndmask_b32_e32 v37, v37, v39, vcc
  09b8: v_cmp_eq_u32_e32 vcc, 3, v36
  09bc: v_cndmask_b32_e32 v36, v37, v40, vcc
  09c0: v_and_b32_e32 v35, v36, v35
  09c4: v_cmp_ne_u32_e32 vcc, 0, v35
  09c8: v_cndmask_b32_e64 v46, 0, -1, vcc
L_09d0:
  09d0: s_mov_b64 exec, s[2:3]
  09d4: v_cmp_eq_u32_e32 vcc, -1, v46
  09d8: v_mov_b32_e32 v35, -1
  09dc: s_xor_b64 s[2:3], vcc, -1
  09e0: s_and_saveexec_b64 s[2:3], s[2:3]
  09e4: s_cbranch_execz 29                                   ; -> L_0a5c
  09e8: v_mov_b32_e32 v35, 0
  09ec: s_waitcnt lgkmcnt(0)
  09f0: s_mov_b64 s[4:5], exec
  09f4: v_cmpx_gt_u32_e32 0x100, v45
  09fc: s_cbranch_execz 16                                   ; -> L_0a40
  0a00: v_add_nc_u32_e32 v35, -1, v32
  0a04: v_bfe_u32 v36, v35, 5, 2
  0a0c: v_lshlrev_b32_e64 v35, v35, 1
  0a14: v_cmp_eq_u32_e32 vcc, 1, v36
  0a18: s_waitcnt vmcnt(0)
  0a1c: v_cndmask_b32_e32 v37, v41, v42, vcc
  0a20: v_cmp_eq_u32_e32 vcc, 2, v36
  0a24: v_cndmask_b32_e32 v37, v37, v43, vcc
  0a28: v_cmp_eq_u32_e32 vcc, 3, v36
  0a2c: v_cndmask_b32_e32 v36, v37, v44, vcc
  0a30: v_and_b32_e32 v35, v36, v35
  0a34: v_cmp_ne_u32_e32 vcc, 0, v35
  0a38: v_cndmask_b32_e64 v35, 0, -1, vcc
L_0a40:
  0a40: s_mov_b64 exec, s[4:5]
  0a44: v_cmp_eq_u32_e32 vcc, 59, v32
  0a48: s_and_b64 s[0:1], vcc, s[0:1]
  0a4c: v_cmp_eq_u32_e32 vcc, -1, v35
  0a50: s_or_b64 s[0:1], vcc, s[0:1]
  0a54: v_cndmask_b32_e64 v35, 0, -1, s[0:1]
L_0a5c:
  0a5c: s_mov_b64 exec, s[2:3]
  0a60: v_cmp_eq_u32_e32 vcc, -1, v35
  0a64: v_pack_b32_f16 v32, v15, v16
  0a6c: v_pack_b32_f16 v35, v31, v30
  0a74: v_mov_b32_e32 v15, 0x3c003c00                        ; 0x3c003c00=0.007826805f
  0a7c: v_mov_b32_e32 v16, 0x3c00
  0a84: v_cndmask_b32_e64 v36, v34, 0, vcc
  0a8c: v_pack_b32_f16 v34, v11, v13
  0a94: s_waitcnt vmcnt(0)
  0a98: v_cndmask_b32_e64 v37, v33, 0, vcc
  0aa0: v_cndmask_b32_e64 v38, v9, -1.0, vcc
  0aa8: v_pack_b32_f16 v9, v20, v29
  0ab0: v_cndmask_b32_e64 v39, v8, 1.0, vcc
  0ab8: v_pack_b32_f16 v33, 1.0, v4
  0ac0: v_mov_b32_e32 v20, 0
  0ac4: v_pack_b32_f16 v11, v21, v22
  0acc: v_pack_b32_f16 v13, v27, v28
L_0ad4:
  0ad4: s_mov_b64 exec, s[84:85]
  0ad8: s_add_i32 s88, s88, 1
  0adc: s_or_b32 s2, s90, s89
  0ae0: s_mov_b64 s[0:1], exec
  0ae4: v_cmpx_gt_u32_e32 s88, v0
  0ae8: s_cbranch_execz 17                                   ; -> L_0b30
  0aec: v_add_nc_u32_e32 v4, s2, v0
  0af0: v_lshl_add_u32 v4, v4, 2, s94
  0af8: s_nop 0
  0afc: buffer_load_dword v4, v4, s[32:35], 0 offen
  0b04: s_waitcnt vmcnt(0)
  0b08: v_lshlrev_b32_e32 v8, 3, v4
  0b0c: v_lshlrev_b32_e32 v21, 6, v4
  0b10: v_and_b32_e32 v22, 0x7f, v4
  0b18: v_and_b32_e32 v8, 0x1fc00, v8
  0b20: v_and_b32_e32 v21, 0x7f00000, v21
  0b28: v_or3_b32 v4, v22, v8, v21
L_0b30:
  0b30: s_mov_b64 exec, s[0:1]
  0b34: s_cmp_eq_u32 s86, 0
  0b38: s_movk_i32 s14, 0x80
  0b3c: s_cselect_b64 s[0:1], exec, 0
  0b40: s_cmp_eq_u32 s88, 0
  0b44: s_cselect_b64 s[2:3], exec, 0
  0b48: s_cmp_lt_u32 s14, s86
  0b4c: s_waitcnt lgkmcnt(0)
  0b50: s_cselect_b64 s[4:5], exec, 0
  0b54: s_cmp_lt_u32 s14, s88
  0b58: s_cselect_b64 s[6:7], exec, 0
  0b5c: s_or_b64 s[0:1], s[0:1], s[2:3]
  0b60: s_or_b64 s[2:3], s[4:5], s[6:7]
  0b64: s_or_b64 s[0:1], s[2:3], s[0:1]
  0b68: v_cndmask_b32_e64 v8, 0, 1, s[0:1]
  0b70: v_readfirstlane_b32 s0, v8
  0b74: s_and_b32 s0, 1, s0
  0b78: s_cmp_eq_u32 s0, 1
  0b7c: s_mov_b64 s[0:1], exec
  0b80: s_cselect_b64 s[2:3], exec, 0
  0b84: v_cndmask_b32_e64 v8, s86, 1, s[2:3]
  0b8c: v_cndmask_b32_e64 v21, s88, 1, s[2:3]
  0b94: s_xor_b64 s[4:5], s[2:3], -1
  0b98: v_readfirstlane_b32 s6, v8
  0b9c: v_readfirstlane_b32 s7, v21
  0ba0: v_cmpx_eq_u32_e32 0, v0
  0ba4: s_cbranch_execz 13                                   ; -> L_0bdc
  0ba8: s_lshl_b32 s7, s7, 12
  0bac: s_andn2_b64 vcc, exec, s[2:3]
  0bb0: s_or_b32 s6, s7, s6
  0bb4: s_mov_b32 m0, s6
  0bb8: s_sendmsg sendmsg(MSG_GS_ALLOC_REQ)
  0bbc: s_waitcnt vmcnt(0), expcnt(0), lgkmcnt(0)
  0bc0: s_cbranch_vccnz 6                                    ; -> L_0bdc
  0bc4: s_barrier
  0bc8: v_bfrev_b32_e32 v8, 1
  0bcc: exp pos0 off, off, off, off done
  0bd4: exp prim v8, off, off, off done
L_0bdc:
  0bdc: s_waitcnt expcnt(0)
  0be0: s_mov_b64 exec, s[0:1]
  0be4: s_barrier
  0be8: v_cmp_gt_u32_e32 vcc, s88, v0
  0bec: s_and_b64 s[0:1], vcc, s[4:5]
  0bf0: s_and_saveexec_b64 s[6:7], s[0:1]
  0bf4: s_cbranch_execz 18                                   ; -> L_0c40
  0bf8: v_bfe_u32 v8, v4, 10, 10
  0c00: v_bfe_u32 v21, v4, 20, 10
  0c08: v_and_b32_e32 v22, 0x3ff, v4
  0c10: v_cmp_le_u32_e32 vcc, s86, v8
  0c14: v_cmp_le_u32_e64 s[2:3], s86, v21
  0c1c: v_cmp_le_u32_e64 s[0:1], s86, v22
  0c24: s_or_b64 s[2:3], vcc, s[2:3]
  0c28: s_or_b64 s[0:1], s[0:1], s[2:3]
  0c2c: v_cndmask_b32_e64 v4, v4, 0x80000000, s[0:1]         ; 0x80000000=-0f
  0c38: exp prim v4, off, off, off done
L_0c40:
  0c40: s_waitcnt expcnt(0)
  0c44: s_mov_b64 exec, s[6:7]
  0c48: v_cmp_gt_u32_e32 vcc, s86, v0
  0c4c: s_and_b64 s[0:1], vcc, s[4:5]
  0c50: s_and_saveexec_b64 s[0:1], s[0:1]
  0c54: s_cbranch_execz 22                                   ; -> L_0cb0
  0c58: v_mov_b32_e32 v0, 0x3c00
  0c60: v_mov_b32_e32 v22, 0x3c003c00                        ; 0x3c003c00=0.007826805f
  0c68: exp param1 v9, v10, v11, v12
  0c70: exp param0 v32, v33, v34, v35
  0c78: exp param3 v13, v14, v15, v16
  0c80: exp param5 v22, v0, off, off
  0c88: exp param2 v17, v18, v19, v20
  0c90: exp param4 v23, v24, v25, v26
  0c98: exp pos0 v36, v37, v38, v39 done
  0ca0: exp param6 v5, v6, v7, off
  0ca8: exp param7 v1, v2, v3, off
L_0cb0:
  0cb0: s_endpgm
