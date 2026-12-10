; ============================================================================
; SHADER: ped_standard_head_cs:CS_FinalizeStretch_8009c8e4_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x474 (780B, header) | INSNS: 129 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (2 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg=  8 stride=1 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v0, s2, 8, v0
  0014: s_load_dwordx4 s[8:11], s[4:5], 32
  001c: s_waitcnt lgkmcnt(0)
  0020: s_buffer_load_dword s0, s[8:11], 4
  0028: s_waitcnt lgkmcnt(0)
  002c: s_add_i32 s0, s0, 7
  0030: s_lshr_b32 s0, s0, 3
  0034: v_cmpx_gt_u32_e32 s0, v0
  0038: s_cbranch_execz 0xb3                                 ; -> L_0308
  003c: s_load_dwordx4 s[4:7], s[4:5], null
  0044: s_buffer_load_dwordx4 s[0:3], s[8:11], 48
  004c: s_waitcnt lgkmcnt(0)
  0050: s_add_i32 s0, s2, s0
  0054: v_lshl_add_u32 v4, v0, 4, s0
  005c: buffer_load_dwordx4 v[0:3], v4, s[4:7], 0 offen
  0064: s_waitcnt vmcnt(0)
  0068: v_bfe_u32 v5, v0, 12, 4
  0070: v_bfe_u32 v10, v1, 12, 4
  0078: v_and_b32_e32 v6, 0xfff, v0
  0080: v_bfe_u32 v11, v2, 12, 4
  0088: v_and_b32_e32 v7, 0xfff, v1
  0090: v_cvt_f32_ubyte0_e32 v5, v5
  0094: v_cvt_f32_ubyte0_e32 v10, v10
  0098: v_cvt_f32_u32_e32 v6, v6
  009c: v_cvt_f32_ubyte0_e32 v11, v11
  00a0: v_and_b32_e32 v8, 0xfff, v2
  00a8: v_rcp_iflag_f32_e32 v13, v5
  00ac: v_rcp_iflag_f32_e32 v14, v10
  00b0: v_bfe_u32 v12, v3, 12, 4
  00b8: v_rcp_iflag_f32_e32 v15, v11
  00bc: v_cvt_f32_u32_e32 v7, v7
  00c0: v_bfe_u32 v16, v0, 16, 12
  00c8: v_cvt_f32_u32_e32 v8, v8
  00cc: v_cvt_f32_ubyte0_e32 v12, v12
  00d0: v_lshrrev_b32_e32 v0, 28, v0
  00d4: v_and_b32_e32 v9, 0xfff, v3
  00dc: v_mul_legacy_f32_e32 v13, v6, v13
  00e0: v_mul_legacy_f32_e32 v14, v7, v14
  00e4: v_rcp_iflag_f32_e32 v19, v12
  00e8: v_mul_legacy_f32_e32 v15, v8, v15
  00ec: v_bfe_u32 v17, v1, 16, 12
  00f4: v_trunc_f32_e32 v23, v13
  00f8: v_trunc_f32_e32 v21, v14
  00fc: v_lshrrev_b32_e32 v1, 28, v1
  0100: v_cvt_f32_u32_e32 v9, v9
  0104: v_trunc_f32_e32 v22, v15
  0108: v_mac_f32_e64 v6, v5, -v23
  0110: v_cvt_u32_f32_e32 v13, v23
  0114: v_cvt_f32_ubyte0_e32 v23, v0
  0118: v_mac_f32_e64 v7, v10, -v21
  0120: v_cvt_f32_ubyte0_e32 v1, v1
  0124: v_bfe_u32 v18, v2, 16, 12
  012c: v_lshrrev_b32_e32 v2, 28, v2
  0130: v_rcp_iflag_f32_e32 v15, v23
  0134: v_cvt_f32_u32_e32 v16, v16
  0138: v_mul_legacy_f32_e32 v19, v9, v19
  013c: v_cmp_ge_f32_e64 vcc, |v7|, v10
  0144: v_rcp_iflag_f32_e32 v7, v1
  0148: v_cvt_u32_f32_e32 v14, v21
  014c: v_mad_f32 v21, -v22, v11, v8
  0154: v_cvt_f32_ubyte0_e32 v2, v2
  0158: v_bfe_u32 v20, v3, 16, 12
  0160: v_lshrrev_b32_e32 v3, 28, v3
  0164: v_mul_legacy_f32_e32 v8, v16, v15
  0168: v_trunc_f32_e32 v15, v19
  016c: v_cvt_f32_u32_e32 v17, v17
  0170: v_cmp_ge_f32_e64 s[0:1], |v21|, v11
  0178: v_rcp_iflag_f32_e32 v11, v2
  017c: v_cvt_u32_f32_e32 v10, v22
  0180: v_cvt_f32_ubyte0_e32 v3, v3
  0184: v_mac_f32_e64 v9, v12, -v15
  018c: v_trunc_f32_e32 v22, v8
  0190: v_mul_legacy_f32_e32 v7, v17, v7
  0194: v_cvt_f32_u32_e32 v18, v18
  0198: v_cmp_ge_f32_e64 s[2:3], |v6|, v5
  01a0: v_add_co_ci_u32_e32 v14, vcc, 0, v14, vcc
  01a4: v_add_co_ci_u32_e64 v10, vcc, 0, v10, s[0:1]
  01ac: v_rcp_iflag_f32_e32 v5, v3
  01b0: v_cvt_u32_f32_e32 v15, v15
  01b4: v_cmp_ge_f32_e64 vcc, |v9|, v12
  01bc: v_mac_f32_e64 v16, v23, -v22
  01c4: v_trunc_f32_e32 v7, v7
  01c8: v_mul_legacy_f32_e32 v11, v18, v11
  01cc: v_cvt_f32_u32_e32 v6, v20
  01d0: v_add_co_ci_u32_e32 v9, vcc, 0, v15, vcc
  01d4: v_cvt_u32_f32_e32 v8, v22
  01d8: v_cmp_ge_f32_e64 vcc, |v16|, v23
  01e0: v_mad_f32 v19, -v7, v1, v17
  01e8: v_trunc_f32_e32 v11, v11
  01ec: v_mul_legacy_f32_e32 v5, v6, v5
  01f0: v_cvt_u32_f32_e32 v7, v7
  01f4: v_add_co_ci_u32_e32 v0, vcc, 0, v8, vcc
  01f8: v_cmp_ge_f32_e64 vcc, |v19|, v1
  0200: v_mad_f32 v17, -v11, v2, v18
  0208: v_trunc_f32_e32 v5, v5
  020c: v_cvt_u32_f32_e32 v11, v11
  0210: v_add_co_ci_u32_e64 v13, s[2:3], 0, v13, s[2:3]
  0218: v_add_co_ci_u32_e32 v1, vcc, 0, v7, vcc
  021c: v_cmp_ge_f32_e64 vcc, |v17|, v2
  0224: v_mac_f32_e64 v6, v3, -v5
  022c: v_cvt_u32_f32_e32 v5, v5
  0230: v_and_b32_e32 v7, 0xfff, v10
  0238: v_and_b32_e32 v8, 0xfff, v9
  0240: v_add_co_ci_u32_e32 v2, vcc, 0, v11, vcc
  0244: v_cmp_ge_f32_e64 vcc, |v6|, v3
  024c: v_and_b32_e32 v6, 0xfff, v14
  0254: v_and_b32_e32 v0, 0xfff, v0
  025c: v_and_b32_e32 v1, 0xfff, v1
  0264: v_and_b32_e32 v2, 0xfff, v2
  026c: v_add_co_ci_u32_e32 v3, vcc, 0, v5, vcc
  0270: v_and_b32_e32 v5, 0xfff, v13
  0278: v_med3_u32 v6, v6, 0, 0xff
  0284: v_med3_u32 v1, v1, 0, 0xff
  0290: v_med3_u32 v7, v7, 0, 0xff
  029c: v_and_b32_e32 v3, 0xfff, v3
  02a4: v_med3_u32 v2, v2, 0, 0xff
  02b0: v_med3_u32 v5, v5, 0, 0xff
  02bc: v_med3_u32 v0, v0, 0, 0xff
  02c8: v_med3_u32 v8, v8, 0, 0xff
  02d4: v_med3_u32 v3, v3, 0, 0xff
  02e0: v_lshl_or_b32 v1, v1, 16, v6
  02e8: v_lshl_or_b32 v2, v2, 16, v7
  02f0: v_lshl_or_b32 v0, v0, 16, v5
  02f8: v_lshl_or_b32 v3, v3, 16, v8
  0300: buffer_store_dwordx4 v[0:3], v4, s[4:7], 0 offen
L_0308:
  0308: s_endpgm
