; ============================================================================
; SHADER: water_underwater_mask:CS_ClassifyTiles_ea3c29aa_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x758 (1520B, header) | INSNS: 290 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 88 stride=44 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=  9 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 10 stride=4 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 16 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 15 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=19 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=61 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=45 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=43 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=88 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x018
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s12, s5
  0008: s_mov_b32 s13, 0
  000c: v_lshl_add_u32 v0, s6, 5, v0
  0014: s_load_dwordx4 s[8:11], s[12:13], 96
  001c: s_waitcnt lgkmcnt(0)
  0020: s_buffer_load_dwordx4 s[0:3], s[8:11], null
  0028: s_waitcnt lgkmcnt(0)
  002c: s_mul_i32 s3, s3, s2
  0030: v_cmpx_gt_u32_e32 s3, v0
  0034: s_cbranch_execz 0x16d                                ; -> L_05ec
  0038: v_cvt_f32_u32_e32 v1, s2
  003c: s_sub_i32 s4, 0, s2
  0040: s_buffer_load_dwordx4 s[20:23], s[8:11], 16
  0048: s_load_dwordx4 s[16:19], s[12:13], 64
  0050: s_load_dwordx4 s[8:11], s[12:13], 0x80
  0058: v_rcp_iflag_f32_e32 v1, v1
  005c: s_load_dwordx4 s[28:31], s[12:13], null
  0064: s_load_dwordx4 s[24:27], s[12:13], 32
  006c: v_mul_legacy_f32_e32 v1, 0x4f7ffffe, v1
  0074: v_cvt_u32_f32_e32 v1, v1
  0078: v_readfirstlane_b32 s3, v1
  007c: s_mul_i32 s4, s4, s3
  0080: s_mul_hi_u32 s4, s3, s4
  0084: s_add_i32 s3, s3, s4
  0088: v_mul_hi_u32 v1, v0, s3
  0090: v_mul_lo_u32 v2, v1, s2
  0098: v_sub_nc_u32_e32 v0, v0, v2
  009c: v_add_nc_u32_e32 v2, 1, v1
  00a0: v_cmp_le_u32_e32 vcc_lo, s2, v0
  00a4: v_subrev_nc_u32_e32 v3, s2, v0
  00a8: v_cndmask_b32_e32 v1, v1, v2, vcc_lo
  00ac: v_cndmask_b32_e32 v0, v0, v3, vcc_lo
  00b0: v_add_nc_u32_e32 v3, 1, v1
  00b4: v_cmp_le_u32_e32 vcc_lo, s2, v0
  00b8: v_subrev_nc_u32_e32 v2, s2, v0
  00bc: v_cndmask_b32_e32 v1, v1, v3, vcc_lo
  00c0: v_cndmask_b32_e32 v0, v0, v2, vcc_lo
  00c4: s_waitcnt lgkmcnt(0)
  00c8: v_cvt_f32_u32_e32 v2, s21
  00cc: v_cvt_f32_u32_e32 v3, s20
  00d0: s_buffer_load_dwordx2 s[20:21], s[28:31], 12
  00d8: v_add_nc_u32_e32 v1, s1, v1
  00dc: v_add_nc_u32_e32 v0, s0, v0
  00e0: s_buffer_load_dwordx8 s[0:7], s[8:11], 32
  00e8: v_rcp_iflag_f32_e32 v2, v2
  00ec: v_rcp_iflag_f32_e32 v3, v3
  00f0: v_lshlrev_b32_e32 v4, 4, v1
  00f4: v_lshlrev_b32_e32 v5, 4, v0
  00f8: v_or_b32_e32 v7, 15, v4
  00fc: v_or_b32_e32 v6, 15, v5
  0100: v_cvt_f32_u32_e32 v4, v4
  0104: v_cvt_f32_u32_e32 v5, v5
  0108: v_cvt_f32_u32_e32 v7, v7
  010c: v_cvt_f32_u32_e32 v6, v6
  0110: v_mul_legacy_f32_e32 v4, v4, v2
  0114: v_mul_legacy_f32_e32 v5, v5, v3
  0118: v_mul_legacy_f32_e32 v2, v7, v2
  011c: v_mul_legacy_f32_e32 v3, v6, v3
  0120: v_fma_f32 v6, v4, -2.0, 1.0
  0128: v_fma_f32 v13, v5, 2.0, -1.0
  0130: v_fma_f32 v7, v2, -2.0, 1.0
  0138: v_fma_f32 v5, v3, 2.0, -1.0
  0140: s_waitcnt lgkmcnt(0)
  0144: v_mul_legacy_f32_e32 v8, s1, v6
  0148: v_mul_legacy_f32_e32 v3, s1, v7
  014c: v_fma_f32 v2, s0, v13, v8
  0154: v_fmac_f32_e32 v8, s0, v5
  0158: v_fma_f32 v9, s0, v5, v3
  0160: v_fmac_f32_e32 v3, s0, v13
  0164: v_add_f32_e32 v2, s2, v2
  0168: v_add_f32_e32 v8, s2, v8
  016c: v_add_f32_e32 v9, s2, v9
  0170: v_add_f32_e32 v3, s2, v3
  0174: v_fma_f32 v2, s7, v2, s6
  017c: v_fma_f32 v8, s7, v8, s6
  0184: v_fma_f32 v3, s7, v3, s6
  018c: v_max3_f32 v10, v8, v2, 0xff7fffff
  0198: v_min3_f32 v2, v8, v2, 0x7f7fffff
  01a4: v_fma_f32 v8, s7, v9, s6
  01ac: v_min3_f32 v2, v3, v8, v2
  01b4: v_max3_f32 v3, v3, v8, v10
  01bc: v_mov_b32_e32 v8, 0
  01c0: v_cmp_lt_f32_e64 s0, s21, v2
  01c8: v_cmp_gt_f32_e32 vcc_lo, s20, v3
  01cc: s_or_b32 s0, s0, vcc_lo
  01d0: s_xor_b32 s0, s0, -1
  01d4: s_and_saveexec_b32 s6, s0
  01d8: s_cbranch_execz 0xf4                                 ; -> L_05ac
  01dc: v_mov_b32_e32 v10, -1
  01e0: v_mov_b32_e32 v8, 0
  01e4: s_cmp_lg_u32 s23, 0
  01e8: s_cbranch_scc1 0xc1                                  ; -> L_04f0
  01ec: s_buffer_load_dwordx8 s[8:15], s[8:11], null
  01f4: s_waitcnt lgkmcnt(0)
  01f8: s_buffer_load_dword s11, s[28:31], null
  0200: v_mul_legacy_f32_e32 v8, s9, v6
  0204: v_mul_legacy_f32_e32 v6, s13, v6
  0208: v_mul_legacy_f32_e32 v15, s9, v7
  020c: v_mul_legacy_f32_e32 v7, s13, v7
  0210: s_waitcnt lgkmcnt(0)
  0214: s_cmp_eq_u32 s11, 0
  0218: v_fma_f32 v10, s8, v13, v8
  0220: v_fma_f32 v11, s12, v13, v6
  0228: v_fmac_f32_e32 v6, s12, v5
  022c: v_fmac_f32_e32 v8, s8, v5
  0230: v_fma_f32 v12, s8, v5, v15
  0238: v_fma_f32 v5, s12, v5, v7
  0240: v_add_f32_e32 v4, s10, v10
  0244: v_add_f32_e32 v10, s14, v11
  0248: v_fmac_f32_e32 v7, s12, v13
  024c: v_fmac_f32_e32 v15, s8, v13
  0250: v_add_f32_e32 v6, s14, v6
  0254: v_add_f32_e32 v5, s14, v5
  0258: v_add_f32_e32 v8, s10, v8
  025c: v_add_f32_e32 v7, s14, v7
  0260: v_add_f32_e32 v9, s10, v15
  0264: v_fma_f32 v10, s7, v10, s5
  026c: v_fma_f32 v15, s7, v6, s5
  0274: v_add_f32_e32 v11, s10, v12
  0278: v_fma_f32 v19, s7, v8, s4
  0280: v_fma_f32 v4, s7, v4, s4
  0288: v_fma_f32 v5, s7, v5, s5
  0290: v_fma_f32 v7, s7, v7, s5
  0298: v_min3_f32 v12, v15, v10, 0x7f7fffff
  02a4: v_max3_f32 v6, v15, v10, 0xff7fffff
  02b0: v_fma_f32 v11, s7, v11, s4
  02b8: v_fma_f32 v8, s7, v9, s4
  02c0: v_min3_f32 v10, v19, v4, 0x7f7fffff
  02cc: v_max3_f32 v13, v19, v4, 0xff7fffff
  02d8: v_min3_f32 v4, v7, v5, v12
  02e0: v_max3_f32 v7, v7, v5, v6
  02e8: v_mov_b32_e32 v19, 1
  02ec: v_min3_f32 v5, v8, v11, v10
  02f4: v_max3_f32 v6, v8, v11, v13
  02fc: s_cselect_b32 s7, exec_lo, 0
  0300: v_sub_f32_e32 v7, v7, v4
  0304: v_mov_b32_e32 v9, v19
  0308: s_mov_b32 s10, 0
  030c: s_nop 0
L_0310:
  0310: v_mov_b32_e32 v12, 0
  0314: s_and_b32 vcc_lo, exec_lo, s7
  0318: s_cbranch_vccnz 49                                   ; -> L_03e0
  031c: s_nop 0
  0320: s_lshr_b32 s0, s10, 1
  0324: s_mov_b32 s8, exec_lo
  0328: s_and_b32 s0, 1, s0
  032c: s_mov_b32 s9, exec_lo
  0330: s_cmp_eq_u32 s0, 1
  0334: s_mov_b32 s12, 0
  0338: s_cselect_b32 s0, exec_lo, 0
  033c: v_cndmask_b32_e64 v10, 0, v7, s0
  0344: v_add_f32_e32 v10, v10, v4
L_0348:
  0348: s_add_i32 s12, s12, 1
  034c: s_mul_i32 s4, s12, 44
  0350: s_add_i32 s0, s4, 20
  0354: s_add_i32 s4, s4, 36
  0358: s_buffer_load_dwordx4 s[0:3], s[28:31], s0
  0360: s_buffer_load_dwordx2 s[4:5], s[28:31], s4
  0368: s_waitcnt lgkmcnt(0)
  036c: v_fma_mix_f32 v11, s0, v10, s1 op_sel_hi:[1,0,0]
  0374: v_fma_mix_f32 v12, s2, v10, s3 op_sel_hi:[1,0,0]
  037c: v_fma_mix_f32 v15, s4, v10, s5 op_sel_hi:[1,0,0]
  0384: v_fma_mix_f32 v11, s0, v5, v11 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  038c: v_fma_mix_f32 v12, s2, v5, v12 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0394: v_fma_mix_f32 v13, s4, v5, v15 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  039c: s_mov_b32 s0, exec_lo
  03a0: v_and_b32_e32 v11, v12, v11
  03a4: v_and_b32_e32 v11, v11, v13
  03a8: v_cmpx_gt_i32_e32 0, v11
  03ac: s_nop 0
  03b0: v_mov_b32_e32 v12, 1
  03b4: s_andn2_b32 s9, s9, exec_lo
  03b8: s_cbranch_scc0 7                                     ; -> L_03d8
  03bc: s_nop 0
  03c0: s_and_b32 exec_lo, s0, s9
  03c4: s_cmp_ge_u32 s12, s11
  03c8: s_cbranch_scc0 -33                                   ; -> L_0348
  03cc: s_nop 0
  03d0: v_mov_b32_e32 v12, 0
  03d4: s_nop 0
L_03d8:
  03d8: s_mov_b32 exec_lo, s8
  03dc: s_nop 0
L_03e0:
  03e0: v_not_b32_e32 v10, v12
  03e4: v_mov_b32_e32 v11, 0
  03e8: v_and_b32_e32 v8, v12, v19
  03ec: s_andn2_b32 vcc_lo, exec_lo, s7
  03f0: s_add_i32 s8, s10, 1
  03f4: v_and_b32_e32 v9, v9, v10
  03f8: s_cbranch_vccz 49                                    ; -> L_04c0
  03fc: s_nop 0
  0400: s_lshr_b32 s0, s8, 1
  0404: s_mov_b32 s9, exec_lo
  0408: s_and_b32 s0, 1, s0
  040c: s_mov_b32 s10, exec_lo
  0410: s_cmp_eq_u32 s0, 1
  0414: s_mov_b32 s12, 0
  0418: s_cselect_b32 s0, exec_lo, 0
  041c: v_cndmask_b32_e64 v10, 0, v7, s0
  0424: v_add_f32_e32 v10, v10, v4
L_0428:
  0428: s_add_i32 s12, s12, 1
  042c: s_mul_i32 s4, s12, 44
  0430: s_add_i32 s0, s4, 20
  0434: s_add_i32 s4, s4, 36
  0438: s_buffer_load_dwordx4 s[0:3], s[28:31], s0
  0440: s_buffer_load_dwordx2 s[4:5], s[28:31], s4
  0448: s_waitcnt lgkmcnt(0)
  044c: v_fma_mix_f32 v11, s0, v10, s1 op_sel_hi:[1,0,0]
  0454: v_fma_mix_f32 v12, s2, v10, s3 op_sel_hi:[1,0,0]
  045c: v_fma_mix_f32 v13, s4, v10, s5 op_sel_hi:[1,0,0]
  0464: v_fma_mix_f32 v11, s0, v6, v11 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  046c: v_fma_mix_f32 v12, s2, v6, v12 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0474: v_fma_mix_f32 v13, s4, v6, v13 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  047c: s_mov_b32 s0, exec_lo
  0480: v_and_b32_e32 v11, v12, v11
  0484: v_and_b32_e32 v11, v11, v13
  0488: v_cmpx_gt_i32_e32 0, v11
  048c: s_nop 0
  0490: v_mov_b32_e32 v11, 1
  0494: s_andn2_b32 s10, s10, exec_lo
  0498: s_cbranch_scc0 7                                     ; -> L_04b8
  049c: s_nop 0
  04a0: s_and_b32 exec_lo, s0, s10
  04a4: s_cmp_ge_u32 s12, s11
  04a8: s_cbranch_scc0 -33                                   ; -> L_0428
  04ac: s_nop 0
  04b0: v_mov_b32_e32 v11, 0
  04b4: s_nop 0
L_04b8:
  04b8: s_mov_b32 exec_lo, s9
  04bc: s_nop 0
L_04c0:
  04c0: v_not_b32_e32 v10, v11
  04c4: v_and_b32_e32 v19, v11, v8
  04c8: s_add_i32 s10, s8, 1
  04cc: s_cmp_eq_u32 s10, 8
  04d0: v_and_b32_e32 v9, v9, v10
  04d4: s_cbranch_scc0 -114                                  ; -> L_0310
  04d8: v_cmp_ne_u32_e32 vcc_lo, 0, v19
  04dc: v_cndmask_b32_e64 v10, 0, -1, vcc_lo
  04e4: v_cmp_ne_u32_e32 vcc_lo, 0, v9
  04e8: v_cndmask_b32_e64 v8, 0, 1, vcc_lo
L_04f0:
  04f0: s_mov_b32 s1, exec_lo
  04f4: v_cmpx_eq_u32_e32 -1, v10
  04f8: s_cbranch_execz 40                                   ; -> L_059c
  04fc: s_buffer_load_dword s2, s[28:31], 24
  0504: v_mov_b32_e32 v4, 0
  0508: v_mov_b32_e32 v5, 1
  050c: s_mov_b32 s3, exec_lo
  0510: v_cmpx_ge_f32_e32 s21, v3
  0514: s_cbranch_execz 18                                   ; -> L_0560
  0518: s_buffer_load_dword s0, s[28:31], 8
  0520: v_mov_b32_e32 v5, 2
  0524: s_mov_b32 s4, exec_lo
  0528: v_mov_b32_e32 v4, v5
  052c: s_waitcnt lgkmcnt(0)
  0530: v_cmpx_ge_f32_e32 s0, v3
  0534: v_cmp_lt_f32_e64 s0, s20, v3
  053c: v_cmp_lt_f32_e32 vcc_lo, s2, v3
  0540: v_cndmask_b32_e64 v5, 16, 8, s0
  0548: v_cndmask_b32_e64 v3, 0, 2, s0
  0550: v_cndmask_b32_e64 v5, v5, 4, vcc_lo
  0558: v_cndmask_b32_e64 v4, v3, 1, vcc_lo
L_0560:
  0560: s_mov_b32 exec_lo, s3
  0564: s_buffer_load_dword s3, s[28:31], 8
  056c: v_mov_b32_e32 v3, 2
  0570: s_mov_b32 s0, exec_lo
  0574: s_waitcnt lgkmcnt(0)
  0578: v_cmpx_ge_f32_e32 s3, v2
  057c: v_cmp_lt_f32_e32 vcc_lo, s20, v2
  0580: v_cndmask_b32_e64 v3, 16, 8, vcc_lo
  0588: v_cmp_ge_f32_e32 vcc_lo, s2, v2
  058c: v_cndmask_b32_e32 v3, 4, v3, vcc_lo
  0590: s_mov_b32 exec_lo, s0
  0594: v_cmp_eq_u32_e32 vcc_lo, v5, v3
  0598: v_cndmask_b32_e32 v8, 2, v4, vcc_lo
L_059c:
  059c: s_andn2_b32 exec_lo, s1, exec_lo
  05a0: v_cmp_ne_u32_e32 vcc_lo, 0, v8
  05a4: v_cndmask_b32_e64 v8, 2, 0, vcc_lo
L_05ac:
  05ac: s_mov_b32 exec_lo, s6
  05b0: v_mov_b32_e32 v4, 1
  05b4: v_lshlrev_b32_e32 v2, 6, v8
  05b8: v_mul_lo_u32 v5, s22, v8
  05c0: v_lshl_or_b32 v0, v1, 16, v0
  05c8: buffer_atomic_add v4, v2, s[24:27], 0 offen glc
  05d0: v_mov_b32_e32 v2, v0
  05d4: v_mov_b32_e32 v1, v0
  05d8: v_mov_b32_e32 v3, v0
  05dc: s_waitcnt vmcnt(0)
  05e0: v_add_nc_u32_e32 v4, v5, v4
  05e4: buffer_store_format_xyzw v[0:3], v4, s[16:19], 0 idxen
L_05ec:
  05ec: s_endpgm
