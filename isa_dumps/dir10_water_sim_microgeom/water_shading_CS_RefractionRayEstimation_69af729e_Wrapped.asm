; ============================================================================
; SHADER: water_shading:CS_RefractionRayEstimation_69af729e_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x300 (408B, header) | INSNS: 78 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (8 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 13 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=422 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=412 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=413 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=410 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 53 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=19 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=158 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=377 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=61 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=45 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=116 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=43 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=115 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=422 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=412 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=413 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=13 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=53 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=410 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s20, s5
  0008: s_mov_b32 s21, 0
  000c: v_lshl_add_u32 v10, s7, 3, v1
  0014: s_load_dwordx4 s[28:31], s[20:21], 0xc0
  001c: v_lshl_add_u32 v9, s6, 3, v0
  0024: s_load_dwordx8 s[40:47], s[20:21], 96
  002c: s_movk_i32 s16, 0x92
  0030: v_cvt_f32_u32_e32 v3, v10
  0034: s_mov_b32 s17, 0xc00000
  003c: v_cvt_f32_u32_e32 v1, v9
  0040: v_add_f32_e32 v3, 0.5, v3
  0044: v_add_f32_e32 v1, 0.5, v1
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dwordx2 s[18:19], s[28:31], 72
  0054: s_load_dwordx8 s[8:15], s[20:21], 32
  005c: s_waitcnt lgkmcnt(0)
  0060: v_mul_f32_e32 v7, s18, v1
  0064: v_mul_f32_e32 v8, s19, v3
  0068: s_brev_b32 s18, 40
  006c: s_mov_b32 s19, 0
  0070: image_sample_lz v3, v[7:8], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0078: image_sample_lz v4, v[7:8], s[40:47], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0080: v_nop
  0084: s_load_dwordx8 s[4:11], s[20:21], 0xa0
  008c: s_waitcnt vmcnt(1)
  0090: v_cmp_eq_f32_e32 vcc, 0, v3
  0094: s_waitcnt vmcnt(0)
  0098: v_cmp_eq_f32_e64 s[0:1], 0, v4
  00a0: s_and_b64 s[0:1], s[0:1], vcc
  00a4: s_and_saveexec_b64 s[0:1], s[0:1]
  00a8: s_cbranch_execz 7                                    ; -> L_00c8
  00ac: v_mov_b32_e32 v3, 1.0
  00b0: v_mov_b32_e32 v4, 0
  00b4: v_mov_b32_e32 v5, 0
  00b8: v_mov_b32_e32 v6, 0
  00bc: s_waitcnt lgkmcnt(0)
  00c0: image_store v[3:6], v[9:10], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_00c8:
  00c8: s_andn2_b64 exec, s[0:1], exec
  00cc: s_cbranch_execz 49                                   ; -> L_0194
  00d0: s_load_dwordx4 s[0:3], s[20:21], null
  00d8: s_load_dwordx8 s[40:47], s[20:21], 0x80
  00e0: s_load_dwordx8 s[20:27], s[20:21], 64
  00e8: s_mov_b32 s35, 0
  00ec: s_brev_b32 s34, 40
  00f0: s_mov_b32 s33, 0xc00000
  00f8: s_movk_i32 s32, 0x92
  00fc: v_cmp_neq_f32_e32 vcc, 0, v4
  0100: s_waitcnt lgkmcnt(0)
  0104: s_buffer_load_dwordx2 s[0:1], s[0:3], 8
  010c: image_sample_lz v6, v[7:8], s[20:27], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0114: image_sample_lz v1, v[7:8], s[40:47], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  011c: s_waitcnt lgkmcnt(0)
  0120: v_add_f32_e64 v2, s1, 1.0
  0128: s_buffer_load_dword s1, s[28:31], 0x74
  0130: v_sub_f32_e32 v7, v2, v4
  0134: v_sub_f32_e32 v3, v2, v3
  0138: v_rcp_f32_e32 v7, v7
  013c: v_rcp_f32_e32 v3, v3
  0140: v_mul_legacy_f32_e32 v3, s0, v3
  0144: s_waitcnt vmcnt(0)
  0148: v_max_f32_e32 v1, v1, v6
  014c: v_mul_legacy_f32_e32 v6, s0, v7
  0150: v_sub_f32_e32 v1, v2, v1
  0154: v_min_f32_e32 v5, v3, v6
  0158: v_mov_b32_e32 v6, 0
  015c: v_rcp_f32_e32 v1, v1
  0160: v_cndmask_b32_e32 v3, v3, v5, vcc
  0164: v_mov_b32_e32 v5, 0
  0168: v_fmac_f32_e64 v3, -s0, v1
  0170: v_max_f32_e32 v1, 0, v3
  0174: v_mul_legacy_f32_e32 v1, 0xbfb8aa3b, v1              ; 0xbfb8aa3b=-1.442695f
  017c: s_waitcnt lgkmcnt(0)
  0180: v_mul_legacy_f32_e32 v1, s1, v1
  0184: v_exp_f32_e32 v1, v1
  0188: v_sub_f32_e32 v3, 1.0, v1
  018c: image_store v[3:6], v[9:10], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0194:
  0194: s_endpgm
