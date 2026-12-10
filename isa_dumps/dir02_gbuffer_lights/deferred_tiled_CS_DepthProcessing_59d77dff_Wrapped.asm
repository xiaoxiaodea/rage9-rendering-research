; ============================================================================
; SHADER: deferred_tiled:CS_DepthProcessing_59d77dff_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x15bc (5204B, header) | INSNS: 901 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (17 entries):
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b0 (432) reg=118 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x370 (880) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x3e8 (1000) reg=116 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x548 (1352) reg= 10 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=204 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 36 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 40 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 13 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 41 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 42 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 35 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 30 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=112 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=320 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=158 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=372 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=344 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=204 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=36 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=38 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=40 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=39 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=13 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=41 tbl_off=0x038
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s40, s5
  0008: s_mov_b32 s41, 0
  000c: v_lshl_add_u32 v4, s6, 3, v0
  0014: s_load_dwordx4 s[0:3], s[40:41], 0x180
  001c: v_lshl_add_u32 v5, s7, 3, v1
  0024: s_mov_b32 s5, 0
  0028: s_brev_b32 s18, 40
  002c: v_lshlrev_b32_e32 v28, 1, v4
  0030: s_load_dwordx8 s[8:15], s[4:5], 0xdc0
  0038: v_lshlrev_b32_e32 v29, 1, v5
  003c: s_mov_b32 s17, 0xc00000
  0044: s_movk_i32 s16, 0x92
  0048: v_or_b32_e32 v6, 1, v28
  004c: s_mov_b32 s19, 0
  0050: v_or_b32_e32 v7, 1, v29
  0054: s_mov_b32 s28, 0
  0058: v_cvt_f32_u32_e32 v6, v6
  005c: v_cvt_f32_u32_e32 v7, v7
  0060: s_waitcnt lgkmcnt(0)
  0064: s_buffer_load_dwordx4 s[0:3], s[0:3], null
  006c: s_waitcnt lgkmcnt(0)
  0070: v_mul_legacy_f32_e32 v14, s0, v6
  0074: v_mul_legacy_f32_e32 v15, s1, v7
  0078: v_add_f32_e64 v16, s3, 1.0
  0080: v_fma_f32 v21, v14, 2.0, -1.0
  0088: image_gather4_lz v[10:13], v[14:15], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0090: s_load_dwordx4 s[32:35], s[4:5], 0x2c0
  0098: v_nop
  009c: s_load_dwordx8 s[8:15], s[4:5], 0x6c0
  00a4: v_fma_f32 v17, v15, -2.0, 1.0
  00ac: s_waitcnt lgkmcnt(0)
  00b0: s_buffer_load_dword s0, s[32:35], 0x50c
  00b8: image_gather4_lz v[6:9], v[14:15], s[8:15], s[16:19] dmask:0x2 dim:SQ_RSRC_IMG_2D
  00c0: s_load_dwordx4 s[36:39], s[40:41], null
  00c8: v_nop
  00cc: s_load_dwordx8 s[8:15], s[40:41], 0x120
  00d4: s_waitcnt lgkmcnt(0)
  00d8: s_buffer_load_dwordx4 s[24:27], s[36:39], 16
  00e0: s_buffer_load_dwordx4 s[16:19], s[36:39], 28
  00e8: s_buffer_load_dwordx4 s[20:23], s[36:39], 40
  00f0: s_waitcnt lgkmcnt(0)
  00f4: v_fma_f32 v32, v17, s25, s26
  00fc: v_fma_f32 v31, v17, s17, s18
  0104: v_fma_f32 v30, v17, s21, s22
  010c: v_fmac_f32_e32 v32, s24, v21
  0110: v_fmac_f32_e32 v31, s16, v21
  0114: s_buffer_load_dwordx4 s[16:19], s[32:35], 0x4b0
  011c: v_fmac_f32_e32 v30, s20, v21
  0120: v_mul_legacy_f32_e32 v17, v31, v31
  0124: v_fmac_f32_e32 v17, v32, v32
  0128: v_fmac_f32_e32 v17, v30, v30
  012c: v_rsq_f32_e32 v33, v17
  0130: s_waitcnt vmcnt(1)
  0134: v_sub_f32_e32 v18, v16, v13
  0138: v_sub_f32_e32 v19, v16, v12
  013c: v_sub_f32_e32 v20, v16, v11
  0140: v_sub_f32_e32 v16, v16, v10
  0144: v_rcp_f32_e32 v18, v18
  0148: v_rcp_f32_e32 v20, v20
  014c: v_rcp_f32_e32 v19, v19
  0150: v_mul_legacy_f32_e32 v27, s2, v18
  0154: v_xor_b32_e32 v18, v5, v4
  0158: v_rcp_f32_e32 v16, v16
  015c: v_mul_legacy_f32_e32 v25, s2, v20
  0160: v_mul_legacy_f32_e32 v26, s2, v19
  0164: v_mul_legacy_f32_e32 v24, s2, v16
  0168: v_min3_f32 v23, v25, v26, v27
  0170: v_max3_f32 v19, v25, v26, v27
  0178: v_and_b32_e32 v16, 1, v18
  017c: v_min_f32_e32 v23, v24, v23
  0180: v_max_f32_e32 v19, v24, v19
  0184: v_cmp_eq_u32_e32 vcc, 0, v16
  0188: v_mov_b32_e32 v22, v19
  018c: v_cndmask_b32_e32 v21, v23, v19, vcc
  0190: v_mov_b32_e32 v20, v19
  0194: v_mul_legacy_f32_e32 v17, v31, v21
  0198: v_mul_legacy_f32_e32 v18, v30, v21
  019c: v_mul_legacy_f32_e32 v16, v32, v21
  01a0: v_mov_b32_e32 v21, v19
  01a4: v_mul_legacy_f32_e32 v30, v30, v33
  01a8: v_mul_legacy_f32_e32 v31, v31, v33
  01ac: v_mul_legacy_f32_e32 v32, v32, v33
  01b0: s_waitcnt lgkmcnt(0)
  01b4: v_fma_f32 v35, s0, v18, s18
  01bc: v_fma_f32 v34, s19, v17, s17
  01c4: v_fma_f32 v33, s19, v16, s16
  01cc: s_mov_b64 s[18:19], exec
  01d0: s_mov_b64 s[16:17], exec
  01d4: image_store v[19:22], v[4:5], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01dc: s_branch 18                                          ; -> L_0228
L_01e0:
  01e0: s_and_b64 exec, s[0:1], s[18:19]
  01e4: s_add_i32 s28, s28, 1
  01e8: s_lshl_b32 s0, s28, 4
  01ec: s_add_i32 s14, s0, 0x4b0
  01f4: s_add_i32 s8, s0, 0x50c
  01fc: s_buffer_load_dwordx4 s[0:3], s[32:35], s14
  0204: s_buffer_load_dword s8, s[32:35], s8
  020c: s_waitcnt lgkmcnt(0)
  0210: v_fma_f32 v33, s3, v16, s0
  0218: v_fma_f32 v34, s3, v17, s1
  0220: v_fma_f32 v35, s8, v18, s2
L_0228:
  0228: v_cmp_gt_f32_e64 s[0:1], |v33|, 1.0
  0230: v_cmp_gt_f32_e64 s[2:3], |v34|, 1.0
  0238: v_mov_b32_e32 v20, s28
  023c: v_mov_b32_e32 v22, 0
  0240: s_or_b64 s[0:1], s[0:1], s[2:3]
  0244: v_cmp_gt_f32_e64 s[2:3], |v35|, 1.0
  024c: s_or_b64 s[0:1], s[0:1], s[2:3]
  0250: v_cndmask_b32_e64 v21, 0, -1, s[0:1]
  0258: s_and_saveexec_b64 s[0:1], s[0:1]
  025c: s_cbranch_execz 8                                    ; -> L_0280
  0260: s_buffer_load_dword s2, s[32:35], 0x72c
  0268: s_waitcnt lgkmcnt(0)
  026c: s_add_i32 s2, s2, -1
  0270: s_cmp_gt_u32 s2, s28
  0274: s_cselect_b32 s2, -1, 0
  0278: v_mov_b32_e32 v22, s2
  027c: s_nop 0
L_0280:
  0280: s_mov_b64 exec, s[0:1]
  0284: v_cmp_eq_u32_e32 vcc, -1, v22
  0288: s_xor_b64 s[0:1], vcc, -1
  028c: s_and_saveexec_b64 s[0:1], s[0:1]
  0290: s_andn2_b64 s[18:19], s[18:19], exec
  0294: s_cbranch_scc1 -46                                   ; -> L_01e0
  0298: s_mov_b64 exec, s[16:17]
  029c: v_cmp_eq_u32_e32 vcc, -1, v21
  02a0: v_lshlrev_b32_e32 v18, 3, v1
  02a4: s_xor_b64 s[0:1], vcc, -1
  02a8: s_and_saveexec_b64 s[10:11], s[0:1]
  02ac: s_cbranch_execz 0xf3                                 ; -> L_067c
  02b0: s_buffer_load_dwordx2 s[16:17], s[32:35], 0x408
  02b8: v_cvt_f32_u32_e32 v20, v20
  02bc: v_fma_f32 v35, v35, 0.5, 0.5
  02c4: v_fma_f32 v34, v34, 0.5, 0.5
  02cc: v_fma_f32 v22, v33, 0.5, 0.5
  02d4: s_load_dwordx4 s[12:15], s[4:5], 0x1520
  02dc: v_cvt_u32_f32_e32 v20, v20
  02e0: s_mov_b32 s22, 0
  02e4: s_waitcnt lgkmcnt(0)
  02e8: v_cvt_f32_u32_e32 v36, s16
  02ec: v_cvt_f32_u32_e32 v37, s17
  02f0: v_mul_lo_u32 v20, s16, v20
  02f8: v_fma_f32 v21, v36, v34, -0.5
  0300: v_fma_f32 v33, v37, v35, -0.5
  0308: v_fma_f32 v41, -v36, v34, 0.5
  0310: v_fma_f32 v38, v36, v22, -0.5
  0318: v_fma_f32 v40, -v37, v35, 0.5
  0320: v_mul_lo_u32 v39, v20, s16
  0328: v_cvt_i32_f32_e32 v20, v21
  032c: v_cvt_i32_f32_e32 v21, v33
  0330: v_fma_f32 v22, -v36, v22, 0.5
  0338: v_cvt_i32_f32_e32 v35, v38
  033c: v_add_nc_u32_e32 v34, 1, v20
  0340: v_add_nc_u32_e32 v33, 1, v21
  0344: v_mul_lo_u32 v39, v39, s17
  034c: v_cvt_f32_i32_e32 v36, v20
  0350: v_cvt_f32_i32_e32 v37, v21
  0354: v_cvt_f32_i32_e32 v43, v34
  0358: v_cvt_f32_i32_e32 v42, v33
  035c: v_add_f32_e32 v36, v41, v36
  0360: v_add_f32_e32 v37, v40, v37
  0364: v_add_nc_u32_e32 v38, v21, v39
  0368: v_add_nc_u32_e32 v39, v33, v39
  036c: v_add_f32_e32 v40, v40, v42
  0370: v_add_f32_e32 v41, v41, v43
  0374: s_nop 0
L_0378:
  0378: s_lshr_b32 s0, s22, 2
  037c: v_cmp_le_u32_e64 s[2:3], s16, v20
  0384: v_add_nc_u32_e32 v42, s0, v35
  0388: v_cmp_le_u32_e64 s[0:1], s17, v21
  0390: v_cmp_le_u32_e32 vcc, s16, v42
  0394: s_or_b64 s[8:9], vcc, s[2:3]
  0398: s_or_b64 s[2:3], s[0:1], s[8:9]
  039c: s_xor_b64 s[2:3], s[2:3], -1
  03a0: s_and_saveexec_b64 s[2:3], s[2:3]
  03a4: s_cbranch_execz 38                                   ; -> L_0440
  03a8: v_or3_b32 v43, v21, v42, v20
  03b0: s_mov_b64 s[18:19], exec
  03b4: v_cmpx_lt_i32_e32 -1, v43
  03b8: s_cbranch_execz 33                                   ; -> L_0440
  03bc: s_nop 0
  03c0: v_cvt_f32_i32_e32 v43, v42
  03c4: v_mul_legacy_f32_e32 v44, v36, v36
  03c8: s_mov_b64 s[20:21], exec
  03cc: v_add_f32_e32 v43, v22, v43
  03d0: v_fmac_f32_e32 v44, v43, v43
  03d4: v_fmac_f32_e32 v44, v37, v37
  03d8: v_rsq_f32_e32 v44, v44
  03dc: v_mul_legacy_f32_e32 v45, v44, v36
  03e0: v_mul_legacy_f32_e32 v43, v44, v43
  03e4: v_mul_legacy_f32_e32 v44, v44, v37
  03e8: v_mul_legacy_f32_e64 v45, -v31, v45
  03f0: v_fmac_f32_e64 v45, -v32, v43
  03f8: v_fmac_f32_e64 v45, v44, -v30 clamp
  0400: v_cmpx_lt_f32_e32 0, v45
  0404: s_cbranch_execz 14                                   ; -> L_0440
  0408: v_mul_lo_u32 v43, s17, v42
  0410: v_mul_lo_u32 v46, s17, v20
  0418: v_mov_b32_e32 v44, 2
  041c: v_mov_b32_e32 v45, 2
  0420: v_mul_lo_u32 v47, v43, s16
  0428: v_mov_b32_e32 v43, 2
  042c: v_add3_u32 v47, v38, v46, v47
  0434: v_mov_b32_e32 v46, 2
  0438: buffer_store_format_xyzw v[43:46], v47, s[12:15], 0 idxen
L_0440:
  0440: s_mov_b64 exec, s[2:3]
  0444: v_cmp_le_u32_e64 s[2:3], s17, v33
  044c: s_or_b64 s[8:9], s[2:3], s[8:9]
  0450: s_xor_b64 s[8:9], s[8:9], -1
  0454: s_and_saveexec_b64 s[8:9], s[8:9]
  0458: s_cbranch_execz 39                                   ; -> L_04f8
  045c: s_nop 0
  0460: v_or3_b32 v43, v33, v42, v20
  0468: s_mov_b64 s[18:19], exec
  046c: v_cmpx_lt_i32_e32 -1, v43
  0470: s_cbranch_execz 33                                   ; -> L_04f8
  0474: s_nop 0
  0478: v_cvt_f32_i32_e32 v43, v42
  047c: v_mul_legacy_f32_e32 v44, v36, v36
  0480: s_mov_b64 s[20:21], exec
  0484: v_add_f32_e32 v43, v22, v43
  0488: v_fmac_f32_e32 v44, v43, v43
  048c: v_fmac_f32_e32 v44, v40, v40
  0490: v_rsq_f32_e32 v44, v44
  0494: v_mul_legacy_f32_e32 v45, v44, v36
  0498: v_mul_legacy_f32_e32 v43, v44, v43
  049c: v_mul_legacy_f32_e32 v44, v44, v40
  04a0: v_mul_legacy_f32_e64 v45, -v31, v45
  04a8: v_fmac_f32_e64 v45, -v32, v43
  04b0: v_fmac_f32_e64 v45, v44, -v30 clamp
  04b8: v_cmpx_lt_f32_e32 0, v45
  04bc: s_cbranch_execz 14                                   ; -> L_04f8
  04c0: v_mul_lo_u32 v43, s17, v42
  04c8: v_mul_lo_u32 v46, s17, v20
  04d0: v_mov_b32_e32 v44, 2
  04d4: v_mov_b32_e32 v45, 2
  04d8: v_mul_lo_u32 v47, v43, s16
  04e0: v_mov_b32_e32 v43, 2
  04e4: v_add3_u32 v47, v39, v46, v47
  04ec: v_mov_b32_e32 v46, 2
  04f0: buffer_store_format_xyzw v[43:46], v47, s[12:15], 0 idxen
L_04f8:
  04f8: s_mov_b64 exec, s[8:9]
  04fc: v_cmp_le_u32_e64 s[8:9], s16, v34
  0504: s_add_i32 s22, s22, 1
  0508: s_or_b64 s[8:9], vcc, s[8:9]
  050c: s_or_b64 s[0:1], s[0:1], s[8:9]
  0510: s_xor_b64 s[0:1], s[0:1], -1
  0514: s_and_saveexec_b64 s[0:1], s[0:1]
  0518: s_cbranch_execz 39                                   ; -> L_05b8
  051c: s_nop 0
  0520: v_or3_b32 v43, v21, v42, v34
  0528: s_mov_b64 s[18:19], exec
  052c: v_cmpx_lt_i32_e32 -1, v43
  0530: s_cbranch_execz 33                                   ; -> L_05b8
  0534: s_nop 0
  0538: v_cvt_f32_i32_e32 v43, v42
  053c: v_mul_legacy_f32_e32 v44, v41, v41
  0540: s_mov_b64 s[20:21], exec
  0544: v_add_f32_e32 v43, v22, v43
  0548: v_fmac_f32_e32 v44, v43, v43
  054c: v_fmac_f32_e32 v44, v37, v37
  0550: v_rsq_f32_e32 v44, v44
  0554: v_mul_legacy_f32_e32 v45, v44, v41
  0558: v_mul_legacy_f32_e32 v43, v44, v43
  055c: v_mul_legacy_f32_e32 v44, v44, v37
  0560: v_mul_legacy_f32_e64 v45, -v31, v45
  0568: v_fmac_f32_e64 v45, -v32, v43
  0570: v_fmac_f32_e64 v45, v44, -v30 clamp
  0578: v_cmpx_lt_f32_e32 0, v45
  057c: s_cbranch_execz 14                                   ; -> L_05b8
  0580: v_mul_lo_u32 v43, s17, v42
  0588: v_mul_lo_u32 v46, s17, v34
  0590: v_mov_b32_e32 v44, 2
  0594: v_mov_b32_e32 v45, 2
  0598: v_mul_lo_u32 v47, v43, s16
  05a0: v_mov_b32_e32 v43, 2
  05a4: v_add3_u32 v47, v38, v46, v47
  05ac: v_mov_b32_e32 v46, 2
  05b0: buffer_store_format_xyzw v[43:46], v47, s[12:15], 0 idxen
L_05b8:
  05b8: s_mov_b64 exec, s[0:1]
  05bc: s_or_b64 s[0:1], s[2:3], s[8:9]
  05c0: s_add_i32 s18, s22, 1
  05c4: s_xor_b64 s[0:1], s[0:1], -1
  05c8: s_and_saveexec_b64 s[0:1], s[0:1]
  05cc: s_cbranch_execz 38                                   ; -> L_0668
  05d0: v_or3_b32 v43, v33, v42, v34
  05d8: s_mov_b64 s[2:3], exec
  05dc: v_cmpx_lt_i32_e32 -1, v43
  05e0: s_cbranch_execz 33                                   ; -> L_0668
  05e4: s_nop 0
  05e8: v_cvt_f32_i32_e32 v43, v42
  05ec: v_mul_legacy_f32_e32 v44, v41, v41
  05f0: s_mov_b64 s[8:9], exec
  05f4: v_add_f32_e32 v43, v22, v43
  05f8: v_fmac_f32_e32 v44, v43, v43
  05fc: v_fmac_f32_e32 v44, v40, v40
  0600: v_rsq_f32_e32 v44, v44
  0604: v_mul_legacy_f32_e32 v45, v44, v41
  0608: v_mul_legacy_f32_e32 v43, v44, v43
  060c: v_mul_legacy_f32_e32 v44, v44, v40
  0610: v_mul_legacy_f32_e64 v45, -v31, v45
  0618: v_fmac_f32_e64 v45, -v32, v43
  0620: v_fmac_f32_e64 v45, v44, -v30 clamp
  0628: v_cmpx_lt_f32_e32 0, v45
  062c: s_cbranch_execz 14                                   ; -> L_0668
  0630: v_mul_lo_u32 v42, s17, v42
  0638: v_mul_lo_u32 v45, s17, v34
  0640: v_mov_b32_e32 v43, 2
  0644: v_mov_b32_e32 v44, 2
  0648: v_mul_lo_u32 v46, v42, s16
  0650: v_mov_b32_e32 v42, 2
  0654: v_add3_u32 v46, v39, v45, v46
  065c: v_mov_b32_e32 v45, 2
  0660: buffer_store_format_xyzw v[42:45], v46, s[12:15], 0 idxen
L_0668:
  0668: s_mov_b64 exec, s[0:1]
  066c: s_add_i32 s0, s18, 1
  0670: s_add_i32 s22, s0, 1
  0674: s_cmp_eq_u32 s22, 8
  0678: s_cbranch_scc0 -193                                  ; -> L_0378
L_067c:
  067c: s_mov_b64 exec, s[10:11]
  0680: s_waitcnt vmcnt(0)
  0684: v_and_b32_e32 v20, 7, v6
  0688: v_and_b32_e32 v21, 3, v6
  068c: v_and_b32_e32 v31, 7, v7
  0690: v_and_b32_e32 v30, 3, v7
  0694: v_lshrrev_b32_e32 v22, 1, v6
  0698: v_cmp_eq_u32_e32 vcc, 7, v20
  069c: v_cmp_eq_u32_e64 s[0:1], 1, v21
  06a4: v_cmp_eq_u32_e64 s[2:3], 3, v20
  06ac: v_and_b32_e32 v32, 7, v8
  06b0: v_and_b32_e32 v36, 3, v8
  06b4: v_cndmask_b32_e64 v33, 0, 2, vcc
  06bc: v_cndmask_b32_e64 v21, 0, 1, s[0:1]
  06c4: v_cndmask_b32_e64 v34, 0, 8, s[2:3]
  06cc: v_cmp_eq_u32_e64 s[2:3], 1, v30
  06d4: v_cmp_eq_u32_e64 s[0:1], 7, v31
  06dc: v_cmp_eq_u32_e64 s[8:9], 3, v31
  06e4: v_and_or_b32 v22, v22, 4, v33
  06ec: v_lshrrev_b32_e32 v35, 1, v7
  06f0: v_cndmask_b32_e64 v30, 0, 1, s[2:3]
  06f8: v_cndmask_b32_e64 v33, 0, 2, s[0:1]
  0700: v_cndmask_b32_e64 v31, 0, 8, s[8:9]
  0708: v_cmp_eq_u32_e64 s[8:9], 1, v36
  0710: v_cmp_eq_u32_e64 s[2:3], 7, v32
  0718: v_and_b32_e32 v38, 7, v9
  071c: v_and_or_b32 v33, v35, 4, v33
  0724: v_lshrrev_b32_e32 v37, 1, v8
  0728: v_cndmask_b32_e64 v36, 0, 1, s[8:9]
  0730: v_cndmask_b32_e64 v35, 0, 2, s[2:3]
  0738: v_cmp_eq_u32_e64 s[8:9], 3, v32
  0740: v_or3_b32 v21, v22, v21, v34
  0748: v_cmp_eq_u32_e64 s[10:11], 7, v38
  0750: v_or3_b32 v22, v33, v30, v31
  0758: v_and_or_b32 v35, v37, 4, v35
  0760: v_cndmask_b32_e64 v32, 0, 8, s[8:9]
  0768: v_and_b32_e32 v37, 3, v9
  076c: v_cndmask_b32_e64 v34, v21, 45, vcc
  0774: v_lshrrev_b32_e32 v33, 1, v9
  0778: v_cmp_eq_u32_e32 vcc, 3, v38
  077c: v_or3_b32 v30, v35, v36, v32
  0784: v_cndmask_b32_e64 v32, 0, 2, s[10:11]
  078c: v_cmp_eq_u32_e64 s[8:9], 1, v37
  0794: v_cndmask_b32_e64 v35, v22, 45, s[0:1]
  079c: v_cndmask_b32_e64 v36, 0, 8, vcc
  07a4: v_or_b32_e32 v21, v21, v22
  07a8: v_and_or_b32 v32, v33, 4, v32
  07b0: v_cndmask_b32_e64 v31, 0, 1, s[8:9]
  07b8: v_and_b32_e32 v33, v34, v35
  07bc: v_cndmask_b32_e64 v34, v30, 45, s[2:3]
  07c4: v_or3_b32 v31, v32, v31, v36
  07cc: v_and_b32_e32 v22, v33, v34
  07d0: v_cndmask_b32_e64 v32, v31, 45, s[10:11]
  07d8: v_or3_b32 v21, v21, v30, v31
  07e0: v_and_b32_e32 v22, v22, v32
  07e4: s_or_saveexec_b64 s[0:1], -1
  07e8: v_cndmask_b32_e64 v2, 0, v21, s[0:1]
  07f0: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  07f8: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  0800: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  0808: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0810: v_permlanex16_b32 v3, v2, 0, 0
  0818: v_or_b32_e32 v2, v3, v2
  081c: v_readlane_b32 s2, v2, 32
  0824: v_or_b32_e32 v2, s2, v2
  0828: v_readlane_b32 s16, v2, 0
  0830: s_mov_b64 exec, s[0:1]
  0834: s_or_saveexec_b64 s[0:1], -1
  0838: v_cndmask_b32_e64 v2, -1, v22, s[0:1]
  0840: v_and_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  0848: v_and_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  0850: v_and_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  0858: v_and_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0860: v_permlanex16_b32 v3, v2, 0, 0
  0868: v_and_b32_e32 v2, v3, v2
  086c: v_readlane_b32 s2, v2, 32
  0874: v_and_b32_e32 v2, s2, v2
  0878: v_readlane_b32 s17, v2, 0
  0880: s_mov_b64 exec, s[0:1]
  0884: v_cmp_eq_f32_e64 s[10:11], 0, v11
  088c: v_cmp_eq_f32_e64 s[8:9], 0, v12
  0894: v_cmp_eq_f32_e64 s[0:1], 0, v13
  089c: v_cmp_eq_f32_e64 s[2:3], 0, v10
  08a4: v_lshrrev_b32_e64 v31, 5, s17
  08ac: v_cndmask_b32_e64 v30, v25, 0, s[10:11]
  08b4: v_cndmask_b32_e64 v22, v26, 0, s[8:9]
  08bc: v_cndmask_b32_e64 v21, v27, 0, s[0:1]
  08c4: v_cndmask_b32_e64 v32, v24, 0, s[2:3]
  08cc: v_and_b32_e32 v31, 1, v31
  08d0: s_and_b64 s[12:13], s[2:3], s[10:11]
  08d4: v_and_b32_e32 v28, 14, v28
  08d8: v_max3_f32 v21, v30, v22, v21
  08e0: v_mov_b32_e32 v30, -1
  08e4: v_and_b32_e32 v22, 14, v29
  08e8: v_cmp_eq_u32_e32 vcc, 1, v31
  08ec: s_and_b64 s[12:13], s[8:9], s[12:13]
  08f0: v_max_f32_e32 v21, v32, v21
  08f4: s_mov_b64 s[14:15], exec
  08f8: s_and_b64 s[12:13], s[0:1], s[12:13]
  08fc: v_cmpx_lg_f32_e32 0, v13
  0900: v_lshlrev_b32_e32 v29, 8, v28
  0904: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  090c: v_cvt_f16_f32_sdwa v30, v27 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0914: v_or3_b32 v30, v29, v22, v30
  091c: s_mov_b64 exec, s[14:15]
  0920: v_mov_b32_e32 v29, -1
  0924: s_xor_b64 s[8:9], s[8:9], -1
  0928: s_and_saveexec_b64 s[14:15], s[8:9]
  092c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0934: v_cvt_f16_f32_sdwa v29, v26 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  093c: v_lshl_or_b32 v31, v28, 8, v22
  0944: v_or3_b32 v29, v31, v29, 0x100
  0950: s_mov_b64 exec, s[14:15]
  0954: v_mov_b32_e32 v31, -1
  0958: s_xor_b64 s[10:11], s[10:11], -1
  095c: s_and_saveexec_b64 s[14:15], s[10:11]
  0960: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0968: v_cvt_f16_f32_sdwa v31, v25 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0970: v_lshl_or_b32 v32, v28, 8, v22
  0978: v_or3_b32 v31, v32, v31, 0x101
  0984: s_mov_b64 exec, s[14:15]
  0988: v_mov_b32_e32 v32, -1
  098c: s_xor_b64 s[2:3], s[2:3], -1
  0990: s_and_saveexec_b64 s[14:15], s[2:3]
  0994: v_lshl_or_b32 v32, v28, 8, v22
  099c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  09a4: v_cvt_f16_f32_sdwa v33, v24 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  09ac: v_or3_b32 v32, v32, v33, 1
  09b4: s_mov_b64 exec, s[14:15]
  09b8: v_min3_u32 v29, v32, v31, v29
  09c0: s_xor_b64 s[0:1], s[0:1], -1
  09c4: v_min_u32_e32 v29, v29, v30
  09c8: v_mov_b32_e32 v30, 0
  09cc: s_and_saveexec_b64 s[0:1], s[0:1]
  09d0: v_lshlrev_b32_e32 v30, 8, v28
  09d4: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  09dc: v_cvt_f16_f32_sdwa v27, v27 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  09e4: v_or3_b32 v30, v30, v22, v27
  09ec: s_mov_b64 exec, s[0:1]
  09f0: v_mov_b32_e32 v27, 0
  09f4: s_and_saveexec_b64 s[0:1], s[8:9]
  09f8: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0a00: v_cvt_f16_f32_sdwa v26, v26 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0a08: v_lshl_or_b32 v27, v28, 8, v22
  0a10: v_or3_b32 v27, v27, v26, 0x100
  0a1c: s_mov_b64 exec, s[0:1]
  0a20: v_mov_b32_e32 v26, 0
  0a24: s_and_saveexec_b64 s[0:1], s[10:11]
  0a28: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0a30: v_cvt_f16_f32_sdwa v25, v25 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0a38: v_lshl_or_b32 v26, v28, 8, v22
  0a40: v_or3_b32 v26, v26, v25, 0x101
  0a4c: s_mov_b64 exec, s[0:1]
  0a50: v_mov_b32_e32 v25, 0
  0a54: s_and_saveexec_b64 s[0:1], s[2:3]
  0a58: v_lshl_or_b32 v22, v28, 8, v22
  0a60: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0a68: v_cvt_f16_f32_sdwa v24, v24 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0a70: v_or3_b32 v25, v22, v24, 1
  0a78: s_mov_b64 exec, s[0:1]
  0a7c: ds_swizzle_b32 v22, v23 offset:swizzle(SWAP,1)
  0a84: ds_swizzle_b32 v24, v19 offset:swizzle(SWAP,1)
  0a8c: ds_swizzle_b32 v28, v21 offset:swizzle(SWAP,1)
  0a94: s_and_b64 s[0:1], s[12:13], exec
  0a98: v_max3_u32 v25, v25, v26, v27
  0aa0: s_xor_b64 s[0:1], s[0:1], exec
  0aa4: s_bcnt1_i32_b64 s0, s[0:1]
  0aa8: s_cselect_b32 s3, 0, 1
  0aac: s_waitcnt lgkmcnt(2)
  0ab0: v_min_f32_e32 v22, v23, v22
  0ab4: s_waitcnt lgkmcnt(1)
  0ab8: v_max_f32_e32 v19, v19, v24
  0abc: s_waitcnt lgkmcnt(0)
  0ac0: v_max_f32_e32 v21, v21, v28
  0ac4: ds_swizzle_b32 v23, v22 offset:swizzle(SWAP,2)
  0acc: ds_swizzle_b32 v24, v19 offset:swizzle(SWAP,2)
  0ad4: ds_swizzle_b32 v28, v21 offset:swizzle(SWAP,2)
  0adc: s_waitcnt lgkmcnt(2)
  0ae0: v_min_f32_e32 v22, v22, v23
  0ae4: s_waitcnt lgkmcnt(1)
  0ae8: v_max_f32_e32 v19, v19, v24
  0aec: s_waitcnt lgkmcnt(0)
  0af0: v_max_f32_e32 v21, v21, v28
  0af4: ds_swizzle_b32 v23, v22 offset:swizzle(SWAP,8)
  0afc: ds_swizzle_b32 v24, v19 offset:swizzle(SWAP,8)
  0b04: ds_swizzle_b32 v28, v21 offset:swizzle(SWAP,8)
  0b0c: s_waitcnt lgkmcnt(2)
  0b10: v_min_f32_e32 v22, v22, v23
  0b14: s_waitcnt lgkmcnt(1)
  0b18: v_max_f32_e32 v19, v19, v24
  0b1c: s_waitcnt lgkmcnt(0)
  0b20: v_max_f32_e32 v21, v21, v28
  0b24: ds_swizzle_b32 v23, v22 offset:swizzle(SWAP,16)
  0b2c: ds_swizzle_b32 v24, v19 offset:swizzle(SWAP,16)
  0b34: ds_swizzle_b32 v28, v21 offset:swizzle(SWAP,16)
  0b3c: s_waitcnt lgkmcnt(2)
  0b40: v_min_f32_e32 v22, v22, v23
  0b44: s_waitcnt lgkmcnt(1)
  0b48: v_max_f32_e32 v19, v19, v24
  0b4c: s_waitcnt lgkmcnt(0)
  0b50: v_max_f32_e32 v23, v21, v28
  0b54: ds_swizzle_b32 v21, v22 offset:swizzle(SWAP,4)
  0b5c: ds_swizzle_b32 v24, v19 offset:swizzle(SWAP,4)
  0b64: ds_swizzle_b32 v28, v23 offset:swizzle(SWAP,4)
  0b6c: s_waitcnt lgkmcnt(2)
  0b70: v_min_f32_e32 v21, v22, v21
  0b74: s_waitcnt lgkmcnt(1)
  0b78: v_max_f32_e32 v22, v19, v24
  0b7c: s_waitcnt lgkmcnt(0)
  0b80: v_max_f32_e32 v19, v23, v28
  0b84: v_max_u32_e32 v23, v25, v30
  0b88: v_readlane_b32 s8, v21, 32
  0b90: v_readlane_b32 s9, v22, 32
  0b98: v_readlane_b32 s2, v19, 32
  0ba0: s_or_saveexec_b64 s[0:1], -1
  0ba4: v_cndmask_b32_e64 v2, -1, v29, s[0:1]
  0bac: v_min_u32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  0bb4: v_min_u32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  0bbc: v_min_u32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  0bc4: v_min_u32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0bcc: v_permlanex16_b32 v3, v2, 0, 0
  0bd4: v_min_u32_e32 v2, v3, v2
  0bd8: v_readlane_b32 s10, v2, 32
  0be0: v_min_u32_e32 v2, s10, v2
  0be4: v_readlane_b32 s42, v2, 0
  0bec: s_mov_b64 exec, s[0:1]
  0bf0: s_or_saveexec_b64 s[0:1], -1
  0bf4: v_cndmask_b32_e64 v2, 0, v23, s[0:1]
  0bfc: v_max_u32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  0c04: v_max_u32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  0c0c: v_max_u32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  0c14: v_max_u32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0c1c: v_permlanex16_b32 v3, v2, 0, 0
  0c24: v_max_u32_e32 v2, v3, v2
  0c28: v_readlane_b32 s10, v2, 32
  0c30: v_max_u32_e32 v2, s10, v2
  0c34: v_readlane_b32 s43, v2, 0
  0c3c: s_mov_b64 exec, s[0:1]
  0c40: v_sub_nc_u32_e32 v23, 0, v0
  0c44: s_mov_b64 s[0:1], exec
  0c48: v_cmpx_eq_u32_e32 v18, v23
  0c4c: s_cbranch_execz 53                                   ; -> L_0d24
  0c50: s_and_b32 s14, s17, 15
  0c54: s_lshl_b32 s11, s16, 4
  0c58: v_cndmask_b32_e64 v18, s14, 2, vcc
  0c60: v_max_f32_e32 v25, s9, v22
  0c64: v_min_f32_e32 v24, s8, v21
  0c68: s_load_dwordx8 s[16:23], s[40:41], 64
  0c70: v_max_f32_e32 v19, s2, v19
  0c74: v_readfirstlane_b32 s10, v18
  0c78: v_mov_b32_e32 v18, s6
  0c7c: v_cmp_ne_u32_e64 s[2:3], s3, 0
  0c84: v_mov_b32_e32 v26, 0
  0c88: v_mov_b32_e32 v27, 0
  0c8c: s_or_b32 s44, s10, s11
  0c90: s_load_dwordx8 s[8:15], s[40:41], 0x80
  0c98: s_load_dwordx8 s[24:31], s[40:41], 0xe0
  0ca0: s_buffer_load_dword s6, s[36:39], 56
  0ca8: v_mov_b32_e32 v23, s44
  0cac: s_waitcnt lgkmcnt(0)
  0cb0: v_cndmask_b32_e64 v28, v19, s6, s[2:3]
  0cb8: v_mov_b32_e32 v19, s7
  0cbc: s_lshl_b32 s2, s42, 16
  0cc0: s_and_b32 s3, s43, 0xffff
  0cc8: v_mov_b32_e32 v29, v28
  0ccc: v_mov_b32_e32 v30, v28
  0cd0: v_mov_b32_e32 v31, v28
  0cd4: image_store v[24:27], v[18:19], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0cdc: s_or_b32 s2, s3, s2
  0ce0: image_store v[28:31], v[18:19], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0ce8: v_nop
  0cec: s_load_dwordx8 s[16:23], s[40:41], 0x100
  0cf4: v_mov_b32_e32 v24, s2
  0cf8: v_mov_b32_e32 v25, s2
  0cfc: v_mov_b32_e32 v26, s2
  0d00: v_mov_b32_e32 v27, s2
  0d04: s_waitcnt lgkmcnt(0)
  0d08: image_store v[24:27], v[18:19], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0d10: v_mov_b32_e32 v24, s44
  0d14: v_mov_b32_e32 v25, s44
  0d18: v_mov_b32_e32 v26, s44
  0d1c: image_store v[23:26], v[18:19], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0d24:
  0d24: s_mov_b64 exec, s[0:1]
  0d28: v_cmp_ge_f32_e32 vcc, 0, v10
  0d2c: v_cmp_ge_f32_e64 s[0:1], 0, v11
  0d34: v_cmp_ge_f32_e64 s[2:3], 0, v12
  0d3c: v_cmp_ge_f32_e64 s[6:7], 0, v13
  0d44: v_mov_b32_e32 v18, 0
  0d48: s_and_b64 s[0:1], vcc, s[0:1]
  0d4c: s_and_b64 s[0:1], s[2:3], s[0:1]
  0d50: s_and_b64 s[0:1], s[6:7], s[0:1]
  0d54: s_xor_b64 s[0:1], s[0:1], -1
  0d58: s_and_saveexec_b64 s[16:17], s[0:1]
  0d5c: s_cbranch_execz 0x19e                                ; -> L_13d8
  0d60: s_load_dwordx8 s[0:7], s[4:5], 0xfa0
  0d68: s_movk_i32 s8, 0x92
  0d6c: s_mov_b32 s9, 0xc00000
  0d74: s_brev_b32 s10, 40
  0d78: s_mov_b32 s11, 0
  0d7c: s_mov_b64 s[18:19], exec
  0d80: s_waitcnt lgkmcnt(0)
  0d84: image_gather4_lz v[21:24], v[14:15], s[0:7], s[8:11] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0d8c: v_and_b32_e32 v15, 72, v6
  0d94: v_mov_b32_e32 v14, 0
  0d98: v_cmpx_eq_u32_e32 0, v15
  0d9c: s_cbranch_execz 40                                   ; -> L_0e40
  0da0: s_load_dwordx4 s[0:3], s[40:41], 0x160
  0da8: s_mov_b32 s14, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0db0: s_mov_b32 s15, 0
  0db4: v_cmp_eq_u32_e32 vcc, 4, v20
  0db8: s_waitcnt lgkmcnt(0)
  0dbc: s_buffer_load_dwordx2 s[12:13], s[0:3], 0xc0
  0dc4: s_buffer_load_dwordx4 s[8:11], s[32:35], 0x20c
  0dcc: s_load_dwordx8 s[0:7], s[40:41], 32
  0dd4: s_waitcnt lgkmcnt(0)
  0dd8: v_subrev_f32_e32 v14, s12, v16
  0ddc: v_subrev_f32_e32 v15, s13, v17
  0de0: s_movk_i32 s12, 0x92
  0de4: s_mov_b32 s13, 0xc00000
  0dec: v_fma_mix_f32 v14, s8, v14, s9 op_sel:[1,0,1] op_sel_hi:[1,0,1]
  0df4: v_fma_mix_f32 v15, s8, v15, s9 op_sel_hi:[1,0,1]
  0dfc: image_sample_lz v[14:15], v[14:15], s[0:7], s[12:15] dmask:0x6 dim:SQ_RSRC_IMG_2D
  0e04: v_nop
  0e08: s_lshr_b32 s0, s10, 12
  0e0c: s_and_b32 s0, 1, s0
  0e10: s_cmp_eq_u32 s0, 1
  0e14: s_cselect_b64 s[0:1], exec, 0
  0e18: s_waitcnt vmcnt(0)
  0e1c: v_add_f32_e32 v14, 0xbdcccccd, v14                   ; 0xbdcccccd=-0.1f
  0e24: v_mul_legacy_f32_e64 v14, 0x3f8e38e4, v14 clamp      ; 0x3f8e38e4=1.111111f
  0e30: v_mul_legacy_f32_e32 v15, v14, v15
  0e34: v_cndmask_b32_e32 v14, v14, v15, vcc
  0e38: v_cndmask_b32_e64 v14, 0, v14, s[0:1]
L_0e40:
  0e40: s_mov_b64 exec, s[18:19]
  0e44: v_mov_b32_e32 v16, 0
  0e48: s_mov_b64 s[2:3], exec
  0e4c: v_mov_b32_e32 v17, v16
  0e50: v_mov_b32_e32 v15, v16
  0e54: v_cmpx_lt_f32_e32 0, v10
  0e58: s_cbranch_execz 73                                   ; -> L_0f80
  0e5c: s_buffer_load_dword s0, s[32:35], 0x1f8
  0e64: s_mov_b32 s1, 0x3ef7c491                             ; 0x3ef7c491=0.4839216f
  0e6c: s_waitcnt vmcnt(0)
  0e70: v_max_f32_e64 v15, v21, v21 clamp
  0e78: v_and_b32_e32 v17, 64, v6
  0e7c: v_and_b32_e32 v18, 71, v6
  0e84: v_and_b32_e32 v6, 8, v6
  0e88: s_waitcnt lgkmcnt(0)
  0e8c: v_fma_mix_f32 v10, s1, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0e94: v_cmp_eq_u32_e64 s[0:1], 0, v17
  0e9c: v_rcp_f32_e32 v10, v10
  0ea0: v_and_b32_e32 v16, 0x7fffffff, v10
  0ea8: v_cmp_class_f32_e64 vcc, v10, 0x204
  0eb4: v_cndmask_b32_e32 v16, v10, v16, vcc
  0eb8: v_add_f32_e32 v10, 0xbca3d70a, v15                   ; 0xbca3d70a=-0.02f
  0ec0: v_cmp_eq_u32_e32 vcc, 67, v18
  0ec8: v_mul_legacy_f32_e64 v10, v16, v10 clamp
  0ed0: s_or_b64 s[0:1], vcc, s[0:1]
  0ed4: v_cmp_eq_u32_e32 vcc, 0, v6
  0ed8: v_mov_b32_e32 v6, v21
  0edc: v_mov_b32_e32 v17, v10
  0ee0: s_and_b64 s[0:1], vcc, s[0:1]
  0ee4: s_and_saveexec_b64 s[0:1], s[0:1]
  0ee8: v_max_f32_e64 v19, -v21, -v21 clamp
  0ef0: v_mad_legacy_f32 v17, 0x41200000, -v15, 1.0 clamp    ; 0x41200000=10f
  0efc: v_max_f32_e32 v6, v19, v14
  0f00: v_fmac_f32_e64 v15, -v17, v6
  0f08: v_med3_f32 v6, v15, -1.0, 1.0
  0f10: v_max_f32_e64 v15, v6, v6 clamp
  0f18: v_add_f32_e32 v15, 0xbca3d70a, v15                   ; 0xbca3d70a=-0.02f
  0f20: v_mul_legacy_f32_e64 v17, v16, v15 clamp
  0f28: s_mov_b64 exec, s[0:1]
  0f2c: v_max_f32_e64 v6, -v6, -v6 clamp
  0f34: v_sub_f32_e32 v10, v10, v17
  0f38: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v17                ; 0x3ca3d70a=0.02f
  0f40: v_add_f32_e32 v6, 0xbca3d70a, v6                     ; 0xbca3d70a=-0.02f
  0f48: v_cmp_lt_f32_e64 s[0:1], 0x3a83126f, |v10|           ; 0x3a83126f=0.001f
  0f54: v_cndmask_b32_e64 v15, 0, -1, vcc
  0f5c: v_mul_legacy_f32_e64 v6, 0x3f829cbc, v6 clamp        ; 0x3f829cbc=1.020408f
  0f68: v_cndmask_b32_e64 v16, 0, -1, s[0:1]
  0f70: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v6                 ; 0x3ca3d70a=0.02f
  0f78: v_cndmask_b32_e64 v17, 0, -1, vcc
L_0f80:
  0f80: s_mov_b64 exec, s[2:3]
  0f84: v_cmp_eq_u32_e32 vcc, -1, v15
  0f88: v_mov_b32_e32 v15, 0
  0f8c: v_cmp_eq_u32_e64 s[0:1], -1, v16
  0f94: s_mov_b64 s[4:5], exec
  0f98: v_cndmask_b32_e64 v19, 0, 1, vcc
  0fa0: v_cmp_eq_u32_e32 vcc, -1, v17
  0fa4: v_mov_b32_e32 v17, v15
  0fa8: v_mov_b32_e32 v16, v15
  0fac: v_or_b32_e32 v10, 4, v19
  0fb0: s_or_b64 s[2:3], vcc, s[0:1]
  0fb4: v_cmpx_lt_f32_e32 0, v11
  0fb8: s_cbranch_execz 73                                   ; -> L_10e0
  0fbc: s_buffer_load_dword s0, s[32:35], 0x1f8
  0fc4: s_mov_b32 s1, 0x3ef7c491                             ; 0x3ef7c491=0.4839216f
  0fcc: s_waitcnt vmcnt(0)
  0fd0: v_max_f32_e64 v15, v22, v22 clamp
  0fd8: v_and_b32_e32 v17, 64, v7
  0fdc: v_and_b32_e32 v18, 71, v7
  0fe4: v_and_b32_e32 v7, 8, v7
  0fe8: s_waitcnt lgkmcnt(0)
  0fec: v_fma_mix_f32 v11, s1, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0ff4: v_cmp_eq_u32_e64 s[0:1], 0, v17
  0ffc: v_rcp_f32_e32 v11, v11
  1000: v_and_b32_e32 v16, 0x7fffffff, v11
  1008: v_cmp_class_f32_e64 vcc, v11, 0x204
  1014: v_cndmask_b32_e32 v16, v11, v16, vcc
  1018: v_add_f32_e32 v11, 0xbca3d70a, v15                   ; 0xbca3d70a=-0.02f
  1020: v_cmp_eq_u32_e32 vcc, 67, v18
  1028: v_mul_legacy_f32_e64 v11, v16, v11 clamp
  1030: s_or_b64 s[0:1], vcc, s[0:1]
  1034: v_cmp_eq_u32_e32 vcc, 0, v7
  1038: v_mov_b32_e32 v7, v22
  103c: v_mov_b32_e32 v17, v11
  1040: s_and_b64 s[0:1], vcc, s[0:1]
  1044: s_and_saveexec_b64 s[0:1], s[0:1]
  1048: v_max_f32_e64 v7, -v22, -v22 clamp
  1050: v_mad_legacy_f32 v17, 0x41200000, -v15, 1.0 clamp    ; 0x41200000=10f
  105c: v_max_f32_e32 v18, v7, v14
  1060: v_fmac_f32_e64 v15, -v17, v18
  1068: v_med3_f32 v7, v15, -1.0, 1.0
  1070: v_max_f32_e64 v15, v7, v7 clamp
  1078: v_add_f32_e32 v15, 0xbca3d70a, v15                   ; 0xbca3d70a=-0.02f
  1080: v_mul_legacy_f32_e64 v17, v16, v15 clamp
  1088: s_mov_b64 exec, s[0:1]
  108c: v_max_f32_e64 v7, -v7, -v7 clamp
  1094: v_sub_f32_e32 v11, v11, v17
  1098: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v17                ; 0x3ca3d70a=0.02f
  10a0: v_add_f32_e32 v7, 0xbca3d70a, v7                     ; 0xbca3d70a=-0.02f
  10a8: v_cmp_lt_f32_e64 s[0:1], 0x3a83126f, |v11|           ; 0x3a83126f=0.001f
  10b4: v_cndmask_b32_e64 v16, 0, -1, vcc
  10bc: v_mul_legacy_f32_e64 v7, 0x3f829cbc, v7 clamp        ; 0x3f829cbc=1.020408f
  10c8: v_cndmask_b32_e64 v15, 0, -1, s[0:1]
  10d0: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v7                 ; 0x3ca3d70a=0.02f
  10d8: v_cndmask_b32_e64 v17, 0, -1, vcc
L_10e0:
  10e0: s_mov_b64 exec, s[4:5]
  10e4: v_cmp_eq_u32_e32 vcc, -1, v16
  10e8: v_cmp_eq_u32_e64 s[0:1], -1, v15
  10f0: v_cndmask_b32_e64 v7, 0, 1, vcc
  10f8: v_cmp_eq_u32_e32 vcc, -1, v17
  10fc: s_or_b64 s[0:1], vcc, s[0:1]
  1100: s_or_b64 vcc, s[2:3], s[0:1]
  1104: s_mov_b64 s[2:3], exec
  1108: v_cndmask_b32_e32 v6, v19, v10, vcc
  110c: v_or_b32_e32 v6, v6, v7
  1110: v_mov_b32_e32 v7, 0
  1114: v_mov_b32_e32 v10, v7
  1118: v_mov_b32_e32 v11, v7
  111c: v_cmpx_lt_f32_e32 0, v12
  1120: s_cbranch_execz 73                                   ; -> L_1248
  1124: s_buffer_load_dword s0, s[32:35], 0x1f8
  112c: s_mov_b32 s1, 0x3ef7c491                             ; 0x3ef7c491=0.4839216f
  1134: s_waitcnt vmcnt(0)
  1138: v_max_f32_e64 v10, v23, v23 clamp
  1140: v_and_b32_e32 v12, 64, v8
  1144: v_and_b32_e32 v15, 71, v8
  114c: v_and_b32_e32 v8, 8, v8
  1150: s_waitcnt lgkmcnt(0)
  1154: v_fma_mix_f32 v7, s1, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  115c: v_cmp_eq_u32_e64 s[0:1], 0, v12
  1164: v_rcp_f32_e32 v18, v7
  1168: v_add_f32_e32 v7, 0xbca3d70a, v10                    ; 0xbca3d70a=-0.02f
  1170: v_and_b32_e32 v11, 0x7fffffff, v18
  1178: v_cmp_class_f32_e64 vcc, v18, 0x204
  1184: v_cndmask_b32_e32 v17, v18, v11, vcc
  1188: v_cmp_eq_u32_e32 vcc, 67, v15
  1190: v_mul_legacy_f32_e64 v7, v17, v7 clamp
  1198: s_or_b64 s[0:1], vcc, s[0:1]
  119c: v_cmp_eq_u32_e32 vcc, 0, v8
  11a0: v_mov_b32_e32 v8, v23
  11a4: v_mov_b32_e32 v12, v7
  11a8: s_and_b64 s[0:1], vcc, s[0:1]
  11ac: s_and_saveexec_b64 s[0:1], s[0:1]
  11b0: v_max_f32_e64 v8, -v23, -v23 clamp
  11b8: v_mad_legacy_f32 v15, 0x41200000, -v10, 1.0 clamp    ; 0x41200000=10f
  11c4: v_max_f32_e32 v8, v8, v14
  11c8: v_fmac_f32_e64 v10, -v15, v8
  11d0: v_med3_f32 v8, v10, -1.0, 1.0
  11d8: v_max_f32_e64 v10, v8, v8 clamp
  11e0: v_add_f32_e32 v10, 0xbca3d70a, v10                   ; 0xbca3d70a=-0.02f
  11e8: v_mul_legacy_f32_e64 v12, v17, v10 clamp
  11f0: s_mov_b64 exec, s[0:1]
  11f4: v_max_f32_e64 v8, -v8, -v8 clamp
  11fc: v_sub_f32_e32 v7, v7, v12
  1200: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v12                ; 0x3ca3d70a=0.02f
  1208: v_add_f32_e32 v8, 0xbca3d70a, v8                     ; 0xbca3d70a=-0.02f
  1210: v_cmp_lt_f32_e64 s[0:1], 0x3a83126f, |v7|            ; 0x3a83126f=0.001f
  121c: v_cndmask_b32_e64 v11, 0, -1, vcc
  1224: v_mul_legacy_f32_e64 v8, 0x3f829cbc, v8 clamp        ; 0x3f829cbc=1.020408f
  1230: v_cndmask_b32_e64 v7, 0, -1, s[0:1]
  1238: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v8                 ; 0x3ca3d70a=0.02f
  1240: v_cndmask_b32_e64 v10, 0, -1, vcc
L_1248:
  1248: s_mov_b64 exec, s[2:3]
  124c: v_cmp_eq_u32_e32 vcc, -1, v11
  1250: v_cmp_eq_u32_e64 s[0:1], -1, v7
  1258: s_mov_b64 s[6:7], exec
  125c: v_cndmask_b32_e64 v8, 0, 1, vcc
  1264: v_cmp_eq_u32_e32 vcc, -1, v10
  1268: v_mov_b32_e32 v10, 0
  126c: v_or_b32_e32 v6, v6, v8
  1270: s_or_b64 s[4:5], vcc, s[0:1]
  1274: v_mov_b32_e32 v11, v10
  1278: v_mov_b32_e32 v8, v10
  127c: v_or_b32_e32 v7, 4, v6
  1280: v_cmpx_lt_f32_e32 0, v13
  1284: s_cbranch_execz 73                                   ; -> L_13ac
  1288: s_buffer_load_dword s0, s[32:35], 0x1f8
  1290: s_mov_b32 s1, 0x3ef7c491                             ; 0x3ef7c491=0.4839216f
  1298: s_waitcnt vmcnt(0)
  129c: v_max_f32_e64 v18, v24, v24 clamp
  12a4: v_and_b32_e32 v12, 64, v9
  12a8: v_and_b32_e32 v13, 71, v9
  12b0: v_and_b32_e32 v15, 8, v9
  12b4: v_cmp_eq_u32_e64 s[2:3], 0, v15
  12bc: s_waitcnt lgkmcnt(0)
  12c0: v_fma_mix_f32 v8, s1, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  12c8: v_cmp_eq_u32_e64 s[0:1], 0, v12
  12d0: v_rcp_f32_e32 v10, v8
  12d4: v_and_b32_e32 v11, 0x7fffffff, v10
  12dc: v_cmp_class_f32_e64 vcc, v10, 0x204
  12e8: v_cndmask_b32_e32 v10, v10, v11, vcc
  12ec: v_add_f32_e32 v11, 0xbca3d70a, v18                   ; 0xbca3d70a=-0.02f
  12f4: v_cmp_eq_u32_e32 vcc, 67, v13
  12fc: v_mul_legacy_f32_e64 v9, v10, v11 clamp
  1304: s_or_b64 s[0:1], vcc, s[0:1]
  1308: s_and_b64 s[0:1], s[2:3], s[0:1]
  130c: v_mov_b32_e32 v11, v9
  1310: s_and_saveexec_b64 s[0:1], s[0:1]
  1314: v_max_f32_e64 v11, -v24, -v24 clamp
  131c: v_mad_legacy_f32 v12, 0x41200000, -v18, 1.0 clamp    ; 0x41200000=10f
  1328: v_max_f32_e32 v11, v11, v14
  132c: v_fmac_f32_e64 v18, -v12, v11
  1334: v_med3_f32 v24, v18, -1.0, 1.0
  133c: v_max_f32_e64 v8, v24, v24 clamp
  1344: v_add_f32_e32 v8, 0xbca3d70a, v8                     ; 0xbca3d70a=-0.02f
  134c: v_mul_legacy_f32_e64 v11, v10, v8 clamp
  1354: s_mov_b64 exec, s[0:1]
  1358: v_max_f32_e64 v8, -v24, -v24 clamp
  1360: v_sub_f32_e32 v9, v9, v11
  1364: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v11                ; 0x3ca3d70a=0.02f
  136c: v_add_f32_e32 v8, 0xbca3d70a, v8                     ; 0xbca3d70a=-0.02f
  1374: v_cmp_lt_f32_e64 s[0:1], 0x3a83126f, |v9|            ; 0x3a83126f=0.001f
  1380: v_mul_legacy_f32_e64 v12, 0x3f829cbc, v8 clamp       ; 0x3f829cbc=1.020408f
  138c: v_cndmask_b32_e64 v8, 0, -1, vcc
  1394: v_cndmask_b32_e64 v10, 0, -1, s[0:1]
  139c: v_cmp_lt_f32_e32 vcc, 0x3ca3d70a, v12                ; 0x3ca3d70a=0.02f
  13a4: v_cndmask_b32_e64 v11, 0, -1, vcc
L_13ac:
  13ac: s_mov_b64 exec, s[6:7]
  13b0: v_cmp_eq_u32_e32 vcc, -1, v11
  13b4: v_cmp_eq_u32_e64 s[0:1], -1, v10
  13bc: s_or_b64 s[0:1], vcc, s[0:1]
  13c0: v_cmp_eq_u32_e32 vcc, -1, v8
  13c4: v_cndmask_b32_e64 v8, 0, 1, vcc
  13cc: s_or_b64 vcc, s[4:5], s[0:1]
  13d0: v_cndmask_b32_e32 v6, v6, v7, vcc
  13d4: v_or_b32_e32 v18, v6, v8
L_13d8:
  13d8: s_mov_b64 exec, s[16:17]
  13dc: v_or_b32_e32 v1, v1, v0
  13e0: v_mov_b32_e32 v0, 0
  13e4: s_mov_b64 s[0:1], exec
  13e8: v_cmpx_eq_u32_e32 0, v1
  13ec: v_mov_b32_e32 v1, 0
  13f0: v_mov_b32_e32 v0, -1
  13f4: ds_write_b32 v1, v1
  13fc: s_mov_b64 exec, s[0:1]
  1400: v_mov_b32_e32 v1, 0
  1404: s_waitcnt lgkmcnt(0)
  1408: ds_or_b32 v1, v18
  1410: s_waitcnt lgkmcnt(0)
  1414: v_cmpx_eq_u32_e32 -1, v0
  1418: s_cbranch_execz 13                                   ; -> L_1450
  141c: v_bfe_u32 v7, v4, 4, 27
  1424: v_mov_b32_e32 v4, 0
  1428: s_load_dwordx8 s[0:7], s[40:41], 0xc0
  1430: v_bfe_u32 v1, v5, 4, 27
  1438: ds_read_b32 v4, v4
  1440: s_waitcnt lgkmcnt(0)
  1444: image_atomic_or v4, [v7,v1], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
L_1450:
  1450: s_endpgm
