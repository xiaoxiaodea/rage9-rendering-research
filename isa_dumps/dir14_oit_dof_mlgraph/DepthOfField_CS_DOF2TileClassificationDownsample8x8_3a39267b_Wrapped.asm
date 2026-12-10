; ============================================================================
; SHADER: DepthOfField:CS_DOF2TileClassificationDownsample8x8_3a39267b_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x830 (1736B, header) | INSNS: 317 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (9 entries):
;   sampler root=immediate_sampler slot= 1 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot= 6 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 84 stride=48 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 89 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 78 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 75 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=  6 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=  8 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=  9 stride=0 dw=4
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=84 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=89 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=78 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=75 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=6 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x030
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s4, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v3, s7, 3, v1
  0014: s_load_dwordx4 s[0:3], s[4:5], 0xa0
  001c: s_load_dwordx4 s[8:11], s[4:5], 0xc0
  0024: v_lshl_add_u32 v2, s6, 3, v0
  002c: s_brev_b32 s18, 40
  0030: v_cvt_f32_u32_e32 v3, v3
  0034: s_mov_b32 s19, 0
  0038: v_lshlrev_b32_e32 v1, 3, v1
  003c: v_cvt_f32_u32_e32 v2, v2
  0040: s_waitcnt lgkmcnt(0)
  0044: s_buffer_load_dwordx2 s[16:17], s[8:11], 16
  004c: s_load_dwordx8 s[8:15], s[4:5], 96
  0054: s_buffer_load_dword s38, s[0:3], 0xa8
  005c: s_buffer_load_dwordx2 s[28:29], s[0:3], 8
  0064: s_waitcnt lgkmcnt(0)
  0068: v_mul_legacy_f32_e32 v2, s16, v2
  006c: v_mul_legacy_f32_e32 v3, s17, v3
  0070: s_mov_b32 s17, 0xc00000
  0078: s_movk_i32 s16, 0x92
  007c: image_gather4_lz v[4:7], v[2:3], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0084: v_nop
  0088: s_load_dwordx4 s[16:19], s[4:5], null
  0090: s_load_dwordx8 s[8:15], s[4:5], 32
  0098: s_waitcnt lgkmcnt(0)
  009c: s_buffer_load_dwordx4 s[24:27], s[16:19], 4
  00a4: s_load_dwordx8 s[16:23], s[4:5], 64
  00ac: s_waitcnt lgkmcnt(0)
  00b0: v_cmp_ge_f32_e64 s[30:31], s24, s26
  00b8: v_cmp_lt_f32_e64 s[32:33], s24, s26
  00c0: s_and_b64 vcc, exec, s[30:31]
  00c4: s_waitcnt vmcnt(0)
  00c8: v_sub_f32_e32 v4, 1.0, v4
  00cc: v_sub_f32_e32 v5, 1.0, v5
  00d0: v_sub_f32_e32 v6, 1.0, v6
  00d4: v_sub_f32_e32 v7, 1.0, v7
  00d8: v_add_f32_e32 v4, s29, v4
  00dc: v_add_f32_e32 v5, s29, v5
  00e0: v_add_f32_e32 v6, s29, v6
  00e4: v_rcp_f32_e32 v4, v4
  00e8: v_rcp_f32_e32 v8, v5
  00ec: v_rcp_f32_e32 v5, v6
  00f0: v_add_f32_e32 v6, s29, v7
  00f4: v_mul_legacy_f32_e32 v7, s28, v4
  00f8: v_rcp_f32_e32 v9, v6
  00fc: v_mul_legacy_f32_e32 v6, s28, v8
  0100: v_mul_legacy_f32_e32 v5, s28, v5
  0104: v_max3_f32 v11, v7, v6, v5
  010c: v_mul_legacy_f32_e32 v8, s28, v9
  0110: v_mov_b32_e32 v9, 0
  0114: v_max_f32_e32 v4, v11, v8
  0118: s_cbranch_vccnz 0x7e                                 ; -> L_0314
  011c: s_buffer_load_dword s27, s[0:3], 0xe8
  0124: v_min3_f32 v5, v7, v6, v5
  012c: v_min_f32_e32 v5, v5, v8
  0130: s_waitcnt lgkmcnt(0)
  0134: s_cmp_eq_u32 s27, 0
  0138: s_cbranch_scc1 43                                    ; -> L_01e8
  013c: s_buffer_load_dwordx4 s[28:31], s[0:3], 80
  0144: s_mov_b64 s[34:35], exec
  0148: s_waitcnt lgkmcnt(0)
  014c: v_cmpx_gt_f32_e32 s29, v5
  0150: s_cbranch_execz 15                                   ; -> L_0190
  0154: v_subrev_f32_e64 v6, s28, s29
  015c: s_buffer_load_dword s27, s[0:3], 0x90
  0164: v_subrev_f32_e32 v5, s28, v5
  0168: v_rcp_f32_e32 v6, v6
  016c: v_mul_legacy_f32_e64 v5, v5, v6 clamp
  0174: v_madak_f32 v6, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  017c: v_mul_legacy_f32_e32 v5, v5, v5
  0180: v_fma_f32 v5, v5, v6, -1.0
  0188: s_waitcnt lgkmcnt(0)
  018c: v_mul_legacy_f32_e32 v6, s27, v5
L_0190:
  0190: s_andn2_b64 exec, s[34:35], exec
  0194: s_cbranch_execz 18                                   ; -> L_01e0
  0198: v_mov_b32_e32 v6, 0
  019c: s_mov_b64 s[28:29], exec
  01a0: v_cmpx_lt_f32_e32 s30, v5
  01a4: s_cbranch_execz 14                                   ; -> L_01e0
  01a8: v_subrev_f32_e64 v6, s30, s31
  01b0: s_buffer_load_dword s27, s[0:3], 0x94
  01b8: v_subrev_f32_e32 v5, s30, v5
  01bc: v_rcp_f32_e32 v6, v6
  01c0: v_mul_legacy_f32_e64 v5, v5, v6 clamp
  01c8: v_mul_legacy_f32_e32 v6, v5, v5
  01cc: v_madak_f32 v5, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  01d4: s_waitcnt lgkmcnt(0)
  01d8: v_mul_legacy_f32_e32 v6, s27, v6
  01dc: v_mul_legacy_f32_e32 v6, v6, v5
L_01e0:
  01e0: s_mov_b64 exec, s[34:35]
  01e4: s_branch 70                                          ; -> L_0300
L_01e8:
  01e8: v_mul_legacy_f32_e32 v6, 0x447a0000, v5              ; 0x447a0000=1000f
  01f0: v_fma_f32 v7, 0x447a0000, v5, -s26                   ; 0x447a0000=1000f
  01fc: s_buffer_load_dword s27, s[0:3], 0xdc
  0204: v_mul_legacy_f32_e64 v8, s25, s38
  020c: s_buffer_load_dwordx2 s[34:35], s[0:3], 0x90
  0214: v_rcp_f32_e32 v6, v6
  0218: s_buffer_load_dword s28, s[0:3], 0xb4
  0220: v_mul_legacy_f32_e32 v6, v7, v6
  0224: v_sub_f32_e64 v7, s26, s24
  022c: v_mul_legacy_f32_e32 v6, v8, v6
  0230: v_rcp_f32_e32 v7, v7
  0234: s_waitcnt lgkmcnt(0)
  0238: v_cmp_le_f32_e64 s[30:31], s35, 0
  0240: v_mul_legacy_f32_e32 v7, s24, v7
  0244: v_mul_legacy_f32_e32 v6, v6, v7
  0248: v_med3_f32 v6, v6, -1.0, 1.0
  0250: v_mul_legacy_f32_e64 v6, s27, v6 div:2
  0258: v_mul_legacy_f32_e32 v6, s28, v6
  025c: v_cmp_le_f32_e64 s[28:29], s34, 0
  0264: s_and_b64 s[28:29], s[28:29], s[30:31]
  0268: s_and_b64 vcc, exec, s[28:29]
  026c: s_cbranch_vccnz 36                                   ; -> L_0300
  0270: s_buffer_load_dwordx4 s[28:31], s[0:3], 80
  0278: s_mov_b64 s[36:37], exec
  027c: s_waitcnt lgkmcnt(0)
  0280: v_cmpx_gt_f32_e32 s29, v5
  0284: v_subrev_f32_e64 v7, s28, s29
  028c: v_subrev_f32_e32 v5, s28, v5
  0290: v_rcp_f32_e32 v7, v7
  0294: v_mul_legacy_f32_e64 v5, v5, v7 clamp
  029c: v_madak_f32 v7, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  02a4: v_mul_legacy_f32_e32 v5, v5, v5
  02a8: v_fma_f32 v5, v5, v7, -1.0
  02b0: v_mul_legacy_f32_e32 v5, s34, v5
  02b4: v_min_f32_e32 v6, v6, v5
  02b8: s_andn2_b64 exec, s[36:37], exec
  02bc: s_cbranch_execz 14                                   ; -> L_02f8
  02c0: s_mov_b64 s[28:29], exec
  02c4: v_cmpx_lt_f32_e32 s30, v5
  02c8: v_subrev_f32_e64 v7, s30, s31
  02d0: v_subrev_f32_e32 v5, s30, v5
  02d4: v_rcp_f32_e32 v7, v7
  02d8: v_mul_legacy_f32_e64 v5, v5, v7 clamp
  02e0: v_mul_legacy_f32_e32 v7, v5, v5
  02e4: v_madak_f32 v5, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  02ec: v_mul_legacy_f32_e32 v7, s35, v7
  02f0: v_mul_legacy_f32_e32 v5, v7, v5
  02f4: v_max_f32_e32 v6, v6, v5
L_02f8:
  02f8: s_mov_b64 exec, s[36:37]
  02fc: s_nop 0
L_0300:
  0300: s_mov_b32 s27, 0xc1b80000                            ; 0xc1b80000=-23f
  0308: v_med3_f32 v9, v6, s27, 0x41b80000                   ; 0x41b80000=23f
L_0314:
  0314: v_and_b32_e32 v5, 0x7fffffff, v9
  031c: v_mov_b32_e32 v6, 0
  0320: s_andn2_b64 vcc, exec, s[32:33]
  0324: s_cbranch_vccnz 0x7b                                 ; -> L_0514
  0328: s_buffer_load_dword s27, s[0:3], 0xe8
  0330: s_waitcnt lgkmcnt(0)
  0334: s_cmp_eq_u32 s27, 0
  0338: s_cbranch_scc1 43                                    ; -> L_03e8
  033c: s_buffer_load_dwordx4 s[24:27], s[0:3], 80
  0344: s_mov_b64 s[28:29], exec
  0348: s_waitcnt lgkmcnt(0)
  034c: v_cmpx_gt_f32_e32 s25, v4
  0350: s_cbranch_execz 15                                   ; -> L_0390
  0354: v_subrev_f32_e64 v6, s24, s25
  035c: s_buffer_load_dword s30, s[0:3], 0x90
  0364: v_subrev_f32_e32 v4, s24, v4
  0368: v_rcp_f32_e32 v6, v6
  036c: v_mul_legacy_f32_e64 v4, v4, v6 clamp
  0374: v_madak_f32 v6, -2.0, v4, 0x40400000                 ; 0x40400000=3f
  037c: v_mul_legacy_f32_e32 v4, v4, v4
  0380: v_fma_f32 v4, v4, v6, -1.0
  0388: s_waitcnt lgkmcnt(0)
  038c: v_mul_legacy_f32_e32 v6, s30, v4
L_0390:
  0390: s_andn2_b64 exec, s[28:29], exec
  0394: s_cbranch_execz 18                                   ; -> L_03e0
  0398: v_mov_b32_e32 v6, 0
  039c: s_mov_b64 s[24:25], exec
  03a0: v_cmpx_lt_f32_e32 s26, v4
  03a4: s_cbranch_execz 14                                   ; -> L_03e0
  03a8: v_subrev_f32_e64 v6, s26, s27
  03b0: s_buffer_load_dword s0, s[0:3], 0x94
  03b8: v_subrev_f32_e32 v4, s26, v4
  03bc: v_rcp_f32_e32 v6, v6
  03c0: v_mul_legacy_f32_e64 v4, v4, v6 clamp
  03c8: v_mul_legacy_f32_e32 v6, v4, v4
  03cc: v_madak_f32 v4, -2.0, v4, 0x40400000                 ; 0x40400000=3f
  03d4: s_waitcnt lgkmcnt(0)
  03d8: v_mul_legacy_f32_e32 v6, s0, v6
  03dc: v_mul_legacy_f32_e32 v6, v6, v4
L_03e0:
  03e0: s_mov_b64 exec, s[28:29]
  03e4: s_branch 70                                          ; -> L_0500
L_03e8:
  03e8: v_mul_legacy_f32_e32 v6, 0x447a0000, v4              ; 0x447a0000=1000f
  03f0: v_fma_f32 v7, 0x447a0000, v4, -s26                   ; 0x447a0000=1000f
  03fc: s_buffer_load_dword s27, s[0:3], 0xdc
  0404: v_mul_legacy_f32_e64 v8, s25, s38
  040c: v_rcp_f32_e32 v6, v6
  0410: v_mul_legacy_f32_e32 v6, v7, v6
  0414: v_sub_f32_e64 v7, s26, s24
  041c: v_mul_legacy_f32_e32 v6, v8, v6
  0420: v_rcp_f32_e32 v7, v7
  0424: v_mul_legacy_f32_e32 v7, s24, v7
  0428: s_buffer_load_dwordx2 s[24:25], s[0:3], 0x90
  0430: s_buffer_load_dword s26, s[0:3], 0xb4
  0438: v_mul_legacy_f32_e32 v6, v6, v7
  043c: v_med3_f32 v6, v6, -1.0, 1.0
  0444: s_waitcnt lgkmcnt(0)
  0448: v_mul_legacy_f32_e64 v6, s27, v6 div:2
  0450: v_cmp_le_f32_e64 s[28:29], s25, 0
  0458: v_mul_legacy_f32_e32 v6, s26, v6
  045c: v_cmp_le_f32_e64 s[26:27], s24, 0
  0464: s_and_b64 s[26:27], s[26:27], s[28:29]
  0468: s_and_b64 vcc, exec, s[26:27]
  046c: s_cbranch_vccnz 36                                   ; -> L_0500
  0470: s_buffer_load_dwordx4 s[0:3], s[0:3], 80
  0478: s_mov_b64 s[26:27], exec
  047c: s_waitcnt lgkmcnt(0)
  0480: v_cmpx_gt_f32_e32 s1, v4
  0484: v_subrev_f32_e64 v7, s0, s1
  048c: v_subrev_f32_e32 v4, s0, v4
  0490: v_rcp_f32_e32 v7, v7
  0494: v_mul_legacy_f32_e64 v4, v4, v7 clamp
  049c: v_madak_f32 v7, -2.0, v4, 0x40400000                 ; 0x40400000=3f
  04a4: v_mul_legacy_f32_e32 v4, v4, v4
  04a8: v_fma_f32 v4, v4, v7, -1.0
  04b0: v_mul_legacy_f32_e32 v4, s24, v4
  04b4: v_min_f32_e32 v6, v6, v4
  04b8: s_andn2_b64 exec, s[26:27], exec
  04bc: s_cbranch_execz 14                                   ; -> L_04f8
  04c0: s_mov_b64 s[0:1], exec
  04c4: v_cmpx_lt_f32_e32 s2, v4
  04c8: v_subrev_f32_e64 v7, s2, s3
  04d0: v_subrev_f32_e32 v4, s2, v4
  04d4: v_rcp_f32_e32 v7, v7
  04d8: v_mul_legacy_f32_e64 v4, v4, v7 clamp
  04e0: v_mul_legacy_f32_e32 v7, v4, v4
  04e4: v_madak_f32 v4, -2.0, v4, 0x40400000                 ; 0x40400000=3f
  04ec: v_mul_legacy_f32_e32 v7, s25, v7
  04f0: v_mul_legacy_f32_e32 v4, v7, v4
  04f4: v_max_f32_e32 v6, v6, v4
L_04f8:
  04f8: s_mov_b64 exec, s[26:27]
  04fc: s_nop 0
L_0500:
  0500: s_mov_b32 s0, 0xc1b80000                             ; 0xc1b80000=-23f
  0508: v_med3_f32 v6, v6, s0, 0x41b80000                    ; 0x41b80000=23f
L_0514:
  0514: s_mov_b32 s27, 0
  0518: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0520: s_mov_b32 s25, 0xc00000
  0528: s_movk_i32 s24, 0x92
  052c: s_mov_b32 s3, 0
  0530: image_sample_lz v[18:21], v[2:3], s[16:23], s[24:27] dmask:0xf dim:SQ_RSRC_IMG_2D
  0538: s_brev_b32 s2, 40
  053c: s_mov_b32 s1, 0xc00000
  0544: s_movk_i32 s0, 0x92
  0548: v_min_f32_e64 v4, v5, |v6|
  0550: image_gather4_lz v[10:13], v[2:3], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0558: v_max_f32_e64 v5, v5, |v6|
  0560: v_sub_nc_u32_e32 v0, 0, v0
  0564: ds_swizzle_b32 v6, v4 offset:swizzle(SWAP,1)
  056c: s_waitcnt lgkmcnt(0)
  0570: v_min_f32_e32 v4, v4, v6
  0574: ds_swizzle_b32 v6, v4 offset:swizzle(SWAP,2)
  057c: s_waitcnt lgkmcnt(0)
  0580: v_min_f32_e32 v4, v4, v6
  0584: ds_swizzle_b32 v6, v4 offset:swizzle(SWAP,8)
  058c: s_waitcnt lgkmcnt(0)
  0590: v_min_f32_e32 v4, v4, v6
  0594: ds_swizzle_b32 v6, v4 offset:swizzle(SWAP,16)
  059c: s_waitcnt lgkmcnt(0)
  05a0: v_min_f32_e32 v4, v4, v6
  05a4: s_waitcnt vmcnt(1)
  05a8: v_max3_f32 v2, v18, v19, v20
  05b0: v_max_f32_e32 v2, v2, v21
  05b4: s_waitcnt vmcnt(0)
  05b8: v_max3_f32 v3, v10, v11, v12
  05c0: v_max3_f32 v2, v3, v13, v2
  05c8: ds_swizzle_b32 v3, v5 offset:swizzle(SWAP,1)
  05d0: ds_swizzle_b32 v7, v2 offset:swizzle(SWAP,1)
  05d8: s_waitcnt lgkmcnt(1)
  05dc: v_max_f32_e32 v3, v5, v3
  05e0: s_waitcnt lgkmcnt(0)
  05e4: v_max_f32_e32 v2, v2, v7
  05e8: ds_swizzle_b32 v5, v3 offset:swizzle(SWAP,2)
  05f0: ds_swizzle_b32 v7, v2 offset:swizzle(SWAP,2)
  05f8: s_waitcnt lgkmcnt(1)
  05fc: v_max_f32_e32 v3, v3, v5
  0600: s_waitcnt lgkmcnt(0)
  0604: v_max_f32_e32 v2, v2, v7
  0608: ds_swizzle_b32 v5, v3 offset:swizzle(SWAP,8)
  0610: ds_swizzle_b32 v7, v2 offset:swizzle(SWAP,8)
  0618: s_waitcnt lgkmcnt(1)
  061c: v_max_f32_e32 v3, v3, v5
  0620: s_waitcnt lgkmcnt(0)
  0624: v_max_f32_e32 v2, v2, v7
  0628: ds_swizzle_b32 v5, v3 offset:swizzle(SWAP,16)
  0630: ds_swizzle_b32 v7, v2 offset:swizzle(SWAP,16)
  0638: s_waitcnt lgkmcnt(1)
  063c: v_max_f32_e32 v3, v3, v5
  0640: s_waitcnt lgkmcnt(0)
  0644: v_max_f32_e32 v5, v2, v7
  0648: ds_swizzle_b32 v6, v3 offset:swizzle(SWAP,4)
  0650: ds_swizzle_b32 v2, v4 offset:swizzle(SWAP,4)
  0658: ds_swizzle_b32 v7, v5 offset:swizzle(SWAP,4)
  0660: s_waitcnt lgkmcnt(2)
  0664: v_max_f32_e32 v3, v3, v6
  0668: s_waitcnt lgkmcnt(1)
  066c: v_min_f32_e32 v2, v4, v2
  0670: s_waitcnt lgkmcnt(0)
  0674: v_max_f32_e32 v4, v5, v7
  0678: v_readlane_b32 s0, v3, 32
  0680: v_readlane_b32 s1, v2, 32
  0688: v_readlane_b32 s2, v4, 32
  0690: v_cmpx_eq_u32_e32 v1, v0
  0694: s_cbranch_execz 11                                   ; -> L_06c4
  0698: s_load_dwordx8 s[8:15], s[4:5], 0x80
  06a0: v_mov_b32_e32 v1, s7
  06a4: v_mov_b32_e32 v0, s6
  06a8: v_mov_b32_e32 v6, 0
  06ac: v_max_f32_e32 v4, s2, v4
  06b0: v_min_f32_e32 v5, s1, v2
  06b4: v_max_f32_e32 v3, s0, v3
  06b8: s_waitcnt lgkmcnt(0)
  06bc: image_store v[3:6], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_06c4:
  06c4: s_endpgm
