; ============================================================================
; SHADER: alphaResolve:CS_AlphTransmissionPrefilterMip_610a2fad_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xcb4 (2892B, header) | INSNS: 544 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (14 entries):
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=17 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg= 72 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x4f8 (1272) reg= 65 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=243 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=240 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=236 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 27 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 25 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 23 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 24 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 28 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 26 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 23 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=247 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=249 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=250 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=251 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=252 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=243 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=240 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=236 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=27 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=25 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=23 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=24 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=28 tbl_off=0x038
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b64 s[40:41], exec
  0008: s_wqm_b64 exec, exec
  000c: s_mov_b32 s42, s5
  0010: s_mov_b32 s43, 0
  0014: v_mov_b32_e32 v1, 0
  0018: s_load_dwordx4 s[36:39], s[42:43], 0x120
  0020: s_mov_b32 s5, 0
  0024: s_waitcnt lgkmcnt(0)
  0028: s_buffer_load_dword s0, s[36:39], 56
  0030: s_waitcnt lgkmcnt(0)
  0034: s_cmp_eq_u32 s0, 0
  0038: s_cbranch_scc1 6                                     ; -> L_0054
  003c: s_load_dwordx8 s[8:15], s[4:5], 0x13e0
  0044: v_mov_b32_e32 v1, 0
  0048: s_waitcnt lgkmcnt(0)
  004c: image_load v1, v1, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
L_0054:
  0054: v_and_b32_e32 v2, 0x5555, v0
  005c: v_lshlrev_b32_e32 v3, 15, v0
  0060: s_buffer_load_dwordx2 s[0:1], s[36:39], null
  0068: v_and_or_b32 v2, v3, 0x55550000, v2                  ; 0x55550000=f16(0,85.312)
  0074: v_lshrrev_b32_e32 v3, 1, v2
  0078: v_or_b32_e32 v10, v3, v2
  007c: v_and_b32_e32 v2, 0x33333333, v10                    ; 0x33333333=f16(0.22498,0.22498)
  0084: v_lshrrev_b32_e32 v3, 2, v2
  0088: v_or_b32_e32 v9, v3, v2
  008c: v_and_b32_e32 v2, 0xf0f0f0f, v9
  0094: v_lshrrev_b32_e32 v3, 4, v2
  0098: v_or_b32_e32 v6, v3, v2
  009c: v_and_b32_e32 v4, 0xff, v6
  00a4: v_bfe_u32 v5, v6, 16, 8
  00ac: v_lshl_add_u32 v2, s6, 4, v4
  00b4: v_lshl_add_u32 v3, s7, 4, v5
  00bc: s_waitcnt lgkmcnt(0)
  00c0: v_cmp_gt_u32_e32 vcc, s0, v2
  00c4: v_cmp_gt_u32_e64 s[0:1], s1, v3
  00cc: s_and_b64 s[0:1], vcc, s[0:1]
  00d0: s_and_saveexec_b64 s[0:1], s[0:1]
  00d4: s_cbranch_execz 0x29c                                ; -> L_0b48
  00d8: s_load_dwordx4 s[0:3], s[4:5], 0x4c0
  00e0: s_load_dwordx8 s[12:19], s[42:43], 64
  00e8: s_load_dwordx8 s[28:35], s[42:43], 32
  00f0: s_load_dwordx8 s[4:11], s[42:43], null
  00f8: s_load_dwordx8 s[20:27], s[42:43], 0xa0
  0100: v_lshlrev_b32_e32 v15, 1, v2
  0104: v_lshlrev_b32_e32 v16, 1, v3
  0108: s_movk_i32 s56, 0x92
  010c: s_mov_b32 s57, 0xc00000
  0114: s_brev_b32 s58, 40
  0118: v_cvt_f32_u32_e32 v7, v15
  011c: v_cvt_f32_u32_e32 v8, v16
  0120: s_mov_b32 s59, 0
  0124: v_add_f32_e32 v7, 1.0, v7
  0128: v_add_f32_e32 v8, 1.0, v8
  012c: s_waitcnt lgkmcnt(0)
  0130: s_buffer_load_dwordx2 s[44:45], s[0:3], null
  0138: s_buffer_load_dwordx2 s[0:1], s[36:39], 24
  0140: s_waitcnt lgkmcnt(0)
  0144: v_mul_legacy_f32_e32 v7, s0, v7
  0148: v_mul_legacy_f32_e32 v8, s1, v8
  014c: image_gather4_lz v[11:14], v[7:8], s[28:35], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0154: image_gather4_lz v[29:32], v[7:8], s[28:35], s[56:59] dmask:0x2 dim:SQ_RSRC_IMG_2D
  015c: image_gather4_lz v[33:36], v[7:8], s[28:35], s[56:59] dmask:0x4 dim:SQ_RSRC_IMG_2D
  0164: v_nop
  0168: s_and_saveexec_b64 s[28:29], s[40:41]
  016c: s_cbranch_execz 31                                   ; -> L_01ec
  0170: s_waitcnt vmcnt(2)
  0174: v_mov_b32_e32 v17, v14
  0178: s_waitcnt vmcnt(1)
  017c: v_mov_b32_e32 v18, v32
  0180: s_waitcnt vmcnt(0)
  0184: v_mov_b32_e32 v19, v36
  0188: v_mov_b32_e32 v20, 1.0
  018c: v_or_b32_e32 v21, 1, v15
  0190: v_or_b32_e32 v22, 1, v16
  0194: image_store v[17:20], v[15:16], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  019c: v_mov_b32_e32 v17, v13
  01a0: v_mov_b32_e32 v18, v31
  01a4: v_mov_b32_e32 v19, v35
  01a8: v_mov_b32_e32 v20, 1.0
  01ac: image_store v[17:20], [v21,v16], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01b8: v_mov_b32_e32 v16, v11
  01bc: v_mov_b32_e32 v17, v29
  01c0: v_mov_b32_e32 v18, v33
  01c4: v_mov_b32_e32 v19, 1.0
  01c8: image_store v[16:19], [v15,v22], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01d4: v_mov_b32_e32 v15, v12
  01d8: v_mov_b32_e32 v16, v30
  01dc: v_mov_b32_e32 v17, v34
  01e0: v_mov_b32_e32 v18, 1.0
  01e4: image_store v[15:18], v[21:22], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_01ec:
  01ec: s_mov_b64 exec, s[28:29]
  01f0: v_nop
  01f4: s_movk_i32 s24, 0x92
  01f8: s_mov_b32 s25, 0xc00000
  0200: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0208: s_mov_b32 s27, 0
  020c: image_sample_lz v18, v[7:8], s[4:11], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0214: s_waitcnt vmcnt(3)
  0218: v_mul_legacy_f32_e32 v22, s44, v14
  021c: image_gather4_lz v[14:17], v[7:8], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0224: v_mul_legacy_f32_e32 v25, s44, v13
  0228: v_mul_legacy_f32_e32 v19, s44, v11
  022c: v_mul_legacy_f32_e32 v11, s44, v12
  0230: s_waitcnt vmcnt(3)
  0234: v_mul_legacy_f32_e32 v23, s44, v32
  0238: s_waitcnt vmcnt(2)
  023c: v_mul_legacy_f32_e32 v28, s44, v36
  0240: v_mul_legacy_f32_e32 v26, s44, v31
  0244: v_mul_legacy_f32_e32 v27, s44, v35
  0248: v_mul_legacy_f32_e32 v20, s44, v29
  024c: v_mul_legacy_f32_e32 v21, s44, v33
  0250: v_mul_legacy_f32_e32 v12, s44, v30
  0254: v_mul_legacy_f32_e32 v13, s44, v34
  0258: v_mov_b32_e32 v24, 0
  025c: s_waitcnt vmcnt(1)
  0260: v_cmp_eq_f32_e32 vcc, 0, v18
  0264: s_waitcnt vmcnt(0)
  0268: v_cmp_lt_f32_e64 s[0:1], v17, v18
  0270: s_or_b64 s[0:1], vcc, s[0:1]
  0274: s_and_saveexec_b64 s[12:13], s[0:1]
  0278: v_cmp_lg_f32_e64 s[0:1], 0, v22
  0280: v_cmp_lg_f32_e64 s[2:3], 0, v23
  0288: s_or_b64 s[2:3], s[0:1], s[2:3]
  028c: v_cmp_lg_f32_e64 s[0:1], 0, v28
  0294: s_or_b64 s[0:1], s[2:3], s[0:1]
  0298: v_cndmask_b32_e64 v24, 0, 1.0, s[0:1]
  02a0: s_mov_b64 exec, s[12:13]
  02a4: v_mul_legacy_f32_e32 v29, 0x3f372474, v23            ; 0x3f372474=0.7154f
  02ac: v_cmp_lt_f32_e64 s[0:1], v16, v18
  02b4: v_fmac_f32_e32 v29, 0x3e59999a, v22                  ; 0x3e59999a=0.2125f
  02bc: s_or_b64 s[0:1], vcc, s[0:1]
  02c0: v_fmac_f32_e32 v29, 0x3d93a92a, v28                  ; 0x3d93a92a=0.0721f
  02c8: v_fma_f32 v29, v29, v1, 1.0
  02d0: v_rcp_f32_e32 v29, v29
  02d4: v_mul_legacy_f32_e32 v24, v29, v24
  02d8: v_mul_legacy_f32_e32 v29, v24, v17
  02dc: v_mul_legacy_f32_e32 v17, v24, v22
  02e0: v_mul_legacy_f32_e32 v22, v24, v23
  02e4: v_mul_legacy_f32_e32 v23, v24, v28
  02e8: v_max_f32_e32 v28, 0, v29
  02ec: v_mov_b32_e32 v29, 0
  02f0: s_and_saveexec_b64 s[12:13], s[0:1]
  02f4: v_cmp_lg_f32_e64 s[0:1], 0, v25
  02fc: v_cmp_lg_f32_e64 s[2:3], 0, v26
  0304: s_or_b64 s[2:3], s[0:1], s[2:3]
  0308: v_cmp_lg_f32_e64 s[0:1], 0, v27
  0310: s_or_b64 s[0:1], s[2:3], s[0:1]
  0314: v_cndmask_b32_e64 v29, 0, 1.0, s[0:1]
  031c: s_mov_b64 exec, s[12:13]
  0320: v_mul_legacy_f32_e32 v30, 0x3f372474, v26            ; 0x3f372474=0.7154f
  0328: v_cmp_lt_f32_e64 s[0:1], v14, v18
  0330: v_fmac_f32_e32 v30, 0x3e59999a, v25                  ; 0x3e59999a=0.2125f
  0338: s_or_b64 s[0:1], vcc, s[0:1]
  033c: v_fmac_f32_e32 v30, 0x3d93a92a, v27                  ; 0x3d93a92a=0.0721f
  0344: v_fma_f32 v30, v30, v1, 1.0
  034c: v_rcp_f32_e32 v30, v30
  0350: v_mul_legacy_f32_e32 v31, v30, v29
  0354: v_fmac_f32_e32 v24, v30, v29
  0358: v_mul_legacy_f32_e32 v16, v31, v16
  035c: v_fmac_f32_e32 v17, v31, v25
  0360: v_fmac_f32_e32 v22, v31, v26
  0364: v_fmac_f32_e32 v23, v31, v27
  0368: v_mov_b32_e32 v25, 0
  036c: v_max_f32_e32 v16, v16, v28
  0370: s_and_saveexec_b64 s[12:13], s[0:1]
  0374: v_cmp_lg_f32_e64 s[0:1], 0, v19
  037c: v_cmp_lg_f32_e64 s[2:3], 0, v20
  0384: s_or_b64 s[2:3], s[0:1], s[2:3]
  0388: v_cmp_lg_f32_e64 s[0:1], 0, v21
  0390: s_or_b64 s[0:1], s[2:3], s[0:1]
  0394: v_cndmask_b32_e64 v25, 0, 1.0, s[0:1]
  039c: s_mov_b64 exec, s[12:13]
  03a0: v_mul_legacy_f32_e32 v26, 0x3f372474, v20            ; 0x3f372474=0.7154f
  03a8: v_cmp_lt_f32_e64 s[0:1], v15, v18
  03b0: v_fmac_f32_e32 v26, 0x3e59999a, v19                  ; 0x3e59999a=0.2125f
  03b8: s_or_b64 s[0:1], vcc, s[0:1]
  03bc: v_fmac_f32_e32 v26, 0x3d93a92a, v21                  ; 0x3d93a92a=0.0721f
  03c4: v_fma_f32 v26, v26, v1, 1.0
  03cc: v_rcp_f32_e32 v26, v26
  03d0: v_mul_legacy_f32_e32 v27, v26, v25
  03d4: v_fmac_f32_e32 v24, v26, v25
  03d8: v_mul_legacy_f32_e32 v14, v27, v14
  03dc: v_fmac_f32_e32 v23, v27, v21
  03e0: v_fmac_f32_e32 v17, v27, v19
  03e4: v_fmac_f32_e32 v22, v27, v20
  03e8: v_mov_b32_e32 v21, 0
  03ec: v_max_f32_e32 v14, v14, v16
  03f0: s_and_saveexec_b64 s[2:3], s[0:1]
  03f4: v_cmp_lg_f32_e32 vcc, 0, v11
  03f8: v_cmp_lg_f32_e64 s[0:1], 0, v12
  0400: s_or_b64 s[0:1], vcc, s[0:1]
  0404: v_cmp_lg_f32_e32 vcc, 0, v13
  0408: s_or_b64 s[0:1], s[0:1], vcc
  040c: v_cndmask_b32_e64 v21, 0, 1.0, s[0:1]
  0414: s_mov_b64 exec, s[2:3]
  0418: v_mul_legacy_f32_e32 v18, 0x3f372474, v12            ; 0x3f372474=0.7154f
  0420: s_load_dwordx8 s[12:19], s[42:43], 0xc0
  0428: v_fmac_f32_e32 v18, 0x3e59999a, v11                  ; 0x3e59999a=0.2125f
  0430: v_fmac_f32_e32 v18, 0x3d93a92a, v13                  ; 0x3d93a92a=0.0721f
  0438: v_fma_f32 v18, v18, v1, 1.0
  0440: v_rcp_f32_e32 v18, v18
  0444: v_fmac_f32_e32 v24, v18, v21
  0448: v_mul_legacy_f32_e32 v16, v18, v21
  044c: v_max_f32_e32 v19, 0x38d1b717, v24                   ; 0x38d1b717=0.0001f
  0454: v_fmac_f32_e32 v23, v16, v13
  0458: v_fmac_f32_e32 v22, v16, v12
  045c: v_fmac_f32_e32 v17, v16, v11
  0460: v_mul_legacy_f32_e32 v16, v16, v15
  0464: v_rcp_f32_e32 v20, v19
  0468: v_max_f32_e32 v14, v16, v14
  046c: v_mul_legacy_f32_e32 v13, v17, v20
  0470: v_mul_legacy_f32_e32 v11, v22, v20
  0474: v_mul_legacy_f32_e32 v12, v23, v20
  0478: v_mov_b32_e32 v22, 1.0
  047c: v_mul_legacy_f32_e32 v16, s45, v13
  0480: v_mul_legacy_f32_e32 v17, s45, v11
  0484: v_mul_legacy_f32_e32 v18, s45, v12
  0488: s_and_saveexec_b64 s[20:21], s[40:41]
  048c: s_cbranch_execz 9                                    ; -> L_04b4
  0490: v_mov_b32_e32 v19, 1.0
  0494: s_movk_i32 s0, 0x92
  0498: s_mov_b32 s1, 0xc00000
  04a0: s_brev_b32 s2, 40
  04a4: s_mov_b32 s3, 0
  04a8: s_waitcnt lgkmcnt(0)
  04ac: image_store v[16:19], v[2:3], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_04b4:
  04b4: s_mov_b64 exec, s[20:21]
  04b8: image_sample_l v15, [v7,v8,v22], s[4:11], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  04c4: s_waitcnt vmcnt(0)
  04c8: v_cmp_eq_f32_e32 vcc, 0, v15
  04cc: v_cmp_lt_f32_e64 s[0:1], v14, v15
  04d4: v_mov_b32_e32 v15, 0
  04d8: s_or_b64 s[0:1], vcc, s[0:1]
  04dc: s_and_saveexec_b64 s[2:3], s[0:1]
  04e0: v_cmp_lg_f32_e32 vcc, 0, v13
  04e4: v_cmp_lg_f32_e64 s[0:1], 0, v11
  04ec: s_or_b64 s[0:1], vcc, s[0:1]
  04f0: v_cmp_lg_f32_e32 vcc, 0, v12
  04f4: s_or_b64 s[0:1], s[0:1], vcc
  04f8: v_cndmask_b32_e64 v15, 0, 1.0, s[0:1]
  0500: s_mov_b64 exec, s[2:3]
  0504: v_mul_legacy_f32_e32 v19, 0x3f372474, v11            ; 0x3f372474=0.7154f
  050c: v_or_b32_sdwa v0, v6, v0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0514: s_mov_b64 s[0:1], exec
  0518: v_fmac_f32_e32 v19, 0x3e59999a, v13                  ; 0x3e59999a=0.2125f
  0520: v_fmac_f32_e32 v19, 0x3d93a92a, v12                  ; 0x3d93a92a=0.0721f
  0528: v_fma_f32 v16, v19, v1, 1.0
  0530: v_rcp_f32_e32 v16, v16
  0534: v_mul_legacy_f32_e32 v17, v16, v15
  0538: v_mov_b32_dpp v18, v17 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0540: v_mul_legacy_f32_e32 v14, v17, v14
  0544: v_mul_legacy_f32_e32 v19, v17, v11
  0548: v_mul_legacy_f32_e32 v20, v17, v12
  054c: v_fmac_f32_e32 v18, v16, v15
  0550: v_mul_legacy_f32_e32 v15, v17, v13
  0554: v_max_f32_e32 v14, 0, v14
  0558: v_mov_b32_dpp v16, v18 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0560: v_mov_b32_dpp v15, v15 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0568: v_add_f32_e32 v16, v16, v18
  056c: v_mov_b32_dpp v18, v19 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0574: v_mov_b32_dpp v19, v20 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  057c: v_fmac_f32_e32 v15, v17, v13
  0580: v_mov_b32_dpp v13, v14 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0588: v_max_f32_e32 v16, 0x38d1b717, v16                   ; 0x38d1b717=0.0001f
  0590: v_fmac_f32_e32 v18, v17, v11
  0594: v_fmac_f32_e32 v19, v17, v12
  0598: v_mov_b32_dpp v22, v15 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  05a0: v_max_f32_e32 v12, v14, v13
  05a4: v_rcp_f32_e32 v14, v16
  05a8: v_mov_b32_dpp v13, v18 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  05b0: v_mov_b32_dpp v16, v19 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  05b8: v_add_f32_e32 v11, v22, v15
  05bc: v_mov_b32_dpp v17, v12 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  05c4: v_add_f32_e32 v15, v13, v18
  05c8: v_add_f32_e32 v16, v16, v19
  05cc: v_and_b32_e32 v18, 1, v0
  05d0: v_max_f32_e32 v13, v12, v17
  05d4: v_mul_legacy_f32_e32 v0, v11, v14
  05d8: v_mul_legacy_f32_e32 v11, v15, v14
  05dc: v_mul_legacy_f32_e32 v12, v16, v14
  05e0: v_cmpx_eq_u32_e32 0, v18
  05e4: s_cbranch_execz 14                                   ; -> L_0620
  05e8: s_and_saveexec_b64 s[2:3], s[40:41]
  05ec: s_cbranch_execz 12                                   ; -> L_0620
  05f0: s_waitcnt lgkmcnt(0)
  05f4: s_load_dwordx8 s[12:19], s[42:43], 0x80
  05fc: v_lshrrev_b32_e32 v19, 1, v3
  0600: v_lshrrev_b32_e32 v18, 1, v2
  0604: v_mul_legacy_f32_e32 v14, s45, v0
  0608: v_mul_legacy_f32_e32 v15, s45, v11
  060c: v_mul_legacy_f32_e32 v16, s45, v12
  0610: v_mov_b32_e32 v17, 1.0
  0614: s_waitcnt lgkmcnt(0)
  0618: image_store v[14:17], v[18:19], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0620:
  0620: s_mov_b64 exec, s[0:1]
  0624: v_mov_b32_e32 v14, 2.0
  0628: s_movk_i32 s0, 0x92
  062c: s_mov_b32 s1, 0xc00000
  0634: s_brev_b32 s2, 40
  0638: s_mov_b32 s3, 0
  063c: image_sample_l v14, [v7,v8,v14], s[4:11], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0648: s_waitcnt vmcnt(0)
  064c: v_cmp_eq_f32_e32 vcc, 0, v14
  0650: v_cmp_lt_f32_e64 s[0:1], v13, v14
  0658: v_mov_b32_e32 v14, 0
  065c: s_or_b64 s[0:1], vcc, s[0:1]
  0660: s_and_saveexec_b64 s[2:3], s[0:1]
  0664: v_cmp_lg_f32_e32 vcc, 0, v0
  0668: v_cmp_lg_f32_e64 s[0:1], 0, v11
  0670: s_or_b64 s[0:1], vcc, s[0:1]
  0674: v_cmp_lg_f32_e32 vcc, 0, v12
  0678: s_or_b64 s[0:1], s[0:1], vcc
  067c: v_cndmask_b32_e64 v14, 0, 1.0, s[0:1]
  0684: s_mov_b64 exec, s[2:3]
  0688: v_mul_legacy_f32_e32 v15, 0x3f372474, v11            ; 0x3f372474=0.7154f
  0690: v_or_b32_sdwa v10, v6, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0698: s_mov_b64 s[0:1], exec
  069c: v_fmac_f32_e32 v15, 0x3e59999a, v0                   ; 0x3e59999a=0.2125f
  06a4: v_fmac_f32_e32 v15, 0x3d93a92a, v12                  ; 0x3d93a92a=0.0721f
  06ac: v_fma_f32 v15, v15, v1, 1.0
  06b4: v_rcp_f32_e32 v15, v15
  06b8: v_mul_legacy_f32_e32 v22, v15, v14
  06bc: ds_swizzle_b32 v17, v22 offset:swizzle(SWAP,4)
  06c4: v_mul_legacy_f32_e32 v18, v22, v0
  06c8: v_mul_legacy_f32_e32 v19, v22, v11
  06cc: v_mul_legacy_f32_e32 v20, v22, v12
  06d0: v_mul_legacy_f32_e32 v13, v22, v13
  06d4: ds_swizzle_b32 v18, v18 offset:swizzle(SWAP,4)
  06dc: ds_swizzle_b32 v19, v19 offset:swizzle(SWAP,4)
  06e4: ds_swizzle_b32 v20, v20 offset:swizzle(SWAP,4)
  06ec: v_max_f32_e32 v23, 0, v13
  06f0: ds_swizzle_b32 v21, v23 offset:swizzle(SWAP,4)
  06f8: s_waitcnt lgkmcnt(0)
  06fc: v_fmac_f32_e32 v17, v15, v14
  0700: ds_swizzle_b32 v14, v17 offset:swizzle(SWAP,8)
  0708: v_fmac_f32_e32 v18, v22, v0
  070c: v_fmac_f32_e32 v19, v22, v11
  0710: v_fmac_f32_e32 v20, v22, v12
  0714: ds_swizzle_b32 v11, v18 offset:swizzle(SWAP,8)
  071c: ds_swizzle_b32 v12, v19 offset:swizzle(SWAP,8)
  0724: ds_swizzle_b32 v13, v20 offset:swizzle(SWAP,8)
  072c: v_max_f32_e32 v0, v23, v21
  0730: ds_swizzle_b32 v15, v0 offset:swizzle(SWAP,8)
  0738: s_waitcnt lgkmcnt(4)
  073c: v_add_f32_e32 v14, v17, v14
  0740: v_and_b32_e32 v17, 3, v10
  0744: v_max_f32_e32 v14, 0x38d1b717, v14                   ; 0x38d1b717=0.0001f
  074c: s_waitcnt lgkmcnt(3)
  0750: v_add_f32_e32 v11, v18, v11
  0754: s_waitcnt lgkmcnt(2)
  0758: v_add_f32_e32 v16, v19, v12
  075c: s_waitcnt lgkmcnt(1)
  0760: v_add_f32_e32 v13, v20, v13
  0764: v_rcp_f32_e32 v14, v14
  0768: s_waitcnt lgkmcnt(0)
  076c: v_max_f32_e32 v12, v0, v15
  0770: v_mul_legacy_f32_e32 v0, v11, v14
  0774: v_mul_legacy_f32_e32 v10, v16, v14
  0778: v_mul_legacy_f32_e32 v11, v13, v14
  077c: v_cmpx_eq_u32_e32 0, v17
  0780: s_cbranch_execz 13                                   ; -> L_07b8
  0784: s_and_saveexec_b64 s[2:3], s[40:41]
  0788: s_cbranch_execz 11                                   ; -> L_07b8
  078c: s_load_dwordx8 s[12:19], s[42:43], 0x100
  0794: v_lshrrev_b32_e32 v18, 2, v3
  0798: v_lshrrev_b32_e32 v17, 2, v2
  079c: v_mul_legacy_f32_e32 v13, s45, v0
  07a0: v_mul_legacy_f32_e32 v14, s45, v10
  07a4: v_mul_legacy_f32_e32 v15, s45, v11
  07a8: v_mov_b32_e32 v16, 1.0
  07ac: s_waitcnt lgkmcnt(0)
  07b0: image_store v[13:16], v[17:18], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_07b8:
  07b8: s_mov_b64 exec, s[0:1]
  07bc: v_mov_b32_e32 v13, 0x40400000                        ; 0x40400000=3f
  07c4: s_movk_i32 s0, 0x92
  07c8: s_mov_b32 s1, 0xc00000
  07d0: s_brev_b32 s2, 40
  07d4: s_mov_b32 s3, 0
  07d8: v_mov_b32_e32 v16, 0
  07dc: image_sample_l v13, [v7,v8,v13], s[4:11], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  07e8: s_waitcnt vmcnt(0)
  07ec: v_cmp_eq_f32_e32 vcc, 0, v13
  07f0: v_cmp_lt_f32_e64 s[0:1], v12, v13
  07f8: s_or_b64 s[0:1], vcc, s[0:1]
  07fc: s_and_saveexec_b64 s[2:3], s[0:1]
  0800: v_cmp_lg_f32_e32 vcc, 0, v0
  0804: v_cmp_lg_f32_e64 s[0:1], 0, v10
  080c: s_or_b64 s[0:1], vcc, s[0:1]
  0810: v_cmp_lg_f32_e32 vcc, 0, v11
  0814: s_or_b64 s[0:1], s[0:1], vcc
  0818: v_cndmask_b32_e64 v16, 0, 1.0, s[0:1]
  0820: s_mov_b64 exec, s[2:3]
  0824: v_mul_legacy_f32_e32 v14, 0x3f372474, v10            ; 0x3f372474=0.7154f
  082c: v_or_b32_sdwa v9, v6, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0834: s_mov_b64 s[0:1], exec
  0838: v_fmac_f32_e32 v14, 0x3e59999a, v0                   ; 0x3e59999a=0.2125f
  0840: v_and_b32_e32 v9, 7, v9
  0844: v_fmac_f32_e32 v14, 0x3d93a92a, v11                  ; 0x3d93a92a=0.0721f
  084c: v_fma_f32 v13, v14, v1, 1.0
  0854: v_rcp_f32_e32 v17, v13
  0858: v_mul_legacy_f32_e32 v21, v17, v16
  085c: v_mul_legacy_f32_e32 v12, v21, v12
  0860: v_mul_legacy_f32_e32 v14, v21, v0
  0864: v_mul_legacy_f32_e32 v13, v21, v11
  0868: v_mul_legacy_f32_e32 v19, v21, v10
  086c: ds_swizzle_b32 v15, v21 offset:swizzle(SWAP,16)
  0874: v_max_f32_e32 v20, 0, v12
  0878: ds_swizzle_b32 v14, v14 offset:swizzle(SWAP,16)
  0880: ds_swizzle_b32 v18, v13 offset:swizzle(SWAP,16)
  0888: ds_swizzle_b32 v12, v19 offset:swizzle(SWAP,16)
  0890: ds_swizzle_b32 v19, v20 offset:swizzle(SWAP,16)
  0898: s_waitcnt lgkmcnt(4)
  089c: v_fmac_f32_e32 v15, v17, v16
  08a0: s_waitcnt lgkmcnt(3)
  08a4: v_fmac_f32_e32 v14, v21, v0
  08a8: s_waitcnt lgkmcnt(2)
  08ac: v_fmac_f32_e32 v18, v21, v11
  08b0: s_waitcnt lgkmcnt(1)
  08b4: v_fmac_f32_e32 v12, v21, v10
  08b8: v_readlane_b32 s12, v15, 32
  08c0: s_waitcnt lgkmcnt(0)
  08c4: v_max_f32_e32 v0, v20, v19
  08c8: v_readlane_b32 s23, v14, 32
  08d0: v_readlane_b32 s22, v18, 32
  08d8: v_readlane_b32 s21, v12, 32
  08e0: v_readlane_b32 s20, v0, 32
  08e8: v_cmpx_eq_u32_e32 0, v9
  08ec: s_cbranch_execz 39                                   ; -> L_098c
  08f0: s_and_saveexec_b64 s[2:3], s[40:41]
  08f4: s_cbranch_execz 37                                   ; -> L_098c
  08f8: v_add_f32_e32 v9, s12, v15
  08fc: v_lshrrev_b32_e32 v10, 2, v5
  0900: s_load_dwordx8 s[12:19], s[42:43], 96
  0908: v_lshrrev_b32_e32 v11, 3, v4
  090c: v_add_f32_e32 v14, s23, v14
  0910: v_max_f32_e32 v9, 0x38d1b717, v9                     ; 0x38d1b717=0.0001f
  0918: v_and_b32_e32 v10, 0x3ffffffe, v10                   ; 0x3ffffffe=2f
  0920: v_add_f32_e32 v19, s22, v18
  0924: v_add_f32_e32 v12, s21, v12
  0928: v_max_f32_e32 v0, s20, v0
  092c: v_rcp_f32_e32 v9, v9
  0930: v_add_nc_u32_e32 v10, v11, v10
  0934: v_lshrrev_b32_e32 v16, 3, v2
  0938: v_lshrrev_b32_e32 v17, 3, v3
  093c: v_mul_legacy_f32_e32 v13, v19, v9
  0940: v_mul_legacy_f32_e32 v15, v12, v9
  0944: v_mul_legacy_f32_e32 v14, v14, v9
  0948: v_lshlrev_b32_e32 v9, 2, v10
  094c: v_mov_b32_e32 v12, 1.0
  0950: v_lshlrev_b32_e32 v19, 2, v10
  0954: v_mul_legacy_f32_e32 v11, s45, v13
  0958: v_lshl_add_u32 v20, v10, 3, v9
  0960: v_mul_legacy_f32_e32 v9, s45, v14
  0964: v_mul_legacy_f32_e32 v10, s45, v15
  0968: ds_write2_b32 v20, v14, v15 offset0:4 offset1:5
  0970: ds_write_b32 v19, v0
  0978: s_waitcnt lgkmcnt(0)
  097c: image_store v[9:12], v[16:17], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0984: ds_write_b32 v20, v13 offset:24
L_098c:
  098c: s_mov_b64 exec, s[0:1]
  0990: s_waitcnt lgkmcnt(0)
  0994: s_waitcnt_vscnt null, 0
  0998: s_barrier
  099c: v_or_b32_sdwa v0, v6, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  09a4: v_and_b32_e32 v6, 0xfe, v0
  09ac: v_cmpx_eq_u32_e32 0, v6
  09b0: s_cbranch_execz 0x65                                 ; -> L_0b48
  09b4: v_mov_b32_e32 v9, 4.0
  09b8: s_mov_b32 s3, 0
  09bc: s_brev_b32 s2, 40
  09c0: s_mov_b32 s1, 0xc00000
  09c8: s_movk_i32 s0, 0x92
  09cc: v_lshl_add_u32 v4, v5, 1, v4
  09d4: image_sample_l v7, v[7:9], s[4:11], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  09dc: v_mov_b32_e32 v13, 0
  09e0: v_lshrrev_b32_e32 v3, 4, v3
  09e4: v_lshrrev_b32_e32 v2, 4, v2
  09e8: v_lshlrev_b32_e32 v5, 2, v4
  09ec: v_lshlrev_b32_e32 v6, 2, v4
  09f0: ds_read_b32 v8, v5
  09f8: v_lshl_add_u32 v4, v4, 3, v6
  0a00: ds_read2_b32 v[16:17], v4 offset0:4 offset1:5
  0a08: ds_read_b32 v4, v4 offset:24
  0a10: s_waitcnt vmcnt(0), lgkmcnt(2)
  0a14: v_cmp_lt_f32_e32 vcc, v8, v7
  0a18: v_cmp_eq_f32_e64 s[0:1], 0, v7
  0a20: s_or_b64 s[0:1], s[0:1], vcc
  0a24: s_and_saveexec_b64 s[2:3], s[0:1]
  0a28: s_cbranch_execz 10                                   ; -> L_0a54
  0a2c: s_waitcnt lgkmcnt(1)
  0a30: v_cmp_lg_f32_e32 vcc, 0, v16
  0a34: v_cmp_lg_f32_e64 s[0:1], 0, v17
  0a3c: s_or_b64 s[0:1], vcc, s[0:1]
  0a40: s_waitcnt lgkmcnt(0)
  0a44: v_cmp_lg_f32_e32 vcc, 0, v4
  0a48: s_or_b64 s[0:1], s[0:1], vcc
  0a4c: v_cndmask_b32_e64 v13, 0, 1.0, s[0:1]
L_0a54:
  0a54: s_mov_b64 exec, s[2:3]
  0a58: s_waitcnt lgkmcnt(1)
  0a5c: v_mul_legacy_f32_e32 v7, 0x3f372474, v17             ; 0x3f372474=0.7154f
  0a64: s_mov_b32 s0, 0
  0a68: v_fmac_f32_e32 v7, 0x3e59999a, v16                   ; 0x3e59999a=0.2125f
  0a70: s_waitcnt lgkmcnt(0)
  0a74: v_fmac_f32_e32 v7, 0x3d93a92a, v4                    ; 0x3d93a92a=0.0721f
  0a7c: v_fma_f32 v1, v7, v1, 1.0
  0a84: v_rcp_f32_e32 v11, v1
  0a88: v_mul_legacy_f32_e32 v7, v11, v13
  0a8c: v_mul_legacy_f32_e32 v1, v7, v16
  0a90: v_mul_legacy_f32_e32 v8, v7, v17
  0a94: v_mul_legacy_f32_e32 v9, v7, v4
  0a98: v_mov_b32_dpp v10, v7 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0aa0: v_mov_b32_dpp v1, v1 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0aa8: v_mov_b32_dpp v8, v8 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ab0: v_mov_b32_dpp v9, v9 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ab8: v_fmac_f32_e32 v10, v11, v13
  0abc: v_fmac_f32_e32 v1, v7, v16
  0ac0: v_fmac_f32_e32 v8, v7, v17
  0ac4: v_fmac_f32_e32 v9, v7, v4
  0ac8: v_mov_b32_dpp v7, v10 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ad0: v_mov_b32_dpp v4, v1 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ad8: v_mov_b32_dpp v5, v8 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ae0: v_mov_b32_dpp v6, v9 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ae8: v_cmpx_eq_u32_sdwa v0, s0 src0_sel:BYTE_0 src1_sel:DWORD
  0af0: s_cbranch_execz 21                                   ; -> L_0b48
  0af4: s_and_saveexec_b64 s[0:1], s[40:41]
  0af8: s_cbranch_execz 19                                   ; -> L_0b48
  0afc: v_add_f32_e32 v0, v7, v10
  0b00: s_load_dwordx8 s[0:7], s[42:43], 0xe0
  0b08: v_add_f32_e32 v6, v6, v9
  0b0c: v_add_f32_e32 v5, v5, v8
  0b10: v_add_f32_e32 v1, v4, v1
  0b14: v_max_f32_e32 v0, 0x38d1b717, v0                     ; 0x38d1b717=0.0001f
  0b1c: v_mov_b32_e32 v7, 1.0
  0b20: v_rcp_f32_e32 v0, v0
  0b24: v_mul_legacy_f32_e32 v6, v6, v0
  0b28: v_mul_legacy_f32_e32 v5, v5, v0
  0b2c: v_mul_legacy_f32_e32 v0, v1, v0
  0b30: v_mul_legacy_f32_e32 v6, s45, v6
  0b34: v_mul_legacy_f32_e32 v5, s45, v5
  0b38: v_mul_legacy_f32_e32 v4, s45, v0
  0b3c: s_waitcnt lgkmcnt(0)
  0b40: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0b48:
  0b48: s_endpgm
