; ============================================================================
; SHADER: trailmapCompute:CS_TrailMapBlitBlurCombineFade_indirect_fc1ccaca_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xb84 (2588B, header) | INSNS: 458 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (12 entries):
;   sampler root=immediate_sampler slot= 4 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 14 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 76 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 75 stride=64 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 80 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 71 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg= 11 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=  6 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 15 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x038 ( 56) reg= 14 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg= 13 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=80 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=11 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=15 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=14 tbl_off=0x038
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_mov_b32_e32 v19, 0
  0010: s_load_dwordx4 s[8:11], s[4:5], 0x120
  0018: s_load_dwordx4 s[16:19], s[4:5], null
  0020: s_load_dwordx8 s[32:39], s[4:5], 0x80
  0028: v_mov_b32_e32 v13, 0x3d70f0f1                        ; 0x3d70f0f1=0.05882353f
  0030: v_mov_b32_e32 v12, 0x3f008081                        ; 0x3f008081=0.5019608f
  0038: s_waitcnt lgkmcnt(0)
  003c: s_buffer_load_dwordx4 s[48:51], s[8:11], null
  0044: s_buffer_load_dword s0, s[8:11], 40
  004c: s_load_dwordx8 s[8:15], s[4:5], 64
  0054: s_waitcnt lgkmcnt(0)
  0058: s_mul_i32 s1, s0, s0
  005c: v_cvt_f32_u32_e32 v3, s0
  0060: v_cvt_f32_u32_e32 v2, s1
  0064: s_sub_i32 s6, 0, s1
  0068: v_rcp_iflag_f32_e32 v3, v3
  006c: v_rcp_iflag_f32_e32 v2, v2
  0070: v_mul_legacy_f32_e32 v3, 0x4f7ffffe, v3
  0078: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  0080: v_cvt_u32_f32_e32 v3, v3
  0084: v_cvt_u32_f32_e32 v2, v2
  0088: v_readfirstlane_b32 s3, v2
  008c: s_mul_i32 s6, s6, s3
  0090: s_mul_hi_u32 s6, s3, s6
  0094: s_add_i32 s3, s3, s6
  0098: s_mul_hi_u32 s3, s2, s3
  009c: s_mul_i32 s6, s3, s1
  00a0: s_sub_i32 s2, s2, s6
  00a4: s_add_i32 s6, s3, 1
  00a8: s_cmp_le_u32 s1, s2
  00ac: s_cselect_b32 s3, s6, s3
  00b0: s_sub_i32 s6, s2, s1
  00b4: s_cmp_le_u32 s1, s2
  00b8: s_cselect_b32 s2, s6, s2
  00bc: s_add_i32 s6, s3, 1
  00c0: s_cmp_le_u32 s1, s2
  00c4: s_cselect_b32 s3, s6, s3
  00c8: s_sub_i32 s6, s2, s1
  00cc: v_mov_b32_e32 v2, s3
  00d0: v_readfirstlane_b32 s3, v3
  00d4: s_cmp_le_u32 s1, s2
  00d8: s_cselect_b32 s1, s6, s2
  00dc: buffer_load_format_x v2, v2, s[16:19], 0 idxen
  00e4: s_sub_i32 s2, 0, s0
  00e8: s_mul_i32 s2, s2, s3
  00ec: s_mul_hi_u32 s2, s3, s2
  00f0: s_add_i32 s3, s3, s2
  00f4: s_mul_hi_u32 s3, s1, s3
  00f8: s_mul_i32 s6, s3, s0
  00fc: s_sub_i32 s6, s1, s6
  0100: s_sub_i32 s7, s6, s0
  0104: s_waitcnt vmcnt(0)
  0108: v_readfirstlane_b32 s2, v2
  010c: s_and_b32 s1, s2, 0xffff
  0114: s_lshr_b32 s2, s2, 16
  0118: s_cmp_le_u32 s0, s6
  011c: s_cselect_b32 s7, s7, s6
  0120: s_sub_i32 s16, s7, s0
  0124: s_cmp_le_u32 s0, s7
  0128: s_cselect_b32 s16, s16, s7
  012c: s_add_i32 s17, s3, 1
  0130: s_cmp_le_u32 s0, s6
  0134: s_cselect_b32 s3, s17, s3
  0138: s_add_i32 s6, s3, 1
  013c: s_cmp_le_u32 s0, s7
  0140: s_cselect_b32 s3, s6, s3
  0144: s_lshl_b32 s0, s16, 3
  0148: s_lshl_b32 s3, s3, 3
  014c: s_add_i32 s0, s0, s2
  0150: s_add_i32 s3, s3, s1
  0154: v_add_nc_u32_e32 v0, s0, v0
  0158: v_add_nc_u32_e32 v1, s3, v1
  015c: s_brev_b32 s2, 40
  0160: s_mov_b32 s1, 0xc00000
  0168: s_mov_b32 s0, 0
  016c: v_cvt_f32_u32_e32 v2, v0
  0170: v_cvt_f32_u32_e32 v3, v1
  0174: s_mov_b32 s3, 0
  0178: s_load_dwordx8 s[24:31], s[4:5], 0x100
  0180: v_mul_legacy_f32_e32 v5, 0x3e800000, v2              ; 0x3e800000=0.25f
  0188: v_mul_legacy_f32_e32 v6, 0x3e800000, v3              ; 0x3e800000=0.25f
  0190: v_floor_f32_e32 v4, v5
  0194: v_floor_f32_e32 v7, v6
  0198: v_fma_f32 v4, v4, 4.0, 0.5
  01a0: v_fma_f32 v7, v7, 4.0, 0.5
  01a8: v_mul_legacy_f32_e32 v8, s48, v4
  01ac: v_mul_legacy_f32_e32 v9, s48, v7
  01b0: image_gather4_lz v[14:17], v[8:9], s[8:15], s[0:3] dmask:0x2 dim:SQ_RSRC_IMG_2D
  01b8: s_load_dwordx8 s[16:23], s[4:5], 0xe0
  01c0: v_nop
  01c4: s_load_dwordx8 s[8:15], s[4:5], 0xc0
  01cc: s_mov_b64 s[2:3], exec
  01d0: s_waitcnt vmcnt(0)
  01d4: v_add_f32_e64 v4, |v17|, -1.0
  01dc: v_and_b32_e32 v17, 0x7fffffff, v17
  01e4: v_floor_f32_e32 v4, v4
  01e8: v_med3_f32 v18, v4, 0, 0x41700000                    ; 0x41700000=15f
  01f4: v_cvt_i32_f32_e32 v4, v18
  01f8: v_cmpx_ne_u32_e32 15, v4
  01fc: s_cbranch_execz 0x165                                ; -> L_0794
  0200: v_add_f32_e32 v7, 0.5, v2
  0204: v_fract_f32_e32 v8, v5
  0208: v_fract_f32_e32 v9, v6
  020c: v_add_f32_e64 v10, |v14|, -1.0
  0214: v_add_f32_e64 v11, |v15|, -1.0
  021c: v_mul_legacy_f32_e32 v19, s48, v7
  0220: v_add_f32_e32 v7, 0.5, v3
  0224: v_sub_f32_e32 v6, 1.0, v8
  0228: v_floor_f32_e32 v10, v10
  022c: v_floor_f32_e32 v11, v11
  0230: s_load_dwordx4 s[52:55], s[4:5], 32
  0238: v_mul_legacy_f32_e32 v20, s48, v7
  023c: v_sub_f32_e32 v7, 1.0, v9
  0240: v_med3_f32 v13, v10, 0, 0x41700000                   ; 0x41700000=15f
  024c: v_med3_f32 v21, v11, 0, 0x41700000                   ; 0x41700000=15f
  0258: v_sub_f32_e64 v18, 0x41700000, v18 clamp             ; 0x41700000=15f
  0264: v_fract_f32_e64 v23, |v16|
  026c: v_mul_legacy_f32_e32 v5, v7, v6
  0270: v_mul_legacy_f32_e32 v7, v7, v8
  0274: v_mul_legacy_f32_e32 v6, v6, v9
  0278: v_mul_legacy_f32_e32 v8, v9, v8
  027c: v_add_f32_e64 v9, |v16|, -1.0
  0284: v_cvt_i32_f32_e32 v10, v13
  0288: v_sub_f32_e64 v13, 0x41700000, v13 clamp             ; 0x41700000=15f
  0294: v_cvt_i32_f32_e32 v11, v21
  0298: v_sub_f32_e64 v21, 0x41700000, v21 clamp             ; 0x41700000=15f
  02a4: v_floor_f32_e32 v9, v9
  02a8: v_fract_f32_e64 v14, |v14|
  02b0: v_mul_legacy_f32_e32 v13, 0x3f814afd, v13            ; 0x3f814afd=1.010101f
  02b8: v_fract_f32_e32 v17, v17
  02bc: v_mul_legacy_f32_e32 v18, 0x3f814afd, v18            ; 0x3f814afd=1.010101f
  02c4: v_med3_f32 v12, v9, 0, 0x41700000                    ; 0x41700000=15f
  02d0: v_fract_f32_e64 v15, |v15|
  02d8: v_mul_legacy_f32_e32 v13, v13, v14
  02dc: v_mul_legacy_f32_e32 v14, 0x3f814afd, v21            ; 0x3f814afd=1.010101f
  02e4: v_mul_legacy_f32_e32 v18, v18, v17
  02e8: v_cvt_i32_f32_e32 v9, v12
  02ec: v_sub_f32_e64 v12, 0x41700000, v12 clamp             ; 0x41700000=15f
  02f8: s_load_dwordx8 s[40:47], s[4:5], 96
  0300: v_mul_legacy_f32_e32 v14, v14, v15
  0304: s_mov_b32 s56, 0
  0308: s_mov_b32 s57, 0xc00000
  0310: v_mul_legacy_f32_e32 v12, 0x3f814afd, v12            ; 0x3f814afd=1.010101f
  0318: s_mov_b32 s58, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0320: s_mov_b32 s59, 0
  0324: v_mul_legacy_f32_e32 v12, v12, v23
  0328: s_waitcnt lgkmcnt(0)
  032c: buffer_load_dword v23, v4, s[52:55], 0 idxen offset:4
  0334: v_mul_legacy_f32_e32 v15, v12, v7
  0338: buffer_load_dword v12, v9, s[52:55], 0 idxen offset:4
  0340: v_fmac_f32_e32 v15, v18, v5
  0344: v_fmac_f32_e32 v15, v14, v8
  0348: v_fmac_f32_e32 v15, v13, v6
  034c: buffer_load_dword v13, v11, s[52:55], 0 idxen offset:4
  0354: s_waitcnt vmcnt(1)
  0358: v_mul_legacy_f32_e32 v12, v12, v7
  035c: v_fmac_f32_e32 v12, v23, v5
  0360: s_waitcnt vmcnt(0)
  0364: v_fmac_f32_e32 v12, v13, v8
  0368: buffer_load_dword v13, v10, s[52:55], 0 idxen offset:4
  0370: s_waitcnt vmcnt(0)
  0374: v_fmac_f32_e32 v12, v13, v6
  0378: v_mul_legacy_f32_e32 v12, 0x3fc00000, v12            ; 0x3fc00000=1.5f
  0380: v_max_f32_e32 v12, 0x3dcccccd, v12                   ; 0x3dcccccd=0.1f
  0388: v_mul_legacy_f32_e32 v12, v12, v12
  038c: v_rcp_f32_e32 v12, v12
  0390: v_mul_legacy_f32_e32 v13, 0xc038aa3b, v12            ; 0xc038aa3b=-2.88539f
  0398: v_mul_legacy_f32_e32 v12, 0xbf38aa3b, v12            ; 0xbf38aa3b=-0.7213475f
  03a0: v_exp_f32_e32 v14, v13
  03a4: v_exp_f32_e32 v12, v12
  03a8: v_add_f32_e32 v16, v12, v14
  03ac: v_add_f32_e32 v17, 1.0, v12
  03b0: v_rcp_f32_e32 v13, v16
  03b4: v_mul_legacy_f32_e32 v24, v16, v16
  03b8: v_mul_legacy_f32_e32 v28, v16, v17
  03bc: v_rcp_f32_e32 v18, v17
  03c0: v_fma_f32 v27, v16, v16, v28
  03c8: v_fma_f32 v22, v12, v13, -2.0
  03d0: v_fmac_f32_e32 v27, v16, v14
  03d4: v_fma_f32 v21, s48, v22, v19
  03dc: v_fma_f32 v22, s48, v22, v20
  03e4: v_mul_legacy_f32_e32 v18, v12, v18
  03e8: v_fmac_f32_e32 v27, v16, v17
  03ec: image_sample_lz v[12:13], v[21:22], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  03f4: v_fma_f32 v26, s48, v18, v19
  03fc: v_fmac_f32_e64 v19, s48, 2.0
  0404: v_fma_f32 v18, s48, v18, v20
  040c: v_fmac_f32_e64 v20, s48, 2.0
  0414: v_fmac_f32_e32 v27, v17, v17
  0418: v_fmac_f32_e32 v27, v17, v14
  041c: v_fmac_f32_e32 v27, v16, v14
  0420: v_fmac_f32_e32 v27, v17, v14
  0424: v_fmac_f32_e32 v27, v14, v14
  0428: s_waitcnt vmcnt(0)
  042c: v_mul_legacy_f32_e32 v12, 0.5, v12
  0430: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  0438: v_cmp_lg_f32_e32 vcc, 0, v12
  043c: v_cmp_lg_f32_e64 s[0:1], 0, v13
  0444: v_mul_legacy_f32_e32 v25, v24, v12
  0448: s_or_b64 s[0:1], vcc, s[0:1]
  044c: v_cndmask_b32_e64 v23, 0, 1.0, s[0:1]
  0454: v_mul_legacy_f32_e32 v23, v23, v24
  0458: v_mul_legacy_f32_e32 v24, v24, v13
  045c: image_sample_lz v[12:13], [v26,v22], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0468: s_waitcnt vmcnt(0)
  046c: v_mul_legacy_f32_e32 v12, 0.5, v12
  0470: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  0478: v_cmp_lg_f32_e32 vcc, 0, v12
  047c: v_cmp_lg_f32_e64 s[0:1], 0, v13
  0484: v_fmac_f32_e32 v25, v28, v12
  0488: v_fmac_f32_e32 v24, v28, v13
  048c: image_sample_lz v[12:13], [v19,v22], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0498: s_or_b64 s[0:1], vcc, s[0:1]
  049c: v_cndmask_b32_e64 v22, 0, 1.0, s[0:1]
  04a4: v_fmac_f32_e32 v23, v22, v28
  04a8: v_mul_legacy_f32_e32 v16, v16, v14
  04ac: s_waitcnt vmcnt(0)
  04b0: v_mul_legacy_f32_e32 v12, 0.5, v12
  04b4: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  04bc: v_cmp_lg_f32_e32 vcc, 0, v12
  04c0: v_cmp_lg_f32_e64 s[0:1], 0, v13
  04c8: v_fmac_f32_e32 v25, v16, v12
  04cc: v_fmac_f32_e32 v24, v16, v13
  04d0: image_sample_lz v[12:13], [v21,v18], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  04dc: s_or_b64 s[0:1], vcc, s[0:1]
  04e0: v_cndmask_b32_e64 v22, 0, 1.0, s[0:1]
  04e8: v_fmac_f32_e32 v23, v22, v16
  04ec: s_waitcnt vmcnt(0)
  04f0: v_mul_legacy_f32_e32 v12, 0.5, v12
  04f4: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  04fc: v_cmp_lg_f32_e32 vcc, 0, v12
  0500: v_cmp_lg_f32_e64 s[0:1], 0, v13
  0508: v_fmac_f32_e32 v25, v28, v12
  050c: v_fmac_f32_e32 v24, v28, v13
  0510: image_sample_lz v[12:13], [v26,v18], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  051c: s_or_b64 s[0:1], vcc, s[0:1]
  0520: v_cndmask_b32_e64 v22, 0, 1.0, s[0:1]
  0528: v_fmac_f32_e32 v23, v22, v28
  052c: v_mul_legacy_f32_e32 v28, v17, v17
  0530: s_waitcnt vmcnt(0)
  0534: v_mul_legacy_f32_e32 v12, 0.5, v12
  0538: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  0540: v_cmp_lg_f32_e32 vcc, 0, v12
  0544: v_cmp_lg_f32_e64 s[0:1], 0, v13
  054c: v_fmac_f32_e32 v25, v28, v12
  0550: v_fmac_f32_e32 v24, v28, v13
  0554: image_sample_lz v[12:13], [v19,v18], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0560: s_or_b64 s[0:1], vcc, s[0:1]
  0564: v_cndmask_b32_e64 v22, 0, 1.0, s[0:1]
  056c: v_fmac_f32_e32 v23, v22, v28
  0570: v_mul_legacy_f32_e32 v22, v17, v14
  0574: s_waitcnt vmcnt(0)
  0578: v_mul_legacy_f32_e32 v12, 0.5, v12
  057c: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  0584: v_cmp_lg_f32_e32 vcc, 0, v12
  0588: v_cmp_lg_f32_e64 s[0:1], 0, v13
  0590: v_fmac_f32_e32 v25, v22, v12
  0594: v_fmac_f32_e32 v24, v22, v13
  0598: image_sample_lz v[12:13], [v21,v20], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  05a4: s_or_b64 s[0:1], vcc, s[0:1]
  05a8: v_cndmask_b32_e64 v18, 0, 1.0, s[0:1]
  05b0: v_fmac_f32_e32 v23, v18, v22
  05b4: s_waitcnt vmcnt(0)
  05b8: v_mul_legacy_f32_e32 v12, 0.5, v12
  05bc: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  05c4: v_cmp_lg_f32_e32 vcc, 0, v12
  05c8: v_cmp_lg_f32_e64 s[0:1], 0, v13
  05d0: v_fmac_f32_e32 v25, v16, v12
  05d4: v_fmac_f32_e32 v24, v16, v13
  05d8: image_sample_lz v[12:13], [v26,v20], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  05e4: s_or_b64 s[0:1], vcc, s[0:1]
  05e8: v_cndmask_b32_e64 v18, 0, 1.0, s[0:1]
  05f0: v_fmac_f32_e32 v23, v18, v16
  05f4: v_rcp_f32_e32 v18, v27
  05f8: s_waitcnt vmcnt(0)
  05fc: v_mul_legacy_f32_e32 v12, 0.5, v12
  0600: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  0608: v_cmp_lg_f32_e32 vcc, 0, v12
  060c: v_cmp_lg_f32_e64 s[0:1], 0, v13
  0614: v_fmac_f32_e32 v25, v22, v12
  0618: v_fmac_f32_e32 v24, v22, v13
  061c: image_sample_lz v[12:13], v[19:20], s[40:47], s[56:59] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0624: buffer_load_dword v19, v4, s[52:55], 0 idxen offset:52
  062c: s_or_b64 s[0:1], vcc, s[0:1]
  0630: v_cndmask_b32_e64 v16, 0, 1.0, s[0:1]
  0638: v_fmac_f32_e32 v23, v16, v22
  063c: v_mul_legacy_f32_e32 v22, v14, v14
  0640: s_waitcnt vmcnt(1)
  0644: v_mul_legacy_f32_e32 v12, 0.5, v12
  0648: v_mul_legacy_f32_e32 v13, 0x3e800000, v13            ; 0x3e800000=0.25f
  0650: v_cmp_lg_f32_e32 vcc, 0, v12
  0654: v_fmac_f32_e32 v25, v22, v12
  0658: buffer_load_dword v12, v9, s[52:55], 0 idxen offset:52
  0660: v_cmp_lg_f32_e64 s[0:1], 0, v13
  0668: v_fmac_f32_e32 v24, v22, v13
  066c: buffer_load_dword v13, v11, s[52:55], 0 idxen offset:52
  0674: s_or_b64 s[0:1], vcc, s[0:1]
  0678: v_cndmask_b32_e64 v16, 0, 1.0, s[0:1]
  0680: v_fmac_f32_e32 v23, v16, v22
  0684: buffer_load_dword v16, v4, s[52:55], 0 idxen offset:16
  068c: v_mul_legacy_f32_e32 v14, v23, v18
  0690: v_cmp_gt_f32_e64 s[6:7], 0x38d1b717, |v14|           ; 0x38d1b717=0.0001f
  069c: s_waitcnt vmcnt(2)
  06a0: v_mul_legacy_f32_e32 v12, v12, v7
  06a4: v_fmac_f32_e32 v12, v19, v5
  06a8: v_mov_b32_e32 v19, 0
  06ac: s_waitcnt vmcnt(1)
  06b0: v_fmac_f32_e32 v12, v13, v8
  06b4: buffer_load_dword v13, v10, s[52:55], 0 idxen offset:52
  06bc: s_waitcnt vmcnt(1)
  06c0: v_cmp_eq_u32_e32 vcc, 0, v16
  06c4: s_waitcnt vmcnt(0)
  06c8: v_fmac_f32_e32 v12, v13, v6
  06cc: v_mul_legacy_f32_e32 v13, v25, v18
  06d0: v_sqrt_f32_e32 v16, v13
  06d4: v_cndmask_b32_e32 v13, v16, v13, vcc
  06d8: v_min_f32_e32 v13, v15, v13
  06dc: v_fmac_f32_e64 v13, -v24, v18
  06e4: v_mul_legacy_f32_e32 v12, v13, v12
  06e8: v_mov_b32_e32 v13, 0x3d70f0f1                        ; 0x3d70f0f1=0.05882353f
  06f0: v_med3_f32 v15, v12, -1.0, v15
  06f8: v_mov_b32_e32 v12, 0x3f008081                        ; 0x3f008081=0.5019608f
  0700: v_cmp_gt_f32_e64 s[0:1], 0x38d1b717, |v15|           ; 0x38d1b717=0.0001f
  070c: s_and_b64 s[0:1], s[0:1], s[6:7]
  0710: s_xor_b64 s[0:1], s[0:1], -1
  0714: s_and_saveexec_b64 s[0:1], s[0:1]
  0718: s_cbranch_execz 30                                   ; -> L_0794
  071c: buffer_load_dword v16, v4, s[52:55], 0 idxen
  0724: buffer_load_dword v9, v9, s[52:55], 0 idxen
  072c: buffer_load_dword v19, v10, s[52:55], 0 idxen
  0734: buffer_load_dword v11, v11, s[52:55], 0 idxen
  073c: v_mul_legacy_f32_e32 v13, 0x41700000, v14            ; 0x41700000=15f
  0744: s_mov_b32 s6, 0xbf008081                             ; 0xbf008081=-0.5019608f
  074c: v_fma_f32 v12, v15, s6, 0x3f008081                   ; 0x3f008081=0.5019608f
  0758: v_cvt_u32_f32_e32 v13, v13
  075c: v_lshl_add_u32 v4, v13, 4, v4
  0764: v_cvt_f32_u32_e32 v4, v4
  0768: v_mul_legacy_f32_e32 v13, 0x3b808081, v4             ; 0x3b808081=0.003921569f
  0770: s_waitcnt vmcnt(2)
  0774: v_mul_legacy_f32_e32 v14, v9, v7
  0778: v_fmac_f32_e32 v14, v16, v5
  077c: s_waitcnt vmcnt(0)
  0780: v_fmac_f32_e32 v14, v11, v8
  0784: v_fmac_f32_e32 v14, v19, v6
  0788: v_cmp_lg_f32_e32 vcc, 0, v14
  078c: v_cndmask_b32_e64 v19, 0, -1, vcc
L_0794:
  0794: s_mov_b64 exec, s[2:3]
  0798: s_mov_b64 s[44:45], exec
  079c: v_cmpx_eq_u32_e32 -1, v19
  07a0: s_cbranch_execz 41                                   ; -> L_0848
  07a4: v_fma_f32 v4, s51, -4.0, 0x42800000                  ; 0x42800000=64f
  07b0: s_load_dwordx8 s[0:7], s[4:5], 0xa0
  07b8: v_fma_f32 v17, s51, 4.0, 0x42800000                  ; 0x42800000=64f
  07c4: s_mov_b32 s40, 1.0
  07c8: s_mov_b32 s41, 1.0
  07cc: v_fma_f32 v5, s51, v2, v4
  07d4: v_fmac_f32_e32 v4, s51, v3
  07d8: v_fma_f32 v3, s51, v3, v17
  07e0: v_fmac_f32_e32 v17, s51, v2
  07e4: s_mov_b32 s42, 1.0
  07e8: v_cvt_u32_f32_e32 v5, v5
  07ec: v_cvt_u32_f32_e32 v4, v4
  07f0: v_cvt_u32_f32_e32 v3, v3
  07f4: v_cvt_u32_f32_e32 v2, v17
  07f8: s_mov_b32 s43, 1.0
  07fc: v_and_b32_e32 v8, 63, v5
  0800: v_and_b32_e32 v9, 63, v4
  0804: v_mov_b32_e32 v4, s40
  0808: v_mov_b32_e32 v5, s41
  080c: v_mov_b32_e32 v6, s42
  0810: v_mov_b32_e32 v7, s43
  0814: v_and_b32_e32 v3, 63, v3
  0818: v_and_b32_e32 v2, 63, v2
  081c: s_waitcnt lgkmcnt(0)
  0820: image_store v[4:7], v[8:9], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0828: image_store v[4:7], [v8,v3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0834: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  083c: image_store v[4:7], [v2,v9], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0848:
  0848: s_mov_b64 exec, s[44:45]
  084c: v_mul_legacy_f32_e32 v2, 0x437f0000, v13             ; 0x437f0000=255f
  0854: ds_swizzle_b32 v3, v12 offset:swizzle(SWAP,1)
  085c: ds_swizzle_b32 v5, v12 offset:swizzle(SWAP,8)
  0864: ds_swizzle_b32 v7, v12 offset:swizzle(BITMASK_PERM,"pippi")
  086c: v_lshrrev_b32_e32 v20, 3, v0
  0870: v_cvt_u32_f32_e32 v2, v2
  0874: v_lshrrev_b32_e32 v22, 2, v1
  0878: v_lshrrev_b32_e32 v21, 2, v0
  087c: v_lshrrev_b32_e32 v23, 1, v1
  0880: v_lshrrev_b32_e32 v24, 1, v0
  0884: v_and_b32_e32 v2, 0xf0, v2
  088c: v_mov_b32_e32 v14, v12
  0890: v_cvt_f32_ubyte0_e32 v11, v2
  0894: v_mul_legacy_f32_e32 v4, 0x3b808081, v11             ; 0x3b808081=0.003921569f
  089c: s_waitcnt lgkmcnt(0)
  08a0: v_add_f32_e32 v3, v3, v12
  08a4: ds_swizzle_b32 v6, v4 offset:swizzle(SWAP,1)
  08ac: ds_swizzle_b32 v8, v4 offset:swizzle(SWAP,8)
  08b4: ds_swizzle_b32 v4, v4 offset:swizzle(BITMASK_PERM,"pippi")
  08bc: v_add_f32_e32 v2, v3, v5
  08c0: v_add_f32_e32 v5, v2, v7
  08c4: v_mul_legacy_f32_e32 v2, 0x3e800000, v5              ; 0x3e800000=0.25f
  08cc: ds_swizzle_b32 v7, v2 offset:swizzle(SWAP,16)
  08d4: ds_swizzle_b32 v9, v2 offset:swizzle(BITMASK_PERM,"ippip")
  08dc: s_waitcnt lgkmcnt(4)
  08e0: v_fmac_f32_e32 v6, 0x3b808081, v11                   ; 0x3b808081=0.003921569f
  08e8: s_waitcnt lgkmcnt(3)
  08ec: v_add_f32_e32 v3, v6, v8
  08f0: ds_swizzle_b32 v6, v2 offset:swizzle(SWAP,2)
  08f8: s_waitcnt lgkmcnt(3)
  08fc: v_add_f32_e32 v15, v3, v4
  0900: v_mul_legacy_f32_e32 v3, 0x3e800000, v15             ; 0x3e800000=0.25f
  0908: ds_swizzle_b32 v8, v3 offset:swizzle(SWAP,2)
  0910: ds_swizzle_b32 v10, v3 offset:swizzle(SWAP,16)
  0918: ds_swizzle_b32 v11, v3 offset:swizzle(BITMASK_PERM,"ippip")
  0920: s_waitcnt lgkmcnt(3)
  0924: v_fmac_f32_e32 v6, 0x3e800000, v5                    ; 0x3e800000=0.25f
  092c: v_add_f32_e32 v7, v6, v7
  0930: v_add_f32_e32 v4, v7, v9
  0934: s_waitcnt lgkmcnt(2)
  0938: v_fmac_f32_e32 v8, 0x3e800000, v15                   ; 0x3e800000=0.25f
  0940: v_mul_legacy_f32_e32 v6, 0x3e800000, v4              ; 0x3e800000=0.25f
  0948: v_mov_b32_e32 v15, v12
  094c: s_waitcnt lgkmcnt(1)
  0950: v_add_f32_e32 v5, v8, v10
  0954: v_readlane_b32 s0, v6, 4
  095c: v_readlane_b32 s1, v6, 0
  0964: v_mov_b32_e32 v8, v6
  0968: v_mov_b32_e32 v9, v6
  096c: s_waitcnt lgkmcnt(0)
  0970: v_add_f32_e32 v4, v5, v11
  0974: v_lshrrev_b32_e32 v11, 3, v1
  0978: v_mul_legacy_f32_e32 v7, 0x3e800000, v4              ; 0x3e800000=0.25f
  0980: v_add_f32_e64 v4, s0, s1
  0988: v_readlane_b32 s0, v6, 32
  0990: v_readlane_b32 s1, v6, 36
  0998: v_readlane_b32 s2, v7, 4
  09a0: v_readlane_b32 s3, v7, 0
  09a8: v_add_f32_e32 v4, s0, v4
  09ac: v_readlane_b32 s0, v7, 32
  09b4: v_add_f32_e64 v5, s2, s3
  09bc: v_add_f32_e32 v4, s1, v4
  09c0: v_readlane_b32 s1, v7, 36
  09c8: v_add_f32_e32 v5, s0, v5
  09cc: v_mul_legacy_f32_e32 v16, 0x3e800000, v4             ; 0x3e800000=0.25f
  09d4: v_mov_b32_e32 v4, v2
  09d8: v_add_f32_e32 v10, s1, v5
  09dc: v_mov_b32_e32 v5, v2
  09e0: v_mov_b32_e32 v18, v16
  09e4: v_mov_b32_e32 v19, v16
  09e8: image_store v[12:15], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  09f0: v_mul_legacy_f32_e32 v17, 0x3e800000, v10            ; 0x3e800000=0.25f
  09f8: image_store v[2:5], [v24,v23], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a04: image_store v[6:9], v[21:22], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a0c: image_store v[16:19], [v20,v11], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a18: s_endpgm
