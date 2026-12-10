; ============================================================================
; SHADER: scattering_transmittance_system:CS_WorldSpaceFogVolumeClusters_044ebe89_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xae8 (2432B, header) | INSNS: 467 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x320 (800) reg= 12 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=128 stride=136 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 17 stride=4 dw=8
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=29 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=18 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=128 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=17 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s10, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s11, 0
  0010: v_lshl_add_u32 v0, s6, 2, v0
  0018: s_load_dwordx8 s[16:23], s[10:11], 32
  0020: s_load_dwordx4 s[24:27], s[4:5], 0xc80
  0028: v_lshl_add_u32 v1, s7, 2, v1
  0030: v_lshl_add_u32 v2, s8, 2, v2
  0038: s_mov_b32 s45, 0
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dwordx4 s[0:3], s[24:27], 0x5a20
  0048: s_waitcnt lgkmcnt(0)
  004c: v_cvt_u32_f32_e32 v3, s2
  0050: v_readfirstlane_b32 s44, v3
  0054: s_cmp_eq_u32 s44, 0
  0058: s_cbranch_scc1 0x238                                 ; -> L_093c
  005c: v_cvt_f32_u32_e32 v4, v0
  0060: v_cvt_f32_u32_e32 v5, v1
  0064: v_cvt_f32_u32_e32 v6, v2
  0068: v_rcp_f32_e32 v3, s0
  006c: s_load_dwordx4 s[28:31], s[10:11], null
  0074: v_add_f32_e32 v4, 0.5, v4
  0078: v_add_f32_e32 v5, 0.5, v5
  007c: v_add_f32_e32 v6, 0.5, v6
  0080: v_fma_f32 v4, v4, v3, -0.5
  0088: v_fma_f32 v5, v5, v3, -0.5
  0090: v_fma_f32 v6, v6, v3, -0.5
  0098: v_mul_legacy_f32_e32 v3, s1, v3
  009c: v_mul_legacy_f32_e32 v4, s1, v4
  00a0: v_mul_legacy_f32_e32 v5, s1, v5
  00a4: v_mul_legacy_f32_e32 v6, s1, v6
  00a8: v_readfirstlane_b32 s46, v3
  00ac: v_mul_legacy_f32_e64 v3, s46, 0.5
  00b4: v_readfirstlane_b32 s47, v3
  00b8: v_mov_b32_e32 v3, 0
  00bc: v_mov_b32_e32 v7, v3
L_00c0:
  00c0: s_mul_i32 s0, s45, 9
  00c4: s_add_i32 s1, s0, 0x5a4
  00cc: s_add_i32 s2, s0, 0x5a3
  00d4: s_lshl_b32 s1, s1, 4
  00d8: s_lshl_b32 s2, s2, 4
  00dc: s_or_b32 s1, s1, 12
  00e0: s_buffer_load_dwordx4 s[32:35], s[24:27], s2
  00e8: s_buffer_load_dword s1, s[24:27], s1
  00f0: s_waitcnt lgkmcnt(0)
  00f4: s_bfe_u32 s1, s1, 0x10002
  00fc: s_cmp_lg_u32 s1, 0
  0100: s_cbranch_scc0 0x1ad                                 ; -> L_07b8
  0104: s_nop 0
  0108: s_mul_i32 s35, s45, 0x88
  0110: s_add_i32 s0, s35, 16
  0114: s_buffer_load_dwordx4 s[36:39], s[28:31], s35
  011c: s_buffer_load_dwordx4 s[40:43], s[28:31], s0
  0124: s_add_i32 s0, s35, 48
  0128: s_buffer_load_dwordx16 s[0:15], s[28:31], s0
  0130: s_waitcnt lgkmcnt(0)
  0134: v_mul_legacy_f32_e64 v8, s41, s41
  013c: v_add_f32_e64 v12, s13, 1.0
  0144: v_sub_f32_e64 v15, 1.0, s14
  014c: v_fmac_f32_e64 v8, s40, s40
  0154: v_add_f32_e64 v17, s14, 1.0
  015c: v_mul_legacy_f32_e32 v22, s4, v12
  0160: v_fmac_f32_e64 v8, s42, s42
  0168: v_rsq_f32_e32 v8, v8
  016c: v_mul_legacy_f32_e32 v9, s40, v8
  0170: v_readfirstlane_b32 s68, v9
  0174: v_add_f32_e64 v9, s12, 1.0
  017c: v_add_f32_e32 v10, s15, v9
  0180: v_subrev_f32_e32 v9, s15, v9
  0184: v_mul_legacy_f32_e32 v11, s0, v10
  0188: v_mul_legacy_f32_e32 v14, s0, v9
  018c: v_mul_legacy_f32_e32 v23, s1, v10
  0190: v_mul_legacy_f32_e32 v10, s2, v10
  0194: v_fma_f32 v13, v9, s0, -v22
  019c: v_fma_f32 v18, s4, v12, v11
  01a4: v_fma_f32 v14, -v12, s4, -v14
  01ac: v_mul_legacy_f32_e32 v19, s2, v9
  01b0: v_fma_f32 v11, v12, s4, -v11
  01b8: v_fmac_f32_e32 v13, s8, v15
  01bc: v_fmac_f32_e32 v18, s8, v17
  01c0: v_fmac_f32_e32 v14, s8, v15
  01c4: v_fma_f32 v16, -v12, s6, -v19
  01cc: v_mul_legacy_f32_e32 v19, s5, v12
  01d0: v_add_f32_e32 v13, s3, v13
  01d4: v_add_f32_e32 v18, s3, v18
  01d8: v_add_f32_e32 v14, s3, v14
  01dc: v_fmac_f32_e32 v11, s8, v17
  01e0: v_fmac_f32_e32 v16, s10, v15
  01e4: v_subrev_f32_e32 v13, s36, v13
  01e8: v_subrev_f32_e32 v18, s36, v18
  01ec: v_subrev_f32_e32 v14, s36, v14
  01f0: v_add_f32_e32 v16, s11, v16
  01f4: v_readfirstlane_b32 s51, v13
  01f8: v_fma_f32 v13, v9, s1, -v19
  0200: v_readfirstlane_b32 s39, v14
  0204: v_mul_legacy_f32_e32 v14, s1, v9
  0208: v_subrev_f32_e32 v16, s38, v16
  020c: v_fmac_f32_e32 v13, s9, v15
  0210: v_fma_f32 v14, -v12, s5, -v14
  0218: v_add_f32_e32 v13, s7, v13
  021c: v_fmac_f32_e32 v14, s9, v15
  0220: v_subrev_f32_e32 v13, s37, v13
  0224: v_add_f32_e32 v14, s7, v14
  0228: v_readfirstlane_b32 s53, v13
  022c: v_subrev_f32_e32 v14, s37, v14
  0230: v_readfirstlane_b32 s43, v14
  0234: v_mul_legacy_f32_e32 v14, s41, v8
  0238: v_mul_legacy_f32_e32 v8, s42, v8
  023c: v_readfirstlane_b32 s42, v18
  0240: v_fma_f32 v18, s6, v12, v10
  0248: v_readfirstlane_b32 s41, v16
  024c: v_fma_f32 v16, s5, v12, v23
  0254: v_readfirstlane_b32 s64, v8
  0258: v_fma_f32 v8, v12, s5, -v23
  0260: v_fmac_f32_e32 v18, s10, v17
  0264: v_readfirstlane_b32 s48, v14
  0268: v_fmac_f32_e32 v16, s9, v17
  026c: v_fmac_f32_e32 v8, s9, v17
  0270: v_add_f32_e32 v18, s11, v18
  0274: v_mul_legacy_f32_e64 v13, s48, s53
  027c: v_add_f32_e32 v16, s7, v16
  0280: v_mul_legacy_f32_e64 v14, s48, s43
  0288: v_add_f32_e32 v8, s7, v8
  028c: v_subrev_f32_e32 v18, s38, v18
  0290: v_fmac_f32_e64 v13, s68, s51
  0298: v_subrev_f32_e32 v16, s37, v16
  029c: v_fmac_f32_e64 v14, s68, s39
  02a4: v_subrev_f32_e32 v8, s37, v8
  02a8: v_readfirstlane_b32 s14, v18
  02ac: v_mul_legacy_f32_e32 v18, s6, v12
  02b0: v_readfirstlane_b32 s49, v16
  02b4: v_fmac_f32_e64 v14, s64, s41
  02bc: v_readfirstlane_b32 s56, v8
  02c0: v_fma_f32 v9, v9, s2, -v18
  02c8: v_mul_legacy_f32_e64 v16, s48, s49
  02d0: v_mul_legacy_f32_e64 v8, s48, s56
  02d8: v_fmac_f32_e32 v9, s10, v15
  02dc: v_fmac_f32_e64 v16, s68, s42
  02e4: v_add_f32_e32 v9, s11, v9
  02e8: v_fmac_f32_e64 v16, s64, s14
  02f0: v_subrev_f32_e32 v9, s38, v9
  02f4: v_readfirstlane_b32 s52, v9
  02f8: v_add_f32_e32 v9, s3, v11
  02fc: v_fma_f32 v11, v12, s6, -v10
  0304: v_sub_f32_e64 v12, 1.0, s13
  030c: v_fmac_f32_e64 v13, s64, s52
  0314: v_subrev_f32_e32 v9, s36, v9
  0318: v_fmac_f32_e32 v11, s10, v17
  031c: v_max_f32_e32 v22, v13, v16
  0320: v_readfirstlane_b32 s54, v9
  0324: v_add_f32_e32 v9, s11, v11
  0328: v_fmac_f32_e64 v8, s68, s54
  0330: v_subrev_f32_e32 v9, s38, v9
  0334: v_readfirstlane_b32 s55, v9
  0338: v_sub_f32_e64 v9, 1.0, s12
  0340: v_fmac_f32_e64 v8, s64, s55
  0348: v_add_f32_e32 v10, s15, v9
  034c: v_subrev_f32_e32 v9, s15, v9
  0350: v_max_f32_e32 v21, v8, v14
  0354: v_mul_legacy_f32_e32 v11, s0, v10
  0358: v_fma_f32 v18, s4, v12, v11
  0360: v_fma_f32 v11, v12, s4, -v11
  0368: v_fmac_f32_e64 v18, -v17, s8
  0370: v_fmac_f32_e64 v11, -v17, s8
  0378: v_add_f32_e32 v18, s3, v18
  037c: v_add_f32_e32 v11, s3, v11
  0380: v_subrev_f32_e32 v18, s36, v18
  0384: v_subrev_f32_e32 v11, s36, v11
  0388: v_readfirstlane_b32 s12, v18
  038c: v_mul_legacy_f32_e32 v18, s1, v10
  0390: v_mul_legacy_f32_e32 v10, s2, v10
  0394: v_readfirstlane_b32 s58, v11
  0398: v_fma_f32 v19, s5, v12, v18
  03a0: v_fma_f32 v20, s6, v12, v10
  03a8: v_fma_f32 v10, v12, s6, -v10
  03b0: v_fma_f32 v11, v12, s5, -v18
  03b8: v_mul_legacy_f32_e32 v18, s4, v12
  03bc: v_fmac_f32_e64 v19, -v17, s9
  03c4: v_fmac_f32_e64 v20, -v17, s10
  03cc: v_fmac_f32_e64 v10, -v17, s10
  03d4: v_fmac_f32_e64 v11, -v17, s9
  03dc: v_fma_f32 v18, v9, s0, -v18
  03e4: v_mul_legacy_f32_e32 v17, s2, v9
  03e8: v_add_f32_e32 v20, s11, v20
  03ec: v_add_f32_e32 v10, s11, v10
  03f0: v_add_f32_e32 v19, s7, v19
  03f4: v_fmac_f32_e64 v18, -v15, s8
  03fc: v_fma_f32 v17, -v12, s6, -v17
  0404: v_subrev_f32_e32 v20, s38, v20
  0408: v_subrev_f32_e32 v10, s38, v10
  040c: v_add_f32_e32 v11, s7, v11
  0410: v_add_f32_e32 v18, s3, v18
  0414: v_fmac_f32_e64 v17, -v15, s10
  041c: v_subrev_f32_e32 v19, s37, v19
  0420: v_readfirstlane_b32 s59, v10
  0424: v_mul_legacy_f32_e32 v10, s0, v9
  0428: v_subrev_f32_e32 v18, s36, v18
  042c: v_add_f32_e32 v17, s11, v17
  0430: v_readfirstlane_b32 s13, v20
  0434: v_subrev_f32_e32 v20, s37, v11
  0438: v_fma_f32 v10, -v12, s4, -v10
  0440: v_readfirstlane_b32 s57, v19
  0444: v_mul_legacy_f32_e32 v11, s48, v20
  0448: v_subrev_f32_e32 v17, s38, v17
  044c: v_fmac_f32_e64 v10, -v15, s8
  0454: v_readfirstlane_b32 s8, v18
  0458: v_mul_legacy_f32_e32 v18, s5, v12
  045c: v_mul_legacy_f32_e64 v19, s48, s57
  0464: v_fmac_f32_e64 v11, s68, s58
  046c: v_add_f32_e32 v10, s3, v10
  0470: v_readfirstlane_b32 s61, v17
  0474: v_fma_f32 v18, v9, s1, -v18
  047c: v_fmac_f32_e64 v19, s68, s12
  0484: v_fmac_f32_e64 v11, s64, s59
  048c: v_subrev_f32_e32 v10, s36, v10
  0490: v_fmac_f32_e64 v18, -v15, s9
  0498: v_fmac_f32_e64 v19, s64, s13
  04a0: v_readfirstlane_b32 s15, v10
  04a4: v_mul_legacy_f32_e32 v10, s1, v9
  04a8: v_add_f32_e32 v18, s7, v18
  04ac: v_fma_f32 v10, -v12, s5, -v10
  04b4: v_mul_legacy_f32_e32 v12, s6, v12
  04b8: v_subrev_f32_e32 v18, s37, v18
  04bc: s_mov_b64 s[4:5], exec
  04c0: v_fmac_f32_e64 v10, -v15, s9
  04c8: v_fma_f32 v9, v9, s2, -v12
  04d0: v_min_f32_e32 v12, v13, v16
  04d4: v_add_f32_e32 v10, s7, v10
  04d8: v_fmac_f32_e64 v9, -v15, s10
  04e0: v_readfirstlane_b32 s7, v18
  04e4: v_subrev_f32_e32 v23, s37, v10
  04e8: v_add_f32_e32 v9, s11, v9
  04ec: v_mul_legacy_f32_e32 v10, s48, v23
  04f0: v_mul_legacy_f32_e64 v18, s48, s7
  04f8: v_subrev_f32_e32 v9, s38, v9
  04fc: v_fmac_f32_e64 v10, s68, s15
  0504: v_fmac_f32_e64 v18, s68, s8
  050c: v_readfirstlane_b32 s6, v9
  0510: v_fmac_f32_e64 v10, s64, s61
  0518: v_fmac_f32_e64 v18, s64, s6
  0520: v_max_f32_e32 v17, v11, v10
  0524: v_min_f32_e32 v13, v11, v10
  0528: v_min_f32_e32 v11, v8, v14
  052c: v_max3_f32 v9, v18, v19, v17
  0534: v_mov_b32_e32 v15, v9
  0538: v_min3_f32 v10, v18, v19, v13
  0540: v_max3_f32 v9, v22, v21, v15
  0548: v_min3_f32 v8, v12, v11, v10
  0550: v_add_f32_e32 v9, s46, v9
  0554: v_subrev_f32_e32 v10, s33, v5
  0558: v_mov_b32_e32 v11, 0
  055c: v_sub_f32_e64 v12, v9, v8 div:2
  0564: v_mul_legacy_f32_e32 v15, s48, v10
  0568: v_subrev_f32_e32 v9, s32, v4
  056c: v_subrev_f32_e32 v8, s34, v6
  0570: v_fmac_f32_e32 v15, s68, v9
  0574: v_fmac_f32_e32 v15, s64, v8
  0578: v_cmpx_le_f32_e64 |v15|, v12
  0580: s_cbranch_execz 0x8b                                 ; -> L_07b0
  0584: s_nop 0
  0588: s_add_i32 s35, s35, 32
  058c: s_buffer_load_dwordx4 s[0:3], s[28:31], s35
  0594: s_waitcnt lgkmcnt(0)
  0598: v_mul_legacy_f32_e64 v11, s1, s1
  05a0: v_fmac_f32_e64 v11, s0, s0
  05a8: v_fmac_f32_e64 v11, s2, s2
  05b0: v_rsq_f32_e32 v11, v11
  05b4: v_mul_legacy_f32_e32 v12, s1, v11
  05b8: v_mul_legacy_f32_e32 v22, s2, v11
  05bc: v_mul_legacy_f32_e32 v21, s0, v11
  05c0: v_readfirstlane_b32 s2, v12
  05c4: v_mul_legacy_f32_e64 v11, s2, s53
  05cc: v_mul_legacy_f32_e64 v12, s2, s49
  05d4: v_mul_legacy_f32_e32 v14, s2, v20
  05d8: v_mul_legacy_f32_e32 v15, s2, v23
  05dc: v_mul_legacy_f32_e64 v16, s2, s7
  05e4: v_fmac_f32_e32 v11, s51, v21
  05e8: v_fmac_f32_e32 v12, s42, v21
  05ec: v_fmac_f32_e32 v14, s58, v21
  05f0: v_fmac_f32_e32 v15, s15, v21
  05f4: v_mul_legacy_f32_e64 v17, s2, s57
  05fc: v_fmac_f32_e32 v16, s8, v21
  0600: v_fmac_f32_e32 v11, s52, v22
  0604: v_fmac_f32_e32 v12, s14, v22
  0608: v_fmac_f32_e32 v14, s59, v22
  060c: v_fmac_f32_e32 v17, s12, v21
  0610: v_fmac_f32_e32 v15, s61, v22
  0614: v_mul_legacy_f32_e64 v13, s2, s56
  061c: v_mul_legacy_f32_e64 v18, s2, s43
  0624: v_fmac_f32_e32 v16, s6, v22
  0628: v_fmac_f32_e32 v17, s13, v22
  062c: v_min_f32_e32 v19, v14, v15
  0630: v_max_f32_e32 v14, v14, v15
  0634: v_min_f32_e32 v15, v11, v12
  0638: v_fmac_f32_e32 v13, s54, v21
  063c: v_fmac_f32_e32 v18, s39, v21
  0640: v_readfirstlane_b32 s0, v15
  0644: v_max3_f32 v15, v16, v17, v14
  064c: v_fmac_f32_e32 v13, s55, v22
  0650: v_fmac_f32_e32 v18, s41, v22
  0654: v_min3_f32 v19, v16, v17, v19
  065c: v_max_f32_e32 v17, v11, v12
  0660: v_mov_b32_e32 v11, v15
  0664: v_mul_legacy_f32_e32 v15, s2, v10
  0668: v_min_f32_e32 v16, v13, v18
  066c: v_max_f32_e32 v14, v13, v18
  0670: v_min3_f32 v12, s0, v16, v19
  0678: v_fmac_f32_e32 v15, v9, v21
  067c: v_max3_f32 v14, v17, v14, v11
  0684: v_sub_f32_e32 v11, s46, v12
  0688: v_fmac_f32_e32 v15, v8, v22
  068c: s_mov_b64 s[0:1], exec
  0690: v_add_f32_e64 v12, v11, v14 div:2
  0698: v_mov_b32_e32 v11, 0
  069c: v_cmpx_le_f32_e64 |v15|, v12
  06a4: s_cbranch_execz 66                                   ; -> L_07b0
  06a8: v_mul_legacy_f32_e32 v11, s68, v22
  06ac: v_mul_legacy_f32_e64 v12, s64, s2
  06b4: v_mul_legacy_f32_e32 v13, s48, v21
  06b8: v_fma_f32 v11, v21, s64, -v11
  06c0: v_fma_f32 v12, v22, s48, -v12
  06c8: v_fma_f32 v13, s2, s68, -v13
  06d0: v_mul_legacy_f32_e32 v14, v11, v11
  06d4: v_fmac_f32_e32 v14, v12, v12
  06d8: v_fmac_f32_e32 v14, v13, v13
  06dc: v_rsq_f32_e32 v14, v14
  06e0: v_mul_legacy_f32_e32 v11, v11, v14
  06e4: v_mul_legacy_f32_e32 v12, v12, v14
  06e8: v_mul_legacy_f32_e32 v13, v13, v14
  06ec: v_mul_legacy_f32_e32 v20, v20, v11
  06f0: v_mul_legacy_f32_e32 v21, v23, v11
  06f4: v_mul_legacy_f32_e32 v14, s53, v11
  06f8: v_mul_legacy_f32_e32 v15, s49, v11
  06fc: v_mul_legacy_f32_e32 v16, s56, v11
  0700: v_mul_legacy_f32_e32 v17, s43, v11
  0704: v_mul_legacy_f32_e32 v18, s7, v11
  0708: v_mul_legacy_f32_e32 v19, s57, v11
  070c: v_fmac_f32_e32 v20, s58, v12
  0710: v_fmac_f32_e32 v21, s15, v12
  0714: v_fmac_f32_e32 v14, s51, v12
  0718: v_fmac_f32_e32 v15, s42, v12
  071c: v_fmac_f32_e32 v16, s54, v12
  0720: v_fmac_f32_e32 v17, s39, v12
  0724: v_fmac_f32_e32 v18, s8, v12
  0728: v_fmac_f32_e32 v19, s12, v12
  072c: v_fmac_f32_e32 v20, s59, v13
  0730: v_fmac_f32_e32 v21, s61, v13
  0734: v_fmac_f32_e32 v14, s52, v13
  0738: v_fmac_f32_e32 v15, s14, v13
  073c: v_fmac_f32_e32 v16, s55, v13
  0740: v_fmac_f32_e32 v17, s41, v13
  0744: v_min_f32_e32 v22, v20, v21
  0748: v_fmac_f32_e32 v18, s6, v13
  074c: v_fmac_f32_e32 v19, s13, v13
  0750: v_max_f32_e32 v20, v20, v21
  0754: v_min_f32_e32 v23, v14, v15
  0758: v_min_f32_e32 v24, v16, v17
  075c: v_mul_legacy_f32_e32 v10, v10, v11
  0760: v_min3_f32 v21, v18, v19, v22
  0768: v_max_f32_e32 v11, v14, v15
  076c: v_max_f32_e32 v14, v16, v17
  0770: v_max3_f32 v17, v18, v19, v20
  0778: v_fmac_f32_e32 v10, v9, v12
  077c: v_min3_f32 v16, v23, v24, v21
  0784: v_max3_f32 v9, v11, v14, v17
  078c: v_fmac_f32_e32 v10, v8, v13
  0790: v_sub_f32_e32 v11, s46, v16
  0794: v_add_f32_e64 v8, v11, v9 div:2
  079c: v_cmp_le_f32_e64 s[2:3], |v10|, v8
  07a4: v_cndmask_b32_e64 v11, 0, -1, s[2:3]
  07ac: s_nop 0
L_07b0:
  07b0: s_mov_b64 exec, s[4:5]
  07b4: s_branch 76                                          ; -> L_08e8
L_07b8:
  07b8: v_sub_f32_e32 v9, s33, v5
  07bc: v_sub_f32_e32 v14, s32, v4
  07c0: v_sub_f32_e32 v10, s34, v6
  07c4: s_addk_i32 s0, 0x5a8
  07c8: v_mul_legacy_f32_e32 v11, v9, v9
  07cc: s_lshl_b32 s0, s0, 4
  07d0: s_buffer_load_dwordx16 s[0:15], s[24:27], s0
  07d8: v_fmac_f32_e32 v11, v14, v14
  07dc: v_fmac_f32_e32 v11, v10, v10
  07e0: v_rsq_f32_e32 v12, v11
  07e4: v_sqrt_f32_e32 v11, v11
  07e8: s_waitcnt lgkmcnt(0)
  07ec: v_cmp_lg_f32_e64 vcc, s14, 0
  07f4: v_mul_legacy_f32_e32 v18, v12, v14
  07f8: v_mul_legacy_f32_e32 v14, v12, v9
  07fc: v_mul_legacy_f32_e32 v13, v12, v10
  0800: v_min_f32_e32 v11, s47, v11
  0804: v_fma_f32 v8, v18, v11, v4
  080c: v_fma_f32 v9, v14, v11, v5
  0814: v_fma_f32 v10, v13, v11, v6
  081c: v_subrev_f32_e32 v8, s32, v8
  0820: v_subrev_f32_e32 v9, s33, v9
  0824: v_subrev_f32_e32 v10, s34, v10
  0828: v_mul_legacy_f32_e32 v11, s0, v8
  082c: v_mul_legacy_f32_e32 v12, s1, v8
  0830: v_mul_legacy_f32_e32 v8, s2, v8
  0834: v_fmac_f32_e32 v11, s4, v9
  0838: v_fmac_f32_e32 v12, s5, v9
  083c: v_fmac_f32_e32 v8, s6, v9
  0840: v_mov_b32_e32 v9, s14
  0844: v_fmac_f32_e32 v11, s8, v10
  0848: v_fmac_f32_e32 v12, s9, v10
  084c: v_fmac_f32_e32 v8, s10, v10
  0850: v_cndmask_b32_e32 v9, 0x38d1b717, v9, vcc            ; 0x38d1b717=0.0001f
  0858: v_fma_f32 v10, s13, v8, 1.0
  0860: v_fmac_f32_e64 v10, -s14, v12
  0868: v_mul_legacy_f32_e32 v12, 4.0, v12
  086c: v_mul_legacy_f32_e32 v15, v10, v10
  0870: v_fmac_f32_e32 v15, v12, v9
  0874: v_add_f32_e32 v9, v9, v9
  0878: v_sqrt_f32_e32 v12, v15
  087c: v_rcp_f32_e32 v9, v9
  0880: v_sub_f32_e32 v10, v12, v10
  0884: v_mul_legacy_f32_e32 v9, v10, v9
  0888: v_fma_f32 v10, v9, s14, 1.0
  0890: v_rcp_f32_e32 v10, v10
  0894: v_mul_legacy_f32_e32 v8, v8, v10
  0898: v_fma_f32 v10, v9, s15, 1.0
  08a0: v_mul_legacy_f32_e32 v9, v9, v9
  08a4: v_fmac_f32_e32 v10, s12, v8
  08a8: v_fmac_f32_e32 v9, v8, v8
  08ac: v_rcp_f32_e32 v10, v10
  08b0: v_mul_legacy_f32_e32 v10, v11, v10
  08b4: v_fmac_f32_e32 v9, v10, v10
  08b8: v_sqrt_f32_e32 v8, v9
  08bc: v_fma_f32 v9, s3, -v8, s3 clamp
  08c4: v_fma_f32 v10, s7, -v8, s7 clamp
  08cc: v_fma_f32 v8, s11, -v8, s11 clamp
  08d4: v_mul_legacy_f32_e32 v9, v10, v9
  08d8: v_mul_legacy_f32_e32 v8, v9, v8
  08dc: v_cmp_lt_f32_e32 vcc, 0, v8
  08e0: v_cndmask_b32_e64 v11, 0, -1, vcc
L_08e8:
  08e8: s_mov_b64 s[0:1], exec
  08ec: v_cmpx_eq_u32_e32 -1, v11
  08f0: s_lshr_b32 s4, s45, 5
  08f4: s_and_b32 s6, s45, 31
  08f8: s_cmp_eq_u32 s4, 0
  08fc: s_cselect_b64 s[2:3], exec, 0
  0900: s_cmp_eq_u32 s4, 1
  0904: s_cselect_b64 s[4:5], exec, 0
  0908: v_cndmask_b32_e64 v8, v7, v3, s[4:5]
  0910: v_lshl_or_b32 v8, 1, s6, v8
  0918: v_cndmask_b32_e64 v7, v7, v8, s[2:3]
  0920: v_cndmask_b32_e64 v3, v3, v8, s[4:5]
  0928: s_mov_b64 exec, s[0:1]
  092c: s_add_i32 s45, s45, 1
  0930: s_cmp_eq_u32 s45, s44
  0934: s_cbranch_scc0 -542                                  ; -> L_00c0
  0938: s_branch 3                                           ; -> L_0948
L_093c:
  093c: v_mov_b32_e32 v7, 0
  0940: v_mov_b32_e32 v3, v7
  0944: s_nop 0
L_0948:
  0948: v_lshlrev_b32_e32 v2, 1, v2
  094c: v_mov_b32_e32 v5, v3
  0950: v_mov_b32_e32 v4, v3
  0954: v_mov_b32_e32 v6, v3
  0958: v_mov_b32_e32 v10, v7
  095c: v_or_b32_e32 v11, 1, v2
  0960: v_mov_b32_e32 v9, v7
  0964: v_mov_b32_e32 v8, v7
  0968: image_store v[7:10], v[0:2], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  0970: image_store v[3:6], [v0,v1,v11], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  097c: s_endpgm
