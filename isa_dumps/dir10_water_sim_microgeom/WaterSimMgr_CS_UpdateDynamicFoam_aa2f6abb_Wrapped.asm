; ============================================================================
; SHADER: WaterSimMgr:CS_UpdateDynamicFoam_aa2f6abb_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x75c (1524B, header) | INSNS: 313 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=124 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=122 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=121 stride=112 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=120 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 13 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 14 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 11 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=88 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=87 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=94 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=95 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=86 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=93 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=84 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=124 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=122 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=121 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=120 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=13 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=14 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=11 tbl_off=0x030
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s28, s5
  0008: s_mov_b32 s29, 0
  000c: v_lshl_add_u32 v0, s6, 4, v0
  0014: s_load_dwordx8 s[8:15], s[28:29], 96
  001c: v_lshl_add_u32 v1, s7, 4, v1
  0024: v_mov_b32_e32 v2, 0
  0028: s_mov_b32 s30, exec_lo
  002c: v_mov_b32_e32 v3, v2
  0030: v_mov_b32_e32 v6, v2
  0034: s_waitcnt lgkmcnt(0)
  0038: image_load v4, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0040: s_load_dwordx8 s[0:7], s[28:29], 0xa0
  0048: v_nop
  004c: s_load_dwordx8 s[8:15], s[28:29], 0x80
  0054: s_waitcnt vmcnt(0)
  0058: v_lshrrev_b32_e32 v5, 2, v4
  005c: v_and_b32_e32 v7, 1, v5
  0060: v_mov_b32_e32 v5, v2
  0064: v_cmpx_eq_u32_e32 1, v7
  0068: s_cbranch_execz 0x153                                ; -> L_05b8
  006c: s_load_dwordx4 s[16:19], s[28:29], 32
  0074: v_lshrrev_b32_e32 v16, 16, v4
  0078: v_mov_b32_e32 v2, 0
  007c: s_mov_b32 s31, exec_lo
  0080: v_mov_b32_e32 v3, v2
  0084: v_mov_b32_e32 v6, v2
  0088: s_waitcnt lgkmcnt(0)
  008c: buffer_load_dword v4, v16, s[16:19], 0 idxen
  0094: buffer_load_dword v5, v16, s[16:19], 0 idxen offset:8
  009c: s_waitcnt vmcnt(1)
  00a0: v_cmp_ne_u32_e32 vcc_lo, 0, v4
  00a4: s_waitcnt vmcnt(0)
  00a8: v_cndmask_b32_e32 v4, 0, v5, vcc_lo
  00ac: v_mov_b32_e32 v5, v2
  00b0: v_cmpx_lt_i32_e32 -1, v4
  00b4: s_cbranch_execz 0x140                                ; -> L_05b8
  00b8: s_nop 0
  00bc: s_nop 0
  00c0: s_nop 0
  00c4: buffer_load_dword v3, v16, s[16:19], 0 idxen offset:4
  00cc: v_nop
  00d0: s_load_dwordx4 s[16:19], s[28:29], 64
  00d8: s_load_dwordx4 s[20:23], s[28:29], 0xc0
  00e0: v_cvt_f32_u32_e32 v5, v0
  00e4: v_cvt_f32_u32_e32 v6, v1
  00e8: v_mov_b32_e32 v2, 0
  00ec: s_mov_b32 s35, 0
  00f0: s_waitcnt lgkmcnt(0)
  00f4: buffer_load_dwordx2 v[7:8], v16, s[16:19], 0 idxen offset:16
  00fc: buffer_load_dwordx2 v[46:47], v16, s[16:19], 0 idxen offset:24
  0104: buffer_load_dword v13, v16, s[16:19], 0 idxen offset:88
  010c: buffer_load_dword v9, v16, s[16:19], 0 idxen offset:92
  0114: buffer_load_dword v11, v16, s[16:19], 0 idxen offset:40
  011c: buffer_load_dword v43, v16, s[16:19], 0 idxen offset:56
  0124: buffer_load_dword v14, v16, s[16:19], 0 idxen offset:60
  012c: buffer_load_dword v17, v16, s[16:19], 0 idxen offset:72
  0134: buffer_load_dword v20, v16, s[16:19], 0 idxen offset:84
  013c: s_buffer_load_dwordx4 s[24:27], s[20:23], null
  0144: s_load_dwordx4 s[20:23], s[28:29], null
  014c: s_waitcnt lgkmcnt(0)
  0150: v_fma_f32 v16, s26, v5, s24
  0158: v_fma_f32 v18, s27, v6, s25
  0160: v_mov_b32_e32 v5, v2
  0164: v_mov_b32_e32 v6, v2
  0168: s_mov_b32 s24, exec_lo
  016c: s_mov_b32 s25, exec_lo
  0170: s_mov_b32 s26, 0x3ecccccd                            ; 0x3ecccccd=0.4f
  0178: s_waitcnt vmcnt(9)
  017c: v_add_nc_u32_e32 v19, -1, v3
  0180: v_mov_b32_e32 v3, v2
  0184: s_cmp_lt_i32 s35, 1
  0188: s_cbranch_scc0 5                                     ; -> L_01a0
  018c: s_branch 28                                          ; -> L_0200
L_0190:
  0190: s_and_b32 exec_lo, s27, s25
  0194: s_add_i32 s35, s35, 1
  0198: s_cmp_lt_i32 s35, 1
  019c: s_cbranch_scc1 24                                    ; -> L_0200
L_01a0:
  01a0: s_waitcnt vmcnt(8)
  01a4: v_add_nc_u32_e32 v7, s35, v19
  01a8: buffer_load_dword v15, v7, s[20:23], 0 idxen
  01b0: s_waitcnt vmcnt(0)
  01b4: buffer_load_dwordx2 v[7:8], v15, s[16:19], 0 idxen offset:16
  01bc: buffer_load_dwordx2 v[46:47], v15, s[16:19], 0 idxen offset:24
  01c4: buffer_load_dword v11, v15, s[16:19], 0 idxen offset:40
  01cc: buffer_load_dword v43, v15, s[16:19], 0 idxen offset:56
  01d4: buffer_load_dword v14, v15, s[16:19], 0 idxen offset:60
  01dc: buffer_load_dword v17, v15, s[16:19], 0 idxen offset:72
  01e4: buffer_load_dword v20, v15, s[16:19], 0 idxen offset:84
  01ec: buffer_load_dword v13, v15, s[16:19], 0 idxen offset:88
  01f4: buffer_load_dword v9, v15, s[16:19], 0 idxen offset:92
  01fc: s_nop 0
L_0200:
  0200: s_waitcnt vmcnt(1)
  0204: v_and_b32_e32 v21, 1, v17
  0208: s_mov_b32 s27, exec_lo
  020c: v_cmpx_eq_u32_e32 1, v21
  0210: s_cbranch_execz 0xe3                                 ; -> L_05a0
  0214: s_nop 0
  0218: s_mov_b32 s28, exec_lo
  021c: v_cmpx_eq_u32_e32 5, v11
  0220: s_cbranch_execz 81                                   ; -> L_0368
  0224: s_nop 0
  0228: v_sub_f32_e32 v22, v16, v7
  022c: v_sub_f32_e32 v21, v18, v8
  0230: v_mul_legacy_f32_e32 v24, v47, v47
  0234: s_mov_b32 s29, exec_lo
  0238: v_mul_legacy_f32_e32 v23, v22, v22
  023c: v_fmac_f32_e32 v24, v46, v46
  0240: v_fmac_f32_e32 v23, v21, v21
  0244: v_sqrt_f32_e32 v25, v23
  0248: v_cmpx_lt_f32_e32 0, v24
  024c: s_cbranch_execz 44                                   ; -> L_0300
  0250: v_sub_f32_e32 v23, v46, v7
  0254: v_sub_f32_e32 v24, v47, v8
  0258: v_mov_b32_e32 v26, 0
  025c: s_mov_b32 s32, exec_lo
  0260: v_mul_legacy_f32_e32 v27, v23, v23
  0264: v_fmac_f32_e32 v27, v24, v24
  0268: v_sqrt_f32_e32 v29, v27
  026c: v_cmpx_le_f32_e32 0x358637bd, v29                    ; 0x358637bd=1e-06f
  0274: s_cbranch_execz 26                                   ; -> L_02e0
  0278: s_mov_b32 s33, exec_lo
  027c: v_rsq_f32_e32 v26, v27
  0280: v_rcp_f32_e32 v29, v29
  0284: v_mul_legacy_f32_e32 v27, v26, v24
  0288: v_mul_legacy_f32_e32 v28, v26, v23
  028c: v_mul_legacy_f32_e32 v15, v21, v27
  0290: v_fmac_f32_e32 v15, v22, v28
  0294: v_mul_legacy_f32_e32 v26, v15, v29
  0298: v_cmpx_lt_f32_e32 0, v26
  029c: s_cbranch_execz 16                                   ; -> L_02e0
  02a0: s_mov_b32 s34, exec_lo
  02a4: v_cmpx_gt_f32_e32 1.0, v26
  02a8: v_mul_legacy_f32_e32 v25, v21, v28
  02ac: v_fma_f32 v25, v22, v27, -v25
  02b4: v_and_b32_e32 v25, 0x7fffffff, v25
  02bc: s_nop 0
  02c0: s_andn2_b32 exec_lo, s34, exec_lo
  02c4: s_nop 0
  02c8: v_sub_f32_e32 v25, v16, v46
  02cc: v_sub_f32_e32 v27, v18, v47
  02d0: v_mul_legacy_f32_e32 v25, v25, v25
  02d4: v_fmac_f32_e32 v25, v27, v27
  02d8: v_sqrt_f32_e32 v25, v25
  02dc: s_nop 0
L_02e0:
  02e0: s_mov_b32 exec_lo, s32
  02e4: v_med3_f32 v26, v26, s26, 0x3f19999a clamp           ; 0x3f19999a=0.6f
  02f0: v_fmac_f32_e64 v22, -v26, v23
  02f8: v_fmac_f32_e64 v21, -v26, v24
L_0300:
  0300: s_mov_b32 exec_lo, s29
  0304: v_add_f32_e32 v23, v43, v13
  0308: s_mov_b32 s29, exec_lo
  030c: v_cmpx_le_f32_e64 v25, |v23|
  0314: s_cbranch_execz 18                                   ; -> L_0360
  0318: v_rcp_f32_e32 v23, v13
  031c: v_mul_legacy_f32_e32 v24, v21, v21
  0320: v_sub_f32_e32 v25, v25, v43
  0324: v_fmac_f32_e32 v24, v22, v22
  0328: v_mul_legacy_f32_e64 v23, v25, v23 clamp
  0330: v_rsq_f32_e32 v24, v24
  0334: v_madak_f32 v25, -2.0, v23, 0x40400000               ; 0x40400000=3f
  033c: v_mul_legacy_f32_e32 v23, v23, v23
  0340: v_fma_f32 v23, -v23, v25, 1.0
  0348: v_fmac_f32_e32 v5, v24, v22
  034c: v_fmac_f32_e32 v3, v24, v21
  0350: s_waitcnt vmcnt(0)
  0354: v_fmac_f32_e32 v6, v23, v20
  0358: v_fmac_f32_e32 v2, v23, v9
  035c: s_nop 0
L_0360:
  0360: s_mov_b32 exec_lo, s29
  0364: s_nop 0
L_0368:
  0368: s_andn2_b32 exec_lo, s28, exec_lo
  036c: s_cbranch_execz 0x8c                                 ; -> L_05a0
  0370: s_mov_b32 s29, exec_lo
  0374: v_cmpx_eq_u32_e32 9, v11
  0378: s_cbranch_execz 41                                   ; -> L_0420
  037c: s_nop 0
  0380: v_sub_f32_e32 v22, v16, v7
  0384: v_sub_f32_e32 v21, v18, v8
  0388: v_add_f32_e32 v25, v43, v13
  038c: s_mov_b32 s32, exec_lo
  0390: v_mul_legacy_f32_e32 v23, v22, v22
  0394: v_fmac_f32_e32 v23, v21, v21
  0398: v_sqrt_f32_e32 v24, v23
  039c: v_cmpx_le_f32_e64 v24, |v25|
  03a4: s_cbranch_execz 28                                   ; -> L_0418
  03a8: v_sub_f32_e32 v25, v43, v13
  03ac: s_mov_b32 s33, exec_lo
  03b0: v_cmpx_ge_f32_e64 v24, |v25|
  03b8: s_cbranch_execz 23                                   ; -> L_0418
  03bc: s_nop 0
  03c0: v_rcp_f32_e32 v25, v13
  03c4: v_sub_f32_e32 v24, v24, v43
  03c8: v_mul_legacy_f32_e32 v26, v22, v43
  03cc: v_mul_legacy_f32_e32 v10, v21, v43
  03d0: v_add_f32_e32 v5, v22, v5
  03d4: v_rsq_f32_e32 v12, v23
  03d8: v_add_f32_e32 v3, v21, v3
  03dc: s_waitcnt vmcnt(0)
  03e0: v_add_f32_e32 v2, v9, v2
  03e4: v_mul_legacy_f32_e64 v24, |v24|, v25 clamp
  03ec: v_madak_f32 v25, -2.0, v24, 0x40400000               ; 0x40400000=3f
  03f4: v_mul_legacy_f32_e32 v24, v24, v24
  03f8: v_fmac_f32_e64 v5, -v26, v12
  0400: v_fmac_f32_e64 v3, -v10, v12
  0408: v_fma_f32 v23, -v24, v25, 1.0
  0410: v_fmac_f32_e32 v6, v23, v20
  0414: s_nop 0
L_0418:
  0418: s_mov_b32 exec_lo, s32
  041c: s_nop 0
L_0420:
  0420: s_andn2_b32 exec_lo, s29, exec_lo
  0424: s_cbranch_execz 94                                   ; -> L_05a0
  0428: s_mov_b32 s32, exec_lo
  042c: v_cmpx_eq_u32_e32 8, v11
  0430: s_cbranch_execz 91                                   ; -> L_05a0
  0434: s_nop 0
  0438: v_sub_f32_e32 v21, v46, v7
  043c: v_sub_f32_e32 v22, v47, v8
  0440: v_sub_f32_e32 v27, v18, v8
  0444: v_sub_f32_e32 v25, v16, v7
  0448: s_mov_b32 s33, exec_lo
  044c: v_mul_legacy_f32_e32 v23, v21, v21
  0450: v_fmac_f32_e32 v23, v22, v22
  0454: v_rsq_f32_e32 v31, v23
  0458: v_mul_legacy_f32_e32 v37, v22, v31
  045c: v_mul_legacy_f32_e32 v39, v21, v31
  0460: v_mul_legacy_f32_e32 v28, v27, v37
  0464: v_fmac_f32_e32 v28, v25, v39
  0468: v_mul_legacy_f32_e32 v26, v28, v31
  046c: v_cmpx_gt_f32_e32 0, v26
  0470: v_mul_legacy_f32_e32 v35, v27, v27
  0474: v_mov_b32_e32 v28, v43
  0478: v_fmac_f32_e32 v35, v25, v25
  047c: s_nop 0
  0480: s_andn2_b32 exec_lo, s33, exec_lo
  0484: s_cbranch_execz 18                                   ; -> L_04d0
  0488: s_mov_b32 s34, exec_lo
  048c: v_cmpx_lt_f32_e32 1.0, v26
  0490: v_sub_f32_e32 v28, v18, v47
  0494: v_sub_f32_e32 v30, v16, v46
  0498: v_mul_legacy_f32_e32 v35, v28, v28
  049c: v_mov_b32_e32 v28, v14
  04a0: v_fmac_f32_e32 v35, v30, v30
  04a4: s_nop 0
  04a8: s_andn2_b32 exec_lo, s34, exec_lo
  04ac: s_nop 0
  04b0: v_mul_legacy_f32_e32 v35, v27, v27
  04b4: v_sub_f32_e32 v29, v14, v43
  04b8: v_fmac_f32_e32 v35, v25, v25
  04bc: v_fmac_f32_e64 v35, -v28, v28
  04c4: v_fma_f32 v28, v26, v29, v43
  04cc: s_nop 0
L_04d0:
  04d0: s_mov_b32 exec_lo, s33
  04d4: v_mul_legacy_f32_e32 v31, v13, v13
  04d8: s_mov_b32 s33, exec_lo
  04dc: v_fma_f32 v30, v28, v28, v31
  04e4: v_cmpx_le_f32_e32 v35, v30
  04e8: s_cbranch_execz 45                                   ; -> L_05a0
  04ec: s_nop 0
  04f0: v_mul_legacy_f32_e32 v32, v39, v39
  04f4: v_rcp_f32_e32 v31, v31
  04f8: v_sub_f32_e32 v29, v30, v35
  04fc: v_cmp_lt_f32_e32 vcc_lo, 0.5, v26
  0500: v_add_f32_e32 v5, v39, v5
  0504: v_fmac_f32_e32 v32, v37, v37
  0508: v_rcp_f32_e64 v28, v28 mul:2
  0510: v_add_f32_e32 v3, v37, v3
  0514: s_waitcnt vmcnt(0)
  0518: v_add_f32_e32 v2, v9, v2
  051c: v_rsq_f32_e32 v34, v32
  0520: v_mul_legacy_f32_e64 v29, v29, v31 clamp
  0528: v_madak_f32 v31, -2.0, v29, 0x40400000               ; 0x40400000=3f
  0530: v_mul_legacy_f32_e32 v29, v29, v29
  0534: v_mul_legacy_f32_e64 v33, v34, -v39
  053c: v_mul_legacy_f32_e32 v32, v34, v37
  0540: v_sub_f32_e32 v34, 0x3fe00000, v26                   ; 0x3fe00000=1.75f
  0548: v_mul_legacy_f32_e32 v29, v29, v31
  054c: v_fmac_f32_e32 v22, v33, v14
  0550: v_fmac_f32_e32 v21, v32, v14
  0554: v_mul_legacy_f32_e32 v27, v27, v33
  0558: v_mul_legacy_f32_e32 v31, v29, v34
  055c: v_fmac_f32_e64 v22, -v33, v43
  0564: v_fmac_f32_e64 v21, -v32, v43
  056c: v_fmac_f32_e32 v27, v25, v32
  0570: v_cndmask_b32_e32 v25, v29, v31, vcc_lo
  0574: v_mul_legacy_f32_e32 v30, v22, v22
  0578: v_mul_legacy_f32_e32 v24, v27, v28
  057c: v_fmac_f32_e32 v6, v25, v20
  0580: v_fmac_f32_e32 v30, v21, v21
  0584: v_rsq_f32_e32 v36, v30
  0588: v_fma_f32 v27, v21, v36, -v39
  0590: v_fma_f32 v22, v22, v36, -v37
  0598: v_fmac_f32_e32 v5, v27, v24
  059c: v_fmac_f32_e32 v3, v22, v24
L_05a0:
  05a0: s_mov_b32 exec_lo, s27
  05a4: s_mov_b32 s27, exec_lo
  05a8: v_cmpx_eq_u32_e32 s35, v4
  05ac: s_nop 0
  05b0: s_andn2_b32 s25, s25, exec_lo
  05b4: s_cbranch_scc1 -266                                  ; -> L_0190
L_05b8:
  05b8: s_mov_b32 exec_lo, s30
  05bc: v_mul_legacy_f32_e32 v4, v2, v5
  05c0: v_mov_b32_e32 v7, v6
  05c4: v_mov_b32_e32 v8, v6
  05c8: s_waitcnt vmcnt(0)
  05cc: v_mov_b32_e32 v9, v6
  05d0: v_mul_legacy_f32_e32 v5, v2, v3
  05d4: s_waitcnt lgkmcnt(0)
  05d8: image_store v[6:9], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  05e0: v_mov_b32_e32 v6, v4
  05e4: v_mov_b32_e32 v7, v4
  05e8: image_store v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  05f0: s_endpgm
