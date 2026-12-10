; ============================================================================
; SHADER: hair_resolve:CS_ResolveToGBufferTiled_0_4de2e9e0_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x2490 (9000B, header) | INSNS: 1647 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (28 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 73 stride=416 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x058 ( 88) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 77 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 72 stride=176 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e0 (224) reg=109 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f0 (240) reg=110 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg= 79 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x100 (256) reg= 80 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=238 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=232 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=237 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 15 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 20 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 22 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 23 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 18 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 19 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 21 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 17 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 16 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg= 17 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=107 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=227 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=106 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=240 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=241 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=237 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=20 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=23 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=238 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=232 tbl_off=0x010
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s84, s5
  0018: s_mov_b32 s85, 0
  001c: s_load_dwordx4 s[0:3], s[84:85], 32
  0024: s_waitcnt lgkmcnt(0)
  0028: s_buffer_load_dword s5, s[0:3], null
  0030: s_waitcnt lgkmcnt(0)
  0034: s_cmp_ge_u32 s7, s5
  0038: s_cbranch_scc1 0x8ba                                 ; -> L_2324
  003c: s_load_dwordx4 s[8:11], s[84:85], 0x1c0
  0044: s_add_i32 s7, s7, 8
  0048: s_lshl_b32 s5, s7, 2
  004c: s_buffer_load_dword s0, s[0:3], s5
  0054: s_waitcnt lgkmcnt(0)
  0058: s_buffer_load_dwordx2 s[2:3], s[8:11], null
  0060: s_and_b32 s1, s0, 0xffff
  0068: s_lshr_b32 s0, s0, 16
  006c: v_add_nc_u32_e32 v0, s1, v0
  0070: v_add_nc_u32_e32 v1, s0, v1
  0074: s_waitcnt lgkmcnt(0)
  0078: v_cmp_le_u32_e32 vcc_lo, s2, v0
  007c: v_cmp_le_u32_e64 s0, s3, v1
  0084: s_or_b32 s0, vcc_lo, s0
  0088: s_xor_b32 s0, s0, -1
  008c: s_and_saveexec_b32 s0, s0
  0090: s_cbranch_execz 0x8a4                                ; -> L_2324
  0094: s_load_dwordx8 s[8:15], s[84:85], 96
  009c: v_mov_b32_e32 v11, 0
  00a0: v_mov_b32_e32 v27, 0
  00a4: v_mov_b32_e32 v3, 0
  00a8: v_mov_b32_e32 v2, -1
  00ac: s_mov_b32 s86, exec_lo
  00b0: v_mov_b32_e32 v10, v11
  00b4: v_mov_b32_e32 v25, v27
  00b8: v_mov_b32_e32 v26, v11
  00bc: v_mov_b32_e32 v29, v11
  00c0: v_mov_b32_e32 v31, v11
  00c4: v_mov_b32_e32 v30, v11
  00c8: v_mov_b32_e32 v15, v11
  00cc: v_mov_b32_e32 v24, v11
  00d0: v_mov_b32_e32 v22, v11
  00d4: v_mov_b32_e32 v23, v11
  00d8: v_mov_b32_e32 v16, v11
  00dc: v_mov_b32_e32 v18, v11
  00e0: v_mov_b32_e32 v17, v11
  00e4: v_mov_b32_e32 v21, v11
  00e8: s_waitcnt lgkmcnt(0)
  00ec: image_load v[4:5], v[0:1], s[8:15] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  00f4: v_mov_b32_e32 v19, v11
  00f8: v_mov_b32_e32 v20, v11
  00fc: v_mov_b32_e32 v12, v11
  0100: v_mov_b32_e32 v14, v11
  0104: v_mov_b32_e32 v13, v11
  0108: v_mov_b32_e32 v32, v27
  010c: s_waitcnt vmcnt(0)
  0110: v_cmpx_ne_u64_e32 0, v[4:5]
  0114: s_cbranch_execz 0x77c                                ; -> L_1f08
  0118: s_load_dwordx8 s[8:15], s[84:85], 64
  0120: v_lshrrev_b32_e32 v2, 8, v5
  0124: v_mov_b32_e32 v11, 0
  0128: v_mov_b32_e32 v27, 0
  012c: v_mov_b32_e32 v3, 0
  0130: s_mov_b32 s87, exec_lo
  0134: v_cvt_f32_u32_e32 v2, v2
  0138: v_mov_b32_e32 v10, v11
  013c: v_mov_b32_e32 v25, v27
  0140: v_mov_b32_e32 v26, v11
  0144: v_mov_b32_e32 v29, v11
  0148: v_mul_legacy_f32_e64 v2, 0x33800001, v2 clamp        ; 0x33800001=f16(5.9605e-08,0.23438)
  0154: v_mov_b32_e32 v31, v11
  0158: v_mov_b32_e32 v30, v11
  015c: v_mov_b32_e32 v15, v11
  0160: v_mov_b32_e32 v24, v11
  0164: v_add_f32_e32 v7, 0x33000001, v2                     ; 0x33000001=f16(5.9605e-08,0.21875)
  016c: v_mov_b32_e32 v2, -1
  0170: v_mov_b32_e32 v22, v11
  0174: v_mov_b32_e32 v23, v11
  0178: s_waitcnt lgkmcnt(0)
  017c: image_load v6, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0184: v_mov_b32_e32 v16, v11
  0188: v_mov_b32_e32 v18, v11
  018c: v_mov_b32_e32 v17, v11
  0190: v_mov_b32_e32 v21, v11
  0194: v_mov_b32_e32 v19, v11
  0198: v_mov_b32_e32 v20, v11
  019c: v_mov_b32_e32 v12, v11
  01a0: v_mov_b32_e32 v14, v11
  01a4: v_mov_b32_e32 v13, v11
  01a8: v_mov_b32_e32 v32, v27
  01ac: s_waitcnt vmcnt(0)
  01b0: v_cmpx_ge_f32_e32 v7, v6
  01b4: s_cbranch_execz 0x754                                ; -> L_1f08
  01b8: s_load_dwordx4 s[64:67], s[84:85], 0x1a0
  01c0: v_bfe_u32 v2, v4, 1, 3
  01c8: v_alignbit_b32 v6, v5, v4, 27
  01d0: v_mov_b32_e32 v11, 0
  01d4: v_mov_b32_e32 v27, 0
  01d8: v_bfe_u32 v3, v4, 4, 23
  01e0: v_cvt_f32_u32_e32 v7, s2
  01e4: v_and_b32_e32 v9, 0x1fff, v6
  01ec: v_cvt_f32_u32_e32 v8, s3
  01f0: v_cvt_f32_u32_e32 v4, v0
  01f4: v_cvt_f32_u32_e32 v5, v1
  01f8: v_add_co_u32 v2, s0, v2, -1
  0200: v_readfirstlane_b32 s88, v7
  0204: v_readfirstlane_b32 s89, v8
  0208: v_add_nc_u32_e32 v28, 1, v9
  020c: v_mov_b32_e32 v33, 1
  0210: v_cvt_f32_u32_e32 v6, v3
  0214: v_cndmask_b32_e64 v7, 0, v2, s0
  021c: v_add_f32_e32 v8, 0.5, v4
  0220: v_add_f32_e32 v9, 0.5, v5
  0224: s_waitcnt lgkmcnt(0)
  0228: s_buffer_load_dwordx4 s[68:71], s[64:67], 0xa0
  0230: v_mov_b32_e32 v10, v11
  0234: v_mov_b32_e32 v25, v27
  0238: v_mov_b32_e32 v26, v11
  023c: v_mov_b32_e32 v29, v11
  0240: v_mov_b32_e32 v31, v11
  0244: v_mov_b32_e32 v30, v11
  0248: v_mov_b32_e32 v15, v11
  024c: v_mov_b32_e32 v24, v11
  0250: v_mov_b32_e32 v22, v11
  0254: v_mov_b32_e32 v23, v11
  0258: v_mov_b32_e32 v16, v11
  025c: v_mov_b32_e32 v18, v11
  0260: v_mov_b32_e32 v17, v11
  0264: v_mov_b32_e32 v21, v11
  0268: v_mov_b32_e32 v19, v11
  026c: v_mov_b32_e32 v20, v11
  0270: v_mov_b32_e32 v12, v11
  0274: v_mov_b32_e32 v14, v11
  0278: v_mov_b32_e32 v13, v11
  027c: v_mov_b32_e32 v32, v27
  0280: s_mov_b32 s5, 0
  0284: s_mov_b32 s7, 0
  0288: s_waitcnt lgkmcnt(0)
  028c: s_mov_b32 s71, exec_lo
  0290: s_mov_b32 s90, exec_lo
  0294: s_branch 2                                           ; -> L_02a0
L_0298:
  0298: s_and_b32 exec_lo, s1, s90
  029c: s_nop 0
L_02a0:
  02a0: s_load_dwordx4 s[8:11], s[4:5], 0x240
  02a8: s_load_dwordx4 s[12:15], s[4:5], 0x2a0
  02b0: v_readfirstlane_b32 s1, v28
  02b4: s_mov_b32 s96, -1
  02b8: s_add_u32 s2, s1, -1
  02bc: s_mul_i32 s93, s2, 0x150
  02c4: s_add_i32 s2, s93, 88
  02cc: s_add_i32 s3, s93, 0x120
  02d4: s_waitcnt lgkmcnt(0)
  02d8: s_buffer_load_dword s95, s[12:15], s2
  02e0: s_waitcnt lgkmcnt(0)
  02e4: s_mulk_i32 s95, 0xb0
  02e8: s_buffer_load_dword s2, s[8:11], s95
  02f0: s_buffer_load_dword s3, s[12:15], s3
  02f8: s_waitcnt lgkmcnt(0)
  02fc: v_mov_b32_e32 v2, s2
  0300: s_lshl_b32 s94, s3, 5
  0304: s_cmp_lt_i32 s2, 0
  0308: s_cbranch_scc1 11                                    ; -> L_0338
  030c: s_nop 0
  0310: s_load_dwordx4 s[8:11], s[4:5], 0x320
  0318: s_mul_i32 s2, s2, 48
  031c: s_add_i32 s2, s2, 28
  0320: s_waitcnt lgkmcnt(0)
  0324: s_buffer_load_dword s2, s[8:11], s2
  032c: s_waitcnt lgkmcnt(0)
  0330: s_lshr_b32 s96, s2, 16
  0334: s_nop 0
L_0338:
  0338: s_mov_b32 s91, exec_lo
  033c: v_cmpx_eq_u32_e32 s1, v28
  0340: s_cbranch_execz 0x6e7                                ; -> L_1ee0
  0344: s_nop 0
  0348: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0350: s_add_i32 s1, s93, 84
  0358: v_mov_b32_e32 v32, 0
  035c: v_mov_b32_e32 v25, 0
  0360: v_mov_b32_e32 v27, 0
  0364: v_mov_b32_e32 v33, 0
  0368: s_mov_b32 s92, exec_lo
  036c: s_waitcnt lgkmcnt(0)
  0370: s_buffer_load_dword s2, s[8:11], s1
  0378: s_waitcnt lgkmcnt(0)
  037c: s_lshr_b32 s3, s2, 24
  0380: s_bfe_u32 s2, s2, 0x80010
  0388: v_mov_b32_e32 v10, s3
  038c: s_add_i32 s3, s93, 0x10c
  0394: v_cndmask_b32_e64 v10, s2, v10, s0
  039c: s_add_i32 s2, s93, 0x100
  03a4: s_buffer_load_dword s12, s[8:11], s3
  03ac: s_buffer_load_dwordx2 s[2:3], s[8:11], s2
  03b4: v_add_nc_u32_e32 v34, -1, v10
  03b8: v_cvt_f32_u32_e32 v13, v34
  03bc: v_rcp_iflag_f32_e32 v11, v13
  03c0: s_waitcnt lgkmcnt(0)
  03c4: s_add_i32 s12, s12, s3
  03c8: v_mul_legacy_f32_e32 v11, v6, v11
  03cc: v_trunc_f32_e32 v11, v11
  03d0: v_mad_f32 v12, -v11, v13, v6
  03d8: v_cvt_u32_f32_e32 v11, v11
  03dc: v_cmp_ge_f32_e64 vcc_lo, |v12|, v13
  03e4: v_add_co_ci_u32_e32 v35, vcc_lo, 0, v11, vcc_lo
  03e8: v_mov_b32_e32 v11, 0
  03ec: v_and_b32_e32 v28, 0x7fffff, v35
  03f4: v_mov_b32_e32 v13, v11
  03f8: v_mov_b32_e32 v14, v11
  03fc: v_mov_b32_e32 v12, v11
  0400: v_mov_b32_e32 v20, v11
  0404: v_mov_b32_e32 v19, v11
  0408: v_mov_b32_e32 v21, v11
  040c: v_mov_b32_e32 v17, v11
  0410: v_mov_b32_e32 v18, v11
  0414: v_mov_b32_e32 v16, v11
  0418: v_mov_b32_e32 v23, v11
  041c: v_mov_b32_e32 v22, v11
  0420: v_mov_b32_e32 v24, v11
  0424: v_mov_b32_e32 v15, v11
  0428: v_mov_b32_e32 v30, v11
  042c: v_mov_b32_e32 v31, v11
  0430: v_mov_b32_e32 v29, v11
  0434: v_mov_b32_e32 v26, v11
  0438: v_mov_b32_e32 v10, v11
  043c: v_cmpx_gt_u32_e32 s12, v28
  0440: s_cbranch_execz 0x6a5                                ; -> L_1ed8
  0444: s_nop 0
  0448: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0450: v_mul_lo_u32 v10, v35, v34
  0458: v_lshlrev_b32_e32 v18, 4, v28
  045c: v_sub_nc_u32_e32 v10, v3, v10
  0460: v_and_b32_e32 v23, 0x7fffff, v10
  0468: s_waitcnt lgkmcnt(0)
  046c: s_buffer_load_dword s12, s[8:11], s1
  0474: s_and_saveexec_b32 s3, s0
  0478: s_cbranch_execz 17                                   ; -> L_04c0
  047c: s_nop 0
  0480: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0488: s_movk_i32 s14, 0x7c
  048c: s_add_i32 s13, s93, s14
  0490: s_waitcnt lgkmcnt(0)
  0494: s_buffer_load_dwordx2 s[8:9], s[8:11], s13
  049c: s_lshr_b32 s10, s12, 24
  04a0: v_mul_lo_u32 v10, v18, s10
  04a8: v_mov_b32_e32 v11, s10
  04ac: s_waitcnt lgkmcnt(0)
  04b0: v_mul_lo_u32 v12, s9, v7
  04b8: v_add3_u32 v20, v12, v10, s8
L_04c0:
  04c0: s_andn2_b32 exec_lo, s3, exec_lo
  04c4: s_cbranch_execz 14                                   ; -> L_0500
  04c8: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  04d0: s_movk_i32 s14, 0x6c
  04d4: s_add_i32 s13, s93, s14
  04d8: s_waitcnt lgkmcnt(0)
  04dc: s_buffer_load_dword s8, s[8:11], s13
  04e4: s_bfe_u32 s9, s12, 0x80010
  04ec: v_mul_lo_u32 v10, v18, s9
  04f4: v_mov_b32_e32 v11, s9
  04f8: s_waitcnt lgkmcnt(0)
  04fc: v_add_nc_u32_e32 v20, s8, v10
L_0500:
  0500: s_mov_b32 exec_lo, s3
  0504: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  050c: v_add_nc_u32_e32 v35, -1, v11
  0510: s_waitcnt lgkmcnt(0)
  0514: s_add_i32 s12, s93, 92
  051c: v_add_nc_u32_e32 v34, 12, v20
  0520: v_mov_b32_e32 v12, 0
  0524: s_mov_b32 s3, exec_lo
  0528: v_max_i32_e32 v21, 0, v35
  052c: v_min_i32_e32 v17, v23, v21
  0530: v_add_nc_u32_e32 v14, 1, v17
  0534: v_add_nc_u32_e32 v15, -1, v17
  0538: v_lshl_add_u32 v13, v17, 4, v20
  0540: v_cmp_ne_u32_e32 vcc_lo, 0, v17
  0544: s_buffer_load_dwordx4 s[72:75], s[8:11], s12
  054c: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  0554: v_min_i32_e32 v11, v14, v21
  0558: v_max_i32_e32 v14, 0, v15
  055c: v_lshl_add_u32 v11, v11, 4, v20
  0564: v_lshl_add_u32 v14, v14, 4, v20
  056c: s_waitcnt lgkmcnt(0)
  0570: v_cvt_f32_f16_e32 v24, s73
  0574: buffer_load_dwordx3 v[29:31], v11, s[8:11], 0 offen
  057c: buffer_load_dwordx4 v[42:45], v13, s[8:11], 0 offen
  0584: buffer_load_dwordx3 v[14:16], v14, s[8:11], 0 offen
  058c: buffer_load_dword v13, v20, s[8:11], 0 offen offset:12
  0594: v_cvt_f32_f16_e32 v20, s74
  0598: s_lshr_b32 s8, s74, 16
  059c: v_sub_f32_e32 v22, 0, v20
  05a0: s_waitcnt vmcnt(2)
  05a4: v_cvt_f32_u32_sdwa v19, v43 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  05ac: s_waitcnt vmcnt(1)
  05b0: v_cvt_f32_u32_sdwa v15, v15 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  05b8: v_cvt_f32_u32_sdwa v14, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  05c0: v_cvt_f32_f16_e32 v11, v45
  05c4: v_mul_legacy_f32_e32 v17, 0x37800080, v19            ; 0x37800080=1.525902e-05f
  05cc: v_cvt_f32_u32_sdwa v19, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  05d4: v_mul_legacy_f32_e32 v21, 0x37800080, v15            ; 0x37800080=1.525902e-05f
  05dc: v_sub_f32_e32 v30, 0, v24
  05e0: v_cndmask_b32_e32 v10, 0, v11, vcc_lo
  05e4: v_mul_legacy_f32_e32 v26, 0x37800080, v19            ; 0x37800080=1.525902e-05f
  05ec: v_cvt_f32_f16_e32 v19, s8
  05f0: s_lshr_b32 s8, s73, 16
  05f4: v_cvt_f32_f16_e32 v27, s8
  05f8: s_lshr_b32 s8, s75, 16
  05fc: v_fma_f32 v15, -v21, v19, v22
  0604: v_mul_legacy_f32_e32 v21, 0x37800080, v14            ; 0x37800080=1.525902e-05f
  060c: v_cvt_f32_u32_sdwa v14, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0614: v_cvt_f32_f16_e32 v32, s8
  0618: v_fma_f32 v17, v17, v19, v20
  0620: v_add_f32_e32 v25, v20, v15
  0624: v_cvt_f32_u32_sdwa v15, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  062c: v_cvt_f32_f16_e32 v31, s75
  0630: v_mul_legacy_f32_e32 v39, 0x37800080, v14            ; 0x37800080=1.525902e-05f
  0638: v_fma_f32 v11, -v21, v27, v30
  0640: v_fmac_f32_e32 v25, v19, v26
  0644: v_fma_mix_f32 v14, v17, 1.0, -v43 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  064c: v_sub_f32_e32 v33, 0, v31
  0650: v_add_f32_e32 v37, v24, v11
  0654: v_cvt_f32_u32_sdwa v11, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  065c: v_fma_f32 v16, -v39, v32, v33
  0664: v_mul_legacy_f32_e32 v26, 0x37800080, v11            ; 0x37800080=1.525902e-05f
  066c: v_mul_legacy_f32_e32 v11, 0x37800080, v15            ; 0x37800080=1.525902e-05f
  0674: v_add_f32_e32 v29, v31, v16
  0678: v_cvt_f32_u32_sdwa v15, v42 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0680: v_fmac_f32_e32 v37, v27, v26
  0684: v_fmac_f32_e32 v29, v32, v11
  0688: v_mul_legacy_f32_e32 v26, 0x37800080, v15            ; 0x37800080=1.525902e-05f
  0690: v_cvt_f32_u32_sdwa v11, v44 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0698: v_fma_f32 v21, v26, v27, v24
  06a0: v_mul_legacy_f32_e32 v26, 0x37800080, v11            ; 0x37800080=1.525902e-05f
  06a8: v_fma_mix_f32 v15, v21, 1.0, -v42 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  06b0: v_fma_f32 v11, v26, v32, v31
  06b8: v_mul_legacy_f32_e32 v26, v25, v25
  06bc: v_fma_mix_f32 v16, v11, 1.0, -v44 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  06c4: v_fmac_f32_e32 v26, v37, v37
  06c8: v_fmac_f32_e32 v26, v29, v29
  06cc: v_max_f32_e32 v26, 0x34000000, v26                   ; 0x34000000=1.192093e-07f
  06d4: v_rsq_f32_e32 v36, v26
  06d8: v_mul_legacy_f32_e32 v26, v36, v25
  06dc: v_mul_legacy_f32_e32 v47, v36, v37
  06e0: v_mul_legacy_f32_e32 v29, v36, v29
  06e4: v_cmpx_ne_u32_e32 0, v35
  06e8: s_cbranch_execz 11                                   ; -> L_0718
  06ec: s_nop 0
  06f0: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  06f8: v_lshl_add_u32 v12, v35, 4, v34
  0700: s_waitcnt lgkmcnt(0)
  0704: buffer_load_dword v12, v12, s[8:11], 0 offen
  070c: s_waitcnt vmcnt(0)
  0710: v_cvt_f32_f16_e32 v12, v12
  0714: s_nop 0
L_0718:
  0718: s_mov_b32 exec_lo, s3
  071c: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0724: v_lshl_add_u32 v23, v23, 1, 2
  072c: s_waitcnt lgkmcnt(0)
  0730: s_buffer_load_dword s3, s[8:11], s1
  0738: s_and_saveexec_b32 s1, s0
  073c: s_cbranch_execz 16                                   ; -> L_0780
  0740: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0748: s_movk_i32 s14, 0x7c
  074c: s_add_i32 s12, s93, s14
  0750: s_waitcnt lgkmcnt(0)
  0754: s_buffer_load_dwordx2 s[8:9], s[8:11], s12
  075c: s_lshr_b32 s10, s3, 24
  0760: v_mul_lo_u32 v18, v18, s10
  0768: v_mov_b32_e32 v34, s10
  076c: s_waitcnt lgkmcnt(0)
  0770: v_mul_lo_u32 v35, s9, v7
  0778: v_add3_u32 v18, v35, v18, s8
L_0780:
  0780: s_andn2_b32 exec_lo, s1, exec_lo
  0784: s_cbranch_execz 14                                   ; -> L_07c0
  0788: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0790: s_movk_i32 s14, 0x6c
  0794: s_waitcnt lgkmcnt(0)
  0798: s_bfe_u32 s3, s3, 0x80010
  07a0: s_add_i32 s12, s93, s14
  07a4: v_mul_lo_u32 v18, v18, s3
  07ac: v_mov_b32_e32 v34, s3
  07b0: s_buffer_load_dword s8, s[8:11], s12
  07b8: s_waitcnt lgkmcnt(0)
  07bc: v_add_nc_u32_e32 v18, s8, v18
L_07c0:
  07c0: s_mov_b32 exec_lo, s1
  07c4: v_add_nc_u32_e32 v34, -1, v34
  07c8: v_lshrrev_b32_e32 v23, 1, v23
  07cc: s_load_dwordx4 s[76:79], s[4:5], 0x1e0
  07d4: s_add_i32 s74, s95, 48
  07d8: s_load_dwordx4 s[80:83], s[4:5], 0x240
  07e0: v_max_i32_e32 v34, 0, v34
  07e4: s_add_i32 s46, s95, 0x70
  07ec: s_buffer_load_dwordx16 s[24:39], s[64:67], 0x160
  07f4: s_waitcnt vmcnt(0)
  07f8: v_lshlrev_b32_e32 v13, 4, v13
  07fc: v_mad_u32_u24 v28, v28, 12, s2
  0804: v_min_i32_e32 v23, v23, v34
  0808: v_and_b32_e32 v13, 48, v13
  080c: v_add_nc_u32_e32 v35, -1, v23
  0810: v_cmp_ne_u32_e32 vcc_lo, 0, v23
  0814: v_max_i32_e32 v25, 0, v35
  0818: v_add_nc_u32_e32 v35, 1, v23
  081c: s_waitcnt lgkmcnt(0)
  0820: s_buffer_load_dwordx16 s[8:23], s[80:83], s74
  0828: s_buffer_load_dwordx8 s[56:63], s[80:83], s46
  0830: v_min_i32_e32 v39, v35, v34
  0834: v_lshl_add_u32 v34, v23, 4, v18
  083c: v_lshl_add_u32 v23, v25, 4, v18
  0844: s_buffer_load_dwordx16 s[40:55], s[64:67], 0x1a0
  084c: v_lshl_add_u32 v18, v39, 4, v18
  0854: buffer_load_dwordx4 v[34:37], v34, s[76:79], 0 offen
  085c: s_waitcnt vmcnt(0)
  0860: v_cvt_f32_u32_sdwa v41, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0868: v_cvt_f32_u32_sdwa v42, v36 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0870: v_cvt_f32_u32_sdwa v40, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0878: v_cvt_f32_f16_e32 v37, v37
  087c: v_mul_legacy_f32_e32 v41, 0x37800080, v41            ; 0x37800080=1.525902e-05f
  0884: v_mul_legacy_f32_e32 v42, 0x37800080, v42            ; 0x37800080=1.525902e-05f
  088c: v_mul_legacy_f32_e32 v38, 0x37800080, v40            ; 0x37800080=1.525902e-05f
  0894: v_cndmask_b32_e32 v37, 0, v37, vcc_lo
  0898: v_fma_f32 v41, v41, v19, v20
  08a0: v_fma_f32 v42, v42, v32, v31
  08a8: v_fma_f32 v40, v38, v27, v24
  08b0: v_fma_mix_f32 v44, v41, 1.0, -v35 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  08b8: v_fma_mix_f32 v45, v42, 1.0, -v36 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  08c0: v_fma_mix_f32 v43, v40, 1.0, -v34 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  08c8: buffer_load_dwordx3 v[34:36], v23, s[76:79], 0 offen
  08d0: s_waitcnt lgkmcnt(0)
  08d4: v_fma_f32 v54, s22, v45, s23
  08dc: v_fma_f32 v55, s58, v45, s59
  08e4: v_fma_f32 v45, s62, v45, s63
  08ec: v_fmac_f32_e32 v54, s21, v44
  08f0: v_fmac_f32_e32 v55, s57, v44
  08f4: v_fmac_f32_e32 v45, s61, v44
  08f8: v_fmac_f32_e32 v54, s20, v43
  08fc: v_fmac_f32_e32 v55, s56, v43
  0900: v_fmac_f32_e32 v45, s60, v43
  0904: v_mul_legacy_f32_e32 v43, s40, v54
  0908: v_mul_legacy_f32_e32 v44, s41, v54
  090c: v_mul_legacy_f32_e32 v54, s43, v54
  0910: v_fmac_f32_e32 v43, s44, v55
  0914: v_fmac_f32_e32 v44, s45, v55
  0918: v_fmac_f32_e32 v54, s47, v55
  091c: v_fmac_f32_e32 v43, s48, v45
  0920: v_fmac_f32_e32 v44, s49, v45
  0924: v_fmac_f32_e32 v54, s51, v45
  0928: s_waitcnt vmcnt(0)
  092c: v_cvt_f32_u32_sdwa v23, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0934: v_cvt_f32_u32_sdwa v34, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  093c: v_cvt_f32_u32_sdwa v35, v36 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0944: v_mul_legacy_f32_e32 v23, 0x37800080, v23            ; 0x37800080=1.525902e-05f
  094c: v_mul_legacy_f32_e32 v25, 0x37800080, v34            ; 0x37800080=1.525902e-05f
  0954: v_mul_legacy_f32_e32 v46, 0x37800080, v35            ; 0x37800080=1.525902e-05f
  095c: buffer_load_dwordx3 v[34:36], v18, s[76:79], 0 offen
  0964: v_fma_f32 v23, -v23, v27, v30
  096c: v_add_f32_e32 v23, v24, v23
  0970: v_fma_f32 v24, s18, v11, s19
  0978: v_fmac_f32_e32 v24, s17, v17
  097c: v_fmac_f32_e32 v24, s16, v21
  0980: s_waitcnt vmcnt(0)
  0984: v_cvt_f32_u32_sdwa v18, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  098c: v_cvt_f32_u32_sdwa v34, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0994: v_cvt_f32_u32_sdwa v35, v36 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  099c: v_mul_legacy_f32_e32 v18, 0x37800080, v18            ; 0x37800080=1.525902e-05f
  09a4: v_mul_legacy_f32_e32 v36, 0x37800080, v34            ; 0x37800080=1.525902e-05f
  09ac: v_mul_legacy_f32_e32 v35, 0x37800080, v35            ; 0x37800080=1.525902e-05f
  09b4: v_fmac_f32_e32 v23, v27, v18
  09b8: v_fma_f32 v18, -v25, v19, v22
  09c0: v_fma_f32 v22, -v46, v32, v33
  09c8: v_fma_f32 v33, s22, v16, s23
  09d0: v_add_f32_e32 v18, v20, v18
  09d4: v_add_f32_e32 v22, v31, v22
  09d8: v_fmac_f32_e32 v33, s21, v14
  09dc: v_fma_f32 v31, s14, v42, s15
  09e4: v_fmac_f32_e32 v18, v19, v36
  09e8: v_fmac_f32_e32 v22, v32, v35
  09ec: v_fma_f32 v32, s58, v16, s59
  09f4: v_fma_f32 v16, s62, v16, s63
  09fc: v_fmac_f32_e32 v33, s20, v15
  0a00: v_mul_legacy_f32_e32 v20, v18, v18
  0a04: v_fmac_f32_e32 v31, s13, v41
  0a08: v_fmac_f32_e32 v32, s57, v14
  0a0c: v_fmac_f32_e32 v16, s61, v14
  0a10: v_mul_legacy_f32_e32 v14, s40, v33
  0a14: v_fmac_f32_e32 v20, v23, v23
  0a18: v_mul_legacy_f32_e32 v49, s43, v33
  0a1c: v_fmac_f32_e32 v32, s56, v15
  0a20: v_fmac_f32_e32 v31, s12, v40
  0a24: v_fmac_f32_e32 v16, s60, v15
  0a28: v_fmac_f32_e32 v20, v22, v22
  0a2c: v_fmac_f32_e32 v14, s44, v32
  0a30: v_fmac_f32_e32 v49, s47, v32
  0a34: v_max_f32_e32 v20, 0x34000000, v20                   ; 0x34000000=1.192093e-07f
  0a3c: v_fmac_f32_e32 v14, s48, v16
  0a40: v_fmac_f32_e32 v49, s51, v16
  0a44: v_rsq_f32_e32 v20, v20
  0a48: v_add_f32_e32 v15, s52, v14
  0a4c: v_sub_f32_e32 v14, v43, v14
  0a50: v_mul_legacy_f32_e32 v19, v20, v22
  0a54: v_fma_f32 v22, s14, v11, s15
  0a5c: v_mul_legacy_f32_e32 v38, v20, v23
  0a60: v_fma_f32 v23, s10, v11, s11
  0a68: v_mul_legacy_f32_e32 v18, v20, v18
  0a6c: v_mul_legacy_f32_e32 v20, s14, v29
  0a70: v_fmac_f32_e32 v22, s13, v17
  0a74: v_mul_legacy_f32_e32 v50, s10, v19
  0a78: v_fmac_f32_e32 v23, s9, v17
  0a7c: v_mul_legacy_f32_e32 v17, s10, v29
  0a80: v_fmac_f32_e32 v20, s13, v26
  0a84: v_fmac_f32_e32 v22, s12, v21
  0a88: v_mul_legacy_f32_e32 v51, s14, v19
  0a8c: v_fmac_f32_e32 v23, s8, v21
  0a90: v_mul_legacy_f32_e32 v21, s18, v29
  0a94: v_fmac_f32_e32 v17, s9, v26
  0a98: v_fmac_f32_e32 v20, s12, v47
  0a9c: v_mul_legacy_f32_e32 v19, s18, v19
  0aa0: v_mul_legacy_f32_e32 v25, s24, v23
  0aa4: v_fmac_f32_e32 v21, s17, v26
  0aa8: v_fmac_f32_e32 v17, s8, v47
  0aac: v_mul_legacy_f32_e32 v36, s27, v23
  0ab0: v_fmac_f32_e32 v50, s9, v18
  0ab4: v_fmac_f32_e32 v51, s13, v18
  0ab8: v_fmac_f32_e32 v21, s16, v47
  0abc: v_mul_legacy_f32_e32 v47, s41, v33
  0ac0: v_fma_f32 v33, s18, v42, s19
  0ac8: v_fmac_f32_e32 v19, s17, v18
  0acc: v_fmac_f32_e32 v25, s28, v22
  0ad0: v_fmac_f32_e32 v36, s31, v22
  0ad4: v_fmac_f32_e32 v47, s45, v32
  0ad8: v_fma_f32 v32, s10, v42, s11
  0ae0: v_fmac_f32_e32 v33, s17, v41
  0ae4: v_fmac_f32_e32 v25, s32, v24
  0ae8: v_fmac_f32_e32 v36, s35, v24
  0aec: v_mul_legacy_f32_e32 v29, s25, v23
  0af0: v_fmac_f32_e32 v32, s9, v41
  0af4: v_fmac_f32_e32 v33, s16, v40
  0af8: v_add_f32_e32 v26, s36, v25
  0afc: v_add_f32_e32 v46, s39, v36
  0b00: v_fmac_f32_e32 v50, s8, v38
  0b04: v_fmac_f32_e32 v32, s8, v40
  0b08: v_fmac_f32_e32 v51, s12, v38
  0b0c: v_fmac_f32_e32 v19, s16, v38
  0b10: v_add_f32_e32 v45, v46, v26
  0b14: v_fmac_f32_e32 v29, s29, v22
  0b18: v_mul_legacy_f32_e32 v18, s24, v32
  0b1c: v_mul_legacy_f32_e32 v52, s27, v32
  0b20: v_mul_legacy_f32_e32 v38, s25, v32
  0b24: v_cmp_gt_f32_e32 vcc_lo, 0, v45
  0b28: v_fmac_f32_e32 v29, s33, v24
  0b2c: v_fmac_f32_e32 v18, s28, v31
  0b30: v_fmac_f32_e32 v52, s31, v31
  0b34: v_fmac_f32_e32 v38, s29, v31
  0b38: v_mul_legacy_f32_e32 v30, s26, v23
  0b3c: v_add_f32_e32 v34, s37, v29
  0b40: v_fmac_f32_e32 v18, s32, v33
  0b44: v_fmac_f32_e32 v52, s35, v33
  0b48: v_fmac_f32_e32 v38, s33, v33
  0b4c: v_mul_legacy_f32_e32 v40, s26, v32
  0b50: v_fmac_f32_e32 v30, s30, v22
  0b54: v_add_f32_e32 v27, s36, v18
  0b58: v_add_f32_e32 v53, s39, v52
  0b5c: v_add_f32_e32 v39, s37, v38
  0b60: v_fmac_f32_e32 v40, s30, v31
  0b64: v_fmac_f32_e32 v30, s34, v24
  0b68: v_sub_f32_e32 v18, v18, v25
  0b6c: v_add_f32_e32 v55, v53, v27
  0b70: v_sub_f32_e32 v27, v53, v27
  0b74: v_fmac_f32_e32 v40, s34, v33
  0b78: v_add_f32_e32 v35, s38, v30
  0b7c: v_sub_f32_e32 v25, v38, v29
  0b80: v_sub_f32_e32 v43, v55, v45
  0b84: v_sub_f32_e32 v38, v45, v55
  0b88: v_cmp_gt_f32_e64 s1, 0, v55
  0b90: v_add_f32_e32 v41, s38, v40
  0b94: v_sub_f32_e32 v29, v52, v36
  0b98: v_rcp_f32_e32 v52, v43
  0b9c: s_load_dwordx4 s[8:11], s[4:5], 0x1a0
  0ba4: v_fmac_f32_e32 v47, s49, v16
  0ba8: v_add_f32_e32 v16, s55, v49
  0bac: v_rcp_f32_e32 v36, v38
  0bb0: v_add_f32_e32 v48, s53, v47
  0bb4: v_sub_f32_e32 v43, v44, v47
  0bb8: v_mul_legacy_f32_e64 v38, -v45, v52 clamp
  0bc0: v_mul_legacy_f32_e64 v36, -v55, v36 clamp
  0bc8: v_cndmask_b32_e32 v45, 0, v38, vcc_lo
  0bcc: v_sub_f32_e32 v44, v46, v26
  0bd0: v_cndmask_b32_e64 v55, 0, v36, s1
  0bd8: v_cmp_gt_f32_e64 s1, 0, v27
  0be0: v_sub_f32_e32 v38, v27, v44
  0be4: v_sub_f32_e32 v36, v44, v27
  0be8: v_cmp_gt_f32_e32 vcc_lo, 0, v44
  0bec: s_waitcnt lgkmcnt(0)
  0bf0: s_buffer_load_dword s32, s[8:11], 0x5f0
  0bf8: v_rcp_f32_e32 v38, v38
  0bfc: v_rcp_f32_e32 v36, v36
  0c00: v_mul_legacy_f32_e64 v38, -v44, v38 clamp
  0c08: v_mul_legacy_f32_e64 v36, -v27, v36 clamp
  0c10: v_cndmask_b32_e32 v27, 0, v38, vcc_lo
  0c14: v_cndmask_b32_e64 v36, 0, v36, s1
  0c1c: v_max_f32_e32 v27, v45, v27
  0c20: v_max_f32_e32 v45, v55, v36
  0c24: v_sub_f32_e32 v44, v53, v39
  0c28: v_sub_f32_e32 v55, v46, v34
  0c2c: v_add_f32_e32 v39, v53, v39
  0c30: v_cmp_gt_f32_e64 s1, 0, v44
  0c38: v_sub_f32_e32 v38, v44, v55
  0c3c: v_sub_f32_e32 v36, v55, v44
  0c40: v_cmp_gt_f32_e32 vcc_lo, 0, v55
  0c44: v_rcp_f32_e32 v38, v38
  0c48: v_rcp_f32_e32 v36, v36
  0c4c: v_mul_legacy_f32_e64 v38, -v55, v38 clamp
  0c54: v_mul_legacy_f32_e64 v36, -v44, v36 clamp
  0c5c: v_cndmask_b32_e32 v55, 0, v38, vcc_lo
  0c60: v_add_f32_e32 v44, v46, v34
  0c64: v_cndmask_b32_e64 v47, 0, v36, s1
  0c6c: v_cmp_gt_f32_e64 s1, 0, v39
  0c74: v_sub_f32_e32 v38, v39, v44
  0c78: v_sub_f32_e32 v36, v44, v39
  0c7c: v_cmp_gt_f32_e32 vcc_lo, 0, v44
  0c80: v_rcp_f32_e32 v38, v38
  0c84: v_rcp_f32_e32 v36, v36
  0c88: v_mul_legacy_f32_e64 v38, -v44, v38 clamp
  0c90: v_mul_legacy_f32_e64 v36, -v39, v36 clamp
  0c98: v_cndmask_b32_e32 v39, 0, v38, vcc_lo
  0c9c: v_cmp_gt_f32_e32 vcc_lo, 0, v35
  0ca0: v_cndmask_b32_e64 v36, 0, v36, s1
  0ca8: v_max3_f32 v27, v27, v55, v39
  0cb0: v_cmp_gt_f32_e64 s1, 0, v41
  0cb8: v_max3_f32 v39, v45, v47, v36
  0cc0: v_sub_f32_e32 v45, v40, v30
  0cc4: v_sub_f32_e32 v30, v30, v40
  0cc8: v_rcp_f32_e32 v55, v45
  0ccc: v_rcp_f32_e32 v30, v30
  0cd0: v_mul_legacy_f32_e64 v40, -v35, v55 clamp
  0cd8: v_sub_f32_e32 v55, v46, v35
  0cdc: v_mul_legacy_f32_e64 v30, -v41, v30 clamp
  0ce4: v_sub_f32_e32 v41, v53, v41
  0ce8: v_cndmask_b32_e32 v40, 0, v40, vcc_lo
  0cec: v_cmp_gt_f32_e32 vcc_lo, 0, v55
  0cf0: v_cndmask_b32_e64 v30, 0, v30, s1
  0cf8: v_sub_f32_e32 v53, v41, v55
  0cfc: v_sub_f32_e32 v36, v55, v41
  0d00: v_cmp_gt_f32_e64 s1, 0, v41
  0d08: v_rcp_f32_e32 v53, v53
  0d0c: v_rcp_f32_e32 v36, v36
  0d10: v_mul_legacy_f32_e64 v53, -v55, v53 clamp
  0d18: v_mul_legacy_f32_e64 v36, -v41, v36 clamp
  0d20: v_cndmask_b32_e32 v41, 0, v53, vcc_lo
  0d24: v_cndmask_b32_e64 v53, 0, v36, s1
  0d2c: v_max3_f32 v27, v27, v40, v41
  0d34: s_waitcnt lgkmcnt(0)
  0d38: s_add_i32 s1, s32, 18
  0d3c: s_and_b32 s1, s1, 63
  0d40: v_max3_f32 v30, v39, v30, v53
  0d48: v_fma_f32 v36, v27, v18, v26
  0d50: v_fma_f32 v40, v27, v25, v34
  0d58: v_fma_f32 v38, v27, v45, v35
  0d60: v_fma_f32 v27, v27, v29, v46
  0d68: v_sub_f32_e32 v39, 1.0, v30
  0d6c: v_rcp_f32_e32 v27, v27
  0d70: v_fma_f32 v30, v39, v29, v46
  0d78: v_fmac_f32_e32 v35, v39, v45
  0d7c: v_fma_f32 v41, v39, v18, v26
  0d84: v_fma_f32 v52, v39, v25, v34
  0d8c: v_rcp_f32_e32 v30, v30
  0d90: v_mul_legacy_f32_e32 v38, v38, v27
  0d94: v_mul_legacy_f32_e32 v27, 0.5, v27
  0d98: v_rcp_f32_e32 v38, v38
  0d9c: v_mul_legacy_f32_e32 v35, v35, v30
  0da0: v_mul_legacy_f32_e32 v30, 0.5, v30
  0da4: v_rcp_f32_e32 v39, v35
  0da8: v_fma_f32 v35, v27, v36, 0.5 clamp
  0db0: v_fma_f32 v27, v27, v40, 0.5
  0db8: v_fma_f32 v40, v30, v41, 0.5 clamp
  0dc0: v_fma_f32 v30, v30, v52, 0.5 clamp
  0dc8: v_mul_legacy_f32_e32 v11, v38, v11
  0dcc: v_fma_f32 v41, s88, -v35, v8
  0dd4: v_max_f32_e64 v36, v27, v27 clamp
  0ddc: v_sub_f32_e64 v27, 1.0, v27 clamp
  0de4: v_sub_f32_e32 v35, v40, v35
  0de8: v_mul_legacy_f32_e32 v10, v38, v10
  0dec: v_sub_f32_e32 v30, v36, v30
  0df0: v_fma_f32 v27, s89, -v27, v9
  0df8: v_mul_legacy_f32_e32 v35, s88, v35
  0dfc: v_mul_legacy_f32_e32 v30, s89, v30
  0e00: v_mul_legacy_f32_e32 v36, v27, v30
  0e04: v_mul_legacy_f32_e32 v30, v30, v30
  0e08: v_sub_f32_e32 v27, v39, v38
  0e0c: v_fmac_f32_e32 v36, v41, v35
  0e10: v_fmac_f32_e32 v30, v35, v35
  0e14: v_rcp_f32_e32 v30, v30
  0e18: v_mul_legacy_f32_e64 v45, v36, v30 clamp
  0e20: v_fma_f32 v27, v27, v45, v38
  0e28: v_fmac_f32_e32 v15, v45, v14
  0e2c: v_fmac_f32_e32 v48, v45, v43
  0e30: v_fmac_f32_e32 v46, v45, v29
  0e34: v_fmac_f32_e32 v34, v45, v25
  0e38: v_rcp_f32_e32 v41, v27
  0e3c: v_cvt_f32_ubyte0_e32 v27, s1
  0e40: v_fmac_f32_e32 v26, v45, v18
  0e44: v_rcp_f32_e32 v25, v46
  0e48: v_mul_legacy_f32_e32 v27, 0x40b2d2d8, v27            ; 0x40b2d2d8=5.588238f
  0e50: v_add_f32_e32 v30, v27, v5
  0e54: v_add_f32_e32 v27, v27, v4
  0e58: v_mul_legacy_f32_e32 v29, v26, v25
  0e5c: v_mul_legacy_f32_e32 v30, 0x3bbf4590, v30            ; 0x3bbf4590=0.00583715f
  0e64: v_fmac_f32_e32 v30, 0x3d897143, v27                  ; 0x3d897143=0.06711056f
  0e6c: v_fract_f32_e32 v27, v30
  0e70: v_mul_legacy_f32_e32 v30, v38, v20
  0e74: v_mul_legacy_f32_e32 v20, v38, v21
  0e78: v_mul_legacy_f32_e32 v27, 0x4253ee82, v27            ; 0x4253ee82=52.98292f
  0e80: v_fma_f32 v19, v39, v19, -v20
  0e88: v_fract_f32_e32 v35, v27
  0e8c: v_sub_f32_e32 v27, v54, v49
  0e90: v_fmac_f32_e32 v20, v19, v45
  0e94: v_fma_f32 v46, v35, 2.0, -1.0
  0e9c: v_fmac_f32_e32 v16, v45, v27
  0ea0: v_fma_f32 v27, v39, v51, -v30
  0ea8: v_mul_legacy_f32_e32 v47, v20, v41
  0eac: v_rcp_f32_e32 v14, v16
  0eb0: v_mul_legacy_f32_e32 v16, v38, v17
  0eb4: v_fmac_f32_e32 v30, v27, v45
  0eb8: v_fma_f32 v17, v29, 0.5, 0.5
  0ec0: v_fma_f32 v43, v39, v50, -v16
  0ec8: v_mul_legacy_f32_e32 v21, v30, v41
  0ecc: v_fmac_f32_e32 v16, v43, v45
  0ed0: v_mul_legacy_f32_e32 v19, v16, v41
  0ed4: v_fma_f32 v16, v39, v42, -v11
  0edc: v_fmac_f32_e32 v11, v16, v45
  0ee0: v_mul_legacy_f32_e32 v30, v11, v41
  0ee4: v_fma_f32 v11, v39, v37, -v10
  0eec: v_fmac_f32_e32 v10, v11, v45
  0ef0: v_mul_legacy_f32_e32 v11, v34, v25
  0ef4: v_mul_legacy_f32_e32 v25, s88, v17
  0ef8: v_mul_legacy_f32_e32 v27, v10, v41
  0efc: v_fma_f32 v18, v11, -0.5, 0.5
  0f04: v_fmac_f32_e64 v11, -v48, v14 div:2
  0f0c: v_fma_f32 v10, v15, v14, -v29 div:2
  0f14: v_max_f32_e32 v14, 0x38d1b717, v12                   ; 0x38d1b717=0.0001f
  0f1c: v_rcp_f32_e32 v12, v12
  0f20: v_mul_legacy_f32_e32 v26, s89, v18
  0f24: v_mul_legacy_f32_e32 v11, s89, v11
  0f28: v_mul_legacy_f32_e32 v10, s88, v10
  0f2c: v_rcp_f32_e32 v14, v14
  0f30: v_cmp_class_f32_e64 s1, v11, 0x1f8
  0f3c: v_cmp_class_f32_e64 vcc_lo, v10, 0x1f8
  0f48: v_mul_legacy_f32_e64 v34, v27, v12 clamp
  0f50: v_cndmask_b32_e64 v11, 0, v11, s1
  0f58: s_lshr_b32 s1, s72, 16
  0f5c: v_cndmask_b32_e32 v10, 0, v10, vcc_lo
  0f60: v_cvt_f32_f16_e32 v15, s1
  0f64: s_add_i32 s1, s93, 80
  0f6c: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0f74: s_waitcnt lgkmcnt(0)
  0f78: s_buffer_load_dword s33, s[8:11], s1
  0f80: s_waitcnt lgkmcnt(0)
  0f84: s_and_b32 s1, 1, s33
  0f88: s_cmp_eq_u32 s1, 1
  0f8c: s_cselect_b32 s1, exec_lo, 0
  0f90: v_cndmask_b32_e64 v14, v15, v14, s1
  0f98: s_add_i32 s1, s93, 0x84
  0fa0: s_buffer_load_dwordx2 s[24:25], s[8:11], s1
  0fa8: s_load_dwordx8 s[8:15], s[4:5], 0x3e0
  0fb0: v_mul_legacy_f32_e64 v14, v14, v27 clamp
  0fb8: v_mul_legacy_f32_e32 v12, 0x41700000, v14            ; 0x41700000=15f
  0fc0: v_cvt_u32_f32_e32 v12, v12
  0fc4: v_min_u32_e32 v12, 14, v12
  0fc8: s_waitcnt lgkmcnt(0)
  0fcc: s_bfe_u32 s1, s24, 0x80010
  0fd4: v_or_b32_e32 v42, v12, v13
  0fd8: v_or_b32_e32 v13, 1, v13
  0fdc: v_cvt_f32_ubyte0_e32 v15, v12
  0fe0: v_mov_b32_e32 v43, s1
  0fe4: s_lshr_b32 s1, s33, 10
  0fe8: v_add_nc_u32_e32 v37, v13, v12
  0fec: v_fma_f32 v36, 0x41700000, v14, -v15 clamp           ; 0x41700000=15f
  0ff8: image_load v[12:14], v[42:43], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1000: s_and_b32 s1, 1, s1
  1004: image_load v[15:17], [v37,v43], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1010: v_nop
  1014: s_load_dwordx8 s[8:15], s[4:5], 0x400
  101c: s_cmp_eq_u32 s1, 1
  1020: s_cselect_b32 s1, exec_lo, 0
  1024: s_waitcnt vmcnt(0)
  1028: v_sub_f32_e32 v15, v15, v12
  102c: v_sub_f32_e32 v17, v17, v14
  1030: v_sub_f32_e32 v43, v16, v13
  1034: v_fma_f32 v27, v15, v36, v12
  103c: v_fma_f32 v12, v17, v36, v14
  1044: v_fma_f32 v29, v43, v36, v13
  104c: v_cndmask_b32_e64 v15, 0, v12, s1
  1054: s_lshr_b32 s1, s24, 24
  1058: v_mov_b32_e32 v43, s1
  105c: s_lshr_b32 s1, s33, 12
  1060: s_and_b32 s1, 1, s1
  1064: s_waitcnt lgkmcnt(0)
  1068: image_load v[16:18], v[42:43], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1070: image_load v[42:44], [v37,v43], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  107c: s_cmp_eq_u32 s1, 1
  1080: s_mov_b32 s1, 1
  1084: s_cselect_b32 s34, 0, 6
  1088: s_waitcnt vmcnt(0)
  108c: v_sub_f32_e32 v14, v43, v17
  1090: v_sub_f32_e32 v43, v44, v18
  1094: v_sub_f32_e32 v42, v42, v16
  1098: v_fma_f32 v14, v14, v36, v17
  10a0: v_fma_f32 v12, v43, v36, v18
  10a8: v_mul_legacy_f32_e32 v18, v21, v21
  10ac: v_fma_f32 v13, v42, v36, v16
  10b4: v_fmac_f32_e32 v18, v19, v19
  10b8: v_fmac_f32_e32 v18, v47, v47
  10bc: v_rsq_f32_e32 v16, v18
  10c0: v_mul_legacy_f32_e32 v17, v16, v19
  10c4: v_mul_legacy_f32_e32 v18, v16, v21
  10c8: v_mul_legacy_f32_e32 v16, v16, v47
  10cc: v_mul_legacy_f32_e32 v43, s70, v17
  10d0: v_mul_legacy_f32_e32 v19, s69, v16
  10d4: v_fma_f32 v20, v16, s68, -v43
  10dc: v_mul_legacy_f32_e32 v43, s68, v18
  10e0: v_fma_f32 v19, v18, s70, -v19
  10e8: v_mul_legacy_f32_e32 v36, v20, v20
  10ec: v_fma_f32 v21, v17, s69, -v43
  10f4: v_fmac_f32_e32 v36, v19, v19
  10f8: v_fmac_f32_e32 v36, v21, v21
  10fc: v_rsq_f32_e32 v42, v36
  1100: v_mul_legacy_f32_e32 v19, v19, v42
  1104: v_mul_legacy_f32_e32 v35, v21, v42
  1108: v_mul_legacy_f32_e32 v37, v20, v42
  110c: v_mul_legacy_f32_e32 v20, v19, v16
  1110: v_mul_legacy_f32_e32 v43, v35, v18
  1114: v_mul_legacy_f32_e32 v21, v35, v46
  1118: v_fma_f32 v42, v35, v17, -v20
  1120: v_mul_legacy_f32_e32 v20, v37, v17
  1124: v_fma_f32 v47, v37, v16, -v43
  112c: v_fma_f32 v43, v19, v18, -v20
  1134: v_fma_f32 v20, -v46, v46, 1.0 clamp
  113c: v_sqrt_f32_e32 v44, v20
  1140: v_mul_legacy_f32_e32 v20, v19, v46
  1144: v_mul_legacy_f32_e32 v19, v37, v46
  1148: buffer_load_dwordx3 v[35:37], v28, s[76:79], 0 offen
  1150: v_fmac_f32_e32 v20, v47, v44
  1154: v_fmac_f32_e32 v19, v42, v44
  1158: v_fmac_f32_e32 v21, v43, v44
  115c: s_waitcnt vmcnt(0)
  1160: v_and_b32_sdwa v28, s1, v36 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  1168: v_and_b32_e32 v44, 0xffffff, v36
  1170: s_and_b32 s1, s33, 0x200
  1178: s_cmp_eq_u32 s1, 0
  117c: v_cmp_eq_u32_e32 vcc_lo, 1, v28
  1180: s_cbranch_scc0 45                                    ; -> L_1238
  1184: s_nop 0
  1188: v_cvt_f32_ubyte2_e32 v22, v35
  118c: v_cvt_f32_ubyte3_e32 v23, v35
  1190: s_buffer_load_dwordx16 s[8:23], s[80:83], s74
  1198: v_fma_f32 v22, 0x3c008081, v22, -1.0                 ; 0x3c008081=0.007843138f
  11a4: v_fma_f32 v38, 0x3c008081, v23, -1.0                 ; 0x3c008081=0.007843138f
  11b0: v_sub_f32_e64 v24, 1.0, |v22|
  11b8: v_cmp_le_f32_e64 s1, 0, v38
  11c0: v_sub_f32_e64 v24, v24, |v38|
  11c8: v_max_f32_e64 v28, -v24, -v24 clamp
  11d0: v_cndmask_b32_e64 v31, v28, -v28, s1
  11d8: v_cmp_le_f32_e64 s1, 0, v22
  11e0: v_add_f32_e32 v23, v31, v38
  11e4: v_cndmask_b32_e64 v28, v28, -v28, s1
  11ec: v_add_f32_e32 v28, v28, v22
  11f0: v_mul_legacy_f32_e32 v22, v23, v23
  11f4: v_fmac_f32_e32 v22, v28, v28
  11f8: v_fmac_f32_e32 v22, v24, v24
  11fc: v_rsq_f32_e32 v22, v22
  1200: v_mul_legacy_f32_e32 v24, v22, v24
  1204: v_mul_legacy_f32_e32 v32, v23, v22
  1208: v_mul_legacy_f32_e32 v28, v28, v22
  120c: s_waitcnt lgkmcnt(0)
  1210: v_mul_legacy_f32_e32 v23, s10, v24
  1214: v_mul_legacy_f32_e32 v41, s14, v24
  1218: v_mul_legacy_f32_e32 v45, s18, v24
  121c: v_fmac_f32_e32 v23, s9, v32
  1220: v_fmac_f32_e32 v41, s13, v32
  1224: v_fmac_f32_e32 v45, s17, v32
  1228: v_fmac_f32_e32 v23, s8, v28
  122c: v_fmac_f32_e32 v41, s12, v28
  1230: v_fmac_f32_e32 v45, s16, v28
  1234: s_branch 64                                          ; -> L_1338
L_1238:
  1238: s_buffer_load_dwordx16 s[8:23], s[80:83], s74
  1240: s_addk_i32 s95, 0x94
  1244: s_waitcnt lgkmcnt(0)
  1248: s_load_dwordx4 s[20:23], s[4:5], 0x240
  1250: v_mul_legacy_f32_e32 v42, v38, v23
  1254: v_mul_legacy_f32_e32 v46, v38, v24
  1258: v_mul_legacy_f32_e32 v22, v38, v22
  125c: v_fma_f32 v28, v39, v32, -v42
  1264: v_fma_f32 v32, v39, v33, -v46
  126c: v_mul_legacy_f32_e32 v33, 0.5, v17
  1270: v_fmac_f32_e32 v42, v28, v45
  1274: v_fma_f32 v28, v39, v31, -v22
  127c: v_fmac_f32_e32 v46, v32, v45
  1280: v_fmac_f32_e32 v22, v28, v45
  1284: v_fma_f32 v43, v46, v41, -s19
  128c: v_fma_f32 v46, v42, v41, -s11
  1294: s_waitcnt lgkmcnt(0)
  1298: s_buffer_load_dwordx2 s[2:3], s[20:23], s95
  12a0: v_fma_f32 v22, v22, v41, -s15
  12a8: s_waitcnt lgkmcnt(0)
  12ac: v_cvt_f32_f16_e32 v28, s3
  12b0: s_lshr_b32 s1, s3, 16
  12b4: v_mul_legacy_f32_e32 v31, s8, v28
  12b8: v_subrev_f32_e32 v23, v31, v46
  12bc: v_mul_legacy_f32_e32 v31, s12, v28
  12c0: v_mul_legacy_f32_e32 v28, s16, v28
  12c4: v_subrev_f32_e32 v22, v31, v22
  12c8: v_subrev_f32_e32 v39, v28, v43
  12cc: v_cvt_f32_f16_e32 v28, s1
  12d0: s_lshr_b32 s1, s2, 16
  12d4: v_cvt_f32_f16_e32 v31, s1
  12d8: v_mul_legacy_f32_e32 v32, s13, v28
  12dc: v_subrev_f32_e32 v22, v32, v22
  12e0: v_mul_legacy_f32_e32 v32, s9, v28
  12e4: v_mul_legacy_f32_e32 v28, s17, v28
  12e8: v_subrev_f32_e32 v23, v32, v23
  12ec: v_subrev_f32_e32 v24, v28, v39
  12f0: v_mul_legacy_f32_e32 v28, s14, v31
  12f4: v_subrev_f32_e32 v41, v28, v22
  12f8: v_mul_legacy_f32_e32 v28, s10, v31
  12fc: v_mul_legacy_f32_e32 v31, s18, v31
  1300: v_mul_legacy_f32_e32 v38, v41, v18
  1304: v_subrev_f32_e32 v23, v28, v23
  1308: v_subrev_f32_e32 v24, v31, v24
  130c: v_mul_legacy_f32_e32 v31, 0.5, v18
  1310: v_fmac_f32_e32 v38, v23, v17
  1314: v_max_f32_e32 v45, 0, v24
  1318: v_fmac_f32_e32 v38, v45, v16
  131c: v_fmac_f32_e64 v41, -v31, v38
  1324: v_mul_legacy_f32_e32 v31, 0.5, v16
  1328: v_fmac_f32_e64 v23, -v33, v38
  1330: v_fmac_f32_e64 v45, -v31, v38
L_1338:
  1338: s_load_dwordx4 s[8:11], s[6:7], s94
  1340: v_mul_legacy_f32_e32 v38, v41, v41
  1344: v_cvt_f32_ubyte2_e32 v32, s25
  1348: v_cvt_f32_ubyte0_e32 v28, s25
  134c: v_fmac_f32_e32 v38, v23, v23
  1350: v_mul_legacy_f32_e32 v32, 0x3b808081, v32            ; 0x3b808081=0.003921569f
  1358: v_mul_legacy_f32_e32 v31, 0x3b808081, v28            ; 0x3b808081=0.003921569f
  1360: v_fmac_f32_e32 v38, v45, v45
  1364: v_rsq_f32_e32 v46, v38
  1368: v_cvt_f32_ubyte3_e32 v38, s25
  136c: s_waitcnt lgkmcnt(0)
  1370: s_buffer_load_dword s1, s[8:11], 0xa8
  1378: v_mul_legacy_f32_e32 v28, 0x3b808081, v38            ; 0x3b808081=0.003921569f
  1380: v_mul_legacy_f32_e32 v22, v46, v41
  1384: v_mul_legacy_f32_e32 v23, v46, v23
  1388: v_mul_legacy_f32_e32 v24, v46, v45
  138c: v_mov_b32_e32 v41, 0.5
  1390: s_waitcnt lgkmcnt(0)
  1394: s_cmp_lg_u32 s1, 3
  1398: s_cbranch_scc1 0xe5                                  ; -> L_1730
  139c: s_nop 0
  13a0: s_load_dwordx4 s[12:15], s[6:7], s94
  13a8: s_mov_b32 s2, 6
  13ac: v_mov_b32_e32 v51, 0.5
  13b0: v_mul_u32_u24_sdwa v33, s2, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  13b8: v_mov_b32_e32 v52, 0.5
  13bc: v_mov_b32_e32 v50, 0.5
  13c0: v_mov_b32_e32 v49, 0.5
  13c4: v_and_b32_e32 v33, 0x7fffc, v33
  13cc: s_waitcnt lgkmcnt(0)
  13d0: s_buffer_load_dword s1, s[12:15], 64
  13d8: s_buffer_load_dwordx4 s[8:11], s[12:15], 0xb0
  13e0: s_waitcnt lgkmcnt(0)
  13e4: v_add_nc_u32_e32 v33, s1, v33
  13e8: s_mov_b32 s1, 1
  13ec: s_cmp_eq_u32 s9, 0
  13f0: v_and_b32_sdwa v35, s1, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  13f8: buffer_load_dwordx2 v[38:39], v33, s[12:15], 0 offen
  1400: v_and_b32_e32 v33, 0xfff, v36
  1408: v_bfe_u32 v36, v36, 12, 12
  1410: v_cmp_eq_u32_e64 s1, 1, v35
  1418: v_cvt_f32_u32_e32 v33, v33
  141c: v_cvt_f32_u32_e32 v36, v36
  1420: v_mul_legacy_f32_e32 v35, 0x39800801, v33            ; 0x39800801=0.0002442003f
  1428: v_add_f32_e32 v33, v36, v33
  142c: v_mul_legacy_f32_e32 v40, 0x39800801, v36            ; 0x39800801=0.0002442003f
  1434: v_cndmask_b32_e64 v35, v35, 1.0, vcc_lo
  143c: v_fma_f32 v33, 0xb9800801, v33, 1.0                  ; 0xb9800801=-0.0002442003f
  1448: v_cndmask_b32_e64 v33, v33, 0, vcc_lo
  1450: s_waitcnt vmcnt(0)
  1454: v_and_b32_e32 v36, 0xffff, v38
  145c: v_lshrrev_b32_e32 v38, 16, v38
  1460: v_and_b32_e32 v41, 0xffff, v39
  1468: v_lshrrev_b32_e32 v39, 16, v39
  146c: v_cndmask_b32_e64 v43, v36, v38, s1
  1474: v_cndmask_b32_e64 v38, v38, v41, s1
  147c: v_cndmask_b32_e64 v39, v41, v39, s1
  1484: v_cndmask_b32_e64 v36, v40, 0, vcc_lo
  148c: v_cndmask_b32_e32 v40, v43, v44, vcc_lo
  1490: v_cndmask_b32_e32 v38, v38, v44, vcc_lo
  1494: v_cndmask_b32_e32 v39, v39, v44, vcc_lo
  1498: s_cbranch_scc1 19                                    ; -> L_14e8
  149c: s_nop 0
  14a0: s_load_dwordx4 s[12:15], s[6:7], s94
  14a8: s_waitcnt lgkmcnt(0)
  14ac: s_buffer_load_dword s1, s[12:15], s9
  14b4: s_waitcnt lgkmcnt(0)
  14b8: v_cvt_f32_ubyte0_e32 v41, s1
  14bc: v_cvt_f32_ubyte1_e32 v42, s1
  14c0: v_cvt_f32_ubyte2_e32 v43, s1
  14c4: v_cvt_f32_ubyte3_e32 v44, s1
  14c8: v_mul_legacy_f32_e32 v49, 0x3b808081, v41            ; 0x3b808081=0.003921569f
  14d0: v_mul_legacy_f32_e32 v50, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  14d8: v_mul_legacy_f32_e32 v52, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  14e0: v_mul_legacy_f32_e32 v51, 0x3b808081, v44            ; 0x3b808081=0.003921569f
L_14e8:
  14e8: v_mov_b32_e32 v43, 0
  14ec: v_mov_b32_e32 v45, 0
  14f0: s_cmp_eq_u32 s10, 0
  14f4: v_mov_b32_e32 v44, v43
  14f8: v_mov_b32_e32 v42, v43
  14fc: v_mov_b32_e32 v41, v43
  1500: s_cbranch_scc1 53                                    ; -> L_15d8
  1504: s_nop 0
  1508: s_load_dwordx4 s[12:15], s[6:7], s94
  1510: v_lshl_add_u32 v41, v40, 2, s10
  1518: v_lshl_add_u32 v42, v38, 2, s10
  1520: v_lshl_add_u32 v43, v39, 2, s10
  1528: s_waitcnt lgkmcnt(0)
  152c: buffer_load_dword v41, v41, s[12:15], 0 offen
  1534: buffer_load_dword v42, v42, s[12:15], 0 offen
  153c: buffer_load_dword v43, v43, s[12:15], 0 offen
  1544: s_waitcnt vmcnt(2)
  1548: v_cvt_f32_ubyte0_e32 v47, v41
  154c: s_waitcnt vmcnt(1)
  1550: v_cvt_f32_ubyte0_e32 v46, v42
  1554: v_cvt_f32_ubyte1_e32 v45, v42
  1558: v_cvt_f32_ubyte2_e32 v44, v42
  155c: v_cvt_f32_ubyte3_e32 v42, v42
  1560: v_mul_legacy_f32_e32 v47, v47, v35
  1564: v_fmac_f32_e32 v47, v46, v36
  1568: v_cvt_f32_ubyte1_e32 v46, v41
  156c: v_mul_legacy_f32_e32 v46, v46, v35
  1570: v_fmac_f32_e32 v46, v45, v36
  1574: v_cvt_f32_ubyte2_e32 v45, v41
  1578: v_cvt_f32_ubyte3_e32 v41, v41
  157c: v_mul_legacy_f32_e32 v45, v45, v35
  1580: v_mul_legacy_f32_e32 v48, v41, v35
  1584: v_fmac_f32_e32 v45, v44, v36
  1588: v_fmac_f32_e32 v48, v42, v36
  158c: s_waitcnt vmcnt(0)
  1590: v_cvt_f32_ubyte0_e32 v42, v43
  1594: v_cvt_f32_ubyte2_e32 v44, v43
  1598: v_fmac_f32_e32 v47, v42, v33
  159c: v_fmac_f32_e32 v45, v44, v33
  15a0: v_mul_legacy_f32_e32 v41, 0x3b808081, v47            ; 0x3b808081=0.003921569f
  15a8: v_cvt_f32_ubyte1_e32 v47, v43
  15ac: v_cvt_f32_ubyte3_e32 v43, v43
  15b0: v_mul_legacy_f32_e32 v44, 0x3b808081, v45            ; 0x3b808081=0.003921569f
  15b8: v_mov_b32_e32 v45, -1
  15bc: v_fmac_f32_e32 v46, v47, v33
  15c0: v_fmac_f32_e32 v48, v43, v33
  15c4: v_mul_legacy_f32_e32 v42, 0x3b808081, v46            ; 0x3b808081=0.003921569f
  15cc: v_mul_legacy_f32_e32 v43, 0x3b808081, v48            ; 0x3b808081=0.003921569f
  15d4: s_nop 0
L_15d8:
  15d8: v_cmp_eq_u32_e32 vcc_lo, -1, v45
  15dc: v_mov_b32_e32 v45, v51
  15e0: v_mov_b32_e32 v46, v52
  15e4: v_mov_b32_e32 v47, v50
  15e8: v_mov_b32_e32 v48, v49
  15ec: s_andn2_b32 vcc_lo, exec_lo, vcc_lo
  15f0: s_cbranch_vccnz 13                                   ; -> L_1628
  15f4: s_nop 0
  15f8: v_subrev_f32_e32 v47, v50, v42
  15fc: v_subrev_f32_e32 v46, v52, v44
  1600: v_subrev_f32_e32 v45, v51, v43
  1604: v_subrev_f32_e32 v41, v49, v41
  1608: v_fma_f32 v47, v47, 0.5, v50
  1610: v_fma_f32 v46, v46, 0.5, v52
  1618: v_fma_f32 v45, v45, 0.5, v51
  1620: v_fma_f32 v48, v41, 0.5, v49
L_1628:
  1628: v_cmp_lt_f32_e32 vcc_lo, 0x3eaaaaab, v34             ; 0x3eaaaaab=0.3333333f
  1630: v_mov_b32_e32 v44, 0x3f2aaaab                        ; 0x3f2aaaab=0.6666667f
  1638: s_cmp_eq_u32 s8, 0
  163c: v_cndmask_b32_e32 v41, v48, v47, vcc_lo
  1640: v_cndmask_b32_e32 v44, 0x3eaaaaab, v44, vcc_lo       ; 0x3eaaaaab=0.3333333f
  1648: v_cndmask_b32_e32 v42, v47, v46, vcc_lo
  164c: v_cndmask_b32_e64 v43, 0, 0x3eaaaaab, vcc_lo         ; 0x3eaaaaab=0.3333333f
  1658: v_cmp_gt_f32_e32 vcc_lo, v34, v44
  165c: v_cndmask_b32_e64 v43, v43, 0x3f2aaaab, vcc_lo       ; 0x3f2aaaab=0.6666667f
  1668: v_cndmask_b32_e64 v44, v44, 1.0, vcc_lo
  1670: v_cndmask_b32_e32 v41, v41, v46, vcc_lo
  1674: v_cndmask_b32_e32 v42, v42, v45, vcc_lo
  1678: v_sub_f32_e32 v34, v34, v43
  167c: v_sub_f32_e32 v44, v44, v43
  1680: v_sub_f32_e32 v47, v42, v41
  1684: v_rcp_f32_e32 v44, v44
  1688: v_mul_legacy_f32_e64 v34, v34, v44 clamp
  1690: v_madak_f32 v43, -2.0, v34, 0x40400000               ; 0x40400000=3f
  1698: v_mul_legacy_f32_e32 v34, v34, v34
  169c: v_mul_legacy_f32_e32 v34, v34, v47
  16a0: v_fmac_f32_e32 v41, v34, v43
  16a4: s_cbranch_scc1 34                                    ; -> L_1730
  16a8: s_load_dwordx4 s[12:15], s[6:7], s94
  16b0: v_lshl_add_u32 v31, v40, 2, s8
  16b8: v_lshl_add_u32 v32, v38, 2, s8
  16c0: v_lshl_add_u32 v34, v39, 2, s8
  16c8: s_waitcnt lgkmcnt(0)
  16cc: buffer_load_dword v31, v31, s[12:15], 0 offen
  16d4: buffer_load_dword v32, v32, s[12:15], 0 offen
  16dc: buffer_load_dword v34, v34, s[12:15], 0 offen
  16e4: s_waitcnt vmcnt(2)
  16e8: v_cvt_f32_ubyte0_e32 v46, v31
  16ec: s_waitcnt vmcnt(1)
  16f0: v_cvt_f32_ubyte0_e32 v38, v32
  16f4: v_cvt_f32_ubyte2_e32 v42, v32
  16f8: s_waitcnt vmcnt(0)
  16fc: v_cvt_f32_ubyte2_e32 v32, v34
  1700: v_mul_legacy_f32_e32 v39, v46, v35
  1704: v_cvt_f32_ubyte2_e32 v46, v31
  1708: v_fmac_f32_e32 v39, v38, v36
  170c: v_mul_legacy_f32_e32 v35, v46, v35
  1710: v_cvt_f32_ubyte0_e32 v38, v34
  1714: v_fmac_f32_e32 v35, v42, v36
  1718: v_fmac_f32_e32 v39, v38, v33
  171c: v_fmac_f32_e32 v35, v32, v33
  1720: v_mul_legacy_f32_e32 v31, 0x3b808081, v39            ; 0x3b808081=0.003921569f
  1728: v_mul_legacy_f32_e32 v32, 0x3b808081, v35            ; 0x3b808081=0.003921569f
L_1730:
  1730: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  1738: s_add_i32 s1, s93, 0x130
  1740: v_add_f32_e32 v33, -1.0, v41
  1744: v_fma_f32 v34, v41, -0.5, 1.0
  174c: v_mul_legacy_f32_e64 v29, v41, v29 clamp
  1754: v_fma_f32 v33, v33, 0.5, 1.0
  175c: v_mul_legacy_f32_e32 v34, v34, v32
  1760: v_cvt_f32_f16_sdwa v32, v37 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1768: v_mul_legacy_f32_e32 v33, v33, v31
  176c: v_cvt_f32_f16_e32 v31, v37
  1770: s_waitcnt lgkmcnt(0)
  1774: s_buffer_load_dword s1, s[8:11], s1
  177c: s_waitcnt lgkmcnt(0)
  1780: s_cmp_eq_u32 s1, 0
  1784: s_cbranch_scc1 0x78                                  ; -> L_1968
  1788: s_lshl_b32 s1, s1, 5
  178c: s_mov_b32 s16, 0
  1790: s_load_dwordx8 s[8:15], s[6:7], s1
  1798: s_mov_b32 s17, 0xc00000
  17a0: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  17a8: s_mov_b32 s19, 0
  17ac: s_movk_i32 s1, 0x134
  17b0: s_add_i32 s1, s93, s1
  17b4: s_waitcnt lgkmcnt(0)
  17b8: image_sample_lz v[35:38], v[31:32], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D
  17c0: v_nop
  17c4: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  17cc: s_waitcnt lgkmcnt(0)
  17d0: s_buffer_load_dword s1, s[8:11], s1
  17d8: s_waitcnt lgkmcnt(0)
  17dc: s_cmp_eq_u32 s1, 0
  17e0: s_waitcnt vmcnt(0)
  17e4: v_mov_b32_e32 v41, v37
  17e8: v_mov_b32_e32 v40, v36
  17ec: v_mov_b32_e32 v39, v35
  17f0: s_cbranch_scc1 71                                    ; -> L_1910
  17f4: s_nop 0
  17f8: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  1800: s_add_i32 s2, s93, 0x90
  1808: s_lshl_b32 s1, s1, 5
  180c: s_mov_b32 s19, 0
  1810: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1818: s_mov_b32 s17, 0xc00000
  1820: s_movk_i32 s16, 0x92
  1824: s_waitcnt lgkmcnt(0)
  1828: s_buffer_load_dwordx2 s[2:3], s[8:11], s2
  1830: s_load_dwordx8 s[8:15], s[6:7], s1
  1838: s_waitcnt lgkmcnt(0)
  183c: v_cvt_f32_ubyte0_e32 v39, s3
  1840: s_lshr_b32 s2, s2, 16
  1844: s_bfe_u32 s1, s3, 0x80008
  184c: v_cvt_f32_f16_e32 v42, s2
  1850: s_movk_i32 s2, 0xff
  1854: v_add_f32_e32 v39, 0.5, v39
  1858: s_cmp_eq_u32 s1, s2
  185c: v_mul_legacy_f32_e32 v39, v42, v39
  1860: image_sample_lz v[39:41], [v36,v39], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  186c: s_cbranch_scc1 14                                    ; -> L_18a8
  1870: v_cvt_f32_ubyte0_e32 v43, s1
  1874: v_add_f32_e32 v43, 0.5, v43
  1878: v_mul_legacy_f32_e32 v43, v42, v43
  187c: image_sample_lz v[45:47], [v36,v43], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1888: s_waitcnt vmcnt(0)
  188c: v_sub_f32_e32 v44, v46, v40
  1890: v_sub_f32_e32 v45, v45, v39
  1894: v_sub_f32_e32 v46, v47, v41
  1898: v_fmac_f32_e32 v40, v44, v35
  189c: v_fmac_f32_e32 v39, v45, v35
  18a0: v_fmac_f32_e32 v41, v46, v35
  18a4: s_nop 0
L_18a8:
  18a8: s_bfe_u32 s1, s3, 0x80010
  18b0: s_movk_i32 s2, 0xff
  18b4: s_cmp_eq_u32 s1, s2
  18b8: s_cbranch_scc1 21                                    ; -> L_1910
  18bc: s_nop 0
  18c0: v_cvt_f32_ubyte0_e32 v35, s1
  18c4: s_movk_i32 s16, 0x92
  18c8: s_mov_b32 s17, 0xc00000
  18d0: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  18d8: s_mov_b32 s19, 0
  18dc: v_add_f32_e32 v35, 0.5, v35
  18e0: v_mul_legacy_f32_e32 v35, v42, v35
  18e4: image_sample_lz v[42:44], [v36,v35], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  18f0: s_waitcnt vmcnt(0)
  18f4: v_sub_f32_e32 v46, v42, v39
  18f8: v_sub_f32_e32 v43, v43, v40
  18fc: v_sub_f32_e32 v42, v44, v41
  1900: v_fmac_f32_e32 v39, v46, v37
  1904: v_fmac_f32_e32 v40, v43, v37
  1908: v_fmac_f32_e32 v41, v42, v37
  190c: s_nop 0
L_1910:
  1910: v_nop
  1914: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  191c: s_addk_i32 s93, 0x8c
  1920: v_mul_legacy_f32_e32 v36, 0x3b808081, v38            ; 0x3b808081=0.003921569f
  1928: s_waitcnt vmcnt(0)
  192c: v_fma_f32 v42, v39, v13, -v13
  1934: v_fma_f32 v38, v41, v12, -v12
  193c: s_waitcnt lgkmcnt(0)
  1940: s_buffer_load_dword s1, s[8:11], s93
  1948: s_waitcnt lgkmcnt(0)
  194c: v_cvt_f32_ubyte0_e32 v35, s1
  1950: v_mul_legacy_f32_e32 v35, v35, v36
  1954: v_fma_f32 v36, v40, v14, -v14
  195c: v_fmac_f32_e32 v13, v35, v42
  1960: v_fmac_f32_e32 v14, v35, v36
  1964: v_fmac_f32_e32 v12, v35, v38
L_1968:
  1968: s_mul_i32 s35, s96, 0x1a0
  1970: s_cmp_gt_i32 s96, -1
  1974: s_cbranch_scc0 48                                    ; -> L_1a38
  1978: s_load_dwordx4 s[8:11], s[4:5], null
  1980: s_load_dwordx4 s[12:15], s[4:5], 0x1a0
  1988: s_movk_i32 s1, 0x6c
  198c: s_add_i32 s2, s35, 76
  1994: s_add_i32 s1, s35, s1
  1998: s_waitcnt lgkmcnt(0)
  199c: s_buffer_load_dword s1, s[8:11], s1
  19a4: s_buffer_load_dwordx2 s[28:29], s[12:15], 0x5a4
  19ac: s_buffer_load_dword s2, s[8:11], s2
  19b4: s_buffer_load_dwordx4 s[12:15], s[8:11], s35
  19bc: s_waitcnt lgkmcnt(0)
  19c0: v_mul_legacy_f32_e64 v35, s28, s1
  19c8: v_rcp_f32_e32 v36, s2
  19cc: v_cmp_ge_f32_e64 vcc_lo, s15, 0
  19d4: s_add_i32 s1, s35, 0x190
  19dc: v_sub_f32_e64 v38, s15, s14
  19e4: s_buffer_load_dwordx2 s[2:3], s[8:11], s1
  19ec: v_mov_b32_e32 v39, s14
  19f0: v_cndmask_b32_e32 v30, 0, v30, vcc_lo
  19f4: v_add_f32_e32 v35, s29, v35
  19f8: v_subrev_f32_e32 v37, s12, v30
  19fc: v_subrev_f32_e32 v30, s13, v30
  1a00: v_max_f32_e64 v35, v35, v35 clamp
  1a08: v_mul_legacy_f32_e64 v37, v37, v36 clamp
  1a10: v_mad_legacy_f32 v30, -v30, v36, 1.0 clamp
  1a18: v_mul_legacy_f32_e32 v35, v35, v34
  1a1c: v_fmac_f32_e32 v39, v38, v37
  1a20: v_mul_legacy_f32_e32 v30, v39, v30
  1a24: s_waitcnt lgkmcnt(0)
  1a28: v_max_f32_e32 v30, s2, v30
  1a2c: v_max3_f32 v30, s3, |v30|, v35
  1a34: s_branch 2                                           ; -> L_1a40
L_1a38:
  1a38: v_mov_b32_e32 v30, 0
  1a3c: s_nop 0
L_1a40:
  1a40: s_load_dwordx4 s[8:11], s[4:5], null
  1a48: s_add_i32 s1, s35, 0x16c
  1a50: s_waitcnt lgkmcnt(0)
  1a54: s_buffer_load_dword s1, s[8:11], s1
  1a5c: s_waitcnt lgkmcnt(0)
  1a60: s_and_b32 s1, s1, 32
  1a64: s_cmp_eq_u32 s1, 0
  1a68: s_cbranch_scc1 0xef                                  ; -> L_1e28
  1a6c: s_nop 0
  1a70: s_load_dwordx4 s[8:11], s[4:5], null
  1a78: s_add_i32 s1, s35, 0xf4
  1a80: s_add_i32 s2, s35, 0xd4
  1a88: v_add_f32_e32 v34, 0xbd000000, v33                   ; 0xbd000000=-0.03125f
  1a90: v_add_f32_e32 v33, 0xbe800000, v33                   ; 0xbe800000=-0.25f
  1a98: v_mul_legacy_f32_e64 v34, 0x40924925, v34 clamp      ; 0x40924925=4.571429f
  1aa4: v_mul_legacy_f32_e64 v33, 0x3fba2e8c, v33 clamp      ; 0x3fba2e8c=1.454545f
  1ab0: s_waitcnt lgkmcnt(0)
  1ab4: s_buffer_load_dwordx4 s[16:19], s[8:11], s1
  1abc: s_add_i32 s1, s35, 0x160
  1ac4: s_buffer_load_dwordx4 s[20:23], s[8:11], s2
  1acc: s_buffer_load_dword s1, s[8:11], s1
  1ad4: s_waitcnt lgkmcnt(0)
  1ad8: v_mul_legacy_f32_e64 v43, s19, v34 clamp
  1ae0: v_mul_legacy_f32_e64 v35, s19, v33 clamp
  1ae8: v_fmac_f32_e64 v43, -s1, v30 clamp
  1af0: v_fmac_f32_e64 v35, -s1, v30 clamp
  1af8: s_mov_b32 s1, exec_lo
  1afc: v_mul_legacy_f32_e32 v36, s21, v43
  1b00: v_mul_legacy_f32_e64 v33, 0x42c80000, v43 clamp      ; 0x42c80000=100f
  1b0c: v_fmac_f32_e32 v36, s20, v35
  1b10: v_fmac_f32_e32 v36, s22, v33
  1b14: v_mov_b32_e32 v33, 0
  1b18: v_cmpx_lg_f32_e32 0, v36
  1b1c: s_cbranch_execz 72                                   ; -> L_1c40
  1b20: s_load_dwordx4 s[24:27], s[4:5], null
  1b28: s_load_dwordx8 s[8:15], s[4:5], 0x380
  1b30: s_mov_b32 s31, 0
  1b34: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1b3c: s_mov_b32 s29, 0xc00000
  1b44: s_mov_b32 s28, 0
  1b48: s_add_i32 s2, s35, 0xc0
  1b50: s_waitcnt lgkmcnt(0)
  1b54: s_buffer_load_dword s2, s[24:27], s2
  1b5c: image_sample_lz v[36:39], v[31:32], s[8:15], s[28:31] dmask:0xf dim:SQ_RSRC_IMG_2D
  1b64: v_nop
  1b68: s_movk_i32 s14, 0x134
  1b6c: s_waitcnt lgkmcnt(0)
  1b70: v_cvt_u32_f32_e32 v33, s2
  1b74: v_readfirstlane_b32 s2, v33
  1b78: s_cmp_eq_u32 s2, 1
  1b7c: s_cselect_b32 s3, exec_lo, 0
  1b80: s_cmp_eq_u32 s2, 2
  1b84: s_waitcnt vmcnt(0)
  1b88: v_cndmask_b32_e64 v33, v36, v37, s3
  1b90: s_cselect_b32 s3, exec_lo, 0
  1b94: s_cmp_eq_u32 s2, 3
  1b98: s_cselect_b32 s2, exec_lo, 0
  1b9c: v_cndmask_b32_e64 v33, v33, v38, s3
  1ba4: v_cndmask_b32_e64 v33, v33, v39, s2
  1bac: s_add_i32 s2, s35, s14
  1bb0: s_buffer_load_dwordx4 s[8:11], s[24:27], s2
  1bb8: v_add_f32_e32 v33, 0xbe000000, v33                   ; 0xbe000000=-0.125f
  1bc0: v_mul_legacy_f32_e64 v33, 0x3f91eb85, v33 clamp      ; 0x3f91eb85=1.14f
  1bcc: v_fma_f32 v36, -v33, s20, 1.0
  1bd4: v_fma_f32 v37, -v33, s21, 1.0
  1bdc: v_mul_legacy_f32_e32 v38, s22, v33
  1be0: v_fma_f32 v39, -v33, s22, 1.0
  1be8: v_fma_f32 v36, v36, v36, -v36
  1bf0: v_fma_f32 v37, v37, v37, -v37
  1bf8: s_waitcnt lgkmcnt(0)
  1bfc: v_rcp_f32_e32 v40, s10
  1c00: v_mul_legacy_f32_e32 v36, s8, v36
  1c04: v_mul_legacy_f32_e32 v47, s9, v37
  1c08: v_fma_f32 v36, v33, s20, -v36
  1c10: v_fma_f32 v33, v33, s21, -v47
  1c18: v_fmac_f32_e32 v38, v36, v35
  1c1c: v_fma_f32 v35, v39, v39, -v39
  1c24: v_fmac_f32_e32 v38, v33, v43
  1c28: v_fmac_f32_e64 v38, -s8, v35 clamp
  1c30: v_mul_legacy_f32_e64 v33, v40, v38 clamp
  1c38: v_cmp_lt_f32_e32 vcc_lo, s11, v33
  1c3c: v_cndmask_b32_e32 v33, 0, v33, vcc_lo
L_1c40:
  1c40: s_mov_b32 exec_lo, s1
  1c44: v_mov_b32_e32 v34, v12
  1c48: v_mov_b32_e32 v35, v14
  1c4c: v_mov_b32_e32 v36, v13
  1c50: v_mov_b32_e32 v37, v27
  1c54: s_mov_b32 s1, exec_lo
  1c58: v_cmpx_lg_f32_e32 0, v33
  1c5c: s_cbranch_execz 80                                   ; -> L_1da0
  1c60: s_load_dwordx8 s[8:15], s[4:5], 0x3c0
  1c68: s_mov_b32 s20, 0
  1c6c: s_mov_b32 s21, 0xc00000
  1c74: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1c7c: s_mov_b32 s23, 0
  1c80: s_add_i32 s2, s35, 0xb4
  1c88: v_mul_legacy_f32_e32 v37, 0.5, v33
  1c8c: s_waitcnt lgkmcnt(0)
  1c90: image_sample_lz v31, v[31:32], s[8:15], s[20:23] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1c98: v_nop
  1c9c: s_load_dwordx4 s[8:11], s[4:5], null
  1ca4: s_waitcnt lgkmcnt(0)
  1ca8: s_buffer_load_dwordx4 s[8:11], s[8:11], s2
  1cb0: s_waitcnt lgkmcnt(0)
  1cb4: v_mul_legacy_f32_e64 v32, 0x3e59999a, s8             ; 0x3e59999a=0.2125f
  1cc0: v_mul_legacy_f32_e64 v34, 0x3f372474, s9             ; 0x3f372474=0.7154f
  1ccc: v_mul_legacy_f32_e64 v35, 0x3d93a92a, s10            ; 0x3d93a92a=0.0721f
  1cd8: v_add_f32_e32 v32, v34, v32
  1cdc: v_add_f32_e32 v32, v35, v32
  1ce0: v_mul_legacy_f32_e32 v35, 0x3f372474, v14            ; 0x3f372474=0.7154f
  1ce8: v_mul_legacy_f32_e32 v34, v32, v33
  1cec: v_fmac_f32_e32 v35, 0x3e59999a, v13                  ; 0x3e59999a=0.2125f
  1cf4: v_fmac_f32_e32 v35, 0x3d93a92a, v12                  ; 0x3d93a92a=0.0721f
  1cfc: v_fma_f32 v32, v33, -v32, v35
  1d04: v_max_f32_e64 v36, v35, v35 clamp
  1d0c: v_max_f32_e32 v35, 0x358637bd, v35                   ; 0x358637bd=1e-06f
  1d14: v_mul_legacy_f32_e64 v32, 0x41200000, v32 clamp      ; 0x41200000=10f
  1d20: v_fma_f32 v36, v36, 2.0, 1.0
  1d28: v_rcp_f32_e32 v35, v35
  1d2c: v_mul_legacy_f32_e32 v39, v37, v32
  1d30: v_sub_f32_e64 v37, s17, s16
  1d38: v_mul_legacy_f32_e64 v32, v39, v36 clamp
  1d40: v_mul_legacy_f32_e64 v34, v34, v35 clamp
  1d48: v_add_f32_e32 v34, -1.0, v34
  1d4c: v_fma_f32 v43, v34, v32, 1.0
  1d54: v_mul_legacy_f32_e32 v35, v43, v14
  1d58: v_fma_f32 v38, -v43, v14, s9
  1d60: v_mul_legacy_f32_e32 v34, v43, v12
  1d64: v_fma_f32 v32, -v43, v12, s10
  1d6c: v_mul_legacy_f32_e32 v36, v43, v13
  1d70: v_fma_f32 v39, -v43, v13, s8
  1d78: v_fmac_f32_e32 v35, v38, v33
  1d7c: v_sub_f32_e32 v38, s16, v27
  1d80: v_fmac_f32_e32 v34, v32, v33
  1d84: v_mul_legacy_f32_e64 v32, s18, v33 clamp
  1d8c: v_fmac_f32_e32 v36, v39, v33
  1d90: s_waitcnt vmcnt(0)
  1d94: v_fmac_f32_e32 v38, v37, v31
  1d98: v_fma_f32 v37, v32, v38, v27
L_1da0:
  1da0: s_mov_b32 exec_lo, s1
  1da4: s_add_i32 s32, s32, 3
  1da8: v_cmp_lt_f32_e32 vcc_lo, 0x38d1b717, v33             ; 0x38d1b717=0.0001f
  1db0: s_and_b32 s1, s32, 63
  1db4: v_max_f32_e64 v30, v30, v30 clamp
  1dbc: v_cvt_f32_ubyte0_e32 v31, s1
  1dc0: v_cndmask_b32_e32 v13, v13, v36, vcc_lo
  1dc4: v_cndmask_b32_e32 v14, v14, v35, vcc_lo
  1dc8: v_cndmask_b32_e32 v12, v12, v34, vcc_lo
  1dcc: v_mul_legacy_f32_e32 v31, 0x40b2d2d8, v31            ; 0x40b2d2d8=5.588238f
  1dd4: v_cndmask_b32_e32 v27, v27, v37, vcc_lo
  1dd8: v_add_f32_e32 v26, v31, v26
  1ddc: v_add_f32_e32 v25, v31, v25
  1de0: v_mul_legacy_f32_e32 v26, 0x3bbf4590, v26            ; 0x3bbf4590=0.00583715f
  1de8: v_fmac_f32_e32 v26, 0x3d897143, v25                  ; 0x3d897143=0.06711056f
  1df0: v_fract_f32_e32 v25, v26
  1df4: v_mul_legacy_f32_e32 v25, 0x4253ee82, v25            ; 0x4253ee82=52.98292f
  1dfc: v_fract_f32_e32 v25, v25
  1e00: v_max_f32_e32 v31, 0x38d1b717, v25                   ; 0x38d1b717=0.0001f
  1e08: v_cmp_gt_f32_e64 s1, v33, v31
  1e10: v_cndmask_b32_e64 v15, v15, 0, s1
  1e18: v_cndmask_b32_e64 v32, s34, 0, s1
  1e20: s_branch 3                                           ; -> L_1e30
  1e24: s_nop 0
L_1e28:
  1e28: v_mov_b32_e32 v32, s34
  1e2c: s_nop 0
L_1e30:
  1e30: s_load_dwordx4 s[12:15], s[4:5], null
  1e38: s_load_dwordx4 s[8:11], s[4:5], 0x160
  1e40: v_sub_f32_e32 v27, 1.0, v27
  1e44: v_mov_b32_e32 v26, v28
  1e48: s_addk_i32 s35, 0x174
  1e4c: s_mov_b32 s1, 0x3e99999a                             ; 0x3e99999a=0.3f
  1e54: v_max_f32_e64 v25, v30, v30 clamp
  1e5c: v_max_f32_e64 v28, v27, v27 clamp
  1e64: v_sub_f32_e64 v30, 1.0, v27 clamp
  1e6c: v_mov_b32_e32 v33, 1
  1e70: v_mul_legacy_f32_e32 v31, 0x3f7d70a4, v25            ; 0x3f7d70a4=0.99f
  1e78: v_fma_f32 v27, v28, s1, 0x3f333333                   ; 0x3f333333=0.7f
  1e84: v_sub_f32_e32 v27, v27, v28
  1e88: s_waitcnt lgkmcnt(0)
  1e8c: s_buffer_load_dword s1, s[12:15], s35
  1e94: s_buffer_load_dword s2, s[8:11], 0x1f8
  1e9c: v_fmac_f32_e64 v30, -v27, v25 clamp
  1ea4: s_waitcnt lgkmcnt(0)
  1ea8: s_lshr_b32 s2, s2, 16
  1eac: s_cmp_lg_u32 s1, 0
  1eb0: v_cvt_f32_f16_e32 v28, s2
  1eb4: s_cselect_b32 s2, 1, 0
  1eb8: s_bfe_u32 s1, s33, 0x1000b
  1ec0: v_mov_b32_e32 v27, s2
  1ec4: v_mov_b32_e32 v25, s1
  1ec8: v_sub_f32_e32 v28, 0x3f010101, v28                   ; 0x3f010101=0.5039216f
  1ed0: v_mul_legacy_f32_e32 v31, v28, v31
  1ed4: s_nop 0
L_1ed8:
  1ed8: s_mov_b32 exec_lo, s92
  1edc: v_mov_b32_e32 v28, 0
L_1ee0:
  1ee0: s_mov_b32 exec_lo, s91
  1ee4: s_mov_b32 s1, exec_lo
  1ee8: v_cmpx_eq_u32_e32 0, v28
  1eec: s_nop 0
  1ef0: s_andn2_b32 s90, s90, exec_lo
  1ef4: s_cbranch_scc1 -1816                                 ; -> L_0298
  1ef8: s_mov_b32 exec_lo, s71
  1efc: v_cmp_ne_u32_e32 vcc_lo, 0, v33
  1f00: v_cndmask_b32_e64 v3, 0, -1, vcc_lo
L_1f08:
  1f08: s_mov_b32 exec_lo, s86
  1f0c: v_cmpx_eq_u32_e32 -1, v3
  1f10: s_cbranch_execz 0x104                                ; -> L_2324
  1f14: v_mbcnt_lo_u32_b32 v3, -1, 0
  1f1c: s_ff1_i32_b32 s0, exec_lo
  1f20: s_mov_b32 s8, exec_lo
  1f24: v_cmpx_eq_i32_e32 s0, v3
  1f28: s_cbranch_execz 11                                   ; -> L_1f58
  1f2c: s_load_dwordx8 s[0:7], s[84:85], 0x80
  1f34: v_lshrrev_b32_e32 v7, 4, v0
  1f38: v_lshrrev_b32_e32 v8, 4, v1
  1f3c: v_mov_b32_e32 v3, 1.0
  1f40: v_mov_b32_e32 v4, 1.0
  1f44: v_mov_b32_e32 v5, 1.0
  1f48: v_mov_b32_e32 v6, 1.0
  1f4c: s_waitcnt lgkmcnt(0)
  1f50: image_store v[3:6], v[7:8], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1f58:
  1f58: s_mov_b32 exec_lo, s8
  1f5c: v_log_f32_e32 v4, v14
  1f60: s_mov_b32 s0, 0xbd6147ae                             ; 0xbd6147ae=-0.055f
  1f68: v_mul_legacy_f32_e32 v5, 0x414eb852, v14             ; 0x414eb852=12.92f
  1f70: v_cmp_ge_f32_e32 vcc_lo, 0x3b4d2e1c, v14             ; 0x3b4d2e1c=0.0031308f
  1f78: v_mul_legacy_f32_e32 v6, 0x414eb852, v13             ; 0x414eb852=12.92f
  1f80: v_mul_legacy_f32_e32 v7, 0x414eb852, v12             ; 0x414eb852=12.92f
  1f88: s_load_dwordx8 s[12:19], s[84:85], 0x180
  1f90: s_mov_b32 s1, 0x44fff000                             ; 0x44fff000=2047.5f
  1f98: s_load_dwordx8 s[4:11], s[84:85], 0x160
  1fa0: v_sub_f32_e64 v3, 1.0, v30 clamp
  1fa8: v_mul_legacy_f32_e32 v4, 0x3ed55555, v4              ; 0x3ed55555=0.4166667f
  1fb0: v_exp_f32_e32 v4, v4
  1fb4: v_fma_f32 v4, 0x3f870a3d, v4, s0                     ; 0x3f870a3d=1.055f
  1fc0: v_cndmask_b32_e32 v5, v4, v5, vcc_lo
  1fc4: v_log_f32_e32 v4, v13
  1fc8: v_cmp_ge_f32_e32 vcc_lo, 0x3b4d2e1c, v13             ; 0x3b4d2e1c=0.0031308f
  1fd0: v_mul_legacy_f32_e32 v4, 0x3ed55555, v4              ; 0x3ed55555=0.4166667f
  1fd8: v_exp_f32_e32 v4, v4
  1fdc: v_fma_f32 v4, 0x3f870a3d, v4, s0                     ; 0x3f870a3d=1.055f
  1fe8: v_cndmask_b32_e32 v4, v4, v6, vcc_lo
  1fec: v_log_f32_e32 v6, v12
  1ff0: v_cmp_ge_f32_e32 vcc_lo, 0x3b4d2e1c, v12             ; 0x3b4d2e1c=0.0031308f
  1ff8: v_mul_legacy_f32_e32 v6, 0x3ed55555, v6              ; 0x3ed55555=0.4166667f
  2000: v_exp_f32_e32 v6, v6
  2004: v_fma_f32 v6, 0x3f870a3d, v6, s0                     ; 0x3f870a3d=1.055f
  2010: v_cndmask_b32_e32 v6, v6, v7, vcc_lo
  2014: v_cmp_ne_u32_e32 vcc_lo, 0, v27
  2018: v_cndmask_b32_e64 v7, 0, 32, vcc_lo
  2020: v_and_or_b32 v7, v32, 31, v7
  2028: v_cvt_f32_ubyte0_e32 v7, v7
  202c: v_mul_legacy_f32_e32 v7, 0x3b808081, v7              ; 0x3b808081=0.003921569f
  2034: s_waitcnt lgkmcnt(0)
  2038: image_store v[4:7], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  2040: v_add_f32_e64 v4, |v19|, |v20|
  2048: v_add_f32_e64 v4, v4, |v21|
  2050: v_rcp_f32_e32 v14, v4
  2054: v_mul_legacy_f32_e32 v6, v19, v14
  2058: v_mul_legacy_f32_e32 v7, v20, v14
  205c: v_mul_legacy_f32_e64 v5, v21, -v14 clamp
  2064: v_cmp_le_f32_e32 vcc_lo, 0, v6
  2068: v_cmp_le_f32_e64 s0, 0, v7
  2070: v_cndmask_b32_e64 v7, -v5, v5, s0
  2078: v_cndmask_b32_e64 v5, -v5, v5, vcc_lo
  2080: v_cmp_le_f32_e32 vcc_lo, 0, v21
  2084: v_fmac_f32_e32 v7, v20, v14
  2088: v_fmac_f32_e32 v5, v19, v14
  208c: v_fma_f32 v6, 0x44fff000, v7, s1                     ; 0x44fff000=2047.5f
  2098: v_fma_f32 v5, 0x44fff000, v5, s1                     ; 0x44fff000=2047.5f
  20a4: v_cvt_u32_f32_e32 v4, v6
  20a8: v_cvt_u32_f32_e32 v5, v5
  20ac: v_fma_f32 v6, 0xbd3e4dd8, v26, 1.0                   ; 0xbd3e4dd8=-0.04646096f
  20b8: v_lshl_or_b32 v7, v5, 12, v4
  20c0: v_sqrt_f32_e32 v5, v6
  20c4: v_cvt_f32_ubyte0_e32 v4, v4
  20c8: v_cvt_f32_ubyte1_e32 v6, v7
  20cc: v_mul_legacy_f32_e32 v4, 0x3b808081, v4              ; 0x3b808081=0.003921569f
  20d4: v_sub_f32_e32 v8, 1.0, v5
  20d8: v_mul_legacy_f32_e32 v5, 0x3b808081, v6              ; 0x3b808081=0.003921569f
  20e0: v_cvt_f32_ubyte2_e32 v6, v7
  20e4: v_sqrt_f32_e32 v12, v8
  20e8: v_mul_legacy_f32_e32 v6, 0x3b808081, v6              ; 0x3b808081=0.003921569f
  20f0: image_store v[3:6], v[0:1], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  20f8: v_nop
  20fc: s_load_dwordx8 s[0:7], s[84:85], 0x100
  2104: v_cvt_f32_ubyte1_e32 v3, v2
  2108: v_cndmask_b32_e64 v4, -1.0, 1.0, vcc_lo
  2110: v_mov_b32_e32 v14, v12
  2114: v_mov_b32_e32 v13, v12
  2118: v_cvt_f32_ubyte0_e32 v2, v2
  211c: v_mul_legacy_f32_e32 v33, 0x3b808081, v3             ; 0x3b808081=0.003921569f
  2124: v_add_f32_e32 v3, v4, v21
  2128: v_mul_legacy_f32_e32 v5, v4, v20
  212c: v_mul_legacy_f32_e32 v32, 0x3b808081, v2             ; 0x3b808081=0.003921569f
  2134: v_rcp_f32_e32 v9, v3
  2138: v_mul_legacy_f32_e32 v6, v5, v20
  213c: s_waitcnt lgkmcnt(0)
  2140: image_store v[12:15], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  2148: v_mul_legacy_f32_e32 v15, v18, v18
  214c: v_mul_legacy_f32_e32 v2, v9, v19
  2150: v_fma_f32 v14, v6, v9, -1.0
  2158: s_load_dwordx8 s[0:7], s[84:85], 0x120
  2160: v_mov_b32_e32 v13, v10
  2164: v_fmac_f32_e32 v15, v17, v17
  2168: v_mul_legacy_f32_e32 v7, v2, v20
  216c: v_fma_f32 v2, v2, v19, -v4
  2174: v_mov_b32_e32 v12, v10
  2178: v_mov_b32_e32 v9, 1.0
  217c: v_fmac_f32_e32 v15, v16, v16
  2180: v_mul_legacy_f32_e32 v6, v7, v4
  2184: v_rsq_f32_e32 v15, v15
  2188: v_mul_legacy_f32_e32 v8, v15, v18
  218c: v_mul_legacy_f32_e32 v4, v15, v16
  2190: v_mul_legacy_f32_e32 v2, v8, v2
  2194: v_mul_legacy_f32_e32 v27, v8, v6
  2198: v_mul_legacy_f32_e32 v8, v15, v17
  219c: v_add_f32_e64 v15, |v22|, |v23|
  21a4: v_fmac_f32_e32 v27, v8, v14
  21a8: v_fmac_f32_e32 v2, v8, v7
  21ac: v_fmac_f32_e32 v27, v4, v5
  21b0: v_bfi_b32 v5, 0x80000000, 0, 0                       ; 0x80000000=-0f
  21bc: v_fmac_f32_e32 v2, v4, v19
  21c0: v_add_f32_e64 v4, v15, |v24|
  21c8: v_mul_legacy_f32_e32 v5, 0.5, v5
  21cc: v_cmp_gt_f32_e32 vcc_lo, 0, v2
  21d0: v_rcp_f32_e32 v8, v4
  21d4: v_add_f32_e32 v4, 0.5, v5
  21d8: v_cndmask_b32_e64 v3, 0, 4, vcc_lo
  21e0: v_cmp_gt_f32_e32 vcc_lo, 0, v27
  21e4: v_max_f32_e64 v4, v4, v4 clamp
  21ec: v_cndmask_b32_e64 v6, 0, 2, vcc_lo
  21f4: v_cmp_ne_u32_e32 vcc_lo, 0, v25
  21f8: v_mov_b32_e32 v30, v4
  21fc: v_mul_legacy_f32_e64 v4, v24, -v8 clamp
  2204: v_cndmask_b32_e64 v7, 0, 0x80, vcc_lo
  2210: s_waitcnt lgkmcnt(0)
  2214: image_store v[30:33], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  221c: v_cmp_lt_f32_e64 s0, |v2|, |v27|
  2224: s_load_dwordx8 s[4:11], s[84:85], 0xa0
  222c: v_min_f32_e64 v2, |v2|, |v27|
  2234: v_cndmask_b32_e64 v5, 0, 1, s0
  223c: v_mul_legacy_f32_e32 v2, 0x3fb504f3, v2              ; 0x3fb504f3=1.414214f
  2244: v_or3_b32 v3, v6, v3, v5
  224c: v_max_f32_e64 v5, v29, v29 clamp
  2254: v_mul_legacy_f32_e32 v6, v22, v8
  2258: v_lshlrev_b32_e32 v14, 4, v3
  225c: v_fma_f32 v5, 0x41700000, v5, 0.5                    ; 0x41700000=15f
  2268: v_cmp_le_f32_e32 vcc_lo, 0, v6
  226c: v_mov_b32_e32 v6, 0.5
  2270: v_cvt_u32_f32_e32 v5, v5
  2274: s_waitcnt lgkmcnt(0)
  2278: image_store v[10:13], v[0:1], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  2280: v_or3_b32 v3, v14, v7, v5
  2288: v_mul_legacy_f32_e32 v5, v23, v8
  228c: v_cndmask_b32_e64 v7, -v4, v4, vcc_lo
  2294: v_cvt_f32_u32_e32 v3, v3
  2298: v_cmp_le_f32_e64 s0, 0, v5
  22a0: v_fmac_f32_e32 v7, v22, v8
  22a4: v_mul_legacy_f32_e32 v3, 0x3b808081, v3              ; 0x3b808081=0.003921569f
  22ac: v_cndmask_b32_e64 v5, -v4, v4, s0
  22b4: s_load_dwordx8 s[0:7], s[84:85], 0x140
  22bc: v_fmac_f32_e32 v5, v23, v8
  22c0: v_mov_b32_e32 v8, 0.5
  22c4: v_fma_f32 v4, v5, 0.5, 0.5
  22cc: v_fma_f32 v5, v7, 0.5, 0.5
  22d4: v_mov_b32_e32 v7, 0.5
  22d8: s_waitcnt lgkmcnt(0)
  22dc: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  22e4: v_nop
  22e8: s_load_dwordx8 s[0:7], s[84:85], 0xc0
  22f0: v_mov_b32_e32 v2, 0
  22f4: v_mov_b32_e32 v3, 0
  22f8: v_mov_b32_e32 v4, 0
  22fc: v_mov_b32_e32 v5, 1.0
  2300: s_waitcnt lgkmcnt(0)
  2304: image_store v[6:9], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  230c: v_nop
  2310: s_load_dwordx8 s[0:7], s[84:85], 0xe0
  2318: s_waitcnt lgkmcnt(0)
  231c: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_2324:
  2324: s_endpgm
