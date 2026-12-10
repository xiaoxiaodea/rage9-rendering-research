; ============================================================================
; SHADER: depth_pyramid:CS_InitDepthPyramid2x2_e4231698_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x358 (496B, header) | INSNS: 91 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   sampler root=immediate_sampler slot= 1 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 73 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  8 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=  6 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=  9 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=  7 stride=4 dw=8
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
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
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=72 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=73 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=6 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=7 tbl_off=0x028
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s20, s5
  0008: s_mov_b32 s21, 0
  000c: v_lshl_add_u32 v0, s10, 3, v0
  0014: v_lshl_add_u32 v1, s11, 3, v1
  001c: s_load_dwordx8 s[12:19], s[20:21], 32
  0024: s_movk_i32 s24, 0x92
  0028: s_mov_b32 s25, 0xc00000
  0030: v_cvt_f32_u32_e32 v2, v0
  0034: v_cvt_f32_u32_e32 v3, v1
  0038: s_brev_b32 s26, 40
  003c: s_mov_b32 s27, 0
  0040: v_mul_legacy_f32_e32 v2, s6, v2
  0044: v_mul_legacy_f32_e32 v3, s7, v3
  0048: s_load_dwordx8 s[0:7], s[20:21], 96
  0050: v_fma_f32 v4, 0.5, s8, v2
  0058: v_fma_f32 v5, 0.5, s9, v3
  0060: v_fmac_f32_e64 v2, 0x3fc00000, s8                    ; 0x3fc00000=1.5f
  006c: v_fmac_f32_e64 v3, 0x3fc00000, s9                    ; 0x3fc00000=1.5f
  0078: s_mov_b64 s[8:9], exec
  007c: s_waitcnt lgkmcnt(0)
  0080: image_sample_lz v6, v[4:5], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0088: image_sample_lz v5, [v2,v5], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0094: image_sample_lz v4, [v4,v3], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  00a0: image_sample_lz v2, v[2:3], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  00a8: s_waitcnt vmcnt(2)
  00ac: v_min_f32_e32 v3, v6, v5
  00b0: s_waitcnt vmcnt(0)
  00b4: v_min3_f32 v4, v3, v4, v2
  00bc: ds_swizzle_b32 v2, v4 offset:swizzle(SWAP,8)
  00c4: v_mov_b32_e32 v5, v4
  00c8: v_mov_b32_e32 v6, v4
  00cc: v_mov_b32_e32 v7, v4
  00d0: image_store v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00d8: s_waitcnt lgkmcnt(0)
  00dc: v_min_f32_e32 v3, v4, v2
  00e0: v_mbcnt_lo_u32_b32 v2, -1, 0
  00e8: ds_swizzle_b32 v8, v3 offset:swizzle(SWAP,1)
  00f0: v_mbcnt_hi_u32_b32 v2, -1, v2
  00f8: v_and_b32_e32 v9, 9, v2
  00fc: s_waitcnt lgkmcnt(0)
  0100: v_min_f32_e32 v3, v3, v8
  0104: v_cmpx_eq_u32_e32 0, v9
  0108: s_cbranch_execz 10                                   ; -> L_0134
  010c: s_load_dwordx8 s[0:7], s[20:21], 0xa0
  0114: v_mov_b32_e32 v6, v3
  0118: v_mov_b32_e32 v5, v3
  011c: v_mov_b32_e32 v4, v3
  0120: v_lshrrev_b32_e32 v8, 1, v1
  0124: v_lshrrev_b32_e32 v7, 1, v0
  0128: s_waitcnt lgkmcnt(0)
  012c: image_store v[3:6], v[7:8], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0134:
  0134: s_mov_b64 exec, s[8:9]
  0138: ds_swizzle_b32 v4, v3 offset:swizzle(SWAP,16)
  0140: v_and_b32_e32 v5, 27, v2
  0144: s_mov_b64 s[8:9], exec
  0148: s_waitcnt lgkmcnt(0)
  014c: v_min_f32_e32 v3, v3, v4
  0150: ds_swizzle_b32 v4, v3 offset:swizzle(SWAP,2)
  0158: s_waitcnt lgkmcnt(0)
  015c: v_min_f32_e32 v3, v3, v4
  0160: v_cmpx_eq_u32_e32 0, v5
  0164: s_cbranch_execz 10                                   ; -> L_0190
  0168: s_load_dwordx8 s[0:7], s[20:21], 64
  0170: v_mov_b32_e32 v6, v3
  0174: v_mov_b32_e32 v5, v3
  0178: v_mov_b32_e32 v4, v3
  017c: v_lshrrev_b32_e32 v8, 2, v1
  0180: v_lshrrev_b32_e32 v7, 2, v0
  0184: s_waitcnt lgkmcnt(0)
  0188: image_store v[3:6], v[7:8], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0190:
  0190: s_mov_b64 exec, s[8:9]
  0194: ds_swizzle_b32 v4, v3 offset:swizzle(SWAP,4)
  019c: s_waitcnt lgkmcnt(0)
  01a0: v_min_f32_e32 v3, v3, v4
  01a4: v_readlane_b32 s8, v3, 32
  01ac: v_cmpx_eq_u32_e32 0, v2
  01b0: s_cbranch_execz 1                                    ; -> L_01b8
  01b4: s_branch 2                                           ; -> L_01c0
L_01b8:
  01b8: s_endpgm
  01bc: s_nop 0
L_01c0:
  01c0: s_load_dwordx8 s[0:7], s[20:21], 0x80
  01c8: v_min_f32_e32 v2, s8, v3
  01cc: v_lshrrev_b32_e32 v1, 3, v1
  01d0: v_lshrrev_b32_e32 v0, 3, v0
  01d4: v_mov_b32_e32 v5, v2
  01d8: v_mov_b32_e32 v4, v2
  01dc: v_mov_b32_e32 v3, v2
  01e0: s_waitcnt lgkmcnt(0)
  01e4: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01ec: s_endpgm
