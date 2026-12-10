; ============================================================================
; SHADER: ped_standard_head_cs:CS_ReconstructBlendshapeNormals_409d09f7_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x638 (1232B, header) | INSNS: 211 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 76 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 73 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 74 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  8 stride=1 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s2, s5
  0018: s_mov_b32 s5, 0
  001c: v_lshl_add_u32 v2, s2, 8, v0
  0024: s_load_dwordx4 s[12:15], s[4:5], 0x80
  002c: s_waitcnt lgkmcnt(0)
  0030: s_buffer_load_dwordx4 s[8:11], s[12:15], 4
  0038: s_waitcnt lgkmcnt(0)
  003c: v_cmpx_gt_u32_e32 s8, v2
  0040: s_cbranch_execz 0x122                                ; -> L_04cc
  0044: s_load_dwordx4 s[16:19], s[4:5], 32
  004c: v_lshlrev_b32_e32 v3, 1, v2
  0050: s_load_dwordx4 s[0:3], s[4:5], 96
  0058: s_buffer_load_dwordx2 s[8:9], s[12:15], 48
  0060: v_add_lshl_u32 v3, v1, v3, 2
  0068: s_waitcnt lgkmcnt(0)
  006c: buffer_load_dword v13, v3, s[16:19], 0 offen
  0074: s_waitcnt vmcnt(0)
  0078: v_bfe_u32 v3, v13, 16, 16
  0080: v_lshl_add_u32 v3, v3, 3, s8
  0088: buffer_load_dwordx2 v[3:4], v3, s[0:3], 0 offen offset:28
  0090: buffer_load_dwordx3 v[6:8], off, s[0:3], s8 offset:16
  0098: buffer_load_dwordx4 v[9:12], off, s[0:3], s8
  00a0: s_waitcnt vmcnt(2)
  00a4: v_lshlrev_b32_e32 v5, 8, v4
  00a8: v_lshrrev_b32_e32 v14, 8, v3
  00ac: s_waitcnt vmcnt(0)
  00b0: v_readfirstlane_b32 s11, v12
  00b4: v_perm_b32 v3, v5, v3, 0xc060500
  00c0: v_cvt_f32_u32_e32 v19, v14
  00c4: v_cvt_f32_u32_sdwa v14, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  00cc: s_cmp_eq_u32 s11, 0
  00d0: v_cvt_f32_u32_e32 v5, v3
  00d4: v_fma_f32 v3, v19, v6, v9
  00dc: v_fma_f32 v4, v5, v7, v10
  00e4: v_fma_f32 v5, v14, v8, v11
  00ec: s_cbranch_scc1 9                                     ; -> L_0114
  00f0: s_cmp_eq_u32 s11, 1
  00f4: s_cselect_b64 s[6:7], exec, 0
  00f8: v_cndmask_b32_e64 v12, v3, v4, s[6:7]
  0100: v_cndmask_b32_e64 v4, v4, v5, s[6:7]
  0108: v_cndmask_b32_e64 v3, v5, v3, s[6:7]
  0110: v_mov_b32_e32 v5, v12
L_0114:
  0114: v_lshlrev_b32_e32 v12, 3, v13
  0118: s_cmp_eq_u32 s11, 0
  011c: v_and_b32_e32 v12, 0x7fff8, v12
  0124: v_add_nc_u32_e32 v12, s8, v12
  0128: buffer_load_dwordx2 v[12:13], v12, s[0:3], 0 offen offset:28
  0130: s_waitcnt vmcnt(0)
  0134: v_lshlrev_b32_e32 v14, 8, v13
  0138: v_lshrrev_b32_e32 v15, 8, v12
  013c: v_cvt_f32_u32_sdwa v13, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0144: v_perm_b32 v12, v14, v12, 0xc060500
  0150: v_cvt_f32_u32_e32 v15, v15
  0154: v_fma_f32 v8, v13, v8, v11
  015c: v_cvt_f32_u32_e32 v12, v12
  0160: v_fmac_f32_e32 v9, v15, v6
  0164: v_fma_f32 v7, v12, v7, v10
  016c: s_cbranch_scc1 9                                     ; -> L_0194
  0170: s_cmp_eq_u32 s11, 1
  0174: s_cselect_b64 s[6:7], exec, 0
  0178: v_cndmask_b32_e64 v6, v9, v7, s[6:7]
  0180: v_cndmask_b32_e64 v7, v7, v8, s[6:7]
  0188: v_cndmask_b32_e64 v9, v8, v9, s[6:7]
  0190: v_mov_b32_e32 v8, v6
L_0194:
  0194: v_lshlrev_b32_e32 v6, 1, v0
  0198: v_sub_f32_e32 v5, v5, v8
  019c: v_sub_f32_e32 v4, v4, v7
  01a0: v_sub_f32_e32 v3, v3, v9
  01a4: v_add_nc_u32_e32 v0, v1, v6
  01a8: v_lshlrev_b32_e32 v10, 2, v0
  01ac: v_lshl_add_u32 v10, v0, 3, v10
  01b4: ds_write2_b32 v10, v5, v4 offset1:1
  01bc: ds_write_b32 v10, v3 offset:8
  01c4: s_waitcnt lgkmcnt(0)
  01c8: s_barrier
  01cc: v_cmpx_eq_u32_e32 0, v1
  01d0: s_cbranch_execz 0xbe                                 ; -> L_04cc
  01d4: s_load_dwordx4 s[16:19], s[4:5], 64
  01dc: v_lshlrev_b32_e32 v0, 2, v2
  01e0: s_mov_b64 s[6:7], exec
  01e4: s_waitcnt lgkmcnt(0)
  01e8: buffer_load_dword v1, v0, s[16:19], 0 offen
  01f0: s_waitcnt vmcnt(0)
  01f4: v_cmpx_gt_u32_e32 0xffff0000, v1
  01fc: s_cbranch_execz 49                                   ; -> L_02c4
  0200: v_lshlrev_b32_e32 v1, 2, v6
  0204: s_add_i32 s11, s9, s8
  0208: v_add_nc_u32_e32 v0, s11, v0
  020c: v_lshl_add_u32 v5, v6, 3, v1
  0214: ds_read2_b32 v[10:11], v5 offset1:1
  021c: ds_read2_b32 v[3:4], v5 offset0:2 offset1:3
  0224: ds_read2_b32 v[5:6], v5 offset0:4 offset1:5
  022c: s_waitcnt lgkmcnt(1)
  0230: v_mul_legacy_f32_e32 v7, v11, v4
  0234: s_waitcnt lgkmcnt(0)
  0238: v_mul_legacy_f32_e32 v2, v10, v6
  023c: v_mul_legacy_f32_e32 v9, v3, v5
  0240: v_fma_f32 v1, v10, v5, -v7
  0248: v_fma_f32 v3, v3, v4, -v2
  0250: v_fma_f32 v2, v11, v6, -v9
  0258: v_mul_legacy_f32_e32 v4, 0.5, v1
  025c: v_mul_legacy_f32_e32 v7, v3, v3
  0260: v_fmac_f32_e32 v7, v2, v2
  0264: v_fmac_f32_e32 v7, v1, v1
  0268: v_rsq_f32_e32 v1, v7
  026c: v_mul_legacy_f32_e32 v5, 0.5, v1
  0270: v_fma_f32 v1, v4, v1, 0.5 clamp
  0278: v_fma_f32 v3, v5, v3, 0.5 clamp
  0280: v_fma_f32 v2, v5, v2, 0.5 clamp
  0288: v_mul_legacy_f32_e32 v1, 0x447fc000, v1              ; 0x447fc000=1023f
  0290: v_mul_legacy_f32_e32 v3, 0x447fc000, v3              ; 0x447fc000=1023f
  0298: v_mul_legacy_f32_e32 v2, 0x447fc000, v2              ; 0x447fc000=1023f
  02a0: v_cvt_u32_f32_e32 v1, v1
  02a4: v_cvt_u32_f32_e32 v3, v3
  02a8: v_cvt_u32_f32_e32 v2, v2
  02ac: v_lshlrev_b32_e32 v1, 20, v1
  02b0: v_lshlrev_b32_e32 v3, 10, v3
  02b4: v_add3_u32 v1, v3, v2, v1
  02bc: buffer_store_dword v1, v0, s[0:3], 0 offen
L_02c4:
  02c4: s_andn2_b64 exec, s[6:7], exec
  02c8: s_cbranch_execz 0x80                                 ; -> L_04cc
  02cc: s_buffer_load_dwordx2 s[12:13], s[12:15], 32
  02d4: s_load_dwordx4 s[4:7], s[4:5], null
  02dc: v_and_b32_e32 v1, 0xffff, v1
  02e4: s_waitcnt lgkmcnt(0)
  02e8: v_mul_lo_u32 v1, s13, v1
  02f0: v_add_nc_u32_e32 v1, s12, v1
  02f4: buffer_load_dword v1, v1, s[4:7], 0 offen
  02fc: v_nop
  0300: s_and_b32 s4, s10, 2
  0304: s_cmp_eq_u32 s4, 0
  0308: s_cbranch_scc0 20                                    ; -> L_035c
  030c: s_waitcnt vmcnt(0)
  0310: v_and_b32_e32 v2, 0x3ff, v1
  0318: v_bfe_u32 v3, v1, 10, 10
  0320: v_bfe_u32 v1, v1, 20, 10
  0328: v_cvt_f32_u32_e32 v2, v2
  032c: v_cvt_f32_u32_e32 v3, v3
  0330: v_cvt_f32_u32_e32 v4, v1
  0334: v_fma_f32 v1, 0x3b002008, v2, -1.0                   ; 0x3b002008=0.001955034f
  0340: v_fma_f32 v2, 0x3b002008, v3, -1.0                   ; 0x3b002008=0.001955034f
  034c: v_fma_f32 v3, 0x3b002008, v4, -1.0                   ; 0x3b002008=0.001955034f
  0358: s_branch 69                                          ; -> L_0470
L_035c:
  035c: s_mov_b64 s[4:5], exec
  0360: s_waitcnt vmcnt(0)
  0364: v_cmpx_gt_i32_e32 0, v1
  0368: s_cbranch_execz 33                                   ; -> L_03f0
  036c: v_and_b32_e32 v2, 0x3ff, v1
  0374: v_bfe_u32 v1, v1, 10, 10
  037c: v_cvt_f32_u32_e32 v2, v2
  0380: v_cvt_f32_u32_e32 v1, v1
  0384: v_fma_f32 v2, 0x3b002008, v2, -1.0                   ; 0x3b002008=0.001955034f
  0390: v_fma_f32 v1, 0x3b002008, v1, -1.0                   ; 0x3b002008=0.001955034f
  039c: v_sub_f32_e64 v3, 1.0, |v2|
  03a4: v_cmp_le_f32_e32 vcc, 0, v1
  03a8: v_sub_f32_e64 v3, v3, |v1|
  03b0: v_max_f32_e64 v4, -v3, -v3 clamp
  03b8: v_cndmask_b32_e64 v7, v4, -v4, vcc
  03c0: v_cmp_le_f32_e32 vcc, 0, v2
  03c4: v_add_f32_e32 v5, v7, v1
  03c8: v_cndmask_b32_e64 v4, v4, -v4, vcc
  03d0: v_add_f32_e32 v1, v4, v2
  03d4: v_mul_legacy_f32_e32 v2, v5, v5
  03d8: v_fmac_f32_e32 v2, v1, v1
  03dc: v_fmac_f32_e32 v2, v3, v3
  03e0: v_rsq_f32_e32 v4, v2
  03e4: v_mul_legacy_f32_e32 v1, v1, v4
  03e8: v_mul_legacy_f32_e32 v2, v5, v4
  03ec: v_mul_legacy_f32_e32 v3, v4, v3
L_03f0:
  03f0: s_andn2_b64 exec, s[4:5], exec
  03f4: s_cbranch_execz 29                                   ; -> L_046c
  03f8: v_cvt_f32_ubyte0_e32 v2, v1
  03fc: v_cvt_f32_ubyte1_e32 v1, v1
  0400: v_fma_f32 v2, 0x3c008081, v2, -1.0                   ; 0x3c008081=0.007843138f
  040c: v_fma_f32 v1, 0x3c008081, v1, -1.0                   ; 0x3c008081=0.007843138f
  0418: v_sub_f32_e64 v3, 1.0, |v2|
  0420: v_cmp_le_f32_e32 vcc, 0, v1
  0424: v_sub_f32_e64 v3, v3, |v1|
  042c: v_max_f32_e64 v4, -v3, -v3 clamp
  0434: v_cndmask_b32_e64 v7, v4, -v4, vcc
  043c: v_cmp_le_f32_e32 vcc, 0, v2
  0440: v_add_f32_e32 v5, v7, v1
  0444: v_cndmask_b32_e64 v4, v4, -v4, vcc
  044c: v_add_f32_e32 v1, v4, v2
  0450: v_mul_legacy_f32_e32 v2, v5, v5
  0454: v_fmac_f32_e32 v2, v1, v1
  0458: v_fmac_f32_e32 v2, v3, v3
  045c: v_rsq_f32_e32 v4, v2
  0460: v_mul_legacy_f32_e32 v1, v1, v4
  0464: v_mul_legacy_f32_e32 v2, v5, v4
  0468: v_mul_legacy_f32_e32 v3, v4, v3
L_046c:
  046c: s_mov_b64 exec, s[4:5]
L_0470:
  0470: v_fma_f32 v2, v2, 0.5, 0.5 clamp
  0478: v_fma_f32 v3, v3, 0.5, 0.5 clamp
  0480: v_fma_f32 v1, v1, 0.5, 0.5 clamp
  0488: s_add_i32 s4, s9, s8
  048c: v_mul_legacy_f32_e32 v2, 0x447fc000, v2              ; 0x447fc000=1023f
  0494: v_mul_legacy_f32_e32 v3, 0x447fc000, v3              ; 0x447fc000=1023f
  049c: v_mul_legacy_f32_e32 v1, 0x447fc000, v1              ; 0x447fc000=1023f
  04a4: v_add_nc_u32_e32 v0, s4, v0
  04a8: v_cvt_u32_f32_e32 v2, v2
  04ac: v_cvt_u32_f32_e32 v3, v3
  04b0: v_cvt_u32_f32_e32 v1, v1
  04b4: v_lshlrev_b32_e32 v2, 10, v2
  04b8: v_lshlrev_b32_e32 v3, 20, v3
  04bc: v_add3_u32 v1, v2, v1, v3
  04c4: buffer_store_dword v1, v0, s[0:3], 0 offen
L_04cc:
  04cc: s_endpgm
