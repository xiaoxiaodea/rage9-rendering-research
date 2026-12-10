; ============================================================================
; SHADER: BilateralGrid:CS_ComputeLuminanceBilateralGrid_fd055897_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xbcc (2660B, header) | INSNS: 463 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   sampler root=immediate_sampler slot= 6 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg= 72 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 74 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 75 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 76 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=  6 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=79 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=74 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=75 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=76 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=6 tbl_off=0x018
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s92, s5
  0008: s_mov_b32 s93, 0
  000c: s_mov_b32 s5, 0
  0010: s_load_dwordx8 s[40:47], s[92:93], 64
  0018: s_load_dwordx8 s[48:55], s[92:93], 32
  0020: s_load_dwordx8 s[56:63], s[92:93], null
  0028: v_mov_b32_e32 v2, 4
  002c: s_load_dwordx4 s[72:75], s[4:5], 0x80
  0034: s_load_dwordx4 s[0:3], s[92:93], 0x80
  003c: v_lshlrev_b32_e32 v4, 3, v0
  0040: v_mov_b32_e32 v5, 0
  0044: v_lshl_add_u32 v6, s7, 6, v1
  004c: s_mov_b32 s99, 0
  0050: v_add_lshl_u32 v4, v1, v4, 7
  0058: ds_write2_b32 v4, v5, v5 offset0:2 offset1:3
  0060: ds_write2_b32 v4, v5, v5 offset1:1
  0068: ds_write2_b32 v4, v5, v5 offset0:6 offset1:7
  0070: ds_write2_b32 v4, v5, v5 offset0:4 offset1:5
  0078: ds_write2_b32 v4, v5, v5 offset0:10 offset1:11
  0080: ds_write2_b32 v4, v5, v5 offset0:8 offset1:9
  0088: s_waitcnt lgkmcnt(0)
  008c: image_load v[2:3], v2, s[56:63] dmask:0x6 dim:SQ_RSRC_IMG_2D unorm a16
  0094: ds_write2_b32 v4, v5, v5 offset0:14 offset1:15
  009c: ds_write2_b32 v4, v5, v5 offset0:12 offset1:13
  00a4: s_buffer_load_dwordx4 s[76:79], s[0:3], 0xf0
  00ac: s_buffer_load_dwordx16 s[8:23], s[0:3], 0x70
  00b4: s_buffer_load_dwordx2 s[4:5], s[0:3], null
  00bc: s_buffer_load_dwordx4 s[80:83], s[0:3], 16
  00c4: s_buffer_load_dword s98, s[0:3], 44
  00cc: s_buffer_load_dwordx16 s[24:39], s[0:3], 48
  00d4: s_waitcnt lgkmcnt(0)
  00d8: s_buffer_load_dword s29, s[0:3], 0xe0
  00e0: s_buffer_load_dwordx4 s[84:87], s[0:3], 0xd0
  00e8: s_buffer_load_dwordx8 s[64:71], s[0:3], 0xb0
  00f0: ds_write2_b32 v4, v5, v5 offset0:18 offset1:19
  00f8: ds_write2_b32 v4, v5, v5 offset0:16 offset1:17
  0100: ds_write2_b32 v4, v5, v5 offset0:22 offset1:23
  0108: ds_write2_b32 v4, v5, v5 offset0:20 offset1:21
  0110: ds_write2_b32 v4, v5, v5 offset0:26 offset1:27
  0118: ds_write2_b32 v4, v5, v5 offset0:24 offset1:25
  0120: ds_write2_b32 v4, v5, v5 offset0:30 offset1:31
  0128: ds_write2_b32 v4, v5, v5 offset0:28 offset1:29
  0130: v_lshl_add_u32 v5, s6, 6, v0
  0138: s_waitcnt lgkmcnt(0)
  013c: s_cmp_lg_u32 s4, 0
  0140: s_cselect_b64 s[2:3], exec, 0
  0144: s_cmp_lg_u32 s98, 0
  0148: s_cselect_b64 s[94:95], exec, 0
  014c: s_waitcnt vmcnt(0)
  0150: v_add_f32_e32 v7, 0x322bcc77, v2                     ; 0x322bcc77=f16(-17.859,0.19275)
  0158: v_add_f32_e32 v8, 0x322bcc77, v3                     ; 0x322bcc77=f16(-17.859,0.19275)
L_0160:
  0160: v_add_nc_u32_e32 v10, s99, v6
  0164: s_mov_b32 s104, 0
  0168: v_cvt_f32_u32_e32 v9, v10
  016c: v_cmp_gt_u32_e64 s[0:1], s79, v10
  0174: v_add_f32_e32 v12, 0.5, v9
  0178: v_mul_legacy_f32_e32 v46, s77, v12
  017c: v_fma_f32 v10, s77, v12, -s39 clamp
  0184: v_fma_f32 v12, s77, v12, -s81
  018c: v_mul_legacy_f32_e64 v11, s13, v46 clamp
  0194: s_nop 0
L_0198:
  0198: v_add_nc_u32_e32 v13, s104, v5
  019c: v_cmp_gt_u32_e32 vcc, s78, v13
  01a0: s_and_b64 s[88:89], vcc, s[0:1]
  01a4: s_and_saveexec_b64 s[96:97], s[88:89]
  01a8: s_cbranch_execz 0x117                                ; -> L_0608
  01ac: s_nop 0
  01b0: v_mov_b32_e32 v14, 2
  01b4: v_mov_b32_e32 v17, 3
  01b8: v_cvt_f32_u32_e32 v13, v13
  01bc: s_movk_i32 s88, 0x92
  01c0: s_mov_b32 s89, 0xc00000
  01c8: image_load v[14:16], v14, s[56:63] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm a16
  01d0: image_load v[17:19], v17, s[56:63] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm a16
  01d8: v_add_f32_e32 v23, 0.5, v13
  01dc: s_mov_b32 s90, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  01e4: s_mov_b32 s91, 0
  01e8: v_mul_legacy_f32_e64 v24, s12, v10 clamp
  01f0: v_add_f32_e64 v26, s35, v11 clamp
  01f8: v_mul_legacy_f32_e32 v45, s76, v23
  01fc: v_fma_f32 v23, s76, v23, -s64 clamp
  0204: s_andn2_b64 vcc, exec, s[2:3]
  0208: v_sub_f32_e64 v22, v24, s11 clamp
  0210: image_sample_lz v[49:51], v[45:46], s[48:55], s[88:91] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0218: v_mul_legacy_f32_e64 v23, s69, v23 clamp
  0220: v_mul_legacy_f32_e64 v25, s70, v45 clamp
  0228: v_sub_f32_e64 v21, v23, s68 clamp
  0230: v_add_f32_e64 v25, s20, v25 clamp
  0238: s_waitcnt vmcnt(2)
  023c: v_fma_f32 v31, s16, v16, s8
  0244: v_fma_f32 v32, s16, v16, s9
  024c: v_fma_f32 v16, s16, v16, s10
  0254: v_fma_f32 v27, s14, v14, s32
  025c: v_fma_f32 v28, s14, v14, s33
  0264: v_fma_f32 v14, s14, v14, s34
  026c: v_fma_f32 v29, s15, v15, s36
  0274: v_fma_f32 v30, s15, v15, s37
  027c: v_fma_f32 v15, s15, v15, s38
  0284: s_waitcnt vmcnt(1)
  0288: v_fma_f32 v34, s71, v17, s18
  0290: v_fma_f32 v33, s71, v17, s17
  0298: v_fma_f32 v37, s85, v19, s65
  02a0: v_fma_f32 v17, s71, v17, s19
  02a8: v_fma_f32 v38, s85, v19, s66
  02b0: v_fma_f32 v19, s85, v19, s67
  02b8: v_max_f32_e32 v48, s29, v27
  02bc: v_max_f32_e32 v31, s29, v31
  02c0: v_max_f32_e32 v53, s29, v28
  02c4: v_max_f32_e32 v32, s29, v32
  02c8: v_max_f32_e32 v13, s29, v14
  02cc: v_max_f32_e32 v16, s29, v16
  02d0: v_fma_f32 v35, s84, v18, s21
  02d8: v_fma_f32 v36, s84, v18, s22
  02e0: v_fma_f32 v18, s84, v18, s23
  02e8: v_max_f32_e32 v29, s29, v29
  02ec: v_add_f32_e32 v39, v31, v48
  02f0: v_max_f32_e32 v23, s29, v30
  02f4: v_add_f32_e32 v40, v32, v53
  02f8: v_max_f32_e32 v15, s29, v15
  02fc: v_add_f32_e32 v41, v16, v13
  0300: v_max_f32_e32 v20, s29, v33
  0304: v_max_f32_e32 v37, s29, v37
  0308: v_max_f32_e32 v34, s29, v34
  030c: v_max_f32_e32 v27, s29, v38
  0310: v_max_f32_e32 v47, s29, v17
  0314: v_max_f32_e32 v9, s29, v19
  0318: v_fma_f32 v39, v39, 0.5, -v29
  0320: v_fma_f32 v40, v40, 0.5, -v23
  0328: v_fma_f32 v41, v41, 0.5, -v15
  0330: v_max_f32_e32 v35, s29, v35
  0334: v_add_f32_e32 v42, v37, v20
  0338: v_max_f32_e32 v36, s29, v36
  033c: v_add_f32_e32 v43, v27, v34
  0340: v_max_f32_e32 v18, s29, v18
  0344: v_add_f32_e32 v44, v9, v47
  0348: v_fmac_f32_e32 v29, s86, v39
  034c: v_fmac_f32_e32 v23, s86, v40
  0350: v_fma_f32 v42, v42, 0.5, -v35
  0358: v_fma_f32 v43, v43, 0.5, -v36
  0360: v_fma_f32 v44, v44, 0.5, -v18
  0368: v_fmac_f32_e32 v15, s86, v41
  036c: v_sub_f32_e32 v39, v29, v48
  0370: v_fmac_f32_e32 v35, s87, v42
  0374: v_fmac_f32_e32 v36, s87, v43
  0378: v_fmac_f32_e32 v18, s87, v44
  037c: v_sub_f32_e32 v40, v23, v53
  0380: v_sub_f32_e32 v55, v15, v13
  0384: v_sub_f32_e32 v31, v31, v29
  0388: v_sub_f32_e32 v32, v32, v23
  038c: v_sub_f32_e32 v16, v16, v15
  0390: v_sub_f32_e32 v42, v35, v20
  0394: v_sub_f32_e32 v43, v36, v34
  0398: v_sub_f32_e32 v44, v18, v47
  039c: v_sub_f32_e32 v14, v37, v35
  03a0: v_sub_f32_e32 v38, v27, v36
  03a4: v_sub_f32_e32 v19, v9, v18
  03a8: v_fmac_f32_e32 v48, v39, v26
  03ac: v_fmac_f32_e32 v29, v31, v22
  03b0: v_fmac_f32_e32 v53, v40, v26
  03b4: v_fmac_f32_e32 v13, v55, v26
  03b8: v_fmac_f32_e32 v15, v16, v22
  03bc: v_fmac_f32_e32 v23, v32, v22
  03c0: v_sub_f32_e32 v27, v29, v48
  03c4: v_fmac_f32_e32 v18, v19, v21
  03c8: v_fmac_f32_e32 v47, v44, v25
  03cc: v_sub_f32_e32 v15, v15, v13
  03d0: v_sub_f32_e32 v19, v23, v53
  03d4: v_fmac_f32_e32 v20, v42, v25
  03d8: v_fmac_f32_e32 v35, v14, v21
  03dc: v_fmac_f32_e32 v34, v43, v25
  03e0: v_fmac_f32_e32 v36, v38, v21
  03e4: v_sub_f32_e32 v18, v18, v47
  03e8: v_fmac_f32_e32 v53, v19, v46
  03ec: v_sub_f32_e32 v23, v35, v20
  03f0: v_fmac_f32_e32 v13, v15, v46
  03f4: v_sub_f32_e32 v24, v36, v34
  03f8: v_fmac_f32_e32 v48, v27, v46
  03fc: v_fmac_f32_e32 v47, v18, v45
  0400: v_fmac_f32_e32 v20, v23, v45
  0404: s_waitcnt vmcnt(0)
  0408: v_mul_legacy_f32_e32 v14, v13, v51
  040c: v_fmac_f32_e32 v34, v24, v45
  0410: v_mul_legacy_f32_e32 v15, v48, v49
  0414: v_mul_legacy_f32_e32 v16, v53, v50
  0418: v_mul_legacy_f32_e32 v14, v14, v47
  041c: v_mul_legacy_f32_e32 v15, v15, v20
  0420: v_mul_legacy_f32_e32 v16, v16, v34
  0424: s_cbranch_vccnz 56                                   ; -> L_0508
  0428: v_mov_b32_e32 v17, 0
  042c: s_andn2_b64 vcc, exec, s[94:95]
  0430: s_cbranch_vccnz 33                                   ; -> L_04b8
  0434: s_nop 0
  0438: v_subrev_f32_e32 v17, s80, v45
  043c: s_mov_b64 s[88:89], exec
  0440: v_mul_legacy_f32_e32 v18, s26, v17
  0444: v_mul_legacy_f32_e32 v17, s24, v17
  0448: v_fmac_f32_e32 v18, s27, v12
  044c: v_fmac_f32_e32 v17, s25, v12
  0450: v_mul_legacy_f32_e32 v18, s83, v18
  0454: v_mul_legacy_f32_e32 v17, s82, v17
  0458: v_fma_f32 v18, v18, v18, -s28
  0460: v_fmac_f32_e32 v18, v17, v17
  0464: v_mul_legacy_f32_e32 v17, s31, v18
  0468: v_max_f32_e32 v17, 0, v17
  046c: v_cmpx_gt_f32_e32 1.0, v17
  0470: v_mul_legacy_f32_e32 v17, 0xc1200000, v17            ; 0xc1200000=-10f
  0478: v_exp_f32_e32 v17, v17
  047c: v_sub_f32_e32 v17, 1.0, v17
  0480: s_andn2_b64 exec, s[88:89], exec
  0484: s_nop 0
  0488: v_add_f32_e32 v18, -2.0, v17
  048c: v_add_f32_e32 v17, -1.0, v17
  0490: v_mul_legacy_f32_e32 v18, 0x41200000, v18            ; 0x41200000=10f
  0498: v_cmp_lt_f32_e32 vcc, 0, v17
  049c: v_exp_f32_e32 v18, v18
  04a0: v_cndmask_b32_e32 v17, 0, v18, vcc
  04a4: v_add_f32_e32 v17, 0x3f7f8034, v17                   ; 0x3f7f8034=0.99805f
  04ac: s_nop 0
  04b0: s_mov_b64 exec, s[88:89]
  04b4: v_mul_legacy_f32_e32 v17, s98, v17
L_04b8:
  04b8: s_movk_i32 s88, 0x92
  04bc: s_mov_b32 s89, 0xc00000
  04c4: s_mov_b32 s90, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  04cc: s_mov_b32 s91, 0
  04d0: v_max_f32_e64 v13, v17, v17 clamp
  04d8: image_sample_lz v[18:20], v[45:46], s[40:47], s[88:91] dmask:0x7 dim:SQ_RSRC_IMG_2D
  04e0: v_fma_f32 v13, v13, s5, s4 clamp
  04e8: s_waitcnt vmcnt(0)
  04ec: v_sub_f32_e32 v22, v18, v15
  04f0: v_sub_f32_e32 v18, v19, v16
  04f4: v_sub_f32_e32 v19, v20, v14
  04f8: v_fmac_f32_e32 v15, v22, v13
  04fc: v_fmac_f32_e32 v16, v18, v13
  0500: v_fmac_f32_e32 v14, v19, v13
  0504: s_nop 0
L_0508:
  0508: s_buffer_load_dword s30, s[72:75], null
  0510: s_waitcnt lgkmcnt(0)
  0514: v_mul_legacy_f32_e32 v13, s30, v16
  0518: v_mul_legacy_f32_e32 v15, s30, v15
  051c: v_mul_legacy_f32_e32 v14, s30, v14
  0520: v_mul_legacy_f32_e32 v13, 0x3f372474, v13            ; 0x3f372474=0.7154f
  0528: v_fmac_f32_e32 v13, 0x3e59999a, v15                  ; 0x3e59999a=0.2125f
  0530: v_log_f32_e32 v15, v8
  0534: v_fmac_f32_e32 v13, 0x3d93a92a, v14                  ; 0x3d93a92a=0.0721f
  053c: v_log_f32_e32 v14, v7
  0540: v_max_f32_e32 v13, v2, v13
  0544: v_min_f32_e32 v13, v13, v3
  0548: v_sub_f32_e32 v15, v15, v14
  054c: v_add_f32_e32 v13, 0x322bcc77, v13                   ; 0x322bcc77=f16(-17.859,0.19275)
  0554: v_max_f32_e32 v15, 0x322bcc77, v15                   ; 0x322bcc77=f16(-17.859,0.19275)
  055c: v_log_f32_e32 v13, v13
  0560: v_rcp_f32_e32 v15, v15
  0564: v_sub_f32_e32 v13, v13, v14
  0568: v_mul_legacy_f32_e32 v13, v15, v13
  056c: v_max_f32_e64 v14, v13, v13 clamp
  0574: v_mul_legacy_f32_e32 v13, 0x44000000, v13            ; 0x44000000=512f
  057c: v_mul_legacy_f32_e32 v14, 0x41f80000, v14            ; 0x41f80000=31f
  0584: v_fract_f32_e32 v15, v14
  0588: v_cvt_u32_f32_e32 v14, v14
  058c: v_sub_f32_e32 v16, 1.0, v15
  0590: v_mul_legacy_f32_e32 v17, 0x44000000, v15            ; 0x44000000=512f
  0598: v_min_u32_e32 v14, 31, v14
  059c: v_mul_legacy_f32_e32 v15, v13, v15
  05a0: v_mul_legacy_f32_e32 v18, 0x44000000, v16            ; 0x44000000=512f
  05a8: v_mul_legacy_f32_e32 v13, v13, v16
  05ac: v_cvt_u32_f32_e32 v16, v17
  05b0: v_cvt_u32_f32_e32 v15, v15
  05b4: v_cvt_u32_f32_e32 v17, v18
  05b8: v_add_nc_u32_e32 v18, 1, v14
  05bc: v_cvt_u32_f32_e32 v13, v13
  05c0: v_and_b32_e32 v16, 0xffff, v16
  05c8: v_lshl_add_u32 v14, v14, 2, v4
  05d0: v_and_b32_e32 v19, 0xffff, v17
  05d8: v_min_u32_e32 v18, 31, v18
  05dc: v_lshl_or_b32 v15, v15, 16, v16
  05e4: v_lshl_or_b32 v13, v13, 16, v19
  05ec: v_lshl_add_u32 v16, v18, 2, v4
  05f4: ds_add_u32 v14, v13
  05fc: ds_add_u32 v16, v15
  0604: s_nop 0
L_0608:
  0608: s_mov_b64 exec, s[96:97]
  060c: s_add_i32 s104, s104, 8
  0610: s_cmp_gt_u32 s104, 63
  0614: s_cbranch_scc0 -288                                  ; -> L_0198
  0618: s_add_i32 s99, s99, 8
  061c: s_cmp_gt_u32 s99, 63
  0620: s_cbranch_scc0 -305                                  ; -> L_0160
  0624: v_lshl_add_u32 v32, v1, 3, v0
  062c: s_waitcnt lgkmcnt(0)
  0630: v_cmpx_gt_u32_e32 32, v32
  0634: s_cbranch_execz 0x10a                                ; -> L_0a60
  0638: v_log_f32_e32 v2, v7
  063c: s_mov_b32 s1, 0
  0640: v_log_f32_e32 v1, v8
  0644: v_sub_f32_e32 v1, v1, v2
  0648: v_max_f32_e32 v1, 0x322bcc77, v1                     ; 0x322bcc77=f16(-17.859,0.19275)
  0650: v_rcp_f32_e32 v33, v1
  0654: v_mov_b32_e32 v1, 0
  0658: v_mov_b32_e32 v0, v1
  065c: v_rcp_f32_e32 v4, v33
L_0660:
  0660: s_lshl_b32 s0, s1, 5
  0664: s_add_i32 s1, s1, 2
  0668: v_add_lshl_u32 v18, v32, s0, 2
  0670: s_cmp_eq_u32 s1, 8
  0674: ds_read2st64_b32 v[6:7], v18 offset1:4
  067c: ds_read2st64_b32 v[8:9], v18 offset0:8 offset1:12
  0684: ds_read2st64_b32 v[10:11], v18 offset0:16 offset1:20
  068c: ds_read2st64_b32 v[12:13], v18 offset0:24 offset1:28
  0694: v_add_nc_u32_e32 v14, 0x80, v18
  069c: v_add_nc_u32_e32 v16, 0x880, v18
  06a4: ds_read2st64_b32 v[14:15], v14 offset1:4
  06ac: ds_read2st64_b32 v[16:17], v16 offset1:4
  06b4: s_waitcnt lgkmcnt(5)
  06b8: v_cvt_f32_u32_sdwa v19, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  06c0: v_cvt_f32_u32_sdwa v6, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  06c8: v_cvt_f32_u32_sdwa v43, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  06d0: s_waitcnt lgkmcnt(4)
  06d4: v_cvt_f32_u32_sdwa v21, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  06dc: v_cvt_f32_u32_sdwa v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  06e4: v_mul_legacy_f32_e32 v27, 0x3b000000, v19            ; 0x3b000000=0.001953125f
  06ec: v_fmac_f32_e32 v0, 0x3b000000, v19                   ; 0x3b000000=0.001953125f
  06f4: v_mul_legacy_f32_e32 v19, 0x3b000000, v43            ; 0x3b000000=0.001953125f
  06fc: v_mul_legacy_f32_e32 v6, 0x3b000000, v6              ; 0x3b000000=0.001953125f
  0704: v_cvt_f32_u32_sdwa v22, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  070c: v_mul_legacy_f32_e32 v27, v27, v2
  0710: v_cvt_f32_u32_sdwa v8, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0718: v_mul_legacy_f32_e32 v28, 0x3b000000, v21            ; 0x3b000000=0.001953125f
  0720: v_mul_legacy_f32_e32 v34, 0x3b000000, v7             ; 0x3b000000=0.001953125f
  0728: v_mul_legacy_f32_e32 v19, v19, v2
  072c: v_fmac_f32_e32 v6, v27, v33
  0730: s_waitcnt lgkmcnt(3)
  0734: v_cvt_f32_u32_sdwa v23, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  073c: s_waitcnt lgkmcnt(2)
  0740: v_cvt_f32_u32_sdwa v25, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0748: v_cvt_f32_u32_sdwa v9, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0750: v_cvt_f32_u32_sdwa v12, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0758: v_fmac_f32_e32 v1, v6, v4
  075c: v_fmac_f32_e32 v34, v19, v33
  0760: v_mul_legacy_f32_e32 v35, 0x3b000000, v8             ; 0x3b000000=0.001953125f
  0768: v_mul_legacy_f32_e32 v20, v28, v2
  076c: v_mul_legacy_f32_e32 v29, 0x3b000000, v22            ; 0x3b000000=0.001953125f
  0774: v_cvt_f32_u32_sdwa v10, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  077c: v_cvt_f32_u32_sdwa v39, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0784: v_mul_legacy_f32_e32 v3, 0x3b000000, v9              ; 0x3b000000=0.001953125f
  078c: v_mul_legacy_f32_e32 v47, 0x3b000000, v23            ; 0x3b000000=0.001953125f
  0794: v_mul_legacy_f32_e32 v6, 0x3b000000, v12             ; 0x3b000000=0.001953125f
  079c: v_mul_legacy_f32_e32 v12, v29, v2
  07a0: v_fmac_f32_e32 v35, v20, v33
  07a4: v_fmac_f32_e32 v1, v34, v4
  07a8: v_cvt_f32_u32_sdwa v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  07b0: v_fmac_f32_e32 v0, 0x3b000000, v43                   ; 0x3b000000=0.001953125f
  07b8: v_mul_legacy_f32_e32 v10, 0x3b000000, v10            ; 0x3b000000=0.001953125f
  07c0: v_mul_legacy_f32_e32 v19, v47, v2
  07c4: v_mul_legacy_f32_e32 v31, 0x3b000000, v39            ; 0x3b000000=0.001953125f
  07cc: v_fmac_f32_e32 v3, v12, v33
  07d0: v_fmac_f32_e32 v1, v35, v4
  07d4: v_cvt_f32_u32_sdwa v26, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  07dc: v_fmac_f32_e32 v0, 0x3b000000, v21                   ; 0x3b000000=0.001953125f
  07e4: v_mul_legacy_f32_e32 v11, 0x3b000000, v11            ; 0x3b000000=0.001953125f
  07ec: v_mul_legacy_f32_e32 v12, v31, v2
  07f0: v_mul_legacy_f32_e32 v27, 0x3b000000, v25            ; 0x3b000000=0.001953125f
  07f8: v_fmac_f32_e32 v1, v3, v4
  07fc: v_fmac_f32_e32 v10, v19, v33
  0800: v_mul_legacy_f32_e32 v7, 0x3b000000, v26             ; 0x3b000000=0.001953125f
  0808: v_fmac_f32_e32 v0, 0x3b000000, v22                   ; 0x3b000000=0.001953125f
  0810: v_cvt_f32_u32_sdwa v13, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0818: v_mul_legacy_f32_e32 v3, v27, v2
  081c: v_fmac_f32_e32 v1, v10, v4
  0820: v_fmac_f32_e32 v11, v12, v33
  0824: s_waitcnt lgkmcnt(1)
  0828: v_cvt_f32_u32_sdwa v9, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0830: v_fmac_f32_e32 v0, 0x3b000000, v23                   ; 0x3b000000=0.001953125f
  0838: v_cvt_f32_u32_sdwa v10, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0840: v_mul_legacy_f32_e32 v22, 0x3b000000, v13            ; 0x3b000000=0.001953125f
  0848: v_mul_legacy_f32_e32 v7, v7, v2
  084c: v_fmac_f32_e32 v1, v11, v4
  0850: v_fmac_f32_e32 v6, v3, v33
  0854: v_mul_legacy_f32_e32 v12, 0x3b000000, v9             ; 0x3b000000=0.001953125f
  085c: v_fmac_f32_e32 v0, 0x3b000000, v39                   ; 0x3b000000=0.001953125f
  0864: v_cvt_f32_u32_sdwa v11, v15 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  086c: v_fmac_f32_e32 v22, v7, v33
  0870: v_fmac_f32_e32 v1, v6, v4
  0874: v_mul_legacy_f32_e32 v19, 0x3b000000, v10            ; 0x3b000000=0.001953125f
  087c: v_mul_legacy_f32_e32 v6, v12, v2
  0880: v_add_nc_u32_e32 v7, 0x1080, v18
  0888: v_fmac_f32_e32 v0, 0x3b000000, v25                   ; 0x3b000000=0.001953125f
  0890: v_cvt_f32_u32_sdwa v12, v15 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0898: v_mul_legacy_f32_e32 v13, 0x3b000000, v11            ; 0x3b000000=0.001953125f
  08a0: v_fmac_f32_e32 v19, v6, v33
  08a4: ds_read2st64_b32 v[6:7], v7 offset1:4
  08ac: v_fmac_f32_e32 v0, 0x3b000000, v26                   ; 0x3b000000=0.001953125f
  08b4: v_mul_legacy_f32_e32 v3, 0x3b000000, v12             ; 0x3b000000=0.001953125f
  08bc: v_mul_legacy_f32_e32 v8, v13, v2
  08c0: s_waitcnt lgkmcnt(1)
  08c4: v_cvt_f32_u32_sdwa v13, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  08cc: v_add_nc_u32_e32 v10, 0x1880, v18
  08d4: v_fmac_f32_e32 v0, 0x3b000000, v9                    ; 0x3b000000=0.001953125f
  08dc: v_fmac_f32_e32 v1, v22, v4
  08e0: v_fmac_f32_e32 v3, v8, v33
  08e4: v_cvt_f32_u32_sdwa v8, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  08ec: v_mul_legacy_f32_e32 v9, 0x3b000000, v13             ; 0x3b000000=0.001953125f
  08f4: v_fmac_f32_e32 v0, 0x3b000000, v11                   ; 0x3b000000=0.001953125f
  08fc: v_cvt_f32_u32_sdwa v11, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0904: v_fmac_f32_e32 v1, v19, v4
  0908: v_mul_legacy_f32_e32 v14, 0x3b000000, v8             ; 0x3b000000=0.001953125f
  0910: v_mul_legacy_f32_e32 v15, v9, v2
  0914: ds_read2st64_b32 v[8:9], v10 offset1:4
  091c: v_mul_legacy_f32_e32 v23, 0x3b000000, v11            ; 0x3b000000=0.001953125f
  0924: v_cvt_f32_u32_sdwa v16, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  092c: v_fmac_f32_e32 v0, 0x3b000000, v13                   ; 0x3b000000=0.001953125f
  0934: s_waitcnt lgkmcnt(1)
  0938: v_cvt_f32_u32_sdwa v19, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0940: v_cvt_f32_u32_sdwa v6, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0948: v_fmac_f32_e32 v14, v15, v33
  094c: v_fmac_f32_e32 v1, v3, v4
  0950: v_mul_legacy_f32_e32 v15, 0x3b000000, v16            ; 0x3b000000=0.001953125f
  0958: v_mul_legacy_f32_e32 v10, v23, v2
  095c: v_mul_legacy_f32_e32 v13, 0x3b000000, v19            ; 0x3b000000=0.001953125f
  0964: v_mul_legacy_f32_e32 v6, 0x3b000000, v6              ; 0x3b000000=0.001953125f
  096c: v_fmac_f32_e32 v1, v14, v4
  0970: v_fmac_f32_e32 v0, 0x3b000000, v11                   ; 0x3b000000=0.001953125f
  0978: v_fmac_f32_e32 v15, v10, v33
  097c: v_cvt_f32_u32_sdwa v10, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0984: v_mul_legacy_f32_e32 v3, v13, v2
  0988: v_cvt_f32_u32_sdwa v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0990: v_fmac_f32_e32 v0, 0x3b000000, v19                   ; 0x3b000000=0.001953125f
  0998: v_fmac_f32_e32 v1, v15, v4
  099c: v_mul_legacy_f32_e32 v11, 0x3b000000, v10            ; 0x3b000000=0.001953125f
  09a4: s_waitcnt lgkmcnt(0)
  09a8: v_cvt_f32_u32_sdwa v13, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  09b0: v_fmac_f32_e32 v6, v3, v33
  09b4: v_cvt_f32_u32_sdwa v8, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  09bc: v_mul_legacy_f32_e32 v18, 0x3b000000, v7             ; 0x3b000000=0.001953125f
  09c4: v_mul_legacy_f32_e32 v11, v11, v2
  09c8: v_mul_legacy_f32_e32 v12, 0x3b000000, v13            ; 0x3b000000=0.001953125f
  09d0: v_fmac_f32_e32 v1, v6, v4
  09d4: v_cvt_f32_u32_sdwa v6, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  09dc: v_mul_legacy_f32_e32 v14, 0x3b000000, v8             ; 0x3b000000=0.001953125f
  09e4: v_fmac_f32_e32 v18, v11, v33
  09e8: v_mul_legacy_f32_e32 v11, v12, v2
  09ec: v_cvt_f32_u32_sdwa v9, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  09f4: v_mul_legacy_f32_e32 v12, 0x3b000000, v6             ; 0x3b000000=0.001953125f
  09fc: v_fmac_f32_e32 v0, 0x3b000000, v10                   ; 0x3b000000=0.001953125f
  0a04: v_fmac_f32_e32 v1, v18, v4
  0a08: v_fmac_f32_e32 v14, v11, v33
  0a0c: v_mul_legacy_f32_e32 v10, 0x3b000000, v9             ; 0x3b000000=0.001953125f
  0a14: v_mul_legacy_f32_e32 v3, v12, v2
  0a18: v_fmac_f32_e32 v0, 0x3b000000, v13                   ; 0x3b000000=0.001953125f
  0a20: v_fmac_f32_e32 v1, v14, v4
  0a24: v_fmac_f32_e32 v10, v3, v33
  0a28: v_fmac_f32_e32 v0, 0x3b000000, v6                    ; 0x3b000000=0.001953125f
  0a30: v_fmac_f32_e32 v1, v10, v4
  0a34: s_cbranch_scc0 -246                                  ; -> L_0660
  0a38: s_load_dwordx8 s[8:15], s[92:93], 96
  0a40: v_mov_b32_e32 v2, v0
  0a44: v_mov_b32_e32 v3, v1
  0a48: v_mov_b32_e32 v4, v1
  0a4c: v_mov_b32_e32 v30, s6
  0a50: v_mov_b32_e32 v31, s7
  0a54: s_waitcnt lgkmcnt(0)
  0a58: image_store v[1:4], v[30:32], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
L_0a60:
  0a60: s_endpgm
