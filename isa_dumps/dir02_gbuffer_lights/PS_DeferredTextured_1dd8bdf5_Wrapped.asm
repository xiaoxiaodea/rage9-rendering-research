; ============================================================================
; SHADER: PS_DeferredTextured_1dd8bdf5_Wrapped
; STAGE:  PS | WAVE: 64 | CODE: 0xf20..0x11fc (732B, header) | INSNS: 125 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1b8 (440) reg= 15 stride=2048 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x008 (  8) reg= 11 stride=68 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x018 ( 24) reg= 18 stride=288 dw=4
; PIXEL INPUTS (3 interpolants):
;   attr0: {'semantic': 1, 'mask': 15, 'index': 0, 'slot': 1, 'flags': 2}
;   attr1: {'semantic': 2, 'mask': 3, 'index': 1, 'slot': 2, 'flags': 26}
;   attr2: {'semantic': 3, 'mask': 15, 'index': 2, 'slot': 3, 'flags': 2}
; ROOT LAYOUT (non-table + first slots):
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=28 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=27 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=26 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=30 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=29 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=295 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=321 tbl_off=0x008
;   slot= 0 type=table          sgpr=s8..s8 base_reg=359 tbl_off=0x010
;   slot= 0 type=table          sgpr=s8..s8 base_reg=135 tbl_off=0x018
;   slot= 0 type=table          sgpr=s8..s8 base_reg=324 tbl_off=0x020
;   slot= 0 type=table          sgpr=s8..s8 base_reg=6 tbl_off=0x028
;   slot= 0 type=table          sgpr=s8..s8 base_reg=358 tbl_off=0x030
;   slot= 0 type=table          sgpr=s8..s8 base_reg=305 tbl_off=0x038
;   slot= 1 type=table          sgpr=s9..s9 base_reg=66 tbl_off=0x010
;   slot= 1 type=table          sgpr=s9..s9 base_reg=18 tbl_off=0x018
;   slot= 1 type=table          sgpr=s9..s9 base_reg=4 tbl_off=0x020
;   slot= 1 type=table          sgpr=s9..s9 base_reg=0 tbl_off=0x028
;   slot= 1 type=table          sgpr=s9..s9 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s9..s9 base_reg=11 tbl_off=0x008
;   slot= 2 type=table          sgpr=s10..s10 base_reg=4 tbl_off=0x000
;   slot= 3 type=descriptor     sgpr=s11..s12 base_reg=2 tbl_off=0x000
;   slot= 4 type=constants      sgpr=s13..s14 base_reg=501 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s15..s15 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s16..s16 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 m0, s17
  0008: s_mov_b32 s2, s9
  000c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 3
  0014: v_interp_p1ll_f16 v7, v0, attr1.x high
  001c: v_interp_p1ll_f16 v8, v0, attr1.x
  0024: v_interp_p1ll_f16 v11, v0, attr1.y
  002c: s_mov_b32 s9, 0
  0030: s_mov_b32 s3, 0
  0034: v_interp_p2_f16 v14, v1, attr1.x, v7 high
  003c: v_interp_p2_f16 v8, v1, attr1.x, v8
  0044: v_interp_p2_f16 v9, v1, attr1.y, v11
  004c: s_load_dwordx4 s[4:7], s[2:3], 96
  0054: s_load_dwordx4 s[8:11], s[8:9], 0x6e0
  005c: v_fma_mix_f32 v11, v14, v14, 0 op_sel_hi:[1,1,0]
  0064: s_load_dwordx4 s[0:3], s[2:3], 32
  006c: v_interp_p1_f32 v20, v0, attr2.x
  0070: v_interp_p1_f32 v15, v0, attr2.w
  0074: v_interp_p1_f32 v16, v0, attr0.x
  0078: v_fma_mix_f32 v11, v8, v8, v11 op_sel_hi:[1,1,0]
  0080: v_interp_p1_f32 v17, v0, attr0.y
  0084: v_interp_p1_f32 v18, v0, attr0.z
  0088: v_mov_b32_e32 v4, v3
  008c: v_mov_b32_e32 v5, v2
  0090: v_fma_mix_f32 v11, v9, v9, v11 op_sel_hi:[1,1,0]
  0098: v_interp_p2_f32 v15, v1, attr2.w
  009c: v_interp_p2_f32 v16, v1, attr0.x
  00a0: v_interp_p2_f32 v17, v1, attr0.y
  00a4: v_interp_p2_f32 v18, v1, attr0.z
  00a8: v_rsq_f32_e32 v11, v11
  00ac: v_interp_p2_f32 v20, v1, attr2.x
  00b0: s_mov_b32 s13, 0x44fff000                            ; 0x44fff000=2047.5f
  00b8: s_waitcnt lgkmcnt(0)
  00bc: s_buffer_load_dwordx2 s[4:5], s[4:7], 68
  00c4: s_buffer_load_dword s6, s[8:11], 0x5f0
  00cc: v_rcp_f32_e32 v21, v15
  00d0: s_buffer_load_dword s2, s[0:3], 20
  00d8: v_bfi_b32 v6, 0x80000000, 0, 0                       ; 0x80000000=-0f
  00e4: s_mov_b32 s12, 0x3c008081                            ; 0x3c008081=0.007843138f
  00ec: v_mov_b32_e32 v10, 0
  00f0: v_fma_mix_f32 v7, v11, v14, 0 op_sel_hi:[0,1,0]
  00f8: v_fma_mix_f32 v8, v11, v8, 0 op_sel_hi:[0,1,0]
  0100: v_fma_mix_f32 v9, v11, v9, 0 op_sel_hi:[0,1,0]
  0108: v_fma_f32 v6, v6, 0.5, 0.5 clamp
  0110: v_mov_b32_e32 v12, 0.5
  0114: v_mul_legacy_f32_e32 v11, v7, v7
  0118: v_fmac_f32_e32 v11, v8, v8
  011c: s_waitcnt lgkmcnt(0)
  0120: s_add_i32 s6, s6, 19
  0124: v_fmac_f32_e32 v11, v9, v9
  0128: s_and_b32 s0, s6, 63
  012c: v_cvt_f32_ubyte0_e32 v19, s0
  0130: v_rsq_f32_e32 v14, v11
  0134: v_fmac_f32_e32 v4, 0x40b2d2d8, v19                   ; 0x40b2d2d8=5.588238f
  013c: v_fmac_f32_e32 v5, 0x40b2d2d8, v19                   ; 0x40b2d2d8=5.588238f
  0144: v_mul_legacy_f32_e32 v4, 0x3bbf4590, v4              ; 0x3bbf4590=0.00583715f
  014c: v_mul_legacy_f32_e32 v13, v14, v8
  0150: v_mul_legacy_f32_e32 v22, v14, v7
  0154: v_mul_legacy_f32_e32 v9, v14, v9
  0158: v_interp_p1_f32 v14, v0, attr2.y
  015c: v_fmac_f32_e32 v4, 0x3d897143, v5                    ; 0x3d897143=0.06711056f
  0164: v_add_f32_e64 v11, |v22|, |v13|
  016c: v_interp_p2_f32 v14, v1, attr2.y
  0170: v_fract_f32_e32 v1, v4
  0174: v_cvt_f32_ubyte1_e32 v4, s2
  0178: v_add_f32_e64 v11, v11, |v9|
  0180: v_mul_legacy_f32_e32 v1, 0x4253ee82, v1              ; 0x4253ee82=52.98292f
  0188: v_mul_legacy_f32_e32 v15, 0x3b808081, v4             ; 0x3b808081=0.003921569f
  0190: v_rcp_f32_e32 v11, v11
  0194: v_fract_f32_e32 v1, v1
  0198: v_fma_f32 v1, v1, s12, 0xbb808081                    ; 0xbb808081=-0.003921569f
  01a4: v_mul_legacy_f32_e32 v0, v22, v11
  01a8: v_mul_legacy_f32_e64 v9, v9, -v11 clamp
  01b0: v_max_f32_e64 v23, v1, v1 clamp
  01b8: v_cmp_le_f32_e32 vcc, 0, v0
  01bc: v_mul_legacy_f32_e32 v0, v13, v11
  01c0: v_cmp_le_f32_e64 s[0:1], 0, v0
  01c8: v_cndmask_b32_e64 v0, -v9, v9, s[0:1]
  01d0: v_cndmask_b32_e64 v9, -v9, v9, vcc
  01d8: v_fmac_f32_e32 v0, v13, v11
  01dc: v_fmac_f32_e32 v9, v22, v11
  01e0: v_fma_f32 v11, v20, v21, -v2
  01e8: v_fma_f32 v13, v14, v21, -v3
  01f0: v_cvt_f32_ubyte0_e32 v3, s2
  01f4: v_fma_f32 v0, 0x44fff000, v0, s13                    ; 0x44fff000=2047.5f
  0200: v_fma_f32 v5, 0x44fff000, v9, s13                    ; 0x44fff000=2047.5f
  020c: v_add_f32_e64 v22, v6, v1 clamp
  0214: v_fmac_f32_e64 v11, s4, 0.5
  021c: v_mul_legacy_f32_e32 v14, 0x3b808081, v3             ; 0x3b808081=0.003921569f
  0224: v_cvt_u32_f32_e32 v0, v0
  0228: v_cvt_u32_f32_e32 v2, v5
  022c: v_fmac_f32_e64 v13, s5, 0.5
  0234: v_lshl_or_b32 v2, v2, 12, v0
  023c: v_cvt_f32_ubyte0_e32 v0, v0
  0240: v_cvt_f32_ubyte1_e32 v3, v2
  0244: v_mul_legacy_f32_e32 v19, 0x3b808081, v0             ; 0x3b808081=0.003921569f
  024c: s_nop 0
  0250: s_nop 0
  0254: v_cvt_pkrtz_f16_f32_e32 v0, v16, v17
  0258: v_cvt_pkrtz_f16_f32_e32 v1, v18, v10
  025c: exp mrt0 v0, v0, v1, v1 compr
  0264: v_cvt_f32_ubyte2_e32 v2, v2
  0268: v_mul_legacy_f32_e32 v20, 0x3b808081, v3             ; 0x3b808081=0.003921569f
  0270: v_mul_legacy_f32_e32 v21, 0x3b808081, v2             ; 0x3b808081=0.003921569f
  0278: s_nop 0
  027c: s_nop 0
  0280: v_cvt_pkrtz_f16_f32_e32 v2, v10, v19
  0284: v_cvt_pkrtz_f16_f32_e32 v3, v20, v21
  0288: exp mrt1 v2, v2, v3, v3 compr
  0290: s_nop 0
  0294: s_nop 0
  0298: v_cvt_pkrtz_f16_f32_e32 v4, v10, v10
  029c: v_cvt_pkrtz_f16_f32_e32 v5, v10, v12
  02a0: exp mrt2 v4, v4, v5, v5 compr
  02a8: s_nop 0
  02ac: s_nop 0
  02b0: v_cvt_pkrtz_f16_f32_e32 v6, v22, v23
  02b4: v_cvt_pkrtz_f16_f32_e32 v7, v14, v15
  02b8: exp mrt3 v6, v6, v7, v7 compr
  02c0: s_nop 0
  02c4: s_nop 0
  02c8: v_cvt_pkrtz_f16_f32_e32 v8, v11, v13
  02cc: s_nop 0
  02d0: exp mrt4 v8, v8, off, off done compr vm
  02d8: s_endpgm
