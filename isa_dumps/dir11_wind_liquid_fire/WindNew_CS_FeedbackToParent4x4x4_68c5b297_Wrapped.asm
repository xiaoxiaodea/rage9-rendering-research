; ============================================================================
; SHADER: WindNew:CS_FeedbackToParent4x4x4_68c5b297_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x3bc (596B, header) | INSNS: 102 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=151 stride=312 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=154 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 12 stride=4 dw=8
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=503 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=87 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=86 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=138 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=20 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=12 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=151 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=154 tbl_off=0x008
;   slot= 2 type=constants      sgpr=s6..s8 base_reg=503 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s9..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s4, s5
  0008: s_mov_b32 s5, 0
  000c: s_add_i32 s8, s8, s12
  0010: s_load_dwordx4 s[0:3], s[4:5], null
  0018: s_load_dwordx8 s[16:23], s[4:5], 32
  0020: s_add_i32 s9, s7, s11
  0024: s_add_i32 s10, s6, s10
  0028: v_cvt_f32_u32_e32 v6, s9
  002c: v_cvt_f32_u32_e32 v5, s10
  0030: v_cvt_f32_u32_e32 v7, s8
  0034: v_cvt_f32_u32_e32 v8, v2
  0038: v_cvt_f32_u32_e32 v9, v1
  003c: v_cvt_f32_u32_e32 v10, v0
  0040: v_lshlrev_b32_e32 v1, 2, v1
  0044: v_lshlrev_b32_e32 v2, 4, v2
  0048: v_add3_u32 v0, v2, v1, v0
  0050: s_waitcnt lgkmcnt(0)
  0054: s_buffer_load_dword s13, s[0:3], 72
  005c: s_buffer_load_dwordx4 s[24:27], s[0:3], 36
  0064: s_buffer_load_dwordx2 s[14:15], s[0:3], 0xa8
  006c: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x84
  0074: s_waitcnt lgkmcnt(0)
  0078: v_fma_f32 v7, s13, v7, s26
  0080: v_fma_f32 v6, s13, v6, s25
  0088: v_fma_f32 v5, s13, v5, s24
  0090: v_fmac_f32_e32 v7, s14, v8
  0094: v_fmac_f32_e32 v6, s14, v9
  0098: v_fmac_f32_e32 v5, s14, v10
  009c: v_fmac_f32_e64 v7, s14, 0.5
  00a4: v_fmac_f32_e64 v6, s14, 0.5
  00ac: v_fmac_f32_e64 v5, s14, 0.5
  00b4: v_subrev_f32_e32 v7, s2, v7
  00b8: v_subrev_f32_e32 v6, s1, v6
  00bc: v_subrev_f32_e32 v5, s0, v5
  00c0: v_mul_legacy_f32_e32 v7, s15, v7
  00c4: v_mul_legacy_f32_e32 v6, s15, v6
  00c8: v_mul_legacy_f32_e32 v5, s15, v5
  00cc: v_floor_f32_e32 v7, v7
  00d0: v_floor_f32_e32 v6, v6
  00d4: v_floor_f32_e32 v5, v5
  00d8: v_cvt_i32_f32_e32 v7, v7
  00dc: v_cvt_i32_f32_e32 v6, v6
  00e0: v_cvt_i32_f32_e32 v5, v5
  00e4: image_load v[5:7], v[5:7], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_3D unorm
  00ec: s_waitcnt vmcnt(0)
  00f0: v_mov_b32_e32 v1, v5
  00f4: s_or_saveexec_b64 s[0:1], -1
  00f8: v_cndmask_b32_e64 v3, 0, v1, s[0:1]
  0100: v_add_f32_dpp v3, v3, v3 dpp8:[1,0,3,2,5,4,7,6]
  0108: v_add_f32_dpp v3, v3, v3 dpp8:[2,2,0,0,6,6,4,4]
  0110: v_add_f32_dpp v3, v3, v3 dpp8:[4,4,4,4,0,0,0,0]
  0118: v_add_f32_dpp v3, v3, v3 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0120: v_permlanex16_b32 v4, v3, 0, 0
  0128: v_add_f32_e32 v3, v4, v3
  012c: v_readlane_b32 s2, v3, 32
  0134: v_add_f32_e32 v3, s2, v3
  0138: v_readlane_b32 s11, v3, 0
  0140: s_mov_b64 exec, s[0:1]
  0144: v_mov_b32_e32 v1, v6
  0148: s_or_saveexec_b64 s[0:1], -1
  014c: v_cndmask_b32_e64 v3, 0, v1, s[0:1]
  0154: v_add_f32_dpp v3, v3, v3 dpp8:[1,0,3,2,5,4,7,6]
  015c: v_add_f32_dpp v3, v3, v3 dpp8:[2,2,0,0,6,6,4,4]
  0164: v_add_f32_dpp v3, v3, v3 dpp8:[4,4,4,4,0,0,0,0]
  016c: v_add_f32_dpp v3, v3, v3 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0174: v_permlanex16_b32 v4, v3, 0, 0
  017c: v_add_f32_e32 v3, v4, v3
  0180: v_readlane_b32 s2, v3, 32
  0188: v_add_f32_e32 v3, s2, v3
  018c: v_readlane_b32 s12, v3, 0
  0194: s_mov_b64 exec, s[0:1]
  0198: v_mov_b32_e32 v1, v7
  019c: s_or_saveexec_b64 s[0:1], -1
  01a0: v_cndmask_b32_e64 v3, 0, v1, s[0:1]
  01a8: v_add_f32_dpp v3, v3, v3 dpp8:[1,0,3,2,5,4,7,6]
  01b0: v_add_f32_dpp v3, v3, v3 dpp8:[2,2,0,0,6,6,4,4]
  01b8: v_add_f32_dpp v3, v3, v3 dpp8:[4,4,4,4,0,0,0,0]
  01c0: v_add_f32_dpp v3, v3, v3 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  01c8: v_permlanex16_b32 v4, v3, 0, 0
  01d0: v_add_f32_e32 v3, v4, v3
  01d4: v_readlane_b32 s2, v3, 32
  01dc: v_add_f32_e32 v3, s2, v3
  01e0: v_readlane_b32 s13, v3, 0
  01e8: s_mov_b64 exec, s[0:1]
  01ec: v_cmpx_eq_u32_e32 0, v0
  01f0: s_cbranch_execz 1                                    ; -> L_01f8
  01f4: s_branch 2                                           ; -> L_0200
L_01f8:
  01f8: s_endpgm
  01fc: s_nop 0
L_0200:
  0200: s_load_dwordx8 s[0:7], s[4:5], 64
  0208: v_mov_b32_e32 v0, s10
  020c: v_mov_b32_e32 v1, s9
  0210: v_mov_b32_e32 v2, s8
  0214: v_mul_legacy_f32_e64 v7, 0x3c800000, s13             ; 0x3c800000=0.015625f
  0220: v_mul_legacy_f32_e64 v6, 0x3c800000, s12             ; 0x3c800000=0.015625f
  022c: v_mul_legacy_f32_e64 v5, 0x3c800000, s11             ; 0x3c800000=0.015625f
  0238: s_waitcnt lgkmcnt(0)
  023c: image_load v8, v[0:2], s[0:7] dmask:0x8 dim:SQ_RSRC_IMG_3D unorm
  0244: s_waitcnt vmcnt(0)
  0248: image_store v[5:8], v[0:2], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  0250: s_endpgm
