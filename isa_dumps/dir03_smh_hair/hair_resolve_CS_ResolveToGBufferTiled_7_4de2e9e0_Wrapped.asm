; ============================================================================
; SHADER: hair_resolve:CS_ResolveToGBufferTiled_7_4de2e9e0_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x35a0 (13368B, header) | INSNS: 2466 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (34 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 73 stride=416 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg=231 stride=420 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x058 ( 88) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x070 (112) reg=229 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 77 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 72 stride=176 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 20 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg=228 stride=1472 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d8 (216) reg=225 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e0 (224) reg=109 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f0 (240) reg=110 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg= 79 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x100 (256) reg= 80 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg=  1 stride=1 dw=4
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
  0028: s_buffer_load_dword s5, s[0:3], 28
  0030: s_waitcnt lgkmcnt(0)
  0034: s_cmp_ge_u32 s7, s5
  0038: s_cbranch_scc1 0xcfe                                 ; -> L_3434
  003c: s_load_dwordx4 s[8:11], s[84:85], 0x1c0
  0044: s_waitcnt lgkmcnt(0)
  0048: s_buffer_load_dwordx4 s[16:19], s[8:11], null
  0050: s_waitcnt lgkmcnt(0)
  0054: s_mul_i32 s5, s18, 7
  0058: s_add_i32 s5, s7, s5
  005c: s_add_i32 s5, s5, 8
  0060: s_lshl_b32 s5, s5, 2
  0064: s_buffer_load_dword s0, s[0:3], s5
  006c: s_waitcnt lgkmcnt(0)
  0070: s_and_b32 s1, s0, 0xffff
  0078: s_lshr_b32 s0, s0, 16
  007c: v_add_nc_u32_e32 v0, s1, v0
  0080: v_add_nc_u32_e32 v1, s0, v1
  0084: v_cmp_le_u32_e32 vcc_lo, s16, v0
  0088: v_cmp_le_u32_e64 s0, s17, v1
  0090: s_or_b32 s0, vcc_lo, s0
  0094: s_xor_b32 s0, s0, -1
  0098: s_and_saveexec_b32 s0, s0
  009c: s_cbranch_execz 0xce5                                ; -> L_3434
  00a0: s_load_dwordx8 s[8:15], s[84:85], 96
  00a8: v_mov_b32_e32 v29, 0
  00ac: v_mov_b32_e32 v30, 0
  00b0: v_mov_b32_e32 v5, 0
  00b4: v_mov_b32_e32 v2, -1
  00b8: s_mov_b32 s86, exec_lo
  00bc: v_mov_b32_e32 v19, v29
  00c0: v_mov_b32_e32 v20, v29
  00c4: v_mov_b32_e32 v28, v29
  00c8: v_mov_b32_e32 v24, v29
  00cc: v_mov_b32_e32 v27, v29
  00d0: v_mov_b32_e32 v26, v29
  00d4: v_mov_b32_e32 v12, v29
  00d8: v_mov_b32_e32 v15, v29
  00dc: v_mov_b32_e32 v14, v29
  00e0: v_mov_b32_e32 v13, v29
  00e4: v_mov_b32_e32 v9, v29
  00e8: v_mov_b32_e32 v11, v29
  00ec: v_mov_b32_e32 v10, v29
  00f0: v_mov_b32_e32 v16, v29
  00f4: s_waitcnt lgkmcnt(0)
  00f8: image_load v[3:4], v[0:1], s[8:15] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0100: v_mov_b32_e32 v17, v29
  0104: v_mov_b32_e32 v18, v29
  0108: v_mov_b32_e32 v21, v29
  010c: v_mov_b32_e32 v22, v29
  0110: v_mov_b32_e32 v23, v29
  0114: v_mov_b32_e32 v25, v30
  0118: s_waitcnt vmcnt(0)
  011c: v_cmpx_ne_u64_e32 0, v[3:4]
  0120: s_cbranch_execz 0xb19                                ; -> L_2d88
  0124: s_load_dwordx8 s[8:15], s[84:85], 64
  012c: v_lshrrev_b32_e32 v2, 8, v4
  0130: v_mov_b32_e32 v29, 0
  0134: v_mov_b32_e32 v30, 0
  0138: v_mov_b32_e32 v5, 0
  013c: s_mov_b32 s87, exec_lo
  0140: v_cvt_f32_u32_e32 v2, v2
  0144: v_mov_b32_e32 v19, v29
  0148: v_mov_b32_e32 v20, v29
  014c: v_mov_b32_e32 v28, v29
  0150: v_mov_b32_e32 v24, v29
  0154: v_mul_legacy_f32_e64 v2, 0x33800001, v2 clamp        ; 0x33800001=f16(5.9605e-08,0.23438)
  0160: v_mov_b32_e32 v27, v29
  0164: v_mov_b32_e32 v26, v29
  0168: v_mov_b32_e32 v12, v29
  016c: v_mov_b32_e32 v15, v29
  0170: v_add_f32_e32 v7, 0x33000001, v2                     ; 0x33000001=f16(5.9605e-08,0.21875)
  0178: v_mov_b32_e32 v2, -1
  017c: v_mov_b32_e32 v14, v29
  0180: v_mov_b32_e32 v13, v29
  0184: s_waitcnt lgkmcnt(0)
  0188: image_load v6, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0190: v_mov_b32_e32 v9, v29
  0194: v_mov_b32_e32 v11, v29
  0198: v_mov_b32_e32 v10, v29
  019c: v_mov_b32_e32 v16, v29
  01a0: v_mov_b32_e32 v17, v29
  01a4: v_mov_b32_e32 v18, v29
  01a8: v_mov_b32_e32 v21, v29
  01ac: v_mov_b32_e32 v22, v29
  01b0: v_mov_b32_e32 v23, v29
  01b4: v_mov_b32_e32 v25, v30
  01b8: s_waitcnt vmcnt(0)
  01bc: v_cmpx_ge_f32_e32 v7, v6
  01c0: s_cbranch_execz 0xaf1                                ; -> L_2d88
  01c4: s_load_dwordx4 s[64:67], s[84:85], 0x1a0
  01cc: v_cvt_f32_u32_e32 v2, s17
  01d0: v_bfe_u32 v5, v3, 1, 3
  01d8: v_alignbit_b32 v4, v4, v3, 27
  01e0: v_mov_b32_e32 v29, 0
  01e4: v_mov_b32_e32 v30, 0
  01e8: v_readfirstlane_b32 s88, v2
  01ec: v_add_co_u32 v6, s0, v5, -1
  01f4: v_and_b32_e32 v31, 0x1fff, v4
  01fc: v_cvt_f32_u32_e32 v4, v0
  0200: v_cvt_f32_u32_e32 v5, v1
  0204: v_rcp_f32_e32 v2, s88
  0208: v_cvt_f32_u32_e32 v33, s16
  020c: v_mov_b32_e32 v32, 1
  0210: v_cndmask_b32_e64 v6, 0, v6, s0
  0218: v_mov_b32_e32 v25, v30
  021c: v_mov_b32_e32 v23, v29
  0220: v_mov_b32_e32 v22, v29
  0224: v_mov_b32_e32 v21, v29
  0228: v_mov_b32_e32 v18, v29
  022c: s_waitcnt lgkmcnt(0)
  0230: s_buffer_load_dwordx4 s[68:71], s[64:67], 0xa0
  0238: v_mov_b32_e32 v17, v29
  023c: v_mov_b32_e32 v16, v29
  0240: v_mov_b32_e32 v10, v29
  0244: v_mov_b32_e32 v11, v29
  0248: v_mov_b32_e32 v9, v29
  024c: v_mov_b32_e32 v13, v29
  0250: v_mov_b32_e32 v14, v29
  0254: v_mov_b32_e32 v15, v29
  0258: v_mov_b32_e32 v12, v29
  025c: v_mov_b32_e32 v26, v29
  0260: v_mov_b32_e32 v27, v29
  0264: v_mov_b32_e32 v24, v29
  0268: v_mov_b32_e32 v28, v29
  026c: v_mov_b32_e32 v20, v29
  0270: v_mov_b32_e32 v19, v29
  0274: v_add_f32_e32 v7, 0.5, v5
  0278: v_add_f32_e32 v8, 0.5, v4
  027c: s_waitcnt lgkmcnt(0)
  0280: v_readfirstlane_b32 s71, v33
  0284: v_add_nc_u32_e32 v31, 1, v31
  0288: s_mov_b32 s91, exec_lo
  028c: s_mov_b32 s90, exec_lo
  0290: s_mov_b32 s7, 0
  0294: s_mov_b32 s5, 0
  0298: v_mul_legacy_f32_e32 v63, 0x4034b4b5, v2             ; 0x4034b4b5=2.823529f
  02a0: s_branch 3                                           ; -> L_02b0
  02a4: s_nop 0
L_02a8:
  02a8: s_and_b32 exec_lo, s1, s91
  02ac: s_nop 0
L_02b0:
  02b0: s_load_dwordx4 s[8:11], s[4:5], 0x240
  02b8: s_load_dwordx4 s[12:15], s[4:5], 0x2a0
  02c0: v_readfirstlane_b32 s1, v31
  02c4: s_mov_b32 s98, -1
  02c8: s_add_u32 s2, s1, -1
  02cc: s_mul_i32 s92, s2, 0x150
  02d4: s_add_i32 s2, s92, 88
  02dc: s_add_i32 s3, s92, 0x120
  02e4: s_waitcnt lgkmcnt(0)
  02e8: s_buffer_load_dword s97, s[12:15], s2
  02f0: s_waitcnt lgkmcnt(0)
  02f4: s_mulk_i32 s97, 0xb0
  02f8: s_buffer_load_dword s2, s[8:11], s97
  0300: s_buffer_load_dword s3, s[12:15], s3
  0308: s_waitcnt lgkmcnt(0)
  030c: v_mov_b32_e32 v2, s2
  0310: s_lshl_b32 s95, s3, 5
  0314: s_cmp_lt_i32 s2, 0
  0318: s_cbranch_scc1 11                                    ; -> L_0348
  031c: s_nop 0
  0320: s_load_dwordx4 s[8:11], s[4:5], 0x320
  0328: s_mul_i32 s2, s2, 48
  032c: s_add_i32 s2, s2, 28
  0330: s_waitcnt lgkmcnt(0)
  0334: s_buffer_load_dword s2, s[8:11], s2
  033c: s_waitcnt lgkmcnt(0)
  0340: s_lshr_b32 s98, s2, 16
  0344: s_nop 0
L_0348:
  0348: s_mov_b32 s93, exec_lo
  034c: v_cmpx_eq_u32_e32 s1, v31
  0350: s_cbranch_execz 0xa83                                ; -> L_2d60
  0354: s_nop 0
  0358: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0360: s_add_i32 s96, s92, 84
  0368: v_bfe_u32 v34, v3, 4, 23
  0370: v_mov_b32_e32 v29, 0
  0374: v_mov_b32_e32 v25, 0
  0378: v_mov_b32_e32 v30, 0
  037c: v_mov_b32_e32 v32, 0
  0380: v_cvt_f32_u32_e32 v11, v34
  0384: v_mov_b32_e32 v23, v29
  0388: v_mov_b32_e32 v22, v29
  038c: v_mov_b32_e32 v21, v29
  0390: v_mov_b32_e32 v18, v29
  0394: v_mov_b32_e32 v17, v29
  0398: v_mov_b32_e32 v16, v29
  039c: v_mov_b32_e32 v13, v29
  03a0: v_mov_b32_e32 v14, v29
  03a4: v_mov_b32_e32 v15, v29
  03a8: v_mov_b32_e32 v12, v29
  03ac: v_mov_b32_e32 v26, v29
  03b0: v_mov_b32_e32 v27, v29
  03b4: s_waitcnt lgkmcnt(0)
  03b8: s_buffer_load_dword s1, s[8:11], s96
  03c0: v_mov_b32_e32 v24, v29
  03c4: v_mov_b32_e32 v28, v29
  03c8: v_mov_b32_e32 v20, v29
  03cc: v_mov_b32_e32 v19, v29
  03d0: s_mov_b32 s94, exec_lo
  03d4: s_waitcnt lgkmcnt(0)
  03d8: s_lshr_b32 s2, s1, 24
  03dc: s_bfe_u32 s1, s1, 0x80010
  03e4: v_mov_b32_e32 v9, s2
  03e8: s_add_i32 s2, s92, 0x100
  03f0: v_cndmask_b32_e64 v9, s1, v9, s0
  03f8: s_add_i32 s1, s92, 0x10c
  0400: s_buffer_load_dword s1, s[8:11], s1
  0408: s_buffer_load_dwordx2 s[2:3], s[8:11], s2
  0410: v_add_nc_u32_e32 v33, -1, v9
  0414: v_cvt_f32_u32_e32 v9, v33
  0418: v_rcp_iflag_f32_e32 v10, v9
  041c: s_waitcnt lgkmcnt(0)
  0420: s_add_i32 s1, s1, s3
  0424: v_mul_legacy_f32_e32 v10, v11, v10
  0428: v_trunc_f32_e32 v10, v10
  042c: v_mac_f32_e64 v11, v9, -v10
  0434: v_cvt_u32_f32_e32 v10, v10
  0438: v_cmp_ge_f32_e64 vcc_lo, |v11|, v9
  0440: v_mov_b32_e32 v11, v29
  0444: v_mov_b32_e32 v9, v29
  0448: v_add_co_ci_u32_e32 v35, vcc_lo, 0, v10, vcc_lo
  044c: v_mov_b32_e32 v10, v29
  0450: v_and_b32_e32 v31, 0x7fffff, v35
  0458: v_cmpx_gt_u32_e32 s1, v31
  045c: s_cbranch_execz 0xa3e                                ; -> L_2d58
  0460: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0468: v_mul_lo_u32 v9, v35, v33
  0470: v_lshlrev_b32_e32 v13, 4, v31
  0474: v_sub_nc_u32_e32 v9, v34, v9
  0478: v_and_b32_e32 v24, 0x7fffff, v9
  0480: s_waitcnt lgkmcnt(0)
  0484: s_buffer_load_dword s3, s[8:11], s96
  048c: s_and_saveexec_b32 s1, s0
  0490: s_cbranch_execz 17                                   ; -> L_04d8
  0494: s_nop 0
  0498: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  04a0: s_movk_i32 s14, 0x7c
  04a4: s_add_i32 s12, s92, s14
  04a8: s_waitcnt lgkmcnt(0)
  04ac: s_buffer_load_dwordx2 s[8:9], s[8:11], s12
  04b4: s_lshr_b32 s10, s3, 24
  04b8: v_mul_lo_u32 v9, v13, s10
  04c0: v_mov_b32_e32 v11, s10
  04c4: s_waitcnt lgkmcnt(0)
  04c8: v_mul_lo_u32 v10, s9, v6
  04d0: v_add3_u32 v10, v10, v9, s8
L_04d8:
  04d8: s_andn2_b32 exec_lo, s1, exec_lo
  04dc: s_cbranch_execz 14                                   ; -> L_0518
  04e0: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  04e8: s_movk_i32 s14, 0x6c
  04ec: s_waitcnt lgkmcnt(0)
  04f0: s_bfe_u32 s3, s3, 0x80010
  04f8: s_add_i32 s12, s92, s14
  04fc: v_mul_lo_u32 v9, v13, s3
  0504: v_mov_b32_e32 v11, s3
  0508: s_buffer_load_dword s8, s[8:11], s12
  0510: s_waitcnt lgkmcnt(0)
  0514: v_add_nc_u32_e32 v10, s8, v9
L_0518:
  0518: s_mov_b32 exec_lo, s1
  051c: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0524: v_add_nc_u32_e32 v34, -1, v11
  0528: s_waitcnt lgkmcnt(0)
  052c: s_add_i32 s3, s92, 92
  0534: v_add_nc_u32_e32 v33, 12, v10
  0538: v_mov_b32_e32 v9, 0
  053c: s_mov_b32 s1, exec_lo
  0540: v_max_i32_e32 v18, 0, v34
  0544: v_min_i32_e32 v12, v24, v18
  0548: v_add_nc_u32_e32 v15, 1, v12
  054c: v_add_nc_u32_e32 v16, -1, v12
  0550: v_lshl_add_u32 v14, v12, 4, v10
  0558: v_cmp_ne_u32_e32 vcc_lo, 0, v12
  055c: s_buffer_load_dwordx4 s[72:75], s[8:11], s3
  0564: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  056c: v_min_i32_e32 v11, v15, v18
  0570: v_max_i32_e32 v15, 0, v16
  0574: v_lshl_add_u32 v11, v11, 4, v10
  057c: v_lshl_add_u32 v15, v15, 4, v10
  0584: s_waitcnt lgkmcnt(0)
  0588: v_cvt_f32_f16_e32 v20, s74
  058c: buffer_load_dwordx3 v[16:18], v11, s[8:11], 0 offen
  0594: buffer_load_dwordx4 v[37:40], v14, s[8:11], 0 offen
  059c: buffer_load_dwordx3 v[25:27], v15, s[8:11], 0 offen
  05a4: buffer_load_dword v10, v10, s[8:11], 0 offen offset:12
  05ac: s_lshr_b32 s3, s74, 16
  05b0: v_sub_f32_e32 v47, 0, v20
  05b4: v_cvt_f32_f16_e32 v29, s75
  05b8: v_sub_f32_e32 v32, 0, v29
  05bc: s_waitcnt vmcnt(2)
  05c0: v_cvt_f32_u32_sdwa v14, v38 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  05c8: v_cvt_f32_f16_e32 v11, v40
  05cc: v_mul_legacy_f32_e32 v19, 0x37800080, v14            ; 0x37800080=1.525902e-05f
  05d4: v_cvt_f32_u32_sdwa v14, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  05dc: s_waitcnt vmcnt(1)
  05e0: v_cvt_f32_u32_sdwa v17, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  05e8: v_cndmask_b32_e32 v11, 0, v11, vcc_lo
  05ec: v_mul_legacy_f32_e32 v15, 0x37800080, v14            ; 0x37800080=1.525902e-05f
  05f4: v_cvt_f32_f16_e32 v14, s3
  05f8: v_mul_legacy_f32_e32 v17, 0x37800080, v17            ; 0x37800080=1.525902e-05f
  0600: s_lshr_b32 s3, s73, 16
  0604: v_cvt_f32_f16_e32 v26, s3
  0608: s_lshr_b32 s3, s75, 16
  060c: v_fma_f32 v17, -v17, v14, v47
  0614: v_fma_f32 v12, v19, v14, v20
  061c: v_cvt_f32_f16_e32 v30, s3
  0620: v_add_f32_e32 v41, v20, v17
  0624: v_cvt_f32_u32_sdwa v17, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  062c: v_cvt_f32_f16_e32 v25, s73
  0630: v_fmac_f32_e32 v41, v14, v15
  0634: v_mul_legacy_f32_e32 v15, 0x37800080, v17            ; 0x37800080=1.525902e-05f
  063c: v_sub_f32_e32 v28, 0, v25
  0640: v_cvt_f32_u32_sdwa v17, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0648: v_fma_f32 v15, -v15, v26, v28
  0650: v_mul_legacy_f32_e32 v19, 0x37800080, v17            ; 0x37800080=1.525902e-05f
  0658: v_fma_mix_f32 v17, v12, 1.0, -v38 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0660: v_mul_legacy_f32_e32 v38, v41, v41
  0664: v_add_f32_e32 v21, v25, v15
  0668: v_cvt_f32_u32_sdwa v15, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0670: v_cvt_f32_u32_sdwa v16, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0678: v_fma_f32 v19, -v19, v30, v32
  0680: v_mul_legacy_f32_e32 v15, 0x37800080, v15            ; 0x37800080=1.525902e-05f
  0688: v_mul_legacy_f32_e32 v16, 0x37800080, v16            ; 0x37800080=1.525902e-05f
  0690: v_add_f32_e32 v35, v29, v19
  0694: v_fmac_f32_e32 v21, v26, v15
  0698: v_cvt_f32_u32_sdwa v15, v37 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  06a0: v_fmac_f32_e32 v35, v30, v16
  06a4: v_cvt_f32_u32_sdwa v16, v39 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  06ac: v_fmac_f32_e32 v38, v21, v21
  06b0: v_mul_legacy_f32_e32 v15, 0x37800080, v15            ; 0x37800080=1.525902e-05f
  06b8: v_mul_legacy_f32_e32 v16, 0x37800080, v16            ; 0x37800080=1.525902e-05f
  06c0: v_fmac_f32_e32 v38, v35, v35
  06c4: v_fma_f32 v15, v15, v26, v25
  06cc: v_fma_f32 v16, v16, v30, v29
  06d4: v_max_f32_e32 v23, 0x34000000, v38                   ; 0x34000000=1.192093e-07f
  06dc: v_fma_mix_f32 v18, v15, 1.0, -v37 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  06e4: v_fma_mix_f32 v19, v16, 1.0, -v39 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  06ec: v_rsq_f32_e32 v36, v23
  06f0: v_mul_legacy_f32_e32 v23, v36, v41
  06f4: v_mul_legacy_f32_e32 v22, v36, v21
  06f8: v_mul_legacy_f32_e32 v27, v36, v35
  06fc: v_cmpx_ne_u32_e32 0, v34
  0700: s_cbranch_execz 11                                   ; -> L_0730
  0704: s_nop 0
  0708: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  0710: v_lshl_add_u32 v9, v34, 4, v33
  0718: s_waitcnt lgkmcnt(0)
  071c: buffer_load_dword v9, v9, s[8:11], 0 offen
  0724: s_waitcnt vmcnt(0)
  0728: v_cvt_f32_f16_e32 v9, v9
  072c: s_nop 0
L_0730:
  0730: s_mov_b32 exec_lo, s1
  0734: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  073c: v_lshl_add_u32 v24, v24, 1, 2
  0744: s_waitcnt lgkmcnt(0)
  0748: s_buffer_load_dword s3, s[8:11], s96
  0750: s_and_saveexec_b32 s1, s0
  0754: s_cbranch_execz 16                                   ; -> L_0798
  0758: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0760: s_movk_i32 s14, 0x7c
  0764: s_add_i32 s12, s92, s14
  0768: s_waitcnt lgkmcnt(0)
  076c: s_buffer_load_dwordx2 s[8:9], s[8:11], s12
  0774: s_lshr_b32 s10, s3, 24
  0778: v_mul_lo_u32 v13, v13, s10
  0780: v_mov_b32_e32 v33, s10
  0784: s_waitcnt lgkmcnt(0)
  0788: v_mul_lo_u32 v34, s9, v6
  0790: v_add3_u32 v13, v34, v13, s8
L_0798:
  0798: s_andn2_b32 exec_lo, s1, exec_lo
  079c: s_cbranch_execz 14                                   ; -> L_07d8
  07a0: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  07a8: s_movk_i32 s14, 0x6c
  07ac: s_waitcnt lgkmcnt(0)
  07b0: s_bfe_u32 s3, s3, 0x80010
  07b8: s_add_i32 s12, s92, s14
  07bc: v_mul_lo_u32 v13, v13, s3
  07c4: v_mov_b32_e32 v33, s3
  07c8: s_buffer_load_dword s8, s[8:11], s12
  07d0: s_waitcnt lgkmcnt(0)
  07d4: v_add_nc_u32_e32 v13, s8, v13
L_07d8:
  07d8: s_mov_b32 exec_lo, s1
  07dc: v_add_nc_u32_e32 v33, -1, v33
  07e0: v_lshrrev_b32_e32 v24, 1, v24
  07e4: s_load_dwordx4 s[76:79], s[4:5], 0x1e0
  07ec: s_add_i32 s74, s97, 48
  07f0: s_load_dwordx4 s[80:83], s[4:5], 0x240
  07f8: v_max_i32_e32 v33, 0, v33
  07fc: s_add_i32 s46, s97, 0x70
  0804: s_buffer_load_dwordx16 s[24:39], s[64:67], 0x160
  080c: s_waitcnt vmcnt(0)
  0810: v_lshlrev_b32_e32 v10, 4, v10
  0814: v_min_i32_e32 v24, v24, v33
  0818: v_and_b32_e32 v10, 48, v10
  081c: v_add_nc_u32_e32 v34, -1, v24
  0820: v_cmp_ne_u32_e32 vcc_lo, 0, v24
  0824: v_max_i32_e32 v44, 0, v34
  0828: v_add_nc_u32_e32 v34, 1, v24
  082c: s_waitcnt lgkmcnt(0)
  0830: s_buffer_load_dwordx16 s[8:23], s[80:83], s74
  0838: s_buffer_load_dwordx8 s[56:63], s[80:83], s46
  0840: v_min_i32_e32 v38, v34, v33
  0844: v_lshl_add_u32 v33, v24, 4, v13
  084c: v_lshl_add_u32 v24, v44, 4, v13
  0854: s_buffer_load_dwordx16 s[40:55], s[64:67], 0x1a0
  085c: v_lshl_add_u32 v13, v38, 4, v13
  0864: buffer_load_dwordx4 v[33:36], v33, s[76:79], 0 offen
  086c: s_waitcnt lgkmcnt(0)
  0870: v_fma_f32 v38, s58, v19, s59
  0878: v_fma_f32 v44, s62, v19, s63
  0880: v_fmac_f32_e32 v38, s57, v17
  0884: v_fmac_f32_e32 v44, s61, v17
  0888: v_fmac_f32_e32 v38, s56, v18
  088c: v_fmac_f32_e32 v44, s60, v18
  0890: s_waitcnt vmcnt(0)
  0894: v_cvt_f32_u32_sdwa v39, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  089c: v_cvt_f32_u32_sdwa v40, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  08a4: v_cvt_f32_u32_sdwa v41, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  08ac: v_cvt_f32_f16_e32 v36, v36
  08b0: v_mul_legacy_f32_e32 v39, 0x37800080, v39            ; 0x37800080=1.525902e-05f
  08b8: v_mul_legacy_f32_e32 v21, 0x37800080, v40            ; 0x37800080=1.525902e-05f
  08c0: v_mul_legacy_f32_e32 v43, 0x37800080, v41            ; 0x37800080=1.525902e-05f
  08c8: v_cndmask_b32_e32 v36, 0, v36, vcc_lo
  08cc: v_fma_f32 v45, v39, v26, v25
  08d4: v_fma_f32 v40, v21, v14, v20
  08dc: v_fma_f32 v46, v43, v30, v29
  08e4: v_fma_mix_f32 v41, v45, 1.0, -v33 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  08ec: v_fma_mix_f32 v42, v40, 1.0, -v34 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  08f4: v_fma_mix_f32 v43, v46, 1.0, -v35 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  08fc: buffer_load_dwordx3 v[33:35], v24, s[76:79], 0 offen
  0904: v_fma_f32 v57, s22, v43, s23
  090c: v_fma_f32 v58, s58, v43, s59
  0914: v_fma_f32 v43, s62, v43, s63
  091c: v_fmac_f32_e32 v57, s21, v42
  0920: v_fmac_f32_e32 v58, s57, v42
  0924: v_fmac_f32_e32 v43, s61, v42
  0928: v_fmac_f32_e32 v57, s20, v41
  092c: v_fmac_f32_e32 v58, s56, v41
  0930: v_fmac_f32_e32 v43, s60, v41
  0934: v_mul_legacy_f32_e32 v59, s40, v57
  0938: v_mul_legacy_f32_e32 v60, s41, v57
  093c: v_mul_legacy_f32_e32 v57, s43, v57
  0940: v_fmac_f32_e32 v59, s44, v58
  0944: v_fmac_f32_e32 v60, s45, v58
  0948: v_fmac_f32_e32 v57, s47, v58
  094c: v_fmac_f32_e32 v59, s48, v43
  0950: v_fmac_f32_e32 v60, s49, v43
  0954: v_fmac_f32_e32 v57, s51, v43
  0958: s_waitcnt vmcnt(0)
  095c: v_cvt_f32_u32_sdwa v24, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0964: v_cvt_f32_u32_sdwa v33, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  096c: v_cvt_f32_u32_sdwa v34, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0974: v_mul_legacy_f32_e32 v24, 0x37800080, v24            ; 0x37800080=1.525902e-05f
  097c: v_mul_legacy_f32_e32 v37, 0x37800080, v33            ; 0x37800080=1.525902e-05f
  0984: v_mul_legacy_f32_e32 v39, 0x37800080, v34            ; 0x37800080=1.525902e-05f
  098c: buffer_load_dwordx3 v[33:35], v13, s[76:79], 0 offen
  0994: v_fma_f32 v24, -v24, v26, v28
  099c: v_mul_legacy_f32_e32 v28, s10, v27
  09a0: v_fmac_f32_e32 v28, s9, v23
  09a4: v_fmac_f32_e32 v28, s8, v22
  09a8: s_waitcnt vmcnt(0)
  09ac: v_cvt_f32_u32_sdwa v13, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  09b4: v_cvt_f32_u32_sdwa v33, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  09bc: v_cvt_f32_u32_sdwa v34, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  09c4: v_add_f32_e32 v35, v25, v24
  09c8: v_fma_f32 v25, s14, v46, s15
  09d0: v_mul_legacy_f32_e32 v13, 0x37800080, v13            ; 0x37800080=1.525902e-05f
  09d8: v_mul_legacy_f32_e32 v33, 0x37800080, v33            ; 0x37800080=1.525902e-05f
  09e0: v_mul_legacy_f32_e32 v21, 0x37800080, v34            ; 0x37800080=1.525902e-05f
  09e8: v_fma_f32 v24, s18, v16, s19
  09f0: v_fmac_f32_e32 v25, s13, v40
  09f4: v_fmac_f32_e32 v35, v26, v13
  09f8: v_fma_f32 v13, -v37, v14, v47
  0a00: v_fmac_f32_e32 v24, s17, v12
  0a04: v_fmac_f32_e32 v25, s12, v45
  0a08: v_add_f32_e32 v47, v20, v13
  0a0c: v_fma_f32 v13, s14, v16, s15
  0a14: v_fmac_f32_e32 v24, s16, v15
  0a18: v_fmac_f32_e32 v47, v14, v33
  0a1c: v_fma_f32 v14, -v39, v30, v32
  0a24: v_fmac_f32_e32 v13, s13, v12
  0a28: v_mul_legacy_f32_e32 v20, v47, v47
  0a2c: v_add_f32_e32 v39, v29, v14
  0a30: v_fma_f32 v14, s10, v16, s11
  0a38: v_mul_legacy_f32_e32 v29, s14, v27
  0a3c: v_mul_legacy_f32_e32 v27, s18, v27
  0a40: v_fmac_f32_e32 v20, v35, v35
  0a44: v_fmac_f32_e32 v39, v30, v21
  0a48: v_fmac_f32_e32 v14, s9, v12
  0a4c: v_fmac_f32_e32 v29, s13, v23
  0a50: v_fmac_f32_e32 v27, s17, v23
  0a54: v_fmac_f32_e32 v13, s12, v15
  0a58: v_fmac_f32_e32 v20, v39, v39
  0a5c: v_fmac_f32_e32 v14, s8, v15
  0a60: v_fmac_f32_e32 v29, s12, v22
  0a64: v_fmac_f32_e32 v27, s16, v22
  0a68: v_max_f32_e32 v20, 0x34000000, v20                   ; 0x34000000=1.192093e-07f
  0a70: v_mul_legacy_f32_e32 v22, s24, v14
  0a74: v_mul_legacy_f32_e32 v30, s25, v14
  0a78: v_mul_legacy_f32_e32 v32, s26, v14
  0a7c: v_rsq_f32_e32 v20, v20
  0a80: v_fmac_f32_e32 v22, s28, v13
  0a84: v_fmac_f32_e32 v30, s29, v13
  0a88: v_fmac_f32_e32 v32, s30, v13
  0a8c: v_fmac_f32_e32 v22, s32, v24
  0a90: v_fmac_f32_e32 v30, s33, v24
  0a94: v_fmac_f32_e32 v32, s34, v24
  0a98: v_mul_legacy_f32_e32 v21, v20, v35
  0a9c: v_mul_legacy_f32_e32 v26, v20, v47
  0aa0: v_mul_legacy_f32_e32 v20, v20, v39
  0aa4: v_fma_f32 v39, s22, v19, s23
  0aac: v_mul_legacy_f32_e32 v35, s27, v14
  0ab0: v_add_f32_e32 v23, s36, v22
  0ab4: v_add_f32_e32 v33, s37, v30
  0ab8: v_mul_legacy_f32_e32 v50, s10, v20
  0abc: v_fmac_f32_e32 v39, s21, v17
  0ac0: v_mul_legacy_f32_e32 v51, s14, v20
  0ac4: v_mul_legacy_f32_e32 v20, s18, v20
  0ac8: v_fmac_f32_e32 v35, s31, v13
  0acc: v_fmac_f32_e32 v50, s9, v26
  0ad0: v_fmac_f32_e32 v39, s20, v18
  0ad4: v_fmac_f32_e32 v51, s13, v26
  0ad8: v_fmac_f32_e32 v20, s17, v26
  0adc: v_fmac_f32_e32 v35, s35, v24
  0ae0: v_fmac_f32_e32 v50, s8, v21
  0ae4: v_mul_legacy_f32_e32 v17, s40, v39
  0ae8: v_mul_legacy_f32_e32 v47, s41, v39
  0aec: v_mul_legacy_f32_e32 v49, s43, v39
  0af0: v_fma_f32 v39, s18, v46, s19
  0af8: v_fmac_f32_e32 v51, s12, v21
  0afc: v_fmac_f32_e32 v17, s44, v38
  0b00: v_fmac_f32_e32 v47, s45, v38
  0b04: v_fmac_f32_e32 v49, s47, v38
  0b08: v_fma_f32 v38, s10, v46, s11
  0b10: v_fmac_f32_e32 v39, s17, v40
  0b14: v_fmac_f32_e32 v20, s16, v21
  0b18: v_add_f32_e32 v37, s39, v35
  0b1c: v_fmac_f32_e32 v17, s48, v44
  0b20: v_fmac_f32_e32 v38, s9, v40
  0b24: v_fmac_f32_e32 v39, s16, v45
  0b28: v_fmac_f32_e32 v47, s49, v44
  0b2c: v_add_f32_e32 v41, v37, v23
  0b30: v_fmac_f32_e32 v49, s51, v44
  0b34: v_fmac_f32_e32 v38, s8, v45
  0b38: v_add_f32_e32 v34, s38, v32
  0b3c: v_add_f32_e32 v18, s52, v17
  0b40: v_cmp_gt_f32_e32 vcc_lo, 0, v41
  0b44: v_add_f32_e32 v48, s53, v47
  0b48: v_mul_legacy_f32_e32 v21, s24, v38
  0b4c: v_mul_legacy_f32_e32 v55, s27, v38
  0b50: v_mul_legacy_f32_e32 v44, s25, v38
  0b54: v_mul_legacy_f32_e32 v53, s26, v38
  0b58: v_add_f32_e32 v19, s55, v49
  0b5c: v_fmac_f32_e32 v21, s28, v25
  0b60: v_fmac_f32_e32 v55, s31, v25
  0b64: v_fmac_f32_e32 v44, s29, v25
  0b68: v_fmac_f32_e32 v53, s30, v25
  0b6c: v_sub_f32_e32 v17, v59, v17
  0b70: v_fmac_f32_e32 v21, s32, v39
  0b74: v_fmac_f32_e32 v55, s35, v39
  0b78: v_fmac_f32_e32 v44, s33, v39
  0b7c: v_fmac_f32_e32 v53, s34, v39
  0b80: s_load_dwordx4 s[12:15], s[4:5], 0x1a0
  0b88: v_add_f32_e32 v26, s36, v21
  0b8c: v_add_f32_e32 v56, s39, v55
  0b90: v_add_f32_e32 v52, s37, v44
  0b94: v_add_f32_e32 v54, s38, v53
  0b98: v_sub_f32_e32 v21, v21, v22
  0b9c: v_sub_f32_e32 v22, v44, v30
  0ba0: v_add_f32_e32 v42, v56, v26
  0ba4: v_sub_f32_e32 v26, v56, v26
  0ba8: v_sub_f32_e32 v30, v55, v35
  0bac: v_sub_f32_e32 v43, v42, v41
  0bb0: v_sub_f32_e32 v58, v41, v42
  0bb4: v_cmp_gt_f32_e64 s1, 0, v42
  0bbc: v_rcp_f32_e32 v43, v43
  0bc0: s_waitcnt lgkmcnt(0)
  0bc4: s_buffer_load_dword s33, s[12:15], 0x5f0
  0bcc: v_rcp_f32_e32 v58, v58
  0bd0: v_mul_legacy_f32_e64 v43, -v41, v43 clamp
  0bd8: v_mul_legacy_f32_e64 v58, -v42, v58 clamp
  0be0: v_cndmask_b32_e32 v41, 0, v43, vcc_lo
  0be4: v_sub_f32_e32 v43, v37, v23
  0be8: v_cndmask_b32_e64 v42, 0, v58, s1
  0bf0: v_cmp_gt_f32_e64 s1, 0, v26
  0bf8: v_sub_f32_e32 v58, v26, v43
  0bfc: v_sub_f32_e32 v61, v43, v26
  0c00: v_cmp_gt_f32_e32 vcc_lo, 0, v43
  0c04: v_rcp_f32_e32 v58, v58
  0c08: v_rcp_f32_e32 v61, v61
  0c0c: v_mul_legacy_f32_e64 v58, -v43, v58 clamp
  0c14: v_mul_legacy_f32_e64 v61, -v26, v61 clamp
  0c1c: v_cndmask_b32_e32 v26, 0, v58, vcc_lo
  0c20: v_cndmask_b32_e64 v43, 0, v61, s1
  0c28: v_max_f32_e32 v26, v41, v26
  0c2c: v_max_f32_e32 v41, v42, v43
  0c30: v_sub_f32_e32 v43, v56, v52
  0c34: v_sub_f32_e32 v42, v37, v33
  0c38: v_add_f32_e32 v52, v56, v52
  0c3c: v_cmp_gt_f32_e64 s1, 0, v43
  0c44: v_sub_f32_e32 v58, v43, v42
  0c48: v_sub_f32_e32 v61, v42, v43
  0c4c: v_cmp_gt_f32_e32 vcc_lo, 0, v42
  0c50: v_rcp_f32_e32 v58, v58
  0c54: v_rcp_f32_e32 v61, v61
  0c58: v_mul_legacy_f32_e64 v58, -v42, v58 clamp
  0c60: v_cndmask_b32_e32 v42, 0, v58, vcc_lo
  0c64: v_add_f32_e32 v58, v37, v33
  0c68: v_mul_legacy_f32_e64 v61, -v43, v61 clamp
  0c70: v_sub_f32_e32 v62, v52, v58
  0c74: v_cndmask_b32_e64 v43, 0, v61, s1
  0c7c: v_sub_f32_e32 v61, v58, v52
  0c80: v_cmp_gt_f32_e32 vcc_lo, 0, v58
  0c84: v_cmp_gt_f32_e64 s1, 0, v52
  0c8c: v_rcp_f32_e32 v62, v62
  0c90: v_rcp_f32_e32 v61, v61
  0c94: v_mul_legacy_f32_e64 v62, -v58, v62 clamp
  0c9c: v_mul_legacy_f32_e64 v61, -v52, v61 clamp
  0ca4: v_cndmask_b32_e32 v52, 0, v62, vcc_lo
  0ca8: v_cmp_gt_f32_e32 vcc_lo, 0, v34
  0cac: v_cndmask_b32_e64 v58, 0, v61, s1
  0cb4: v_max3_f32 v26, v26, v42, v52
  0cbc: v_sub_f32_e32 v42, v53, v32
  0cc0: v_sub_f32_e32 v32, v32, v53
  0cc4: v_sub_f32_e32 v52, v37, v34
  0cc8: v_sub_f32_e32 v53, v56, v54
  0ccc: v_max3_f32 v41, v41, v43, v58
  0cd4: v_rcp_f32_e32 v43, v42
  0cd8: v_cmp_gt_f32_e64 s1, 0, v54
  0ce0: v_sub_f32_e32 v56, v52, v53
  0ce4: v_rcp_f32_e32 v32, v32
  0ce8: v_rcp_f32_e32 v56, v56
  0cec: v_mul_legacy_f32_e64 v43, -v34, v43 clamp
  0cf4: v_mul_legacy_f32_e64 v32, -v54, v32 clamp
  0cfc: v_sub_f32_e32 v54, v53, v52
  0d00: v_cndmask_b32_e32 v43, 0, v43, vcc_lo
  0d04: v_cmp_gt_f32_e32 vcc_lo, 0, v52
  0d08: v_cndmask_b32_e64 v32, 0, v32, s1
  0d10: v_rcp_f32_e32 v54, v54
  0d14: v_mul_legacy_f32_e64 v56, -v53, v56 clamp
  0d1c: v_cmp_gt_f32_e64 s1, 0, v53
  0d24: v_cndmask_b32_e64 v53, 0, v56, s1
  0d2c: s_add_i32 s1, s92, 0x84
  0d34: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  0d3c: v_mul_legacy_f32_e64 v54, -v52, v54 clamp
  0d44: v_max3_f32 v32, v41, v32, v53
  0d4c: v_cndmask_b32_e32 v52, 0, v54, vcc_lo
  0d50: v_sub_f32_e32 v32, 1.0, v32
  0d54: v_max3_f32 v26, v26, v43, v52
  0d5c: v_fma_f32 v44, v32, v21, v23
  0d64: v_fma_f32 v52, v32, v22, v33
  0d6c: v_fma_f32 v41, v26, v42, v34
  0d74: v_fmac_f32_e32 v34, v32, v42
  0d78: v_fma_f32 v32, v32, v30, v37
  0d80: v_fma_f32 v35, v26, v21, v23
  0d88: v_fma_f32 v43, v26, v22, v33
  0d90: v_fma_f32 v26, v26, v30, v37
  0d98: s_waitcnt lgkmcnt(0)
  0d9c: s_buffer_load_dwordx4 s[24:27], s[8:11], s1
  0da4: v_rcp_f32_e32 v32, v32
  0da8: s_add_i32 s1, s33, 18
  0dac: s_and_b32 s1, s1, 63
  0db0: v_rcp_f32_e32 v26, v26
  0db4: v_mul_legacy_f32_e32 v34, v34, v32
  0db8: v_mul_legacy_f32_e32 v32, 0.5, v32
  0dbc: v_mul_legacy_f32_e32 v41, v41, v26
  0dc0: v_mul_legacy_f32_e32 v26, 0.5, v26
  0dc4: v_rcp_f32_e32 v42, v34
  0dc8: v_fma_f32 v34, v26, v35, 0.5 clamp
  0dd0: v_fma_f32 v26, v26, v43, 0.5
  0dd8: v_fma_f32 v43, v32, v44, 0.5 clamp
  0de0: v_fma_f32 v32, v32, v52, 0.5 clamp
  0de8: v_rcp_f32_e32 v41, v41
  0dec: v_fma_f32 v44, s71, -v34, v8
  0df4: v_max_f32_e64 v35, v26, v26 clamp
  0dfc: v_sub_f32_e64 v26, 1.0, v26 clamp
  0e04: v_sub_f32_e32 v34, v43, v34
  0e08: v_sub_f32_e32 v32, v35, v32
  0e0c: v_fma_f32 v26, s88, -v26, v7
  0e14: v_mul_legacy_f32_e32 v34, s71, v34
  0e18: v_mul_legacy_f32_e32 v15, v41, v15
  0e1c: v_mul_legacy_f32_e32 v32, s88, v32
  0e20: v_mul_legacy_f32_e32 v35, v26, v32
  0e24: v_mul_legacy_f32_e32 v32, v32, v32
  0e28: v_sub_f32_e32 v26, v42, v41
  0e2c: v_fmac_f32_e32 v35, v44, v34
  0e30: v_fmac_f32_e32 v32, v34, v34
  0e34: v_rcp_f32_e32 v32, v32
  0e38: v_mul_legacy_f32_e64 v43, v35, v32 clamp
  0e40: v_fma_f32 v26, v26, v43, v41
  0e48: v_fmac_f32_e32 v37, v43, v30
  0e4c: v_fmac_f32_e32 v23, v43, v21
  0e50: v_fmac_f32_e32 v33, v43, v22
  0e54: v_sub_f32_e32 v22, v60, v47
  0e58: v_rcp_f32_e32 v44, v26
  0e5c: s_waitcnt lgkmcnt(0)
  0e60: v_cvt_f32_ubyte1_e32 v26, s26
  0e64: v_mul_legacy_f32_e32 v26, v26, v63
  0e68: v_add_f32_e32 v26, 1.0, v26
  0e6c: v_fmac_f32_e32 v48, v43, v22
  0e70: v_rcp_f32_e32 v26, v26
  0e74: v_mul_legacy_f32_e32 v22, v41, v29
  0e78: v_mul_legacy_f32_e32 v29, v41, v27
  0e7c: v_fmac_f32_e32 v18, v43, v17
  0e80: v_rcp_f32_e32 v21, v37
  0e84: v_mul_legacy_f32_e32 v37, v41, v28
  0e88: v_fma_f32 v20, v42, v20, -v29
  0e90: v_fma_f32 v28, v42, v51, -v22
  0e98: v_readfirstlane_b32 s52, v26
  0e9c: v_cvt_f32_ubyte0_e32 v26, s1
  0ea0: v_mul_legacy_f32_e32 v32, 0x40b2d2d8, v26            ; 0x40b2d2d8=5.588238f
  0ea8: v_fma_f32 v30, v42, v50, -v37
  0eb0: v_fmac_f32_e32 v29, v20, v43
  0eb4: v_fmac_f32_e32 v22, v28, v43
  0eb8: v_mov_b32_e32 v35, v32
  0ebc: v_fmac_f32_e32 v37, v30, v43
  0ec0: v_mul_legacy_f32_e32 v47, v22, v44
  0ec4: v_add_f32_e32 v26, v35, v5
  0ec8: v_add_f32_e32 v32, v35, v4
  0ecc: v_mul_legacy_f32_e32 v35, v37, v44
  0ed0: v_mul_legacy_f32_e32 v37, v41, v12
  0ed4: v_mul_legacy_f32_e32 v26, 0x3bbf4590, v26            ; 0x3bbf4590=0.00583715f
  0edc: v_fma_f32 v20, v42, v40, -v37
  0ee4: v_fmac_f32_e32 v26, 0x3d897143, v32                  ; 0x3d897143=0.06711056f
  0eec: v_fmac_f32_e32 v37, v20, v43
  0ef0: v_fract_f32_e32 v26, v26
  0ef4: v_mul_legacy_f32_e32 v30, v37, v44
  0ef8: v_mul_legacy_f32_e32 v37, v41, v11
  0efc: v_mul_legacy_f32_e32 v26, 0x4253ee82, v26            ; 0x4253ee82=52.98292f
  0f04: v_mul_legacy_f32_e32 v11, v23, v21
  0f08: v_fma_f32 v12, v42, v36, -v37
  0f10: v_fract_f32_e32 v34, v26
  0f14: v_sub_f32_e32 v26, v57, v49
  0f18: v_mul_legacy_f32_e32 v49, v29, v44
  0f1c: v_mul_legacy_f32_e32 v29, v41, v16
  0f20: v_fmac_f32_e32 v37, v12, v43
  0f24: v_fmac_f32_e32 v19, v43, v26
  0f28: v_fma_f32 v26, v42, v45, -v15
  0f30: v_fma_f32 v22, v42, v46, -v29
  0f38: v_mul_legacy_f32_e32 v28, v37, v44
  0f3c: v_rcp_f32_e32 v17, v19
  0f40: v_mul_legacy_f32_e32 v19, v33, v21
  0f44: v_fmac_f32_e32 v15, v26, v43
  0f48: v_fmac_f32_e32 v29, v22, v43
  0f4c: v_fma_f32 v16, v19, -0.5, 0.5
  0f54: v_mul_legacy_f32_e32 v32, v15, v44
  0f58: v_fma_f32 v15, v11, 0.5, 0.5
  0f60: v_mul_legacy_f32_e32 v29, v29, v44
  0f64: v_fmac_f32_e64 v19, -v48, v17 div:2
  0f6c: v_fma_f32 v11, v18, v17, -v11 div:2
  0f74: v_mul_legacy_f32_e32 v37, s88, v16
  0f78: v_mul_legacy_f32_e32 v36, s71, v15
  0f7c: v_mul_legacy_f32_e32 v12, s88, v19
  0f80: v_mul_legacy_f32_e32 v11, s71, v11
  0f84: v_cmp_class_f32_e64 s1, v12, 0x1f8
  0f90: v_cmp_class_f32_e64 vcc_lo, v11, 0x1f8
  0f9c: v_cndmask_b32_e64 v19, 0, v12, s1
  0fa4: s_lshr_b32 s1, s72, 16
  0fa8: v_cndmask_b32_e32 v20, 0, v11, vcc_lo
  0fac: v_cvt_f32_f16_e32 v12, s1
  0fb0: s_add_i32 s1, s92, 80
  0fb8: v_max_f32_e32 v11, 0x38d1b717, v9                    ; 0x38d1b717=0.0001f
  0fc0: s_buffer_load_dword s32, s[8:11], s1
  0fc8: v_rcp_f32_e32 v9, v9
  0fcc: s_load_dwordx8 s[8:15], s[4:5], 0x3e0
  0fd4: v_rcp_f32_e32 v11, v11
  0fd8: v_mul_legacy_f32_e64 v40, v28, v9 clamp
  0fe0: s_waitcnt lgkmcnt(0)
  0fe4: s_and_b32 s1, 1, s32
  0fe8: s_cmp_eq_u32 s1, 1
  0fec: s_cselect_b32 s1, exec_lo, 0
  0ff0: v_cndmask_b32_e64 v11, v12, v11, s1
  0ff8: s_bfe_u32 s1, s24, 0x80010
  1000: v_mov_b32_e32 v15, s1
  1004: s_lshr_b32 s1, s32, 10
  1008: v_mul_legacy_f32_e64 v11, v11, v28 clamp
  1010: s_and_b32 s1, 1, s1
  1014: s_cmp_eq_u32 s1, 1
  1018: v_mul_legacy_f32_e32 v9, 0x41700000, v11             ; 0x41700000=15f
  1020: s_cselect_b32 s1, exec_lo, 0
  1024: v_cvt_u32_f32_e32 v9, v9
  1028: v_min_u32_e32 v9, 14, v9
  102c: v_or_b32_e32 v45, v9, v10
  1030: v_or_b32_e32 v10, 1, v10
  1034: v_cvt_f32_ubyte0_e32 v12, v9
  1038: v_add_nc_u32_e32 v22, v10, v9
  103c: v_fma_f32 v18, 0x41700000, v11, -v12 clamp           ; 0x41700000=15f
  1048: image_load v[9:11], [v45,v15], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1054: image_load v[15:17], [v22,v15], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1060: v_nop
  1064: s_load_dwordx8 s[8:15], s[4:5], 0x400
  106c: s_waitcnt vmcnt(0)
  1070: v_sub_f32_e32 v12, v15, v9
  1074: v_sub_f32_e32 v15, v16, v10
  1078: v_sub_f32_e32 v16, v17, v11
  107c: v_fma_f32 v26, v12, v18, v9
  1084: v_fma_f32 v27, v15, v18, v10
  108c: v_fma_f32 v9, v16, v18, v11
  1094: v_cndmask_b32_e64 v12, 0, v9, s1
  109c: s_lshr_b32 s1, s24, 24
  10a0: v_mov_b32_e32 v15, s1
  10a4: s_lshr_b32 s1, s32, 12
  10a8: s_and_b32 s1, 1, s1
  10ac: s_waitcnt lgkmcnt(0)
  10b0: image_load v[9:11], [v45,v15], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  10bc: image_load v[15:17], [v22,v15], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  10c8: s_cmp_eq_u32 s1, 1
  10cc: s_mov_b32 s1, 1
  10d0: s_cselect_b32 s34, 0, 6
  10d4: s_waitcnt vmcnt(0)
  10d8: v_sub_f32_e32 v16, v16, v10
  10dc: v_sub_f32_e32 v15, v15, v9
  10e0: v_sub_f32_e32 v17, v17, v11
  10e4: v_fma_f32 v22, v16, v18, v10
  10ec: v_mul_legacy_f32_e32 v10, v47, v47
  10f0: v_fma_f32 v23, v15, v18, v9
  10f8: v_fma_f32 v21, v17, v18, v11
  1100: v_fma_f32 v15, v34, 2.0, -1.0
  1108: v_fmac_f32_e32 v10, v35, v35
  110c: v_fmac_f32_e32 v10, v49, v49
  1110: v_rsq_f32_e32 v18, v10
  1114: v_mul_legacy_f32_e32 v10, v18, v35
  1118: v_mul_legacy_f32_e32 v9, v18, v49
  111c: v_mul_legacy_f32_e32 v11, v18, v47
  1120: v_mul_legacy_f32_e32 v35, s70, v10
  1124: v_mul_legacy_f32_e32 v16, s69, v9
  1128: v_fma_f32 v17, v9, s68, -v35
  1130: v_mul_legacy_f32_e32 v35, s68, v11
  1134: v_fma_f32 v16, v11, s70, -v16
  113c: v_mul_legacy_f32_e32 v33, v17, v17
  1140: v_fma_f32 v18, v10, s69, -v35
  1148: v_fmac_f32_e32 v33, v16, v16
  114c: v_fmac_f32_e32 v33, v18, v18
  1150: v_rsq_f32_e32 v35, v33
  1154: v_mul_legacy_f32_e32 v33, v18, v35
  1158: v_mul_legacy_f32_e32 v17, v17, v35
  115c: v_mul_legacy_f32_e32 v16, v16, v35
  1160: v_mul_legacy_f32_e32 v18, v33, v11
  1164: v_mul_legacy_f32_e32 v35, v16, v9
  1168: v_fma_f32 v47, v17, v9, -v18
  1170: v_mul_legacy_f32_e32 v18, v17, v10
  1174: v_fma_f32 v35, v33, v10, -v35
  117c: v_mul_legacy_f32_e32 v17, v17, v15
  1180: v_fma_f32 v45, v16, v11, -v18
  1188: v_fma_f32 v18, -v15, v15, 1.0 clamp
  1190: v_sqrt_f32_e32 v46, v18
  1194: v_mul_legacy_f32_e32 v18, v16, v15
  1198: v_mul_legacy_f32_e32 v16, v33, v15
  119c: v_mad_u32_u24 v15, v31, 12, s2
  11a4: s_and_b32 s2, s32, 0x200
  11ac: s_cmp_eq_u32 s2, 0
  11b0: v_fmac_f32_e32 v17, v35, v46
  11b4: buffer_load_dwordx3 v[33:35], v15, s[76:79], 0 offen
  11bc: v_fmac_f32_e32 v18, v47, v46
  11c0: v_fmac_f32_e32 v16, v45, v46
  11c4: s_waitcnt vmcnt(0)
  11c8: v_and_b32_sdwa v15, s1, v34 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  11d0: v_and_b32_e32 v31, 0xffffff, v34
  11d8: v_cmp_eq_u32_e64 s1, 1, v15
  11e0: s_cbranch_scc0 43                                    ; -> L_1290
  11e4: s_nop 0
  11e8: v_cvt_f32_ubyte2_e32 v13, v33
  11ec: v_cvt_f32_ubyte3_e32 v14, v33
  11f0: s_buffer_load_dwordx16 s[8:23], s[80:83], s74
  11f8: v_fma_f32 v13, 0x3c008081, v13, -1.0                 ; 0x3c008081=0.007843138f
  1204: v_fma_f32 v14, 0x3c008081, v14, -1.0                 ; 0x3c008081=0.007843138f
  1210: v_sub_f32_e64 v15, 1.0, |v13|
  1218: v_cmp_le_f32_e32 vcc_lo, 0, v14
  121c: v_sub_f32_e64 v15, v15, |v14|
  1224: v_max_f32_e64 v24, -v15, -v15 clamp
  122c: v_cndmask_b32_e64 v25, v24, -v24, vcc_lo
  1234: v_cmp_le_f32_e32 vcc_lo, 0, v13
  1238: v_add_f32_e32 v14, v25, v14
  123c: v_cndmask_b32_e64 v24, v24, -v24, vcc_lo
  1244: v_add_f32_e32 v24, v24, v13
  1248: v_mul_legacy_f32_e32 v13, v14, v14
  124c: v_fmac_f32_e32 v13, v24, v24
  1250: v_fmac_f32_e32 v13, v15, v15
  1254: v_rsq_f32_e32 v25, v13
  1258: v_mul_legacy_f32_e32 v15, v25, v15
  125c: v_mul_legacy_f32_e32 v13, v14, v25
  1260: v_mul_legacy_f32_e32 v24, v24, v25
  1264: s_waitcnt lgkmcnt(0)
  1268: v_mul_legacy_f32_e32 v43, s10, v15
  126c: v_mul_legacy_f32_e32 v14, s14, v15
  1270: v_mul_legacy_f32_e32 v15, s18, v15
  1274: v_fmac_f32_e32 v43, s9, v13
  1278: v_fmac_f32_e32 v14, s13, v13
  127c: v_fmac_f32_e32 v15, s17, v13
  1280: v_fmac_f32_e32 v43, s8, v24
  1284: v_fmac_f32_e32 v14, s12, v24
  1288: v_fmac_f32_e32 v15, s16, v24
  128c: s_branch 66                                          ; -> L_1398
L_1290:
  1290: s_buffer_load_dwordx16 s[8:23], s[80:83], s74
  1298: s_waitcnt lgkmcnt(0)
  129c: s_load_dwordx4 s[20:23], s[4:5], 0x240
  12a4: s_movk_i32 s2, 0x94
  12a8: v_mul_legacy_f32_e32 v45, v41, v14
  12ac: s_add_i32 s2, s97, s2
  12b0: v_mul_legacy_f32_e32 v15, v41, v24
  12b4: v_mul_legacy_f32_e32 v13, v41, v13
  12b8: v_fma_f32 v24, v42, v38, -v45
  12c0: v_fma_f32 v38, v42, v39, -v15
  12c8: v_fmac_f32_e32 v45, v24, v43
  12cc: v_fma_f32 v24, v42, v25, -v13
  12d4: v_fmac_f32_e32 v15, v38, v43
  12d8: v_fmac_f32_e32 v13, v24, v43
  12dc: v_fma_f32 v14, v45, v44, -s11
  12e4: s_waitcnt lgkmcnt(0)
  12e8: s_buffer_load_dwordx2 s[2:3], s[20:23], s2
  12f0: v_fma_f32 v15, v15, v44, -s19
  12f8: v_fma_f32 v43, v13, v44, -s15
  1300: s_waitcnt lgkmcnt(0)
  1304: v_cvt_f32_f16_e32 v24, s3
  1308: s_lshr_b32 s3, s3, 16
  130c: s_lshr_b32 s2, s2, 16
  1310: v_mul_legacy_f32_e32 v25, s8, v24
  1314: v_subrev_f32_e32 v39, v25, v14
  1318: v_mul_legacy_f32_e32 v25, s12, v24
  131c: v_mul_legacy_f32_e32 v24, s16, v24
  1320: v_subrev_f32_e32 v13, v25, v43
  1324: v_subrev_f32_e32 v15, v24, v15
  1328: v_cvt_f32_f16_e32 v24, s3
  132c: v_cvt_f32_f16_e32 v25, s2
  1330: v_mul_legacy_f32_e32 v38, s13, v24
  1334: v_mul_legacy_f32_e32 v14, s14, v25
  1338: v_subrev_f32_e32 v13, v38, v13
  133c: v_mul_legacy_f32_e32 v38, s9, v24
  1340: v_mul_legacy_f32_e32 v24, s17, v24
  1344: v_subrev_f32_e32 v14, v14, v13
  1348: v_subrev_f32_e32 v38, v38, v39
  134c: v_subrev_f32_e32 v15, v24, v15
  1350: v_mul_legacy_f32_e32 v13, s10, v25
  1354: v_mul_legacy_f32_e32 v24, s18, v25
  1358: v_mul_legacy_f32_e32 v25, v14, v11
  135c: v_subrev_f32_e32 v43, v13, v38
  1360: v_subrev_f32_e32 v15, v24, v15
  1364: v_mul_legacy_f32_e32 v24, 0.5, v10
  1368: v_fmac_f32_e32 v25, v43, v10
  136c: v_max_f32_e32 v15, 0, v15
  1370: v_fmac_f32_e32 v25, v15, v9
  1374: v_fmac_f32_e64 v43, -v24, v25
  137c: v_mul_legacy_f32_e32 v24, 0.5, v11
  1380: v_fmac_f32_e64 v14, -v24, v25
  1388: v_mul_legacy_f32_e32 v24, 0.5, v9
  138c: v_fmac_f32_e64 v15, -v24, v25
  1394: s_nop 0
L_1398:
  1398: s_load_dwordx4 s[8:11], s[6:7], s95
  13a0: v_mul_legacy_f32_e32 v24, v14, v14
  13a4: v_cvt_f32_ubyte3_e32 v39, s25
  13a8: v_cvt_f32_ubyte0_e32 v25, s25
  13ac: v_cvt_f32_ubyte2_e32 v38, s25
  13b0: v_fmac_f32_e32 v24, v43, v43
  13b4: v_mul_legacy_f32_e32 v39, 0x3b808081, v39            ; 0x3b808081=0.003921569f
  13bc: v_mul_legacy_f32_e32 v56, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  13c4: v_mul_legacy_f32_e32 v55, 0x3b808081, v38            ; 0x3b808081=0.003921569f
  13cc: v_fmac_f32_e32 v24, v15, v15
  13d0: v_readfirstlane_b32 s53, v39
  13d4: v_rsq_f32_e32 v24, v24
  13d8: s_waitcnt lgkmcnt(0)
  13dc: s_buffer_load_dword s12, s[8:11], 0xa8
  13e4: s_buffer_load_dword s35, s[8:11], 64
  13ec: v_mul_legacy_f32_e32 v13, v24, v43
  13f0: v_mul_legacy_f32_e32 v14, v24, v14
  13f4: v_mul_legacy_f32_e32 v15, v24, v15
  13f8: v_mov_b32_e32 v43, 0.5
  13fc: s_waitcnt lgkmcnt(0)
  1400: s_cmp_lg_u32 s12, 3
  1404: s_cbranch_scc1 0xe6                                  ; -> L_17a0
  1408: s_load_dwordx4 s[8:11], s[6:7], s95
  1410: s_mov_b32 s12, 6
  1414: v_and_b32_e32 v38, 0xfff, v34
  141c: v_mul_u32_u24_sdwa v24, s12, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  1424: v_bfe_u32 v39, v34, 12, 12
  142c: s_mov_b32 s12, 1
  1430: v_mov_b32_e32 v53, 0.5
  1434: v_and_b32_sdwa v41, s12, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  143c: v_and_b32_e32 v24, 0x7fffc, v24
  1444: v_cvt_f32_u32_e32 v39, v39
  1448: v_cvt_f32_u32_e32 v38, v38
  144c: v_mov_b32_e32 v54, 0.5
  1450: v_cmp_eq_u32_e32 vcc_lo, 1, v41
  1454: v_add_nc_u32_e32 v24, s35, v24
  1458: v_mul_legacy_f32_e32 v42, 0x39800801, v39            ; 0x39800801=0.0002442003f
  1460: v_mul_legacy_f32_e32 v41, 0x39800801, v38            ; 0x39800801=0.0002442003f
  1468: v_add_f32_e32 v38, v39, v38
  146c: v_mov_b32_e32 v52, 0.5
  1470: v_mov_b32_e32 v51, 0.5
  1474: s_waitcnt lgkmcnt(0)
  1478: buffer_load_dwordx2 v[24:25], v24, s[8:11], 0 offen
  1480: v_nop
  1484: s_buffer_load_dwordx4 s[8:11], s[8:11], 0xb0
  148c: v_fma_f32 v45, 0xb9800801, v38, 1.0                  ; 0xb9800801=-0.0002442003f
  1498: v_cndmask_b32_e64 v38, v42, 0, s1
  14a0: s_waitcnt lgkmcnt(0)
  14a4: s_cmp_eq_u32 s9, 0
  14a8: s_waitcnt vmcnt(0)
  14ac: v_and_b32_e32 v39, 0xffff, v24
  14b4: v_lshrrev_b32_e32 v24, 16, v24
  14b8: v_and_b32_e32 v43, 0xffff, v25
  14c0: v_lshrrev_b32_e32 v44, 16, v25
  14c4: v_cndmask_b32_e64 v25, v41, 1.0, s1
  14cc: v_cndmask_b32_e32 v39, v39, v24, vcc_lo
  14d0: v_cndmask_b32_e32 v41, v24, v43, vcc_lo
  14d4: v_cndmask_b32_e32 v46, v43, v44, vcc_lo
  14d8: v_cndmask_b32_e64 v24, v45, 0, s1
  14e0: v_cndmask_b32_e64 v42, v39, v31, s1
  14e8: v_cndmask_b32_e64 v39, v41, v31, s1
  14f0: v_cndmask_b32_e64 v41, v46, v31, s1
  14f8: s_cbranch_scc1 19                                    ; -> L_1548
  14fc: s_nop 0
  1500: s_load_dwordx4 s[12:15], s[6:7], s95
  1508: s_waitcnt lgkmcnt(0)
  150c: s_buffer_load_dword s9, s[12:15], s9
  1514: s_waitcnt lgkmcnt(0)
  1518: v_cvt_f32_ubyte0_e32 v43, s9
  151c: v_cvt_f32_ubyte1_e32 v44, s9
  1520: v_cvt_f32_ubyte2_e32 v45, s9
  1524: v_cvt_f32_ubyte3_e32 v46, s9
  1528: v_mul_legacy_f32_e32 v51, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  1530: v_mul_legacy_f32_e32 v52, 0x3b808081, v44            ; 0x3b808081=0.003921569f
  1538: v_mul_legacy_f32_e32 v54, 0x3b808081, v45            ; 0x3b808081=0.003921569f
  1540: v_mul_legacy_f32_e32 v53, 0x3b808081, v46            ; 0x3b808081=0.003921569f
L_1548:
  1548: v_mov_b32_e32 v45, 0
  154c: v_mov_b32_e32 v47, 0
  1550: s_cmp_eq_u32 s10, 0
  1554: v_mov_b32_e32 v46, v45
  1558: v_mov_b32_e32 v44, v45
  155c: v_mov_b32_e32 v43, v45
  1560: s_cbranch_scc1 53                                    ; -> L_1638
  1564: s_nop 0
  1568: s_load_dwordx4 s[12:15], s[6:7], s95
  1570: v_lshl_add_u32 v43, v42, 2, s10
  1578: v_lshl_add_u32 v44, v39, 2, s10
  1580: v_lshl_add_u32 v45, v41, 2, s10
  1588: s_waitcnt lgkmcnt(0)
  158c: buffer_load_dword v43, v43, s[12:15], 0 offen
  1594: buffer_load_dword v44, v44, s[12:15], 0 offen
  159c: buffer_load_dword v45, v45, s[12:15], 0 offen
  15a4: s_waitcnt vmcnt(2)
  15a8: v_cvt_f32_ubyte0_e32 v49, v43
  15ac: s_waitcnt vmcnt(1)
  15b0: v_cvt_f32_ubyte0_e32 v48, v44
  15b4: v_cvt_f32_ubyte1_e32 v47, v44
  15b8: v_cvt_f32_ubyte2_e32 v46, v44
  15bc: v_cvt_f32_ubyte3_e32 v44, v44
  15c0: v_mul_legacy_f32_e32 v49, v49, v25
  15c4: v_fmac_f32_e32 v49, v48, v38
  15c8: v_cvt_f32_ubyte1_e32 v48, v43
  15cc: v_mul_legacy_f32_e32 v48, v48, v25
  15d0: v_fmac_f32_e32 v48, v47, v38
  15d4: v_cvt_f32_ubyte2_e32 v47, v43
  15d8: v_cvt_f32_ubyte3_e32 v43, v43
  15dc: v_mul_legacy_f32_e32 v47, v47, v25
  15e0: v_mul_legacy_f32_e32 v50, v43, v25
  15e4: s_waitcnt vmcnt(0)
  15e8: v_cvt_f32_ubyte0_e32 v43, v45
  15ec: v_fmac_f32_e32 v47, v46, v38
  15f0: v_cvt_f32_ubyte1_e32 v46, v45
  15f4: v_fmac_f32_e32 v50, v44, v38
  15f8: v_fmac_f32_e32 v49, v43, v24
  15fc: v_fmac_f32_e32 v48, v46, v24
  1600: v_cvt_f32_ubyte2_e32 v46, v45
  1604: v_cvt_f32_ubyte3_e32 v45, v45
  1608: v_mul_legacy_f32_e32 v43, 0x3b808081, v49            ; 0x3b808081=0.003921569f
  1610: v_mul_legacy_f32_e32 v44, 0x3b808081, v48            ; 0x3b808081=0.003921569f
  1618: v_fmac_f32_e32 v47, v46, v24
  161c: v_fmac_f32_e32 v50, v45, v24
  1620: v_mul_legacy_f32_e32 v46, 0x3b808081, v47            ; 0x3b808081=0.003921569f
  1628: v_mul_legacy_f32_e32 v45, 0x3b808081, v50            ; 0x3b808081=0.003921569f
  1630: v_mov_b32_e32 v47, -1
  1634: s_nop 0
L_1638:
  1638: v_cmp_eq_u32_e32 vcc_lo, -1, v47
  163c: v_mov_b32_e32 v47, v53
  1640: v_mov_b32_e32 v48, v54
  1644: v_mov_b32_e32 v49, v52
  1648: v_mov_b32_e32 v50, v51
  164c: s_andn2_b32 vcc_lo, exec_lo, vcc_lo
  1650: s_cbranch_vccnz 13                                   ; -> L_1688
  1654: s_nop 0
  1658: v_subrev_f32_e32 v47, v53, v45
  165c: v_subrev_f32_e32 v43, v51, v43
  1660: v_subrev_f32_e32 v44, v52, v44
  1664: v_subrev_f32_e32 v46, v54, v46
  1668: v_fma_f32 v47, v47, 0.5, v53
  1670: v_fma_f32 v50, v43, 0.5, v51
  1678: v_fma_f32 v49, v44, 0.5, v52
  1680: v_fma_f32 v48, v46, 0.5, v54
L_1688:
  1688: v_cmp_lt_f32_e32 vcc_lo, 0x3eaaaaab, v40             ; 0x3eaaaaab=0.3333333f
  1690: v_mov_b32_e32 v46, 0x3f2aaaab                        ; 0x3f2aaaab=0.6666667f
  1698: s_cmp_eq_u32 s8, 0
  169c: v_cndmask_b32_e32 v43, v50, v49, vcc_lo
  16a0: v_cndmask_b32_e32 v46, 0x3eaaaaab, v46, vcc_lo       ; 0x3eaaaaab=0.3333333f
  16a8: v_cndmask_b32_e32 v44, v49, v48, vcc_lo
  16ac: v_cndmask_b32_e64 v45, 0, 0x3eaaaaab, vcc_lo         ; 0x3eaaaaab=0.3333333f
  16b8: v_cmp_gt_f32_e32 vcc_lo, v40, v46
  16bc: v_cndmask_b32_e64 v45, v45, 0x3f2aaaab, vcc_lo       ; 0x3f2aaaab=0.6666667f
  16c8: v_cndmask_b32_e64 v46, v46, 1.0, vcc_lo
  16d0: v_cndmask_b32_e32 v43, v43, v48, vcc_lo
  16d4: v_cndmask_b32_e32 v44, v44, v47, vcc_lo
  16d8: v_sub_f32_e32 v40, v40, v45
  16dc: v_sub_f32_e32 v46, v46, v45
  16e0: v_sub_f32_e32 v47, v44, v43
  16e4: v_mov_b32_e32 v44, v56
  16e8: v_rcp_f32_e32 v46, v46
  16ec: v_mul_legacy_f32_e64 v40, v40, v46 clamp
  16f4: v_madak_f32 v45, -2.0, v40, 0x40400000               ; 0x40400000=3f
  16fc: v_mul_legacy_f32_e32 v40, v40, v40
  1700: v_mul_legacy_f32_e32 v40, v40, v47
  1704: v_fmac_f32_e32 v43, v40, v45
  1708: v_mov_b32_e32 v40, v55
  170c: s_cbranch_scc1 38                                    ; -> L_17a8
  1710: s_load_dwordx4 s[12:15], s[6:7], s95
  1718: v_lshl_add_u32 v40, v42, 2, s8
  1720: v_lshl_add_u32 v39, v39, 2, s8
  1728: v_lshl_add_u32 v41, v41, 2, s8
  1730: s_waitcnt lgkmcnt(0)
  1734: buffer_load_dword v40, v40, s[12:15], 0 offen
  173c: buffer_load_dword v39, v39, s[12:15], 0 offen
  1744: buffer_load_dword v41, v41, s[12:15], 0 offen
  174c: s_waitcnt vmcnt(2)
  1750: v_cvt_f32_ubyte0_e32 v44, v40
  1754: v_cvt_f32_ubyte2_e32 v40, v40
  1758: s_waitcnt vmcnt(1)
  175c: v_cvt_f32_ubyte0_e32 v45, v39
  1760: v_cvt_f32_ubyte2_e32 v39, v39
  1764: v_mul_legacy_f32_e32 v47, v44, v25
  1768: v_mul_legacy_f32_e32 v25, v40, v25
  176c: v_fmac_f32_e32 v47, v45, v38
  1770: v_fmac_f32_e32 v25, v39, v38
  1774: s_waitcnt vmcnt(0)
  1778: v_cvt_f32_ubyte0_e32 v38, v41
  177c: v_fmac_f32_e32 v47, v38, v24
  1780: v_cvt_f32_ubyte2_e32 v38, v41
  1784: v_mul_legacy_f32_e32 v44, 0x3b808081, v47            ; 0x3b808081=0.003921569f
  178c: v_fmac_f32_e32 v25, v38, v24
  1790: v_mul_legacy_f32_e32 v40, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  1798: s_branch 3                                           ; -> L_17a8
  179c: s_nop 0
L_17a0:
  17a0: v_mov_b32_e32 v40, v55
  17a4: v_mov_b32_e32 v44, v56
L_17a8:
  17a8: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  17b0: s_add_i32 s2, s92, 0x130
  17b8: v_add_f32_e32 v24, -1.0, v43
  17bc: v_fma_f32 v39, v43, -0.5, 1.0
  17c4: v_fma_f32 v25, v24, 0.5, 1.0
  17cc: v_mul_legacy_f32_e64 v24, v43, v27 clamp
  17d4: v_mul_legacy_f32_e32 v39, v39, v40
  17d8: v_cvt_f32_f16_sdwa v27, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  17e0: v_mul_legacy_f32_e32 v38, v25, v44
  17e4: v_cvt_f32_f16_e32 v25, v35
  17e8: s_waitcnt lgkmcnt(0)
  17ec: s_buffer_load_dword s2, s[8:11], s2
  17f4: s_waitcnt lgkmcnt(0)
  17f8: s_cmp_eq_u32 s2, 0
  17fc: s_cbranch_scc1 0x76                                  ; -> L_19d8
  1800: s_lshl_b32 s2, s2, 5
  1804: s_mov_b32 s16, 0
  1808: s_load_dwordx8 s[8:15], s[6:7], s2
  1810: s_mov_b32 s17, 0xc00000
  1818: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1820: s_mov_b32 s19, 0
  1824: s_movk_i32 s2, 0x134
  1828: s_add_i32 s2, s92, s2
  182c: s_waitcnt lgkmcnt(0)
  1830: image_sample_lz v[40:43], [v25,v27], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D
  183c: v_nop
  1840: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  1848: s_waitcnt lgkmcnt(0)
  184c: s_buffer_load_dword s12, s[8:11], s2
  1854: s_waitcnt lgkmcnt(0)
  1858: s_cmp_eq_u32 s12, 0
  185c: s_waitcnt vmcnt(0)
  1860: v_mov_b32_e32 v46, v42
  1864: v_mov_b32_e32 v45, v41
  1868: v_mov_b32_e32 v44, v40
  186c: s_cbranch_scc1 76                                    ; -> L_19a0
  1870: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  1878: s_movk_i32 s2, 0x90
  187c: s_mov_b32 s19, 0
  1880: s_add_i32 s2, s92, s2
  1884: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  188c: s_mov_b32 s17, 0xc00000
  1894: s_movk_i32 s16, 0x92
  1898: s_waitcnt lgkmcnt(0)
  189c: s_buffer_load_dwordx2 s[2:3], s[8:11], s2
  18a4: s_waitcnt lgkmcnt(0)
  18a8: s_lshr_b32 s2, s2, 16
  18ac: v_cvt_f32_ubyte0_e32 v35, s3
  18b0: v_cvt_f32_f16_e32 v50, s2
  18b4: s_lshl_b32 s2, s12, 5
  18b8: s_load_dwordx8 s[8:15], s[6:7], s2
  18c0: v_add_f32_e32 v35, 0.5, v35
  18c4: v_mul_legacy_f32_e32 v35, v50, v35
  18c8: s_waitcnt lgkmcnt(0)
  18cc: image_sample_lz v[44:46], [v41,v35], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  18d8: v_nop
  18dc: s_movk_i32 s9, 0xff
  18e0: s_bfe_u32 s8, s3, 0x80008
  18e8: s_cmp_eq_u32 s8, s9
  18ec: s_cbranch_scc1 16                                    ; -> L_1930
  18f0: v_cvt_f32_ubyte0_e32 v35, s8
  18f4: s_load_dwordx8 s[8:15], s[6:7], s2
  18fc: v_add_f32_e32 v35, 0.5, v35
  1900: v_mul_legacy_f32_e32 v35, v50, v35
  1904: s_waitcnt lgkmcnt(0)
  1908: image_sample_lz v[47:49], [v41,v35], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1914: s_waitcnt vmcnt(0)
  1918: v_sub_f32_e32 v35, v47, v44
  191c: v_sub_f32_e32 v47, v48, v45
  1920: v_sub_f32_e32 v48, v49, v46
  1924: v_fmac_f32_e32 v44, v35, v40
  1928: v_fmac_f32_e32 v45, v47, v40
  192c: v_fmac_f32_e32 v46, v48, v40
L_1930:
  1930: s_bfe_u32 s3, s3, 0x80010
  1938: s_movk_i32 s8, 0xff
  193c: s_cmp_eq_u32 s3, s8
  1940: s_cbranch_scc1 23                                    ; -> L_19a0
  1944: s_nop 0
  1948: s_load_dwordx8 s[8:15], s[6:7], s2
  1950: v_cvt_f32_ubyte0_e32 v35, s3
  1954: s_movk_i32 s16, 0x92
  1958: s_mov_b32 s17, 0xc00000
  1960: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1968: s_mov_b32 s19, 0
  196c: v_add_f32_e32 v35, 0.5, v35
  1970: v_mul_legacy_f32_e32 v35, v50, v35
  1974: s_waitcnt lgkmcnt(0)
  1978: image_sample_lz v[47:49], [v41,v35], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1984: s_waitcnt vmcnt(0)
  1988: v_sub_f32_e32 v35, v47, v44
  198c: v_sub_f32_e32 v40, v48, v45
  1990: v_sub_f32_e32 v41, v49, v46
  1994: v_fmac_f32_e32 v44, v35, v42
  1998: v_fmac_f32_e32 v45, v40, v42
  199c: v_fmac_f32_e32 v46, v41, v42
L_19a0:
  19a0: v_cvt_f32_ubyte0_e32 v35, s26
  19a4: v_mul_legacy_f32_e32 v40, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  19ac: s_waitcnt vmcnt(0)
  19b0: v_fma_f32 v41, v44, v23, -v23
  19b8: v_fma_f32 v42, v46, v21, -v21
  19c0: v_mul_legacy_f32_e32 v35, v35, v40
  19c4: v_fma_f32 v40, v45, v22, -v22
  19cc: v_fmac_f32_e32 v23, v35, v41
  19d0: v_fmac_f32_e32 v22, v35, v40
  19d4: v_fmac_f32_e32 v21, v35, v42
L_19d8:
  19d8: s_mul_i32 s36, s98, 0x1a0
  19e0: s_cmp_gt_i32 s98, -1
  19e4: s_cbranch_scc0 48                                    ; -> L_1aa8
  19e8: s_load_dwordx4 s[8:11], s[4:5], null
  19f0: s_load_dwordx4 s[12:15], s[4:5], 0x1a0
  19f8: s_movk_i32 s2, 0x6c
  19fc: s_add_i32 s3, s36, 76
  1a04: s_add_i32 s2, s36, s2
  1a08: s_waitcnt lgkmcnt(0)
  1a0c: s_buffer_load_dword s2, s[8:11], s2
  1a14: s_buffer_load_dwordx2 s[16:17], s[12:15], 0x5a4
  1a1c: s_buffer_load_dword s3, s[8:11], s3
  1a24: s_buffer_load_dwordx4 s[12:15], s[8:11], s36
  1a2c: s_waitcnt lgkmcnt(0)
  1a30: v_mul_legacy_f32_e64 v35, s16, s2
  1a38: v_rcp_f32_e32 v40, s3
  1a3c: v_cmp_ge_f32_e64 vcc_lo, s15, 0
  1a44: s_add_i32 s2, s36, 0x190
  1a4c: v_sub_f32_e64 v43, s15, s14
  1a54: s_buffer_load_dwordx2 s[2:3], s[8:11], s2
  1a5c: v_mov_b32_e32 v44, s14
  1a60: v_cndmask_b32_e32 v41, 0, v29, vcc_lo
  1a64: v_add_f32_e32 v35, s17, v35
  1a68: v_subrev_f32_e32 v42, s12, v41
  1a6c: v_subrev_f32_e32 v41, s13, v41
  1a70: v_mul_legacy_f32_e64 v42, v42, v40 clamp
  1a78: v_fmac_f32_e32 v44, v43, v42
  1a7c: v_mad_legacy_f32 v43, -v41, v40, 1.0 clamp
  1a84: v_max_f32_e64 v42, v35, v35 clamp
  1a8c: v_mul_legacy_f32_e32 v40, v44, v43
  1a90: v_mul_legacy_f32_e32 v35, v42, v39
  1a94: s_waitcnt lgkmcnt(0)
  1a98: v_max_f32_e32 v40, s2, v40
  1a9c: v_max3_f32 v35, s3, |v40|, v35
  1aa4: s_branch 2                                           ; -> L_1ab0
L_1aa8:
  1aa8: v_mov_b32_e32 v35, 0
  1aac: s_nop 0
L_1ab0:
  1ab0: s_load_dwordx4 s[8:11], s[4:5], null
  1ab8: s_add_i32 s2, s36, 0x16c
  1ac0: s_waitcnt lgkmcnt(0)
  1ac4: s_buffer_load_dword s2, s[8:11], s2
  1acc: s_waitcnt lgkmcnt(0)
  1ad0: s_and_b32 s2, s2, 32
  1ad4: s_cmp_eq_u32 s2, 0
  1ad8: s_cbranch_scc1 0xf1                                  ; -> L_1ea0
  1adc: s_nop 0
  1ae0: s_load_dwordx4 s[8:11], s[4:5], null
  1ae8: s_add_i32 s2, s36, 0xf4
  1af0: s_add_i32 s3, s36, 0xd4
  1af8: v_add_f32_e32 v39, 0xbd000000, v38                   ; 0xbd000000=-0.03125f
  1b00: v_add_f32_e32 v38, 0xbe800000, v38                   ; 0xbe800000=-0.25f
  1b08: v_mul_legacy_f32_e64 v39, 0x40924925, v39 clamp      ; 0x40924925=4.571429f
  1b14: v_mul_legacy_f32_e64 v38, 0x3fba2e8c, v38 clamp      ; 0x3fba2e8c=1.454545f
  1b20: s_waitcnt lgkmcnt(0)
  1b24: s_buffer_load_dwordx4 s[16:19], s[8:11], s2
  1b2c: s_add_i32 s2, s36, 0x160
  1b34: s_buffer_load_dwordx4 s[20:23], s[8:11], s3
  1b3c: s_buffer_load_dword s2, s[8:11], s2
  1b44: s_waitcnt lgkmcnt(0)
  1b48: v_mul_legacy_f32_e64 v46, s19, v39 clamp
  1b50: v_mul_legacy_f32_e64 v40, s19, v38 clamp
  1b58: v_fmac_f32_e64 v46, -s2, v35 clamp
  1b60: v_fmac_f32_e64 v40, -s2, v35 clamp
  1b68: s_mov_b32 s2, exec_lo
  1b6c: v_mul_legacy_f32_e32 v41, s21, v46
  1b70: v_mul_legacy_f32_e64 v38, 0x42c80000, v46 clamp      ; 0x42c80000=100f
  1b7c: v_fmac_f32_e32 v41, s20, v40
  1b80: v_fmac_f32_e32 v41, s22, v38
  1b84: v_mov_b32_e32 v38, 0
  1b88: v_cmpx_lg_f32_e32 0, v41
  1b8c: s_cbranch_execz 74                                   ; -> L_1cb8
  1b90: s_load_dwordx4 s[24:27], s[4:5], null
  1b98: s_load_dwordx8 s[8:15], s[4:5], 0x380
  1ba0: s_mov_b32 s31, 0
  1ba4: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1bac: s_mov_b32 s29, 0xc00000
  1bb4: s_mov_b32 s28, 0
  1bb8: s_add_i32 s3, s36, 0xc0
  1bc0: s_waitcnt lgkmcnt(0)
  1bc4: s_buffer_load_dword s3, s[24:27], s3
  1bcc: image_sample_lz v[41:44], [v25,v27], s[8:15], s[28:31] dmask:0xf dim:SQ_RSRC_IMG_2D
  1bd8: s_waitcnt lgkmcnt(0)
  1bdc: v_cvt_u32_f32_e32 v38, s3
  1be0: s_mov_b32 null, 0
  1be4: v_readfirstlane_b32 s3, v38
  1be8: s_cmp_eq_u32 s3, 1
  1bec: s_cselect_b32 s8, exec_lo, 0
  1bf0: s_cmp_eq_u32 s3, 2
  1bf4: s_waitcnt vmcnt(0)
  1bf8: v_cndmask_b32_e64 v38, v41, v42, s8
  1c00: s_cselect_b32 s8, exec_lo, 0
  1c04: s_cmp_eq_u32 s3, 3
  1c08: s_cselect_b32 s3, exec_lo, 0
  1c0c: v_cndmask_b32_e64 v38, v38, v43, s8
  1c14: v_cndmask_b32_e64 v38, v38, v44, s3
  1c1c: s_movk_i32 s3, 0x134
  1c20: s_add_i32 s3, s36, s3
  1c24: v_add_f32_e32 v38, 0xbe000000, v38                   ; 0xbe000000=-0.125f
  1c2c: s_buffer_load_dwordx4 s[8:11], s[24:27], s3
  1c34: v_mul_legacy_f32_e64 v38, 0x3f91eb85, v38 clamp      ; 0x3f91eb85=1.14f
  1c40: v_fma_f32 v41, -v38, s20, 1.0
  1c48: v_fma_f32 v42, -v38, s21, 1.0
  1c50: v_mul_legacy_f32_e32 v43, s22, v38
  1c54: v_fma_f32 v44, -v38, s22, 1.0
  1c5c: v_fma_f32 v41, v41, v41, -v41
  1c64: v_fma_f32 v42, v42, v42, -v42
  1c6c: s_waitcnt lgkmcnt(0)
  1c70: v_mul_legacy_f32_e32 v41, s8, v41
  1c74: v_mul_legacy_f32_e32 v47, s9, v42
  1c78: v_rcp_f32_e32 v45, s10
  1c7c: v_fma_f32 v41, v38, s20, -v41
  1c84: v_fma_f32 v38, v38, s21, -v47
  1c8c: v_fmac_f32_e32 v43, v41, v40
  1c90: v_fma_f32 v40, v44, v44, -v44
  1c98: v_fmac_f32_e32 v43, v38, v46
  1c9c: v_fmac_f32_e64 v43, -s8, v40 clamp
  1ca4: v_mul_legacy_f32_e64 v38, v45, v43 clamp
  1cac: v_cmp_lt_f32_e32 vcc_lo, s11, v38
  1cb0: v_cndmask_b32_e32 v38, 0, v38, vcc_lo
  1cb4: s_nop 0
L_1cb8:
  1cb8: s_mov_b32 exec_lo, s2
  1cbc: v_mov_b32_e32 v39, v21
  1cc0: v_mov_b32_e32 v40, v22
  1cc4: v_mov_b32_e32 v41, v23
  1cc8: v_mov_b32_e32 v47, v26
  1ccc: s_mov_b32 s2, exec_lo
  1cd0: v_cmpx_lg_f32_e32 0, v38
  1cd4: s_cbranch_execz 80                                   ; -> L_1e18
  1cd8: s_load_dwordx8 s[8:15], s[4:5], 0x3c0
  1ce0: s_mov_b32 s20, 0
  1ce4: s_mov_b32 s21, 0xc00000
  1cec: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1cf4: s_mov_b32 s23, 0
  1cf8: s_addk_i32 s36, 0xb4
  1cfc: s_waitcnt lgkmcnt(0)
  1d00: image_sample_lz v25, [v25,v27], s[8:15], s[20:23] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1d0c: v_nop
  1d10: s_load_dwordx4 s[8:11], s[4:5], null
  1d18: s_waitcnt lgkmcnt(0)
  1d1c: s_buffer_load_dwordx4 s[8:11], s[8:11], s36
  1d24: s_waitcnt lgkmcnt(0)
  1d28: v_mul_legacy_f32_e64 v42, 0x3e59999a, s8             ; 0x3e59999a=0.2125f
  1d34: v_mul_legacy_f32_e64 v39, 0x3f372474, s9             ; 0x3f372474=0.7154f
  1d40: v_mul_legacy_f32_e64 v40, 0x3d93a92a, s10            ; 0x3d93a92a=0.0721f
  1d4c: v_add_f32_e32 v27, v39, v42
  1d50: v_mul_legacy_f32_e32 v42, 0.5, v38
  1d54: v_add_f32_e32 v27, v40, v27
  1d58: v_mul_legacy_f32_e32 v40, 0x3f372474, v22            ; 0x3f372474=0.7154f
  1d60: v_mul_legacy_f32_e32 v39, v27, v38
  1d64: v_fmac_f32_e32 v40, 0x3e59999a, v23                  ; 0x3e59999a=0.2125f
  1d6c: v_fmac_f32_e32 v40, 0x3d93a92a, v21                  ; 0x3d93a92a=0.0721f
  1d74: v_fma_f32 v27, v38, -v27, v40
  1d7c: v_max_f32_e64 v41, v40, v40 clamp
  1d84: v_max_f32_e32 v40, 0x358637bd, v40                   ; 0x358637bd=1e-06f
  1d8c: v_mul_legacy_f32_e64 v27, 0x41200000, v27 clamp      ; 0x41200000=10f
  1d98: v_fma_f32 v41, v41, 2.0, 1.0
  1da0: v_rcp_f32_e32 v40, v40
  1da4: v_mul_legacy_f32_e32 v27, v42, v27
  1da8: v_mul_legacy_f32_e64 v42, v27, v41 clamp
  1db0: v_mul_legacy_f32_e64 v39, v39, v40 clamp
  1db8: v_add_f32_e32 v39, -1.0, v39
  1dbc: v_fma_f32 v44, v39, v42, 1.0
  1dc4: v_sub_f32_e64 v42, s17, s16
  1dcc: v_mul_legacy_f32_e32 v41, v44, v23
  1dd0: v_fma_f32 v27, -v44, v23, s8
  1dd8: v_mul_legacy_f32_e32 v40, v44, v22
  1ddc: v_fma_f32 v43, -v44, v22, s9
  1de4: v_mul_legacy_f32_e32 v39, v44, v21
  1de8: v_fma_f32 v45, -v44, v21, s10
  1df0: v_sub_f32_e32 v44, s16, v26
  1df4: v_fmac_f32_e32 v41, v27, v38
  1df8: v_mul_legacy_f32_e64 v27, s18, v38 clamp
  1e00: v_fmac_f32_e32 v40, v43, v38
  1e04: v_fmac_f32_e32 v39, v45, v38
  1e08: s_waitcnt vmcnt(0)
  1e0c: v_fmac_f32_e32 v44, v42, v25
  1e10: v_fma_f32 v47, v27, v44, v26
L_1e18:
  1e18: s_mov_b32 exec_lo, s2
  1e1c: s_add_i32 s2, s33, 3
  1e20: v_cmp_lt_f32_e32 vcc_lo, 0x38d1b717, v38             ; 0x38d1b717=0.0001f
  1e28: s_and_b32 s2, s2, 63
  1e2c: v_max_f32_e64 v35, v35, v35 clamp
  1e34: v_cvt_f32_ubyte0_e32 v25, s2
  1e38: v_cndmask_b32_e32 v23, v23, v41, vcc_lo
  1e3c: v_cndmask_b32_e32 v22, v22, v40, vcc_lo
  1e40: v_cndmask_b32_e32 v21, v21, v39, vcc_lo
  1e44: v_mul_legacy_f32_e32 v43, 0x40b2d2d8, v25            ; 0x40b2d2d8=5.588238f
  1e4c: v_cndmask_b32_e32 v26, v26, v47, vcc_lo
  1e50: v_add_f32_e32 v27, v43, v37
  1e54: v_add_f32_e32 v25, v43, v36
  1e58: v_mul_legacy_f32_e32 v27, 0x3bbf4590, v27            ; 0x3bbf4590=0.00583715f
  1e60: v_fmac_f32_e32 v27, 0x3d897143, v25                  ; 0x3d897143=0.06711056f
  1e68: v_fract_f32_e32 v25, v27
  1e6c: v_mul_legacy_f32_e32 v25, 0x4253ee82, v25            ; 0x4253ee82=52.98292f
  1e74: v_fract_f32_e32 v25, v25
  1e78: v_max_f32_e32 v25, 0x38d1b717, v25                   ; 0x38d1b717=0.0001f
  1e80: v_cmp_gt_f32_e64 s14, v38, v25
  1e88: v_cndmask_b32_e64 v12, v12, 0, s14
  1e90: v_cndmask_b32_e64 v25, s34, 0, s14
  1e98: s_branch 3                                           ; -> L_1ea8
  1e9c: s_nop 0
L_1ea0:
  1ea0: v_mov_b32_e32 v25, s34
  1ea4: s_nop 0
L_1ea8:
  1ea8: s_load_dwordx4 s[12:15], s[4:5], 0x160
  1eb0: s_load_dwordx4 s[8:11], s[4:5], 0x240
  1eb8: v_sub_f32_e32 v26, 1.0, v26
  1ebc: s_mov_b32 s3, 0x3e99999a                             ; 0x3e99999a=0.3f
  1ec4: v_max_f32_e64 v35, v35, v35 clamp
  1ecc: v_max_f32_e64 v38, v26, v26 clamp
  1ed4: v_sub_f32_e64 v26, 1.0, v26 clamp
  1edc: v_mul_legacy_f32_e32 v42, 0x3f7d70a4, v35            ; 0x3f7d70a4=0.99f
  1ee4: v_fma_f32 v39, v38, s3, 0x3f333333                   ; 0x3f333333=0.7f
  1ef0: v_sub_f32_e32 v41, v39, v38
  1ef4: s_waitcnt lgkmcnt(0)
  1ef8: s_buffer_load_dword s2, s[12:15], 0x1f8
  1f00: v_fmac_f32_e64 v26, -v41, v35 clamp
  1f08: s_waitcnt lgkmcnt(0)
  1f0c: s_lshr_b32 s2, s2, 16
  1f10: v_cvt_f32_f16_e32 v27, s2
  1f14: s_add_i32 s2, s97, 4
  1f18: s_buffer_load_dword s2, s[8:11], s2
  1f20: v_sub_f32_e32 v27, 0x3f010101, v27                   ; 0x3f010101=0.5039216f
  1f28: v_mul_legacy_f32_e32 v27, v27, v42
  1f2c: s_waitcnt lgkmcnt(0)
  1f30: s_cmp_eq_u32 s2, 0
  1f34: s_cbranch_scc1 0x8e                                  ; -> L_2170
  1f38: s_movk_i32 s3, 0xa0
  1f3c: s_add_i32 s33, s33, 61
  1f40: s_add_i32 s97, s97, s3
  1f44: s_load_dwordx4 s[12:15], s[4:5], 0x240
  1f4c: s_and_b32 s3, s33, 63
  1f50: s_load_dwordx4 s[8:11], s[4:5], 0x440
  1f58: v_cvt_f32_ubyte0_e32 v35, s3
  1f5c: v_mul_legacy_f32_e32 v35, 0x40b2d2d8, v35            ; 0x40b2d2d8=5.588238f
  1f64: v_add_f32_e32 v37, v35, v37
  1f68: v_add_f32_e32 v35, v35, v36
  1f6c: v_mul_legacy_f32_e32 v37, 0x3bbf4590, v37            ; 0x3bbf4590=0.00583715f
  1f74: s_waitcnt lgkmcnt(0)
  1f78: s_buffer_load_dwordx4 s[12:15], s[12:15], s97
  1f80: v_fmac_f32_e32 v37, 0x3d897143, v35                  ; 0x3d897143=0.06711056f
  1f88: v_fract_f32_e32 v35, v37
  1f8c: v_mul_legacy_f32_e32 v35, 0x4253ee82, v35            ; 0x4253ee82=52.98292f
  1f94: v_fract_f32_e32 v35, v35
  1f98: s_waitcnt lgkmcnt(0)
  1f9c: s_lshr_b32 s3, s12, 16
  1fa0: v_cvt_f32_f16_e32 v37, s12
  1fa4: v_cvt_f32_f16_e32 v36, s13
  1fa8: v_max_f32_e32 v40, 0x3b808081, v35                   ; 0x3b808081=0.003921569f
  1fb0: v_cvt_f32_f16_e32 v35, s3
  1fb4: s_lshr_b32 s3, s13, 16
  1fb8: v_subrev_f32_e32 v32, v37, v32
  1fbc: v_subrev_f32_e32 v30, v36, v30
  1fc0: v_subrev_f32_e32 v35, v37, v35
  1fc4: v_cvt_f32_f16_e32 v37, s3
  1fc8: s_lshr_b32 s3, s14, 16
  1fcc: v_rcp_f32_e32 v35, v35
  1fd0: v_subrev_f32_e32 v37, v36, v37
  1fd4: v_cvt_f32_f16_e32 v36, s14
  1fd8: v_subrev_f32_e32 v29, v36, v29
  1fdc: v_mul_legacy_f32_e64 v32, v32, v35 clamp
  1fe4: v_mul_legacy_f32_e32 v35, 0x40e00000, v32            ; 0x40e00000=7f
  1fec: v_cvt_u32_f32_e32 v35, v35
  1ff0: v_min_u32_e32 v35, 6, v35
  1ff4: v_lshlrev_b32_e32 v38, 2, v35
  1ff8: v_cvt_f32_ubyte0_e32 v35, v35
  1ffc: v_fma_f32 v32, 0x40e00000, v32, -v35 clamp           ; 0x40e00000=7f
  2008: v_rcp_f32_e32 v35, v37
  200c: v_mul_legacy_f32_e64 v30, v30, v35 clamp
  2014: v_cvt_f32_f16_e32 v35, s3
  2018: v_subrev_f32_e32 v35, v36, v35
  201c: v_rcp_f32_e32 v35, v35
  2020: v_mul_legacy_f32_e64 v37, v29, v35 clamp
  2028: v_mul_legacy_f32_e32 v29, 0x40e00000, v30            ; 0x40e00000=7f
  2030: v_cvt_u32_f32_e32 v29, v29
  2034: v_min_u32_e32 v29, 6, v29
  2038: v_lshl_or_b32 v35, v29, 5, v38
  2040: v_cvt_f32_ubyte0_e32 v29, v29
  2044: v_fma_f32 v44, 0x40e00000, v30, -v29 clamp           ; 0x40e00000=7f
  2050: v_mul_legacy_f32_e32 v29, 0x40e00000, v37            ; 0x40e00000=7f
  2058: v_cvt_u32_f32_e32 v29, v29
  205c: v_min_u32_e32 v29, 6, v29
  2060: v_lshl_or_b32 v30, v29, 8, v35
  2068: v_cvt_f32_ubyte0_e32 v38, v29
  206c: v_add_nc_u32_e32 v39, s2, v30
  2070: v_fma_f32 v45, 0x40e00000, v37, -v38 clamp           ; 0x40e00000=7f
  207c: v_add_nc_u32_e32 v37, -1, v39
  2080: buffer_load_dwordx2 v[29:30], v39, s[8:11], 0 offen offset:31
  2088: buffer_load_dwordx2 v[35:36], v39, s[8:11], 0 offen offset:255
  2090: buffer_load_dwordx2 v[37:38], v37, s[8:11], 0 offen
  2098: s_waitcnt vmcnt(2)
  209c: v_cvt_f32_ubyte1_e32 v30, v30
  20a0: v_cvt_f32_ubyte1_e32 v29, v29
  20a4: s_waitcnt vmcnt(1)
  20a8: v_cvt_f32_ubyte1_e32 v36, v36
  20ac: v_cvt_f32_ubyte1_e32 v35, v35
  20b0: s_waitcnt vmcnt(0)
  20b4: v_cvt_f32_ubyte1_e32 v43, v38
  20b8: buffer_load_dwordx2 v[38:39], v39, s[8:11], 0 offen offset:287
  20c0: v_cvt_f32_ubyte1_e32 v46, v37
  20c4: v_sub_f32_e32 v30, v30, v29
  20c8: v_sub_f32_e32 v37, v36, v35
  20cc: v_sub_f32_e32 v43, v43, v46
  20d0: v_fmac_f32_e32 v29, v30, v32
  20d4: v_fmac_f32_e32 v35, v37, v32
  20d8: v_fmac_f32_e32 v46, v43, v32
  20dc: v_sub_f32_e32 v29, v29, v46
  20e0: v_mul_legacy_f32_e32 v30, 0x3b808081, v46            ; 0x3b808081=0.003921569f
  20e8: v_mul_legacy_f32_e32 v29, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  20f0: v_fmac_f32_e32 v30, v29, v44
  20f4: s_waitcnt vmcnt(0)
  20f8: v_cvt_f32_ubyte1_e32 v29, v39
  20fc: v_cvt_f32_ubyte1_e32 v38, v38
  2100: v_sub_f32_e32 v29, v29, v38
  2104: v_fmac_f32_e32 v38, v29, v32
  2108: v_sub_f32_e32 v32, 0x3d23d70a, v23                   ; 0x3d23d70a=0.04f
  2110: v_sub_f32_e32 v29, v38, v35
  2114: v_fma_f32 v35, 0x3b808081, v35, -v30                 ; 0x3b808081=0.003921569f
  2120: v_mul_legacy_f32_e32 v29, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  2128: v_fmac_f32_e32 v35, v29, v44
  212c: v_sub_f32_e32 v29, 0x3d23d70a, v22                   ; 0x3d23d70a=0.04f
  2134: v_fmac_f32_e32 v30, v35, v45
  2138: v_sub_f32_e32 v35, 0x3d23d70a, v21                   ; 0x3d23d70a=0.04f
  2140: v_cmp_gt_f32_e32 vcc_lo, v30, v40
  2144: v_fmac_f32_e64 v12, -v30, v12
  214c: v_fmac_f32_e32 v22, v30, v29
  2150: v_sub_f32_e32 v29, 1.0, v26
  2154: v_fmac_f32_e32 v23, v30, v32
  2158: v_fmac_f32_e32 v21, v30, v35
  215c: v_cndmask_b32_e64 v25, v25, 0, vcc_lo
  2164: v_cndmask_b32_e64 v12, v12, 0, vcc_lo
  216c: v_fmac_f32_e32 v26, v30, v29
L_2170:
  2170: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  2178: s_add_i32 s2, s92, 0x138
  2180: s_waitcnt lgkmcnt(0)
  2184: s_buffer_load_dword s16, s[8:11], s2
  218c: s_bfe_u32 s2, s32, 0x1000b
  2194: s_waitcnt lgkmcnt(0)
  2198: s_cmp_eq_u32 s16, 0
  219c: s_cbranch_scc1 0x2ea                                 ; -> L_2d48
  21a0: s_load_dwordx4 s[8:11], s[6:7], s95
  21a8: s_mov_b32 s3, 6
  21ac: s_load_dwordx4 s[12:15], s[4:5], 0x2a0
  21b4: v_mul_u32_u24_sdwa v29, s3, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  21bc: s_movk_i32 s3, 0x94
  21c0: v_bfe_u32 v30, v34, 12, 12
  21c8: s_add_i32 s3, s92, s3
  21cc: s_mov_b32 s18, 1
  21d0: v_and_b32_e32 v29, 0x7fffc, v29
  21d8: v_and_b32_sdwa v32, s18, v33 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  21e0: v_cvt_f32_u32_e32 v30, v30
  21e4: s_movk_i32 s17, 0xff
  21e8: v_add_nc_u32_e32 v29, s35, v29
  21ec: v_cmp_eq_u32_e32 vcc_lo, 1, v32
  21f0: s_waitcnt lgkmcnt(0)
  21f4: buffer_load_dwordx2 v[35:36], v29, s[8:11], 0 offen
  21fc: v_and_b32_e32 v29, 0xfff, v34
  2204: s_buffer_load_dword s3, s[12:15], s3
  220c: s_buffer_load_dword s12, s[12:15], s96
  2214: v_mul_legacy_f32_e32 v34, 0x39800801, v30            ; 0x39800801=0.0002442003f
  221c: v_cvt_f32_u32_e32 v29, v29
  2220: v_add_f32_e32 v33, v30, v29
  2224: v_mul_legacy_f32_e32 v29, 0x39800801, v29            ; 0x39800801=0.0002442003f
  222c: v_fma_f32 v32, 0xb9800801, v33, 1.0                  ; 0xb9800801=-0.0002442003f
  2238: v_cndmask_b32_e64 v30, v29, 1.0, s1
  2240: v_cndmask_b32_e64 v29, v34, 0, s1
  2248: v_cndmask_b32_e64 v32, v32, 0, s1
  2250: s_waitcnt lgkmcnt(0)
  2254: v_cvt_f32_ubyte3_e32 v33, s3
  2258: s_buffer_load_dword s3, s[8:11], 68
  2260: s_and_b32 s13, s12, s17
  2264: s_and_b32 s12, s16, 0xffff
  226c: s_cmp_lt_u32 s13, 2
  2270: v_mul_legacy_f32_e32 v33, 0x3c808081, v33            ; 0x3c808081=0.01568628f
  2278: s_waitcnt vmcnt(0)
  227c: v_and_b32_e32 v34, 0xffff, v35
  2284: v_lshrrev_b32_e32 v35, 16, v35
  2288: v_and_b32_e32 v37, 0xffff, v36
  2290: v_lshrrev_b32_e32 v36, 16, v36
  2294: v_cndmask_b32_e32 v34, v34, v35, vcc_lo
  2298: v_cndmask_b32_e32 v38, v35, v37, vcc_lo
  229c: v_cndmask_b32_e32 v36, v37, v36, vcc_lo
  22a0: v_cndmask_b32_e64 v34, v34, v31, s1
  22a8: v_cndmask_b32_e64 v35, v38, v31, s1
  22b0: v_cndmask_b32_e64 v31, v36, v31, s1
  22b8: v_readfirstlane_b32 s1, v33
  22bc: v_mov_b32_e32 v36, 0
  22c0: v_mul_u32_u24_e32 v45, s13, v34
  22c4: v_mul_u32_u24_e32 v33, s13, v35
  22c8: v_mul_u32_u24_e32 v31, s13, v31
  22cc: s_cbranch_scc1 24                                    ; -> L_2330
  22d0: v_max3_f32 v35, v30, v29, v32
  22d8: s_load_dwordx4 s[8:11], s[6:7], s95
  22e0: s_mov_b32 s17, 0
  22e4: s_mov_b32 s19, 1
  22e8: s_mov_b32 s15, exec_lo
  22ec: v_cmp_eq_f32_e32 vcc_lo, v35, v29
  22f0: s_mov_b32 s14, exec_lo
  22f4: v_cndmask_b32_e32 v36, v45, v33, vcc_lo
  22f8: v_cmp_eq_f32_e32 vcc_lo, v35, v32
  22fc: v_cndmask_b32_e32 v37, v36, v31, vcc_lo
  2300: s_waitcnt lgkmcnt(0)
  2304: v_lshl_add_u32 v35, v37, 3, s3
  230c: buffer_load_dwordx2 v[41:42], v35, s[8:11], 0 offen
  2314: v_mov_b32_e32 v35, 0
  2318: s_waitcnt vmcnt(0)
  231c: v_cvt_f32_f16_e32 v39, v41
  2320: v_cvt_f32_f16_sdwa v41, v41 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2328: v_cvt_f32_f16_e32 v40, v42
  232c: s_branch 6                                           ; -> L_2348
L_2330:
  2330: v_mov_b32_e32 v38, 0
  2334: v_mov_b32_e32 v35, v36
  2338: v_mov_b32_e32 v42, v38
  233c: s_branch 50                                          ; -> L_2408
L_2340:
  2340: v_mov_b32_e32 v35, v36
  2344: s_nop 0
L_2348:
  2348: s_load_dwordx4 s[8:11], s[6:7], s95
  2350: s_mov_b32 s18, s17
  2354: s_mov_b32 s17, s19
  2358: v_mov_b32_e32 v38, v39
  235c: v_add_nc_u32_e32 v36, s17, v37
  2360: v_mov_b32_e32 v47, v40
  2364: v_mov_b32_e32 v42, s18
  2368: v_lshl_add_u32 v36, v36, 3, s3
  2370: s_waitcnt lgkmcnt(0)
  2374: buffer_load_dwordx2 v[43:44], v36, s[8:11], 0 offen
  237c: v_nop
  2380: s_mov_b32 s8, exec_lo
  2384: s_waitcnt vmcnt(0)
  2388: v_fma_mix_f32 v36, v43, 1.0, -v41 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2390: v_fma_mix_f32 v38, v43, 1.0, -v38 op_sel_hi:[1,0,0]
  2398: v_fma_mix_f32 v39, v44, 1.0, -v47 op_sel_hi:[1,0,0]
  23a0: v_cvt_f32_f16_sdwa v41, v43 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  23a8: v_cvt_f32_f16_e32 v40, v44
  23ac: v_mul_legacy_f32_e32 v36, v36, v36
  23b0: v_fmac_f32_e32 v36, v38, v38
  23b4: v_fmac_f32_e32 v36, v39, v39
  23b8: v_cvt_f32_f16_e32 v39, v43
  23bc: v_sqrt_f32_e32 v38, v36
  23c0: v_cmp_lt_f32_e32 vcc_lo, 0, v36
  23c4: v_cndmask_b32_e32 v36, 0, v38, vcc_lo
  23c8: v_mov_b32_e32 v38, s19
  23cc: v_add_f32_e32 v36, v36, v35
  23d0: v_med3_f32 v43, v28, v35, v36
  23d8: v_cmpx_eq_f32_e32 v43, v28
  23dc: s_nop 0
  23e0: s_andn2_b32 s15, s15, exec_lo
  23e4: s_cbranch_scc0 6                                     ; -> L_2400
  23e8: s_and_b32 exec_lo, s8, s15
  23ec: v_mov_b32_e32 v42, v38
  23f0: v_mov_b32_e32 v35, v36
  23f4: s_add_i32 s19, s17, 1
  23f8: s_cmp_ge_u32 s19, s13
  23fc: s_cbranch_scc0 -48                                   ; -> L_2340
L_2400:
  2400: s_mov_b32 exec_lo, s14
  2404: s_nop 0
L_2408:
  2408: s_load_dwordx4 s[8:11], s[6:7], s95
  2410: v_add_nc_u32_e32 v37, v42, v45
  2414: v_add_nc_u32_e32 v34, v38, v45
  2418: v_add_nc_u32_e32 v41, v38, v33
  241c: v_add_nc_u32_e32 v39, v42, v33
  2420: v_add_nc_u32_e32 v42, v42, v31
  2424: s_waitcnt lgkmcnt(0)
  2428: v_lshl_add_u32 v37, v37, 3, s3
  2430: v_lshl_add_u32 v40, v34, 3, s3
  2438: v_add_nc_u32_e32 v31, v38, v31
  243c: v_lshl_add_u32 v41, v41, 3, s3
  2444: v_lshl_add_u32 v43, v42, 3, s3
  244c: s_movk_i32 s13, 0xa0
  2450: s_mov_b32 s61, 0
  2454: v_lshl_add_u32 v31, v31, 3, s3
  245c: buffer_load_dwordx2 v[33:34], v37, s[8:11], 0 offen
  2464: v_lshl_add_u32 v37, v39, 3, s3
  246c: buffer_load_dwordx2 v[39:40], v40, s[8:11], 0 offen
  2474: buffer_load_dwordx2 v[41:42], v41, s[8:11], 0 offen
  247c: buffer_load_dwordx2 v[43:44], v43, s[8:11], 0 offen
  2484: buffer_load_dwordx2 v[45:46], v31, s[8:11], 0 offen
  248c: buffer_load_dwordx2 v[37:38], v37, s[8:11], 0 offen
  2494: v_nop
  2498: s_load_dwordx4 s[8:11], s[4:5], 0x2e0
  24a0: s_add_i32 s3, s12, -1
  24a4: s_lshr_b32 s12, s16, 16
  24a8: v_sub_f32_e32 v31, v28, v35
  24ac: v_sub_f32_e32 v28, v36, v35
  24b0: s_lshl_b32 s14, s12, 4
  24b4: s_mul_i32 s54, s3, 0x5c0
  24bc: s_addk_i32 s14, 0x1c0
  24c0: s_add_i32 s12, s54, s13
  24c4: v_rcp_f32_e32 v35, v28
  24c8: s_add_i32 s13, s54, s14
  24cc: v_mul_legacy_f32_e64 v35, v31, v35 clamp
  24d4: s_waitcnt lgkmcnt(0)
  24d8: s_buffer_load_dword s55, s[8:11], s12
  24e0: s_buffer_load_dwordx4 s[24:27], s[8:11], s13
  24e8: v_mov_b32_e32 v31, v21
  24ec: s_waitcnt lgkmcnt(0)
  24f0: s_mov_b32 s62, s24
  24f4: s_waitcnt vmcnt(5)
  24f8: v_fma_mix_f32 v28, v33, v30, 0 op_sel_hi:[1,0,0]
  2500: v_fma_mix_f32 v33, v33, v30, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2508: v_fma_mix_f32 v47, v34, v30, 0 op_sel_hi:[1,0,0]
  2510: s_waitcnt vmcnt(4)
  2514: v_fma_mix_f32 v36, v39, v30, 0 op_sel_hi:[1,0,0]
  251c: v_fma_mix_f32 v39, v39, v30, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2524: v_fma_mix_f32 v40, v40, v30, 0 op_sel_hi:[1,0,0]
  252c: s_waitcnt vmcnt(0)
  2530: v_fma_mix_f32 v28, v29, v37, v28 op_sel_hi:[0,1,0]
  2538: v_fma_mix_f32 v34, v29, v38, v47 op_sel_hi:[0,1,0]
  2540: v_fma_mix_f32 v33, v29, v37, v33 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2548: v_fma_mix_f32 v47, v29, v41, v39 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2550: v_fma_mix_f32 v38, v29, v41, v36 op_sel_hi:[0,1,0]
  2558: v_fma_mix_f32 v39, v29, v42, v40 op_sel_hi:[0,1,0]
  2560: v_fma_mix_f32 v30, v32, v44, v34 op_sel_hi:[0,1,0]
  2568: v_fma_mix_f32 v29, v32, v43, v33 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2570: v_fma_mix_f32 v34, v32, v45, v47 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2578: v_fma_mix_f32 v28, v32, v43, v28 op_sel_hi:[0,1,0]
  2580: v_fma_mix_f32 v33, v32, v45, v38 op_sel_hi:[0,1,0]
  2588: v_fma_mix_f32 v32, v32, v46, v39 op_sel_hi:[0,1,0]
  2590: v_sub_f32_e32 v34, v34, v29
  2594: v_sub_f32_e32 v33, v33, v28
  2598: v_sub_f32_e32 v36, v32, v30
  259c: v_mov_b32_e32 v32, v22
  25a0: v_fmac_f32_e32 v29, v35, v34
  25a4: v_fmac_f32_e32 v28, v35, v33
  25a8: v_fmac_f32_e32 v30, v35, v36
  25ac: v_mov_b32_e32 v33, v23
  25b0: s_branch 15                                          ; -> L_25f0
  25b4: s_nop 0
L_25b8:
  25b8: s_mov_b32 exec_lo, s56
  25bc: v_mul_legacy_f32_e64 v34, v43, s1 clamp
  25c4: v_sub_f32_e32 v35, v38, v33
  25c8: v_sub_f32_e32 v43, v46, v32
  25cc: v_sub_f32_e32 v37, v40, v31
  25d0: v_mul_legacy_f32_e64 v41, v41, s1 clamp
  25d8: v_sub_f32_e32 v39, v47, v26
  25dc: v_fmac_f32_e32 v33, v34, v35
  25e0: v_fmac_f32_e32 v32, v34, v43
  25e4: v_fmac_f32_e32 v31, v34, v37
  25e8: v_fmac_f32_e32 v26, v41, v39
  25ec: s_nop 0
L_25f0:
  25f0: s_ff1_i32_b32 s16, s62
  25f4: s_cmp_eq_u32 s16, -1
  25f8: s_cbranch_scc1 0x1c3                                 ; -> L_2d08
  25fc: s_nop 0
  2600: s_load_dwordx4 s[12:15], s[4:5], 0x2a0
  2608: s_add_i32 s17, s92, 0x98
  2610: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  2618: s_waitcnt lgkmcnt(0)
  261c: s_buffer_load_dword s13, s[12:15], s17
  2624: s_lshl_b32 s12, s61, 5
  2628: s_add_i32 s12, s12, s16
  262c: s_lshr_b32 s14, s12, 3
  2630: s_and_b32 s14, s14, 0x1ffffffc
  2638: s_waitcnt lgkmcnt(0)
  263c: s_add_i32 s13, s13, s14
  2640: s_buffer_load_dword s8, s[8:11], s13
  2648: s_and_b32 s10, s12, 31
  264c: s_and_b32 s9, s16, 31
  2650: s_lshl_b32 s10, 1, s10
  2654: s_lshl_b32 s9, 1, s9
  2658: s_xor_b32 s62, s9, s62
  265c: s_waitcnt lgkmcnt(0)
  2660: s_and_b32 s8, s8, s10
  2664: s_cmp_eq_u32 s8, 0
  2668: s_cbranch_scc1 -31                                   ; -> L_25f0
  266c: s_nop 0
  2670: s_load_dwordx4 s[20:23], s[4:5], 0x120
  2678: s_add_i32 s28, s12, s55
  267c: v_mov_b32_e32 v35, s3
  2680: s_mulk_i32 s28, 0x1a4
  2684: s_load_dwordx4 s[16:19], s[4:5], 0x2e0
  268c: v_mov_b32_e32 v41, 0
  2690: s_mov_b32 s56, exec_lo
  2694: v_mov_b32_e32 v46, v41
  2698: v_mov_b32_e32 v47, v41
  269c: s_waitcnt lgkmcnt(0)
  26a0: s_buffer_load_dword s29, s[20:23], s28
  26a8: s_load_dwordx8 s[8:15], s[4:5], 0x360
  26b0: s_waitcnt lgkmcnt(0)
  26b4: v_cvt_i32_f32_e32 v34, s29
  26b8: image_load v34, v[34:35], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  26c0: v_nop
  26c4: s_movk_i32 s8, 0x90
  26c8: s_add_i32 s12, s28, 0x178
  26d0: s_add_i32 s8, s54, s8
  26d4: s_buffer_load_dwordx4 s[8:11], s[16:19], s8
  26dc: s_buffer_load_dword s29, s[20:23], s12
  26e4: s_waitcnt lgkmcnt(0)
  26e8: s_add_i32 s11, s28, 12
  26ec: s_buffer_load_dword s11, s[20:23], s11
  26f4: v_mul_legacy_f32_e64 v37, 0x3a802008, s9             ; 0x3a802008=0.0009775171f
  2700: v_cvt_f32_f16_e32 v36, s29
  2704: v_mul_legacy_f32_e64 v42, 0x3a001002, s8             ; 0x3a001002=0.0004885198f
  2710: v_mul_legacy_f32_e64 v40, 0x3a001002, s10            ; 0x3a001002=0.0004885198f
  271c: s_waitcnt lgkmcnt(0)
  2720: v_mul_legacy_f32_e32 v36, s11, v36
  2724: v_rcp_f32_e32 v39, v36
  2728: s_waitcnt vmcnt(0)
  272c: v_readfirstlane_b32 s12, v34
  2730: s_bfe_u32 s13, s12, 0xa000b
  2738: s_and_b32 s20, s12, 0x7ff
  2740: v_cvt_f32_u32_e32 v34, s13
  2744: s_lshr_b32 s13, s12, 21
  2748: v_cvt_f32_u32_e32 v38, s20
  274c: v_cvt_f32_u32_e32 v35, s13
  2750: s_add_i32 s13, s54, 0x80
  2758: v_add_f32_e32 v34, 0.5, v34
  275c: s_buffer_load_dwordx4 s[12:15], s[16:19], s13
  2764: v_add_f32_e32 v38, 0.5, v38
  2768: v_add_f32_e32 v35, 0.5, v35
  276c: v_mul_legacy_f32_e32 v34, v34, v37
  2770: v_mul_legacy_f32_e32 v38, v38, v40
  2774: v_mul_legacy_f32_e32 v35, v35, v42
  2778: s_waitcnt lgkmcnt(0)
  277c: v_add_f32_e32 v36, s13, v34
  2780: v_add_f32_e32 v45, s12, v35
  2784: v_add_f32_e32 v35, s14, v38
  2788: v_subrev_f32_e32 v34, v36, v29
  278c: v_subrev_f32_e32 v38, v45, v28
  2790: v_subrev_f32_e32 v40, v35, v30
  2794: v_mul_legacy_f32_e32 v34, v39, v34
  2798: v_mul_legacy_f32_e32 v43, v39, v38
  279c: v_mul_legacy_f32_e32 v39, v39, v40
  27a0: v_mov_b32_e32 v38, v41
  27a4: v_mov_b32_e32 v40, v41
  27a8: v_mul_legacy_f32_e32 v34, v34, v34
  27ac: v_fmac_f32_e32 v34, v43, v43
  27b0: v_mov_b32_e32 v43, v41
  27b4: v_fmac_f32_e32 v34, v39, v39
  27b8: v_cmpx_gt_f32_e32 1.0, v34
  27bc: s_cbranch_execz -130                                 ; -> L_25b8
  27c0: s_load_dwordx4 s[16:19], s[4:5], 0x120
  27c8: s_add_i32 s8, s28, 28
  27cc: s_add_i32 s10, s28, 0x194
  27d4: s_add_i32 s9, s28, 48
  27d8: s_add_i32 s20, s28, 0x148
  27e0: s_load_dwordx4 s[12:15], s[4:5], 0x1c0
  27e8: s_add_i32 s36, s28, 0x188
  27f0: s_add_i32 s40, s28, 0x158
  27f8: s_add_i32 s41, s28, 0x168
  2800: s_add_i32 s58, s28, 0x180
  2808: s_add_i32 s57, s28, 0x8c
  2810: s_movk_i32 s32, 0x92
  2814: s_mov_b32 s33, 0xc00000
  281c: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2824: s_mov_b32 s35, 0
  2828: s_waitcnt lgkmcnt(0)
  282c: s_buffer_load_dwordx4 s[28:31], s[16:19], s8
  2834: s_buffer_load_dwordx4 s[48:51], s[16:19], s10
  283c: s_buffer_load_dwordx4 s[8:11], s[16:19], s9
  2844: s_buffer_load_dwordx4 s[20:23], s[16:19], s20
  284c: s_buffer_load_dwordx4 s[36:39], s[16:19], s36
  2854: s_buffer_load_dwordx4 s[44:47], s[16:19], s40
  285c: s_buffer_load_dwordx4 s[40:43], s[16:19], s41
  2864: s_waitcnt lgkmcnt(0)
  2868: s_buffer_load_dword s23, s[16:19], s58
  2870: s_buffer_load_dword s39, s[16:19], s57
  2878: v_mul_legacy_f32_e64 v38, s49, s30
  2880: v_mul_legacy_f32_e64 v39, s49, s29
  2888: s_lshl_b32 s58, s20, 5
  288c: v_mul_legacy_f32_e64 v41, s48, s9
  2894: s_or_b32 s11, s58, 16
  2898: v_subrev_f32_e32 v43, v38, v36
  289c: s_buffer_load_dwordx4 s[16:19], s[12:15], s11
  28a4: s_buffer_load_dword s11, s[12:15], s58
  28ac: v_mul_legacy_f32_e64 v40, s49, s31
  28b4: v_subrev_f32_e32 v36, v39, v45
  28b8: v_mul_legacy_f32_e64 v42, s48, s8
  28c0: v_add_f32_e32 v43, v41, v43
  28c4: v_mul_legacy_f32_e64 v38, s48, s10
  28cc: v_subrev_f32_e32 v35, v40, v35
  28d0: s_or_b32 s58, s58, 8
  28d4: v_add_f32_e32 v39, v42, v36
  28d8: v_subrev_f32_e32 v37, v43, v29
  28dc: s_buffer_load_dword s47, s[12:15], s58
  28e4: v_add_f32_e32 v35, v38, v35
  28e8: s_bfe_u32 s20, s22, 0x80000
  28f0: v_subrev_f32_e32 v36, v39, v28
  28f4: v_mul_legacy_f32_e32 v38, s30, v37
  28f8: v_mul_legacy_f32_e32 v37, s9, v37
  28fc: v_subrev_f32_e32 v35, v35, v30
  2900: v_cvt_f32_ubyte3_e32 v45, s38
  2904: v_cvt_f32_ubyte0_e32 v60, s38
  2908: s_waitcnt lgkmcnt(0)
  290c: s_and_b32 s12, s18, 31
  2910: v_fmac_f32_e32 v38, s29, v36
  2914: v_fmac_f32_e32 v37, s8, v36
  2918: s_lshl_b32 s9, s12, 16
  291c: s_lshr_b32 s8, s20, s12
  2920: s_bfe_u32 s12, s20, s9
  2924: s_lshl_b32 s9, s11, 5
  2928: v_fmac_f32_e32 v38, s31, v35
  292c: v_fma_f32 v35, s10, -v35, -v37
  2934: v_cvt_f32_ubyte0_e32 v36, s12
  2938: v_cvt_f32_u32_e32 v37, s8
  293c: s_load_dwordx8 s[8:15], s[6:7], s9
  2944: v_mul_legacy_f32_e64 v41, v38, s50 clamp
  294c: v_mul_legacy_f32_e64 v42, s51, v35 clamp
  2954: v_cvt_f32_ubyte2_e32 v40, s18
  2958: v_cvt_f32_ubyte3_e32 v43, s18
  295c: s_lshr_b32 s20, s44, 16
  2960: v_add_f32_e32 v36, v36, v41
  2964: v_add_f32_e32 v37, v37, v42
  2968: v_mul_legacy_f32_e32 v35, 0x3b808081, v40            ; 0x3b808081=0.003921569f
  2970: v_mul_legacy_f32_e32 v40, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  2978: v_cvt_f32_f16_e32 v43, s44
  297c: v_cvt_f32_ubyte1_e32 v61, s38
  2980: v_cvt_f32_ubyte2_e32 v62, s38
  2984: v_mul_legacy_f32_e32 v39, v35, v36
  2988: v_mul_legacy_f32_e32 v40, v40, v37
  298c: v_readfirstlane_b32 s38, v45
  2990: v_cvt_f32_f16_e32 v44, s20
  2994: v_cvt_f32_f16_e32 v45, s45
  2998: v_cvt_f32_f16_e32 v50, s41
  299c: s_waitcnt lgkmcnt(0)
  29a0: image_sample_lz v[35:38], v[39:40], s[8:15], s[32:35] dmask:0xf dim:SQ_RSRC_IMG_2D
  29a8: v_nop
  29ac: s_lshr_b32 s14, s45, 16
  29b0: s_lshr_b32 s15, s46, 16
  29b4: s_lshr_b32 s13, s40, 16
  29b8: s_lshr_b32 s11, s42, 16
  29bc: s_lshr_b32 s10, s43, 16
  29c0: s_lshr_b32 s8, s23, 16
  29c4: v_cvt_f32_f16_e32 v47, s15
  29c8: v_cvt_f32_f16_e32 v49, s13
  29cc: v_cvt_f32_f16_e32 v53, s11
  29d0: v_cvt_f32_f16_e32 v46, s14
  29d4: v_cvt_f32_f16_e32 v55, s10
  29d8: v_cvt_f32_f16_e32 v57, s8
  29dc: s_and_b32 s8, 1, s21
  29e0: s_lshr_b32 s12, s41, 16
  29e4: s_lshr_b32 s9, s36, 16
  29e8: v_readfirstlane_b32 s41, v43
  29ec: v_cvt_f32_ubyte2_e32 v43, s19
  29f0: s_cmp_eq_u32 s8, 1
  29f4: v_cvt_f32_f16_e32 v56, s23
  29f8: v_cvt_f32_f16_e32 v59, s37
  29fc: v_readfirstlane_b32 s44, v44
  2a00: v_readfirstlane_b32 s18, v53
  2a04: v_mul_legacy_f32_e32 v53, 0x3b808081, v61            ; 0x3b808081=0.003921569f
  2a0c: v_mul_legacy_f32_e32 v61, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  2a14: v_readfirstlane_b32 s23, v55
  2a18: v_readfirstlane_b32 s45, v45
  2a1c: v_readfirstlane_b32 s37, v46
  2a20: v_readfirstlane_b32 s31, v47
  2a24: v_readfirstlane_b32 s20, v49
  2a28: s_cselect_b32 s8, exec_lo, 0
  2a2c: v_cvt_f32_ubyte3_e32 v44, s19
  2a30: s_and_b32 vcc_lo, exec_lo, s8
  2a34: v_cvt_f32_f16_e32 v48, s40
  2a38: v_cvt_f32_f16_e32 v51, s12
  2a3c: v_cvt_f32_f16_e32 v52, s42
  2a40: v_cvt_f32_f16_e32 v54, s43
  2a44: v_cvt_f32_f16_e32 v58, s9
  2a48: v_mul_legacy_f32_e32 v60, 0x3b808081, v60            ; 0x3b808081=0.003921569f
  2a50: v_mul_legacy_f32_e64 v55, 0x3b808081, s38            ; 0x3b808081=0.003921569f
  2a5c: v_mul_legacy_f32_e32 v49, 0x3b808081, v62            ; 0x3b808081=0.003921569f
  2a64: v_mul_legacy_f32_e32 v47, 0x3b808081, v44            ; 0x3b808081=0.003921569f
  2a6c: s_waitcnt vmcnt(0)
  2a70: v_mov_b32_e32 v43, v38
  2a74: s_cbranch_vccnz 18                                   ; -> L_2ac0
  2a78: s_and_b32 s8, s19, 31
  2a7c: s_bfe_u32 s9, s22, 0x80008
  2a84: s_lshl_b32 s11, s8, 16
  2a88: s_lshl_b32 s10, s16, 5
  2a8c: s_bfe_u32 s11, s9, s11
  2a90: s_lshr_b32 s59, s9, s8
  2a94: v_cvt_f32_ubyte0_e32 v43, s11
  2a98: s_load_dwordx8 s[8:15], s[6:7], s10
  2aa0: v_cvt_f32_u32_e32 v44, s59
  2aa4: v_add_f32_e32 v43, v43, v41
  2aa8: v_add_f32_e32 v44, v44, v42
  2aac: v_mul_legacy_f32_e32 v43, v61, v43
  2ab0: v_mul_legacy_f32_e32 v44, v47, v44
  2ab4: s_waitcnt lgkmcnt(0)
  2ab8: image_sample_lz v43, v[43:44], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
L_2ac0:
  2ac0: v_rcp_f32_e32 v45, v48
  2ac4: v_add_f32_e32 v44, -1.0, v48
  2ac8: s_waitcnt vmcnt(0)
  2acc: v_add_f32_e32 v43, v44, v43
  2ad0: v_subrev_f32_e32 v46, s20, v50
  2ad4: v_cmp_eq_f32_e64 s8, s23, 0
  2adc: v_rcp_f32_e32 v46, v46
  2ae0: v_mov_b32_e32 v44, 1.0
  2ae4: v_mul_legacy_f32_e64 v43, v43, v45 clamp
  2aec: s_and_b32 vcc_lo, exec_lo, s8
  2af0: s_bfe_u32 s8, s22, 0x80010
  2af8: v_subrev_f32_e32 v43, s20, v43
  2afc: v_mul_legacy_f32_e64 v43, v43, v46 clamp
  2b04: s_cbranch_vccnz 34                                   ; -> L_2b90
  2b08: s_and_b32 s9, s19, 31
  2b0c: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2b14: s_lshl_b32 s10, s9, 16
  2b18: s_lshr_b32 s19, s8, s9
  2b1c: s_bfe_u32 s20, s8, s10
  2b20: s_lshl_b32 s8, s16, 5
  2b24: v_cvt_f32_ubyte0_e32 v45, s20
  2b28: s_load_dwordx8 s[8:15], s[6:7], s8
  2b30: v_cvt_f32_u32_e32 v44, s19
  2b34: v_add_f32_e32 v42, v44, v42
  2b38: v_mov_b32_e32 v46, v45
  2b3c: s_mov_b32 s21, 0xc00000
  2b44: s_movk_i32 s20, 0x92
  2b48: s_mov_b32 s23, 0
  2b4c: v_mul_legacy_f32_e32 v42, v47, v42
  2b50: v_add_f32_e32 v46, v46, v41
  2b54: v_add_f32_e32 v45, -1.0, v52
  2b58: v_subrev_f32_e32 v44, s18, v54
  2b5c: v_mul_legacy_f32_e32 v41, v61, v46
  2b60: v_rcp_f32_e32 v44, v44
  2b64: s_waitcnt lgkmcnt(0)
  2b68: image_sample_lz v47, v[41:42], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2b70: v_rcp_f32_e32 v42, v52
  2b74: s_waitcnt vmcnt(0)
  2b78: v_add_f32_e32 v41, v45, v47
  2b7c: v_mul_legacy_f32_e64 v41, v41, v42 clamp
  2b84: v_subrev_f32_e32 v41, s18, v41
  2b88: v_mul_legacy_f32_e64 v44, v41, v44 clamp
L_2b90:
  2b90: s_lshl_b32 s8, s17, 5
  2b94: s_lshl_b32 s16, s47, 5
  2b98: s_load_dwordx8 s[8:15], s[6:7], s8
  2ba0: s_load_dwordx8 s[72:79], s[6:7], s16
  2ba8: s_mov_b32 s35, 0
  2bac: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2bb4: s_mov_b32 s33, 0xc00000
  2bbc: s_movk_i32 s32, 0x92
  2bc0: v_mul_legacy_f32_e32 v38, v51, v38
  2bc4: v_add_f32_e32 v34, 0xbf266666, v34                   ; 0xbf266666=-0.65f
  2bcc: v_mul_legacy_f32_e64 v45, 0x3b808081, s45            ; 0x3b808081=0.003921569f
  2bd8: v_mul_legacy_f32_e64 v46, 0x3b808081, s44            ; 0x3b808081=0.003921569f
  2be4: v_mul_legacy_f32_e32 v38, v38, v43
  2be8: v_mad_legacy_f32 v34, 0x4036db6e, -v34, 1.0 clamp    ; 0x4036db6e=2.857143f
  2bf4: v_mul_legacy_f32_e64 v43, 0x3b808081, s41            ; 0x3b808081=0.003921569f
  2c00: v_mul_legacy_f32_e32 v46, v46, v36
  2c04: v_cvt_f32_ubyte2_e32 v47, s39
  2c08: v_mul_legacy_f32_e32 v38, v38, v44
  2c0c: v_mul_legacy_f32_e32 v48, s37, v56
  2c10: v_mov_b32_e32 v44, v43
  2c14: v_mov_b32_e32 v43, v45
  2c18: s_waitcnt lgkmcnt(0)
  2c1c: image_sample_lz v41, v[39:40], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2c24: image_sample_lz v42, v[39:40], s[72:79], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  2c2c: v_mul_legacy_f32_e32 v34, v38, v34
  2c30: v_mul_legacy_f32_e32 v38, v44, v35
  2c34: v_mul_legacy_f32_e32 v37, v43, v37
  2c38: s_lshr_b32 s12, s28, 4
  2c3c: v_cvt_f32_ubyte1_e32 v40, s39
  2c40: v_mul_legacy_f32_e32 v43, v57, v34
  2c44: v_cvt_f32_ubyte0_e32 v39, s39
  2c48: s_and_b32 s9, 1, s12
  2c4c: v_fma_f32 v45, -v46, v40, v53
  2c54: v_mul_legacy_f32_e32 v46, v40, v46
  2c58: v_fma_f32 v36, -v37, v47, v49
  2c60: v_mul_legacy_f32_e32 v40, v47, v37
  2c64: v_mul_legacy_f32_e32 v34, v48, v34
  2c68: s_cmp_eq_u32 s9, 1
  2c6c: v_cmp_ge_f32_e64 s8, 0, v58
  2c74: s_cselect_b32 s9, exec_lo, 0
  2c78: v_fmac_f32_e32 v40, v55, v36
  2c7c: v_fmac_f32_e32 v46, v55, v45
  2c80: s_and_b32 vcc_lo, exec_lo, s8
  2c84: s_waitcnt vmcnt(1)
  2c88: v_sub_f32_e32 v44, 1.0, v41
  2c8c: v_fma_f32 v41, -v38, v39, v60
  2c94: v_mul_legacy_f32_e32 v38, v39, v38
  2c98: s_waitcnt vmcnt(0)
  2c9c: v_add_f32_e64 v42, v42, s31 clamp
  2ca4: v_mul_legacy_f32_e32 v37, v44, v43
  2ca8: v_fmac_f32_e32 v38, v55, v41
  2cac: v_mul_legacy_f32_e32 v47, v57, v42
  2cb0: v_cndmask_b32_e64 v41, v43, v37, s9
  2cb8: v_mul_legacy_f32_e32 v43, v34, v44
  2cbc: s_cbranch_vccnz -450                                 ; -> L_25b8
  2cc0: v_mul_legacy_f32_e32 v34, 0x3f372474, v22            ; 0x3f372474=0.7154f
  2cc8: v_rcp_f32_e32 v35, v58
  2ccc: v_sub_f32_e32 v36, 1.0, v59
  2cd0: v_fmac_f32_e32 v34, 0x3e59999a, v23                  ; 0x3e59999a=0.2125f
  2cd8: v_fmac_f32_e64 v34, 0x3d93a92a, v21 clamp            ; 0x3d93a92a=0.0721f
  2ce4: v_mul_legacy_f32_e64 v34, v35, v34 clamp
  2cec: v_fma_f32 v37, v34, v36, v59
  2cf4: v_mul_legacy_f32_e32 v38, v37, v38
  2cf8: v_mul_legacy_f32_e32 v46, v37, v46
  2cfc: v_mul_legacy_f32_e32 v40, v37, v40
  2d00: s_branch -467                                        ; -> L_25b8
  2d04: s_nop 0
L_2d08:
  2d08: s_add_i32 s61, s61, 1
  2d0c: s_cmp_gt_u32 s61, 3
  2d10: s_cbranch_scc1 9                                     ; -> L_2d38
  2d14: s_nop 0
  2d18: s_cmp_eq_u32 s61, 1
  2d1c: s_cselect_b32 s8, s25, s24
  2d20: s_cmp_eq_u32 s61, 2
  2d24: s_cselect_b32 s8, s26, s8
  2d28: s_cmp_eq_u32 s61, 3
  2d2c: s_cselect_b32 s62, s27, s8
  2d30: s_branch -465                                        ; -> L_25f0
  2d34: s_nop 0
L_2d38:
  2d38: v_mov_b32_e32 v21, v31
  2d3c: v_mov_b32_e32 v22, v32
  2d40: v_mov_b32_e32 v23, v33
  2d44: s_nop 0
L_2d48:
  2d48: v_mov_b32_e32 v28, s53
  2d4c: v_mov_b32_e32 v30, s2
  2d50: v_mov_b32_e32 v29, s52
  2d54: v_mov_b32_e32 v32, 1
L_2d58:
  2d58: s_mov_b32 exec_lo, s94
  2d5c: v_mov_b32_e32 v31, 0
L_2d60:
  2d60: s_mov_b32 exec_lo, s93
  2d64: s_mov_b32 s1, exec_lo
  2d68: v_cmpx_eq_u32_e32 0, v31
  2d6c: s_nop 0
  2d70: s_andn2_b32 s91, s91, exec_lo
  2d74: s_cbranch_scc1 -2740                                 ; -> L_02a8
  2d78: s_mov_b32 exec_lo, s90
  2d7c: v_cmp_ne_u32_e32 vcc_lo, 0, v32
  2d80: v_cndmask_b32_e64 v5, 0, -1, vcc_lo
L_2d88:
  2d88: s_mov_b32 exec_lo, s86
  2d8c: v_cmpx_eq_u32_e32 -1, v5
  2d90: s_cbranch_execz 0x1a8                                ; -> L_3434
  2d94: v_mbcnt_lo_u32_b32 v3, -1, 0
  2d9c: s_ff1_i32_b32 s0, exec_lo
  2da0: s_mov_b32 s8, exec_lo
  2da4: v_cmpx_eq_i32_e32 s0, v3
  2da8: s_cbranch_execz 11                                   ; -> L_2dd8
  2dac: s_load_dwordx8 s[0:7], s[84:85], 0x80
  2db4: v_lshrrev_b32_e32 v7, 4, v0
  2db8: v_lshrrev_b32_e32 v8, 4, v1
  2dbc: v_mov_b32_e32 v3, 1.0
  2dc0: v_mov_b32_e32 v4, 1.0
  2dc4: v_mov_b32_e32 v5, 1.0
  2dc8: v_mov_b32_e32 v6, 1.0
  2dcc: s_waitcnt lgkmcnt(0)
  2dd0: image_store v[3:6], v[7:8], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_2dd8:
  2dd8: s_mov_b32 exec_lo, s8
  2ddc: v_nop
  2de0: s_load_dwordx8 s[0:7], s[84:85], 0xa0
  2de8: s_mov_b32 s16, 0xbd6147ae                            ; 0xbd6147ae=-0.055f
  2df0: s_mov_b32 s24, exec_lo
  2df4: s_waitcnt lgkmcnt(0)
  2df8: image_load v[3:4], v[0:1], s[0:7] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  2e00: s_waitcnt vmcnt(0)
  2e04: v_cmp_gt_f32_e64 s8, 0x45800000, |v3|                ; 0x45800000=4096f
  2e10: v_cmp_gt_f32_e64 s9, 0x45800000, |v4|                ; 0x45800000=4096f
  2e1c: s_and_b32 vcc_lo, s8, s9
  2e20: s_load_dwordx8 s[8:15], s[84:85], 0x180
  2e28: v_cndmask_b32_e32 v33, v20, v3, vcc_lo
  2e2c: v_cndmask_b32_e32 v34, v19, v4, vcc_lo
  2e30: v_cndmask_b32_e32 v3, 1.0, v29, vcc_lo
  2e34: v_sub_f32_e32 v6, v20, v33
  2e38: v_sub_f32_e32 v5, v19, v34
  2e3c: v_fmac_f32_e32 v33, v6, v3
  2e40: v_fmac_f32_e32 v34, v5, v3
  2e44: v_mov_b32_e32 v35, v33
  2e48: v_mov_b32_e32 v36, v33
  2e4c: image_store v[33:36], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  2e54: s_waitcnt lgkmcnt(0)
  2e58: image_load v[4:6], v[0:1], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2e60: v_nop
  2e64: s_load_dwordx8 s[0:7], s[84:85], 0x160
  2e6c: s_waitcnt vmcnt(0)
  2e70: v_add_f32_e32 v7, 0x3d6147ae, v4                     ; 0x3d6147ae=0.055f
  2e78: v_add_f32_e32 v8, 0x3d6147ae, v5                     ; 0x3d6147ae=0.055f
  2e80: v_add_f32_e32 v19, 0x3d6147ae, v6                    ; 0x3d6147ae=0.055f
  2e88: v_mul_legacy_f32_e32 v20, 0x3d9e8391, v4             ; 0x3d9e8391=0.07739938f
  2e90: v_cmp_ge_f32_e32 vcc_lo, 0x3d25aee6, v4              ; 0x3d25aee6=0.04045f
  2e98: v_mul_legacy_f32_e32 v7, 0x3f72a76e, v7              ; 0x3f72a76e=0.9478673f
  2ea0: v_mul_legacy_f32_e32 v8, 0x3f72a76e, v8              ; 0x3f72a76e=0.9478673f
  2ea8: v_mul_legacy_f32_e32 v19, 0x3f72a76e, v19            ; 0x3f72a76e=0.9478673f
  2eb0: v_mul_legacy_f32_e32 v29, 0x3d9e8391, v5             ; 0x3d9e8391=0.07739938f
  2eb8: v_mul_legacy_f32_e32 v31, 0x3d9e8391, v6             ; 0x3d9e8391=0.07739938f
  2ec0: v_log_f32_e32 v7, v7
  2ec4: v_log_f32_e32 v8, v8
  2ec8: v_log_f32_e32 v19, v19
  2ecc: v_mul_legacy_f32_e32 v7, 0x4019999a, v7              ; 0x4019999a=2.4f
  2ed4: v_mul_legacy_f32_e32 v8, 0x4019999a, v8              ; 0x4019999a=2.4f
  2edc: v_exp_f32_e32 v7, v7
  2ee0: v_mul_legacy_f32_e32 v19, 0x4019999a, v19            ; 0x4019999a=2.4f
  2ee8: v_exp_f32_e32 v8, v8
  2eec: v_cndmask_b32_e32 v4, v7, v20, vcc_lo
  2ef0: v_cmp_ge_f32_e32 vcc_lo, 0x3d25aee6, v5              ; 0x3d25aee6=0.04045f
  2ef8: v_exp_f32_e32 v34, v19
  2efc: v_and_b32_e32 v20, 31, v25
  2f00: v_cndmask_b32_e32 v5, v8, v29, vcc_lo
  2f04: v_cmp_ge_f32_e32 vcc_lo, 0x3d25aee6, v6              ; 0x3d25aee6=0.04045f
  2f0c: v_sub_f32_e32 v8, v22, v5
  2f10: v_cndmask_b32_e32 v6, v34, v31, vcc_lo
  2f14: v_sub_f32_e32 v34, v23, v4
  2f18: v_fmac_f32_e32 v5, v8, v3
  2f1c: v_sub_f32_e32 v21, v21, v6
  2f20: v_fmac_f32_e32 v4, v34, v3
  2f24: v_log_f32_e32 v8, v5
  2f28: v_fmac_f32_e32 v6, v21, v3
  2f2c: v_cmp_ge_f32_e32 vcc_lo, 0x3b4d2e1c, v4              ; 0x3b4d2e1c=0.0031308f
  2f34: v_mul_legacy_f32_e32 v22, 0x414eb852, v5             ; 0x414eb852=12.92f
  2f3c: v_log_f32_e32 v7, v4
  2f40: v_mul_legacy_f32_e32 v23, 0x414eb852, v6             ; 0x414eb852=12.92f
  2f48: v_log_f32_e32 v19, v6
  2f4c: v_mul_legacy_f32_e32 v8, 0x3ed55555, v8              ; 0x3ed55555=0.4166667f
  2f54: v_mul_legacy_f32_e32 v7, 0x3ed55555, v7              ; 0x3ed55555=0.4166667f
  2f5c: v_exp_f32_e32 v8, v8
  2f60: v_mul_legacy_f32_e32 v19, 0x3ed55555, v19            ; 0x3ed55555=0.4166667f
  2f68: v_exp_f32_e32 v21, v7
  2f6c: v_cvt_f32_ubyte0_e32 v7, v20
  2f70: v_mul_legacy_f32_e32 v20, 0x414eb852, v4             ; 0x414eb852=12.92f
  2f78: v_exp_f32_e32 v19, v19
  2f7c: v_fma_f32 v8, 0x3f870a3d, v8, s16                    ; 0x3f870a3d=1.055f
  2f88: v_mul_legacy_f32_e32 v7, 0x3b808081, v7              ; 0x3b808081=0.003921569f
  2f90: v_fma_f32 v21, 0x3f870a3d, v21, s16                  ; 0x3f870a3d=1.055f
  2f9c: v_cndmask_b32_e32 v4, v21, v20, vcc_lo
  2fa0: v_cmp_ge_f32_e32 vcc_lo, 0x3b4d2e1c, v5              ; 0x3b4d2e1c=0.0031308f
  2fa8: v_fma_f32 v34, 0x3f870a3d, v19, s16                  ; 0x3f870a3d=1.055f
  2fb4: v_cndmask_b32_e32 v5, v8, v22, vcc_lo
  2fb8: v_cmp_ge_f32_e32 vcc_lo, 0x3b4d2e1c, v6              ; 0x3b4d2e1c=0.0031308f
  2fc0: v_cndmask_b32_e32 v6, v34, v23, vcc_lo
  2fc4: image_store v[4:7], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  2fcc: s_waitcnt lgkmcnt(0)
  2fd0: image_load v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  2fd8: s_load_dwordx8 s[16:23], s[84:85], 0xc0
  2fe0: v_nop
  2fe4: s_load_dwordx8 s[8:15], s[84:85], 0xe0
  2fec: s_waitcnt lgkmcnt(0)
  2ff0: image_load v[19:22], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  2ff8: image_load v23, v[0:1], s[8:15] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  3000: s_waitcnt vmcnt(2)
  3004: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  300c: v_mul_legacy_f32_e32 v6, 0x437f0000, v6              ; 0x437f0000=255f
  3014: v_mul_legacy_f32_e32 v7, 0x437f0000, v7              ; 0x437f0000=255f
  301c: v_cvt_u32_f32_e32 v5, v5
  3020: v_cvt_u32_f32_e32 v6, v6
  3024: v_cvt_u32_f32_e32 v7, v7
  3028: v_lshl_or_b32 v5, v6, 8, v5
  3030: v_lshl_or_b32 v6, v7, 16, v5
  3038: v_and_b32_e32 v5, 0xfff, v5
  3040: v_bfe_u32 v6, v6, 12, 12
  3048: v_cvt_f32_u32_e32 v5, v5
  304c: s_waitcnt vmcnt(1)
  3050: v_sub_f32_e32 v31, 1.0, v22
  3054: v_cvt_f32_u32_e32 v6, v6
  3058: v_fma_f32 v5, 0x3a000801, v5, -1.0                   ; 0x3a000801=0.0004884005f
  3064: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  3070: v_sub_f32_e64 v7, 1.0, |v5|
  3078: v_cmp_le_f32_e32 vcc_lo, 0, v6
  307c: v_sub_f32_e64 v7, v7, |v6|
  3084: v_max_f32_e64 v8, -v7, -v7 clamp
  308c: v_cndmask_b32_e64 v29, v8, -v8, vcc_lo
  3094: v_cmp_le_f32_e32 vcc_lo, 0, v5
  3098: v_add_f32_e32 v29, v29, v6
  309c: v_cndmask_b32_e64 v8, v8, -v8, vcc_lo
  30a4: v_mul_legacy_f32_e32 v6, v29, v29
  30a8: v_add_f32_e32 v5, v8, v5
  30ac: v_fmac_f32_e32 v6, v5, v5
  30b0: v_fmac_f32_e32 v6, v7, v7
  30b4: v_rsq_f32_e32 v8, v6
  30b8: v_mul_legacy_f32_e32 v34, v8, v7
  30bc: v_mul_legacy_f32_e32 v33, v5, v8
  30c0: v_mul_legacy_f32_e32 v35, v29, v8
  30c4: s_waitcnt vmcnt(0)
  30c8: v_sub_f32_e32 v7, 1.0, v23
  30cc: v_cmpx_lt_f32_e32 0, v31
  30d0: s_cbranch_execz 16                                   ; -> L_3114
  30d4: v_fma_f32 v20, v20, 2.0, -1.0
  30dc: v_fma_f32 v19, v19, 2.0, -1.0
  30e4: v_fma_f32 v21, v21, 2.0, -1.0
  30ec: v_fmac_f32_e32 v20, v35, v22
  30f0: v_fmac_f32_e32 v19, v33, v22
  30f4: v_fmac_f32_e32 v21, v22, v34
  30f8: v_mul_legacy_f32_e32 v6, v20, v20
  30fc: v_fmac_f32_e32 v6, v19, v19
  3100: v_fmac_f32_e32 v6, v21, v21
  3104: v_rsq_f32_e32 v6, v6
  3108: v_mul_legacy_f32_e32 v33, v6, v19
  310c: v_mul_legacy_f32_e32 v35, v6, v20
  3110: v_mul_legacy_f32_e32 v34, v6, v21
L_3114:
  3114: s_mov_b32 exec_lo, s24
  3118: v_sub_f32_e32 v21, v17, v35
  311c: v_sub_f32_e32 v20, v18, v33
  3120: v_sub_f32_e32 v16, v16, v34
  3124: s_mov_b32 s24, 0x44fff000                            ; 0x44fff000=2047.5f
  312c: v_mov_b32_e32 v17, 0.5
  3130: v_fmac_f32_e32 v35, v21, v3
  3134: v_fmac_f32_e32 v33, v20, v3
  3138: v_fmac_f32_e32 v34, v16, v3
  313c: v_mov_b32_e32 v18, 0.5
  3140: v_mov_b32_e32 v19, 1.0
  3144: v_mul_legacy_f32_e32 v23, v35, v35
  3148: v_fmac_f32_e32 v23, v33, v33
  314c: v_fmac_f32_e32 v23, v34, v34
  3150: v_rsq_f32_e32 v16, v23
  3154: v_mul_legacy_f32_e32 v5, v35, v16
  3158: v_mul_legacy_f32_e32 v6, v16, v33
  315c: v_mul_legacy_f32_e32 v31, v34, v16
  3160: v_add_f32_e64 v16, |v5|, |v6|
  3168: v_add_f32_e64 v16, v16, |v31|
  3170: v_rcp_f32_e32 v16, v16
  3174: v_mul_legacy_f32_e32 v21, v6, v16
  3178: v_mul_legacy_f32_e64 v20, v31, -v16 clamp
  3180: v_mul_legacy_f32_e32 v22, v5, v16
  3184: v_cmp_le_f32_e32 vcc_lo, 0, v21
  3188: v_cndmask_b32_e64 v21, -v20, v20, vcc_lo
  3190: v_cmp_le_f32_e32 vcc_lo, 0, v22
  3194: v_sub_f32_e64 v22, 1.0, v26 clamp
  319c: v_fmac_f32_e32 v21, v6, v16
  31a0: v_cndmask_b32_e64 v23, -v20, v20, vcc_lo
  31a8: v_sub_f32_e32 v26, v22, v4
  31ac: v_fma_f32 v21, 0x44fff000, v21, s24                  ; 0x44fff000=2047.5f
  31b8: v_fmac_f32_e32 v23, v5, v16
  31bc: v_mov_b32_e32 v16, 0.5
  31c0: v_cvt_u32_f32_e32 v21, v21
  31c4: v_fma_f32 v20, 0x44fff000, v23, s24                  ; 0x44fff000=2047.5f
  31d0: v_cvt_u32_f32_e32 v20, v20
  31d4: v_lshl_or_b32 v23, v20, 12, v21
  31dc: v_cvt_f32_ubyte0_e32 v21, v21
  31e0: v_fma_f32 v20, v26, v3, v4
  31e8: v_cvt_f32_ubyte1_e32 v22, v23
  31ec: v_cvt_f32_ubyte2_e32 v4, v23
  31f0: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  31f8: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  3200: v_mul_legacy_f32_e32 v23, 0x3b808081, v4             ; 0x3b808081=0.003921569f
  3208: v_sub_f32_e32 v4, 1.0, v3
  320c: image_store v[20:23], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3214: image_store v[16:19], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  321c: v_nop
  3220: s_mov_b32 s16, 0x3d3e4dd8                            ; 0x3d3e4dd8=0.04646096f
  3228: v_fma_f32 v19, -v7, v4, 1.0
  3230: v_fma_f32 v21, v28, s16, 0xbd23d70a                  ; 0xbd23d70a=-0.04f
  323c: v_mov_b32_e32 v16, 0
  3240: v_mov_b32_e32 v17, 0
  3244: v_mov_b32_e32 v18, 0
  3248: s_load_dwordx8 s[0:7], s[84:85], 0x100
  3250: v_fma_f32 v4, -v3, v21, 0x3f75c28f                   ; 0x3f75c28f=0.96f
  325c: v_cvt_f32_ubyte1_e32 v20, v2
  3260: v_cvt_f32_ubyte0_e32 v2, v2
  3264: image_store v[16:19], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  326c: v_mul_legacy_f32_e32 v19, v3, v12
  3270: v_sqrt_f32_e32 v4, v4
  3274: v_mul_legacy_f32_e32 v29, 0x3b808081, v20            ; 0x3b808081=0.003921569f
  327c: v_mul_legacy_f32_e32 v28, 0x3b808081, v2             ; 0x3b808081=0.003921569f
  3284: v_bfi_b32 v2, 0x80000000, 0, 0                       ; 0x80000000=-0f
  3290: v_mul_legacy_f32_e32 v2, 0.5, v2
  3294: v_sub_f32_e32 v3, 1.0, v4
  3298: v_add_f32_e32 v2, 0.5, v2
  329c: v_sqrt_f32_e32 v16, v3
  32a0: v_max_f32_e64 v2, v2, v2 clamp
  32a8: v_mov_b32_e32 v26, v2
  32ac: v_mov_b32_e32 v18, v16
  32b0: v_mov_b32_e32 v17, v16
  32b4: s_waitcnt lgkmcnt(0)
  32b8: image_store v[16:19], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  32c0: v_nop
  32c4: s_load_dwordx8 s[0:7], s[84:85], 0x120
  32cc: s_waitcnt lgkmcnt(0)
  32d0: image_store v[26:29], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  32d8: v_cmpx_eq_u32_e32 6, v25
  32dc: s_cbranch_execz 85                                   ; -> L_3434
  32e0: v_cmp_le_f32_e32 vcc_lo, 0, v31
  32e4: v_mul_legacy_f32_e32 v3, v11, v11
  32e8: v_cndmask_b32_e64 v2, -1.0, 1.0, vcc_lo
  32f0: v_fmac_f32_e32 v3, v10, v10
  32f4: v_add_f32_e32 v4, v2, v31
  32f8: v_fmac_f32_e32 v3, v9, v9
  32fc: v_mul_legacy_f32_e32 v8, v2, v6
  3300: v_rcp_f32_e32 v4, v4
  3304: v_rsq_f32_e32 v16, v3
  3308: v_mul_legacy_f32_e32 v7, v4, v5
  330c: v_mul_legacy_f32_e32 v12, v7, v6
  3310: v_fma_f32 v7, v7, v5, -v2
  3318: v_mul_legacy_f32_e32 v17, v16, v11
  331c: v_mul_legacy_f32_e32 v6, v8, v6
  3320: v_mul_legacy_f32_e32 v21, v16, v10
  3324: v_mul_legacy_f32_e32 v2, v12, v2
  3328: v_mul_legacy_f32_e32 v3, v16, v9
  332c: v_mul_legacy_f32_e32 v7, v17, v7
  3330: v_fma_f32 v4, v6, v4, -1.0
  3338: v_add_f32_e64 v6, |v14|, |v13|
  3340: v_mul_legacy_f32_e32 v2, v17, v2
  3344: v_fmac_f32_e32 v7, v21, v12
  3348: v_fmac_f32_e32 v2, v21, v4
  334c: v_add_f32_e64 v4, v6, |v15|
  3354: v_fmac_f32_e32 v7, v3, v5
  3358: v_fmac_f32_e32 v2, v3, v8
  335c: v_rcp_f32_e32 v4, v4
  3360: v_cmp_gt_f32_e32 vcc_lo, 0, v7
  3364: v_max_f32_e64 v3, v24, v24 clamp
  336c: v_cmp_lt_f32_e64 s0, |v7|, |v2|
  3374: v_cndmask_b32_e64 v5, 0, 4, vcc_lo
  337c: v_cmp_gt_f32_e32 vcc_lo, 0, v2
  3380: v_fma_f32 v3, 0x41700000, v3, 0.5                    ; 0x41700000=15f
  338c: v_cndmask_b32_e64 v6, 0, 1, s0
  3394: v_mul_legacy_f32_e64 v9, v15, -v4 clamp
  339c: v_mul_legacy_f32_e32 v10, v14, v4
  33a0: v_cndmask_b32_e64 v8, 0, 2, vcc_lo
  33a8: v_cmp_ne_u32_e32 vcc_lo, 0, v30
  33ac: v_cvt_u32_f32_e32 v3, v3
  33b0: s_load_dwordx8 s[0:7], s[84:85], 0x140
  33b8: v_min_f32_e64 v2, |v7|, |v2|
  33c0: v_or3_b32 v5, v8, v5, v6
  33c8: v_mul_legacy_f32_e32 v8, v13, v4
  33cc: v_cndmask_b32_e64 v6, 0, 0x80, vcc_lo
  33d8: v_mul_legacy_f32_e32 v2, 0x3fb504f3, v2              ; 0x3fb504f3=1.414214f
  33e0: v_lshlrev_b32_e32 v5, 4, v5
  33e4: v_cmp_le_f32_e32 vcc_lo, 0, v8
  33e8: v_or3_b32 v3, v5, v6, v3
  33f0: v_cndmask_b32_e64 v11, -v9, v9, vcc_lo
  33f8: v_cmp_le_f32_e32 vcc_lo, 0, v10
  33fc: v_cvt_f32_u32_e32 v3, v3
  3400: v_fmac_f32_e32 v11, v13, v4
  3404: v_cndmask_b32_e64 v5, -v9, v9, vcc_lo
  340c: v_mul_legacy_f32_e32 v3, 0x3b808081, v3              ; 0x3b808081=0.003921569f
  3414: v_fmac_f32_e32 v5, v14, v4
  3418: v_fma_f32 v4, v11, 0.5, 0.5
  3420: v_fma_f32 v5, v5, 0.5, 0.5
  3428: s_waitcnt lgkmcnt(0)
  342c: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3434:
  3434: s_endpgm
