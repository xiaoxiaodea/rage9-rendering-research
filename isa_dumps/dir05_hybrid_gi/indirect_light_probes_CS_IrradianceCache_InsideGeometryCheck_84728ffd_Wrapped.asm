; ============================================================================
; SHADER: indirect_light_probes:CS_IrradianceCache_InsideGeometryCheck_84728ffd_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x2fc (404B, header) | INSNS: 72 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (8 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=339 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=379 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=381 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=376 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=380 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=373 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 54 stride=4 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=  3 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=347 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=143 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=327 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=353 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=134 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=380 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=373 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=54 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=3 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=339 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=379 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=381 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=376 tbl_off=0x018
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s16, s5
  0008: s_mov_b32 s17, 0
  000c: v_mov_b32_e32 v1, 13
  0010: s_load_dwordx4 s[0:3], s[16:17], 32
  0018: v_lshl_add_u32 v0, s10, 5, v0
  0020: s_waitcnt lgkmcnt(0)
  0024: buffer_load_format_x v1, v1, s[0:3], 0 idxen
  002c: s_waitcnt vmcnt(0)
  0030: v_cmpx_gt_u32_e32 v1, v0
  0034: s_cbranch_execz 86                                   ; -> L_0190
  0038: s_load_dwordx4 s[4:7], s[16:17], null
  0040: s_load_dwordx4 s[0:3], s[16:17], 64
  0048: s_waitcnt lgkmcnt(0)
  004c: buffer_load_format_xy v[0:1], v0, s[4:7], 0 idxen
  0054: v_nop
  0058: s_load_dwordx4 s[4:7], s[16:17], 0x80
  0060: s_load_dwordx4 s[12:15], s[16:17], 0xa0
  0068: s_load_dwordx4 s[8:11], s[16:17], 96
  0070: s_waitcnt vmcnt(0), lgkmcnt(0)
  0074: buffer_load_format_x v2, v1, s[4:7], 0 idxen
  007c: buffer_load_format_x v3, v1, s[12:15], 0 idxen
  0084: buffer_load_format_x v4, v1, s[8:11], 0 idxen
  008c: buffer_load_format_x v5, v1, s[0:3], 0 idxen
  0094: v_nop
  0098: s_load_dwordx4 s[0:3], s[16:17], 0xe0
  00a0: s_load_dwordx4 s[4:7], s[16:17], 0xc0
  00a8: v_lshrrev_b32_e32 v8, 29, v0
  00ac: v_and_b32_e32 v0, 0xfffffff, v0
  00b4: s_waitcnt lgkmcnt(0)
  00b8: s_buffer_load_dword s0, s[0:3], 20
  00c0: s_waitcnt vmcnt(3)
  00c4: v_lshrrev_b32_e32 v6, 7, v2
  00c8: s_waitcnt vmcnt(2)
  00cc: v_lshlrev_b32_e32 v3, 17, v3
  00d0: s_waitcnt vmcnt(1)
  00d4: v_cmp_lt_u32_e32 vcc_lo, 31, v4
  00d8: v_lshlrev_b32_e32 v7, 7, v6
  00dc: v_and_b32_e32 v3, 0x1ffe0000, v3                     ; 0x1ffe0000=f16(0,0.0078049)
  00e4: v_sub_nc_u32_e32 v2, v2, v7
  00e8: s_waitcnt lgkmcnt(0)
  00ec: v_mul_lo_u32 v7, s0, v8
  00f4: v_cndmask_b32_e32 v3, 0, v3, vcc_lo
  00f8: v_lshrrev_b32_e32 v8, 4, v2
  00fc: v_lshrrev_b32_e32 v2, 1, v2
  0100: v_and_or_b32 v1, v1, 0x1ffff, v3
  010c: v_add_nc_u32_e32 v0, v7, v0
  0110: v_cmp_gt_u32_e32 vcc_lo, v6, v8
  0114: s_waitcnt vmcnt(0)
  0118: s_mov_b32 null, 0
  011c: v_cmp_gt_u32_e64 s0, v5, v2
  0124: s_or_b32 s1, vcc_lo, s0
  0128: s_and_saveexec_b32 s1, s1
  012c: s_cbranch_execz 12                                   ; -> L_0160
  0130: v_cndmask_b32_e64 v2, 0, 1, vcc_lo
  0138: v_cndmask_b32_e64 v3, 0, 4, s0
  0140: v_or_b32_e32 v2, v2, v3
  0144: v_lshl_or_b32 v1, v2, 29, v1
  014c: v_mov_b32_e32 v2, v1
  0150: v_mov_b32_e32 v3, v1
  0154: v_mov_b32_e32 v4, v1
  0158: buffer_store_format_xyzw v[1:4], v0, s[4:7], 0 idxen
L_0160:
  0160: s_andn2_b32 exec_lo, s1, exec_lo
  0164: s_cbranch_execz 10                                   ; -> L_0190
  0168: buffer_load_format_x v2, v0, s[4:7], 0 idxen
  0170: s_waitcnt vmcnt(0)
  0174: v_and_or_b32 v1, v2, 2.0, v1
  017c: v_mov_b32_e32 v2, v1
  0180: v_mov_b32_e32 v3, v1
  0184: v_mov_b32_e32 v4, v1
  0188: buffer_store_format_xyzw v[1:4], v0, s[4:7], 0 idxen
L_0190:
  0190: s_endpgm
