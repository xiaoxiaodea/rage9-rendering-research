; ============================================================================
; SHADER: water_underwater_mask:CS_NearPlaneTileClassification_16496727_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x398 (560B, header) | INSNS: 99 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 88 stride=44 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 10 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  8 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 16 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 15 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=19 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=61 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=45 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=43 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=88 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x018
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s4, s5
  0008: s_mov_b32 s5, 0
  000c: v_mov_b32_e32 v5, 0x3f008081                         ; 0x3f008081=0.5019608f
  0014: s_load_dwordx4 s[0:3], s[4:5], 96
  001c: s_mov_b32 s29, 0
  0020: s_waitcnt lgkmcnt(0)
  0024: s_buffer_load_dword s7, s[0:3], 24
  002c: s_load_dwordx4 s[24:27], s[4:5], null
  0034: s_load_dwordx4 s[0:3], s[4:5], 32
  003c: s_waitcnt lgkmcnt(0)
  0040: s_lshl_b32 s7, s7, 1
  0044: s_buffer_load_dword s28, s[24:27], null
  004c: s_add_i32 s6, s7, s6
  0050: s_load_dwordx8 s[16:23], s[4:5], 64
  0058: v_mov_b32_e32 v2, s6
  005c: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  0064: s_waitcnt vmcnt(0)
  0068: v_readfirstlane_b32 s0, v2
  006c: s_lshl_b32 s1, s0, 4
  0070: s_bfe_u32 s0, s0, 0x100010
  0078: s_and_b32 s1, s1, 0xffff0
  0080: v_lshl_add_u32 v1, s0, 4, v1
  0088: v_add_nc_u32_e32 v0, s1, v0
  008c: s_waitcnt lgkmcnt(0)
  0090: s_cmp_eq_u32 s28, 0
  0094: s_cbranch_scc1 96                                    ; -> L_0218
  0098: s_load_dwordx4 s[0:3], s[4:5], 0x80
  00a0: s_bfe_u32 s7, s18, 0x10000e
  00a8: s_lshr_b32 s5, s17, 30
  00ac: s_lshl_b32 s6, s18, 2
  00b0: s_bfe_u32 s4, s19, 0x4000c
  00b8: s_add_i32 s7, s7, 1
  00bc: s_or_b32 s5, s5, s6
  00c0: s_lshr_b32 s6, s7, s4
  00c4: s_and_b32 s5, s5, 0xffff
  00cc: v_cvt_f32_u32_e32 v2, s6
  00d0: s_add_i32 s5, s5, 1
  00d4: v_cvt_f32_u32_e32 v4, v1
  00d8: s_lshr_b32 s4, s5, s4
  00dc: v_cvt_f32_u32_e32 v5, v0
  00e0: v_cvt_f32_u32_e32 v3, s4
  00e4: v_rcp_iflag_f32_e32 v2, v2
  00e8: v_rcp_iflag_f32_e32 v3, v3
  00ec: s_waitcnt lgkmcnt(0)
  00f0: s_buffer_load_dwordx16 s[0:15], s[0:3], null
  00f8: v_mul_legacy_f32_e32 v2, v4, v2
  00fc: v_mul_legacy_f32_e32 v3, v5, v3
  0100: v_fma_f32 v2, v2, -2.0, 1.0
  0108: v_fma_f32 v3, v3, 2.0, -1.0
  0110: s_waitcnt lgkmcnt(0)
  0114: v_fma_f32 v4, s1, v2, s2
  011c: v_fma_f32 v5, s5, v2, s6
  0124: v_fma_f32 v6, s9, v2, s10
  012c: v_fmac_f32_e32 v4, s0, v3
  0130: v_fmac_f32_e32 v5, s4, v3
  0134: v_fmac_f32_e32 v6, s8, v3
  0138: v_fma_f32 v2, s15, v4, s12
  0140: v_fma_f32 v3, s15, v5, s13
  0148: v_fma_f32 v4, s15, v6, s14
  0150: s_mov_b32 s12, exec_lo
  0154: s_mov_b32 s13, exec_lo
L_0158:
  0158: s_add_i32 s29, s29, 1
  015c: s_mul_i32 s14, s29, 44
  0160: s_buffer_load_dwordx8 s[0:7], s[24:27], s14
  0168: s_add_i32 s14, s14, 32
  016c: s_buffer_load_dwordx4 s[8:11], s[24:27], s14
  0174: s_waitcnt lgkmcnt(0)
  0178: v_fma_mix_f32 v5, s2, v4, s3 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0180: v_fma_mix_f32 v6, s2, v4, s4 op_sel_hi:[1,0,0]
  0188: v_fma_mix_f32 v7, s5, v3, s6 op_sel_hi:[1,0,0]
  0190: v_fma_mix_f32 v8, s7, v3, s8 op_sel_hi:[1,0,0]
  0198: v_fma_mix_f32 v5, s1, v3, v5 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  01a0: v_fma_mix_f32 v11, s1, v3, v6 op_sel_hi:[1,0,0]
  01a8: v_fma_mix_f32 v7, s5, v2, v7 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  01b0: v_fma_mix_f32 v5, s0, v2, v5 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  01b8: v_fma_mix_f32 v6, s0, v2, v11 op_sel_hi:[1,0,0]
  01c0: s_mov_b32 s0, exec_lo
  01c4: v_and_b32_e32 v5, v6, v5
  01c8: v_fma_mix_f32 v6, s7, v2, v8 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  01d0: v_fma_mix_f32 v8, s9, v3, s10 op_sel_hi:[1,0,0]
  01d8: v_and_b32_e32 v5, v5, v7
  01dc: v_fma_mix_f32 v7, s9, v2, v8 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  01e4: v_and_b32_e32 v5, v5, v6
  01e8: v_and_b32_e32 v5, v5, v7
  01ec: v_cmpx_gt_i32_e32 0, v5
  01f0: v_mov_b32_e32 v5, 0x3f018182                         ; 0x3f018182=0.5058824f
  01f8: s_andn2_b32 s13, s13, exec_lo
  01fc: s_cbranch_scc0 5                                     ; -> L_0214
  0200: s_and_b32 exec_lo, s0, s13
  0204: s_cmp_ge_u32 s29, s28
  0208: s_cbranch_scc0 -45                                   ; -> L_0158
  020c: v_mov_b32_e32 v5, 0x3f008081                         ; 0x3f008081=0.5019608f
L_0214:
  0214: s_mov_b32 exec_lo, s12
L_0218:
  0218: v_mov_b32_e32 v6, v5
  021c: v_mov_b32_e32 v7, v5
  0220: v_mov_b32_e32 v8, v5
  0224: image_store v[5:8], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  022c: s_endpgm
