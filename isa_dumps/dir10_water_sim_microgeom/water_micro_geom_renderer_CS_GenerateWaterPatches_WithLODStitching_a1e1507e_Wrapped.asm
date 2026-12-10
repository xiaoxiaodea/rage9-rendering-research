; ============================================================================
; SHADER: water_micro_geom_renderer:CS_GenerateWaterPatches_WithLODStitching_a1e1507e_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1ebc (7508B, header) | INSNS: 1464 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (16 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=19 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=14 sgpr=s0  tbl_off=0x000 (  0) reg= 14 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x4a8 (1192) reg= 28 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=309 stride=84 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=314 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=321 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=320 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=319 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 22 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 23 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 26 stride=4 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 41 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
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
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=119 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=145 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=309 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=314 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=321 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=320 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=319 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=23 tbl_off=0x038
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s48, s5
  0018: s_mov_b32 s49, 0
  001c: v_mov_b32_e32 v5, s7
  0020: s_load_dwordx4 s[8:11], s[48:49], null
  0028: s_load_dwordx4 s[0:3], s[48:49], 32
  0030: s_mov_b32 s7, 0xffff00
  0038: s_waitcnt lgkmcnt(0)
  003c: buffer_load_format_x v5, v5, s[0:3], 0 idxen
  0044: s_waitcnt vmcnt(0)
  0048: v_readfirstlane_b32 s58, v5
  004c: s_and_b32 s5, s58, 0xffff
  0054: s_lshr_b32 s31, s58, 16
  0058: s_mulk_i32 s5, 84
  005c: s_add_i32 s1, s5, 60
  0060: s_buffer_load_dwordx2 s[54:55], s[8:11], s5
  0068: s_add_i32 s12, s5, 40
  006c: s_buffer_load_dwordx2 s[2:3], s[8:11], s1
  0074: s_buffer_load_dwordx2 s[50:51], s[8:11], s12
  007c: s_waitcnt lgkmcnt(0)
  0080: s_bfe_u32 s13, s54, 0x100010
  0088: s_bfe_u32 s12, s2, 0x100010
  0090: s_and_b32 s59, s50, 31
  0094: s_bfe_u32 s1, s3, 0x80010
  009c: s_lshl_b32 s14, s12, 8
  00a0: s_lshl_b32 s13, s13, 8
  00a4: s_and_b32 s15, s3, 0xff
  00ac: s_or_b32 s61, s1, s14
  00b0: s_or_b32 s60, s15, s13
  00b4: s_bfm_b32 s30, s59, 0
  00b8: s_lshr_b32 s1, s61, s59
  00bc: s_add_i32 s13, s30, s60
  00c0: s_lshr_b32 s64, s13, s59
  00c4: s_sub_i32 s13, 7, s1
  00c8: s_add_i32 s13, s13, s64
  00cc: s_lshr_b32 s13, s13, 3
  00d0: v_cvt_f32_u32_e32 v5, s13
  00d4: s_sub_i32 s15, 0, s13
  00d8: v_rcp_iflag_f32_e32 v5, v5
  00dc: v_mul_legacy_f32_e32 v5, 0x4f7ffffe, v5
  00e4: v_cvt_u32_f32_e32 v5, v5
  00e8: v_readfirstlane_b32 s14, v5
  00ec: s_mul_i32 s15, s15, s14
  00f0: s_mul_hi_u32 s16, s14, s15
  00f4: s_lshl_b32 s15, s2, 8
  00f8: s_add_i32 s2, s14, s16
  00fc: s_lshr_b32 s14, s3, 24
  0100: s_mul_hi_u32 s2, s31, s2
  0104: s_and_b32 s15, s15, s7
  0108: s_mul_i32 s16, s2, s13
  010c: s_or_b32 s62, s15, s14
  0110: s_sub_i32 s14, s31, s16
  0114: s_lshr_b32 s0, s62, s59
  0118: s_sub_i32 s15, s14, s13
  011c: s_cmp_le_u32 s13, s14
  0120: s_cselect_b32 s15, s15, s14
  0124: s_sub_i32 s16, s15, s13
  0128: s_cmp_le_u32 s13, s15
  012c: s_cselect_b32 s16, s16, s15
  0130: s_add_i32 s17, s2, 1
  0134: s_cmp_le_u32 s13, s14
  0138: v_lshl_add_u32 v7, s16, 3, v0
  0140: s_cselect_b32 s2, s17, s2
  0144: s_add_i32 s14, s2, 1
  0148: s_cmp_le_u32 s13, s15
  014c: v_add_nc_u32_e32 v0, s1, v7
  0150: s_cselect_b32 s2, s14, s2
  0154: v_lshl_add_u32 v6, s2, 3, v1
  015c: v_cmp_le_u32_e32 vcc, s1, v0
  0160: v_add_nc_u32_e32 v1, s0, v6
  0164: v_cmp_le_u32_e64 s[0:1], s0, v1
  016c: s_and_b64 s[0:1], s[0:1], vcc
  0170: s_and_saveexec_b64 s[0:1], s[0:1]
  0174: s_cbranch_execz 0x6f6                                ; -> L_1d50
  0178: s_lshl_b32 s0, s54, 8
  017c: s_bfe_u32 s1, s3, 0x80008
  0184: s_and_b32 s0, s0, s7
  0188: v_cmp_gt_u32_e32 vcc, s64, v0
  018c: s_or_b32 s54, s1, s0
  0190: s_add_i32 s12, s30, s54
  0194: s_lshr_b32 s63, s12, s59
  0198: v_cmp_gt_u32_e64 s[0:1], s63, v1
  01a0: s_and_b64 s[0:1], vcc, s[0:1]
  01a4: s_and_saveexec_b64 s[0:1], s[0:1]
  01a8: s_cbranch_execz 0x6e9                                ; -> L_1d50
  01ac: s_load_dwordx4 s[32:35], s[48:49], 0x160
  01b4: s_add_i32 s2, s5, 12
  01b8: s_add_i32 s0, s5, 28
  01bc: s_buffer_load_dwordx4 s[76:79], s[8:11], s2
  01c4: v_cvt_f32_i32_e32 v5, v0
  01c8: v_cvt_f32_i32_e32 v8, v1
  01cc: v_cvt_f32_u32_e32 v9, s61
  01d0: v_cvt_f32_u32_e32 v10, s62
  01d4: s_buffer_load_dwordx4 s[40:43], s[8:11], s0
  01dc: s_add_i32 s5, s5, 52
  01e0: s_lshl_b32 s1, 1, s59
  01e4: s_buffer_load_dword s0, s[8:11], s5
  01ec: v_cvt_f32_u32_e32 v15, s1
  01f0: v_add_f32_e32 v5, 0.5, v5
  01f4: v_add_f32_e32 v8, 0.5, v8
  01f8: v_readfirstlane_b32 s73, v9
  01fc: v_readfirstlane_b32 s74, v10
  0200: v_mul_legacy_f32_e32 v11, 0.5, v15
  0204: v_mov_b32_e32 v19, 1
  0208: s_mov_b32 s7, 0
  020c: s_waitcnt lgkmcnt(0)
  0210: s_buffer_load_dwordx2 s[52:53], s[32:35], null
  0218: v_fma_f32 v10, v5, v15, -s73
  0220: v_fma_f32 v5, v8, v15, -s74
  0228: s_cmp_eq_u32 s0, 0
  022c: s_waitcnt lgkmcnt(0)
  0230: v_fma_f32 v8, s53, v10, s77
  0238: v_fma_f32 v9, s53, v5, s78
  0240: v_add_f32_e64 v5, s42, s79 div:2
  0248: v_mul_legacy_f32_e32 v10, s53, v10
  024c: v_fma_f32 v14, s53, -v11, v8
  0254: v_fma_f32 v12, s53, -v11, v9
  025c: v_fma_f32 v13, s53, v11, v8
  0264: v_fma_f32 v11, s53, v11, v9
  026c: s_cbranch_scc1 0x77                                  ; -> L_044c
  0270: s_lshl_b32 s0, s0, 5
  0274: v_sub_f32_e64 v18, s40, s77
  027c: v_sub_f32_e64 v20, s78, s41
  0284: s_load_dwordx8 s[12:19], s[6:7], s0
  028c: v_subrev_f32_e32 v19, s41, v9
  0290: s_movk_i32 s8, 0x92
  0294: v_rcp_f32_e32 v16, v18
  0298: s_mov_b32 s9, 0xc00000
  02a0: s_brev_b32 s10, 40
  02a4: s_mov_b32 s11, 0
  02a8: v_rcp_f32_e32 v17, v20
  02ac: v_mul_legacy_f32_e32 v16, v10, v16
  02b0: v_mul_legacy_f32_e32 v17, v19, v17
  02b4: s_waitcnt lgkmcnt(0)
  02b8: image_sample_lz v21, v[16:17], s[12:19], s[8:11] dmask:0x8 dim:SQ_RSRC_IMG_2D
  02c0: v_nop
  02c4: s_mov_b64 s[10:11], exec
  02c8: s_waitcnt vmcnt(0)
  02cc: v_cmp_lt_f32_e32 vcc, 0, v21
  02d0: v_cndmask_b32_e64 v19, 0, 1, vcc
  02d8: v_cmpx_ge_f32_e32 0, v21
  02dc: s_cbranch_execz 90                                   ; -> L_0448
  02e0: v_rcp_f32_e32 v19, v18
  02e4: v_subrev_f32_e32 v22, s77, v14
  02e8: v_subrev_f32_e32 v21, s41, v12
  02ec: v_subrev_f32_e32 v23, s41, v11
  02f0: v_subrev_f32_e32 v24, s77, v13
  02f4: v_rcp_f32_e32 v20, v20
  02f8: s_brev_b32 s26, 40
  02fc: s_mov_b32 s25, 0xc00000
  0304: s_movk_i32 s24, 0x92
  0308: s_mov_b32 s27, 0
  030c: v_mul_legacy_f32_e32 v22, v22, v19
  0310: v_mul_legacy_f32_e32 v19, v24, v19
  0314: s_and_b32 s5, s51, 0x40000
  031c: v_mul_legacy_f32_e32 v23, v23, v20
  0320: v_mul_legacy_f32_e32 v20, v21, v20
  0324: image_sample_lz v21, [v22,v20], s[12:19], s[24:27] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0330: image_sample_lz v22, [v22,v23], s[12:19], s[24:27] dmask:0x8 dim:SQ_RSRC_IMG_2D
  033c: image_sample_lz v23, [v19,v23], s[12:19], s[24:27] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0348: image_sample_lz v19, v[19:20], s[12:19], s[24:27] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0350: s_waitcnt vmcnt(3)
  0354: v_cmp_lt_f32_e64 s[2:3], 0, v21
  035c: s_waitcnt vmcnt(2)
  0360: v_cmp_lt_f32_e32 vcc, 0, v22
  0364: s_waitcnt vmcnt(1)
  0368: v_cmp_lt_f32_e64 s[8:9], 0, v23
  0370: s_waitcnt vmcnt(0)
  0374: v_cmp_lt_f32_e64 s[0:1], 0, v19
  037c: s_or_b64 s[2:3], s[2:3], vcc
  0380: s_or_b64 s[2:3], s[2:3], s[8:9]
  0384: s_or_b64 s[0:1], s[2:3], s[0:1]
  0388: s_cmp_eq_u32 s5, 0
  038c: v_cndmask_b32_e64 v19, 0, 1, s[0:1]
  0394: s_cselect_b64 s[2:3], exec, 0
  0398: s_or_b64 s[0:1], s[2:3], s[0:1]
  039c: s_xor_b64 s[0:1], s[0:1], -1
  03a0: s_and_saveexec_b64 s[8:9], s[0:1]
  03a4: s_cbranch_execz 40                                   ; -> L_0448
  03a8: v_sub_f32_e64 v20, s41, s78
  03b0: v_rcp_f32_e32 v18, v18
  03b4: s_lshr_b32 s0, s13, 30
  03b8: s_lshl_b32 s1, s14, 2
  03bc: v_mul_legacy_f32_e32 v19, s53, v15
  03c0: s_or_b32 s0, s0, s1
  03c4: v_rcp_f32_e32 v20, v20
  03c8: s_bfe_u32 s1, s14, 0x10000e
  03d0: s_bfe_u32 s2, s15, 0x4000c
  03d8: s_add_i32 s1, s1, 1
  03dc: s_and_b32 s0, s0, 0xffff
  03e4: s_lshr_b32 s1, s1, s2
  03e8: v_mul_legacy_f32_e32 v18, v19, v18
  03ec: s_add_i32 s0, s0, 1
  03f0: s_movk_i32 s24, 0x92
  03f4: s_lshr_b32 s0, s0, s2
  03f8: v_mul_legacy_f32_e32 v19, v19, v20
  03fc: v_cvt_f32_u32_e32 v20, s1
  0400: s_mov_b32 s25, 0xc00000
  0408: s_brev_b32 s26, 40
  040c: s_mov_b32 s27, 0
  0410: v_mul_legacy_f32_e32 v19, v19, v20
  0414: v_cvt_f32_u32_e32 v20, s0
  0418: v_mul_legacy_f32_e32 v18, v20, v18
  041c: v_max_f32_e32 v18, v18, v19
  0420: v_log_f32_e32 v18, v18
  0424: v_ceil_f32_e32 v18, v18
  0428: v_cvt_i32_f32_e32 v18, v18
  042c: v_cvt_f32_i32_e32 v18, v18
  0430: image_sample_l v16, v[16:18], s[12:19], s[24:27] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0438: s_waitcnt vmcnt(0)
  043c: v_cmp_lt_f32_e32 vcc, 0, v16
  0440: v_cndmask_b32_e64 v19, 0, 1, vcc
L_0448:
  0448: s_mov_b64 exec, s[10:11]
L_044c:
  044c: s_load_dwordx4 s[44:47], s[48:49], 0x140
  0454: s_lshr_b32 s71, s50, 5
  0458: s_bfe_u32 s70, s50, 0x50005
  0460: s_lshr_b32 s69, s50, 10
  0464: s_bfe_u32 s68, s50, 0x5000a
  046c: s_lshr_b32 s94, s50, 15
  0470: s_bfe_u32 s66, s50, 0x5000f
  0478: s_lshr_b32 s65, s50, 20
  047c: s_bfe_u32 s95, s50, 0x50014
  0484: s_lshr_b32 s72, s50, 25
  0488: v_cmp_ne_u32_e32 vcc, 0, v19
  048c: s_cmp_lg_u32 s76, 0
  0490: s_mov_b32 s5, 0
  0494: s_cselect_b64 s[0:1], exec, 0
  0498: s_and_b64 s[0:1], s[0:1], vcc
  049c: s_and_saveexec_b64 s[16:17], s[0:1]
  04a0: s_cbranch_execz 98                                   ; -> L_062c
  04a4: s_lshl_b32 s0, s76, 5
  04a8: v_sub_f32_e64 v17, s78, s41
  04b0: s_load_dwordx8 s[8:15], s[6:7], s0
  04b8: v_sub_f32_e64 v19, s40, s77
  04c0: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  04c8: s_mov_b32 s3, 0
  04cc: v_rcp_f32_e32 v17, v17
  04d0: v_mul_legacy_f32_e32 v25, 0x41000000, v15            ; 0x41000000=8f
  04d8: v_mul_legacy_f32_e32 v15, 0xc1000000, v15            ; 0xc1000000=-8f
  04e0: v_rcp_f32_e32 v21, v19
  04e4: v_subrev_f32_e32 v19, s41, v9
  04e8: v_mul_legacy_f32_e32 v27, s53, v15
  04ec: v_mul_legacy_f32_e32 v15, s53, v25
  04f0: v_mul_legacy_f32_e32 v17, v19, v17
  04f4: v_mul_legacy_f32_e32 v19, v10, v21
  04f8: s_waitcnt lgkmcnt(0)
  04fc: s_bfe_u32 s0, s10, 0x10000e
  0504: s_bfe_u32 s1, s11, 0x4000c
  050c: s_add_i32 s0, s0, 1
  0510: s_lshr_b32 s0, s0, s1
  0514: s_mov_b32 s1, 0xc00000
  051c: v_cvt_f32_u32_e32 v16, s0
  0520: s_lshl_b32 s0, s51, 2
  0524: s_and_b32 s0, s0, 0x3fffc
  052c: v_cvt_f32_u32_e32 v18, s0
  0530: v_rcp_iflag_f32_e32 v20, v16
  0534: s_movk_i32 s0, 0x92
  0538: v_add_f32_e32 v22, 0x40200000, v18                   ; 0x40200000=2.5f
  0540: v_add_f32_e32 v23, 0.5, v18
  0544: v_add_f32_e32 v24, 0x40600000, v18                   ; 0x40600000=3.5f
  054c: v_mul_legacy_f32_e32 v22, v22, v20
  0550: v_mul_legacy_f32_e32 v23, v23, v20
  0554: v_mul_legacy_f32_e32 v20, v24, v20
  0558: image_sample_lz v22, [v17,v22], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0564: image_sample_lz v23, [v19,v23], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0570: image_sample_lz v24, [v17,v20], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  057c: v_sub_f32_e64 v20, s41, s78
  0584: v_rcp_f32_e32 v26, v20
  0588: s_waitcnt vmcnt(2)
  058c: v_sub_f32_e32 v22, 1.0, v22
  0590: s_waitcnt vmcnt(1)
  0594: v_sub_f32_e32 v23, 1.0, v23
  0598: s_waitcnt vmcnt(0)
  059c: v_fmac_f32_e32 v24, v15, v21
  05a0: v_fmac_f32_e32 v22, v27, v21
  05a4: v_fmac_f32_e32 v23, v27, v26
  05a8: v_cmp_lt_f32_e32 vcc, v19, v24
  05ac: v_mov_b32_e32 v21, 0
  05b0: v_cmp_gt_f32_e64 s[0:1], v19, v22
  05b8: v_cmp_gt_f32_e64 s[2:3], v17, v23
  05c0: s_and_b64 s[0:1], s[0:1], vcc
  05c4: s_and_b64 s[0:1], s[0:1], s[2:3]
  05c8: s_and_saveexec_b64 s[18:19], s[0:1]
  05cc: s_cbranch_execz 19                                   ; -> L_061c
  05d0: v_rcp_f32_e32 v16, v16
  05d4: v_add_f32_e32 v18, 0x3fc00000, v18                   ; 0x3fc00000=1.5f
  05dc: s_movk_i32 s0, 0x92
  05e0: s_mov_b32 s1, 0xc00000
  05e8: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  05f0: s_mov_b32 s3, 0
  05f4: v_mul_legacy_f32_e32 v16, v18, v16
  05f8: v_rcp_f32_e32 v18, v20
  05fc: image_sample_lz v16, [v19,v16], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0608: s_waitcnt vmcnt(0)
  060c: v_fmac_f32_e32 v16, v15, v18
  0610: v_cmp_lt_f32_e32 vcc, v17, v16
  0614: v_cndmask_b32_e64 v21, 0, -1, vcc
L_061c:
  061c: s_mov_b64 exec, s[18:19]
  0620: v_cmp_eq_u32_e32 vcc, -1, v21
  0624: v_cndmask_b32_e64 v19, 0, 1, vcc
L_062c:
  062c: s_mov_b64 exec, s[16:17]
  0630: v_mov_b32_e32 v16, s79
  0634: v_mov_b32_e32 v15, s42
  0638: v_mov_b32_e32 v17, 0
  063c: s_mov_b64 s[56:57], exec
  0640: v_cmpx_ne_u32_e32 0, v19
  0644: s_cbranch_execz 0xa5                                 ; -> L_08dc
  0648: s_load_dwordx8 s[8:15], s[48:49], 0x80
  0650: s_cmp_eq_u32 s72, 0
  0654: s_cselect_b64 s[24:25], exec, 0
  0658: s_cmp_lg_u32 s72, 0
  065c: s_cbranch_scc0 15                                    ; -> L_069c
  0660: v_mov_b32_e32 v15, 0
  0664: s_add_i32 s0, s50, 0xf6000000                        ; 0xf6000000=f16(0,-24576)
  066c: s_cmp_gt_u32 s0, 0x7ffffff
  0674: s_cbranch_scc1 44                                    ; -> L_0728
  0678: s_buffer_load_dword s0, s[32:35], 28
  0680: s_waitcnt lgkmcnt(0)
  0684: s_cmp_eq_u32 s0, 0
  0688: s_cbranch_scc1 34                                    ; -> L_0714
  068c: v_mov_b32_e32 v15, 0
  0690: image_load v15, v15, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  0698: s_branch 35                                          ; -> L_0728
L_069c:
  069c: s_load_dwordx4 s[0:3], s[4:5], 0x12a0
  06a4: s_buffer_load_dword s4, s[32:35], 28
  06ac: s_waitcnt lgkmcnt(0)
  06b0: s_buffer_load_dwordx4 s[0:3], s[0:3], 16
  06b8: s_cmp_eq_u32 s4, 0
  06bc: s_waitcnt lgkmcnt(0)
  06c0: v_add_f32_e64 v15, s0, s1
  06c8: v_add_f32_e32 v15, s2, v15
  06cc: s_cbranch_scc1 12                                    ; -> L_0700
  06d0: s_load_dwordx8 s[16:23], s[48:49], 96
  06d8: v_mov_b32_e32 v16, 0
  06dc: s_waitcnt lgkmcnt(0)
  06e0: image_load v17, v16, s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  06e8: image_load v16, v16, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  06f0: s_waitcnt vmcnt(0)
  06f4: v_max_f32_e32 v16, v17, v16
  06f8: v_add_f32_e32 v15, v16, v15
  06fc: s_branch 10                                          ; -> L_0728
L_0700:
  0700: s_buffer_load_dword s0, s[32:35], 24
  0708: s_waitcnt lgkmcnt(0)
  070c: v_add_f32_e32 v15, s0, v15
  0710: s_branch 5                                           ; -> L_0728
L_0714:
  0714: s_buffer_load_dword s0, s[32:35], 24
  071c: s_waitcnt lgkmcnt(0)
  0720: v_mov_b32_e32 v15, s0
  0724: s_nop 0
L_0728:
  0728: s_waitcnt vmcnt(0)
  072c: v_sub_f32_e32 v16, s79, v15
  0730: v_add_f32_e32 v15, s42, v15
  0734: s_andn2_b64 vcc, exec, s[24:25]
  0738: s_cbranch_vccnz 10                                   ; -> L_0764
  073c: v_add_f32_e32 v14, 0xbf933333, v14                   ; 0xbf933333=-1.15f
  0744: v_add_f32_e32 v12, 0xbf933333, v12                   ; 0xbf933333=-1.15f
  074c: v_add_f32_e32 v13, 0x3f933333, v13                   ; 0x3f933333=1.15f
  0754: v_add_f32_e32 v11, 0x3f933333, v11                   ; 0x3f933333=1.15f
  075c: v_add_f32_e32 v15, 0x3fd9999a, v15                   ; 0x3fd9999a=1.7f
L_0764:
  0764: s_waitcnt lgkmcnt(0)
  0768: s_buffer_load_dwordx16 s[8:23], s[32:35], 32
  0770: v_sub_f32_e32 v17, v13, v14
  0774: v_sub_f32_e32 v18, v11, v12
  0778: s_buffer_load_dwordx8 s[24:31], s[32:35], 96
  0780: v_sub_f32_e32 v19, v15, v16
  0784: s_waitcnt lgkmcnt(0)
  0788: v_fma_f32 v20, s10, v16, s11
  0790: v_mul_legacy_f32_e32 v21, s8, v17
  0794: v_fma_f32 v24, s14, v16, s15
  079c: v_fma_f32 v28, s18, v16, s19
  07a4: v_mul_legacy_f32_e32 v22, s9, v18
  07a8: v_fmac_f32_e32 v20, s9, v12
  07ac: v_mul_legacy_f32_e32 v25, s12, v17
  07b0: v_mul_legacy_f32_e32 v29, s16, v17
  07b4: v_fmac_f32_e32 v24, s13, v12
  07b8: v_fmac_f32_e32 v28, s17, v12
  07bc: v_max_f32_e32 v21, 0, v21
  07c0: v_fmac_f32_e32 v20, s8, v14
  07c4: v_mul_legacy_f32_e32 v23, s10, v19
  07c8: v_mul_legacy_f32_e32 v26, s13, v18
  07cc: v_mul_legacy_f32_e32 v30, s17, v18
  07d0: v_fma_f32 v31, s22, v16, s23
  07d8: v_max_f32_e32 v22, 0, v22
  07dc: v_add_f32_e32 v20, v21, v20
  07e0: v_max_f32_e32 v25, 0, v25
  07e4: v_fmac_f32_e32 v24, s12, v14
  07e8: v_max_f32_e32 v29, 0, v29
  07ec: v_fmac_f32_e32 v28, s16, v14
  07f0: v_mul_legacy_f32_e32 v27, s14, v19
  07f4: v_fmac_f32_e32 v31, s21, v12
  07f8: v_add_f32_e32 v21, v25, v24
  07fc: v_mul_legacy_f32_e32 v24, s18, v19
  0800: v_add_f32_e32 v25, v29, v28
  0804: v_max_f32_e32 v26, 0, v26
  0808: v_max_f32_e32 v30, 0, v30
  080c: v_mul_legacy_f32_e32 v28, s20, v17
  0810: v_add_f32_e32 v20, v20, v22
  0814: v_max_f32_e32 v23, 0, v23
  0818: v_add_f32_e32 v21, v21, v26
  081c: v_max_f32_e32 v27, 0, v27
  0820: v_mul_legacy_f32_e32 v26, s21, v18
  0824: v_max_f32_e32 v24, 0, v24
  0828: v_add_f32_e32 v25, v25, v30
  082c: v_add_f32_e32 v20, v20, v23
  0830: v_fma_f32 v23, s26, v16, s27
  0838: v_max_f32_e32 v22, 0, v28
  083c: v_fmac_f32_e32 v31, s20, v14
  0840: v_fma_f32 v28, s30, v16, s31
  0848: v_add_f32_e32 v21, v21, v27
  084c: v_mul_legacy_f32_e32 v27, s24, v17
  0850: v_add_f32_e32 v24, v25, v24
  0854: v_fmac_f32_e32 v23, s25, v12
  0858: v_max_f32_e32 v25, 0, v26
  085c: v_add_f32_e32 v22, v22, v31
  0860: v_fmac_f32_e32 v28, s29, v12
  0864: v_mul_legacy_f32_e32 v17, s28, v17
  0868: v_fmac_f32_e32 v23, s24, v14
  086c: v_max_f32_e32 v27, 0, v27
  0870: v_add_f32_e32 v22, v22, v25
  0874: v_mul_legacy_f32_e32 v25, s25, v18
  0878: v_mul_legacy_f32_e32 v26, s22, v19
  087c: v_mul_legacy_f32_e32 v18, s29, v18
  0880: v_mul_legacy_f32_e32 v29, s26, v19
  0884: v_add_f32_e32 v23, v27, v23
  0888: v_max_f32_e32 v25, 0, v25
  088c: v_fmac_f32_e32 v28, s28, v14
  0890: v_max_f32_e32 v17, 0, v17
  0894: v_mul_legacy_f32_e32 v19, s30, v19
  0898: v_max_f32_e32 v26, 0, v26
  089c: v_max_f32_e32 v27, 0, v29
  08a0: v_add_f32_e32 v23, v23, v25
  08a4: v_max_f32_e32 v18, 0, v18
  08a8: v_add_f32_e32 v17, v17, v28
  08ac: v_or3_b32 v20, v21, v20, v24
  08b4: v_add_f32_e32 v21, v22, v26
  08b8: v_add_f32_e32 v22, v23, v27
  08bc: v_max_f32_e32 v19, 0, v19
  08c0: v_add_f32_e32 v17, v17, v18
  08c4: v_or3_b32 v18, v20, v21, v22
  08cc: v_add_f32_e32 v17, v17, v19
  08d0: v_or_b32_e32 v17, v18, v17
  08d4: v_not_b32_e32 v17, v17
  08d8: v_lshrrev_b32_e32 v17, 31, v17
L_08dc:
  08dc: s_mov_b64 exec, s[56:57]
  08e0: v_mov_b32_e32 v18, 0
  08e4: s_mov_b64 s[56:57], exec
  08e8: v_cmpx_ne_u32_e32 0, v17
  08ec: s_cbranch_execz 0x1c6                                ; -> L_1008
  08f0: s_buffer_load_dword s0, s[32:35], 8
  08f8: s_waitcnt lgkmcnt(0)
  08fc: s_cmp_eq_u32 s0, 0
  0900: s_cbranch_scc1 0x1c0                                 ; -> L_1004
  0904: s_buffer_load_dwordx16 s[8:23], s[44:47], 0x160
  090c: s_waitcnt lgkmcnt(0)
  0910: v_mul_legacy_f32_e32 v17, s10, v14
  0914: v_mul_legacy_f32_e32 v23, s11, v14
  0918: v_mul_legacy_f32_e32 v32, s10, v13
  091c: v_mul_legacy_f32_e32 v33, s11, v13
  0920: v_fma_f32 v19, s14, v12, v17
  0928: v_fma_f32 v24, s15, v12, v23
  0930: v_fma_f32 v30, s14, v12, v32
  0938: v_fma_f32 v31, s15, v12, v33
  0940: v_fmac_f32_e32 v17, s14, v11
  0944: v_fma_f32 v18, s18, v16, v19
  094c: v_fma_f32 v20, s19, v16, v24
  0954: v_fmac_f32_e32 v23, s15, v11
  0958: v_fma_f32 v22, s19, v16, v31
  0960: v_fmac_f32_e32 v32, s14, v11
  0964: v_fmac_f32_e32 v33, s15, v11
  0968: v_fma_f32 v21, s18, v16, v30
  0970: v_add_f32_e32 v25, s23, v20
  0974: v_add_f32_e32 v18, s22, v18
  0978: v_fma_f32 v27, s18, v16, v17
  0980: v_fma_f32 v28, s19, v16, v23
  0988: v_fma_f32 v29, s18, v16, v32
  0990: v_fma_f32 v34, s19, v16, v33
  0998: v_add_f32_e32 v20, s22, v21
  099c: v_add_f32_e32 v26, s23, v22
  09a0: v_fmac_f32_e32 v24, s19, v15
  09a4: v_cmp_gt_f32_e32 vcc, v18, v25
  09a8: v_add_f32_e32 v21, s22, v27
  09ac: v_add_f32_e32 v27, s23, v28
  09b0: v_add_f32_e32 v22, s22, v29
  09b4: v_add_f32_e32 v29, s23, v24
  09b8: v_cndmask_b32_e64 v24, 0, 1, vcc
  09c0: v_add_f32_e32 v28, s23, v34
  09c4: v_cmp_gt_f32_e32 vcc, v20, v26
  09c8: v_fmac_f32_e32 v19, s18, v15
  09cc: v_fmac_f32_e32 v30, s18, v15
  09d0: v_fmac_f32_e32 v31, s19, v15
  09d4: v_fmac_f32_e32 v17, s18, v15
  09d8: v_cndmask_b32_e64 v34, 0, 1, vcc
  09e0: v_cmp_gt_f32_e32 vcc, v22, v28
  09e4: v_add_f32_e32 v19, s22, v19
  09e8: v_fmac_f32_e32 v23, s19, v15
  09ec: v_add_f32_e32 v17, s22, v17
  09f0: v_fmac_f32_e32 v32, s18, v15
  09f4: v_cndmask_b32_e64 v35, 0, 1, vcc
  09fc: v_cmp_gt_f32_e32 vcc, v21, v27
  0a00: v_fmac_f32_e32 v33, s19, v15
  0a04: s_mov_b64 s[14:15], exec
  0a08: v_add_co_ci_u32_e32 v34, vcc, v34, v24, vcc
  0a0c: v_cmp_gt_f32_e32 vcc, v19, v29
  0a10: v_add_f32_e32 v24, s22, v30
  0a14: v_add_f32_e32 v30, s23, v31
  0a18: v_add_f32_e32 v31, s23, v23
  0a1c: v_add_f32_e32 v23, s22, v32
  0a20: v_add_co_ci_u32_e32 v34, vcc, v34, v35, vcc
  0a24: v_add_f32_e32 v32, s23, v33
  0a28: v_cmp_gt_f32_e32 vcc, v24, v30
  0a2c: v_mov_b32_e32 v33, -1
  0a30: v_cndmask_b32_e64 v35, 0, 1, vcc
  0a38: v_cmp_gt_f32_e32 vcc, v17, v31
  0a3c: v_add_co_ci_u32_e32 v34, vcc, v34, v35, vcc
  0a40: v_cmp_gt_f32_e32 vcc, v23, v32
  0a44: v_cndmask_b32_e64 v35, 0, -1, vcc
  0a4c: v_cmpx_eq_u32_e32 v34, v35
  0a50: s_cbranch_execz 0x168                                ; -> L_0ff4
  0a54: v_rcp_f32_e32 v25, v25
  0a58: s_load_dwordx8 s[24:31], s[48:49], 0xa0
  0a60: v_rcp_f32_e32 v26, v26
  0a64: v_rcp_f32_e32 v27, v27
  0a68: v_mul_legacy_f32_e32 v18, v18, v25
  0a6c: v_rcp_f32_e32 v28, v28
  0a70: v_mul_legacy_f32_e32 v20, v20, v26
  0a74: v_rcp_f32_e32 v29, v29
  0a78: v_max3_f32 v18, v18, -1.0, v20
  0a80: v_mul_legacy_f32_e32 v20, v21, v27
  0a84: s_waitcnt lgkmcnt(0)
  0a88: s_lshr_b32 s0, s25, 30
  0a8c: s_lshl_b32 s1, s26, 2
  0a90: v_rcp_f32_e32 v30, v30
  0a94: v_mul_legacy_f32_e32 v21, v22, v28
  0a98: s_bfe_u32 s2, s26, 0x10000e
  0aa0: s_or_b32 s1, s0, s1
  0aa4: s_add_i32 s0, s2, 1
  0aa8: v_rcp_f32_e32 v32, v32
  0aac: v_max3_f32 v18, v18, v20, v21
  0ab4: v_mul_legacy_f32_e32 v20, s8, v14
  0ab8: v_mul_legacy_f32_e32 v14, s9, v14
  0abc: v_mul_legacy_f32_e32 v19, v19, v29
  0ac0: v_rcp_f32_e32 v31, v31
  0ac4: v_mul_legacy_f32_e32 v21, v24, v30
  0ac8: v_fma_f32 v22, v12, s12, v20
  0ad0: v_fmac_f32_e32 v20, s12, v11
  0ad4: s_and_b32 s2, s1, 0xffff
  0adc: v_mul_legacy_f32_e32 v23, v23, v32
  0ae0: v_max3_f32 v18, v18, v19, v21
  0ae8: v_mul_legacy_f32_e32 v19, s8, v13
  0aec: v_mul_legacy_f32_e32 v21, s9, v13
  0af0: s_bfe_u32 s1, s27, 0x4000c
  0af8: v_mul_legacy_f32_e32 v13, v17, v31
  0afc: v_fma_f32 v17, v12, s13, v14
  0b04: v_fma_f32 v24, v12, s12, v19
  0b0c: v_fma_f32 v12, v12, s13, v21
  0b14: v_fmac_f32_e32 v14, s13, v11
  0b18: v_max3_f32 v13, v18, v13, v23
  0b20: v_fma_f32 v18, v16, s16, v22
  0b28: v_fma_f32 v23, v16, s17, v17
  0b30: v_fma_f32 v33, v16, s17, v12
  0b38: v_fmac_f32_e32 v19, s12, v11
  0b3c: v_fmac_f32_e32 v21, s13, v11
  0b40: v_add_f32_e32 v18, s20, v18
  0b44: v_add_f32_e32 v23, s21, v23
  0b48: v_add_f32_e32 v33, s21, v33
  0b4c: v_fma_f32 v11, v16, s16, v20
  0b54: v_fmac_f32_e32 v22, s16, v15
  0b58: v_mul_legacy_f32_e32 v18, v18, v25
  0b5c: v_mul_legacy_f32_e32 v23, v23, v25
  0b60: v_fma_f32 v25, v16, s16, v24
  0b68: v_add_f32_e32 v11, s20, v11
  0b6c: v_fmac_f32_e32 v17, s17, v15
  0b70: v_fmac_f32_e32 v24, s16, v15
  0b74: v_fmac_f32_e32 v12, s17, v15
  0b78: v_add_f32_e32 v25, s20, v25
  0b7c: v_mul_legacy_f32_e32 v11, v11, v27
  0b80: v_add_f32_e32 v22, s20, v22
  0b84: v_add_f32_e32 v17, s21, v17
  0b88: v_add_f32_e32 v24, s20, v24
  0b8c: v_mul_legacy_f32_e32 v25, v25, v26
  0b90: v_mul_legacy_f32_e32 v26, v33, v26
  0b94: v_fma_f32 v33, v16, s17, v14
  0b9c: v_add_f32_e32 v12, s21, v12
  0ba0: v_fmac_f32_e32 v20, s16, v15
  0ba4: v_fmac_f32_e32 v14, s17, v15
  0ba8: v_mul_legacy_f32_e32 v22, v22, v29
  0bac: v_add_f32_e32 v33, s21, v33
  0bb0: v_mul_legacy_f32_e32 v17, v17, v29
  0bb4: v_add_f32_e32 v20, s20, v20
  0bb8: v_add_f32_e32 v14, s21, v14
  0bbc: v_mul_legacy_f32_e32 v24, v24, v30
  0bc0: v_mul_legacy_f32_e32 v27, v33, v27
  0bc4: v_fma_f32 v33, v16, s16, v19
  0bcc: v_fma_f32 v16, v16, s17, v21
  0bd4: v_fmac_f32_e32 v19, s16, v15
  0bd8: v_fmac_f32_e32 v21, s17, v15
  0bdc: v_max3_f32 v15, v23, -1.0, v26
  0be4: v_add_f32_e32 v33, s20, v33
  0be8: v_add_f32_e32 v16, s21, v16
  0bec: v_min3_f32 v23, v23, 1.0, v26
  0bf4: v_add_f32_e32 v21, s21, v21
  0bf8: v_add_f32_e32 v19, s20, v19
  0bfc: v_mul_legacy_f32_e32 v33, v33, v28
  0c00: v_mul_legacy_f32_e32 v16, v16, v28
  0c04: v_min3_f32 v28, v18, 1.0, v25
  0c0c: v_max3_f32 v18, v18, -1.0, v25
  0c14: v_mul_legacy_f32_e32 v12, v12, v30
  0c18: v_mul_legacy_f32_e32 v20, v20, v31
  0c1c: v_max3_f32 v15, v15, v27, v16
  0c24: v_min3_f32 v25, v28, v11, v33
  0c2c: v_max3_f32 v11, v18, v11, v33
  0c34: v_min3_f32 v16, v23, v27, v16
  0c3c: v_mul_legacy_f32_e32 v14, v14, v31
  0c40: v_max3_f32 v15, v15, v17, v12
  0c48: v_mul_legacy_f32_e32 v21, v21, v32
  0c4c: v_min3_f32 v18, v25, v22, v24
  0c54: v_min3_f32 v12, v16, v17, v12
  0c5c: v_mul_legacy_f32_e32 v19, v19, v32
  0c60: v_max3_f32 v22, v11, v22, v24
  0c68: s_add_i32 s2, s2, 1
  0c6c: s_lshr_b32 s0, s0, s1
  0c70: s_lshr_b32 s1, s2, s1
  0c74: v_min3_f32 v12, v12, v14, v21
  0c7c: v_max3_f32 v11, v22, v20, v19
  0c84: v_cvt_f32_i32_e32 v23, s1
  0c88: v_max3_f32 v15, v15, v14, v21
  0c90: v_min3_f32 v16, v18, v20, v19
  0c98: v_cvt_f32_i32_e32 v25, s0
  0c9c: v_max_f32_e32 v12, -1.0, v12
  0ca0: v_cvt_i32_f32_e32 v17, v23
  0ca4: v_min_f32_e32 v19, 1.0, v15
  0ca8: v_max_f32_e32 v14, -1.0, v16
  0cac: v_cvt_i32_f32_e32 v18, v25
  0cb0: v_min_f32_e32 v11, 1.0, v11
  0cb4: v_cvt_f32_i32_e32 v15, v17
  0cb8: v_fma_f32 v17, v19, -0.5, 0.5
  0cc0: v_fma_f32 v14, v14, 0.5, 0.5
  0cc8: v_cvt_f32_i32_e32 v16, v18
  0ccc: v_fma_f32 v18, v11, 0.5, 0.5
  0cd4: v_fma_f32 v19, v12, -0.5, 0.5
  0cdc: v_mul_legacy_f32_e32 v14, v15, v14
  0ce0: v_mul_legacy_f32_e32 v17, v16, v17
  0ce4: v_mul_legacy_f32_e32 v11, v15, v18
  0ce8: v_mul_legacy_f32_e32 v12, v16, v19
  0cec: v_floor_f32_e32 v19, v14
  0cf0: v_floor_f32_e32 v20, v17
  0cf4: v_ceil_f32_e32 v21, v11
  0cf8: v_ceil_f32_e32 v22, v12
  0cfc: v_sub_f32_e32 v11, v21, v19
  0d00: v_sub_f32_e32 v12, v22, v20
  0d04: v_max_f32_e32 v11, v11, v12
  0d08: v_log_f32_e32 v11, v11
  0d0c: v_ceil_f32_e32 v11, v11
  0d10: v_add_f32_e32 v11, -1.0, v11
  0d14: v_max_f32_e32 v17, 0, v11
  0d18: v_add_f32_e32 v11, -1.0, v17
  0d1c: v_max_f32_e32 v11, 0, v11
  0d20: v_exp_f32_e64 v18, -v11
  0d28: v_mul_legacy_f32_e32 v12, v18, v19
  0d2c: v_mul_legacy_f32_e32 v14, v18, v20
  0d30: v_mul_legacy_f32_e32 v23, v18, v21
  0d34: v_mul_legacy_f32_e32 v24, v18, v22
  0d38: v_floor_f32_e32 v12, v12
  0d3c: v_floor_f32_e32 v14, v14
  0d40: v_ceil_f32_e32 v25, v23
  0d44: v_ceil_f32_e32 v26, v24
  0d48: v_cvt_i32_f32_e32 v23, v12
  0d4c: v_cvt_i32_f32_e32 v24, v14
  0d50: v_cvt_i32_f32_e32 v12, v25
  0d54: v_cvt_i32_f32_e32 v14, v26
  0d58: v_sub_nc_u32_e32 v12, v12, v23
  0d5c: v_sub_nc_u32_e32 v14, v14, v24
  0d60: v_cmp_gt_i32_e32 vcc, 5, v12
  0d64: v_cmp_gt_i32_e64 s[0:1], 5, v14
  0d6c: s_and_b64 s[0:1], vcc, s[0:1]
  0d70: s_xor_b64 s[0:1], s[0:1], -1
  0d74: s_and_saveexec_b64 s[0:1], s[0:1]
  0d78: s_cbranch_execz 17                                   ; -> L_0dc0
  0d7c: v_exp_f32_e64 v18, -v17
  0d84: v_mul_legacy_f32_e32 v11, v18, v19
  0d88: v_mul_legacy_f32_e32 v12, v18, v20
  0d8c: v_mul_legacy_f32_e32 v14, v18, v21
  0d90: v_mul_legacy_f32_e32 v19, v18, v22
  0d94: v_floor_f32_e32 v11, v11
  0d98: v_floor_f32_e32 v12, v12
  0d9c: v_ceil_f32_e32 v14, v14
  0da0: v_ceil_f32_e32 v19, v19
  0da4: v_cvt_i32_f32_e32 v23, v11
  0da8: v_cvt_i32_f32_e32 v24, v12
  0dac: v_cvt_i32_f32_e32 v22, v14
  0db0: v_cvt_i32_f32_e32 v14, v19
  0db4: v_mov_b32_e32 v11, v17
  0db8: v_sub_nc_u32_e32 v12, v22, v23
  0dbc: v_sub_nc_u32_e32 v14, v14, v24
L_0dc0:
  0dc0: s_mov_b64 exec, s[0:1]
  0dc4: v_mul_legacy_f32_e32 v15, v18, v15
  0dc8: v_mul_legacy_f32_e32 v16, v18, v16
  0dcc: v_cvt_f32_i32_e32 v17, v23
  0dd0: v_cvt_f32_i32_e32 v18, v24
  0dd4: v_cmp_lt_i32_e32 vcc, 0, v12
  0dd8: v_floor_f32_e32 v15, v15
  0ddc: v_floor_f32_e32 v16, v16
  0de0: v_add_f32_e32 v17, 0.5, v17
  0de4: v_add_f32_e32 v18, 0.5, v18
  0de8: v_cmp_lt_i32_e64 s[2:3], 0, v14
  0df0: v_rcp_f32_e32 v15, v15
  0df4: s_and_b64 s[0:1], vcc, s[2:3]
  0df8: v_rcp_f32_e32 v16, v16
  0dfc: v_mul_legacy_f32_e32 v22, v17, v15
  0e00: v_mov_b32_e32 v17, 1.0
  0e04: v_mul_legacy_f32_e32 v16, v18, v16
  0e08: s_and_saveexec_b64 s[12:13], s[0:1]
  0e0c: s_cbranch_execz 25                                   ; -> L_0e74
  0e10: s_mov_b32 s11, 0
  0e14: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0e1c: s_mov_b32 s9, 0xc00000
  0e24: s_movk_i32 s8, 0x1b6
  0e28: v_cmp_lt_i32_e64 s[4:5], 1, v12
  0e30: image_gather4_l v[17:20], [v22,v16,v11], s[24:31], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0e3c: v_cmp_lt_i32_e64 s[0:1], 1, v14
  0e44: s_and_b64 s[8:9], s[4:5], s[0:1]
  0e48: s_waitcnt vmcnt(0)
  0e4c: v_cndmask_b32_e64 v19, 1.0, v19, s[4:5]
  0e54: v_cndmask_b32_e64 v18, 1.0, v18, s[8:9]
  0e5c: v_cndmask_b32_e64 v17, 1.0, v17, s[0:1]
  0e64: v_min_f32_e32 v17, v17, v18
  0e68: v_min_f32_e32 v18, v19, v20
  0e6c: v_min3_f32 v17, v17, v18, 1.0
L_0e74:
  0e74: s_mov_b64 exec, s[12:13]
  0e78: v_cmp_lt_i32_e64 s[0:1], 2, v12
  0e80: s_and_b64 s[2:3], s[0:1], s[2:3]
  0e84: s_and_saveexec_b64 s[12:13], s[2:3]
  0e88: s_cbranch_execz 26                                   ; -> L_0ef4
  0e8c: v_mov_b32_e32 v21, 2
  0e90: s_mov_b32 s11, 0
  0e94: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0e9c: s_mov_b32 s9, 0xc00000
  0ea4: s_movk_i32 s8, 0x1b6
  0ea8: v_cmp_lt_i32_e64 s[4:5], 3, v12
  0eb0: image_gather4_l_o v[18:21], [v21,v22,v16,v11], s[24:31], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0ebc: v_cmp_lt_i32_e64 s[2:3], 1, v14
  0ec4: s_and_b64 s[8:9], s[4:5], s[2:3]
  0ec8: s_waitcnt vmcnt(0)
  0ecc: v_cndmask_b32_e64 v20, v17, v20, s[4:5]
  0ed4: v_cndmask_b32_e64 v19, v17, v19, s[8:9]
  0edc: v_cndmask_b32_e64 v18, v17, v18, s[2:3]
  0ee4: v_min_f32_e32 v18, v18, v19
  0ee8: v_min_f32_e32 v19, v20, v21
  0eec: v_min3_f32 v17, v17, v18, v19
L_0ef4:
  0ef4: s_mov_b64 exec, s[12:13]
  0ef8: v_cmp_lt_i32_e64 s[2:3], 2, v14
  0f00: s_and_b64 s[4:5], vcc, s[2:3]
  0f04: s_and_saveexec_b64 s[12:13], s[4:5]
  0f08: s_cbranch_execz 25                                   ; -> L_0f70
  0f0c: v_mov_b32_e32 v21, 0x200
  0f14: s_mov_b32 s11, 0
  0f18: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0f20: s_mov_b32 s9, 0xc00000
  0f28: s_movk_i32 s8, 0x1b6
  0f2c: v_cmp_lt_i32_e64 s[4:5], 1, v12
  0f34: image_gather4_l_o v[18:21], [v21,v22,v16,v11], s[24:31], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0f40: v_cmp_lt_i32_e32 vcc, 3, v14
  0f44: s_and_b64 s[8:9], s[4:5], vcc
  0f48: s_waitcnt vmcnt(0)
  0f4c: v_cndmask_b32_e64 v20, v17, v20, s[4:5]
  0f54: v_cndmask_b32_e64 v19, v17, v19, s[8:9]
  0f5c: v_cndmask_b32_e32 v18, v17, v18, vcc
  0f60: v_min_f32_e32 v18, v18, v19
  0f64: v_min_f32_e32 v19, v20, v21
  0f68: v_min3_f32 v17, v17, v18, v19
L_0f70:
  0f70: s_mov_b64 exec, s[12:13]
  0f74: s_and_b64 s[0:1], s[0:1], s[2:3]
  0f78: s_and_saveexec_b64 s[4:5], s[0:1]
  0f7c: s_cbranch_execz 25                                   ; -> L_0fe4
  0f80: v_mov_b32_e32 v21, 0x202
  0f88: s_mov_b32 s3, 0
  0f8c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0f94: s_mov_b32 s1, 0xc00000
  0f9c: s_movk_i32 s0, 0x1b6
  0fa0: v_cmp_lt_i32_e32 vcc, 3, v14
  0fa4: image_gather4_l_o v[18:21], [v21,v22,v16,v11], s[24:31], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0fb0: v_cmp_lt_i32_e64 s[0:1], 3, v12
  0fb8: s_and_b64 s[2:3], s[0:1], vcc
  0fbc: s_waitcnt vmcnt(0)
  0fc0: v_cndmask_b32_e64 v11, v17, v20, s[0:1]
  0fc8: v_cndmask_b32_e64 v12, v17, v19, s[2:3]
  0fd0: v_cndmask_b32_e32 v14, v17, v18, vcc
  0fd4: v_min_f32_e32 v11, v11, v21
  0fd8: v_min_f32_e32 v12, v14, v12
  0fdc: v_min3_f32 v17, v17, v12, v11
L_0fe4:
  0fe4: s_mov_b64 exec, s[4:5]
  0fe8: v_cmp_ge_f32_e32 vcc, v13, v17
  0fec: v_cndmask_b32_e64 v33, 0, -1, vcc
L_0ff4:
  0ff4: s_mov_b64 exec, s[14:15]
  0ff8: v_cmp_eq_u32_e32 vcc, -1, v33
  0ffc: v_cndmask_b32_e64 v17, 0, 1, vcc
L_1004:
  1004: v_mov_b32_e32 v18, v17
L_1008:
  1008: s_mov_b64 exec, s[56:57]
  100c: v_cmpx_ne_u32_e32 0, v18
  1010: s_cbranch_execz 0x34f                                ; -> L_1d50
  1014: v_sub_f32_e64 v12, s40, s77
  101c: v_sub_f32_e64 v11, s42, s79
  1024: s_cmp_eq_u32 s55, 0
  1028: s_cbranch_scc1 22                                    ; -> L_1084
  102c: s_lshl_b32 s0, s55, 5
  1030: v_sub_f32_e64 v5, s78, s41
  1038: s_load_dwordx8 s[0:7], s[6:7], s0
  1040: v_rcp_f32_e32 v13, v12
  1044: v_subrev_f32_e32 v14, s41, v9
  1048: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1050: s_mov_b32 s9, 0xc00000
  1058: s_movk_i32 s8, 0x92
  105c: v_rcp_f32_e32 v5, v5
  1060: s_mov_b32 s11, 0
  1064: v_mul_legacy_f32_e32 v13, v10, v13
  1068: v_mul_legacy_f32_e32 v14, v14, v5
  106c: s_waitcnt lgkmcnt(0)
  1070: image_sample_lz v5, v[13:14], s[0:7], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1078: s_waitcnt vmcnt(0)
  107c: v_fma_f32 v5, v5, v11, s79
L_1084:
  1084: v_mul_legacy_f32_e32 v10, v9, v9
  1088: v_sub_f32_e64 v13, s41, s78
  1090: s_buffer_load_dwordx4 s[4:7], s[32:35], 0xe4
  1098: s_buffer_load_dwordx4 s[12:15], s[32:35], 0xf0
  10a0: s_load_dwordx4 s[0:3], s[48:49], 64
  10a8: v_fmac_f32_e32 v10, v8, v8
  10ac: v_max3_f32 v13, v12, v13, v11
  10b4: s_waitcnt lgkmcnt(0)
  10b8: s_buffer_load_dword s7, s[44:47], 84
  10c0: s_buffer_load_dwordx4 s[8:11], s[32:35], 0xb0
  10c8: s_cmp_eq_u32 s72, 0
  10cc: v_fmac_f32_e32 v10, v5, v5
  10d0: v_rcp_f32_e32 v13, v13
  10d4: v_mul_legacy_f32_e32 v12, v5, v5
  10d8: s_cselect_b64 s[16:17], exec, 0
  10dc: s_and_b64 vcc, exec, s[16:17]
  10e0: v_sqrt_f32_e32 v14, v10
  10e4: v_mul_legacy_f32_e32 v10, v11, v13
  10e8: v_sub_f32_e64 v13, s5, s4
  10f0: v_mul_legacy_f32_e32 v15, s14, v9
  10f4: v_rcp_f32_e32 v16, s12
  10f8: s_buffer_load_dword s2, s[0:3], 72
  1100: v_max_f32_e32 v17, 0x38d1b717, v14                   ; 0x38d1b717=0.0001f
  1108: v_mul_legacy_f32_e32 v11, s15, v5
  110c: v_fmac_f32_e32 v15, s13, v8
  1110: v_rcp_f32_e32 v13, v13
  1114: v_fmac_f32_e32 v15, s15, v5
  1118: v_rcp_f32_e32 v19, v17
  111c: v_mul_legacy_f32_e32 v15, v15, v16
  1120: v_and_b32_e32 v18, 0x7fffffff, v13
  1128: s_mov_b32 null, 0
  112c: v_cmp_class_f32_e64 s[0:1], v13, 0x204
  1138: v_med3_f32 v15, v15, 0, 1.0
  1140: v_mul_legacy_f32_e32 v16, v9, v19
  1144: v_cndmask_b32_e64 v9, v13, v18, s[0:1]
  114c: v_mul_legacy_f32_e32 v21, v8, v19
  1150: v_fma_f32 v13, v5, v19, -1.0
  1158: v_mul_legacy_f32_e32 v17, v5, v19
  115c: v_mul_legacy_f32_e32 v18, v10, v16
  1160: s_waitcnt lgkmcnt(0)
  1164: s_mov_b32 s1, s8
  1168: v_mul_legacy_f32_e32 v19, v10, v21
  116c: v_fma_f32 v23, v10, v13, 1.0
  1174: v_mul_legacy_f32_e64 v13, s2, s7
  117c: v_mul_legacy_f32_e32 v16, v16, v18
  1180: v_mul_legacy_f32_e32 v13, s53, v13
  1184: v_fmac_f32_e32 v16, v21, v19
  1188: v_rcp_f32_e32 v8, v13
  118c: v_fmac_f32_e32 v16, v17, v23
  1190: v_sub_f32_e64 v16, 1.0, |v16|
  1198: v_fma_f32 v15, v15, v16, -s4
  11a0: v_mul_legacy_f32_e64 v15, v9, v15 clamp
  11a8: v_fma_f32 v15, s6, v15, 1.0 mul:2
  11b0: v_mul_legacy_f32_e32 v14, v14, v15
  11b4: v_mul_legacy_f32_e32 v14, s52, v14
  11b8: v_mul_legacy_f32_e32 v8, v14, v8
  11bc: v_cvt_i32_f32_e32 v8, v8
  11c0: v_cvt_f32_i32_e32 v8, v8
  11c4: v_log_f32_e32 v8, v8
  11c8: v_cvt_u32_f32_e32 v8, v8
  11cc: s_cbranch_vccnz 3                                    ; -> L_11dc
  11d0: s_cmp_lt_u32 s50, 0xc000000
  11d8: s_cselect_b32 s1, s9, s10
L_11dc:
  11dc: s_add_i32 s0, s59, -3
  11e0: v_mov_b32_e32 v20, v0
  11e4: v_med3_u32 v8, v8, s1, s0
  11ec: v_mov_b32_e32 v21, v1
  11f0: v_mov_b32_e32 v15, s59
  11f4: v_mov_b32_e32 v27, -1
  11f8: s_mov_b64 s[0:1], exec
  11fc: v_cmpx_eq_u32_e32 0, v7
  1200: s_cbranch_execz 25                                   ; -> L_1268
  1204: s_cmp_le_u32 s70, s59
  1208: s_cbranch_scc1 5                                     ; -> L_1220
  120c: s_sub_i32 s2, s71, s50
  1210: s_and_b32 s2, s2, 31
  1214: v_ashrrev_i32_e32 v20, s2, v0
  1218: v_ashrrev_i32_e32 v21, s2, v1
  121c: s_branch 10                                          ; -> L_1248
L_1220:
  1220: v_mov_b32_e32 v7, s59
  1224: v_mov_b32_e32 v21, v1
  1228: v_mov_b32_e32 v20, v0
  122c: s_cmp_ge_u32 s70, s59
  1230: s_cbranch_scc1 6                                     ; -> L_124c
  1234: s_sub_i32 s2, s50, s71
  1238: s_and_b32 s2, s2, 31
  123c: v_lshlrev_b32_e32 v20, s2, v0
  1240: v_lshlrev_b32_e32 v21, s2, v1
  1244: s_nop 0
L_1248:
  1248: v_mov_b32_e32 v7, s70
L_124c:
  124c: v_readfirstlane_b32 s2, v7
  1250: s_lshl_b32 s3, s2, 16
  1254: v_mov_b32_e32 v15, s2
  1258: s_bfe_u32 s3, s61, s3
  125c: s_cmp_eq_u32 s3, 0
  1260: s_cselect_b32 s3, -1, 0
  1264: v_mov_b32_e32 v27, s3
L_1268:
  1268: s_mov_b64 exec, s[0:1]
  126c: v_mov_b32_e32 v25, v0
  1270: v_mov_b32_e32 v19, v1
  1274: v_mov_b32_e32 v14, s59
  1278: v_mov_b32_e32 v26, 1
  127c: s_add_i32 s2, s64, -1
  1280: s_mov_b64 s[0:1], exec
  1284: v_cmpx_eq_u32_e32 s2, v0
  1288: s_cbranch_execz 27                                   ; -> L_12f8
  128c: s_cmp_le_u32 s68, s59
  1290: s_cbranch_scc1 6                                     ; -> L_12ac
  1294: s_sub_i32 s3, s69, s50
  1298: v_mov_b32_e32 v7, s68
  129c: s_and_b32 s3, s3, 31
  12a0: s_ashr_i32 s2, s2, s3
  12a4: v_ashrrev_i32_e32 v19, s3, v1
  12a8: s_branch 11                                          ; -> L_12d8
L_12ac:
  12ac: s_cmp_ge_u32 s68, s59
  12b0: s_cbranch_scc1 6                                     ; -> L_12cc
  12b4: s_sub_i32 s3, s50, s69
  12b8: v_mov_b32_e32 v7, s68
  12bc: s_and_b32 s3, s3, 31
  12c0: v_lshlrev_b32_e32 v19, s3, v1
  12c4: s_lshl_b32 s2, s2, s3
  12c8: s_branch 3                                           ; -> L_12d8
L_12cc:
  12cc: v_mov_b32_e32 v7, s59
  12d0: v_mov_b32_e32 v19, v1
  12d4: s_nop 0
L_12d8:
  12d8: v_mov_b32_e32 v25, s2
  12dc: v_readfirstlane_b32 s2, v7
  12e0: s_lshl_b32 s3, s2, 16
  12e4: v_mov_b32_e32 v14, s2
  12e8: s_bfe_u32 s3, s60, s3
  12ec: s_cmp_eq_u32 s3, 0
  12f0: s_cselect_b32 s3, 1, 0
  12f4: v_mov_b32_e32 v26, s3
L_12f8:
  12f8: s_mov_b64 exec, s[0:1]
  12fc: v_mov_b32_e32 v17, v0
  1300: v_mov_b32_e32 v18, v1
  1304: v_mov_b32_e32 v7, s59
  1308: v_mov_b32_e32 v24, -1
  130c: s_mov_b64 s[0:1], exec
  1310: v_cmpx_eq_u32_e32 0, v6
  1314: s_cbranch_execz 24                                   ; -> L_1378
  1318: s_cmp_le_u32 s66, s59
  131c: s_cbranch_scc1 5                                     ; -> L_1334
  1320: s_sub_i32 s2, s94, s50
  1324: s_and_b32 s2, s2, 31
  1328: v_ashrrev_i32_e32 v17, s2, v0
  132c: v_ashrrev_i32_e32 v18, s2, v1
  1330: s_branch 9                                           ; -> L_1358
L_1334:
  1334: v_mov_b32_e32 v6, s59
  1338: v_mov_b32_e32 v18, v1
  133c: v_mov_b32_e32 v17, v0
  1340: s_cmp_ge_u32 s66, s59
  1344: s_cbranch_scc1 5                                     ; -> L_135c
  1348: s_sub_i32 s2, s50, s94
  134c: s_and_b32 s2, s2, 31
  1350: v_lshlrev_b32_e32 v17, s2, v0
  1354: v_lshlrev_b32_e32 v18, s2, v1
L_1358:
  1358: v_mov_b32_e32 v6, s66
L_135c:
  135c: v_readfirstlane_b32 s2, v6
  1360: s_lshl_b32 s3, s2, 16
  1364: v_mov_b32_e32 v7, s2
  1368: s_bfe_u32 s3, s62, s3
  136c: s_cmp_eq_u32 s3, 0
  1370: s_cselect_b32 s3, -1, 0
  1374: v_mov_b32_e32 v24, s3
L_1378:
  1378: s_mov_b64 exec, s[0:1]
  137c: v_mov_b32_e32 v16, v0
  1380: v_mov_b32_e32 v22, v1
  1384: v_mov_b32_e32 v6, s59
  1388: v_mov_b32_e32 v23, 1
  138c: s_add_i32 s2, s63, -1
  1390: s_mov_b64 s[0:1], exec
  1394: v_cmpx_eq_u32_e32 s2, v1
  1398: s_cbranch_execz 26                                   ; -> L_1404
  139c: s_cmp_le_u32 s95, s59
  13a0: s_cbranch_scc1 5                                     ; -> L_13b8
  13a4: s_sub_i32 s3, s65, s50
  13a8: s_and_b32 s3, s3, 31
  13ac: s_ashr_i32 s2, s2, s3
  13b0: v_ashrrev_i32_e32 v16, s3, v0
  13b4: s_branch 6                                           ; -> L_13d0
L_13b8:
  13b8: s_cmp_ge_u32 s95, s59
  13bc: s_cbranch_scc1 7                                     ; -> L_13dc
  13c0: s_sub_i32 s3, s50, s65
  13c4: s_and_b32 s3, s3, 31
  13c8: v_lshlrev_b32_e32 v16, s3, v0
  13cc: s_lshl_b32 s2, s2, s3
L_13d0:
  13d0: v_mov_b32_e32 v22, s2
  13d4: v_mov_b32_e32 v6, s95
  13d8: s_branch 3                                           ; -> L_13e8
L_13dc:
  13dc: v_mov_b32_e32 v6, s59
  13e0: v_mov_b32_e32 v22, s2
  13e4: v_mov_b32_e32 v16, v0
L_13e8:
  13e8: v_readfirstlane_b32 s2, v6
  13ec: s_lshl_b32 s3, s2, 16
  13f0: v_mov_b32_e32 v6, s2
  13f4: s_bfe_u32 s3, s54, s3
  13f8: s_cmp_eq_u32 s3, 0
  13fc: s_cselect_b32 s3, 1, 0
  1400: v_mov_b32_e32 v23, s3
L_1404:
  1404: s_mov_b64 exec, s[0:1]
  1408: v_add_nc_u32_e32 v20, v20, v27
  140c: v_lshlrev_b32_e64 v27, v15, 1
  1414: v_cvt_f32_i32_e32 v21, v21
  1418: v_rcp_f32_e32 v32, s12
  141c: v_add_nc_u32_e32 v15, -3, v15
  1420: v_cvt_f32_i32_e32 v20, v20
  1424: v_cvt_f32_u32_e32 v27, v27
  1428: v_add_f32_e32 v21, 0.5, v21
  142c: s_and_b64 vcc, exec, s[16:17]
  1430: s_mov_b32 s0, s8
  1434: v_add_f32_e32 v20, 0.5, v20
  1438: v_fma_f32 v21, v27, v21, -s74
  1440: v_fma_f32 v20, v27, v20, -s73
  1448: v_fma_f32 v21, s53, v21, s78
  1450: v_fma_f32 v20, s53, v20, s77
  1458: v_fma_f32 v27, v21, v21, v12
  1460: v_fmac_f32_e32 v27, v20, v20
  1464: v_sqrt_f32_e32 v27, v27
  1468: v_max_f32_e32 v28, 0x38d1b717, v27                   ; 0x38d1b717=0.0001f
  1470: v_rcp_f32_e32 v28, v28
  1474: v_mul_legacy_f32_e32 v29, v21, v28
  1478: v_mul_legacy_f32_e32 v30, v20, v28
  147c: v_fma_f32 v21, s14, v21, v11
  1484: v_fma_f32 v33, v5, v28, -1.0
  148c: v_mul_legacy_f32_e32 v31, v10, v29
  1490: v_mul_legacy_f32_e32 v34, v10, v30
  1494: v_fmac_f32_e32 v21, s13, v20
  1498: v_mul_legacy_f32_e32 v20, v5, v28
  149c: v_fma_f32 v28, v10, v33, 1.0
  14a4: v_mul_legacy_f32_e32 v29, v29, v31
  14a8: v_mul_legacy_f32_e32 v21, v21, v32
  14ac: v_fmac_f32_e32 v29, v30, v34
  14b0: v_fmac_f32_e32 v29, v20, v28
  14b4: v_med3_f32 v20, v21, 0, 1.0
  14bc: v_sub_f32_e64 v21, 1.0, |v29|
  14c4: v_fma_f32 v20, v20, v21, -s4
  14cc: v_rcp_f32_e32 v21, v13
  14d0: v_mul_legacy_f32_e64 v20, v9, v20 clamp
  14d8: v_fma_f32 v20, s6, v20, 1.0 mul:2
  14e0: v_mul_legacy_f32_e32 v20, v27, v20
  14e4: v_mul_legacy_f32_e32 v20, s52, v20
  14e8: v_mul_legacy_f32_e32 v20, v20, v21
  14ec: v_cvt_i32_f32_e32 v20, v20
  14f0: v_cvt_f32_i32_e32 v20, v20
  14f4: v_log_f32_e32 v20, v20
  14f8: v_cvt_u32_f32_e32 v20, v20
  14fc: s_cbranch_vccnz 3                                    ; -> L_150c
  1500: s_cmp_lt_u32 s50, 0xc000000
  1508: s_cselect_b32 s0, s9, s10
L_150c:
  150c: v_add_nc_u32_e32 v21, v25, v26
  1510: v_lshlrev_b32_e64 v25, v14, 1
  1518: v_cvt_f32_i32_e32 v19, v19
  151c: v_rcp_f32_e32 v30, s12
  1520: v_med3_u32 v15, v20, s0, v15
  1528: v_cvt_f32_i32_e32 v21, v21
  152c: v_cvt_f32_u32_e32 v25, v25
  1530: v_add_f32_e32 v19, 0.5, v19
  1534: v_add_nc_u32_e32 v14, -3, v14
  1538: s_and_b64 vcc, exec, s[16:17]
  153c: v_add_f32_e32 v21, 0.5, v21
  1540: s_mov_b32 s0, s8
  1544: v_fma_f32 v19, v25, v19, -s74
  154c: v_fma_f32 v21, v25, v21, -s73
  1554: v_fma_f32 v19, s53, v19, s78
  155c: v_fma_f32 v21, s53, v21, s77
  1564: v_fma_f32 v25, v19, v19, v12
  156c: v_fmac_f32_e32 v25, v21, v21
  1570: v_sqrt_f32_e32 v25, v25
  1574: v_max_f32_e32 v26, 0x38d1b717, v25                   ; 0x38d1b717=0.0001f
  157c: v_rcp_f32_e32 v26, v26
  1580: v_mul_legacy_f32_e32 v27, v19, v26
  1584: v_mul_legacy_f32_e32 v28, v21, v26
  1588: v_fma_f32 v19, s14, v19, v11
  1590: v_fma_f32 v31, v5, v26, -1.0
  1598: v_mul_legacy_f32_e32 v29, v10, v27
  159c: v_mul_legacy_f32_e32 v32, v10, v28
  15a0: v_fmac_f32_e32 v19, s13, v21
  15a4: v_mul_legacy_f32_e32 v21, v5, v26
  15a8: v_fma_f32 v26, v10, v31, 1.0
  15b0: v_mul_legacy_f32_e32 v27, v27, v29
  15b4: v_mul_legacy_f32_e32 v19, v19, v30
  15b8: v_fmac_f32_e32 v27, v28, v32
  15bc: v_med3_f32 v19, v19, 0, 1.0
  15c4: v_fmac_f32_e32 v27, v21, v26
  15c8: v_sub_f32_e64 v21, 1.0, |v27|
  15d0: v_fma_f32 v19, v19, v21, -s4
  15d8: v_rcp_f32_e32 v21, v13
  15dc: v_mul_legacy_f32_e64 v19, v9, v19 clamp
  15e4: v_fma_f32 v19, s6, v19, 1.0 mul:2
  15ec: v_mul_legacy_f32_e32 v19, v25, v19
  15f0: v_mul_legacy_f32_e32 v19, s52, v19
  15f4: v_mul_legacy_f32_e32 v19, v19, v21
  15f8: v_cvt_i32_f32_e32 v19, v19
  15fc: v_cvt_f32_i32_e32 v19, v19
  1600: v_log_f32_e32 v19, v19
  1604: v_cvt_u32_f32_e32 v19, v19
  1608: s_cbranch_vccnz 3                                    ; -> L_1618
  160c: s_cmp_lt_u32 s50, 0xc000000
  1614: s_cselect_b32 s0, s9, s10
L_1618:
  1618: v_add_nc_u32_e32 v18, v18, v24
  161c: v_lshlrev_b32_e64 v20, v7, 1
  1624: v_cvt_f32_i32_e32 v17, v17
  1628: v_rcp_f32_e32 v27, s12
  162c: v_med3_u32 v14, v19, s0, v14
  1634: v_cvt_f32_i32_e32 v18, v18
  1638: v_cvt_f32_u32_e32 v20, v20
  163c: v_add_f32_e32 v17, 0.5, v17
  1640: v_add_nc_u32_e32 v7, -3, v7
  1644: s_and_b64 vcc, exec, s[16:17]
  1648: v_add_f32_e32 v18, 0.5, v18
  164c: s_mov_b32 s0, s8
  1650: v_fma_f32 v17, v20, v17, -s73
  1658: v_fma_f32 v18, v20, v18, -s74
  1660: v_fma_f32 v17, s53, v17, s77
  1668: v_fma_f32 v18, s53, v18, s78
  1670: v_fma_f32 v20, v18, v18, v12
  1678: v_fmac_f32_e32 v20, v17, v17
  167c: v_sqrt_f32_e32 v20, v20
  1680: v_max_f32_e32 v21, 0x38d1b717, v20                   ; 0x38d1b717=0.0001f
  1688: v_rcp_f32_e32 v21, v21
  168c: v_mul_legacy_f32_e32 v24, v18, v21
  1690: v_mul_legacy_f32_e32 v25, v17, v21
  1694: v_fma_f32 v18, s14, v18, v11
  169c: v_fma_f32 v28, v5, v21, -1.0
  16a4: v_mul_legacy_f32_e32 v26, v10, v24
  16a8: v_mul_legacy_f32_e32 v29, v10, v25
  16ac: v_fmac_f32_e32 v18, s13, v17
  16b0: v_mul_legacy_f32_e32 v17, v5, v21
  16b4: v_fma_f32 v21, v10, v28, 1.0
  16bc: v_mul_legacy_f32_e32 v24, v24, v26
  16c0: v_mul_legacy_f32_e32 v18, v18, v27
  16c4: v_fmac_f32_e32 v24, v25, v29
  16c8: v_fmac_f32_e32 v24, v17, v21
  16cc: v_med3_f32 v17, v18, 0, 1.0
  16d4: v_sub_f32_e64 v18, 1.0, |v24|
  16dc: v_fma_f32 v18, v17, v18, -s4
  16e4: v_mul_legacy_f32_e64 v17, v9, v18 clamp
  16ec: v_rcp_f32_e32 v18, v13
  16f0: v_fma_f32 v17, s6, v17, 1.0 mul:2
  16f8: v_mul_legacy_f32_e32 v17, v20, v17
  16fc: v_mul_legacy_f32_e32 v17, s52, v17
  1700: v_mul_legacy_f32_e32 v17, v17, v18
  1704: v_cvt_i32_f32_e32 v17, v17
  1708: v_cvt_f32_i32_e32 v17, v17
  170c: v_log_f32_e32 v17, v17
  1710: v_cvt_u32_f32_e32 v17, v17
  1714: s_cbranch_vccnz 3                                    ; -> L_1724
  1718: s_cmp_lt_u32 s50, 0xc000000
  1720: s_cselect_b32 s0, s9, s10
L_1724:
  1724: v_add_nc_u32_e32 v18, v22, v23
  1728: v_lshlrev_b32_e64 v19, v6, 1
  1730: v_cvt_f32_i32_e32 v16, v16
  1734: v_rcp_f32_e32 v23, s12
  1738: v_add_nc_u32_e32 v6, -3, v6
  173c: v_cvt_f32_i32_e32 v18, v18
  1740: v_cvt_f32_u32_e32 v19, v19
  1744: v_add_f32_e32 v16, 0.5, v16
  1748: s_and_b64 vcc, exec, s[16:17]
  174c: v_add_f32_e32 v18, 0.5, v18
  1750: v_fma_f32 v16, v19, v16, -s73
  1758: v_fma_f32 v18, v19, v18, -s74
  1760: v_fma_f32 v16, s53, v16, s77
  1768: v_fma_f32 v18, s53, v18, s78
  1770: v_fmac_f32_e32 v12, v18, v18
  1774: v_fmac_f32_e32 v11, s14, v18
  1778: v_fmac_f32_e32 v12, v16, v16
  177c: v_fmac_f32_e32 v11, s13, v16
  1780: v_sqrt_f32_e32 v12, v12
  1784: v_mul_legacy_f32_e32 v11, v11, v23
  1788: v_max_f32_e32 v19, 0x38d1b717, v12                   ; 0x38d1b717=0.0001f
  1790: v_rcp_f32_e32 v19, v19
  1794: v_mul_legacy_f32_e32 v20, v18, v19
  1798: v_mul_legacy_f32_e32 v21, v16, v19
  179c: v_fma_f32 v18, v5, v19, -1.0
  17a4: v_mul_legacy_f32_e32 v5, v5, v19
  17a8: v_mul_legacy_f32_e32 v22, v10, v20
  17ac: v_mul_legacy_f32_e32 v24, v10, v21
  17b0: v_fma_f32 v10, v10, v18, 1.0
  17b8: v_mul_legacy_f32_e32 v20, v20, v22
  17bc: v_fmac_f32_e32 v20, v21, v24
  17c0: v_fmac_f32_e32 v20, v5, v10
  17c4: v_med3_f32 v5, v11, 0, 1.0
  17cc: v_sub_f32_e64 v10, 1.0, |v20|
  17d4: v_fma_f32 v11, v5, v10, -s4
  17dc: v_mul_legacy_f32_e64 v5, v9, v11 clamp
  17e4: v_rcp_f32_e32 v11, v13
  17e8: v_fma_f32 v5, s6, v5, 1.0 mul:2
  17f0: v_mul_legacy_f32_e32 v5, v12, v5
  17f4: v_mul_legacy_f32_e32 v5, s52, v5
  17f8: v_mul_legacy_f32_e32 v5, v5, v11
  17fc: v_cvt_i32_f32_e32 v5, v5
  1800: v_cvt_f32_i32_e32 v5, v5
  1804: v_log_f32_e32 v9, v5
  1808: v_med3_u32 v5, v17, s0, v7
  1810: v_cvt_u32_f32_e32 v7, v9
  1814: s_cbranch_vccnz 3                                    ; -> L_1824
  1818: s_cmp_lt_u32 s50, 0xc000000
  1820: s_cselect_b32 s8, s9, s10
L_1824:
  1824: v_add_nc_u32_e32 v16, 3, v8
  1828: v_lshlrev_b32_e32 v10, s59, v0
  182c: v_add_lshl_u32 v13, v0, 1, s59
  1834: v_lshlrev_b32_e32 v23, s59, v1
  1838: v_add_lshl_u32 v17, v1, 1, s59
  1840: v_lshlrev_b32_e64 v9, v16, 1
  1848: v_ashrrev_i32_e32 v11, v16, v10
  184c: v_ashrrev_i32_e32 v10, v16, v13
  1850: v_lshrrev_b32_e64 v0, v16, s61
  1858: v_ashrrev_i32_e32 v13, v16, v23
  185c: v_add3_u32 v18, s60, v9, -1
  1864: v_add3_u32 v19, s54, v9, -1
  186c: v_lshrrev_b32_e64 v22, v16, s62
  1874: v_cmp_gt_u32_e64 s[0:1], v10, v0
  187c: v_lshrrev_b32_e32 v9, v16, v18
  1880: v_lshrrev_b32_e32 v19, v16, v19
  1884: v_ashrrev_i32_e32 v16, v16, v17
  1888: v_cmp_lt_u32_e32 vcc, v11, v9
  188c: v_cmp_lt_u32_e64 s[2:3], v13, v19
  1894: v_cmp_gt_u32_e64 s[4:5], v16, v22
  189c: s_and_b64 s[0:1], s[0:1], vcc
  18a0: s_and_b64 s[0:1], s[2:3], s[0:1]
  18a4: s_and_b64 s[0:1], s[4:5], s[0:1]
  18a8: s_and_saveexec_b64 s[0:1], s[0:1]
  18ac: s_cbranch_execz 0x128                                ; -> L_1d50
  18b0: v_med3_u32 v6, v7, s8, v6
  18b8: v_sub_nc_u32_e32 v5, v5, v8
  18bc: v_sub_nc_u32_e32 v7, v14, v8
  18c0: s_load_dwordx4 s[0:3], s[48:49], 0xc0
  18c8: v_max_u32_e32 v0, v0, v11
  18cc: v_sub_nc_u32_e32 v6, v6, v8
  18d0: v_med3_i32 v14, v5, 0, 3
  18d8: v_min_u32_e32 v11, v9, v10
  18dc: v_max_u32_e32 v1, v22, v13
  18e0: v_min_u32_e32 v10, v19, v16
  18e4: v_med3_i32 v5, v6, 0, 3
  18ec: v_sub_nc_u32_e32 v9, v15, v8
  18f0: v_med3_i32 v7, v7, 0, 3
  18f8: v_sub_nc_u32_e32 v6, v10, v1
  18fc: v_lshlrev_b32_e32 v12, 6, v5
  1900: v_sub_nc_u32_e32 v5, v11, v0
  1904: v_med3_i32 v9, v9, 0, 3
  190c: v_lshlrev_b32_e32 v7, 2, v7
  1910: v_lshl_or_b32 v14, v14, 4, v12
  1918: v_mul_lo_u32 v12, v6, v5
  1920: v_or3_b32 v7, v14, v7, v9
  1928: s_or_saveexec_b64 s[4:5], -1
  192c: v_cndmask_b32_e64 v2, 0, v12, s[4:5]
  1934: v_add_nc_u32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  193c: v_add_nc_u32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  1944: v_add_nc_u32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  194c: v_add_nc_u32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1954: v_permlanex16_b32 v3, v2, 0, 0
  195c: v_add_nc_u32_e32 v2, v3, v2
  1960: v_readlane_b32 s6, v2, 32
  1968: v_add_nc_u32_e32 v2, s6, v2
  196c: v_readlane_b32 s6, v2, 0
  1974: s_mov_b64 exec, s[4:5]
  1978: v_mbcnt_lo_u32_b32 v9, -1, 0
  1980: s_ff1_i32_b64 s7, exec
  1984: s_mov_b64 s[4:5], exec
  1988: v_mbcnt_hi_u32_b32 v13, -1, v9
  1990: v_mov_b32_e32 v9, 0
  1994: v_cmpx_eq_i32_e32 s7, v13
  1998: s_cbranch_execz 5                                    ; -> L_19b0
  199c: v_mov_b32_e32 v9, s6
  19a0: s_waitcnt lgkmcnt(0)
  19a4: s_nop 0
  19a8: buffer_atomic_add v9, off, s[0:3], 0 offset:68 glc
L_19b0:
  19b0: s_mov_b64 exec, s[4:5]
  19b4: s_waitcnt vmcnt(0)
  19b8: v_readfirstlane_b32 s6, v9
  19bc: s_or_saveexec_b64 s[4:5], -1
  19c0: v_cndmask_b32_e64 v2, 0, v12, s[4:5]
  19c8: v_mov_b32_e32 v3, v2
  19cc: v_add_nc_u32_dpp v3, v3, v3 row_shr:1 row_mask:0xf bank_mask:0xf bound_ctrl:1
  19d4: v_add_nc_u32_dpp v3, v3, v3 row_shr:2 row_mask:0xf bank_mask:0xf
  19dc: v_add_nc_u32_dpp v3, v3, v3 row_shr:4 row_mask:0xf bank_mask:0xf
  19e4: v_add_nc_u32_dpp v3, v3, v3 row_shr:8 row_mask:0xf bank_mask:0xf
  19ec: s_mov_b32 exec_lo, 0xffff0000
  19f4: s_mov_b32 exec_hi, 0xffff0000
  19fc: v_permlanex16_b32 v4, v3, -1, -1 op_sel:[1,0]
  1a04: v_add_nc_u32_e32 v3, v4, v3
  1a08: v_readlane_b32 s7, v3, 31
  1a10: s_mov_b32 exec_lo, 0
  1a14: s_mov_b32 exec_hi, -1
  1a18: v_add_nc_u32_e32 v3, s7, v3
  1a1c: s_mov_b32 exec_lo, -1
  1a20: s_mov_b32 exec_hi, -1
  1a24: v_sub_nc_u32_e32 v3, v3, v2
  1a28: s_mov_b64 exec, s[4:5]
  1a2c: s_buffer_load_dword s4, s[32:35], 12
  1a34: v_mov_b32_e32 v9, v3
  1a38: v_add_nc_u32_e32 v9, s6, v9
  1a3c: s_waitcnt lgkmcnt(0)
  1a40: v_cmpx_gt_u32_e32 s4, v9
  1a44: s_cbranch_execz 0xc2                                 ; -> L_1d50
  1a48: s_buffer_load_dword s5, s[32:35], 0xe0
  1a50: s_waitcnt lgkmcnt(0)
  1a54: s_cmp_eq_u32 s5, 0
  1a58: s_cbranch_scc1 0xbd                                  ; -> L_1d50
  1a5c: v_add_nc_u32_e32 v12, v9, v12
  1a60: v_min_u32_e32 v12, s4, v12
  1a64: v_sub_nc_u32_e32 v23, v12, v9
  1a68: s_or_saveexec_b64 s[4:5], -1
  1a6c: v_cndmask_b32_e64 v2, 0, v23, s[4:5]
  1a74: v_add_nc_u32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  1a7c: v_add_nc_u32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  1a84: v_add_nc_u32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  1a8c: v_add_nc_u32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1a94: v_permlanex16_b32 v3, v2, 0, 0
  1a9c: v_add_nc_u32_e32 v2, v3, v2
  1aa0: v_readlane_b32 s6, v2, 32
  1aa8: v_add_nc_u32_e32 v2, s6, v2
  1aac: v_readlane_b32 s6, v2, 0
  1ab4: s_mov_b64 exec, s[4:5]
  1ab8: v_mbcnt_lo_u32_b32 v13, -1, 0
  1ac0: s_ff1_i32_b64 s7, exec
  1ac4: s_mov_b64 s[4:5], exec
  1ac8: v_mbcnt_hi_u32_b32 v13, -1, v13
  1ad0: v_cmpx_eq_i32_e32 s7, v13
  1ad4: s_cbranch_execz 5                                    ; -> L_1aec
  1ad8: v_mov_b32_e32 v13, s6
  1adc: s_nop 0
  1ae0: s_nop 0
  1ae4: buffer_atomic_add v13, off, s[0:3], 0 offset:4
L_1aec:
  1aec: s_mov_b64 exec, s[4:5]
  1af0: v_nop
  1af4: s_load_dwordx4 s[0:3], s[48:49], 0xe0
  1afc: v_add_nc_u32_e32 v13, 63, v23
  1b00: v_lshrrev_b32_e32 v13, 6, v13
  1b04: s_or_saveexec_b64 s[4:5], -1
  1b08: v_cndmask_b32_e64 v2, 0, v13, s[4:5]
  1b10: v_add_nc_u32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  1b18: v_add_nc_u32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  1b20: v_add_nc_u32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  1b28: v_add_nc_u32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1b30: v_permlanex16_b32 v3, v2, 0, 0
  1b38: v_add_nc_u32_e32 v2, v3, v2
  1b3c: v_readlane_b32 s6, v2, 32
  1b44: v_add_nc_u32_e32 v2, s6, v2
  1b48: v_readlane_b32 s6, v2, 0
  1b50: s_mov_b64 exec, s[4:5]
  1b54: v_mbcnt_lo_u32_b32 v13, -1, 0
  1b5c: s_ff1_i32_b64 s7, exec
  1b60: s_mov_b64 s[4:5], exec
  1b64: v_mbcnt_hi_u32_b32 v13, -1, v13
  1b6c: v_cmpx_eq_i32_e32 s7, v13
  1b70: s_cbranch_execz 5                                    ; -> L_1b88
  1b74: v_mov_b32_e32 v13, s6
  1b78: s_waitcnt lgkmcnt(0)
  1b7c: s_nop 0
  1b80: buffer_atomic_add v13, off, s[0:3], 0
L_1b88:
  1b88: s_mov_b64 exec, s[4:5]
  1b8c: s_or_saveexec_b64 s[4:5], -1
  1b90: v_cndmask_b32_e64 v2, 0, v23, s[4:5]
  1b98: v_add_nc_u32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  1ba0: v_add_nc_u32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  1ba8: v_add_nc_u32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  1bb0: v_add_nc_u32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1bb8: v_permlanex16_b32 v3, v2, 0, 0
  1bc0: v_add_nc_u32_e32 v2, v3, v2
  1bc4: v_readlane_b32 s6, v2, 32
  1bcc: v_add_nc_u32_e32 v2, s6, v2
  1bd0: v_readlane_b32 s6, v2, 0
  1bd8: s_mov_b64 exec, s[4:5]
  1bdc: v_mbcnt_lo_u32_b32 v13, -1, 0
  1be4: s_ff1_i32_b64 s7, exec
  1be8: s_mov_b64 s[4:5], exec
  1bec: v_mbcnt_hi_u32_b32 v13, -1, v13
  1bf4: v_cmpx_eq_i32_e32 s7, v13
  1bf8: s_cbranch_execz 5                                    ; -> L_1c10
  1bfc: v_mov_b32_e32 v13, s6
  1c00: s_waitcnt lgkmcnt(0)
  1c04: s_nop 0
  1c08: buffer_atomic_add v13, off, s[0:3], 0 offset:32
L_1c10:
  1c10: s_mov_b64 exec, s[4:5]
  1c14: v_cmpx_ne_u32_e32 v11, v0
  1c18: s_cbranch_execz 77                                   ; -> L_1d50
  1c1c: s_load_dwordx4 s[4:7], s[48:49], 0x100
  1c24: v_lshlrev_b32_e32 v8, 26, v8
  1c28: s_waitcnt lgkmcnt(0)
  1c2c: s_and_b32 s0, s58, 0x3fff
  1c34: v_add_nc_u32_e32 v22, -1, v11
  1c38: v_add_nc_u32_e32 v13, -1, v10
  1c3c: v_cmp_ne_u32_e32 vcc, v10, v1
  1c40: v_and_b32_e32 v14, 0x3c000000, v8                    ; 0x3c000000=0.0078125f
  1c48: v_mov_b32_e32 v8, 0
  1c4c: s_mov_b32 s16, 0
  1c50: s_mov_b64 s[2:3], exec
  1c54: v_or_b32_e32 v10, s0, v14
  1c58: s_branch 3                                           ; -> L_1c68
  1c5c: s_nop 0
L_1c60:
  1c60: s_and_b64 exec, s[0:1], s[2:3]
  1c64: s_nop 0
L_1c68:
  1c68: s_and_saveexec_b64 s[8:9], vcc
  1c6c: s_cbranch_execz 50                                   ; -> L_1d38
  1c70: v_add_nc_u32_e32 v15, s16, v0
  1c74: s_cmp_eq_u32 s16, 0
  1c78: s_mov_b64 s[10:11], exec
  1c7c: s_mov_b64 s[12:13], exec
  1c80: s_mov_b32 s17, 0
  1c84: v_cmp_eq_u32_e64 s[0:1], v15, v22
  1c8c: v_lshlrev_b32_e32 v15, 16, v15
  1c90: v_cndmask_b32_e64 v14, 0, 12, s[0:1]
  1c98: s_cselect_b32 s0, 3, 0
  1c9c: v_or_b32_e32 v14, s0, v14
  1ca0: s_branch 3                                           ; -> L_1cb0
  1ca4: s_nop 0
L_1ca8:
  1ca8: s_and_b64 exec, s[0:1], s[12:13]
  1cac: s_nop 0
L_1cb0:
  1cb0: s_mov_b64 s[14:15], exec
  1cb4: v_cmpx_lt_u32_e32 v8, v23
  1cb8: s_cbranch_execz 25                                   ; -> L_1d20
  1cbc: s_nop 0
  1cc0: v_add_nc_u32_e32 v16, s17, v1
  1cc4: s_cmp_eq_u32 s17, 0
  1cc8: v_add_nc_u32_e32 v20, v8, v9
  1ccc: v_add_nc_u32_e32 v8, 1, v8
  1cd0: v_mov_b32_e32 v18, 0
  1cd4: v_cmp_eq_u32_e64 s[0:1], v16, v13
  1cdc: v_and_or_b32 v16, v16, 0x1fffffff, v15
  1ce8: v_mov_b32_e32 v19, 0
  1cec: v_cndmask_b32_e64 v17, 0, 0xc0, s[0:1]
  1cf8: s_cselect_b32 s0, 48, 0
  1cfc: v_or3_b32 v17, v14, s0, v17
  1d04: v_and_b32_e32 v17, v17, v7
  1d08: v_lshlrev_b32_e32 v17, 14, v17
  1d0c: v_and_or_b32 v17, v17, 0x3fc000, v10
  1d18: buffer_store_format_xyzw v[16:19], v20, s[4:7], 0 idxen
L_1d20:
  1d20: s_mov_b64 exec, s[14:15]
  1d24: s_add_i32 s17, s17, 1
  1d28: s_mov_b64 s[0:1], exec
  1d2c: v_cmpx_eq_u32_e32 s17, v6
  1d30: s_andn2_b64 s[12:13], s[12:13], exec
  1d34: s_cbranch_scc1 -36                                   ; -> L_1ca8
L_1d38:
  1d38: s_mov_b64 exec, s[8:9]
  1d3c: s_add_i32 s16, s16, 1
  1d40: s_mov_b64 s[0:1], exec
  1d44: v_cmpx_eq_u32_e32 s16, v5
  1d48: s_andn2_b64 s[2:3], s[2:3], exec
  1d4c: s_cbranch_scc1 -60                                   ; -> L_1c60
L_1d50:
  1d50: s_endpgm
