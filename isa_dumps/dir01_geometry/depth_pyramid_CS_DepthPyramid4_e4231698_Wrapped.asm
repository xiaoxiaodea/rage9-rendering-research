; ============================================================================
; SHADER: depth_pyramid:CS_DepthPyramid4_e4231698_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x318 (432B, header) | INSNS: 86 | BAD: 0 | CONST_POOL: 0B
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
  0004: s_mov_b32 s16, s5
  0008: s_mov_b32 s17, 0
  000c: v_lshl_add_u32 v0, s10, 3, v0
  0014: v_lshl_add_u32 v1, s11, 3, v1
  001c: s_load_dwordx8 s[8:15], s[16:17], 32
  0024: s_movk_i32 s0, 0x92
  0028: s_mov_b32 s1, 0xc00000
  0030: v_cvt_f32_u32_e32 v2, v0
  0034: v_cvt_f32_u32_e32 v3, v1
  0038: s_brev_b32 s2, 40
  003c: s_mov_b32 s3, 0
  0040: v_add_f32_e32 v2, 0.5, v2
  0044: v_add_f32_e32 v3, 0.5, v3
  0048: v_mul_legacy_f32_e32 v2, s6, v2
  004c: v_mul_legacy_f32_e32 v3, s7, v3
  0050: s_waitcnt lgkmcnt(0)
  0054: image_gather4_lz v[2:5], v[2:3], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  005c: v_nop
  0060: s_load_dwordx8 s[0:7], s[16:17], 96
  0068: s_mov_b64 s[8:9], exec
  006c: s_waitcnt vmcnt(0)
  0070: v_min_f32_e32 v4, v4, v5
  0074: v_min3_f32 v4, v2, v3, v4
  007c: ds_swizzle_b32 v2, v4 offset:swizzle(SWAP,8)
  0084: v_mov_b32_e32 v5, v4
  0088: v_mov_b32_e32 v6, v4
  008c: v_mov_b32_e32 v7, v4
  0090: s_waitcnt lgkmcnt(0)
  0094: image_store v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  009c: v_min_f32_e32 v3, v4, v2
  00a0: v_mbcnt_lo_u32_b32 v2, -1, 0
  00a8: ds_swizzle_b32 v8, v3 offset:swizzle(SWAP,1)
  00b0: v_mbcnt_hi_u32_b32 v2, -1, v2
  00b8: v_and_b32_e32 v9, 9, v2
  00bc: s_waitcnt lgkmcnt(0)
  00c0: v_min_f32_e32 v3, v3, v8
  00c4: v_cmpx_eq_u32_e32 0, v9
  00c8: s_cbranch_execz 10                                   ; -> L_00f4
  00cc: s_load_dwordx8 s[0:7], s[16:17], 0xa0
  00d4: v_mov_b32_e32 v6, v3
  00d8: v_mov_b32_e32 v5, v3
  00dc: v_mov_b32_e32 v4, v3
  00e0: v_lshrrev_b32_e32 v8, 1, v1
  00e4: v_lshrrev_b32_e32 v7, 1, v0
  00e8: s_waitcnt lgkmcnt(0)
  00ec: image_store v[3:6], v[7:8], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_00f4:
  00f4: s_mov_b64 exec, s[8:9]
  00f8: ds_swizzle_b32 v4, v3 offset:swizzle(SWAP,16)
  0100: v_and_b32_e32 v5, 27, v2
  0104: s_mov_b64 s[8:9], exec
  0108: s_waitcnt lgkmcnt(0)
  010c: v_min_f32_e32 v3, v3, v4
  0110: ds_swizzle_b32 v4, v3 offset:swizzle(SWAP,2)
  0118: s_waitcnt lgkmcnt(0)
  011c: v_min_f32_e32 v3, v3, v4
  0120: v_cmpx_eq_u32_e32 0, v5
  0124: s_cbranch_execz 10                                   ; -> L_0150
  0128: s_load_dwordx8 s[0:7], s[16:17], 64
  0130: v_mov_b32_e32 v6, v3
  0134: v_mov_b32_e32 v5, v3
  0138: v_mov_b32_e32 v4, v3
  013c: v_lshrrev_b32_e32 v8, 2, v1
  0140: v_lshrrev_b32_e32 v7, 2, v0
  0144: s_waitcnt lgkmcnt(0)
  0148: image_store v[3:6], v[7:8], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0150:
  0150: s_mov_b64 exec, s[8:9]
  0154: ds_swizzle_b32 v4, v3 offset:swizzle(SWAP,4)
  015c: s_waitcnt lgkmcnt(0)
  0160: v_min_f32_e32 v3, v3, v4
  0164: v_readlane_b32 s8, v3, 32
  016c: v_cmpx_eq_u32_e32 0, v2
  0170: s_cbranch_execz 1                                    ; -> L_0178
  0174: s_branch 2                                           ; -> L_0180
L_0178:
  0178: s_endpgm
  017c: s_nop 0
L_0180:
  0180: s_load_dwordx8 s[0:7], s[16:17], 0x80
  0188: v_min_f32_e32 v2, s8, v3
  018c: v_lshrrev_b32_e32 v1, 3, v1
  0190: v_lshrrev_b32_e32 v0, 3, v0
  0194: v_mov_b32_e32 v5, v2
  0198: v_mov_b32_e32 v4, v2
  019c: v_mov_b32_e32 v3, v2
  01a0: s_waitcnt lgkmcnt(0)
  01a4: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01ac: s_endpgm
