; ============================================================================
; SHADER: MSNC_VS_MirrorReflectionPedTransformSkinD_4730a408_Wrapped
; STAGE:  MS | WAVE: 64 | CODE: 0x588..0x2cc4 (10044B, header) | INSNS: 1954 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (18 entries):
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x008 (  8) reg= 28 stride=416 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x028 ( 40) reg=  4 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x0a0 (160) reg=260 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x0c0 (192) reg=155 stride=100 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x1b8 (440) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x1d8 (472) reg= 19 stride=1280 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x290 (656) reg=152 stride=256 dw=4
;   srv  root=table        slot= 0 sgpr=s16 tbl_off=0x2c8 (712) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x000 (  0) reg=  8 stride=128 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x008 (  8) reg= 20 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x010 ( 16) reg=  9 stride=68 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x020 ( 32) reg= 78 stride=1 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x028 ( 40) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s17 tbl_off=0x030 ( 48) reg=  2 stride=64 dw=4
;   cbv  root=table        slot= 1 sgpr=s17 tbl_off=0x038 ( 56) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s17 tbl_off=0x040 ( 64) reg=  1 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s17 tbl_off=0x048 ( 72) reg=  4 stride=0 dw=4
;   srv  root=descriptor   slot= 3 sgpr=s19 tbl_off=0x000 (  0) reg=  0 stride=1 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=20 type=immediate_sampler sgpr=s8..s8 base_reg=29 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s8..s8 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s8..s8 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s8..s8 base_reg=24 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s8..s8 base_reg=8 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s8..s8 base_reg=28 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s8..s8 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s8..s8 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s8..s8 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s8..s8 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s8..s8 base_reg=12 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s8..s8 base_reg=13 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s8..s8 base_reg=19 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s8..s8 base_reg=27 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s8..s8 base_reg=9 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s8..s8 base_reg=10 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s8..s8 base_reg=30 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s8..s8 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s8..s8 base_reg=1 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s8..s8 base_reg=18 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s8..s8 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s16..s16 base_reg=337 tbl_off=0x000
;   slot= 0 type=table          sgpr=s16..s16 base_reg=28 tbl_off=0x008
;   slot= 0 type=table          sgpr=s16..s16 base_reg=26 tbl_off=0x010
;   slot= 0 type=table          sgpr=s16..s16 base_reg=362 tbl_off=0x018
;   slot= 0 type=table          sgpr=s16..s16 base_reg=360 tbl_off=0x020
;   slot= 0 type=table          sgpr=s16..s16 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s16..s16 base_reg=261 tbl_off=0x030
;   slot= 0 type=table          sgpr=s16..s16 base_reg=347 tbl_off=0x038
;   slot= 1 type=table          sgpr=s17..s17 base_reg=2 tbl_off=0x030
;   slot= 1 type=table          sgpr=s17..s17 base_reg=8 tbl_off=0x000
;   slot= 1 type=table          sgpr=s17..s17 base_reg=20 tbl_off=0x008
;   slot= 1 type=table          sgpr=s17..s17 base_reg=9 tbl_off=0x010
;   slot= 1 type=table          sgpr=s17..s17 base_reg=286 tbl_off=0x018
;   slot= 1 type=table          sgpr=s17..s17 base_reg=78 tbl_off=0x020
;   slot= 1 type=table          sgpr=s17..s17 base_reg=16 tbl_off=0x028
;   slot= 1 type=table          sgpr=s17..s17 base_reg=0 tbl_off=0x038
;   slot= 2 type=table          sgpr=s18..s18 base_reg=7 tbl_off=0x000
;   slot= 3 type=descriptor     sgpr=s19..s20 base_reg=0 tbl_off=0x000
;   slot= 4 type=constants      sgpr=s21..s22 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s23..s23 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s24..s24 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s1, s20
  0018: s_mov_b32 s0, s19
  001c: s_mov_b32 s18, s17
  0020: s_mov_b64 exec, -1
  0024: s_mov_b32 s19, 0
  0028: v_readfirstlane_b32 s2, v5
  002c: s_load_dwordx4 s[20:23], s[18:19], 0x80
  0034: v_mbcnt_lo_u32_b32 v0, -1, 0
  003c: s_bfe_u32 s3, s3, 0x40018
  0044: s_mov_b64 s[60:61], exec
  0048: s_lshr_b32 s4, s2, 7
  004c: v_mbcnt_hi_u32_b32 v0, -1, v0
  0054: s_lshl_b32 s6, s4, 4
  0058: s_or_b32 s6, s6, 12
  005c: v_lshl_add_u32 v0, s3, 6, v0
  0064: s_waitcnt lgkmcnt(0)
  0068: s_buffer_load_dword s5, s[20:23], null
  0070: s_buffer_load_dwordx2 s[2:3], s[20:23], null
  0078: s_waitcnt lgkmcnt(0)
  007c: s_and_b32 s5, s5, 0x1ffff
  0084: s_cmp_gt_u32 s5, s4
  0088: s_cselect_b32 s14, s6, 12
  008c: s_lshl_b32 s6, s2, 4
  0090: s_buffer_load_dwordx2 s[4:5], s[20:23], s14
  0098: s_and_b32 s6, s6, 0x1ffff0
  00a0: s_mov_b32 s2, 0x10000
  00a8: s_or_b32 s63, s6, 12
  00ac: s_waitcnt lgkmcnt(0)
  00b0: s_and_b32 s62, s4, 0x7f
  00b8: s_lshl_b32 s7, s4, 1
  00bc: s_bfe_u32 s64, s4, 0x70007
  00c4: s_lshr_b32 s65, s5, 16
  00c8: s_add_i32 s62, s62, 1
  00cc: s_and_b32 s66, s7, s2
  00d0: v_cmpx_gt_u32_e32 s62, v0
  00d4: s_cbranch_execz 0x916                                ; -> L_2530
  00d8: s_or_b32 s9, s1, 0x10000
  00e0: s_mov_b32 s32, 0xffff
  00e8: s_lshl_b32 s4, s4, 2
  00ec: s_and_b32 s1, s5, s32
  00f0: s_and_b32 s2, s4, s2
  00f4: s_mov_b32 s17, 0
  00f8: s_or_b32 s1, s2, s1
  00fc: s_mov_b32 s11, 0x11014fac                            ; 0x11014fac=f16(30.688,0.00061083)
  0104: s_lshl_b32 s2, s1, 1
  0108: s_lshl_b32 s1, s3, 2
  010c: s_add_i32 s2, s2, s63
  0110: s_mov_b32 s10, -1
  0114: s_add_i32 s2, s2, s1
  0118: s_mov_b32 s8, s0
  011c: v_lshl_add_u32 v1, v0, 1, s2
  0124: s_load_dwordx4 s[28:31], s[16:17], 0xb20
  012c: s_load_dwordx4 s[24:27], s[18:19], 64
  0134: s_buffer_load_dwordx4 s[12:15], s[8:11], null
  013c: v_and_b32_e32 v2, 0x7ffffffc, v1
  0144: v_lshrrev_b32_e32 v1, 1, v1
  0148: buffer_load_dword v2, v2, s[20:23], 0 offen
  0150: v_and_b32_e32 v1, 1, v1
  0154: v_cmp_eq_u32_e32 vcc, 1, v1
  0158: s_waitcnt lgkmcnt(0)
  015c: s_buffer_load_dword s33, s[24:27], 20
  0164: s_lshr_b32 s0, s12, 7
  0168: s_lshr_b32 s1, s12, 3
  016c: s_and_b32 s0, s0, 0x1fffffc
  0174: s_and_b32 s1, s1, 60
  0178: s_waitcnt lgkmcnt(0)
  017c: s_mul_i32 s12, s33, 48
  0180: s_add_i32 s33, s12, 28
  0184: s_or_b32 s42, s12, 4
  0188: s_buffer_load_dword s12, s[28:31], s42
  0190: s_buffer_load_dword s28, s[28:31], s33
  0198: s_waitcnt vmcnt(0)
  019c: v_and_b32_e32 v3, 0xffff, v2
  01a4: v_lshrrev_b32_e32 v2, 16, v2
  01a8: v_cndmask_b32_e32 v4, v3, v2, vcc
  01ac: v_mad_u32_u24 v1, s1, v4, s0
  01b4: s_buffer_load_dwordx8 s[0:7], s[8:11], 96
  01bc: buffer_load_dwordx2 v[1:2], v1, s[8:11], 0 offen
  01c4: s_waitcnt lgkmcnt(0)
  01c8: s_cmp_eq_u32 s3, 0
  01cc: s_waitcnt vmcnt(0)
  01d0: v_lshlrev_b32_e32 v3, 8, v2
  01d4: v_cvt_f32_u32_sdwa v2, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  01dc: v_perm_b32 v3, v3, v1, 0xc060500
  01e8: v_lshrrev_b32_e32 v1, 8, v1
  01ec: v_cvt_f32_u32_e32 v5, v3
  01f0: v_cvt_f32_u32_e32 v3, v1
  01f4: v_mad_f32 v1, s6, v2, s2
  01fc: v_mad_f32 v2, s5, v5, s1
  0204: v_mad_f32 v3, s4, v3, s0
  020c: s_cbranch_scc1 9                                     ; -> L_0234
  0210: s_cmp_eq_u32 s3, 1
  0214: s_cselect_b64 s[0:1], exec, 0
  0218: v_cndmask_b32_e64 v5, v3, v2, s[0:1]
  0220: v_cndmask_b32_e64 v2, v2, v1, s[0:1]
  0228: v_cndmask_b32_e64 v3, v1, v3, s[0:1]
  0230: v_mov_b32_e32 v1, v5
L_0234:
  0234: s_buffer_load_dword s1, s[8:11], 24
  023c: s_buffer_load_dword s0, s[8:11], 32
  0244: s_lshr_b32 s46, s28, 16
  0248: s_and_b32 s67, s12, s32
  024c: s_waitcnt lgkmcnt(0)
  0250: s_lshr_b32 s2, s1, 3
  0254: s_lshr_b32 s3, s1, 7
  0258: s_mov_b32 s1, 0x1fffffc
  0260: s_and_b32 s2, s2, 60
  0264: s_and_b32 s3, s3, s1
  0268: v_mad_u32_u24 v5, s2, v4, s3
  0270: s_lshr_b32 s2, s0, 3
  0274: s_lshr_b32 s3, s0, 7
  0278: s_and_b32 s2, s2, 60
  027c: s_and_b32 s1, s3, s1
  0280: tbuffer_load_format_xyzw v[40:43], v5, s[8:11], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen
  0288: v_mad_u32_u24 v5, s2, v4, s1
  0290: s_and_b32 s0, s0, 15
  0294: s_cmp_lg_u32 s0, 5
  0298: s_cbranch_scc1 3                                     ; -> L_02a8
  029c: tbuffer_load_format_xyzw v[18:21], v5, s[8:11], 0 format:[BUF_FMT_8_8_8_8_UINT] offen
  02a4: s_branch 2                                           ; -> L_02b0
L_02a8:
  02a8: buffer_load_dwordx4 v[18:21], v5, s[8:11], 0 offen
L_02b0:
  02b0: s_buffer_load_dword s12, s[8:11], 68
  02b8: s_waitcnt lgkmcnt(0)
  02bc: s_lshr_b32 s0, s12, 3
  02c0: s_lshr_b32 s2, s12, 7
  02c4: s_and_b32 s1, s0, 60
  02c8: s_mov_b32 s0, 0x1fffffc
  02d0: s_and_b32 s2, s2, s0
  02d4: v_mad_u32_u24 v5, s1, v4, s2
  02dc: s_mov_b32 s1, 0xbf008081                             ; 0xbf008081=-0.5019608f
  02e4: s_lshr_b32 s2, s15, 7
  02e8: s_and_b32 s0, s2, s0
  02ec: buffer_load_dword v9, v5, s[8:11], 0 offen
  02f4: tbuffer_load_format_xyzw v[5:8], v5, s[8:11], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen offset:4
  02fc: s_waitcnt vmcnt(1)
  0300: v_cvt_f32_f16_e32 v10, v9
  0304: v_cvt_f32_ubyte2_e32 v11, v9
  0308: v_cvt_f32_ubyte3_e32 v9, v9
  030c: s_waitcnt vmcnt(0)
  0310: v_add_f32_e32 v5, 0xbf008081, v5                     ; 0xbf008081=-0.5019608f
  0318: v_max_f32_e32 v10, 0, v10
  031c: v_fma_f32 v11, 0x3b808081, v11, s1                   ; 0x3b808081=0.003921569f
  0328: v_fma_f32 v9, 0x3b808081, v9, s1                     ; 0x3b808081=0.003921569f
  0334: s_lshr_b32 s1, s15, 3
  0338: v_mul_legacy_f32_e32 v33, v5, v10
  033c: v_add_f32_e32 v5, 0xbf008081, v7                     ; 0xbf008081=-0.5019608f
  0344: v_mul_legacy_f32_e32 v23, v11, v10
  0348: v_add_f32_e32 v11, 0xbf008081, v6                    ; 0xbf008081=-0.5019608f
  0350: v_add_f32_e32 v7, 0xbf008081, v8                     ; 0xbf008081=-0.5019608f
  0358: s_and_b32 s1, s1, 60
  035c: v_mul_legacy_f32_e32 v35, v5, v10
  0360: v_mad_u32_u24 v5, s1, v4, s0
  0368: v_mul_legacy_f32_e32 v22, v9, v10
  036c: v_mul_legacy_f32_e32 v24, v11, v10
  0370: v_mul_legacy_f32_e32 v34, v7, v10
  0374: s_and_b32 s0, s15, 15
  0378: s_cmp_lg_u32 s0, 2
  037c: s_cbranch_scc1 3                                     ; -> L_038c
  0380: buffer_load_dwordx2 v[5:6], v5, s[8:11], 0 offen
  0388: s_branch 5                                           ; -> L_03a0
L_038c:
  038c: tbuffer_load_format_xy v[5:6], v5, s[8:11], 0 format:[BUF_FMT_16_16_SNORM] offen
  0394: s_waitcnt vmcnt(0)
  0398: v_mul_legacy_f32_e32 v5, s7, v5
  039c: v_mul_legacy_f32_e32 v6, s7, v6
L_03a0:
  03a0: s_buffer_load_dword s0, s[8:11], 16
  03a8: s_waitcnt lgkmcnt(0)
  03ac: s_lshr_b32 s1, s0, 3
  03b0: s_lshr_b32 s2, s0, 7
  03b4: s_and_b32 s1, s1, 60
  03b8: s_and_b32 s2, s2, 0x1fffffc
  03c0: s_and_b32 s0, s0, 15
  03c4: v_mad_u32_u24 v7, s1, v4, s2
  03cc: s_cmp_lg_u32 s0, 2
  03d0: s_cbranch_scc1 3                                     ; -> L_03e0
  03d4: buffer_load_dwordx2 v[7:8], v7, s[8:11], 0 offen
  03dc: s_branch 6                                           ; -> L_03f8
L_03e0:
  03e0: tbuffer_load_format_xy v[7:8], v7, s[8:11], 0 format:[BUF_FMT_16_16_SNORM] offen
  03e8: s_waitcnt vmcnt(0)
  03ec: v_mul_legacy_f32_e32 v7, s7, v7
  03f0: v_mul_legacy_f32_e32 v8, s7, v8
  03f4: s_nop 0
L_03f8:
  03f8: s_buffer_load_dwordx4 s[36:39], s[8:11], 52
  0400: s_waitcnt lgkmcnt(0)
  0404: s_lshr_b32 s0, s37, 3
  0408: s_lshr_b32 s1, s37, 7
  040c: s_and_b32 s0, s0, 60
  0410: s_and_b32 s1, s1, 0x1fffffc
  0418: v_mad_u32_u24 v9, s0, v4, s1
  0420: s_and_b32 s0, s37, 15
  0424: s_cmp_lg_u32 s0, 2
  0428: s_cbranch_scc1 3                                     ; -> L_0438
  042c: buffer_load_dwordx2 v[9:10], v9, s[8:11], 0 offen
  0434: s_branch 6                                           ; -> L_0450
L_0438:
  0438: tbuffer_load_format_xy v[9:10], v9, s[8:11], 0 format:[BUF_FMT_16_16_SNORM] offen
  0440: s_waitcnt vmcnt(0)
  0444: v_mul_legacy_f32_e32 v9, s7, v9
  0448: v_mul_legacy_f32_e32 v10, s7, v10
  044c: s_nop 0
L_0450:
  0450: s_lshr_b32 s0, s38, 3
  0454: s_lshr_b32 s1, s38, 7
  0458: s_and_b32 s0, s0, 60
  045c: s_and_b32 s1, s1, 0x1fffffc
  0464: v_mad_u32_u24 v11, s0, v4, s1
  046c: s_and_b32 s0, s38, 15
  0470: s_cmp_lg_u32 s0, 2
  0474: s_cbranch_scc1 3                                     ; -> L_0484
  0478: buffer_load_dwordx2 v[11:12], v11, s[8:11], 0 offen
  0480: s_branch 5                                           ; -> L_0498
L_0484:
  0484: tbuffer_load_format_xy v[11:12], v11, s[8:11], 0 format:[BUF_FMT_16_16_SNORM] offen
  048c: s_waitcnt vmcnt(0)
  0490: v_mul_legacy_f32_e32 v11, s7, v11
  0494: v_mul_legacy_f32_e32 v12, s7, v12
L_0498:
  0498: s_lshr_b32 s0, s14, 3
  049c: s_lshr_b32 s1, s14, 7
  04a0: s_and_b32 s0, s0, 60
  04a4: s_and_b32 s1, s1, 0x1fffffc
  04ac: v_mad_u32_u24 v13, s0, v4, s1
  04b4: s_mov_b64 s[0:1], exec
  04b8: buffer_load_dword v13, v13, s[8:11], 0 offen
  04c0: s_waitcnt vmcnt(0)
  04c4: v_cmpx_gt_i32_e32 0, v13
  04c8: s_cbranch_execz 71                                   ; -> L_05e8
  04cc: v_and_b32_e32 v14, 0x3ff, v13
  04d4: v_bfe_u32 v15, v13, 10, 10
  04dc: s_mov_b32 s2, 0x3bc9422c                             ; 0x3bc9422c=0.006141922f
  04e4: v_cvt_f32_u32_e32 v14, v14
  04e8: v_cvt_f32_u32_e32 v15, v15
  04ec: v_fma_f32 v14, 0x3b002008, v14, -1.0                 ; 0x3b002008=0.001955034f
  04f8: v_fma_f32 v15, 0x3b002008, v15, -1.0                 ; 0x3b002008=0.001955034f
  0504: v_sub_f32_e64 v16, 1.0, |v14|
  050c: v_cmp_le_f32_e32 vcc, 0, v15
  0510: v_sub_f32_e64 v16, v16, |v15|
  0518: v_max_f32_e64 v17, -v16, -v16 clamp
  0520: v_cndmask_b32_e64 v25, v17, -v17, vcc
  0528: v_cmp_le_f32_e32 vcc, 0, v14
  052c: v_add_f32_e32 v15, v25, v15
  0530: v_cndmask_b32_e64 v17, v17, -v17, vcc
  0538: v_bfe_u32 v25, v13, 20, 10
  0540: v_add_f32_e32 v14, v17, v14
  0544: v_mul_legacy_f32_e32 v17, v15, v15
  0548: v_cvt_f32_u32_e32 v25, v25
  054c: v_fmac_f32_e32 v17, v14, v14
  0550: v_fma_f32 v25, v25, s2, 0xc0490fdb                   ; 0xc0490fdb=-3.141593f
  055c: v_fmac_f32_e32 v17, v16, v16
  0560: v_mul_legacy_f32_e32 v27, 0.15915494, v25
  0564: v_rsq_f32_e32 v17, v17
  0568: v_trunc_f32_e32 v27, v27
  056c: v_mul_legacy_f32_e32 v37, v17, v16
  0570: v_mul_legacy_f32_e32 v44, v15, v17
  0574: v_fma_f32 v15, v25, 0.15915494, -v27
  057c: v_mul_legacy_f32_e32 v48, v14, v17
  0580: v_cmp_le_f32_e32 vcc, 0, v37
  0584: v_cndmask_b32_e64 v26, -1.0, 1.0, vcc
  058c: v_fma_f32 v16, v17, v16, v26
  0594: v_sin_f32_e32 v17, v15
  0598: v_mul_legacy_f32_e32 v25, v26, v48
  059c: v_rcp_f32_e32 v16, v16
  05a0: v_cos_f32_e32 v15, v15
  05a4: v_mul_legacy_f32_e32 v14, v44, v16
  05a8: v_mul_legacy_f32_e32 v16, v16, v48
  05ac: v_mul_legacy_f32_e32 v27, v14, v48
  05b0: v_fma_f32 v14, v14, v44, -v26
  05b8: v_fma_f32 v16, v16, v25, -1.0
  05c0: v_mul_legacy_f32_e32 v26, v26, v27
  05c4: v_mul_legacy_f32_e32 v27, v27, v17
  05c8: v_mul_legacy_f32_e32 v14, v14, v17
  05cc: v_mul_legacy_f32_e32 v17, v44, v17
  05d0: v_fma_f32 v31, v16, v15, -v27
  05d8: v_fma_f32 v30, v26, v15, -v14
  05e0: v_fma_f32 v29, v25, v15, -v17
L_05e8:
  05e8: s_andn2_b64 exec, s[0:1], exec
  05ec: s_cbranch_execz 62                                   ; -> L_06e8
  05f0: v_bfe_u32 v14, v13, 16, 7
  05f8: v_cvt_f32_ubyte0_e32 v15, v13
  05fc: v_bfe_u32 v16, v13, 23, 7
  0604: v_cvt_f32_ubyte1_e32 v17, v13
  0608: v_cvt_f32_ubyte0_e32 v14, v14
  060c: v_fma_f32 v15, 0x3c008081, v15, -1.0                 ; 0x3c008081=0.007843138f
  0618: v_cvt_f32_ubyte0_e32 v16, v16
  061c: v_fma_f32 v17, 0x3c008081, v17, -1.0                 ; 0x3c008081=0.007843138f
  0628: v_fma_f32 v14, 0x3c810204, v14, -1.0                 ; 0x3c810204=0.01574803f
  0634: v_sub_f32_e64 v25, 1.0, |v15|
  063c: v_fma_f32 v16, 0x3c810204, v16, -1.0                 ; 0x3c810204=0.01574803f
  0648: v_cmp_le_f32_e32 vcc, 0, v17
  064c: v_sub_f32_e64 v26, 1.0, |v14|
  0654: v_sub_f32_e64 v25, v25, |v17|
  065c: v_sub_f32_e64 v26, v26, |v16|
  0664: v_max_f32_e64 v27, -v25, -v25 clamp
  066c: v_max_f32_e64 v28, -v26, -v26 clamp
  0674: v_cndmask_b32_e64 v29, v27, -v27, vcc
  067c: v_cmp_le_f32_e32 vcc, 0, v16
  0680: v_add_f32_e32 v17, v29, v17
  0684: v_cndmask_b32_e64 v30, v28, -v28, vcc
  068c: v_cmp_le_f32_e32 vcc, 0, v15
  0690: v_add_f32_e32 v16, v30, v16
  0694: v_cndmask_b32_e64 v27, v27, -v27, vcc
  069c: v_cmp_le_f32_e32 vcc, 0, v14
  06a0: v_add_f32_e32 v15, v27, v15
  06a4: v_cndmask_b32_e64 v28, v28, -v28, vcc
  06ac: v_mul_legacy_f32_e32 v27, v17, v17
  06b0: v_add_f32_e32 v14, v28, v14
  06b4: v_mul_legacy_f32_e32 v28, v16, v16
  06b8: v_fmac_f32_e32 v27, v15, v15
  06bc: v_fmac_f32_e32 v28, v14, v14
  06c0: v_fmac_f32_e32 v27, v25, v25
  06c4: v_fmac_f32_e32 v28, v26, v26
  06c8: v_rsq_f32_e32 v27, v27
  06cc: v_rsq_f32_e32 v28, v28
  06d0: v_mul_legacy_f32_e32 v48, v15, v27
  06d4: v_mul_legacy_f32_e32 v44, v17, v27
  06d8: v_mul_legacy_f32_e32 v37, v27, v25
  06dc: v_mul_legacy_f32_e32 v31, v14, v28
  06e0: v_mul_legacy_f32_e32 v30, v16, v28
  06e4: v_mul_legacy_f32_e32 v29, v28, v26
L_06e8:
  06e8: s_mov_b64 exec, s[0:1]
  06ec: s_buffer_load_dword s1, s[8:11], 44
  06f4: s_mov_b32 s0, 0x1fffffc
  06fc: v_lshrrev_b32_e32 v13, 30, v13
  0700: v_and_b32_e32 v13, 1, v13
  0704: v_cmp_eq_u32_e32 vcc, 1, v13
  0708: v_cndmask_b32_e64 v32, 1.0, -1.0, vcc
  0710: s_waitcnt lgkmcnt(0)
  0714: s_lshr_b32 s2, s1, 3
  0718: s_lshr_b32 s1, s1, 7
  071c: s_and_b32 s2, s2, 60
  0720: s_and_b32 s1, s1, s0
  0724: v_mad_u32_u24 v14, s2, v4, s1
  072c: s_lshr_b32 s1, s13, 3
  0730: s_lshr_b32 s2, s13, 7
  0734: s_and_b32 s1, s1, 60
  0738: s_and_b32 s0, s2, s0
  073c: tbuffer_load_format_xyzw v[14:17], v14, s[8:11], 0 format:[BUF_FMT_2_10_10_10_UNORM] offen
  0744: v_mad_u32_u24 v13, s1, v4, s0
  074c: s_and_b32 s0, s13, 15
  0750: s_cmp_lg_u32 s0, 6
  0754: s_waitcnt vmcnt(0)
  0758: v_fma_f32 v28, v17, 2.0, -1.0
  0760: v_fma_f32 v25, v16, 2.0, -1.0
  0768: v_fma_f32 v26, v15, 2.0, -1.0
  0770: v_fma_f32 v27, v14, 2.0, -1.0
  0778: s_cbranch_scc1 3                                     ; -> L_0788
  077c: tbuffer_load_format_xyz v[13:15], v13, s[8:11], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen
  0784: s_branch 2                                           ; -> L_0790
L_0788:
  0788: buffer_load_dwordx3 v[13:15], v13, s[8:11], 0 offen
L_0790:
  0790: s_lshr_b32 s13, s36, 3
  0794: s_lshr_b32 s14, s36, 7
  0798: s_and_b32 s13, s13, 60
  079c: s_and_b32 s14, s14, 0x1fffffc
  07a4: s_load_dwordx4 s[32:35], s[18:19], 0x120
  07ac: v_mad_u32_u24 v4, s13, v4, s14
  07b4: s_load_dwordx4 s[0:3], s[16:17], 0xa0
  07bc: s_load_dwordx4 s[28:31], s[18:19], null
  07c4: s_load_dwordx4 s[4:7], s[18:19], 32
  07cc: tbuffer_load_format_xy v[16:17], v4, s[8:11], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen
  07d4: v_add_f32_e32 v4, v40, v41
  07d8: s_and_b32 s8, s12, 15
  07dc: s_cmp_eq_u32 s8, 11
  07e0: v_add_f32_e32 v4, v42, v4
  07e4: s_cselect_b64 s[8:9], exec, 0
  07e8: v_cndmask_b32_e64 v38, 0, v33, s[8:9]
  07f0: v_cndmask_b32_e64 v33, 0, v34, s[8:9]
  07f8: v_add_f32_e32 v4, v43, v4
  07fc: v_cndmask_b32_e64 v34, 0, v24, s[8:9]
  0804: v_cndmask_b32_e64 v36, 0, v35, s[8:9]
  080c: v_cndmask_b32_e64 v39, 0, v23, s[8:9]
  0814: v_cndmask_b32_e64 v35, 0, v22, s[8:9]
  081c: v_rcp_f32_e32 v4, v4
  0820: s_waitcnt lgkmcnt(0)
  0824: s_buffer_load_dword s8, s[32:35], 8
  082c: s_buffer_load_dword s10, s[28:31], 0x74
  0834: v_mul_f32_e32 v24, v40, v4
  0838: v_mul_legacy_f32_e32 v40, v44, v29
  083c: v_mul_f32_e32 v23, v41, v4
  0840: v_mul_legacy_f32_e32 v41, v37, v31
  0844: v_mul_f32_e32 v22, v42, v4
  0848: v_mul_legacy_f32_e32 v42, v48, v30
  084c: v_fma_f32 v40, v37, v30, -v40
  0854: v_mul_f32_e32 v4, v43, v4
  0858: v_fma_f32 v41, v48, v29, -v41
  0860: v_fma_f32 v42, v44, v31, -v42
  0868: v_mul_legacy_f32_e32 v45, v40, v32
  086c: v_mul_legacy_f32_e32 v40, v25, v44
  0870: v_mul_legacy_f32_e32 v46, v41, v32
  0874: v_mul_legacy_f32_e32 v41, v26, v48
  0878: s_waitcnt lgkmcnt(0)
  087c: s_and_b32 s8, s8, 0x1000000
  0884: v_mul_legacy_f32_e32 v47, v42, v32
  0888: v_fma_f32 v40, v26, v37, -v40
  0890: v_mul_legacy_f32_e32 v37, v27, v37
  0894: v_fma_f32 v41, v27, v44, -v41
  089c: s_cmp_eq_u32 s8, 0
  08a0: v_mul_legacy_f32_e32 v42, v40, v28
  08a4: v_fma_f32 v37, v25, v48, -v37
  08ac: v_mul_legacy_f32_e32 v44, v41, v28
  08b0: s_cselect_b64 s[44:45], exec, 0
  08b4: s_cmp_eq_u32 s10, -1
  08b8: v_mul_legacy_f32_e32 v43, v37, v28
  08bc: s_cselect_b64 s[8:9], exec, 0
  08c0: s_and_b64 vcc, exec, s[44:45]
  08c4: s_cbranch_vccz 0x11e                                 ; -> L_0d40
  08c8: v_mov_b32_e32 v40, v21
  08cc: v_mov_b32_e32 v41, v20
  08d0: v_mov_b32_e32 v42, v19
  08d4: v_mov_b32_e32 v37, v18
  08d8: s_and_b64 vcc, exec, s[8:9]
  08dc: s_cbranch_vccnz 20                                   ; -> L_0930
  08e0: v_and_b32_e32 v40, 0xfff, v19
  08e8: v_and_b32_e32 v37, 0xfff, v18
  08f0: v_add_nc_u32_e32 v40, s10, v40
  08f4: v_add_nc_u32_e32 v37, s10, v37
  08f8: buffer_load_format_x v42, v40, s[4:7], 0 idxen
  0900: v_and_b32_e32 v40, 0xfff, v20
  0908: buffer_load_format_x v37, v37, s[4:7], 0 idxen
  0910: v_add_nc_u32_e32 v40, s10, v40
  0914: buffer_load_format_x v41, v40, s[4:7], 0 idxen
  091c: v_and_b32_e32 v40, 0xfff, v21
  0924: v_add_nc_u32_e32 v40, s10, v40
  0928: buffer_load_format_x v40, v40, s[4:7], 0 idxen
L_0930:
  0930: s_buffer_load_dword s8, s[28:31], 48
  0938: s_waitcnt vmcnt(1)
  093c: v_and_b32_e32 v41, 0xfff, v41
  0944: v_and_b32_e32 v37, 0xfff, v37
  094c: s_waitcnt vmcnt(0)
  0950: v_and_b32_e32 v40, 0xfff, v40
  0958: v_and_b32_e32 v42, 0xfff, v42
  0960: s_waitcnt lgkmcnt(0)
  0964: v_add_nc_u32_e32 v41, s8, v41
  0968: v_add_nc_u32_e32 v43, s8, v37
  096c: v_add_nc_u32_e32 v44, s8, v40
  0970: v_add_nc_u32_e32 v42, s8, v42
  0974: buffer_load_dwordx4 v[56:59], v41, s[0:3], 0 idxen
  097c: buffer_load_dwordx4 v[48:51], v43, s[0:3], 0 idxen
  0984: buffer_load_dwordx4 v[60:63], v41, s[0:3], 0 idxen offset:32
  098c: buffer_load_dwordx4 v[64:67], v44, s[0:3], 0 idxen offset:16
  0994: buffer_load_dwordx4 v[68:71], v44, s[0:3], 0 idxen
  099c: buffer_load_dwordx4 v[72:75], v42, s[0:3], 0 idxen offset:16
  09a4: buffer_load_dwordx4 v[76:79], v42, s[0:3], 0 idxen offset:32
  09ac: buffer_load_dwordx4 v[52:55], v43, s[0:3], 0 idxen offset:16
  09b4: buffer_load_dwordx4 v[84:87], v43, s[0:3], 0 idxen offset:32
  09bc: buffer_load_dwordx4 v[88:91], v42, s[0:3], 0 idxen
  09c4: buffer_load_dwordx4 v[80:83], v41, s[0:3], 0 idxen offset:16
  09cc: buffer_load_dwordx4 v[92:95], v44, s[0:3], 0 idxen offset:32
  09d4: s_waitcnt vmcnt(11)
  09d8: v_mul_f32_e32 v41, v1, v56
  09dc: s_waitcnt vmcnt(10)
  09e0: v_mul_f32_e32 v37, v1, v48
  09e4: s_waitcnt vmcnt(9)
  09e8: v_mul_f32_e32 v40, v1, v60
  09ec: s_waitcnt vmcnt(8)
  09f0: v_mul_f32_e32 v44, v1, v64
  09f4: v_mul_legacy_f32_e32 v48, v48, v24
  09f8: v_mac_f32_e32 v41, v57, v2
  09fc: v_mac_f32_e32 v37, v49, v2
  0a00: v_mac_f32_e32 v40, v61, v2
  0a04: s_waitcnt vmcnt(5)
  0a08: v_mul_f32_e32 v43, v1, v76
  0a0c: v_mac_f32_e32 v44, v65, v2
  0a10: v_mac_f32_e32 v41, v58, v3
  0a14: v_mac_f32_e32 v37, v50, v3
  0a18: v_mac_f32_e32 v40, v62, v3
  0a1c: v_mac_f32_e32 v43, v77, v2
  0a20: v_mac_f32_e32 v44, v66, v3
  0a24: v_add_f32_e32 v41, v59, v41
  0a28: v_add_f32_e32 v37, v51, v37
  0a2c: v_add_f32_e32 v51, v63, v40
  0a30: v_mul_f32_e32 v40, v1, v72
  0a34: v_mac_f32_e32 v43, v78, v3
  0a38: v_add_f32_e32 v44, v67, v44
  0a3c: v_sub_f32_e32 v59, v41, v37
  0a40: v_mul_f32_e32 v41, v1, v68
  0a44: v_mac_f32_e32 v40, v73, v2
  0a48: v_add_f32_e32 v43, v79, v43
  0a4c: s_waitcnt vmcnt(2)
  0a50: v_mul_f32_e32 v79, v1, v88
  0a54: s_waitcnt vmcnt(1)
  0a58: v_mul_f32_e32 v67, v1, v80
  0a5c: v_mac_f32_e32 v41, v69, v2
  0a60: v_mac_f32_e32 v40, v74, v3
  0a64: v_mul_legacy_f32_e32 v50, v50, v24
  0a68: v_mac_f32_e32 v79, v89, v2
  0a6c: v_mac_f32_e32 v67, v81, v2
  0a70: v_mac_f32_e32 v41, v70, v3
  0a74: v_add_f32_e32 v63, v75, v40
  0a78: v_mul_f32_e32 v40, v1, v52
  0a7c: v_mac_f32_e32 v79, v90, v3
  0a80: v_mac_f32_e32 v67, v82, v3
  0a84: v_add_f32_e32 v41, v71, v41
  0a88: v_fmac_f32_e32 v50, v90, v23
  0a8c: v_mac_f32_e32 v40, v53, v2
  0a90: v_add_f32_e32 v79, v91, v79
  0a94: v_add_f32_e32 v67, v83, v67
  0a98: v_sub_f32_e32 v71, v41, v37
  0a9c: v_mul_f32_e32 v41, v1, v84
  0aa0: v_mac_f32_e32 v40, v54, v3
  0aa4: v_sub_f32_e32 v79, v79, v37
  0aa8: v_fmac_f32_e32 v50, v58, v22
  0aac: v_mul_legacy_f32_e32 v52, v52, v24
  0ab0: v_mac_f32_e32 v41, v85, v2
  0ab4: v_add_f32_e32 v40, v55, v40
  0ab8: v_mul_legacy_f32_e32 v58, v84, v24
  0abc: v_mul_legacy_f32_e32 v53, v53, v24
  0ac0: v_fmac_f32_e32 v52, v72, v23
  0ac4: v_mac_f32_e32 v41, v86, v3
  0ac8: v_sub_f32_e32 v55, v63, v40
  0acc: v_sub_f32_e32 v67, v67, v40
  0ad0: v_sub_f32_e32 v44, v44, v40
  0ad4: v_fmac_f32_e32 v58, v76, v23
  0ad8: v_add_f32_e32 v41, v87, v41
  0adc: v_mul_legacy_f32_e32 v63, v55, v39
  0ae0: v_fmac_f32_e32 v48, v88, v23
  0ae4: v_mul_legacy_f32_e32 v49, v49, v24
  0ae8: v_fmac_f32_e32 v58, v60, v22
  0aec: v_sub_f32_e32 v43, v43, v41
  0af0: v_sub_f32_e32 v42, v51, v41
  0af4: v_fmac_f32_e32 v63, v67, v38
  0af8: v_fmac_f32_e32 v52, v80, v22
  0afc: v_fmac_f32_e32 v53, v73, v23
  0b00: v_mul_legacy_f32_e32 v51, v43, v39
  0b04: v_mul_legacy_f32_e32 v39, v79, v39
  0b08: v_fmac_f32_e32 v63, v44, v36
  0b0c: v_mul_legacy_f32_e32 v54, v54, v24
  0b10: v_mul_legacy_f32_e32 v60, v85, v24
  0b14: v_fmac_f32_e32 v51, v42, v38
  0b18: v_fmac_f32_e32 v39, v59, v38
  0b1c: s_waitcnt vmcnt(0)
  0b20: v_mul_f32_e32 v38, v1, v92
  0b24: v_mul_legacy_f32_e32 v75, v63, v63
  0b28: v_fmac_f32_e32 v48, v56, v22
  0b2c: v_fmac_f32_e32 v49, v89, v23
  0b30: v_fmac_f32_e32 v39, v71, v36
  0b34: v_mac_f32_e32 v38, v93, v2
  0b38: v_fmac_f32_e32 v53, v81, v22
  0b3c: v_fmac_f32_e32 v54, v74, v23
  0b40: v_fmac_f32_e32 v60, v77, v23
  0b44: v_fmac_f32_e32 v75, v39, v39
  0b48: v_mac_f32_e32 v38, v94, v3
  0b4c: v_fmac_f32_e32 v52, v64, v4
  0b50: v_fmac_f32_e32 v49, v57, v22
  0b54: v_fmac_f32_e32 v60, v61, v22
  0b58: v_fmac_f32_e32 v54, v82, v22
  0b5c: v_add_f32_e32 v38, v95, v38
  0b60: v_mul_legacy_f32_e32 v61, v86, v24
  0b64: v_fmac_f32_e32 v48, v68, v4
  0b68: v_mul_legacy_f32_e32 v56, v52, v31
  0b6c: v_fmac_f32_e32 v53, v65, v4
  0b70: v_sub_f32_e32 v38, v38, v41
  0b74: v_fmac_f32_e32 v61, v78, v23
  0b78: v_fmac_f32_e32 v49, v69, v4
  0b7c: v_fmac_f32_e32 v54, v66, v4
  0b80: v_fmac_f32_e32 v56, v53, v30
  0b84: v_fmac_f32_e32 v51, v38, v36
  0b88: v_fmac_f32_e32 v58, v92, v4
  0b8c: v_fmac_f32_e32 v61, v62, v22
  0b90: v_fmac_f32_e32 v50, v70, v4
  0b94: v_fmac_f32_e32 v56, v54, v29
  0b98: v_fmac_f32_e32 v75, v51, v51
  0b9c: v_fmac_f32_e32 v60, v93, v4
  0ba0: v_fmac_f32_e32 v61, v94, v4
  0ba4: v_mac_f32_e32 v40, v23, v55
  0ba8: v_mul_legacy_f32_e32 v55, v55, v35
  0bac: v_rsq_f32_e32 v36, v75
  0bb0: v_mac_f32_e32 v41, v23, v43
  0bb4: v_mac_f32_e32 v37, v23, v79
  0bb8: v_mac_f32_e32 v40, v22, v67
  0bbc: v_fmac_f32_e32 v55, v67, v34
  0bc0: v_mac_f32_e32 v41, v22, v42
  0bc4: v_mac_f32_e32 v37, v22, v59
  0bc8: v_mac_f32_e32 v40, v4, v44
  0bcc: v_fmac_f32_e32 v55, v44, v33
  0bd0: v_mul_legacy_f32_e32 v36, 0x3f666666, v36            ; 0x3f666666=0.9f
  0bd8: v_mac_f32_e32 v41, v4, v38
  0bdc: v_mac_f32_e32 v37, v4, v71
  0be0: v_mul_legacy_f32_e32 v44, v55, v55
  0be4: v_min_f32_e32 v75, 1.0, v36
  0be8: v_mul_legacy_f32_e32 v36, v48, v31
  0bec: v_mul_legacy_f32_e32 v31, v58, v31
  0bf0: v_fmac_f32_e32 v56, v75, v63
  0bf4: v_fmac_f32_e32 v36, v49, v30
  0bf8: v_fmac_f32_e32 v31, v60, v30
  0bfc: v_mul_legacy_f32_e32 v30, v48, v45
  0c00: v_mul_legacy_f32_e32 v57, v56, v56
  0c04: v_fmac_f32_e32 v36, v50, v29
  0c08: v_fmac_f32_e32 v31, v61, v29
  0c0c: v_fmac_f32_e32 v30, v49, v46
  0c10: v_fmac_f32_e32 v36, v75, v39
  0c14: v_fmac_f32_e32 v31, v75, v51
  0c18: v_fmac_f32_e32 v30, v50, v47
  0c1c: v_fmac_f32_e32 v57, v36, v36
  0c20: v_fmac_f32_e32 v57, v31, v31
  0c24: v_rsq_f32_e32 v29, v57
  0c28: v_mul_legacy_f32_e32 v57, v79, v35
  0c2c: v_mul_legacy_f32_e32 v35, v43, v35
  0c30: v_fmac_f32_e32 v57, v59, v34
  0c34: v_fmac_f32_e32 v35, v42, v34
  0c38: v_mul_legacy_f32_e32 v34, v52, v45
  0c3c: v_mul_legacy_f32_e32 v42, v58, v45
  0c40: v_mul_legacy_f32_e32 v36, v29, v36
  0c44: v_fmac_f32_e32 v57, v71, v33
  0c48: v_fmac_f32_e32 v35, v38, v33
  0c4c: v_fmac_f32_e32 v34, v53, v46
  0c50: v_fmac_f32_e32 v42, v60, v46
  0c54: v_mul_legacy_f32_e32 v45, v29, v31
  0c58: v_fmac_f32_e32 v44, v57, v57
  0c5c: v_fmac_f32_e32 v34, v54, v47
  0c60: v_fmac_f32_e32 v42, v61, v47
  0c64: v_fmac_f32_e32 v44, v35, v35
  0c68: v_rsq_f32_e32 v33, v44
  0c6c: v_mul_legacy_f32_e32 v33, 0x3f666666, v33            ; 0x3f666666=0.9f
  0c74: v_min_f32_e32 v33, 1.0, v33
  0c78: v_fmac_f32_e64 v34, -v33, v55
  0c80: v_fmac_f32_e64 v30, -v33, v57
  0c88: v_fmac_f32_e64 v42, -v33, v35
  0c90: v_mul_legacy_f32_e32 v38, v34, v34
  0c94: v_fmac_f32_e32 v38, v30, v30
  0c98: v_fmac_f32_e32 v38, v42, v42
  0c9c: v_rsq_f32_e32 v33, v38
  0ca0: v_mul_legacy_f32_e32 v38, v29, v56
  0ca4: v_mul_legacy_f32_e32 v34, v33, v34
  0ca8: v_mul_legacy_f32_e32 v30, v33, v30
  0cac: v_mul_legacy_f32_e32 v35, v34, v36
  0cb0: v_mul_legacy_f32_e32 v29, v30, v45
  0cb4: v_fma_f32 v35, v30, v38, -v35
  0cbc: v_mul_legacy_f32_e32 v30, v33, v42
  0cc0: v_mul_legacy_f32_e32 v31, v30, v38
  0cc4: v_fma_f32 v30, v30, v36, -v29
  0ccc: v_fma_f32 v31, v34, v45, -v31
  0cd4: v_mul_legacy_f32_e32 v29, v30, v30
  0cd8: v_fmac_f32_e32 v29, v31, v31
  0cdc: v_fmac_f32_e32 v29, v35, v35
  0ce0: v_rsq_f32_e32 v33, v29
  0ce4: v_mul_legacy_f32_e32 v29, v33, v31
  0ce8: v_mul_legacy_f32_e32 v31, v58, v27
  0cec: v_mul_legacy_f32_e32 v30, v33, v30
  0cf0: v_mul_legacy_f32_e32 v34, v33, v35
  0cf4: v_mul_legacy_f32_e32 v33, v48, v27
  0cf8: v_mul_legacy_f32_e32 v27, v52, v27
  0cfc: v_fmac_f32_e32 v31, v60, v26
  0d00: v_fmac_f32_e32 v33, v49, v26
  0d04: v_fmac_f32_e32 v27, v53, v26
  0d08: v_fmac_f32_e32 v31, v61, v25
  0d0c: v_fmac_f32_e32 v33, v50, v25
  0d10: v_fmac_f32_e32 v27, v54, v25
  0d14: v_fmac_f32_e32 v31, v75, v51
  0d18: v_fmac_f32_e32 v33, v75, v39
  0d1c: v_fmac_f32_e32 v27, v75, v63
  0d20: v_mul_legacy_f32_e32 v25, v27, v27
  0d24: v_fmac_f32_e32 v25, v33, v33
  0d28: v_fmac_f32_e32 v25, v31, v31
  0d2c: v_rsq_f32_e32 v25, v25
  0d30: v_mul_legacy_f32_e32 v46, v25, v33
  0d34: v_mul_legacy_f32_e32 v43, v25, v27
  0d38: v_mul_legacy_f32_e32 v42, v25, v31
  0d3c: s_branch 0x23c                                       ; -> L_1630
L_0d40:
  0d40: v_mov_b32_e32 v37, v21
  0d44: v_mov_b32_e32 v40, v20
  0d48: v_mov_b32_e32 v41, v19
  0d4c: v_mov_b32_e32 v45, v18
  0d50: s_and_b64 vcc, exec, s[8:9]
  0d54: s_cbranch_vccnz 20                                   ; -> L_0da8
  0d58: v_and_b32_e32 v37, 0xfff, v18
  0d60: v_add_nc_u32_e32 v37, s10, v37
  0d64: buffer_load_format_x v45, v37, s[4:7], 0 idxen
  0d6c: v_and_b32_e32 v37, 0xfff, v19
  0d74: v_add_nc_u32_e32 v37, s10, v37
  0d78: buffer_load_format_x v41, v37, s[4:7], 0 idxen
  0d80: v_and_b32_e32 v37, 0xfff, v20
  0d88: v_add_nc_u32_e32 v37, s10, v37
  0d8c: buffer_load_format_x v40, v37, s[4:7], 0 idxen
  0d94: v_and_b32_e32 v37, 0xfff, v21
  0d9c: v_add_nc_u32_e32 v37, s10, v37
  0da0: buffer_load_format_x v37, v37, s[4:7], 0 idxen
L_0da8:
  0da8: s_buffer_load_dword s8, s[28:31], 48
  0db0: s_waitcnt vmcnt(2)
  0db4: v_and_b32_e32 v41, 0xfff, v41
  0dbc: v_and_b32_e32 v45, 0xfff, v45
  0dc4: s_waitcnt vmcnt(1)
  0dc8: v_and_b32_e32 v40, 0xfff, v40
  0dd0: s_waitcnt vmcnt(0)
  0dd4: v_and_b32_e32 v37, 0xfff, v37
  0ddc: s_waitcnt lgkmcnt(0)
  0de0: v_add_nc_u32_e32 v53, s8, v45
  0de4: v_add_nc_u32_e32 v41, s8, v41
  0de8: v_add_nc_u32_e32 v40, s8, v40
  0dec: v_add_nc_u32_e32 v37, s8, v37
  0df0: buffer_load_dwordx4 v[45:48], v53, s[0:3], 0 idxen
  0df8: buffer_load_dwordx4 v[49:52], v53, s[0:3], 0 idxen offset:16
  0e00: buffer_load_dwordx3 v[77:79], v53, s[0:3], 0 idxen offset:32
  0e08: buffer_load_dwordx4 v[53:56], v41, s[0:3], 0 idxen
  0e10: buffer_load_dwordx4 v[61:64], v40, s[0:3], 0 idxen
  0e18: buffer_load_dwordx4 v[69:72], v37, s[0:3], 0 idxen
  0e20: buffer_load_dwordx4 v[57:60], v41, s[0:3], 0 idxen offset:16
  0e28: buffer_load_dwordx3 v[80:82], v41, s[0:3], 0 idxen offset:32
  0e30: buffer_load_dwordx4 v[65:68], v40, s[0:3], 0 idxen offset:16
  0e38: buffer_load_dwordx3 v[83:85], v40, s[0:3], 0 idxen offset:32
  0e40: buffer_load_dwordx4 v[73:76], v37, s[0:3], 0 idxen offset:16
  0e48: buffer_load_dwordx3 v[86:88], v37, s[0:3], 0 idxen offset:32
  0e50: s_waitcnt vmcnt(8)
  0e54: v_mul_f32_e32 v37, v46, v54
  0e58: v_mul_f32_e32 v40, v48, v56
  0e5c: s_waitcnt vmcnt(4)
  0e60: v_mul_f32_e32 v106, v23, v80
  0e64: v_mac_f32_e32 v37, v45, v53
  0e68: v_mac_f32_e32 v40, v47, v55
  0e6c: v_mul_f32_e32 v107, v23, v81
  0e70: v_mul_f32_e32 v108, v23, v82
  0e74: v_mac_f32_e32 v106, v24, v77
  0e78: v_mul_legacy_f32_e32 v77, v77, v1
  0e7c: v_add_f32_e32 v37, v37, v40
  0e80: v_mul_f32_e32 v40, v48, v64
  0e84: v_mac_f32_e32 v107, v24, v78
  0e88: v_mac_f32_e32 v108, v24, v79
  0e8c: s_waitcnt vmcnt(2)
  0e90: v_mac_f32_e32 v106, v22, v83
  0e94: v_cmp_gt_f32_e32 vcc, 0, v37
  0e98: v_mul_f32_e32 v37, v46, v62
  0e9c: v_mac_f32_e32 v40, v47, v63
  0ea0: v_mac_f32_e32 v107, v22, v84
  0ea4: v_mac_f32_e32 v108, v22, v85
  0ea8: v_cndmask_b32_e64 v89, 1.0, -1.0, vcc
  0eb0: v_mac_f32_e32 v37, v45, v61
  0eb4: s_waitcnt vmcnt(0)
  0eb8: v_mac_f32_e32 v106, v4, v86
  0ebc: v_mac_f32_e32 v107, v4, v87
  0ec0: v_mac_f32_e32 v108, v4, v88
  0ec4: v_mul_f32_e32 v53, v53, v89
  0ec8: v_add_f32_e32 v37, v37, v40
  0ecc: v_mul_f32_e32 v40, v48, v72
  0ed0: v_mul_f32_e32 v54, v54, v89
  0ed4: v_mul_f32_e32 v55, v55, v89
  0ed8: v_mul_f32_e32 v101, v23, v53
  0edc: v_cmp_gt_f32_e32 vcc, 0, v37
  0ee0: v_mul_f32_e32 v37, v46, v70
  0ee4: v_mac_f32_e32 v40, v47, v71
  0ee8: v_mul_f32_e32 v102, v23, v54
  0eec: v_mul_f32_e32 v103, v23, v55
  0ef0: v_cndmask_b32_e64 v90, 1.0, -1.0, vcc
  0ef8: v_mac_f32_e32 v37, v45, v69
  0efc: v_mul_f32_e32 v56, v56, v89
  0f00: v_mac_f32_e32 v101, v24, v45
  0f04: v_mac_f32_e32 v102, v24, v46
  0f08: v_mul_f32_e32 v61, v61, v90
  0f0c: v_add_f32_e32 v37, v37, v40
  0f10: v_mul_f32_e32 v62, v62, v90
  0f14: v_mul_f32_e32 v63, v63, v90
  0f18: v_mac_f32_e32 v103, v24, v47
  0f1c: v_mul_f32_e32 v104, v23, v56
  0f20: v_cmp_gt_f32_e32 vcc, 0, v37
  0f24: v_mac_f32_e32 v101, v22, v61
  0f28: v_mac_f32_e32 v102, v22, v62
  0f2c: v_mac_f32_e32 v103, v22, v63
  0f30: v_mul_f32_e32 v64, v64, v90
  0f34: v_cndmask_b32_e64 v91, 1.0, -1.0, vcc
  0f3c: v_mac_f32_e32 v104, v24, v48
  0f40: v_mul_f32_e32 v109, v1, v106
  0f44: v_mul_f32_e32 v110, v2, v107
  0f48: v_mul_f32_e32 v111, v3, v108
  0f4c: v_mul_f32_e32 v69, v69, v91
  0f50: v_mul_f32_e32 v70, v70, v91
  0f54: v_mul_f32_e32 v71, v71, v91
  0f58: v_mul_f32_e32 v92, v57, v89
  0f5c: v_mul_f32_e32 v93, v58, v89
  0f60: v_mac_f32_e32 v101, v4, v69
  0f64: v_mac_f32_e32 v102, v4, v70
  0f68: v_mac_f32_e32 v103, v4, v71
  0f6c: v_mul_f32_e32 v94, v59, v89
  0f70: v_mul_f32_e32 v72, v72, v91
  0f74: v_mac_f32_e32 v104, v22, v64
  0f78: v_mul_f32_e32 v113, v111, v101
  0f7c: v_mul_f32_e32 v112, v110, v103
  0f80: v_mul_f32_e32 v114, v109, v102
  0f84: v_mul_f32_e32 v37, v23, v92
  0f88: v_mul_f32_e32 v40, v23, v93
  0f8c: v_mul_f32_e32 v41, v23, v94
  0f90: v_mul_f32_e32 v60, v60, v89
  0f94: v_mac_f32_e32 v104, v4, v72
  0f98: v_mad_f32 v112, v111, v102, -v112
  0fa0: v_mad_f32 v113, v109, v103, -v113
  0fa8: v_mad_f32 v114, v110, v101, -v114
  0fb0: v_mul_f32_e32 v105, v23, v60
  0fb4: v_mul_f32_e32 v95, v65, v90
  0fb8: v_mac_f32_e32 v37, v24, v49
  0fbc: v_mul_f32_e32 v96, v66, v90
  0fc0: v_mac_f32_e32 v40, v24, v50
  0fc4: v_mul_f32_e32 v97, v67, v90
  0fc8: v_mac_f32_e32 v41, v24, v51
  0fcc: v_mac_f32_e32 v112, v109, v104
  0fd0: v_mac_f32_e32 v113, v110, v104
  0fd4: v_mac_f32_e32 v114, v111, v104
  0fd8: v_mul_f32_e32 v68, v68, v90
  0fdc: v_mac_f32_e32 v105, v24, v52
  0fe0: v_mul_f32_e32 v111, v102, v112
  0fe4: v_mul_f32_e32 v109, v103, v113
  0fe8: v_mul_f32_e32 v110, v101, v114
  0fec: v_mul_f32_e32 v98, v73, v91
  0ff0: v_mac_f32_e32 v37, v22, v95
  0ff4: v_mul_f32_e32 v99, v74, v91
  0ff8: v_mac_f32_e32 v40, v22, v96
  0ffc: v_mul_f32_e32 v100, v75, v91
  1000: v_mac_f32_e32 v41, v22, v97
  1004: v_mul_f32_e32 v76, v76, v91
  1008: v_mac_f32_e32 v105, v22, v68
  100c: v_mac_f32_e32 v37, v4, v98
  1010: v_mad_f32 v109, v102, v114, -v109
  1018: v_mac_f32_e32 v40, v4, v99
  101c: v_mad_f32 v110, v103, v112, -v110
  1024: v_mac_f32_e32 v41, v4, v100
  1028: v_mad_f32 v111, v101, v113, -v111
  1030: v_mac_f32_e32 v105, v4, v76
  1034: v_mac_f32_e32 v109, v104, v37
  1038: v_mac_f32_e32 v110, v104, v40
  103c: v_mul_legacy_f32_e32 v78, v78, v2
  1040: v_mac_f32_e32 v111, v104, v41
  1044: v_mul_legacy_f32_e32 v79, v79, v3
  1048: v_mac_f32_e64 v109, v101, -v105
  1050: v_mac_f32_e64 v110, v102, -v105
  1058: v_mad_f32 v105, -v105, v103, v111
  1060: v_mul_f32_e32 v111, v103, v40
  1064: v_mad_f32 v111, v102, v41, -v111
  106c: v_mul_f32_e32 v41, v101, v41
  1070: v_mad_f32 v41, v103, v37, -v41
  1078: v_mul_f32_e32 v37, v102, v37
  107c: v_add_f32_e32 v41, v41, v110
  1080: v_mad_f32 v37, v101, v40, -v37
  1088: v_add_f32_e32 v40, v111, v109
  108c: v_add_f32_e32 v105, v37, v105
  1090: v_add_f32_e32 v37, v40, v40
  1094: v_add_f32_e32 v40, v41, v41
  1098: v_add_f32_e32 v41, v105, v105
  109c: v_mac_f32_e32 v37, v1, v106
  10a0: v_mul_legacy_f32_e32 v106, v101, v29
  10a4: v_mac_f32_e32 v40, v2, v107
  10a8: v_mul_legacy_f32_e32 v107, v102, v31
  10ac: v_mul_legacy_f32_e32 v105, v103, v30
  10b0: v_mac_f32_e32 v41, v3, v108
  10b4: v_fma_f32 v106, v103, v31, -v106
  10bc: v_fma_f32 v107, v101, v30, -v107
  10c4: v_fma_f32 v105, v102, v29, -v105
  10cc: v_fmac_f32_e32 v106, v104, v30
  10d0: v_fmac_f32_e32 v107, v104, v29
  10d4: v_fmac_f32_e32 v105, v104, v31
  10d8: v_mul_legacy_f32_e32 v108, v106, v103
  10dc: v_fma_f32 v108, v107, v102, -v108
  10e4: v_mul_legacy_f32_e32 v107, v107, v101
  10e8: v_fmac_f32_e32 v31, 2.0, v108
  10ec: v_fma_f32 v107, v105, v103, -v107
  10f4: v_mul_legacy_f32_e32 v105, v105, v102
  10f8: v_fmac_f32_e32 v30, 2.0, v107
  10fc: v_fma_f32 v105, v106, v101, -v105
  1104: v_mul_legacy_f32_e32 v106, v101, v25
  1108: v_mul_legacy_f32_e32 v107, v102, v27
  110c: v_fmac_f32_e32 v29, 2.0, v105
  1110: v_fma_f32 v106, v103, v27, -v106
  1118: v_mul_legacy_f32_e32 v105, v103, v26
  111c: v_fma_f32 v107, v101, v26, -v107
  1124: v_fmac_f32_e32 v106, v104, v26
  1128: v_fma_f32 v105, v102, v25, -v105
  1130: v_fmac_f32_e32 v107, v104, v25
  1134: v_mul_legacy_f32_e32 v108, v106, v103
  1138: v_fmac_f32_e32 v105, v104, v27
  113c: v_fma_f32 v108, v107, v102, -v108
  1144: v_mul_legacy_f32_e32 v107, v107, v101
  1148: v_fmac_f32_e32 v27, 2.0, v108
  114c: v_fma_f32 v107, v105, v103, -v107
  1154: v_mul_legacy_f32_e32 v105, v105, v102
  1158: v_fmac_f32_e32 v26, 2.0, v107
  115c: v_fma_f32 v105, v106, v101, -v105
  1164: v_mul_legacy_f32_e32 v106, v101, v44
  1168: v_mul_legacy_f32_e32 v107, v102, v42
  116c: v_fmac_f32_e32 v25, 2.0, v105
  1170: v_mul_legacy_f32_e32 v105, v103, v43
  1174: v_fma_f32 v106, v103, v42, -v106
  117c: v_fma_f32 v107, v101, v43, -v107
  1184: v_fma_f32 v105, v102, v44, -v105
  118c: v_fmac_f32_e32 v106, v104, v43
  1190: v_fmac_f32_e32 v107, v104, v44
  1194: v_fmac_f32_e32 v105, v104, v42
  1198: v_mul_legacy_f32_e32 v104, v106, v103
  119c: v_fma_f32 v104, v107, v102, -v104
  11a4: v_mul_legacy_f32_e32 v107, v107, v101
  11a8: v_mul_legacy_f32_e32 v102, v105, v102
  11ac: v_fmac_f32_e32 v42, 2.0, v104
  11b0: v_fma_f32 v103, v105, v103, -v107
  11b8: v_fma_f32 v101, v106, v101, -v102
  11c0: v_mul_legacy_f32_e32 v102, v79, v45
  11c4: v_mul_legacy_f32_e32 v105, v51, v45
  11c8: v_mul_legacy_f32_e32 v104, v50, v47
  11cc: v_fmac_f32_e32 v43, 2.0, v103
  11d0: v_mul_legacy_f32_e32 v103, v77, v46
  11d4: v_fmac_f32_e32 v44, 2.0, v101
  11d8: v_mul_legacy_f32_e32 v101, v78, v47
  11dc: v_fma_f32 v102, v77, v47, -v102
  11e4: v_fma_f32 v105, v50, v48, -v105
  11ec: v_fma_f32 v103, v78, v45, -v103
  11f4: v_mul_legacy_f32_e32 v106, v49, v46
  11f8: v_fma_f32 v101, v79, v46, -v101
  1200: v_fma_f32 v104, v49, v48, -v104
  1208: v_fmac_f32_e32 v102, v78, v48
  120c: v_fmac_f32_e32 v103, v79, v48
  1210: v_fmac_f32_e64 v105, -v52, v46
  1218: v_fmac_f32_e32 v101, v77, v48
  121c: v_fma_f32 v48, v51, v48, -v106
  1224: v_fmac_f32_e64 v104, -v52, v45
  122c: v_add_f32_e32 v107, v103, v51
  1230: v_fmac_f32_e64 v105, -v103, v45
  1238: v_add_f32_e32 v49, v101, v49
  123c: v_fmac_f32_e64 v48, -v52, v47
  1244: v_fmac_f32_e64 v104, -v102, v47
  124c: v_fmac_f32_e32 v105, v49, v47
  1250: v_add_f32_e32 v49, v102, v50
  1254: v_fmac_f32_e64 v48, -v101, v46
  125c: v_fmac_f32_e32 v104, v107, v46
  1260: v_mul_legacy_f32_e32 v46, v81, v2
  1264: v_mul_legacy_f32_e32 v47, v82, v3
  1268: v_fmac_f32_e32 v78, 2.0, v105
  126c: v_fmac_f32_e32 v48, v49, v45
  1270: v_mul_legacy_f32_e32 v45, v80, v1
  1274: v_fmac_f32_e32 v77, 2.0, v104
  1278: v_mul_legacy_f32_e32 v49, v53, v47
  127c: v_fmac_f32_e32 v79, 2.0, v48
  1280: v_mul_legacy_f32_e32 v48, v55, v46
  1284: v_mul_legacy_f32_e32 v50, v54, v45
  1288: v_fma_f32 v49, v55, v45, -v49
  1290: v_fma_f32 v48, v54, v47, -v48
  1298: v_fma_f32 v50, v53, v46, -v50
  12a0: v_fmac_f32_e32 v49, v56, v46
  12a4: v_mul_legacy_f32_e32 v46, v53, v94
  12a8: v_fmac_f32_e32 v48, v56, v45
  12ac: v_mul_legacy_f32_e32 v45, v55, v93
  12b0: v_fmac_f32_e32 v50, v56, v47
  12b4: v_mul_legacy_f32_e32 v47, v54, v92
  12b8: v_fma_f32 v46, v56, v93, -v46
  12c0: v_fma_f32 v45, v56, v92, -v45
  12c8: v_fma_f32 v51, v59, v89, v50
  12d0: v_fma_f32 v47, v56, v94, -v47
  12d8: v_fmac_f32_e64 v46, -v60, v54
  12e0: v_fmac_f32_e64 v45, -v60, v53
  12e8: v_fmac_f32_e64 v47, -v60, v55
  12f0: v_fmac_f32_e64 v46, -v50, v53
  12f8: v_mul_legacy_f32_e32 v50, v85, v3
  12fc: v_fmac_f32_e64 v45, -v49, v55
  1304: v_fmac_f32_e32 v49, v58, v89
  1308: v_fmac_f32_e64 v47, -v48, v54
  1310: v_mul_legacy_f32_e32 v52, v61, v50
  1314: v_fmac_f32_e32 v45, v51, v54
  1318: v_fma_f32 v51, v57, v89, v48
  1320: v_fma_f32 v48, v80, v1, -v77
  1328: v_fmac_f32_e32 v47, v49, v53
  132c: v_mul_legacy_f32_e32 v49, v84, v2
  1330: v_fmac_f32_e32 v46, v51, v55
  1334: v_fmac_f32_e32 v48, 2.0, v45
  1338: v_fma_f32 v45, v81, v2, -v78
  1340: v_mul_legacy_f32_e32 v51, v63, v49
  1344: v_fmac_f32_e32 v45, 2.0, v46
  1348: v_fma_f32 v46, v82, v3, -v79
  1350: v_fma_f32 v51, v62, v50, -v51
  1358: v_fmac_f32_e32 v46, 2.0, v47
  135c: v_mul_legacy_f32_e32 v47, v83, v1
  1360: v_mul_legacy_f32_e32 v53, v62, v47
  1364: v_fma_f32 v52, v63, v47, -v52
  136c: v_fmac_f32_e32 v51, v64, v47
  1370: v_mul_legacy_f32_e32 v47, v63, v96
  1374: v_fma_f32 v53, v61, v49, -v53
  137c: v_fmac_f32_e32 v52, v64, v49
  1380: v_mul_legacy_f32_e32 v49, v61, v97
  1384: v_fma_f32 v47, v64, v95, -v47
  138c: v_fmac_f32_e32 v53, v64, v50
  1390: v_mul_legacy_f32_e32 v50, v62, v95
  1394: v_fma_f32 v49, v64, v96, -v49
  139c: v_fmac_f32_e64 v47, -v68, v61
  13a4: v_fma_f32 v54, v67, v90, v53
  13ac: v_fma_f32 v50, v64, v97, -v50
  13b4: v_fmac_f32_e64 v49, -v68, v62
  13bc: v_fmac_f32_e64 v47, -v52, v63
  13c4: v_fmac_f32_e32 v52, v66, v90
  13c8: v_fmac_f32_e64 v50, -v68, v63
  13d0: v_fmac_f32_e64 v49, -v53, v61
  13d8: v_fmac_f32_e32 v47, v54, v62
  13dc: v_fma_f32 v54, v65, v90, v51
  13e4: v_mul_legacy_f32_e32 v53, v88, v3
  13e8: v_fmac_f32_e64 v50, -v51, v62
  13f0: v_fma_f32 v51, v83, v1, -v77
  13f8: v_fmac_f32_e32 v49, v54, v63
  13fc: v_mul_legacy_f32_e32 v55, v69, v53
  1400: v_fmac_f32_e32 v50, v52, v61
  1404: v_fmac_f32_e32 v51, 2.0, v47
  1408: v_fma_f32 v47, v84, v2, -v78
  1410: v_mul_legacy_f32_e32 v52, v87, v2
  1414: v_fmac_f32_e32 v47, 2.0, v49
  1418: v_fma_f32 v49, v85, v3, -v79
  1420: v_mul_legacy_f32_e32 v54, v71, v52
  1424: v_fmac_f32_e32 v49, 2.0, v50
  1428: v_mul_legacy_f32_e32 v50, v86, v1
  142c: v_fma_f32 v54, v70, v53, -v54
  1434: v_mul_legacy_f32_e32 v56, v70, v50
  1438: v_fma_f32 v55, v71, v50, -v55
  1440: v_fmac_f32_e32 v54, v72, v50
  1444: v_mul_legacy_f32_e32 v50, v71, v99
  1448: v_fma_f32 v56, v69, v52, -v56
  1450: v_fmac_f32_e32 v55, v72, v52
  1454: v_mul_legacy_f32_e32 v52, v69, v100
  1458: v_fma_f32 v50, v72, v98, -v50
  1460: v_fmac_f32_e32 v56, v72, v53
  1464: v_mul_legacy_f32_e32 v53, v70, v98
  1468: v_fma_f32 v52, v72, v99, -v52
  1470: v_fmac_f32_e64 v50, -v76, v69
  1478: v_fma_f32 v57, v75, v91, v56
  1480: v_fma_f32 v53, v72, v100, -v53
  1488: v_fmac_f32_e64 v52, -v76, v70
  1490: v_fmac_f32_e64 v50, -v55, v71
  1498: v_fmac_f32_e32 v55, v74, v91
  149c: v_fmac_f32_e64 v53, -v76, v71
  14a4: v_fmac_f32_e64 v52, -v56, v69
  14ac: v_fmac_f32_e32 v50, v57, v70
  14b0: v_fma_f32 v57, v73, v91, v54
  14b8: v_fmac_f32_e64 v53, -v54, v70
  14c0: v_fma_f32 v54, v86, v1, -v77
  14c8: v_fmac_f32_e32 v52, v57, v71
  14cc: v_fmac_f32_e32 v53, v55, v69
  14d0: v_fmac_f32_e32 v54, 2.0, v50
  14d4: v_fma_f32 v50, v87, v2, -v78
  14dc: v_mul_legacy_f32_e32 v55, v45, v39
  14e0: v_mul_legacy_f32_e32 v45, v45, v35
  14e4: v_fmac_f32_e32 v50, 2.0, v52
  14e8: v_fma_f32 v52, v88, v3, -v79
  14f0: v_fmac_f32_e32 v55, v47, v38
  14f4: v_fmac_f32_e32 v45, v47, v34
  14f8: v_fmac_f32_e32 v52, 2.0, v53
  14fc: v_mul_legacy_f32_e32 v53, v48, v39
  1500: v_mul_legacy_f32_e32 v39, v46, v39
  1504: v_fmac_f32_e32 v55, v50, v36
  1508: v_fmac_f32_e32 v45, v50, v33
  150c: v_fmac_f32_e32 v53, v51, v38
  1510: v_fmac_f32_e32 v39, v49, v38
  1514: v_mul_legacy_f32_e32 v38, v48, v35
  1518: v_mul_legacy_f32_e32 v35, v46, v35
  151c: v_fmac_f32_e32 v53, v54, v36
  1520: v_fmac_f32_e32 v39, v52, v36
  1524: v_mul_legacy_f32_e32 v36, v55, v55
  1528: v_fmac_f32_e32 v38, v51, v34
  152c: v_fmac_f32_e32 v35, v49, v34
  1530: v_fmac_f32_e32 v36, v53, v53
  1534: v_fmac_f32_e32 v38, v54, v33
  1538: v_fmac_f32_e32 v35, v52, v33
  153c: v_mul_legacy_f32_e32 v33, v45, v45
  1540: v_fmac_f32_e32 v36, v39, v39
  1544: v_fmac_f32_e32 v33, v38, v38
  1548: v_rsq_f32_e32 v36, v36
  154c: v_fmac_f32_e32 v33, v35, v35
  1550: v_rsq_f32_e32 v33, v33
  1554: v_mul_legacy_f32_e32 v36, 0x3f666666, v36            ; 0x3f666666=0.9f
  155c: v_min_f32_e32 v36, 1.0, v36
  1560: v_mul_legacy_f32_e32 v33, 0x3f666666, v33            ; 0x3f666666=0.9f
  1568: v_fmac_f32_e32 v30, v55, v36
  156c: v_fmac_f32_e32 v31, v53, v36
  1570: v_fmac_f32_e32 v29, v39, v36
  1574: v_min_f32_e32 v33, 1.0, v33
  1578: v_fmac_f32_e32 v26, v55, v36
  157c: v_fmac_f32_e32 v27, v53, v36
  1580: v_fmac_f32_e32 v25, v39, v36
  1584: v_fmac_f32_e64 v42, -v38, v33
  158c: v_fmac_f32_e64 v43, -v45, v33
  1594: v_fmac_f32_e64 v44, -v35, v33
  159c: v_mul_legacy_f32_e32 v33, v30, v30
  15a0: v_fmac_f32_e32 v33, v31, v31
  15a4: v_fmac_f32_e32 v33, v29, v29
  15a8: v_rsq_f32_e32 v33, v33
  15ac: v_mul_legacy_f32_e32 v45, v29, v33
  15b0: v_mul_legacy_f32_e32 v29, v43, v43
  15b4: v_mul_legacy_f32_e32 v36, v31, v33
  15b8: v_mul_legacy_f32_e32 v38, v30, v33
  15bc: v_mul_legacy_f32_e32 v33, v26, v26
  15c0: v_fmac_f32_e32 v29, v42, v42
  15c4: v_fmac_f32_e32 v33, v27, v27
  15c8: v_fmac_f32_e32 v29, v44, v44
  15cc: v_fmac_f32_e32 v33, v25, v25
  15d0: v_rsq_f32_e32 v29, v29
  15d4: v_rsq_f32_e32 v33, v33
  15d8: v_mul_legacy_f32_e32 v30, v42, v29
  15dc: v_mul_legacy_f32_e32 v31, v43, v29
  15e0: v_mul_legacy_f32_e32 v29, v44, v29
  15e4: v_mul_legacy_f32_e32 v43, v26, v33
  15e8: v_mul_legacy_f32_e32 v26, v30, v45
  15ec: v_mul_legacy_f32_e32 v42, v25, v33
  15f0: v_mul_legacy_f32_e32 v25, v29, v38
  15f4: v_mul_legacy_f32_e32 v46, v27, v33
  15f8: v_mul_legacy_f32_e32 v27, v31, v36
  15fc: v_fma_f32 v26, v29, v36, -v26
  1604: v_fma_f32 v25, v31, v45, -v25
  160c: v_fma_f32 v27, v30, v38, -v27
  1614: v_mul_legacy_f32_e32 v29, v26, v26
  1618: v_fmac_f32_e32 v29, v25, v25
  161c: v_fmac_f32_e32 v29, v27, v27
  1620: v_rsq_f32_e32 v31, v29
  1624: v_mul_legacy_f32_e32 v29, v25, v31
  1628: v_mul_legacy_f32_e32 v30, v26, v31
  162c: v_mul_legacy_f32_e32 v34, v27, v31
L_1630:
  1630: s_buffer_load_dword s8, s[28:31], 0x78
  1638: v_mul_legacy_f32_e32 v31, v29, v32
  163c: v_mul_legacy_f32_e32 v33, v30, v32
  1640: v_mul_legacy_f32_e32 v39, v34, v32
  1644: s_waitcnt lgkmcnt(0)
  1648: s_cmp_eq_u32 s8, -1
  164c: s_cbranch_scc1 20                                    ; -> L_16a0
  1650: v_and_b32_e32 v18, 0xfff, v18
  1658: v_and_b32_e32 v19, 0xfff, v19
  1660: v_and_b32_e32 v20, 0xfff, v20
  1668: v_and_b32_e32 v21, 0xfff, v21
  1670: v_add_nc_u32_e32 v18, s8, v18
  1674: v_add_nc_u32_e32 v19, s8, v19
  1678: v_add_nc_u32_e32 v20, s8, v20
  167c: v_add_nc_u32_e32 v21, s8, v21
  1680: buffer_load_format_x v18, v18, s[4:7], 0 idxen
  1688: buffer_load_format_x v19, v19, s[4:7], 0 idxen
  1690: buffer_load_format_x v20, v20, s[4:7], 0 idxen
  1698: buffer_load_format_x v21, v21, s[4:7], 0 idxen
L_16a0:
  16a0: s_buffer_load_dword s47, s[28:31], 52
  16a8: s_waitcnt vmcnt(3)
  16ac: v_and_b32_e32 v18, 0xfff, v18
  16b4: s_load_dwordx4 s[36:39], s[18:19], 0xc0
  16bc: s_waitcnt vmcnt(1)
  16c0: v_and_b32_e32 v20, 0xfff, v20
  16c8: s_and_b64 vcc, exec, s[44:45]
  16cc: s_waitcnt lgkmcnt(0)
  16d0: v_add_nc_u32_e32 v62, s47, v18
  16d4: s_buffer_load_dwordx4 s[40:43], s[36:39], null
  16dc: s_buffer_load_dwordx4 s[12:15], s[36:39], 16
  16e4: s_buffer_load_dwordx4 s[8:11], s[36:39], 32
  16ec: buffer_load_dwordx4 v[58:61], v62, s[0:3], 0 idxen
  16f4: buffer_load_dwordx4 v[54:57], v62, s[0:3], 0 idxen offset:16
  16fc: s_buffer_load_dwordx4 s[4:7], s[36:39], 48
  1704: s_waitcnt lgkmcnt(0)
  1708: v_mul_legacy_f32_e32 v29, s40, v31
  170c: v_mul_legacy_f32_e32 v30, s41, v31
  1710: v_mul_legacy_f32_e32 v31, s42, v31
  1714: v_mul_legacy_f32_e32 v35, s42, v36
  1718: v_mul_legacy_f32_e32 v34, s41, v36
  171c: v_fmac_f32_e32 v29, s12, v33
  1720: v_fmac_f32_e32 v30, s13, v33
  1724: v_fmac_f32_e32 v31, s14, v33
  1728: v_mul_legacy_f32_e32 v33, s40, v36
  172c: v_fmac_f32_e32 v35, s14, v38
  1730: v_fmac_f32_e32 v34, s13, v38
  1734: v_mul_f32_e32 v48, s40, v37
  1738: v_mul_f32_e32 v44, s41, v37
  173c: v_fmac_f32_e32 v33, s12, v38
  1740: v_mul_f32_e32 v18, s42, v37
  1744: v_mul_legacy_f32_e32 v37, s40, v46
  1748: v_mul_legacy_f32_e32 v38, s41, v46
  174c: v_fmac_f32_e32 v29, s8, v39
  1750: v_fmac_f32_e32 v30, s9, v39
  1754: v_fmac_f32_e32 v31, s10, v39
  1758: v_mul_legacy_f32_e32 v39, s42, v46
  175c: v_fmac_f32_e32 v37, s12, v43
  1760: v_fmac_f32_e32 v38, s13, v43
  1764: v_fmac_f32_e32 v35, s10, v45
  1768: v_fma_f32 v25, s12, v40, v48
  1770: v_fmac_f32_e32 v39, s14, v43
  1774: v_fma_f32 v26, s13, v40, v44
  177c: v_fma_f32 v27, s14, v40, v18
  1784: v_fmac_f32_e32 v37, s8, v42
  1788: v_fmac_f32_e32 v38, s9, v42
  178c: v_fmac_f32_e32 v34, s9, v45
  1790: v_mul_legacy_f32_e32 v36, v35, v30
  1794: v_fmac_f32_e32 v39, s10, v42
  1798: v_fmac_f32_e32 v33, s8, v45
  179c: v_fmac_f32_e32 v25, s8, v41
  17a0: v_fmac_f32_e32 v26, s9, v41
  17a4: v_fmac_f32_e32 v27, s10, v41
  17a8: v_mul_legacy_f32_e32 v46, v37, v31
  17ac: v_mul_legacy_f32_e32 v47, v38, v29
  17b0: v_mul_legacy_f32_e32 v42, v34, v29
  17b4: v_mul_f32_e32 v51, s8, v41
  17b8: v_mul_f32_e32 v52, s9, v41
  17bc: v_mul_f32_e32 v53, s10, v41
  17c0: v_mul_legacy_f32_e32 v41, v33, v31
  17c4: v_fma_f32 v36, v34, v31, -v36
  17cc: v_mul_legacy_f32_e32 v45, v39, v30
  17d0: v_fma_f32 v46, v39, v29, -v46
  17d8: v_fma_f32 v47, v37, v30, -v47
  17e0: v_fma_f32 v43, v35, v29, -v41
  17e8: v_fma_f32 v63, v33, v30, -v42
  17f0: v_mul_legacy_f32_e32 v41, v36, v32
  17f4: v_fma_f32 v36, v38, v31, -v45
  17fc: v_mul_f32_e32 v49, s12, v40
  1800: v_mul_f32_e32 v50, s13, v40
  1804: v_mul_legacy_f32_e32 v42, v43, v32
  1808: v_add_f32_e32 v25, s4, v25
  180c: v_add_f32_e32 v26, s5, v26
  1810: v_mul_f32_e32 v40, s14, v40
  1814: v_add_f32_e32 v27, s6, v27
  1818: v_mul_legacy_f32_e32 v43, v63, v32
  181c: v_mul_legacy_f32_e32 v45, v36, v28
  1820: v_mul_legacy_f32_e32 v46, v46, v28
  1824: v_mul_legacy_f32_e32 v47, v47, v28
  1828: v_and_b32_e32 v28, 0xfff, v19
  1830: s_waitcnt vmcnt(2)
  1834: v_and_b32_e32 v19, 0xfff, v21
  183c: s_cbranch_vccz 99                                    ; -> L_19cc
  1840: v_add_nc_u32_e32 v21, s47, v28
  1844: buffer_load_dwordx4 v[62:65], v62, s[0:3], 0 idxen offset:32
  184c: v_add_nc_u32_e32 v20, s47, v20
  1850: v_add_nc_u32_e32 v19, s47, v19
  1854: buffer_load_dwordx4 v[66:69], v21, s[0:3], 0 idxen
  185c: buffer_load_dwordx4 v[70:73], v21, s[0:3], 0 idxen offset:16
  1864: buffer_load_dwordx4 v[74:77], v21, s[0:3], 0 idxen offset:32
  186c: buffer_load_dwordx4 v[78:81], v20, s[0:3], 0 idxen
  1874: buffer_load_dwordx4 v[82:85], v20, s[0:3], 0 idxen offset:16
  187c: buffer_load_dwordx4 v[86:89], v20, s[0:3], 0 idxen offset:32
  1884: buffer_load_dwordx4 v[90:93], v19, s[0:3], 0 idxen
  188c: buffer_load_dwordx4 v[94:97], v19, s[0:3], 0 idxen offset:16
  1894: buffer_load_dwordx4 v[98:101], v19, s[0:3], 0 idxen offset:32
  189c: s_waitcnt vmcnt(11)
  18a0: v_mul_legacy_f32_e32 v21, v58, v1
  18a4: v_fmac_f32_e32 v21, v59, v2
  18a8: v_fmac_f32_e32 v21, v60, v3
  18ac: v_add_f32_e32 v24, v21, v61
  18b0: s_waitcnt vmcnt(10)
  18b4: v_mul_legacy_f32_e32 v21, v54, v1
  18b8: v_fmac_f32_e32 v21, v55, v2
  18bc: v_fmac_f32_e32 v21, v56, v3
  18c0: v_add_f32_e32 v55, v21, v57
  18c4: s_waitcnt vmcnt(9)
  18c8: v_mul_legacy_f32_e32 v21, v62, v1
  18cc: s_waitcnt vmcnt(8)
  18d0: v_mul_legacy_f32_e32 v19, v66, v1
  18d4: v_fmac_f32_e32 v21, v63, v2
  18d8: s_waitcnt vmcnt(7)
  18dc: v_mul_legacy_f32_e32 v20, v70, v1
  18e0: v_sub_f32_e32 v28, v69, v24
  18e4: s_waitcnt vmcnt(4)
  18e8: v_mul_legacy_f32_e32 v32, v82, v1
  18ec: v_fmac_f32_e32 v19, v67, v2
  18f0: v_fmac_f32_e32 v21, v64, v3
  18f4: v_fmac_f32_e32 v20, v71, v2
  18f8: s_waitcnt vmcnt(3)
  18fc: v_mul_legacy_f32_e32 v36, v86, v1
  1900: v_fmac_f32_e32 v32, v83, v2
  1904: v_fmac_f32_e32 v19, v68, v3
  1908: v_add_f32_e32 v54, v21, v65
  190c: v_mul_legacy_f32_e32 v21, v74, v1
  1910: v_fmac_f32_e32 v20, v72, v3
  1914: v_sub_f32_e32 v56, v81, v24
  1918: v_add_f32_e32 v19, v28, v19
  191c: v_sub_f32_e32 v28, v73, v55
  1920: v_fmac_f32_e32 v21, v75, v2
  1924: v_fmac_f32_e32 v36, v87, v2
  1928: v_fmac_f32_e32 v32, v84, v3
  192c: s_waitcnt vmcnt(1)
  1930: v_mul_legacy_f32_e32 v57, v94, v1
  1934: v_add_f32_e32 v20, v28, v20
  1938: v_fmac_f32_e32 v21, v76, v3
  193c: v_sub_f32_e32 v28, v77, v54
  1940: v_fmac_f32_e32 v36, v88, v3
  1944: v_fmac_f32_e32 v57, v95, v2
  1948: s_waitcnt vmcnt(0)
  194c: v_mul_legacy_f32_e32 v58, v98, v1
  1950: v_sub_f32_e32 v59, v93, v24
  1954: v_add_f32_e32 v21, v28, v21
  1958: v_mul_legacy_f32_e32 v28, v78, v1
  195c: v_fmac_f32_e32 v57, v96, v3
  1960: v_fmac_f32_e32 v58, v99, v2
  1964: v_fmac_f32_e32 v24, v19, v23
  1968: v_fmac_f32_e32 v28, v79, v2
  196c: v_fmac_f32_e32 v58, v100, v3
  1970: v_fmac_f32_e32 v28, v80, v3
  1974: v_add_f32_e32 v28, v56, v28
  1978: v_sub_f32_e32 v56, v85, v55
  197c: v_fmac_f32_e32 v24, v28, v22
  1980: v_add_f32_e32 v32, v56, v32
  1984: v_sub_f32_e32 v56, v89, v54
  1988: v_add_f32_e32 v36, v56, v36
  198c: v_mul_legacy_f32_e32 v56, v90, v1
  1990: v_fmac_f32_e32 v56, v91, v2
  1994: v_fmac_f32_e32 v56, v92, v3
  1998: v_add_f32_e32 v56, v59, v56
  199c: v_sub_f32_e32 v59, v97, v55
  19a0: v_fmac_f32_e32 v55, v20, v23
  19a4: v_fmac_f32_e32 v24, v56, v4
  19a8: v_add_f32_e32 v57, v59, v57
  19ac: v_sub_f32_e32 v59, v101, v54
  19b0: v_fmac_f32_e32 v54, v21, v23
  19b4: v_fmac_f32_e32 v55, v32, v22
  19b8: v_add_f32_e32 v58, v59, v58
  19bc: v_fmac_f32_e32 v54, v36, v22
  19c0: v_fmac_f32_e32 v55, v57, v4
  19c4: v_fmac_f32_e32 v54, v58, v4
  19c8: s_branch 0xa7                                        ; -> L_1c68
L_19cc:
  19cc: v_add_nc_u32_e32 v21, s47, v28
  19d0: v_add_nc_u32_e32 v20, s47, v20
  19d4: buffer_load_dwordx3 v[86:88], v62, s[0:3], 0 idxen offset:32
  19dc: v_add_nc_u32_e32 v19, s47, v19
  19e0: s_waitcnt vmcnt(1)
  19e4: v_mul_legacy_f32_e32 v95, v54, v24
  19e8: buffer_load_dwordx4 v[62:65], v21, s[0:3], 0 idxen
  19f0: buffer_load_dwordx4 v[70:73], v20, s[0:3], 0 idxen
  19f8: buffer_load_dwordx4 v[66:69], v21, s[0:3], 0 idxen offset:16
  1a00: buffer_load_dwordx4 v[78:81], v19, s[0:3], 0 idxen
  1a08: buffer_load_dwordx3 v[89:91], v21, s[0:3], 0 idxen offset:32
  1a10: buffer_load_dwordx4 v[74:77], v20, s[0:3], 0 idxen offset:16
  1a18: buffer_load_dwordx3 v[92:94], v20, s[0:3], 0 idxen offset:32
  1a20: buffer_load_dwordx4 v[82:85], v19, s[0:3], 0 idxen offset:16
  1a28: buffer_load_dwordx3 v[19:21], v19, s[0:3], 0 idxen offset:32
  1a30: v_mul_legacy_f32_e32 v96, v55, v24
  1a34: v_mul_legacy_f32_e32 v56, v56, v24
  1a38: v_mul_legacy_f32_e32 v57, v57, v24
  1a3c: s_waitcnt vmcnt(9)
  1a40: v_mul_legacy_f32_e32 v54, v86, v24
  1a44: v_mul_legacy_f32_e32 v55, v87, v24
  1a48: v_mul_legacy_f32_e32 v86, v88, v24
  1a4c: s_waitcnt vmcnt(8)
  1a50: v_mul_legacy_f32_e32 v28, v59, v63
  1a54: s_waitcnt vmcnt(7)
  1a58: v_mul_legacy_f32_e32 v32, v59, v71
  1a5c: s_waitcnt vmcnt(5)
  1a60: v_mul_legacy_f32_e32 v36, v59, v79
  1a64: s_waitcnt vmcnt(4)
  1a68: v_fmac_f32_e32 v54, v89, v23
  1a6c: v_fmac_f32_e32 v28, v58, v62
  1a70: v_fmac_f32_e32 v32, v58, v70
  1a74: v_mul_legacy_f32_e32 v59, v59, v24
  1a78: v_fmac_f32_e32 v36, v58, v78
  1a7c: v_mul_legacy_f32_e32 v58, v58, v24
  1a80: v_fmac_f32_e32 v28, v61, v65
  1a84: v_fmac_f32_e32 v32, v61, v73
  1a88: v_fmac_f32_e32 v55, v90, v23
  1a8c: v_fmac_f32_e32 v36, v61, v81
  1a90: v_mul_legacy_f32_e32 v61, v61, v24
  1a94: v_fmac_f32_e32 v28, v60, v64
  1a98: v_fmac_f32_e32 v32, v60, v72
  1a9c: v_fmac_f32_e32 v86, v91, v23
  1aa0: v_fmac_f32_e32 v36, v60, v80
  1aa4: v_mul_legacy_f32_e32 v60, v60, v24
  1aa8: v_cmp_gt_f32_e32 vcc, 0, v28
  1aac: v_mul_legacy_f32_e32 v24, v62, v23
  1ab0: v_mul_legacy_f32_e32 v62, v63, v23
  1ab4: v_mul_legacy_f32_e32 v63, v64, v23
  1ab8: v_mul_legacy_f32_e32 v64, v65, v23
  1abc: v_cndmask_b32_e64 v28, 1.0, -1.0, vcc
  1ac4: v_cmp_gt_f32_e32 vcc, 0, v32
  1ac8: v_mul_legacy_f32_e32 v65, v66, v23
  1acc: v_mul_legacy_f32_e32 v66, v67, v23
  1ad0: v_mul_legacy_f32_e32 v67, v68, v23
  1ad4: v_mul_legacy_f32_e32 v68, v69, v23
  1ad8: s_waitcnt vmcnt(2)
  1adc: v_fmac_f32_e32 v54, v92, v22
  1ae0: v_cndmask_b32_e64 v32, 1.0, -1.0, vcc
  1ae8: v_cmp_gt_f32_e32 vcc, 0, v36
  1aec: v_fmac_f32_e32 v58, v24, v28
  1af0: v_fmac_f32_e32 v59, v62, v28
  1af4: v_fmac_f32_e32 v60, v63, v28
  1af8: v_fmac_f32_e32 v61, v64, v28
  1afc: v_fmac_f32_e32 v95, v65, v28
  1b00: v_fmac_f32_e32 v96, v66, v28
  1b04: v_mul_legacy_f32_e32 v23, v70, v22
  1b08: v_mul_legacy_f32_e32 v24, v71, v22
  1b0c: v_mul_legacy_f32_e32 v63, v74, v22
  1b10: v_fmac_f32_e32 v56, v67, v28
  1b14: v_fmac_f32_e32 v57, v68, v28
  1b18: v_mul_legacy_f32_e32 v28, v72, v22
  1b1c: v_mul_legacy_f32_e32 v65, v76, v22
  1b20: v_fmac_f32_e32 v55, v93, v22
  1b24: v_fmac_f32_e32 v86, v94, v22
  1b28: v_mul_legacy_f32_e32 v62, v73, v22
  1b2c: v_mul_legacy_f32_e32 v64, v75, v22
  1b30: v_mul_legacy_f32_e32 v66, v77, v22
  1b34: v_fmac_f32_e32 v58, v23, v32
  1b38: v_fmac_f32_e32 v59, v24, v32
  1b3c: v_fmac_f32_e32 v60, v28, v32
  1b40: v_fmac_f32_e32 v95, v63, v32
  1b44: v_cndmask_b32_e64 v36, 1.0, -1.0, vcc
  1b4c: v_mul_legacy_f32_e32 v22, v78, v4
  1b50: v_mul_legacy_f32_e32 v23, v79, v4
  1b54: v_mul_legacy_f32_e32 v24, v80, v4
  1b58: v_fmac_f32_e32 v56, v65, v32
  1b5c: s_waitcnt vmcnt(1)
  1b60: v_mul_legacy_f32_e32 v63, v84, v4
  1b64: s_waitcnt vmcnt(0)
  1b68: v_fmac_f32_e32 v54, v19, v4
  1b6c: v_fmac_f32_e32 v55, v20, v4
  1b70: v_fmac_f32_e32 v61, v62, v32
  1b74: v_fmac_f32_e32 v96, v64, v32
  1b78: v_mul_legacy_f32_e32 v28, v81, v4
  1b7c: v_mul_legacy_f32_e32 v62, v83, v4
  1b80: v_fmac_f32_e32 v60, v24, v36
  1b84: v_fmac_f32_e32 v58, v22, v36
  1b88: v_fmac_f32_e32 v56, v63, v36
  1b8c: v_fmac_f32_e32 v59, v23, v36
  1b90: v_mul_legacy_f32_e32 v24, v54, v1
  1b94: v_fmac_f32_e32 v86, v21, v4
  1b98: v_fmac_f32_e32 v57, v66, v32
  1b9c: v_mul_legacy_f32_e32 v32, v82, v4
  1ba0: v_mul_legacy_f32_e32 v64, v85, v4
  1ba4: v_fmac_f32_e32 v96, v62, v36
  1ba8: v_mul_legacy_f32_e32 v55, v55, v2
  1bac: v_mul_legacy_f32_e32 v20, v59, v24
  1bb0: v_mul_legacy_f32_e32 v54, v86, v3
  1bb4: v_fmac_f32_e32 v61, v28, v36
  1bb8: v_mul_legacy_f32_e32 v22, v58, v56
  1bbc: v_fmac_f32_e32 v95, v32, v36
  1bc0: v_fma_f32 v20, v58, v55, -v20
  1bc8: v_mul_legacy_f32_e32 v19, v58, v54
  1bcc: v_mul_legacy_f32_e32 v21, v60, v96
  1bd0: v_fmac_f32_e32 v57, v64, v36
  1bd4: v_fma_f32 v22, v61, v96, -v22
  1bdc: v_mul_legacy_f32_e32 v4, v60, v55
  1be0: v_fma_f32 v19, v60, v24, -v19
  1be8: v_fma_f32 v21, v61, v95, -v21
  1bf0: v_fmac_f32_e32 v20, v61, v54
  1bf4: v_fmac_f32_e64 v22, -v57, v59
  1bfc: v_mul_legacy_f32_e32 v23, v59, v95
  1c00: v_fma_f32 v4, v59, v54, -v4
  1c08: v_fmac_f32_e32 v19, v61, v55
  1c0c: v_fmac_f32_e64 v21, -v57, v58
  1c14: v_add_f32_e32 v28, v20, v56
  1c18: v_fmac_f32_e64 v22, -v20, v58
  1c20: v_fma_f32 v20, v61, v56, -v23
  1c28: v_fmac_f32_e32 v4, v61, v24
  1c2c: v_fmac_f32_e64 v21, -v19, v60
  1c34: v_add_f32_e32 v19, v19, v96
  1c38: v_fmac_f32_e64 v20, -v57, v60
  1c40: v_fmac_f32_e32 v21, v28, v59
  1c44: v_add_f32_e32 v28, v4, v95
  1c48: v_fmac_f32_e64 v20, -v4, v59
  1c50: v_fmac_f32_e32 v24, 2.0, v21
  1c54: v_fmac_f32_e32 v22, v28, v60
  1c58: v_fmac_f32_e32 v20, v19, v58
  1c5c: v_fmac_f32_e32 v55, 2.0, v22
  1c60: v_fmac_f32_e32 v54, 2.0, v20
  1c64: s_nop 0
L_1c68:
  1c68: s_load_dwordx4 s[40:43], s[16:17], 32
  1c70: s_mul_i32 s68, s46, 0x1a0
  1c78: v_mov_b32_e32 v36, 0
  1c7c: s_add_i32 s7, s68, 76
  1c84: s_add_i32 s14, s68, 0x190
  1c8c: v_mov_b32_e32 v28, v36
  1c90: s_waitcnt lgkmcnt(0)
  1c94: s_buffer_load_dwordx4 s[0:3], s[40:43], s68
  1c9c: s_buffer_load_dword s48, s[40:43], s7
  1ca4: s_add_i32 s7, s68, 0x16c
  1cac: s_buffer_load_dword s7, s[40:43], s7
  1cb4: s_waitcnt lgkmcnt(0)
  1cb8: v_cmp_ge_f32_e64 vcc, s3, 0
  1cc0: v_rcp_f32_e32 v19, s48
  1cc4: s_and_b32 s9, s0, -2
  1cc8: s_buffer_load_dword s0, s[40:43], s14
  1cd0: v_sub_f32_e64 v21, s3, s2
  1cd8: v_cndmask_b32_e32 v4, 0, v3, vcc
  1cdc: v_subrev_f32_e32 v20, s9, v4
  1ce0: v_subrev_f32_e32 v4, s1, v4
  1ce4: v_mul_legacy_f32_e64 v20, v20, v19 clamp
  1cec: v_mad_legacy_f32 v4, -v4, v19, 1.0 clamp
  1cf4: v_fma_f32 v19, v20, v21, s2
  1cfc: v_mul_legacy_f32_e32 v4, v19, v4
  1d00: s_waitcnt lgkmcnt(0)
  1d04: v_max_f32_e32 v4, s0, v4
  1d08: s_and_b32 s0, s7, 2
  1d0c: s_cmp_eq_u32 s0, 0
  1d10: v_and_b32_e32 v32, 0x7fffffff, v4
  1d18: s_cbranch_scc1 27                                    ; -> L_1d88
  1d1c: s_add_i32 s0, s68, 0xf0
  1d24: s_add_i32 s1, s68, 0x160
  1d2c: s_buffer_load_dword s0, s[40:43], s0
  1d34: s_buffer_load_dword s1, s[40:43], s1
  1d3c: v_add_f32_e32 v4, 0xbe800000, v13                    ; 0xbe800000=-0.25f
  1d44: v_add_f32_e32 v13, 0xbd000000, v13                   ; 0xbd000000=-0.03125f
  1d4c: v_mul_legacy_f32_e64 v4, 0x3fba2e8c, v4 clamp        ; 0x3fba2e8c=1.454545f
  1d58: v_mul_legacy_f32_e64 v13, 0x40924925, v13 clamp      ; 0x40924925=4.571429f
  1d64: s_waitcnt lgkmcnt(0)
  1d68: v_mul_legacy_f32_e64 v28, s0, v4 clamp
  1d70: v_mul_legacy_f32_e64 v36, s0, v13 clamp
  1d78: v_fmac_f32_e64 v28, -s1, v32 clamp
  1d80: v_fmac_f32_e64 v36, -s1, v32 clamp
L_1d88:
  1d88: s_add_i32 s0, s68, 16
  1d8c: s_load_dwordx4 s[44:47], s[18:19], 0xe0
  1d94: s_buffer_load_dword s49, s[40:43], s0
  1d9c: v_add_f32_e32 v4, s4, v51
  1da0: v_add_f32_e32 v13, s5, v52
  1da4: v_add_f32_e32 v19, s6, v53
  1da8: v_rcp_f32_e32 v20, s48
  1dac: s_buffer_load_dword s69, s[28:31], 88
  1db4: v_add_f32_e32 v23, v49, v4
  1db8: v_add_f32_e32 v13, v50, v13
  1dbc: v_add_f32_e32 v19, v40, v19
  1dc0: v_add_f32_e32 v4, v48, v23
  1dc4: v_add_f32_e32 v13, v44, v13
  1dc8: v_add_f32_e32 v18, v18, v19
  1dcc: s_waitcnt lgkmcnt(0)
  1dd0: s_buffer_load_dwordx16 s[0:15], s[44:47], 0x160
  1dd8: v_cvt_f32_ubyte1_e32 v21, s49
  1ddc: v_cvt_f32_ubyte2_e32 v22, s49
  1de0: v_cvt_f32_ubyte3_e32 v40, s49
  1de4: v_cvt_f32_ubyte0_e32 v44, s49
  1de8: v_mul_legacy_f32_e32 v23, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  1df0: v_fma_f32 v22, 0xbc008081, v22, 1.0                  ; 0xbc008081=-0.007843138f
  1dfc: v_fma_f32 v40, 0xbc008081, v40, 1.0                  ; 0xbc008081=-0.007843138f
  1e08: v_sub_f32_e32 v19, v21, v44
  1e0c: s_and_b32 s48, s69, 1
  1e10: v_cmp_le_f32_e32 vcc, 0, v23
  1e14: s_cmp_eq_u32 s48, 0
  1e18: v_cndmask_b32_e32 v23, 0, v3, vcc
  1e1c: s_waitcnt lgkmcnt(0)
  1e20: v_mul_f32_e32 v48, s1, v4
  1e24: v_add_f32_e32 v21, v22, v23
  1e28: v_add_f32_e32 v22, v40, v23
  1e2c: v_mul_f32_e32 v23, s0, v4
  1e30: v_mul_f32_e32 v40, s3, v4
  1e34: v_mul_f32_e32 v4, s2, v4
  1e38: v_mac_f32_e32 v48, s5, v13
  1e3c: v_mul_legacy_f32_e64 v21, v21, v20 clamp
  1e44: v_mac_f32_e32 v23, s4, v13
  1e48: v_mac_f32_e32 v40, s7, v13
  1e4c: v_mac_f32_e32 v4, s6, v13
  1e50: v_mac_f32_e32 v48, s9, v18
  1e54: v_fmac_f32_e32 v44, v21, v19
  1e58: v_mac_f32_e32 v23, s8, v18
  1e5c: v_mac_f32_e32 v40, s11, v18
  1e60: v_mac_f32_e32 v4, s10, v18
  1e64: v_mad_legacy_f32 v22, -v22, v20, 1.0 clamp
  1e6c: v_mul_legacy_f32_e64 v18, 0x3b808081, |v44|          ; 0x3b808081=0.003921569f
  1e78: v_add_f32_e32 v21, s13, v48
  1e7c: v_add_f32_e32 v13, s15, v40
  1e80: v_add_f32_e32 v20, s12, v23
  1e84: v_add_f32_e32 v19, s14, v4
  1e88: v_mul_legacy_f32_e64 v4, v18, |v22|
  1e90: v_mov_b32_e32 v18, v21
  1e94: v_mov_b32_e32 v40, v13
  1e98: v_mov_b32_e32 v22, v20
  1e9c: s_cbranch_scc1 35                                    ; -> L_1f2c
  1ea0: s_buffer_load_dwordx4 s[48:51], s[36:39], 96
  1ea8: s_buffer_load_dwordx4 s[52:55], s[36:39], 0x70
  1eb0: s_buffer_load_dwordx4 s[56:59], s[36:39], 64
  1eb8: s_buffer_load_dwordx4 s[36:39], s[36:39], 80
  1ec0: s_buffer_load_dwordx16 s[0:15], s[44:47], 0x1a0
  1ec8: s_waitcnt lgkmcnt(0)
  1ecc: v_fma_f32 v18, s56, v24, s52
  1ed4: v_fma_f32 v22, s57, v24, s53
  1edc: v_fma_f32 v23, s58, v24, s54
  1ee4: v_fmac_f32_e32 v18, s36, v55
  1ee8: v_fmac_f32_e32 v22, s37, v55
  1eec: v_fmac_f32_e32 v23, s38, v55
  1ef0: v_fmac_f32_e32 v18, s48, v54
  1ef4: v_fmac_f32_e32 v22, s49, v54
  1ef8: v_fmac_f32_e32 v23, s50, v54
  1efc: v_mul_legacy_f32_e32 v24, s0, v18
  1f00: v_mul_legacy_f32_e32 v44, s1, v18
  1f04: v_mul_legacy_f32_e32 v18, s3, v18
  1f08: v_fmac_f32_e32 v24, s4, v22
  1f0c: v_fmac_f32_e32 v44, s5, v22
  1f10: v_fmac_f32_e32 v18, s7, v22
  1f14: v_fmac_f32_e32 v24, s8, v23
  1f18: v_fmac_f32_e32 v44, s9, v23
  1f1c: v_fmac_f32_e32 v18, s11, v23
  1f20: v_add_f32_e32 v22, s12, v24
  1f24: v_add_f32_e32 v40, s15, v18
  1f28: v_add_f32_e32 v18, s13, v44
L_1f2c:
  1f2c: s_load_dwordx4 s[0:3], s[16:17], 0x280
  1f34: s_load_dwordx4 s[4:7], s[18:19], 0xa0
  1f3c: s_buffer_load_dword s8, s[32:35], 28
  1f44: s_buffer_load_dword s9, s[24:27], 24
  1f4c: v_mul_legacy_f32_e32 v23, 0x427c0000, v14            ; 0x427c0000=63f
  1f54: v_mov_b32_e32 v50, 0
  1f58: v_mul_legacy_f32_e32 v48, -0.5, v18
  1f5c: v_mov_b32_e32 v24, v8
  1f60: v_mov_b32_e32 v44, v7
  1f64: v_cvt_u32_f32_e32 v18, v23
  1f68: v_mov_b32_e32 v49, v50
  1f6c: v_mov_b32_e32 v52, v50
  1f70: v_mov_b32_e32 v51, v50
  1f74: v_mov_b32_e32 v54, v50
  1f78: v_min_u32_e32 v18, 7, v18
  1f7c: v_mov_b32_e32 v53, v50
  1f80: v_mov_b32_e32 v56, v50
  1f84: v_mov_b32_e32 v55, v50
  1f88: s_waitcnt lgkmcnt(0)
  1f8c: s_buffer_load_dwordx2 s[12:13], s[4:7], 68
  1f94: s_add_i32 s4, s8, 0xe10
  1f9c: s_add_i32 s9, s9, 1
  1fa0: s_buffer_load_dword s4, s[0:3], s4
  1fa8: s_and_b32 s5, s9, 31
  1fac: s_lshl_b32 s5, 1, s5
  1fb0: s_waitcnt lgkmcnt(0)
  1fb4: v_mul_legacy_f32_e64 v22, v22, s12 div:2
  1fbc: v_mul_legacy_f32_e32 v23, s13, v48
  1fc0: s_and_b32 s4, s5, s4
  1fc4: s_cmp_lg_u32 s4, 0
  1fc8: s_cbranch_scc1 62                                    ; -> L_20c4
  1fcc: v_lshl_add_u32 v24, v18, 4, s8
  1fd4: buffer_load_dwordx3 v[56:58], v24, s[0:3], 0 offen offset:528
  1fdc: buffer_load_dwordx3 v[59:61], v24, s[0:3], 0 offen offset:656
  1fe4: buffer_load_dwordx3 v[62:64], v24, s[0:3], 0 offen offset:784
  1fec: buffer_load_dwordx3 v[65:67], v24, s[0:3], 0 offen offset:912
  1ff4: buffer_load_dwordx3 v[68:70], v24, s[0:3], 0 offen offset:1040
  1ffc: buffer_load_dwordx3 v[71:73], v24, s[0:3], 0 offen offset:1168
  2004: buffer_load_dwordx3 v[74:76], v24, s[0:3], 0 offen offset:1296
  200c: buffer_load_dwordx3 v[77:79], v24, s[0:3], 0 offen offset:1424
  2014: buffer_load_dwordx3 v[80:82], v24, s[0:3], 0 offen offset:1552
  201c: buffer_load_dwordx3 v[83:85], v24, s[0:3], 0 offen offset:1680
  2024: s_waitcnt vmcnt(9)
  2028: v_fma_f32 v44, v56, v7, v58
  2030: s_waitcnt vmcnt(8)
  2034: v_fma_f32 v24, v59, v7, v61
  203c: s_waitcnt vmcnt(7)
  2040: v_fma_f32 v49, v62, v7, v64
  2048: s_waitcnt vmcnt(6)
  204c: v_fma_f32 v50, v65, v7, v67
  2054: s_waitcnt vmcnt(5)
  2058: v_fma_f32 v51, v68, v7, v70
  2060: s_waitcnt vmcnt(4)
  2064: v_fma_f32 v52, v71, v7, v73
  206c: s_waitcnt vmcnt(3)
  2070: v_fma_f32 v53, v74, v7, v76
  2078: s_waitcnt vmcnt(2)
  207c: v_fma_f32 v54, v77, v7, v79
  2084: s_waitcnt vmcnt(1)
  2088: v_fma_f32 v55, v80, v7, v82
  2090: s_waitcnt vmcnt(0)
  2094: v_fma_f32 v56, v83, v7, v85
  209c: v_fmac_f32_e32 v44, v57, v8
  20a0: v_fmac_f32_e32 v24, v60, v8
  20a4: v_fmac_f32_e32 v49, v63, v8
  20a8: v_fmac_f32_e32 v50, v66, v8
  20ac: v_fmac_f32_e32 v51, v69, v8
  20b0: v_fmac_f32_e32 v52, v72, v8
  20b4: v_fmac_f32_e32 v53, v75, v8
  20b8: v_fmac_f32_e32 v54, v78, v8
  20bc: v_fmac_f32_e32 v55, v81, v8
  20c0: v_fmac_f32_e32 v56, v84, v8
L_20c4:
  20c4: s_buffer_load_dword s8, s[28:31], 72
  20cc: s_load_dwordx4 s[0:3], s[16:17], 0x300
  20d4: s_load_dwordx4 s[4:7], s[16:17], 0xa40
  20dc: s_lshl_b32 s9, s67, 8
  20e0: v_mov_b32_e32 v57, 0
  20e4: s_waitcnt lgkmcnt(0)
  20e8: s_lshl_b32 s8, s8, 2
  20ec: s_add_i32 s9, s9, s8
  20f0: s_buffer_load_dword s24, s[4:7], s9
  20f8: s_waitcnt lgkmcnt(0)
  20fc: s_cmp_gt_i32 s24, -1
  2100: s_cselect_b64 s[14:15], exec, 0
  2104: s_cmp_lt_i32 s24, 0
  2108: s_cbranch_scc1 32                                    ; -> L_218c
  210c: s_mul_i32 s26, s24, 0x64
  2114: s_add_i32 s4, s26, 8
  2118: s_add_i32 s5, s26, 20
  211c: s_buffer_load_dword s27, s[0:3], s4
  2124: s_buffer_load_dword s25, s[0:3], s26
  212c: s_buffer_load_dwordx4 s[8:11], s[0:3], s5
  2134: s_add_i32 s4, s26, 36
  2138: s_buffer_load_dwordx4 s[4:7], s[0:3], s4
  2140: s_waitcnt lgkmcnt(0)
  2144: s_add_i32 s7, s26, 80
  214c: s_addk_i32 s26, 96
  2150: s_buffer_load_dword s11, s[0:3], s7
  2158: s_buffer_load_dword s26, s[0:3], s26
  2160: s_or_b32 s7, s27, s25
  2164: v_mov_b32_e32 v48, s10
  2168: s_cmp_lg_u32 s7, 0
  216c: v_mov_b32_e32 v59, s9
  2170: v_mov_b32_e32 v61, s6
  2174: s_cselect_b32 s6, -1, 0
  2178: v_mov_b32_e32 v60, s8
  217c: v_mov_b32_e32 v62, s5
  2180: v_mov_b32_e32 v57, s6
  2184: v_mov_b32_e32 v63, s4
  2188: s_branch 1                                           ; -> L_2190
L_218c:
  218c: s_nop 0
L_2190:
  2190: v_mov_b32_e32 v58, 0
  2194: v_cmp_eq_u32_e32 vcc, -1, v57
  2198: v_mov_b32_e32 v57, v58
  219c: s_andn2_b64 vcc, exec, vcc
  21a0: s_cbranch_vccnz 19                                   ; -> L_21f0
  21a4: s_waitcnt lgkmcnt(0)
  21a8: s_and_b32 s4, s26, 0xff0000
  21b0: s_cmp_lg_u32 s4, 0
  21b4: s_cselect_b64 s[4:5], exec, 0
  21b8: s_and_b32 s6, s11, 0x100
  21c0: v_cndmask_b32_e64 v57, v5, v7, s[4:5]
  21c8: v_cndmask_b32_e64 v58, v6, v8, s[4:5]
  21d0: s_cmp_eq_u32 s6, 0
  21d4: s_cbranch_scc1 6                                     ; -> L_21f0
  21d8: v_fmac_f32_e32 v61, v57, v63
  21dc: v_fmac_f32_e32 v48, v60, v57
  21e0: v_fmac_f32_e32 v61, v62, v58
  21e4: v_fmac_f32_e32 v48, v59, v58
  21e8: v_mov_b32_e32 v58, v61
  21ec: v_mov_b32_e32 v57, v48
L_21f0:
  21f0: v_mov_b32_e32 v48, 0
  21f4: s_andn2_b64 vcc, exec, s[14:15]
  21f8: s_cbranch_vccnz 33                                   ; -> L_2280
  21fc: s_add_i32 s15, s24, 1
  2200: s_mulk_i32 s15, 0x64
  2204: s_add_i32 s4, s15, 8
  2208: s_add_i32 s5, s15, 20
  220c: s_buffer_load_dword s24, s[0:3], s4
  2214: s_buffer_load_dword s14, s[0:3], s15
  221c: s_waitcnt lgkmcnt(0)
  2220: s_buffer_load_dwordx4 s[8:11], s[0:3], s5
  2228: s_add_i32 s4, s15, 36
  222c: s_buffer_load_dwordx4 s[4:7], s[0:3], s4
  2234: s_waitcnt lgkmcnt(0)
  2238: s_add_i32 s7, s15, 80
  2240: s_addk_i32 s15, 96
  2244: s_buffer_load_dword s7, s[0:3], s7
  224c: s_buffer_load_dword s1, s[0:3], s15
  2254: s_or_b32 s0, s24, s14
  2258: v_mov_b32_e32 v60, s10
  225c: s_cmp_lg_u32 s0, 0
  2260: v_mov_b32_e32 v61, s9
  2264: s_cselect_b32 s0, -1, 0
  2268: v_mov_b32_e32 v62, s8
  226c: v_mov_b32_e32 v63, s6
  2270: v_mov_b32_e32 v64, s5
  2274: v_mov_b32_e32 v48, s0
  2278: v_mov_b32_e32 v65, s4
  227c: s_branch 0                                           ; -> L_2280
L_2280:
  2280: v_cmp_eq_u32_e32 vcc, -1, v48
  2284: v_mov_b32_e32 v48, 0
  2288: s_andn2_b64 vcc, exec, vcc
  228c: v_mov_b32_e32 v59, v48
  2290: s_cbranch_vccnz 19                                   ; -> L_22e0
  2294: s_waitcnt lgkmcnt(0)
  2298: s_and_b32 s0, s1, 0xff0000
  22a0: s_cmp_lg_u32 s0, 0
  22a4: s_cselect_b64 s[0:1], exec, 0
  22a8: s_and_b32 s2, s7, 0x100
  22b0: v_cndmask_b32_e64 v59, v5, v7, s[0:1]
  22b8: v_cndmask_b32_e64 v48, v6, v8, s[0:1]
  22c0: s_cmp_eq_u32 s2, 0
  22c4: s_cbranch_scc1 6                                     ; -> L_22e0
  22c8: v_fmac_f32_e32 v63, v59, v65
  22cc: v_fmac_f32_e32 v60, v62, v59
  22d0: v_fmac_f32_e32 v63, v64, v48
  22d4: v_fmac_f32_e32 v60, v61, v48
  22d8: v_mov_b32_e32 v48, v63
  22dc: v_mov_b32_e32 v59, v60
L_22e0:
  22e0: s_lshr_b32 s0, s69, 1
  22e4: v_mul_f32_e32 v7, 0x437f0080, v16                    ; 0x437f0080=255.002f
  22ec: s_and_b32 s0, 1, s0
  22f0: s_waitcnt lgkmcnt(0)
  22f4: s_buffer_load_dwordx2 s[6:7], s[28:31], 0x64
  22fc: s_cmp_eq_u32 s0, 1
  2300: v_mov_b32_e32 v67, 0
  2304: v_cvt_u32_f32_e32 v8, v7
  2308: s_cselect_b64 s[4:5], exec, 0
  230c: s_addk_i32 s68, 0xa0
  2310: s_load_dwordx4 s[0:3], s[16:17], 0x760
  2318: s_buffer_load_dword s10, s[40:43], s68
  2320: v_add_nc_u32_e32 v68, -1, v8
  2324: v_mul_f32_e32 v7, 0x437f0080, v17                    ; 0x437f0080=255.002f
  232c: v_mov_b32_e32 v64, v67
  2330: v_mov_b32_e32 v65, v67
  2334: v_mov_b32_e32 v66, v67
  2338: v_ashrrev_i32_e32 v16, 7, v68
  233c: v_cvt_u32_f32_e32 v7, v7
  2340: v_cmp_gt_u32_e32 vcc, 2, v16
  2344: s_waitcnt lgkmcnt(0)
  2348: s_cmp_lt_u32 s6, 20
  234c: s_cselect_b64 s[8:9], exec, 0
  2350: s_and_b64 s[8:9], vcc, s[8:9]
  2354: s_and_saveexec_b64 s[8:9], s[8:9]
  2358: s_cbranch_execz 6                                    ; -> L_2374
  235c: v_lshlrev_b32_e32 v16, 4, v16
  2360: v_lshl_add_u32 v17, s6, 5, v16
  2368: v_mov_b32_e32 v16, s10
  236c: buffer_load_dwordx4 v[64:67], v[16:17], s[0:3], 0 idxen offen
L_2374:
  2374: s_mov_b64 exec, s[8:9]
  2378: v_add_nc_u32_e32 v16, -1, v7
  237c: v_mov_b32_e32 v63, 0
  2380: s_cmp_lt_u32 s7, 20
  2384: s_cselect_b64 s[8:9], exec, 0
  2388: v_ashrrev_i32_e32 v17, 7, v16
  238c: v_mov_b32_e32 v60, v63
  2390: v_mov_b32_e32 v61, v63
  2394: v_mov_b32_e32 v62, v63
  2398: v_cmp_gt_u32_e32 vcc, 2, v17
  239c: s_and_b64 s[8:9], vcc, s[8:9]
  23a0: s_and_saveexec_b64 s[8:9], s[8:9]
  23a4: s_cbranch_execz 6                                    ; -> L_23c0
  23a8: s_lshl_b32 s6, s7, 5
  23ac: v_mov_b32_e32 v60, s10
  23b0: v_lshl_add_u32 v61, v17, 4, s6
  23b8: buffer_load_dwordx4 v[60:63], v[60:61], s[0:3], 0 idxen offen offset:640
L_23c0:
  23c0: s_mov_b64 exec, s[8:9]
  23c4: v_mov_b32_e32 v17, 0
  23c8: s_mov_b64 s[0:1], exec
  23cc: v_cmpx_gt_u32_e32 0x100, v68
  23d4: s_cbranch_execz 16                                   ; -> L_2418
  23d8: v_add_nc_u32_e32 v8, -1, v8
  23dc: v_bfe_u32 v17, v8, 5, 2
  23e4: v_lshlrev_b32_e64 v8, v8, 1
  23ec: v_cmp_eq_u32_e32 vcc, 1, v17
  23f0: s_waitcnt vmcnt(0)
  23f4: v_cndmask_b32_e32 v64, v64, v65, vcc
  23f8: v_cmp_eq_u32_e32 vcc, 2, v17
  23fc: v_cndmask_b32_e32 v64, v64, v66, vcc
  2400: v_cmp_eq_u32_e32 vcc, 3, v17
  2404: v_cndmask_b32_e32 v17, v64, v67, vcc
  2408: v_and_b32_e32 v8, v17, v8
  240c: v_cmp_ne_u32_e32 vcc, 0, v8
  2410: v_cndmask_b32_e64 v17, 0, -1, vcc
L_2418:
  2418: s_mov_b64 exec, s[0:1]
  241c: v_cmp_eq_u32_e32 vcc, -1, v17
  2420: v_mov_b32_e32 v8, -1
  2424: s_xor_b64 s[0:1], vcc, -1
  2428: s_and_saveexec_b64 s[0:1], s[0:1]
  242c: s_cbranch_execz 28                                   ; -> L_24a0
  2430: v_mov_b32_e32 v8, 0
  2434: s_mov_b64 s[2:3], exec
  2438: v_cmpx_gt_u32_e32 0x100, v16
  2440: s_cbranch_execz 16                                   ; -> L_2484
  2444: v_add_nc_u32_e32 v8, -1, v7
  2448: v_bfe_u32 v16, v8, 5, 2
  2450: v_lshlrev_b32_e64 v8, v8, 1
  2458: v_cmp_eq_u32_e32 vcc, 1, v16
  245c: s_waitcnt vmcnt(0)
  2460: v_cndmask_b32_e32 v17, v60, v61, vcc
  2464: v_cmp_eq_u32_e32 vcc, 2, v16
  2468: v_cndmask_b32_e32 v17, v17, v62, vcc
  246c: v_cmp_eq_u32_e32 vcc, 3, v16
  2470: v_cndmask_b32_e32 v17, v17, v63, vcc
  2474: v_and_b32_e32 v8, v17, v8
  2478: v_cmp_ne_u32_e32 vcc, 0, v8
  247c: v_cndmask_b32_e64 v8, 0, -1, vcc
L_2484:
  2484: s_mov_b64 exec, s[2:3]
  2488: v_cmp_eq_u32_e32 vcc, 59, v7
  248c: s_and_b64 s[2:3], vcc, s[4:5]
  2490: v_cmp_eq_u32_e32 vcc, -1, v8
  2494: s_or_b64 s[2:3], vcc, s[2:3]
  2498: v_cndmask_b32_e64 v8, 0, -1, s[2:3]
L_24a0:
  24a0: s_mov_b64 exec, s[0:1]
  24a4: s_load_dwordx4 s[0:3], s[16:17], 0x6e0
  24ac: s_load_dwordx4 s[4:7], s[18:19], 0x100
  24b4: v_cmp_eq_u32_e32 vcc, -1, v8
  24b8: v_rcp_f32_e32 v16, s12
  24bc: v_mov_b32_e32 v7, v44
  24c0: v_mov_b32_e32 v8, v24
  24c4: s_waitcnt vmcnt(0)
  24c8: v_mov_b32_e32 v60, v48
  24cc: v_cndmask_b32_e64 v62, v21, 0, vcc
  24d4: v_rcp_f32_e32 v65, s13
  24d8: v_cndmask_b32_e64 v61, v20, 0, vcc
  24e0: v_cndmask_b32_e64 v64, v13, 1.0, vcc
  24e8: v_cndmask_b32_e64 v63, v19, -1.0, vcc
  24f0: v_mov_b32_e32 v13, 1.0
  24f4: s_waitcnt lgkmcnt(0)
  24f8: s_buffer_load_dwordx4 s[4:7], s[4:7], null
  2500: s_buffer_load_dwordx2 s[0:1], s[0:3], 0x2cc
  2508: s_waitcnt lgkmcnt(0)
  250c: v_mul_legacy_f32_e32 v17, s5, v62
  2510: v_mul_legacy_f32_e32 v19, s0, v16
  2514: v_mul_legacy_f32_e32 v20, s1, v65
  2518: v_mov_b32_e32 v16, v4
  251c: v_fmac_f32_e32 v17, s4, v61
  2520: v_mul_legacy_f32_e32 v44, v22, v19
  2524: v_mul_legacy_f32_e32 v4, v23, v20
  2528: v_fmac_f32_e32 v17, s7, v64
  252c: v_fmac_f32_e32 v17, s6, v63
L_2530:
  2530: s_mov_b64 exec, s[60:61]
  2534: s_add_i32 s64, s64, 1
  2538: s_or_b32 s2, s66, s65
  253c: s_mov_b64 s[0:1], exec
  2540: v_cmpx_gt_u32_e32 s64, v0
  2544: s_cbranch_execz 17                                   ; -> L_258c
  2548: v_add_nc_u32_e32 v19, s2, v0
  254c: v_lshl_add_u32 v19, v19, 2, s63
  2554: s_nop 0
  2558: buffer_load_dword v19, v19, s[20:23], 0 offen
  2560: s_waitcnt vmcnt(0)
  2564: v_lshlrev_b32_e32 v20, 3, v19
  2568: v_lshlrev_b32_e32 v21, 6, v19
  256c: v_and_b32_e32 v19, 0x7f, v19
  2574: v_and_b32_e32 v20, 0x1fc00, v20
  257c: v_and_b32_e32 v21, 0x7f00000, v21
  2584: v_or3_b32 v19, v19, v20, v21
L_258c:
  258c: s_mov_b64 exec, s[0:1]
  2590: s_cmp_eq_u32 s62, 0
  2594: s_movk_i32 s6, 0x80
  2598: s_cselect_b64 s[0:1], exec, 0
  259c: s_cmp_eq_u32 s64, 0
  25a0: s_cselect_b64 s[2:3], exec, 0
  25a4: s_cmp_lt_u32 s6, s62
  25a8: s_cselect_b64 s[4:5], exec, 0
  25ac: s_cmp_lt_u32 s6, s64
  25b0: s_cselect_b64 s[6:7], exec, 0
  25b4: s_or_b64 s[0:1], s[0:1], s[2:3]
  25b8: s_or_b64 s[2:3], s[4:5], s[6:7]
  25bc: s_or_b64 s[0:1], s[2:3], s[0:1]
  25c0: v_cndmask_b32_e64 v20, 0, 1, s[0:1]
  25c8: v_readfirstlane_b32 s0, v20
  25cc: s_and_b32 s0, 1, s0
  25d0: s_cmp_eq_u32 s0, 1
  25d4: s_mov_b64 s[0:1], exec
  25d8: s_cselect_b64 s[2:3], exec, 0
  25dc: v_cndmask_b32_e64 v20, s62, 1, s[2:3]
  25e4: v_cndmask_b32_e64 v21, s64, 1, s[2:3]
  25ec: s_xor_b64 s[4:5], s[2:3], -1
  25f0: v_readfirstlane_b32 s6, v20
  25f4: v_readfirstlane_b32 s7, v21
  25f8: v_cmpx_eq_u32_e32 0, v0
  25fc: s_cbranch_execz 13                                   ; -> L_2634
  2600: s_lshl_b32 s7, s7, 12
  2604: s_andn2_b64 vcc, exec, s[2:3]
  2608: s_or_b32 s6, s7, s6
  260c: s_mov_b32 m0, s6
  2610: s_sendmsg sendmsg(MSG_GS_ALLOC_REQ)
  2614: s_waitcnt vmcnt(0), expcnt(0), lgkmcnt(0)
  2618: s_cbranch_vccnz 6                                    ; -> L_2634
  261c: s_barrier
  2620: v_bfrev_b32_e32 v20, 1
  2624: exp pos0 off, off, off, off done
  262c: exp prim v20, off, off, off done
L_2634:
  2634: s_waitcnt expcnt(0)
  2638: s_mov_b64 exec, s[0:1]
  263c: s_barrier
  2640: v_cmp_gt_u32_e32 vcc, s64, v0
  2644: s_and_b64 s[0:1], vcc, s[4:5]
  2648: s_and_saveexec_b64 s[6:7], s[0:1]
  264c: s_cbranch_execz 18                                   ; -> L_2698
  2650: v_bfe_u32 v20, v19, 10, 10
  2658: v_bfe_u32 v21, v19, 20, 10
  2660: v_and_b32_e32 v22, 0x3ff, v19
  2668: v_cmp_le_u32_e32 vcc, s62, v20
  266c: v_cmp_le_u32_e64 s[2:3], s62, v21
  2674: v_cmp_le_u32_e64 s[0:1], s62, v22
  267c: s_or_b64 s[2:3], vcc, s[2:3]
  2680: s_or_b64 s[0:1], s[0:1], s[2:3]
  2684: v_cndmask_b32_e64 v19, v19, 0x80000000, s[0:1]       ; 0x80000000=-0f
  2690: exp prim v19, off, off, off done
L_2698:
  2698: s_waitcnt expcnt(0)
  269c: s_mov_b64 exec, s[6:7]
  26a0: v_cmp_gt_u32_e32 vcc, s62, v0
  26a4: s_and_b64 s[0:1], vcc, s[4:5]
  26a8: s_and_saveexec_b64 s[0:1], s[0:1]
  26ac: s_cbranch_execz 34                                   ; -> L_2738
  26b0: exp pos0 v61, v62, v63, v64
  26b8: exp param0 v5, v6, v7, v8
  26c0: exp param1 v29, v30, v31, v32
  26c8: exp param2 v57, v58, v59, v60
  26d0: exp param3 v13, v14, v15, v16
  26d8: exp param4 v25, v26, v27, v28
  26e0: exp param5 v33, v34, v35, v36
  26e8: exp param7 v49, v50, v51, v52
  26f0: exp param6 v41, v42, v43, v44
  26f8: exp param8 v1, v2, v3, v4
  2700: exp param9 v37, v38, v39, v40
  2708: exp param10 v53, v54, v55, v56
  2710: exp param11 v9, v10, v11, v12
  2718: exp param12 v45, v46, v47, off
  2720: exp param14 v17, off, off, off
  2728: exp pos1 v17, off, off, off done
  2730: exp param13 v18, off, off, off
L_2738:
  2738: s_endpgm
