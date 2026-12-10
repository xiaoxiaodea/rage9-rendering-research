; ============================================================================
; SHADER: cable:MSTS_VS_PNTri_403d452f_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x10c4 (3932B, header) | INSNS: 732 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (16 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg= 67 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg=214 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x190 (400) reg= 13 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b8 (440) reg= 14 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2c8 (712) reg=  8 stride=48 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x5d0 (1488) reg=  7 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x5d8 (1496) reg=  6 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 10 stride=68 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 66 stride=1 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 17 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=  3 stride=64 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 25 stride=0 dw=4
;   cbv  root=table        slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   srv  root=descriptor   slot= 3 sgpr=s7  tbl_off=0x000 (  0) reg=  1 stride=1 dw=4
;   cbv  root=constants    slot= 4 sgpr=s9  tbl_off=0x000 (  0) reg=502 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=347 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=240 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=241 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=348 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=242 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=243 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=244 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=25 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=66 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=17 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=3 tbl_off=0x018
;   slot= 2 type=table          sgpr=s6..s6 base_reg=4 tbl_off=0x000
;   slot= 3 type=descriptor     sgpr=s7..s8 base_reg=1 tbl_off=0x000
;   slot= 4 type=constants      sgpr=s9..s11 base_reg=502 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s12..s12 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s14, s5
  0018: s_mov_b32 s15, 0
  001c: s_add_i32 s10, s10, s13
  0020: s_load_dwordx4 s[40:43], s[14:15], 32
  0028: s_lshl_b32 s0, s10, 4
  002c: s_load_dwordx4 s[36:39], s[14:15], 96
  0034: s_or_b32 s0, s0, 12
  0038: s_load_dwordx4 s[32:35], s[14:15], 0x80
  0040: s_mov_b32 s16, s7
  0044: s_mov_b32 s7, 0x10000
  004c: s_mov_b32 s17, s8
  0050: s_mov_b32 s5, 0
  0054: s_mov_b64 s[10:11], exec
  0058: s_waitcnt lgkmcnt(0)
  005c: s_buffer_load_dwordx2 s[20:21], s[40:43], s0
  0064: s_buffer_load_dwordx2 s[18:19], s[40:43], null
  006c: s_waitcnt lgkmcnt(0)
  0070: s_and_b32 s0, s20, 0x7f
  0078: s_lshl_b32 s2, s18, 4
  007c: s_lshl_b32 s1, s20, 1
  0080: s_and_b32 s2, s2, 0x1ffff0
  0088: s_bfe_u32 s12, s20, 0x70007
  0090: s_lshr_b32 s76, s21, 16
  0094: s_add_i32 s0, s0, 1
  0098: s_and_b32 s77, s1, s7
  009c: s_or_b32 s8, s2, 12
  00a0: v_cmpx_gt_u32_e32 s0, v0
  00a4: s_cbranch_execz 0x1ff                                ; -> L_08a4
  00a8: s_bitset1_b32 s17, 16
  00ac: s_lshl_b32 s20, s20, 2
  00b0: s_and_b32 s18, s21, 0xffff
  00b8: s_and_b32 s7, s20, s7
  00bc: v_lshlrev_b32_e32 v1, 1, v0
  00c0: s_or_b32 s18, s7, s18
  00c4: s_lshl_b32 s7, s19, 2
  00c8: s_lshl_b32 s18, s18, 1
  00cc: s_mov_b32 s19, 0x11014fac                            ; 0x11014fac=f16(30.688,0.00061083)
  00d4: s_add_i32 s18, s18, s8
  00d8: s_load_dwordx4 s[24:27], s[4:5], 0xb20
  00e0: s_add_i32 s7, s18, s7
  00e4: s_mov_b32 s18, -1
  00e8: v_add_nc_u32_e32 v2, s7, v1
  00ec: s_load_dwordx4 s[28:31], s[14:15], null
  00f4: s_load_dwordx4 s[48:51], s[14:15], 64
  00fc: s_buffer_load_dwordx4 s[20:23], s[16:19], null
  0104: s_mov_b32 s44, 0x1fffffc
  010c: v_and_b32_e32 v3, 0x7ffffffc, v2
  0114: v_lshrrev_b32_e32 v2, 1, v2
  0118: s_load_dwordx4 s[0:3], s[4:5], 0x3e0
  0120: s_load_dwordx4 s[52:55], s[4:5], 0x6e0
  0128: buffer_load_dword v3, v3, s[40:43], 0 offen
  0130: v_and_b32_e32 v2, 1, v2
  0134: v_cmp_eq_u32_e32 vcc, 1, v2
  0138: s_waitcnt lgkmcnt(0)
  013c: s_buffer_load_dword s7, s[28:31], 20
  0144: s_lshr_b32 s30, s20, 7
  0148: s_lshr_b32 s28, s20, 3
  014c: s_and_b32 s29, s30, s44
  0150: s_and_b32 s20, s28, 60
  0154: s_lshr_b32 s28, s22, 3
  0158: s_lshr_b32 s30, s22, 7
  015c: s_and_b32 s28, s28, 60
  0160: s_and_b32 s30, s30, s44
  0164: s_waitcnt lgkmcnt(0)
  0168: s_mul_i32 s7, s7, 48
  016c: s_waitcnt vmcnt(0)
  0170: v_lshrrev_b32_e32 v4, 16, v3
  0174: v_and_b32_e32 v3, 0xffff, v3
  017c: v_cndmask_b32_e32 v6, v3, v4, vcc
  0180: v_mad_u32_u24 v2, s20, v6, s29
  0188: s_buffer_load_dword s20, s[24:27], s7
  0190: s_and_b32 s7, s22, 15
  0194: s_cmp_lg_u32 s7, 7
  0198: buffer_load_dwordx3 v[40:42], v2, s[16:19], 0 offen
  01a0: v_mad_u32_u24 v2, s28, v6, s30
  01a8: s_mov_b32 s7, 0
  01ac: s_cbranch_scc1 3                                     ; -> L_01bc
  01b0: tbuffer_load_format_xyz v[15:17], v2, s[16:19], 0 format:[BUF_FMT_2_10_10_10_UNORM] offen
  01b8: s_branch 3                                           ; -> L_01c8
L_01bc:
  01bc: buffer_load_dwordx3 v[15:17], v2, s[16:19], 0 offen
  01c4: s_nop 0
L_01c8:
  01c8: s_load_dwordx4 s[56:59], s[14:15], 0xa0
  01d0: s_load_dwordx4 s[24:27], s[6:7], null
  01d8: s_lshr_b32 s6, s21, 3
  01dc: s_lshr_b32 s7, s21, 7
  01e0: s_and_b32 s6, s6, 60
  01e4: s_and_b32 s14, s7, 0x1fffffc
  01ec: s_and_b32 s7, s21, 15
  01f0: v_mad_u32_u24 v4, s6, v6, s14
  01f8: s_waitcnt lgkmcnt(0)
  01fc: s_lshr_b32 s6, s20, 16
  0200: s_cmp_lg_u32 s7, 6
  0204: s_cbranch_scc1 3                                     ; -> L_0214
  0208: tbuffer_load_format_xyzw v[2:5], v4, s[16:19], 0 format:[BUF_FMT_8_8_8_8_UNORM] offen
  0210: s_branch 5                                           ; -> L_0228
L_0214:
  0214: buffer_load_dwordx2 v[2:3], v4, s[16:19], 0 offen
  021c: buffer_load_dword v5, v4, s[16:19], 0 offen offset:12
  0224: s_nop 0
L_0228:
  0228: s_buffer_load_dwordx4 s[44:47], s[52:55], 0xcc
  0230: s_buffer_load_dword s7, s[16:19], 16
  0238: s_lshr_b32 s15, s23, 3
  023c: s_mov_b32 s14, 0x1fffffc
  0244: s_lshr_b32 s20, s23, 7
  0248: s_and_b32 s15, s15, 60
  024c: s_and_b32 s20, s20, s14
  0250: s_buffer_load_dwordx4 s[60:63], s[36:39], 32
  0258: s_waitcnt vmcnt(0)
  025c: v_mad_u32_u24 v4, s15, v6, s20
  0264: s_buffer_load_dwordx4 s[68:71], s[36:39], 48
  026c: s_buffer_load_dwordx4 s[64:67], s[36:39], null
  0274: s_lshl_b32 s6, s6, 3
  0278: buffer_load_dwordx2 v[13:14], v4, s[16:19], 0 offen
  0280: s_waitcnt lgkmcnt(0)
  0284: s_lshr_b32 s15, s7, 3
  0288: s_lshr_b32 s7, s7, 7
  028c: s_and_b32 s7, s7, s14
  0290: s_and_b32 s14, s15, 60
  0294: v_mad_u32_u24 v4, s14, v6, s7
  029c: v_fma_f32 v45, s65, v40, s69
  02a4: v_fma_f32 v12, s64, v40, s68
  02ac: buffer_load_dwordx2 v[8:9], v4, s[16:19], 0 offen
  02b4: v_mul_legacy_f32_e32 v4, v16, v16
  02b8: s_buffer_load_dword s6, s[0:3], s6
  02c0: s_buffer_load_dwordx16 s[16:31], s[24:27], null
  02c8: s_buffer_load_dwordx4 s[0:3], s[36:39], 16
  02d0: s_waitcnt lgkmcnt(0)
  02d4: s_buffer_load_dword s19, s[32:35], 84
  02dc: v_fmac_f32_e32 v4, v15, v15
  02e0: v_fmac_f32_e32 v4, v17, v17
  02e4: v_rsq_f32_e32 v18, v4
  02e8: v_fma_f32 v4, s66, v40, s70
  02f0: v_cmp_eq_f32_e64 s[14:15], s6, 0
  02f8: s_mov_b32 null, 0
  02fc: v_cmp_lg_f32_e64 s[6:7], s6, 0
  0304: v_fmac_f32_e32 v12, s0, v41
  0308: v_fmac_f32_e32 v45, s1, v41
  030c: v_mul_legacy_f32_e32 v26, v18, v15
  0310: v_mul_legacy_f32_e32 v37, v18, v16
  0314: v_fmac_f32_e32 v4, s2, v41
  0318: v_mul_legacy_f32_e32 v25, v18, v17
  031c: v_mul_legacy_f32_e64 v15, s16, s45
  0324: v_mul_legacy_f32_e32 v7, s66, v26
  0328: v_mul_legacy_f32_e32 v47, s65, v26
  032c: v_mul_legacy_f32_e32 v48, s64, v26
  0330: s_waitcnt lgkmcnt(0)
  0334: v_mul_legacy_f32_e64 v19, s44, s19
  033c: v_mul_legacy_f32_e64 v16, s17, s46
  0344: v_fmac_f32_e32 v7, s2, v37
  0348: v_fmac_f32_e32 v47, s1, v37
  034c: v_fmac_f32_e32 v48, s0, v37
  0350: v_fmac_f32_e32 v4, s62, v42
  0354: v_fmac_f32_e32 v45, s61, v42
  0358: v_fmac_f32_e32 v12, s60, v42
  035c: v_fmac_f32_e32 v7, s62, v25
  0360: v_fmac_f32_e32 v47, s61, v25
  0364: v_fmac_f32_e32 v48, s60, v25
  0368: s_and_b64 s[0:1], exec, s[14:15]
  036c: s_waitcnt vmcnt(1)
  0370: v_cmp_lt_f32_e32 vcc, 0, v13
  0374: v_mul_legacy_f32_e64 v17, v15, |v13|
  037c: v_and_b32_e32 v18, 0x7fffffff, v13
  0384: v_cndmask_b32_e64 v15, -1.0, 1.0, vcc
  038c: s_mov_b64 vcc, s[0:1]
  0390: s_cbranch_vccnz 32                                   ; -> L_0414
  0394: s_buffer_load_dwordx4 s[0:3], s[52:55], 0xdc
  039c: s_waitcnt lgkmcnt(0)
  03a0: v_add_f32_e32 v23, s1, v3
  03a4: v_add_f32_e32 v24, s0, v2
  03a8: v_trunc_f32_e32 v28, v23
  03ac: v_trunc_f32_e32 v29, v24
  03b0: v_sub_f32_e32 v20, v23, v28
  03b4: v_sub_f32_e32 v24, v24, v29
  03b8: v_mul_legacy_f32_e64 v23, s18, s3
  03c0: v_mul_legacy_f32_e64 v29, s18, s2
  03c8: v_sin_f32_e32 v20, v20
  03cc: v_sin_f32_e32 v24, v24
  03d0: v_mul_legacy_f32_e32 v23, v23, v20
  03d4: v_mul_legacy_f32_e32 v24, v29, v24
  03d8: v_mul_legacy_f32_e32 v28, 0.15915494, v23
  03dc: v_mul_legacy_f32_e32 v29, 0.15915494, v24
  03e0: v_trunc_f32_e32 v28, v28
  03e4: v_trunc_f32_e32 v29, v29
  03e8: v_fma_f32 v20, v23, 0.15915494, -v28
  03f0: v_fma_f32 v24, v24, 0.15915494, -v29
  03f8: v_sin_f32_e32 v20, v20
  03fc: v_sin_f32_e32 v21, v24
  0400: v_mul_legacy_f32_e32 v31, v20, v20
  0404: v_fmac_f32_e32 v45, v20, v14
  0408: v_fmac_f32_e32 v31, v21, v21
  040c: v_fmac_f32_e32 v12, v21, v14
  0410: v_fmac_f32_e32 v4, v31, v14
L_0414:
  0414: s_buffer_load_dwordx4 s[0:3], s[32:35], 0xa0
  041c: s_waitcnt lgkmcnt(0)
  0420: s_buffer_load_dword s3, s[32:35], 0x134
  0428: v_mul_legacy_f32_e32 v23, v12, v7
  042c: v_mul_legacy_f32_e32 v24, v4, v47
  0430: s_buffer_load_dwordx4 s[60:63], s[36:39], 96
  0438: s_buffer_load_dwordx4 s[72:75], s[36:39], 0x70
  0440: s_buffer_load_dwordx4 s[68:71], s[36:39], 64
  0448: v_fma_f32 v29, v4, v48, -v23
  0450: v_fma_f32 v30, v45, v7, -v24
  0458: v_mul_legacy_f32_e32 v6, v45, v48
  045c: s_buffer_load_dwordx4 s[64:67], s[36:39], 80
  0464: s_andn2_b64 vcc, exec, s[6:7]
  0468: v_mul_legacy_f32_e32 v28, v29, v29
  046c: v_fmac_f32_e32 v28, v30, v30
  0470: v_mul_legacy_f32_e32 v31, s1, v45
  0474: s_waitcnt lgkmcnt(0)
  0478: v_mul_legacy_f32_e64 v22, s44, s3
  0480: v_fma_f32 v31, v12, -s0, -v31
  0488: v_fma_f32 v11, s68, v40, s72
  0490: v_mul_legacy_f32_e32 v38, s70, v26
  0494: v_mul_legacy_f32_e32 v24, s69, v26
  0498: v_mul_legacy_f32_e32 v26, s68, v26
  049c: v_fmac_f32_e64 v31, -v4, s2
  04a4: v_fmac_f32_e32 v11, s64, v41
  04a8: v_fmac_f32_e32 v38, s66, v37
  04ac: v_fmac_f32_e32 v24, s65, v37
  04b0: v_fmac_f32_e32 v26, s64, v37
  04b4: v_max_f32_e32 v20, 0x3c23d70a, v31                   ; 0x3c23d70a=0.01f
  04bc: v_fma_f32 v31, v12, v47, -v6
  04c4: v_fmac_f32_e32 v38, s62, v25
  04c8: v_fmac_f32_e32 v24, s61, v25
  04cc: v_fmac_f32_e32 v26, s60, v25
  04d0: v_rcp_f32_e32 v20, v20
  04d4: v_fmac_f32_e32 v28, v31, v31
  04d8: v_fmac_f32_e32 v11, s60, v42
  04dc: v_rsq_f32_e32 v36, v28
  04e0: v_mul_legacy_f32_e32 v19, v19, v20
  04e4: v_fma_f32 v20, s69, v40, s73
  04ec: v_mul_legacy_f32_e32 v32, v17, v19
  04f0: v_max_f32_e32 v19, 0x322bcc77, v19                   ; 0x322bcc77=f16(-17.859,0.19275)
  04f8: v_fmac_f32_e32 v20, s65, v41
  04fc: v_mul_legacy_f32_e32 v34, v36, v30
  0500: v_mul_legacy_f32_e32 v6, v36, v29
  0504: v_mul_legacy_f32_e32 v30, v36, v31
  0508: v_rcp_f32_e32 v33, v19
  050c: v_max_f32_e64 v19, v32, v32 clamp
  0514: v_fmac_f32_e32 v20, s61, v42
  0518: v_fmac_f32_e32 v32, 0.5, v19
  051c: v_fma_f32 v19, s70, v40, s74
  0524: v_mul_legacy_f32_e32 v32, v32, v33
  0528: v_fmac_f32_e32 v19, s66, v41
  052c: v_mul_legacy_f32_e32 v31, v32, v15
  0530: v_fmac_f32_e32 v19, s62, v42
  0534: v_fmac_f32_e32 v4, v30, v31
  0538: v_fmac_f32_e32 v45, v6, v31
  053c: v_fmac_f32_e32 v12, v34, v31
  0540: s_cbranch_vccnz 32                                   ; -> L_05c4
  0544: s_buffer_load_dwordx4 s[52:55], s[52:55], 0x11c
  054c: s_waitcnt lgkmcnt(0)
  0550: v_add_f32_e32 v30, s53, v3
  0554: v_add_f32_e32 v2, s52, v2
  0558: v_trunc_f32_e32 v23, v30
  055c: v_trunc_f32_e32 v25, v2
  0560: v_sub_f32_e32 v3, v30, v23
  0564: v_sub_f32_e32 v2, v2, v25
  0568: v_mul_legacy_f32_e64 v30, s18, s55
  0570: v_mul_legacy_f32_e64 v25, s18, s54
  0578: v_sin_f32_e32 v3, v3
  057c: v_sin_f32_e32 v2, v2
  0580: v_mul_legacy_f32_e32 v30, v30, v3
  0584: v_mul_legacy_f32_e32 v2, v25, v2
  0588: v_mul_legacy_f32_e32 v23, 0.15915494, v30
  058c: v_mul_legacy_f32_e32 v25, 0.15915494, v2
  0590: v_trunc_f32_e32 v23, v23
  0594: v_trunc_f32_e32 v25, v25
  0598: v_fma_f32 v3, v30, 0.15915494, -v23
  05a0: v_fma_f32 v2, v2, 0.15915494, -v25
  05a8: v_sin_f32_e32 v3, v3
  05ac: v_sin_f32_e32 v32, v2
  05b0: v_mul_legacy_f32_e32 v25, v3, v3
  05b4: v_fmac_f32_e32 v20, v3, v14
  05b8: v_fmac_f32_e32 v25, v32, v32
  05bc: v_fmac_f32_e32 v11, v32, v14
  05c0: v_fmac_f32_e32 v19, v25, v14
L_05c4:
  05c4: v_mul_legacy_f32_e32 v3, v12, v7
  05c8: s_buffer_load_dword s6, s[48:51], 72
  05d0: v_mul_legacy_f32_e32 v14, v4, v47
  05d4: s_buffer_load_dword s3, s[56:59], null
  05dc: v_mul_legacy_f32_e64 v25, -s1, v20
  05e4: v_fma_f32 v2, v4, v48, -v3
  05ec: v_mul_legacy_f32_e32 v27, v45, v45
  05f0: v_fma_f32 v6, v45, v7, -v14
  05f8: v_mul_legacy_f32_e32 v14, v45, v48
  05fc: v_fmac_f32_e64 v25, -s0, v11
  0604: v_mul_legacy_f32_e32 v23, v2, v2
  0608: v_fmac_f32_e32 v27, v12, v12
  060c: v_mul_legacy_f32_e64 v29, -s1, v45
  0614: v_fma_f32 v14, v12, v47, -v14
  061c: v_fmac_f32_e64 v25, -s2, v19
  0624: v_fmac_f32_e32 v23, v6, v6
  0628: v_fmac_f32_e32 v27, v4, v4
  062c: v_fmac_f32_e64 v29, -s0, v12
  0634: v_mul_legacy_f32_e32 v32, v11, v38
  0638: v_max_f32_e32 v25, 0x3c23d70a, v25                   ; 0x3c23d70a=0.01f
  0640: v_fmac_f32_e32 v23, v14, v14
  0644: s_waitcnt lgkmcnt(0)
  0648: v_mul_legacy_f32_e64 v30, s6, s19
  0650: v_sqrt_f32_e32 v27, v27
  0654: v_mul_legacy_f32_e64 v31, 0x3f266666, s3             ; 0x3f266666=0.65f
  0660: v_fmac_f32_e64 v29, -s2, v4
  0668: v_fma_f32 v32, v19, v26, -v32
  0670: v_mul_legacy_f32_e32 v33, v19, v24
  0674: v_rsq_f32_e32 v23, v23
  0678: v_mul_legacy_f32_e32 v26, v20, v26
  067c: v_lshlrev_b32_e32 v35, 2, v0
  0680: v_subrev_f32_e64 v36, s22, s26
  0688: v_fma_f32 v28, v20, v38, -v33
  0690: v_rcp_f32_e32 v30, v30
  0694: v_fmac_f32_e64 v27, 0xbdcccccd, s3                   ; 0xbdcccccd=-0.1f
  06a0: v_mul_legacy_f32_e32 v33, v32, v32
  06a4: v_fma_f32 v24, v11, v24, -v26
  06ac: v_sub_nc_u32_e32 v1, v35, v1
  06b0: v_rcp_f32_e32 v25, v25
  06b4: v_mul_legacy_f32_e32 v21, v23, v6
  06b8: v_mul_legacy_f32_e32 v49, v23, v14
  06bc: v_mul_legacy_f32_e32 v2, v23, v2
  06c0: v_fmac_f32_e32 v33, v28, v28
  06c4: v_rcp_f32_e32 v34, v31
  06c8: v_mul_legacy_f32_e32 v3, v29, v30
  06cc: v_mul_legacy_f32_e32 v30, v21, v7
  06d0: v_mul_legacy_f32_e32 v29, v49, v47
  06d4: v_fmac_f32_e32 v33, v24, v24
  06d8: v_mul_legacy_f32_e32 v22, v22, v25
  06dc: v_rcp_f32_e32 v18, v18
  06e0: v_fma_f32 v25, v49, v48, -v30
  06e8: v_mul_legacy_f32_e32 v30, v2, v48
  06ec: v_fma_f32 v29, v2, v7, -v29
  06f4: v_mul_legacy_f32_e64 v23, v27, v34 clamp
  06fc: v_max_f32_e32 v27, v3, v17
  0700: v_mul_legacy_f32_e32 v34, v25, v25
  0704: v_mul_legacy_f32_e32 v52, v17, v22
  0708: v_max_f32_e32 v22, 0x322bcc77, v22                   ; 0x322bcc77=f16(-17.859,0.19275)
  0710: v_mul_legacy_f32_e32 v26, v23, v23
  0714: v_madak_f32 v23, -2.0, v23, 0x40400000               ; 0x40400000=3f
  071c: v_rcp_f32_e32 v27, v27
  0720: v_fma_f32 v3, v21, v47, -v30
  0728: v_fmac_f32_e32 v34, v29, v29
  072c: v_lshlrev_b32_e32 v6, 4, v0
  0730: v_fma_f32 v23, -v26, v23, 1.0
  0738: v_max_f32_e64 v26, v52, v52 clamp
  0740: v_rcp_f32_e32 v22, v22
  0744: v_fmac_f32_e32 v34, v3, v3
  0748: v_mul_legacy_f32_e32 v13, v13, v18
  074c: v_mul_legacy_f32_e32 v16, v16, v23
  0750: v_fmac_f32_e32 v52, 0.5, v26
  0754: v_rsq_f32_e32 v33, v33
  0758: v_mul_legacy_f32_e32 v17, v17, v27
  075c: v_lshlrev_b32_e32 v18, 2, v1
  0760: v_add_lshl_u32 v1, v1, v0, 2
  0768: v_subrev_f32_e64 v27, s20, s24
  0770: v_mul_legacy_f32_e32 v22, v52, v22
  0774: v_max_f32_e32 v16, v16, v17
  0778: v_rsq_f32_e32 v26, v34
  077c: v_subrev_f32_e64 v34, s21, s25
  0784: v_mul_legacy_f32_e32 v23, 0.5, v23
  0788: v_mul_legacy_f32_e32 v22, v22, v15
  078c: v_mul_legacy_f32_e32 v16, s47, v16
  0790: v_mul_legacy_f32_e32 v31, v33, v32
  0794: v_mul_legacy_f32_e32 v28, v33, v28
  0798: v_mul_legacy_f32_e32 v24, v33, v24
  079c: s_waitcnt vmcnt(0)
  07a0: v_mul_legacy_f32_e32 v8, v13, v8
  07a4: v_max_f32_e32 v16, v23, v16
  07a8: v_fma_f32 v33, v36, v5, s22
  07b0: v_fma_f32 v34, v34, v5, s21
  07b8: v_fmac_f32_e32 v19, v24, v22
  07bc: v_add_nc_u32_e32 v35, 0x2e00, v6
  07c4: v_add_nc_u32_e32 v51, 0x2600, v6
  07cc: v_fma_f32 v5, v27, v5, s20
  07d4: v_mov_b32_e32 v53, 1.0
  07d8: v_mov_b32_e32 v38, s29
  07dc: v_mov_b32_e32 v39, s30
  07e0: v_mul_legacy_f32_e32 v9, s28, v9
  07e4: v_add_nc_u32_e32 v40, 0x1608, v1
  07ec: v_add_nc_u32_e32 v41, 0xc00, v18
  07f4: v_add_nc_u32_e32 v37, 0x2200, v18
  07fc: v_add_nc_u32_e32 v42, 0x1000, v1
  0804: v_add_nc_u32_e32 v18, 0x800, v18
  080c: v_add_nc_u32_e32 v13, 0x1600, v1
  0814: v_add_nc_u32_e32 v44, 0x1c00, v1
  081c: v_mul_legacy_f32_e32 v15, v52, v15
  0820: v_fmac_f32_e32 v11, v28, v22
  0824: v_fmac_f32_e32 v20, v31, v22
  0828: v_mul_legacy_f32_e32 v22, v3, v26
  082c: v_mul_legacy_f32_e32 v23, v29, v26
  0830: v_mul_legacy_f32_e32 v24, v25, v26
  0834: ds_write2_b32 v44, v21, v2 offset1:1
  083c: ds_write2_b32 v13, v23, v24 offset1:1
  0844: ds_write2_b32 v51, v5, v34 offset1:1
  084c: ds_write2_b32 v35, v12, v45 offset1:1
  0854: ds_write2_b32 v18, v8, v9 offset1:1
  085c: ds_write2_b32 v37, v38, v39 offset1:1
  0864: ds_write_b32 v1, v7 offset:4104
  086c: ds_write2_b32 v42, v48, v47 offset1:1
  0874: ds_write2_b32 v41, v15, v52 offset1:1
  087c: ds_write2_b32 v6, v11, v20 offset1:1
  0884: ds_write2_b32 v6, v19, v53 offset0:2 offset1:3
  088c: ds_write2_b32 v35, v4, v17 offset0:2 offset1:3
  0894: ds_write2_b32 v51, v33, v16 offset0:2 offset1:3
  089c: ds_write2st64_b32 v40, v22, v49 offset1:6
L_08a4:
  08a4: s_mov_b64 exec, s[10:11]
  08a8: s_waitcnt lgkmcnt(0)
  08ac: s_barrier
  08b0: s_add_i32 s12, s12, 1
  08b4: s_or_b32 s0, s77, s76
  08b8: v_cmpx_gt_u32_e32 s12, v0
  08bc: s_cbranch_execz 0x1a6                                ; -> L_0f58
  08c0: v_add_nc_u32_e32 v1, s0, v0
  08c4: s_load_dwordx4 s[0:3], s[4:5], 0x640
  08cc: v_lshl_add_u32 v1, v1, 2, s8
  08d4: buffer_load_dword v1, v1, s[40:43], 0 offen
  08dc: v_nop
  08e0: s_buffer_load_dwordx4 s[40:43], s[36:39], null
  08e8: s_buffer_load_dwordx4 s[28:31], s[36:39], 16
  08f0: s_buffer_load_dwordx4 s[16:19], s[36:39], 32
  08f8: s_buffer_load_dwordx4 s[20:23], s[36:39], 48
  0900: s_waitcnt lgkmcnt(0)
  0904: s_buffer_load_dwordx2 s[6:7], s[0:3], 0x368
  090c: s_buffer_load_dwordx4 s[24:27], s[0:3], 0x3b0
  0914: s_buffer_load_dwordx4 s[0:3], s[32:35], 0xc0
  091c: s_waitcnt lgkmcnt(0)
  0920: v_sub_f32_e64 v27, s21, s25
  0928: v_sub_f32_e64 v25, s20, s24
  0930: v_sub_f32_e64 v29, s22, s26
  0938: s_waitcnt vmcnt(0)
  093c: v_lshrrev_b32_e32 v2, 3, v1
  0940: v_lshrrev_b32_e32 v3, 10, v1
  0944: v_and_b32_e32 v1, 0x7f, v1
  094c: v_and_b32_e32 v2, 0x7f0, v2
  0954: v_and_b32_e32 v3, 0x7f0, v3
  095c: v_lshl_add_u32 v1, v1, 4, 0x2e00
  0968: v_add_nc_u32_e32 v5, 0x2e00, v2
  0970: v_add_nc_u32_e32 v4, 0x2e00, v3
  0978: ds_read_b32 v7, v3 offset:11784
  0980: ds_read_b32 v8, v1 offset:8
  0988: ds_read_b32 v9, v2 offset:11784
  0990: ds_read2_b32 v[30:31], v1 offset1:1
  0998: ds_read2_b32 v[3:4], v4 offset1:1
  09a0: ds_read2_b32 v[5:6], v5 offset1:1
  09a8: s_waitcnt lgkmcnt(4)
  09ac: v_add_f32_e64 v20, v7, v8 div:2
  09b4: s_waitcnt lgkmcnt(3)
  09b8: v_add_f32_e64 v19, v7, v9 div:2
  09c0: v_add_f32_e64 v21, v9, v8 div:2
  09c8: s_waitcnt lgkmcnt(1)
  09cc: v_add_f32_e64 v11, v3, v30 div:2
  09d4: s_waitcnt lgkmcnt(0)
  09d8: v_add_f32_e64 v10, v3, v5 div:2
  09e0: v_add_f32_e64 v12, v5, v30 div:2
  09e8: v_add_f32_e64 v13, v6, v31 div:2
  09f0: v_add_f32_e64 v14, v4, v31 div:2
  09f8: v_mul_legacy_f32_e32 v17, s41, v11
  09fc: v_add_f32_e64 v15, v4, v6 div:2
  0a04: v_mul_legacy_f32_e32 v16, s41, v12
  0a08: v_mul_legacy_f32_e32 v18, s41, v10
  0a0c: v_mul_legacy_f32_e32 v22, s40, v10
  0a10: v_mul_legacy_f32_e32 v23, s40, v11
  0a14: v_mul_legacy_f32_e32 v24, s40, v12
  0a18: v_fmac_f32_e32 v17, s29, v14
  0a1c: v_fmac_f32_e32 v18, s29, v15
  0a20: v_fmac_f32_e32 v16, s29, v13
  0a24: v_fmac_f32_e32 v23, s28, v14
  0a28: v_fmac_f32_e32 v24, s28, v13
  0a2c: v_fmac_f32_e32 v22, s28, v15
  0a30: v_mul_legacy_f32_e32 v12, s42, v12
  0a34: v_mul_legacy_f32_e32 v11, s42, v11
  0a38: v_mul_legacy_f32_e32 v10, s42, v10
  0a3c: v_fmac_f32_e32 v16, s17, v21
  0a40: v_fmac_f32_e32 v17, s17, v20
  0a44: v_fmac_f32_e32 v18, s17, v19
  0a48: v_fmac_f32_e32 v11, s30, v14
  0a4c: v_fmac_f32_e32 v10, s30, v15
  0a50: v_fmac_f32_e32 v12, s30, v13
  0a54: v_add_f32_e32 v14, v27, v17
  0a58: v_add_f32_e32 v13, v27, v18
  0a5c: v_add_f32_e32 v15, v27, v16
  0a60: v_fmac_f32_e32 v23, s16, v20
  0a64: v_fmac_f32_e32 v22, s16, v19
  0a68: v_fmac_f32_e32 v24, s16, v21
  0a6c: v_sub_f32_e32 v1, v30, v3
  0a70: v_fmac_f32_e32 v11, s18, v20
  0a74: v_fmac_f32_e32 v10, s18, v19
  0a78: v_sub_f32_e32 v3, v3, v5
  0a7c: v_fmac_f32_e32 v12, s18, v21
  0a80: v_add_f32_e32 v19, v25, v22
  0a84: v_subrev_f32_e32 v15, s1, v15
  0a88: v_subrev_f32_e32 v14, s1, v14
  0a8c: v_subrev_f32_e32 v13, s1, v13
  0a90: v_sub_f32_e32 v17, v5, v30
  0a94: v_add_f32_e32 v5, v25, v24
  0a98: v_add_f32_e32 v18, v25, v23
  0a9c: v_sub_f32_e32 v20, v4, v6
  0aa0: v_mul_legacy_f32_e32 v3, v3, v3
  0aa4: v_sub_f32_e32 v23, v6, v31
  0aa8: v_mul_legacy_f32_e32 v6, v17, v17
  0aac: v_add_f32_e32 v12, v29, v12
  0ab0: v_subrev_f32_e32 v16, s0, v19
  0ab4: v_mul_legacy_f32_e32 v13, v13, v13
  0ab8: v_sub_f32_e32 v4, v31, v4
  0abc: v_mul_legacy_f32_e32 v1, v1, v1
  0ac0: v_add_f32_e32 v10, v29, v10
  0ac4: v_add_f32_e32 v11, v29, v11
  0ac8: v_subrev_f32_e32 v17, s0, v18
  0acc: v_mul_legacy_f32_e32 v14, v14, v14
  0ad0: v_subrev_f32_e32 v5, s0, v5
  0ad4: v_mul_legacy_f32_e32 v15, v15, v15
  0ad8: v_sub_f32_e32 v19, v9, v8
  0adc: v_fmac_f32_e32 v6, v23, v23
  0ae0: v_fmac_f32_e32 v1, v4, v4
  0ae4: v_sub_f32_e32 v8, v8, v7
  0ae8: v_sub_f32_e32 v22, v7, v9
  0aec: v_fmac_f32_e32 v3, v20, v20
  0af0: v_subrev_f32_e32 v2, s2, v12
  0af4: v_fmac_f32_e32 v15, v5, v5
  0af8: v_subrev_f32_e32 v4, s2, v11
  0afc: v_fmac_f32_e32 v14, v17, v17
  0b00: v_subrev_f32_e32 v7, s2, v10
  0b04: v_fmac_f32_e32 v13, v16, v16
  0b08: v_fmac_f32_e32 v3, v22, v22
  0b0c: v_fmac_f32_e32 v1, v8, v8
  0b10: v_fmac_f32_e32 v14, v4, v4
  0b14: v_fmac_f32_e32 v15, v2, v2
  0b18: v_fmac_f32_e32 v6, v19, v19
  0b1c: v_fmac_f32_e32 v13, v7, v7
  0b20: v_sqrt_f32_e32 v7, v1
  0b24: v_sqrt_f32_e32 v2, v6
  0b28: v_rsq_f32_e32 v4, v15
  0b2c: v_rsq_f32_e32 v5, v14
  0b30: v_sqrt_f32_e32 v3, v3
  0b34: v_mul_legacy_f32_e32 v2, v2, v4
  0b38: v_rsq_f32_e32 v6, v13
  0b3c: v_mul_legacy_f32_e32 v1, v7, v5
  0b40: v_mul_legacy_f32_e32 v2, 0x3d2aaaab, v2              ; 0x3d2aaaab=0.04166667f
  0b48: v_mul_legacy_f32_e32 v1, 0x3d2aaaab, v1              ; 0x3d2aaaab=0.04166667f
  0b50: v_mul_legacy_f32_e32 v2, s6, v2
  0b54: v_mul_legacy_f32_e32 v3, v3, v6
  0b58: v_mul_legacy_f32_e32 v1, s6, v1
  0b5c: v_mul_legacy_f32_e32 v3, 0x3d2aaaab, v3              ; 0x3d2aaaab=0.04166667f
  0b64: v_med3_f32 v4, v1, 1.0, s7
  0b6c: v_mul_legacy_f32_e32 v5, s6, v3
  0b70: v_med3_f32 v3, v2, 1.0, s7
  0b78: s_mov_b32 null, 0
  0b7c: v_cmp_lt_f32_e64 s[2:3], 0, v4
  0b84: v_med3_f32 v2, v5, 1.0, s7
  0b8c: v_cmp_lt_f32_e64 s[0:1], 0, v3
  0b94: v_max3_f32 v1, v2, v4, v3
  0b9c: v_cmp_lt_f32_e32 vcc, 0, v2
  0ba0: s_or_b64 s[10:11], s[2:3], s[0:1]
  0ba4: v_cmp_lt_f32_e64 s[6:7], 0, v1
  0bac: s_or_b64 s[10:11], vcc, s[10:11]
  0bb0: s_or_b64 s[6:7], s[6:7], s[10:11]
  0bb4: s_and_saveexec_b64 s[6:7], s[6:7]
  0bb8: s_cbranch_execz 0xe7                                 ; -> L_0f58
  0bbc: v_mov_b32_e32 v5, 0
  0bc0: v_mov_b32_e32 v11, 0x10000
  0bc8: s_and_b64 s[0:1], s[2:3], s[0:1]
  0bcc: s_and_b64 s[0:1], vcc, s[0:1]
  0bd0: v_mov_b32_e32 v6, v5
  0bd4: v_mov_b32_e32 v8, v5
  0bd8: v_mov_b32_e32 v7, v5
  0bdc: s_and_saveexec_b64 s[6:7], s[0:1]
  0be0: s_cbranch_execz 49                                   ; -> L_0ca8
  0be4: v_med3_f32 v4, v4, 1.0, 0x427c0000                   ; 0x427c0000=63f
  0bf0: v_med3_f32 v3, v3, 1.0, 0x427c0000                   ; 0x427c0000=63f
  0bfc: v_med3_f32 v2, v2, 1.0, 0x427c0000                   ; 0x427c0000=63f
  0c08: v_cmp_lt_f32_e64 s[0:1], 0x3f8020c5, v4              ; 0x3f8020c5=1.001f
  0c14: v_cmp_lt_f32_e32 vcc, 0x3f8020c5, v3                 ; 0x3f8020c5=1.001f
  0c1c: s_or_b64 s[0:1], s[0:1], vcc
  0c20: v_cmp_lt_f32_e32 vcc, 0x3f8020c5, v2                 ; 0x3f8020c5=1.001f
  0c28: s_or_b64 s[0:1], s[0:1], vcc
  0c2c: v_cmp_lt_f32_e32 vcc, 0x3f8020c5, v1                 ; 0x3f8020c5=1.001f
  0c34: s_or_b64 vcc, vcc, s[0:1]
  0c38: v_cndmask_b32_e32 v7, 1.0, v4, vcc
  0c3c: v_cndmask_b32_e32 v8, 1.0, v3, vcc
  0c40: v_cndmask_b32_e32 v6, 1.0, v2, vcc
  0c44: v_cndmask_b32_e32 v1, 1.0, v1, vcc
  0c48: v_cndmask_b32_e64 v2, 1.0, 0x3f8020c5, vcc           ; 0x3f8020c5=1.001f
  0c54: v_cmp_eq_f32_e64 s[0:1], 1.0, v7
  0c5c: v_cmp_eq_f32_e64 s[2:3], 1.0, v8
  0c64: v_med3_f32 v5, v1, v2, 0x427c0000                    ; 0x427c0000=63f
  0c70: v_cndmask_b32_e64 v1, 0, 1, vcc
  0c78: s_and_b64 s[2:3], s[0:1], s[2:3]
  0c7c: v_cmp_eq_f32_e64 s[0:1], 1.0, v6
  0c84: v_or_b32_e32 v2, 2, v1
  0c88: s_and_b64 s[2:3], s[0:1], s[2:3]
  0c8c: v_cmp_eq_f32_e64 s[0:1], 1.0, v5
  0c94: s_and_b64 vcc, s[0:1], s[2:3]
  0c98: v_cndmask_b32_e32 v1, v1, v2, vcc
  0c9c: v_lshl_or_b32 v11, v1, 18, 0x10000
L_0ca8:
  0ca8: s_mov_b64 exec, s[6:7]
  0cac: v_ceil_f32_e32 v1, v8
  0cb0: v_ceil_f32_e32 v2, v7
  0cb4: v_ceil_f32_e32 v3, v6
  0cb8: v_ceil_f32_e32 v4, v5
  0cbc: s_load_dwordx4 s[0:3], s[4:5], 0x1a0
  0cc4: v_cvt_u32_f32_e32 v1, v1
  0cc8: v_cvt_u32_f32_e32 v2, v2
  0ccc: v_cvt_u32_f32_e32 v3, v3
  0cd0: v_cvt_u32_f32_e32 v4, v4
  0cd4: s_load_dwordx4 s[16:19], s[4:5], 0x1760
  0cdc: v_lshlrev_b32_e32 v1, 8, v1
  0ce0: v_lshlrev_b32_e32 v2, 12, v2
  0ce4: s_and_b32 s26, s9, 0xff
  0cec: s_bfe_u32 s12, s9, 0x6000e
  0cf4: v_mov_b32_e32 v9, 0
  0cf8: v_mov_b32_e32 v8, s12
  0cfc: v_or3_b32 v1, v2, v11, v1
  0d04: v_lshlrev_b32_e32 v2, 4, v3
  0d08: s_bfe_u32 s6, s9, 0x50008
  0d10: s_lshl_b32 s8, 1, s6
  0d14: s_mov_b64 s[6:7], exec
  0d18: v_or3_b32 v2, v1, v2, v4
  0d20: v_lshlrev_b32_e32 v1, 2, v2
  0d24: v_lshrrev_b32_e32 v2, 18, v2
  0d28: v_and_b32_e32 v1, 0x7fffc, v1
  0d30: s_waitcnt lgkmcnt(0)
  0d34: buffer_load_dword v4, v1, s[0:3], 0 offen
  0d3c: s_waitcnt vmcnt(0)
  0d40: v_bfe_u32 v1, v4, 23, 5
  0d48: v_bfe_u32 v10, v4, 28, 2
  0d50: v_lshrrev_b32_e32 v5, 30, v4
  0d54: v_and_b32_e32 v3, 0x7fffff, v4
  0d5c: v_mov_b32_e32 v7, v1
  0d60: v_mad_u32_u24 v6, s26, 6, v10
  0d68: buffer_atomic_add v7, v6, s[16:19], 0 idxen glc
  0d70: v_mul_u32_u24_e64 v6, s26, 6
  0d78: v_cmpx_ne_u32_e32 0, v10
  0d7c: s_cbranch_execz 16                                   ; -> L_0dc0
  0d80: s_bfe_u32 s11, s9, 0x5000e
  0d88: s_bfe_u32 s10, s9, 0x60014
  0d90: s_lshl_b32 s14, s8, s11
  0d94: v_mov_b32_e32 v8, s10
  0d98: v_mov_b32_e32 v9, s14
  0d9c: s_mov_b64 s[10:11], exec
  0da0: v_cmpx_lt_u32_e32 1, v10
  0da4: s_lshr_b32 s15, s9, 20
  0da8: s_and_b32 s15, s15, 31
  0dac: s_lshl_b32 s20, s8, s15
  0db0: s_lshr_b32 s15, s9, 26
  0db4: s_add_i32 s14, s14, s20
  0db8: v_mov_b32_e32 v8, s15
  0dbc: v_mov_b32_e32 v9, s14
L_0dc0:
  0dc0: s_mov_b64 exec, s[6:7]
  0dc4: s_load_dwordx4 s[4:7], s[4:5], 0x1740
  0dcc: s_add_i32 s26, s26, 1
  0dd0: s_mov_b64 s[10:11], exec
  0dd4: v_lshl_add_u32 v8, s26, v8, v9
  0ddc: s_waitcnt vmcnt(0)
  0de0: v_cmpx_gt_u32_e32 v8, v7
  0de4: s_cbranch_execz 38                                   ; -> L_0e80
  0de8: v_sub_nc_u32_e32 v8, v8, v7
  0dec: s_mov_b64 s[14:15], exec
  0df0: v_min_u32_e32 v8, v1, v8
  0df4: v_cmpx_ne_u32_e32 0, v8
  0df8: s_cbranch_execz 33                                   ; -> L_0e80
  0dfc: v_lshl_or_b32 v9, s13, 7, v0
  0e04: s_mov_b64 s[20:21], exec
  0e08: s_mov_b64 s[22:23], exec
  0e0c: s_mov_b32 s27, 0
  0e10: v_lshlrev_b32_e32 v9, 20, v9
  0e14: v_lshl_or_b32 v9, v2, 18, v9
  0e1c: s_branch 2                                           ; -> L_0e28
L_0e20:
  0e20: s_and_b64 exec, s[24:25], s[22:23]
  0e24: s_nop 0
L_0e28:
  0e28: v_lshl_add_u32 v10, s27, 2, v3
  0e30: v_add_nc_u32_e32 v14, s27, v7
  0e34: s_add_i32 s27, s27, 1
  0e38: s_mov_b64 s[24:25], exec
  0e3c: buffer_load_dword v10, v10, s[0:3], 0 offen
  0e44: s_waitcnt vmcnt(0)
  0e48: v_add_nc_u32_e32 v10, 0xfff80000, v10
  0e50: v_lshrrev_b32_e32 v10, 2, v10
  0e54: v_or_b32_e32 v10, v9, v10
  0e58: v_mov_b32_e32 v11, v10
  0e5c: v_mov_b32_e32 v12, v10
  0e60: v_mov_b32_e32 v13, v10
  0e64: s_waitcnt lgkmcnt(0)
  0e68: buffer_store_format_xyzw v[10:13], v14, s[4:7], 0 idxen
  0e70: v_cmpx_eq_u32_e32 s27, v8
  0e74: s_nop 0
  0e78: s_andn2_b64 s[22:23], s[22:23], exec
  0e7c: s_cbranch_scc1 -24                                   ; -> L_0e20
L_0e80:
  0e80: s_mov_b64 exec, s[10:11]
  0e84: v_cmpx_ne_u32_e32 3, v5
  0e88: s_cbranch_execz 51                                   ; -> L_0f58
  0e8c: v_add_nc_u32_e32 v7, v5, v6
  0e90: v_mov_b32_e32 v6, 1
  0e94: v_mov_b32_e32 v8, 0
  0e98: s_mov_b64 s[10:11], exec
  0e9c: buffer_atomic_add v6, v7, s[16:19], 0 idxen glc
  0ea4: v_mov_b32_e32 v7, s12
  0ea8: v_cmpx_ne_u32_e32 0, v5
  0eac: s_cbranch_execz 16                                   ; -> L_0ef0
  0eb0: s_bfe_u32 s12, s9, 0x5000e
  0eb8: s_bfe_u32 s14, s9, 0x60014
  0ec0: s_lshl_b32 s12, s8, s12
  0ec4: v_mov_b32_e32 v7, s14
  0ec8: v_mov_b32_e32 v8, s12
  0ecc: s_mov_b64 s[14:15], exec
  0ed0: v_cmpx_gt_i32_e32 0, v4
  0ed4: s_lshr_b32 s16, s9, 20
  0ed8: s_lshr_b32 s9, s9, 26
  0edc: s_and_b32 s16, s16, 31
  0ee0: v_mov_b32_e32 v7, s9
  0ee4: s_lshl_b32 s8, s8, s16
  0ee8: s_add_i32 s8, s12, s8
  0eec: v_mov_b32_e32 v8, s8
L_0ef0:
  0ef0: s_mov_b64 exec, s[10:11]
  0ef4: v_lshl_add_u32 v4, s26, v7, v8
  0efc: s_waitcnt vmcnt(0)
  0f00: v_cmpx_lt_u32_e32 v6, v4
  0f04: s_cbranch_execz 20                                   ; -> L_0f58
  0f08: v_lshl_add_u32 v1, v1, 2, v3
  0f10: v_lshl_or_b32 v0, s13, 7, v0
  0f18: v_lshlrev_b32_e32 v2, 18, v2
  0f1c: buffer_load_dword v1, v1, s[0:3], 0 offen
  0f24: v_lshlrev_b32_e32 v0, 20, v0
  0f28: s_waitcnt vmcnt(0)
  0f2c: v_add_nc_u32_e32 v1, 0xfff80000, v1
  0f34: v_lshrrev_b32_e32 v1, 2, v1
  0f38: v_or3_b32 v0, v2, v0, v1
  0f40: v_mov_b32_e32 v1, v0
  0f44: v_mov_b32_e32 v2, v0
  0f48: v_mov_b32_e32 v3, v0
  0f4c: s_waitcnt lgkmcnt(0)
  0f50: buffer_store_format_xyzw v[0:3], v6, s[4:7], 0 idxen
L_0f58:
  0f58: s_endpgm
