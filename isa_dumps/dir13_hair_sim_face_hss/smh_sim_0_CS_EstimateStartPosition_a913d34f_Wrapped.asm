; ============================================================================
; SHADER: smh_sim_0:CS_EstimateStartPosition_a913d34f_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x13ec (4740B, header) | INSNS: 918 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 73 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 20 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x108 (264) reg=  6 stride=36 dw=4
;   cbv  root=constants    slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=79 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=80 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=81 tbl_off=0x038
;   slot= 1 type=constants      sgpr=s5..s8 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s9..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_mul_i32 s31, s8, 0x150
  0014: s_load_dwordx4 s[12:15], s[4:5], 0x2a0
  001c: s_add_i32 s0, s31, 0x120
  0024: s_mov_b32 s16, s9
  0028: s_mov_b32 s17, 0
  002c: v_lshl_add_u32 v9, s10, 5, v0
  0034: s_waitcnt lgkmcnt(0)
  0038: s_buffer_load_dword s0, s[12:15], s0
  0040: s_waitcnt lgkmcnt(0)
  0044: s_lshl_b32 s30, s0, 5
  0048: s_load_dwordx4 s[16:19], s[16:17], s30
  0050: s_waitcnt lgkmcnt(0)
  0054: s_buffer_load_dword s0, s[16:19], 88
  005c: s_waitcnt lgkmcnt(0)
  0060: s_and_b32 s0, s0, 0xffff
  0068: v_cmpx_gt_u32_e32 s0, v9
  006c: s_cbranch_execz 0x484                                ; -> L_1280
  0070: s_add_i32 s0, s31, 84
  0078: s_add_i32 s1, s31, 0x140
  0080: s_buffer_load_dword s0, s[12:15], s0
  0088: s_buffer_load_dword s39, s[12:15], s1
  0090: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  0098: s_movk_i32 s7, 0xff
  009c: s_load_dwordx4 s[20:23], s[4:5], 0x420
  00a4: s_add_i32 s3, s31, 0x68
  00ac: s_add_i32 s24, s31, 0x144
  00b4: s_buffer_load_dword s3, s[12:15], s3
  00bc: s_buffer_load_dword s24, s[12:15], s24
  00c4: s_add_i32 s1, s31, 0x64
  00cc: s_add_i32 s25, s31, 0xf0
  00d4: s_buffer_load_dword s1, s[12:15], s1
  00dc: v_lshlrev_b32_e32 v3, 2, v9
  00e0: s_buffer_load_dword s41, s[12:15], s25
  00e8: v_mov_b32_e32 v10, 0
  00ec: v_mov_b32_e32 v7, 0
  00f0: v_mov_b32_e32 v8, 0
  00f4: v_lshl_add_u32 v3, v9, 3, v3
  00fc: s_waitcnt lgkmcnt(0)
  0100: s_and_b32 s40, s0, s7
  0104: s_add_i32 s0, s31, 96
  010c: v_mul_lo_u32 v0, s40, v9
  0114: s_buffer_load_dword s0, s[12:15], s0
  011c: s_lshr_b32 s27, s3, 16
  0120: v_add_nc_u32_e32 v6, s24, v3
  0124: v_cvt_f32_f16_e32 v12, s3
  0128: v_lshl_add_u32 v5, v0, 4, s39
  0130: s_lshr_b32 s26, s1, 16
  0134: v_cvt_f32_f16_e32 v11, s1
  0138: v_cvt_f32_f16_e32 v14, s26
  013c: v_cvt_f32_f16_e32 v15, s27
  0140: buffer_load_dwordx2 v[1:2], v5, s[8:11], 0 offen
  0148: v_readfirstlane_b32 s71, v12
  014c: v_readfirstlane_b32 s70, v11
  0150: v_add_nc_u32_e32 v17, s41, v0
  0154: v_readfirstlane_b32 s73, v14
  0158: v_readfirstlane_b32 s74, v15
  015c: v_add_nc_u32_e32 v5, 12, v5
  0160: s_waitcnt lgkmcnt(0)
  0164: v_cvt_f32_f16_e32 v4, s0
  0168: s_lshr_b32 s25, s0, 16
  016c: s_cmp_lt_u32 s40, 2
  0170: v_cvt_f32_f16_e32 v13, s25
  0174: v_readfirstlane_b32 s69, v4
  0178: v_readfirstlane_b32 s72, v13
  017c: s_waitcnt vmcnt(0)
  0180: v_cvt_f32_u32_sdwa v2, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0188: v_cvt_f32_u32_sdwa v3, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0190: v_cvt_f32_u32_sdwa v1, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0198: v_mul_legacy_f32_e32 v2, 0x37800080, v2              ; 0x37800080=1.525902e-05f
  01a0: v_mul_legacy_f32_e32 v3, 0x37800080, v3              ; 0x37800080=1.525902e-05f
  01a8: v_mul_legacy_f32_e32 v4, 0x37800080, v1              ; 0x37800080=1.525902e-05f
  01b0: v_fma_mix_f32 v1, v2, s3, s3 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01b8: v_fma_mix_f32 v2, v3, s0, s0 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01c0: v_fma_mix_f32 v3, v4, s1, s1 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  01c8: v_mov_b32_e32 v4, v1
  01cc: buffer_store_dwordx3 v[2:4], v17, s[20:23], 0 idxen
  01d4: buffer_store_dwordx3 v[2:4], v17, s[20:23], 0 idxen offset:12
  01dc: buffer_store_dwordx2 v[7:8], v17, s[20:23], 0 idxen offset:24
  01e4: buffer_store_dword v10, v17, s[20:23], 0 idxen offset:32
  01ec: s_cbranch_scc1 0x424                                 ; -> L_1280
  01f0: buffer_load_dwordx3 v[13:15], v6, s[8:11], 0 offen
  01f8: buffer_load_dword v16, v5, s[8:11], 0 offen
  0200: s_add_i32 s0, s31, 60
  0204: s_movk_i32 s42, 76
  0208: s_buffer_load_dword s0, s[12:15], s0
  0210: v_cvt_f32_u32_e32 v4, s2
  0214: v_cmp_ne_u32_e64 vcc_lo, s2, 0
  021c: s_buffer_load_dwordx2 s[36:37], s[16:19], 52
  0224: s_mov_b32 s84, 1
  0228: s_mov_b32 s60, 0x41c80000                            ; 0x41c80000=25f
  0230: v_mul_legacy_f32_e32 v4, 0x39800801, v4              ; 0x39800801=0.0002442003f
  0238: s_mov_b32 s61, 0xbb808081                            ; 0xbb808081=-0.003921569f
  0240: s_waitcnt lgkmcnt(0)
  0244: v_cvt_f32_f16_e32 v7, s0
  0248: s_add_i32 s0, s31, s42
  024c: s_buffer_load_dword s28, s[12:15], s0
  0254: s_add_i32 s0, s31, 0xa8
  025c: v_cndmask_b32_e32 v4, v7, v4, vcc_lo
  0260: s_buffer_load_dword s0, s[12:15], s0
  0268: v_max_f32_e32 v4, 0x3b360b61, v4                     ; 0x3b360b61=0.002777778f
  0270: v_rcp_f32_e32 v4, v4
  0274: s_waitcnt lgkmcnt(0)
  0278: v_cvt_f32_ubyte1_e32 v5, s28
  027c: v_cvt_f32_ubyte2_e32 v19, s28
  0280: v_cvt_f32_ubyte0_e32 v7, s0
  0284: s_lshr_b32 s43, s0, 24
  0288: s_add_i32 s0, s31, 64
  028c: v_mul_legacy_f32_e32 v5, 0x321b6a09, v5              ; 0x321b6a09=f16(3090,0.1908)
  0294: s_buffer_load_dwordx4 s[0:3], s[12:15], s0
  029c: v_mul_legacy_f32_e32 v5, v5, v7
  02a0: v_readfirstlane_b32 s75, v5
  02a4: s_waitcnt lgkmcnt(0)
  02a8: s_lshr_b32 s3, s0, 16
  02ac: v_cvt_f32_f16_e32 v5, s3
  02b0: s_lshr_b32 s3, s28, 1
  02b4: s_and_b32 s3, 1, s3
  02b8: v_cmp_eq_u32_e64 vcc_lo, s3, 1
  02c0: v_cndmask_b32_e32 v5, 0, v5, vcc_lo
  02c4: v_readfirstlane_b32 s76, v5
  02c8: v_cvt_f32_f16_e32 v5, s0
  02cc: s_lshr_b32 s0, s1, 16
  02d0: v_cndmask_b32_e32 v5, 0, v5, vcc_lo
  02d4: s_waitcnt vmcnt(1)
  02d8: v_mul_legacy_f32_e32 v6, v13, v4
  02dc: v_fmac_f32_e64 v5, -v13, v4 div:2
  02e4: v_cvt_f32_f16_e32 v13, s1
  02e8: v_mul_legacy_f32_e32 v7, v14, v4
  02ec: v_fma_mixlo_f16 v8, v6, s6, 0
  02f4: v_mul_legacy_f32_e32 v12, v5, v5
  02f8: v_cndmask_b32_e32 v13, 0, v13, vcc_lo
  02fc: v_fma_mixlo_f16 v10, v7, s6, 0
  0304: v_fmac_f32_e64 v13, -v14, v4 div:2
  030c: v_cvt_f32_f16_e32 v14, s2
  0310: v_lshlrev_b32_e32 v10, 16, v10
  0314: v_fmac_f32_e32 v12, v13, v13
  0318: v_cndmask_b32_e32 v14, 0, v14, vcc_lo
  031c: v_or_b32_sdwa v8, v10, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0324: v_mul_legacy_f32_e32 v10, v15, v4
  0328: v_fmac_f32_e64 v14, -v15, v4 div:2
  0330: v_cvt_f32_f16_e32 v4, s0
  0334: s_lshr_b32 s0, s2, 16
  0338: v_fma_mixlo_f16 v11, v10, s6, 0
  0340: s_waitcnt vmcnt(0)
  0344: v_cvt_f32_f16_e32 v15, v16
  0348: v_fmac_f32_e32 v12, v14, v14
  034c: v_cndmask_b32_e32 v4, 0, v4, vcc_lo
  0350: v_and_b32_e32 v11, 0xffff, v11
  0358: v_readfirstlane_b32 s77, v4
  035c: v_cvt_f32_f16_e32 v4, s0
  0360: s_add_i32 s0, s31, 48
  0364: s_buffer_load_dwordx4 s[24:27], s[12:15], s0
  036c: s_buffer_load_dword s0, s[16:19], null
  0374: s_buffer_load_dword s1, s[16:19], 0x6c
  037c: v_cndmask_b32_e32 v4, 0, v4, vcc_lo
  0380: s_buffer_load_dword s46, s[16:19], 0x74
  0388: v_readfirstlane_b32 s78, v4
  038c: s_waitcnt lgkmcnt(0)
  0390: v_cvt_f32_f16_e32 v4, s24
  0394: s_lshr_b32 s27, s26, 16
  0398: s_lshr_b32 s44, s24, 16
  039c: s_lshr_b32 s45, s25, 16
  03a0: v_lshl_add_u32 v16, v9, 2, s0
  03a8: v_readfirstlane_b32 s79, v4
  03ac: v_cvt_f32_ubyte0_e32 v4, s1
  03b0: v_cvt_f32_f16_e32 v47, s26
  03b4: v_cvt_f32_f16_e32 v46, s27
  03b8: v_mul_legacy_f32_e32 v4, 0x3b172dc6, v4              ; 0x3b172dc6=0.002306805f
  03c0: v_mul_legacy_f32_e32 v45, v4, v19
  03c4: v_cvt_f32_ubyte3_e32 v4, s1
  03c8: s_buffer_load_dword s47, s[16:19], 68
  03d0: s_buffer_load_dword s1, s[16:19], 80
  03d8: s_buffer_load_dword s2, s[16:19], 92
  03e0: v_mul_legacy_f32_e32 v44, 0xbc40c0c2, v4             ; 0xbc40c0c2=-0.01176471f
  03e8: s_waitcnt lgkmcnt(0)
  03ec: s_add_i32 s47, s47, 4
  03f0: s_cmp_lg_u32 s46, 0
  03f4: s_cselect_b32 s48, exec_lo, 0
  03f8: s_and_b32 s49, s2, s7
  03fc: s_load_dwordx4 s[4:7], s[4:5], 0x2c0
  0404: v_cvt_f32_ubyte0_e32 v4, s49
  0408: s_sub_i32 s3, 0, s49
  040c: v_rcp_iflag_f32_e32 v4, v4
  0410: v_mul_legacy_f32_e32 v4, 0x4f7ffffe, v4
  0418: v_cvt_u32_f32_e32 v4, v4
  041c: v_readfirstlane_b32 s2, v4
  0420: s_mul_i32 s3, s3, s2
  0424: s_mul_hi_u32 s3, s2, s3
  0428: s_add_i32 s38, s2, s3
  042c: s_lshr_b32 s2, s1, 8
  0430: s_and_b32 s2, 1, s2
  0434: s_cmp_eq_u32 s2, 1
  0438: s_cselect_b32 s2, exec_lo, 0
  043c: s_lshr_b32 s1, s1, 9
  0440: s_and_b32 s1, 1, s1
  0444: s_cmp_eq_u32 s1, 1
  0448: s_cselect_b32 s50, exec_lo, 0
  044c: s_cmp_lg_u32 s43, 0
  0450: s_cselect_b32 s51, exec_lo, 0
  0454: s_add_i32 s52, s31, 0xb8
  045c: s_add_i32 s53, s31, 0xbc
  0464: s_add_i32 s54, s31, 0xa0
  046c: s_add_i32 s55, s31, 0x114
  0474: s_add_i32 s56, s31, 0xf8
  047c: s_xor_b32 s57, s2, -1
  0480: s_add_i32 s58, s31, 0xb0
  0488: s_add_i32 s59, s31, 0xac
L_0490:
  0490: v_add_nc_u32_e32 v4, s84, v0
  0494: v_lshlrev_b32_e32 v21, 4, v4
  0498: v_add_nc_u32_e32 v9, s39, v21
  049c: buffer_load_dwordx3 v[18:20], v9, s[8:11], 0 offen
  04a4: v_lshl_add_u32 v9, v4, 3, s47
  04ac: buffer_load_dword v22, v9, s[16:19], 0 offen
  04b4: s_waitcnt vmcnt(1)
  04b8: v_cvt_f32_u32_sdwa v9, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  04c0: v_cvt_f32_u32_sdwa v17, v19 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  04c8: v_cvt_f32_u32_sdwa v20, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  04d0: v_mul_legacy_f32_e32 v9, 0x37800080, v9              ; 0x37800080=1.525902e-05f
  04d8: v_mul_legacy_f32_e32 v17, 0x37800080, v17            ; 0x37800080=1.525902e-05f
  04e0: v_mul_legacy_f32_e32 v20, 0x37800080, v20            ; 0x37800080=1.525902e-05f
  04e8: s_waitcnt vmcnt(0)
  04ec: v_cvt_f32_f16_sdwa v22, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  04f4: v_fma_f32 v9, v9, s73, s70
  04fc: v_fma_f32 v17, v17, s72, s69
  0504: v_fma_f32 v33, v20, s74, s71
  050c: v_fma_mix_f32 v23, s45, 1.0, -v9 op_sel_hi:[1,0,0]
  0514: v_fma_mix_f32 v24, s44, 1.0, -v17 op_sel_hi:[1,0,0]
  051c: v_fma_mix_f32 v25, s27, 1.0, -v33 op_sel_hi:[1,0,0]
  0524: v_fma_mix_f32 v26, v23, s25, 0 op_sel_hi:[0,1,0]
  052c: v_fmac_f32_e32 v26, s79, v24
  0530: v_fmac_f32_e32 v26, v25, v47
  0534: v_cmp_gt_f32_e64 s0, 0, v26
  053c: s_and_saveexec_b32 s1, s0
  0540: s_cbranch_execz 5                                    ; -> L_0558
  0544: s_nop 0
  0548: s_buffer_load_dword s2, s[12:15], s52
  0550: s_waitcnt lgkmcnt(0)
  0554: v_mov_b32_e32 v23, s2
L_0558:
  0558: s_andn2_b32 exec_lo, s1, exec_lo
  055c: s_cbranch_execz 4                                    ; -> L_0570
  0560: s_buffer_load_dword s2, s[12:15], s59
  0568: s_waitcnt lgkmcnt(0)
  056c: v_mov_b32_e32 v23, s2
L_0570:
  0570: s_mov_b32 exec_lo, s1
  0574: v_lshlrev_b32_e32 v24, 1, v4
  0578: v_and_b32_e32 v21, 16, v21
  057c: v_fma_mix_f32 v26, v23, v22, v23 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  0584: v_and_b32_e32 v24, -4, v24
  0588: v_fma_mix_f32 v22, v26, s24, 0 op_sel_hi:[0,1,0]
  0590: v_fma_mix_f32 v23, v26, s25, 0 op_sel_hi:[0,1,0]
  0598: v_add_nc_u32_e32 v24, s37, v24
  059c: buffer_load_dword v24, v24, s[16:19], 0 offen
  05a4: s_waitcnt vmcnt(0)
  05a8: v_lshrrev_b32_e32 v21, v21, v24
  05ac: v_fma_mix_f32 v24, v26, s26, 0 op_sel_hi:[0,1,0]
  05b4: v_fma_mix_f32 v34, v21, v15, 0 op_sel_hi:[1,0,0]
  05bc: s_and_saveexec_b32 s1, s0
  05c0: s_cbranch_execz 35                                   ; -> L_0650
  05c4: s_nop 0
  05c8: v_med3_f32 v25, v25, 0, 0x3d4ccccd                   ; 0x3d4ccccd=0.05f
  05d4: v_mul_legacy_f32_e32 v25, 0x41a00000, v25            ; 0x41a00000=20f
  05dc: v_fma_f32 v26, v25, s76, -v6
  05e4: v_fma_f32 v27, v25, s77, -v7
  05ec: v_mul_legacy_f32_e32 v21, v44, v25
  05f0: v_med3_f32 v35, v26, 0xc1c80000, s60                 ; 0xc1c80000=-25f
  05fc: v_fma_f32 v26, v25, s78, -v10
  0604: v_med3_f32 v29, v27, 0xc1c80000, s60                 ; 0xc1c80000=-25f
  0610: v_mul_legacy_f32_e32 v27, v35, v35
  0614: v_med3_f32 v30, v26, 0xc1c80000, s60                 ; 0xc1c80000=-25f
  0620: v_mul_legacy_f32_e32 v26, v45, v34
  0624: v_fmac_f32_e32 v27, v29, v29
  0628: v_mul_legacy_f32_e32 v26, v26, v25
  062c: v_mul_legacy_f32_e32 v25, v22, v21
  0630: v_fmac_f32_e32 v27, v30, v30
  0634: v_sqrt_f32_e32 v27, v27
  0638: v_mul_legacy_f32_e32 v32, v26, v27
  063c: v_mul_legacy_f32_e32 v26, v23, v21
  0640: v_mul_legacy_f32_e32 v27, v24, v21
  0644: v_fmac_f32_e32 v25, v32, v35
  0648: v_fmac_f32_e32 v26, v32, v29
  064c: v_fmac_f32_e32 v27, v32, v30
L_0650:
  0650: s_andn2_b32 exec_lo, s1, exec_lo
  0654: s_cbranch_execz 12                                   ; -> L_0688
  0658: buffer_load_dword v25, v16, s[16:19], 0 offen
  0660: v_sqrt_f32_e32 v26, v12
  0664: v_mul_legacy_f32_e32 v27, s75, v34
  0668: v_mul_legacy_f32_e32 v26, v27, v26
  066c: s_waitcnt vmcnt(0)
  0670: v_cvt_f32_ubyte2_e32 v25, v25
  0674: v_mul_legacy_f32_e32 v27, v26, v25
  0678: v_mul_legacy_f32_e32 v25, v27, v5
  067c: v_mul_legacy_f32_e32 v26, v27, v13
  0680: v_mul_legacy_f32_e32 v27, v27, v14
  0684: s_nop 0
L_0688:
  0688: s_mov_b32 exec_lo, s1
  068c: v_lshl_add_u32 v28, v4, 2, s36
  0694: v_add_f32_e64 v25, v25, v22 div:2
  069c: v_add_f32_e64 v22, v26, v23 div:2
  06a4: v_add_f32_e64 v23, v27, v24 div:2
  06ac: buffer_load_dword v28, v28, s[16:19], 0 offen
  06b4: s_waitcnt vmcnt(0)
  06b8: v_cvt_f32_f16_e32 v28, v28
  06bc: v_max_f32_e32 v24, 0, v28
  06c0: s_and_saveexec_b32 s1, s0
  06c4: s_cbranch_execz 4                                    ; -> L_06d8
  06c8: s_buffer_load_dword s2, s[12:15], s53
  06d0: s_waitcnt lgkmcnt(0)
  06d4: v_mov_b32_e32 v26, s2
L_06d8:
  06d8: s_andn2_b32 exec_lo, s1, exec_lo
  06dc: s_cbranch_execz 4                                    ; -> L_06f0
  06e0: s_buffer_load_dword s2, s[12:15], s58
  06e8: s_waitcnt lgkmcnt(0)
  06ec: v_mov_b32_e32 v26, s2
L_06f0:
  06f0: s_mov_b32 exec_lo, s1
  06f4: v_fma_mix_f32 v24, v26, v24, v26 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  06fc: v_sub_f32_e32 v9, v9, v3
  0700: s_andn2_b32 vcc_lo, exec_lo, s48
  0704: v_fmac_f32_e32 v33, v23, v24
  0708: v_fmac_f32_e32 v9, v22, v24
  070c: v_min_f32_e32 v23, v46, v33
  0710: v_mul_legacy_f32_e32 v22, v9, v9
  0714: v_mul_legacy_f32_e32 v9, v9, v34
  0718: v_cndmask_b32_e64 v20, v33, v23, s0
  0720: v_sub_f32_e32 v23, v17, v2
  0724: v_sub_f32_e32 v20, v20, v1
  0728: v_fmac_f32_e32 v23, v25, v24
  072c: v_fmac_f32_e32 v22, v23, v23
  0730: v_mul_legacy_f32_e32 v17, v23, v34
  0734: v_fmac_f32_e32 v22, v20, v20
  0738: v_mul_legacy_f32_e32 v20, v20, v34
  073c: v_max_f32_e32 v22, 0x34000000, v22                   ; 0x34000000=1.192093e-07f
  0744: v_rsq_f32_e32 v22, v22
  0748: v_fmac_f32_e32 v2, v17, v22
  074c: v_fmac_f32_e32 v3, v9, v22
  0750: v_fmac_f32_e32 v1, v20, v22
  0754: v_mov_b32_e32 v9, 0
  0758: v_mov_b32_e32 v17, 0
  075c: s_cbranch_vccnz 0x29e                                ; -> L_11d8
  0760: v_mov_b32_e32 v9, 0
  0764: v_mov_b32_e32 v17, 0
  0768: s_andn2_b32 vcc_lo, exec_lo, s51
  076c: s_cbranch_vccnz 0x29a                                ; -> L_11d8
  0770: v_mul_hi_u32 v9, v4, s38
  0778: s_buffer_load_dword s2, s[12:15], s55
  0780: s_buffer_load_dword s1, s[12:15], s54
  0788: v_cvt_f32_u32_sdwa v21, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0790: v_cvt_f32_u32_sdwa v18, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0798: s_buffer_load_dword s62, s[12:15], s56
  07a0: v_cvt_f32_u32_sdwa v19, v19 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  07a8: v_mov_b32_e32 v17, 0
  07ac: v_mul_lo_u32 v9, v9, s49
  07b4: v_mul_legacy_f32_e32 v21, 0x37800080, v21            ; 0x37800080=1.525902e-05f
  07bc: s_mov_b32 s86, s43
  07c0: v_mul_legacy_f32_e32 v19, 0x37800080, v19            ; 0x37800080=1.525902e-05f
  07c8: v_sub_nc_u32_e32 v20, v4, v9
  07cc: v_mov_b32_e32 v9, 0
  07d0: v_subrev_nc_u32_e32 v22, s49, v20
  07d4: v_cmp_le_u32_e32 vcc_lo, s49, v20
  07d8: s_waitcnt lgkmcnt(0)
  07dc: v_cvt_f32_ubyte2_e32 v24, s1
  07e0: s_lshr_b32 s1, s1, 24
  07e4: v_cvt_f32_ubyte2_e32 v23, s2
  07e8: v_cndmask_b32_e32 v22, v20, v22, vcc_lo
  07ec: v_mul_legacy_f32_e32 v20, 0x37800080, v18            ; 0x37800080=1.525902e-05f
  07f4: v_fma_f32 v18, v21, s72, s69
  07fc: v_fma_f32 v43, v23, s61, 0x3efae148 clamp            ; 0x3efae148=0.49f
  0808: v_subrev_nc_u32_e32 v21, s49, v22
  080c: v_cmp_le_u32_e32 vcc_lo, s49, v22
  0810: v_fma_f32 v20, v20, s73, s70
  0818: v_cndmask_b32_e32 v25, v22, v21, vcc_lo
  081c: v_mul_legacy_f32_e32 v22, 0x39cd9a68, v24            ; 0x39cd9a68=0.0003921569f
  0824: v_fma_f32 v21, v19, s74, s71
  082c: v_mov_b32_e32 v19, v9
  0830: v_cmp_le_u32_e32 vcc_lo, s1, v25
  0834: v_cmp_ne_u32_e64 s1, 0, v25
  083c: v_cndmask_b32_e32 v22, 0, v22, vcc_lo
  0840: s_branch 3                                           ; -> L_0850
  0844: s_nop 0
L_0848:
  0848: s_mov_b32 s86, s63
  084c: s_nop 0
L_0850:
  0850: s_add_i32 s63, s86, -1
  0854: s_mul_i32 s2, s63, 80
  085c: s_add_i32 s2, s62, s2
  0860: s_buffer_load_dwordx4 s[28:31], s[4:7], s2
  0868: s_add_i32 s3, s2, 28
  086c: s_add_i32 s32, s2, s42
  0870: s_buffer_load_dword s64, s[4:7], s3
  0878: s_buffer_load_dword s3, s[4:7], s32
  0880: s_waitcnt lgkmcnt(0)
  0884: v_cvt_f32_ubyte1_e32 v23, s31
  0888: v_cvt_f32_ubyte2_e32 v24, s31
  088c: v_cvt_f32_ubyte3_e32 v25, s31
  0890: s_lshr_b32 s32, s31, 7
  0894: s_and_b32 s66, s31, 63
  0898: v_mul_legacy_f32_e32 v23, 0x3b808081, v23            ; 0x3b808081=0.003921569f
  08a0: v_mul_legacy_f32_e32 v42, 0x3b808081, v24            ; 0x3b808081=0.003921569f
  08a8: s_and_b32 s32, 1, s32
  08ac: v_mul_legacy_f32_e32 v27, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  08b4: s_cmp_eq_u32 s32, 1
  08b8: v_max_f32_e32 v23, 0x34000000, v23                   ; 0x34000000=1.192093e-07f
  08c0: s_cselect_b32 s65, exec_lo, 0
  08c4: s_cmp_gt_u32 s66, 19
  08c8: v_rcp_f32_e32 v24, v23
  08cc: s_cbranch_scc1 10                                    ; -> L_08f8
  08d0: v_mov_b32_e32 v38, 0
  08d4: v_mov_b32_e32 v29, 1.0
  08d8: v_mov_b32_e32 v33, s28
  08dc: v_mov_b32_e32 v30, s29
  08e0: v_mov_b32_e32 v28, s30
  08e4: v_mov_b32_e32 v34, v38
  08e8: v_mov_b32_e32 v39, v38
  08ec: v_mov_b32_e32 v37, v38
  08f0: s_branch 35                                          ; -> L_0980
  08f4: s_nop 0
L_08f8:
  08f8: s_cmp_lg_u32 s66, 20
  08fc: s_cbranch_scc1 12                                    ; -> L_0930
  0900: v_cvt_f32_f16_e32 v33, s28
  0904: s_lshr_b32 s28, s28, 16
  0908: v_cvt_f32_f16_e32 v29, s29
  090c: v_cvt_f32_f16_e32 v30, s28
  0910: s_lshr_b32 s28, s29, 16
  0914: v_cvt_f32_f16_e32 v28, s30
  0918: v_cvt_f32_f16_e32 v37, s28
  091c: s_lshr_b32 s28, s30, 16
  0920: v_mov_b32_e32 v38, v33
  0924: v_cvt_f32_f16_e32 v39, s28
  0928: v_mov_b32_e32 v34, v30
  092c: s_branch 20                                          ; -> L_0980
L_0930:
  0930: v_mov_b32_e32 v39, 0
  0934: s_cmp_lg_u32 s66, 21
  0938: v_mov_b32_e32 v34, v39
  093c: v_mov_b32_e32 v38, v39
  0940: v_mov_b32_e32 v28, v39
  0944: v_mov_b32_e32 v30, v39
  0948: v_mov_b32_e32 v33, v39
  094c: s_cbranch_scc1 10                                    ; -> L_0978
  0950: s_lshr_b32 s31, s28, 16
  0954: s_lshr_b32 s32, s29, 16
  0958: s_lshr_b32 s33, s30, 16
  095c: v_cvt_f32_f16_e32 v34, s32
  0960: v_cvt_f32_f16_e32 v39, s33
  0964: v_cvt_f32_f16_e32 v38, s31
  0968: v_cvt_f32_f16_e32 v28, s30
  096c: v_cvt_f32_f16_e32 v30, s29
  0970: v_cvt_f32_f16_e32 v33, s28
  0974: s_nop 0
L_0978:
  0978: v_mov_b32_e32 v29, 1.0
  097c: v_mov_b32_e32 v37, 0
L_0980:
  0980: s_and_b32 s28, s64, s46
  0984: s_cmp_eq_u32 s28, 0
  0988: s_cselect_b32 s28, exec_lo, 0
  098c: s_and_b32 s29, 1, s3
  0990: s_cmp_eq_u32 s29, 1
  0994: s_cselect_b32 s29, exec_lo, 0
  0998: s_and_b32 s29, s57, s29
  099c: s_or_b32 s28, s28, s29
  09a0: s_and_b32 vcc_lo, exec_lo, s28
  09a4: s_cbranch_vccnz 0x208                                ; -> L_11c8
  09a8: s_and_b32 s3, s3, 2
  09ac: v_mov_b32_e32 v32, 0
  09b0: s_cmp_eq_u32 s3, 0
  09b4: v_mov_b32_e32 v40, 0xff7fffff
  09bc: s_cselect_b32 s67, exec_lo, 0
  09c0: s_cmp_gt_u32 s66, 6
  09c4: v_mov_b32_e32 v31, v32
  09c8: s_cselect_b32 s30, exec_lo, 0
  09cc: v_mov_b32_e32 v41, v32
  09d0: v_mov_b32_e32 v36, v32
  09d4: s_and_b32 s3, s50, s30
  09d8: s_or_b32 s3, s1, s3
  09dc: s_and_saveexec_b32 s68, s3
  09e0: s_cbranch_execz 0x1c9                                ; -> L_1108
  09e4: s_nop 0
  09e8: s_add_i32 s3, s2, 16
  09ec: s_add_i32 s2, s2, 32
  09f0: s_buffer_load_dwordx4 s[32:35], s[4:7], s3
  09f8: s_buffer_load_dwordx4 s[28:31], s[4:7], s2
  0a00: s_cmp_lg_u32 s66, 2
  0a04: s_waitcnt lgkmcnt(0)
  0a08: v_subrev_f32_e32 v26, s33, v3
  0a0c: v_subrev_f32_e32 v23, s34, v1
  0a10: v_subrev_f32_e32 v25, s32, v2
  0a14: v_mul_legacy_f32_e32 v31, s28, v26
  0a18: v_mul_legacy_f32_e32 v32, s29, v23
  0a1c: v_mul_legacy_f32_e32 v41, s30, v25
  0a20: v_fma_f32 v31, v25, s29, -v31
  0a28: v_fma_f32 v32, v26, s30, -v32
  0a30: v_fma_f32 v35, v23, s28, -v41
  0a38: v_fmac_f32_e32 v31, s31, v23
  0a3c: v_fmac_f32_e32 v32, s31, v25
  0a40: v_fmac_f32_e32 v35, s31, v26
  0a44: v_mul_legacy_f32_e32 v36, s29, v31
  0a48: v_mul_legacy_f32_e32 v40, s30, v32
  0a4c: v_mul_legacy_f32_e32 v41, s28, v35
  0a50: v_fma_f32 v35, v35, s30, -v36
  0a58: v_fma_f32 v31, v31, s28, -v40
  0a60: v_fma_f32 v32, v32, s29, -v41
  0a68: v_fmac_f32_e32 v25, 2.0, v35
  0a6c: v_fmac_f32_e32 v26, 2.0, v31
  0a70: v_fmac_f32_e32 v23, 2.0, v32
  0a74: s_cbranch_scc1 42                                    ; -> L_0b20
  0a78: v_add_f32_e32 v27, v30, v22
  0a7c: s_mov_b32 s2, exec_lo
  0a80: v_cmpx_gt_f32_e32 v26, v28
  0a84: s_nop 0
  0a88: v_sub_f32_e32 v29, v26, v28
  0a8c: s_nop 0
  0a90: s_andn2_b32 exec_lo, s2, exec_lo
  0a94: s_cbranch_execz 18                                   ; -> L_0ae0
  0a98: v_add_f32_e32 v33, v33, v22
  0a9c: v_add_f32_e32 v29, v28, v26
  0aa0: s_mov_b32 s3, exec_lo
  0aa4: v_cmpx_ge_f32_e64 v26, -v28
  0aac: s_nop 0
  0ab0: v_add_f32_e32 v26, v28, v28
  0ab4: v_rcp_f32_e32 v26, v26
  0ab8: v_mul_legacy_f32_e32 v28, v29, v26
  0abc: v_fma_f32 v26, -v29, v26, 1.0
  0ac4: v_mov_b32_e32 v29, 0
  0ac8: v_mul_legacy_f32_e32 v27, v28, v27
  0acc: v_fmac_f32_e32 v27, v26, v33
  0ad0: v_mov_b32_e32 v33, v27
  0ad4: s_nop 0
  0ad8: s_mov_b32 exec_lo, s3
  0adc: v_mov_b32_e32 v27, v33
L_0ae0:
  0ae0: s_mov_b32 exec_lo, s2
  0ae4: v_mul_legacy_f32_e32 v26, v25, v25
  0ae8: v_fmac_f32_e32 v26, v23, v23
  0aec: v_fmac_f32_e32 v26, v29, v29
  0af0: v_sqrt_f32_e32 v26, v26
  0af4: v_add_f32_e32 v28, 0x34000000, v26                   ; 0x34000000=1.192093e-07f
  0afc: v_sub_f32_e32 v40, v27, v26
  0b00: v_rcp_f32_e32 v28, v28
  0b04: v_fma_f32 v32, v40, v24, 1.0 clamp
  0b0c: v_mul_legacy_f32_e32 v36, v25, v28
  0b10: v_mul_legacy_f32_e32 v41, v29, v28
  0b14: v_mul_legacy_f32_e32 v31, v23, v28
  0b18: s_branch 0x163                                       ; -> L_10a8
  0b1c: s_nop 0
L_0b20:
  0b20: s_cmp_lg_u32 s66, 4
  0b24: s_cbranch_scc1 52                                    ; -> L_0bf8
  0b28: v_add_f32_e32 v28, v30, v22
  0b2c: v_add_f32_e32 v29, v33, v22
  0b30: v_mov_b32_e32 v27, 0
  0b34: v_mov_b32_e32 v31, 1.0
  0b38: v_cmp_gt_f32_e32 vcc_lo, v26, v28
  0b3c: v_cmp_lt_f32_e64 s2, v26, -v28
  0b44: s_or_b32 s2, vcc_lo, s2
  0b48: s_and_saveexec_b32 s2, s2
  0b4c: s_nop 0
  0b50: v_sub_f32_e64 v27, v28, |v26|
  0b58: v_fma_f32 v31, v27, v24, 1.0 clamp
  0b60: v_mov_b32_e32 v27, v26
  0b64: s_nop 0
  0b68: s_mov_b32 exec_lo, s2
  0b6c: v_mul_legacy_f32_e32 v30, v25, v25
  0b70: v_cmp_lt_f32_e64 s2, 0, v26
  0b78: v_fmac_f32_e32 v30, v23, v23
  0b7c: v_cndmask_b32_e64 v35, v26, -v26, s2
  0b84: v_fmac_f32_e32 v30, v27, v27
  0b88: v_add_f32_e32 v28, v28, v35
  0b8c: v_sqrt_f32_e32 v30, v30
  0b90: v_sub_f32_e32 v26, v29, v30
  0b94: v_cmp_gt_f32_e64 s3, v30, v29
  0b9c: v_fma_f32 v24, v26, v24, 1.0 clamp
  0ba4: v_cmp_lt_f32_e32 vcc_lo, v28, v26
  0ba8: v_cndmask_b32_e64 v32, v31, v24, s3
  0bb0: s_and_saveexec_b32 s3, vcc_lo
  0bb4: s_nop 0
  0bb8: v_mov_b32_e32 v31, 0
  0bbc: v_cndmask_b32_e64 v41, -1.0, 1.0, s2
  0bc4: v_mov_b32_e32 v36, v31
  0bc8: s_andn2_b32 exec_lo, s3, exec_lo
  0bcc: s_nop 0
  0bd0: v_add_f32_e32 v24, 0x34000000, v30                   ; 0x34000000=1.192093e-07f
  0bd8: v_rcp_f32_e32 v24, v24
  0bdc: v_mul_legacy_f32_e32 v36, v25, v24
  0be0: v_mul_legacy_f32_e32 v41, v27, v24
  0be4: v_mul_legacy_f32_e32 v31, v23, v24
  0be8: s_mov_b32 exec_lo, s3
  0bec: v_cndmask_b32_e32 v40, v26, v28, vcc_lo
  0bf0: s_branch 0x12d                                       ; -> L_10a8
  0bf4: s_nop 0
L_0bf8:
  0bf8: s_cmp_lg_u32 s66, 6
  0bfc: s_cbranch_scc1 42                                    ; -> L_0ca8
  0c00: v_add_f32_e32 v27, v33, v22
  0c04: v_add_f32_e32 v29, v30, v22
  0c08: v_add_f32_e32 v28, v28, v22
  0c0c: v_sub_f32_e64 v27, v27, |v25|
  0c14: v_sub_f32_e64 v29, v29, |v26|
  0c1c: v_sub_f32_e64 v28, v28, |v23|
  0c24: v_cmp_gt_f32_e32 vcc_lo, 0x7f7fffff, v27
  0c2c: v_cndmask_b32_e32 v30, 0x7f7fffff, v27, vcc_lo
  0c34: v_cmp_le_f32_e32 vcc_lo, 0x7f7fffff, v27
  0c3c: v_min_f32_e32 v31, v29, v30
  0c40: v_cndmask_b32_e64 v27, 0, -1, vcc_lo
  0c48: v_cmp_ge_f32_e32 vcc_lo, v29, v30
  0c4c: v_min_f32_e32 v40, v28, v31
  0c50: v_cndmask_b32_e32 v27, 1, v27, vcc_lo
  0c54: v_cmp_lt_f32_e32 vcc_lo, v28, v31
  0c58: v_fma_f32 v32, v40, v24, 1.0 clamp
  0c60: v_cndmask_b32_e64 v27, v27, 2, vcc_lo
  0c68: v_cmp_eq_u32_e64 s2, 1, v27
  0c70: v_cmp_eq_u32_e64 s3, 0, v27
  0c78: v_cndmask_b32_e64 v25, v25, v26, s2
  0c80: v_cndmask_b32_e32 v23, v25, v23, vcc_lo
  0c84: v_rcp_f32_e64 v25, |v23|
  0c8c: v_mul_legacy_f32_e32 v23, v23, v25
  0c90: v_cndmask_b32_e64 v36, 0, v23, s3
  0c98: v_cndmask_b32_e64 v41, 0, v23, s2
  0ca0: v_cndmask_b32_e32 v31, 0, v23, vcc_lo
  0ca4: s_branch 0x100                                       ; -> L_10a8
L_0ca8:
  0ca8: s_cmp_lg_u32 s66, 16
  0cac: s_cbranch_scc1 68                                    ; -> L_0dc0
  0cb0: v_cmp_ge_f32_e32 vcc_lo, 0, v42
  0cb4: v_sub_f32_e32 v31, v33, v22
  0cb8: v_sub_f32_e32 v29, v28, v22
  0cbc: v_sub_f32_e32 v33, v30, v22
  0cc0: v_fma_f32 v28, v25, v24, 1.0 clamp
  0cc8: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0ccc: s_cbranch_vccnz 6                                    ; -> L_0ce8
  0cd0: v_sub_f32_e32 v32, 1.0, v42
  0cd4: v_fma_f32 v35, v33, v32, -v26
  0cdc: v_fma_f32 v35, v35, v24, 1.0 clamp
  0ce4: v_min_f32_e32 v28, v28, v35
L_0ce8:
  0ce8: v_cmp_ge_f32_e32 vcc_lo, 0, v27
  0cec: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0cf0: s_cbranch_vccnz 7                                    ; -> L_0d10
  0cf4: s_nop 0
  0cf8: v_sub_f32_e32 v27, 1.0, v27
  0cfc: v_fma_f32 v27, v33, v27, v26
  0d04: v_fma_f32 v27, v27, v24, 1.0 clamp
  0d0c: v_min_f32_e32 v28, v28, v27
L_0d10:
  0d10: v_rcp_f32_e32 v27, v31
  0d14: v_max_f32_e32 v24, 0, v25
  0d18: v_mov_b32_e32 v32, 0
  0d1c: v_cmp_lt_f32_e32 vcc_lo, 0, v28
  0d20: v_mov_b32_e32 v40, 0xff7fffff
  0d28: v_rcp_f32_e32 v31, v33
  0d2c: v_mov_b32_e32 v41, v32
  0d30: v_mov_b32_e32 v36, v32
  0d34: v_rcp_f32_e32 v25, v29
  0d38: v_mul_legacy_f32_e32 v27, v24, v27
  0d3c: v_mul_legacy_f32_e32 v29, v26, v31
  0d40: v_mul_legacy_f32_e32 v27, v27, v27
  0d44: v_mov_b32_e32 v31, v32
  0d48: v_mul_legacy_f32_e32 v25, v23, v25
  0d4c: v_fmac_f32_e32 v27, v29, v29
  0d50: v_fmac_f32_e32 v27, v25, v25
  0d54: v_sqrt_f32_e32 v25, v27
  0d58: v_cmp_lt_f32_e64 s2, 1.0, v25
  0d60: s_and_b32 s2, vcc_lo, s2
  0d64: s_and_saveexec_b32 s2, s2
  0d68: s_cbranch_execz 0xcd                                 ; -> L_10a0
  0d6c: s_nop 0
  0d70: v_mul_legacy_f32_e32 v30, v26, v26
  0d74: v_rcp_f32_e32 v25, v25
  0d78: v_mov_b32_e32 v32, v28
  0d7c: v_fmac_f32_e32 v30, v23, v23
  0d80: v_fmac_f32_e32 v30, v24, v24
  0d84: v_sub_f32_e32 v25, 1.0, v25
  0d88: v_sqrt_f32_e32 v27, v30
  0d8c: v_mul_legacy_f32_e32 v30, v28, v28
  0d90: v_add_f32_e32 v29, 0x34000000, v27                   ; 0x34000000=1.192093e-07f
  0d98: v_mul_legacy_f32_e32 v27, v30, v27
  0d9c: v_rcp_f32_e32 v29, v29
  0da0: v_mul_legacy_f32_e32 v40, v27, v25
  0da4: v_mul_legacy_f32_e64 v36, -v24, v29
  0dac: v_mul_legacy_f32_e64 v41, -v26, v29
  0db4: v_mul_legacy_f32_e64 v31, -v23, v29
  0dbc: s_branch 0xb8                                        ; -> L_10a0
L_0dc0:
  0dc0: s_cmp_lg_u32 s66, 17
  0dc4: s_cbranch_scc1 78                                    ; -> L_0f00
  0dc8: v_sub_f32_e32 v35, v33, v22
  0dcc: v_fma_f32 v29, v25, v24, 1.0 clamp
  0dd4: s_mov_b32 s2, exec_lo
  0dd8: v_cmpx_gt_f32_e32 v26, v28
  0ddc: s_cbranch_execz 10                                   ; -> L_0e08
  0de0: v_cmp_ge_f32_e32 vcc_lo, 0, v42
  0de4: v_sub_f32_e32 v37, v26, v28
  0de8: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0dec: s_cbranch_vccnz 6                                    ; -> L_0e08
  0df0: v_sub_f32_e32 v26, 1.0, v42
  0df4: v_fma_f32 v26, v35, v26, -v37
  0dfc: v_fma_f32 v24, v26, v24, 1.0 clamp
  0e04: v_min_f32_e32 v29, v29, v24
L_0e08:
  0e08: s_andn2_b32 exec_lo, s2, exec_lo
  0e0c: s_cbranch_execz 30                                   ; -> L_0e88
  0e10: v_sub_f32_e32 v31, v30, v22
  0e14: v_add_f32_e32 v37, v28, v26
  0e18: s_mov_b32 s3, exec_lo
  0e1c: v_cmpx_lt_f32_e64 v26, -v28
  0e24: s_cbranch_execz 10                                   ; -> L_0e50
  0e28: v_cmp_ge_f32_e32 vcc_lo, 0, v27
  0e2c: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0e30: s_cbranch_vccnz 7                                    ; -> L_0e50
  0e34: s_nop 0
  0e38: v_sub_f32_e32 v26, 1.0, v27
  0e3c: v_fma_f32 v26, v31, v26, v37
  0e44: v_fma_f32 v24, v26, v24, 1.0 clamp
  0e4c: v_min_f32_e32 v29, v29, v24
L_0e50:
  0e50: s_andn2_b32 exec_lo, s3, exec_lo
  0e54: s_nop 0
  0e58: v_add_f32_e32 v24, v28, v28
  0e5c: v_rcp_f32_e32 v24, v24
  0e60: v_mul_legacy_f32_e32 v26, v37, v24
  0e64: v_fma_f32 v24, -v37, v24, 1.0
  0e6c: v_mov_b32_e32 v37, 0
  0e70: v_mul_legacy_f32_e32 v26, v26, v35
  0e74: v_fmac_f32_e32 v26, v24, v31
  0e78: v_mov_b32_e32 v31, v26
  0e7c: s_nop 0
  0e80: s_mov_b32 exec_lo, s3
  0e84: v_mov_b32_e32 v35, v31
L_0e88:
  0e88: s_mov_b32 exec_lo, s2
  0e8c: v_max_f32_e32 v24, 0, v25
  0e90: v_mul_legacy_f32_e32 v27, v23, v23
  0e94: v_mov_b32_e32 v32, 0
  0e98: v_cmp_lt_f32_e32 vcc_lo, 0, v29
  0e9c: v_mov_b32_e32 v40, 0xff7fffff
  0ea4: v_fmac_f32_e32 v27, v24, v24
  0ea8: v_mov_b32_e32 v31, v32
  0eac: v_mov_b32_e32 v41, v32
  0eb0: v_mov_b32_e32 v36, v32
  0eb4: v_fmac_f32_e32 v27, v37, v37
  0eb8: v_sqrt_f32_e32 v25, v27
  0ebc: v_cmp_gt_f32_e64 s2, v25, v35
  0ec4: s_and_b32 s2, vcc_lo, s2
  0ec8: s_and_saveexec_b32 s2, s2
  0ecc: s_cbranch_execz 0x74                                 ; -> L_10a0
  0ed0: v_sub_f32_e32 v26, 0xb4000000, v25                   ; 0xb4000000=-1.192093e-07f
  0ed8: v_sub_f32_e32 v25, v25, v35
  0edc: v_mul_legacy_f32_e32 v27, v29, v29
  0ee0: v_mov_b32_e32 v32, v29
  0ee4: v_rcp_f32_e32 v26, v26
  0ee8: v_mul_legacy_f32_e32 v40, v27, v25
  0eec: v_mul_legacy_f32_e32 v36, v24, v26
  0ef0: v_mul_legacy_f32_e32 v41, v37, v26
  0ef4: v_mul_legacy_f32_e32 v31, v23, v26
  0ef8: s_branch 0x69                                        ; -> L_10a0
  0efc: s_nop 0
L_0f00:
  0f00: v_mov_b32_e32 v31, 0
  0f04: v_mov_b32_e32 v40, 0xff7fffff
  0f0c: v_mov_b32_e32 v32, 1.0
  0f10: s_cmp_lg_u32 s66, 20
  0f14: v_mov_b32_e32 v41, v31
  0f18: v_mov_b32_e32 v36, v31
  0f1c: s_cbranch_scc1 98                                    ; -> L_10a8
  0f20: v_sub_f32_e32 v31, v33, v22
  0f24: v_sub_f32_e32 v30, v30, v22
  0f28: v_sub_f32_e32 v28, v28, v22
  0f2c: v_sub_f32_e32 v32, v39, v22
  0f30: v_sub_f32_e32 v38, v38, v22
  0f34: s_mov_b32 s3, exec_lo
  0f38: v_cmp_gt_f32_e64 s2, v30, v31
  0f40: v_mul_legacy_f32_e32 v31, v37, v31
  0f44: v_sub_f32_e64 v25, v28, |v25|
  0f4c: v_cndmask_b32_e64 v31, 0, v31, s2
  0f54: v_fma_f32 v25, v25, v24, 1.0 clamp
  0f5c: v_add_f32_e32 v31, v31, v32
  0f60: v_cmpx_gt_f32_e32 v26, v31
  0f64: s_cbranch_execz 10                                   ; -> L_0f90
  0f68: v_cmp_ge_f32_e32 vcc_lo, 0, v42
  0f6c: v_sub_f32_e32 v33, v26, v32
  0f70: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0f74: s_cbranch_vccnz 6                                    ; -> L_0f90
  0f78: v_sub_f32_e32 v27, 1.0, v42
  0f7c: v_fma_f32 v27, v38, v27, -v33
  0f84: v_fma_f32 v24, v27, v24, 1.0 clamp
  0f8c: v_min_f32_e32 v25, v25, v24
L_0f90:
  0f90: s_andn2_b32 exec_lo, s3, exec_lo
  0f94: s_cbranch_execz 38                                   ; -> L_1030
  0f98: v_mul_legacy_f32_e64 v30, v37, -v30
  0fa0: s_mov_b32 s32, exec_lo
  0fa4: v_cndmask_b32_e64 v30, v30, 0x80000000, s2           ; 0x80000000=-0f
  0fb0: v_sub_f32_e32 v33, v30, v32
  0fb4: v_sub_f32_e32 v30, v34, v22
  0fb8: v_cmpx_lt_f32_e32 v26, v33
  0fbc: s_cbranch_execz 10                                   ; -> L_0fe8
  0fc0: v_cmp_ge_f32_e32 vcc_lo, 0, v27
  0fc4: v_add_f32_e32 v33, v32, v26
  0fc8: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0fcc: s_cbranch_vccnz 6                                    ; -> L_0fe8
  0fd0: v_sub_f32_e32 v27, 1.0, v27
  0fd4: v_fma_f32 v27, v30, v27, v33
  0fdc: v_fma_f32 v24, v27, v24, 1.0 clamp
  0fe4: v_min_f32_e32 v25, v25, v24
L_0fe8:
  0fe8: s_andn2_b32 exec_lo, s32, exec_lo
  0fec: s_nop 0
  0ff0: v_sub_f32_e32 v24, v31, v33
  0ff4: v_mul_legacy_f32_e32 v27, v29, v38
  0ff8: v_mul_legacy_f32_e32 v29, v29, v30
  0ffc: v_sub_f32_e32 v26, v26, v33
  1000: v_mov_b32_e32 v33, 0
  1004: v_rcp_f32_e32 v24, v24
  1008: v_cndmask_b32_e64 v27, v38, v27, s2
  1010: v_cndmask_b32_e64 v30, v29, v30, s2
  1018: v_sub_f32_e32 v27, v27, v30
  101c: v_mul_legacy_f32_e32 v24, v26, v24
  1020: v_fmac_f32_e32 v30, v24, v27
  1024: s_nop 0
  1028: s_mov_b32 exec_lo, s32
  102c: v_mov_b32_e32 v38, v30
L_1030:
  1030: s_mov_b32 exec_lo, s3
  1034: v_mul_legacy_f32_e32 v24, v23, v23
  1038: v_mov_b32_e32 v32, 0
  103c: v_cmp_lt_f32_e32 vcc_lo, 0, v25
  1040: v_mov_b32_e32 v40, 0xff7fffff
  1048: v_fmac_f32_e32 v24, v33, v33
  104c: v_mov_b32_e32 v31, v32
  1050: v_mov_b32_e32 v41, v32
  1054: v_mov_b32_e32 v36, v32
  1058: v_sqrt_f32_e32 v24, v24
  105c: v_cmp_gt_f32_e64 s2, v24, v38
  1064: s_and_b32 s2, vcc_lo, s2
  1068: s_and_saveexec_b32 s2, s2
  106c: s_nop 0
  1070: v_add_f32_e32 v27, 0x34000000, v24                   ; 0x34000000=1.192093e-07f
  1078: v_mul_legacy_f32_e32 v28, v25, v25
  107c: v_bfrev_b32_e32 v36, 1
  1080: v_mov_b32_e32 v32, v25
  1084: v_rcp_f32_e32 v26, v27
  1088: v_sub_f32_e32 v27, v24, v38
  108c: v_mul_legacy_f32_e32 v40, v28, v27
  1090: v_mul_legacy_f32_e64 v41, -v33, v26
  1098: v_mul_legacy_f32_e64 v31, -v23, v26
L_10a0:
  10a0: s_mov_b32 exec_lo, s2
  10a4: s_nop 0
L_10a8:
  10a8: v_mul_legacy_f32_e32 v23, s28, v31
  10ac: v_mul_legacy_f32_e32 v24, s29, v36
  10b0: v_mul_legacy_f32_e32 v25, s30, v41
  10b4: v_fma_f32 v23, v36, s30, -v23
  10bc: v_fma_f32 v24, v41, s28, -v24
  10c4: v_fma_f32 v25, v31, s29, -v25
  10cc: v_fmac_f32_e32 v23, s31, v41
  10d0: v_fmac_f32_e32 v24, s31, v31
  10d4: v_fmac_f32_e32 v25, s31, v36
  10d8: v_mul_legacy_f32_e32 v26, s30, v23
  10dc: v_mul_legacy_f32_e32 v27, s28, v24
  10e0: v_mul_legacy_f32_e32 v28, s29, v25
  10e4: v_fma_f32 v35, v24, s29, -v26
  10ec: v_fma_f32 v27, v25, s30, -v27
  10f4: v_fma_f32 v26, v23, s28, -v28
  10fc: v_fmac_f32_e32 v36, 2.0, v35
  1100: v_fmac_f32_e32 v41, 2.0, v27
  1104: v_fmac_f32_e32 v31, 2.0, v26
L_1108:
  1108: s_mov_b32 exec_lo, s68
  110c: v_add_f32_e32 v23, -1.0, v32
  1110: s_cmp_gt_u32 s66, 14
  1114: v_max_f32_e32 v30, 0, v40
  1118: s_cselect_b32 s2, exec_lo, 0
  111c: v_cmp_gt_f32_e64 s3, 0x3e4ccccd, |v23|               ; 0x3e4ccccd=0.2f
  1128: v_cmp_eq_f32_e32 vcc_lo, 0, v30
  112c: s_and_b32 s2, s2, s3
  1130: v_cndmask_b32_e64 v17, v17, 1, s2
  1138: v_cmp_eq_f32_e64 s2, 1.0, v32
  1140: s_and_b32 s2, s2, vcc_lo
  1144: v_cndmask_b32_e64 v24, v32, 0, s2
  114c: s_and_b32 s2, s64, 0x80100
  1154: s_cmp_eq_u32 s2, 0
  1158: v_max_f32_e32 v25, v19, v24
  115c: v_cndmask_b32_e64 v19, v25, v19, s67
  1164: s_cbranch_scc1 6                                     ; -> L_1180
  1168: v_mul_legacy_f32_e32 v25, v24, v24
  116c: v_mul_legacy_f32_e32 v25, v25, v25
  1170: v_mul_legacy_f32_e32 v34, v25, v25
  1174: v_mul_legacy_f32_e32 v26, v43, v34
  1178: v_max_f32_e32 v9, v9, v34
  117c: v_max_f32_e32 v19, v19, v26
L_1180:
  1180: v_cmp_lt_f32_e32 vcc_lo, 0, v24
  1184: s_and_b32 s2, s65, vcc_lo
  1188: s_and_saveexec_b32 s2, s2
  118c: s_nop 0
  1190: v_sub_f32_e32 v23, v18, v2
  1194: v_sub_f32_e32 v25, v20, v3
  1198: v_sub_f32_e32 v26, v21, v1
  119c: v_fmac_f32_e32 v2, v24, v23
  11a0: v_fmac_f32_e32 v3, v24, v25
  11a4: v_fmac_f32_e32 v1, v24, v26
  11a8: s_andn2_b32 exec_lo, s2, exec_lo
  11ac: s_nop 0
  11b0: v_fmac_f32_e32 v2, v30, v36
  11b4: v_fmac_f32_e32 v3, v30, v41
  11b8: v_fmac_f32_e32 v1, v30, v31
  11bc: s_nop 0
  11c0: s_mov_b32 exec_lo, s2
  11c4: s_nop 0
L_11c8:
  11c8: s_cmp_lt_i32 s86, 2
  11cc: s_cbranch_scc0 -610                                  ; -> L_0848
  11d0: s_branch 3                                           ; -> L_11e0
  11d4: s_nop 0
L_11d8:
  11d8: v_mov_b32_e32 v19, v9
  11dc: s_nop 0
L_11e0:
  11e0: v_max_f32_e32 v9, 0, v9
  11e4: v_cmp_ne_u32_e32 vcc_lo, 0, v17
  11e8: v_fma_f32 v17, 0x437f0000, v19, 0.5                  ; 0x437f0000=255f
  11f4: s_add_i32 s84, s84, 1
  11f8: v_fma_f32 v9, 0x42fe0000, v9, 0.5                    ; 0x42fe0000=127f
  1204: v_cndmask_b32_e64 v18, 0, 1, vcc_lo
  120c: v_cvt_u32_f32_sdwa v17, v17 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  1214: s_cmp_eq_u32 s84, s40
  1218: v_cvt_u32_f32_sdwa v9, v9 dst_sel:BYTE_3 dst_unused:UNUSED_PAD src0_sel:DWORD
  1220: v_lshl_or_b32 v18, v18, 31, v11
  1228: v_and_b32_e32 v17, 0xff0000, v17
  1230: v_and_b32_e32 v19, 0x7f000000, v9
  1238: v_or3_b32 v9, v18, v17, v19
  1240: v_mov_b32_e32 v17, 0x40080200                        ; 0x40080200=2.125122f
  1248: v_add_nc_u32_e32 v18, s41, v4
  124c: v_mov_b32_e32 v4, v1
  1250: v_cndmask_b32_e64 v17, 0x80200, v17, s0
  125c: buffer_store_dwordx3 v[2:4], v18, s[20:23], 0 idxen
  1264: buffer_store_dwordx3 v[2:4], v18, s[20:23], 0 idxen offset:12
  126c: buffer_store_dwordx2 v[8:9], v18, s[20:23], 0 idxen offset:24
  1274: buffer_store_dword v17, v18, s[20:23], 0 idxen offset:32
  127c: s_cbranch_scc0 -892                                  ; -> L_0490
L_1280:
  1280: s_endpgm
