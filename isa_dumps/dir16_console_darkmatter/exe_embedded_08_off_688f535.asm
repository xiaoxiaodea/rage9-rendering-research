; ============================================================================
; SHADER: exe_embedded_08_off_688f535
; STAGE:  PS | WAVE: 64 | CODE: 0xf20..0xf48 (40B, header) | INSNS: 9 | BAD: 0 | CONST_POOL: 0B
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
  000c: s_nop 0
  0010: s_nop 0
  0014: v_cvt_pkrtz_f16_f32_e32 v0, v2, v2
  0018: s_nop 0
  001c: exp mrt0 v0, v0, off, off done compr vm
  0024: s_endpgm
