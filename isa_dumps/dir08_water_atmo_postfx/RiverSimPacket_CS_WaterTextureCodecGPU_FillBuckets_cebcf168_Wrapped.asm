; ============================================================================
; SHADER: RiverSimPacket:CS_WaterTextureCodecGPU_FillBuckets_cebcf168_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x29c (308B, header) | INSNS: 59 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 74 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 12 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  6 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v8, v1, 4, v0
  0014: s_load_dwordx8 s[8:15], s[4:5], null
  001c: v_lshl_add_u32 v0, s2, 4, v0
  0024: v_mov_b32_e32 v2, 0
  0028: v_lshl_add_u32 v6, s6, 4, v1
  0030: v_lshlrev_b32_e32 v3, 2, v8
  0034: v_add_nc_u32_e32 v9, 1, v8
  0038: v_lshrrev_b32_e32 v5, 5, v0
  003c: v_cvt_f32_u32_e32 v1, v6
  0040: ds_write2_b32 v3, v2, v2 offset1:1
  0048: s_waitcnt lgkmcnt(0)
  004c: s_barrier
  0050: v_add_f32_e32 v1, 0.5, v1
  0054: image_load v2, v[5:6], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  005c: v_nop
  0060: s_load_dwordx4 s[8:11], s[4:5], 64
  0068: v_cvt_f32_u32_e32 v5, v0
  006c: v_and_b32_e32 v0, 31, v0
  0070: v_add_f32_e32 v5, 0.5, v5
  0074: s_waitcnt lgkmcnt(0)
  0078: s_buffer_load_dwordx4 s[16:19], s[8:11], 72
  0080: s_load_dwordx8 s[8:15], s[4:5], 32
  0088: s_waitcnt lgkmcnt(0)
  008c: s_lshr_b32 s0, s16, 3
  0090: v_cvt_f32_u32_e32 v4, s0
  0094: s_lshr_b32 s0, s16, 7
  0098: s_mul_i32 s0, s0, s6
  009c: v_rcp_iflag_f32_e32 v4, v4
  00a0: s_add_i32 s0, s0, s2
  00a4: v_mov_b32_e32 v10, s0
  00a8: v_fma_f32 v5, v5, v4, -s17
  00b0: v_fma_f32 v1, v1, v4, -s18
  00b8: v_mul_legacy_f32_e32 v4, v5, v5
  00bc: v_fmac_f32_e32 v4, v1, v1
  00c0: v_sqrt_f32_e32 v1, v4
  00c4: v_min_f32_e32 v1, 2.0, v1
  00c8: v_mul_legacy_f32_e32 v1, 0x42ff0000, v1              ; 0x42ff0000=127.5f
  00d0: v_cvt_u32_f32_e32 v1, v1
  00d4: v_lshlrev_b32_e32 v1, 2, v1
  00d8: s_waitcnt vmcnt(0)
  00dc: v_bfe_u32 v0, v2, v0, 1
  00e4: ds_add_u32 v1, v0
  00ec: s_waitcnt lgkmcnt(0)
  00f0: s_barrier
  00f4: ds_read2_b32 v[0:1], v3 offset1:1
  00fc: s_waitcnt lgkmcnt(0)
  0100: v_mov_b32_e32 v4, v0
  0104: v_mov_b32_e32 v5, v0
  0108: v_mov_b32_e32 v6, v0
  010c: v_mov_b32_e32 v7, v0
  0110: v_mov_b32_e32 v0, v1
  0114: v_mov_b32_e32 v2, v1
  0118: v_mov_b32_e32 v3, v1
  011c: image_store v[4:7], [v8,v10], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0128: image_store v[0:3], v[9:10], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0130: s_endpgm
