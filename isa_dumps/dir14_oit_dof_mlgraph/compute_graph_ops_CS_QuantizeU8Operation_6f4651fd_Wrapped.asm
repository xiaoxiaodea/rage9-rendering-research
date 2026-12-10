; ============================================================================
; SHADER: compute_graph_ops:CS_QuantizeU8Operation_6f4651fd_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x2d8 (368B, header) | INSNS: 55 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg=  7 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  6 stride=4 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=0 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v0, s2, 10, v0
  0014: s_load_dwordx4 s[8:11], s[4:5], 64
  001c: s_waitcnt lgkmcnt(0)
  0020: s_buffer_load_dwordx4 s[0:3], s[8:11], null
  0028: s_waitcnt lgkmcnt(0)
  002c: s_lshl_b32 s1, s1, 1
  0030: v_cmpx_gt_u32_e32 s1, v0
  0034: s_cbranch_execz 77                                   ; -> L_016c
  0038: s_load_dwordx4 s[12:15], s[4:5], null
  0040: v_lshlrev_b32_e32 v1, 2, v0
  0044: s_load_dwordx4 s[4:7], s[4:5], 32
  004c: v_lshlrev_b32_e32 v0, 1, v0
  0050: v_lshl_add_u32 v1, s2, 3, v1
  0058: s_buffer_load_dwordx2 s[2:3], s[8:11], 24
  0060: v_lshl_add_u32 v7, s0, 3, v0
  0068: v_lshrrev_b32_e32 v1, 2, v1
  006c: v_or_b32_e32 v5, 1, v7
  0070: s_waitcnt lgkmcnt(0)
  0074: buffer_load_format_d16_xyzw v[1:2], v1, s[12:15], 0 idxen
  007c: s_waitcnt vmcnt(0), lgkmcnt(0)
  0080: s_barrier
  0084: v_sub_f16_e64 v3, s3, s2
  008c: v_rcp_f16_e32 v3, v3
  0090: v_pk_add_f16 v2, v2, s2 op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
  0098: v_pk_add_f16 v1, v1, s2 op_sel_hi:[1,0] neg_lo:[0,1] neg_hi:[0,1]
  00a0: v_pk_mul_f16 v2, v2, v3 op_sel_hi:[1,0] clamp
  00a8: v_pk_mul_f16 v1, v1, v3 op_sel_hi:[1,0] clamp
  00b0: v_pk_fma_f16 v2, 0x5bf8, v2, 0.5 op_sel_hi:[0,1,0]
  00bc: v_pk_fma_f16 v1, 0x5bf8, v1, 0.5 op_sel_hi:[0,1,0]
  00c8: v_cvt_f32_f16_e32 v4, v2
  00cc: v_cvt_f32_f16_e32 v3, v1
  00d0: v_cvt_f32_f16_sdwa v1, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  00d8: v_cvt_f32_f16_sdwa v2, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  00e0: v_cvt_i32_f32_e32 v4, v4
  00e4: v_cvt_i32_f32_e32 v3, v3
  00e8: v_cvt_i32_f32_e32 v1, v1
  00ec: v_cvt_i32_f32_e32 v2, v2
  00f0: v_perm_b32 v1, v3, v1, 0x1000504
  00fc: v_perm_b32 v2, v4, v2, 0x1000504
  0108: v_and_b32_e32 v1, 0xff00ff, v1
  0110: v_and_b32_e32 v2, 0xff00ff, v2
  0118: v_perm_b32 v3, v1, v2, 0x3020706
  0124: v_perm_b32 v1, v1, v2, 0x1000504
  0130: v_pk_lshlrev_b16 v2, 8, v3 op_sel_hi:[0,1]
  0138: v_or_b32_e32 v1, v1, v2
  013c: v_perm_b32 v2, v1, v1, 0x3020706
  0148: v_perm_b32 v0, v1, v1, 0x1000504
  0154: v_mov_b32_e32 v3, v2
  0158: v_mov_b32_e32 v1, v0
  015c: buffer_store_format_d16_xyzw v[0:1], v7, s[4:7], 0 idxen
  0164: buffer_store_format_d16_xyzw v[2:3], v5, s[4:7], 0 idxen
L_016c:
  016c: s_endpgm
