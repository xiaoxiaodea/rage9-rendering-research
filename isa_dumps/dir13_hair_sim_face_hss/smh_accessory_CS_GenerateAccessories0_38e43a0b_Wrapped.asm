; ============================================================================
; SHADER: smh_accessory:CS_GenerateAccessories0_38e43a0b_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1824 (5820B, header) | INSNS: 1043 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (9 entries):
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  4 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 75 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 72 stride=176 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 20 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x118 (280) reg= 15 stride=44 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=220 stride=32 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=225 tbl_off=0x038
;   slot= 0 type=table          sgpr=s4..s4 base_reg=221 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=222 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=215 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=223 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=224 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=220 tbl_off=0x000
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s10..s10 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: v_lshl_add_u32 v8, s11, 6, v0
  000c: s_mov_b32 s2, s5
  0010: v_cmpx_gt_u32_e32 s6, v8
  0014: s_cbranch_execz 0x5a8                                ; -> L_16b8
  0018: s_mov_b32 s3, 0
  001c: s_mov_b32 s5, 0
  0020: s_load_dwordx4 s[0:3], s[2:3], null
  0028: s_load_dwordx4 s[24:27], s[4:5], 0x2a0
  0030: s_mul_i32 s6, s9, 0x150
  0038: s_mov_b32 s11, 0
  003c: s_add_i32 s14, s6, 0x120
  0044: s_waitcnt lgkmcnt(0)
  0048: buffer_load_dword v10, v8, s[0:3], 0 idxen offset:24
  0050: s_buffer_load_dword s8, s[24:27], s14
  0058: buffer_load_dword v11, v8, s[0:3], 0 idxen offset:28
  0060: s_waitcnt lgkmcnt(0)
  0064: s_lshl_b32 s8, s8, 5
  0068: s_load_dwordx4 s[28:31], s[10:11], s8
  0070: s_waitcnt lgkmcnt(0)
  0074: s_buffer_load_dword s8, s[28:31], 88
  007c: s_buffer_load_dword s13, s[28:31], 4
  0084: s_waitcnt lgkmcnt(0)
  0088: s_and_b32 s9, s8, 0xffff
  0090: s_buffer_load_dword s8, s[28:31], 48
  0098: s_add_i32 s9, s9, -1
  009c: s_buffer_load_dword s12, s[28:31], 76
  00a4: s_waitcnt vmcnt(1)
  00a8: v_min_u32_sdwa v9, s9, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
  00b0: v_cvt_f32_u32_sdwa v14, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  00b8: v_min_u32_sdwa v18, s9, v10 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  00c0: s_waitcnt vmcnt(0)
  00c4: v_min_u32_sdwa v17, s9, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  00cc: v_lshl_add_u32 v0, v9, 2, s13
  00d4: v_mul_legacy_f32_e32 v16, 0x37800080, v14            ; 0x37800080=1.525902e-05f
  00dc: buffer_load_dword v3, v0, s[28:31], 0 offen
  00e4: buffer_load_dword v0, v8, s[0:3], 0 idxen offset:8
  00ec: buffer_load_dword v7, v8, s[0:3], 0 idxen offset:12
  00f4: buffer_load_dword v2, v8, s[0:3], 0 idxen offset:16
  00fc: buffer_load_dword v12, v8, s[0:3], 0 idxen offset:20
  0104: s_waitcnt vmcnt(4)
  0108: v_and_b32_e32 v1, 0xfffc, v3
  0110: v_lshlrev_b32_e32 v13, 3, v3
  0114: s_waitcnt vmcnt(2)
  0118: v_cvt_f32_f16_sdwa v4, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0120: v_cvt_f32_f16_e32 v7, v7
  0124: s_waitcnt vmcnt(0)
  0128: v_cvt_f32_f16_e32 v3, v12
  012c: s_waitcnt lgkmcnt(0)
  0130: v_add_nc_u32_e32 v1, s12, v1
  0134: v_and_b32_e32 v22, 24, v13
  0138: buffer_load_dword v19, v1, s[28:31], 0 offen
  0140: buffer_load_dword v5, v8, s[0:3], 0 idxen
  0148: buffer_load_dword v6, v8, s[0:3], 0 idxen offset:4
  0150: v_nop
  0154: s_add_i32 s0, s6, 84
  015c: s_add_i32 s1, s6, 88
  0164: s_buffer_load_dword s0, s[24:27], s0
  016c: s_load_dwordx4 s[20:23], s[4:5], 0x460
  0174: s_load_dwordx4 s[32:35], s[4:5], 0x240
  017c: s_buffer_load_dword s38, s[24:27], s1
  0184: v_cvt_f32_f16_e32 v1, v0
  0188: v_cvt_f32_f16_e32 v0, v2
  018c: v_cvt_f32_f16_sdwa v2, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0194: s_mov_b64 s[2:3], exec
  0198: s_waitcnt lgkmcnt(0)
  019c: s_bfe_u32 s48, s0, 0x80010
  01a4: v_mul_u32_u24_e32 v13, s48, v9
  01a8: v_mul_u32_u24_e32 v14, s48, v18
  01ac: v_mul_u32_u24_e32 v15, s48, v17
  01b0: s_waitcnt vmcnt(2)
  01b4: v_lshrrev_b32_e32 v10, v22, v19
  01b8: v_bfe_u32 v11, v19, v22, 8
  01c0: v_mov_b32_e32 v19, 0
  01c4: v_cmpx_ne_u32_e32 0, v11
  01c8: s_cbranch_execz 34                                   ; -> L_0254
  01cc: s_mul_i32 s0, s38, 0xb0
  01d4: v_add_nc_u32_e32 v11, -1, v11
  01d8: s_add_i32 s14, s0, 16
  01dc: v_add_nc_u32_e32 v10, -1, v10
  01e0: s_buffer_load_dwordx8 s[12:19], s[32:35], s14
  01e8: v_cmp_gt_u32_e32 vcc, 0x80, v11
  01f0: v_bfe_u32 v11, v11, 5, 2
  01f8: v_lshlrev_b32_e64 v10, v10, 1
  0200: v_cmp_eq_u32_e64 s[0:1], 1, v11
  0208: s_waitcnt lgkmcnt(0)
  020c: v_mov_b32_e32 v12, s12
  0210: v_mov_b32_e32 v19, s13
  0214: v_mov_b32_e32 v20, s14
  0218: v_mov_b32_e32 v21, s15
  021c: v_cndmask_b32_e32 v12, s16, v12, vcc
  0220: v_cndmask_b32_e32 v19, s17, v19, vcc
  0224: v_cndmask_b32_e32 v20, s18, v20, vcc
  0228: v_cndmask_b32_e64 v23, v12, v19, s[0:1]
  0230: v_cndmask_b32_e32 v19, s19, v21, vcc
  0234: v_cmp_eq_u32_e32 vcc, 2, v11
  0238: v_cndmask_b32_e32 v12, v23, v20, vcc
  023c: v_cmp_eq_u32_e32 vcc, 3, v11
  0240: v_cndmask_b32_e32 v11, v12, v19, vcc
  0244: v_and_b32_e32 v10, v11, v10
  0248: v_cmp_ne_u32_e32 vcc, 0, v10
  024c: v_cndmask_b32_e64 v19, 0, -1, vcc
L_0254:
  0254: s_mov_b64 exec, s[2:3]
  0258: v_lshlrev_b32_e32 v10, 1, v18
  025c: v_lshlrev_b32_e32 v11, 1, v9
  0260: v_lshlrev_b32_e32 v12, 1, v17
  0264: v_cmp_ne_u32_e32 vcc, 0, v18
  0268: v_lshlrev_b32_e32 v24, 4, v9
  026c: v_and_b32_e32 v10, 0x1fc, v10
  0274: v_and_b32_e32 v11, 0x1fc, v11
  027c: v_and_b32_e32 v12, 0x1fc, v12
  0284: v_lshlrev_b32_e32 v25, 4, v17
  0288: v_and_b32_e32 v24, 16, v24
  028c: v_add_nc_u32_e32 v10, s8, v10
  0290: v_add_nc_u32_e32 v11, s8, v11
  0294: buffer_load_dword v20, v10, s[28:31], 0 offen
  029c: buffer_load_dword v11, v11, s[28:31], 0 offen
  02a4: v_add_nc_u32_e32 v10, s8, v12
  02a8: v_cndmask_b32_e64 v12, 0, 1.0, vcc
  02b0: v_cmp_ne_u32_e32 vcc, 0, v17
  02b4: buffer_load_dword v21, v10, s[28:31], 0 offen
  02bc: v_add_f32_e32 v23, 1.0, v12
  02c0: v_cndmask_b32_e64 v22, 0, 1.0, vcc
  02c8: v_cmp_eq_u32_e32 vcc, -1, v19
  02cc: v_mov_b32_e32 v19, -1
  02d0: v_add_f32_e32 v10, v23, v22
  02d4: v_lshlrev_b32_e32 v23, 4, v18
  02d8: s_xor_b64 s[0:1], vcc, -1
  02dc: v_rcp_f32_e32 v10, v10
  02e0: v_and_b32_e32 v23, 16, v23
  02e4: v_mul_legacy_f32_e32 v12, v12, v10
  02e8: s_waitcnt vmcnt(2)
  02ec: v_lshrrev_b32_e32 v20, v23, v20
  02f0: v_and_b32_e32 v23, 16, v25
  02f4: s_waitcnt vmcnt(1)
  02f8: v_lshrrev_b32_e32 v24, v24, v11
  02fc: v_mul_legacy_f32_e32 v11, v22, v10
  0300: v_fma_mix_f32 v20, v12, v20, 0 op_sel_hi:[0,1,0]
  0308: s_waitcnt vmcnt(0)
  030c: v_lshrrev_b32_e32 v21, v23, v21
  0310: v_fma_mix_f32 v20, v10, v24, v20 op_sel_hi:[0,1,0]
  0318: v_fma_mix_f32 v23, v11, v21, v20 op_sel_hi:[0,1,0]
  0320: v_mul_legacy_f32_e32 v16, v16, v23
  0324: s_and_saveexec_b64 s[8:9], s[0:1]
  0328: s_cbranch_execz 0x86                                 ; -> L_0544
  032c: s_buffer_load_dword s0, s[28:31], 8
  0334: v_cvt_u32_f32_e32 v19, v10
  0338: v_cvt_u32_f32_e32 v20, v12
  033c: v_cvt_u32_f32_e32 v21, v11
  0340: v_cvt_f32_ubyte0_e32 v22, v9
  0344: v_cvt_f32_ubyte0_e32 v18, v18
  0348: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0350: s_mov_b32 s41, 0xc00000
  0358: s_mov_b32 s40, 0
  035c: s_mov_b32 s43, 0
  0360: s_mov_b64 s[36:37], exec
  0364: s_waitcnt lgkmcnt(0)
  0368: v_lshl_add_u32 v19, v19, 2, s0
  0370: v_lshl_add_u32 v20, v20, 2, s0
  0378: v_lshl_add_u32 v21, v21, 2, s0
  0380: s_add_i32 s0, s6, 0x128
  0388: buffer_load_dword v19, v19, s[28:31], 0 offen
  0390: buffer_load_dword v20, v20, s[28:31], 0 offen
  0398: buffer_load_dword v21, v21, s[28:31], 0 offen
  03a0: s_buffer_load_dword s0, s[24:27], s0
  03a8: s_waitcnt lgkmcnt(0)
  03ac: s_lshl_b32 s0, s0, 5
  03b0: s_load_dwordx8 s[12:19], s[10:11], s0
  03b8: s_add_i32 s0, s6, 0x11c
  03c0: s_buffer_load_dword s0, s[24:27], s0
  03c8: s_waitcnt vmcnt(2)
  03cc: v_fma_mix_f32 v23, v19, v22, 0 op_sel_hi:[1,0,0]
  03d4: v_fma_mix_f32 v19, v19, v22, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  03dc: v_cvt_f32_ubyte0_e32 v22, v17
  03e0: s_waitcnt vmcnt(1)
  03e4: v_fma_mix_f32 v23, v20, v18, v23 op_sel_hi:[1,0,0]
  03ec: v_fma_mix_f32 v19, v20, v18, v19 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  03f4: s_waitcnt lgkmcnt(0)
  03f8: v_fma_mix_f32 v20, s0, 1.0, -s0 op_sel:[1,0,0] op_sel_hi:[1,0,1]
  0400: s_waitcnt vmcnt(0)
  0404: v_fma_mix_f32 v17, v21, v22, v23 op_sel_hi:[1,0,0]
  040c: v_fma_mix_f32 v18, v21, v22, v19 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0414: image_sample_lz v19, v[17:18], s[12:19], s[40:43] dmask:0x2 dim:SQ_RSRC_IMG_2D
  041c: s_waitcnt vmcnt(0)
  0420: v_fma_mix_f32 v23, v19, v20, s0 op_sel_hi:[0,0,1]
  0428: v_mov_b32_e32 v19, -1
  042c: v_cmpx_le_f32_e32 v16, v23
  0430: s_cbranch_execz 68                                   ; -> L_0544
  0434: s_mul_i32 s0, s38, 0xb0
  043c: v_mov_b32_e32 v19, 0
  0440: s_add_i32 s14, s0, 0xac
  0448: s_buffer_load_dword s62, s[32:35], s14
  0450: s_waitcnt lgkmcnt(0)
  0454: s_cmp_eq_u32 s62, -1
  0458: s_cbranch_scc1 58                                    ; -> L_0544
  045c: s_load_dwordx4 s[0:3], s[4:5], 0x2c0
  0464: v_mov_b32_e32 v19, 0
  0468: s_mov_b64 s[38:39], exec
  046c: s_mov_b64 s[40:41], exec
  0470: s_mov_b32 s56, 0
  0474: s_mov_b32 s57, 0xc00000
  047c: s_mov_b32 s58, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0484: s_mov_b32 s59, 0
  0488: s_waitcnt lgkmcnt(0)
  048c: s_buffer_load_dword s12, s[0:3], s62
  0494: s_waitcnt lgkmcnt(0)
  0498: s_cmp_eq_u32 s12, 1
  049c: s_cselect_b64 s[42:43], exec, 0
  04a0: s_cmp_eq_u32 s12, 2
  04a4: s_cselect_b64 s[44:45], exec, 0
  04a8: s_cmp_eq_u32 s12, 3
  04ac: s_cselect_b64 s[46:47], exec, 0
  04b0: s_branch 3                                           ; -> L_04c0
  04b4: s_nop 0
L_04b8:
  04b8: s_and_b64 exec, s[12:13], s[40:41]
  04bc: s_nop 0
L_04c0:
  04c0: s_add_i32 s62, s62, 4
  04c4: s_buffer_load_dword s12, s[0:3], s62
  04cc: s_waitcnt lgkmcnt(0)
  04d0: s_cmp_eq_u32 s12, 0
  04d4: s_cbranch_scc1 22                                    ; -> L_0530
  04d8: s_lshl_b32 s12, s12, 5
  04dc: s_load_dwordx8 s[12:19], s[10:11], s12
  04e4: s_waitcnt lgkmcnt(0)
  04e8: image_sample_lz v[20:23], v[17:18], s[12:19], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D
  04f0: v_nop
  04f4: s_mov_b64 s[12:13], exec
  04f8: s_waitcnt vmcnt(0)
  04fc: v_cndmask_b32_e64 v20, v20, v21, s[42:43]
  0504: v_cndmask_b32_e64 v20, v20, v22, s[44:45]
  050c: v_cndmask_b32_e64 v20, v20, v23, s[46:47]
  0514: v_sub_f32_e64 v20, 1.0, v20 clamp
  051c: v_add_f32_e32 v19, v20, v19
  0520: v_cmpx_lt_f32_e32 0x3dcccccd, v19                    ; 0x3dcccccd=0.1f
  0528: s_andn2_b64 s[40:41], s[40:41], exec
  052c: s_cbranch_scc1 -30                                   ; -> L_04b8
L_0530:
  0530: s_mov_b64 exec, s[38:39]
  0534: v_cmp_lt_f32_e32 vcc, 0x3dcccccd, v19                ; 0x3dcccccd=0.1f
  053c: v_cndmask_b32_e64 v19, 0, -1, vcc
L_0544:
  0544: s_mov_b64 exec, s[8:9]
  0548: s_mov_b64 s[8:9], exec
  054c: v_cmpx_eq_u32_e32 -1, v19
  0550: s_cbranch_execz 23                                   ; -> L_05b0
  0554: s_mov_b32 s0, 0
  0558: s_mov_b32 s1, 0
  055c: s_mov_b32 s2, 0
  0560: v_mov_b32_e32 v0, s0
  0564: v_add_nc_u32_e32 v3, s7, v8
  0568: v_mov_b32_e32 v1, s1
  056c: v_mov_b32_e32 v2, s2
  0570: v_mov_b32_e32 v4, 0
  0574: buffer_store_dwordx3 v[0:2], v3, s[20:23], 0 idxen
  057c: buffer_store_dwordx3 v[0:2], v3, s[20:23], 0 idxen offset:12
  0584: v_mov_b32_e32 v0, 1
  0588: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:24
  0590: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:28
  0598: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:32
  05a0: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:36
  05a8: buffer_store_dword v0, v3, s[20:23], 0 idxen offset:40
L_05b0:
  05b0: s_andn2_b64 exec, s[8:9], exec
  05b4: s_cbranch_execz 0x440                                ; -> L_16b8
  05b8: s_add_i32 s0, s6, 0xfc
  05c0: s_add_i32 s1, s6, 0x64
  05c8: s_buffer_load_dword s16, s[24:27], s0
  05d0: s_load_dwordx4 s[12:15], s[4:5], 0x1e0
  05d8: s_add_i32 s0, s6, 96
  05e0: v_cmp_eq_u32_e32 vcc, -1, v19
  05e4: s_buffer_load_dword s2, s[24:27], s0
  05ec: s_buffer_load_dword s0, s[24:27], s1
  05f4: s_add_i32 s1, s6, 0x68
  05fc: s_buffer_load_dword s1, s[24:27], s1
  0604: s_waitcnt lgkmcnt(0)
  0608: v_lshl_add_u32 v17, v13, 4, s16
  0610: v_lshl_add_u32 v18, v14, 4, s16
  0618: s_lshr_b32 s8, s2, 16
  061c: buffer_load_dwordx2 v[23:24], v17, s[12:15], 0 offen
  0624: v_lshl_add_u32 v17, v15, 4, s16
  062c: buffer_load_dwordx2 v[25:26], v18, s[12:15], 0 offen
  0634: s_lshr_b32 s3, s0, 16
  0638: v_cvt_f32_f16_e32 v21, s2
  063c: v_cvt_f32_f16_e32 v19, s3
  0640: buffer_load_dwordx2 v[27:28], v17, s[12:15], 0 offen
  0648: v_cvt_f32_f16_e32 v18, s8
  064c: s_lshr_b32 s8, s1, 16
  0650: v_cndmask_b32_e64 v17, 0, 1, vcc
  0658: v_cvt_f32_f16_e32 v29, s8
  065c: v_cvt_f32_f16_e32 v20, s0
  0660: v_readfirstlane_b32 s17, v18
  0664: v_cvt_f32_f16_e32 v22, s1
  0668: v_readfirstlane_b32 s18, v19
  066c: v_readfirstlane_b32 s19, v29
  0670: s_cmp_lt_u32 s48, 2
  0674: s_waitcnt vmcnt(2)
  0678: v_and_b32_e32 v18, 0x1fffff, v23
  0680: v_lshlrev_b32_e32 v30, 11, v24
  0684: v_lshrrev_b32_e32 v23, 21, v23
  0688: v_lshrrev_b32_e32 v24, 10, v24
  068c: s_waitcnt vmcnt(1)
  0690: v_and_b32_e32 v31, 0x1fffff, v25
  0698: v_lshlrev_b32_e32 v32, 11, v26
  069c: v_lshrrev_b32_e32 v25, 21, v25
  06a0: v_and_or_b32 v23, v30, 0x1ff800, v23
  06ac: v_lshrrev_b32_e32 v26, 10, v26
  06b0: v_cvt_f32_u32_e32 v18, v18
  06b4: v_cvt_f32_u32_e32 v24, v24
  06b8: v_and_or_b32 v25, v32, 0x1ff800, v25
  06c4: v_cvt_f32_u32_e32 v23, v23
  06c8: s_waitcnt vmcnt(0)
  06cc: v_and_b32_e32 v33, 0x1fffff, v27
  06d4: v_lshlrev_b32_e32 v34, 11, v28
  06d8: v_lshrrev_b32_e32 v27, 21, v27
  06dc: v_cvt_f32_u32_e32 v30, v31
  06e0: v_lshrrev_b32_e32 v28, 10, v28
  06e4: v_cvt_f32_u32_e32 v26, v26
  06e8: v_mul_legacy_f32_e32 v18, 0x35000004, v18            ; 0x35000004=4.768374e-07f
  06f0: v_and_or_b32 v27, v34, 0x1ff800, v27
  06fc: v_mul_legacy_f32_e32 v24, 0x34800002, v24            ; 0x34800002=2.384186e-07f
  0704: v_cvt_f32_u32_e32 v25, v25
  0708: v_mul_legacy_f32_e32 v23, 0x35000004, v23            ; 0x35000004=4.768374e-07f
  0710: v_cvt_f32_u32_e32 v31, v33
  0714: v_cvt_f32_u32_e32 v28, v28
  0718: v_mul_legacy_f32_e32 v30, 0x35000004, v30            ; 0x35000004=4.768374e-07f
  0720: v_mul_legacy_f32_e32 v26, 0x34800002, v26            ; 0x34800002=2.384186e-07f
  0728: v_cvt_f32_u32_e32 v27, v27
  072c: v_fma_mix_f32 v32, v24, s1, s1 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0734: v_mul_legacy_f32_e32 v24, 0x35000004, v25            ; 0x35000004=4.768374e-07f
  073c: v_fma_mix_f32 v18, v18, s2, s2 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0744: v_fma_mix_f32 v25, v23, s0, s0 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  074c: v_mul_legacy_f32_e32 v31, 0x35000004, v31            ; 0x35000004=4.768374e-07f
  0754: v_mul_legacy_f32_e32 v28, 0x34800002, v28            ; 0x34800002=2.384186e-07f
  075c: v_mul_legacy_f32_e32 v27, 0x35000004, v27            ; 0x35000004=4.768374e-07f
  0764: v_mul_legacy_f32_e32 v23, v18, v10
  0768: v_fma_mix_f32 v30, v30, s2, s2 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0770: v_fma_mix_f32 v18, v24, s0, s0 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0778: v_mul_legacy_f32_e32 v24, v25, v10
  077c: v_fma_mix_f32 v26, v26, s1, s1 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0784: v_mul_legacy_f32_e32 v25, v32, v10
  0788: v_fma_mix_f32 v31, v31, s2, s2 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0790: v_fmac_f32_e32 v23, v30, v12
  0794: v_fma_mix_f32 v28, v28, s1, s1 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  079c: v_fma_mix_f32 v27, v27, s0, s0 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  07a4: v_fmac_f32_e32 v24, v18, v12
  07a8: v_fmac_f32_e32 v25, v26, v12
  07ac: v_fmac_f32_e32 v23, v31, v11
  07b0: v_fmac_f32_e32 v24, v27, v11
  07b4: v_fmac_f32_e32 v25, v28, v11
  07b8: s_cbranch_scc1 11                                    ; -> L_07e8
  07bc: v_mov_b32_e32 v19, v13
  07c0: v_mov_b32_e32 v28, v23
  07c4: v_mov_b32_e32 v27, v24
  07c8: v_mov_b32_e32 v26, v25
  07cc: v_mov_b32_e32 v18, 0
  07d0: v_add_f32_e32 v44, 0x358637bd, v16                   ; 0x358637bd=1e-06f
  07d8: s_mov_b32 s46, 1
  07dc: s_mov_b64 s[8:9], exec
  07e0: s_mov_b64 s[2:3], exec
  07e4: s_branch 16                                          ; -> L_0828
L_07e8:
  07e8: v_mov_b32_e32 v15, v23
  07ec: v_mov_b32_e32 v12, v24
  07f0: v_mov_b32_e32 v11, v25
  07f4: v_mov_b32_e32 v16, v23
  07f8: v_mov_b32_e32 v19, v24
  07fc: v_mov_b32_e32 v18, v25
  0800: v_mov_b32_e32 v14, v23
  0804: v_mov_b32_e32 v10, v24
  0808: v_mov_b32_e32 v13, v25
  080c: s_branch 0x130                                       ; -> L_0cd0
L_0810:
  0810: v_mov_b32_e32 v18, v55
  0814: v_mov_b32_e32 v26, v31
  0818: v_mov_b32_e32 v27, v30
  081c: v_mov_b32_e32 v28, v29
  0820: v_mov_b32_e32 v19, v48
  0824: s_nop 0
L_0828:
  0828: v_add_nc_u32_e32 v48, s46, v13
  082c: v_add_nc_u32_e32 v29, s46, v14
  0830: v_cmp_ge_f32_e32 vcc, v16, v18
  0834: v_lshl_add_u32 v45, v48, 4, s16
  083c: v_lshl_add_u32 v46, v29, 4, s16
  0844: v_add_nc_u32_e32 v29, s46, v15
  0848: s_add_i32 s46, s46, 1
  084c: buffer_load_dwordx4 v[40:43], v45, s[12:15], 0 offen
  0854: buffer_load_dwordx4 v[36:39], v46, s[12:15], 0 offen
  085c: v_lshl_add_u32 v47, v29, 4, s16
  0864: s_cmp_eq_u32 s48, s46
  0868: s_cselect_b64 s[0:1], exec, 0
  086c: buffer_load_dwordx4 v[32:35], v47, s[12:15], 0 offen
  0874: s_waitcnt vmcnt(2)
  0878: v_and_b32_e32 v29, 0x1fffff, v40
  0880: v_lshrrev_b32_e32 v31, 21, v40
  0884: v_lshlrev_b32_e32 v30, 11, v41
  0888: s_waitcnt vmcnt(1)
  088c: v_lshlrev_b32_e32 v40, 11, v37
  0890: v_lshrrev_b32_e32 v37, 10, v37
  0894: v_cvt_f32_u32_e32 v29, v29
  0898: v_and_or_b32 v30, v30, 0x1ff800, v31
  08a4: v_and_b32_e32 v31, 0x1fffff, v36
  08ac: v_lshrrev_b32_e32 v36, 21, v36
  08b0: s_waitcnt vmcnt(0)
  08b4: v_lshlrev_b32_e32 v49, 11, v33
  08b8: v_mul_legacy_f32_e32 v29, 0x35000004, v29            ; 0x35000004=4.768374e-07f
  08c0: v_cvt_f32_u32_e32 v30, v30
  08c4: v_cvt_f32_u32_e32 v31, v31
  08c8: v_and_or_b32 v36, v40, 0x1ff800, v36
  08d4: v_lshrrev_b32_e32 v40, 10, v41
  08d8: v_and_b32_e32 v41, 0x1fffff, v32
  08e0: v_lshrrev_b32_e32 v32, 21, v32
  08e4: v_mul_legacy_f32_e32 v30, 0x35000004, v30            ; 0x35000004=4.768374e-07f
  08ec: v_mul_legacy_f32_e32 v31, 0x35000004, v31            ; 0x35000004=4.768374e-07f
  08f4: v_cvt_f32_u32_e32 v40, v40
  08f8: v_cvt_f32_u32_e32 v41, v41
  08fc: v_and_or_b32 v32, v49, 0x1ff800, v32
  0908: v_cvt_f32_u32_e32 v49, v36
  090c: v_fma_f32 v36, v29, s17, v21
  0914: v_mul_legacy_f32_e32 v52, 0x34800002, v40            ; 0x34800002=2.384186e-07f
  091c: v_mul_legacy_f32_e32 v41, 0x35000004, v41            ; 0x35000004=4.768374e-07f
  0924: v_cvt_f32_u32_e32 v32, v32
  0928: v_fma_f32 v40, v30, s18, v20
  0930: v_cvt_f32_u32_e32 v50, v37
  0934: v_mul_legacy_f32_e32 v49, 0x35000004, v49            ; 0x35000004=4.768374e-07f
  093c: v_lshrrev_b32_e32 v33, 10, v33
  0940: v_fma_f32 v37, v31, s17, v21
  0948: v_mul_legacy_f32_e32 v29, v36, v10
  094c: v_mul_legacy_f32_e32 v32, 0x35000004, v32            ; 0x35000004=4.768374e-07f
  0954: v_fma_f32 v51, v49, s18, v20
  095c: v_cvt_f32_u32_e32 v31, v33
  0960: v_mul_legacy_f32_e32 v33, 0x34800002, v50            ; 0x34800002=2.384186e-07f
  0968: v_mul_legacy_f32_e32 v30, v40, v10
  096c: v_fma_f32 v41, v41, s17, v21
  0974: v_fmac_f32_e32 v29, v37, v12
  0978: v_fma_f32 v53, v52, s19, v22
  0980: v_mul_legacy_f32_e32 v49, 0x34800002, v31            ; 0x34800002=2.384186e-07f
  0988: v_fma_f32 v50, v32, s18, v20
  0990: v_fmac_f32_e32 v30, v51, v12
  0994: v_fma_f32 v54, v33, s19, v22
  099c: v_mul_legacy_f32_e32 v31, v53, v10
  09a0: v_fmac_f32_e32 v29, v41, v11
  09a4: v_fma_f32 v52, v49, s19, v22
  09ac: v_fmac_f32_e32 v30, v50, v11
  09b0: v_fmac_f32_e32 v31, v54, v12
  09b4: v_sub_f32_e32 v49, v29, v28
  09b8: v_sub_f32_e32 v32, v30, v27
  09bc: v_fmac_f32_e32 v31, v52, v11
  09c0: v_mul_legacy_f32_e32 v55, v49, v49
  09c4: v_sub_f32_e32 v33, v31, v26
  09c8: v_fmac_f32_e32 v55, v32, v32
  09cc: v_fmac_f32_e32 v55, v33, v33
  09d0: v_sqrt_f32_e32 v55, v55
  09d4: v_add_f32_e32 v55, v55, v18
  09d8: v_max_f32_e32 v56, v55, v44
  09dc: v_cndmask_b32_e64 v55, v55, v56, s[0:1]
  09e4: v_cmp_lt_f32_e64 s[0:1], v16, v55
  09ec: s_and_b64 s[0:1], vcc, s[0:1]
  09f0: s_and_saveexec_b64 s[0:1], s[0:1]
  09f4: s_nop 0
  09f8: v_mov_b32_e32 v56, -1
  09fc: s_andn2_b64 s[8:9], s[8:9], exec
  0a00: s_cbranch_scc0 5                                     ; -> L_0a18
  0a04: s_nop 0
  0a08: s_and_b64 exec, s[0:1], s[8:9]
  0a0c: s_cmp_ge_u32 s46, s48
  0a10: s_cbranch_scc0 -129                                  ; -> L_0810
  0a14: v_mov_b32_e32 v56, 0
L_0a18:
  0a18: s_mov_b64 exec, s[2:3]
  0a1c: s_mov_b64 s[0:1], exec
  0a20: v_cmpx_eq_u32_e32 -1, v56
  0a24: s_cbranch_execz 0x9c                                 ; -> L_0c98
  0a28: v_add_nc_u32_e32 v13, -16, v45
  0a2c: v_add_nc_u32_e32 v14, -16, v46
  0a30: v_fma_mix_f32 v23, v53, 1.0, -v43 op_sel_hi:[0,0,1]
  0a38: v_fma_mix_f32 v25, v51, 1.0, -v38 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0a40: v_fma_mix_f32 v24, v37, 1.0, -v38 op_sel_hi:[0,0,1]
  0a48: buffer_load_dwordx4 v[56:59], v13, s[12:15], 0 offen
  0a50: v_add_nc_u32_e32 v13, -16, v47
  0a54: buffer_load_dwordx4 v[44:47], v14, s[12:15], 0 offen
  0a5c: v_fma_mix_f32 v37, v41, 1.0, -v34 op_sel_hi:[0,0,1]
  0a64: buffer_load_dwordx4 v[60:63], v13, s[12:15], 0 offen
  0a6c: v_lshl_add_u32 v13, v19, 4, s16
  0a74: v_fma_mix_f32 v19, v40, 1.0, -v42 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0a7c: v_sub_f32_e32 v14, v55, v18
  0a80: buffer_load_dword v15, v13, s[12:15], 0 offen offset:12
  0a88: v_mul_legacy_f32_e32 v19, v19, v10
  0a8c: v_rcp_f32_e32 v14, v14
  0a90: v_sub_f32_e32 v13, v16, v18
  0a94: v_fma_mix_f32 v16, v36, 1.0, -v42 op_sel_hi:[0,0,1]
  0a9c: v_mul_legacy_f32_e32 v18, v23, v10
  0aa0: v_fma_mix_f32 v23, v50, 1.0, -v34 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0aa8: v_fmac_f32_e32 v19, v25, v12
  0aac: v_fma_mix_f32 v36, v54, 1.0, -v39 op_sel_hi:[0,0,1]
  0ab4: v_mul_legacy_f32_e32 v16, v16, v10
  0ab8: v_fma_mix_f32 v34, v52, 1.0, -v35 op_sel_hi:[0,0,1]
  0ac0: v_mul_legacy_f32_e64 v25, v13, v14 clamp
  0ac8: v_fmac_f32_e32 v19, v23, v11
  0acc: v_fmac_f32_e32 v16, v24, v12
  0ad0: v_fmac_f32_e32 v18, v36, v12
  0ad4: v_fmac_f32_e32 v28, v25, v49
  0ad8: v_fmac_f32_e32 v27, v25, v32
  0adc: v_fmac_f32_e32 v16, v37, v11
  0ae0: v_fmac_f32_e32 v18, v34, v11
  0ae4: v_fmac_f32_e32 v26, v25, v33
  0ae8: s_waitcnt vmcnt(3)
  0aec: v_lshrrev_b32_e32 v14, 21, v56
  0af0: v_lshlrev_b32_e32 v23, 11, v57
  0af4: v_and_b32_e32 v13, 0x1fffff, v56
  0afc: v_lshrrev_b32_e32 v24, 10, v57
  0b00: s_waitcnt vmcnt(2)
  0b04: v_lshrrev_b32_e32 v35, 21, v44
  0b08: v_lshlrev_b32_e32 v36, 11, v45
  0b0c: v_and_or_b32 v14, v23, 0x1ff800, v14
  0b18: s_waitcnt vmcnt(1)
  0b1c: v_lshrrev_b32_e32 v39, 21, v60
  0b20: v_lshlrev_b32_e32 v40, 11, v61
  0b24: v_cvt_f32_u32_e32 v23, v24
  0b28: v_and_or_b32 v24, v36, 0x1ff800, v35
  0b34: v_and_b32_e32 v34, 0x1fffff, v44
  0b3c: v_cvt_f32_u32_e32 v13, v13
  0b40: v_and_or_b32 v36, v40, 0x1ff800, v39
  0b4c: v_cvt_f32_u32_e32 v14, v14
  0b50: v_lshrrev_b32_e32 v37, 10, v45
  0b54: v_cvt_f32_u32_e32 v34, v34
  0b58: v_mul_legacy_f32_e32 v13, 0x35000004, v13            ; 0x35000004=4.768374e-07f
  0b60: v_mul_legacy_f32_e32 v23, 0x34800002, v23            ; 0x34800002=2.384186e-07f
  0b68: v_cvt_f32_u32_e32 v24, v24
  0b6c: v_cvt_f32_u32_e32 v35, v37
  0b70: v_cvt_f32_u32_e32 v36, v36
  0b74: v_mul_legacy_f32_e32 v14, 0x35000004, v14            ; 0x35000004=4.768374e-07f
  0b7c: v_and_b32_e32 v38, 0x1fffff, v60
  0b84: v_lshrrev_b32_e32 v41, 10, v61
  0b88: v_mul_legacy_f32_e32 v34, 0x35000004, v34            ; 0x35000004=4.768374e-07f
  0b90: v_mul_legacy_f32_e32 v35, 0x34800002, v35            ; 0x34800002=2.384186e-07f
  0b98: v_fma_f32 v13, v13, s17, v21
  0ba0: v_cvt_f32_u32_e32 v37, v38
  0ba4: v_cvt_f32_u32_e32 v38, v41
  0ba8: v_fma_f32 v23, v23, s19, v22
  0bb0: v_mul_legacy_f32_e32 v24, 0x35000004, v24            ; 0x35000004=4.768374e-07f
  0bb8: v_mul_legacy_f32_e32 v36, 0x35000004, v36            ; 0x35000004=4.768374e-07f
  0bc0: v_fma_f32 v14, v14, s18, v20
  0bc8: v_fma_f32 v34, v34, s17, v21
  0bd0: v_fma_f32 v35, v35, s19, v22
  0bd8: v_mul_legacy_f32_e32 v37, 0x35000004, v37            ; 0x35000004=4.768374e-07f
  0be0: v_mul_legacy_f32_e32 v38, 0x34800002, v38            ; 0x34800002=2.384186e-07f
  0be8: v_fma_f32 v24, v24, s18, v20
  0bf0: v_fmac_f32_e32 v20, s18, v36
  0bf4: v_fma_mix_f32 v13, v13, 1.0, -v58 op_sel_hi:[0,0,1]
  0bfc: v_fma_mix_f32 v36, v14, 1.0, -v58 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0c04: v_fma_mix_f32 v23, v23, 1.0, -v59 op_sel_hi:[0,0,1]
  0c0c: v_fmac_f32_e32 v21, s17, v37
  0c10: v_fmac_f32_e32 v22, s19, v38
  0c14: v_mul_legacy_f32_e32 v14, v13, v10
  0c18: v_fma_mix_f32 v34, v34, 1.0, -v46 op_sel_hi:[0,0,1]
  0c20: v_mul_legacy_f32_e32 v13, v23, v10
  0c24: v_fma_mix_f32 v35, v35, 1.0, -v47 op_sel_hi:[0,0,1]
  0c2c: v_fma_mix_f32 v23, v24, 1.0, -v46 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0c34: v_mul_legacy_f32_e32 v10, v36, v10
  0c38: v_fma_mix_f32 v21, v21, 1.0, -v62 op_sel_hi:[0,0,1]
  0c40: v_fmac_f32_e32 v14, v34, v12
  0c44: v_fma_mix_f32 v22, v22, 1.0, -v63 op_sel_hi:[0,0,1]
  0c4c: v_fmac_f32_e32 v13, v35, v12
  0c50: v_fmac_f32_e32 v10, v23, v12
  0c54: v_fma_mix_f32 v20, v20, 1.0, -v62 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0c5c: v_fmac_f32_e32 v14, v21, v11
  0c60: s_waitcnt vmcnt(0)
  0c64: v_cmp_lt_i32_e32 vcc, -1, v15
  0c68: v_fmac_f32_e32 v13, v22, v11
  0c6c: v_mov_b32_e32 v23, v28
  0c70: v_fmac_f32_e32 v10, v20, v11
  0c74: v_sub_f32_e32 v11, v16, v14
  0c78: v_mov_b32_e32 v24, v27
  0c7c: v_sub_f32_e32 v12, v18, v13
  0c80: v_cndmask_b32_e32 v17, 1, v17, vcc
  0c84: v_sub_f32_e32 v20, v19, v10
  0c88: v_fmac_f32_e32 v14, v11, v25
  0c8c: v_fmac_f32_e32 v13, v12, v25
  0c90: v_fmac_f32_e32 v10, v20, v25
  0c94: v_mov_b32_e32 v25, v26
L_0c98:
  0c98: s_andn2_b64 exec, s[0:1], exec
  0c9c: v_mov_b32_e32 v16, v23
  0ca0: v_mov_b32_e32 v19, v24
  0ca4: v_mov_b32_e32 v18, v25
  0ca8: v_mov_b32_e32 v14, v23
  0cac: v_mov_b32_e32 v10, v24
  0cb0: v_mov_b32_e32 v13, v25
  0cb4: s_mov_b64 exec, s[0:1]
  0cb8: v_mov_b32_e32 v11, v25
  0cbc: v_mov_b32_e32 v12, v24
  0cc0: v_mov_b32_e32 v15, v23
  0cc4: v_mov_b32_e32 v23, v29
  0cc8: v_mov_b32_e32 v24, v30
  0ccc: v_mov_b32_e32 v25, v31
L_0cd0:
  0cd0: s_mov_b64 s[12:13], exec
  0cd4: v_cmpx_eq_u32_e32 0, v17
  0cd8: s_cbranch_execz 0x25e                                ; -> L_1654
  0cdc: s_buffer_load_dwordx2 s[0:1], s[28:31], 16
  0ce4: v_lshlrev_b32_e32 v9, 3, v9
  0ce8: s_add_i32 s2, s6, 0xe4
  0cf0: v_sub_f32_e32 v24, v12, v24
  0cf4: s_buffer_load_dword s15, s[24:27], s2
  0cfc: v_sub_f32_e32 v23, v15, v23
  0d00: v_sub_f32_e32 v25, v11, v25
  0d04: v_sub_f32_e32 v19, v10, v19
  0d08: v_mul_legacy_f32_e32 v53, v24, v24
  0d0c: v_sub_f32_e32 v16, v14, v16
  0d10: v_sub_f32_e32 v18, v13, v18
  0d14: v_add_nc_u32_e32 v8, s7, v8
  0d18: v_fmac_f32_e32 v53, v23, v23
  0d1c: v_fmac_f32_e32 v53, v25, v25
  0d20: s_waitcnt lgkmcnt(0)
  0d24: v_add_nc_u32_e32 v17, s0, v9
  0d28: s_add_i32 s0, s6, 0xe0
  0d30: v_add_nc_u32_e32 v9, s1, v9
  0d34: s_buffer_load_dword s0, s[24:27], s0
  0d3c: v_rsq_f32_e32 v53, v53
  0d40: buffer_load_dwordx2 v[20:21], v17, s[28:31], 0 offen
  0d48: buffer_load_dwordx2 v[26:27], v9, s[28:31], 0 offen
  0d50: v_mul_legacy_f32_e32 v24, v53, v24
  0d54: v_mul_legacy_f32_e32 v23, v53, v23
  0d58: v_mul_legacy_f32_e32 v25, v53, v25
  0d5c: s_waitcnt lgkmcnt(0)
  0d60: s_lshl_b32 s0, s0, 5
  0d64: s_load_dwordx4 s[8:11], s[10:11], s0
  0d6c: s_add_i32 s0, s6, 0xe8
  0d74: s_addk_i32 s6, 0xec
  0d78: s_buffer_load_dword s14, s[24:27], s0
  0d80: s_load_dwordx4 s[0:3], s[4:5], 32
  0d88: s_buffer_load_dword s4, s[24:27], s6
  0d90: s_mov_b32 s5, 0x3b808081                             ; 0x3b808081=0.003921569f
  0d98: s_waitcnt vmcnt(1)
  0d9c: v_add_nc_u32_sdwa v17, s15, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  0da4: v_add_nc_u32_sdwa v9, s15, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  0dac: v_add_nc_u32_sdwa v29, s15, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_1
  0db4: v_add_nc_u32_sdwa v30, s15, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_1
  0dbc: v_add_nc_u32_sdwa v31, s15, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
  0dc4: s_waitcnt lgkmcnt(0)
  0dc8: buffer_load_format_x v17, v17, s[8:11], 0 idxen
  0dd0: buffer_load_format_x v9, v9, s[8:11], 0 idxen
  0dd8: buffer_load_format_x v29, v29, s[8:11], 0 idxen
  0de0: buffer_load_format_x v30, v30, s[8:11], 0 idxen
  0de8: v_add_nc_u32_sdwa v32, s15, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
  0df0: buffer_load_format_x v31, v31, s[8:11], 0 idxen
  0df8: v_add_nc_u32_sdwa v20, s15, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  0e00: v_add_nc_u32_sdwa v21, s15, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  0e08: s_waitcnt vmcnt(5)
  0e0c: v_cvt_f32_ubyte0_e32 v53, v26
  0e10: buffer_load_format_x v32, v32, s[8:11], 0 idxen
  0e18: v_cvt_f32_ubyte1_e32 v54, v26
  0e1c: buffer_load_format_x v20, v20, s[8:11], 0 idxen
  0e24: v_cvt_f32_ubyte2_e32 v55, v26
  0e28: v_cvt_f32_ubyte3_e32 v26, v26
  0e2c: v_cvt_f32_ubyte0_e32 v56, v27
  0e30: v_add_f32_e32 v59, v54, v53
  0e34: v_cvt_f32_ubyte1_e32 v57, v27
  0e38: v_cvt_f32_ubyte2_e32 v58, v27
  0e3c: v_cvt_f32_ubyte3_e32 v27, v27
  0e40: v_mul_legacy_f32_e32 v53, 0x3b808081, v53            ; 0x3b808081=0.003921569f
  0e48: v_add_f32_e32 v59, v59, v55
  0e4c: v_mul_legacy_f32_e32 v54, 0x3b808081, v54            ; 0x3b808081=0.003921569f
  0e54: v_mul_legacy_f32_e32 v55, 0x3b808081, v55            ; 0x3b808081=0.003921569f
  0e5c: v_add_f32_e32 v59, v59, v26
  0e60: v_mul_legacy_f32_e32 v26, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  0e68: v_add_f32_e32 v59, v59, v56
  0e6c: v_mul_legacy_f32_e32 v56, 0x3b808081, v56            ; 0x3b808081=0.003921569f
  0e74: v_add_f32_e32 v59, v59, v57
  0e78: v_mul_legacy_f32_e32 v57, 0x3b808081, v57            ; 0x3b808081=0.003921569f
  0e80: v_add_f32_e32 v59, v59, v58
  0e84: v_mul_legacy_f32_e32 v58, 0x3b808081, v58            ; 0x3b808081=0.003921569f
  0e8c: v_add_f32_e32 v59, v59, v27
  0e90: v_mul_legacy_f32_e32 v27, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  0e98: v_fma_f32 v59, v59, s5, 0x358637bd                   ; 0x358637bd=1e-06f
  0ea4: v_rcp_f32_e32 v59, v59
  0ea8: v_mul_legacy_f32_e32 v56, v56, v59
  0eac: v_mul_legacy_f32_e32 v53, v53, v59
  0eb0: v_mul_legacy_f32_e32 v54, v54, v59
  0eb4: v_mul_legacy_f32_e32 v55, v55, v59
  0eb8: v_mul_legacy_f32_e32 v26, v26, v59
  0ebc: v_mul_legacy_f32_e32 v57, v57, v59
  0ec0: v_mul_legacy_f32_e32 v58, v58, v59
  0ec4: v_mul_legacy_f32_e32 v27, v27, v59
  0ec8: s_waitcnt vmcnt(6)
  0ecc: v_and_b32_e32 v17, 0xfff, v17
  0ed4: s_waitcnt vmcnt(5)
  0ed8: v_and_b32_e32 v9, 0xfff, v9
  0ee0: s_waitcnt vmcnt(4)
  0ee4: v_and_b32_e32 v29, 0xfff, v29
  0eec: s_waitcnt vmcnt(3)
  0ef0: v_and_b32_e32 v30, 0xfff, v30
  0ef8: v_add_nc_u32_e32 v33, s14, v17
  0efc: v_add_nc_u32_e32 v22, s14, v9
  0f00: v_add_nc_u32_e32 v9, s4, v9
  0f04: buffer_load_format_x v21, v21, s[8:11], 0 idxen
  0f0c: v_add_nc_u32_e32 v17, s4, v17
  0f10: buffer_load_dword v34, v33, s[0:3], 0 idxen
  0f18: buffer_load_dword v35, v33, s[0:3], 0 idxen offset:16
  0f20: buffer_load_dword v33, v33, s[0:3], 0 idxen offset:32
  0f28: buffer_load_dword v28, v22, s[0:3], 0 idxen
  0f30: buffer_load_dword v36, v17, s[0:3], 0 idxen
  0f38: buffer_load_dword v37, v17, s[0:3], 0 idxen offset:16
  0f40: buffer_load_dword v17, v17, s[0:3], 0 idxen offset:32
  0f48: buffer_load_dword v38, v22, s[0:3], 0 idxen offset:16
  0f50: v_add_nc_u32_e32 v39, s14, v29
  0f54: buffer_load_dword v22, v22, s[0:3], 0 idxen offset:32
  0f5c: buffer_load_dword v40, v9, s[0:3], 0 idxen offset:16
  0f64: buffer_load_dword v41, v9, s[0:3], 0 idxen offset:32
  0f6c: v_add_nc_u32_e32 v44, s14, v30
  0f70: buffer_load_dword v42, v39, s[0:3], 0 idxen
  0f78: buffer_load_dword v43, v39, s[0:3], 0 idxen offset:16
  0f80: buffer_load_dword v39, v39, s[0:3], 0 idxen offset:32
  0f88: s_waitcnt vmcnt(17)
  0f8c: v_and_b32_e32 v31, 0xfff, v31
  0f94: buffer_load_dword v45, v44, s[0:3], 0 idxen
  0f9c: buffer_load_dword v46, v44, s[0:3], 0 idxen offset:16
  0fa4: s_waitcnt vmcnt(18)
  0fa8: v_and_b32_e32 v32, 0xfff, v32
  0fb0: buffer_load_dword v44, v44, s[0:3], 0 idxen offset:32
  0fb8: v_add_nc_u32_e32 v47, s14, v31
  0fbc: s_waitcnt vmcnt(18)
  0fc0: v_and_b32_e32 v20, 0xfff, v20
  0fc8: v_add_nc_u32_e32 v29, s4, v29
  0fcc: v_add_nc_u32_e32 v49, s14, v32
  0fd0: v_add_nc_u32_e32 v31, s4, v31
  0fd4: buffer_load_dword v48, v47, s[0:3], 0 idxen
  0fdc: buffer_load_dword v50, v47, s[0:3], 0 idxen offset:16
  0fe4: buffer_load_dword v47, v47, s[0:3], 0 idxen offset:32
  0fec: buffer_load_dword v51, v49, s[0:3], 0 idxen
  0ff4: buffer_load_dword v52, v49, s[0:3], 0 idxen offset:16
  0ffc: v_add_nc_u32_e32 v59, s14, v20
  1000: v_add_nc_u32_e32 v32, s4, v32
  1004: v_add_nc_u32_e32 v20, s4, v20
  1008: s_waitcnt vmcnt(22)
  100c: v_and_b32_e32 v21, 0xfff, v21
  1014: s_waitcnt vmcnt(21)
  1018: v_mul_legacy_f32_e32 v34, v34, v56
  101c: s_waitcnt vmcnt(20)
  1020: v_mul_legacy_f32_e32 v35, v35, v56
  1024: s_waitcnt vmcnt(19)
  1028: v_mul_legacy_f32_e32 v33, v33, v56
  102c: s_waitcnt vmcnt(17)
  1030: v_mul_legacy_f32_e32 v36, v36, v56
  1034: s_waitcnt vmcnt(16)
  1038: v_mul_legacy_f32_e32 v37, v37, v56
  103c: s_waitcnt vmcnt(15)
  1040: v_mul_legacy_f32_e32 v17, v17, v56
  1044: buffer_load_dword v56, v59, s[0:3], 0 idxen offset:16
  104c: v_fmac_f32_e32 v34, v28, v53
  1050: s_waitcnt vmcnt(14)
  1054: v_fmac_f32_e32 v33, v22, v53
  1058: v_add_nc_u32_e32 v22, s4, v30
  105c: v_add_nc_u32_e32 v30, s14, v21
  1060: v_fmac_f32_e32 v35, v38, v53
  1064: s_waitcnt vmcnt(13)
  1068: v_fmac_f32_e32 v37, v40, v53
  106c: buffer_load_dword v38, v29, s[0:3], 0 idxen
  1074: s_waitcnt vmcnt(10)
  1078: v_fmac_f32_e32 v33, v39, v54
  107c: buffer_load_dword v9, v9, s[0:3], 0 idxen
  1084: buffer_load_dword v39, v30, s[0:3], 0 idxen offset:16
  108c: buffer_load_dword v49, v49, s[0:3], 0 idxen offset:32
  1094: buffer_load_dword v28, v59, s[0:3], 0 idxen
  109c: buffer_load_dword v40, v29, s[0:3], 0 idxen offset:16
  10a4: v_fmac_f32_e32 v35, v43, v54
  10a8: v_fmac_f32_e32 v34, v42, v54
  10ac: buffer_load_dword v43, v59, s[0:3], 0 idxen offset:32
  10b4: buffer_load_dword v59, v30, s[0:3], 0 idxen
  10bc: v_fmac_f32_e32 v17, v41, v53
  10c0: buffer_load_dword v29, v29, s[0:3], 0 idxen offset:32
  10c8: buffer_load_dword v41, v22, s[0:3], 0 idxen
  10d0: buffer_load_dword v42, v22, s[0:3], 0 idxen offset:16
  10d8: s_waitcnt vmcnt(19)
  10dc: v_fmac_f32_e32 v34, v45, v57
  10e0: buffer_load_dword v30, v30, s[0:3], 0 idxen offset:32
  10e8: buffer_load_dword v45, v31, s[0:3], 0 idxen offset:16
  10f0: s_waitcnt vmcnt(19)
  10f4: v_fmac_f32_e32 v33, v44, v57
  10f8: v_fmac_f32_e32 v35, v46, v57
  10fc: buffer_load_dword v22, v22, s[0:3], 0 idxen offset:32
  1104: buffer_load_dword v44, v32, s[0:3], 0 idxen offset:16
  110c: buffer_load_dword v46, v31, s[0:3], 0 idxen
  1114: s_waitcnt vmcnt(21)
  1118: v_fmac_f32_e32 v34, v48, v55
  111c: s_waitcnt vmcnt(20)
  1120: v_fmac_f32_e32 v35, v50, v55
  1124: buffer_load_dword v50, v32, s[0:3], 0 idxen
  112c: buffer_load_dword v48, v20, s[0:3], 0 idxen offset:16
  1134: buffer_load_dword v31, v31, s[0:3], 0 idxen offset:32
  113c: v_add_nc_u32_e32 v21, s4, v21
  1140: s_waitcnt vmcnt(22)
  1144: v_fmac_f32_e32 v33, v47, v55
  1148: s_waitcnt vmcnt(21)
  114c: v_fmac_f32_e32 v34, v51, v58
  1150: buffer_load_dword v51, v20, s[0:3], 0 idxen
  1158: buffer_load_dword v32, v32, s[0:3], 0 idxen offset:32
  1160: buffer_load_dword v47, v21, s[0:3], 0 idxen offset:16
  1168: s_waitcnt vmcnt(23)
  116c: v_fmac_f32_e32 v35, v52, v58
  1170: buffer_load_dword v52, v21, s[0:3], 0 idxen
  1178: buffer_load_dword v20, v20, s[0:3], 0 idxen offset:32
  1180: buffer_load_dword v21, v21, s[0:3], 0 idxen offset:32
  1188: v_nop
  118c: s_mov_b32 s0, 0x44fff000                             ; 0x44fff000=2047.5f
  1194: s_waitcnt vmcnt(25)
  1198: v_fmac_f32_e32 v35, v56, v26
  119c: v_mul_legacy_f32_e32 v56, v19, v19
  11a0: v_fmac_f32_e32 v56, v16, v16
  11a4: s_waitcnt vmcnt(23)
  11a8: v_fmac_f32_e32 v36, v9, v53
  11ac: s_waitcnt vmcnt(22)
  11b0: v_fmac_f32_e32 v35, v39, v27
  11b4: s_waitcnt vmcnt(21)
  11b8: v_fmac_f32_e32 v33, v49, v58
  11bc: s_waitcnt vmcnt(20)
  11c0: v_fmac_f32_e32 v34, v28, v26
  11c4: s_waitcnt vmcnt(19)
  11c8: v_fmac_f32_e32 v37, v40, v54
  11cc: v_fmac_f32_e32 v36, v38, v54
  11d0: v_mul_legacy_f32_e32 v9, v35, v24
  11d4: s_waitcnt vmcnt(18)
  11d8: v_fmac_f32_e32 v33, v43, v26
  11dc: s_waitcnt vmcnt(17)
  11e0: v_fmac_f32_e32 v34, v59, v27
  11e4: v_fmac_f32_e32 v56, v18, v18
  11e8: s_waitcnt vmcnt(16)
  11ec: v_fmac_f32_e32 v17, v29, v54
  11f0: s_waitcnt vmcnt(15)
  11f4: v_fmac_f32_e32 v36, v41, v57
  11f8: s_waitcnt vmcnt(14)
  11fc: v_fmac_f32_e32 v37, v42, v57
  1200: v_fmac_f32_e32 v9, v34, v23
  1204: s_waitcnt vmcnt(13)
  1208: v_fmac_f32_e32 v33, v30, v27
  120c: v_rsq_f32_e32 v56, v56
  1210: s_waitcnt vmcnt(12)
  1214: v_fmac_f32_e32 v37, v45, v55
  1218: s_waitcnt vmcnt(11)
  121c: v_fmac_f32_e32 v17, v22, v57
  1220: v_fmac_f32_e32 v9, v33, v25
  1224: s_waitcnt vmcnt(9)
  1228: v_fmac_f32_e32 v36, v46, v55
  122c: v_fmac_f32_e32 v37, v44, v58
  1230: v_fmac_f32_e64 v35, -v9, v24
  1238: s_waitcnt vmcnt(6)
  123c: v_fmac_f32_e32 v17, v31, v55
  1240: v_fmac_f32_e32 v36, v50, v58
  1244: v_fmac_f32_e32 v37, v48, v26
  1248: v_mul_legacy_f32_e32 v22, v56, v16
  124c: v_mul_legacy_f32_e32 v19, v56, v19
  1250: s_waitcnt vmcnt(4)
  1254: v_fmac_f32_e32 v17, v32, v58
  1258: v_fmac_f32_e32 v36, v51, v26
  125c: s_waitcnt vmcnt(3)
  1260: v_fmac_f32_e32 v37, v47, v27
  1264: v_fmac_f32_e64 v34, -v9, v23
  126c: v_mul_legacy_f32_e32 v16, v35, v35
  1270: s_waitcnt vmcnt(1)
  1274: v_fmac_f32_e32 v17, v20, v26
  1278: v_fmac_f32_e64 v33, -v9, v25
  1280: v_mul_legacy_f32_e32 v20, v37, v19
  1284: v_fmac_f32_e32 v36, v52, v27
  1288: v_fmac_f32_e32 v16, v34, v34
  128c: v_mul_legacy_f32_e32 v9, v56, v18
  1290: s_waitcnt vmcnt(0)
  1294: v_fmac_f32_e32 v17, v21, v27
  1298: v_mov_b32_e32 v18, 0
  129c: v_fmac_f32_e32 v20, v36, v22
  12a0: v_fmac_f32_e32 v16, v33, v33
  12a4: v_fmac_f32_e32 v20, v17, v9
  12a8: v_rsq_f32_e32 v16, v16
  12ac: v_fmac_f32_e64 v37, -v20, v19
  12b4: v_fmac_f32_e64 v36, -v20, v22
  12bc: v_fmac_f32_e64 v17, -v20, v9
  12c4: v_mul_legacy_f32_e32 v21, v37, v37
  12c8: v_mul_legacy_f32_e32 v27, v34, v16
  12cc: v_mul_legacy_f32_e32 v26, v33, v16
  12d0: v_mul_legacy_f32_e32 v16, v35, v16
  12d4: v_fmac_f32_e32 v21, v36, v36
  12d8: v_mul_legacy_f32_e32 v28, v27, v25
  12dc: v_mul_legacy_f32_e32 v20, v26, v24
  12e0: v_mul_legacy_f32_e32 v29, v16, v23
  12e4: v_fma_mix_f32 v30, v27, v6, 0 op_sel_hi:[0,1,0]
  12ec: v_fmac_f32_e32 v21, v17, v17
  12f0: v_fma_mix_f32 v31, v16, v6, 0 op_sel_hi:[0,1,0]
  12f8: v_fma_mix_f32 v32, v26, v6, 0 op_sel_hi:[0,1,0]
  1300: v_fma_mix_f32 v33, v27, v5, 0 op_sel_hi:[0,1,0]
  1308: v_fma_mix_f32 v38, v27, v6, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  1310: v_fma_f32 v27, v27, v24, -v29
  1318: v_fma_mix_f32 v34, v16, v5, 0 op_sel_hi:[0,1,0]
  1320: v_fma_mix_f32 v39, v16, v6, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  1328: v_fma_f32 v16, v16, v25, -v20
  1330: v_fma_f32 v20, v26, v23, -v28
  1338: v_fma_mix_f32 v35, v26, v5, 0 op_sel_hi:[0,1,0]
  1340: v_fma_mix_f32 v26, v26, v6, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  1348: v_fmac_f32_e32 v32, v7, v27
  134c: v_fmac_f32_e32 v38, v4, v16
  1350: v_fmac_f32_e32 v39, v4, v20
  1354: v_rsq_f32_e32 v21, v21
  1358: v_fmac_f32_e32 v30, v7, v16
  135c: v_fmac_f32_e32 v33, v1, v16
  1360: v_fmac_f32_e32 v26, v4, v27
  1364: v_fmac_f32_e32 v32, v3, v25
  1368: v_fmac_f32_e32 v38, v2, v23
  136c: v_fmac_f32_e32 v39, v2, v24
  1370: v_fmac_f32_e32 v31, v7, v20
  1374: v_fmac_f32_e32 v34, v1, v20
  1378: v_fmac_f32_e32 v35, v1, v27
  137c: v_mul_legacy_f32_e32 v20, v36, v21
  1380: v_fmac_f32_e32 v30, v3, v23
  1384: v_fmac_f32_e32 v33, v0, v23
  1388: v_mul_legacy_f32_e32 v23, v37, v21
  138c: v_mul_legacy_f32_e32 v21, v17, v21
  1390: v_add_f32_e32 v17, v32, v11
  1394: v_fmac_f32_e32 v26, v2, v25
  1398: v_add_f32_e64 v11, |v39|, |v38|
  13a0: v_fmac_f32_e32 v31, v3, v24
  13a4: v_fmac_f32_e32 v34, v0, v24
  13a8: v_fmac_f32_e32 v35, v0, v25
  13ac: v_mul_legacy_f32_e32 v24, v21, v19
  13b0: v_add_f32_e64 v11, v11, |v26|
  13b8: v_mul_legacy_f32_e32 v25, v20, v9
  13bc: v_add_f32_e32 v16, v31, v12
  13c0: v_add_f32_e64 v12, |v34|, |v33|
  13c8: v_add_f32_e32 v15, v30, v15
  13cc: v_mul_legacy_f32_e32 v27, v23, v22
  13d0: v_fma_mix_f32 v28, v20, v6, 0 op_sel_hi:[0,1,0]
  13d8: v_fma_mix_f32 v29, v23, v6, 0 op_sel_hi:[0,1,0]
  13e0: v_fma_mix_f32 v30, v21, v6, 0 op_sel_hi:[0,1,0]
  13e8: v_fma_mix_f32 v31, v20, v5, 0 op_sel_hi:[0,1,0]
  13f0: v_fma_mix_f32 v32, v23, v5, 0 op_sel_hi:[0,1,0]
  13f8: v_fma_mix_f32 v36, v20, v6, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  1400: v_fma_mix_f32 v37, v23, v6, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  1408: v_fma_f32 v23, v23, v9, -v24
  1410: v_fma_mix_f32 v5, v21, v5, 0 op_sel_hi:[0,1,0]
  1418: v_fma_mix_f32 v6, v21, v6, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  1420: v_fma_f32 v21, v21, v22, -v25
  1428: v_rcp_f32_e32 v11, v11
  142c: v_fma_f32 v20, v20, v19, -v27
  1434: v_add_f32_e64 v12, v12, |v35|
  143c: v_fmac_f32_e32 v36, v4, v23
  1440: v_fmac_f32_e32 v37, v4, v21
  1444: v_fmac_f32_e32 v28, v7, v23
  1448: v_fmac_f32_e32 v29, v7, v21
  144c: v_fmac_f32_e32 v30, v7, v20
  1450: v_fmac_f32_e32 v31, v1, v23
  1454: v_fmac_f32_e32 v32, v1, v21
  1458: v_fmac_f32_e32 v5, v1, v20
  145c: v_fmac_f32_e32 v6, v4, v20
  1460: v_rcp_f32_e32 v12, v12
  1464: v_mul_legacy_f32_e32 v1, v38, v11
  1468: v_fmac_f32_e32 v36, v2, v22
  146c: v_fmac_f32_e32 v37, v2, v19
  1470: v_fmac_f32_e32 v6, v2, v9
  1474: v_fmac_f32_e32 v28, v3, v22
  1478: v_fmac_f32_e32 v29, v3, v19
  147c: v_fmac_f32_e32 v30, v3, v9
  1480: v_fmac_f32_e32 v32, v0, v19
  1484: v_mul_legacy_f32_e32 v2, v39, v11
  1488: v_mul_legacy_f32_e64 v3, v26, -v11 clamp
  1490: v_cmp_le_f32_e32 vcc, 0, v1
  1494: v_add_f32_e64 v19, |v37|, |v36|
  149c: v_fmac_f32_e32 v5, v0, v9
  14a0: v_fmac_f32_e32 v31, v0, v22
  14a4: v_add_f32_e32 v0, v28, v14
  14a8: v_cndmask_b32_e64 v1, -v3, v3, vcc
  14b0: v_cmp_le_f32_e32 vcc, 0, v2
  14b4: v_add_f32_e64 v14, v19, |v6|
  14bc: v_mul_legacy_f32_e32 v4, v33, v12
  14c0: v_mul_legacy_f32_e32 v7, v34, v12
  14c4: v_mul_legacy_f32_e64 v9, v35, -v12 clamp
  14cc: v_cndmask_b32_e64 v2, -v3, v3, vcc
  14d4: v_rcp_f32_e32 v23, v14
  14d8: v_cmp_le_f32_e32 vcc, 0, v4
  14dc: v_add_f32_e64 v4, |v32|, |v31|
  14e4: v_fmac_f32_e32 v1, v38, v11
  14e8: v_fmac_f32_e32 v2, v39, v11
  14ec: v_cndmask_b32_e64 v3, -v9, v9, vcc
  14f4: v_cmp_le_f32_e32 vcc, 0, v7
  14f8: v_add_f32_e64 v4, v4, |v5|
  1500: v_fma_f32 v11, 0x44fff000, v1, s0                    ; 0x44fff000=2047.5f
  150c: v_add_f32_e32 v1, v29, v10
  1510: v_fmac_f32_e32 v3, v33, v12
  1514: v_cndmask_b32_e64 v7, -v9, v9, vcc
  151c: v_rcp_f32_e32 v22, v4
  1520: v_cvt_u32_f32_e32 v10, v11
  1524: v_mul_legacy_f32_e32 v11, v36, v23
  1528: v_mul_legacy_f32_e64 v6, v6, -v23 clamp
  1530: v_fmac_f32_e32 v7, v34, v12
  1534: v_mul_legacy_f32_e32 v12, v37, v23
  1538: v_fma_f32 v2, 0x44fff000, v2, s0                     ; 0x44fff000=2047.5f
  1544: v_cmp_le_f32_e32 vcc, 0, v11
  1548: v_fma_f32 v3, 0x44fff000, v3, s0                     ; 0x44fff000=2047.5f
  1554: v_fma_f32 v7, 0x44fff000, v7, s0                     ; 0x44fff000=2047.5f
  1560: v_mul_legacy_f32_e32 v14, v31, v22
  1564: v_mul_legacy_f32_e32 v19, v32, v22
  1568: v_cndmask_b32_e64 v9, -v6, v6, vcc
  1570: v_cmp_le_f32_e32 vcc, 0, v12
  1574: v_mul_legacy_f32_e64 v5, v5, -v22 clamp
  157c: v_cvt_u32_f32_e32 v3, v3
  1580: v_fmac_f32_e32 v9, v36, v23
  1584: v_cndmask_b32_e64 v6, -v6, v6, vcc
  158c: v_cmp_le_f32_e32 vcc, 0, v14
  1590: v_cvt_u32_f32_e32 v14, v7
  1594: v_fmac_f32_e32 v6, v37, v23
  1598: v_cndmask_b32_e64 v12, -v5, v5, vcc
  15a0: v_cmp_le_f32_e32 vcc, 0, v19
  15a4: v_cvt_u32_f32_e32 v19, v2
  15a8: v_fma_f32 v2, 0x44fff000, v9, s0                     ; 0x44fff000=2047.5f
  15b4: v_fma_f32 v4, 0x44fff000, v6, s0                     ; 0x44fff000=2047.5f
  15c0: v_fmac_f32_e32 v12, v31, v22
  15c4: v_cndmask_b32_e64 v5, -v5, v5, vcc
  15cc: v_lshl_or_b32 v10, v19, 12, v10
  15d4: v_cvt_u32_f32_e32 v9, v2
  15d8: v_cvt_u32_f32_e32 v4, v4
  15dc: v_fma_f32 v6, 0x44fff000, v12, s0                    ; 0x44fff000=2047.5f
  15e8: v_fmac_f32_e32 v5, v32, v22
  15ec: v_add_f32_e32 v2, v30, v13
  15f0: v_lshl_or_b32 v3, v14, 12, v3
  15f8: v_lshl_or_b32 v7, v4, 12, v9
  1600: v_cvt_u32_f32_e32 v6, v6
  1604: v_fma_f32 v5, 0x44fff000, v5, s0                     ; 0x44fff000=2047.5f
  1610: buffer_store_dwordx3 v[15:17], v8, s[20:23], 0 idxen
  1618: buffer_store_dwordx3 v[0:2], v8, s[20:23], 0 idxen offset:12
  1620: buffer_store_dword v10, v8, s[20:23], 0 idxen offset:24
  1628: buffer_store_dword v7, v8, s[20:23], 0 idxen offset:28
  1630: v_cvt_u32_f32_e32 v5, v5
  1634: v_lshl_or_b32 v5, v5, 12, v6
  163c: buffer_store_dword v3, v8, s[20:23], 0 idxen offset:32
  1644: buffer_store_dword v5, v8, s[20:23], 0 idxen offset:36
  164c: buffer_store_dword v18, v8, s[20:23], 0 idxen offset:40
L_1654:
  1654: s_andn2_b64 exec, s[12:13], exec
  1658: s_cbranch_execz 23                                   ; -> L_16b8
  165c: s_mov_b32 s0, 0
  1660: s_mov_b32 s1, 0
  1664: s_mov_b32 s2, 0
  1668: v_mov_b32_e32 v0, s0
  166c: v_add_nc_u32_e32 v3, s7, v8
  1670: v_mov_b32_e32 v1, s1
  1674: v_mov_b32_e32 v2, s2
  1678: v_mov_b32_e32 v4, 0
  167c: buffer_store_dwordx3 v[0:2], v3, s[20:23], 0 idxen
  1684: buffer_store_dwordx3 v[0:2], v3, s[20:23], 0 idxen offset:12
  168c: v_mov_b32_e32 v0, 1
  1690: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:24
  1698: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:28
  16a0: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:32
  16a8: buffer_store_dword v4, v3, s[20:23], 0 idxen offset:36
  16b0: buffer_store_dword v0, v3, s[20:23], 0 idxen offset:40
L_16b8:
  16b8: s_endpgm
