; ============================================================================
; SHADER: tiled_lighting:CS_ClusterLightsWorldSpaceIntensityBased_07a2af12_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x3038 (11984B, header) | INSNS: 2305 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (6 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=158 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=414 stride=512 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=415 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 48 stride=4 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 42 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=112 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=113 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=158 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=380 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=343 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=415 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=414 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=42 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=48 tbl_off=0x010
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: v_lshl_add_u32 v4, s8, 2, v1
  001c: v_lshl_add_u32 v5, s9, 2, v2
  0024: v_lshlrev_b32_e32 v2, 4, v2
  0028: v_lshlrev_b32_e32 v1, 2, v1
  002c: v_lshl_add_u32 v3, s7, 2, v0
  0034: s_mov_b32 s20, s5
  0038: s_mov_b32 s5, 0
  003c: s_mov_b32 s21, 0
  0040: v_add3_u32 v0, v2, v1, v0
  0048: v_and_b32_e32 v1, -4, v3
  004c: s_load_dwordx4 s[12:15], s[4:5], 0x2c0
  0054: v_lshrrev_b32_e32 v3, 2, v0
  0058: v_and_b32_e32 v2, 1, v0
  005c: v_and_b32_e32 v3, 2, v3
  0060: v_or3_b32 v3, v2, v1, v3
  0068: v_and_b32_e32 v1, -4, v4
  006c: v_lshrrev_b32_e32 v4, 3, v0
  0070: v_bfe_u32 v2, v0, 1, 1
  0078: v_and_b32_e32 v4, 2, v4
  007c: v_or3_b32 v1, v2, v1, v4
  0084: v_and_b32_e32 v2, -4, v5
  0088: v_lshrrev_b32_e32 v5, 4, v0
  008c: v_bfe_u32 v4, v0, 2, 1
  0094: v_and_b32_e32 v5, 2, v5
  0098: v_or3_b32 v2, v4, v2, v5
  00a0: s_waitcnt lgkmcnt(0)
  00a4: buffer_load_dword v4, off, s[12:15], 0 offset:1772
  00ac: s_waitcnt vmcnt(0)
  00b0: v_readfirstlane_b32 s6, v4
  00b4: v_ashrrev_i32_e32 v4, 31, v2
  00b8: s_ashr_i32 s0, s6, 31
  00bc: v_add_nc_u32_e32 v2, v2, v4
  00c0: s_add_i32 s1, s6, s0
  00c4: v_xor_b32_e32 v5, s0, v4
  00c8: s_xor_b32 s0, s1, s0
  00cc: v_cvt_f32_u32_e32 v6, s0
  00d0: s_sub_i32 s2, 0, s0
  00d4: v_xor_b32_e32 v2, v2, v4
  00d8: v_rcp_iflag_f32_e32 v6, v6
  00dc: v_mul_legacy_f32_e32 v6, 0x4f7ffffe, v6
  00e4: v_cvt_u32_f32_e32 v6, v6
  00e8: v_readfirstlane_b32 s1, v6
  00ec: s_mul_i32 s2, s2, s1
  00f0: s_mul_hi_u32 s2, s1, s2
  00f4: s_add_i32 s1, s1, s2
  00f8: v_mul_hi_u32 v6, v2, s1
  0100: v_mul_lo_u32 v7, v6, s0
  0108: v_sub_nc_u32_e32 v2, v2, v7
  010c: v_add_nc_u32_e32 v7, 1, v6
  0110: v_cmp_le_u32_e32 vcc, s0, v2
  0114: v_cndmask_b32_e32 v6, v6, v7, vcc
  0118: v_subrev_nc_u32_e32 v7, s0, v2
  011c: v_cndmask_b32_e32 v2, v2, v7, vcc
  0120: v_add_nc_u32_e32 v7, 1, v6
  0124: v_cmp_le_u32_e32 vcc, s0, v2
  0128: v_cndmask_b32_e32 v6, v6, v7, vcc
  012c: v_xor_b32_e32 v6, v6, v5
  0130: v_sub_nc_u32_e32 v5, v6, v5
  0134: v_readfirstlane_b32 s7, v5
  0138: v_subrev_nc_u32_e32 v5, s0, v2
  013c: s_cmp_eq_u32 s7, 0
  0140: v_cndmask_b32_e32 v2, v2, v5, vcc
  0144: v_xor_b32_e32 v2, v2, v4
  0148: v_sub_nc_u32_e32 v2, v2, v4
  014c: s_cbranch_scc1 99                                    ; -> L_02dc
  0150: s_ashr_i32 s0, s6, 1
  0154: s_ashr_i32 s2, s6, 2
  0158: v_subrev_nc_u32_e32 v4, s0, v3
  015c: v_subrev_nc_u32_e32 v5, s0, v1
  0160: v_subrev_nc_u32_e32 v6, s0, v2
  0164: s_add_i32 s2, s2, -3
  0168: v_cmp_le_u32_e32 vcc, s2, v4
  016c: v_cmp_le_u32_e64 s[0:1], s2, v5
  0174: v_cmp_le_u32_e64 s[2:3], s2, v6
  017c: s_or_b64 s[0:1], vcc, s[0:1]
  0180: s_or_b64 s[0:1], s[2:3], s[0:1]
  0184: s_and_saveexec_b64 s[0:1], s[0:1]
  0188: s_cbranch_execz 0xb50                                ; -> L_2ecc
  018c: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x6dc
  0194: s_waitcnt lgkmcnt(0)
  0198: s_buffer_load_dword s3, s[12:15], 0x6f8
  01a0: s_and_b32 s16, s7, 31
  01a4: s_load_dwordx4 s[8:11], s[20:21], 96
  01ac: s_lshl_b32 s16, 1, s16
  01b0: v_cvt_f32_i32_e32 v6, s6
  01b4: v_cvt_f32_u32_e32 v15, s16
  01b8: v_cvt_f32_i32_e32 v10, v1
  01bc: v_cvt_f32_i32_e32 v11, v2
  01c0: v_mov_b32_e32 v18, 0
  01c4: v_rcp_iflag_f32_e32 v7, v6
  01c8: v_add_f32_e32 v10, 0.5, v10
  01cc: s_waitcnt lgkmcnt(0)
  01d0: v_mul_legacy_f32_e64 v5, 0x3d000000, s3              ; 0x3d000000=0.03125f
  01dc: s_mul_i32 s3, s6, s7
  01e0: s_buffer_load_dwordx4 s[16:19], s[8:11], 0x1000
  01e8: v_add_nc_u32_e32 v9, s3, v3
  01ec: v_cvt_f32_i32_e32 v3, v3
  01f0: v_mul_legacy_f32_e32 v8, v5, v15
  01f4: v_mul_lo_u32 v4, v9, s6
  01fc: v_add_f32_e32 v14, 0.5, v3
  0200: v_fmac_f32_e32 v8, v5, v15
  0204: v_add_f32_e32 v9, 0.5, v11
  0208: v_mul_legacy_f32_e32 v3, v14, v7
  020c: v_mul_legacy_f32_e32 v5, v7, v8
  0210: v_mul_legacy_f32_e32 v8, v10, v7
  0214: v_mul_legacy_f32_e32 v7, v9, v7
  0218: v_add_nc_u32_e32 v1, v4, v1
  021c: v_fma_f32 v3, v3, 2.0, -1.0
  0224: v_mul_legacy_f32_e32 v9, 0.5, v5
  0228: v_fma_f32 v4, v7, 2.0, -1.0
  0230: v_fma_f32 v7, v8, 2.0, -1.0
  0238: v_mul_lo_u32 v1, v1, s6
  0240: v_readfirstlane_b32 s36, v9
  0244: s_waitcnt lgkmcnt(0)
  0248: s_and_b32 s3, s16, 0x10000
  0250: s_cmp_lg_u32 s3, 0
  0254: v_mul_legacy_f32_e32 v8, s36, v3
  0258: v_mul_legacy_f32_e32 v3, s36, v7
  025c: v_mul_legacy_f32_e32 v4, s36, v4
  0260: v_add_lshl_u32 v1, v1, v2, 3
  0268: v_fma_f32 v3, v3, v6, s1
  0270: v_fma_f32 v2, v4, v6, s2
  0278: v_fma_f32 v4, v8, v6, s0
  0280: s_cbranch_scc0 0x4d3                                 ; -> L_15d0
  0284: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x684
  028c: s_buffer_load_dword s6, s[12:15], 0x640
  0294: s_lshr_b32 s7, s17, 16
  0298: s_lshr_b32 s22, s19, 16
  029c: v_cvt_f32_f16_e32 v9, s7
  02a0: v_cvt_f32_f16_e32 v6, s22
  02a4: v_subrev_f32_e32 v10, s36, v3
  02a8: v_add_f32_e32 v7, s36, v2
  02ac: v_add_f32_e32 v8, s36, v4
  02b0: s_mov_b32 s26, 0
  02b4: s_mov_b64 s[22:23], exec
  02b8: s_waitcnt lgkmcnt(0)
  02bc: v_fma_f32 v21, s3, v2, s2
  02c4: v_fma_f32 v19, s6, v3, s1
  02cc: v_fma_f32 v20, s6, v4, s0
  02d4: s_mov_b64 s[6:7], exec
  02d8: s_branch 0x2df                                       ; -> L_0e58
L_02dc:
  02dc: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x6dc
  02e4: s_waitcnt lgkmcnt(0)
  02e8: s_buffer_load_dword s3, s[12:15], 0x6f8
  02f0: s_and_b32 s16, s7, 31
  02f4: s_load_dwordx4 s[8:11], s[20:21], 96
  02fc: s_lshl_b32 s16, 1, s16
  0300: v_cvt_f32_i32_e32 v6, s6
  0304: v_cvt_f32_u32_e32 v15, s16
  0308: v_cvt_f32_i32_e32 v10, v1
  030c: v_cvt_f32_i32_e32 v11, v2
  0310: v_mov_b32_e32 v18, 0
  0314: v_rcp_iflag_f32_e32 v7, v6
  0318: v_add_f32_e32 v10, 0.5, v10
  031c: s_waitcnt lgkmcnt(0)
  0320: v_mul_legacy_f32_e64 v5, 0x3d000000, s3              ; 0x3d000000=0.03125f
  032c: s_mul_i32 s3, s6, s7
  0330: s_buffer_load_dwordx4 s[16:19], s[8:11], 0x1000
  0338: v_add_nc_u32_e32 v9, s3, v3
  033c: v_cvt_f32_i32_e32 v3, v3
  0340: v_mul_legacy_f32_e32 v8, v5, v15
  0344: v_mul_lo_u32 v4, v9, s6
  034c: v_add_f32_e32 v14, 0.5, v3
  0350: v_fmac_f32_e32 v8, v5, v15
  0354: v_add_f32_e32 v9, 0.5, v11
  0358: v_mul_legacy_f32_e32 v3, v14, v7
  035c: v_mul_legacy_f32_e32 v5, v7, v8
  0360: v_mul_legacy_f32_e32 v8, v10, v7
  0364: v_mul_legacy_f32_e32 v7, v9, v7
  0368: v_add_nc_u32_e32 v1, v4, v1
  036c: v_fma_f32 v3, v3, 2.0, -1.0
  0374: v_mul_legacy_f32_e32 v9, 0.5, v5
  0378: v_fma_f32 v4, v7, 2.0, -1.0
  0380: v_fma_f32 v7, v8, 2.0, -1.0
  0388: v_mul_lo_u32 v1, v1, s6
  0390: v_readfirstlane_b32 s36, v9
  0394: s_waitcnt lgkmcnt(0)
  0398: s_and_b32 s3, s16, 0x10000
  03a0: s_cmp_lg_u32 s3, 0
  03a4: v_mul_legacy_f32_e32 v8, s36, v3
  03a8: v_mul_legacy_f32_e32 v3, s36, v7
  03ac: v_mul_legacy_f32_e32 v4, s36, v4
  03b0: v_add_lshl_u32 v1, v1, v2, 3
  03b8: v_fma_f32 v3, v3, v6, s1
  03c0: v_fma_f32 v2, v4, v6, s2
  03c8: v_fma_f32 v4, v8, v6, s0
  03d0: s_cbranch_scc0 0x207                                 ; -> L_0bf0
  03d4: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x684
  03dc: s_buffer_load_dword s6, s[12:15], 0x640
  03e4: s_lshr_b32 s7, s17, 16
  03e8: s_lshr_b32 s22, s19, 16
  03ec: v_cvt_f32_f16_e32 v9, s7
  03f0: v_cvt_f32_f16_e32 v6, s22
  03f4: v_subrev_f32_e32 v10, s36, v3
  03f8: v_add_f32_e32 v7, s36, v2
  03fc: v_add_f32_e32 v8, s36, v4
  0400: s_mov_b32 s26, 0
  0404: s_mov_b64 s[22:23], exec
  0408: s_waitcnt lgkmcnt(0)
  040c: v_fma_f32 v21, s3, v2, s2
  0414: v_fma_f32 v19, s6, v3, s1
  041c: v_fma_f32 v20, s6, v4, s0
  0424: s_mov_b64 s[6:7], exec
  0428: s_branch 19                                          ; -> L_0478
  042c: s_nop 0
L_0430:
  0430: s_and_b64 exec, s[0:1], s[22:23]
  0434: s_add_i32 s26, s26, 1
  0438: s_lshl_b32 s0, s26, 4
  043c: s_add_i32 s1, s0, 0x640
  0444: s_addk_i32 s0, 0x684
  0448: s_buffer_load_dword s24, s[12:15], s1
  0450: s_buffer_load_dwordx4 s[0:3], s[12:15], s0
  0458: s_waitcnt lgkmcnt(0)
  045c: v_fma_f32 v20, s24, v4, s0
  0464: v_fma_f32 v19, s24, v3, s1
  046c: v_fma_f32 v21, s3, v2, s2
  0474: s_nop 0
L_0478:
  0478: s_mov_b32 null, 0
  047c: v_cmp_ge_f32_e64 s[0:1], |v20|, 1.0
  0484: v_cmp_ge_f32_e64 s[2:3], |v19|, 1.0
  048c: v_cmp_ge_f32_e64 s[24:25], |v21|, 1.0
  0494: v_mov_b32_e32 v11, s26
  0498: v_and_b32_e32 v23, 0x7fffffff, v20
  04a0: v_and_b32_e32 v13, 0x7fffffff, v19
  04a8: v_and_b32_e32 v16, 0x7fffffff, v21
  04b0: v_mov_b32_e32 v14, 0
  04b4: s_or_b64 s[0:1], s[0:1], s[2:3]
  04b8: s_or_b64 s[0:1], s[0:1], s[24:25]
  04bc: s_and_saveexec_b64 s[0:1], s[0:1]
  04c0: s_cbranch_execz 9                                    ; -> L_04e8
  04c4: s_nop 0
  04c8: s_buffer_load_dword s2, s[12:15], 0x730
  04d0: s_waitcnt lgkmcnt(0)
  04d4: s_add_i32 s2, s2, -1
  04d8: s_cmp_gt_u32 s2, s26
  04dc: s_cselect_b32 s2, -1, 0
  04e0: v_mov_b32_e32 v14, s2
  04e4: s_nop 0
L_04e8:
  04e8: s_mov_b64 exec, s[0:1]
  04ec: v_cmp_eq_u32_e32 vcc, -1, v14
  04f0: s_xor_b64 s[0:1], vcc, -1
  04f4: s_and_saveexec_b64 s[0:1], s[0:1]
  04f8: s_andn2_b64 s[22:23], s[22:23], exec
  04fc: s_cbranch_scc1 -52                                   ; -> L_0430
  0500: s_mov_b64 exec, s[6:7]
  0504: s_buffer_load_dword s0, s[12:15], 0x730
  050c: v_cvt_f32_u32_e32 v17, v11
  0510: v_max3_f32 v16, v23, v13, v16
  0518: s_lshr_b32 s1, s18, 16
  051c: v_cvt_f32_f16_e32 v14, s17
  0520: v_cvt_f32_f16_e32 v13, s1
  0524: v_cvt_u32_f32_e32 v18, v17
  0528: v_cvt_f32_f16_e32 v11, s18
  052c: v_cvt_f32_f16_e32 v15, s19
  0530: v_add_f32_e32 v12, s36, v3
  0534: v_subrev_f32_e32 v17, s36, v4
  0538: v_mov_b32_e32 v23, -1
  053c: s_waitcnt lgkmcnt(0)
  0540: s_add_i32 s0, s0, -1
  0544: v_cmp_ne_u32_e32 vcc, s0, v18
  0548: v_cmp_gt_f32_e64 s[0:1], 1.0, v16
  0550: v_subrev_f32_e32 v16, s36, v2
  0554: s_or_b64 s[0:1], vcc, s[0:1]
  0558: s_and_saveexec_b64 s[18:19], s[0:1]
  055c: s_cbranch_execz 0x189                                ; -> L_0b84
  0560: v_lshlrev_b32_e32 v22, 4, v18
  0564: s_buffer_load_dwordx2 s[24:25], s[12:15], 0x58c
  056c: buffer_load_dword v23, v22, s[12:15], 0 offen offset:1440
  0574: buffer_load_dword v25, v22, s[12:15], 0 offen offset:1520
  057c: s_waitcnt lgkmcnt(0)
  0580: v_cvt_f32_u32_e32 v22, s24
  0584: v_cvt_f32_u32_e32 v24, s25
  0588: v_rcp_iflag_f32_e32 v26, v22
  058c: v_rcp_iflag_f32_e32 v27, v24
  0590: s_waitcnt vmcnt(1)
  0594: v_mul_legacy_f32_e32 v23, v23, v26
  0598: s_waitcnt vmcnt(0)
  059c: v_mul_legacy_f32_e32 v25, v25, v27
  05a0: v_cmp_lt_f32_e32 vcc, v5, v23
  05a4: v_cmp_lt_f32_e64 s[0:1], v5, v25
  05ac: v_mov_b32_e32 v23, -1
  05b0: s_and_b64 s[0:1], vcc, s[0:1]
  05b4: s_and_saveexec_b64 s[22:23], s[0:1]
  05b8: s_cbranch_execz 0x172                                ; -> L_0b84
  05bc: v_fma_f32 v20, v20, 0.5, 0.5
  05c4: v_fma_f32 v21, v21, 0.5, 0.5
  05cc: v_fma_f32 v19, v19, 0.5, 0.5
  05d4: s_load_dwordx4 s[4:7], s[4:5], 96
  05dc: s_mov_b64 s[26:27], exec
  05e0: v_fma_f32 v20, v22, v20, -0.5
  05e8: v_fma_f32 v21, v24, v21, -0.5
  05f0: v_fma_f32 v19, v22, v19, -0.5
  05f8: v_floor_f32_e32 v20, v20
  05fc: v_floor_f32_e32 v21, v21
  0600: v_floor_f32_e32 v19, v19
  0604: v_cvt_i32_f32_e32 v25, v20
  0608: v_cvt_i32_f32_e32 v21, v21
  060c: v_cvt_i32_f32_e32 v23, v19
  0610: v_mov_b32_e32 v19, 0
  0614: v_or_b32_e32 v26, v21, v25
  0618: v_mov_b32_e32 v20, v19
  061c: v_or_b32_e32 v22, v26, v23
  0620: v_cmpx_lt_i32_e32 -1, v22
  0624: s_cbranch_execz 40                                   ; -> L_06c8
  0628: v_mov_b32_e32 v19, 0
  062c: v_cmp_gt_i32_e32 vcc, s24, v25
  0630: v_cmp_gt_i32_e64 s[0:1], s24, v23
  0638: v_cmp_gt_i32_e64 s[2:3], s25, v21
  0640: v_mov_b32_e32 v20, v19
  0644: s_and_b64 s[0:1], vcc, s[0:1]
  0648: s_and_b64 s[0:1], s[2:3], s[0:1]
  064c: s_and_saveexec_b64 s[2:3], s[0:1]
  0650: s_cbranch_execz 29                                   ; -> L_06c8
  0654: v_mul_lo_u32 v19, s24, v18
  065c: v_mul_lo_u32 v20, s25, v25
  0664: v_mul_lo_u32 v22, s25, v23
  066c: v_mul_lo_u32 v19, v19, s24
  0674: v_mul_lo_u32 v20, v20, s24
  067c: v_add_nc_u32_e32 v22, v22, v21
  0680: v_mul_lo_u32 v19, v19, s25
  0688: v_add3_u32 v19, v22, v20, v19
  0690: s_waitcnt lgkmcnt(0)
  0694: buffer_load_format_x v19, v19, s[4:7], 0 idxen
  069c: s_waitcnt vmcnt(0)
  06a0: v_and_b32_e32 v20, 0x1ffe0000, v19                   ; 0x1ffe0000=f16(0,0.0078049)
  06a8: v_cmp_ne_u32_e32 vcc, -1, v19
  06ac: v_cmp_ne_u32_e64 s[0:1], 0, v20
  06b4: v_cndmask_b32_e64 v20, 0, 1, vcc
  06bc: v_cndmask_b32_e64 v19, 0, 1, s[0:1]
  06c4: v_cndmask_b32_e32 v19, 0, v19, vcc
L_06c8:
  06c8: s_mov_b64 exec, s[26:27]
  06cc: v_add_nc_u32_e32 v22, 1, v21
  06d0: s_mov_b64 s[26:27], exec
  06d4: v_or_b32_e32 v27, v22, v25
  06d8: v_or_b32_e32 v24, v27, v23
  06dc: v_cmpx_lt_i32_e32 -1, v24
  06e0: s_cbranch_execz 35                                   ; -> L_0770
  06e4: v_cmp_gt_i32_e32 vcc, s24, v25
  06e8: v_cmp_gt_i32_e64 s[0:1], s24, v23
  06f0: v_cmp_gt_i32_e64 s[2:3], s25, v22
  06f8: s_and_b64 s[0:1], vcc, s[0:1]
  06fc: s_and_b64 s[0:1], s[2:3], s[0:1]
  0700: s_and_saveexec_b64 s[0:1], s[0:1]
  0704: s_cbranch_execz 26                                   ; -> L_0770
  0708: v_mul_lo_u32 v24, s24, v18
  0710: v_mul_lo_u32 v28, s25, v25
  0718: v_mul_lo_u32 v29, s25, v23
  0720: s_mov_b64 s[2:3], exec
  0724: v_mul_lo_u32 v24, v24, s24
  072c: v_mul_lo_u32 v28, v28, s24
  0734: v_add_nc_u32_e32 v29, v29, v22
  0738: v_mul_lo_u32 v24, v24, s25
  0740: v_add3_u32 v24, v29, v28, v24
  0748: s_waitcnt lgkmcnt(0)
  074c: buffer_load_format_x v24, v24, s[4:7], 0 idxen
  0754: s_waitcnt vmcnt(0)
  0758: v_cmpx_ne_u32_e32 -1, v24
  075c: v_and_b32_e32 v24, 0x1ffe0000, v24                   ; 0x1ffe0000=f16(0,0.0078049)
  0764: v_add_nc_u32_e32 v20, 1, v20
  0768: v_cmp_ne_u32_e32 vcc, 0, v24
  076c: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_0770:
  0770: s_mov_b64 exec, s[26:27]
  0774: v_add_nc_u32_e32 v24, 1, v23
  0778: s_mov_b64 s[26:27], exec
  077c: v_or_b32_e32 v26, v26, v24
  0780: v_cmpx_lt_i32_e32 -1, v26
  0784: s_cbranch_execz 35                                   ; -> L_0814
  0788: v_cmp_gt_i32_e32 vcc, s24, v25
  078c: v_cmp_gt_i32_e64 s[0:1], s24, v24
  0794: v_cmp_gt_i32_e64 s[2:3], s25, v21
  079c: s_and_b64 s[0:1], vcc, s[0:1]
  07a0: s_and_b64 s[0:1], s[2:3], s[0:1]
  07a4: s_and_saveexec_b64 s[0:1], s[0:1]
  07a8: s_cbranch_execz 26                                   ; -> L_0814
  07ac: v_mul_lo_u32 v26, s24, v18
  07b4: v_mul_lo_u32 v28, s25, v25
  07bc: v_mul_lo_u32 v29, s25, v24
  07c4: s_mov_b64 s[2:3], exec
  07c8: v_mul_lo_u32 v26, v26, s24
  07d0: v_mul_lo_u32 v28, v28, s24
  07d8: v_add_nc_u32_e32 v29, v29, v21
  07dc: v_mul_lo_u32 v26, v26, s25
  07e4: v_add3_u32 v26, v29, v28, v26
  07ec: s_waitcnt lgkmcnt(0)
  07f0: buffer_load_format_x v26, v26, s[4:7], 0 idxen
  07f8: s_waitcnt vmcnt(0)
  07fc: v_cmpx_ne_u32_e32 -1, v26
  0800: v_and_b32_e32 v26, 0x1ffe0000, v26                   ; 0x1ffe0000=f16(0,0.0078049)
  0808: v_add_nc_u32_e32 v20, 1, v20
  080c: v_cmp_ne_u32_e32 vcc, 0, v26
  0810: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_0814:
  0814: s_mov_b64 exec, s[26:27]
  0818: v_or_b32_e32 v26, v27, v24
  081c: s_mov_b64 s[26:27], exec
  0820: v_cmpx_lt_i32_e32 -1, v26
  0824: s_cbranch_execz 35                                   ; -> L_08b4
  0828: v_cmp_gt_i32_e32 vcc, s24, v25
  082c: v_cmp_gt_i32_e64 s[0:1], s24, v24
  0834: v_cmp_gt_i32_e64 s[2:3], s25, v22
  083c: s_and_b64 s[0:1], vcc, s[0:1]
  0840: s_and_b64 s[0:1], s[2:3], s[0:1]
  0844: s_and_saveexec_b64 s[0:1], s[0:1]
  0848: s_cbranch_execz 26                                   ; -> L_08b4
  084c: v_mul_lo_u32 v26, s24, v18
  0854: v_mul_lo_u32 v27, s25, v25
  085c: v_mul_lo_u32 v28, s25, v24
  0864: s_mov_b64 s[2:3], exec
  0868: v_mul_lo_u32 v26, v26, s24
  0870: v_mul_lo_u32 v27, v27, s24
  0878: v_add_nc_u32_e32 v28, v28, v22
  087c: v_mul_lo_u32 v26, v26, s25
  0884: v_add3_u32 v26, v28, v27, v26
  088c: s_waitcnt lgkmcnt(0)
  0890: buffer_load_format_x v26, v26, s[4:7], 0 idxen
  0898: s_waitcnt vmcnt(0)
  089c: v_cmpx_ne_u32_e32 -1, v26
  08a0: v_and_b32_e32 v26, 0x1ffe0000, v26                   ; 0x1ffe0000=f16(0,0.0078049)
  08a8: v_add_nc_u32_e32 v20, 1, v20
  08ac: v_cmp_ne_u32_e32 vcc, 0, v26
  08b0: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_08b4:
  08b4: s_mov_b64 exec, s[26:27]
  08b8: v_add_nc_u32_e32 v25, 1, v25
  08bc: s_mov_b64 s[26:27], exec
  08c0: v_or_b32_e32 v26, v21, v25
  08c4: v_or_b32_e32 v27, v26, v23
  08c8: v_cmpx_lt_i32_e32 -1, v27
  08cc: s_cbranch_execz 35                                   ; -> L_095c
  08d0: v_cmp_gt_i32_e32 vcc, s24, v25
  08d4: v_cmp_gt_i32_e64 s[0:1], s24, v23
  08dc: v_cmp_gt_i32_e64 s[2:3], s25, v21
  08e4: s_and_b64 s[0:1], vcc, s[0:1]
  08e8: s_and_b64 s[0:1], s[2:3], s[0:1]
  08ec: s_and_saveexec_b64 s[0:1], s[0:1]
  08f0: s_cbranch_execz 26                                   ; -> L_095c
  08f4: v_mul_lo_u32 v27, s24, v18
  08fc: v_mul_lo_u32 v28, s25, v25
  0904: v_mul_lo_u32 v29, s25, v23
  090c: s_mov_b64 s[2:3], exec
  0910: v_mul_lo_u32 v27, v27, s24
  0918: v_mul_lo_u32 v28, v28, s24
  0920: v_add_nc_u32_e32 v29, v29, v21
  0924: v_mul_lo_u32 v27, v27, s25
  092c: v_add3_u32 v27, v29, v28, v27
  0934: s_waitcnt lgkmcnt(0)
  0938: buffer_load_format_x v27, v27, s[4:7], 0 idxen
  0940: s_waitcnt vmcnt(0)
  0944: v_cmpx_ne_u32_e32 -1, v27
  0948: v_and_b32_e32 v27, 0x1ffe0000, v27                   ; 0x1ffe0000=f16(0,0.0078049)
  0950: v_add_nc_u32_e32 v20, 1, v20
  0954: v_cmp_ne_u32_e32 vcc, 0, v27
  0958: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_095c:
  095c: s_mov_b64 exec, s[26:27]
  0960: v_or_b32_e32 v27, v22, v25
  0964: s_mov_b64 s[26:27], exec
  0968: v_or_b32_e32 v28, v27, v23
  096c: v_cmpx_lt_i32_e32 -1, v28
  0970: s_cbranch_execz 35                                   ; -> L_0a00
  0974: v_cmp_gt_i32_e32 vcc, s24, v25
  0978: v_cmp_gt_i32_e64 s[0:1], s24, v23
  0980: v_cmp_gt_i32_e64 s[2:3], s25, v22
  0988: s_and_b64 s[0:1], vcc, s[0:1]
  098c: s_and_b64 s[0:1], s[2:3], s[0:1]
  0990: s_and_saveexec_b64 s[0:1], s[0:1]
  0994: s_cbranch_execz 26                                   ; -> L_0a00
  0998: v_mul_lo_u32 v28, s24, v18
  09a0: v_mul_lo_u32 v29, s25, v25
  09a8: v_mul_lo_u32 v23, s25, v23
  09b0: s_mov_b64 s[2:3], exec
  09b4: v_mul_lo_u32 v28, v28, s24
  09bc: v_mul_lo_u32 v29, v29, s24
  09c4: v_add_nc_u32_e32 v23, v23, v22
  09c8: v_mul_lo_u32 v28, v28, s25
  09d0: v_add3_u32 v23, v23, v29, v28
  09d8: s_waitcnt lgkmcnt(0)
  09dc: buffer_load_format_x v23, v23, s[4:7], 0 idxen
  09e4: s_waitcnt vmcnt(0)
  09e8: v_cmpx_ne_u32_e32 -1, v23
  09ec: v_and_b32_e32 v23, 0x1ffe0000, v23                   ; 0x1ffe0000=f16(0,0.0078049)
  09f4: v_add_nc_u32_e32 v20, 1, v20
  09f8: v_cmp_ne_u32_e32 vcc, 0, v23
  09fc: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_0a00:
  0a00: s_mov_b64 exec, s[26:27]
  0a04: v_or_b32_e32 v23, v26, v24
  0a08: s_mov_b64 s[26:27], exec
  0a0c: v_cmpx_lt_i32_e32 -1, v23
  0a10: s_cbranch_execz 35                                   ; -> L_0aa0
  0a14: v_cmp_gt_i32_e32 vcc, s24, v25
  0a18: v_cmp_gt_i32_e64 s[0:1], s24, v24
  0a20: v_cmp_gt_i32_e64 s[2:3], s25, v21
  0a28: s_and_b64 s[0:1], vcc, s[0:1]
  0a2c: s_and_b64 s[0:1], s[2:3], s[0:1]
  0a30: s_and_saveexec_b64 s[0:1], s[0:1]
  0a34: s_cbranch_execz 26                                   ; -> L_0aa0
  0a38: v_mul_lo_u32 v23, s24, v18
  0a40: v_mul_lo_u32 v26, s25, v25
  0a48: v_mul_lo_u32 v28, s25, v24
  0a50: s_mov_b64 s[2:3], exec
  0a54: v_mul_lo_u32 v23, v23, s24
  0a5c: v_mul_lo_u32 v26, v26, s24
  0a64: v_add_nc_u32_e32 v21, v28, v21
  0a68: v_mul_lo_u32 v23, v23, s25
  0a70: v_add3_u32 v21, v21, v26, v23
  0a78: s_waitcnt lgkmcnt(0)
  0a7c: buffer_load_format_x v21, v21, s[4:7], 0 idxen
  0a84: s_waitcnt vmcnt(0)
  0a88: v_cmpx_ne_u32_e32 -1, v21
  0a8c: v_and_b32_e32 v21, 0x1ffe0000, v21                   ; 0x1ffe0000=f16(0,0.0078049)
  0a94: v_add_nc_u32_e32 v20, 1, v20
  0a98: v_cmp_ne_u32_e32 vcc, 0, v21
  0a9c: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_0aa0:
  0aa0: s_mov_b64 exec, s[26:27]
  0aa4: v_or_b32_e32 v21, v27, v24
  0aa8: s_mov_b64 s[26:27], exec
  0aac: v_cmpx_lt_i32_e32 -1, v21
  0ab0: s_cbranch_execz 35                                   ; -> L_0b40
  0ab4: v_cmp_gt_i32_e32 vcc, s24, v25
  0ab8: v_cmp_gt_i32_e64 s[0:1], s24, v24
  0ac0: v_cmp_gt_i32_e64 s[2:3], s25, v22
  0ac8: s_and_b64 s[0:1], vcc, s[0:1]
  0acc: s_and_b64 s[0:1], s[2:3], s[0:1]
  0ad0: s_and_saveexec_b64 s[0:1], s[0:1]
  0ad4: s_cbranch_execz 26                                   ; -> L_0b40
  0ad8: v_mul_lo_u32 v18, s24, v18
  0ae0: v_mul_lo_u32 v21, s25, v25
  0ae8: v_mul_lo_u32 v23, s25, v24
  0af0: s_mov_b64 s[2:3], exec
  0af4: v_mul_lo_u32 v18, v18, s24
  0afc: v_mul_lo_u32 v21, v21, s24
  0b04: v_add_nc_u32_e32 v23, v23, v22
  0b08: v_mul_lo_u32 v18, v18, s25
  0b10: v_add3_u32 v18, v23, v21, v18
  0b18: s_waitcnt lgkmcnt(0)
  0b1c: buffer_load_format_x v18, v18, s[4:7], 0 idxen
  0b24: s_waitcnt vmcnt(0)
  0b28: v_cmpx_ne_u32_e32 -1, v18
  0b2c: v_and_b32_e32 v18, 0x1ffe0000, v18                   ; 0x1ffe0000=f16(0,0.0078049)
  0b34: v_add_nc_u32_e32 v20, 1, v20
  0b38: v_cmp_ne_u32_e32 vcc, 0, v18
  0b3c: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_0b40:
  0b40: s_mov_b64 exec, s[26:27]
  0b44: v_cvt_f32_ubyte0_e32 v18, v20
  0b48: v_cmp_eq_u32_e32 vcc, 0, v19
  0b4c: s_waitcnt lgkmcnt(0)
  0b50: v_cmp_ne_u32_e64 s[4:5], v19, v20
  0b58: v_cmp_le_f32_e64 s[0:1], 0x41000000, v18             ; 0x41000000=8f
  0b64: v_cmp_gt_f32_e64 s[2:3], 0x41000000, v18             ; 0x41000000=8f
  0b70: s_and_b64 s[0:1], vcc, s[0:1]
  0b74: s_or_b64 s[0:1], s[2:3], s[0:1]
  0b78: s_or_b64 s[0:1], s[4:5], s[0:1]
  0b7c: v_cndmask_b32_e64 v23, 0, -1, s[0:1]
L_0b84:
  0b84: s_mov_b64 exec, s[18:19]
  0b88: v_cmp_eq_u32_e32 vcc, -1, v23
  0b8c: v_mov_b32_e32 v18, 0
  0b90: s_xor_b64 s[0:1], vcc, -1
  0b94: s_and_saveexec_b64 s[4:5], s[0:1]
  0b98: s_cbranch_execz 17                                   ; -> L_0be0
  0b9c: v_cmp_le_f32_e32 vcc, v14, v17
  0ba0: v_cmp_le_f32_e64 s[2:3], v9, v10
  0ba8: v_cmp_le_f32_e64 s[0:1], v15, v16
  0bb0: v_mov_b32_e32 v18, 0
  0bb4: s_and_b64 s[2:3], vcc, s[2:3]
  0bb8: s_and_b64 s[0:1], s[2:3], s[0:1]
  0bbc: s_and_saveexec_b64 s[2:3], s[0:1]
  0bc0: v_cmp_ge_f32_e32 vcc, v11, v8
  0bc4: v_cmp_ge_f32_e64 s[0:1], v13, v12
  0bcc: s_and_b64 s[0:1], vcc, s[0:1]
  0bd0: v_cmp_ge_f32_e32 vcc, v6, v7
  0bd4: s_and_b64 s[0:1], s[0:1], vcc
  0bd8: v_cndmask_b32_e64 v18, 0, -1, s[0:1]
L_0be0:
  0be0: s_mov_b64 exec, s[4:5]
  0be4: v_cmp_eq_u32_e32 vcc, -1, v18
  0be8: v_cndmask_b32_e64 v18, 0, 1, vcc
L_0bf0:
  0bf0: v_mov_b32_e32 v6, 0x80
  0bf8: s_and_b32 s0, s16, 0x20000
  0c00: s_cmp_lg_u32 s0, 0
  0c04: s_cbranch_scc0 0x2fc                                 ; -> L_17f8
  0c08: s_and_b32 s6, s16, 0xffff
  0c10: s_cmp_lg_u32 s6, 0
  0c14: s_cbranch_scc0 0x2f6                                 ; -> L_17f0
  0c18: v_subrev_f32_e32 v6, s36, v4
  0c1c: v_subrev_f32_e32 v7, s36, v3
  0c20: v_subrev_f32_e32 v8, s36, v2
  0c24: v_add_f32_e32 v9, s36, v4
  0c28: v_add_f32_e32 v10, s36, v3
  0c2c: v_add_f32_e32 v11, s36, v2
  0c30: v_mov_b32_e32 v12, 1
  0c34: s_mov_b32 s16, 0
L_0c38:
  0c38: s_lshl_b32 s7, s16, 2
  0c3c: s_mov_b64 s[4:5], exec
  0c40: s_lshl_b32 s0, s7, 4
  0c44: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  0c4c: s_waitcnt lgkmcnt(0)
  0c50: v_cmp_ge_f32_e64 vcc, s2, 0
  0c58: v_cndmask_b32_e32 v13, v8, v11, vcc
  0c5c: v_cmp_ge_f32_e64 vcc, s1, 0
  0c64: v_fma_f32 v15, s2, v13, s3
  0c6c: v_cndmask_b32_e32 v14, v7, v10, vcc
  0c70: v_cmp_ge_f32_e64 vcc, s0, 0
  0c78: v_fmac_f32_e32 v15, s1, v14
  0c7c: v_cndmask_b32_e32 v13, v6, v9, vcc
  0c80: v_fmac_f32_e32 v15, s0, v13
  0c84: v_mov_b32_e32 v13, 0
  0c88: v_cmpx_lt_f32_e32 0, v15
  0c8c: s_cbranch_execz 22                                   ; -> L_0ce8
  0c90: s_or_b32 s0, s7, 1
  0c94: s_lshl_b32 s0, s0, 4
  0c98: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  0ca0: s_waitcnt lgkmcnt(0)
  0ca4: v_cmp_ge_f32_e64 vcc, s2, 0
  0cac: v_cndmask_b32_e32 v13, v8, v11, vcc
  0cb0: v_cmp_ge_f32_e64 vcc, s1, 0
  0cb8: v_fma_f32 v13, s2, v13, s3
  0cc0: v_cndmask_b32_e32 v14, v7, v10, vcc
  0cc4: v_cmp_ge_f32_e64 vcc, s0, 0
  0ccc: v_fmac_f32_e32 v13, s1, v14
  0cd0: v_cndmask_b32_e32 v15, v6, v9, vcc
  0cd4: v_fmac_f32_e32 v13, s0, v15
  0cd8: v_cmp_lt_f32_e32 vcc, 0, v13
  0cdc: v_cndmask_b32_e64 v13, 0, -1, vcc
  0ce4: s_nop 0
L_0ce8:
  0ce8: s_mov_b64 exec, s[4:5]
  0cec: v_mov_b32_e32 v14, 0
  0cf0: s_mov_b64 s[4:5], exec
  0cf4: v_cmpx_eq_u32_e32 -1, v13
  0cf8: s_cbranch_execz 23                                   ; -> L_0d58
  0cfc: s_nop 0
  0d00: s_or_b32 s0, s7, 2
  0d04: s_lshl_b32 s0, s0, 4
  0d08: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  0d10: s_waitcnt lgkmcnt(0)
  0d14: v_cmp_ge_f32_e64 vcc, s2, 0
  0d1c: v_cndmask_b32_e32 v13, v8, v11, vcc
  0d20: v_cmp_ge_f32_e64 vcc, s1, 0
  0d28: v_fma_f32 v13, s2, v13, s3
  0d30: v_cndmask_b32_e32 v14, v7, v10, vcc
  0d34: v_cmp_ge_f32_e64 vcc, s0, 0
  0d3c: v_fmac_f32_e32 v13, s1, v14
  0d40: v_cndmask_b32_e32 v15, v6, v9, vcc
  0d44: v_fmac_f32_e32 v13, s0, v15
  0d48: v_cmp_lt_f32_e32 vcc, 0, v13
  0d4c: v_cndmask_b32_e64 v14, 0, -1, vcc
  0d54: s_nop 0
L_0d58:
  0d58: s_mov_b64 exec, s[4:5]
  0d5c: v_mov_b32_e32 v13, 0
  0d60: s_mov_b64 s[4:5], exec
  0d64: v_cmpx_eq_u32_e32 -1, v14
  0d68: s_cbranch_execz 23                                   ; -> L_0dc8
  0d6c: s_nop 0
  0d70: s_or_b32 s0, s7, 3
  0d74: s_lshl_b32 s0, s0, 4
  0d78: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  0d80: s_waitcnt lgkmcnt(0)
  0d84: v_cmp_ge_f32_e64 vcc, s2, 0
  0d8c: v_cndmask_b32_e32 v13, v8, v11, vcc
  0d90: v_cmp_ge_f32_e64 vcc, s1, 0
  0d98: v_fma_f32 v13, s2, v13, s3
  0da0: v_cndmask_b32_e32 v14, v7, v10, vcc
  0da4: v_cmp_ge_f32_e64 vcc, s0, 0
  0dac: v_fmac_f32_e32 v13, s1, v14
  0db0: v_cndmask_b32_e32 v15, v6, v9, vcc
  0db4: v_fmac_f32_e32 v13, s0, v15
  0db8: v_cmp_lt_f32_e32 vcc, 0, v13
  0dbc: v_cndmask_b32_e64 v13, 0, -1, vcc
  0dc4: s_nop 0
L_0dc8:
  0dc8: s_mov_b64 exec, s[4:5]
  0dcc: v_cmp_eq_u32_e64 s[0:1], -1, v13
  0dd4: v_cmp_ne_u32_e32 vcc, 0, v12
  0dd8: s_add_i32 s16, s16, 1
  0ddc: s_xor_b64 s[0:1], s[0:1], -1
  0de0: s_and_b64 s[0:1], vcc, s[0:1]
  0de4: s_cmp_eq_u32 s16, s6
  0de8: v_cndmask_b32_e64 v13, 0, -1, s[0:1]
  0df0: v_cndmask_b32_e64 v12, 0, 1, s[0:1]
  0df8: s_cbranch_scc0 -113                                  ; -> L_0c38
  0dfc: v_cmp_eq_u32_e32 vcc, -1, v13
  0e00: v_cndmask_b32_e64 v6, 0x80, 0, vcc
  0e0c: s_branch 0x27a                                       ; -> L_17f8
L_0e10:
  0e10: s_and_b64 exec, s[0:1], s[22:23]
  0e14: s_add_i32 s26, s26, 1
  0e18: s_lshl_b32 s0, s26, 4
  0e1c: s_add_i32 s1, s0, 0x640
  0e24: s_addk_i32 s0, 0x684
  0e28: s_buffer_load_dword s24, s[12:15], s1
  0e30: s_buffer_load_dwordx4 s[0:3], s[12:15], s0
  0e38: s_waitcnt lgkmcnt(0)
  0e3c: v_fma_f32 v20, s24, v4, s0
  0e44: v_fma_f32 v19, s24, v3, s1
  0e4c: v_fma_f32 v21, s3, v2, s2
  0e54: s_nop 0
L_0e58:
  0e58: s_mov_b32 null, 0
  0e5c: v_cmp_ge_f32_e64 s[0:1], |v20|, 1.0
  0e64: v_cmp_ge_f32_e64 s[2:3], |v19|, 1.0
  0e6c: v_cmp_ge_f32_e64 s[24:25], |v21|, 1.0
  0e74: v_mov_b32_e32 v11, s26
  0e78: v_and_b32_e32 v23, 0x7fffffff, v20
  0e80: v_and_b32_e32 v13, 0x7fffffff, v19
  0e88: v_and_b32_e32 v16, 0x7fffffff, v21
  0e90: v_mov_b32_e32 v14, 0
  0e94: s_or_b64 s[0:1], s[0:1], s[2:3]
  0e98: s_or_b64 s[0:1], s[0:1], s[24:25]
  0e9c: s_and_saveexec_b64 s[0:1], s[0:1]
  0ea0: s_cbranch_execz 9                                    ; -> L_0ec8
  0ea4: s_nop 0
  0ea8: s_buffer_load_dword s2, s[12:15], 0x730
  0eb0: s_waitcnt lgkmcnt(0)
  0eb4: s_add_i32 s2, s2, -1
  0eb8: s_cmp_gt_u32 s2, s26
  0ebc: s_cselect_b32 s2, -1, 0
  0ec0: v_mov_b32_e32 v14, s2
  0ec4: s_nop 0
L_0ec8:
  0ec8: s_mov_b64 exec, s[0:1]
  0ecc: v_cmp_eq_u32_e32 vcc, -1, v14
  0ed0: s_xor_b64 s[0:1], vcc, -1
  0ed4: s_and_saveexec_b64 s[0:1], s[0:1]
  0ed8: s_andn2_b64 s[22:23], s[22:23], exec
  0edc: s_cbranch_scc1 -52                                   ; -> L_0e10
  0ee0: s_mov_b64 exec, s[6:7]
  0ee4: s_buffer_load_dword s0, s[12:15], 0x730
  0eec: v_cvt_f32_u32_e32 v17, v11
  0ef0: v_max3_f32 v16, v23, v13, v16
  0ef8: s_lshr_b32 s1, s18, 16
  0efc: v_cvt_f32_f16_e32 v14, s17
  0f00: v_cvt_f32_f16_e32 v13, s1
  0f04: v_cvt_u32_f32_e32 v18, v17
  0f08: v_cvt_f32_f16_e32 v11, s18
  0f0c: v_cvt_f32_f16_e32 v15, s19
  0f10: v_add_f32_e32 v12, s36, v3
  0f14: v_subrev_f32_e32 v17, s36, v4
  0f18: v_mov_b32_e32 v23, -1
  0f1c: s_waitcnt lgkmcnt(0)
  0f20: s_add_i32 s0, s0, -1
  0f24: v_cmp_ne_u32_e32 vcc, s0, v18
  0f28: v_cmp_gt_f32_e64 s[0:1], 1.0, v16
  0f30: v_subrev_f32_e32 v16, s36, v2
  0f34: s_or_b64 s[0:1], vcc, s[0:1]
  0f38: s_and_saveexec_b64 s[18:19], s[0:1]
  0f3c: s_cbranch_execz 0x189                                ; -> L_1564
  0f40: v_lshlrev_b32_e32 v22, 4, v18
  0f44: s_buffer_load_dwordx2 s[24:25], s[12:15], 0x58c
  0f4c: buffer_load_dword v23, v22, s[12:15], 0 offen offset:1440
  0f54: buffer_load_dword v25, v22, s[12:15], 0 offen offset:1520
  0f5c: s_waitcnt lgkmcnt(0)
  0f60: v_cvt_f32_u32_e32 v22, s24
  0f64: v_cvt_f32_u32_e32 v24, s25
  0f68: v_rcp_iflag_f32_e32 v26, v22
  0f6c: v_rcp_iflag_f32_e32 v27, v24
  0f70: s_waitcnt vmcnt(1)
  0f74: v_mul_legacy_f32_e32 v23, v23, v26
  0f78: s_waitcnt vmcnt(0)
  0f7c: v_mul_legacy_f32_e32 v25, v25, v27
  0f80: v_cmp_lt_f32_e32 vcc, v5, v23
  0f84: v_cmp_lt_f32_e64 s[0:1], v5, v25
  0f8c: v_mov_b32_e32 v23, -1
  0f90: s_and_b64 s[0:1], vcc, s[0:1]
  0f94: s_and_saveexec_b64 s[22:23], s[0:1]
  0f98: s_cbranch_execz 0x172                                ; -> L_1564
  0f9c: v_fma_f32 v20, v20, 0.5, 0.5
  0fa4: v_fma_f32 v21, v21, 0.5, 0.5
  0fac: v_fma_f32 v19, v19, 0.5, 0.5
  0fb4: s_load_dwordx4 s[4:7], s[4:5], 96
  0fbc: s_mov_b64 s[26:27], exec
  0fc0: v_fma_f32 v20, v22, v20, -0.5
  0fc8: v_fma_f32 v21, v24, v21, -0.5
  0fd0: v_fma_f32 v19, v22, v19, -0.5
  0fd8: v_floor_f32_e32 v20, v20
  0fdc: v_floor_f32_e32 v21, v21
  0fe0: v_floor_f32_e32 v19, v19
  0fe4: v_cvt_i32_f32_e32 v25, v20
  0fe8: v_cvt_i32_f32_e32 v21, v21
  0fec: v_cvt_i32_f32_e32 v23, v19
  0ff0: v_mov_b32_e32 v19, 0
  0ff4: v_or_b32_e32 v26, v21, v25
  0ff8: v_mov_b32_e32 v20, v19
  0ffc: v_or_b32_e32 v22, v26, v23
  1000: v_cmpx_lt_i32_e32 -1, v22
  1004: s_cbranch_execz 40                                   ; -> L_10a8
  1008: v_mov_b32_e32 v19, 0
  100c: v_cmp_gt_i32_e32 vcc, s24, v25
  1010: v_cmp_gt_i32_e64 s[0:1], s24, v23
  1018: v_cmp_gt_i32_e64 s[2:3], s25, v21
  1020: v_mov_b32_e32 v20, v19
  1024: s_and_b64 s[0:1], vcc, s[0:1]
  1028: s_and_b64 s[0:1], s[2:3], s[0:1]
  102c: s_and_saveexec_b64 s[2:3], s[0:1]
  1030: s_cbranch_execz 29                                   ; -> L_10a8
  1034: v_mul_lo_u32 v19, s24, v18
  103c: v_mul_lo_u32 v20, s25, v25
  1044: v_mul_lo_u32 v22, s25, v23
  104c: v_mul_lo_u32 v19, v19, s24
  1054: v_mul_lo_u32 v20, v20, s24
  105c: v_add_nc_u32_e32 v22, v22, v21
  1060: v_mul_lo_u32 v19, v19, s25
  1068: v_add3_u32 v19, v22, v20, v19
  1070: s_waitcnt lgkmcnt(0)
  1074: buffer_load_format_x v19, v19, s[4:7], 0 idxen
  107c: s_waitcnt vmcnt(0)
  1080: v_and_b32_e32 v20, 0x1ffe0000, v19                   ; 0x1ffe0000=f16(0,0.0078049)
  1088: v_cmp_ne_u32_e32 vcc, -1, v19
  108c: v_cmp_ne_u32_e64 s[0:1], 0, v20
  1094: v_cndmask_b32_e64 v20, 0, 1, vcc
  109c: v_cndmask_b32_e64 v19, 0, 1, s[0:1]
  10a4: v_cndmask_b32_e32 v19, 0, v19, vcc
L_10a8:
  10a8: s_mov_b64 exec, s[26:27]
  10ac: v_add_nc_u32_e32 v22, 1, v21
  10b0: s_mov_b64 s[26:27], exec
  10b4: v_or_b32_e32 v27, v22, v25
  10b8: v_or_b32_e32 v24, v27, v23
  10bc: v_cmpx_lt_i32_e32 -1, v24
  10c0: s_cbranch_execz 35                                   ; -> L_1150
  10c4: v_cmp_gt_i32_e32 vcc, s24, v25
  10c8: v_cmp_gt_i32_e64 s[0:1], s24, v23
  10d0: v_cmp_gt_i32_e64 s[2:3], s25, v22
  10d8: s_and_b64 s[0:1], vcc, s[0:1]
  10dc: s_and_b64 s[0:1], s[2:3], s[0:1]
  10e0: s_and_saveexec_b64 s[0:1], s[0:1]
  10e4: s_cbranch_execz 26                                   ; -> L_1150
  10e8: v_mul_lo_u32 v24, s24, v18
  10f0: v_mul_lo_u32 v28, s25, v25
  10f8: v_mul_lo_u32 v29, s25, v23
  1100: s_mov_b64 s[2:3], exec
  1104: v_mul_lo_u32 v24, v24, s24
  110c: v_mul_lo_u32 v28, v28, s24
  1114: v_add_nc_u32_e32 v29, v29, v22
  1118: v_mul_lo_u32 v24, v24, s25
  1120: v_add3_u32 v24, v29, v28, v24
  1128: s_waitcnt lgkmcnt(0)
  112c: buffer_load_format_x v24, v24, s[4:7], 0 idxen
  1134: s_waitcnt vmcnt(0)
  1138: v_cmpx_ne_u32_e32 -1, v24
  113c: v_and_b32_e32 v24, 0x1ffe0000, v24                   ; 0x1ffe0000=f16(0,0.0078049)
  1144: v_add_nc_u32_e32 v20, 1, v20
  1148: v_cmp_ne_u32_e32 vcc, 0, v24
  114c: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_1150:
  1150: s_mov_b64 exec, s[26:27]
  1154: v_add_nc_u32_e32 v24, 1, v23
  1158: s_mov_b64 s[26:27], exec
  115c: v_or_b32_e32 v26, v26, v24
  1160: v_cmpx_lt_i32_e32 -1, v26
  1164: s_cbranch_execz 35                                   ; -> L_11f4
  1168: v_cmp_gt_i32_e32 vcc, s24, v25
  116c: v_cmp_gt_i32_e64 s[0:1], s24, v24
  1174: v_cmp_gt_i32_e64 s[2:3], s25, v21
  117c: s_and_b64 s[0:1], vcc, s[0:1]
  1180: s_and_b64 s[0:1], s[2:3], s[0:1]
  1184: s_and_saveexec_b64 s[0:1], s[0:1]
  1188: s_cbranch_execz 26                                   ; -> L_11f4
  118c: v_mul_lo_u32 v26, s24, v18
  1194: v_mul_lo_u32 v28, s25, v25
  119c: v_mul_lo_u32 v29, s25, v24
  11a4: s_mov_b64 s[2:3], exec
  11a8: v_mul_lo_u32 v26, v26, s24
  11b0: v_mul_lo_u32 v28, v28, s24
  11b8: v_add_nc_u32_e32 v29, v29, v21
  11bc: v_mul_lo_u32 v26, v26, s25
  11c4: v_add3_u32 v26, v29, v28, v26
  11cc: s_waitcnt lgkmcnt(0)
  11d0: buffer_load_format_x v26, v26, s[4:7], 0 idxen
  11d8: s_waitcnt vmcnt(0)
  11dc: v_cmpx_ne_u32_e32 -1, v26
  11e0: v_and_b32_e32 v26, 0x1ffe0000, v26                   ; 0x1ffe0000=f16(0,0.0078049)
  11e8: v_add_nc_u32_e32 v20, 1, v20
  11ec: v_cmp_ne_u32_e32 vcc, 0, v26
  11f0: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_11f4:
  11f4: s_mov_b64 exec, s[26:27]
  11f8: v_or_b32_e32 v26, v27, v24
  11fc: s_mov_b64 s[26:27], exec
  1200: v_cmpx_lt_i32_e32 -1, v26
  1204: s_cbranch_execz 35                                   ; -> L_1294
  1208: v_cmp_gt_i32_e32 vcc, s24, v25
  120c: v_cmp_gt_i32_e64 s[0:1], s24, v24
  1214: v_cmp_gt_i32_e64 s[2:3], s25, v22
  121c: s_and_b64 s[0:1], vcc, s[0:1]
  1220: s_and_b64 s[0:1], s[2:3], s[0:1]
  1224: s_and_saveexec_b64 s[0:1], s[0:1]
  1228: s_cbranch_execz 26                                   ; -> L_1294
  122c: v_mul_lo_u32 v26, s24, v18
  1234: v_mul_lo_u32 v27, s25, v25
  123c: v_mul_lo_u32 v28, s25, v24
  1244: s_mov_b64 s[2:3], exec
  1248: v_mul_lo_u32 v26, v26, s24
  1250: v_mul_lo_u32 v27, v27, s24
  1258: v_add_nc_u32_e32 v28, v28, v22
  125c: v_mul_lo_u32 v26, v26, s25
  1264: v_add3_u32 v26, v28, v27, v26
  126c: s_waitcnt lgkmcnt(0)
  1270: buffer_load_format_x v26, v26, s[4:7], 0 idxen
  1278: s_waitcnt vmcnt(0)
  127c: v_cmpx_ne_u32_e32 -1, v26
  1280: v_and_b32_e32 v26, 0x1ffe0000, v26                   ; 0x1ffe0000=f16(0,0.0078049)
  1288: v_add_nc_u32_e32 v20, 1, v20
  128c: v_cmp_ne_u32_e32 vcc, 0, v26
  1290: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_1294:
  1294: s_mov_b64 exec, s[26:27]
  1298: v_add_nc_u32_e32 v25, 1, v25
  129c: s_mov_b64 s[26:27], exec
  12a0: v_or_b32_e32 v26, v21, v25
  12a4: v_or_b32_e32 v27, v26, v23
  12a8: v_cmpx_lt_i32_e32 -1, v27
  12ac: s_cbranch_execz 35                                   ; -> L_133c
  12b0: v_cmp_gt_i32_e32 vcc, s24, v25
  12b4: v_cmp_gt_i32_e64 s[0:1], s24, v23
  12bc: v_cmp_gt_i32_e64 s[2:3], s25, v21
  12c4: s_and_b64 s[0:1], vcc, s[0:1]
  12c8: s_and_b64 s[0:1], s[2:3], s[0:1]
  12cc: s_and_saveexec_b64 s[0:1], s[0:1]
  12d0: s_cbranch_execz 26                                   ; -> L_133c
  12d4: v_mul_lo_u32 v27, s24, v18
  12dc: v_mul_lo_u32 v28, s25, v25
  12e4: v_mul_lo_u32 v29, s25, v23
  12ec: s_mov_b64 s[2:3], exec
  12f0: v_mul_lo_u32 v27, v27, s24
  12f8: v_mul_lo_u32 v28, v28, s24
  1300: v_add_nc_u32_e32 v29, v29, v21
  1304: v_mul_lo_u32 v27, v27, s25
  130c: v_add3_u32 v27, v29, v28, v27
  1314: s_waitcnt lgkmcnt(0)
  1318: buffer_load_format_x v27, v27, s[4:7], 0 idxen
  1320: s_waitcnt vmcnt(0)
  1324: v_cmpx_ne_u32_e32 -1, v27
  1328: v_and_b32_e32 v27, 0x1ffe0000, v27                   ; 0x1ffe0000=f16(0,0.0078049)
  1330: v_add_nc_u32_e32 v20, 1, v20
  1334: v_cmp_ne_u32_e32 vcc, 0, v27
  1338: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_133c:
  133c: s_mov_b64 exec, s[26:27]
  1340: v_or_b32_e32 v27, v22, v25
  1344: s_mov_b64 s[26:27], exec
  1348: v_or_b32_e32 v28, v27, v23
  134c: v_cmpx_lt_i32_e32 -1, v28
  1350: s_cbranch_execz 35                                   ; -> L_13e0
  1354: v_cmp_gt_i32_e32 vcc, s24, v25
  1358: v_cmp_gt_i32_e64 s[0:1], s24, v23
  1360: v_cmp_gt_i32_e64 s[2:3], s25, v22
  1368: s_and_b64 s[0:1], vcc, s[0:1]
  136c: s_and_b64 s[0:1], s[2:3], s[0:1]
  1370: s_and_saveexec_b64 s[0:1], s[0:1]
  1374: s_cbranch_execz 26                                   ; -> L_13e0
  1378: v_mul_lo_u32 v28, s24, v18
  1380: v_mul_lo_u32 v29, s25, v25
  1388: v_mul_lo_u32 v23, s25, v23
  1390: s_mov_b64 s[2:3], exec
  1394: v_mul_lo_u32 v28, v28, s24
  139c: v_mul_lo_u32 v29, v29, s24
  13a4: v_add_nc_u32_e32 v23, v23, v22
  13a8: v_mul_lo_u32 v28, v28, s25
  13b0: v_add3_u32 v23, v23, v29, v28
  13b8: s_waitcnt lgkmcnt(0)
  13bc: buffer_load_format_x v23, v23, s[4:7], 0 idxen
  13c4: s_waitcnt vmcnt(0)
  13c8: v_cmpx_ne_u32_e32 -1, v23
  13cc: v_and_b32_e32 v23, 0x1ffe0000, v23                   ; 0x1ffe0000=f16(0,0.0078049)
  13d4: v_add_nc_u32_e32 v20, 1, v20
  13d8: v_cmp_ne_u32_e32 vcc, 0, v23
  13dc: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_13e0:
  13e0: s_mov_b64 exec, s[26:27]
  13e4: v_or_b32_e32 v23, v26, v24
  13e8: s_mov_b64 s[26:27], exec
  13ec: v_cmpx_lt_i32_e32 -1, v23
  13f0: s_cbranch_execz 35                                   ; -> L_1480
  13f4: v_cmp_gt_i32_e32 vcc, s24, v25
  13f8: v_cmp_gt_i32_e64 s[0:1], s24, v24
  1400: v_cmp_gt_i32_e64 s[2:3], s25, v21
  1408: s_and_b64 s[0:1], vcc, s[0:1]
  140c: s_and_b64 s[0:1], s[2:3], s[0:1]
  1410: s_and_saveexec_b64 s[0:1], s[0:1]
  1414: s_cbranch_execz 26                                   ; -> L_1480
  1418: v_mul_lo_u32 v23, s24, v18
  1420: v_mul_lo_u32 v26, s25, v25
  1428: v_mul_lo_u32 v28, s25, v24
  1430: s_mov_b64 s[2:3], exec
  1434: v_mul_lo_u32 v23, v23, s24
  143c: v_mul_lo_u32 v26, v26, s24
  1444: v_add_nc_u32_e32 v21, v28, v21
  1448: v_mul_lo_u32 v23, v23, s25
  1450: v_add3_u32 v21, v21, v26, v23
  1458: s_waitcnt lgkmcnt(0)
  145c: buffer_load_format_x v21, v21, s[4:7], 0 idxen
  1464: s_waitcnt vmcnt(0)
  1468: v_cmpx_ne_u32_e32 -1, v21
  146c: v_and_b32_e32 v21, 0x1ffe0000, v21                   ; 0x1ffe0000=f16(0,0.0078049)
  1474: v_add_nc_u32_e32 v20, 1, v20
  1478: v_cmp_ne_u32_e32 vcc, 0, v21
  147c: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_1480:
  1480: s_mov_b64 exec, s[26:27]
  1484: v_or_b32_e32 v21, v27, v24
  1488: s_mov_b64 s[26:27], exec
  148c: v_cmpx_lt_i32_e32 -1, v21
  1490: s_cbranch_execz 35                                   ; -> L_1520
  1494: v_cmp_gt_i32_e32 vcc, s24, v25
  1498: v_cmp_gt_i32_e64 s[0:1], s24, v24
  14a0: v_cmp_gt_i32_e64 s[2:3], s25, v22
  14a8: s_and_b64 s[0:1], vcc, s[0:1]
  14ac: s_and_b64 s[0:1], s[2:3], s[0:1]
  14b0: s_and_saveexec_b64 s[0:1], s[0:1]
  14b4: s_cbranch_execz 26                                   ; -> L_1520
  14b8: v_mul_lo_u32 v18, s24, v18
  14c0: v_mul_lo_u32 v21, s25, v25
  14c8: v_mul_lo_u32 v23, s25, v24
  14d0: s_mov_b64 s[2:3], exec
  14d4: v_mul_lo_u32 v18, v18, s24
  14dc: v_mul_lo_u32 v21, v21, s24
  14e4: v_add_nc_u32_e32 v23, v23, v22
  14e8: v_mul_lo_u32 v18, v18, s25
  14f0: v_add3_u32 v18, v23, v21, v18
  14f8: s_waitcnt lgkmcnt(0)
  14fc: buffer_load_format_x v18, v18, s[4:7], 0 idxen
  1504: s_waitcnt vmcnt(0)
  1508: v_cmpx_ne_u32_e32 -1, v18
  150c: v_and_b32_e32 v18, 0x1ffe0000, v18                   ; 0x1ffe0000=f16(0,0.0078049)
  1514: v_add_nc_u32_e32 v20, 1, v20
  1518: v_cmp_ne_u32_e32 vcc, 0, v18
  151c: v_add_co_ci_u32_e32 v19, vcc, 0, v19, vcc
L_1520:
  1520: s_mov_b64 exec, s[26:27]
  1524: v_cvt_f32_ubyte0_e32 v18, v20
  1528: v_cmp_eq_u32_e32 vcc, 0, v19
  152c: s_waitcnt lgkmcnt(0)
  1530: v_cmp_ne_u32_e64 s[4:5], v19, v20
  1538: v_cmp_le_f32_e64 s[0:1], 0x41000000, v18             ; 0x41000000=8f
  1544: v_cmp_gt_f32_e64 s[2:3], 0x41000000, v18             ; 0x41000000=8f
  1550: s_and_b64 s[0:1], vcc, s[0:1]
  1554: s_or_b64 s[0:1], s[2:3], s[0:1]
  1558: s_or_b64 s[0:1], s[4:5], s[0:1]
  155c: v_cndmask_b32_e64 v23, 0, -1, s[0:1]
L_1564:
  1564: s_mov_b64 exec, s[18:19]
  1568: v_cmp_eq_u32_e32 vcc, -1, v23
  156c: v_mov_b32_e32 v18, 0
  1570: s_xor_b64 s[0:1], vcc, -1
  1574: s_and_saveexec_b64 s[4:5], s[0:1]
  1578: s_cbranch_execz 17                                   ; -> L_15c0
  157c: v_cmp_le_f32_e32 vcc, v14, v17
  1580: v_cmp_le_f32_e64 s[2:3], v9, v10
  1588: v_cmp_le_f32_e64 s[0:1], v15, v16
  1590: v_mov_b32_e32 v18, 0
  1594: s_and_b64 s[2:3], vcc, s[2:3]
  1598: s_and_b64 s[0:1], s[2:3], s[0:1]
  159c: s_and_saveexec_b64 s[2:3], s[0:1]
  15a0: v_cmp_ge_f32_e32 vcc, v11, v8
  15a4: v_cmp_ge_f32_e64 s[0:1], v13, v12
  15ac: s_and_b64 s[0:1], vcc, s[0:1]
  15b0: v_cmp_ge_f32_e32 vcc, v6, v7
  15b4: s_and_b64 s[0:1], s[0:1], vcc
  15b8: v_cndmask_b32_e64 v18, 0, -1, s[0:1]
L_15c0:
  15c0: s_mov_b64 exec, s[4:5]
  15c4: v_cmp_eq_u32_e32 vcc, -1, v18
  15c8: v_cndmask_b32_e64 v18, 0, 1, vcc
L_15d0:
  15d0: v_mov_b32_e32 v6, 0x80
  15d8: s_and_b32 s0, s16, 0x20000
  15e0: s_cmp_lg_u32 s0, 0
  15e4: s_cbranch_scc0 0x35c                                 ; -> L_2358
  15e8: s_and_b32 s6, s16, 0xffff
  15f0: s_cmp_lg_u32 s6, 0
  15f4: s_cbranch_scc0 0x357                                 ; -> L_2354
  15f8: v_subrev_f32_e32 v6, s36, v4
  15fc: v_subrev_f32_e32 v7, s36, v3
  1600: v_subrev_f32_e32 v8, s36, v2
  1604: v_add_f32_e32 v9, s36, v4
  1608: v_add_f32_e32 v10, s36, v3
  160c: v_add_f32_e32 v11, s36, v2
  1610: v_mov_b32_e32 v12, 1
  1614: s_mov_b32 s16, 0
L_1618:
  1618: s_lshl_b32 s7, s16, 2
  161c: s_mov_b64 s[4:5], exec
  1620: s_lshl_b32 s0, s7, 4
  1624: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  162c: s_waitcnt lgkmcnt(0)
  1630: v_cmp_ge_f32_e64 vcc, s2, 0
  1638: v_cndmask_b32_e32 v13, v8, v11, vcc
  163c: v_cmp_ge_f32_e64 vcc, s1, 0
  1644: v_fma_f32 v15, s2, v13, s3
  164c: v_cndmask_b32_e32 v14, v7, v10, vcc
  1650: v_cmp_ge_f32_e64 vcc, s0, 0
  1658: v_fmac_f32_e32 v15, s1, v14
  165c: v_cndmask_b32_e32 v13, v6, v9, vcc
  1660: v_fmac_f32_e32 v15, s0, v13
  1664: v_mov_b32_e32 v13, 0
  1668: v_cmpx_lt_f32_e32 0, v15
  166c: s_cbranch_execz 22                                   ; -> L_16c8
  1670: s_or_b32 s0, s7, 1
  1674: s_lshl_b32 s0, s0, 4
  1678: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  1680: s_waitcnt lgkmcnt(0)
  1684: v_cmp_ge_f32_e64 vcc, s2, 0
  168c: v_cndmask_b32_e32 v13, v8, v11, vcc
  1690: v_cmp_ge_f32_e64 vcc, s1, 0
  1698: v_fma_f32 v13, s2, v13, s3
  16a0: v_cndmask_b32_e32 v14, v7, v10, vcc
  16a4: v_cmp_ge_f32_e64 vcc, s0, 0
  16ac: v_fmac_f32_e32 v13, s1, v14
  16b0: v_cndmask_b32_e32 v15, v6, v9, vcc
  16b4: v_fmac_f32_e32 v13, s0, v15
  16b8: v_cmp_lt_f32_e32 vcc, 0, v13
  16bc: v_cndmask_b32_e64 v13, 0, -1, vcc
  16c4: s_nop 0
L_16c8:
  16c8: s_mov_b64 exec, s[4:5]
  16cc: v_mov_b32_e32 v14, 0
  16d0: s_mov_b64 s[4:5], exec
  16d4: v_cmpx_eq_u32_e32 -1, v13
  16d8: s_cbranch_execz 23                                   ; -> L_1738
  16dc: s_nop 0
  16e0: s_or_b32 s0, s7, 2
  16e4: s_lshl_b32 s0, s0, 4
  16e8: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  16f0: s_waitcnt lgkmcnt(0)
  16f4: v_cmp_ge_f32_e64 vcc, s2, 0
  16fc: v_cndmask_b32_e32 v13, v8, v11, vcc
  1700: v_cmp_ge_f32_e64 vcc, s1, 0
  1708: v_fma_f32 v13, s2, v13, s3
  1710: v_cndmask_b32_e32 v14, v7, v10, vcc
  1714: v_cmp_ge_f32_e64 vcc, s0, 0
  171c: v_fmac_f32_e32 v13, s1, v14
  1720: v_cndmask_b32_e32 v15, v6, v9, vcc
  1724: v_fmac_f32_e32 v13, s0, v15
  1728: v_cmp_lt_f32_e32 vcc, 0, v13
  172c: v_cndmask_b32_e64 v14, 0, -1, vcc
  1734: s_nop 0
L_1738:
  1738: s_mov_b64 exec, s[4:5]
  173c: v_mov_b32_e32 v13, 0
  1740: s_mov_b64 s[4:5], exec
  1744: v_cmpx_eq_u32_e32 -1, v14
  1748: s_cbranch_execz 23                                   ; -> L_17a8
  174c: s_nop 0
  1750: s_or_b32 s0, s7, 3
  1754: s_lshl_b32 s0, s0, 4
  1758: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  1760: s_waitcnt lgkmcnt(0)
  1764: v_cmp_ge_f32_e64 vcc, s2, 0
  176c: v_cndmask_b32_e32 v13, v8, v11, vcc
  1770: v_cmp_ge_f32_e64 vcc, s1, 0
  1778: v_fma_f32 v13, s2, v13, s3
  1780: v_cndmask_b32_e32 v14, v7, v10, vcc
  1784: v_cmp_ge_f32_e64 vcc, s0, 0
  178c: v_fmac_f32_e32 v13, s1, v14
  1790: v_cndmask_b32_e32 v15, v6, v9, vcc
  1794: v_fmac_f32_e32 v13, s0, v15
  1798: v_cmp_lt_f32_e32 vcc, 0, v13
  179c: v_cndmask_b32_e64 v13, 0, -1, vcc
  17a4: s_nop 0
L_17a8:
  17a8: s_mov_b64 exec, s[4:5]
  17ac: v_cmp_eq_u32_e64 s[0:1], -1, v13
  17b4: v_cmp_ne_u32_e32 vcc, 0, v12
  17b8: s_add_i32 s16, s16, 1
  17bc: s_xor_b64 s[0:1], s[0:1], -1
  17c0: s_and_b64 s[0:1], vcc, s[0:1]
  17c4: s_cmp_eq_u32 s16, s6
  17c8: v_cndmask_b32_e64 v13, 0, -1, s[0:1]
  17d0: v_cndmask_b32_e64 v12, 0, 1, s[0:1]
  17d8: s_cbranch_scc0 -113                                  ; -> L_1618
  17dc: v_cmp_eq_u32_e32 vcc, -1, v13
  17e0: v_cndmask_b32_e64 v6, 0x80, 0, vcc
  17ec: s_branch 0x2da                                       ; -> L_2358
L_17f0:
  17f0: v_mov_b32_e32 v6, 0
  17f4: s_nop 0
L_17f8:
  17f8: s_buffer_load_dword s30, s[12:15], 0x6f0
  1800: v_mov_b32_e32 v7, 0
  1804: v_readfirstlane_b32 s0, v4
  1808: v_readfirstlane_b32 s1, v3
  180c: v_readfirstlane_b32 s2, v2
  1810: s_mov_b32 s31, s36
  1814: v_mov_b32_e32 v8, v7
  1818: v_mov_b32_e32 v9, v7
  181c: v_mov_b32_e32 v10, v7
  1820: v_mov_b32_e32 v11, v7
  1824: v_mov_b32_e32 v12, v7
  1828: v_mov_b32_e32 v13, v7
  182c: v_mov_b32_e32 v14, v7
  1830: s_mov_b64 s[16:17], exec
  1834: s_waitcnt lgkmcnt(0)
  1838: s_add_i32 s3, s30, 63
  183c: s_lshr_b32 s3, s3, 6
  1840: s_min_u32 s3, s3, 4
  1844: s_lshl_b32 s32, s3, 6
  1848: v_cmpx_gt_i32_e32 s32, v0
  184c: s_cbranch_execz 0x286                                ; -> L_2268
  1850: v_mov_b32_e32 v7, 0
  1854: v_mov_b32_e32 v15, s0
  1858: v_mov_b32_e32 v16, s1
  185c: v_mov_b32_e32 v17, s2
  1860: v_mul_legacy_f32_e32 v5, 0x3f5db3d0, v5              ; 0x3f5db3d0=0.866025f
  1868: v_cmp_ne_u32_e32 vcc, 0, v18
  186c: v_fmac_f32_e64 v15, 0x40400000, s31                  ; 0x40400000=3f
  1878: v_fmac_f32_e64 v16, 0x40400000, s31                  ; 0x40400000=3f
  1884: v_fmac_f32_e64 v17, 0x40400000, s31                  ; 0x40400000=3f
  1890: v_readfirstlane_b32 s37, v5
  1894: v_mov_b32_e32 v8, v7
  1898: v_mov_b32_e32 v9, v7
  189c: v_mov_b32_e32 v10, v7
  18a0: v_mov_b32_e32 v11, v7
  18a4: v_mov_b32_e32 v12, v7
  18a8: v_mov_b32_e32 v13, v7
  18ac: v_mov_b32_e32 v14, v7
  18b0: s_mov_b64 s[18:19], exec
  18b4: s_mov_b64 s[22:23], exec
  18b8: s_mov_b32 s38, 0
  18bc: s_xor_b64 s[24:25], vcc, -1
  18c0: s_branch 3                                           ; -> L_18d0
  18c4: s_nop 0
L_18c8:
  18c8: s_and_b64 exec, s[0:1], s[22:23]
  18cc: s_add_i32 s38, s38, 2
L_18d0:
  18d0: s_load_dwordx4 s[4:7], s[20:21], 32
  18d8: v_lshlrev_b32_e32 v5, 1, v0
  18dc: v_mov_b32_e32 v22, 0
  18e0: s_mov_b64 s[0:1], exec
  18e4: s_waitcnt lgkmcnt(0)
  18e8: buffer_load_format_xyzw v[18:21], v5, s[4:7], 0 idxen
  18f0: v_cmpx_gt_u32_e32 s30, v0
  18f4: s_cbranch_execz 24                                   ; -> L_1958
  18f8: v_mul_legacy_f32_e64 v22, s31, 4.0
  1900: s_waitcnt vmcnt(0)
  1904: v_sub_f32_e32 v23, v16, v19
  1908: v_sub_f32_e32 v24, v15, v18
  190c: v_sub_f32_e32 v25, v17, v20
  1910: v_sub_f32_e64 v23, |v23|, v22
  1918: v_sub_f32_e64 v24, |v24|, v22
  1920: v_sub_f32_e64 v22, |v25|, v22
  1928: v_max_f32_e32 v23, 0, v23
  192c: v_max_f32_e32 v24, 0, v24
  1930: v_max_f32_e32 v22, 0, v22
  1934: v_mul_legacy_f32_e32 v23, v23, v23
  1938: v_fmac_f32_e32 v23, v24, v24
  193c: v_mul_legacy_f32_e64 v24, |v21|, |v21|
  1944: v_fmac_f32_e32 v23, v22, v22
  1948: v_cmp_le_f32_e32 vcc, v23, v24
  194c: v_cndmask_b32_e64 v22, 0, -1, vcc
  1954: s_nop 0
L_1958:
  1958: s_mov_b64 exec, s[0:1]
  195c: v_cmp_eq_u32_e32 vcc, -1, v22
  1960: s_waitcnt vmcnt(0)
  1964: v_cmp_gt_f32_e64 s[0:1], 0, v21
  196c: v_cndmask_b32_e64 v22, 0, 1, vcc
  1974: s_and_b64 s[0:1], s[0:1], vcc
  1978: s_and_saveexec_b64 s[8:9], s[0:1]
  197c: s_cbranch_execz 38                                   ; -> L_1a18
  1980: v_or_b32_e32 v5, 1, v5
  1984: v_mul_legacy_f32_e64 v26, 0x40ddb3d0, s31            ; 0x40ddb3d0=6.9282f
  1990: buffer_load_format_xyzw v[22:25], v5, s[4:7], 0 idxen
  1998: v_sub_f32_e32 v5, v15, v18
  199c: v_sub_f32_e32 v18, v16, v19
  19a0: v_sub_f32_e32 v19, v17, v20
  19a4: v_mul_legacy_f32_e32 v20, v18, v18
  19a8: v_fmac_f32_e32 v20, v5, v5
  19ac: v_fmac_f32_e32 v20, v19, v19
  19b0: s_waitcnt vmcnt(0)
  19b4: v_mul_legacy_f32_e32 v18, v18, v23
  19b8: v_fmac_f32_e32 v18, v5, v22
  19bc: v_fmac_f32_e32 v18, v19, v24
  19c0: v_fma_f32 v19, -v25, v25, 1.0
  19c8: v_fmac_f32_e64 v20, -v18, v18
  19d0: v_sqrt_f32_e32 v19, v19
  19d4: v_cmp_gt_f32_e64 s[2:3], -v26, v18
  19dc: v_sqrt_f32_e32 v22, v20
  19e0: v_mul_legacy_f32_e32 v19, v19, v18
  19e4: v_fma_f32 v5, v22, v25, -v19
  19ec: v_cmp_gt_f32_e32 vcc, v5, v26
  19f0: v_add_f32_e64 v5, |v21|, v26
  19f8: v_cmp_gt_f32_e64 s[0:1], v18, v5
  1a00: s_or_b64 s[0:1], s[0:1], vcc
  1a04: s_or_b64 s[0:1], s[2:3], s[0:1]
  1a08: v_cndmask_b32_e64 v5, 0, 1, s[0:1]
  1a10: v_xor_b32_e32 v22, 1, v5
  1a14: s_nop 0
L_1a18:
  1a18: s_mov_b64 exec, s[8:9]
  1a1c: v_cmp_ne_u32_e64 s[26:27], 0, v22
  1a24: s_mov_b32 s39, 0
  1a28: s_mov_b32 s40, s26
  1a2c: s_branch 2                                           ; -> L_1a38
L_1a30:
  1a30: s_cmp_lg_u32 s39, 3
  1a34: s_cselect_b32 s40, s27, 0
L_1a38:
  1a38: v_mov_b32_e32 v5, 0
  1a3c: s_add_i32 s26, s39, s38
  1a40: s_cmp_lg_u32 s40, 0
  1a44: s_cbranch_scc1 4                                     ; -> L_1a58
  1a48: s_branch 0x1dd                                       ; -> L_21c0
  1a4c: s_nop 0
L_1a50:
  1a50: s_mov_b32 s40, s0
  1a54: s_nop 0
L_1a58:
  1a58: s_load_dwordx4 s[4:7], s[20:21], null
  1a60: s_lshl_b32 s1, s26, 5
  1a64: s_ff1_i32_b32 s0, s40
  1a68: v_mov_b32_e32 v18, 0
  1a6c: s_add_i32 s1, s0, s1
  1a70: s_and_b32 s0, s0, 31
  1a74: s_lshl_b32 s34, s1, 9
  1a78: s_lshl_b32 s33, 1, s0
  1a7c: s_or_b32 s1, s34, 20
  1a80: s_waitcnt lgkmcnt(0)
  1a84: s_buffer_load_dwordx4 s[8:11], s[4:7], s1
  1a8c: s_waitcnt lgkmcnt(0)
  1a90: s_and_b32 s1, s9, 0x200000
  1a98: s_cmp_eq_u32 s1, 0
  1a9c: s_cselect_b64 s[0:1], exec, 0
  1aa0: s_or_b64 s[0:1], s[24:25], s[0:1]
  1aa4: s_and_saveexec_b64 s[28:29], s[0:1]
  1aa8: s_cbranch_execz 0x1bd                                ; -> L_21a0
  1aac: s_nop 0
  1ab0: v_fma_mix_f32 v18, s8, s8, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  1ab8: s_buffer_load_dwordx4 s[12:15], s[4:7], s34
  1ac0: s_and_b32 s0, s9, -2.0
  1ac4: v_fma_mix_f32 v18, s8, s8, v18 op_sel_hi:[1,1,0]
  1acc: v_fma_mix_f32 v18, s9, s9, v18 op_sel_hi:[1,1,0]
  1ad4: v_rsq_f32_e32 v18, v18
  1ad8: v_fma_mix_f32 v19, v18, s8, 0 op_sel_hi:[0,1,0]
  1ae0: v_readfirstlane_b32 s41, v19
  1ae4: v_fma_mix_f32 v19, v18, s8, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  1aec: v_fma_mix_f32 v18, v18, s9, 0 op_sel_hi:[0,1,0]
  1af4: s_waitcnt lgkmcnt(0)
  1af8: s_lshr_b32 s8, s15, 16
  1afc: s_cmp_eq_u32 s0, 0x80000000                          ; 0x80000000=-0f
  1b04: v_readfirstlane_b32 s43, v19
  1b08: v_readfirstlane_b32 s42, v18
  1b0c: s_cbranch_scc0 24                                    ; -> L_1b70
  1b10: s_add_i32 s1, s34, 44
  1b14: v_subrev_f32_e32 v18, s13, v3
  1b18: s_buffer_load_dword s1, s[4:7], s1
  1b20: v_subrev_f32_e32 v19, s12, v4
  1b24: v_subrev_f32_e32 v20, s14, v2
  1b28: v_mul_legacy_f32_e32 v18, s43, v18
  1b2c: v_fmac_f32_e32 v18, s41, v19
  1b30: v_fmac_f32_e32 v18, s42, v20
  1b34: s_waitcnt lgkmcnt(0)
  1b38: v_fma_mix_f32 v19, s1, 0.5, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1b40: v_fma_mix_f32 v20, s1, -0.5, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1b48: v_med3_f32 v18, v18, v20, v19
  1b50: v_fma_f32 v24, v18, s41, s12
  1b58: v_fma_f32 v26, v18, s43, s13
  1b60: v_fma_f32 v25, v18, s42, s14
  1b68: s_branch 5                                           ; -> L_1b80
  1b6c: s_nop 0
L_1b70:
  1b70: v_mov_b32_e32 v24, s12
  1b74: v_mov_b32_e32 v26, s13
  1b78: v_mov_b32_e32 v25, s14
  1b7c: s_nop 0
L_1b80:
  1b80: v_subrev_f32_e32 v18, s36, v4
  1b84: v_subrev_f32_e32 v19, s36, v3
  1b88: v_subrev_f32_e32 v20, s36, v2
  1b8c: v_add_f32_e32 v21, s36, v4
  1b90: v_add_f32_e32 v22, s36, v3
  1b94: v_add_f32_e32 v23, s36, v2
  1b98: v_subrev_f32_e32 v18, s12, v18
  1b9c: v_subrev_f32_e32 v19, s13, v19
  1ba0: v_subrev_f32_e32 v20, s14, v20
  1ba4: v_subrev_f32_e32 v21, s12, v21
  1ba8: v_subrev_f32_e32 v22, s13, v22
  1bac: v_subrev_f32_e32 v23, s14, v23
  1bb0: v_mov_b32_e32 v27, 1
  1bb4: s_cmp_eq_u32 s0, 2.0
  1bb8: s_cbranch_scc0 0x119                                 ; -> L_2020
  1bbc: s_nop 0
  1bc0: v_cvt_f32_f16_e32 v27, s10
  1bc4: v_subrev_f32_e32 v28, s13, v3
  1bc8: v_subrev_f32_e32 v29, s12, v4
  1bcc: v_fma_mix_f32 v33, s8, 1.0, s37 op_sel_hi:[1,0,0]
  1bd4: v_rcp_f32_e32 v27, v27
  1bd8: v_mul_legacy_f32_e32 v30, s43, v28
  1bdc: v_mul_legacy_f32_e32 v31, v28, v28
  1be0: v_fmac_f32_e32 v30, s41, v29
  1be4: v_fmac_f32_e32 v31, v29, v29
  1be8: v_fma_mix_f32 v27, -s10, v27, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1bf0: v_readfirstlane_b32 s0, v27
  1bf4: v_subrev_f32_e32 v27, s14, v2
  1bf8: v_fma_f32 v32, -s0, s0, 1.0
  1c00: v_fmac_f32_e32 v30, s42, v27
  1c04: v_fmac_f32_e32 v31, v27, v27
  1c08: v_readfirstlane_b32 s10, v32
  1c0c: v_cmp_le_f32_e32 vcc, v30, v33
  1c10: v_fmac_f32_e64 v31, -v30, v30
  1c18: v_cmp_le_f32_e64 s[2:3], -s37, v30
  1c20: v_sqrt_f32_e32 v32, s10
  1c24: v_sqrt_f32_e32 v31, v31
  1c28: v_mul_legacy_f32_e32 v32, v32, v30
  1c2c: v_fma_f32 v31, v31, s0, -v32
  1c34: v_cmp_ge_f32_e64 s[0:1], s37, v31
  1c3c: v_mov_b32_e32 v31, 0
  1c40: s_and_b64 s[0:1], vcc, s[0:1]
  1c44: s_and_b64 s[0:1], s[2:3], s[0:1]
  1c48: s_and_saveexec_b64 s[0:1], s[0:1]
  1c4c: s_nop 0
  1c50: v_cmp_ge_f32_e64 vcc, s43, 0
  1c58: v_cndmask_b32_e32 v31, v19, v22, vcc
  1c5c: v_cmp_ge_f32_e64 vcc, s41, 0
  1c64: v_mul_legacy_f32_e32 v31, s43, v31
  1c68: v_cndmask_b32_e32 v32, v18, v21, vcc
  1c6c: v_cmp_ge_f32_e64 vcc, s42, 0
  1c74: v_fmac_f32_e32 v31, s41, v32
  1c78: v_cndmask_b32_e32 v33, v20, v23, vcc
  1c7c: v_fmac_f32_e32 v31, s42, v33
  1c80: v_cmp_lt_f32_e32 vcc, 0, v31
  1c84: v_cndmask_b32_e64 v31, 0, -1, vcc
  1c8c: s_nop 0
  1c90: s_mov_b64 exec, s[0:1]
  1c94: v_mov_b32_e32 v32, 0
  1c98: s_mov_b64 s[0:1], exec
  1c9c: v_cmpx_eq_u32_e32 -1, v31
  1ca0: s_cbranch_execz 37                                   ; -> L_1d38
  1ca4: s_nop 0
  1ca8: v_fma_mix_f32 v31, s8, s8, 0 op_sel_hi:[1,1,0]
  1cb0: v_sub_f32_e32 v32, s12, v4
  1cb4: v_mul_legacy_f32_e32 v31, s10, v31
  1cb8: v_readfirstlane_b32 s2, v31
  1cbc: v_sub_f32_e32 v31, s13, v3
  1cc0: v_mul_legacy_f32_e32 v31, s43, v31
  1cc4: v_fmac_f32_e32 v31, s41, v32
  1cc8: v_sub_f32_e32 v32, s14, v2
  1ccc: v_fmac_f32_e32 v31, s42, v32
  1cd0: v_fma_f32 v33, s43, v31, v28
  1cd8: v_fma_f32 v32, s41, v31, v29
  1ce0: v_fma_f32 v31, s42, v31, v27
  1ce8: v_sub_f32_e64 v33, |v33|, s36
  1cf0: v_sub_f32_e64 v32, |v32|, s36
  1cf8: v_sub_f32_e64 v31, |v31|, s36
  1d00: v_max_f32_e32 v33, 0, v33
  1d04: v_max_f32_e32 v32, 0, v32
  1d08: v_max_f32_e32 v31, 0, v31
  1d0c: v_mul_legacy_f32_e32 v34, v33, v33
  1d10: v_mul_legacy_f32_e32 v33, s43, v33
  1d14: v_fmac_f32_e32 v34, v32, v32
  1d18: v_fmac_f32_e32 v33, s41, v32
  1d1c: v_fmac_f32_e32 v34, v31, v31
  1d20: v_fmac_f32_e32 v33, s42, v31
  1d24: v_fmac_f32_e64 v34, -v33, v33
  1d2c: v_cmp_ge_f32_e32 vcc, s2, v34
  1d30: v_cndmask_b32_e64 v32, 0, -1, vcc
L_1d38:
  1d38: s_mov_b64 exec, s[0:1]
  1d3c: v_mov_b32_e32 v31, 0
  1d40: s_mov_b64 s[0:1], exec
  1d44: v_cmpx_eq_u32_e32 -1, v32
  1d48: s_cbranch_execz 0xb1                                 ; -> L_2010
  1d4c: s_nop 0
  1d50: v_fmac_f32_e64 v28, -v30, s43
  1d58: v_fmac_f32_e64 v29, -v30, s41
  1d60: v_fmac_f32_e64 v27, -v30, s42
  1d68: s_add_i32 s2, s34, 92
  1d70: v_mul_legacy_f32_e32 v31, v28, v28
  1d74: s_buffer_load_dword s15, s[4:7], s2
  1d7c: s_add_i32 s2, s34, 68
  1d84: s_buffer_load_dword s2, s[4:7], s2
  1d8c: v_fmac_f32_e32 v31, v29, v29
  1d90: v_fmac_f32_e32 v31, v27, v27
  1d94: v_sqrt_f32_e32 v30, v31
  1d98: v_rsq_f32_e32 v31, v31
  1d9c: s_waitcnt lgkmcnt(0)
  1da0: s_lshr_b32 s35, s15, 16
  1da4: v_fma_mix_f32 v35, s2, 1.0, -s2 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  1dac: v_min_f32_e32 v30, s37, v30
  1db0: v_readfirstlane_b32 s44, v35
  1db4: v_mul_legacy_f32_e32 v28, v31, v28
  1db8: v_mul_legacy_f32_e32 v29, v31, v29
  1dbc: v_mul_legacy_f32_e32 v27, v31, v27
  1dc0: v_fma_f32 v28, v30, -v28, v3
  1dc8: v_fma_f32 v29, v30, -v29, v4
  1dd0: v_fma_f32 v27, v30, -v27, v2
  1dd8: v_subrev_f32_e32 v31, s13, v28
  1ddc: v_subrev_f32_e32 v30, s12, v29
  1de0: v_subrev_f32_e32 v33, s14, v27
  1de4: v_mul_legacy_f32_e32 v32, s43, v31
  1de8: v_fmac_f32_e32 v32, s41, v30
  1dec: v_fmac_f32_e32 v32, s42, v33
  1df0: v_fmac_f32_e64 v31, -v32, s43
  1df8: v_fma_mix_f32 v34, v32, 1.0, -s15 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  1e00: v_fmac_f32_e64 v30, -v32, s41
  1e08: v_fmac_f32_e64 v33, -v32, s42
  1e10: v_mov_b32_e32 v32, 0x40400000                        ; 0x40400000=3f
  1e18: v_mul_legacy_f32_e32 v31, v31, v31
  1e1c: v_max_f32_e32 v34, 0, v34
  1e20: v_fmac_f32_e32 v31, v30, v30
  1e24: v_fma_mix_f32 v30, v34, s15, 0 op_sel_hi:[0,1,0] clamp
  1e2c: v_fmac_f32_e32 v31, v33, v33
  1e30: v_mul_legacy_f32_e32 v33, v30, v30
  1e34: v_mac_f32_e32 v32, -2.0, v30
  1e38: v_sqrt_f32_e32 v31, v31
  1e3c: v_mul_legacy_f32_e32 v30, s44, v33
  1e40: v_fma_mix_f32 v30, v30, v32, s2 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  1e48: s_lshr_b32 s2, s2, 16
  1e4c: v_mul_legacy_f32_e64 v30, v30, v31 clamp
  1e54: v_fma_f32 v31, v30, -2.0, 0x40400000                 ; 0x40400000=3f
  1e60: v_mul_legacy_f32_e32 v30, v30, v30
  1e64: v_fma_f32 v32, -v30, v31, 1.0
  1e6c: v_cvt_f32_f16_e32 v30, s2
  1e70: v_mov_b32_e32 v31, -1
  1e74: s_mov_b64 s[2:3], exec
  1e78: v_cmpx_ge_f32_e32 0, v32
  1e7c: s_cbranch_execz 0x64                                 ; -> L_2010
  1e80: v_mov_b32_e32 v32, s13
  1e84: v_mov_b32_e32 v31, s12
  1e88: v_mov_b32_e32 v33, s14
  1e8c: s_mov_b64 s[10:11], exec
  1e90: v_fma_f32 v32, s43, s37, -v32
  1e98: v_fma_f32 v31, s41, s37, -v31
  1ea0: v_fma_f32 v33, s42, s37, -v33
  1ea8: v_add_f32_e32 v32, v32, v28
  1eac: v_add_f32_e32 v31, v31, v29
  1eb0: v_add_f32_e32 v33, v33, v27
  1eb4: v_mul_legacy_f32_e32 v34, s43, v32
  1eb8: v_fmac_f32_e32 v34, s41, v31
  1ebc: v_fmac_f32_e32 v34, s42, v33
  1ec0: v_fmac_f32_e64 v32, -v34, s43
  1ec8: v_fmac_f32_e64 v31, -v34, s41
  1ed0: v_fmac_f32_e64 v33, -v34, s42
  1ed8: v_mul_legacy_f32_e32 v32, v32, v32
  1edc: v_fmac_f32_e32 v32, v31, v31
  1ee0: v_fmac_f32_e32 v32, v33, v33
  1ee4: v_mov_b32_e32 v33, 0x40400000                        ; 0x40400000=3f
  1eec: v_sqrt_f32_e32 v31, v32
  1ef0: v_fma_mix_f32 v32, v34, 1.0, -s35 op_sel_hi:[0,0,1]
  1ef8: v_max_f32_e32 v32, 0, v32
  1efc: v_fma_mix_f32 v32, s15, v32, 0 op_sel_hi:[1,0,0] clamp
  1f04: v_mac_f32_e32 v33, -2.0, v32
  1f08: v_mul_legacy_f32_e32 v32, v32, v32
  1f0c: v_mul_legacy_f32_e32 v32, s44, v32
  1f10: v_fma_f32 v32, v32, v33, v30
  1f18: v_mul_legacy_f32_e64 v31, v32, v31 clamp
  1f20: v_mul_legacy_f32_e32 v32, v31, v31
  1f24: v_fma_f32 v31, v31, -2.0, 0x40400000                 ; 0x40400000=3f
  1f30: v_fma_f32 v32, -v32, v31, 1.0
  1f38: v_mul_legacy_f32_e64 v31, s37, s41
  1f40: v_readfirstlane_b32 s45, v31
  1f44: v_mul_legacy_f32_e64 v31, s37, s43
  1f4c: v_readfirstlane_b32 s47, v31
  1f50: v_mul_legacy_f32_e64 v31, s37, s42
  1f58: v_readfirstlane_b32 s46, v31
  1f5c: v_mov_b32_e32 v31, -1
  1f60: v_cmpx_ge_f32_e32 0, v32
  1f64: s_cbranch_execz 42                                   ; -> L_2010
  1f68: v_subrev_f32_e32 v28, s47, v28
  1f6c: v_subrev_f32_e32 v29, s45, v29
  1f70: v_subrev_f32_e32 v27, s46, v27
  1f74: v_subrev_f32_e32 v28, s13, v28
  1f78: v_subrev_f32_e32 v29, s12, v29
  1f7c: v_subrev_f32_e32 v27, s14, v27
  1f80: v_mul_legacy_f32_e32 v31, s43, v28
  1f84: v_fmac_f32_e32 v31, s41, v29
  1f88: v_fmac_f32_e32 v31, s42, v27
  1f8c: v_fmac_f32_e64 v28, -v31, s43
  1f94: v_fma_mix_f32 v32, v31, 1.0, -s35 op_sel_hi:[0,0,1]
  1f9c: v_fmac_f32_e64 v29, -v31, s41
  1fa4: v_fmac_f32_e64 v27, -v31, s42
  1fac: v_mov_b32_e32 v31, 0x40400000                        ; 0x40400000=3f
  1fb4: v_mul_legacy_f32_e32 v28, v28, v28
  1fb8: v_max_f32_e32 v32, 0, v32
  1fbc: v_fmac_f32_e32 v28, v29, v29
  1fc0: v_fma_mix_f32 v29, s15, v32, 0 op_sel_hi:[1,0,0] clamp
  1fc8: v_fmac_f32_e32 v28, v27, v27
  1fcc: v_mul_legacy_f32_e32 v27, v29, v29
  1fd0: v_mac_f32_e32 v31, -2.0, v29
  1fd4: v_sqrt_f32_e32 v28, v28
  1fd8: v_mul_legacy_f32_e32 v27, s44, v27
  1fdc: v_fmac_f32_e32 v30, v27, v31
  1fe0: v_mul_legacy_f32_e64 v27, v30, v28 clamp
  1fe8: v_mul_legacy_f32_e32 v28, v27, v27
  1fec: v_fma_f32 v27, v27, -2.0, 0x40400000                 ; 0x40400000=3f
  1ff8: v_fma_f32 v27, -v28, v27, 1.0
  2000: v_cmp_lt_f32_e32 vcc, 0, v27
  2004: v_cndmask_b32_e64 v31, 0, -1, vcc
  200c: s_nop 0
L_2010:
  2010: s_mov_b64 exec, s[0:1]
  2014: v_cmp_eq_u32_e32 vcc, -1, v31
  2018: v_cndmask_b32_e64 v27, 0, 1, vcc
L_2020:
  2020: v_mov_b32_e32 v28, 0
  2024: s_mov_b64 s[0:1], exec
  2028: v_cmpx_ne_u32_e32 0, v27
  202c: s_cbranch_execz 20                                   ; -> L_2080
  2030: v_sub_f32_e32 v26, v3, v26
  2034: v_sub_f32_e32 v24, v4, v24
  2038: v_sub_f32_e32 v25, v2, v25
  203c: v_sub_f32_e64 v26, |v26|, s36
  2044: v_sub_f32_e64 v24, |v24|, s36
  204c: v_sub_f32_e64 v25, |v25|, s36
  2054: v_max_f32_e32 v26, 0, v26
  2058: v_max_f32_e32 v24, 0, v24
  205c: v_max_f32_e32 v25, 0, v25
  2060: v_mul_legacy_f32_e32 v26, v26, v26
  2064: v_fmac_f32_e32 v26, v24, v24
  2068: v_fma_mix_f32 v24, s8, s8, 0 op_sel_hi:[1,1,0]
  2070: v_fmac_f32_e32 v26, v25, v25
  2074: v_cmp_le_f32_e32 vcc, v26, v24
  2078: v_cndmask_b32_e64 v28, 0, -1, vcc
L_2080:
  2080: s_mov_b64 exec, s[0:1]
  2084: s_lshr_b32 s0, s9, 24
  2088: v_cmp_eq_u32_e32 vcc, -1, v28
  208c: s_and_b32 s0, 1, s0
  2090: s_cmp_eq_u32 s0, 1
  2094: v_cndmask_b32_e64 v24, 0, 1, vcc
  209c: s_cselect_b64 s[0:1], exec, 0
  20a0: s_and_b64 s[0:1], vcc, s[0:1]
  20a4: s_and_saveexec_b64 s[10:11], s[0:1]
  20a8: s_cbranch_execz 57                                   ; -> L_2190
  20ac: s_nop 0
  20b0: s_lshr_b32 s0, s9, 27
  20b4: v_mov_b32_e32 v24, 1
  20b8: s_and_b32 s0, 1, s0
  20bc: s_cmp_eq_u32 s0, 1
  20c0: s_cselect_b64 s[8:9], exec, 0
  20c4: s_add_i32 s0, s34, 60
  20c8: s_buffer_load_dword s0, s[4:7], s0
  20d0: s_waitcnt lgkmcnt(0)
  20d4: s_cmp_gt_u32 s0, 0xffffff
  20dc: s_cbranch_scc0 34                                    ; -> L_2168
  20e0: v_mov_b32_e32 v24, 1
  20e4: s_lshr_b32 s14, s0, 24
  20e8: s_mov_b32 s15, 0
  20ec: s_nop 0
L_20f0:
  20f0: s_lshl_b32 s0, s15, 5
  20f4: s_add_i32 s15, s15, 1
  20f8: s_addk_i32 s0, 0x90
  20fc: s_add_i32 s0, s34, s0
  2100: s_buffer_load_dwordx4 s[0:3], s[4:7], s0
  2108: s_waitcnt lgkmcnt(0)
  210c: v_cmp_ge_f32_e64 s[12:13], s0, 0
  2114: s_xor_b64 vcc, s[12:13], s[8:9]
  2118: v_cmp_ge_f32_e64 s[12:13], s1, 0
  2120: v_cndmask_b32_e32 v25, v18, v21, vcc
  2124: s_xor_b64 vcc, s[12:13], s[8:9]
  2128: v_cmp_ge_f32_e64 s[12:13], s2, 0
  2130: v_cndmask_b32_e32 v26, v19, v22, vcc
  2134: s_xor_b64 vcc, s[12:13], s[8:9]
  2138: s_cmp_ge_u32 s15, s14
  213c: v_cndmask_b32_e32 v27, v20, v23, vcc
  2140: v_fma_f32 v27, s2, v27, s3
  2148: v_fmac_f32_e32 v27, s1, v26
  214c: v_fmac_f32_e32 v27, s0, v25
  2150: v_cmp_lt_f32_e32 vcc, 0, v27
  2154: v_cndmask_b32_e64 v25, 0, 1, vcc
  215c: v_and_b32_e32 v24, v25, v24
  2160: s_cbranch_scc0 -29                                   ; -> L_20f0
  2164: s_nop 0
L_2168:
  2168: v_cmp_eq_u32_e32 vcc, 0, v24
  216c: v_cndmask_b32_e64 v18, 0, 1, vcc
  2174: v_cmp_ne_u32_e32 vcc, 0, v24
  2178: v_cndmask_b32_e64 v19, 0, 1, vcc
  2180: v_cndmask_b32_e64 v18, v19, v18, s[8:9]
  2188: v_and_b32_e32 v24, 1, v18
  218c: s_nop 0
L_2190:
  2190: s_mov_b64 exec, s[10:11]
  2194: v_cmp_ne_u32_e32 vcc, 0, v24
  2198: v_cndmask_b32_e64 v18, 0, -1, vcc
L_21a0:
  21a0: s_mov_b64 exec, s[28:29]
  21a4: v_cmp_eq_u32_e32 vcc, -1, v18
  21a8: s_xor_b32 s0, s33, s40
  21ac: s_cmp_eq_u32 s40, s33
  21b0: v_cndmask_b32_e64 v18, 0, s33, vcc
  21b8: v_or_b32_e32 v5, v5, v18
  21bc: s_cbranch_scc0 -476                                  ; -> L_1a50
L_21c0:
  21c0: s_cmp_eq_u32 s26, 0
  21c4: s_cselect_b64 s[0:1], exec, 0
  21c8: s_cmp_eq_u32 s26, 1
  21cc: v_cndmask_b32_e64 v14, v14, v5, s[0:1]
  21d4: s_cselect_b64 s[2:3], exec, 0
  21d8: s_cmp_eq_u32 s26, 2
  21dc: v_cndmask_b32_e64 v13, v13, v5, s[2:3]
  21e4: s_cselect_b64 s[4:5], exec, 0
  21e8: s_cmp_eq_u32 s26, 3
  21ec: v_cndmask_b32_e64 v12, v12, v5, s[4:5]
  21f4: s_cselect_b64 s[6:7], exec, 0
  21f8: s_cmp_eq_u32 s26, 4
  21fc: v_cndmask_b32_e64 v11, v11, v5, s[6:7]
  2204: s_cselect_b64 s[8:9], exec, 0
  2208: s_cmp_eq_u32 s26, 5
  220c: v_cndmask_b32_e64 v7, v7, v5, s[8:9]
  2214: s_cselect_b64 s[10:11], exec, 0
  2218: s_cmp_eq_u32 s26, 6
  221c: v_cndmask_b32_e64 v8, v8, v5, s[10:11]
  2224: s_cselect_b64 s[12:13], exec, 0
  2228: s_cmp_eq_u32 s26, 7
  222c: v_cndmask_b32_e64 v9, v9, v5, s[12:13]
  2234: s_cselect_b64 s[14:15], exec, 0
  2238: s_add_i32 s39, s39, 1
  223c: v_cndmask_b32_e64 v10, v10, v5, s[14:15]
  2244: s_cmp_eq_u32 s39, 2
  2248: s_cbranch_scc0 -519                                  ; -> L_1a30
  224c: s_nop 0
  2250: v_add_nc_u32_e32 v0, 64, v0
  2254: s_mov_b64 s[0:1], exec
  2258: v_cmpx_le_i32_e32 s32, v0
  225c: s_nop 0
  2260: s_andn2_b64 s[22:23], s[22:23], exec
  2264: s_cbranch_scc1 -616                                  ; -> L_18c8
L_2268:
  2268: s_mov_b64 exec, s[16:17]
  226c: s_add_i32 s30, s30, 31
  2270: v_lshlrev_b32_e32 v0, 8, v14
  2274: s_lshr_b32 s0, s30, 5
  2278: s_min_u32 s4, s0, 8
  227c: s_load_dwordx4 s[0:3], s[20:21], 64
  2284: s_add_i32 s4, s4, 1
  2288: s_min_i32 s6, s4, 8
  228c: s_cmp_gt_i32 s6, 1
  2290: s_cbranch_scc0 0x307                                 ; -> L_2eb0
  2294: s_mov_b32 s8, 1
L_2298:
  2298: s_cmp_eq_u32 s8, 2
  229c: v_mov_b32_e32 v15, v14
  22a0: s_cselect_b64 s[4:5], exec, 0
  22a4: s_cmp_eq_u32 s8, 3
  22a8: v_cndmask_b32_e64 v2, v13, v12, s[4:5]
  22b0: s_cselect_b64 s[4:5], exec, 0
  22b4: s_cmp_eq_u32 s8, 4
  22b8: v_cndmask_b32_e64 v2, v2, v11, s[4:5]
  22c0: s_cselect_b64 s[4:5], exec, 0
  22c4: s_cmp_eq_u32 s8, 5
  22c8: v_cndmask_b32_e64 v3, v2, v7, s[4:5]
  22d0: s_cselect_b64 s[4:5], exec, 0
  22d4: s_cmp_eq_u32 s8, 6
  22d8: v_cndmask_b32_e64 v3, v3, v8, s[4:5]
  22e0: s_cselect_b64 s[4:5], exec, 0
  22e4: s_cmp_eq_u32 s8, 7
  22e8: v_cndmask_b32_e64 v3, v3, v9, s[4:5]
  22f0: s_cselect_b64 s[4:5], exec, 0
  22f4: v_cndmask_b32_e64 v14, v3, v10, s[4:5]
  22fc: s_mov_b64 s[4:5], exec
  2300: v_alignbyte_b32 v2, v14, v15, 3
  2308: v_cmpx_ne_u32_e32 0, v2
  230c: s_cbranch_execz 12                                   ; -> L_2340
  2310: s_add_i32 s7, s8, -1
  2314: v_mov_b32_e32 v5, v2
  2318: s_and_b32 s7, s7, 31
  231c: v_mov_b32_e32 v4, v2
  2320: v_lshl_or_b32 v6, 1, s7, v6
  2328: v_mov_b32_e32 v3, v2
  232c: v_add_nc_u32_e32 v15, s8, v1
  2330: s_waitcnt lgkmcnt(0)
  2334: buffer_store_format_xyzw v[2:5], v15, s[0:3], 0 idxen
  233c: s_nop 0
L_2340:
  2340: s_mov_b64 exec, s[4:5]
  2344: s_add_i32 s8, s8, 1
  2348: s_cmp_ge_i32 s8, s6
  234c: s_cbranch_scc0 -46                                   ; -> L_2298
  2350: s_branch 0x2d7                                       ; -> L_2eb0
L_2354:
  2354: v_mov_b32_e32 v6, 0
L_2358:
  2358: s_buffer_load_dword s30, s[12:15], 0x6f0
  2360: v_mov_b32_e32 v7, 0
  2364: v_readfirstlane_b32 s0, v4
  2368: v_readfirstlane_b32 s1, v3
  236c: v_readfirstlane_b32 s2, v2
  2370: s_mov_b32 s31, s36
  2374: v_mov_b32_e32 v8, v7
  2378: v_mov_b32_e32 v9, v7
  237c: v_mov_b32_e32 v10, v7
  2380: v_mov_b32_e32 v11, v7
  2384: v_mov_b32_e32 v12, v7
  2388: v_mov_b32_e32 v13, v7
  238c: v_mov_b32_e32 v14, v7
  2390: s_mov_b64 s[16:17], exec
  2394: s_waitcnt lgkmcnt(0)
  2398: s_add_i32 s3, s30, 63
  239c: s_lshr_b32 s3, s3, 6
  23a0: s_min_u32 s3, s3, 4
  23a4: s_lshl_b32 s32, s3, 6
  23a8: v_cmpx_gt_i32_e32 s32, v0
  23ac: s_cbranch_execz 0x286                                ; -> L_2dc8
  23b0: v_mov_b32_e32 v7, 0
  23b4: v_mov_b32_e32 v15, s0
  23b8: v_mov_b32_e32 v16, s1
  23bc: v_mov_b32_e32 v17, s2
  23c0: v_mul_legacy_f32_e32 v5, 0x3f5db3d0, v5              ; 0x3f5db3d0=0.866025f
  23c8: v_cmp_ne_u32_e32 vcc, 0, v18
  23cc: v_fmac_f32_e64 v15, 0x40400000, s31                  ; 0x40400000=3f
  23d8: v_fmac_f32_e64 v16, 0x40400000, s31                  ; 0x40400000=3f
  23e4: v_fmac_f32_e64 v17, 0x40400000, s31                  ; 0x40400000=3f
  23f0: v_readfirstlane_b32 s37, v5
  23f4: v_mov_b32_e32 v8, v7
  23f8: v_mov_b32_e32 v9, v7
  23fc: v_mov_b32_e32 v10, v7
  2400: v_mov_b32_e32 v11, v7
  2404: v_mov_b32_e32 v12, v7
  2408: v_mov_b32_e32 v13, v7
  240c: v_mov_b32_e32 v14, v7
  2410: s_mov_b64 s[18:19], exec
  2414: s_mov_b64 s[22:23], exec
  2418: s_mov_b32 s38, 0
  241c: s_xor_b64 s[24:25], vcc, -1
  2420: s_branch 3                                           ; -> L_2430
  2424: s_nop 0
L_2428:
  2428: s_and_b64 exec, s[0:1], s[22:23]
  242c: s_add_i32 s38, s38, 2
L_2430:
  2430: s_load_dwordx4 s[4:7], s[20:21], 32
  2438: v_lshlrev_b32_e32 v5, 1, v0
  243c: v_mov_b32_e32 v22, 0
  2440: s_mov_b64 s[0:1], exec
  2444: s_waitcnt lgkmcnt(0)
  2448: buffer_load_format_xyzw v[18:21], v5, s[4:7], 0 idxen
  2450: v_cmpx_gt_u32_e32 s30, v0
  2454: s_cbranch_execz 24                                   ; -> L_24b8
  2458: v_mul_legacy_f32_e64 v22, s31, 4.0
  2460: s_waitcnt vmcnt(0)
  2464: v_sub_f32_e32 v23, v16, v19
  2468: v_sub_f32_e32 v24, v15, v18
  246c: v_sub_f32_e32 v25, v17, v20
  2470: v_sub_f32_e64 v23, |v23|, v22
  2478: v_sub_f32_e64 v24, |v24|, v22
  2480: v_sub_f32_e64 v22, |v25|, v22
  2488: v_max_f32_e32 v23, 0, v23
  248c: v_max_f32_e32 v24, 0, v24
  2490: v_max_f32_e32 v22, 0, v22
  2494: v_mul_legacy_f32_e32 v23, v23, v23
  2498: v_fmac_f32_e32 v23, v24, v24
  249c: v_mul_legacy_f32_e64 v24, |v21|, |v21|
  24a4: v_fmac_f32_e32 v23, v22, v22
  24a8: v_cmp_le_f32_e32 vcc, v23, v24
  24ac: v_cndmask_b32_e64 v22, 0, -1, vcc
  24b4: s_nop 0
L_24b8:
  24b8: s_mov_b64 exec, s[0:1]
  24bc: v_cmp_eq_u32_e32 vcc, -1, v22
  24c0: s_waitcnt vmcnt(0)
  24c4: v_cmp_gt_f32_e64 s[0:1], 0, v21
  24cc: v_cndmask_b32_e64 v22, 0, 1, vcc
  24d4: s_and_b64 s[0:1], s[0:1], vcc
  24d8: s_and_saveexec_b64 s[8:9], s[0:1]
  24dc: s_cbranch_execz 38                                   ; -> L_2578
  24e0: v_or_b32_e32 v5, 1, v5
  24e4: v_mul_legacy_f32_e64 v26, 0x40ddb3d0, s31            ; 0x40ddb3d0=6.9282f
  24f0: buffer_load_format_xyzw v[22:25], v5, s[4:7], 0 idxen
  24f8: v_sub_f32_e32 v5, v15, v18
  24fc: v_sub_f32_e32 v18, v16, v19
  2500: v_sub_f32_e32 v19, v17, v20
  2504: v_mul_legacy_f32_e32 v20, v18, v18
  2508: v_fmac_f32_e32 v20, v5, v5
  250c: v_fmac_f32_e32 v20, v19, v19
  2510: s_waitcnt vmcnt(0)
  2514: v_mul_legacy_f32_e32 v18, v18, v23
  2518: v_fmac_f32_e32 v18, v5, v22
  251c: v_fmac_f32_e32 v18, v19, v24
  2520: v_fma_f32 v19, -v25, v25, 1.0
  2528: v_fmac_f32_e64 v20, -v18, v18
  2530: v_sqrt_f32_e32 v19, v19
  2534: v_cmp_gt_f32_e64 s[2:3], -v26, v18
  253c: v_sqrt_f32_e32 v22, v20
  2540: v_mul_legacy_f32_e32 v19, v19, v18
  2544: v_fma_f32 v5, v22, v25, -v19
  254c: v_cmp_gt_f32_e32 vcc, v5, v26
  2550: v_add_f32_e64 v5, |v21|, v26
  2558: v_cmp_gt_f32_e64 s[0:1], v18, v5
  2560: s_or_b64 s[0:1], s[0:1], vcc
  2564: s_or_b64 s[0:1], s[2:3], s[0:1]
  2568: v_cndmask_b32_e64 v5, 0, 1, s[0:1]
  2570: v_xor_b32_e32 v22, 1, v5
  2574: s_nop 0
L_2578:
  2578: s_mov_b64 exec, s[8:9]
  257c: v_cmp_ne_u32_e64 s[26:27], 0, v22
  2584: s_mov_b32 s39, 0
  2588: s_mov_b32 s40, s26
  258c: s_branch 2                                           ; -> L_2598
L_2590:
  2590: s_cmp_lg_u32 s39, 3
  2594: s_cselect_b32 s40, s27, 0
L_2598:
  2598: v_mov_b32_e32 v5, 0
  259c: s_add_i32 s26, s39, s38
  25a0: s_cmp_lg_u32 s40, 0
  25a4: s_cbranch_scc1 4                                     ; -> L_25b8
  25a8: s_branch 0x1dd                                       ; -> L_2d20
  25ac: s_nop 0
L_25b0:
  25b0: s_mov_b32 s40, s0
  25b4: s_nop 0
L_25b8:
  25b8: s_load_dwordx4 s[4:7], s[20:21], null
  25c0: s_lshl_b32 s1, s26, 5
  25c4: s_ff1_i32_b32 s0, s40
  25c8: v_mov_b32_e32 v18, 0
  25cc: s_add_i32 s1, s0, s1
  25d0: s_and_b32 s0, s0, 31
  25d4: s_lshl_b32 s34, s1, 9
  25d8: s_lshl_b32 s33, 1, s0
  25dc: s_or_b32 s1, s34, 20
  25e0: s_waitcnt lgkmcnt(0)
  25e4: s_buffer_load_dwordx4 s[8:11], s[4:7], s1
  25ec: s_waitcnt lgkmcnt(0)
  25f0: s_and_b32 s1, s9, 0x200000
  25f8: s_cmp_eq_u32 s1, 0
  25fc: s_cselect_b64 s[0:1], exec, 0
  2600: s_or_b64 s[0:1], s[24:25], s[0:1]
  2604: s_and_saveexec_b64 s[28:29], s[0:1]
  2608: s_cbranch_execz 0x1bd                                ; -> L_2d00
  260c: s_nop 0
  2610: v_fma_mix_f32 v18, s8, s8, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  2618: s_buffer_load_dwordx4 s[12:15], s[4:7], s34
  2620: s_and_b32 s0, s9, -2.0
  2624: v_fma_mix_f32 v18, s8, s8, v18 op_sel_hi:[1,1,0]
  262c: v_fma_mix_f32 v18, s9, s9, v18 op_sel_hi:[1,1,0]
  2634: v_rsq_f32_e32 v18, v18
  2638: v_fma_mix_f32 v19, v18, s8, 0 op_sel_hi:[0,1,0]
  2640: v_readfirstlane_b32 s41, v19
  2644: v_fma_mix_f32 v19, v18, s8, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  264c: v_fma_mix_f32 v18, v18, s9, 0 op_sel_hi:[0,1,0]
  2654: s_waitcnt lgkmcnt(0)
  2658: s_lshr_b32 s8, s15, 16
  265c: s_cmp_eq_u32 s0, 0x80000000                          ; 0x80000000=-0f
  2664: v_readfirstlane_b32 s43, v19
  2668: v_readfirstlane_b32 s42, v18
  266c: s_cbranch_scc0 24                                    ; -> L_26d0
  2670: s_add_i32 s1, s34, 44
  2674: v_subrev_f32_e32 v18, s13, v3
  2678: s_buffer_load_dword s1, s[4:7], s1
  2680: v_subrev_f32_e32 v19, s12, v4
  2684: v_subrev_f32_e32 v20, s14, v2
  2688: v_mul_legacy_f32_e32 v18, s43, v18
  268c: v_fmac_f32_e32 v18, s41, v19
  2690: v_fmac_f32_e32 v18, s42, v20
  2694: s_waitcnt lgkmcnt(0)
  2698: v_fma_mix_f32 v19, s1, 0.5, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  26a0: v_fma_mix_f32 v20, s1, -0.5, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  26a8: v_med3_f32 v18, v18, v20, v19
  26b0: v_fma_f32 v24, v18, s41, s12
  26b8: v_fma_f32 v26, v18, s43, s13
  26c0: v_fma_f32 v25, v18, s42, s14
  26c8: s_branch 5                                           ; -> L_26e0
  26cc: s_nop 0
L_26d0:
  26d0: v_mov_b32_e32 v24, s12
  26d4: v_mov_b32_e32 v26, s13
  26d8: v_mov_b32_e32 v25, s14
  26dc: s_nop 0
L_26e0:
  26e0: v_subrev_f32_e32 v18, s36, v4
  26e4: v_subrev_f32_e32 v19, s36, v3
  26e8: v_subrev_f32_e32 v20, s36, v2
  26ec: v_add_f32_e32 v21, s36, v4
  26f0: v_add_f32_e32 v22, s36, v3
  26f4: v_add_f32_e32 v23, s36, v2
  26f8: v_subrev_f32_e32 v18, s12, v18
  26fc: v_subrev_f32_e32 v19, s13, v19
  2700: v_subrev_f32_e32 v20, s14, v20
  2704: v_subrev_f32_e32 v21, s12, v21
  2708: v_subrev_f32_e32 v22, s13, v22
  270c: v_subrev_f32_e32 v23, s14, v23
  2710: v_mov_b32_e32 v27, 1
  2714: s_cmp_eq_u32 s0, 2.0
  2718: s_cbranch_scc0 0x119                                 ; -> L_2b80
  271c: s_nop 0
  2720: v_cvt_f32_f16_e32 v27, s10
  2724: v_subrev_f32_e32 v28, s13, v3
  2728: v_subrev_f32_e32 v29, s12, v4
  272c: v_fma_mix_f32 v33, s8, 1.0, s37 op_sel_hi:[1,0,0]
  2734: v_rcp_f32_e32 v27, v27
  2738: v_mul_legacy_f32_e32 v30, s43, v28
  273c: v_mul_legacy_f32_e32 v31, v28, v28
  2740: v_fmac_f32_e32 v30, s41, v29
  2744: v_fmac_f32_e32 v31, v29, v29
  2748: v_fma_mix_f32 v27, -s10, v27, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2750: v_readfirstlane_b32 s0, v27
  2754: v_subrev_f32_e32 v27, s14, v2
  2758: v_fma_f32 v32, -s0, s0, 1.0
  2760: v_fmac_f32_e32 v30, s42, v27
  2764: v_fmac_f32_e32 v31, v27, v27
  2768: v_readfirstlane_b32 s10, v32
  276c: v_cmp_le_f32_e32 vcc, v30, v33
  2770: v_fmac_f32_e64 v31, -v30, v30
  2778: v_cmp_le_f32_e64 s[2:3], -s37, v30
  2780: v_sqrt_f32_e32 v32, s10
  2784: v_sqrt_f32_e32 v31, v31
  2788: v_mul_legacy_f32_e32 v32, v32, v30
  278c: v_fma_f32 v31, v31, s0, -v32
  2794: v_cmp_ge_f32_e64 s[0:1], s37, v31
  279c: v_mov_b32_e32 v31, 0
  27a0: s_and_b64 s[0:1], vcc, s[0:1]
  27a4: s_and_b64 s[0:1], s[2:3], s[0:1]
  27a8: s_and_saveexec_b64 s[0:1], s[0:1]
  27ac: s_nop 0
  27b0: v_cmp_ge_f32_e64 vcc, s43, 0
  27b8: v_cndmask_b32_e32 v31, v19, v22, vcc
  27bc: v_cmp_ge_f32_e64 vcc, s41, 0
  27c4: v_mul_legacy_f32_e32 v31, s43, v31
  27c8: v_cndmask_b32_e32 v32, v18, v21, vcc
  27cc: v_cmp_ge_f32_e64 vcc, s42, 0
  27d4: v_fmac_f32_e32 v31, s41, v32
  27d8: v_cndmask_b32_e32 v33, v20, v23, vcc
  27dc: v_fmac_f32_e32 v31, s42, v33
  27e0: v_cmp_lt_f32_e32 vcc, 0, v31
  27e4: v_cndmask_b32_e64 v31, 0, -1, vcc
  27ec: s_nop 0
  27f0: s_mov_b64 exec, s[0:1]
  27f4: v_mov_b32_e32 v32, 0
  27f8: s_mov_b64 s[0:1], exec
  27fc: v_cmpx_eq_u32_e32 -1, v31
  2800: s_cbranch_execz 37                                   ; -> L_2898
  2804: s_nop 0
  2808: v_fma_mix_f32 v31, s8, s8, 0 op_sel_hi:[1,1,0]
  2810: v_sub_f32_e32 v32, s12, v4
  2814: v_mul_legacy_f32_e32 v31, s10, v31
  2818: v_readfirstlane_b32 s2, v31
  281c: v_sub_f32_e32 v31, s13, v3
  2820: v_mul_legacy_f32_e32 v31, s43, v31
  2824: v_fmac_f32_e32 v31, s41, v32
  2828: v_sub_f32_e32 v32, s14, v2
  282c: v_fmac_f32_e32 v31, s42, v32
  2830: v_fma_f32 v33, s43, v31, v28
  2838: v_fma_f32 v32, s41, v31, v29
  2840: v_fma_f32 v31, s42, v31, v27
  2848: v_sub_f32_e64 v33, |v33|, s36
  2850: v_sub_f32_e64 v32, |v32|, s36
  2858: v_sub_f32_e64 v31, |v31|, s36
  2860: v_max_f32_e32 v33, 0, v33
  2864: v_max_f32_e32 v32, 0, v32
  2868: v_max_f32_e32 v31, 0, v31
  286c: v_mul_legacy_f32_e32 v34, v33, v33
  2870: v_mul_legacy_f32_e32 v33, s43, v33
  2874: v_fmac_f32_e32 v34, v32, v32
  2878: v_fmac_f32_e32 v33, s41, v32
  287c: v_fmac_f32_e32 v34, v31, v31
  2880: v_fmac_f32_e32 v33, s42, v31
  2884: v_fmac_f32_e64 v34, -v33, v33
  288c: v_cmp_ge_f32_e32 vcc, s2, v34
  2890: v_cndmask_b32_e64 v32, 0, -1, vcc
L_2898:
  2898: s_mov_b64 exec, s[0:1]
  289c: v_mov_b32_e32 v31, 0
  28a0: s_mov_b64 s[0:1], exec
  28a4: v_cmpx_eq_u32_e32 -1, v32
  28a8: s_cbranch_execz 0xb1                                 ; -> L_2b70
  28ac: s_nop 0
  28b0: v_fmac_f32_e64 v28, -v30, s43
  28b8: v_fmac_f32_e64 v29, -v30, s41
  28c0: v_fmac_f32_e64 v27, -v30, s42
  28c8: s_add_i32 s2, s34, 92
  28d0: v_mul_legacy_f32_e32 v31, v28, v28
  28d4: s_buffer_load_dword s15, s[4:7], s2
  28dc: s_add_i32 s2, s34, 68
  28e4: s_buffer_load_dword s2, s[4:7], s2
  28ec: v_fmac_f32_e32 v31, v29, v29
  28f0: v_fmac_f32_e32 v31, v27, v27
  28f4: v_sqrt_f32_e32 v30, v31
  28f8: v_rsq_f32_e32 v31, v31
  28fc: s_waitcnt lgkmcnt(0)
  2900: s_lshr_b32 s35, s15, 16
  2904: v_fma_mix_f32 v35, s2, 1.0, -s2 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  290c: v_min_f32_e32 v30, s37, v30
  2910: v_readfirstlane_b32 s44, v35
  2914: v_mul_legacy_f32_e32 v28, v31, v28
  2918: v_mul_legacy_f32_e32 v29, v31, v29
  291c: v_mul_legacy_f32_e32 v27, v31, v27
  2920: v_fma_f32 v28, v30, -v28, v3
  2928: v_fma_f32 v29, v30, -v29, v4
  2930: v_fma_f32 v27, v30, -v27, v2
  2938: v_subrev_f32_e32 v31, s13, v28
  293c: v_subrev_f32_e32 v30, s12, v29
  2940: v_subrev_f32_e32 v33, s14, v27
  2944: v_mul_legacy_f32_e32 v32, s43, v31
  2948: v_fmac_f32_e32 v32, s41, v30
  294c: v_fmac_f32_e32 v32, s42, v33
  2950: v_fmac_f32_e64 v31, -v32, s43
  2958: v_fma_mix_f32 v34, v32, 1.0, -s15 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  2960: v_fmac_f32_e64 v30, -v32, s41
  2968: v_fmac_f32_e64 v33, -v32, s42
  2970: v_mov_b32_e32 v32, 0x40400000                        ; 0x40400000=3f
  2978: v_mul_legacy_f32_e32 v31, v31, v31
  297c: v_max_f32_e32 v34, 0, v34
  2980: v_fmac_f32_e32 v31, v30, v30
  2984: v_fma_mix_f32 v30, v34, s15, 0 op_sel_hi:[0,1,0] clamp
  298c: v_fmac_f32_e32 v31, v33, v33
  2990: v_mul_legacy_f32_e32 v33, v30, v30
  2994: v_mac_f32_e32 v32, -2.0, v30
  2998: v_sqrt_f32_e32 v31, v31
  299c: v_mul_legacy_f32_e32 v30, s44, v33
  29a0: v_fma_mix_f32 v30, v30, v32, s2 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  29a8: s_lshr_b32 s2, s2, 16
  29ac: v_mul_legacy_f32_e64 v30, v30, v31 clamp
  29b4: v_fma_f32 v31, v30, -2.0, 0x40400000                 ; 0x40400000=3f
  29c0: v_mul_legacy_f32_e32 v30, v30, v30
  29c4: v_fma_f32 v32, -v30, v31, 1.0
  29cc: v_cvt_f32_f16_e32 v30, s2
  29d0: v_mov_b32_e32 v31, -1
  29d4: s_mov_b64 s[2:3], exec
  29d8: v_cmpx_ge_f32_e32 0, v32
  29dc: s_cbranch_execz 0x64                                 ; -> L_2b70
  29e0: v_mov_b32_e32 v32, s13
  29e4: v_mov_b32_e32 v31, s12
  29e8: v_mov_b32_e32 v33, s14
  29ec: s_mov_b64 s[10:11], exec
  29f0: v_fma_f32 v32, s43, s37, -v32
  29f8: v_fma_f32 v31, s41, s37, -v31
  2a00: v_fma_f32 v33, s42, s37, -v33
  2a08: v_add_f32_e32 v32, v32, v28
  2a0c: v_add_f32_e32 v31, v31, v29
  2a10: v_add_f32_e32 v33, v33, v27
  2a14: v_mul_legacy_f32_e32 v34, s43, v32
  2a18: v_fmac_f32_e32 v34, s41, v31
  2a1c: v_fmac_f32_e32 v34, s42, v33
  2a20: v_fmac_f32_e64 v32, -v34, s43
  2a28: v_fmac_f32_e64 v31, -v34, s41
  2a30: v_fmac_f32_e64 v33, -v34, s42
  2a38: v_mul_legacy_f32_e32 v32, v32, v32
  2a3c: v_fmac_f32_e32 v32, v31, v31
  2a40: v_fmac_f32_e32 v32, v33, v33
  2a44: v_mov_b32_e32 v33, 0x40400000                        ; 0x40400000=3f
  2a4c: v_sqrt_f32_e32 v31, v32
  2a50: v_fma_mix_f32 v32, v34, 1.0, -s35 op_sel_hi:[0,0,1]
  2a58: v_max_f32_e32 v32, 0, v32
  2a5c: v_fma_mix_f32 v32, s15, v32, 0 op_sel_hi:[1,0,0] clamp
  2a64: v_mac_f32_e32 v33, -2.0, v32
  2a68: v_mul_legacy_f32_e32 v32, v32, v32
  2a6c: v_mul_legacy_f32_e32 v32, s44, v32
  2a70: v_fma_f32 v32, v32, v33, v30
  2a78: v_mul_legacy_f32_e64 v31, v32, v31 clamp
  2a80: v_mul_legacy_f32_e32 v32, v31, v31
  2a84: v_fma_f32 v31, v31, -2.0, 0x40400000                 ; 0x40400000=3f
  2a90: v_fma_f32 v32, -v32, v31, 1.0
  2a98: v_mul_legacy_f32_e64 v31, s37, s41
  2aa0: v_readfirstlane_b32 s45, v31
  2aa4: v_mul_legacy_f32_e64 v31, s37, s43
  2aac: v_readfirstlane_b32 s47, v31
  2ab0: v_mul_legacy_f32_e64 v31, s37, s42
  2ab8: v_readfirstlane_b32 s46, v31
  2abc: v_mov_b32_e32 v31, -1
  2ac0: v_cmpx_ge_f32_e32 0, v32
  2ac4: s_cbranch_execz 42                                   ; -> L_2b70
  2ac8: v_subrev_f32_e32 v28, s47, v28
  2acc: v_subrev_f32_e32 v29, s45, v29
  2ad0: v_subrev_f32_e32 v27, s46, v27
  2ad4: v_subrev_f32_e32 v28, s13, v28
  2ad8: v_subrev_f32_e32 v29, s12, v29
  2adc: v_subrev_f32_e32 v27, s14, v27
  2ae0: v_mul_legacy_f32_e32 v31, s43, v28
  2ae4: v_fmac_f32_e32 v31, s41, v29
  2ae8: v_fmac_f32_e32 v31, s42, v27
  2aec: v_fmac_f32_e64 v28, -v31, s43
  2af4: v_fma_mix_f32 v32, v31, 1.0, -s35 op_sel_hi:[0,0,1]
  2afc: v_fmac_f32_e64 v29, -v31, s41
  2b04: v_fmac_f32_e64 v27, -v31, s42
  2b0c: v_mov_b32_e32 v31, 0x40400000                        ; 0x40400000=3f
  2b14: v_mul_legacy_f32_e32 v28, v28, v28
  2b18: v_max_f32_e32 v32, 0, v32
  2b1c: v_fmac_f32_e32 v28, v29, v29
  2b20: v_fma_mix_f32 v29, s15, v32, 0 op_sel_hi:[1,0,0] clamp
  2b28: v_fmac_f32_e32 v28, v27, v27
  2b2c: v_mul_legacy_f32_e32 v27, v29, v29
  2b30: v_mac_f32_e32 v31, -2.0, v29
  2b34: v_sqrt_f32_e32 v28, v28
  2b38: v_mul_legacy_f32_e32 v27, s44, v27
  2b3c: v_fmac_f32_e32 v30, v27, v31
  2b40: v_mul_legacy_f32_e64 v27, v30, v28 clamp
  2b48: v_mul_legacy_f32_e32 v28, v27, v27
  2b4c: v_fma_f32 v27, v27, -2.0, 0x40400000                 ; 0x40400000=3f
  2b58: v_fma_f32 v27, -v28, v27, 1.0
  2b60: v_cmp_lt_f32_e32 vcc, 0, v27
  2b64: v_cndmask_b32_e64 v31, 0, -1, vcc
  2b6c: s_nop 0
L_2b70:
  2b70: s_mov_b64 exec, s[0:1]
  2b74: v_cmp_eq_u32_e32 vcc, -1, v31
  2b78: v_cndmask_b32_e64 v27, 0, 1, vcc
L_2b80:
  2b80: v_mov_b32_e32 v28, 0
  2b84: s_mov_b64 s[0:1], exec
  2b88: v_cmpx_ne_u32_e32 0, v27
  2b8c: s_cbranch_execz 20                                   ; -> L_2be0
  2b90: v_sub_f32_e32 v26, v3, v26
  2b94: v_sub_f32_e32 v24, v4, v24
  2b98: v_sub_f32_e32 v25, v2, v25
  2b9c: v_sub_f32_e64 v26, |v26|, s36
  2ba4: v_sub_f32_e64 v24, |v24|, s36
  2bac: v_sub_f32_e64 v25, |v25|, s36
  2bb4: v_max_f32_e32 v26, 0, v26
  2bb8: v_max_f32_e32 v24, 0, v24
  2bbc: v_max_f32_e32 v25, 0, v25
  2bc0: v_mul_legacy_f32_e32 v26, v26, v26
  2bc4: v_fmac_f32_e32 v26, v24, v24
  2bc8: v_fma_mix_f32 v24, s8, s8, 0 op_sel_hi:[1,1,0]
  2bd0: v_fmac_f32_e32 v26, v25, v25
  2bd4: v_cmp_le_f32_e32 vcc, v26, v24
  2bd8: v_cndmask_b32_e64 v28, 0, -1, vcc
L_2be0:
  2be0: s_mov_b64 exec, s[0:1]
  2be4: s_lshr_b32 s0, s9, 24
  2be8: v_cmp_eq_u32_e32 vcc, -1, v28
  2bec: s_and_b32 s0, 1, s0
  2bf0: s_cmp_eq_u32 s0, 1
  2bf4: v_cndmask_b32_e64 v24, 0, 1, vcc
  2bfc: s_cselect_b64 s[0:1], exec, 0
  2c00: s_and_b64 s[0:1], vcc, s[0:1]
  2c04: s_and_saveexec_b64 s[10:11], s[0:1]
  2c08: s_cbranch_execz 57                                   ; -> L_2cf0
  2c0c: s_nop 0
  2c10: s_lshr_b32 s0, s9, 27
  2c14: v_mov_b32_e32 v24, 1
  2c18: s_and_b32 s0, 1, s0
  2c1c: s_cmp_eq_u32 s0, 1
  2c20: s_cselect_b64 s[8:9], exec, 0
  2c24: s_add_i32 s0, s34, 60
  2c28: s_buffer_load_dword s0, s[4:7], s0
  2c30: s_waitcnt lgkmcnt(0)
  2c34: s_cmp_gt_u32 s0, 0xffffff
  2c3c: s_cbranch_scc0 34                                    ; -> L_2cc8
  2c40: v_mov_b32_e32 v24, 1
  2c44: s_lshr_b32 s14, s0, 24
  2c48: s_mov_b32 s15, 0
  2c4c: s_nop 0
L_2c50:
  2c50: s_lshl_b32 s0, s15, 5
  2c54: s_add_i32 s15, s15, 1
  2c58: s_addk_i32 s0, 0x90
  2c5c: s_add_i32 s0, s34, s0
  2c60: s_buffer_load_dwordx4 s[0:3], s[4:7], s0
  2c68: s_waitcnt lgkmcnt(0)
  2c6c: v_cmp_ge_f32_e64 s[12:13], s0, 0
  2c74: s_xor_b64 vcc, s[12:13], s[8:9]
  2c78: v_cmp_ge_f32_e64 s[12:13], s1, 0
  2c80: v_cndmask_b32_e32 v25, v18, v21, vcc
  2c84: s_xor_b64 vcc, s[12:13], s[8:9]
  2c88: v_cmp_ge_f32_e64 s[12:13], s2, 0
  2c90: v_cndmask_b32_e32 v26, v19, v22, vcc
  2c94: s_xor_b64 vcc, s[12:13], s[8:9]
  2c98: s_cmp_ge_u32 s15, s14
  2c9c: v_cndmask_b32_e32 v27, v20, v23, vcc
  2ca0: v_fma_f32 v27, s2, v27, s3
  2ca8: v_fmac_f32_e32 v27, s1, v26
  2cac: v_fmac_f32_e32 v27, s0, v25
  2cb0: v_cmp_lt_f32_e32 vcc, 0, v27
  2cb4: v_cndmask_b32_e64 v25, 0, 1, vcc
  2cbc: v_and_b32_e32 v24, v25, v24
  2cc0: s_cbranch_scc0 -29                                   ; -> L_2c50
  2cc4: s_nop 0
L_2cc8:
  2cc8: v_cmp_eq_u32_e32 vcc, 0, v24
  2ccc: v_cndmask_b32_e64 v18, 0, 1, vcc
  2cd4: v_cmp_ne_u32_e32 vcc, 0, v24
  2cd8: v_cndmask_b32_e64 v19, 0, 1, vcc
  2ce0: v_cndmask_b32_e64 v18, v19, v18, s[8:9]
  2ce8: v_and_b32_e32 v24, 1, v18
  2cec: s_nop 0
L_2cf0:
  2cf0: s_mov_b64 exec, s[10:11]
  2cf4: v_cmp_ne_u32_e32 vcc, 0, v24
  2cf8: v_cndmask_b32_e64 v18, 0, -1, vcc
L_2d00:
  2d00: s_mov_b64 exec, s[28:29]
  2d04: v_cmp_eq_u32_e32 vcc, -1, v18
  2d08: s_xor_b32 s0, s33, s40
  2d0c: s_cmp_eq_u32 s40, s33
  2d10: v_cndmask_b32_e64 v18, 0, s33, vcc
  2d18: v_or_b32_e32 v5, v5, v18
  2d1c: s_cbranch_scc0 -476                                  ; -> L_25b0
L_2d20:
  2d20: s_cmp_eq_u32 s26, 0
  2d24: s_cselect_b64 s[0:1], exec, 0
  2d28: s_cmp_eq_u32 s26, 1
  2d2c: v_cndmask_b32_e64 v14, v14, v5, s[0:1]
  2d34: s_cselect_b64 s[2:3], exec, 0
  2d38: s_cmp_eq_u32 s26, 2
  2d3c: v_cndmask_b32_e64 v13, v13, v5, s[2:3]
  2d44: s_cselect_b64 s[4:5], exec, 0
  2d48: s_cmp_eq_u32 s26, 3
  2d4c: v_cndmask_b32_e64 v12, v12, v5, s[4:5]
  2d54: s_cselect_b64 s[6:7], exec, 0
  2d58: s_cmp_eq_u32 s26, 4
  2d5c: v_cndmask_b32_e64 v11, v11, v5, s[6:7]
  2d64: s_cselect_b64 s[8:9], exec, 0
  2d68: s_cmp_eq_u32 s26, 5
  2d6c: v_cndmask_b32_e64 v7, v7, v5, s[8:9]
  2d74: s_cselect_b64 s[10:11], exec, 0
  2d78: s_cmp_eq_u32 s26, 6
  2d7c: v_cndmask_b32_e64 v8, v8, v5, s[10:11]
  2d84: s_cselect_b64 s[12:13], exec, 0
  2d88: s_cmp_eq_u32 s26, 7
  2d8c: v_cndmask_b32_e64 v9, v9, v5, s[12:13]
  2d94: s_cselect_b64 s[14:15], exec, 0
  2d98: s_add_i32 s39, s39, 1
  2d9c: v_cndmask_b32_e64 v10, v10, v5, s[14:15]
  2da4: s_cmp_eq_u32 s39, 2
  2da8: s_cbranch_scc0 -519                                  ; -> L_2590
  2dac: s_nop 0
  2db0: v_add_nc_u32_e32 v0, 64, v0
  2db4: s_mov_b64 s[0:1], exec
  2db8: v_cmpx_le_i32_e32 s32, v0
  2dbc: s_nop 0
  2dc0: s_andn2_b64 s[22:23], s[22:23], exec
  2dc4: s_cbranch_scc1 -616                                  ; -> L_2428
L_2dc8:
  2dc8: s_mov_b64 exec, s[16:17]
  2dcc: s_add_i32 s30, s30, 31
  2dd0: v_lshlrev_b32_e32 v0, 8, v14
  2dd4: s_lshr_b32 s0, s30, 5
  2dd8: s_min_u32 s4, s0, 8
  2ddc: s_load_dwordx4 s[0:3], s[20:21], 64
  2de4: s_add_i32 s4, s4, 1
  2de8: s_min_i32 s6, s4, 8
  2dec: s_cmp_gt_i32 s6, 1
  2df0: s_cbranch_scc0 47                                    ; -> L_2eb0
  2df4: s_mov_b32 s8, 1
L_2df8:
  2df8: s_cmp_eq_u32 s8, 2
  2dfc: v_mov_b32_e32 v15, v14
  2e00: s_cselect_b64 s[4:5], exec, 0
  2e04: s_cmp_eq_u32 s8, 3
  2e08: v_cndmask_b32_e64 v2, v13, v12, s[4:5]
  2e10: s_cselect_b64 s[4:5], exec, 0
  2e14: s_cmp_eq_u32 s8, 4
  2e18: v_cndmask_b32_e64 v2, v2, v11, s[4:5]
  2e20: s_cselect_b64 s[4:5], exec, 0
  2e24: s_cmp_eq_u32 s8, 5
  2e28: v_cndmask_b32_e64 v3, v2, v7, s[4:5]
  2e30: s_cselect_b64 s[4:5], exec, 0
  2e34: s_cmp_eq_u32 s8, 6
  2e38: v_cndmask_b32_e64 v3, v3, v8, s[4:5]
  2e40: s_cselect_b64 s[4:5], exec, 0
  2e44: s_cmp_eq_u32 s8, 7
  2e48: v_cndmask_b32_e64 v3, v3, v9, s[4:5]
  2e50: s_cselect_b64 s[4:5], exec, 0
  2e54: v_cndmask_b32_e64 v14, v3, v10, s[4:5]
  2e5c: s_mov_b64 s[4:5], exec
  2e60: v_alignbyte_b32 v2, v14, v15, 3
  2e68: v_cmpx_ne_u32_e32 0, v2
  2e6c: s_cbranch_execz 12                                   ; -> L_2ea0
  2e70: s_add_i32 s7, s8, -1
  2e74: v_mov_b32_e32 v5, v2
  2e78: s_and_b32 s7, s7, 31
  2e7c: v_mov_b32_e32 v4, v2
  2e80: v_lshl_or_b32 v6, 1, s7, v6
  2e88: v_mov_b32_e32 v3, v2
  2e8c: v_add_nc_u32_e32 v15, s8, v1
  2e90: s_waitcnt lgkmcnt(0)
  2e94: buffer_store_format_xyzw v[2:5], v15, s[0:3], 0 idxen
  2e9c: s_nop 0
L_2ea0:
  2ea0: s_mov_b64 exec, s[4:5]
  2ea4: s_add_i32 s8, s8, 1
  2ea8: s_cmp_ge_i32 s8, s6
  2eac: s_cbranch_scc0 -46                                   ; -> L_2df8
L_2eb0:
  2eb0: v_or_b32_e32 v2, v6, v0
  2eb4: v_mov_b32_e32 v3, v2
  2eb8: v_mov_b32_e32 v4, v2
  2ebc: v_mov_b32_e32 v5, v2
  2ec0: s_waitcnt lgkmcnt(0)
  2ec4: buffer_store_format_xyzw v[2:5], v1, s[0:3], 0 idxen
L_2ecc:
  2ecc: s_endpgm
