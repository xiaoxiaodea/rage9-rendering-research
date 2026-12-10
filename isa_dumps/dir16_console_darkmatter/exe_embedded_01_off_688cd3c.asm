; ============================================================================
; SHADER: exe_embedded_01_off_688cd3c
; STAGE:  VS | WAVE: 64 | CODE: 0x320..0x3f4 (212B, header) | INSNS: 41 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (1 entries):
;   srv  root=descriptor   slot= 0 sgpr=s8  tbl_off=0x000 (  0) reg=  0 stride=1 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=descriptor     sgpr=s8..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s3, 0x11014fac                             ; 0x11014fac=f16(30.688,0.00061083)
  000c: s_mov_b32 s2, -1
  0010: s_mov_b32 s0, s8
  0014: s_or_b32 s1, s9, 0x10000
  001c: v_mov_b32_e32 v1, 0
  0020: s_buffer_load_dword s4, s[0:3], null
  0028: v_mov_b32_e32 v2, 0
  002c: v_mov_b32_e32 v3, 0
  0030: s_waitcnt lgkmcnt(0)
  0034: s_and_b32 s5, s4, 15
  0038: s_cmp_lg_u32 s5, 3
  003c: s_cbranch_scc1 10                                    ; -> L_0068
  0040: s_lshr_b32 s5, s4, 3
  0044: s_lshr_b32 s4, s4, 7
  0048: s_and_b32 s5, s5, 60
  004c: s_and_b32 s4, s4, 0x1fffffc
  0054: v_mul_lo_u32 v1, s5, v0
  005c: v_add_nc_u32_e32 v1, s4, v1
  0060: buffer_load_dwordx3 v[1:3], v1, s[0:3], 0 offen
L_0068:
  0068: s_buffer_load_dword s4, s[0:3], 12
  0070: v_mov_b32_e32 v4, 0
  0074: v_mov_b32_e32 v5, 0
  0078: v_mov_b32_e32 v6, 0
  007c: v_mov_b32_e32 v7, 0
  0080: s_waitcnt lgkmcnt(0)
  0084: s_and_b32 s5, s4, 15
  0088: s_cmp_lg_u32 s5, 4
  008c: s_cbranch_scc1 10                                    ; -> L_00b8
  0090: s_lshr_b32 s5, s4, 3
  0094: s_lshr_b32 s4, s4, 7
  0098: s_and_b32 s5, s5, 60
  009c: s_and_b32 s4, s4, 0x1fffffc
  00a4: v_mul_lo_u32 v0, s5, v0
  00ac: v_add_nc_u32_e32 v0, s4, v0
  00b0: buffer_load_dwordx4 v[4:7], v0, s[0:3], 0 offen
L_00b8:
  00b8: v_mov_b32_e32 v0, 1.0
  00bc: s_waitcnt vmcnt(0)
  00c0: exp pos0 v1, v2, v3, v0 done
  00c8: exp param0 v4, v5, v6, v7
  00d0: s_endpgm
