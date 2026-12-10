; ============================================================================
; SHADER: smh_draw_64:CS_VisHair_969c6f85_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xd8c (3108B, header) | INSNS: 580 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (9 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 73 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 72 stride=176 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e8 (232) reg= 74 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 10 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 15 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  0 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=137 tbl_off=0x038
;   slot= 0 type=table          sgpr=s4..s4 base_reg=132 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=133 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=134 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=135 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=136 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x008
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s10..s10 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s40, s5
  0018: s_mov_b32 s5, 0
  001c: s_mul_i32 s42, s9, 0x150
  0024: s_load_dwordx4 s[32:35], s[4:5], 0x2a0
  002c: s_add_i32 s7, s42, 84
  0034: s_mov_b32 s2, s9
  0038: v_lshl_add_u32 v0, s11, 6, v0
  0040: s_waitcnt lgkmcnt(0)
  0044: s_buffer_load_dword s0, s[32:35], s7
  004c: s_waitcnt lgkmcnt(0)
  0050: s_bfe_u32 s8, s0, 0x80010
  0058: s_lshr_b32 s3, s0, 24
  005c: s_cmp_eq_u32 s6, 0
  0060: v_mov_b32_e32 v1, s8
  0064: s_cselect_b64 s[0:1], exec, 0
  0068: s_add_i32 s9, s42, 0x104
  0070: s_add_i32 s10, s42, 0x10c
  0078: s_buffer_load_dword s9, s[32:35], s9
  0080: s_buffer_load_dword s10, s[32:35], s10
  0088: v_cndmask_b32_e64 v1, s3, v1, s[0:1]
  0090: v_readfirstlane_b32 s3, v1
  0094: s_add_i32 s3, s3, -1
  0098: s_waitcnt lgkmcnt(0)
  009c: s_add_i32 s8, s10, s9
  00a0: s_mul_i32 s8, s8, s3
  00a4: v_cmpx_gt_u32_e32 s8, v0
  00a8: s_cbranch_execz 0x2dd                                ; -> L_0c20
  00ac: v_cvt_f32_u32_e32 v1, s3
  00b0: s_sub_i32 s9, 0, s3
  00b4: v_rcp_f32_e32 v1, v1
  00b8: v_mul_legacy_f32_e32 v1, 0x4f7ffffe, v1
  00c0: v_cvt_u32_f32_e32 v1, v1
  00c4: v_readfirstlane_b32 s8, v1
  00c8: s_mul_i32 s9, s9, s8
  00cc: s_mul_hi_u32 s9, s8, s9
  00d0: s_add_i32 s8, s8, s9
  00d4: v_mul_hi_u32 v1, v0, s8
  00dc: v_mul_lo_u32 v2, v1, s3
  00e4: v_add_nc_u32_e32 v3, 1, v1
  00e8: v_sub_nc_u32_e32 v0, v0, v2
  00ec: v_cmp_le_u32_e32 vcc, s3, v0
  00f0: v_subrev_nc_u32_e32 v2, s3, v0
  00f4: v_cndmask_b32_e32 v1, v1, v3, vcc
  00f8: v_cndmask_b32_e32 v0, v0, v2, vcc
  00fc: v_add_nc_u32_e32 v2, 1, v1
  0100: v_cmp_le_u32_e32 vcc, s3, v0
  0104: v_cndmask_b32_e32 v2, v1, v2, vcc
  0108: v_subrev_nc_u32_e32 v1, s3, v0
  010c: v_mul_lo_u32 v4, v2, s3
  0114: v_cndmask_b32_e32 v3, v0, v1, vcc
  0118: s_mov_b32 s3, 0
  011c: s_lshl_b64 s[2:3], s[2:3], 23
  0120: v_mov_b32_e32 v1, s3
  0124: v_add_nc_u32_e32 v0, v4, v3
  0128: v_lshlrev_b32_e32 v4, 4, v2
  012c: v_cmp_gt_u32_e32 vcc, 0x800000, v0
  0134: v_cndmask_b32_e32 v0, 0, v0, vcc
  0138: s_and_b64 vcc, exec, s[0:1]
  013c: v_or_b32_e32 v0, s2, v0
  0140: v_lshlrev_b64 v[0:1], 3, v[0:1]
  0148: v_or_b32_e32 v0, s6, v0
  014c: v_lshlrev_b64 v[0:1], 1, v[0:1]
  0154: s_cbranch_vccnz 19                                   ; -> L_01a4
  0158: s_buffer_load_dword s1, s[32:35], s7
  0160: s_add_i32 s14, s42, 0x80
  0168: s_add_i32 s6, s6, -1
  016c: s_buffer_load_dword s0, s[32:35], s14
  0174: s_add_i32 s14, s42, 0x7c
  017c: s_buffer_load_dword s2, s[32:35], s14
  0184: s_waitcnt lgkmcnt(0)
  0188: s_lshr_b32 s7, s1, 24
  018c: v_mul_lo_u32 v4, v4, s7
  0194: s_mul_i32 s0, s0, s6
  0198: s_add_i32 s2, s2, s0
  019c: v_add_nc_u32_e32 v6, s2, v4
  01a0: s_branch 13                                          ; -> L_01d8
L_01a4:
  01a4: s_buffer_load_dword s0, s[32:35], s7
  01ac: s_add_i32 s14, s42, 0x6c
  01b4: s_buffer_load_dword s1, s[32:35], s14
  01bc: s_waitcnt lgkmcnt(0)
  01c0: s_bfe_u32 s7, s0, 0x80010
  01c8: v_mul_lo_u32 v4, v4, s7
  01d0: v_add_nc_u32_e32 v6, s1, v4
  01d4: s_nop 0
L_01d8:
  01d8: s_load_dwordx4 s[0:3], s[4:5], 0x1e0
  01e0: v_mov_b32_e32 v5, 0
  01e4: s_add_i32 s6, s7, -1
  01e8: s_mov_b32 s41, 0
  01ec: s_cmp_eq_u32 s6, 0
  01f0: s_cbranch_scc1 7                                     ; -> L_0210
  01f4: v_lshl_add_u32 v4, s6, 4, v6
  01fc: s_waitcnt lgkmcnt(0)
  0200: buffer_load_dword v4, v4, s[0:3], 0 offen offset:12
  0208: s_waitcnt vmcnt(0)
  020c: v_cvt_f32_f16_e32 v5, v4
L_0210:
  0210: v_cmpx_lt_f32_e32 0x38d1b717, v5                     ; 0x38d1b717=0.0001f
  0218: s_cbranch_execz 0x281                                ; -> L_0c20
  021c: v_add_nc_u32_e32 v4, 1, v3
  0220: v_lshl_add_u32 v7, v3, 4, v6
  0228: s_add_i32 s6, s42, 88
  0230: s_add_i32 s12, s42, 0x68
  0238: s_buffer_load_dword s6, s[32:35], s6
  0240: v_lshl_add_u32 v10, v4, 4, v6
  0248: s_waitcnt lgkmcnt(0)
  024c: buffer_load_dwordx4 v[6:9], v7, s[0:3], 0 offen
  0254: s_load_dwordx4 s[8:11], s[4:5], 0x240
  025c: s_buffer_load_dword s13, s[32:35], s12
  0264: s_add_i32 s7, s42, 0x64
  026c: buffer_load_dwordx4 v[10:13], v10, s[0:3], 0 offen
  0274: v_nop
  0278: s_buffer_load_dword s0, s[32:35], s7
  0280: s_load_dwordx4 s[36:39], s[40:41], 64
  0288: s_add_i32 s14, s42, 96
  0290: s_movk_i32 s43, 80
  0294: s_buffer_load_dword s12, s[32:35], s14
  029c: s_mul_i32 s1, s6, 0xb0
  02a4: s_add_i32 s3, s1, 0x90
  02ac: s_add_i32 s2, s1, 48
  02b0: s_waitcnt lgkmcnt(0)
  02b4: s_buffer_load_dwordx2 s[6:7], s[8:11], s3
  02bc: s_buffer_load_dwordx8 s[24:31], s[8:11], s2
  02c4: s_lshr_b32 s2, s13, 16
  02c8: s_add_i32 s1, s1, s43
  02cc: v_cvt_f32_f16_e32 v15, s2
  02d0: s_lshr_b32 s2, s0, 16
  02d4: v_cvt_f32_f16_e32 v16, s0
  02d8: v_cvt_f32_f16_e32 v17, s2
  02dc: s_buffer_load_dwordx4 s[0:3], s[8:11], s1
  02e4: v_cvt_f32_f16_e32 v14, s13
  02e8: s_lshr_b32 s8, s12, 16
  02ec: v_cvt_f32_f16_e32 v18, s12
  02f0: v_cvt_f32_f16_e32 v19, s8
  02f4: s_buffer_load_dwordx16 s[8:23], s[36:39], 0x160
  02fc: s_waitcnt lgkmcnt(0)
  0300: v_cvt_f32_f16_e32 v20, s6
  0304: s_lshr_b32 s6, s6, 16
  0308: v_cvt_f32_f16_e32 v21, s7
  030c: v_cvt_f32_f16_e32 v22, s6
  0310: v_add_f32_e32 v20, s27, v20
  0314: v_add_f32_e32 v22, s31, v22
  0318: v_add_f32_e32 v21, s3, v21
  031c: s_waitcnt vmcnt(1)
  0320: v_cvt_f32_u32_sdwa v8, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0328: v_cvt_f32_u32_sdwa v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0330: v_cvt_f32_u32_sdwa v6, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0338: s_waitcnt vmcnt(0)
  033c: v_cvt_f32_u32_sdwa v12, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0344: v_mul_legacy_f32_e32 v8, 0x37800080, v8              ; 0x37800080=1.525902e-05f
  034c: v_cvt_f32_u32_sdwa v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0354: v_cvt_f32_u32_sdwa v10, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  035c: v_mul_legacy_f32_e32 v7, 0x37800080, v7              ; 0x37800080=1.525902e-05f
  0364: v_mul_legacy_f32_e32 v12, 0x37800080, v12            ; 0x37800080=1.525902e-05f
  036c: v_fma_f32 v8, v8, v15, v14
  0374: v_mul_legacy_f32_e32 v11, 0x37800080, v11            ; 0x37800080=1.525902e-05f
  037c: v_mul_legacy_f32_e32 v6, 0x37800080, v6              ; 0x37800080=1.525902e-05f
  0384: v_fma_f32 v7, v7, v17, v16
  038c: v_fma_f32 v12, v12, v15, v14
  0394: v_mul_legacy_f32_e32 v23, s26, v8
  0398: v_fma_f32 v11, v11, v17, v16
  03a0: v_mul_legacy_f32_e32 v10, 0x37800080, v10            ; 0x37800080=1.525902e-05f
  03a8: v_mul_legacy_f32_e32 v24, s30, v8
  03ac: v_mul_legacy_f32_e32 v14, s26, v12
  03b0: v_mul_legacy_f32_e32 v16, s30, v12
  03b4: v_mul_legacy_f32_e32 v8, s2, v8
  03b8: v_mul_legacy_f32_e32 v12, s2, v12
  03bc: v_fma_f32 v6, v6, v19, v18
  03c4: v_fmac_f32_e32 v23, s25, v7
  03c8: v_fma_f32 v19, v10, v19, v18
  03d0: v_fmac_f32_e32 v14, s25, v11
  03d4: v_fmac_f32_e32 v24, s29, v7
  03d8: v_fmac_f32_e32 v8, s1, v7
  03dc: v_fmac_f32_e32 v16, s29, v11
  03e0: v_fmac_f32_e32 v12, s1, v11
  03e4: v_fmac_f32_e32 v23, s24, v6
  03e8: v_fmac_f32_e32 v14, s24, v19
  03ec: v_fmac_f32_e32 v24, s28, v6
  03f0: v_fmac_f32_e32 v8, s0, v6
  03f4: v_fmac_f32_e32 v16, s28, v19
  03f8: v_add_f32_e32 v6, v20, v23
  03fc: v_fmac_f32_e32 v12, s0, v19
  0400: v_add_f32_e32 v19, v20, v14
  0404: v_add_f32_e32 v17, v22, v24
  0408: v_add_f32_e32 v20, v22, v16
  040c: v_mul_legacy_f32_e32 v7, s8, v6
  0410: v_mul_legacy_f32_e32 v11, s11, v6
  0414: v_mul_legacy_f32_e32 v14, s8, v19
  0418: v_mul_legacy_f32_e32 v15, s11, v19
  041c: v_add_f32_e32 v18, v21, v8
  0420: v_fmac_f32_e32 v7, s12, v17
  0424: v_fmac_f32_e32 v11, s15, v17
  0428: v_add_f32_e32 v21, v21, v12
  042c: v_fmac_f32_e32 v14, s12, v20
  0430: v_fmac_f32_e32 v15, s15, v20
  0434: v_fmac_f32_e32 v7, s16, v18
  0438: v_fmac_f32_e32 v11, s19, v18
  043c: v_mul_legacy_f32_e32 v8, s9, v6
  0440: v_fmac_f32_e32 v14, s16, v21
  0444: v_fmac_f32_e32 v15, s19, v21
  0448: v_mul_legacy_f32_e32 v22, s10, v6
  044c: v_add_f32_e32 v6, s20, v7
  0450: v_add_f32_e32 v10, s23, v11
  0454: v_add_f32_e32 v23, s20, v14
  0458: v_add_f32_e32 v24, s23, v15
  045c: v_mul_legacy_f32_e32 v16, s9, v19
  0460: v_fmac_f32_e32 v8, s13, v17
  0464: v_sub_f32_e32 v25, v10, v6
  0468: v_mul_legacy_f32_e32 v19, s10, v19
  046c: v_sub_f32_e32 v26, v24, v23
  0470: v_fmac_f32_e32 v16, s13, v20
  0474: v_fmac_f32_e32 v22, s14, v17
  0478: v_fmac_f32_e32 v8, s17, v18
  047c: v_fmac_f32_e32 v19, s14, v20
  0480: v_sub_f32_e32 v12, v26, v25
  0484: v_sub_f32_e32 v17, v25, v26
  0488: v_fmac_f32_e32 v16, s17, v21
  048c: v_fmac_f32_e32 v22, s18, v18
  0490: v_fmac_f32_e32 v19, s18, v21
  0494: v_rcp_f32_e32 v20, v12
  0498: v_add_f32_e32 v12, s21, v8
  049c: v_add_f32_e32 v18, s21, v16
  04a0: v_cmp_gt_f32_e64 s[6:7], 0, v25
  04a8: v_cmp_gt_f32_e64 s[2:3], 0, v26
  04b0: v_rcp_f32_e32 v17, v17
  04b4: v_add_f32_e32 v21, v10, v12
  04b8: v_add_f32_e32 v23, v24, v23
  04bc: v_mul_legacy_f32_e64 v20, -v25, v20 clamp
  04c4: v_add_f32_e32 v25, v24, v18
  04c8: v_cmp_gt_f32_e32 vcc, 0, v21
  04cc: v_sub_f32_e32 v18, v24, v18
  04d0: v_mul_legacy_f32_e64 v17, -v26, v17 clamp
  04d8: v_sub_f32_e32 v26, v25, v21
  04dc: v_cmp_gt_f32_e64 s[0:1], 0, v25
  04e4: v_cndmask_b32_e64 v20, 0, v20, s[6:7]
  04ec: v_cmp_gt_f32_e64 s[6:7], 0, v23
  04f4: v_cndmask_b32_e64 v17, 0, v17, s[2:3]
  04fc: v_rcp_f32_e32 v26, v26
  0500: v_cmp_gt_f32_e64 s[2:3], 0, v18
  0508: v_mul_legacy_f32_e64 v26, -v21, v26 clamp
  0510: v_sub_f32_e32 v21, v21, v25
  0514: v_rcp_f32_e32 v21, v21
  0518: v_mul_legacy_f32_e64 v21, -v25, v21 clamp
  0520: v_add_f32_e32 v25, v10, v6
  0524: v_cndmask_b32_e64 v21, 0, v21, s[0:1]
  052c: v_sub_f32_e32 v27, v23, v25
  0530: v_cmp_gt_f32_e64 s[8:9], 0, v25
  0538: v_rcp_f32_e32 v27, v27
  053c: v_mul_legacy_f32_e64 v27, -v25, v27 clamp
  0544: v_sub_f32_e32 v25, v25, v23
  0548: v_cndmask_b32_e64 v27, 0, v27, s[8:9]
  0550: v_rcp_f32_e32 v25, v25
  0554: v_max_f32_e32 v20, v27, v20
  0558: v_mul_legacy_f32_e64 v25, -v23, v25 clamp
  0560: v_cndmask_b32_e64 v23, 0, v25, s[6:7]
  0568: v_max_f32_e32 v23, v23, v17
  056c: v_sub_f32_e32 v17, v10, v12
  0570: v_sub_f32_e32 v25, v17, v18
  0574: v_cmp_gt_f32_e64 s[6:7], 0, v17
  057c: v_rcp_f32_e32 v25, v25
  0580: v_mul_legacy_f32_e64 v25, -v18, v25 clamp
  0588: v_sub_f32_e32 v18, v18, v17
  058c: v_cndmask_b32_e64 v25, 0, v25, s[2:3]
  0594: v_rcp_f32_e32 v18, v18
  0598: v_max3_f32 v21, v23, v25, v21
  05a0: v_mul_legacy_f32_e64 v18, -v17, v18 clamp
  05a8: v_cndmask_b32_e64 v17, 0, v18, s[6:7]
  05b0: v_cndmask_b32_e32 v18, 0, v26, vcc
  05b4: v_add_f32_e32 v26, s22, v19
  05b8: v_max3_f32 v18, v20, v17, v18
  05c0: v_add_f32_e32 v17, s22, v22
  05c4: v_sub_f32_e32 v24, v24, v26
  05c8: v_sub_f32_e32 v20, v19, v22
  05cc: v_sub_f32_e32 v19, v22, v19
  05d0: v_cmp_gt_f32_e64 s[0:1], 0, v26
  05d8: v_sub_f32_e32 v23, v10, v17
  05dc: v_cmp_gt_f32_e32 vcc, 0, v24
  05e0: v_rcp_f32_e32 v25, v20
  05e4: v_sub_f32_e32 v22, v23, v24
  05e8: v_rcp_f32_e32 v19, v19
  05ec: v_rcp_f32_e32 v22, v22
  05f0: v_mul_legacy_f32_e64 v25, -v17, v25 clamp
  05f8: v_mul_legacy_f32_e64 v19, -v26, v19 clamp
  0600: v_mul_legacy_f32_e64 v22, -v24, v22 clamp
  0608: v_sub_f32_e32 v24, v24, v23
  060c: v_cndmask_b32_e64 v19, 0, v19, s[0:1]
  0614: v_cndmask_b32_e32 v22, 0, v22, vcc
  0618: v_rcp_f32_e32 v24, v24
  061c: v_cmp_gt_f32_e32 vcc, 0, v17
  0620: v_max3_f32 v19, v21, v19, v22
  0628: v_cndmask_b32_e32 v25, 0, v25, vcc
  062c: v_cmp_gt_f32_e32 vcc, 0, v23
  0630: v_sub_f32_e32 v19, 1.0, v19
  0634: v_mul_legacy_f32_e64 v24, -v23, v24 clamp
  063c: v_cndmask_b32_e32 v23, 0, v24, vcc
  0640: v_max3_f32 v18, v18, v25, v23
  0648: v_cmpx_lt_f32_e32 v18, v19
  064c: s_cbranch_execz 0x174                                ; -> L_0c20
  0650: s_add_i32 s14, s42, 92
  0658: v_max_f32_e32 v5, 0x38d1b717, v5                     ; 0x38d1b717=0.0001f
  0660: s_buffer_load_dword s2, s[32:35], s14
  0668: s_add_i32 s14, s42, s43
  066c: v_cvt_f32_f16_e32 v9, v9
  0670: s_buffer_load_dword s0, s[32:35], s14
  0678: v_cmp_ne_u32_e32 vcc, 0, v3
  067c: v_rcp_f32_e32 v5, v5
  0680: v_cvt_f32_f16_e32 v13, v13
  0684: v_sub_f32_e32 v11, v15, v11
  0688: v_sub_f32_e32 v8, v16, v8
  068c: v_cndmask_b32_e32 v3, 0, v9, vcc
  0690: v_cmp_ne_u32_e32 vcc, 0, v4
  0694: v_sub_f32_e32 v7, v14, v7
  0698: v_fma_f32 v15, v18, v11, v10
  06a0: v_fmac_f32_e32 v10, v19, v11
  06a4: v_fma_f32 v14, v18, v20, v17
  06ac: v_cndmask_b32_e32 v4, 0, v13, vcc
  06b0: v_fma_f32 v11, v18, v7, v6
  06b8: v_fmac_f32_e32 v6, v19, v7
  06bc: v_fmac_f32_e32 v17, v19, v20
  06c0: s_waitcnt lgkmcnt(0)
  06c4: s_lshr_b32 s1, s2, 16
  06c8: v_cvt_f32_f16_e32 v23, s1
  06cc: s_and_b32 s0, 1, s0
  06d0: s_cmp_eq_u32 s0, 1
  06d4: s_cselect_b64 s[0:1], exec, 0
  06d8: s_add_i32 s14, s42, 0x84
  06e0: v_cndmask_b32_e64 v5, v23, v5, s[0:1]
  06e8: s_buffer_load_dword s3, s[32:35], s14
  06f0: s_load_dwordx8 s[8:15], s[4:5], 0x3a0
  06f8: v_mul_legacy_f32_e64 v4, v5, v4 clamp
  0700: v_mul_legacy_f32_e64 v3, v5, v3 clamp
  0708: v_mul_legacy_f32_e32 v9, 0x41700000, v4              ; 0x41700000=15f
  0710: v_mul_legacy_f32_e32 v5, 0x41700000, v3              ; 0x41700000=15f
  0718: v_cvt_u32_f32_e32 v9, v9
  071c: v_cvt_u32_f32_e32 v5, v5
  0720: v_min_u32_e32 v9, 14, v9
  0724: v_min_u32_e32 v5, 14, v5
  0728: s_waitcnt lgkmcnt(0)
  072c: s_and_b32 s0, s3, 0xffff
  0734: v_mov_b32_e32 v13, s0
  0738: v_add_nc_u32_e32 v22, 1, v9
  073c: v_add_nc_u32_e32 v21, 1, v5
  0740: image_load v23, [v5,v13], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  074c: image_load v24, [v9,v13], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0758: image_load v21, [v21,v13], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0764: image_load v13, [v22,v13], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0770: v_cvt_f32_f16_e32 v22, s2
  0774: v_cvt_f32_ubyte0_e32 v5, v5
  0778: v_cvt_f32_ubyte0_e32 v9, v9
  077c: v_max_f32_e32 v22, 0x3c23d70a, v22                   ; 0x3c23d70a=0.01f
  0784: v_rcp_f32_e32 v16, v22
  0788: v_fma_f32 v22, 0x41700000, v3, -v5 clamp             ; 0x41700000=15f
  0794: v_fma_f32 v3, 0x41700000, v4, -v9 clamp              ; 0x41700000=15f
  07a0: s_waitcnt vmcnt(1)
  07a4: v_sub_f32_e32 v5, v21, v23
  07a8: s_waitcnt vmcnt(0)
  07ac: v_sub_f32_e32 v9, v13, v24
  07b0: v_rcp_f32_e32 v13, v15
  07b4: v_fmac_f32_e32 v23, v5, v22
  07b8: v_fmac_f32_e32 v24, v9, v3
  07bc: v_rcp_f32_e32 v15, v10
  07c0: v_fma_f32 v3, v18, v8, v12
  07c8: v_fmac_f32_e32 v12, v19, v8
  07cc: v_mul_legacy_f32_e32 v8, v16, v23
  07d0: v_sub_f32_e32 v7, v24, v23
  07d4: v_mul_legacy_f32_e32 v4, v13, v11
  07d8: v_mul_legacy_f32_e32 v5, v13, v3
  07dc: v_mul_legacy_f32_e32 v3, v13, v14
  07e0: v_mul_legacy_f32_e32 v21, v16, v7
  07e4: v_mul_legacy_f32_e32 v7, v15, v12
  07e8: v_cmp_le_f32_e64 s[0:1], |v4|, 1.0
  07f0: v_cmp_le_f32_e64 s[2:3], |v5|, 1.0
  07f8: v_cmp_lt_f32_e32 vcc, 0, v3
  07fc: v_fma_f32 v12, v21, v18, v8
  0804: v_fmac_f32_e32 v8, v21, v19
  0808: v_mul_legacy_f32_e32 v6, v15, v6
  080c: s_and_b64 s[2:3], s[0:1], s[2:3]
  0810: v_cmp_ge_f32_e64 s[0:1], 1.0, v3
  0818: v_mul_legacy_f32_e64 v10, |v12|, 0.5
  0820: v_mul_legacy_f32_e64 v8, |v8|, 0.5
  0828: v_mul_legacy_f32_e32 v11, v15, v17
  082c: s_and_b64 s[2:3], vcc, s[2:3]
  0830: v_mul_legacy_f32_e64 v13, v10, |v13|
  0838: v_mul_legacy_f32_e64 v14, v8, |v15|
  0840: v_mov_b32_e32 v8, 0
  0844: s_and_b64 s[0:1], s[0:1], s[2:3]
  0848: s_and_saveexec_b64 s[0:1], s[0:1]
  084c: v_cmp_le_f32_e64 s[2:3], |v6|, 1.0
  0854: v_cmp_le_f32_e64 s[6:7], |v7|, 1.0
  085c: v_cmp_lt_f32_e32 vcc, 0, v11
  0860: s_and_b64 s[2:3], s[2:3], s[6:7]
  0864: s_and_b64 s[2:3], vcc, s[2:3]
  0868: v_cmp_ge_f32_e32 vcc, 1.0, v11
  086c: s_and_b64 s[2:3], vcc, s[2:3]
  0870: v_cndmask_b32_e64 v8, 0, -1, s[2:3]
  0878: s_mov_b64 exec, s[0:1]
  087c: v_cmpx_eq_u32_e32 -1, v8
  0880: s_cbranch_execz 0xe7                                 ; -> L_0c20
  0884: s_load_dwordx4 s[8:11], s[40:41], 32
  088c: s_load_dwordx4 s[0:3], s[4:5], 0x1a0
  0894: v_fma_f32 v5, v5, 0.5, 0.5
  089c: v_fma_f32 v7, v7, 0.5, 0.5
  08a4: v_fma_f32 v4, v4, 0.5, 0.5 clamp
  08ac: v_fma_f32 v6, v6, 0.5, 0.5 clamp
  08b4: v_sub_f32_e64 v5, 1.0, v5 clamp
  08bc: v_sub_f32_e64 v7, 1.0, v7 clamp
  08c4: s_waitcnt lgkmcnt(0)
  08c8: s_buffer_load_dwordx4 s[8:11], s[8:11], null
  08d0: s_buffer_load_dword s0, s[0:3], 0x5f0
  08d8: s_buffer_load_dword s4, s[36:39], 64
  08e0: s_buffer_load_dword s5, s[36:39], 84
  08e8: s_waitcnt lgkmcnt(0)
  08ec: v_mul_legacy_f32_e32 v9, s9, v5
  08f0: v_sub_f32_e32 v5, v7, v5
  08f4: v_mul_legacy_f32_e32 v8, s8, v4
  08f8: v_sub_f32_e32 v4, v6, v4
  08fc: v_mul_legacy_f32_e32 v10, s8, v6
  0900: v_add3_u32 v2, v2, s0, 37
  0908: v_mul_legacy_f32_e32 v5, s9, v5
  090c: v_mul_legacy_f32_e32 v12, s9, v7
  0910: v_mul_legacy_f32_e32 v4, s8, v4
  0914: v_mul_legacy_f32_e64 v7, s5, s9
  091c: v_and_b32_e32 v2, 63, v2
  0920: v_mul_legacy_f32_e32 v6, v5, v5
  0924: v_rndne_f32_e32 v18, v12
  0928: v_rndne_f32_e32 v23, v10
  092c: v_cvt_f32_ubyte0_e32 v2, v2
  0930: v_fmac_f32_e32 v6, v4, v4
  0934: v_mul_legacy_f32_e32 v2, 0x40b2d2d8, v2              ; 0x40b2d2d8=5.588238f
  093c: v_rsq_f32_e32 v6, v6
  0940: v_mul_legacy_f32_e32 v4, v6, v4
  0944: v_mul_legacy_f32_e64 v5, v6, -v5
  094c: v_mul_legacy_f32_e64 v6, s4, s8
  0954: v_mul_legacy_f32_e64 v20, |v4|, v7
  095c: v_rndne_f32_e32 v7, v9
  0960: v_fmac_f32_e64 v20, |v5|, v6 div:2
  0968: v_rndne_f32_e32 v6, v8
  096c: v_add_f32_e32 v15, v18, v7
  0970: v_sub_f32_e32 v9, v18, v7
  0974: v_add_f32_e32 v12, v23, v6
  0978: v_fma_f32 v15, 0.5, v15, v2
  0980: v_sub_f32_e32 v8, v23, v6
  0984: v_fma_f32 v12, 0.5, v12, v2
  098c: v_mul_legacy_f32_e32 v15, 0x3bbf4590, v15            ; 0x3bbf4590=0.00583715f
  0994: v_mul_legacy_f32_e32 v10, v8, v8
  0998: v_fmac_f32_e32 v15, 0x3d897143, v12                  ; 0x3d897143=0.06711056f
  09a0: v_fmac_f32_e32 v10, v9, v9
  09a4: v_fract_f32_e32 v12, v15
  09a8: v_sqrt_f32_e32 v17, v10
  09ac: v_add_f32_e32 v10, v14, v13
  09b0: v_mul_legacy_f32_e32 v12, 0x4253ee82, v12            ; 0x4253ee82=52.98292f
  09b8: v_mul_legacy_f32_e32 v10, v20, v10
  09bc: v_fract_f32_e32 v12, v12
  09c0: v_mul_legacy_f32_e32 v10, v10, v17
  09c4: v_cmpx_ge_f32_e32 v10, v12
  09c8: s_cbranch_execz 0x95                                 ; -> L_0c20
  09cc: s_addk_i32 s42, 0x8c
  09d0: v_rcp_f32_e32 v10, s9
  09d4: s_buffer_load_dword s12, s[32:35], s42
  09dc: v_mul_legacy_f32_e32 v16, v20, v14
  09e0: v_mul_legacy_f32_e32 v21, 0x40400000, v16            ; 0x40400000=3f
  09e8: v_mul_legacy_f32_e32 v10, 0x4034b4b5, v10            ; 0x4034b4b5=2.823529f
  09f0: s_waitcnt lgkmcnt(0)
  09f4: v_cvt_f32_ubyte1_e32 v12, s12
  09f8: v_mul_legacy_f32_e32 v12, v12, v10
  09fc: v_mul_legacy_f32_e32 v10, v20, v13
  0a00: v_add_f32_e32 v12, 1.0, v12
  0a04: v_mul_legacy_f32_e32 v15, 0x40400000, v10            ; 0x40400000=3f
  0a0c: v_mul_legacy_f32_e32 v21, v12, v21
  0a10: v_mul_legacy_f32_e32 v15, v12, v15
  0a14: v_min_f32_e32 v21, 1.0, v21
  0a18: v_min_f32_e32 v15, 1.0, v15
  0a1c: v_max_f32_e32 v21, v16, v21
  0a20: v_max_f32_e32 v15, v10, v15
  0a24: v_add_f32_e32 v16, v21, v15
  0a28: v_mul_legacy_f32_e32 v16, v16, v17
  0a2c: v_cmpx_lt_f32_e32 0, v16
  0a30: s_cbranch_execz 0x7b                                 ; -> L_0c20
  0a34: v_add_f32_e32 v19, v2, v18
  0a38: v_add_f32_e32 v18, v2, v23
  0a3c: v_add_f32_e32 v22, v2, v7
  0a40: s_load_dwordx8 s[0:7], s[40:41], null
  0a48: v_max_f32_e32 v17, 2.0, v17
  0a4c: v_sub_f32_e32 v13, v14, v13
  0a50: v_mul_legacy_f32_e32 v18, 0x3bbf4590, v18            ; 0x3bbf4590=0.00583715f
  0a58: v_mul_legacy_f32_e32 v22, 0x3bbf4590, v22            ; 0x3bbf4590=0.00583715f
  0a60: v_sub_f32_e32 v11, v11, v3
  0a64: v_rcp_f32_e32 v17, v17
  0a68: v_mul_legacy_f32_e32 v13, v20, v13
  0a6c: v_fmac_f32_e32 v18, 0x3d897143, v19                  ; 0x3d897143=0.06711056f
  0a74: v_add_f32_e32 v19, v2, v6
  0a78: v_sub_f32_e32 v14, v21, v15
  0a7c: s_lshr_b32 s20, s12, 24
  0a80: s_mov_b64 s[12:13], exec
  0a84: v_fract_f32_e32 v18, v18
  0a88: v_fmac_f32_e32 v22, 0x3d897143, v19                  ; 0x3d897143=0.06711056f
  0a90: v_mul_legacy_f32_e32 v18, 0x4253ee82, v18            ; 0x4253ee82=52.98292f
  0a98: v_fract_f32_e32 v19, v22
  0a9c: v_fract_f32_e32 v18, v18
  0aa0: v_mul_legacy_f32_e32 v19, 0x4253ee82, v19            ; 0x4253ee82=52.98292f
  0aa8: v_fract_f32_e32 v19, v19
  0aac: s_branch 2                                           ; -> L_0ab8
L_0ab0:
  0ab0: s_and_b64 exec, s[14:15], s[12:13]
  0ab4: s_nop 0
L_0ab8:
  0ab8: v_fma_f32 v20, v19, v14, v15
  0ac0: v_add_f32_e32 v21, v18, v18
  0ac4: v_fma_f32 v22, v19, v8, v6
  0acc: v_fma_f32 v23, v19, v9, v7
  0ad4: s_mov_b64 s[14:15], exec
  0ad8: v_rcp_f32_e32 v25, v20
  0adc: v_fma_f32 v21, v21, v20, -v20
  0ae4: v_fmac_f32_e32 v22, v21, v5
  0ae8: v_fmac_f32_e32 v23, v21, v4
  0aec: v_max_f32_e32 v21, 0, v22
  0af0: v_max_f32_e32 v22, 0, v23
  0af4: v_min_f32_e32 v21, s8, v21
  0af8: v_min_f32_e32 v22, s9, v22
  0afc: v_add_f32_e32 v21, 0.5, v21
  0b00: v_add_f32_e32 v22, 0.5, v22
  0b04: v_cvt_u32_f32_e32 v21, v21
  0b08: v_cvt_u32_f32_e32 v22, v22
  0b0c: v_cvt_f32_u32_e32 v23, v21
  0b10: v_cvt_f32_u32_e32 v24, v22
  0b14: v_add_f32_e32 v23, v23, v2
  0b18: v_add_f32_e32 v24, v24, v2
  0b1c: v_mul_legacy_f32_e32 v23, 0x3d897143, v23            ; 0x3d897143=0.06711056f
  0b24: v_fmac_f32_e32 v23, 0x3bbf4590, v24                  ; 0x3bbf4590=0.00583715f
  0b2c: v_fma_f32 v24, v13, v19, v10
  0b34: v_fract_f32_e32 v23, v23
  0b38: v_mul_legacy_f32_e32 v24, v24, v25
  0b3c: v_mul_legacy_f32_e32 v23, 0x4253ee82, v23            ; 0x4253ee82=52.98292f
  0b44: v_mul_legacy_f32_e32 v24, v12, v24
  0b48: v_fract_f32_e32 v23, v23
  0b4c: v_cmpx_ge_f32_e32 v24, v23
  0b50: s_cbranch_execz 37                                   ; -> L_0be8
  0b54: s_nop 0
  0b58: v_lshlrev_b32_e32 v23, 1, v22
  0b5c: v_and_b32_e32 v24, 1, v21
  0b60: s_mov_b64 s[16:17], exec
  0b64: v_and_or_b32 v23, v23, 2, v24
  0b6c: v_lshlrev_b32_e64 v23, v23, 1
  0b74: v_and_b32_e32 v23, s20, v23
  0b78: v_cmpx_ne_u32_e32 0, v23
  0b7c: s_cbranch_execz 26                                   ; -> L_0be8
  0b80: s_waitcnt lgkmcnt(0)
  0b84: s_nop 0
  0b88: s_nop 0
  0b8c: image_load v[25:26], v[21:22], s[0:7] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0b94: v_fma_f32 v23, v19, v11, v3
  0b9c: s_mov_b64 s[18:19], exec
  0ba0: v_fma_f32 v23, v23, s10, s11 clamp
  0ba8: v_fma_f32 v23, 0x4b7fffff, v23, 0.5                  ; 0x4b7fffff=1.677722e+07f
  0bb4: v_cvt_u32_f32_e32 v23, v23
  0bb8: v_lshlrev_b32_e32 v23, 8, v23
  0bbc: v_or_b32_e32 v24, v1, v23
  0bc0: v_or_b32_e32 v23, 1, v0
  0bc4: s_waitcnt vmcnt(0)
  0bc8: v_cmpx_lt_u64_e32 v[25:26], v[23:24]
  0bcc: s_cbranch_execz 6                                    ; -> L_0be8
  0bd0: s_nop 0
  0bd4: s_nop 0
  0bd8: s_nop 0
  0bdc: image_atomic_umax v[23:24], v[21:22], s[0:7] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0be4: s_nop 0
L_0be8:
  0be8: s_mov_b64 exec, s[14:15]
  0bec: v_rcp_f32_e32 v20, v20
  0bf0: v_add_f32_e32 v21, v19, v17
  0bf4: v_add_f32_e32 v16, -1.0, v16
  0bf8: s_mov_b64 s[14:15], exec
  0bfc: v_fmac_f32_e32 v18, 0.5, v20
  0c00: v_fract_f32_e32 v20, v21
  0c04: v_cmp_lt_f32_e32 vcc, 1.0, v18
  0c08: v_fract_f32_e32 v21, v18
  0c0c: v_cndmask_b32_e32 v19, v19, v20, vcc
  0c10: v_cndmask_b32_e32 v18, v18, v21, vcc
  0c14: v_cmpx_ge_f32_e32 0, v16
  0c18: s_andn2_b64 s[12:13], s[12:13], exec
  0c1c: s_cbranch_scc1 -92                                   ; -> L_0ab0
L_0c20:
  0c20: s_endpgm
