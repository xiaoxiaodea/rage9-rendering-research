; ============================================================================
; SHADER: WindNew:CS_GenerateBoundaryIndirectionPerCell_e22cb830_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x3b0 (584B, header) | INSNS: 116 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=151 stride=312 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=152 stride=100 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 11 stride=4 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=502 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=86 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=138 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=87 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=20 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=151 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=152 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=11 tbl_off=0x010
;   slot= 2 type=constants      sgpr=s6..s7 base_reg=502 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s4, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v3, s8, 2, v0
  0014: s_load_dwordx4 s[16:19], s[4:5], 64
  001c: s_load_dwordx4 s[0:3], s[4:5], null
  0024: v_lshl_add_u32 v1, s9, 2, v1
  002c: v_lshl_add_u32 v2, s10, 2, v2
  0034: s_mov_b32 s46, 0
  0038: s_cmp_eq_u32 s6, 0
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dwordx2 s[8:9], s[0:3], 0x90
  0048: s_waitcnt lgkmcnt(0)
  004c: v_mul_lo_u32 v0, s9, v2
  0054: v_add_nc_u32_e32 v0, v0, v1
  0058: v_mul_lo_u32 v0, v0, s8
  0060: v_add_nc_u32_e32 v0, v0, v3
  0064: s_cbranch_scc1 0x74                                  ; -> L_0238
  0068: s_buffer_load_dwordx4 s[8:11], s[0:3], 0x78
  0070: s_buffer_load_dword s0, s[0:3], 0xa8
  0078: s_load_dwordx4 s[20:23], s[4:5], 32
  0080: v_cvt_f32_u32_e32 v3, v3
  0084: v_cvt_f32_u32_e32 v2, v2
  0088: v_cvt_f32_u32_e32 v1, v1
  008c: v_mov_b32_e32 v19, 0
  0090: s_mov_b64 s[4:5], exec
  0094: v_add_f32_e32 v3, 0.5, v3
  0098: v_add_f32_e32 v2, 0.5, v2
  009c: v_add_f32_e32 v4, 0.5, v1
  00a0: v_mov_b32_e32 v5, v19
  00a4: s_mov_b64 s[36:37], exec
  00a8: s_waitcnt lgkmcnt(0)
  00ac: v_fma_f32 v1, s0, v3, s8
  00b4: v_fma_f32 v3, s0, v4, s9
  00bc: v_fma_f32 v4, s0, v2, s10
  00c4: s_branch 2                                           ; -> L_00d0
L_00c8:
  00c8: s_and_b64 exec, s[0:1], s[36:37]
  00cc: s_nop 0
L_00d0:
  00d0: s_mul_i32 s30, s46, 0x64
  00d8: s_buffer_load_dwordx8 s[8:15], s[20:23], s30
  00e0: s_add_i32 s0, s30, 48
  00e4: s_add_i32 s1, s30, 60
  00e8: s_buffer_load_dwordx4 s[24:27], s[20:23], s0
  00f0: s_buffer_load_dwordx4 s[32:35], s[20:23], s1
  00f8: s_add_i32 s0, s30, 72
  0100: s_add_i32 s30, s30, 32
  0104: s_buffer_load_dwordx4 s[0:3], s[20:23], s0
  010c: s_buffer_load_dwordx4 s[28:31], s[20:23], s30
  0114: s_waitcnt lgkmcnt(0)
  0118: v_subrev_f32_e32 v6, s11, v1
  011c: v_subrev_f32_e32 v7, s15, v3
  0120: v_sub_f32_e64 v8, s32, s24
  0128: v_mul_legacy_f32_e32 v12, s8, v6
  012c: v_mul_legacy_f32_e32 v13, s9, v6
  0130: v_mul_legacy_f32_e32 v6, s10, v6
  0134: v_subrev_f32_e32 v15, s31, v4
  0138: v_sub_f32_e64 v9, s33, s25
  0140: v_fmac_f32_e32 v12, s12, v7
  0144: v_fmac_f32_e32 v13, s13, v7
  0148: v_fmac_f32_e32 v6, s14, v7
  014c: v_sub_f32_e64 v10, s34, s26
  0154: v_cvt_f32_u32_e32 v11, s0
  0158: v_fmac_f32_e32 v12, s28, v15
  015c: v_fmac_f32_e32 v13, s29, v15
  0160: v_fmac_f32_e32 v6, s30, v15
  0164: v_cvt_f32_u32_e32 v14, s1
  0168: v_cvt_f32_u32_e32 v7, s2
  016c: v_subrev_f32_e32 v12, s24, v12
  0170: v_rcp_f32_e32 v8, v8
  0174: v_subrev_f32_e32 v6, s26, v6
  0178: v_subrev_f32_e32 v13, s25, v13
  017c: s_mov_b64 s[8:9], exec
  0180: v_mul_legacy_f32_e32 v11, v12, v11
  0184: v_rcp_f32_e32 v9, v9
  0188: v_mul_legacy_f32_e32 v6, v6, v7
  018c: v_mul_legacy_f32_e32 v12, v13, v14
  0190: v_rcp_f32_e32 v15, v10
  0194: v_mul_legacy_f32_e32 v7, v11, v8
  0198: v_mul_legacy_f32_e32 v8, v12, v9
  019c: v_floor_f32_e32 v7, v7
  01a0: v_mul_legacy_f32_e32 v6, v6, v15
  01a4: v_floor_f32_e32 v8, v8
  01a8: v_floor_f32_e32 v9, v6
  01ac: v_cvt_i32_f32_e32 v6, v7
  01b0: v_cvt_i32_f32_e32 v7, v8
  01b4: v_cvt_i32_f32_e32 v8, v9
  01b8: v_or3_b32 v9, v7, v6, v8
  01c0: v_cmpx_lt_i32_e32 -1, v9
  01c4: s_cbranch_execz 14                                   ; -> L_0200
  01c8: v_cmp_gt_u32_e32 vcc, s0, v6
  01cc: v_cmp_gt_u32_e64 s[0:1], s1, v7
  01d4: v_cmp_gt_u32_e64 s[2:3], s2, v8
  01dc: s_and_b64 s[0:1], vcc, s[0:1]
  01e0: s_and_b64 s[0:1], s[0:1], s[2:3]
  01e4: s_and_saveexec_b64 s[0:1], s[0:1]
  01e8: v_lshlrev_b32_e32 v6, 3, v5
  01ec: s_add_i32 s2, s46, 1
  01f0: v_add_nc_u32_e32 v5, 1, v5
  01f4: v_and_b32_e32 v6, 24, v6
  01f8: v_lshl_or_b32 v19, s2, v6, v19
L_0200:
  0200: s_mov_b64 exec, s[8:9]
  0204: s_add_i32 s46, s46, 1
  0208: v_cmp_lt_u32_e32 vcc, 3, v5
  020c: s_cmp_le_u32 s6, s46
  0210: s_cselect_b64 s[0:1], exec, 0
  0214: s_or_b64 s[0:1], vcc, s[0:1]
  0218: s_and_saveexec_b64 s[0:1], s[0:1]
  021c: s_nop 0
  0220: s_andn2_b64 s[36:37], s[36:37], exec
  0224: s_cbranch_scc1 -88                                   ; -> L_00c8
  0228: s_mov_b64 exec, s[4:5]
  022c: buffer_store_dword v19, v0, s[16:19], 0 idxen
  0234: s_endpgm
L_0238:
  0238: v_mov_b32_e32 v19, 0
  023c: buffer_store_dword v19, v0, s[16:19], 0 idxen
  0244: s_endpgm
