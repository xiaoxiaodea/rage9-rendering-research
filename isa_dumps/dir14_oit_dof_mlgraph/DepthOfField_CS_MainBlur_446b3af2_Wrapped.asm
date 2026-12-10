; ============================================================================
; SHADER: DepthOfField:CS_MainBlur_446b3af2_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1f78 (7696B, header) | INSNS: 1572 | BAD: 0 | CONST_POOL: 436B
; ----------------------------------------------------------------------------
; USED RESOURCES (10 entries):
;   sampler root=immediate_sampler slot= 1 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg= 37 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 80 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 82 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 11 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=  7 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=  8 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=  8 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=  9 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=7 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=78 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=83 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=80 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=82 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=11 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s44, s5
  0008: s_mov_b32 s45, 0
  000c: v_mov_b32_e32 v2, s6
  0010: s_load_dwordx4 s[0:3], s[44:45], 0x80
  0018: s_load_dwordx8 s[8:15], s[44:45], 0xc0
  0020: s_load_dwordx8 s[16:23], s[44:45], 0xa0
  0028: s_load_dwordx8 s[32:39], s[44:45], 96
  0030: s_load_dwordx8 s[24:31], s[44:45], 64
  0038: s_load_dwordx4 s[40:43], s[44:45], 0x100
  0040: s_load_dwordx4 s[44:47], s[44:45], 0xe0
  0048: s_mov_b64 s[52:53], exec
  004c: s_waitcnt lgkmcnt(0)
  0050: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  0058: v_nop
  005c: s_brev_b32 s2, 40
  0060: s_mov_b32 s3, 0
  0064: s_waitcnt vmcnt(0)
  0068: v_readfirstlane_b32 s0, v2
  006c: s_and_b32 s1, s0, 0xffff
  0074: s_lshr_b32 s0, s0, 16
  0078: v_add_nc_u32_e32 v0, s1, v0
  007c: v_add_nc_u32_e32 v1, s0, v1
  0080: s_buffer_load_dwordx2 s[0:1], s[40:43], 24
  0088: v_cvt_f32_u32_e32 v2, v0
  008c: v_cvt_f32_u32_e32 v3, v1
  0090: v_add_f32_e32 v2, 0.5, v2
  0094: v_add_f32_e32 v3, 0.5, v3
  0098: s_waitcnt lgkmcnt(0)
  009c: v_mul_legacy_f32_e32 v2, s0, v2
  00a0: v_mul_legacy_f32_e32 v3, s1, v3
  00a4: s_movk_i32 s0, 0x92
  00a8: s_mov_b32 s1, 0xc00000
  00b0: image_sample_lz v[19:22], v[2:3], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  00b8: v_nop
  00bc: s_buffer_load_dwordx4 s[0:3], s[44:47], 0xb8
  00c4: s_buffer_load_dwordx4 s[48:51], s[44:47], 0xf0
  00cc: s_waitcnt lgkmcnt(0)
  00d0: v_cvt_f32_i32_e32 v4, s2
  00d4: v_cvt_f32_i32_e32 v5, s3
  00d8: v_mul_legacy_f32_e32 v4, v4, v2
  00dc: v_mul_legacy_f32_e32 v5, v5, v3
  00e0: v_floor_f32_e32 v4, v4
  00e4: v_floor_f32_e32 v5, v5
  00e8: v_mul_legacy_f32_e32 v4, 0x3d2aaaab, v4              ; 0x3d2aaaab=0.04166667f
  00f0: v_mul_legacy_f32_e32 v5, 0x3d2aaaab, v5              ; 0x3d2aaaab=0.04166667f
  00f8: v_floor_f32_e32 v4, v4
  00fc: v_floor_f32_e32 v5, v5
  0100: v_cvt_i32_f32_e32 v4, v4
  0104: v_cvt_i32_f32_e32 v5, v5
  0108: v_min_i32_e32 v4, s0, v4
  010c: v_min_i32_e32 v5, s1, v5
  0110: image_load v23, v[4:5], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0118: s_waitcnt vmcnt(0)
  011c: v_cmpx_lt_f32_e32 0x41000000, v23                    ; 0x41000000=8f
  0124: s_cbranch_execz 0x2ff                                ; -> L_0d24
  0128: s_buffer_load_dwordx4 s[32:35], s[40:43], null
  0130: s_mov_b32 s5, 0
  0134: v_cmp_le_f32_e64 vcc, s48, 0
  013c: s_load_dwordx4 s[36:39], s[4:5], 0xc0
  0144: s_load_dwordx4 s[0:3], s[4:5], 0x100
  014c: s_and_b64 vcc, exec, vcc
  0150: s_waitcnt lgkmcnt(0)
  0154: v_mul_legacy_f32_e32 v4, s34, v2
  0158: v_mul_legacy_f32_e32 v5, s35, v3
  015c: v_cvt_i32_f32_e32 v4, v4
  0160: v_cvt_i32_f32_e32 v5, v5
  0164: v_and_b32_e32 v4, 0x7f, v4
  016c: v_lshlrev_b32_e32 v5, 7, v5
  0170: v_and_or_b32 v29, v5, 0x3f80, v4
  017c: s_cbranch_vccnz 95                                   ; -> L_02fc
  0180: v_mul_legacy_f32_e32 v4, 0x3e924925, v23             ; 0x3e924925=0.2857143f
  0188: v_mov_b32_e32 v6, 0
  018c: s_mov_b64 s[54:55], exec
  0190: v_max_f32_e32 v27, 4.0, v4
  0194: v_mov_b32_e32 v12, v6
  0198: v_mov_b32_e32 v11, v6
  019c: v_mov_b32_e32 v24, v6
  01a0: v_mov_b32_e32 v7, v6
  01a4: v_fma_f32 v28, v27, 0.5, -v23
  01ac: v_mov_b32_e32 v8, v6
  01b0: v_mov_b32_e32 v10, v6
  01b4: v_mov_b32_e32 v26, v6
  01b8: v_mov_b32_e32 v13, v6
  01bc: v_mov_b32_e32 v14, v6
  01c0: v_mov_b32_e32 v15, v6
  01c4: v_mov_b32_e32 v25, v6
  01c8: v_mov_b32_e32 v4, v6
  01cc: v_mov_b32_e32 v5, v6
  01d0: v_mov_b32_e32 v9, v6
  01d4: v_mov_b32_e32 v18, v6
  01d8: v_mov_b32_e32 v17, v6
  01dc: v_mov_b32_e32 v16, v6
  01e0: v_cmpx_lt_f32_e32 v28, v23
  01e4: s_cbranch_execz 0x272                                ; -> L_0bb0
  01e8: s_buffer_load_dword s4, s[36:39], 0x5f0
  01f0: v_add_f32_e32 v4, v23, v23
  01f4: s_mov_b32 null, 0
  01f8: v_cmp_gt_f32_e64 s[38:39], s49, 0
  0200: s_buffer_load_dwordx2 s[36:37], s[44:47], 0xc8
  0208: s_buffer_load_dword s48, s[44:47], 0xe0
  0210: v_mov_b32_e32 v6, 0
  0214: v_rcp_f32_e32 v30, v4
  0218: v_cndmask_b32_e64 v4, 2.0, 1.0, s[38:39]
  0220: v_mul_legacy_f32_e32 v16, s50, v27
  0224: s_mov_b64 s[50:51], exec
  0228: v_mov_b32_e32 v12, v6
  022c: v_mov_b32_e32 v11, v6
  0230: v_readfirstlane_b32 s63, v4
  0234: v_mov_b32_e32 v24, v6
  0238: v_mov_b32_e32 v7, v6
  023c: v_mov_b32_e32 v8, v6
  0240: v_mov_b32_e32 v10, v6
  0244: v_add_f32_e64 v9, s63, -1.0
  024c: v_mov_b32_e32 v26, v6
  0250: v_mov_b32_e32 v13, v6
  0254: s_waitcnt lgkmcnt(0)
  0258: s_lshl_b32 s4, s4, 14
  025c: v_mov_b32_e32 v14, v6
  0260: s_and_b32 s4, s4, 0x1c000
  0268: v_rcp_f32_e32 v33, v9
  026c: v_or_b32_e32 v5, s4, v29
  0270: v_mov_b32_e32 v29, v28
  0274: v_mov_b32_e32 v15, v6
  0278: v_mov_b32_e32 v25, v6
  027c: v_mov_b32_e32 v4, v6
  0280: buffer_load_format_x v5, v5, s[0:3], 0 idxen
  0288: v_mov_b32_e32 v9, v6
  028c: s_mov_b64 s[56:57], exec
  0290: s_mov_b32 s62, 0xbf490fdb                            ; 0xbf490fdb=-0.7853982f
  0298: v_readfirstlane_b32 s64, v33
  029c: s_brev_b32 s6, 40
  02a0: s_mov_b32 s7, 0
  02a4: s_waitcnt vmcnt(0)
  02a8: v_cvt_f32_ubyte0_e32 v17, v5
  02ac: v_cvt_f32_ubyte1_e32 v18, v5
  02b0: v_mov_b32_e32 v5, v6
  02b4: v_add_f32_e32 v31, 0.5, v17
  02b8: v_add_f32_e32 v32, 0.5, v18
  02bc: v_mov_b32_e32 v18, v6
  02c0: v_mov_b32_e32 v17, v6
  02c4: v_fma_f32 v34, 0x3b800000, v31, -0.5                 ; 0x3b800000=0.00390625f
  02d0: v_fma_f32 v35, 0x3b800000, v32, -0.5                 ; 0x3b800000=0.00390625f
  02dc: v_subrev_f32_e32 v31, s63, v22
  02e0: v_add_f32_e32 v32, s63, v22
  02e4: v_fma_f32 v33, v16, v34, v23
  02ec: v_fma_f32 v34, v16, v35, v23
  02f4: v_mov_b32_e32 v16, v6
  02f8: s_branch 0x17d                                       ; -> L_08f0
L_02fc:
  02fc: s_buffer_load_dword s4, s[36:39], 0x5f0
  0304: s_mov_b32 null, 0
  0308: v_cmp_gt_f32_e64 s[38:39], s49, 0
  0310: s_buffer_load_dwordx2 s[36:37], s[44:47], 0xc8
  0318: s_buffer_load_dword s48, s[44:47], 0xe0
  0320: v_mov_b32_e32 v6, 0
  0324: s_mov_b32 s55, 0
  0328: v_cndmask_b32_e64 v27, 2.0, 1.0, s[38:39]
  0330: s_mov_b32 s51, 0x3eaaaaab                            ; 0x3eaaaaab=0.3333333f
  0338: s_mov_b32 s54, 0x3fc90fdb                            ; 0x3fc90fdb=1.570796f
  0340: v_mov_b32_e32 v12, v6
  0344: v_mov_b32_e32 v11, v6
  0348: v_add_f32_e32 v9, -1.0, v27
  034c: v_mov_b32_e32 v24, v6
  0350: v_mov_b32_e32 v7, v6
  0354: v_mov_b32_e32 v8, v6
  0358: v_mov_b32_e32 v10, v6
  035c: v_rcp_f32_e32 v28, v9
  0360: v_mov_b32_e32 v26, v6
  0364: v_mov_b32_e32 v13, v6
  0368: v_mov_b32_e32 v14, v6
  036c: s_waitcnt lgkmcnt(0)
  0370: s_lshl_b32 s4, s4, 14
  0374: v_mov_b32_e32 v15, v6
  0378: s_and_b32 s4, s4, 0x1c000
  0380: v_mov_b32_e32 v25, v6
  0384: v_or_b32_e32 v4, s4, v29
  0388: v_mov_b32_e32 v9, v6
  038c: v_mov_b32_e32 v18, v6
  0390: v_mov_b32_e32 v17, v6
  0394: v_sub_f32_e32 v31, v22, v27
  0398: buffer_load_format_x v4, v4, s[0:3], 0 idxen
  03a0: v_add_f32_e32 v32, v27, v22
  03a4: v_mov_b32_e32 v16, v6
  03a8: s_waitcnt vmcnt(0)
  03ac: v_cvt_f32_ubyte0_e32 v5, v4
  03b0: v_cvt_f32_ubyte1_e32 v4, v4
  03b4: v_add_f32_e32 v5, 0.5, v5
  03b8: v_add_f32_e32 v4, 0.5, v4
  03bc: v_fma_f32 v5, 0x3b800000, v5, -0.5                   ; 0x3b800000=0.00390625f
  03c8: v_fma_f32 v4, 0x3b800000, v4, -0.5                   ; 0x3b800000=0.00390625f
  03d4: v_mul_legacy_f32_e32 v29, s50, v5
  03d8: v_mul_legacy_f32_e32 v30, s50, v4
  03dc: v_mov_b32_e32 v4, v6
  03e0: v_mov_b32_e32 v5, v6
  03e4: s_nop 0
L_03e8:
  03e8: v_cvt_f32_i32_e32 v33, s55
  03ec: s_mov_b32 s50, 0
  03f0: v_add_f32_e32 v33, v33, v30
  03f4: v_fma_f32 v34, v33, s51, 0xbf7ffffe                  ; 0xbf7ffffe=-0.9999999f
  0400: v_fma_f32 v33, 0x3eaaaaab, v33, -1.0                 ; 0x3eaaaaab=0.3333333f
  040c: v_rcp_f32_e32 v34, v34
  0410: v_mul_legacy_f32_e32 v35, v33, v33
  0414: v_cmp_lg_f32_e64 s[0:1], 0, v33
  041c: s_branch 14                                          ; -> L_0458
L_0420:
  0420: s_mov_b64 exec, s[4:5]
  0424: v_fmac_f32_e32 v9, v42, v36
  0428: v_fmac_f32_e32 v5, v42, v37
  042c: v_fmac_f32_e32 v4, v42, v38
  0430: v_add_f32_e32 v25, v42, v25
  0434: v_fmac_f32_e32 v15, v41, v36
  0438: v_fmac_f32_e32 v14, v41, v37
  043c: v_fmac_f32_e32 v13, v41, v38
  0440: v_add_f32_e32 v26, v41, v26
  0444: v_fmac_f32_e32 v10, v40, v36
  0448: v_fmac_f32_e32 v8, v40, v37
  044c: v_fmac_f32_e32 v7, v40, v38
  0450: v_add_f32_e32 v24, v40, v24
  0454: s_add_i32 s50, s50, 1
L_0458:
  0458: v_cvt_f32_i32_e32 v36, s50
  045c: s_mov_b64 s[2:3], exec
  0460: v_add_f32_e32 v36, v36, v29
  0464: v_fma_f32 v36, 0x3eaaaaab, v36, -1.0                 ; 0x3eaaaaab=0.3333333f
  0470: v_mul_legacy_f32_e32 v37, v36, v36
  0474: v_cmpx_gt_f32_e32 v37, v35
  0478: v_rcp_f32_e32 v37, v36
  047c: v_mul_legacy_f32_e32 v37, v33, v37
  0480: v_mul_legacy_f32_e32 v37, 0x3f490fdb, v37            ; 0x3f490fdb=0.7853982f
  0488: s_andn2_b64 exec, s[2:3], exec
  048c: s_nop 0
  0490: v_mul_legacy_f32_e32 v37, v36, v34
  0494: v_mov_b32_e32 v36, v33
  0498: v_fma_f32 v37, 0xbf490fdb, v37, s54                  ; 0xbf490fdb=-0.7853982f
  04a4: v_cndmask_b32_e64 v37, 0, v37, s[0:1]
  04ac: s_nop 0
  04b0: s_mov_b64 exec, s[2:3]
  04b4: v_mul_legacy_f32_e32 v38, 0.15915494, v37
  04b8: v_mul_legacy_f32_e32 v36, v36, v23
  04bc: s_brev_b32 s6, 40
  04c0: s_mov_b32 s5, 0xc00000
  04c8: s_movk_i32 s4, 0x92
  04cc: v_trunc_f32_e32 v38, v38
  04d0: s_mov_b32 s7, 0
  04d4: v_fma_f32 v37, v37, 0.15915494, -v38
  04dc: v_cos_f32_e32 v38, v37
  04e0: v_sin_f32_e32 v37, v37
  04e4: v_mul_legacy_f32_e32 v38, v36, v38
  04e8: v_mul_legacy_f32_e32 v36, v36, v37
  04ec: v_mul_legacy_f32_e32 v37, s37, v38
  04f0: v_mul_legacy_f32_e32 v40, s37, v36
  04f4: v_mul_legacy_f32_e32 v41, s48, v37
  04f8: v_fma_f32 v36, s33, v40, v3
  0500: v_fma_f32 v37, s32, v41, v2
  0508: v_mul_legacy_f32_e32 v40, s33, v40
  050c: v_mul_legacy_f32_e32 v41, s32, v41
  0510: image_sample_lz v[36:39], [v37,v36], s[24:31], s[4:7] dmask:0xf dim:SQ_RSRC_IMG_2D
  051c: v_rndne_f32_e32 v40, v40
  0520: v_rndne_f32_e32 v41, v41
  0524: s_mov_b64 s[4:5], exec
  0528: v_mul_legacy_f32_e32 v40, s35, v40
  052c: v_mul_legacy_f32_e32 v41, s34, v41
  0530: v_mul_legacy_f32_e32 v40, v40, v40
  0534: v_fmac_f32_e32 v40, v41, v41
  0538: v_sqrt_f32_e32 v41, v40
  053c: v_mov_b32_e32 v40, 0
  0540: v_mov_b32_e32 v42, v40
  0544: v_mul_legacy_f32_e32 v44, s36, v41
  0548: v_mov_b32_e32 v41, v40
  054c: s_waitcnt vmcnt(0)
  0550: v_and_b32_e32 v43, 0x7fffffff, v39
  0558: v_cmpx_ge_f32_e64 |v39|, v44
  0560: s_cbranch_execz 69                                   ; -> L_0678
  0564: s_nop 0
  0568: v_cmp_le_f32_e32 vcc, v43, v27
  056c: v_cndmask_b32_e64 v40, 0, 1, vcc
  0574: v_cmp_gt_f32_e32 vcc, -1.0, v39
  0578: v_cndmask_b32_e64 v41, 0, 1, vcc
  0580: s_andn2_b64 vcc, exec, s[38:39]
  0584: s_cbranch_vccnz 10                                   ; -> L_05b0
  0588: v_cmp_lt_f32_e32 vcc, v39, v31
  058c: v_cmp_gt_f32_e64 s[2:3], v39, v32
  0594: v_cndmask_b32_e64 v41, 0, 1, vcc
  059c: s_or_b64 s[2:3], vcc, s[2:3]
  05a0: v_cndmask_b32_e64 v40, 0, 1, s[2:3]
  05a8: v_xor_b32_e32 v40, 1, v40
  05ac: s_nop 0
L_05b0:
  05b0: s_mov_b64 s[2:3], exec
  05b4: v_cmpx_eq_u32_e32 0, v40
  05b8: v_mul_legacy_f32_e32 v40, v39, v39
  05bc: v_max_f32_e32 v40, 0x3f350481, v40                   ; 0x3f350481=0.7071f
  05c4: v_rcp_f32_e32 v40, v40
  05c8: v_mul_legacy_f32_e64 v43, 0x3f350481, v40 clamp      ; 0x3f350481=0.7071f
  05d4: v_mov_b32_e32 v40, 0
  05d8: s_andn2_b64 exec, s[2:3], exec
  05dc: s_cbranch_execz 18                                   ; -> L_0628
  05e0: v_mov_b32_e32 v40, 1.0
  05e4: s_and_b64 vcc, exec, s[38:39]
  05e8: s_cbranch_vccnz 5                                    ; -> L_0600
  05ec: s_nop 0
  05f0: v_add_f32_e32 v40, -1.0, v43
  05f4: v_mad_legacy_f32 v40, -v40, v28, 1.0 clamp
  05fc: s_nop 0
L_0600:
  0600: v_mul_legacy_f32_e32 v42, v39, v39
  0604: v_fmac_f32_e32 v17, v40, v39
  0608: v_max_f32_e32 v42, 0x3f350481, v42                   ; 0x3f350481=0.7071f
  0610: v_rcp_f32_e32 v42, v42
  0614: v_mul_legacy_f32_e64 v43, 0x3f350481, v42 clamp      ; 0x3f350481=0.7071f
  0620: v_fmac_f32_e32 v12, v43, v40
  0624: s_nop 0
L_0628:
  0628: s_mov_b64 exec, s[2:3]
  062c: v_sub_f32_e64 v42, 1.0, v40 clamp
  0634: s_mov_b64 s[2:3], exec
  0638: v_mul_legacy_f32_e32 v43, v43, v42
  063c: v_mul_legacy_f32_e32 v39, v42, v39
  0640: v_cmpx_eq_u32_e32 0, v41
  0644: s_nop 0
  0648: v_add_f32_e32 v11, v43, v11
  064c: v_add_f32_e32 v16, v39, v16
  0650: v_mov_b32_e32 v41, 0
  0654: s_nop 0
  0658: s_andn2_b64 exec, s[2:3], exec
  065c: s_nop 0
  0660: v_mov_b32_e32 v44, 0
  0664: v_mov_b32_e32 v41, v42
  0668: v_add_f32_e32 v6, v43, v6
  066c: v_add_f32_e32 v18, v39, v18
  0670: v_mov_b32_e32 v42, v44
  0674: s_nop 0
L_0678:
  0678: s_mov_b64 exec, s[4:5]
  067c: v_fmac_f32_e32 v9, v42, v36
  0680: v_fmac_f32_e32 v5, v42, v37
  0684: v_fmac_f32_e32 v4, v42, v38
  0688: v_add_f32_e32 v25, v42, v25
  068c: v_fmac_f32_e32 v15, v41, v36
  0690: v_fmac_f32_e32 v14, v41, v37
  0694: v_fmac_f32_e32 v13, v41, v38
  0698: v_add_f32_e32 v26, v41, v26
  069c: v_fmac_f32_e32 v10, v40, v36
  06a0: v_fmac_f32_e32 v8, v40, v37
  06a4: v_fmac_f32_e32 v7, v40, v38
  06a8: v_add_f32_e32 v24, v40, v24
  06ac: s_add_i32 s50, s50, 1
  06b0: s_cmp_eq_u32 s50, 7
  06b4: s_cbranch_scc1 0x88                                  ; -> L_08d8
  06b8: v_cvt_f32_i32_e32 v36, s50
  06bc: s_mov_b64 s[2:3], exec
  06c0: v_add_f32_e32 v36, v36, v29
  06c4: v_fma_f32 v36, 0x3eaaaaab, v36, -1.0                 ; 0x3eaaaaab=0.3333333f
  06d0: v_mul_legacy_f32_e32 v37, v36, v36
  06d4: v_cmpx_gt_f32_e32 v37, v35
  06d8: v_rcp_f32_e32 v37, v36
  06dc: v_mul_legacy_f32_e32 v37, v33, v37
  06e0: v_mul_legacy_f32_e32 v37, 0x3f490fdb, v37            ; 0x3f490fdb=0.7853982f
  06e8: s_andn2_b64 exec, s[2:3], exec
  06ec: s_nop 0
  06f0: v_mul_legacy_f32_e32 v37, v36, v34
  06f4: v_mov_b32_e32 v36, v33
  06f8: v_fma_f32 v37, 0xbf490fdb, v37, s54                  ; 0xbf490fdb=-0.7853982f
  0704: v_cndmask_b32_e64 v37, 0, v37, s[0:1]
  070c: s_nop 0
  0710: s_mov_b64 exec, s[2:3]
  0714: v_mul_legacy_f32_e32 v38, 0.15915494, v37
  0718: v_mul_legacy_f32_e32 v36, v36, v23
  071c: s_brev_b32 s6, 40
  0720: s_mov_b32 s5, 0xc00000
  0728: s_movk_i32 s4, 0x92
  072c: v_trunc_f32_e32 v38, v38
  0730: s_mov_b32 s7, 0
  0734: v_fma_f32 v37, v37, 0.15915494, -v38
  073c: v_cos_f32_e32 v38, v37
  0740: v_sin_f32_e32 v37, v37
  0744: v_mul_legacy_f32_e32 v38, v36, v38
  0748: v_mul_legacy_f32_e32 v36, v36, v37
  074c: v_mul_legacy_f32_e32 v37, s37, v38
  0750: v_mul_legacy_f32_e32 v40, s37, v36
  0754: v_mul_legacy_f32_e32 v41, s48, v37
  0758: v_fma_f32 v36, s33, v40, v3
  0760: v_fma_f32 v37, s32, v41, v2
  0768: v_mul_legacy_f32_e32 v40, s33, v40
  076c: v_mul_legacy_f32_e32 v41, s32, v41
  0770: image_sample_lz v[36:39], [v37,v36], s[24:31], s[4:7] dmask:0xf dim:SQ_RSRC_IMG_2D
  077c: v_rndne_f32_e32 v40, v40
  0780: v_rndne_f32_e32 v41, v41
  0784: s_mov_b64 s[4:5], exec
  0788: v_mul_legacy_f32_e32 v40, s35, v40
  078c: v_mul_legacy_f32_e32 v41, s34, v41
  0790: v_mul_legacy_f32_e32 v40, v40, v40
  0794: v_fmac_f32_e32 v40, v41, v41
  0798: v_sqrt_f32_e32 v41, v40
  079c: v_mov_b32_e32 v40, 0
  07a0: v_mov_b32_e32 v42, v40
  07a4: v_mul_legacy_f32_e32 v44, s36, v41
  07a8: v_mov_b32_e32 v41, v40
  07ac: s_waitcnt vmcnt(0)
  07b0: v_and_b32_e32 v43, 0x7fffffff, v39
  07b8: v_cmpx_ge_f32_e64 |v39|, v44
  07c0: s_cbranch_execz -233                                 ; -> L_0420
  07c4: s_nop 0
  07c8: v_cmp_le_f32_e32 vcc, v43, v27
  07cc: v_cndmask_b32_e64 v40, 0, 1, vcc
  07d4: v_cmp_gt_f32_e32 vcc, -1.0, v39
  07d8: v_cndmask_b32_e64 v41, 0, 1, vcc
  07e0: s_andn2_b64 vcc, exec, s[38:39]
  07e4: s_cbranch_vccnz 10                                   ; -> L_0810
  07e8: v_cmp_lt_f32_e32 vcc, v39, v31
  07ec: v_cmp_gt_f32_e64 s[2:3], v39, v32
  07f4: v_cndmask_b32_e64 v41, 0, 1, vcc
  07fc: s_or_b64 s[2:3], vcc, s[2:3]
  0800: v_cndmask_b32_e64 v40, 0, 1, s[2:3]
  0808: v_xor_b32_e32 v40, 1, v40
  080c: s_nop 0
L_0810:
  0810: s_mov_b64 s[2:3], exec
  0814: v_cmpx_eq_u32_e32 0, v40
  0818: v_mul_legacy_f32_e32 v40, v39, v39
  081c: v_max_f32_e32 v40, 0x3f350481, v40                   ; 0x3f350481=0.7071f
  0824: v_rcp_f32_e32 v40, v40
  0828: v_mul_legacy_f32_e64 v43, 0x3f350481, v40 clamp      ; 0x3f350481=0.7071f
  0834: v_mov_b32_e32 v40, 0
  0838: s_andn2_b64 exec, s[2:3], exec
  083c: s_cbranch_execz 18                                   ; -> L_0888
  0840: v_mov_b32_e32 v40, 1.0
  0844: s_and_b64 vcc, exec, s[38:39]
  0848: s_cbranch_vccnz 5                                    ; -> L_0860
  084c: s_nop 0
  0850: v_add_f32_e32 v40, -1.0, v43
  0854: v_mad_legacy_f32 v40, -v40, v28, 1.0 clamp
  085c: s_nop 0
L_0860:
  0860: v_mul_legacy_f32_e32 v42, v39, v39
  0864: v_fmac_f32_e32 v17, v40, v39
  0868: v_max_f32_e32 v42, 0x3f350481, v42                   ; 0x3f350481=0.7071f
  0870: v_rcp_f32_e32 v42, v42
  0874: v_mul_legacy_f32_e64 v43, 0x3f350481, v42 clamp      ; 0x3f350481=0.7071f
  0880: v_fmac_f32_e32 v12, v43, v40
  0884: s_nop 0
L_0888:
  0888: s_mov_b64 exec, s[2:3]
  088c: v_sub_f32_e64 v42, 1.0, v40 clamp
  0894: s_mov_b64 s[2:3], exec
  0898: v_mul_legacy_f32_e32 v43, v43, v42
  089c: v_mul_legacy_f32_e32 v39, v42, v39
  08a0: v_cmpx_eq_u32_e32 0, v41
  08a4: s_nop 0
  08a8: v_add_f32_e32 v11, v43, v11
  08ac: v_add_f32_e32 v16, v39, v16
  08b0: v_mov_b32_e32 v41, 0
  08b4: s_nop 0
  08b8: s_andn2_b64 exec, s[2:3], exec
  08bc: s_cbranch_execz -296                                 ; -> L_0420
  08c0: v_mov_b32_e32 v44, 0
  08c4: v_mov_b32_e32 v41, v42
  08c8: v_add_f32_e32 v6, v43, v6
  08cc: v_add_f32_e32 v18, v39, v18
  08d0: v_mov_b32_e32 v42, v44
  08d4: s_branch -302                                        ; -> L_0420
L_08d8:
  08d8: s_add_i32 s55, s55, 1
  08dc: s_cmp_eq_u32 s55, 7
  08e0: s_cbranch_scc0 -319                                  ; -> L_03e8
  08e4: s_branch 0xb4                                        ; -> L_0bb8
L_08e8:
  08e8: s_and_b64 exec, s[0:1], s[56:57]
  08ec: s_nop 0
L_08f0:
  08f0: v_add_f32_e32 v35, v34, v29
  08f4: v_mov_b32_e32 v38, v28
  08f8: s_mov_b64 s[58:59], exec
  08fc: s_mov_b64 s[60:61], exec
  0900: v_mul_legacy_f32_e32 v35, v35, v30
  0904: v_fma_f32 v36, v35, 2.0, 0xbf7ffffe                  ; 0xbf7ffffe=-0.9999999f
  0910: v_fma_f32 v35, v35, 2.0, -1.0
  0918: v_rcp_f32_e32 v36, v36
  091c: v_mul_legacy_f32_e32 v37, v35, v35
  0920: v_cmp_lg_f32_e64 s[0:1], 0, v35
  0928: s_branch 3                                           ; -> L_0938
  092c: s_nop 0
L_0930:
  0930: s_and_b64 exec, s[2:3], s[60:61]
  0934: s_nop 0
L_0938:
  0938: v_add_f32_e32 v39, v33, v38
  093c: s_mov_b64 s[2:3], exec
  0940: v_mul_legacy_f32_e32 v39, v39, v30
  0944: v_fma_f32 v39, v39, 2.0, -1.0
  094c: v_mul_legacy_f32_e32 v40, v39, v39
  0950: v_cmpx_gt_f32_e32 v40, v37
  0954: s_nop 0
  0958: v_rcp_f32_e32 v40, v39
  095c: v_mul_legacy_f32_e32 v40, v35, v40
  0960: v_mul_legacy_f32_e32 v40, 0x3f490fdb, v40            ; 0x3f490fdb=0.7853982f
  0968: s_andn2_b64 exec, s[2:3], exec
  096c: s_nop 0
  0970: v_mul_legacy_f32_e32 v40, v39, v36
  0974: v_mov_b32_e32 v39, v35
  0978: v_fma_f32 v40, v40, s62, 0x3fc90fdb                  ; 0x3fc90fdb=1.570796f
  0984: v_cndmask_b32_e64 v40, 0, v40, s[0:1]
  098c: s_nop 0
  0990: s_mov_b64 exec, s[2:3]
  0994: v_mul_legacy_f32_e32 v41, 0.15915494, v40
  0998: v_mul_legacy_f32_e32 v39, v39, v23
  099c: s_mov_b32 s5, 0xc00000
  09a4: s_movk_i32 s4, 0x92
  09a8: v_trunc_f32_e32 v41, v41
  09ac: v_fma_f32 v40, v40, 0.15915494, -v41
  09b4: v_cos_f32_e32 v41, v40
  09b8: v_sin_f32_e32 v40, v40
  09bc: v_mul_legacy_f32_e32 v41, v39, v41
  09c0: v_mul_legacy_f32_e32 v39, v39, v40
  09c4: v_mul_legacy_f32_e32 v40, s37, v41
  09c8: v_mul_legacy_f32_e32 v39, s37, v39
  09cc: v_mul_legacy_f32_e32 v40, s48, v40
  09d0: v_rndne_f32_e32 v43, v39
  09d4: v_rndne_f32_e32 v44, v40
  09d8: v_fma_f32 v39, s33, v43, v3
  09e0: v_fma_f32 v40, s32, v44, v2
  09e8: v_mul_legacy_f32_e32 v43, s33, v43
  09ec: v_mul_legacy_f32_e32 v44, s32, v44
  09f0: image_sample_lz v[39:42], [v40,v39], s[24:31], s[4:7] dmask:0xf dim:SQ_RSRC_IMG_2D
  09fc: v_mul_legacy_f32_e32 v43, s35, v43
  0a00: v_mul_legacy_f32_e32 v44, s34, v44
  0a04: s_mov_b64 s[4:5], exec
  0a08: v_mul_legacy_f32_e32 v43, v43, v43
  0a0c: v_fmac_f32_e32 v43, v44, v44
  0a10: v_sqrt_f32_e32 v44, v43
  0a14: v_mov_b32_e32 v43, 0
  0a18: v_mov_b32_e32 v45, v43
  0a1c: v_mul_legacy_f32_e32 v47, s36, v44
  0a20: v_mov_b32_e32 v44, v43
  0a24: s_waitcnt vmcnt(0)
  0a28: v_and_b32_e32 v46, 0x7fffffff, v42
  0a30: v_cmpx_ge_f32_e64 |v42|, v47
  0a38: s_cbranch_execz 69                                   ; -> L_0b50
  0a3c: s_nop 0
  0a40: v_cmp_ge_f32_e32 vcc, s63, v46
  0a44: v_cndmask_b32_e64 v43, 0, 1, vcc
  0a4c: v_cmp_gt_f32_e32 vcc, -1.0, v42
  0a50: v_cndmask_b32_e64 v44, 0, 1, vcc
  0a58: s_andn2_b64 vcc, exec, s[38:39]
  0a5c: s_cbranch_vccnz 10                                   ; -> L_0a88
  0a60: v_cmp_lt_f32_e32 vcc, v42, v31
  0a64: v_cmp_gt_f32_e64 s[2:3], v42, v32
  0a6c: v_cndmask_b32_e64 v44, 0, 1, vcc
  0a74: s_or_b64 s[2:3], vcc, s[2:3]
  0a78: v_cndmask_b32_e64 v43, 0, 1, s[2:3]
  0a80: v_xor_b32_e32 v43, 1, v43
  0a84: s_nop 0
L_0a88:
  0a88: s_mov_b64 s[2:3], exec
  0a8c: v_cmpx_eq_u32_e32 0, v43
  0a90: v_mul_legacy_f32_e32 v43, v42, v42
  0a94: v_max_f32_e32 v43, 0x3f350481, v43                   ; 0x3f350481=0.7071f
  0a9c: v_rcp_f32_e32 v43, v43
  0aa0: v_mul_legacy_f32_e64 v46, 0x3f350481, v43 clamp      ; 0x3f350481=0.7071f
  0aac: v_mov_b32_e32 v43, 0
  0ab0: s_andn2_b64 exec, s[2:3], exec
  0ab4: s_cbranch_execz 18                                   ; -> L_0b00
  0ab8: v_mov_b32_e32 v43, 1.0
  0abc: s_and_b64 vcc, exec, s[38:39]
  0ac0: s_cbranch_vccnz 5                                    ; -> L_0ad8
  0ac4: s_nop 0
  0ac8: v_add_f32_e32 v43, -1.0, v46
  0acc: v_mad_legacy_f32 v43, -v43, s64, 1.0 clamp
  0ad4: s_nop 0
L_0ad8:
  0ad8: v_mul_legacy_f32_e32 v45, v42, v42
  0adc: v_fmac_f32_e32 v17, v43, v42
  0ae0: v_max_f32_e32 v45, 0x3f350481, v45                   ; 0x3f350481=0.7071f
  0ae8: v_rcp_f32_e32 v45, v45
  0aec: v_mul_legacy_f32_e64 v46, 0x3f350481, v45 clamp      ; 0x3f350481=0.7071f
  0af8: v_fmac_f32_e32 v12, v46, v43
  0afc: s_nop 0
L_0b00:
  0b00: s_mov_b64 exec, s[2:3]
  0b04: v_sub_f32_e64 v45, 1.0, v43 clamp
  0b0c: s_mov_b64 s[2:3], exec
  0b10: v_mul_legacy_f32_e32 v46, v46, v45
  0b14: v_mul_legacy_f32_e32 v42, v45, v42
  0b18: v_cmpx_eq_u32_e32 0, v44
  0b1c: s_nop 0
  0b20: v_add_f32_e32 v11, v46, v11
  0b24: v_add_f32_e32 v16, v42, v16
  0b28: v_mov_b32_e32 v44, 0
  0b2c: s_nop 0
  0b30: s_andn2_b64 exec, s[2:3], exec
  0b34: s_nop 0
  0b38: v_mov_b32_e32 v47, 0
  0b3c: v_mov_b32_e32 v44, v45
  0b40: v_add_f32_e32 v6, v46, v6
  0b44: v_add_f32_e32 v18, v42, v18
  0b48: v_mov_b32_e32 v45, v47
  0b4c: s_nop 0
L_0b50:
  0b50: s_mov_b64 exec, s[4:5]
  0b54: v_fmac_f32_e32 v9, v45, v39
  0b58: v_fmac_f32_e32 v5, v45, v40
  0b5c: v_fmac_f32_e32 v4, v45, v41
  0b60: v_add_f32_e32 v25, v45, v25
  0b64: v_fmac_f32_e32 v15, v44, v39
  0b68: v_fmac_f32_e32 v14, v44, v40
  0b6c: v_fmac_f32_e32 v13, v44, v41
  0b70: v_add_f32_e32 v26, v44, v26
  0b74: v_fmac_f32_e32 v10, v43, v39
  0b78: v_fmac_f32_e32 v8, v43, v40
  0b7c: v_fmac_f32_e32 v7, v43, v41
  0b80: v_add_f32_e32 v38, v38, v27
  0b84: v_add_f32_e32 v24, v43, v24
  0b88: s_mov_b64 s[2:3], exec
  0b8c: v_cmpx_ge_f32_e32 v38, v23
  0b90: s_andn2_b64 s[60:61], s[60:61], exec
  0b94: s_cbranch_scc1 -154                                  ; -> L_0930
  0b98: s_mov_b64 exec, s[58:59]
  0b9c: v_add_f32_e32 v29, v29, v27
  0ba0: s_mov_b64 s[0:1], exec
  0ba4: v_cmpx_ge_f32_e32 v29, v23
  0ba8: s_andn2_b64 s[56:57], s[56:57], exec
  0bac: s_cbranch_scc1 -178                                  ; -> L_08e8
L_0bb0:
  0bb0: s_mov_b64 exec, s[54:55]
  0bb4: s_nop 0
L_0bb8:
  0bb8: s_mov_b64 s[2:3], exec
  0bbc: v_cmpx_eq_f32_e32 0, v12
  0bc0: s_cbranch_execz 87                                   ; -> L_0d20
  0bc4: v_cmp_gt_f32_e64 s[4:5], s49, 0
  0bcc: v_cmp_gt_f32_e32 vcc, -1.0, v22
  0bd0: v_cmp_le_f32_e64 s[0:1], s49, 0
  0bd8: v_and_b32_e32 v12, 0x7fffffff, v22
  0be0: v_cndmask_b32_e64 v23, 2.0, 1.0, s[4:5]
  0be8: v_cndmask_b32_e64 v3, 0, 1, vcc
  0bf0: s_and_b64 vcc, exec, s[0:1]
  0bf4: v_cmp_le_f32_e64 s[6:7], |v22|, v23
  0bfc: v_cndmask_b32_e64 v2, 0, 1, s[6:7]
  0c04: s_cbranch_vccnz 11                                   ; -> L_0c34
  0c08: v_sub_f32_e32 v2, v22, v23
  0c0c: v_add_f32_e32 v3, v23, v22
  0c10: v_cmp_lt_f32_e32 vcc, v22, v2
  0c14: v_cmp_gt_f32_e64 s[0:1], v22, v3
  0c1c: v_cndmask_b32_e64 v3, 0, 1, vcc
  0c24: s_or_b64 s[0:1], vcc, s[0:1]
  0c28: v_cndmask_b32_e64 v2, 0, 1, s[0:1]
  0c30: v_xor_b32_e32 v2, 1, v2
L_0c34:
  0c34: s_mov_b64 s[0:1], exec
  0c38: v_cmpx_eq_u32_e32 0, v2
  0c3c: v_mul_legacy_f32_e32 v2, v22, v22
  0c40: v_mov_b32_e32 v12, 0
  0c44: v_max_f32_e32 v2, 0x3f350481, v2                     ; 0x3f350481=0.7071f
  0c4c: v_rcp_f32_e32 v2, v2
  0c50: v_mul_legacy_f32_e64 v27, 0x3f350481, v2 clamp       ; 0x3f350481=0.7071f
  0c5c: v_mov_b32_e32 v2, v12
  0c60: s_andn2_b64 exec, s[0:1], exec
  0c64: s_cbranch_execz 17                                   ; -> L_0cac
  0c68: v_mov_b32_e32 v2, 1.0
  0c6c: s_and_b64 vcc, exec, s[4:5]
  0c70: s_cbranch_vccnz 5                                    ; -> L_0c88
  0c74: v_add_f32_e32 v2, -1.0, v23
  0c78: v_add_f32_e32 v12, -1.0, v12
  0c7c: v_rcp_f32_e32 v2, v2
  0c80: v_mad_legacy_f32 v2, -v12, v2, 1.0 clamp
L_0c88:
  0c88: v_mul_legacy_f32_e32 v12, v22, v22
  0c8c: v_fmac_f32_e32 v17, v2, v22
  0c90: v_max_f32_e32 v12, 0x3f350481, v12                   ; 0x3f350481=0.7071f
  0c98: v_rcp_f32_e32 v12, v12
  0c9c: v_mul_legacy_f32_e64 v27, 0x3f350481, v12 clamp      ; 0x3f350481=0.7071f
  0ca8: v_mul_legacy_f32_e32 v12, v27, v2
L_0cac:
  0cac: s_mov_b64 exec, s[0:1]
  0cb0: v_sub_f32_e64 v23, 1.0, v2 clamp
  0cb8: s_mov_b64 s[0:1], exec
  0cbc: v_mul_legacy_f32_e32 v27, v27, v23
  0cc0: v_mul_legacy_f32_e32 v22, v23, v22
  0cc4: v_cmpx_eq_u32_e32 0, v3
  0cc8: v_add_f32_e32 v11, v27, v11
  0ccc: v_add_f32_e32 v16, v22, v16
  0cd0: v_mov_b32_e32 v3, 0
  0cd4: s_andn2_b64 exec, s[0:1], exec
  0cd8: v_mov_b32_e32 v28, 0
  0cdc: v_mov_b32_e32 v3, v23
  0ce0: v_add_f32_e32 v6, v27, v6
  0ce4: v_add_f32_e32 v18, v22, v18
  0ce8: v_mov_b32_e32 v23, v28
  0cec: s_mov_b64 exec, s[0:1]
  0cf0: v_fmac_f32_e32 v9, v23, v19
  0cf4: v_fmac_f32_e32 v5, v23, v20
  0cf8: v_fmac_f32_e32 v4, v23, v21
  0cfc: v_add_f32_e32 v25, v23, v25
  0d00: v_fmac_f32_e32 v15, v3, v19
  0d04: v_fmac_f32_e32 v14, v3, v20
  0d08: v_fmac_f32_e32 v13, v3, v21
  0d0c: v_add_f32_e32 v26, v3, v26
  0d10: v_fmac_f32_e32 v10, v2, v19
  0d14: v_fmac_f32_e32 v8, v2, v20
  0d18: v_fmac_f32_e32 v7, v2, v21
  0d1c: v_add_f32_e32 v24, v2, v24
L_0d20:
  0d20: s_mov_b64 exec, s[2:3]
L_0d24:
  0d24: s_andn2_b64 exec, s[52:53], exec
  0d28: s_cbranch_execz 0x3cf                                ; -> L_1c68
  0d2c: v_add_f32_e32 v4, 0.5, v23
  0d30: s_getpc_b64 s[0:1]
  0d34: s_add_u32 s0, s0, 0x10f0
  0d3c: s_addc_u32 s1, s1, 0
  0d40: v_cmp_gt_f32_e64 s[32:33], s49, 0
  0d48: v_floor_f32_e32 v4, v4
  0d4c: v_cndmask_b32_e64 v27, 2.0, 1.0, s[32:33]
  0d54: v_cvt_i32_f32_e32 v4, v4
  0d58: v_cmp_le_f32_e64 s[2:3], |v22|, v27
  0d60: v_med3_i32 v28, v4, 0, 6
  0d68: v_cndmask_b32_e64 v6, 0, 1, s[2:3]
  0d70: v_ashrrev_i32_e32 v29, 31, v28
  0d74: v_lshlrev_b64 v[4:5], 2, v[28:29]
  0d7c: v_add_co_u32 v4, vcc, v4, s0
  0d84: v_add_co_ci_u32_e32 v5, vcc, s1, v5, vcc
  0d88: s_getpc_b64 s[0:1]
  0d8c: s_add_u32 s0, s0, 0x1088
  0d94: s_addc_u32 s1, s1, 0
  0d98: global_load_dword v4, v[4:5], off
  0da0: s_waitcnt vmcnt(0)
  0da4: v_add_nc_u32_e32 v4, -1, v4
  0da8: v_ashrrev_i32_e32 v5, 31, v4
  0dac: v_lshlrev_b64 v[4:5], 2, v[4:5]
  0db4: v_add_co_u32 v4, vcc, v4, s0
  0dbc: v_add_co_ci_u32_e32 v5, vcc, s1, v5, vcc
  0dc0: v_cmp_gt_f32_e32 vcc, -1.0, v22
  0dc4: v_cmp_le_f32_e64 s[0:1], s49, 0
  0dcc: global_load_dword v29, v[4:5], off
  0dd4: v_cndmask_b32_e64 v4, 0, 1, vcc
  0ddc: v_and_b32_e32 v5, 0x7fffffff, v22
  0de4: s_and_b64 vcc, exec, s[0:1]
  0de8: s_cbranch_vccnz 11                                   ; -> L_0e18
  0dec: v_sub_f32_e32 v4, v22, v27
  0df0: v_add_f32_e32 v7, v27, v22
  0df4: v_cmp_lt_f32_e32 vcc, v22, v4
  0df8: v_cmp_gt_f32_e64 s[0:1], v22, v7
  0e00: v_cndmask_b32_e64 v4, 0, 1, vcc
  0e08: s_or_b64 s[0:1], vcc, s[0:1]
  0e0c: v_cndmask_b32_e64 v6, 0, 1, s[0:1]
  0e14: v_xor_b32_e32 v6, 1, v6
L_0e18:
  0e18: s_mov_b64 s[0:1], exec
  0e1c: v_cmpx_eq_u32_e32 0, v6
  0e20: v_mul_legacy_f32_e32 v5, v22, v22
  0e24: v_mov_b32_e32 v12, 0
  0e28: v_max_f32_e32 v5, 0x3f350481, v5                     ; 0x3f350481=0.7071f
  0e30: v_mov_b32_e32 v17, v12
  0e34: v_mov_b32_e32 v24, v12
  0e38: v_rcp_f32_e32 v5, v5
  0e3c: v_mul_legacy_f32_e64 v5, 0x3f350481, v5 clamp        ; 0x3f350481=0.7071f
  0e48: s_andn2_b64 exec, s[0:1], exec
  0e4c: s_cbranch_execz 17                                   ; -> L_0e94
  0e50: v_mov_b32_e32 v24, 1.0
  0e54: s_and_b64 vcc, exec, s[32:33]
  0e58: s_cbranch_vccnz 5                                    ; -> L_0e70
  0e5c: v_add_f32_e32 v6, -1.0, v27
  0e60: v_add_f32_e32 v5, -1.0, v5
  0e64: v_rcp_f32_e32 v6, v6
  0e68: v_mad_legacy_f32 v24, -v5, v6, 1.0 clamp
L_0e70:
  0e70: v_mul_legacy_f32_e32 v5, v22, v22
  0e74: v_mul_legacy_f32_e32 v17, v24, v22
  0e78: v_max_f32_e32 v5, 0x3f350481, v5                     ; 0x3f350481=0.7071f
  0e80: v_rcp_f32_e32 v5, v5
  0e84: v_mul_legacy_f32_e64 v5, 0x3f350481, v5 clamp        ; 0x3f350481=0.7071f
  0e90: v_mul_legacy_f32_e32 v12, v5, v24
L_0e94:
  0e94: s_mov_b64 exec, s[0:1]
  0e98: v_sub_f32_e64 v7, 1.0, v24 clamp
  0ea0: v_cmp_eq_u32_e32 vcc, 0, v4
  0ea4: v_mul_legacy_f32_e32 v10, v24, v19
  0ea8: v_mul_legacy_f32_e32 v8, v24, v20
  0eac: s_mov_b32 s49, 0
  0eb0: v_mul_legacy_f32_e32 v4, v7, v22
  0eb4: v_cndmask_b32_e64 v26, v7, 0, vcc
  0ebc: v_mul_legacy_f32_e32 v5, v5, v7
  0ec0: v_cndmask_b32_e32 v25, 0, v7, vcc
  0ec4: v_mul_legacy_f32_e32 v7, v24, v21
  0ec8: v_cndmask_b32_e32 v16, 0, v4, vcc
  0ecc: v_cndmask_b32_e64 v18, v4, 0, vcc
  0ed4: v_cndmask_b32_e32 v11, 0, v5, vcc
  0ed8: v_cndmask_b32_e64 v6, v5, 0, vcc
  0ee0: v_mul_legacy_f32_e32 v9, v25, v19
  0ee4: v_mul_legacy_f32_e32 v5, v25, v20
  0ee8: v_mul_legacy_f32_e32 v4, v25, v21
  0eec: v_mul_legacy_f32_e32 v15, v26, v19
  0ef0: v_mul_legacy_f32_e32 v14, v26, v20
  0ef4: v_mul_legacy_f32_e32 v13, v26, v21
  0ef8: s_mov_b64 s[34:35], exec
  0efc: v_cmpx_ne_u32_e32 0, v28
  0f00: s_cbranch_execz 0x11a                                ; -> L_136c
  0f04: s_buffer_load_dwordx4 s[4:7], s[40:43], null
  0f0c: s_buffer_load_dword s48, s[44:47], 0xe0
  0f14: s_buffer_load_dwordx2 s[36:37], s[44:47], 0xc8
  0f1c: v_add_f32_e32 v19, -1.0, v27
  0f20: v_add_f32_e32 v20, v27, v22
  0f24: v_sub_f32_e32 v21, v22, v27
  0f28: s_waitcnt vmcnt(0)
  0f2c: v_mul_legacy_f32_e32 v30, v29, v23
  0f30: s_getpc_b64 s[38:39]
  0f34: s_add_u32 s38, s38, 0xf0c
  0f3c: s_addc_u32 s39, s39, 0
  0f40: v_rcp_f32_e32 v19, v19
  0f44: s_nop 0
L_0f48:
  0f48: s_add_i32 s49, s49, 1
  0f4c: s_brev_b32 s2, 40
  0f50: s_lshl_b32 s0, s49, 1
  0f54: s_mov_b32 s3, 0
  0f58: s_ashr_i32 s1, s0, 31
  0f5c: v_mov_b32_e32 v41, 0
  0f60: s_lshl_b64 s[0:1], s[0:1], 2
  0f64: s_add_u32 s0, s0, s38
  0f68: s_addc_u32 s1, s1, s39
  0f6c: v_mov_b32_e32 v38, v41
  0f70: s_load_dwordx2 s[0:1], s[0:1], null
  0f78: v_mov_b32_e32 v40, v41
  0f7c: s_waitcnt lgkmcnt(0)
  0f80: v_mul_legacy_f32_e32 v31, s0, v30
  0f84: v_mul_legacy_f32_e32 v32, s1, v30
  0f88: s_mov_b32 s1, 0xc00000
  0f90: s_movk_i32 s0, 0x92
  0f94: v_mul_legacy_f32_e32 v31, s37, v31
  0f98: v_mul_legacy_f32_e32 v32, s37, v32
  0f9c: v_mul_legacy_f32_e32 v31, s48, v31
  0fa0: v_mul_legacy_f32_e32 v32, s5, v32
  0fa4: v_mul_legacy_f32_e32 v31, s4, v31
  0fa8: v_mul_legacy_f32_e32 v32, s7, v32
  0fac: v_mul_legacy_f32_e32 v31, s6, v31
  0fb0: v_rndne_f32_e32 v35, v32
  0fb4: v_rndne_f32_e32 v36, v31
  0fb8: v_fma_f32 v31, s5, v35, v3
  0fc0: v_mul_legacy_f32_e32 v35, s5, v35
  0fc4: v_fma_f32 v32, s4, v36, v2
  0fcc: v_mul_legacy_f32_e32 v36, s4, v36
  0fd0: v_mul_legacy_f32_e32 v35, s7, v35
  0fd4: image_sample_lz v[31:34], [v32,v31], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  0fe0: v_mul_legacy_f32_e32 v36, s6, v36
  0fe4: v_mul_legacy_f32_e32 v35, v35, v35
  0fe8: s_mov_b64 s[2:3], exec
  0fec: v_fmac_f32_e32 v35, v36, v36
  0ff0: v_sqrt_f32_e32 v35, v35
  0ff4: v_mul_legacy_f32_e32 v35, s36, v35
  0ff8: s_waitcnt vmcnt(0)
  0ffc: v_and_b32_e32 v36, 0x7fffffff, v34
  1004: v_cmpx_ge_f32_e64 |v34|, v35
  100c: s_cbranch_execz 68                                   ; -> L_1120
  1010: v_cmp_le_f32_e32 vcc, v36, v27
  1014: v_cndmask_b32_e64 v37, 0, 1, vcc
  101c: v_cmp_gt_f32_e32 vcc, -1.0, v34
  1020: v_cndmask_b32_e64 v35, 0, 1, vcc
  1028: s_andn2_b64 vcc, exec, s[32:33]
  102c: s_cbranch_vccnz 10                                   ; -> L_1058
  1030: v_cmp_lt_f32_e32 vcc, v34, v21
  1034: v_cmp_gt_f32_e64 s[0:1], v34, v20
  103c: v_cndmask_b32_e64 v35, 0, 1, vcc
  1044: s_or_b64 s[0:1], vcc, s[0:1]
  1048: v_cndmask_b32_e64 v37, 0, 1, s[0:1]
  1050: v_xor_b32_e32 v37, 1, v37
  1054: s_nop 0
L_1058:
  1058: s_mov_b64 s[0:1], exec
  105c: v_cmpx_eq_u32_e32 0, v37
  1060: v_mul_legacy_f32_e32 v36, v34, v34
  1064: v_mov_b32_e32 v38, 0
  1068: v_max_f32_e32 v36, 0x3f350481, v36                   ; 0x3f350481=0.7071f
  1070: v_rcp_f32_e32 v36, v36
  1074: v_mul_legacy_f32_e64 v36, 0x3f350481, v36 clamp      ; 0x3f350481=0.7071f
  1080: s_andn2_b64 exec, s[0:1], exec
  1084: s_cbranch_execz 18                                   ; -> L_10d0
  1088: v_mov_b32_e32 v38, 1.0
  108c: s_and_b64 vcc, exec, s[32:33]
  1090: s_cbranch_vccnz 5                                    ; -> L_10a8
  1094: s_nop 0
  1098: v_add_f32_e32 v36, -1.0, v36
  109c: v_mad_legacy_f32 v38, -v36, v19, 1.0 clamp
  10a4: s_nop 0
L_10a8:
  10a8: v_mul_legacy_f32_e32 v36, v34, v34
  10ac: v_fmac_f32_e32 v17, v38, v34
  10b0: v_max_f32_e32 v36, 0x3f350481, v36                   ; 0x3f350481=0.7071f
  10b8: v_rcp_f32_e32 v36, v36
  10bc: v_mul_legacy_f32_e64 v36, 0x3f350481, v36 clamp      ; 0x3f350481=0.7071f
  10c8: v_fmac_f32_e32 v12, v36, v38
  10cc: s_nop 0
L_10d0:
  10d0: s_mov_b64 exec, s[0:1]
  10d4: v_sub_f32_e64 v40, 1.0, v38 clamp
  10dc: s_mov_b64 s[0:1], exec
  10e0: v_mul_legacy_f32_e32 v36, v36, v40
  10e4: v_mul_legacy_f32_e32 v34, v40, v34
  10e8: v_cmpx_eq_u32_e32 0, v35
  10ec: s_nop 0
  10f0: v_mov_b32_e32 v35, 0
  10f4: v_mov_b32_e32 v41, v40
  10f8: v_add_f32_e32 v11, v36, v11
  10fc: v_add_f32_e32 v16, v34, v16
  1100: v_mov_b32_e32 v40, v35
  1104: s_nop 0
  1108: s_andn2_b64 exec, s[0:1], exec
  110c: s_nop 0
  1110: v_add_f32_e32 v6, v36, v6
  1114: v_add_f32_e32 v18, v34, v18
  1118: v_mov_b32_e32 v41, 0
  111c: s_nop 0
L_1120:
  1120: s_mov_b64 exec, s[2:3]
  1124: s_add_i32 s49, s49, 1
  1128: s_brev_b32 s2, 40
  112c: s_lshl_b32 s0, s49, 1
  1130: s_mov_b32 s3, 0
  1134: s_ashr_i32 s1, s0, 31
  1138: v_mov_b32_e32 v43, 0
  113c: s_lshl_b64 s[0:1], s[0:1], 2
  1140: v_add_f32_e32 v24, v38, v24
  1144: s_add_u32 s0, s0, s38
  1148: s_addc_u32 s1, s1, s39
  114c: v_fmac_f32_e32 v7, v38, v33
  1150: s_load_dwordx2 s[0:1], s[0:1], null
  1158: v_fmac_f32_e32 v8, v38, v32
  115c: v_fmac_f32_e32 v10, v38, v31
  1160: v_add_f32_e32 v26, v40, v26
  1164: v_fmac_f32_e32 v13, v40, v33
  1168: v_fmac_f32_e32 v14, v40, v32
  116c: v_fmac_f32_e32 v15, v40, v31
  1170: v_add_f32_e32 v25, v41, v25
  1174: v_fmac_f32_e32 v4, v41, v33
  1178: v_fmac_f32_e32 v5, v41, v32
  117c: v_fmac_f32_e32 v9, v41, v31
  1180: s_waitcnt lgkmcnt(0)
  1184: v_mul_legacy_f32_e32 v34, s0, v30
  1188: v_mul_legacy_f32_e32 v35, s1, v30
  118c: s_mov_b32 s1, 0xc00000
  1194: s_movk_i32 s0, 0x92
  1198: v_mul_legacy_f32_e32 v34, s37, v34
  119c: v_mul_legacy_f32_e32 v35, s37, v35
  11a0: v_mul_legacy_f32_e32 v34, s48, v34
  11a4: v_mul_legacy_f32_e32 v35, s5, v35
  11a8: v_mul_legacy_f32_e32 v34, s4, v34
  11ac: v_mul_legacy_f32_e32 v35, s7, v35
  11b0: v_mul_legacy_f32_e32 v34, s6, v34
  11b4: v_rndne_f32_e32 v39, v35
  11b8: v_rndne_f32_e32 v42, v34
  11bc: v_fma_f32 v34, s5, v39, v3
  11c4: v_mul_legacy_f32_e32 v39, s5, v39
  11c8: v_fma_f32 v35, s4, v42, v2
  11d0: v_mul_legacy_f32_e32 v42, s4, v42
  11d4: v_mul_legacy_f32_e32 v39, s7, v39
  11d8: image_sample_lz v[34:37], [v35,v34], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  11e4: v_mul_legacy_f32_e32 v42, s6, v42
  11e8: v_mul_legacy_f32_e32 v39, v39, v39
  11ec: s_mov_b64 s[2:3], exec
  11f0: v_fmac_f32_e32 v39, v42, v42
  11f4: v_mov_b32_e32 v42, v43
  11f8: v_sqrt_f32_e32 v39, v39
  11fc: v_mul_legacy_f32_e32 v44, s36, v39
  1200: v_mov_b32_e32 v39, v43
  1204: s_waitcnt vmcnt(0)
  1208: v_and_b32_e32 v32, 0x7fffffff, v37
  1210: v_cmpx_ge_f32_e64 |v37|, v44
  1218: s_cbranch_execz 69                                   ; -> L_1330
  121c: s_nop 0
  1220: v_cmp_le_f32_e32 vcc, v32, v27
  1224: v_cndmask_b32_e64 v33, 0, 1, vcc
  122c: v_cmp_gt_f32_e32 vcc, -1.0, v37
  1230: v_cndmask_b32_e64 v31, 0, 1, vcc
  1238: s_andn2_b64 vcc, exec, s[32:33]
  123c: s_cbranch_vccnz 10                                   ; -> L_1268
  1240: v_cmp_lt_f32_e32 vcc, v37, v21
  1244: v_cmp_gt_f32_e64 s[0:1], v37, v20
  124c: v_cndmask_b32_e64 v31, 0, 1, vcc
  1254: s_or_b64 s[0:1], vcc, s[0:1]
  1258: v_cndmask_b32_e64 v33, 0, 1, s[0:1]
  1260: v_xor_b32_e32 v33, 1, v33
  1264: s_nop 0
L_1268:
  1268: s_mov_b64 s[0:1], exec
  126c: v_cmpx_eq_u32_e32 0, v33
  1270: v_mul_legacy_f32_e32 v32, v37, v37
  1274: v_mov_b32_e32 v39, 0
  1278: v_max_f32_e32 v32, 0x3f350481, v32                   ; 0x3f350481=0.7071f
  1280: v_rcp_f32_e32 v32, v32
  1284: v_mul_legacy_f32_e64 v32, 0x3f350481, v32 clamp      ; 0x3f350481=0.7071f
  1290: s_andn2_b64 exec, s[0:1], exec
  1294: s_cbranch_execz 18                                   ; -> L_12e0
  1298: v_mov_b32_e32 v39, 1.0
  129c: s_and_b64 vcc, exec, s[32:33]
  12a0: s_cbranch_vccnz 5                                    ; -> L_12b8
  12a4: s_nop 0
  12a8: v_add_f32_e32 v32, -1.0, v32
  12ac: v_mad_legacy_f32 v39, -v32, v19, 1.0 clamp
  12b4: s_nop 0
L_12b8:
  12b8: v_mul_legacy_f32_e32 v32, v37, v37
  12bc: v_fmac_f32_e32 v17, v39, v37
  12c0: v_max_f32_e32 v32, 0x3f350481, v32                   ; 0x3f350481=0.7071f
  12c8: v_rcp_f32_e32 v32, v32
  12cc: v_mul_legacy_f32_e64 v32, 0x3f350481, v32 clamp      ; 0x3f350481=0.7071f
  12d8: v_fmac_f32_e32 v12, v32, v39
  12dc: s_nop 0
L_12e0:
  12e0: s_mov_b64 exec, s[0:1]
  12e4: v_sub_f32_e64 v42, 1.0, v39 clamp
  12ec: s_mov_b64 s[0:1], exec
  12f0: v_mul_legacy_f32_e32 v32, v32, v42
  12f4: v_mul_legacy_f32_e32 v33, v42, v37
  12f8: v_cmpx_eq_u32_e32 0, v31
  12fc: s_nop 0
  1300: v_mov_b32_e32 v31, 0
  1304: v_mov_b32_e32 v43, v42
  1308: v_add_f32_e32 v11, v32, v11
  130c: v_add_f32_e32 v16, v33, v16
  1310: v_mov_b32_e32 v42, v31
  1314: s_nop 0
  1318: s_andn2_b64 exec, s[0:1], exec
  131c: s_nop 0
  1320: v_add_f32_e32 v6, v32, v6
  1324: v_add_f32_e32 v18, v33, v18
  1328: v_mov_b32_e32 v43, 0
  132c: s_nop 0
L_1330:
  1330: s_mov_b64 exec, s[2:3]
  1334: v_fmac_f32_e32 v9, v43, v34
  1338: v_fmac_f32_e32 v5, v43, v35
  133c: v_fmac_f32_e32 v4, v43, v36
  1340: v_add_f32_e32 v25, v43, v25
  1344: v_fmac_f32_e32 v15, v42, v34
  1348: v_fmac_f32_e32 v14, v42, v35
  134c: v_fmac_f32_e32 v13, v42, v36
  1350: v_add_f32_e32 v26, v42, v26
  1354: v_fmac_f32_e32 v10, v39, v34
  1358: v_fmac_f32_e32 v8, v39, v35
  135c: v_fmac_f32_e32 v7, v39, v36
  1360: v_add_f32_e32 v24, v39, v24
  1364: s_cmp_eq_u32 s49, 8
  1368: s_cbranch_scc0 -265                                  ; -> L_0f48
L_136c:
  136c: s_mov_b64 exec, s[34:35]
  1370: s_mov_b64 s[34:35], exec
  1374: v_cmpx_lt_u32_e32 1, v28
  1378: s_cbranch_execz 0x11b                                ; -> L_17e8
  137c: s_buffer_load_dwordx2 s[36:37], s[44:47], 0xc8
  1384: s_buffer_load_dwordx4 s[4:7], s[40:43], null
  138c: s_buffer_load_dword s48, s[44:47], 0xe0
  1394: v_add_f32_e32 v30, -1.0, v27
  1398: s_waitcnt vmcnt(0)
  139c: v_mul_legacy_f32_e32 v19, v29, v23
  13a0: v_sub_f32_e32 v20, v22, v27
  13a4: v_add_f32_e32 v21, v27, v22
  13a8: s_mov_b32 s49, 0
  13ac: v_rcp_f32_e32 v30, v30
  13b0: s_getpc_b64 s[38:39]
  13b4: s_add_u32 s38, s38, 0xa8c
  13bc: s_addc_u32 s39, s39, 0
L_13c0:
  13c0: s_lshl_b32 s0, s49, 1
  13c4: s_brev_b32 s2, 40
  13c8: s_add_i32 s0, s0, 18
  13cc: s_mov_b32 s3, 0
  13d0: s_ashr_i32 s1, s0, 31
  13d4: v_mov_b32_e32 v41, 0
  13d8: s_lshl_b64 s[0:1], s[0:1], 2
  13dc: s_add_u32 s0, s0, s38
  13e0: s_addc_u32 s1, s1, s39
  13e4: v_mov_b32_e32 v38, v41
  13e8: s_load_dwordx2 s[0:1], s[0:1], null
  13f0: v_mov_b32_e32 v40, v41
  13f4: s_waitcnt lgkmcnt(0)
  13f8: v_mul_legacy_f32_e32 v31, s0, v19
  13fc: v_mul_legacy_f32_e32 v32, s1, v19
  1400: s_mov_b32 s1, 0xc00000
  1408: s_movk_i32 s0, 0x92
  140c: v_mul_legacy_f32_e32 v31, s37, v31
  1410: v_mul_legacy_f32_e32 v32, s37, v32
  1414: v_mul_legacy_f32_e32 v31, s48, v31
  1418: v_mul_legacy_f32_e32 v32, s5, v32
  141c: v_mul_legacy_f32_e32 v31, s4, v31
  1420: v_mul_legacy_f32_e32 v32, s7, v32
  1424: v_mul_legacy_f32_e32 v31, s6, v31
  1428: v_rndne_f32_e32 v35, v32
  142c: v_rndne_f32_e32 v36, v31
  1430: v_fma_f32 v31, s5, v35, v3
  1438: v_mul_legacy_f32_e32 v35, s5, v35
  143c: v_fma_f32 v32, s4, v36, v2
  1444: v_mul_legacy_f32_e32 v36, s4, v36
  1448: v_mul_legacy_f32_e32 v35, s7, v35
  144c: image_sample_lz v[31:34], [v32,v31], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  1458: v_mul_legacy_f32_e32 v36, s6, v36
  145c: v_mul_legacy_f32_e32 v35, v35, v35
  1460: s_mov_b64 s[2:3], exec
  1464: v_fmac_f32_e32 v35, v36, v36
  1468: v_sqrt_f32_e32 v35, v35
  146c: v_mul_legacy_f32_e32 v35, s36, v35
  1470: s_waitcnt vmcnt(0)
  1474: v_and_b32_e32 v36, 0x7fffffff, v34
  147c: v_cmpx_ge_f32_e64 |v34|, v35
  1484: s_cbranch_execz 68                                   ; -> L_1598
  1488: v_cmp_le_f32_e32 vcc, v36, v27
  148c: v_cndmask_b32_e64 v37, 0, 1, vcc
  1494: v_cmp_gt_f32_e32 vcc, -1.0, v34
  1498: v_cndmask_b32_e64 v35, 0, 1, vcc
  14a0: s_andn2_b64 vcc, exec, s[32:33]
  14a4: s_cbranch_vccnz 10                                   ; -> L_14d0
  14a8: v_cmp_lt_f32_e32 vcc, v34, v20
  14ac: v_cmp_gt_f32_e64 s[0:1], v34, v21
  14b4: v_cndmask_b32_e64 v35, 0, 1, vcc
  14bc: s_or_b64 s[0:1], vcc, s[0:1]
  14c0: v_cndmask_b32_e64 v37, 0, 1, s[0:1]
  14c8: v_xor_b32_e32 v37, 1, v37
  14cc: s_nop 0
L_14d0:
  14d0: s_mov_b64 s[0:1], exec
  14d4: v_cmpx_eq_u32_e32 0, v37
  14d8: v_mul_legacy_f32_e32 v36, v34, v34
  14dc: v_mov_b32_e32 v38, 0
  14e0: v_max_f32_e32 v36, 0x3f350481, v36                   ; 0x3f350481=0.7071f
  14e8: v_rcp_f32_e32 v36, v36
  14ec: v_mul_legacy_f32_e64 v36, 0x3f350481, v36 clamp      ; 0x3f350481=0.7071f
  14f8: s_andn2_b64 exec, s[0:1], exec
  14fc: s_cbranch_execz 18                                   ; -> L_1548
  1500: v_mov_b32_e32 v38, 1.0
  1504: s_and_b64 vcc, exec, s[32:33]
  1508: s_cbranch_vccnz 5                                    ; -> L_1520
  150c: s_nop 0
  1510: v_add_f32_e32 v36, -1.0, v36
  1514: v_mad_legacy_f32 v38, -v36, v30, 1.0 clamp
  151c: s_nop 0
L_1520:
  1520: v_mul_legacy_f32_e32 v36, v34, v34
  1524: v_fmac_f32_e32 v17, v38, v34
  1528: v_max_f32_e32 v36, 0x3f350481, v36                   ; 0x3f350481=0.7071f
  1530: v_rcp_f32_e32 v36, v36
  1534: v_mul_legacy_f32_e64 v36, 0x3f350481, v36 clamp      ; 0x3f350481=0.7071f
  1540: v_fmac_f32_e32 v12, v36, v38
  1544: s_nop 0
L_1548:
  1548: s_mov_b64 exec, s[0:1]
  154c: v_sub_f32_e64 v40, 1.0, v38 clamp
  1554: s_mov_b64 s[0:1], exec
  1558: v_mul_legacy_f32_e32 v36, v36, v40
  155c: v_mul_legacy_f32_e32 v34, v40, v34
  1560: v_cmpx_eq_u32_e32 0, v35
  1564: s_nop 0
  1568: v_mov_b32_e32 v35, 0
  156c: v_mov_b32_e32 v41, v40
  1570: v_add_f32_e32 v11, v36, v11
  1574: v_add_f32_e32 v16, v34, v16
  1578: v_mov_b32_e32 v40, v35
  157c: s_nop 0
  1580: s_andn2_b64 exec, s[0:1], exec
  1584: s_nop 0
  1588: v_add_f32_e32 v6, v36, v6
  158c: v_add_f32_e32 v18, v34, v18
  1590: v_mov_b32_e32 v41, 0
  1594: s_nop 0
L_1598:
  1598: s_mov_b64 exec, s[2:3]
  159c: s_add_i32 s49, s49, 1
  15a0: s_brev_b32 s2, 40
  15a4: s_lshl_b32 s0, s49, 1
  15a8: s_mov_b32 s3, 0
  15ac: s_add_i32 s0, s0, 18
  15b0: v_mov_b32_e32 v43, 0
  15b4: s_ashr_i32 s1, s0, 31
  15b8: v_add_f32_e32 v24, v38, v24
  15bc: s_lshl_b64 s[0:1], s[0:1], 2
  15c0: v_fmac_f32_e32 v7, v38, v33
  15c4: s_add_u32 s0, s0, s38
  15c8: s_addc_u32 s1, s1, s39
  15cc: v_fmac_f32_e32 v8, v38, v32
  15d0: s_load_dwordx2 s[0:1], s[0:1], null
  15d8: v_fmac_f32_e32 v10, v38, v31
  15dc: v_add_f32_e32 v26, v40, v26
  15e0: v_fmac_f32_e32 v13, v40, v33
  15e4: v_fmac_f32_e32 v14, v40, v32
  15e8: v_fmac_f32_e32 v15, v40, v31
  15ec: v_add_f32_e32 v25, v41, v25
  15f0: v_fmac_f32_e32 v4, v41, v33
  15f4: v_fmac_f32_e32 v5, v41, v32
  15f8: v_fmac_f32_e32 v9, v41, v31
  15fc: s_waitcnt lgkmcnt(0)
  1600: v_mul_legacy_f32_e32 v34, s0, v19
  1604: v_mul_legacy_f32_e32 v35, s1, v19
  1608: s_mov_b32 s1, 0xc00000
  1610: s_movk_i32 s0, 0x92
  1614: v_mul_legacy_f32_e32 v34, s37, v34
  1618: v_mul_legacy_f32_e32 v35, s37, v35
  161c: v_mul_legacy_f32_e32 v34, s48, v34
  1620: v_mul_legacy_f32_e32 v35, s5, v35
  1624: v_mul_legacy_f32_e32 v34, s4, v34
  1628: v_mul_legacy_f32_e32 v35, s7, v35
  162c: v_mul_legacy_f32_e32 v34, s6, v34
  1630: v_rndne_f32_e32 v39, v35
  1634: v_rndne_f32_e32 v42, v34
  1638: v_fma_f32 v34, s5, v39, v3
  1640: v_mul_legacy_f32_e32 v39, s5, v39
  1644: v_fma_f32 v35, s4, v42, v2
  164c: v_mul_legacy_f32_e32 v42, s4, v42
  1650: v_mul_legacy_f32_e32 v39, s7, v39
  1654: image_sample_lz v[34:37], [v35,v34], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  1660: v_mul_legacy_f32_e32 v42, s6, v42
  1664: v_mul_legacy_f32_e32 v39, v39, v39
  1668: s_mov_b64 s[2:3], exec
  166c: v_fmac_f32_e32 v39, v42, v42
  1670: v_mov_b32_e32 v42, v43
  1674: v_sqrt_f32_e32 v39, v39
  1678: v_mul_legacy_f32_e32 v44, s36, v39
  167c: v_mov_b32_e32 v39, v43
  1680: s_waitcnt vmcnt(0)
  1684: v_and_b32_e32 v32, 0x7fffffff, v37
  168c: v_cmpx_ge_f32_e64 |v37|, v44
  1694: s_cbranch_execz 68                                   ; -> L_17a8
  1698: v_cmp_le_f32_e32 vcc, v32, v27
  169c: v_cndmask_b32_e64 v33, 0, 1, vcc
  16a4: v_cmp_gt_f32_e32 vcc, -1.0, v37
  16a8: v_cndmask_b32_e64 v31, 0, 1, vcc
  16b0: s_andn2_b64 vcc, exec, s[32:33]
  16b4: s_cbranch_vccnz 10                                   ; -> L_16e0
  16b8: v_cmp_lt_f32_e32 vcc, v37, v20
  16bc: v_cmp_gt_f32_e64 s[0:1], v37, v21
  16c4: v_cndmask_b32_e64 v31, 0, 1, vcc
  16cc: s_or_b64 s[0:1], vcc, s[0:1]
  16d0: v_cndmask_b32_e64 v33, 0, 1, s[0:1]
  16d8: v_xor_b32_e32 v33, 1, v33
  16dc: s_nop 0
L_16e0:
  16e0: s_mov_b64 s[0:1], exec
  16e4: v_cmpx_eq_u32_e32 0, v33
  16e8: v_mul_legacy_f32_e32 v32, v37, v37
  16ec: v_mov_b32_e32 v39, 0
  16f0: v_max_f32_e32 v32, 0x3f350481, v32                   ; 0x3f350481=0.7071f
  16f8: v_rcp_f32_e32 v32, v32
  16fc: v_mul_legacy_f32_e64 v32, 0x3f350481, v32 clamp      ; 0x3f350481=0.7071f
  1708: s_andn2_b64 exec, s[0:1], exec
  170c: s_cbranch_execz 18                                   ; -> L_1758
  1710: v_mov_b32_e32 v39, 1.0
  1714: s_and_b64 vcc, exec, s[32:33]
  1718: s_cbranch_vccnz 5                                    ; -> L_1730
  171c: s_nop 0
  1720: v_add_f32_e32 v32, -1.0, v32
  1724: v_mad_legacy_f32 v39, -v32, v30, 1.0 clamp
  172c: s_nop 0
L_1730:
  1730: v_mul_legacy_f32_e32 v32, v37, v37
  1734: v_fmac_f32_e32 v17, v39, v37
  1738: v_max_f32_e32 v32, 0x3f350481, v32                   ; 0x3f350481=0.7071f
  1740: v_rcp_f32_e32 v32, v32
  1744: v_mul_legacy_f32_e64 v32, 0x3f350481, v32 clamp      ; 0x3f350481=0.7071f
  1750: v_fmac_f32_e32 v12, v32, v39
  1754: s_nop 0
L_1758:
  1758: s_mov_b64 exec, s[0:1]
  175c: v_sub_f32_e64 v42, 1.0, v39 clamp
  1764: s_mov_b64 s[0:1], exec
  1768: v_mul_legacy_f32_e32 v33, v32, v42
  176c: v_mul_legacy_f32_e32 v32, v42, v37
  1770: v_cmpx_eq_u32_e32 0, v31
  1774: s_nop 0
  1778: v_mov_b32_e32 v31, 0
  177c: v_mov_b32_e32 v43, v42
  1780: v_add_f32_e32 v11, v33, v11
  1784: v_add_f32_e32 v16, v32, v16
  1788: v_mov_b32_e32 v42, v31
  178c: s_nop 0
  1790: s_andn2_b64 exec, s[0:1], exec
  1794: s_nop 0
  1798: v_add_f32_e32 v6, v33, v6
  179c: v_add_f32_e32 v18, v32, v18
  17a0: v_mov_b32_e32 v43, 0
  17a4: s_nop 0
L_17a8:
  17a8: s_mov_b64 exec, s[2:3]
  17ac: v_fmac_f32_e32 v9, v43, v34
  17b0: v_fmac_f32_e32 v5, v43, v35
  17b4: v_fmac_f32_e32 v4, v43, v36
  17b8: v_add_f32_e32 v25, v43, v25
  17bc: v_fmac_f32_e32 v15, v42, v34
  17c0: v_fmac_f32_e32 v14, v42, v35
  17c4: v_fmac_f32_e32 v13, v42, v36
  17c8: v_add_f32_e32 v26, v42, v26
  17cc: v_fmac_f32_e32 v10, v39, v34
  17d0: v_fmac_f32_e32 v8, v39, v35
  17d4: v_fmac_f32_e32 v7, v39, v36
  17d8: v_add_f32_e32 v24, v39, v24
  17dc: s_add_i32 s49, s49, 1
  17e0: s_cmp_eq_u32 s49, 16
  17e4: s_cbranch_scc0 -266                                  ; -> L_13c0
L_17e8:
  17e8: s_mov_b64 exec, s[34:35]
  17ec: s_mov_b64 s[34:35], exec
  17f0: v_cmpx_eq_u32_e32 6, v28
  17f4: s_cbranch_execz 0x11c                                ; -> L_1c68
  17f8: s_buffer_load_dwordx2 s[36:37], s[44:47], 0xc8
  1800: s_buffer_load_dwordx4 s[4:7], s[40:43], null
  1808: s_buffer_load_dword s40, s[44:47], 0xe0
  1810: v_add_f32_e32 v28, -1.0, v27
  1814: v_sub_f32_e32 v20, v22, v27
  1818: v_add_f32_e32 v21, v27, v22
  181c: s_waitcnt vmcnt(0)
  1820: v_mul_legacy_f32_e32 v19, v29, v23
  1824: s_mov_b32 s41, 0
  1828: v_rcp_f32_e32 v22, v28
  182c: s_getpc_b64 s[38:39]
  1830: s_add_u32 s38, s38, 0x610
  1838: s_addc_u32 s39, s39, 0
  183c: s_nop 0
L_1840:
  1840: s_lshl_b32 s0, s41, 1
  1844: s_brev_b32 s2, 40
  1848: s_add_i32 s0, s0, 50
  184c: s_mov_b32 s3, 0
  1850: s_ashr_i32 s1, s0, 31
  1854: v_mov_b32_e32 v35, 0
  1858: s_lshl_b64 s[0:1], s[0:1], 2
  185c: s_add_u32 s0, s0, s38
  1860: s_addc_u32 s1, s1, s39
  1864: v_mov_b32_e32 v37, v35
  1868: s_load_dwordx2 s[0:1], s[0:1], null
  1870: v_mov_b32_e32 v38, v35
  1874: s_waitcnt lgkmcnt(0)
  1878: v_mul_legacy_f32_e32 v23, s0, v19
  187c: v_mul_legacy_f32_e32 v28, s1, v19
  1880: s_mov_b32 s1, 0xc00000
  1888: s_movk_i32 s0, 0x92
  188c: v_mul_legacy_f32_e32 v23, s37, v23
  1890: v_mul_legacy_f32_e32 v28, s37, v28
  1894: v_mul_legacy_f32_e32 v23, s40, v23
  1898: v_mul_legacy_f32_e32 v28, s5, v28
  189c: v_mul_legacy_f32_e32 v23, s4, v23
  18a0: v_mul_legacy_f32_e32 v28, s7, v28
  18a4: v_mul_legacy_f32_e32 v23, s6, v23
  18a8: v_rndne_f32_e32 v32, v28
  18ac: v_rndne_f32_e32 v23, v23
  18b0: v_fma_f32 v28, s5, v32, v3
  18b8: v_mul_legacy_f32_e32 v32, s5, v32
  18bc: v_fma_f32 v29, s4, v23, v2
  18c4: v_mul_legacy_f32_e32 v23, s4, v23
  18c8: v_mul_legacy_f32_e32 v32, s7, v32
  18cc: image_sample_lz v[28:31], [v29,v28], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  18d8: v_mul_legacy_f32_e32 v23, s6, v23
  18dc: v_mul_legacy_f32_e32 v32, v32, v32
  18e0: s_mov_b64 s[2:3], exec
  18e4: v_fmac_f32_e32 v32, v23, v23
  18e8: v_sqrt_f32_e32 v23, v32
  18ec: v_mul_legacy_f32_e32 v23, s36, v23
  18f0: s_waitcnt vmcnt(0)
  18f4: v_and_b32_e32 v32, 0x7fffffff, v31
  18fc: v_cmpx_ge_f32_e64 |v31|, v23
  1904: s_cbranch_execz 68                                   ; -> L_1a18
  1908: v_cmp_le_f32_e32 vcc, v32, v27
  190c: v_cndmask_b32_e64 v33, 0, 1, vcc
  1914: v_cmp_gt_f32_e32 vcc, -1.0, v31
  1918: v_cndmask_b32_e64 v23, 0, 1, vcc
  1920: s_andn2_b64 vcc, exec, s[32:33]
  1924: s_cbranch_vccnz 10                                   ; -> L_1950
  1928: v_cmp_lt_f32_e32 vcc, v31, v20
  192c: v_cmp_gt_f32_e64 s[0:1], v31, v21
  1934: v_cndmask_b32_e64 v23, 0, 1, vcc
  193c: s_or_b64 s[0:1], vcc, s[0:1]
  1940: v_cndmask_b32_e64 v33, 0, 1, s[0:1]
  1948: v_xor_b32_e32 v33, 1, v33
  194c: s_nop 0
L_1950:
  1950: s_mov_b64 s[0:1], exec
  1954: v_cmpx_eq_u32_e32 0, v33
  1958: v_mul_legacy_f32_e32 v32, v31, v31
  195c: v_mov_b32_e32 v35, 0
  1960: v_max_f32_e32 v32, 0x3f350481, v32                   ; 0x3f350481=0.7071f
  1968: v_rcp_f32_e32 v32, v32
  196c: v_mul_legacy_f32_e64 v32, 0x3f350481, v32 clamp      ; 0x3f350481=0.7071f
  1978: s_andn2_b64 exec, s[0:1], exec
  197c: s_cbranch_execz 18                                   ; -> L_19c8
  1980: v_mov_b32_e32 v35, 1.0
  1984: s_and_b64 vcc, exec, s[32:33]
  1988: s_cbranch_vccnz 5                                    ; -> L_19a0
  198c: s_nop 0
  1990: v_add_f32_e32 v32, -1.0, v32
  1994: v_mad_legacy_f32 v35, -v32, v22, 1.0 clamp
  199c: s_nop 0
L_19a0:
  19a0: v_mul_legacy_f32_e32 v32, v31, v31
  19a4: v_fmac_f32_e32 v17, v35, v31
  19a8: v_max_f32_e32 v32, 0x3f350481, v32                   ; 0x3f350481=0.7071f
  19b0: v_rcp_f32_e32 v32, v32
  19b4: v_mul_legacy_f32_e64 v32, 0x3f350481, v32 clamp      ; 0x3f350481=0.7071f
  19c0: v_fmac_f32_e32 v12, v32, v35
  19c4: s_nop 0
L_19c8:
  19c8: s_mov_b64 exec, s[0:1]
  19cc: v_sub_f32_e64 v37, 1.0, v35 clamp
  19d4: s_mov_b64 s[0:1], exec
  19d8: v_mul_legacy_f32_e32 v32, v32, v37
  19dc: v_mul_legacy_f32_e32 v31, v37, v31
  19e0: v_cmpx_eq_u32_e32 0, v23
  19e4: s_nop 0
  19e8: v_add_f32_e32 v11, v32, v11
  19ec: v_add_f32_e32 v16, v31, v16
  19f0: v_mov_b32_e32 v38, 0
  19f4: s_nop 0
  19f8: s_andn2_b64 exec, s[0:1], exec
  19fc: s_nop 0
  1a00: v_mov_b32_e32 v23, 0
  1a04: v_mov_b32_e32 v38, v37
  1a08: v_add_f32_e32 v6, v32, v6
  1a0c: v_add_f32_e32 v18, v31, v18
  1a10: v_mov_b32_e32 v37, v23
  1a14: s_nop 0
L_1a18:
  1a18: s_mov_b64 exec, s[2:3]
  1a1c: s_add_i32 s41, s41, 1
  1a20: s_brev_b32 s2, 40
  1a24: s_lshl_b32 s0, s41, 1
  1a28: s_mov_b32 s3, 0
  1a2c: s_add_i32 s0, s0, 50
  1a30: v_fmac_f32_e32 v7, v35, v30
  1a34: s_ashr_i32 s1, s0, 31
  1a38: v_fmac_f32_e32 v8, v35, v29
  1a3c: s_lshl_b64 s[0:1], s[0:1], 2
  1a40: v_fmac_f32_e32 v10, v35, v28
  1a44: s_add_u32 s0, s0, s38
  1a48: s_addc_u32 s1, s1, s39
  1a4c: v_fmac_f32_e32 v13, v38, v30
  1a50: s_load_dwordx2 s[0:1], s[0:1], null
  1a58: v_fmac_f32_e32 v14, v38, v29
  1a5c: v_fmac_f32_e32 v15, v38, v28
  1a60: v_add_f32_e32 v25, v37, v25
  1a64: v_fmac_f32_e32 v4, v37, v30
  1a68: v_fmac_f32_e32 v5, v37, v29
  1a6c: v_fmac_f32_e32 v9, v37, v28
  1a70: s_waitcnt lgkmcnt(0)
  1a74: v_mul_legacy_f32_e32 v23, s0, v19
  1a78: v_mul_legacy_f32_e32 v31, s1, v19
  1a7c: s_mov_b32 s1, 0xc00000
  1a84: s_movk_i32 s0, 0x92
  1a88: v_mul_legacy_f32_e32 v23, s37, v23
  1a8c: v_mul_legacy_f32_e32 v31, s37, v31
  1a90: v_mul_legacy_f32_e32 v23, s40, v23
  1a94: v_mul_legacy_f32_e32 v31, s5, v31
  1a98: v_mul_legacy_f32_e32 v23, s4, v23
  1a9c: v_mul_legacy_f32_e32 v31, s7, v31
  1aa0: v_mul_legacy_f32_e32 v23, s6, v23
  1aa4: v_rndne_f32_e32 v36, v31
  1aa8: v_rndne_f32_e32 v23, v23
  1aac: v_fma_f32 v31, s5, v36, v3
  1ab4: v_mul_legacy_f32_e32 v36, s5, v36
  1ab8: v_fma_f32 v32, s4, v23, v2
  1ac0: v_mul_legacy_f32_e32 v23, s4, v23
  1ac4: v_mul_legacy_f32_e32 v36, s7, v36
  1ac8: image_sample_lz v[31:34], [v32,v31], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  1ad4: v_mul_legacy_f32_e32 v23, s6, v23
  1ad8: v_mul_legacy_f32_e32 v36, v36, v36
  1adc: s_mov_b64 s[2:3], exec
  1ae0: v_fmac_f32_e32 v36, v23, v23
  1ae4: v_sqrt_f32_e32 v23, v36
  1ae8: v_mov_b32_e32 v36, 0
  1aec: v_mov_b32_e32 v39, v36
  1af0: v_mov_b32_e32 v40, v36
  1af4: v_mul_legacy_f32_e32 v41, s36, v23
  1af8: v_add_f32_e32 v23, v35, v24
  1afc: v_add_f32_e32 v24, v38, v26
  1b00: s_waitcnt vmcnt(0)
  1b04: v_and_b32_e32 v28, 0x7fffffff, v34
  1b0c: v_cmpx_ge_f32_e64 |v34|, v41
  1b14: s_cbranch_execz 68                                   ; -> L_1c28
  1b18: v_cmp_le_f32_e32 vcc, v28, v27
  1b1c: v_cndmask_b32_e64 v29, 0, 1, vcc
  1b24: v_cmp_gt_f32_e32 vcc, -1.0, v34
  1b28: v_cndmask_b32_e64 v26, 0, 1, vcc
  1b30: s_andn2_b64 vcc, exec, s[32:33]
  1b34: s_cbranch_vccnz 10                                   ; -> L_1b60
  1b38: v_cmp_lt_f32_e32 vcc, v34, v20
  1b3c: v_cmp_gt_f32_e64 s[0:1], v34, v21
  1b44: v_cndmask_b32_e64 v26, 0, 1, vcc
  1b4c: s_or_b64 s[0:1], vcc, s[0:1]
  1b50: v_cndmask_b32_e64 v29, 0, 1, s[0:1]
  1b58: v_xor_b32_e32 v29, 1, v29
  1b5c: s_nop 0
L_1b60:
  1b60: s_mov_b64 s[0:1], exec
  1b64: v_cmpx_eq_u32_e32 0, v29
  1b68: v_mul_legacy_f32_e32 v28, v34, v34
  1b6c: v_mov_b32_e32 v36, 0
  1b70: v_max_f32_e32 v28, 0x3f350481, v28                   ; 0x3f350481=0.7071f
  1b78: v_rcp_f32_e32 v28, v28
  1b7c: v_mul_legacy_f32_e64 v28, 0x3f350481, v28 clamp      ; 0x3f350481=0.7071f
  1b88: s_andn2_b64 exec, s[0:1], exec
  1b8c: s_cbranch_execz 18                                   ; -> L_1bd8
  1b90: v_mov_b32_e32 v36, 1.0
  1b94: s_and_b64 vcc, exec, s[32:33]
  1b98: s_cbranch_vccnz 5                                    ; -> L_1bb0
  1b9c: s_nop 0
  1ba0: v_add_f32_e32 v28, -1.0, v28
  1ba4: v_mad_legacy_f32 v36, -v28, v22, 1.0 clamp
  1bac: s_nop 0
L_1bb0:
  1bb0: v_mul_legacy_f32_e32 v28, v34, v34
  1bb4: v_fmac_f32_e32 v17, v36, v34
  1bb8: v_max_f32_e32 v28, 0x3f350481, v28                   ; 0x3f350481=0.7071f
  1bc0: v_rcp_f32_e32 v28, v28
  1bc4: v_mul_legacy_f32_e64 v28, 0x3f350481, v28 clamp      ; 0x3f350481=0.7071f
  1bd0: v_fmac_f32_e32 v12, v28, v36
  1bd4: s_nop 0
L_1bd8:
  1bd8: s_mov_b64 exec, s[0:1]
  1bdc: v_sub_f32_e64 v39, 1.0, v36 clamp
  1be4: s_mov_b64 s[0:1], exec
  1be8: v_mul_legacy_f32_e32 v28, v28, v39
  1bec: v_mul_legacy_f32_e32 v29, v39, v34
  1bf0: v_cmpx_eq_u32_e32 0, v26
  1bf4: s_nop 0
  1bf8: v_add_f32_e32 v11, v28, v11
  1bfc: v_add_f32_e32 v16, v29, v16
  1c00: v_mov_b32_e32 v40, 0
  1c04: s_nop 0
  1c08: s_andn2_b64 exec, s[0:1], exec
  1c0c: s_nop 0
  1c10: v_mov_b32_e32 v26, 0
  1c14: v_mov_b32_e32 v40, v39
  1c18: v_add_f32_e32 v6, v28, v6
  1c1c: v_add_f32_e32 v18, v29, v18
  1c20: v_mov_b32_e32 v39, v26
  1c24: s_nop 0
L_1c28:
  1c28: s_mov_b64 exec, s[2:3]
  1c2c: v_add_f32_e32 v26, v40, v24
  1c30: v_fmac_f32_e32 v9, v39, v31
  1c34: v_fmac_f32_e32 v5, v39, v32
  1c38: v_fmac_f32_e32 v4, v39, v33
  1c3c: v_add_f32_e32 v25, v39, v25
  1c40: v_fmac_f32_e32 v15, v40, v31
  1c44: v_fmac_f32_e32 v14, v40, v32
  1c48: v_fmac_f32_e32 v13, v40, v33
  1c4c: v_fmac_f32_e32 v10, v36, v31
  1c50: v_fmac_f32_e32 v8, v36, v32
  1c54: v_fmac_f32_e32 v7, v36, v33
  1c58: v_add_f32_e32 v24, v36, v23
  1c5c: s_add_i32 s41, s41, 1
  1c60: s_cmp_eq_u32 s41, 24
  1c64: s_cbranch_scc0 -266                                  ; -> L_1840
L_1c68:
  1c68: s_mov_b64 exec, s[52:53]
  1c6c: v_max_f32_e32 v2, 0x3727c5ac, v26                    ; 0x3727c5ac=1e-05f
  1c74: v_max_f32_e32 v3, 0x3727c5ac, v24                    ; 0x3727c5ac=1e-05f
  1c7c: v_add_f32_e32 v19, v26, v25
  1c80: s_mov_b64 s[0:1], exec
  1c84: v_rcp_f32_e32 v2, v2
  1c88: v_add_f32_e32 v22, v19, v24
  1c8c: v_rcp_f32_e32 v3, v3
  1c90: v_rcp_f32_e32 v23, v22
  1c94: v_mul_legacy_f32_e32 v20, v15, v2
  1c98: v_mul_legacy_f32_e32 v19, v14, v2
  1c9c: v_mul_legacy_f32_e32 v21, v13, v2
  1ca0: v_mul_legacy_f32_e32 v2, v18, v2
  1ca4: v_mul_legacy_f32_e32 v13, v10, v3
  1ca8: v_mul_legacy_f32_e32 v10, v17, v3
  1cac: v_mul_legacy_f32_e32 v14, v8, v3
  1cb0: v_mul_legacy_f32_e32 v15, v7, v3
  1cb4: v_and_b32_e32 v8, 0x7fffffff, v2
  1cbc: v_mul_legacy_f32_e32 v3, v26, v23
  1cc0: v_and_b32_e32 v7, 0x7fffffff, v10
  1cc8: v_cmpx_eq_f32_e32 0, v25
  1ccc: v_sub_f32_e32 v4, v20, v13
  1cd0: v_sub_f32_e32 v5, v19, v14
  1cd4: v_sub_f32_e32 v6, v21, v15
  1cd8: v_sub_f32_e32 v8, v8, v7
  1cdc: v_fmac_f32_e32 v13, v3, v4
  1ce0: v_fmac_f32_e32 v14, v3, v5
  1ce4: v_fmac_f32_e32 v15, v3, v6
  1ce8: v_fmac_f32_e32 v7, v8, v3
  1cec: s_andn2_b64 exec, s[0:1], exec
  1cf0: s_cbranch_execz 51                                   ; -> L_1dc0
  1cf4: s_mov_b32 s2, 0x41b80000                             ; 0x41b80000=23f
  1cfc: v_add_f32_e32 v23, v6, v11
  1d00: v_fma_f32 v18, v12, s2, 0x3300d959                   ; 0x3300d959=f16(-171.12,0.21875)
  1d0c: v_max_f32_e32 v11, 0x3727c5ac, v25                   ; 0x3727c5ac=1e-05f
  1d14: v_rcp_f32_e32 v17, v22
  1d18: v_fma_f32 v12, v12, s2, 0x322bcc77                   ; 0x322bcc77=f16(-17.859,0.19275)
  1d24: v_fmac_f32_e32 v18, 0x41b80000, v23                  ; 0x41b80000=23f
  1d2c: v_rcp_f32_e32 v11, v11
  1d30: v_rcp_f32_e32 v18, v18
  1d34: v_mul_legacy_f32_e32 v17, v24, v17
  1d38: v_fmac_f32_e64 v13, -v9, v11
  1d40: v_mul_legacy_f32_e32 v9, v9, v11
  1d44: v_mul_legacy_f32_e32 v6, v5, v11
  1d48: v_fmac_f32_e64 v15, -v4, v11
  1d50: v_mul_legacy_f32_e32 v22, v4, v11
  1d54: v_mul_legacy_f32_e32 v12, v12, v18
  1d58: v_mul_legacy_f32_e32 v18, v16, v11
  1d5c: v_fmac_f32_e64 v14, -v5, v11
  1d64: v_fmac_f32_e64 v10, -v16, v11
  1d6c: v_max_f32_e32 v12, v12, v17
  1d70: v_sub_f32_e64 v5, v7, |v18|
  1d78: v_fmac_f32_e32 v22, v12, v15
  1d7c: v_fmac_f32_e32 v6, v12, v14
  1d80: v_fmac_f32_e32 v9, v12, v13
  1d84: v_fma_f32 v7, v5, v12, |v18|
  1d8c: v_fmac_f32_e32 v18, v10, v12
  1d90: v_sub_f32_e32 v5, v21, v22
  1d94: v_sub_f32_e32 v13, v19, v6
  1d98: v_sub_f32_e32 v14, v20, v9
  1d9c: v_sub_f32_e32 v8, v8, v7
  1da0: v_mov_b32_e32 v10, v18
  1da4: v_fmac_f32_e32 v22, v5, v3
  1da8: v_fmac_f32_e32 v6, v13, v3
  1dac: v_fmac_f32_e32 v9, v14, v3
  1db0: v_fmac_f32_e32 v7, v8, v3
  1db4: v_mov_b32_e32 v15, v22
  1db8: v_mov_b32_e32 v14, v6
  1dbc: v_mov_b32_e32 v13, v9
L_1dc0:
  1dc0: s_mov_b64 exec, s[0:1]
  1dc4: v_sub_f32_e32 v5, v2, v10
  1dc8: v_max_f32_e64 v2, v7, v7 clamp
  1dd0: v_mov_b32_e32 v16, 1.0
  1dd4: v_fmac_f32_e32 v10, v5, v3
  1dd8: v_cmp_gt_f32_e32 vcc, 0, v10
  1ddc: v_cndmask_b32_e64 v3, 1.0, -1.0, vcc
  1de4: v_fma_f32 v2, v3, v2, 1.0
  1dec: v_mov_b32_e32 v3, v2
  1df0: v_mov_b32_e32 v4, v2
  1df4: v_mov_b32_e32 v5, v2
  1df8: image_store v[13:16], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1e00: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1e08: s_endpgm
  1e0c: s_endpgm

; === EMBEDDED CONSTANT POOL (436 bytes / 109 dwords) ===
;   +0000: 0x3f800000 0x40400000 0x3fc00000 0x3f800000  | f32:          1          3        1.5          1
;   +0010: 0x00000001 0x00000002 0x00000003 0x00000003  | f32: 1.4013e-45 2.8026e-45 4.2039e-45 4.2039e-45
;   +0020: 0x00000003 0x00000003 0x00000004 0x00000000  | f32: 4.2039e-45 4.2039e-45 5.60519e-45          0
;   +0030: 0x00000000 0xbe715bdd 0xbe715bdd 0x00000000  | f32:          0  -0.235702  -0.235702          0
;   +0040: 0xbeaaaa9f 0xbeaaaa9f 0x00000000 0x80000000  | f32:  -0.333333  -0.333333          0         -0
;   +0050: 0x3eaaaa9f 0x3e715bdd 0xbe715bdd 0xbe715bdd  | f32:   0.333333   0.235702  -0.235702  -0.235702
;   +0060: 0x3e715bdd 0x3eaaaa9f 0x00000000 0x3e715bdd  | f32:   0.235702   0.333333          0   0.235702
;   +0070: 0x3e715bdd 0x3ef15bff 0xbef15bdd 0xbe829f5a  | f32:   0.235702   0.471405  -0.471404  -0.255122
;   +0080: 0x3f1dacef 0xbef15bdd 0x3ef15bdd 0x3f1dacef  | f32:    0.61592  -0.471404   0.471404    0.61592
;   +0090: 0x3e829f5a 0xbef15bff 0xbef15bdd 0xbe829f5a  | f32:   0.255122  -0.471405  -0.471404  -0.255122
;   +00a0: 0xbf1dacef 0x00000000 0xbf2aaab0 0x3e829f5a  | f32:   -0.61592          0  -0.666667   0.255122
;   +00b0: 0xbf1dacef 0xbf1dacef 0x3e829f5a 0x3f2aaab0  | f32:   -0.61592   -0.61592   0.255122   0.666667
;   +00c0: 0x00000000 0xbf2aaab0 0x00000000 0xbf1dacef  | f32:          0  -0.666667          0   -0.61592
;   +00d0: 0xbe829f5a 0x3f1dacef 0xbe829f5a 0x80000000  | f32:  -0.255122    0.61592  -0.255122         -0
;   +00e0: 0x3f2aaab0 0x3e829f5a 0x3f1dacef 0x3ef15bdd  | f32:   0.666667   0.255122    0.61592   0.471404
;   +00f0: 0x3ef15bff 0xbf7746ed 0xbe8483ed 0x3f7746ed  | f32:   0.471405  -0.965926  -0.258819   0.965926
;   +0100: 0xbe8483ed 0xbf3504f7 0x3f3504f7 0xbe8483ed  | f32:  -0.258819  -0.707107   0.707107  -0.258819
;   +0110: 0x3f7746ed 0x3f3504f7 0xbf3504f7 0xbf5db3d0  | f32:   0.965926   0.707107  -0.707107  -0.866025
;   +0120: 0xbf000000 0x3f000000 0xbf5db3d0 0x3e8483ed  | f32:       -0.5        0.5  -0.866025   0.258819
;   +0130: 0xbf7746ed 0x00000000 0xbf800000 0x3f7746ed  | f32:  -0.965926          0         -1   0.965926
;   +0140: 0x3e8483ed 0xbf5db3d0 0x3f000000 0xbe8483ed  | f32:   0.258819  -0.866025        0.5  -0.258819
;   +0150: 0xbf7746ed 0xbf000000 0xbf5db3d0 0xbf800000  | f32:  -0.965926       -0.5  -0.866025         -1
;   +0160: 0x00000000 0x3f5db3d0 0xbf000000 0x3f800000  | f32:          0   0.866025       -0.5          1
;   +0170: 0x00000000 0x3f5db3d0 0x3f000000 0xbf3504f7  | f32:          0   0.866025        0.5  -0.707107
;   +0180: 0xbf3504f7 0xbf000000 0x3f5db3d0 0xbf7746ed  | f32:  -0.707107       -0.5   0.866025  -0.965926
;   +0190: 0x3e8483ed 0x80000000 0x3f800000 0x3e8483ed  | f32:   0.258819         -0          1   0.258819
;   +01a0: 0x3f7746ed 0x3f000000 0x3f5db3d0 0x3f3504f7  | f32:   0.965926        0.5   0.866025   0.707107
;   +01b0: 0x3f3504f7                                   | f32:   0.707107
