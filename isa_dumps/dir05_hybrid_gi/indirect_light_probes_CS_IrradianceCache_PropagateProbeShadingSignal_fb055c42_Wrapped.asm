; ============================================================================
; SHADER: indirect_light_probes:CS_IrradianceCache_PropagateProbeShadingSignal_fb055c42_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x2d8 (368B, header) | INSNS: 75 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=390 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 40 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  3 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=347 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=143 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=327 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=353 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=134 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=40 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=3 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=390 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s16, s5
  0008: s_mov_b32 s17, 0
  000c: v_lshl_add_u32 v0, s6, 2, v0
  0014: s_load_dwordx4 s[0:3], s[16:17], 64
  001c: v_lshl_add_u32 v1, s7, 2, v1
  0024: v_lshl_add_u32 v2, s8, 2, v2
  002c: s_waitcnt lgkmcnt(0)
  0030: s_buffer_load_dwordx4 s[12:15], s[0:3], 0x1f0
  0038: s_waitcnt lgkmcnt(0)
  003c: v_cmp_le_i32_e32 vcc, s12, v0
  0040: s_mov_b32 null, 0
  0044: v_cmp_le_i32_e64 s[0:1], s13, v1
  004c: v_cmp_le_i32_e64 s[2:3], s14, v2
  0054: s_or_b64 s[0:1], vcc, s[0:1]
  0058: s_or_b64 s[0:1], s[2:3], s[0:1]
  005c: s_xor_b64 s[0:1], s[0:1], -1
  0060: s_and_saveexec_b64 s[0:1], s[0:1]
  0064: s_cbranch_execz 65                                   ; -> L_016c
  0068: s_load_dwordx8 s[4:11], s[16:17], 32
  0070: v_or_b32_e32 v4, v1, v0
  0074: v_mov_b32_e32 v3, 0
  0078: s_mov_b64 s[2:3], exec
  007c: v_cmpx_lt_i32_e32 -1, v4
  0080: s_cbranch_execz 50                                   ; -> L_014c
  0084: s_ashr_i32 s0, s12, 31
  0088: v_ashrrev_i32_e32 v4, 31, v2
  008c: s_add_i32 s1, s12, s0
  0090: v_mov_b32_e32 v3, 0
  0094: s_xor_b32 s1, s1, s0
  0098: v_cvt_f32_u32_e32 v6, s1
  009c: v_add_nc_u32_e32 v5, v2, v4
  00a0: s_sub_i32 s14, 0, s1
  00a4: v_rcp_iflag_f32_e32 v6, v6
  00a8: v_xor_b32_e32 v5, v5, v4
  00ac: v_xor_b32_e32 v4, s0, v4
  00b0: v_mul_legacy_f32_e32 v6, 0x4f7ffffe, v6
  00b8: v_cvt_u32_f32_e32 v6, v6
  00bc: v_readfirstlane_b32 s13, v6
  00c0: s_mul_i32 s14, s14, s13
  00c4: s_mul_hi_u32 s14, s13, s14
  00c8: s_add_i32 s13, s13, s14
  00cc: v_mul_hi_u32 v6, v5, s13
  00d4: v_mul_lo_u32 v7, v6, s1
  00dc: v_sub_nc_u32_e32 v5, v5, v7
  00e0: v_subrev_nc_u32_e32 v7, s1, v5
  00e4: v_cmp_le_u32_e32 vcc, s1, v5
  00e8: v_cndmask_b32_e32 v5, v5, v7, vcc
  00ec: v_add_nc_u32_e32 v7, 1, v6
  00f0: v_cndmask_b32_e32 v6, v6, v7, vcc
  00f4: v_cmp_le_u32_e32 vcc, s1, v5
  00f8: v_add_nc_u32_e32 v7, 1, v6
  00fc: v_cndmask_b32_e32 v5, v6, v7, vcc
  0100: v_xor_b32_e32 v5, v5, v4
  0104: v_sub_nc_u32_e32 v4, v5, v4
  0108: v_add_nc_u32_e32 v5, 1, v4
  010c: v_mul_lo_u32 v4, s12, v4
  0114: v_mul_lo_u32 v5, s12, v5
  011c: v_cmp_lt_i32_e64 s[0:1], v2, v4
  0124: v_cmp_ge_i32_e32 vcc, v2, v5
  0128: s_and_b64 s[0:1], s[0:1], vcc
  012c: s_xor_b64 s[0:1], s[0:1], -1
  0130: s_and_saveexec_b64 s[0:1], s[0:1]
  0134: s_cbranch_execz 5                                    ; -> L_014c
  0138: s_load_dwordx8 s[12:19], s[16:17], null
  0140: s_waitcnt lgkmcnt(0)
  0144: image_load v3, v[0:2], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
L_014c:
  014c: s_mov_b64 exec, s[2:3]
  0150: s_waitcnt vmcnt(0)
  0154: v_mov_b32_e32 v4, v3
  0158: v_mov_b32_e32 v5, v3
  015c: v_mov_b32_e32 v6, v3
  0160: s_waitcnt lgkmcnt(0)
  0164: image_store v[3:6], v[0:2], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
L_016c:
  016c: s_endpgm
