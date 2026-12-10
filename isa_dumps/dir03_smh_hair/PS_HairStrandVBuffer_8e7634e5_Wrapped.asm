; ============================================================================
; SHADER: PS_HairStrandVBuffer_8e7634e5_Wrapped
; STAGE:  PS | WAVE: 64 | CODE: 0xf20..0x1098 (376B, header) | INSNS: 69 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x068 (104) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   cbv  root=constants    slot= 2 sgpr=s10 tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; PIXEL INPUTS (2 interpolants):
;   attr0: {'semantic': 1, 'mask': 1, 'index': 0, 'slot': 1, 'flags': 1}
;   attr1: {'semantic': 2, 'mask': 1, 'index': 1, 'slot': 2, 'flags': 2}
; ROOT LAYOUT (non-table + first slots):
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=136 tbl_off=0x030
;   slot= 0 type=table          sgpr=s8..s8 base_reg=132 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s8..s8 base_reg=133 tbl_off=0x010
;   slot= 0 type=table          sgpr=s8..s8 base_reg=134 tbl_off=0x018
;   slot= 0 type=table          sgpr=s8..s8 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s8..s8 base_reg=135 tbl_off=0x028
;   slot= 0 type=table          sgpr=s8..s8 base_reg=137 tbl_off=0x038
;   slot= 1 type=table          sgpr=s9..s9 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s9..s9 base_reg=0 tbl_off=0x008
;   slot= 2 type=constants      sgpr=s10..s13 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s14..s14 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s9, 0
  0008: s_mul_i32 s6, s13, 0x150
  0010: s_load_dwordx4 s[0:3], s[8:9], 0x2a0
  0018: s_addk_i32 s6, 0x8c
  001c: v_cvt_u32_f32_e32 v6, v2
  0020: v_cvt_u32_f32_e32 v7, v3
  0024: s_mov_b32 m0, s15
  0028: s_mov_b64 s[4:5], exec
  002c: v_interp_mov_f32 v5, p0, attr0.x
  0030: v_and_b32_e32 v6, 1, v6
  0034: v_lshlrev_b32_e32 v7, 1, v7
  0038: v_and_or_b32 v6, v7, 2, v6
  0040: v_lshlrev_b32_e64 v6, v6, 1
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dword s0, s[0:3], s6
  0054: s_mov_b64 s[6:7], exec
  0058: s_waitcnt lgkmcnt(0)
  005c: s_lshr_b32 s0, s0, 24
  0060: v_and_b32_e32 v7, s0, v6
  0064: v_mov_b32_e32 v6, -1
  0068: v_cmpx_ne_u32_e32 0, v7
  006c: s_cbranch_execz 29                                   ; -> L_00e4
  0070: s_load_dwordx4 s[0:3], s[8:9], 0x1a0
  0078: s_mov_b32 m0, s15
  007c: v_interp_p1_f32 v0, v0, attr1.x
  0080: v_interp_p2_f32 v0, v1, attr1.x
  0084: v_lshrrev_b32_e32 v1, 23, v5
  0088: s_waitcnt lgkmcnt(0)
  008c: s_buffer_load_dword s0, s[0:3], 0x5f0
  0094: s_waitcnt lgkmcnt(0)
  0098: v_add3_u32 v1, v1, s0, 37
  00a0: v_and_b32_e32 v1, 63, v1
  00a4: v_cvt_f32_ubyte0_e32 v1, v1
  00a8: v_fmac_f32_e32 v3, 0x40b2d2d8, v1                    ; 0x40b2d2d8=5.588238f
  00b0: v_fmac_f32_e32 v2, 0x40b2d2d8, v1                    ; 0x40b2d2d8=5.588238f
  00b8: v_mul_legacy_f32_e32 v3, 0x3bbf4590, v3              ; 0x3bbf4590=0.00583715f
  00c0: v_fmac_f32_e32 v3, 0x3d897143, v2                    ; 0x3d897143=0.06711056f
  00c8: v_fract_f32_e32 v1, v3
  00cc: v_mul_legacy_f32_e32 v1, 0x4253ee82, v1              ; 0x4253ee82=52.98292f
  00d4: v_fract_f32_e32 v1, v1
  00d8: v_cmp_lt_f32_e32 vcc, v0, v1
  00dc: v_cndmask_b32_e64 v6, 0, -1, vcc
L_00e4:
  00e4: s_mov_b64 exec, s[6:7]
  00e8: s_mov_b64 s[0:1], exec
  00ec: v_cmpx_eq_u32_e32 -1, v6
  00f0: s_andn2_b64 s[4:5], s[4:5], exec
  00f4: s_cbranch_scc0 28                                    ; -> L_0168
  00f8: s_and_b64 exec, s[0:1], s[4:5]
  00fc: v_max_f32_e64 v0, v4, v4 clamp
  0104: v_fma_f32 v0, 0x4b7fffff, v0, 0.5                    ; 0x4b7fffff=1.677722e+07f
  0110: v_cvt_u32_f32_e32 v0, v0
  0114: v_lshlrev_b64 v[0:1], 13, v[0:1]
  011c: v_or_b32_e32 v0, s13, v0
  0120: v_lshlrev_b64 v[0:1], 23, v[0:1]
  0128: v_and_or_b32 v0, v5, 0x7fffff, v0
  0134: v_lshlrev_b64 v[0:1], 3, v[0:1]
  013c: v_or_b32_e32 v0, s10, v0
  0140: v_lshlrev_b32_e32 v2, 1, v0
  0144: v_alignbit_b32 v3, v1, v0, 31
  014c: s_nop 0
  0150: s_nop 0
  0154: v_cvt_pkrtz_f16_f32_e32 v0, v2, v3
  0158: s_nop 0
  015c: exp mrt0 v0, v0, off, off done compr vm
  0164: s_endpgm
L_0168:
  0168: s_mov_b64 exec, s[4:5]
  016c: exp null off, off, off, off done vm
  0174: s_endpgm
