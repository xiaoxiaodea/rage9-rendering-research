; ============================================================================
; SHADER: exe_embedded_09_off_688f991
; STAGE:  PS | WAVE: 64 | CODE: 0xf20..0xf4c (44B, header) | INSNS: 10 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (0 entries):
; PIXEL INPUTS (1 interpolants):
;   attr0: {'semantic': 1, 'mask': 15, 'index': 0, 'slot': 1, 'flags': 1}
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=descriptor     sgpr=s8..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 m0, s10
  0008: v_interp_mov_f32 v2, p0, attr0.x
  000c: v_interp_mov_f32 v3, p0, attr0.y
  0010: s_nop 0
  0014: s_nop 0
  0018: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3
  001c: s_nop 0
  0020: exp mrt0 v0, v0, off, off done compr vm
  0028: s_endpgm
