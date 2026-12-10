; ============================================================================
; SHADER: bvh_skinning:CSComputeSkinningDefault_1c34db0a_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x1dc0 (7256B, header) | INSNS: 1413 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (6 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  5 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x070 (112) reg=117 stride=176 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg= 11 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=  8 stride=12 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=  9 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=106 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=107 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=120 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=118 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=68 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=10 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=102 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=14 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=121 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=94 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=93 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=21 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=103 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x038
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s10..s10 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s20, s5
  0018: s_mov_b32 s5, 0
  001c: s_mov_b32 s2, s11
  0020: s_load_dwordx4 s[16:19], s[4:5], 0x1c0
  0028: v_lshl_add_u32 v1, s2, 5, v0
  0030: v_mov_b32_e32 v22, -1
  0034: s_mov_b32 s13, 0
  0038: s_mov_b32 s11, 0
  003c: s_cmp_eq_u32 s7, 0
  0040: s_cbranch_scc1 27                                    ; -> L_00b0
  0044: s_mov_b32 s2, exec_lo
  0048: s_mov_b32 s3, exec_lo
  004c: s_nop 0
L_0050:
  0050: s_add_i32 s12, s13, s6
  0054: s_mul_i32 s0, s12, 0xb0
  005c: v_mov_b32_e32 v22, s12
  0060: s_add_i32 s14, s0, 64
  0064: s_waitcnt lgkmcnt(0)
  0068: s_buffer_load_dwordx2 s[0:1], s[16:19], s14
  0070: s_waitcnt lgkmcnt(0)
  0074: s_add_i32 s1, s0, s1
  0078: v_cmp_le_u32_e32 vcc_lo, s0, v1
  007c: v_cmp_gt_u32_e64 s0, s1, v1
  0084: s_and_b32 s0, vcc_lo, s0
  0088: s_and_saveexec_b32 s0, s0
  008c: s_nop 0
  0090: s_andn2_b32 s3, s3, exec_lo
  0094: s_cbranch_scc0 5                                     ; -> L_00ac
  0098: s_and_b32 exec_lo, s0, s3
  009c: s_add_i32 s13, s13, 1
  00a0: s_cmp_ge_u32 s13, s7
  00a4: s_cbranch_scc0 -22                                   ; -> L_0050
  00a8: v_mov_b32_e32 v22, -1
L_00ac:
  00ac: s_mov_b32 exec_lo, s2
L_00b0:
  00b0: s_mov_b32 s21, 0
  00b4: v_cmpx_ne_u32_e32 -1, v22
  00b8: s_cbranch_execz 0x6e3                                ; -> L_1c48
  00bc: s_waitcnt lgkmcnt(0)
  00c0: s_nop 0
  00c4: s_nop 0
  00c8: buffer_load_dwordx2 v[13:14], v22, s[16:19], 0 idxen offset:56
  00d0: buffer_load_dword v0, v22, s[16:19], 0 idxen offset:76
  00d8: buffer_load_dword v2, v22, s[16:19], 0 idxen offset:64
  00e0: buffer_load_dword v5, v22, s[16:19], 0 idxen offset:72
  00e8: buffer_load_dwordx2 v[34:35], v22, s[16:19], 0 idxen offset:24
  00f0: buffer_load_dwordx2 v[3:4], v22, s[16:19], 0 idxen
  00f8: buffer_load_dwordx2 v[9:10], v22, s[16:19], 0 idxen offset:8
  0100: buffer_load_dwordx2 v[7:8], v22, s[16:19], 0 idxen offset:16
  0108: s_and_b32 s22, s8, 2
  010c: v_mov_b32_e32 v15, -1
  0110: s_cmp_eq_u32 s22, 0
  0114: s_cselect_b32 s8, exec_lo, 0
  0118: s_and_b32 vcc_lo, exec_lo, s8
  011c: s_waitcnt vmcnt(7)
  0120: v_and_b32_e32 v6, 0xffffff, v14
  0128: s_waitcnt vmcnt(6)
  012c: v_and_b32_e32 v11, 0xffffff, v0
  0134: s_waitcnt vmcnt(5)
  0138: v_sub_nc_u32_e32 v21, v1, v2
  013c: s_waitcnt vmcnt(4)
  0140: v_lshlrev_b32_e32 v18, 5, v5
  0144: v_lshrrev_b32_e32 v2, 24, v14
  0148: v_lshlrev_b32_e32 v0, 5, v6
  014c: v_add_nc_u32_e32 v1, v11, v1
  0150: s_cbranch_vccnz 4                                    ; -> L_0164
  0154: buffer_load_dword v5, v22, s[16:19], 0 idxen offset:96
  015c: s_waitcnt vmcnt(0)
  0160: v_cvt_u32_f32_e32 v15, v5
L_0164:
  0164: s_mov_b32 s6, exec_lo
  0168: s_waitcnt vmcnt(2)
  016c: v_cmpx_eq_u32_e32 12, v4
  0170: s_cbranch_execz 21                                   ; -> L_01c8
  0174: v_lshlrev_b32_e32 v4, 2, v21
  0178: s_mov_b32 s7, exec_lo
  017c: s_mov_b32 s12, exec_lo
  0180: v_lshl_add_u32 v4, v21, 3, v4
  0188: v_add_nc_u32_e32 v3, v4, v3
  018c: s_nop 0
L_0190:
  0190: v_readfirstlane_b32 s0, v18
  0194: v_cmpx_eq_u32_e32 s0, v18
  0198: s_load_dwordx4 s[0:3], s[10:11], s0
  01a0: s_waitcnt lgkmcnt(0)
  01a4: s_nop 0
  01a8: s_nop 0
  01ac: s_nop 0
  01b0: buffer_load_dwordx3 v[4:6], v3, s[0:3], 0 offen
  01b8: s_andn2_wrexec_b32 s12, s12
  01bc: s_cbranch_execnz -12                                 ; -> L_0190
  01c0: s_mov_b32 exec_lo, s7
  01c4: s_waitcnt vmcnt(0)
L_01c8:
  01c8: s_andn2_b32 exec_lo, s6, exec_lo
  01cc: s_cbranch_execz 72                                   ; -> L_02f0
  01d0: s_mov_b32 s7, exec_lo
  01d4: s_mov_b32 s12, exec_lo
L_01d8:
  01d8: v_readfirstlane_b32 s0, v18
  01dc: v_cmpx_eq_u32_e32 s0, v18
  01e0: s_load_dwordx4 s[0:3], s[10:11], s0
  01e8: s_waitcnt lgkmcnt(0)
  01ec: s_nop 0
  01f0: s_nop 0
  01f4: s_nop 0
  01f8: buffer_load_dwordx4 v[26:29], off, s[0:3], 0 offset:96
  0200: s_andn2_wrexec_b32 s12, s12
  0204: s_cbranch_execnz -12                                 ; -> L_01d8
  0208: s_mov_b32 exec_lo, s7
  020c: s_mov_b32 s7, exec_lo
  0210: s_mov_b32 s12, exec_lo
  0214: s_nop 0
L_0218:
  0218: v_readfirstlane_b32 s0, v18
  021c: v_cmpx_eq_u32_e32 s0, v18
  0220: s_load_dwordx4 s[0:3], s[10:11], s0
  0228: s_waitcnt lgkmcnt(0)
  022c: s_nop 0
  0230: s_nop 0
  0234: s_nop 0
  0238: buffer_load_dwordx3 v[31:33], off, s[0:3], 0 offset:112
  0240: s_andn2_wrexec_b32 s12, s12
  0244: s_cbranch_execnz -12                                 ; -> L_0218
  0248: s_mov_b32 exec_lo, s7
  024c: v_mul_lo_u32 v4, v21, v4
  0254: s_mov_b32 s7, exec_lo
  0258: s_mov_b32 s12, exec_lo
  025c: v_add_nc_u32_e32 v3, v4, v3
L_0260:
  0260: v_readfirstlane_b32 s0, v18
  0264: v_cmpx_eq_u32_e32 s0, v18
  0268: s_load_dwordx4 s[0:3], s[10:11], s0
  0270: s_waitcnt lgkmcnt(0)
  0274: s_nop 0
  0278: s_nop 0
  027c: s_nop 0
  0280: buffer_load_dwordx2 v[4:5], v3, s[0:3], 0 offen
  0288: s_andn2_wrexec_b32 s12, s12
  028c: s_cbranch_execnz -12                                 ; -> L_0260
  0290: s_mov_b32 exec_lo, s7
  0294: s_waitcnt vmcnt(0)
  0298: v_lshlrev_b32_e32 v3, 8, v5
  029c: v_lshrrev_b32_e32 v6, 8, v4
  02a0: v_cvt_f32_u32_sdwa v11, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  02a8: s_mov_b32 s0, exec_lo
  02ac: v_perm_b32 v3, v3, v4, 0xc060500
  02b8: v_cvt_f32_u32_e32 v4, v6
  02bc: v_cvt_f32_u32_e32 v14, v3
  02c0: v_fma_f32 v6, v4, v31, v26
  02c8: v_fma_f32 v4, v11, v33, v28
  02d0: v_fma_f32 v5, v14, v32, v27
  02d8: v_cmpx_ne_u32_e32 0, v29
  02dc: v_cmp_eq_u32_e32 vcc_lo, 1, v29
  02e0: v_cndmask_b32_e32 v3, v6, v5, vcc_lo
  02e4: v_cndmask_b32_e32 v5, v5, v4, vcc_lo
  02e8: v_cndmask_b32_e32 v6, v4, v6, vcc_lo
  02ec: v_mov_b32_e32 v4, v3
L_02f0:
  02f0: s_mov_b32 exec_lo, s6
  02f4: s_waitcnt vmcnt(1)
  02f8: v_mul_lo_u32 v3, v21, v10
  0300: s_waitcnt vmcnt(0)
  0304: v_cmp_eq_u32_e32 vcc_lo, 0, v8
  0308: s_mov_b32 s6, exec_lo
  030c: s_mov_b32 s7, exec_lo
  0310: v_add_nc_u32_e32 v9, v3, v9
  0314: s_nop 0
L_0318:
  0318: v_readfirstlane_b32 s0, v18
  031c: v_cmpx_eq_u32_e32 s0, v18
  0320: s_load_dwordx4 s[0:3], s[10:11], s0
  0328: s_waitcnt lgkmcnt(0)
  032c: s_nop 0
  0330: s_nop 0
  0334: s_nop 0
  0338: buffer_load_dword v3, v9, s[0:3], 0 offen
  0340: s_andn2_wrexec_b32 s7, s7
  0344: s_cbranch_execnz -12                                 ; -> L_0318
  0348: s_mov_b32 exec_lo, s6
  034c: s_and_saveexec_b32 s6, vcc_lo
  0350: s_cbranch_execz 0x91                                 ; -> L_0598
  0354: s_mov_b32 s0, exec_lo
  0358: s_waitcnt vmcnt(0)
  035c: v_cmpx_gt_i32_e32 0, v3
  0360: s_cbranch_execz 71                                   ; -> L_0480
  0364: v_and_b32_e32 v7, 0x3ff, v3
  036c: v_bfe_u32 v8, v3, 10, 10
  0374: s_mov_b32 s1, 0x3bc9422c                             ; 0x3bc9422c=0.006141922f
  037c: v_cvt_f32_u32_e32 v7, v7
  0380: v_cvt_f32_u32_e32 v8, v8
  0384: v_fma_f32 v7, 0x3b002008, v7, -1.0                   ; 0x3b002008=0.001955034f
  0390: v_fma_f32 v8, 0x3b002008, v8, -1.0                   ; 0x3b002008=0.001955034f
  039c: v_sub_f32_e64 v9, 1.0, |v7|
  03a4: v_cmp_le_f32_e32 vcc_lo, 0, v8
  03a8: v_sub_f32_e64 v9, v9, |v8|
  03b0: v_max_f32_e64 v10, -v9, -v9 clamp
  03b8: v_cndmask_b32_e64 v11, v10, -v10, vcc_lo
  03c0: v_cmp_le_f32_e32 vcc_lo, 0, v7
  03c4: v_add_f32_e32 v19, v11, v8
  03c8: v_cndmask_b32_e64 v10, v10, -v10, vcc_lo
  03d0: v_bfe_u32 v11, v3, 20, 10
  03d8: v_add_f32_e32 v7, v10, v7
  03dc: v_mul_legacy_f32_e32 v10, v19, v19
  03e0: v_cvt_f32_u32_e32 v11, v11
  03e4: v_fmac_f32_e32 v10, v7, v7
  03e8: v_fma_f32 v16, v11, s1, 0xc0490fdb                   ; 0xc0490fdb=-3.141593f
  03f4: v_fmac_f32_e32 v10, v9, v9
  03f8: v_mul_legacy_f32_e32 v11, 0.15915494, v16
  03fc: v_rsq_f32_e32 v12, v10
  0400: v_trunc_f32_e32 v17, v11
  0404: v_fma_f32 v8, v16, 0.15915494, -v17
  040c: v_mul_legacy_f32_e32 v10, v12, v9
  0410: v_mul_legacy_f32_e32 v11, v19, v12
  0414: v_sin_f32_e32 v16, v8
  0418: v_cmp_le_f32_e32 vcc_lo, 0, v10
  041c: v_cos_f32_e32 v20, v8
  0420: v_cndmask_b32_e64 v14, -1.0, 1.0, vcc_lo
  0428: v_fma_f32 v9, v12, v9, v14
  0430: v_mul_legacy_f32_e32 v12, v7, v12
  0434: v_rcp_f32_e32 v9, v9
  0438: v_mul_legacy_f32_e32 v17, v14, v12
  043c: v_mul_legacy_f32_e32 v29, v11, v9
  0440: v_mul_legacy_f32_e32 v23, v9, v12
  0444: v_fma_f32 v7, v29, v11, -v14
  044c: v_mul_legacy_f32_e32 v19, v29, v12
  0450: v_fma_f32 v23, v23, v17, -1.0
  0458: v_mul_legacy_f32_e32 v7, v7, v16
  045c: v_mul_legacy_f32_e32 v9, v19, v16
  0460: v_mul_legacy_f32_e32 v14, v14, v19
  0464: v_mul_legacy_f32_e32 v19, v11, v16
  0468: v_fma_f32 v9, v23, v20, -v9
  0470: v_fma_f32 v8, v14, v20, -v7
  0478: v_fma_f32 v7, v17, v20, -v19
L_0480:
  0480: s_andn2_b32 exec_lo, s0, exec_lo
  0484: s_cbranch_execz 62                                   ; -> L_0580
  0488: v_bfe_u32 v7, v3, 16, 7
  0490: v_cvt_f32_ubyte0_e32 v8, v3
  0494: v_bfe_u32 v9, v3, 23, 7
  049c: v_cvt_f32_ubyte1_e32 v10, v3
  04a0: v_cvt_f32_ubyte0_e32 v7, v7
  04a4: v_fma_f32 v8, 0x3c008081, v8, -1.0                   ; 0x3c008081=0.007843138f
  04b0: v_cvt_f32_ubyte0_e32 v9, v9
  04b4: v_fma_f32 v10, 0x3c008081, v10, -1.0                 ; 0x3c008081=0.007843138f
  04c0: v_fma_f32 v7, 0x3c810204, v7, -1.0                   ; 0x3c810204=0.01574803f
  04cc: v_sub_f32_e64 v11, 1.0, |v8|
  04d4: v_fma_f32 v9, 0x3c810204, v9, -1.0                   ; 0x3c810204=0.01574803f
  04e0: v_cmp_le_f32_e32 vcc_lo, 0, v10
  04e4: v_sub_f32_e64 v12, 1.0, |v7|
  04ec: v_sub_f32_e64 v14, v11, |v10|
  04f4: v_sub_f32_e64 v16, v12, |v9|
  04fc: v_max_f32_e64 v11, -v14, -v14 clamp
  0504: v_max_f32_e64 v12, -v16, -v16 clamp
  050c: v_cndmask_b32_e64 v17, v11, -v11, vcc_lo
  0514: v_cmp_le_f32_e32 vcc_lo, 0, v9
  0518: v_add_f32_e32 v10, v17, v10
  051c: v_cndmask_b32_e64 v19, v12, -v12, vcc_lo
  0524: v_cmp_le_f32_e32 vcc_lo, 0, v8
  0528: v_add_f32_e32 v17, v19, v9
  052c: v_cndmask_b32_e64 v11, v11, -v11, vcc_lo
  0534: v_cmp_le_f32_e32 vcc_lo, 0, v7
  0538: v_mul_legacy_f32_e32 v9, v10, v10
  053c: v_add_f32_e32 v8, v11, v8
  0540: v_cndmask_b32_e64 v12, v12, -v12, vcc_lo
  0548: v_mul_legacy_f32_e32 v11, v17, v17
  054c: v_fmac_f32_e32 v9, v8, v8
  0550: v_add_f32_e32 v26, v12, v7
  0554: v_fmac_f32_e32 v9, v14, v14
  0558: v_fmac_f32_e32 v11, v26, v26
  055c: v_rsq_f32_e32 v9, v9
  0560: v_fmac_f32_e32 v11, v16, v16
  0564: v_rsq_f32_e32 v19, v11
  0568: v_mul_legacy_f32_e32 v12, v8, v9
  056c: v_mul_legacy_f32_e32 v11, v10, v9
  0570: v_mul_legacy_f32_e32 v10, v9, v14
  0574: v_mul_legacy_f32_e32 v9, v26, v19
  0578: v_mul_legacy_f32_e32 v8, v17, v19
  057c: v_mul_legacy_f32_e32 v7, v19, v16
L_0580:
  0580: s_mov_b32 exec_lo, s0
  0584: v_lshrrev_b32_e32 v3, 30, v3
  0588: v_and_b32_e32 v3, 1, v3
  058c: v_cmp_eq_u32_e32 vcc_lo, 1, v3
  0590: v_cndmask_b32_e64 v3, 1.0, -1.0, vcc_lo
L_0598:
  0598: s_andn2_b32 exec_lo, s6, exec_lo
  059c: s_cbranch_execz 61                                   ; -> L_0694
  05a0: v_mul_lo_u32 v8, v21, v8
  05a8: s_mov_b32 s7, exec_lo
  05ac: s_mov_b32 s12, exec_lo
  05b0: v_add_nc_u32_e32 v8, v8, v7
  05b4: s_nop 0
L_05b8:
  05b8: v_readfirstlane_b32 s0, v18
  05bc: v_cmpx_eq_u32_e32 s0, v18
  05c0: s_load_dwordx4 s[0:3], s[10:11], s0
  05c8: s_waitcnt lgkmcnt(0)
  05cc: s_nop 0
  05d0: s_nop 0
  05d4: s_nop 0
  05d8: buffer_load_dword v7, v8, s[0:3], 0 offen
  05e0: s_andn2_wrexec_b32 s12, s12
  05e4: s_cbranch_execnz -12                                 ; -> L_05b8
  05e8: s_mov_b32 exec_lo, s7
  05ec: s_waitcnt vmcnt(1)
  05f0: v_and_b32_e32 v8, 0x3ff, v3
  05f8: v_bfe_u32 v9, v3, 10, 10
  0600: v_bfe_u32 v3, v3, 20, 10
  0608: s_waitcnt vmcnt(0)
  060c: v_and_b32_e32 v14, 0x3ff, v7
  0614: v_bfe_u32 v16, v7, 10, 10
  061c: v_cvt_f32_u32_e32 v8, v8
  0620: v_bfe_u32 v17, v7, 20, 10
  0628: v_cvt_f32_u32_e32 v9, v9
  062c: v_cvt_f32_u32_e32 v3, v3
  0630: v_cmp_lt_u32_e32 vcc_lo, 0x3fffffff, v7              ; 0x3fffffff=2f
  0638: v_fma_f32 v12, 0x3b002008, v8, -1.0                  ; 0x3b002008=0.001955034f
  0644: v_cvt_f32_u32_e32 v8, v14
  0648: v_cvt_f32_u32_e32 v14, v16
  064c: v_cvt_f32_u32_e32 v16, v17
  0650: v_fma_f32 v11, 0x3b002008, v9, -1.0                  ; 0x3b002008=0.001955034f
  065c: v_fma_f32 v10, 0x3b002008, v3, -1.0                  ; 0x3b002008=0.001955034f
  0668: v_fma_f32 v9, 0x3b002008, v8, -1.0                   ; 0x3b002008=0.001955034f
  0674: v_cndmask_b32_e64 v3, -1.0, 1.0, vcc_lo
  067c: v_fma_f32 v8, 0x3b002008, v14, -1.0                  ; 0x3b002008=0.001955034f
  0688: v_fma_f32 v7, 0x3b002008, v16, -1.0                  ; 0x3b002008=0.001955034f
L_0694:
  0694: s_mov_b32 exec_lo, s6
  0698: s_load_dwordx4 s[12:15], s[20:21], 0xe0
  06a0: s_mov_b32 s6, exec_lo
  06a4: v_cmpx_eq_u32_e32 0, v35
  06a8: s_cbranch_execz 1                                    ; -> L_06b0
  06ac: s_branch 0x4d6                                       ; -> L_1a08
L_06b0:
  06b0: s_andn2_b32 exec_lo, s6, exec_lo
  06b4: s_cbranch_execz 0x564                                ; -> L_1c48
  06b8: buffer_load_dwordx2 v[19:20], v22, s[16:19], 0 idxen offset:32
  06c0: buffer_load_dword v16, v22, s[16:19], 0 idxen offset:116
  06c8: buffer_load_dword v14, v22, s[16:19], 0 idxen offset:124
  06d0: s_mov_b32 s6, exec_lo
  06d4: s_mov_b32 s7, exec_lo
  06d8: s_waitcnt vmcnt(2)
  06dc: v_mul_lo_u32 v17, v21, v20
  06e4: s_waitcnt vmcnt(1)
  06e8: v_cvt_u32_f32_e32 v16, v16
  06ec: v_add_nc_u32_e32 v17, v17, v19
L_06f0:
  06f0: v_readfirstlane_b32 s0, v18
  06f4: v_cmpx_eq_u32_e32 s0, v18
  06f8: s_load_dwordx4 s[0:3], s[10:11], s0
  0700: s_waitcnt lgkmcnt(0)
  0704: s_nop 0
  0708: s_nop 0
  070c: s_nop 0
  0710: buffer_load_dword v19, v17, s[0:3], 0 offen
  0718: s_andn2_wrexec_b32 s7, s7
  071c: s_cbranch_execnz -12                                 ; -> L_06f0
  0720: s_mov_b32 exec_lo, s6
  0724: s_waitcnt vmcnt(0)
  0728: v_cvt_f32_ubyte1_e32 v20, v19
  072c: v_cvt_f32_ubyte0_e32 v17, v19
  0730: v_cvt_f32_ubyte2_e32 v26, v19
  0734: v_cvt_f32_ubyte3_e32 v27, v19
  0738: s_mov_b32 s6, exec_lo
  073c: v_mul_legacy_f32_e32 v20, 0x3b808081, v20            ; 0x3b808081=0.003921569f
  0744: v_mul_legacy_f32_e32 v23, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  074c: v_mul_legacy_f32_e32 v19, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  0754: v_mul_legacy_f32_e32 v17, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  075c: v_cmpx_eq_u32_e32 16, v35
  0760: s_cbranch_execz 18                                   ; -> L_07ac
  0764: v_lshl_add_u32 v28, v21, 4, v34
  076c: s_mov_b32 s7, exec_lo
  0770: s_mov_b32 s23, exec_lo
  0774: s_nop 0
L_0778:
  0778: v_readfirstlane_b32 s0, v18
  077c: v_cmpx_eq_u32_e32 s0, v18
  0780: s_load_dwordx4 s[0:3], s[10:11], s0
  0788: s_waitcnt lgkmcnt(0)
  078c: s_nop 0
  0790: s_nop 0
  0794: s_nop 0
  0798: buffer_load_dwordx4 v[24:27], v28, s[0:3], 0 offen
  07a0: s_andn2_wrexec_b32 s23, s23
  07a4: s_cbranch_execnz -12                                 ; -> L_0778
  07a8: s_mov_b32 exec_lo, s7
L_07ac:
  07ac: s_andn2_b32 exec_lo, s6, exec_lo
  07b0: s_cbranch_execz 58                                   ; -> L_089c
  07b4: s_mov_b32 s7, exec_lo
  07b8: v_cmpx_eq_u32_e32 8, v35
  07bc: s_cbranch_execz 26                                   ; -> L_0828
  07c0: s_waitcnt vmcnt(0)
  07c4: v_lshl_add_u32 v24, v21, 3, v34
  07cc: s_mov_b32 s23, exec_lo
  07d0: s_mov_b32 s24, exec_lo
  07d4: s_nop 0
L_07d8:
  07d8: v_readfirstlane_b32 s0, v18
  07dc: v_cmpx_eq_u32_e32 s0, v18
  07e0: s_load_dwordx4 s[0:3], s[10:11], s0
  07e8: s_waitcnt lgkmcnt(0)
  07ec: s_nop 0
  07f0: s_nop 0
  07f4: s_nop 0
  07f8: buffer_load_dwordx2 v[26:27], v24, s[0:3], 0 offen
  0800: s_andn2_wrexec_b32 s24, s24
  0804: s_cbranch_execnz -12                                 ; -> L_07d8
  0808: s_mov_b32 exec_lo, s23
  080c: s_waitcnt vmcnt(0)
  0810: v_and_b32_e32 v24, 0xffff, v26
  0818: v_lshrrev_b32_e32 v25, 16, v26
  081c: v_and_b32_e32 v26, 0xffff, v27
  0824: v_lshrrev_b32_e32 v27, 16, v27
L_0828:
  0828: s_andn2_b32 exec_lo, s7, exec_lo
  082c: s_cbranch_execz 27                                   ; -> L_089c
  0830: s_waitcnt vmcnt(0)
  0834: v_mul_lo_u32 v25, v21, v35
  083c: s_mov_b32 s23, exec_lo
  0840: s_mov_b32 s24, exec_lo
  0844: v_add_nc_u32_e32 v24, v25, v34
L_0848:
  0848: v_readfirstlane_b32 s0, v18
  084c: v_cmpx_eq_u32_e32 s0, v18
  0850: s_load_dwordx4 s[0:3], s[10:11], s0
  0858: s_waitcnt lgkmcnt(0)
  085c: s_nop 0
  0860: s_nop 0
  0864: s_nop 0
  0868: buffer_load_dword v27, v24, s[0:3], 0 offen
  0870: s_andn2_wrexec_b32 s24, s24
  0874: s_cbranch_execnz -12                                 ; -> L_0848
  0878: s_mov_b32 exec_lo, s23
  087c: s_waitcnt vmcnt(0)
  0880: v_bfe_u32 v24, v27, 0, 8
  0888: v_bfe_u32 v25, v27, 8, 8
  0890: v_bfe_u32 v26, v27, 16, 8
  0898: v_lshrrev_b32_e32 v27, 24, v27
L_089c:
  089c: s_mov_b32 exec_lo, s6
  08a0: buffer_load_dwordx2 v[30:31], v22, s[16:19], 0 idxen offset:40
  08a8: v_mov_b32_e32 v38, 0
  08ac: s_waitcnt vmcnt(1)
  08b0: v_add_nc_u32_e32 v29, v24, v16
  08b4: v_mov_b32_e32 v24, 0
  08b8: v_add_nc_u32_e32 v37, v25, v16
  08bc: v_add_nc_u32_e32 v28, v26, v16
  08c0: v_add_nc_u32_e32 v25, v27, v16
  08c4: v_mov_b32_e32 v39, v38
  08c8: v_mov_b32_e32 v40, v38
  08cc: v_mov_b32_e32 v41, v38
  08d0: v_mov_b32_e32 v26, v24
  08d4: v_mov_b32_e32 v27, v24
  08d8: v_mov_b32_e32 v34, v24
  08dc: s_waitcnt vmcnt(0)
  08e0: v_cmp_ne_u32_e64 s0, 0, v31
  08e8: s_and_saveexec_b32 s1, s0
  08ec: s_cbranch_execz 0x79                                 ; -> L_0ad4
  08f0: buffer_load_dwordx2 v[35:36], v22, s[16:19], 0 idxen offset:48
  08f8: s_mov_b32 s2, exec_lo
  08fc: s_mov_b32 s3, exec_lo
  0900: s_waitcnt vmcnt(0)
  0904: v_mul_lo_u32 v22, v21, v36
  090c: v_add_nc_u32_e32 v22, v22, v35
L_0910:
  0910: v_readfirstlane_b32 s6, v18
  0914: v_cmpx_eq_u32_e32 s6, v18
  0918: s_load_dwordx4 s[16:19], s[10:11], s6
  0920: s_waitcnt lgkmcnt(0)
  0924: s_nop 0
  0928: s_nop 0
  092c: s_nop 0
  0930: buffer_load_dword v24, v22, s[16:19], 0 offen
  0938: s_andn2_wrexec_b32 s3, s3
  093c: s_cbranch_execnz -12                                 ; -> L_0910
  0940: s_mov_b32 exec_lo, s2
  0944: s_waitcnt vmcnt(0)
  0948: v_cvt_f32_ubyte0_e32 v22, v24
  094c: v_cvt_f32_ubyte1_e32 v26, v24
  0950: v_cvt_f32_ubyte2_e32 v32, v24
  0954: v_cvt_f32_ubyte3_e32 v24, v24
  0958: s_mov_b32 s2, exec_lo
  095c: v_mul_legacy_f32_e32 v34, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  0964: v_mul_legacy_f32_e32 v27, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  096c: v_mul_legacy_f32_e32 v26, 0x3b808081, v32            ; 0x3b808081=0.003921569f
  0974: v_mul_legacy_f32_e32 v24, 0x3b808081, v24            ; 0x3b808081=0.003921569f
  097c: v_cmpx_eq_u32_e32 16, v31
  0980: s_cbranch_execz 19                                   ; -> L_09d0
  0984: v_lshl_add_u32 v21, v21, 4, v30
  098c: s_mov_b32 s3, exec_lo
  0990: s_mov_b32 s6, exec_lo
  0994: s_nop 0
L_0998:
  0998: v_readfirstlane_b32 s7, v18
  099c: v_cmpx_eq_u32_e32 s7, v18
  09a0: s_load_dwordx4 s[16:19], s[10:11], s7
  09a8: s_waitcnt lgkmcnt(0)
  09ac: s_nop 0
  09b0: s_nop 0
  09b4: s_nop 0
  09b8: buffer_load_dwordx4 v[30:33], v21, s[16:19], 0 offen
  09c0: s_andn2_wrexec_b32 s6, s6
  09c4: s_cbranch_execnz -12                                 ; -> L_0998
  09c8: s_mov_b32 exec_lo, s3
  09cc: s_waitcnt vmcnt(0)
L_09d0:
  09d0: s_andn2_b32 exec_lo, s2, exec_lo
  09d4: s_cbranch_execz 57                                   ; -> L_0abc
  09d8: s_mov_b32 s3, exec_lo
  09dc: v_cmpx_eq_u32_e32 8, v31
  09e0: s_cbranch_execz 25                                   ; -> L_0a48
  09e4: v_lshl_add_u32 v21, v21, 3, v30
  09ec: s_mov_b32 s6, exec_lo
  09f0: s_mov_b32 s7, exec_lo
  09f4: s_nop 0
L_09f8:
  09f8: v_readfirstlane_b32 s16, v18
  09fc: v_cmpx_eq_u32_e32 s16, v18
  0a00: s_load_dwordx4 s[16:19], s[10:11], s16
  0a08: s_waitcnt lgkmcnt(0)
  0a0c: s_nop 0
  0a10: s_nop 0
  0a14: s_nop 0
  0a18: buffer_load_dwordx2 v[32:33], v21, s[16:19], 0 offen
  0a20: s_andn2_wrexec_b32 s7, s7
  0a24: s_cbranch_execnz -12                                 ; -> L_09f8
  0a28: s_mov_b32 exec_lo, s6
  0a2c: s_waitcnt vmcnt(0)
  0a30: v_and_b32_e32 v30, 0xffff, v32
  0a38: v_lshrrev_b32_e32 v31, 16, v32
  0a3c: v_and_b32_e32 v32, 0xffff, v33
  0a44: v_lshrrev_b32_e32 v33, 16, v33
L_0a48:
  0a48: s_andn2_b32 exec_lo, s3, exec_lo
  0a4c: s_cbranch_execz 27                                   ; -> L_0abc
  0a50: v_mul_lo_u32 v21, v21, v31
  0a58: s_mov_b32 s6, exec_lo
  0a5c: s_mov_b32 s7, exec_lo
  0a60: v_add_nc_u32_e32 v21, v21, v30
  0a64: s_nop 0
L_0a68:
  0a68: v_readfirstlane_b32 s16, v18
  0a6c: v_cmpx_eq_u32_e32 s16, v18
  0a70: s_load_dwordx4 s[16:19], s[10:11], s16
  0a78: s_waitcnt lgkmcnt(0)
  0a7c: s_nop 0
  0a80: s_nop 0
  0a84: s_nop 0
  0a88: buffer_load_dword v22, v21, s[16:19], 0 offen
  0a90: s_andn2_wrexec_b32 s7, s7
  0a94: s_cbranch_execnz -12                                 ; -> L_0a68
  0a98: s_mov_b32 exec_lo, s6
  0a9c: s_waitcnt vmcnt(0)
  0aa0: v_bfe_u32 v30, v22, 0, 8
  0aa8: v_bfe_u32 v31, v22, 8, 8
  0ab0: v_bfe_u32 v32, v22, 16, 8
  0ab8: v_lshrrev_b32_e32 v33, 24, v22
L_0abc:
  0abc: s_mov_b32 exec_lo, s2
  0ac0: s_waitcnt vmcnt(0)
  0ac4: v_add_nc_u32_e32 v41, v30, v16
  0ac8: v_add_nc_u32_e32 v40, v31, v16
  0acc: v_add_nc_u32_e32 v39, v32, v16
  0ad0: v_add_nc_u32_e32 v38, v33, v16
L_0ad4:
  0ad4: s_mov_b32 exec_lo, s1
  0ad8: s_load_dwordx4 s[16:19], s[4:5], 0x2e0
  0ae0: v_cmp_eq_u32_e32 vcc_lo, -1, v15
  0ae4: s_mov_b32 s1, exec_lo
  0ae8: v_cmpx_ne_u32_e32 -1, v15
  0aec: s_cbranch_execz 0x68                                 ; -> L_0c90
  0af0: v_lshrrev_b32_e32 v18, 2, v29
  0af4: v_and_b32_e32 v21, 15, v29
  0af8: v_and_b32_e32 v29, 0xfffff000, v29
  0b00: s_mov_b32 s2, exec_lo
  0b04: v_and_b32_e32 v18, 0x3fc, v18
  0b0c: v_lshlrev_b32_e64 v21, v21, 1
  0b14: v_add_nc_u32_e32 v18, v18, v15
  0b18: s_waitcnt lgkmcnt(0)
  0b1c: buffer_load_dword v18, v18, s[16:19], 0 offen
  0b24: s_waitcnt vmcnt(0)
  0b28: v_and_b32_sdwa v22, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0b30: v_cmpx_ne_u32_e32 0, v22
  0b34: v_add_nc_u32_e32 v21, -1, v21
  0b38: v_and_b32_sdwa v21, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0b40: v_lshrrev_b32_e32 v18, 16, v18
  0b44: v_bcnt_u32_b32 v21, v21, 0
  0b4c: v_add3_u32 v18, v18, v21, 1
  0b54: v_or_b32_e32 v29, v18, v29
  0b58: s_mov_b32 exec_lo, s2
  0b5c: v_lshrrev_b32_e32 v18, 2, v37
  0b60: v_and_b32_e32 v21, 15, v37
  0b64: v_and_b32_e32 v37, 0xfffff000, v37
  0b6c: s_mov_b32 s2, exec_lo
  0b70: v_and_b32_e32 v18, 0x3fc, v18
  0b78: v_lshlrev_b32_e64 v21, v21, 1
  0b80: v_add_nc_u32_e32 v18, v18, v15
  0b84: buffer_load_dword v18, v18, s[16:19], 0 offen
  0b8c: s_waitcnt vmcnt(0)
  0b90: v_and_b32_sdwa v22, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0b98: v_cmpx_ne_u32_e32 0, v22
  0b9c: v_add_nc_u32_e32 v21, -1, v21
  0ba0: v_and_b32_sdwa v21, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0ba8: v_lshrrev_b32_e32 v18, 16, v18
  0bac: v_bcnt_u32_b32 v21, v21, 0
  0bb4: v_add3_u32 v18, v18, v21, 1
  0bbc: v_or_b32_e32 v37, v18, v37
  0bc0: s_mov_b32 exec_lo, s2
  0bc4: v_lshrrev_b32_e32 v18, 2, v28
  0bc8: v_and_b32_e32 v21, 15, v28
  0bcc: v_and_b32_e32 v28, 0xfffff000, v28
  0bd4: s_mov_b32 s2, exec_lo
  0bd8: v_and_b32_e32 v18, 0x3fc, v18
  0be0: v_lshlrev_b32_e64 v21, v21, 1
  0be8: v_add_nc_u32_e32 v18, v18, v15
  0bec: buffer_load_dword v18, v18, s[16:19], 0 offen
  0bf4: s_waitcnt vmcnt(0)
  0bf8: v_and_b32_sdwa v22, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0c00: v_cmpx_ne_u32_e32 0, v22
  0c04: v_add_nc_u32_e32 v21, -1, v21
  0c08: v_and_b32_sdwa v21, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0c10: v_lshrrev_b32_e32 v18, 16, v18
  0c14: v_bcnt_u32_b32 v21, v21, 0
  0c1c: v_add3_u32 v18, v18, v21, 1
  0c24: v_or_b32_e32 v28, v18, v28
  0c28: s_mov_b32 exec_lo, s2
  0c2c: v_lshrrev_b32_e32 v18, 2, v25
  0c30: v_and_b32_e32 v21, 15, v25
  0c34: v_and_b32_e32 v25, 0xfffff000, v25
  0c3c: s_mov_b32 s2, exec_lo
  0c40: v_and_b32_e32 v18, 0x3fc, v18
  0c48: v_lshlrev_b32_e64 v21, v21, 1
  0c50: v_add_nc_u32_e32 v18, v18, v15
  0c54: buffer_load_dword v18, v18, s[16:19], 0 offen
  0c5c: s_waitcnt vmcnt(0)
  0c60: v_and_b32_sdwa v22, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0c68: v_cmpx_ne_u32_e32 0, v22
  0c6c: v_add_nc_u32_e32 v21, -1, v21
  0c70: v_and_b32_sdwa v21, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0c78: v_lshrrev_b32_e32 v18, 16, v18
  0c7c: v_bcnt_u32_b32 v21, v21, 0
  0c84: v_add3_u32 v18, v18, v21, 1
  0c8c: v_or_b32_e32 v25, v18, v25
L_0c90:
  0c90: s_mov_b32 exec_lo, s1
  0c94: s_load_dwordx4 s[4:7], s[4:5], 32
  0c9c: s_and_saveexec_b32 s0, s0
  0ca0: s_cbranch_execz 0x144                                ; -> L_11b4
  0ca4: s_xor_b32 s1, vcc_lo, -1
  0ca8: s_and_saveexec_b32 s1, s1
  0cac: s_cbranch_execz 0x68                                 ; -> L_0e50
  0cb0: v_lshrrev_b32_e32 v18, 2, v41
  0cb4: v_and_b32_e32 v21, 15, v41
  0cb8: v_and_b32_e32 v41, 0xfffff000, v41
  0cc0: s_mov_b32 s2, exec_lo
  0cc4: v_and_b32_e32 v18, 0x3fc, v18
  0ccc: v_lshlrev_b32_e64 v21, v21, 1
  0cd4: v_add_nc_u32_e32 v18, v18, v15
  0cd8: s_waitcnt lgkmcnt(0)
  0cdc: buffer_load_dword v18, v18, s[16:19], 0 offen
  0ce4: s_waitcnt vmcnt(0)
  0ce8: v_and_b32_sdwa v22, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0cf0: v_cmpx_ne_u32_e32 0, v22
  0cf4: v_add_nc_u32_e32 v21, -1, v21
  0cf8: v_and_b32_sdwa v21, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0d00: v_lshrrev_b32_e32 v18, 16, v18
  0d04: v_bcnt_u32_b32 v21, v21, 0
  0d0c: v_add3_u32 v18, v18, v21, 1
  0d14: v_or_b32_e32 v41, v18, v41
  0d18: s_mov_b32 exec_lo, s2
  0d1c: v_lshrrev_b32_e32 v18, 2, v40
  0d20: v_and_b32_e32 v21, 15, v40
  0d24: v_and_b32_e32 v40, 0xfffff000, v40
  0d2c: s_mov_b32 s2, exec_lo
  0d30: v_and_b32_e32 v18, 0x3fc, v18
  0d38: v_lshlrev_b32_e64 v21, v21, 1
  0d40: v_add_nc_u32_e32 v18, v18, v15
  0d44: buffer_load_dword v18, v18, s[16:19], 0 offen
  0d4c: s_waitcnt vmcnt(0)
  0d50: v_and_b32_sdwa v22, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0d58: v_cmpx_ne_u32_e32 0, v22
  0d5c: v_add_nc_u32_e32 v21, -1, v21
  0d60: v_and_b32_sdwa v21, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0d68: v_lshrrev_b32_e32 v18, 16, v18
  0d6c: v_bcnt_u32_b32 v21, v21, 0
  0d74: v_add3_u32 v18, v18, v21, 1
  0d7c: v_or_b32_e32 v40, v18, v40
  0d80: s_mov_b32 exec_lo, s2
  0d84: v_lshrrev_b32_e32 v18, 2, v39
  0d88: v_and_b32_e32 v21, 15, v39
  0d8c: v_and_b32_e32 v39, 0xfffff000, v39
  0d94: s_mov_b32 s2, exec_lo
  0d98: v_and_b32_e32 v18, 0x3fc, v18
  0da0: v_lshlrev_b32_e64 v21, v21, 1
  0da8: v_add_nc_u32_e32 v18, v18, v15
  0dac: buffer_load_dword v18, v18, s[16:19], 0 offen
  0db4: s_waitcnt vmcnt(0)
  0db8: v_and_b32_sdwa v22, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0dc0: v_cmpx_ne_u32_e32 0, v22
  0dc4: v_add_nc_u32_e32 v21, -1, v21
  0dc8: v_and_b32_sdwa v21, v18, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0dd0: v_lshrrev_b32_e32 v18, 16, v18
  0dd4: v_bcnt_u32_b32 v21, v21, 0
  0ddc: v_add3_u32 v18, v18, v21, 1
  0de4: v_or_b32_e32 v39, v18, v39
  0de8: s_mov_b32 exec_lo, s2
  0dec: v_lshrrev_b32_e32 v18, 2, v38
  0df0: s_mov_b32 s2, exec_lo
  0df4: v_and_b32_e32 v18, 0x3fc, v18
  0dfc: v_add_nc_u32_e32 v15, v18, v15
  0e00: v_and_b32_e32 v18, 15, v38
  0e04: v_and_b32_e32 v38, 0xfffff000, v38
  0e0c: buffer_load_dword v15, v15, s[16:19], 0 offen
  0e14: v_lshlrev_b32_e64 v18, v18, 1
  0e1c: s_waitcnt vmcnt(0)
  0e20: v_and_b32_sdwa v21, v15, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0e28: v_cmpx_ne_u32_e32 0, v21
  0e2c: v_add_nc_u32_e32 v18, -1, v18
  0e30: v_and_b32_sdwa v18, v15, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0e38: v_lshrrev_b32_e32 v15, 16, v15
  0e3c: v_bcnt_u32_b32 v18, v18, 0
  0e44: v_add3_u32 v15, v15, v18, 1
  0e4c: v_or_b32_e32 v38, v15, v38
L_0e50:
  0e50: s_mov_b32 exec_lo, s1
  0e54: v_and_b32_e32 v15, 0xfff, v29
  0e5c: s_mov_b32 s1, exec_lo
  0e60: v_add_nc_u32_e32 v15, v15, v13
  0e64: s_waitcnt lgkmcnt(0)
  0e68: buffer_load_dwordx4 v[29:32], v15, s[4:7], 0 idxen
  0e70: buffer_load_dwordx4 v[42:45], v15, s[4:7], 0 idxen offset:16
  0e78: buffer_load_dwordx4 v[46:49], v15, s[4:7], 0 idxen offset:32
  0e80: s_waitcnt vmcnt(2)
  0e84: v_mul_legacy_f32_e32 v21, v29, v23
  0e88: v_mul_legacy_f32_e32 v18, v30, v23
  0e8c: v_mul_legacy_f32_e32 v15, v31, v23
  0e90: v_mul_legacy_f32_e32 v35, v32, v23
  0e94: s_waitcnt vmcnt(1)
  0e98: v_mul_legacy_f32_e32 v32, v42, v23
  0e9c: v_mul_legacy_f32_e32 v31, v43, v23
  0ea0: v_mul_legacy_f32_e32 v29, v44, v23
  0ea4: v_mul_legacy_f32_e32 v36, v45, v23
  0ea8: s_waitcnt vmcnt(0)
  0eac: v_mul_legacy_f32_e32 v33, v46, v23
  0eb0: v_mul_legacy_f32_e32 v30, v47, v23
  0eb4: v_mul_legacy_f32_e32 v22, v48, v23
  0eb8: v_mul_legacy_f32_e32 v23, v49, v23
  0ebc: v_cmpx_lg_f32_e32 0, v20
  0ec0: s_cbranch_execz 0xbb                                 ; -> L_11b0
  0ec4: v_and_b32_e32 v43, 0xfff, v37
  0ecc: s_mov_b32 s2, exec_lo
  0ed0: v_add_nc_u32_e32 v37, v43, v13
  0ed4: buffer_load_dwordx4 v[42:45], v37, s[4:7], 0 idxen offset:32
  0edc: s_waitcnt vmcnt(0)
  0ee0: v_fmac_f32_e32 v22, v44, v20
  0ee4: v_fmac_f32_e32 v23, v45, v20
  0ee8: buffer_load_dwordx4 v[44:47], v37, s[4:7], 0 idxen offset:16
  0ef0: v_fmac_f32_e32 v33, v42, v20
  0ef4: v_fmac_f32_e32 v30, v43, v20
  0ef8: s_waitcnt vmcnt(0)
  0efc: v_fmac_f32_e32 v32, v44, v20
  0f00: v_fmac_f32_e32 v31, v45, v20
  0f04: buffer_load_dwordx4 v[42:45], v37, s[4:7], 0 idxen
  0f0c: v_fmac_f32_e32 v29, v46, v20
  0f10: v_fmac_f32_e32 v36, v47, v20
  0f14: s_waitcnt vmcnt(0)
  0f18: v_fmac_f32_e32 v21, v42, v20
  0f1c: v_fmac_f32_e32 v18, v43, v20
  0f20: v_fmac_f32_e32 v15, v44, v20
  0f24: v_fmac_f32_e32 v35, v45, v20
  0f28: v_cmpx_lg_f32_e32 0, v19
  0f2c: s_cbranch_execz 0xa0                                 ; -> L_11b0
  0f30: v_and_b32_e32 v20, 0xfff, v28
  0f38: s_mov_b32 s3, exec_lo
  0f3c: v_add_nc_u32_e32 v20, v20, v13
  0f40: buffer_load_dwordx4 v[42:45], v20, s[4:7], 0 idxen offset:32
  0f48: s_waitcnt vmcnt(0)
  0f4c: v_fmac_f32_e32 v33, v42, v19
  0f50: v_fmac_f32_e32 v30, v43, v19
  0f54: v_fmac_f32_e32 v22, v44, v19
  0f58: v_fmac_f32_e32 v23, v45, v19
  0f5c: buffer_load_dwordx4 v[42:45], v20, s[4:7], 0 idxen offset:16
  0f64: s_waitcnt vmcnt(0)
  0f68: v_fmac_f32_e32 v32, v42, v19
  0f6c: v_fmac_f32_e32 v31, v43, v19
  0f70: v_fmac_f32_e32 v29, v44, v19
  0f74: v_fmac_f32_e32 v36, v45, v19
  0f78: buffer_load_dwordx4 v[42:45], v20, s[4:7], 0 idxen
  0f80: s_waitcnt vmcnt(0)
  0f84: v_fmac_f32_e32 v21, v42, v19
  0f88: v_fmac_f32_e32 v18, v43, v19
  0f8c: v_fmac_f32_e32 v15, v44, v19
  0f90: v_fmac_f32_e32 v35, v45, v19
  0f94: v_cmpx_lg_f32_e32 0, v17
  0f98: s_cbranch_execz 0x85                                 ; -> L_11b0
  0f9c: v_and_b32_e32 v19, 0xfff, v25
  0fa4: s_mov_b32 s23, exec_lo
  0fa8: v_add_nc_u32_e32 v19, v19, v13
  0fac: buffer_load_dwordx4 v[42:45], v19, s[4:7], 0 idxen offset:32
  0fb4: s_waitcnt vmcnt(0)
  0fb8: v_fmac_f32_e32 v33, v42, v17
  0fbc: v_fmac_f32_e32 v30, v43, v17
  0fc0: v_fmac_f32_e32 v22, v44, v17
  0fc4: v_fmac_f32_e32 v23, v45, v17
  0fc8: buffer_load_dwordx4 v[42:45], v19, s[4:7], 0 idxen offset:16
  0fd0: s_waitcnt vmcnt(0)
  0fd4: v_fmac_f32_e32 v32, v42, v17
  0fd8: v_fmac_f32_e32 v31, v43, v17
  0fdc: v_fmac_f32_e32 v29, v44, v17
  0fe0: v_fmac_f32_e32 v36, v45, v17
  0fe4: buffer_load_dwordx4 v[42:45], v19, s[4:7], 0 idxen
  0fec: s_waitcnt vmcnt(0)
  0ff0: v_fmac_f32_e32 v21, v42, v17
  0ff4: v_fmac_f32_e32 v18, v43, v17
  0ff8: v_fmac_f32_e32 v15, v44, v17
  0ffc: v_fmac_f32_e32 v35, v45, v17
  1000: v_cmpx_lg_f32_e32 0, v34
  1004: s_cbranch_execz 0x6a                                 ; -> L_11b0
  1008: v_and_b32_e32 v19, 0xfff, v41
  1010: s_mov_b32 s24, exec_lo
  1014: v_add_nc_u32_e32 v17, v19, v13
  1018: buffer_load_dwordx4 v[41:44], v17, s[4:7], 0 idxen
  1020: buffer_load_dwordx4 v[45:48], v17, s[4:7], 0 idxen offset:16
  1028: buffer_load_dwordx4 v[49:52], v17, s[4:7], 0 idxen offset:32
  1030: s_waitcnt vmcnt(2)
  1034: v_fmac_f32_e32 v21, v41, v34
  1038: v_fmac_f32_e32 v18, v42, v34
  103c: v_fmac_f32_e32 v15, v43, v34
  1040: v_fmac_f32_e32 v35, v44, v34
  1044: s_waitcnt vmcnt(1)
  1048: v_fmac_f32_e32 v32, v45, v34
  104c: v_fmac_f32_e32 v31, v46, v34
  1050: v_fmac_f32_e32 v29, v47, v34
  1054: v_fmac_f32_e32 v36, v48, v34
  1058: s_waitcnt vmcnt(0)
  105c: v_fmac_f32_e32 v33, v49, v34
  1060: v_fmac_f32_e32 v30, v50, v34
  1064: v_fmac_f32_e32 v22, v51, v34
  1068: v_fmac_f32_e32 v23, v52, v34
  106c: v_cmpx_lg_f32_e32 0, v27
  1070: s_cbranch_execz 79                                   ; -> L_11b0
  1074: v_and_b32_e32 v19, 0xfff, v40
  107c: s_mov_b32 s25, exec_lo
  1080: v_add_nc_u32_e32 v17, v19, v13
  1084: buffer_load_dwordx4 v[40:43], v17, s[4:7], 0 idxen
  108c: buffer_load_dwordx4 v[44:47], v17, s[4:7], 0 idxen offset:16
  1094: buffer_load_dwordx4 v[48:51], v17, s[4:7], 0 idxen offset:32
  109c: s_waitcnt vmcnt(2)
  10a0: v_fmac_f32_e32 v21, v40, v27
  10a4: v_fmac_f32_e32 v18, v41, v27
  10a8: v_fmac_f32_e32 v15, v42, v27
  10ac: v_fmac_f32_e32 v35, v43, v27
  10b0: s_waitcnt vmcnt(1)
  10b4: v_fmac_f32_e32 v32, v44, v27
  10b8: v_fmac_f32_e32 v31, v45, v27
  10bc: v_fmac_f32_e32 v29, v46, v27
  10c0: v_fmac_f32_e32 v36, v47, v27
  10c4: s_waitcnt vmcnt(0)
  10c8: v_fmac_f32_e32 v33, v48, v27
  10cc: v_fmac_f32_e32 v30, v49, v27
  10d0: v_fmac_f32_e32 v22, v50, v27
  10d4: v_fmac_f32_e32 v23, v51, v27
  10d8: v_cmpx_lg_f32_e32 0, v26
  10dc: s_cbranch_execz 52                                   ; -> L_11b0
  10e0: v_and_b32_e32 v19, 0xfff, v39
  10e8: s_mov_b32 s26, exec_lo
  10ec: v_add_nc_u32_e32 v17, v19, v13
  10f0: buffer_load_dwordx4 v[39:42], v17, s[4:7], 0 idxen
  10f8: buffer_load_dwordx4 v[43:46], v17, s[4:7], 0 idxen offset:16
  1100: buffer_load_dwordx4 v[47:50], v17, s[4:7], 0 idxen offset:32
  1108: s_waitcnt vmcnt(2)
  110c: v_fmac_f32_e32 v21, v39, v26
  1110: v_fmac_f32_e32 v18, v40, v26
  1114: v_fmac_f32_e32 v15, v41, v26
  1118: v_fmac_f32_e32 v35, v42, v26
  111c: s_waitcnt vmcnt(1)
  1120: v_fmac_f32_e32 v32, v43, v26
  1124: v_fmac_f32_e32 v31, v44, v26
  1128: v_fmac_f32_e32 v29, v45, v26
  112c: v_fmac_f32_e32 v36, v46, v26
  1130: s_waitcnt vmcnt(0)
  1134: v_fmac_f32_e32 v33, v47, v26
  1138: v_fmac_f32_e32 v30, v48, v26
  113c: v_fmac_f32_e32 v22, v49, v26
  1140: v_fmac_f32_e32 v23, v50, v26
  1144: v_cmpx_lg_f32_e32 0, v24
  1148: s_cbranch_execz 25                                   ; -> L_11b0
  114c: v_and_b32_e32 v19, 0xfff, v38
  1154: v_add_nc_u32_e32 v13, v19, v13
  1158: s_nop 0
  115c: buffer_load_dwordx4 v[25:28], v13, s[4:7], 0 idxen
  1164: buffer_load_dwordx4 v[37:40], v13, s[4:7], 0 idxen offset:16
  116c: buffer_load_dwordx4 v[43:46], v13, s[4:7], 0 idxen offset:32
  1174: s_waitcnt vmcnt(2)
  1178: v_fmac_f32_e32 v21, v25, v24
  117c: v_fmac_f32_e32 v18, v26, v24
  1180: v_fmac_f32_e32 v15, v27, v24
  1184: v_fmac_f32_e32 v35, v28, v24
  1188: s_waitcnt vmcnt(1)
  118c: v_fmac_f32_e32 v32, v37, v24
  1190: v_fmac_f32_e32 v31, v38, v24
  1194: v_fmac_f32_e32 v29, v39, v24
  1198: v_fmac_f32_e32 v36, v40, v24
  119c: s_waitcnt vmcnt(0)
  11a0: v_fmac_f32_e32 v33, v43, v24
  11a4: v_fmac_f32_e32 v30, v44, v24
  11a8: v_fmac_f32_e32 v22, v45, v24
  11ac: v_fmac_f32_e32 v23, v46, v24
L_11b0:
  11b0: s_mov_b32 exec_lo, s1
L_11b4:
  11b4: s_andn2_b32 exec_lo, s0, exec_lo
  11b8: s_cbranch_execz 0x6b                                 ; -> L_1368
  11bc: v_and_b32_e32 v15, 0xfff, v29
  11c4: s_mov_b32 s1, exec_lo
  11c8: v_add_nc_u32_e32 v15, v15, v13
  11cc: s_waitcnt lgkmcnt(0)
  11d0: buffer_load_dwordx4 v[29:32], v15, s[4:7], 0 idxen
  11d8: buffer_load_dwordx4 v[38:41], v15, s[4:7], 0 idxen offset:16
  11e0: buffer_load_dwordx4 v[42:45], v15, s[4:7], 0 idxen offset:32
  11e8: s_waitcnt vmcnt(2)
  11ec: v_mul_legacy_f32_e32 v21, v29, v23
  11f0: v_mul_legacy_f32_e32 v18, v30, v23
  11f4: v_mul_legacy_f32_e32 v15, v31, v23
  11f8: v_mul_legacy_f32_e32 v35, v32, v23
  11fc: s_waitcnt vmcnt(1)
  1200: v_mul_legacy_f32_e32 v32, v38, v23
  1204: v_mul_legacy_f32_e32 v31, v39, v23
  1208: v_mul_legacy_f32_e32 v29, v40, v23
  120c: v_mul_legacy_f32_e32 v36, v41, v23
  1210: s_waitcnt vmcnt(0)
  1214: v_mul_legacy_f32_e32 v33, v42, v23
  1218: v_mul_legacy_f32_e32 v30, v43, v23
  121c: v_mul_legacy_f32_e32 v22, v44, v23
  1220: v_mul_legacy_f32_e32 v23, v45, v23
  1224: v_cmpx_lg_f32_e32 0, v20
  1228: s_cbranch_execz 79                                   ; -> L_1368
  122c: v_and_b32_e32 v24, 0xfff, v37
  1234: s_mov_b32 s2, exec_lo
  1238: v_add_nc_u32_e32 v24, v24, v13
  123c: buffer_load_dwordx4 v[37:40], v24, s[4:7], 0 idxen
  1244: buffer_load_dwordx4 v[41:44], v24, s[4:7], 0 idxen offset:16
  124c: buffer_load_dwordx4 v[45:48], v24, s[4:7], 0 idxen offset:32
  1254: s_waitcnt vmcnt(2)
  1258: v_fmac_f32_e32 v21, v37, v20
  125c: v_fmac_f32_e32 v18, v38, v20
  1260: v_fmac_f32_e32 v15, v39, v20
  1264: v_fmac_f32_e32 v35, v40, v20
  1268: s_waitcnt vmcnt(1)
  126c: v_fmac_f32_e32 v32, v41, v20
  1270: v_fmac_f32_e32 v31, v42, v20
  1274: v_fmac_f32_e32 v29, v43, v20
  1278: v_fmac_f32_e32 v36, v44, v20
  127c: s_waitcnt vmcnt(0)
  1280: v_fmac_f32_e32 v33, v45, v20
  1284: v_fmac_f32_e32 v30, v46, v20
  1288: v_fmac_f32_e32 v22, v47, v20
  128c: v_fmac_f32_e32 v23, v48, v20
  1290: v_cmpx_lg_f32_e32 0, v19
  1294: s_cbranch_execz 52                                   ; -> L_1368
  1298: v_and_b32_e32 v20, 0xfff, v28
  12a0: s_mov_b32 s3, exec_lo
  12a4: v_add_nc_u32_e32 v20, v20, v13
  12a8: buffer_load_dwordx4 v[37:40], v20, s[4:7], 0 idxen
  12b0: buffer_load_dwordx4 v[41:44], v20, s[4:7], 0 idxen offset:16
  12b8: buffer_load_dwordx4 v[45:48], v20, s[4:7], 0 idxen offset:32
  12c0: s_waitcnt vmcnt(2)
  12c4: v_fmac_f32_e32 v21, v37, v19
  12c8: v_fmac_f32_e32 v18, v38, v19
  12cc: v_fmac_f32_e32 v15, v39, v19
  12d0: v_fmac_f32_e32 v35, v40, v19
  12d4: s_waitcnt vmcnt(1)
  12d8: v_fmac_f32_e32 v32, v41, v19
  12dc: v_fmac_f32_e32 v31, v42, v19
  12e0: v_fmac_f32_e32 v29, v43, v19
  12e4: v_fmac_f32_e32 v36, v44, v19
  12e8: s_waitcnt vmcnt(0)
  12ec: v_fmac_f32_e32 v33, v45, v19
  12f0: v_fmac_f32_e32 v30, v46, v19
  12f4: v_fmac_f32_e32 v22, v47, v19
  12f8: v_fmac_f32_e32 v23, v48, v19
  12fc: v_cmpx_lg_f32_e32 0, v17
  1300: s_cbranch_execz 25                                   ; -> L_1368
  1304: v_and_b32_e32 v19, 0xfff, v25
  130c: v_add_nc_u32_e32 v13, v19, v13
  1310: s_nop 0
  1314: buffer_load_dwordx4 v[24:27], v13, s[4:7], 0 idxen
  131c: buffer_load_dwordx4 v[37:40], v13, s[4:7], 0 idxen offset:16
  1324: buffer_load_dwordx4 v[43:46], v13, s[4:7], 0 idxen offset:32
  132c: s_waitcnt vmcnt(2)
  1330: v_fmac_f32_e32 v21, v24, v17
  1334: v_fmac_f32_e32 v18, v25, v17
  1338: v_fmac_f32_e32 v15, v26, v17
  133c: v_fmac_f32_e32 v35, v27, v17
  1340: s_waitcnt vmcnt(1)
  1344: v_fmac_f32_e32 v32, v37, v17
  1348: v_fmac_f32_e32 v31, v38, v17
  134c: v_fmac_f32_e32 v29, v39, v17
  1350: v_fmac_f32_e32 v36, v40, v17
  1354: s_waitcnt vmcnt(0)
  1358: v_fmac_f32_e32 v33, v43, v17
  135c: v_fmac_f32_e32 v30, v44, v17
  1360: v_fmac_f32_e32 v22, v45, v17
  1364: v_fmac_f32_e32 v23, v46, v17
L_1368:
  1368: s_mov_b32 exec_lo, s0
  136c: v_cmp_lg_f32_e64 s0, 0, v21
  1374: v_cmp_lg_f32_e64 s1, 0, v31
  137c: v_cmp_lg_f32_e64 s2, 0, v22
  1384: s_and_b32 s0, s0, s1
  1388: s_and_b32 s37, s0, s2
  138c: s_cmp_lg_u32 s22, 0
  1390: v_cmp_eq_u32_e64 s0, 0, v16
  1398: s_cselect_b32 s1, exec_lo, 0
  139c: s_and_b32 s1, s1, vcc_lo
  13a0: s_and_b32 s0, s1, s0
  13a4: s_cmp_lg_u32 s9, -1
  13a8: s_cselect_b32 s1, exec_lo, 0
  13ac: s_and_b32 s36, s1, s0
  13b0: s_and_saveexec_b32 s38, s36
  13b4: s_cbranch_execz 0x9c                                 ; -> L_1628
  13b8: s_add_i32 s30, s9, 16
  13bc: v_mov_b32_e32 v13, 0
  13c0: s_waitcnt lgkmcnt(0)
  13c4: s_buffer_load_dwordx4 s[0:3], s[16:19], s30
  13cc: v_mov_b32_e32 v17, v13
  13d0: s_waitcnt lgkmcnt(0)
  13d4: v_sub_f32_e64 v16, s1, s0
  13dc: v_cmp_ge_f32_e32 vcc_lo, 0, v16
  13e0: v_mov_b32_e32 v16, v13
  13e4: s_and_b32 vcc_lo, exec_lo, vcc_lo
  13e8: s_cbranch_vccnz 0x8c                                 ; -> L_161c
  13ec: s_add_i32 s30, s9, 80
  13f4: v_mul_legacy_f32_e32 v13, v5, v5
  13f8: s_buffer_load_dword s0, s[16:19], s30
  1400: v_fmac_f32_e32 v13, v6, v6
  1404: v_ashrrev_i32_e32 v13, 1, v13
  1408: v_add_nc_u32_e32 v13, 0x1fbd1df5, v13                ; 0x1fbd1df5=f16(0.0058174,0.0075569)
  1410: s_waitcnt lgkmcnt(0)
  1414: v_cmp_eq_f32_e64 s4, s0, 0
  141c: v_cmp_gt_f32_e32 vcc_lo, s0, v13
  1420: s_or_b32 s0, s4, vcc_lo
  1424: s_xor_b32 s0, s0, -1
  1428: s_and_saveexec_b32 s0, s0
  142c: s_cbranch_execz 0x77                                 ; -> L_160c
  1430: buffer_load_dwordx3 v[24:26], v14, s[16:19], 0 offen
  1438: buffer_load_dwordx3 v[37:39], v14, s[16:19], 0 offen offset:16
  1440: buffer_load_dwordx3 v[40:42], v14, s[16:19], 0 offen offset:32
  1448: buffer_load_dwordx3 v[43:45], v14, s[16:19], 0 offen offset:48
  1450: s_load_dwordx4 s[28:31], s[20:21], 0x100
  1458: v_mul_legacy_f32_e32 v16, v21, v4
  145c: v_mul_legacy_f32_e32 v34, v32, v4
  1460: v_mul_legacy_f32_e32 v28, v33, v4
  1464: s_add_i32 s5, s9, 48
  1468: s_add_i32 s4, s9, 32
  146c: v_fmac_f32_e32 v16, v18, v5
  1470: v_fmac_f32_e32 v34, v31, v5
  1474: v_fmac_f32_e32 v28, v30, v5
  1478: s_buffer_load_dwordx4 s[24:27], s[16:19], s5
  1480: s_buffer_load_dwordx4 s[20:23], s[16:19], s4
  1488: v_fmac_f32_e32 v16, v15, v6
  148c: v_fmac_f32_e32 v34, v29, v6
  1490: v_fmac_f32_e32 v28, v22, v6
  1494: s_add_i32 s39, s9, 64
  1498: s_buffer_load_dwordx4 s[4:7], s[16:19], s9
  14a0: v_add_f32_e32 v47, v16, v35
  14a4: v_add_f32_e32 v20, v34, v36
  14a8: v_add_f32_e32 v27, v28, v23
  14ac: v_rcp_f32_e32 v28, s3
  14b0: s_waitcnt lgkmcnt(0)
  14b4: s_buffer_load_dwordx4 s[32:35], s[28:31], null
  14bc: s_buffer_load_dwordx4 s[28:31], s[16:19], s39
  14c4: v_mov_b32_e32 v16, 0
  14c8: v_sub_f32_e64 v19, s1, s21
  14d0: v_fma_f32 v28, v19, v28, -v13
  14d8: v_rcp_f32_e32 v34, s4
  14dc: s_mov_b32 s4, exec_lo
  14e0: v_cmp_gt_f32_e32 vcc_lo, 0, v28
  14e4: v_cndmask_b32_e64 v28, 1.0, 0, vcc_lo
  14ec: s_waitcnt vmcnt(0)
  14f0: v_fma_f32 v25, v47, v25, v44
  14f8: v_fma_f32 v46, v47, v24, v43
  1500: v_fmac_f32_e32 v45, v47, v26
  1504: v_fmac_f32_e32 v25, v20, v38
  1508: v_fmac_f32_e32 v46, v20, v37
  150c: v_fmac_f32_e32 v45, v20, v39
  1510: v_fmac_f32_e32 v25, v27, v41
  1514: v_fmac_f32_e32 v46, v27, v40
  1518: v_fmac_f32_e32 v45, v27, v42
  151c: s_waitcnt lgkmcnt(0)
  1520: v_add_f32_e32 v17, s33, v25
  1524: v_add_f32_e32 v20, s32, v46
  1528: v_add_f32_e32 v24, s34, v45
  152c: v_mul_legacy_f32_e32 v25, s25, v17
  1530: v_mul_legacy_f32_e32 v17, s29, v17
  1534: v_fmac_f32_e32 v25, s24, v20
  1538: v_fmac_f32_e32 v17, s28, v20
  153c: v_fmac_f32_e32 v25, s26, v24
  1540: v_fmac_f32_e32 v17, s30, v24
  1544: v_sub_f32_e32 v20, s20, v25
  1548: v_sub_f32_e32 v17, s31, v17
  154c: v_max_f32_e32 v27, 0, v20
  1550: v_min_f32_e32 v39, 0, v17
  1554: v_mul_legacy_f32_e32 v24, v27, v28
  1558: v_mul_legacy_f32_e64 v24, v24, v34 clamp
  1560: v_mul_legacy_f32_e32 v27, s7, v24
  1564: v_fmac_f32_e32 v4, v27, v4
  1568: v_cmpx_le_f32_e32 0, v20
  156c: s_cbranch_execz 34                                   ; -> L_15f8
  1570: v_subrev_f32_e32 v16, s23, v19
  1574: v_rcp_f32_e32 v19, s3
  1578: v_sub_f32_e64 v26, s2, s21
  1580: v_sub_f32_e64 v24, s27, s20
  1588: v_sub_f32_e32 v25, s1, v16
  158c: v_rcp_f32_e32 v25, v25
  1590: v_fmac_f32_e64 v13, -v16, v19
  1598: v_rcp_f32_e32 v16, v26
  159c: v_mul_legacy_f32_e32 v19, s3, v13
  15a0: v_mul_legacy_f32_e64 v13, v19, v25 clamp
  15a8: v_mov_b32_e32 v19, 0x40400000                        ; 0x40400000=3f
  15b0: v_mul_legacy_f32_e64 v25, 0x3f333334, s22            ; 0x3f333334=0.7f
  15bc: v_mul_legacy_f32_e64 v16, v27, v16 clamp
  15c4: v_mul_legacy_f32_e32 v26, v13, v13
  15c8: v_mac_f32_e32 v19, -2.0, v13
  15cc: v_mul_legacy_f32_e32 v27, v16, v16
  15d0: v_mul_legacy_f32_e32 v13, v26, v24
  15d4: v_fma_f32 v16, v16, -2.0, 0x40400000                 ; 0x40400000=3f
  15e0: v_mul_legacy_f32_e32 v27, v27, v25
  15e4: v_fmac_f32_e64 v20, v13, v19 clamp
  15ec: v_fma_f32 v13, v27, v16, 0.5
  15f4: v_mul_legacy_f32_e32 v16, v13, v20
L_15f8:
  15f8: s_mov_b32 exec_lo, s4
  15fc: v_fmac_f32_e32 v5, s5, v16
  1600: v_fmac_f32_e32 v6, s6, v16
  1604: v_fmac_f32_e32 v5, v5, v39
  1608: v_fmac_f32_e32 v6, v6, v39
L_160c:
  160c: s_mov_b32 exec_lo, s0
  1610: v_mov_b32_e32 v13, v6
  1614: v_mov_b32_e32 v16, v5
  1618: v_mov_b32_e32 v17, v4
L_161c:
  161c: v_mov_b32_e32 v6, v13
  1620: v_mov_b32_e32 v5, v16
  1624: v_mov_b32_e32 v4, v17
L_1628:
  1628: s_mov_b32 exec_lo, s38
  162c: v_mov_b32_e32 v28, 0
  1630: v_mov_b32_e32 v27, v28
  1634: v_mov_b32_e32 v26, v28
  1638: s_and_saveexec_b32 s0, s37
  163c: s_cbranch_execz 12                                   ; -> L_1670
  1640: v_mul_legacy_f32_e32 v20, v4, v21
  1644: v_mul_legacy_f32_e32 v16, v4, v32
  1648: v_mul_legacy_f32_e32 v4, v4, v33
  164c: v_fmac_f32_e32 v20, v18, v5
  1650: v_fmac_f32_e32 v16, v31, v5
  1654: v_fmac_f32_e32 v4, v30, v5
  1658: v_fmac_f32_e32 v20, v15, v6
  165c: v_fmac_f32_e32 v16, v29, v6
  1660: v_fmac_f32_e32 v4, v22, v6
  1664: v_add_f32_e32 v26, v20, v35
  1668: v_add_f32_e32 v27, v16, v36
  166c: v_add_f32_e32 v28, v4, v23
L_1670:
  1670: s_mov_b32 exec_lo, s0
  1674: s_and_saveexec_b32 s0, s37
  1678: s_cbranch_execz 32                                   ; -> L_16fc
  167c: v_mul_legacy_f32_e32 v4, v32, v12
  1680: v_mul_legacy_f32_e32 v6, v32, v9
  1684: v_mul_legacy_f32_e32 v16, v21, v12
  1688: v_mul_legacy_f32_e32 v21, v21, v9
  168c: v_mul_legacy_f32_e32 v20, v33, v12
  1690: v_fmac_f32_e32 v4, v31, v11
  1694: v_fmac_f32_e32 v6, v31, v8
  1698: v_mul_legacy_f32_e32 v17, v33, v9
  169c: v_fmac_f32_e32 v16, v18, v11
  16a0: v_fmac_f32_e32 v21, v18, v8
  16a4: v_fmac_f32_e32 v4, v29, v10
  16a8: v_fmac_f32_e32 v6, v29, v7
  16ac: v_fmac_f32_e32 v17, v30, v8
  16b0: v_fmac_f32_e32 v20, v30, v11
  16b4: v_fmac_f32_e32 v16, v15, v10
  16b8: v_mul_legacy_f32_e32 v9, v4, v4
  16bc: v_fmac_f32_e32 v21, v15, v7
  16c0: v_mul_legacy_f32_e32 v8, v6, v6
  16c4: v_fmac_f32_e32 v20, v22, v10
  16c8: v_fmac_f32_e32 v17, v22, v7
  16cc: v_fmac_f32_e32 v9, v16, v16
  16d0: v_fmac_f32_e32 v8, v21, v21
  16d4: v_fmac_f32_e32 v9, v20, v20
  16d8: v_fmac_f32_e32 v8, v17, v17
  16dc: v_rsq_f32_e32 v7, v9
  16e0: v_rsq_f32_e32 v15, v8
  16e4: v_mul_legacy_f32_e32 v12, v7, v16
  16e8: v_mul_legacy_f32_e32 v11, v7, v4
  16ec: v_mul_legacy_f32_e32 v10, v7, v20
  16f0: v_mul_legacy_f32_e32 v9, v15, v21
  16f4: v_mul_legacy_f32_e32 v8, v15, v6
  16f8: v_mul_legacy_f32_e32 v7, v15, v17
L_16fc:
  16fc: s_mov_b32 exec_lo, s0
  1700: s_or_b32 s0, s8, s36
  1704: s_xor_b32 s0, s0, -1
  1708: s_and_saveexec_b32 s0, s0
  170c: s_cbranch_execz 53                                   ; -> L_17e4
  1710: s_mov_b32 s1, exec_lo
  1714: v_cmpx_ne_u32_e32 -1, v14
  1718: s_cbranch_execz 50                                   ; -> L_17e4
  171c: s_waitcnt lgkmcnt(0)
  1720: s_nop 0
  1724: s_nop 0
  1728: buffer_load_dwordx3 v[33:35], v14, s[16:19], 0 offen offset:32
  1730: buffer_load_dwordx3 v[15:17], v14, s[16:19], 0 offen offset:48
  1738: buffer_load_dwordx3 v[18:20], v14, s[16:19], 0 offen
  1740: buffer_load_dwordx3 v[21:23], v14, s[16:19], 0 offen offset:16
  1748: s_waitcnt vmcnt(1)
  174c: v_fma_f32 v13, v19, v26, v16
  1754: v_fmac_f32_e32 v17, v20, v26
  1758: v_mul_legacy_f32_e32 v29, v20, v9
  175c: v_fma_f32 v14, v18, v26, v15
  1764: v_mul_legacy_f32_e32 v16, v19, v9
  1768: v_mul_legacy_f32_e32 v30, v18, v9
  176c: v_mul_legacy_f32_e32 v20, v20, v12
  1770: v_mul_legacy_f32_e32 v24, v19, v12
  1774: v_mul_legacy_f32_e32 v12, v18, v12
  1778: s_waitcnt vmcnt(0)
  177c: v_fmac_f32_e32 v14, v21, v27
  1780: v_fmac_f32_e32 v13, v22, v27
  1784: v_fmac_f32_e32 v17, v23, v27
  1788: v_fmac_f32_e32 v24, v11, v22
  178c: v_fmac_f32_e32 v20, v11, v23
  1790: v_fmac_f32_e32 v30, v8, v21
  1794: v_fmac_f32_e32 v16, v8, v22
  1798: v_fmac_f32_e32 v29, v8, v23
  179c: v_fmac_f32_e32 v12, v11, v21
  17a0: v_fmac_f32_e32 v24, v10, v34
  17a4: v_fmac_f32_e32 v30, v7, v33
  17a8: v_fmac_f32_e32 v16, v7, v34
  17ac: v_fmac_f32_e32 v29, v7, v35
  17b0: v_fmac_f32_e32 v13, v34, v28
  17b4: v_fmac_f32_e32 v14, v33, v28
  17b8: v_fmac_f32_e32 v17, v35, v28
  17bc: v_fmac_f32_e32 v20, v10, v35
  17c0: v_fmac_f32_e32 v12, v10, v33
  17c4: v_mov_b32_e32 v27, v13
  17c8: v_mov_b32_e32 v26, v14
  17cc: v_mov_b32_e32 v28, v17
  17d0: v_mov_b32_e32 v11, v24
  17d4: v_mov_b32_e32 v10, v20
  17d8: v_mov_b32_e32 v9, v30
  17dc: v_mov_b32_e32 v8, v16
  17e0: v_mov_b32_e32 v7, v29
L_17e4:
  17e4: s_mov_b32 exec_lo, s0
  17e8: v_add_f32_e64 v4, |v11|, |v12|
  17f0: s_mov_b32 s0, 0xbc996e30                             ; 0xbc996e30=-0.0187293f
  17f8: v_mul_lo_u32 v2, v1, v2
  1800: s_waitcnt lgkmcnt(0)
  1804: s_mov_b32 s4, exec_lo
  1808: buffer_store_dwordx3 v[26:28], v1, s[12:15], 0 idxen
  1810: v_add_f32_e64 v4, v4, |v10|
  1818: v_rcp_f32_e32 v13, v4
  181c: v_mul_legacy_f32_e32 v5, v12, v13
  1820: v_mul_legacy_f32_e64 v6, v10, -v13 clamp
  1828: v_mul_legacy_f32_e32 v10, v11, v13
  182c: v_cmp_le_f32_e32 vcc_lo, 0, v5
  1830: v_cndmask_b32_e64 v19, -v6, v6, vcc_lo
  1838: v_cmp_le_f32_e32 vcc_lo, 0, v10
  183c: v_fmac_f32_e32 v19, v12, v13
  1840: v_cndmask_b32_e64 v6, -v6, v6, vcc_lo
  1848: v_sub_f32_e64 v4, 1.0, |v19|
  1850: v_fmac_f32_e32 v6, v11, v13
  1854: v_fma_f32 v5, v19, 0.5, 0.5 clamp
  185c: v_sub_f32_e64 v15, v4, |v6|
  1864: v_cmp_le_f32_e32 vcc_lo, 0, v6
  1868: v_fma_f32 v5, 0x447fc000, v5, 0.5                    ; 0x447fc000=1023f
  1874: v_max_f32_e64 v10, -v15, -v15 clamp
  187c: v_cvt_u32_f32_e32 v5, v5
  1880: v_cndmask_b32_e64 v11, v10, -v10, vcc_lo
  1888: v_cmp_le_f32_e32 vcc_lo, 0, v19
  188c: v_add_f32_e32 v11, v11, v6
  1890: v_cndmask_b32_e64 v10, v10, -v10, vcc_lo
  1898: v_fma_f32 v6, v6, 0.5, 0.5 clamp
  18a0: v_mul_legacy_f32_e32 v12, v11, v11
  18a4: v_add_f32_e32 v10, v10, v19
  18a8: v_fma_f32 v6, 0x447fc000, v6, 0.5                    ; 0x447fc000=1023f
  18b4: v_fmac_f32_e32 v12, v10, v10
  18b8: v_cvt_u32_f32_e32 v6, v6
  18bc: v_fmac_f32_e32 v12, v15, v15
  18c0: v_lshlrev_b32_e32 v6, 10, v6
  18c4: v_rsq_f32_e32 v12, v12
  18c8: v_mul_legacy_f32_e32 v13, v12, v15
  18cc: v_mul_legacy_f32_e32 v18, v11, v12
  18d0: v_mul_legacy_f32_e32 v10, v10, v12
  18d4: v_cmp_le_f32_e32 vcc_lo, 0, v13
  18d8: v_cndmask_b32_e64 v13, -1.0, 1.0, vcc_lo
  18e0: v_fma_f32 v4, v12, v15, v13
  18e8: v_mul_legacy_f32_e32 v17, v13, v10
  18ec: v_rcp_f32_e32 v4, v4
  18f0: v_mul_legacy_f32_e32 v12, v18, v4
  18f4: v_mul_legacy_f32_e32 v4, v4, v10
  18f8: v_mul_legacy_f32_e32 v14, v12, v10
  18fc: v_fma_f32 v4, v4, v17, -1.0
  1904: v_mul_legacy_f32_e32 v10, v13, v14
  1908: v_mul_legacy_f32_e32 v10, v8, v10
  190c: v_fmac_f32_e32 v10, v9, v4
  1910: v_fmac_f32_e32 v10, v7, v17
  1914: v_med3_f32 v15, v10, -1.0, 1.0
  191c: v_fma_f32 v10, v12, v18, -v13
  1924: v_sub_f32_e64 v12, 1.0, |v15|
  192c: v_mul_legacy_f32_e32 v8, v8, v10
  1930: v_fma_f32 v13, |v15|, s0, 0x3d981627                 ; 0x3d981627=0.074261f
  193c: v_sqrt_f32_e32 v10, v12
  1940: v_fmac_f32_e32 v8, v9, v14
  1944: v_fma_f32 v12, |v15|, v13, 0xbe593484                ; 0xbe593484=-0.2121144f
  1950: v_fmac_f32_e32 v8, v7, v18
  1954: v_fma_f32 v9, |v15|, v12, 0x3fc90da4                 ; 0x3fc90da4=1.570729f
  1960: v_cmp_gt_f32_e32 vcc_lo, 0, v8
  1964: v_mul_f32_e32 v7, v10, v9
  1968: v_fma_f32 v9, -v10, v9, 0x40490fdb                   ; 0x40490fdb=3.141593f
  1974: v_cndmask_b32_e64 v11, 0xbe22f983, 0.15915494, vcc_lo ; 0xbe22f983=-0.1591549f
  1980: v_cmp_nle_f32_e32 vcc_lo, 0, v15
  1984: v_cndmask_b32_e32 v4, v7, v9, vcc_lo
  1988: v_cmp_gt_f32_e32 vcc_lo, 0, v3
  198c: v_fma_f32 v4, v11, v4, 0.5 clamp
  1994: v_cndmask_b32_e64 v3, 0x80000000, -2.0, vcc_lo       ; 0x80000000=-0f
  19a0: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  19ac: v_or_b32_e32 v3, v5, v3
  19b0: v_cvt_u32_f32_e32 v4, v4
  19b4: v_lshlrev_b32_e32 v4, 20, v4
  19b8: v_or3_b32 v3, v3, v6, v4
  19c0: v_mov_b32_e32 v4, v3
  19c4: v_mov_b32_e32 v5, v3
  19c8: v_mov_b32_e32 v6, v3
  19cc: s_nop 0
L_19d0:
  19d0: v_readfirstlane_b32 s0, v0
  19d4: v_cmpx_eq_u32_e32 s0, v0
  19d8: s_load_dwordx4 s[0:3], s[10:11], s0
  19e0: s_waitcnt lgkmcnt(0)
  19e4: s_nop 0
  19e8: s_nop 0
  19ec: s_nop 0
  19f0: buffer_store_format_xyzw v[3:6], v2, s[0:3], 0 idxen
  19f8: s_andn2_wrexec_b32 s4, s4
  19fc: s_cbranch_execnz -12                                 ; -> L_19d0
  1a00: s_branch 0x91                                        ; -> L_1c48
  1a04: s_nop 0
L_1a08:
  1a08: s_waitcnt lgkmcnt(0)
  1a0c: s_nop 0
  1a10: s_nop 0
  1a14: buffer_store_dwordx3 v[4:6], v1, s[12:15], 0 idxen
  1a1c: v_add_f32_e64 v4, |v11|, |v12|
  1a24: v_mul_lo_u32 v1, v1, v2
  1a2c: s_mov_b32 s7, exec_lo
  1a30: s_mov_b32 s23, exec_lo
  1a34: v_add_f32_e64 v4, v4, |v10|
  1a3c: v_rcp_f32_e32 v13, v4
  1a40: v_mul_legacy_f32_e32 v5, v12, v13
  1a44: v_mul_legacy_f32_e32 v6, v11, v13
  1a48: v_mul_legacy_f32_e64 v10, v10, -v13 clamp
  1a50: v_cmp_le_f32_e32 vcc_lo, 0, v5
  1a54: v_cmp_le_f32_e64 s0, 0, v6
  1a5c: v_cndmask_b32_e64 v14, -v10, v10, vcc_lo
  1a64: v_cndmask_b32_e64 v6, -v10, v10, s0
  1a6c: v_fmac_f32_e32 v14, v12, v13
  1a70: v_fmac_f32_e32 v6, v11, v13
  1a74: v_sub_f32_e64 v11, 1.0, |v14|
  1a7c: v_cmp_le_f32_e32 vcc_lo, 0, v14
  1a80: v_cmp_le_f32_e64 s0, 0, v6
  1a88: v_fma_f32 v10, v6, 0.5, 0.5 clamp
  1a90: v_fma_f32 v4, v14, 0.5, 0.5 clamp
  1a98: v_sub_f32_e64 v11, v11, |v6|
  1aa0: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  1aac: v_max_f32_e64 v12, -v11, -v11 clamp
  1ab4: v_cvt_u32_f32_e32 v4, v4
  1ab8: v_cndmask_b32_e64 v15, v12, -v12, vcc_lo
  1ac0: v_cndmask_b32_e64 v12, v12, -v12, s0
  1ac8: s_mov_b32 s0, 0xbc996e30                             ; 0xbc996e30=-0.0187293f
  1ad0: v_add_f32_e32 v5, v15, v14
  1ad4: v_add_f32_e32 v6, v12, v6
  1ad8: v_mul_legacy_f32_e32 v12, v6, v6
  1adc: v_fmac_f32_e32 v12, v5, v5
  1ae0: v_fmac_f32_e32 v12, v11, v11
  1ae4: v_rsq_f32_e32 v12, v12
  1ae8: v_mul_legacy_f32_e32 v13, v12, v11
  1aec: v_mul_legacy_f32_e32 v6, v6, v12
  1af0: v_mul_legacy_f32_e32 v18, v5, v12
  1af4: v_cmp_le_f32_e32 vcc_lo, 0, v13
  1af8: v_cndmask_b32_e64 v13, -1.0, 1.0, vcc_lo
  1b00: v_fma_f32 v11, v12, v11, v13
  1b08: v_mul_legacy_f32_e32 v16, v13, v18
  1b0c: v_rcp_f32_e32 v11, v11
  1b10: v_mul_legacy_f32_e32 v12, v6, v11
  1b14: v_mul_legacy_f32_e32 v5, v11, v18
  1b18: v_fma_f32 v19, v12, v6, -v13
  1b20: v_mul_legacy_f32_e32 v14, v12, v18
  1b24: v_fma_f32 v23, v5, v16, -1.0
  1b2c: v_mul_legacy_f32_e32 v12, v8, v19
  1b30: v_mul_legacy_f32_e32 v11, v13, v14
  1b34: v_fmac_f32_e32 v12, v9, v14
  1b38: v_fmac_f32_e32 v12, v7, v6
  1b3c: v_mul_legacy_f32_e32 v6, v8, v11
  1b40: v_cmp_gt_f32_e32 vcc_lo, 0, v12
  1b44: v_fmac_f32_e32 v6, v9, v23
  1b48: v_fmac_f32_e32 v6, v7, v16
  1b4c: v_med3_f32 v5, v6, -1.0, 1.0
  1b54: v_fma_f32 v7, |v5|, s0, 0x3d981627                   ; 0x3d981627=0.074261f
  1b60: v_sub_f32_e64 v6, 1.0, |v5|
  1b68: v_cmp_nle_f32_e64 s0, 0, v5
  1b70: v_fma_f32 v7, |v5|, v7, 0xbe593484                   ; 0xbe593484=-0.2121144f
  1b7c: v_sqrt_f32_e32 v6, v6
  1b80: v_fma_f32 v7, |v5|, v7, 0x3fc90da4                   ; 0x3fc90da4=1.570729f
  1b8c: v_mul_f32_e32 v8, v6, v7
  1b90: v_fma_f32 v6, -v6, v7, 0x40490fdb                    ; 0x40490fdb=3.141593f
  1b9c: v_cndmask_b32_e64 v5, v8, v6, s0
  1ba4: v_cndmask_b32_e64 v6, 0xbe22f983, 0.15915494, vcc_lo ; 0xbe22f983=-0.1591549f
  1bb0: s_waitcnt vmcnt(0)
  1bb4: v_cmp_gt_f32_e32 vcc_lo, 0, v3
  1bb8: v_fma_f32 v5, v6, v5, 0.5 clamp
  1bc0: v_fma_f32 v6, 0x447fc000, v10, 0.5                   ; 0x447fc000=1023f
  1bcc: v_cndmask_b32_e64 v3, 0x80000000, -2.0, vcc_lo       ; 0x80000000=-0f
  1bd8: v_fma_f32 v5, 0x447fc000, v5, 0.5                    ; 0x447fc000=1023f
  1be4: v_cvt_u32_f32_e32 v6, v6
  1be8: v_or_b32_e32 v3, v4, v3
  1bec: v_cvt_u32_f32_e32 v5, v5
  1bf0: v_lshlrev_b32_e32 v6, 10, v6
  1bf4: v_lshlrev_b32_e32 v5, 20, v5
  1bf8: v_or3_b32 v3, v3, v6, v5
  1c00: v_mov_b32_e32 v4, v3
  1c04: v_mov_b32_e32 v5, v3
  1c08: v_mov_b32_e32 v6, v3
  1c0c: s_nop 0
L_1c10:
  1c10: v_readfirstlane_b32 s0, v0
  1c14: v_cmpx_eq_u32_e32 s0, v0
  1c18: s_load_dwordx4 s[0:3], s[10:11], s0
  1c20: s_waitcnt lgkmcnt(0)
  1c24: s_nop 0
  1c28: s_nop 0
  1c2c: s_nop 0
  1c30: buffer_store_format_xyzw v[3:6], v1, s[0:3], 0 idxen
  1c38: s_andn2_wrexec_b32 s23, s23
  1c3c: s_cbranch_execnz -12                                 ; -> L_1c10
  1c40: s_mov_b32 exec_lo, s7
  1c44: s_branch 2                                           ; -> L_1c50
L_1c48:
  1c48: s_endpgm
  1c4c: s_nop 0
L_1c50:
  1c50: s_branch -1385                                       ; -> L_06b0
  1c54: s_endpgm
