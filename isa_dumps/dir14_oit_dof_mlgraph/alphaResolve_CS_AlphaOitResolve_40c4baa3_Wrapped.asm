; ============================================================================
; SHADER: alphaResolve:CS_AlphaOitResolve_40c4baa3_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x38c (548B, header) | INSNS: 101 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg= 72 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x180 (384) reg= 12 stride=2044 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x7a8 (1960) reg= 16 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=  8 stride=128 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=234 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=235 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 21 stride=4 dw=8
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=247 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=249 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=250 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=251 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=252 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=234 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=235 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=21 tbl_off=0x018
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s32, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v0, s7, 3, v0
  0014: s_load_dwordx4 s[0:3], s[4:5], 0x600
  001c: v_lshl_add_u32 v1, s8, 3, v1
  0024: s_waitcnt lgkmcnt(0)
  0028: s_buffer_load_dwordx2 s[0:1], s[0:3], 0x3cc
  0030: s_waitcnt lgkmcnt(0)
  0034: v_cmp_gt_u32_e32 vcc, s0, v0
  0038: s_mov_b32 null, 0
  003c: v_cmp_gt_u32_e64 s[0:1], s1, v1
  0044: s_and_b64 s[0:1], vcc, s[0:1]
  0048: s_and_saveexec_b64 s[0:1], s[0:1]
  004c: s_cbranch_execz 0x74                                 ; -> L_0220
  0050: s_load_dwordx8 s[8:15], s[4:5], 0x1ea0
  0058: s_waitcnt lgkmcnt(0)
  005c: image_load v2, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0064: s_waitcnt vmcnt(0)
  0068: v_min_u32_e32 v12, 2, v2
  006c: v_cmpx_ne_u32_e32 0, v12
  0070: s_cbranch_execz 0x6b                                 ; -> L_0220
  0074: s_mov_b32 s33, 0
  0078: s_load_dwordx4 s[4:7], s[4:5], 0x4c0
  0080: s_load_dwordx8 s[24:31], s[32:33], 64
  0088: s_load_dwordx8 s[16:23], s[32:33], 96
  0090: s_load_dwordx4 s[0:3], s[32:33], null
  0098: s_waitcnt lgkmcnt(0)
  009c: s_buffer_load_dwordx2 s[4:5], s[4:7], null
  00a4: image_load v[6:7], v[0:1], s[24:31] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  00ac: v_nop
  00b0: s_load_dwordx8 s[24:31], s[32:33], 32
  00b8: image_load v[2:5], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00c0: s_mov_b64 s[6:7], exec
  00c4: s_waitcnt lgkmcnt(0)
  00c8: image_load v[8:11], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00d0: s_waitcnt vmcnt(2)
  00d4: v_lshl_or_b32 v14, v7, 4, 1
  00dc: v_lshlrev_b32_e32 v13, 4, v6
  00e0: s_waitcnt vmcnt(1)
  00e4: v_mul_legacy_f32_e32 v7, s4, v2
  00e8: v_mul_legacy_f32_e32 v4, s4, v4
  00ec: v_max_u32_e32 v6, v13, v14
  00f0: v_and_b32_e32 v6, 1, v6
  00f4: v_cmp_eq_u32_e32 vcc, 1, v6
  00f8: v_mul_legacy_f32_e32 v6, s4, v3
  00fc: s_waitcnt vmcnt(0)
  0100: v_cndmask_b32_e32 v17, v8, v10, vcc
  0104: v_cndmask_b32_e32 v3, v9, v11, vcc
  0108: v_cmpx_lt_u32_e32 1, v12
  010c: s_cbranch_execz 28                                   ; -> L_0180
  0110: v_min_u32_e32 v12, v13, v14
  0114: v_and_b32_e32 v12, 15, v12
  0118: v_cmp_ne_u32_e32 vcc, 0, v12
  011c: v_cndmask_b32_e32 v9, v9, v11, vcc
  0120: v_cndmask_b32_e32 v8, v8, v10, vcc
  0124: v_bfe_u32 v11, v9, 16, 6
  012c: v_bfe_u32 v12, v9, 22, 5
  0134: v_lshrrev_b32_e32 v13, 27, v9
  0138: v_cvt_f32_ubyte0_e32 v11, v11
  013c: v_cvt_f32_ubyte0_e32 v12, v12
  0140: v_cvt_f32_ubyte0_e32 v13, v13
  0144: v_mul_legacy_f32_e32 v14, 0x3c820821, v11            ; 0x3c820821=0.01587302f
  014c: v_mul_legacy_f32_e32 v12, 0x3d042108, v12            ; 0x3d042108=0.03225806f
  0154: v_mul_legacy_f32_e32 v13, 0x3d042108, v13            ; 0x3d042108=0.03225806f
  015c: v_mul_legacy_f32_e32 v7, v14, v7
  0160: v_mul_legacy_f32_e32 v6, v12, v6
  0164: v_mul_legacy_f32_e32 v4, v13, v4
  0168: v_fma_mix_f32 v7, s4, v8, v7 op_sel_hi:[0,1,0]
  0170: v_fma_mix_f32 v6, s4, v8, v6 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0178: v_fma_mix_f32 v4, s4, v9, v4 op_sel_hi:[0,1,0]
L_0180:
  0180: s_mov_b64 exec, s[6:7]
  0184: v_bfe_u32 v8, v3, 16, 6
  018c: v_bfe_u32 v9, v3, 22, 5
  0194: v_lshrrev_b32_e32 v10, 27, v3
  0198: s_buffer_load_dword s0, s[0:3], 0x6c
  01a0: v_cvt_f32_ubyte0_e32 v8, v8
  01a4: v_cvt_f32_ubyte0_e32 v9, v9
  01a8: v_cvt_f32_ubyte0_e32 v10, v10
  01ac: v_mul_legacy_f32_e32 v8, 0x3c820821, v8              ; 0x3c820821=0.01587302f
  01b4: v_mul_legacy_f32_e32 v9, 0x3d042108, v9              ; 0x3d042108=0.03225806f
  01bc: v_mul_legacy_f32_e32 v10, 0x3d042108, v10            ; 0x3d042108=0.03225806f
  01c4: v_mul_legacy_f32_e32 v7, v8, v7
  01c8: v_mul_legacy_f32_e32 v6, v9, v6
  01cc: v_mul_legacy_f32_e32 v4, v10, v4
  01d0: v_fma_mix_f32 v7, s4, v17, v7 op_sel_hi:[0,1,0]
  01d8: v_fma_mix_f32 v6, s4, v17, v6 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  01e0: v_fma_mix_f32 v4, s4, v3, v4 op_sel_hi:[0,1,0]
  01e8: s_waitcnt lgkmcnt(0)
  01ec: s_cmp_eq_u32 s0, 0
  01f0: v_mul_legacy_f32_e32 v2, s5, v7
  01f4: v_mul_legacy_f32_e32 v3, s5, v6
  01f8: v_mul_legacy_f32_e32 v4, s5, v4
  01fc: image_store v[2:5], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0204: s_cbranch_scc1 6                                     ; -> L_0220
  0208: v_mov_b32_e32 v2, 0
  020c: v_mov_b32_e32 v3, 0
  0210: v_mov_b32_e32 v4, 0
  0214: v_mov_b32_e32 v5, 0
  0218: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0220:
  0220: s_endpgm
