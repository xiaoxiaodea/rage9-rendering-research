; ============================================================================
; SHADER: sr_denoising:CS_TemporalResolve1_Water_68979fba_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1910 (6056B, header) | INSNS: 1065 | BAD: 0 | CONST_POOL: 32B
; ----------------------------------------------------------------------------
; USED RESOURCES (20 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg= 91 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2b0 (688) reg= 65 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x408 (1032) reg= 17 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=409 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=388 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=392 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=395 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=330 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=393 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=411 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=399 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg=387 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x098 (152) reg= 36 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0a0 (160) reg=  0 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=346 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=320 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=141 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=326 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=324 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=352 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=359 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=392 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=395 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=402 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=330 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=397 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=409 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=388 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x008
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s64, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s65, 0
  0010: s_load_dwordx4 s[52:55], s[4:5], 0x1020
  0018: s_load_dwordx4 s[0:3], s[64:65], null
  0020: s_lshr_b32 s7, s10, 2
  0024: s_load_dwordx4 s[48:51], s[4:5], 0x2c0
  002c: v_mov_b32_e32 v2, s7
  0030: s_load_dwordx8 s[12:19], s[4:5], 0xac0
  0038: v_mov_b32_e32 v3, 0
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dwordx2 s[66:67], s[52:55], 32
  0048: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  0050: s_buffer_load_dwordx4 s[56:59], s[52:55], 80
  0058: v_nop
  005c: s_lshl_b32 s2, s10, 3
  0060: s_lshl_b32 s1, s10, 2
  0064: image_load v6, v3, s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  006c: s_and_b32 s1, s1, 8
  0070: s_and_b32 s2, s2, 8
  0074: v_nop
  0078: s_load_dwordx8 s[8:15], s[64:65], 0xc0
  0080: s_waitcnt lgkmcnt(0)
  0084: v_rcp_f32_e32 v3, s66
  0088: v_mul_legacy_f32_e32 v3, s56, v3
  008c: v_rndne_f32_e32 v3, v3
  0090: v_cvt_u32_f32_e32 v3, v3
  0094: v_readfirstlane_b32 s7, v3
  0098: v_cvt_f32_u32_e32 v3, s7
  009c: v_rcp_iflag_f32_e32 v3, v3
  00a0: v_mul_legacy_f32_e32 v3, 0x4f7ffffe, v3
  00a8: s_waitcnt vmcnt(1)
  00ac: v_readfirstlane_b32 s0, v2
  00b0: v_cvt_u32_f32_e32 v2, v3
  00b4: s_lshr_b32 s3, s0, 16
  00b8: s_and_b32 s0, s0, 0xffff
  00c0: s_add_i32 s3, s3, s1
  00c4: s_add_i32 s2, s0, s2
  00c8: v_readfirstlane_b32 s0, v2
  00cc: v_add_nc_u32_e32 v2, s2, v0
  00d0: v_add_nc_u32_e32 v3, s3, v1
  00d4: s_sub_i32 s1, 0, s7
  00d8: s_buffer_load_dword s2, s[52:55], 0x90
  00e0: s_mul_i32 s1, s1, s0
  00e4: v_and_b32_e32 v4, -8, v2
  00e8: v_and_b32_e32 v5, -8, v3
  00ec: s_mul_hi_u32 s1, s0, s1
  00f0: s_add_i32 s0, s0, s1
  00f4: v_mul_hi_u32 v7, v5, s0
  00fc: v_mul_hi_u32 v8, v4, s0
  0104: v_mul_lo_u32 v10, v7, s7
  010c: v_mul_lo_u32 v9, v8, s7
  0114: v_add_nc_u32_e32 v11, 1, v8
  0118: v_add_nc_u32_e32 v12, 1, v7
  011c: v_sub_nc_u32_e32 v10, v5, v10
  0120: v_sub_nc_u32_e32 v9, v4, v9
  0124: v_cvt_f32_i32_e32 v4, v3
  0128: v_cvt_f32_i32_e32 v5, v2
  012c: v_cmp_le_u32_e64 s[0:1], s7, v10
  0134: v_cmp_le_u32_e32 vcc, s7, v9
  0138: v_add_f32_e32 v4, 0.5, v4
  013c: v_add_f32_e32 v13, 0.5, v5
  0140: v_cndmask_b32_e64 v7, v7, v12, s[0:1]
  0148: v_subrev_nc_u32_e32 v12, s7, v9
  014c: v_cndmask_b32_e32 v8, v8, v11, vcc
  0150: v_subrev_nc_u32_e32 v11, s7, v10
  0154: v_mul_legacy_f32_e32 v5, s59, v4
  0158: v_mul_legacy_f32_e32 v4, s58, v13
  015c: v_cndmask_b32_e32 v9, v9, v12, vcc
  0160: v_add_nc_u32_e32 v12, 1, v7
  0164: v_cndmask_b32_e64 v10, v10, v11, s[0:1]
  016c: v_add_nc_u32_e32 v11, 1, v8
  0170: v_mul_legacy_f32_e32 v13, s66, v4
  0174: v_cmp_le_u32_e64 s[0:1], s7, v9
  017c: v_mul_legacy_f32_e32 v14, s67, v5
  0180: v_cmp_le_u32_e32 vcc, s7, v10
  0184: v_or_b32_e32 v10, v1, v0
  0188: v_lshl_add_u32 v9, v1, 3, v0
  0190: v_cndmask_b32_e64 v11, v8, v11, s[0:1]
  0198: s_waitcnt vmcnt(0), lgkmcnt(0)
  019c: v_mul_legacy_f32_e32 v0, s2, v6
  01a0: v_cndmask_b32_e32 v7, v7, v12, vcc
  01a4: v_cmp_eq_u32_e64 s[0:1], 0, v10
  01ac: v_cvt_i32_f32_e32 v6, v14
  01b0: v_cvt_i32_f32_e32 v8, v13
  01b4: v_add_nc_u32_e32 v1, -2, v11
  01b8: v_add_nc_u32_e32 v7, -2, v7
  01bc: s_mov_b64 s[2:3], exec
  01c0: v_cmpx_gt_u32_e32 64, v9
  01c4: s_cbranch_execz 0x70                                 ; -> L_0388
  01c8: s_load_dwordx8 s[16:23], s[64:65], 0x1c0
  01d0: v_add_f32_e64 v10, s66, -1.0
  01d8: v_add_f32_e64 v11, s67, -1.0
  01e0: s_mov_b64 s[24:25], exec
  01e4: s_mov_b64 s[26:27], exec
  01e8: s_branch 3                                           ; -> L_01f8
  01ec: s_nop 0
L_01f0:
  01f0: s_and_b64 exec, s[28:29], s[26:27]
  01f4: v_mov_b32_e32 v9, v12
L_01f8:
  01f8: v_and_b32_e32 v12, 7, v9
  01fc: v_lshrrev_b32_e32 v13, 3, v9
  0200: v_mov_b32_e32 v16, 0
  0204: v_mov_b32_e32 v20, 0
  0208: s_mov_b64 s[28:29], exec
  020c: v_add_nc_u32_e32 v14, v12, v1
  0210: v_add_nc_u32_e32 v15, v13, v7
  0214: v_cvt_f32_i32_e32 v19, v14
  0218: v_cvt_f32_i32_e32 v18, v15
  021c: v_med3_f32 v14, v19, 0, v10
  0224: v_med3_f32 v15, v18, 0, v11
  022c: v_mov_b32_e32 v18, 0
  0230: v_cvt_i32_f32_e32 v19, v14
  0234: v_cvt_i32_f32_e32 v17, v15
  0238: v_mov_b32_e32 v15, v16
  023c: v_mov_b32_e32 v14, v16
  0240: image_load v21, [v19,v17], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  024c: s_waitcnt vmcnt(0)
  0250: v_cmpx_ne_u32_e32 -1, v21
  0254: s_cbranch_execz 10                                   ; -> L_0280
  0258: s_waitcnt lgkmcnt(0)
  025c: s_nop 0
  0260: s_nop 0
  0264: image_load v[14:16], [v19,v17], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0270: v_bfe_u32 v20, v21, 24, 1
  0278: v_bfe_u32 v18, v21, 25, 1
L_0280:
  0280: s_mov_b64 exec, s[28:29]
  0284: s_buffer_load_dword s28, s[48:51], null
  028c: v_mul_lo_u32 v19, v19, s7
  0294: v_mul_lo_u32 v17, v17, s7
  029c: v_lshl_add_u32 v12, v12, 3, v13
  02a4: s_waitcnt vmcnt(0)
  02a8: v_add_f32_e32 v13, v16, v14
  02ac: v_add_nc_u32_e32 v19, v20, v19
  02b0: s_waitcnt lgkmcnt(0)
  02b4: v_mul_legacy_f32_e32 v15, s28, v15
  02b8: v_mul_legacy_f32_e32 v21, s28, v14
  02bc: v_mul_legacy_f32_e32 v23, s28, v16
  02c0: v_sub_f32_e64 v14, v14, v16 div:2
  02c8: v_add_nc_u32_e32 v16, v18, v17
  02cc: v_mul_legacy_f32_e32 v22, 0x3f372474, v15            ; 0x3f372474=0.7154f
  02d4: v_cvt_f32_u32_e32 v17, v19
  02d8: v_mul_legacy_f32_e32 v13, s28, v13
  02dc: v_lshlrev_b32_e32 v18, 2, v12
  02e0: v_cvt_f32_u32_e32 v16, v16
  02e4: v_fmac_f32_e32 v22, 0x3e59999a, v21                  ; 0x3e59999a=0.2125f
  02ec: v_mul_legacy_f32_e32 v14, s28, v14
  02f0: v_cvt_f16_f32_e32 v17, v17
  02f4: v_lshlrev_b32_e32 v19, 2, v12
  02f8: v_cvt_f16_f32_e32 v16, v16
  02fc: v_fmac_f32_e32 v22, 0x3d93a92a, v23                  ; 0x3d93a92a=0.0721f
  0304: v_lshl_add_u32 v18, v12, 3, v18
  030c: v_add_nc_u32_e32 v12, 64, v9
  0310: s_mov_b64 s[28:29], exec
  0314: v_fma_f32 v22, v22, v0, 1.0
  031c: v_rcp_f32_e32 v22, v22
  0320: v_mul_legacy_f32_e32 v20, v21, v22
  0324: v_mul_legacy_f32_e32 v15, v15, v22
  0328: v_mul_legacy_f32_e32 v21, v23, v22
  032c: v_mul_legacy_f32_e32 v13, v22, v13
  0330: v_mul_legacy_f32_e32 v20, 0x3e800000, v20            ; 0x3e800000=0.25f
  0338: v_mul_legacy_f32_e32 v23, 0.5, v15
  033c: v_fma_f32 v15, v15, 0.5, -v20
  0344: v_fmac_f32_e32 v23, 0x3e800000, v13                  ; 0x3e800000=0.25f
  034c: v_mul_legacy_f32_e32 v20, v14, v22
  0350: v_pack_b32_f16 v13, v17, v16
  0358: v_fmac_f32_e32 v15, 0xbe800000, v21                  ; 0xbe800000=-0.25f
  0360: ds_write2_b32 v18, v23, v20 offset0:64 offset1:65
  0368: ds_write_b32 v18, v15 offset:264
  0370: ds_write_b32 v19, v13
  0378: v_cmpx_gt_u32_e32 0xffffffc0, v9
  0380: s_andn2_b64 s[26:27], s[26:27], exec
  0384: s_cbranch_scc1 -102                                  ; -> L_01f0
L_0388:
  0388: s_mov_b64 exec, s[2:3]
  038c: v_cvt_i32_f32_e32 v9, s56
  0390: v_cvt_i32_f32_e32 v10, s57
  0394: v_cmp_gt_i32_e32 vcc, v9, v2
  0398: v_cmp_gt_i32_e64 s[2:3], v10, v3
  03a0: s_and_b64 s[2:3], s[2:3], vcc
  03a4: s_or_b64 s[2:3], s[0:1], s[2:3]
  03a8: s_and_saveexec_b64 s[2:3], s[2:3]
  03ac: s_cbranch_execz 0x4fc                                ; -> L_17a0
  03b0: s_load_dwordx8 s[16:23], s[64:65], 0x80
  03b8: s_load_dwordx8 s[32:39], s[64:65], 0x220
  03c0: s_load_dwordx8 s[24:31], s[64:65], 0x260
  03c8: s_xor_b64 s[0:1], s[0:1], -1
  03cc: s_waitcnt lgkmcnt(0)
  03d0: image_load v9, v[2:3], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  03d8: s_waitcnt vmcnt(0)
  03dc: v_cmp_eq_f32_e32 vcc, 0, v9
  03e0: s_and_b64 s[0:1], vcc, s[0:1]
  03e4: s_and_saveexec_b64 s[0:1], s[0:1]
  03e8: s_cbranch_execz 43                                   ; -> L_0498
  03ec: s_buffer_load_dword s2, s[52:55], 0x2a0
  03f4: s_waitcnt lgkmcnt(0)
  03f8: s_cmp_eq_u32 s2, 0
  03fc: s_cbranch_scc1 31                                    ; -> L_047c
  0400: v_med3_f32 v0, 0, 0, 0x477f8000                      ; 0x477f8000=65408f
  040c: v_max3_f32 v1, 0x37800000, v0, v0                    ; 0x37800000=1.525879e-05f
  0418: v_max_f32_e32 v1, v1, v0
  041c: v_readfirstlane_b32 s2, v1
  0420: s_add_i32 s2, s2, 0x7804000
  0428: s_and_b32 s3, s2, 0x7f800000
  0430: v_add_f32_e32 v0, s3, v0
  0434: s_lshl_b32 s3, s3, 4
  0438: s_add_i32 s3, s3, 0x10000000                         ; 0x10000000=f16(0,0.00048828)
  0440: v_readfirstlane_b32 s2, v0
  0444: s_lshl_b32 s16, s2, 18
  0448: s_lshl_b32 s7, s2, 9
  044c: s_or_b32 s3, s16, s3
  0450: s_and_b32 s2, s2, 0x1ff
  0458: s_or_b32 s3, s3, s7
  045c: s_or_b32 s2, s3, s2
  0460: v_mov_b32_e32 v4, s2
  0464: v_mov_b32_e32 v5, s2
  0468: v_mov_b32_e32 v6, s2
  046c: v_mov_b32_e32 v7, s2
  0470: image_store v[4:7], v[2:3], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0478: s_branch 7                                           ; -> L_0498
L_047c:
  047c: v_mov_b32_e32 v4, 0
  0480: v_mov_b32_e32 v5, 0
  0484: v_mov_b32_e32 v6, 0
  0488: v_mov_b32_e32 v7, 0
  048c: image_store v[4:7], v[2:3], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0494: s_nop 0
L_0498:
  0498: s_andn2_b64 exec, s[0:1], exec
  049c: s_cbranch_execz 0x4c0                                ; -> L_17a0
  04a0: s_movk_i32 s0, 0x92
  04a4: s_mov_b32 s1, 0xc00000
  04ac: s_brev_b32 s2, 40
  04b0: s_mov_b32 s3, 0
  04b4: s_load_dwordx4 s[60:63], s[64:65], 32
  04bc: s_load_dwordx8 s[40:47], s[64:65], 64
  04c4: image_gather4_lz v[10:13], v[4:5], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  04cc: v_and_b32_e32 v18, -2, v3
  04d0: s_mov_b32 s7, 0x19660d
  04d8: v_and_b32_e32 v20, -2, v2
  04dc: v_sub_nc_u32_e32 v8, v8, v1
  04e0: v_mul_lo_u32 v19, v18, s7
  04e8: v_add_nc_u32_e32 v22, 0x3c6ef35f, v19                ; 0x3c6ef35f=0.01458439f
  04f0: s_waitcnt lgkmcnt(0)
  04f4: image_gather4_lz v[14:17], v[4:5], s[40:47], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  04fc: v_nop
  0500: s_buffer_load_dwordx8 s[40:47], s[60:63], 8
  0508: s_buffer_load_dwordx2 s[12:13], s[52:55], 0x220
  0510: s_waitcnt lgkmcnt(0)
  0514: v_add_f32_e64 v19, s41, 1.0
  051c: v_sub_f32_e32 v9, v19, v9
  0520: v_rcp_f32_e32 v19, v9
  0524: s_waitcnt vmcnt(1)
  0528: v_cmp_ne_u32_e64 s[8:9], -1, v10
  0530: v_add_nc_u32_e32 v10, v22, v20
  0534: v_cmp_ne_u32_e64 s[0:1], -1, v11
  053c: v_cmp_ne_u32_e64 s[2:3], -1, v12
  0544: v_cmp_ne_u32_e64 s[10:11], -1, v13
  054c: v_mul_lo_u32 v10, v10, s7
  0554: v_add_nc_u32_e32 v10, 0x3c6ef35f, v10                ; 0x3c6ef35f=0.01458439f
  055c: v_mul_lo_u32 v11, v10, s7
  0564: v_lshrrev_b32_e32 v13, 16, v10
  0568: v_add_nc_u32_e32 v11, v11, v22
  056c: v_xor_b32_sdwa v11, v11, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0574: v_mul_lo_u32 v12, v11, s7
  057c: v_xad_u32 v10, v13, v10, v12
  0584: v_mul_lo_u32 v12, v10, s7
  058c: v_add_nc_u32_e32 v11, v12, v11
  0590: v_lshrrev_b32_e32 v12, 16, v10
  0594: v_lshrrev_b32_e32 v13, 16, v11
  0598: v_xad_u32 v9, v12, v10, s12
  05a0: s_waitcnt vmcnt(0)
  05a4: v_cndmask_b32_e64 v10, 0, v14, s[8:9]
  05ac: v_cndmask_b32_e64 v12, 0, v15, s[0:1]
  05b4: v_cndmask_b32_e64 v14, 0, v17, s[10:11]
  05bc: v_xad_u32 v11, v13, v11, s13
  05c4: v_cndmask_b32_e64 v13, 0, v16, s[2:3]
  05cc: v_cmp_le_f32_e64 s[0:1], 0, v10
  05d4: v_and_or_b32 v9, v9, 1, v20
  05dc: v_cmp_eq_f32_e64 s[8:9], s56, s66
  05e4: v_and_or_b32 v18, v11, 1, v18
  05ec: v_cndmask_b32_e64 v10, 0x461c4000, v10, s[0:1]       ; 0x461c4000=10000f
  05f8: v_cmp_le_f32_e64 s[0:1], 0, v12
  0600: v_cmp_eq_u32_e64 s[2:3], v3, v18
  0608: v_cndmask_b32_e64 v12, 0x461c4000, v12, s[0:1]       ; 0x461c4000=10000f
  0614: v_cmp_le_f32_e64 s[0:1], 0, v13
  061c: v_cndmask_b32_e64 v13, 0x461c4000, v13, s[0:1]       ; 0x461c4000=10000f
  0628: v_cmp_le_f32_e64 s[0:1], 0, v14
  0630: v_min3_f32 v11, v10, v12, v13
  0638: v_cndmask_b32_e64 v14, 0x461c4000, v14, s[0:1]       ; 0x461c4000=10000f
  0644: v_mov_b32_e32 v13, 0
  0648: v_cmp_eq_u32_e64 s[0:1], v2, v9
  0650: v_sub_nc_u32_e32 v9, v6, v7
  0654: v_min_f32_e32 v1, v11, v14
  0658: v_mov_b32_e32 v12, v13
  065c: v_mov_b32_e32 v11, v13
  0660: s_and_b64 s[0:1], s[0:1], s[2:3]
  0664: v_fmac_f32_e32 v1, s40, v19
  0668: s_or_b64 s[0:1], s[0:1], s[8:9]
  066c: s_and_saveexec_b64 s[0:1], s[0:1]
  0670: v_lshl_add_u32 v6, v8, 3, v9
  0678: v_lshlrev_b32_e32 v7, 2, v6
  067c: v_lshl_add_u32 v6, v6, 3, v7
  0684: ds_read2_b32 v[11:12], v6 offset0:64 offset1:65
  068c: ds_read_b32 v13, v6 offset:264
  0694: s_mov_b64 exec, s[0:1]
  0698: s_load_dwordx8 s[8:15], s[64:65], 0x1a0
  06a0: v_sub_f32_e32 v6, 1.0, v5
  06a4: s_waitcnt lgkmcnt(0)
  06a8: v_cmp_lg_f32_e64 s[0:1], 0, v11
  06b0: v_cmp_lg_f32_e64 s[2:3], 0, v12
  06b8: v_fma_f32 v10, v4, 2.0, -1.0
  06c0: s_buffer_load_dwordx4 s[56:59], s[60:63], 40
  06c8: v_fma_f32 v14, v6, 2.0, -1.0
  06d0: v_add_nc_u32_e32 v26, -1, v9
  06d4: s_or_b64 s[40:41], s[0:1], s[2:3]
  06d8: v_add_nc_u32_e32 v28, 1, v9
  06dc: v_mov_b32_e32 v25, 0
  06e0: v_fma_f32 v15, v14, s46, s47
  06e8: s_mov_b32 s7, -1
  06ec: v_fmac_f32_e32 v15, s45, v10
  06f0: s_buffer_load_dword s45, s[52:55], 0x264
  06f8: image_load v[19:22], v[2:3], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0700: s_waitcnt vmcnt(0)
  0704: v_mul_legacy_f32_e32 v6, 0x437f0000, v19             ; 0x437f0000=255f
  070c: v_mul_legacy_f32_e32 v7, 0x437f0000, v20             ; 0x437f0000=255f
  0714: v_mul_legacy_f32_e32 v16, 0x437f0000, v21            ; 0x437f0000=255f
  071c: v_cvt_u32_f32_e32 v6, v6
  0720: v_cvt_u32_f32_e32 v7, v7
  0724: v_lshl_or_b32 v6, v7, 8, v6
  072c: v_cvt_u32_f32_e32 v7, v16
  0730: v_lshl_or_b32 v7, v7, 16, v6
  0738: v_and_b32_e32 v6, 0xfff, v6
  0740: v_bfe_u32 v7, v7, 12, 12
  0748: v_cvt_f32_u32_e32 v6, v6
  074c: v_cvt_f32_u32_e32 v7, v7
  0750: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  075c: v_fma_f32 v7, 0x3a000801, v7, -1.0                   ; 0x3a000801=0.0004884005f
  0768: v_sub_f32_e64 v16, 1.0, |v6|
  0770: v_cmp_le_f32_e64 s[0:1], 0, v6
  0778: v_cmp_le_f32_e64 s[2:3], 0, v7
  0780: v_sub_f32_e64 v19, v16, |v7|
  0788: v_max_f32_e64 v16, -v19, -v19 clamp
  0790: v_cndmask_b32_e64 v17, v16, -v16, s[0:1]
  0798: v_cndmask_b32_e64 v16, v16, -v16, s[2:3]
  07a0: v_add_f32_e32 v20, v17, v6
  07a4: v_add_f32_e32 v6, v16, v7
  07a8: v_mul_legacy_f32_e32 v7, 0x437f0000, v22             ; 0x437f0000=255f
  07b0: v_cvt_f32_i32_e32 v16, v2
  07b4: v_cvt_f32_i32_e32 v17, v3
  07b8: v_mul_legacy_f32_e32 v18, v6, v6
  07bc: v_cvt_u32_f32_e32 v7, v7
  07c0: v_cvt_f16_f32_e32 v16, v16
  07c4: v_cvt_f16_f32_e32 v17, v17
  07c8: v_fmac_f32_e32 v18, v20, v20
  07cc: v_and_b32_e32 v7, 63, v7
  07d0: v_pack_b32_f16 v27, v16, v17
  07d8: v_mov_b32_e32 v16, 0
  07dc: v_fmac_f32_e32 v18, v19, v19
  07e0: v_cvt_f32_ubyte0_e32 v7, v7
  07e4: v_mov_b32_e32 v17, v16
  07e8: v_rsq_f32_e32 v21, v18
  07ec: s_waitcnt lgkmcnt(0)
  07f0: v_fma_f32 v7, 0x3c820821, v7, s45 clamp              ; 0x3c820821=0.01587302f
  07fc: v_mov_b32_e32 v18, v16
  0800: v_mov_b32_e32 v22, v16
  0804: v_mov_b32_e32 v23, v16
  0808: v_mov_b32_e32 v24, v16
  080c: v_mul_legacy_f32_e32 v6, v6, v21
  0810: s_branch 3                                           ; -> L_0820
  0814: s_nop 0
L_0818:
  0818: s_mov_b64 exec, s[0:1]
  081c: s_add_i32 s7, s7, 1
L_0820:
  0820: v_add_lshl_u32 v29, s7, v8, 3
  0828: v_add_nc_u32_e32 v33, v26, v29
  082c: v_lshlrev_b32_e32 v30, 2, v33
  0830: v_lshl_add_u32 v30, v33, 3, v30
  0838: ds_read2_b32 v[31:32], v30 offset0:64 offset1:65
  0840: ds_read_b32 v30, v30 offset:264
  0848: s_waitcnt lgkmcnt(1)
  084c: v_cmp_lg_f32_e64 s[0:1], 0, v31
  0854: v_cmp_lg_f32_e64 s[2:3], 0, v32
  085c: s_waitcnt lgkmcnt(0)
  0860: v_cmp_lg_f32_e64 s[8:9], 0, v30
  0868: s_or_b64 s[0:1], s[0:1], s[2:3]
  086c: s_or_b64 s[0:1], s[0:1], s[8:9]
  0870: s_and_saveexec_b64 s[0:1], s[0:1]
  0874: s_cbranch_execz 32                                   ; -> L_08f8
  0878: v_lshlrev_b32_e32 v33, 2, v33
  087c: v_mul_legacy_f32_e32 v34, v31, v31
  0880: v_mul_legacy_f32_e32 v35, v32, v32
  0884: v_mul_legacy_f32_e32 v36, v30, v30
  0888: ds_read_b32 v33, v33
  0890: s_waitcnt lgkmcnt(0)
  0894: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  089c: v_pk_add_f16 v33, v33, v27 neg_lo:[0,1] neg_hi:[0,1]
  08a4: v_pk_mul_f16 v33, v33, v33
  08ac: v_add_f16_sdwa v33, v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  08b4: v_fma_f16 v33, v33, 0x4500, 1.0
  08c0: v_rcp_f16_e32 v33, v33
  08c4: v_fma_mix_f32 v24, v33, v31, v24 op_sel_hi:[1,0,0]
  08cc: v_fma_mix_f32 v23, v33, v32, v23 op_sel_hi:[1,0,0]
  08d4: v_fma_mix_f32 v22, v33, v30, v22 op_sel_hi:[1,0,0]
  08dc: v_fma_mix_f32 v18, v34, v33, v18 op_sel_hi:[0,1,0]
  08e4: v_fma_mix_f32 v17, v35, v33, v17 op_sel_hi:[0,1,0]
  08ec: v_fma_mix_f32 v16, v36, v33, v16 op_sel_hi:[0,1,0]
  08f4: v_add_f16_e32 v25, v33, v25
L_08f8:
  08f8: s_mov_b64 exec, s[0:1]
  08fc: v_add_nc_u32_e32 v33, v9, v29
  0900: v_lshlrev_b32_e32 v30, 2, v33
  0904: v_lshl_add_u32 v30, v33, 3, v30
  090c: ds_read2_b32 v[31:32], v30 offset0:64 offset1:65
  0914: ds_read_b32 v30, v30 offset:264
  091c: s_waitcnt lgkmcnt(1)
  0920: v_cmp_lg_f32_e64 s[0:1], 0, v31
  0928: v_cmp_lg_f32_e64 s[2:3], 0, v32
  0930: s_waitcnt lgkmcnt(0)
  0934: v_cmp_lg_f32_e64 s[8:9], 0, v30
  093c: s_or_b64 s[0:1], s[0:1], s[2:3]
  0940: s_or_b64 s[0:1], s[0:1], s[8:9]
  0944: s_and_saveexec_b64 s[0:1], s[0:1]
  0948: s_cbranch_execz 33                                   ; -> L_09d0
  094c: s_nop 0
  0950: v_lshlrev_b32_e32 v33, 2, v33
  0954: v_mul_legacy_f32_e32 v34, v31, v31
  0958: v_mul_legacy_f32_e32 v35, v32, v32
  095c: v_mul_legacy_f32_e32 v36, v30, v30
  0960: ds_read_b32 v33, v33
  0968: s_waitcnt lgkmcnt(0)
  096c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0974: v_pk_add_f16 v33, v33, v27 neg_lo:[0,1] neg_hi:[0,1]
  097c: v_pk_mul_f16 v33, v33, v33
  0984: v_add_f16_sdwa v33, v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  098c: v_fma_f16 v33, v33, 0x4500, 1.0
  0998: v_rcp_f16_e32 v33, v33
  099c: v_fma_mix_f32 v24, v33, v31, v24 op_sel_hi:[1,0,0]
  09a4: v_fma_mix_f32 v23, v33, v32, v23 op_sel_hi:[1,0,0]
  09ac: v_fma_mix_f32 v22, v33, v30, v22 op_sel_hi:[1,0,0]
  09b4: v_fma_mix_f32 v18, v34, v33, v18 op_sel_hi:[0,1,0]
  09bc: v_fma_mix_f32 v17, v35, v33, v17 op_sel_hi:[0,1,0]
  09c4: v_fma_mix_f32 v16, v36, v33, v16 op_sel_hi:[0,1,0]
  09cc: v_add_f16_e32 v25, v33, v25
L_09d0:
  09d0: s_mov_b64 exec, s[0:1]
  09d4: v_add_nc_u32_e32 v32, v28, v29
  09d8: v_lshlrev_b32_e32 v29, 2, v32
  09dc: v_lshl_add_u32 v29, v32, 3, v29
  09e4: ds_read2_b32 v[30:31], v29 offset0:64 offset1:65
  09ec: ds_read_b32 v29, v29 offset:264
  09f4: s_waitcnt lgkmcnt(1)
  09f8: v_cmp_lg_f32_e64 s[0:1], 0, v30
  0a00: v_cmp_lg_f32_e64 s[2:3], 0, v31
  0a08: s_waitcnt lgkmcnt(0)
  0a0c: v_cmp_lg_f32_e64 s[8:9], 0, v29
  0a14: s_or_b64 s[0:1], s[0:1], s[2:3]
  0a18: s_or_b64 s[0:1], s[0:1], s[8:9]
  0a1c: s_and_saveexec_b64 s[0:1], s[0:1]
  0a20: s_cbranch_execz 33                                   ; -> L_0aa8
  0a24: s_nop 0
  0a28: v_lshlrev_b32_e32 v32, 2, v32
  0a2c: v_mul_legacy_f32_e32 v33, v30, v30
  0a30: v_mul_legacy_f32_e32 v34, v31, v31
  0a34: v_mul_legacy_f32_e32 v35, v29, v29
  0a38: ds_read_b32 v32, v32
  0a40: s_waitcnt lgkmcnt(0)
  0a44: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0a4c: v_pk_add_f16 v32, v32, v27 neg_lo:[0,1] neg_hi:[0,1]
  0a54: v_pk_mul_f16 v32, v32, v32
  0a5c: v_add_f16_sdwa v32, v32, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0a64: v_fma_f16 v32, v32, 0x4500, 1.0
  0a70: v_rcp_f16_e32 v32, v32
  0a74: v_fma_mix_f32 v24, v32, v30, v24 op_sel_hi:[1,0,0]
  0a7c: v_fma_mix_f32 v23, v32, v31, v23 op_sel_hi:[1,0,0]
  0a84: v_fma_mix_f32 v22, v32, v29, v22 op_sel_hi:[1,0,0]
  0a8c: v_fma_mix_f32 v18, v33, v32, v18 op_sel_hi:[0,1,0]
  0a94: v_fma_mix_f32 v17, v34, v32, v17 op_sel_hi:[0,1,0]
  0a9c: v_fma_mix_f32 v16, v35, v32, v16 op_sel_hi:[0,1,0]
  0aa4: v_add_f16_e32 v25, v32, v25
L_0aa8:
  0aa8: s_mov_b64 exec, s[0:1]
  0aac: s_add_i32 s7, s7, 1
  0ab0: s_cmp_eq_u32 s7, 2
  0ab4: s_cbranch_scc1 0xa3                                  ; -> L_0d44
  0ab8: v_add_lshl_u32 v29, s7, v8, 3
  0ac0: v_add_nc_u32_e32 v33, v26, v29
  0ac4: v_lshlrev_b32_e32 v30, 2, v33
  0ac8: v_lshl_add_u32 v30, v33, 3, v30
  0ad0: ds_read2_b32 v[31:32], v30 offset0:64 offset1:65
  0ad8: ds_read_b32 v30, v30 offset:264
  0ae0: s_waitcnt lgkmcnt(1)
  0ae4: v_cmp_lg_f32_e64 s[0:1], 0, v31
  0aec: v_cmp_lg_f32_e64 s[2:3], 0, v32
  0af4: s_waitcnt lgkmcnt(0)
  0af8: v_cmp_lg_f32_e64 s[8:9], 0, v30
  0b00: s_or_b64 s[0:1], s[0:1], s[2:3]
  0b04: s_or_b64 s[0:1], s[0:1], s[8:9]
  0b08: s_and_saveexec_b64 s[0:1], s[0:1]
  0b0c: s_cbranch_execz 32                                   ; -> L_0b90
  0b10: v_lshlrev_b32_e32 v33, 2, v33
  0b14: v_mul_legacy_f32_e32 v34, v31, v31
  0b18: v_mul_legacy_f32_e32 v35, v32, v32
  0b1c: v_mul_legacy_f32_e32 v36, v30, v30
  0b20: ds_read_b32 v33, v33
  0b28: s_waitcnt lgkmcnt(0)
  0b2c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0b34: v_pk_add_f16 v33, v33, v27 neg_lo:[0,1] neg_hi:[0,1]
  0b3c: v_pk_mul_f16 v33, v33, v33
  0b44: v_add_f16_sdwa v33, v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0b4c: v_fma_f16 v33, v33, 0x4500, 1.0
  0b58: v_rcp_f16_e32 v33, v33
  0b5c: v_fma_mix_f32 v24, v33, v31, v24 op_sel_hi:[1,0,0]
  0b64: v_fma_mix_f32 v23, v33, v32, v23 op_sel_hi:[1,0,0]
  0b6c: v_fma_mix_f32 v22, v33, v30, v22 op_sel_hi:[1,0,0]
  0b74: v_fma_mix_f32 v18, v34, v33, v18 op_sel_hi:[0,1,0]
  0b7c: v_fma_mix_f32 v17, v35, v33, v17 op_sel_hi:[0,1,0]
  0b84: v_fma_mix_f32 v16, v36, v33, v16 op_sel_hi:[0,1,0]
  0b8c: v_add_f16_e32 v25, v33, v25
L_0b90:
  0b90: s_mov_b64 exec, s[0:1]
  0b94: v_add_nc_u32_e32 v33, v9, v29
  0b98: v_lshlrev_b32_e32 v30, 2, v33
  0b9c: v_lshl_add_u32 v30, v33, 3, v30
  0ba4: ds_read2_b32 v[31:32], v30 offset0:64 offset1:65
  0bac: ds_read_b32 v30, v30 offset:264
  0bb4: s_waitcnt lgkmcnt(1)
  0bb8: v_cmp_lg_f32_e64 s[0:1], 0, v31
  0bc0: v_cmp_lg_f32_e64 s[2:3], 0, v32
  0bc8: s_waitcnt lgkmcnt(0)
  0bcc: v_cmp_lg_f32_e64 s[8:9], 0, v30
  0bd4: s_or_b64 s[0:1], s[0:1], s[2:3]
  0bd8: s_or_b64 s[0:1], s[0:1], s[8:9]
  0bdc: s_and_saveexec_b64 s[0:1], s[0:1]
  0be0: s_cbranch_execz 33                                   ; -> L_0c68
  0be4: s_nop 0
  0be8: v_lshlrev_b32_e32 v33, 2, v33
  0bec: v_mul_legacy_f32_e32 v34, v31, v31
  0bf0: v_mul_legacy_f32_e32 v35, v32, v32
  0bf4: v_mul_legacy_f32_e32 v36, v30, v30
  0bf8: ds_read_b32 v33, v33
  0c00: s_waitcnt lgkmcnt(0)
  0c04: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0c0c: v_pk_add_f16 v33, v33, v27 neg_lo:[0,1] neg_hi:[0,1]
  0c14: v_pk_mul_f16 v33, v33, v33
  0c1c: v_add_f16_sdwa v33, v33, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0c24: v_fma_f16 v33, v33, 0x4500, 1.0
  0c30: v_rcp_f16_e32 v33, v33
  0c34: v_fma_mix_f32 v24, v33, v31, v24 op_sel_hi:[1,0,0]
  0c3c: v_fma_mix_f32 v23, v33, v32, v23 op_sel_hi:[1,0,0]
  0c44: v_fma_mix_f32 v22, v33, v30, v22 op_sel_hi:[1,0,0]
  0c4c: v_fma_mix_f32 v18, v34, v33, v18 op_sel_hi:[0,1,0]
  0c54: v_fma_mix_f32 v17, v35, v33, v17 op_sel_hi:[0,1,0]
  0c5c: v_fma_mix_f32 v16, v36, v33, v16 op_sel_hi:[0,1,0]
  0c64: v_add_f16_e32 v25, v33, v25
L_0c68:
  0c68: s_mov_b64 exec, s[0:1]
  0c6c: v_add_nc_u32_e32 v32, v28, v29
  0c70: v_lshlrev_b32_e32 v29, 2, v32
  0c74: v_lshl_add_u32 v29, v32, 3, v29
  0c7c: ds_read2_b32 v[30:31], v29 offset0:64 offset1:65
  0c84: ds_read_b32 v29, v29 offset:264
  0c8c: s_waitcnt lgkmcnt(1)
  0c90: v_cmp_lg_f32_e64 s[0:1], 0, v30
  0c98: v_cmp_lg_f32_e64 s[2:3], 0, v31
  0ca0: s_waitcnt lgkmcnt(0)
  0ca4: v_cmp_lg_f32_e64 s[8:9], 0, v29
  0cac: s_or_b64 s[0:1], s[0:1], s[2:3]
  0cb0: s_or_b64 s[0:1], s[0:1], s[8:9]
  0cb4: s_and_saveexec_b64 s[0:1], s[0:1]
  0cb8: s_cbranch_execz -297                                 ; -> L_0818
  0cbc: s_nop 0
  0cc0: v_lshlrev_b32_e32 v32, 2, v32
  0cc4: v_mul_legacy_f32_e32 v33, v30, v30
  0cc8: v_mul_legacy_f32_e32 v34, v31, v31
  0ccc: v_mul_legacy_f32_e32 v35, v29, v29
  0cd0: ds_read_b32 v32, v32
  0cd8: s_waitcnt lgkmcnt(0)
  0cdc: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  0ce4: v_pk_add_f16 v32, v32, v27 neg_lo:[0,1] neg_hi:[0,1]
  0cec: v_pk_mul_f16 v32, v32, v32
  0cf4: v_add_f16_sdwa v32, v32, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0cfc: v_fma_f16 v32, v32, 0x4500, 1.0
  0d08: v_rcp_f16_e32 v32, v32
  0d0c: v_fma_mix_f32 v24, v32, v30, v24 op_sel_hi:[1,0,0]
  0d14: v_fma_mix_f32 v23, v32, v31, v23 op_sel_hi:[1,0,0]
  0d1c: v_fma_mix_f32 v22, v32, v29, v22 op_sel_hi:[1,0,0]
  0d24: v_fma_mix_f32 v18, v33, v32, v18 op_sel_hi:[0,1,0]
  0d2c: v_fma_mix_f32 v17, v34, v32, v17 op_sel_hi:[0,1,0]
  0d34: v_fma_mix_f32 v16, v35, v32, v16 op_sel_hi:[0,1,0]
  0d3c: v_add_f16_e32 v25, v32, v25
  0d40: s_branch -331                                        ; -> L_0818
L_0d44:
  0d44: s_load_dwordx4 s[0:3], s[64:65], 0x280
  0d4c: v_fma_f32 v8, v14, s43, s44
  0d54: v_fma_f32 v9, s57, v14, s58
  0d5c: v_mul_legacy_f32_e32 v14, v15, v1
  0d60: s_add_i32 s6, s6, 3
  0d64: v_cvt_f32_f16_e32 v15, v25
  0d68: v_fmac_f32_e32 v8, s42, v10
  0d6c: v_fmac_f32_e32 v9, s56, v10
  0d70: v_mov_b32_e32 v26, 1.0
  0d74: v_rcp_f32_e32 v31, v15
  0d78: v_mul_legacy_f32_e32 v8, v8, v1
  0d7c: v_mul_legacy_f32_e32 v9, v9, v1
  0d80: s_waitcnt lgkmcnt(0)
  0d84: s_buffer_load_dwordx16 s[8:23], s[0:3], 0x1a0
  0d8c: s_waitcnt lgkmcnt(0)
  0d90: s_lshl_b32 s14, s6, 4
  0d94: v_cmp_lg_f32_e64 s[0:1], 0, v13
  0d9c: v_cmp_lt_f16_e64 s[2:3], 0, v25
  0da4: v_mov_b32_e32 v25, 0
  0da8: s_or_b64 s[0:1], s[40:41], s[0:1]
  0dac: s_xor_b64 s[6:7], s[0:1], -1
  0db0: v_mov_b32_e32 v28, v25
  0db4: s_and_b64 s[2:3], s[2:3], s[6:7]
  0db8: v_mul_legacy_f32_e32 v10, s11, v8
  0dbc: v_mul_legacy_f32_e32 v27, s8, v8
  0dc0: v_mul_legacy_f32_e32 v8, s9, v8
  0dc4: s_buffer_load_dwordx4 s[8:11], s[52:55], s14
  0dcc: v_fmac_f32_e32 v10, s15, v14
  0dd0: v_fmac_f32_e32 v27, s12, v14
  0dd4: v_fmac_f32_e32 v8, s13, v14
  0dd8: v_fmac_f32_e32 v10, s19, v9
  0ddc: v_fmac_f32_e32 v27, s16, v9
  0de0: v_fmac_f32_e32 v8, s17, v9
  0de4: v_add_f32_e32 v10, s23, v10
  0de8: v_add_f32_e32 v9, s20, v27
  0dec: v_add_f32_e32 v8, s21, v8
  0df0: v_mov_b32_e32 v27, v25
  0df4: v_rcp_f32_e32 v10, v10
  0df8: v_mul_legacy_f32_e32 v32, v9, v10
  0dfc: v_mul_legacy_f32_e32 v33, v8, v10
  0e00: v_mul_legacy_f32_e32 v9, v31, v24
  0e04: v_mul_legacy_f32_e32 v10, v31, v23
  0e08: v_mul_legacy_f32_e32 v8, v31, v22
  0e0c: v_fma_f32 v14, v32, 0.5, 0.5
  0e14: v_fma_f32 v15, v33, -0.5, 0.5
  0e1c: v_mul_legacy_f32_e32 v22, v9, v9
  0e20: v_mul_legacy_f32_e32 v23, v10, v10
  0e24: v_mul_legacy_f32_e32 v24, v8, v8
  0e28: s_waitcnt lgkmcnt(0)
  0e2c: v_fma_f32 v29, s8, v14, -0.5
  0e34: v_fma_f32 v30, s9, v15, -0.5
  0e3c: v_fma_f32 v18, v31, v18, -v22
  0e44: v_fma_f32 v17, v31, v17, -v23
  0e4c: v_fma_f32 v22, v31, v16, -v24
  0e54: v_max_f32_e32 v29, 0, v29
  0e58: v_max_f32_e32 v30, 0, v30
  0e5c: v_sqrt_f32_e64 v16, |v18|
  0e64: v_cmp_gt_f32_e64 s[6:7], |v32|, 1.0
  0e6c: v_cmp_gt_f32_e64 s[8:9], |v33|, 1.0
  0e74: v_floor_f32_e32 v18, v29
  0e78: v_floor_f32_e32 v23, v30
  0e7c: v_sqrt_f32_e64 v17, |v17|
  0e84: v_cndmask_b32_e64 v11, v11, v9, s[2:3]
  0e8c: v_cndmask_b32_e64 v12, v12, v10, s[2:3]
  0e94: v_add_f32_e32 v24, 1.0, v18
  0e98: v_add_f32_e32 v23, 1.0, v23
  0e9c: v_sqrt_f32_e64 v18, |v22|
  0ea4: v_cndmask_b32_e64 v13, v13, v8, s[2:3]
  0eac: s_or_b64 s[2:3], s[6:7], s[8:9]
  0eb0: v_mul_legacy_f32_e64 v22, s10, v24 clamp
  0eb8: v_mul_legacy_f32_e64 v23, s11, v23 clamp
  0ec0: v_mov_b32_e32 v24, v25
  0ec4: s_xor_b64 s[2:3], s[2:3], -1
  0ec8: s_and_saveexec_b64 s[16:17], s[2:3]
  0ecc: s_cbranch_execz 0xd9                                 ; -> L_1234
  0ed0: v_fract_f32_e32 v26, v30
  0ed4: v_mul_legacy_f32_e32 v20, v20, v21
  0ed8: v_mul_legacy_f32_e32 v19, v21, v19
  0edc: v_fract_f32_e32 v21, v29
  0ee0: v_cvt_i32_f32_e32 v32, v29
  0ee4: v_sub_f32_e32 v28, 1.0, v26
  0ee8: s_load_dwordx8 s[8:15], s[64:65], 96
  0ef0: v_sub_f32_e32 v24, 1.0, v21
  0ef4: v_ashrrev_i32_e32 v33, 31, v32
  0ef8: v_mul_legacy_f32_e32 v31, v28, v21
  0efc: v_mul_legacy_f32_e32 v27, v26, v21
  0f00: v_mul_legacy_f32_e32 v25, v24, v26
  0f04: v_mul_legacy_f32_e32 v24, v28, v24
  0f08: v_add_f32_e32 v28, 1.0, v30
  0f0c: v_lshrrev_b32_e32 v33, 28, v33
  0f10: v_cvt_i32_f32_e32 v28, v28
  0f14: v_add_nc_u32_e32 v32, v32, v33
  0f18: v_ashrrev_i32_e32 v33, 31, v28
  0f1c: v_ashrrev_i32_e32 v32, 4, v32
  0f20: v_lshrrev_b32_e32 v33, 28, v33
  0f24: v_add_nc_u32_e32 v28, v28, v33
  0f28: v_and_b32_e32 v33, 7, v32
  0f2c: v_lshrrev_b32_e32 v32, 3, v32
  0f30: v_ashrrev_i32_e32 v28, 4, v28
  0f34: v_lshlrev_b32_e32 v34, 3, v28
  0f38: v_lshrrev_b32_e32 v28, 2, v28
  0f3c: v_and_b32_e32 v34, 24, v34
  0f40: s_waitcnt lgkmcnt(0)
  0f44: image_load v36, [v32,v28], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0f50: v_or_b32_e32 v35, v34, v33
  0f54: v_lshlrev_b32_e64 v35, v35, 1
  0f5c: s_waitcnt vmcnt(0)
  0f60: v_and_b32_e32 v35, v36, v35
  0f64: v_cmp_eq_u32_e64 s[2:3], 0, v35
  0f6c: v_cndmask_b32_e64 v35, 1.0, 0, s[2:3]
  0f74: v_mul_legacy_f32_e32 v25, v35, v25
  0f78: v_add_f32_e32 v35, 1.0, v29
  0f7c: v_cvt_i32_f32_e32 v35, v35
  0f80: v_ashrrev_i32_e32 v36, 31, v35
  0f84: v_lshrrev_b32_e32 v36, 28, v36
  0f88: v_add_nc_u32_e32 v35, v35, v36
  0f8c: v_ashrrev_i32_e32 v35, 4, v35
  0f90: v_and_b32_e32 v36, 7, v35
  0f94: v_lshrrev_b32_e32 v35, 3, v35
  0f98: v_or_b32_e32 v34, v34, v36
  0f9c: image_load v28, [v35,v28], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0fa8: v_lshlrev_b32_e64 v34, v34, 1
  0fb0: s_waitcnt vmcnt(0)
  0fb4: v_and_b32_e32 v28, v28, v34
  0fb8: v_cmp_eq_u32_e64 s[2:3], 0, v28
  0fc0: v_cndmask_b32_e64 v28, 1.0, 0, s[2:3]
  0fc8: v_mul_legacy_f32_e32 v28, v28, v27
  0fcc: v_cvt_i32_f32_e32 v27, v30
  0fd0: v_ashrrev_i32_e32 v34, 31, v27
  0fd4: v_lshrrev_b32_e32 v34, 28, v34
  0fd8: v_add_nc_u32_e32 v27, v27, v34
  0fdc: v_ashrrev_i32_e32 v27, 4, v27
  0fe0: v_lshrrev_b32_e32 v37, 2, v27
  0fe4: v_lshlrev_b32_e32 v34, 3, v27
  0fe8: image_load v27, [v35,v37], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ff4: image_load v32, [v32,v37], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1000: v_and_b32_e32 v34, 24, v34
  1004: s_load_dwordx8 s[8:15], s[64:65], 0x160
  100c: v_or_b32_e32 v36, v34, v36
  1010: v_lshlrev_b32_e64 v36, v36, 1
  1018: s_waitcnt vmcnt(1)
  101c: v_and_b32_e32 v27, v27, v36
  1020: v_cmp_eq_u32_e64 s[2:3], 0, v27
  1028: v_cndmask_b32_e64 v27, 1.0, 0, s[2:3]
  1030: v_mul_legacy_f32_e32 v27, v27, v31
  1034: v_or_b32_e32 v31, v34, v33
  1038: v_lshlrev_b32_e64 v31, v31, 1
  1040: s_waitcnt vmcnt(0)
  1044: v_and_b32_e32 v31, v32, v31
  1048: v_cmp_eq_u32_e64 s[2:3], 0, v31
  1050: v_cndmask_b32_e64 v31, 1.0, 0, s[2:3]
  1058: v_cmp_lt_f32_e64 s[2:3], 0.5, v21
  1060: v_mul_legacy_f32_e32 v24, v31, v24
  1064: v_cndmask_b32_e64 v21, 0, 1.0, s[2:3]
  106c: v_cmp_lt_f32_e64 s[2:3], 0.5, v26
  1074: v_add_f32_e32 v21, v21, v29
  1078: v_cndmask_b32_e64 v26, 0, 1.0, s[2:3]
  1080: v_cvt_u32_f32_e32 v21, v21
  1084: v_add_f32_e32 v26, v26, v30
  1088: v_cvt_u32_f32_e32 v26, v26
  108c: s_waitcnt lgkmcnt(0)
  1090: image_load v[29:32], [v21,v26], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  109c: s_waitcnt vmcnt(0)
  10a0: v_mul_legacy_f32_e32 v21, 0x437f0000, v29            ; 0x437f0000=255f
  10a8: v_mul_legacy_f32_e32 v26, 0x437f0000, v30            ; 0x437f0000=255f
  10b0: v_mul_legacy_f32_e32 v29, 0x437f0000, v31            ; 0x437f0000=255f
  10b8: v_cvt_u32_f32_e32 v21, v21
  10bc: v_cvt_u32_f32_e32 v26, v26
  10c0: v_lshl_or_b32 v21, v26, 8, v21
  10c8: v_cvt_u32_f32_e32 v26, v29
  10cc: v_lshl_or_b32 v26, v26, 16, v21
  10d4: v_and_b32_e32 v21, 0xfff, v21
  10dc: v_bfe_u32 v26, v26, 12, 12
  10e4: v_cvt_f32_u32_e32 v21, v21
  10e8: v_cvt_f32_u32_e32 v26, v26
  10ec: v_fma_f32 v21, 0x3a000801, v21, -1.0                 ; 0x3a000801=0.0004884005f
  10f8: v_fma_f32 v26, 0x3a000801, v26, -1.0                 ; 0x3a000801=0.0004884005f
  1104: v_sub_f32_e64 v29, 1.0, |v21|
  110c: v_cmp_le_f32_e64 s[2:3], 0, v21
  1114: v_cmp_le_f32_e64 s[6:7], 0, v26
  111c: v_sub_f32_e64 v29, v29, |v26|
  1124: v_max_f32_e64 v30, -v29, -v29 clamp
  112c: v_cndmask_b32_e64 v31, v30, -v30, s[2:3]
  1134: v_cndmask_b32_e64 v30, v30, -v30, s[6:7]
  113c: s_mov_b32 s2, 0xc2480000                             ; 0xc2480000=-50f
  1144: v_cmp_lt_f32_e64 s[6:7], 0, v28
  114c: v_cmp_class_f32_e64 s[2:3], s2, 0x204
  1158: v_add_f32_e32 v21, v31, v21
  115c: v_add_f32_e32 v26, v30, v26
  1160: v_mul_legacy_f32_e32 v30, v26, v26
  1164: v_fmac_f32_e32 v30, v21, v21
  1168: v_fmac_f32_e32 v30, v29, v29
  116c: v_rsq_f32_e32 v30, v30
  1170: v_mul_legacy_f32_e32 v26, v26, v30
  1174: v_mul_legacy_f32_e32 v21, v21, v30
  1178: v_mul_legacy_f32_e32 v29, v30, v29
  117c: v_mul_legacy_f32_e32 v30, 0x437f0000, v32            ; 0x437f0000=255f
  1184: v_mul_legacy_f32_e32 v6, v6, v26
  1188: v_cvt_u32_f32_e32 v30, v30
  118c: v_fmac_f32_e32 v6, v20, v21
  1190: v_and_b32_e32 v30, 63, v30
  1194: v_fmac_f32_e32 v6, v19, v29
  1198: v_mov_b32_e32 v19, 0x42480000                        ; 0x42480000=50f
  11a0: v_cvt_f32_ubyte0_e32 v30, v30
  11a4: v_add_f32_e32 v6, 0xbf7d70a4, v6                     ; 0xbf7d70a4=-0.99f
  11ac: v_cndmask_b32_e64 v21, 0xc2480000, v19, s[2:3]       ; 0xc2480000=-50f
  11b8: v_cmp_lt_f32_e64 s[2:3], 0, v25
  11c0: v_fma_f32 v30, 0x3c820821, v30, s45 clamp            ; 0x3c820821=0.01587302f
  11cc: v_mul_legacy_f32_e64 v6, 0x42c8000d, v6 clamp        ; 0x42c8000d=100.0001f
  11d8: s_or_b64 s[6:7], s[2:3], s[6:7]
  11dc: v_sub_f32_e32 v7, v7, v30
  11e0: v_cmp_lt_f32_e64 s[2:3], 0, v27
  11e8: v_add_f32_e64 v7, 0xbca3d70a, |v7|                   ; 0xbca3d70a=-0.02f
  11f4: s_or_b64 s[6:7], s[6:7], s[2:3]
  11f8: v_cmp_lt_f32_e64 s[2:3], 0, v24
  1200: v_mul_legacy_f32_e64 v7, v21, v7 clamp
  1208: s_or_b64 s[2:3], s[6:7], s[2:3]
  120c: v_mul_legacy_f32_e32 v26, v7, v6
  1210: s_and_saveexec_b64 s[2:3], s[2:3]
  1214: v_add_f32_e32 v6, v28, v25
  1218: v_add_f32_e32 v6, v6, v27
  121c: v_add_f32_e32 v6, v6, v24
  1220: v_rcp_f32_e32 v6, v6
  1224: v_mul_legacy_f32_e32 v25, v25, v6
  1228: v_mul_legacy_f32_e32 v28, v28, v6
  122c: v_mul_legacy_f32_e32 v27, v27, v6
  1230: v_mul_legacy_f32_e32 v24, v24, v6
L_1234:
  1234: s_mov_b64 exec, s[16:17]
  1238: v_cmp_lt_f32_e64 s[6:7], 0, v25
  1240: v_cmp_lt_f32_e64 s[10:11], 0, v28
  1248: v_mov_b32_e32 v6, 0
  124c: v_cmp_lt_f32_e64 s[8:9], 0, v27
  1254: v_cmp_lt_f32_e64 s[2:3], 0, v24
  125c: v_mov_b32_e32 v20, 0
  1260: s_or_b64 s[6:7], s[6:7], s[10:11]
  1264: v_mov_b32_e32 v7, v6
  1268: v_mov_b32_e32 v19, v6
  126c: s_or_b64 s[6:7], s[6:7], s[8:9]
  1270: s_or_b64 s[2:3], s[6:7], s[2:3]
  1274: s_and_saveexec_b64 s[20:21], s[2:3]
  1278: s_cbranch_execz 0x7c                                 ; -> L_146c
  127c: s_load_dwordx4 s[12:15], s[4:5], 0x440
  1284: s_load_dwordx8 s[4:11], s[64:65], 0x120
  128c: s_mov_b32 s19, 0
  1290: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1298: s_mov_b32 s17, 0xc00000
  12a0: s_movk_i32 s16, 0x92
  12a4: s_waitcnt lgkmcnt(0)
  12a8: image_gather4_lz v[29:32], [v22,v23], s[4:11], s[16:19] dmask:0x2 dim:SQ_RSRC_IMG_2D
  12b4: image_gather4_lz v[33:36], [v22,v23], s[4:11], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  12c0: image_gather4_lz v[19:22], [v22,v23], s[4:11], s[16:19] dmask:0x4 dim:SQ_RSRC_IMG_2D
  12cc: v_nop
  12d0: s_buffer_load_dword s8, s[12:15], null
  12d8: s_waitcnt vmcnt(1)
  12dc: v_add_f32_e32 v6, v30, v34
  12e0: v_add_f32_e32 v7, v29, v33
  12e4: s_waitcnt vmcnt(0)
  12e8: v_add_f32_e32 v6, v6, v20
  12ec: v_add_f32_e32 v7, v7, v19
  12f0: v_cmp_lt_f32_e64 s[2:3], 0, v6
  12f8: v_add_f32_e32 v6, v32, v36
  12fc: v_cndmask_b32_e64 v23, 0, 1.0, s[2:3]
  1304: v_cmp_lt_f32_e64 s[2:3], 0, v7
  130c: v_add_f32_e32 v7, v31, v35
  1310: v_add_f32_e32 v6, v6, v22
  1314: v_mul_legacy_f32_e32 v23, v23, v28
  1318: v_cndmask_b32_e64 v37, 0, 1.0, s[2:3]
  1320: v_cmp_lt_f32_e64 s[2:3], 0, v6
  1328: v_add_f32_e32 v6, v7, v21
  132c: v_mul_legacy_f32_e32 v28, v30, v23
  1330: v_mul_legacy_f32_e32 v30, v34, v23
  1334: v_mul_legacy_f32_e32 v34, v37, v25
  1338: v_cndmask_b32_e64 v7, 0, 1.0, s[2:3]
  1340: v_mul_legacy_f32_e32 v20, v20, v23
  1344: v_cmp_lt_f32_e64 s[2:3], 0, v6
  134c: v_fmac_f32_e32 v23, v37, v25
  1350: v_fmac_f32_e32 v30, v33, v34
  1354: v_mul_legacy_f32_e32 v7, v7, v24
  1358: v_fmac_f32_e32 v28, v29, v34
  135c: v_fmac_f32_e32 v20, v19, v34
  1360: v_cndmask_b32_e64 v6, 0, 1.0, s[2:3]
  1368: v_fmac_f32_e32 v30, v36, v7
  136c: v_fmac_f32_e32 v28, v32, v7
  1370: v_fmac_f32_e32 v20, v22, v7
  1374: v_fmac_f32_e32 v7, v6, v27
  1378: v_mul_legacy_f32_e32 v6, v6, v27
  137c: v_add_f32_e32 v7, v23, v7
  1380: v_fmac_f32_e32 v28, v31, v6
  1384: v_fmac_f32_e32 v30, v35, v6
  1388: v_fmac_f32_e32 v20, v21, v6
  138c: v_rcp_f32_e32 v19, v7
  1390: v_cmp_lt_f32_e64 s[2:3], 0, v7
  1398: v_mul_legacy_f32_e32 v7, v28, v19
  139c: v_mul_legacy_f32_e32 v23, v30, v19
  13a0: v_mul_legacy_f32_e32 v19, v20, v19
  13a4: v_cndmask_b32_e64 v7, v28, v7, s[2:3]
  13ac: v_cndmask_b32_e64 v21, v30, v23, s[2:3]
  13b4: v_cndmask_b32_e64 v22, v20, v19, s[2:3]
  13bc: v_mov_b32_e32 v20, 0
  13c0: s_waitcnt lgkmcnt(0)
  13c4: v_mul_legacy_f32_e32 v7, s8, v7
  13c8: v_mul_legacy_f32_e32 v19, s8, v21
  13cc: v_mul_legacy_f32_e32 v6, s8, v22
  13d0: v_cmp_lg_f32_e64 s[2:3], 0, v7
  13d8: v_cmp_lg_f32_e64 s[4:5], 0, v19
  13e0: v_cmp_lg_f32_e64 s[6:7], 0, v6
  13e8: s_or_b64 s[2:3], s[4:5], s[2:3]
  13ec: s_or_b64 s[2:3], s[6:7], s[2:3]
  13f0: s_and_saveexec_b64 s[2:3], s[2:3]
  13f4: s_cbranch_execz 29                                   ; -> L_146c
  13f8: v_mul_legacy_f32_e32 v20, 0x3f372474, v7             ; 0x3f372474=0.7154f
  1400: v_add_f32_e32 v23, v22, v21
  1404: v_sub_f32_e64 v21, v21, v22 div:2
  140c: v_fmac_f32_e32 v20, 0x3e59999a, v19                  ; 0x3e59999a=0.2125f
  1414: v_mul_legacy_f32_e32 v22, s8, v23
  1418: v_mul_legacy_f32_e32 v21, s8, v21
  141c: v_fmac_f32_e32 v20, 0x3d93a92a, v6                   ; 0x3d93a92a=0.0721f
  1424: v_fma_f32 v20, v20, v0, 1.0
  142c: v_rcp_f32_e32 v20, v20
  1430: v_mul_legacy_f32_e32 v19, v20, v19
  1434: v_mul_legacy_f32_e32 v7, v20, v7
  1438: v_mul_legacy_f32_e32 v24, v20, v6
  143c: v_mul_legacy_f32_e32 v22, v20, v22
  1440: v_mul_legacy_f32_e32 v23, 0x3e800000, v19            ; 0x3e800000=0.25f
  1448: v_mul_legacy_f32_e32 v19, 0.5, v7
  144c: v_fma_f32 v6, v7, 0.5, -v23
  1454: v_mul_legacy_f32_e32 v7, v21, v20
  1458: v_fmac_f32_e32 v19, 0x3e800000, v22                  ; 0x3e800000=0.25f
  1460: v_mov_b32_e32 v20, -1
  1464: v_fmac_f32_e32 v6, 0xbe800000, v24                   ; 0xbe800000=-0.25f
L_146c:
  146c: s_mov_b64 exec, s[20:21]
  1470: s_mov_b64 s[2:3], exec
  1474: v_cmpx_eq_u32_e32 -1, v20
  1478: s_cbranch_execz 85                                   ; -> L_15d0
  147c: s_buffer_load_dword s4, s[52:55], 0x274
  1484: s_waitcnt lgkmcnt(0)
  1488: s_cmp_eq_u32 s4, 0
  148c: s_cbranch_scc1 80                                    ; -> L_15d0
  1490: s_buffer_load_dword s5, s[52:55], 0x80
  1498: s_buffer_load_dword s4, s[52:55], 0xa0
  14a0: v_add_f32_e32 v21, 1.0, v26
  14a4: v_sub_f32_e32 v23, v19, v9
  14a8: v_fma_f32 v22, v26, 2.0, 2.0
  14b0: v_fma_f32 v23, -v21, v16, |v23|
  14b8: v_sub_f32_e32 v21, v22, v21
  14bc: v_mul_legacy_f32_e32 v21, v21, v16
  14c0: v_rcp_f32_e32 v21, v21
  14c4: s_waitcnt lgkmcnt(0)
  14c8: s_min_i32 s5, s5, 31
  14cc: s_add_i32 s6, s5, -1
  14d0: s_and_b32 s6, s6, 31
  14d4: s_lshl_b32 s6, 1, s6
  14d8: s_min_i32 s5, s5, s6
  14dc: v_mad_legacy_f32 v21, -v23, v21, 1.0 clamp
  14e4: v_cvt_f32_i32_e32 v20, s5
  14e8: s_cmp_eq_u32 s4, 0
  14ec: v_rcp_iflag_f32_e32 v20, v20
  14f0: v_sub_f32_e32 v20, 1.0, v20
  14f4: v_mul_legacy_f32_e32 v20, v21, v20
  14f8: v_max_f32_e32 v20, 0x3e800000, v20                   ; 0x3e800000=0.25f
  1500: v_cndmask_b32_e64 v20, 0x3f7ae148, v20, s[0:1]       ; 0x3f7ae148=0.98f
  150c: s_cbranch_scc1 39                                    ; -> L_15ac
  1510: v_sub_f32_e32 v4, v14, v4
  1514: s_buffer_load_dword s0, s[52:55], 0x88
  151c: v_sub_f32_e32 v5, v15, v5
  1520: v_mul_legacy_f32_e32 v4, v4, v4
  1524: v_fmac_f32_e32 v4, v5, v5
  1528: v_sqrt_f32_e32 v4, v4
  152c: s_waitcnt lgkmcnt(0)
  1530: v_fma_f32 v5, s0, v18, v8
  1538: v_fma_f32 v14, s0, v17, v10
  1540: v_fma_f32 v22, s0, v16, v9
  1548: v_fmac_f32_e64 v9, -s0, v16
  1550: v_fmac_f32_e64 v8, -s0, v18
  1558: v_fmac_f32_e64 v10, -s0, v17
  1560: v_mad_legacy_f32 v4, 0x42480000, -v4, 1.0 clamp      ; 0x42480000=50f
  156c: v_med3_f32 v9, v19, v9, v22
  1574: v_med3_f32 v5, v6, v8, v5
  157c: v_med3_f32 v14, v7, v10, v14
  1584: v_mul_legacy_f32_e32 v4, v4, v21
  1588: v_sub_f32_e32 v10, v19, v9
  158c: v_sub_f32_e32 v6, v6, v5
  1590: v_sub_f32_e32 v7, v7, v14
  1594: v_fmac_f32_e32 v9, v4, v10
  1598: v_fmac_f32_e32 v5, v6, v4
  159c: v_fmac_f32_e32 v14, v7, v4
  15a0: v_mov_b32_e32 v19, v9
  15a4: v_mov_b32_e32 v6, v5
  15a8: v_mov_b32_e32 v7, v14
L_15ac:
  15ac: v_sub_f32_e32 v15, v6, v13
  15b0: v_sub_f32_e32 v5, v7, v12
  15b4: v_sub_f32_e32 v6, v19, v11
  15b8: v_fmac_f32_e32 v13, v15, v20
  15bc: v_fmac_f32_e32 v12, v5, v20
  15c0: v_fmac_f32_e32 v11, v6, v20
  15c4: v_mov_b32_e32 v8, v13
  15c8: v_mov_b32_e32 v10, v12
  15cc: v_mov_b32_e32 v9, v11
L_15d0:
  15d0: s_mov_b64 exec, s[2:3]
  15d4: s_buffer_load_dword s4, s[52:55], 0x2a0
  15dc: v_cmp_nlt_f32_e64 s[0:1], 0, v1
  15e4: s_or_b64 s[2:3], vcc, s[0:1]
  15e8: s_waitcnt lgkmcnt(0)
  15ec: s_cmp_eq_u32 s4, 0
  15f0: s_cselect_b64 s[0:1], exec, 0
  15f4: s_and_saveexec_b64 s[2:3], s[2:3]
  15f8: s_cbranch_execz 39                                   ; -> L_1698
  15fc: s_and_b64 vcc, exec, s[0:1]
  1600: s_cbranch_vccnz 31                                   ; -> L_1680
  1604: v_med3_f32 v0, 0, 0, 0x477f8000                      ; 0x477f8000=65408f
  1610: v_max3_f32 v1, 0x37800000, v0, v0                    ; 0x37800000=1.525879e-05f
  161c: v_max_f32_e32 v1, v1, v0
  1620: v_readfirstlane_b32 s4, v1
  1624: s_add_i32 s4, s4, 0x7804000
  162c: s_and_b32 s5, s4, 0x7f800000
  1634: v_add_f32_e32 v0, s5, v0
  1638: s_lshl_b32 s5, s5, 4
  163c: s_add_i32 s5, s5, 0x10000000                         ; 0x10000000=f16(0,0.00048828)
  1644: v_readfirstlane_b32 s4, v0
  1648: s_lshl_b32 s7, s4, 18
  164c: s_lshl_b32 s6, s4, 9
  1650: s_or_b32 s5, s7, s5
  1654: s_and_b32 s4, s4, 0x1ff
  165c: s_or_b32 s5, s5, s6
  1660: s_or_b32 s4, s5, s4
  1664: v_mov_b32_e32 v4, s4
  1668: v_mov_b32_e32 v5, s4
  166c: v_mov_b32_e32 v6, s4
  1670: v_mov_b32_e32 v7, s4
  1674: image_store v[4:7], v[2:3], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  167c: s_branch 6                                           ; -> L_1698
L_1680:
  1680: v_mov_b32_e32 v4, 0
  1684: v_mov_b32_e32 v5, 0
  1688: v_mov_b32_e32 v6, 0
  168c: v_mov_b32_e32 v7, 0
  1690: image_store v[4:7], v[2:3], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1698:
  1698: s_andn2_b64 exec, s[2:3], exec
  169c: s_cbranch_execz 64                                   ; -> L_17a0
  16a0: v_add_f32_e32 v1, v10, v9
  16a4: v_add_f32_e32 v4, v8, v9
  16a8: v_sub_f32_e32 v5, v9, v10
  16ac: s_buffer_load_dword s2, s[48:51], 4
  16b4: s_and_b64 vcc, exec, s[0:1]
  16b8: v_sub_f32_e32 v1, v1, v8
  16bc: v_mul_legacy_f32_e32 v6, 0x3f372474, v4              ; 0x3f372474=0.7154f
  16c4: v_sub_f32_e32 v5, v5, v8
  16c8: v_fmac_f32_e32 v6, 0x3e59999a, v1                    ; 0x3e59999a=0.2125f
  16d0: v_fmac_f32_e32 v6, 0x3d93a92a, v5                    ; 0x3d93a92a=0.0721f
  16d8: v_fma_f32 v0, -v6, v0, 1.0
  16e0: v_rcp_f32_e32 v7, v0
  16e4: v_mul_legacy_f32_e32 v1, v7, v1
  16e8: v_mul_legacy_f32_e32 v6, v7, v4
  16ec: v_mul_legacy_f32_e32 v0, v7, v5
  16f0: s_waitcnt lgkmcnt(0)
  16f4: v_mul_legacy_f32_e32 v4, s2, v1
  16f8: v_mul_legacy_f32_e32 v5, s2, v6
  16fc: v_mul_legacy_f32_e32 v6, s2, v0
  1700: s_cbranch_vccnz 36                                   ; -> L_1794
  1704: v_med3_f32 v0, v4, 0, 0x477f8000                     ; 0x477f8000=65408f
  1710: v_med3_f32 v1, v5, 0, 0x477f8000                     ; 0x477f8000=65408f
  171c: v_med3_f32 v4, v6, 0, 0x477f8000                     ; 0x477f8000=65408f
  1728: v_max3_f32 v5, 0x37800000, v0, v1                    ; 0x37800000=1.525879e-05f
  1734: v_max_f32_e32 v5, v5, v4
  1738: v_add_nc_u32_e32 v5, 0x7804000, v5
  1740: v_and_b32_e32 v7, 0x7f800000, v5
  1748: v_add_f32_e32 v1, v7, v1
  174c: v_add_f32_e32 v4, v7, v4
  1750: v_lshl_add_u32 v6, v7, 4, 0x10000000                 ; 0x10000000=f16(0,0.00048828)
  175c: v_add_f32_e32 v0, v7, v0
  1760: v_lshlrev_b32_e32 v1, 9, v1
  1764: v_lshl_or_b32 v4, v4, 18, v6
  176c: v_and_b32_e32 v7, 0x1ff, v0
  1774: v_or3_b32 v4, v4, v1, v7
  177c: v_mov_b32_e32 v5, v4
  1780: v_mov_b32_e32 v6, v4
  1784: v_mov_b32_e32 v7, v4
  1788: image_store v[4:7], v[2:3], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1790: s_endpgm
L_1794:
  1794: v_mov_b32_e32 v7, 0
  1798: image_store v[4:7], v[2:3], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_17a0:
  17a0: s_endpgm
  17a4: s_endpgm

; === EMBEDDED CONSTANT POOL (32 bytes / 8 dwords) ===
;   +0000: 0x00000000 0x00000001 0x00000001 0x00000000  | f32:          0 1.4013e-45 1.4013e-45          0
;   +0010: 0x00000001 0x00000001 0x00000000 0x00000000  | f32: 1.4013e-45 1.4013e-45          0          0
