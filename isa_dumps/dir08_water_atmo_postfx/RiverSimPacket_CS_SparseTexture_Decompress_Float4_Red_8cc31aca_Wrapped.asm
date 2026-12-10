; ============================================================================
; SHADER: RiverSimPacket:CS_SparseTexture_Decompress_Float4_Red_8cc31aca_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x28c (292B, header) | INSNS: 58 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 23 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 24 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  9 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=23 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=24 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s5, 0
  0008: v_mov_b32_e32 v2, 0
  000c: s_load_dwordx8 s[8:15], s[4:5], null
  0014: v_lshl_add_u32 v0, v1, 3, v0
  001c: s_waitcnt lgkmcnt(0)
  0020: image_load v2, v2, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  0028: s_waitcnt vmcnt(0)
  002c: v_cmpx_gt_u32_e32 v2, v0
  0030: s_cbranch_execz 59                                   ; -> L_0120
  0034: s_load_dwordx4 s[0:3], s[4:5], 64
  003c: s_load_dwordx8 s[16:23], s[4:5], 32
  0044: s_mov_b64 s[26:27], exec
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dwordx4 s[4:7], s[0:3], null
  0054: s_buffer_load_dwordx2 s[24:25], s[0:3], 12
  005c: s_branch 2                                           ; -> L_0068
L_0060:
  0060: s_and_b64 exec, s[0:1], s[26:27]
  0064: s_nop 0
L_0068:
  0068: v_add_nc_u32_e32 v1, 1, v0
  006c: s_mov_b64 s[28:29], exec
  0070: v_and_b32_e32 v3, 31, v1
  0074: v_lshrrev_b32_e32 v4, 5, v1
  0078: image_load v3, v[3:4], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0080: s_waitcnt vmcnt(0)
  0084: v_lshrrev_b32_e32 v1, 22, v3
  0088: s_waitcnt lgkmcnt(0)
  008c: v_add_nc_u32_e32 v13, s4, v1
  0090: v_cmpx_lt_i32_e32 -1, v13
  0094: s_cbranch_execz 28                                   ; -> L_0108
  0098: v_bfe_u32 v4, v3, 12, 10
  00a0: v_cmp_gt_i32_e32 vcc, s6, v13
  00a4: v_add_nc_u32_e32 v14, s5, v4
  00a8: v_cmp_lt_i32_e64 s[0:1], -1, v14
  00b0: v_cmp_gt_i32_e64 s[2:3], s6, v14
  00b8: s_and_b64 s[0:1], s[0:1], vcc
  00bc: s_and_b64 s[0:1], s[0:1], s[2:3]
  00c0: s_and_saveexec_b64 s[0:1], s[0:1]
  00c4: s_cbranch_execz 16                                   ; -> L_0108
  00c8: image_load v[5:8], v[13:14], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00d0: v_and_b32_e32 v3, 0xfff, v3
  00d8: v_cvt_f32_u32_e32 v3, v3
  00dc: v_mul_legacy_f32_e32 v3, 0x39800801, v3              ; 0x39800801=0.0002442003f
  00e4: v_mul_legacy_f32_e32 v3, s24, v3
  00e8: s_waitcnt vmcnt(0)
  00ec: v_fmac_f32_e32 v3, s25, v5
  00f0: v_mov_b32_e32 v4, v6
  00f4: v_mov_b32_e32 v5, v7
  00f8: v_mov_b32_e32 v6, v8
  00fc: image_store v[3:6], v[13:14], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0104: s_nop 0
L_0108:
  0108: s_mov_b64 exec, s[28:29]
  010c: v_add_nc_u32_e32 v0, 64, v0
  0110: s_mov_b64 s[0:1], exec
  0114: v_cmpx_le_u32_e32 v2, v0
  0118: s_andn2_b64 s[26:27], s[26:27], exec
  011c: s_cbranch_scc1 -48                                   ; -> L_0060
L_0120:
  0120: s_endpgm
