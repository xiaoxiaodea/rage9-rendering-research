; ============================================================================
; SHADER: RiverSimPacket:CS_HighDetailDeltas_UnpackPatchCubics_5f4272c4_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x32c (452B, header) | INSNS: 87 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (6 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 75 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 18 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 15 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 17 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg= 14 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=  7 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=18 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=15 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=17 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=14 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=7 tbl_off=0x028
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_mov_b32_e32 v2, 0
  0010: s_load_dwordx8 s[8:15], s[4:5], 32
  0018: s_load_dwordx4 s[24:27], s[4:5], 0xa0
  0020: s_waitcnt lgkmcnt(0)
  0024: image_load v3, v2, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  002c: s_waitcnt vmcnt(0)
  0030: v_readfirstlane_b32 s0, v3
  0034: s_cmp_ge_u32 s2, s0
  0038: s_cbranch_scc1 70                                    ; -> L_0154
  003c: s_load_dwordx8 s[8:15], s[4:5], null
  0044: v_mov_b32_e32 v2, s2
  0048: v_mov_b32_e32 v3, 0
  004c: v_and_b32_e32 v7, 31, v1
  0050: v_lshlrev_b32_e32 v8, 3, v0
  0054: v_cmp_eq_u32_e32 vcc, 0, v7
  0058: s_waitcnt lgkmcnt(0)
  005c: image_load v2, v[2:3], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0064: v_nop
  0068: s_load_dwordx8 s[8:15], s[4:5], 64
  0070: s_load_dwordx8 s[16:23], s[4:5], 0x80
  0078: s_waitcnt vmcnt(0)
  007c: v_readfirstlane_b32 s0, v2
  0080: s_add_i32 s0, s0, 1
  0084: s_and_b32 s1, s0, 31
  0088: s_lshr_b32 s0, s0, 5
  008c: v_mov_b32_e32 v2, s1
  0090: v_mov_b32_e32 v3, s0
  0094: s_buffer_load_dwordx2 s[0:1], s[24:27], 0x84
  009c: s_waitcnt lgkmcnt(0)
  00a0: image_load v6, v[2:3], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00a8: image_load v[2:5], v[2:3], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00b0: s_waitcnt vmcnt(1)
  00b4: v_readfirstlane_b32 s6, v6
  00b8: s_waitcnt vmcnt(0)
  00bc: v_cndmask_b32_e32 v2, 0, v2, vcc
  00c0: v_cmp_eq_u32_e32 vcc, 1, v7
  00c4: s_bfe_u32 s3, s6, 0xa000a
  00cc: s_and_b32 s6, s6, 0x3ff
  00d4: v_cndmask_b32_e32 v3, 0, v3, vcc
  00d8: v_cmp_eq_u32_e32 vcc, 2, v7
  00dc: v_cvt_f32_u32_e32 v6, s3
  00e0: v_cvt_f32_u32_e32 v9, s6
  00e4: v_or_b32_e32 v2, v2, v3
  00e8: v_cndmask_b32_e32 v4, 0, v4, vcc
  00ec: v_cmp_eq_u32_e32 vcc, 3, v7
  00f0: v_sub_f32_e32 v3, v9, v6
  00f4: v_and_b32_e32 v7, 24, v8
  00f8: v_sub_f32_e64 v8, s1, s0
  0100: v_mul_legacy_f32_e32 v11, 0x3a802008, v6             ; 0x3a802008=0.0009775171f
  0108: v_cndmask_b32_e32 v5, 0, v5, vcc
  010c: v_mul_legacy_f32_e32 v3, 0x3a802008, v3              ; 0x3a802008=0.0009775171f
  0114: v_or3_b32 v2, v2, v4, v5
  011c: v_mul_legacy_f32_e32 v3, v8, v3
  0120: v_fma_f32 v4, v11, v8, s0
  0128: v_lshlrev_b32_e32 v5, 2, v1
  012c: v_lshrrev_b32_e32 v2, v7, v2
  0130: v_mul_legacy_f32_e32 v3, 0x3b808081, v3              ; 0x3b808081=0.003921569f
  0138: v_cvt_f32_ubyte0_e32 v2, v2
  013c: v_fmac_f32_e32 v4, v3, v2
  0140: v_add_lshl_u32 v3, v0, v5, 2
  0148: v_mov_b32_e32 v2, -1
  014c: ds_write_b32 v3, v4
L_0154:
  0154: v_cmp_eq_u32_e32 vcc, -1, v2
  0158: s_waitcnt lgkmcnt(0)
  015c: s_andn2_b64 vcc, exec, vcc
  0160: s_cbranch_vccnz 23                                   ; -> L_01c0
  0164: v_add_nc_u32_e32 v2, 4, v0
  0168: v_lshlrev_b32_e32 v8, 4, v1
  016c: s_load_dwordx8 s[4:11], s[4:5], 96
  0174: v_lshl_add_u32 v0, v1, 2, v0
  017c: v_mov_b32_e32 v1, s2
  0180: buffer_load_dwordx4 v[12:15], v2, s[24:27], 0 idxen
  0188: ds_read2_b32 v[6:7], v8 offset1:1
  0190: ds_read2_b32 v[8:9], v8 offset0:2 offset1:3
  0198: s_waitcnt vmcnt(0), lgkmcnt(0)
  019c: v_mul_legacy_f32_e32 v3, v13, v7
  01a0: v_fmac_f32_e32 v3, v12, v6
  01a4: v_fmac_f32_e32 v3, v15, v9
  01a8: v_fmac_f32_e32 v3, v14, v8
  01ac: v_mov_b32_e32 v4, v3
  01b0: v_mov_b32_e32 v5, v3
  01b4: v_mov_b32_e32 v6, v3
  01b8: image_store v[3:6], v[0:1], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_01c0:
  01c0: s_endpgm
