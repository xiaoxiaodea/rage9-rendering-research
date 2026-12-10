; ============================================================================
; SHADER: compute_graph_ops:CS_SiluOperation_250fcef7_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x27c (276B, header) | INSNS: 42 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 12 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  7 stride=4 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=7 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=0 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v0, s2, 6, v0
  0014: s_load_dwordx4 s[8:11], s[4:5], 64
  001c: s_waitcnt lgkmcnt(0)
  0020: s_buffer_load_dwordx4 s[0:3], s[8:11], null
  0028: s_waitcnt lgkmcnt(0)
  002c: s_lshl_b32 s1, s1, 1
  0030: v_cmpx_gt_u32_e32 s1, v0
  0034: s_cbranch_execz 54                                   ; -> L_0110
  0038: s_load_dwordx4 s[8:11], s[4:5], 32
  0040: v_lshlrev_b32_e32 v2, 2, v0
  0044: s_movk_i32 s1, 0x3dc5
  0048: s_load_dwordx4 s[4:7], s[4:5], null
  0050: v_lshl_add_u32 v0, s2, 3, v2
  0058: v_lshl_add_u32 v2, s0, 3, v2
  0060: v_lshrrev_b32_e32 v0, 2, v0
  0064: v_lshrrev_b32_e32 v2, 2, v2
  0068: s_waitcnt lgkmcnt(0)
  006c: buffer_load_format_d16_xyzw v[0:1], v0, s[8:11], 0 idxen
  0074: s_waitcnt vmcnt(0)
  0078: v_pk_max_f16 v3, 0xc900, v0 op_sel_hi:[0,1]
  0084: v_pk_max_f16 v4, 0xc900, v1 op_sel_hi:[0,1]
  0090: v_mul_f16_e64 v5, 0x3dc5, -v3
  009c: v_mul_f16_e64 v6, 0x3dc5, -v4
  00a8: v_mul_f16_sdwa v5, -v3, s1 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:WORD_1 src1_sel:DWORD
  00b0: v_mul_f16_sdwa v6, -v4, s1 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:WORD_1 src1_sel:DWORD
  00b8: v_exp_f16_e32 v3, v5
  00bc: v_exp_f16_e32 v4, v6
  00c0: v_exp_f16_sdwa v3, v5 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:WORD_1
  00c8: v_exp_f16_sdwa v4, v6 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:WORD_1
  00d0: v_pk_add_f16 v3, v3, 1.0 op_sel_hi:[1,0]
  00d8: v_pk_add_f16 v4, v4, 1.0 op_sel_hi:[1,0]
  00e0: v_rcp_f16_e32 v5, v3
  00e4: v_rcp_f16_e32 v6, v4
  00e8: v_rcp_f16_sdwa v5, v3 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:WORD_1
  00f0: v_rcp_f16_sdwa v6, v4 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:WORD_1
  00f8: v_pk_mul_f16 v0, v0, v5
  0100: v_pk_mul_f16 v1, v1, v6
  0108: buffer_store_format_d16_xyzw v[0:1], v2, s[4:7], 0 idxen
L_0110:
  0110: s_endpgm
