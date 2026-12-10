; ============================================================================
; SHADER: water_shading:CS_TransmissionVolumetricsTemporal_Tiled_60c4612a_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xc98 (2864B, header) | INSNS: 540 | BAD: 0 | CONST_POOL: 96B
; ----------------------------------------------------------------------------
; USED RESOURCES (17 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg=101 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x098 (152) reg=102 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=430 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 13 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=427 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=426 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=412 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=424 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=421 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=423 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=410 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 57 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 53 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg=  5 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=19 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=158 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=377 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=61 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=45 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=116 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=43 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=115 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=430 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=13 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=422 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=427 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=426 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=432 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=412 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=424 tbl_off=0x038
;   slot= 2 type=constants      sgpr=s6..s6 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s68, s5
  0008: s_mov_b32 s69, 0
  000c: s_load_dwordx4 s[0:3], s[68:69], null
  0014: s_load_dwordx4 s[56:59], s[68:69], 0x1c0
  001c: s_waitcnt lgkmcnt(0)
  0020: s_buffer_load_dwordx4 s[60:63], s[56:59], 16
  0028: s_buffer_load_dword s5, s[56:59], 48
  0030: s_waitcnt lgkmcnt(0)
  0034: v_cvt_u32_f32_e32 v3, s61
  0038: v_cmp_lt_f32_e64 s[8:9], s60, s5
  0040: v_cndmask_b32_e64 v2, 2, 1, s[8:9]
  0048: v_readfirstlane_b32 s8, v2
  004c: s_mul_i32 s9, s8, s8
  0050: v_cvt_f32_u32_e32 v2, s9
  0054: s_sub_i32 s11, 0, s9
  0058: v_rcp_iflag_f32_e32 v2, v2
  005c: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  0064: v_cvt_u32_f32_e32 v2, v2
  0068: v_readfirstlane_b32 s10, v2
  006c: s_mul_i32 s11, s11, s10
  0070: s_mul_hi_u32 s11, s10, s11
  0074: s_add_i32 s10, s10, s11
  0078: s_mul_hi_u32 s10, s7, s10
  007c: s_mul_i32 s11, s10, s9
  0080: s_sub_i32 s7, s7, s11
  0084: s_add_i32 s11, s10, 1
  0088: s_cmp_le_u32 s9, s7
  008c: s_cselect_b32 s10, s11, s10
  0090: s_sub_i32 s11, s7, s9
  0094: s_cmp_le_u32 s9, s7
  0098: s_cselect_b32 s7, s11, s7
  009c: s_add_i32 s11, s10, 1
  00a0: s_cmp_le_u32 s9, s7
  00a4: s_cselect_b32 s10, s11, s10
  00a8: v_mov_b32_e32 v2, s10
  00ac: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  00b4: s_waitcnt vmcnt(0)
  00b8: v_readfirstlane_b32 s0, v2
  00bc: s_and_b32 s3, s0, 0xffff
  00c4: s_lshr_b32 s2, s0, 16
  00c8: s_sub_i32 s0, s7, s9
  00cc: s_cmp_le_u32 s9, s7
  00d0: s_cselect_b32 s7, s0, s7
  00d4: v_cmp_nlt_f32_e64 s[0:1], s60, s5
  00dc: s_add_i32 s8, s8, -1
  00e0: s_and_b32 s8, s7, s8
  00e4: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
  00ec: s_lshl_b32 s0, s8, 3
  00f0: s_add_i32 s0, s0, s3
  00f4: v_lshrrev_b32_e64 v2, v2, s7
  00fc: v_add_nc_u32_e32 v0, s0, v0
  0100: v_lshlrev_b32_e32 v2, 3, v2
  0104: v_add_nc_u32_e32 v2, s2, v2
  0108: v_add_nc_u32_e32 v1, v2, v1
  010c: v_cvt_u32_f32_e32 v2, s60
  0110: v_cmp_le_u32_e64 s[0:1], v3, v1
  0118: v_cmp_le_u32_e32 vcc, v2, v0
  011c: s_or_b64 s[0:1], vcc, s[0:1]
  0120: s_xor_b64 s[0:1], s[0:1], -1
  0124: s_and_saveexec_b64 s[0:1], s[0:1]
  0128: s_cbranch_execz 0x27f                                ; -> L_0b28
  012c: s_load_dwordx8 s[24:31], s[68:69], 0x160
  0134: s_load_dwordx8 s[32:39], s[68:69], 0x180
  013c: s_load_dwordx8 s[8:15], s[68:69], 0xc0
  0144: s_load_dwordx8 s[40:47], s[68:69], 0x140
  014c: v_cvt_f32_u32_e32 v2, v0
  0150: v_cvt_f32_u32_e32 v3, v1
  0154: s_movk_i32 s0, 0x92
  0158: s_mov_b32 s1, 0xc00000
  0160: s_brev_b32 s2, 40
  0164: v_add_f32_e32 v2, 0.5, v2
  0168: v_add_f32_e32 v3, 0.5, v3
  016c: s_mov_b32 s3, 0
  0170: s_cmp_eq_u32 s6, 0
  0174: v_mul_f32_e32 v16, s62, v2
  0178: v_mul_f32_e32 v17, s63, v3
  017c: s_waitcnt lgkmcnt(0)
  0180: image_gather4_lz v[7:10], v[16:17], s[40:47], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0188: image_gather4_lz v[18:21], v[16:17], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0190: v_nop
  0194: s_cselect_b64 s[0:1], exec, 0
  0198: s_waitcnt vmcnt(1)
  019c: v_max3_f32 v3, v7, v8, v9
  01a4: v_max_f32_e32 v2, v3, v10
  01a8: s_waitcnt vmcnt(0)
  01ac: v_max3_f32 v3, v18, v19, v20
  01b4: v_max_f32_e32 v3, v3, v21
  01b8: v_cmp_gt_f32_e32 vcc, v2, v3
  01bc: s_xor_b64 s[0:1], s[0:1], vcc
  01c0: s_and_saveexec_b64 s[0:1], s[0:1]
  01c4: s_cbranch_execz 42                                   ; -> L_0270
  01c8: s_buffer_load_dword s2, s[56:59], 0xec
  01d0: s_waitcnt lgkmcnt(0)
  01d4: s_cmp_eq_u32 s2, 0
  01d8: s_cbranch_scc1 31                                    ; -> L_0258
  01dc: v_med3_f32 v2, 0, 0, 0x477f8000                      ; 0x477f8000=65408f
  01e8: v_max3_f32 v3, 0x37800000, v2, v2                    ; 0x37800000=1.525879e-05f
  01f4: v_max_f32_e32 v3, v3, v2
  01f8: v_readfirstlane_b32 s2, v3
  01fc: s_add_i32 s2, s2, 0x7804000
  0204: s_and_b32 s3, s2, 0x7f800000
  020c: v_add_f32_e32 v2, s3, v2
  0210: s_lshl_b32 s3, s3, 4
  0214: s_add_i32 s3, s3, 0x10000000                         ; 0x10000000=f16(0,0.00048828)
  021c: v_readfirstlane_b32 s2, v2
  0220: s_lshl_b32 s6, s2, 18
  0224: s_lshl_b32 s5, s2, 9
  0228: s_or_b32 s3, s6, s3
  022c: s_and_b32 s2, s2, 0x1ff
  0234: s_or_b32 s3, s3, s5
  0238: s_or_b32 s2, s3, s2
  023c: v_mov_b32_e32 v2, s2
  0240: v_mov_b32_e32 v3, s2
  0244: v_mov_b32_e32 v4, s2
  0248: v_mov_b32_e32 v5, s2
  024c: image_store v[2:5], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0254: s_branch 6                                           ; -> L_0270
L_0258:
  0258: v_mov_b32_e32 v2, 0
  025c: v_mov_b32_e32 v3, 0
  0260: v_mov_b32_e32 v4, 0
  0264: v_mov_b32_e32 v5, 0
  0268: image_store v[2:5], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0270:
  0270: s_andn2_b64 exec, s[0:1], exec
  0274: s_cbranch_execz 0x22c                                ; -> L_0b28
  0278: v_cndmask_b32_e32 v6, v18, v7, vcc
  027c: v_cndmask_b32_e32 v8, v19, v8, vcc
  0280: v_cndmask_b32_e32 v7, v20, v9, vcc
  0284: v_cndmask_b32_e32 v9, v21, v10, vcc
  0288: v_cmp_eq_f32_e32 vcc, 0, v6
  028c: v_cmp_eq_f32_e64 s[0:1], 0, v8
  0294: v_cmp_eq_f32_e64 s[2:3], 0, v7
  029c: v_cmp_eq_f32_e64 s[6:7], 0, v9
  02a4: s_and_b64 s[0:1], vcc, s[0:1]
  02a8: s_and_b64 s[0:1], s[2:3], s[0:1]
  02ac: s_and_b64 s[0:1], s[6:7], s[0:1]
  02b0: s_and_saveexec_b64 s[0:1], s[0:1]
  02b4: s_cbranch_execz 42                                   ; -> L_0360
  02b8: s_buffer_load_dword s2, s[56:59], 0xec
  02c0: s_waitcnt lgkmcnt(0)
  02c4: s_cmp_eq_u32 s2, 0
  02c8: s_cbranch_scc1 31                                    ; -> L_0348
  02cc: v_med3_f32 v2, 0, 0, 0x477f8000                      ; 0x477f8000=65408f
  02d8: v_max3_f32 v3, 0x37800000, v2, v2                    ; 0x37800000=1.525879e-05f
  02e4: v_max_f32_e32 v3, v3, v2
  02e8: v_readfirstlane_b32 s2, v3
  02ec: s_add_i32 s2, s2, 0x7804000
  02f4: s_and_b32 s3, s2, 0x7f800000
  02fc: v_add_f32_e32 v2, s3, v2
  0300: s_lshl_b32 s3, s3, 4
  0304: s_add_i32 s3, s3, 0x10000000                         ; 0x10000000=f16(0,0.00048828)
  030c: v_readfirstlane_b32 s2, v2
  0310: s_lshl_b32 s6, s2, 18
  0314: s_lshl_b32 s5, s2, 9
  0318: s_or_b32 s3, s6, s3
  031c: s_and_b32 s2, s2, 0x1ff
  0324: s_or_b32 s3, s3, s5
  0328: s_or_b32 s2, s3, s2
  032c: v_mov_b32_e32 v2, s2
  0330: v_mov_b32_e32 v3, s2
  0334: v_mov_b32_e32 v4, s2
  0338: v_mov_b32_e32 v5, s2
  033c: image_store v[2:5], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0344: s_branch 6                                           ; -> L_0360
L_0348:
  0348: v_mov_b32_e32 v2, 0
  034c: v_mov_b32_e32 v3, 0
  0350: v_mov_b32_e32 v4, 0
  0354: v_mov_b32_e32 v5, 0
  0358: image_store v[2:5], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0360:
  0360: s_andn2_b64 exec, s[0:1], exec
  0364: s_cbranch_execz 0x1f0                                ; -> L_0b28
  0368: s_load_dwordx8 s[8:15], s[68:69], 0x120
  0370: s_load_dwordx8 s[16:23], s[68:69], 0x100
  0378: s_load_dwordx8 s[40:47], s[68:69], 0x80
  0380: s_load_dwordx4 s[0:3], s[68:69], 32
  0388: v_min3_f32 v7, v6, v8, v7
  0390: v_sub_f32_e32 v5, 1.0, v17
  0394: v_fma_f32 v14, v16, 2.0, -1.0
  039c: v_cvt_i32_f32_e32 v18, s60
  03a0: v_cvt_i32_f32_e32 v19, s61
  03a4: v_min_f32_e32 v7, v7, v9
  03a8: v_fma_f32 v13, v5, 2.0, -1.0
  03b0: s_mov_b32 s5, 0
  03b4: s_waitcnt lgkmcnt(0)
  03b8: image_load v11, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  03c0: image_load v[2:4], v[0:1], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  03c8: image_load v10, v[0:1], s[40:47] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  03d0: s_buffer_load_dwordx8 s[48:55], s[0:3], 8
  03d8: s_buffer_load_dwordx4 s[64:67], s[0:3], 40
  03e0: s_load_dwordx4 s[0:3], s[68:69], 0x1a0
  03e8: s_getpc_b64 s[6:7]
  03ec: s_add_u32 s6, s6, 0x768
  03f4: s_addc_u32 s7, s7, 0
  03f8: s_waitcnt lgkmcnt(0)
  03fc: v_add_f32_e64 v8, s49, 1.0
  0404: v_fma_f32 v15, s54, v13, s55
  040c: v_fma_f32 v16, v13, s65, s66
  0414: v_sub_f32_e32 v7, v8, v7
  0418: v_fmac_f32_e32 v15, s53, v14
  041c: v_fmac_f32_e32 v16, s64, v14
  0420: s_mov_b32 s53, 0
  0424: v_rcp_f32_e32 v5, v7
  0428: v_mul_legacy_f32_e32 v17, s48, v5
  042c: v_mul_legacy_f32_e32 v15, v15, v17
  0430: s_waitcnt vmcnt(2)
  0434: v_max_f32_e32 v7, 0x3727c5ac, v11                    ; 0x3727c5ac=1e-05f
  043c: s_waitcnt vmcnt(1)
  0440: v_mov_b32_e32 v5, v3
  0444: v_mov_b32_e32 v6, v2
  0448: v_mov_b32_e32 v8, v3
  044c: v_mov_b32_e32 v9, v2
  0450: v_rcp_f32_e32 v20, v7
  0454: v_mov_b32_e32 v7, v4
  0458: v_mov_b32_e32 v12, v4
  045c: s_nop 0
L_0460:
  0460: s_lshl_b32 s48, s53, 1
  0464: s_ashr_i32 s49, s48, 31
  0468: s_lshl_b64 s[54:55], s[48:49], 2
  046c: s_add_u32 s54, s54, s6
  0470: s_addc_u32 s55, s55, s7
  0474: s_load_dwordx2 s[64:65], s[54:55], null
  047c: s_mov_b64 s[54:55], exec
  0480: s_waitcnt lgkmcnt(0)
  0484: v_add_nc_u32_e32 v21, s64, v0
  0488: v_add_nc_u32_e32 v22, s65, v1
  048c: v_med3_i32 v21, v21, 0, v18
  0494: v_med3_i32 v22, v22, 0, v19
  049c: image_load v23, v[21:22], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  04a4: image_load v24, v[21:22], s[40:47] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  04ac: s_waitcnt vmcnt(1)
  04b0: v_sub_f32_e32 v23, v11, v23
  04b4: v_mul_legacy_f32_e64 v25, |v23|, v20
  04bc: v_fmac_f32_e64 v25, |v23|, v20
  04c4: v_sub_f32_e64 v23, 1.0, v25 clamp
  04cc: s_waitcnt vmcnt(0)
  04d0: v_mul_legacy_f32_e32 v23, v23, v24
  04d4: v_cmpx_lt_f32_e32 0, v23
  04d8: s_cbranch_execz 23                                   ; -> L_0538
  04dc: s_nop 0
  04e0: s_nop 0
  04e4: s_nop 0
  04e8: s_nop 0
  04ec: image_load v[21:23], v[21:22], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  04f4: v_cvt_f32_i32_e32 v24, s65
  04f8: v_cvt_f32_i32_e32 v25, s64
  04fc: v_fma_f32 v24, v24, v24, 1.0
  0504: v_fmac_f32_e32 v24, v25, v25
  0508: v_add_f32_e32 v10, v24, v10
  050c: s_waitcnt vmcnt(0)
  0510: v_fmac_f32_e32 v12, v24, v23
  0514: v_fmac_f32_e32 v3, v24, v22
  0518: v_fmac_f32_e32 v2, v24, v21
  051c: v_max_f32_e32 v4, v4, v23
  0520: v_max_f32_e32 v5, v5, v22
  0524: v_max_f32_e32 v6, v6, v21
  0528: v_min_f32_e32 v7, v7, v23
  052c: v_min_f32_e32 v8, v8, v22
  0530: v_min_f32_e32 v9, v9, v21
  0534: s_nop 0
L_0538:
  0538: s_mov_b64 exec, s[54:55]
  053c: s_add_i32 s48, s48, 2
  0540: s_ashr_i32 s49, s48, 31
  0544: s_lshl_b64 s[48:49], s[48:49], 2
  0548: s_add_u32 s48, s48, s6
  054c: s_addc_u32 s49, s49, s7
  0550: s_load_dwordx2 s[54:55], s[48:49], null
  0558: s_mov_b64 s[48:49], exec
  055c: s_waitcnt lgkmcnt(0)
  0560: v_add_nc_u32_e32 v21, s54, v0
  0564: v_add_nc_u32_e32 v22, s55, v1
  0568: v_med3_i32 v21, v21, 0, v18
  0570: v_med3_i32 v22, v22, 0, v19
  0578: image_load v23, v[21:22], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0580: image_load v24, v[21:22], s[40:47] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  0588: s_waitcnt vmcnt(1)
  058c: v_sub_f32_e32 v23, v11, v23
  0590: v_mul_legacy_f32_e64 v25, |v23|, v20
  0598: v_fmac_f32_e64 v25, |v23|, v20
  05a0: v_sub_f32_e64 v23, 1.0, v25 clamp
  05a8: s_waitcnt vmcnt(0)
  05ac: v_mul_legacy_f32_e32 v23, v23, v24
  05b0: v_cmpx_lt_f32_e32 0, v23
  05b4: s_cbranch_execz 22                                   ; -> L_0610
  05b8: s_nop 0
  05bc: s_nop 0
  05c0: s_nop 0
  05c4: image_load v[21:23], v[21:22], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  05cc: v_cvt_f32_i32_e32 v24, s55
  05d0: v_cvt_f32_i32_e32 v25, s54
  05d4: v_fma_f32 v24, v24, v24, 1.0
  05dc: v_fmac_f32_e32 v24, v25, v25
  05e0: v_add_f32_e32 v10, v24, v10
  05e4: s_waitcnt vmcnt(0)
  05e8: v_fmac_f32_e32 v12, v24, v23
  05ec: v_fmac_f32_e32 v3, v24, v22
  05f0: v_fmac_f32_e32 v2, v24, v21
  05f4: v_max_f32_e32 v4, v4, v23
  05f8: v_max_f32_e32 v5, v5, v22
  05fc: v_max_f32_e32 v6, v6, v21
  0600: v_min_f32_e32 v7, v7, v23
  0604: v_min_f32_e32 v8, v8, v22
  0608: v_min_f32_e32 v9, v9, v21
  060c: s_nop 0
L_0610:
  0610: s_mov_b64 exec, s[48:49]
  0614: s_add_i32 s48, s53, 1
  0618: s_add_i32 s53, s48, 1
  061c: s_cmp_eq_u32 s53, 8
  0620: s_cbranch_scc0 -113                                  ; -> L_0460
  0624: s_buffer_load_dwordx16 s[8:23], s[0:3], 0x1a0
  062c: v_fma_f32 v11, s51, v13, s52
  0634: v_cmp_lt_f32_e32 vcc, 0, v10
  0638: v_fmac_f32_e32 v11, s50, v14
  063c: v_mul_legacy_f32_e32 v14, v16, v17
  0640: v_mul_legacy_f32_e32 v11, v11, v17
  0644: s_waitcnt lgkmcnt(0)
  0648: v_mul_legacy_f32_e32 v13, s11, v11
  064c: v_mul_legacy_f32_e32 v16, s8, v11
  0650: v_mul_legacy_f32_e32 v17, s9, v11
  0654: v_fmac_f32_e32 v13, s15, v15
  0658: v_fmac_f32_e32 v16, s12, v15
  065c: v_fmac_f32_e32 v17, s13, v15
  0660: v_fmac_f32_e32 v13, s19, v14
  0664: v_fmac_f32_e32 v16, s16, v14
  0668: v_fmac_f32_e32 v17, s17, v14
  066c: v_add_f32_e32 v13, s23, v13
  0670: v_add_f32_e32 v14, s20, v16
  0674: v_add_f32_e32 v11, s21, v17
  0678: v_rcp_f32_e32 v17, v10
  067c: v_rcp_f32_e32 v13, v13
  0680: v_mul_legacy_f32_e32 v15, v12, v17
  0684: v_mul_legacy_f32_e32 v19, v2, v17
  0688: v_mul_legacy_f32_e32 v18, v3, v17
  068c: v_mul_legacy_f32_e32 v14, v14, v13
  0690: v_mul_legacy_f32_e32 v11, v11, v13
  0694: v_cndmask_b32_e32 v10, v2, v19, vcc
  0698: v_cndmask_b32_e32 v12, v12, v15, vcc
  069c: v_fma_f32 v13, v14, 0.5, 0.5
  06a4: v_fma_f32 v14, v11, -0.5, 0.5
  06ac: v_cndmask_b32_e32 v11, v3, v18, vcc
  06b0: s_mov_b32 null, 0
  06b4: v_cmp_lt_f32_e64 s[0:1], 0, v13
  06bc: v_cmp_lt_f32_e64 s[2:3], 0, v14
  06c4: s_and_b64 s[0:1], s[0:1], s[2:3]
  06c8: s_and_saveexec_b64 s[16:17], s[0:1]
  06cc: s_cbranch_execz 0xe9                                 ; -> L_0a74
  06d0: v_cmp_gt_f32_e32 vcc, 1.0, v13
  06d4: v_cmp_gt_f32_e64 s[0:1], 1.0, v14
  06dc: s_and_b64 s[0:1], vcc, s[0:1]
  06e0: s_and_saveexec_b64 s[18:19], s[0:1]
  06e4: s_cbranch_execz 0xe3                                 ; -> L_0a74
  06e8: v_fma_f32 v2, v13, s60, -0.5
  06f0: v_fma_f32 v3, v14, s61, -0.5
  06f8: v_fma_f32 v13, v13, s60, 0.5
  0700: s_load_dwordx8 s[8:15], s[68:69], 96
  0708: v_fma_f32 v14, v14, s61, 0.5
  0710: v_mul_legacy_f32_e32 v15, 0x3e000000, v2             ; 0x3e000000=0.125f
  0718: v_mul_legacy_f32_e32 v16, 0x3e000000, v3             ; 0x3e000000=0.125f
  0720: v_mul_legacy_f32_e32 v13, 0x3e000000, v13            ; 0x3e000000=0.125f
  0728: s_movk_i32 s0, 0x92
  072c: v_mul_legacy_f32_e32 v14, 0x3e000000, v14            ; 0x3e000000=0.125f
  0734: v_cvt_u32_f32_e32 v15, v15
  0738: v_cvt_u32_f32_e32 v16, v16
  073c: v_cvt_u32_f32_e32 v13, v13
  0740: s_mov_b32 s1, 0xc00000
  0748: v_cvt_u32_f32_e32 v14, v14
  074c: v_lshrrev_b32_e32 v17, 3, v15
  0750: v_lshrrev_b32_e32 v18, 2, v16
  0754: v_lshrrev_b32_e32 v19, 3, v13
  0758: v_lshlrev_b32_e32 v16, 3, v16
  075c: v_lshrrev_b32_e32 v20, 2, v14
  0760: v_lshlrev_b32_e32 v14, 3, v14
  0764: v_and_b32_e32 v15, 7, v15
  0768: v_and_b32_e32 v13, 7, v13
  076c: s_waitcnt lgkmcnt(0)
  0770: image_load v21, v[17:18], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0778: image_load v18, [v19,v18], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0784: image_load v22, [v17,v20], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0790: image_load v23, v[19:20], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0798: v_floor_f32_e32 v17, v2
  079c: s_load_dwordx8 s[8:15], s[68:69], 0xe0
  07a4: v_floor_f32_e32 v19, v3
  07a8: v_fract_f32_e32 v2, v2
  07ac: v_fract_f32_e32 v3, v3
  07b0: v_add_f32_e32 v17, 1.0, v17
  07b4: v_and_b32_e32 v16, 24, v16
  07b8: v_add_f32_e32 v19, 1.0, v19
  07bc: v_sub_f32_e32 v20, 1.0, v2
  07c0: v_sub_f32_e32 v24, 1.0, v3
  07c4: v_mul_legacy_f32_e32 v26, s62, v17
  07c8: v_or_b32_e32 v17, v16, v15
  07cc: v_and_b32_e32 v14, 24, v14
  07d0: v_or_b32_e32 v16, v16, v13
  07d4: v_mul_legacy_f32_e32 v25, v3, v2
  07d8: v_mul_legacy_f32_e32 v27, s63, v19
  07dc: v_lshlrev_b32_e64 v17, v17, 1
  07e4: v_or_b32_e32 v19, v14, v15
  07e8: v_mul_legacy_f32_e32 v28, v24, v20
  07ec: v_mul_legacy_f32_e32 v2, v24, v2
  07f0: v_mul_legacy_f32_e32 v3, v20, v3
  07f4: v_or_b32_e32 v20, v14, v13
  07f8: v_lshlrev_b32_e64 v24, v16, 1
  0800: s_brev_b32 s2, 40
  0804: s_mov_b32 s3, 0
  0808: v_lshlrev_b32_e64 v29, v19, 1
  0810: v_lshlrev_b32_e64 v30, v20, 1
  0818: s_waitcnt lgkmcnt(0)
  081c: image_gather4_lz v[13:16], [v26,v27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0828: s_waitcnt vmcnt(4)
  082c: v_and_b32_e32 v31, v17, v21
  0830: s_waitcnt vmcnt(3)
  0834: v_and_b32_e32 v32, v24, v18
  0838: image_gather4_lz v[17:20], [v26,v27], s[8:15], s[0:3] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0844: s_waitcnt vmcnt(3)
  0848: v_and_b32_e32 v29, v29, v22
  084c: s_waitcnt vmcnt(2)
  0850: v_and_b32_e32 v30, v30, v23
  0854: image_gather4_lz v[21:24], [v26,v27], s[8:15], s[0:3] dmask:0x4 dim:SQ_RSRC_IMG_2D
  0860: v_cmp_eq_u32_e32 vcc, 0, v31
  0864: v_cmp_eq_u32_e64 s[2:3], 0, v32
  086c: s_waitcnt vmcnt(1)
  0870: v_add_f32_e32 v26, v20, v16
  0874: v_add_f32_e32 v27, v19, v15
  0878: s_waitcnt vmcnt(0)
  087c: v_add_f32_e32 v26, v26, v24
  0880: v_add_f32_e32 v27, v27, v23
  0884: v_cmp_lt_f32_e64 s[0:1], 0, v26
  088c: v_cmp_lt_f32_e64 s[6:7], 0, v27
  0894: v_cndmask_b32_e64 v26, 0, 1.0, s[0:1]
  089c: v_cmp_eq_u32_e64 s[0:1], 0, v29
  08a4: v_add_f32_e32 v29, v17, v13
  08a8: v_cndmask_b32_e64 v27, 0, 1.0, s[6:7]
  08b0: v_mul_legacy_f32_e32 v26, v28, v26
  08b4: v_add_f32_e32 v28, v18, v14
  08b8: v_add_f32_e32 v29, v29, v21
  08bc: v_mul_legacy_f32_e32 v27, v2, v27
  08c0: v_cndmask_b32_e64 v2, v26, 0, vcc
  08c8: v_add_f32_e32 v28, v28, v22
  08cc: v_cmp_lt_f32_e64 s[6:7], 0, v29
  08d4: v_cmp_lt_f32_e64 s[8:9], 0, v2
  08dc: v_cndmask_b32_e64 v29, 0, 1.0, s[6:7]
  08e4: v_cmp_lt_f32_e64 s[6:7], 0, v28
  08ec: v_mul_legacy_f32_e32 v29, v3, v29
  08f0: v_cndmask_b32_e64 v28, 0, 1.0, s[6:7]
  08f8: v_cmp_eq_u32_e64 s[6:7], 0, v30
  0900: v_cndmask_b32_e64 v3, v27, 0, s[2:3]
  0908: v_mul_legacy_f32_e32 v28, v25, v28
  090c: v_cndmask_b32_e64 v25, v29, 0, s[0:1]
  0914: v_cmp_lt_f32_e64 s[10:11], 0, v3
  091c: v_cndmask_b32_e64 v26, v28, 0, s[6:7]
  0924: v_cmp_lt_f32_e64 s[12:13], 0, v25
  092c: s_or_b64 s[8:9], s[8:9], s[10:11]
  0930: v_cmp_lt_f32_e64 s[14:15], 0, v26
  0938: s_or_b64 s[8:9], s[8:9], s[12:13]
  093c: s_or_b64 s[8:9], s[8:9], s[14:15]
  0940: s_and_saveexec_b64 s[20:21], s[8:9]
  0944: s_cbranch_execz 75                                   ; -> L_0a74
  0948: v_cndmask_b32_e64 v15, v15, 0, s[2:3]
  0950: v_cndmask_b32_e64 v16, v16, 0, vcc
  0958: s_load_dwordx4 s[8:11], s[4:5], 0x120
  0960: s_load_dwordx4 s[12:15], s[4:5], 0x260
  0968: v_cndmask_b32_e64 v14, v14, 0, s[6:7]
  0970: v_mul_legacy_f32_e32 v15, v15, v3
  0974: v_cndmask_b32_e64 v19, v19, 0, s[2:3]
  097c: v_cndmask_b32_e64 v23, v23, 0, s[2:3]
  0984: v_cndmask_b32_e64 v13, v13, 0, s[0:1]
  098c: v_cndmask_b32_e64 v20, v20, 0, vcc
  0994: v_fmac_f32_e32 v15, v16, v2
  0998: v_cndmask_b32_e64 v24, v24, 0, vcc
  09a0: v_cndmask_b32_e64 v17, v17, 0, s[0:1]
  09a8: v_cndmask_b32_e64 v21, v21, 0, s[0:1]
  09b0: v_cndmask_b32_e64 v18, v18, 0, s[6:7]
  09b8: v_fmac_f32_e32 v15, v14, v26
  09bc: v_cndmask_b32_e64 v22, v22, 0, s[6:7]
  09c4: v_fmac_f32_e32 v15, v13, v25
  09c8: v_mul_legacy_f32_e32 v13, v19, v3
  09cc: v_mul_legacy_f32_e32 v19, v23, v3
  09d0: s_waitcnt lgkmcnt(0)
  09d4: s_buffer_load_dword s0, s[12:15], null
  09dc: v_fmac_f32_e32 v13, v20, v2
  09e0: v_fmac_f32_e32 v19, v24, v2
  09e4: v_add_f32_e32 v2, v2, v3
  09e8: v_add_f32_e32 v3, v25, v26
  09ec: v_fmac_f32_e32 v13, v18, v26
  09f0: v_fmac_f32_e32 v19, v22, v26
  09f4: v_add_f32_e32 v2, v2, v3
  09f8: v_fmac_f32_e32 v13, v17, v25
  09fc: v_fmac_f32_e32 v19, v21, v25
  0a00: v_rcp_f32_e32 v2, v2
  0a04: v_mul_legacy_f32_e32 v3, v15, v2
  0a08: v_mul_legacy_f32_e32 v13, v13, v2
  0a0c: v_mul_legacy_f32_e32 v2, v19, v2
  0a10: s_waitcnt lgkmcnt(0)
  0a14: v_mul_legacy_f32_e32 v3, s0, v3
  0a18: v_mul_legacy_f32_e32 v13, s0, v13
  0a1c: v_mul_legacy_f32_e32 v2, s0, v2
  0a20: s_buffer_load_dword s0, s[8:11], 4
  0a28: s_waitcnt lgkmcnt(0)
  0a2c: v_mul_legacy_f32_e32 v3, s0, v3
  0a30: v_mul_legacy_f32_e32 v2, s0, v2
  0a34: v_mul_legacy_f32_e32 v15, s0, v13
  0a38: s_buffer_load_dword s0, s[56:59], 0x84
  0a40: v_med3_f32 v3, v3, v9, v6
  0a48: v_med3_f32 v2, v2, v7, v4
  0a50: v_med3_f32 v5, v15, v8, v5
  0a58: v_sub_f32_e32 v3, v3, v10
  0a5c: v_sub_f32_e32 v2, v2, v12
  0a60: v_sub_f32_e32 v4, v5, v11
  0a64: s_waitcnt lgkmcnt(0)
  0a68: v_fmac_f32_e32 v10, s0, v3
  0a6c: v_fmac_f32_e32 v11, s0, v4
  0a70: v_fmac_f32_e32 v12, s0, v2
L_0a74:
  0a74: s_mov_b64 exec, s[16:17]
  0a78: s_buffer_load_dword s0, s[56:59], 0xec
  0a80: s_waitcnt lgkmcnt(0)
  0a84: s_cmp_eq_u32 s0, 0
  0a88: s_cbranch_scc1 36                                    ; -> L_0b1c
  0a8c: v_med3_f32 v2, v10, 0, 0x477f8000                    ; 0x477f8000=65408f
  0a98: v_med3_f32 v3, v11, 0, 0x477f8000                    ; 0x477f8000=65408f
  0aa4: v_med3_f32 v4, v12, 0, 0x477f8000                    ; 0x477f8000=65408f
  0ab0: v_max3_f32 v5, 0x37800000, v2, v3                    ; 0x37800000=1.525879e-05f
  0abc: v_max_f32_e32 v5, v5, v4
  0ac0: v_add_nc_u32_e32 v5, 0x7804000, v5
  0ac8: v_and_b32_e32 v5, 0x7f800000, v5
  0ad0: v_add_f32_e32 v3, v5, v3
  0ad4: v_add_f32_e32 v2, v5, v2
  0ad8: v_add_f32_e32 v4, v5, v4
  0adc: v_lshl_add_u32 v6, v5, 4, 0x10000000                 ; 0x10000000=f16(0,0.00048828)
  0ae8: v_lshlrev_b32_e32 v3, 9, v3
  0aec: v_and_b32_e32 v2, 0x1ff, v2
  0af4: v_lshl_or_b32 v4, v4, 18, v6
  0afc: v_or3_b32 v2, v4, v3, v2
  0b04: v_mov_b32_e32 v3, v2
  0b08: v_mov_b32_e32 v4, v2
  0b0c: v_mov_b32_e32 v5, v2
  0b10: image_store v[2:5], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0b18: s_endpgm
L_0b1c:
  0b1c: v_mov_b32_e32 v13, 0
  0b20: image_store v[10:13], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0b28:
  0b28: s_endpgm
  0b2c: s_endpgm

; === EMBEDDED CONSTANT POOL (96 bytes / 24 dwords) ===
;   +0000: 0x00000000 0x00000001 0x00000000 0x00000001  | f32:          0 1.4013e-45          0 1.4013e-45
;   +0010: 0x00000000 0x00000000 0x00000001 0x00000001  | f32:          0          0 1.4013e-45 1.4013e-45
;   +0020: 0x00000001 0x00000000 0xffffffff 0x00000000  | f32: 1.4013e-45          0 NaN/Inf          0
;   +0030: 0x00000000 0x00000001 0x00000000 0xffffffff  | f32:          0 1.4013e-45          0 NaN/Inf
;   +0040: 0x00000001 0x00000001 0xffffffff 0x00000001  | f32: 1.4013e-45 1.4013e-45 NaN/Inf 1.4013e-45
;   +0050: 0xffffffff 0x00000001 0xffffffff 0xffffffff  | f32: NaN/Inf 1.4013e-45 NaN/Inf NaN/Inf
