; ============================================================================
; SHADER: vfx_proj_decal_trail:CS_SpawnLiquidTrail_SampleDecalRaycastPrePass_b839de07_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xfe4 (3708B, header) | INSNS: 664 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (13 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x088 (136) reg=215 stride=420 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg=213 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x138 (312) reg=214 stride=384 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x140 (320) reg=212 stride=1472 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d8 (472) reg=209 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=222 stride=120 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=221 stride=8 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=218 stride=40 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 26 stride=32 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 30 stride=36 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 24 stride=1 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 18 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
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
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=225 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=226 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=211 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=110 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=26 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=30 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=24 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=18 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=222 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=221 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=218 tbl_off=0x010
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s58, s5
  0008: s_mov_b32 s59, 0
  000c: v_lshl_add_u32 v4, s7, 6, v0
  0014: s_load_dwordx4 s[24:27], s[58:59], 0xc0
  001c: s_mov_b64 s[56:57], exec
  0020: s_waitcnt lgkmcnt(0)
  0024: s_buffer_load_dword s0, s[24:27], 16
  002c: s_load_dwordx4 s[20:23], s[58:59], 0xa0
  0034: s_waitcnt lgkmcnt(0)
  0038: v_cmpx_gt_u32_e32 s0, v4
  003c: s_cbranch_execz 0x381                                ; -> L_0e44
  0040: s_buffer_load_dwordx4 s[36:39], s[24:27], 4
  0048: s_load_dwordx4 s[32:35], s[58:59], 32
  0050: s_load_dwordx4 s[28:31], s[58:59], 96
  0058: s_load_dwordx4 s[40:43], s[58:59], 64
  0060: s_mov_b32 s7, 0
  0064: s_mov_b64 s[0:1], exec
  0068: s_waitcnt lgkmcnt(0)
  006c: v_add_nc_u32_e32 v4, s38, v4
  0070: buffer_load_dwordx2 v[13:14], v4, s[32:35], 0 idxen
  0078: s_waitcnt vmcnt(0)
  007c: v_bfe_u32 v9, v13, 20, 10
  0084: v_bfe_u32 v12, v14, 10, 8
  008c: buffer_load_dword v6, v9, s[28:31], 0 idxen
  0094: s_waitcnt vmcnt(0)
  0098: v_cmpx_eq_u32_sdwa v6, v12 src0_sel:BYTE_0 src1_sel:DWORD
  00a0: s_cbranch_execz 18                                   ; -> L_00ec
  00a4: s_nop 0
  00a8: s_nop 0
  00ac: s_nop 0
  00b0: buffer_load_dword v14, v9, s[28:31], 0 idxen offset:4
  00b8: buffer_load_dword v10, v9, s[28:31], 0 idxen offset:8
  00c0: buffer_load_dword v11, v9, s[28:31], 0 idxen offset:12
  00c8: buffer_load_dword v5, v9, s[28:31], 0 idxen offset:16
  00d0: buffer_load_dword v7, v9, s[28:31], 0 idxen offset:20
  00d8: buffer_load_dword v8, v9, s[28:31], 0 idxen offset:24
  00e0: buffer_load_dword v9, v9, s[28:31], 0 idxen offset:28
  00e8: s_waitcnt vmcnt(6)
L_00ec:
  00ec: s_andn2_b64 exec, s[0:1], exec
  00f0: s_cbranch_execz 65                                   ; -> L_01f8
  00f4: s_waitcnt vmcnt(3)
  00f8: v_and_b32_e32 v5, 0x3ff, v14
  0100: s_waitcnt vmcnt(2)
  0104: v_xor_b32_e32 v7, v14, v13
  0108: s_waitcnt vmcnt(1)
  010c: v_lshrrev_b32_e32 v8, 18, v14
  0110: s_mov_b32 s2, 0xc083c5
  0118: v_bfe_u32 v10, v13, 10, 10
  0120: buffer_load_dword v6, v5, s[40:43], 0 idxen offset:8
  0128: buffer_load_dword v11, v5, s[40:43], 0 idxen offset:4
  0130: v_and_or_b32 v8, v8, 0xfff, v7
  013c: v_lshlrev_b32_e32 v15, 16, v13
  0140: v_mov_b32_e32 v14, 0
  0144: v_xor_b32_sdwa v7, v7, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  014c: v_and_or_b32 v10, v15, 0x3ff0000, v10
  0158: v_xor_b32_e32 v7, 61, v7
  015c: v_lshl_add_u32 v7, v7, 3, v7
  0164: v_lshrrev_b32_e32 v8, 4, v7
  0168: v_xor_b32_e32 v7, v8, v7
  016c: v_mul_lo_u32 v7, 0x27d4eb2d, v7                      ; 0x27d4eb2d=f16(-3674,0.030579)
  0178: v_lshrrev_b32_e32 v8, 15, v7
  017c: v_xor_b32_e32 v7, v8, v7
  0180: v_mad_u32_u24 v7, v7, s2, 0x3c6ef35f                 ; 0x3c6ef35f=0.01458439f
  018c: v_lshrrev_b32_e32 v8, 12, v7
  0190: v_xor_b32_e32 v7, v8, v7
  0194: v_mad_u32_u24 v7, v7, s2, 0x4cdf5a75                 ; 0x4cdf5a75=1.171015e+08f
  01a0: v_lshrrev_b32_e32 v8, 12, v7
  01a4: v_xor_b32_e32 v7, v8, v7
  01a8: v_mad_u32_u24 v7, v7, s2, 0x61c88639                 ; 0x61c88639=f16(-9.495e-05,740)
  01b4: v_lshrrev_b32_e32 v8, 12, v7
  01b8: v_and_b32_e32 v7, 0xffffff, v7
  01c0: v_xor_b32_e32 v7, v7, v8
  01c4: v_mov_b32_e32 v8, 0
  01c8: s_waitcnt vmcnt(2)
  01cc: v_cvt_f32_u32_e32 v9, v7
  01d0: v_mov_b32_e32 v7, 0
  01d4: s_waitcnt vmcnt(1)
  01d8: v_mul_legacy_f32_e32 v6, 0x33800000, v6              ; 0x33800000=f16(0,0.23438)
  01e0: s_waitcnt vmcnt(0)
  01e4: v_fmac_f32_e32 v11, v6, v9
  01e8: v_mov_b32_e32 v9, 0
  01ec: v_mov_b32_e32 v6, v12
  01f0: v_cvt_u32_f32_sdwa v11, v11 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
L_01f8:
  01f8: s_mov_b64 exec, s[0:1]
  01fc: s_waitcnt vmcnt(3)
  0200: buffer_load_dword v15, v5, s[40:43], 0 idxen offset:12
  0208: v_add_f32_e32 v12, s36, v14
  020c: s_mov_b32 s5, 0
  0210: s_mov_b64 s[38:39], exec
  0214: s_waitcnt vmcnt(0)
  0218: v_cmpx_lt_f32_e32 v12, v15
  021c: s_cbranch_execz 0x2f1                                ; -> L_0de4
  0220: s_nop 0
  0224: s_nop 0
  0228: s_nop 0
  022c: buffer_load_dword v14, v5, s[40:43], 0 idxen
  0234: s_waitcnt vmcnt(0)
  0238: v_mul_legacy_f32_e32 v15, v12, v14
  023c: v_cmp_lt_f32_e32 vcc, 0, v14
  0240: v_cvt_u32_f32_e32 v15, v15
  0244: v_add_nc_u32_e32 v15, 1, v15
  0248: v_cndmask_b32_e32 v14, 1, v15, vcc
  024c: v_cmp_lt_u32_sdwa s[0:1], v11, v11 src0_sel:WORD_0 src1_sel:WORD_1
  0254: v_cmp_gt_u32_sdwa s[2:3], v14, v11 src0_sel:DWORD src1_sel:WORD_0
  025c: s_and_b64 s[0:1], s[0:1], s[2:3]
  0260: s_and_saveexec_b64 s[60:61], s[0:1]
  0264: s_cbranch_execz 0x2df                                ; -> L_0de4
  0268: s_load_dwordx4 s[48:51], s[4:5], 0x500
  0270: v_and_b32_e32 v24, 0x3ff, v13
  0278: s_load_dwordx4 s[44:47], s[4:5], 0x220
  0280: v_bfe_u32 v13, v13, 10, 10
  0288: s_mov_b64 s[0:1], exec
  028c: s_waitcnt lgkmcnt(0)
  0290: buffer_load_dword v14, v24, s[48:51], 0 idxen offset:160
  0298: buffer_load_dword v17, v24, s[48:51], 0 idxen offset:168
  02a0: buffer_load_dword v16, v24, s[48:51], 0 idxen offset:172
  02a8: s_waitcnt vmcnt(2)
  02ac: v_add_nc_u32_e32 v15, v14, v13
  02b0: s_waitcnt vmcnt(1)
  02b4: v_xor_b32_sdwa v17, v17, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  02bc: buffer_load_dwordx2 v[18:19], v15, s[44:47], 0 idxen offset:128
  02c4: buffer_load_dword v14, v15, s[44:47], 0 idxen offset:12
  02cc: buffer_load_dword v22, v15, s[44:47], 0 idxen offset:76
  02d4: v_xor_b32_e32 v17, 61, v17
  02d8: v_lshl_add_u32 v17, v17, 3, v17
  02e0: v_lshrrev_b32_e32 v20, 4, v17
  02e4: v_xor_b32_e32 v17, v20, v17
  02e8: v_mul_lo_u32 v17, 0x27d4eb2d, v17                    ; 0x27d4eb2d=f16(-3674,0.030579)
  02f4: v_lshrrev_b32_e32 v20, 15, v17
  02f8: v_xor_b32_e32 v32, v20, v17
  02fc: v_and_b32_e32 v17, 1, v32
  0300: v_cmp_eq_u32_e32 vcc, 1, v17
  0304: v_mov_b32_e32 v17, v32
  0308: s_waitcnt vmcnt(2)
  030c: v_cndmask_b32_e32 v20, v18, v19, vcc
  0310: v_cmpx_eq_u32_e32 0, v20
  0314: v_and_b32_e32 v20, 1, v32
  0318: v_xor_b32_e32 v17, 1, v32
  031c: v_cmp_eq_u32_e32 vcc, 1, v20
  0320: v_cndmask_b32_e32 v20, v19, v18, vcc
  0324: s_mov_b64 exec, s[0:1]
  0328: v_bfe_u32 v19, v17, 8, 1
  0330: v_cvt_f32_ubyte2_e32 v21, v17
  0334: v_lshrrev_b32_e32 v18, 8, v17
  0338: v_lshlrev_b32_e32 v17, 5, v17
  033c: s_load_dwordx4 s[52:55], s[4:5], 0x4e0
  0344: v_cmp_eq_u32_e32 vcc, 0, v19
  0348: v_bfrev_b32_e32 v19, v20
  034c: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  0354: v_and_b32_e32 v18, 1, v18
  0358: s_load_dwordx4 s[0:3], s[58:59], null
  0360: v_and_b32_e32 v17, 32, v17
  0364: v_cndmask_b32_e32 v19, v19, v20, vcc
  0368: s_mov_b64 s[62:63], exec
  036c: v_cmp_ne_u32_e32 vcc, 0, v19
  0370: v_ffbh_u32_e32 v20, v19
  0374: v_cndmask_b32_e32 v20, 32, v20, vcc
  0378: v_cmp_eq_u32_e32 vcc, 1, v18
  037c: v_sub_nc_u32_e32 v20, 31, v20
  0380: v_cvt_f32_u32_e32 v20, v20
  0384: v_mul_legacy_f32_e32 v20, v21, v20
  0388: v_cvt_u32_f32_e32 v20, v20
  038c: v_lshrrev_b32_e32 v19, v20, v19
  0390: v_ffbl_b32_e32 v19, v19
  0394: v_sub_nc_u32_e32 v18, 31, v19
  0398: v_add_nc_u32_e32 v19, v20, v19
  039c: v_sub_nc_u32_e32 v18, v18, v20
  03a0: v_mov_b32_e32 v20, 0
  03a4: v_cndmask_b32_e32 v18, v19, v18, vcc
  03a8: v_mov_b32_e32 v19, v20
  03ac: v_add_nc_u32_e32 v17, v18, v17
  03b0: v_mov_b32_e32 v18, v20
  03b4: v_add_nc_u32_e32 v34, v17, v16
  03b8: v_mov_b32_e32 v16, 0
  03bc: s_waitcnt lgkmcnt(0)
  03c0: buffer_load_dword v25, v34, s[0:3], 0 idxen offset:4
  03c8: buffer_load_dword v21, v34, s[0:3], 0 idxen offset:12
  03d0: s_waitcnt vmcnt(1)
  03d4: v_lshlrev_b32_e32 v23, 7, v25
  03d8: buffer_load_dword v33, v[22:23], s[52:55], 0 idxen offen offset:60
  03e0: s_waitcnt vmcnt(0)
  03e4: v_cmpx_ne_u32_e32 0, v33
  03e8: s_cbranch_execz 0x1ff                                ; -> L_0be8
  03ec: s_nop 0
  03f0: s_nop 0
  03f4: s_nop 0
  03f8: buffer_load_dword v16, v34, s[0:3], 0 idxen offset:28
  0400: buffer_load_dword v40, v15, s[44:47], 0 idxen
  0408: v_add_nc_u32_e32 v32, v32, v0
  040c: v_cmp_eq_u32_e64 s[0:1], 1, v25
  0414: v_and_b32_e32 v33, 31, v33
  0418: v_cmp_eq_u32_e64 s[2:3], 2, v25
  0420: s_load_dwordx8 s[12:19], s[4:5], 0x760
  0428: v_cmp_eq_u32_e32 vcc, 0, v25
  042c: buffer_load_dwordx3 v[26:28], v15, s[44:47], 0 idxen offset:32
  0434: v_bfm_b32 v33, v33, 0
  043c: buffer_load_dwordx3 v[29:31], v15, s[44:47], 0 idxen offset:48
  0444: buffer_load_dwordx3 v[18:20], v24, s[48:51], 0 idxen offset:128
  044c: buffer_load_dwordx3 v[37:39], v24, s[48:51], 0 idxen offset:144
  0454: v_or_b32_e32 v23, 64, v23
  0458: s_waitcnt vmcnt(5)
  045c: v_mul_lo_u32 v34, v16, v0
  0464: v_add3_u32 v16, v32, v16, v34
  046c: v_cndmask_b32_e64 v32, v7, v8, s[0:1]
  0474: s_waitcnt vmcnt(0)
  0478: v_mul_legacy_f32_e32 v39, 0x3a001002, v39            ; 0x3a001002=0.0004885198f
  0480: v_xor_b32_sdwa v16, v16, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0488: v_cndmask_b32_e64 v32, v32, v9, s[2:3]
  0490: v_mul_legacy_f32_e32 v37, 0x3a001002, v37            ; 0x3a001002=0.0004885198f
  0498: v_mul_legacy_f32_e32 v38, 0x3a802008, v38            ; 0x3a802008=0.0009775171f
  04a0: v_xor_b32_e32 v16, 61, v16
  04a4: v_and_b32_e32 v34, v33, v32
  04a8: v_lshl_add_u32 v16, v16, 3, v16
  04b0: v_cmp_ne_u32_e64 s[8:9], v34, v33
  04b8: v_lshrrev_b32_e32 v34, 4, v16
  04bc: v_cndmask_b32_e64 v32, 0, v32, s[8:9]
  04c4: v_xor_b32_e32 v16, v34, v16
  04c8: v_mul_lo_u32 v16, 0x27d4eb2d, v16                    ; 0x27d4eb2d=f16(-3674,0.030579)
  04d4: v_lshrrev_b32_e32 v34, 15, v16
  04d8: v_xor_b32_e32 v41, v34, v16
  04dc: v_not_b32_e32 v16, v32
  04e0: v_bfe_u32 v34, v41, 8, 1
  04e8: v_and_b32_e32 v16, v33, v16
  04ec: v_cvt_f32_ubyte2_e32 v35, v41
  04f0: v_lshrrev_b32_e32 v33, 8, v41
  04f4: v_cmp_eq_u32_e64 s[8:9], 0, v34
  04fc: v_bfrev_b32_e32 v34, v16
  0500: v_mul_legacy_f32_e32 v35, 0x3b808081, v35            ; 0x3b808081=0.003921569f
  0508: v_and_b32_e32 v33, 1, v33
  050c: v_cndmask_b32_e64 v16, v34, v16, s[8:9]
  0514: v_cmp_ne_u32_e64 s[8:9], 0, v16
  051c: v_ffbh_u32_e32 v34, v16
  0520: v_cndmask_b32_e64 v34, 32, v34, s[8:9]
  0528: v_cmp_eq_u32_e64 s[8:9], 1, v33
  0530: v_sub_nc_u32_e32 v34, 31, v34
  0534: v_cvt_f32_u32_e32 v34, v34
  0538: v_mul_legacy_f32_e32 v34, v35, v34
  053c: v_cvt_u32_f32_e32 v34, v34
  0540: v_lshrrev_b32_e32 v16, v34, v16
  0544: v_ffbl_b32_e32 v16, v16
  0548: v_sub_nc_u32_e32 v33, 31, v16
  054c: v_add_nc_u32_e32 v16, v34, v16
  0550: v_sub_nc_u32_e32 v33, v33, v34
  0554: v_cndmask_b32_e64 v16, v16, v33, s[8:9]
  055c: v_lshl_or_b32 v32, 1, v16, v32
  0564: v_lshl_add_u32 v23, v16, 3, v23
  056c: v_mul_lo_u32 v16, 92, v25
  0578: v_cndmask_b32_e64 v8, v8, v32, s[0:1]
  0580: v_cndmask_b32_e32 v7, v7, v32, vcc
  0584: v_cndmask_b32_e64 v9, v9, v32, s[2:3]
  058c: v_cvt_i32_f32_e32 v32, v40
  0590: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  0598: buffer_load_dword v25, v[15:16], s[44:47], 0 idxen offen offset:192
  05a0: buffer_load_dwordx4 v[33:36], v[15:16], s[44:47], 0 idxen offen offset:220
  05a8: s_waitcnt lgkmcnt(0)
  05ac: image_load v24, [v32,v24], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  05b8: s_waitcnt vmcnt(0)
  05bc: v_lshrrev_b32_e32 v40, 21, v24
  05c0: v_bfe_u32 v42, v24, 11, 10
  05c8: v_and_b32_e32 v24, 0x7ff, v24
  05d0: v_cvt_f32_u32_e32 v40, v40
  05d4: v_cvt_f32_u32_e32 v42, v42
  05d8: v_cvt_f32_u32_e32 v24, v24
  05dc: v_add_f32_e32 v40, 0.5, v40
  05e0: v_add_f32_e32 v42, 0.5, v42
  05e4: v_add_f32_e32 v24, 0.5, v24
  05e8: v_fmac_f32_e32 v18, v37, v40
  05ec: v_fmac_f32_e32 v19, v38, v42
  05f0: v_fmac_f32_e32 v20, v39, v24
  05f4: v_mad_u32_u24 v24, 0xc083c5, v41, s0
  0600: v_mad_u32_u24 v37, 0xc083c5, v24, s0
  060c: v_mad_u32_u24 v24, 0xc083c5, v37, v24
  0618: v_mad_u32_u24 v37, 0xc083c5, v24, v37
  0624: v_lshrrev_b32_e32 v38, 12, v24
  0628: v_lshrrev_b32_e32 v39, 12, v37
  062c: v_xor_b32_e32 v24, v38, v24
  0630: v_xor_b32_e32 v37, v39, v37
  0634: v_mad_u32_u24 v24, 0xc083c5, v37, v24
  0640: v_mad_u32_u24 v37, 0xc083c5, v24, v37
  064c: v_lshrrev_b32_e32 v38, 12, v24
  0650: v_and_b32_e32 v24, 0xffffff, v24
  0658: v_lshrrev_b32_e32 v39, 12, v37
  065c: v_and_b32_e32 v37, 0xffffff, v37
  0664: v_xor_b32_e32 v24, v24, v38
  0668: buffer_load_dword v38, v[22:23], s[52:55], 0 idxen offen
  0670: v_or_b32_e32 v23, 4, v23
  0674: v_xor_b32_e32 v37, v37, v39
  0678: v_cvt_f32_u32_e32 v24, v24
  067c: buffer_load_dword v22, v[22:23], s[52:55], 0 idxen offen
  0684: v_cvt_f32_u32_e32 v37, v37
  0688: v_mul_legacy_f32_e32 v24, 0x2b800080, v24            ; 0x2b800080=f16(7.6294e-06,0.058594)
  0690: v_mul_legacy_f32_e32 v37, 0x2b800080, v37            ; 0x2b800080=f16(7.6294e-06,0.058594)
  0698: s_waitcnt vmcnt(1)
  069c: v_cvt_f32_u32_sdwa v39, v38 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  06a4: v_cvt_f32_u32_sdwa v38, v38 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  06ac: v_mul_legacy_f32_e32 v39, 0x37800080, v39            ; 0x37800080=1.525902e-05f
  06b4: s_waitcnt vmcnt(0)
  06b8: v_cvt_f32_u32_sdwa v23, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  06c0: v_mul_legacy_f32_e32 v38, 0x37800080, v38            ; 0x37800080=1.525902e-05f
  06c8: v_cvt_f32_u32_sdwa v22, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  06d0: v_fmac_f32_e32 v39, v24, v23
  06d4: v_fmac_f32_e32 v38, v37, v22
  06d8: v_fma_f32 v22, v39, 2.0, -1.0
  06e0: v_add_nc_u32_e32 v39, 0xc0, v16
  06e8: v_fma_f32 v23, v38, 2.0, -1.0
  06f0: v_mul_legacy_f32_e32 v22, v22, v34
  06f4: v_fmac_f32_e32 v18, v22, v26
  06f8: v_fmac_f32_e32 v19, v22, v27
  06fc: v_fmac_f32_e32 v20, v22, v28
  0700: v_mul_legacy_f32_e32 v22, v23, v33
  0704: v_fmac_f32_e32 v18, v22, v29
  0708: v_fmac_f32_e32 v19, v22, v30
  070c: v_fmac_f32_e32 v20, v22, v31
  0710: buffer_load_dwordx3 v[41:43], v21, s[48:51], 0 idxen offset:128
  0718: buffer_load_dwordx3 v[22:24], v21, s[48:51], 0 idxen offset:144
  0720: image_load v32, [v32,v21], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  072c: v_nop
  0730: s_mov_b64 s[16:17], exec
  0734: s_waitcnt vmcnt(1)
  0738: v_mul_legacy_f32_e32 v22, 0x3a001002, v22            ; 0x3a001002=0.0004885198f
  0740: s_waitcnt vmcnt(0)
  0744: v_lshrrev_b32_e32 v37, 21, v32
  0748: v_bfe_u32 v38, v32, 11, 10
  0750: v_and_b32_e32 v32, 0x7ff, v32
  0758: v_mul_legacy_f32_e32 v23, 0x3a802008, v23            ; 0x3a802008=0.0009775171f
  0760: v_mul_legacy_f32_e32 v24, 0x3a001002, v24            ; 0x3a001002=0.0004885198f
  0768: v_cvt_f32_u32_e32 v37, v37
  076c: v_cvt_f32_u32_e32 v38, v38
  0770: v_cvt_f32_u32_e32 v32, v32
  0774: v_add_f32_e32 v37, 0.5, v37
  0778: v_add_f32_e32 v38, 0.5, v38
  077c: v_add_f32_e32 v32, 0.5, v32
  0780: v_fma_f32 v37, v22, v37, v41
  0788: v_fma_mix_f32 v22, v25, v14, 0 op_sel_hi:[1,0,0]
  0790: v_fma_f32 v38, v23, v38, v42
  0798: v_fmac_f32_e32 v43, v24, v32
  079c: v_sub_f32_e32 v23, v18, v37
  07a0: v_rcp_f32_e32 v22, v22
  07a4: v_sub_f32_e32 v24, v19, v38
  07a8: v_sub_f32_e32 v25, v20, v43
  07ac: v_mul_legacy_f32_e32 v24, v24, v22
  07b0: v_mul_legacy_f32_e32 v23, v23, v22
  07b4: v_mul_legacy_f32_e32 v22, v25, v22
  07b8: v_mul_legacy_f32_e32 v25, v24, v24
  07bc: v_fmac_f32_e32 v25, v23, v23
  07c0: v_fmac_f32_e32 v25, v22, v22
  07c4: v_mov_b32_e32 v22, 0
  07c8: v_cmpx_gt_f32_e32 1.0, v25
  07cc: s_cbranch_execz 0xfd                                 ; -> L_0bc4
  07d0: v_fmac_f32_e64 v37, -v34, v26
  07d8: v_fmac_f32_e64 v38, -v34, v27
  07e0: v_fmac_f32_e64 v43, -v34, v28
  07e8: s_load_dwordx4 s[8:11], s[4:5], 0x300
  07f0: buffer_load_dword v42, v[15:16], s[44:47], 0 idxen offen offset:148
  07f8: v_fmac_f32_e32 v37, v33, v29
  07fc: v_fmac_f32_e32 v38, v33, v30
  0800: v_fmac_f32_e32 v43, v33, v31
  0804: buffer_load_dword v22, v[15:16], s[44:47], 0 idxen offen offset:164
  080c: buffer_load_dwordx2 v[23:24], v[15:16], s[44:47], 0 idxen offen offset:176
  0814: v_sub_f32_e32 v33, v18, v37
  0818: buffer_load_dword v1, v[15:16], s[44:47], 0 idxen offen offset:144
  0820: v_sub_f32_e32 v34, v19, v38
  0824: buffer_load_dword v32, v[15:16], s[44:47], 0 idxen offen offset:152
  082c: v_mov_b32_e32 v38, v15
  0830: s_mov_b32 s3, 0
  0834: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  083c: v_mul_legacy_f32_e32 v30, v30, v34
  0840: v_mul_legacy_f32_e32 v27, v27, v34
  0844: v_sub_f32_e32 v34, v20, v43
  0848: s_mov_b32 s1, 0xc00000
  0850: s_movk_i32 s0, 0x92
  0854: v_fmac_f32_e32 v30, v29, v33
  0858: v_fmac_f32_e32 v27, v26, v33
  085c: s_mov_b64 s[4:5], exec
  0860: s_mov_b64 s[18:19], exec
  0864: v_fma_f32 v30, v31, -v34, -v30
  086c: v_fmac_f32_e32 v27, v28, v34
  0870: v_mul_legacy_f32_e64 v34, v36, v30 clamp
  0878: v_mul_legacy_f32_e64 v35, v27, v35 clamp
  0880: s_waitcnt vmcnt(2)
  0884: v_cvt_f32_f16_e32 v41, v23
  0888: s_waitcnt vmcnt(1), lgkmcnt(0)
  088c: buffer_load_dword v37, v1, s[8:11], 0 idxen offset:24
  0894: buffer_load_dword v30, v1, s[8:11], 0 idxen
  089c: s_waitcnt vmcnt(2)
  08a0: v_bfe_u32 v26, v32, 0, 8
  08a8: buffer_load_dword v36, v1, s[8:11], 0 idxen offset:16
  08b0: s_waitcnt vmcnt(2)
  08b4: v_and_b32_e32 v29, 31, v37
  08b8: v_cvt_f32_ubyte2_e32 v27, v37
  08bc: s_waitcnt vmcnt(1)
  08c0: v_lshlrev_b32_e32 v43, 5, v30
  08c4: v_lshrrev_b32_sdwa v28, v29, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  08cc: v_bfe_u32 v26, v26, 0, v29
  08d4: v_cvt_f32_ubyte3_e32 v29, v37
  08d8: v_mul_legacy_f32_e32 v27, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  08e0: v_bfe_u32 v37, v32, 16, 8
  08e8: v_cvt_f32_u32_e32 v28, v28
  08ec: v_cvt_f32_ubyte0_e32 v26, v26
  08f0: v_mul_legacy_f32_e32 v31, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  08f8: buffer_load_dword v29, v1, s[8:11], 0 idxen offset:20
  0900: v_add_f32_e32 v28, v34, v28
  0904: v_add_f32_e32 v26, v35, v26
  0908: v_mul_legacy_f32_e32 v26, v27, v26
  090c: v_mul_legacy_f32_e32 v27, v31, v28
  0910: buffer_load_dwordx2 v[30:31], v[15:16], s[44:47], 0 idxen offen offset:184
  0918: buffer_load_dword v16, v[38:39], s[44:47], 0 idxen offen offset:8
  0920: buffer_load_dword v38, v1, s[8:11], 0 idxen offset:28
  0928: s_waitcnt vmcnt(2)
  092c: v_cvt_f32_f16_e32 v33, v30
  0930: v_cvt_f32_f16_sdwa v40, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
L_0938:
  0938: v_readfirstlane_b32 s8, v43
  093c: v_cmpx_eq_u32_e32 s8, v43
  0940: s_load_dwordx8 s[8:15], s[6:7], s8
  0948: s_waitcnt vmcnt(0), lgkmcnt(0)
  094c: s_nop 0
  0950: s_nop 0
  0954: s_nop 0
  0958: image_sample_lz v28, [v26,v27], s[8:15], s[0:3] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0964: s_andn2_wrexec_b64 s[18:19], s[18:19]
  0968: s_cbranch_execnz -13                                 ; -> L_0938
  096c: s_mov_b64 exec, s[4:5]
  0970: s_waitcnt vmcnt(1)
  0974: v_cvt_f32_ubyte2_e32 v39, v38
  0978: v_cvt_f32_ubyte3_e32 v43, v38
  097c: v_and_b32_e32 v1, 1, v42
  0980: s_waitcnt vmcnt(0)
  0984: v_mov_b32_e32 v45, v28
  0988: s_mov_b64 s[4:5], exec
  098c: v_mul_legacy_f32_e32 v42, 0x3b808081, v39            ; 0x3b808081=0.003921569f
  0994: v_mul_legacy_f32_e32 v39, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  099c: v_cmpx_eq_u32_e32 0, v1
  09a0: s_cbranch_execz 31                                   ; -> L_0a20
  09a4: v_bfe_u32 v43, v32, 8, 8
  09ac: v_and_b32_e32 v1, 31, v38
  09b0: s_mov_b64 s[18:19], exec
  09b4: s_mov_b64 s[48:49], exec
  09b8: v_bfe_u32 v43, v43, 0, v1
  09c0: v_lshrrev_b32_sdwa v1, v1, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_1
  09c8: v_cvt_f32_ubyte0_e32 v43, v43
  09cc: v_cvt_f32_u32_e32 v1, v1
  09d0: v_add_f32_e32 v2, v35, v43
  09d4: v_add_f32_e32 v3, v34, v1
  09d8: v_lshlrev_b32_e32 v43, 5, v36
  09dc: v_mul_legacy_f32_e32 v44, v42, v2
  09e0: v_mul_legacy_f32_e32 v46, v39, v3
  09e4: s_nop 0
L_09e8:
  09e8: v_readfirstlane_b32 s8, v43
  09ec: v_cmpx_eq_u32_e32 s8, v43
  09f0: s_load_dwordx8 s[8:15], s[6:7], s8
  09f8: s_waitcnt lgkmcnt(0)
  09fc: s_nop 0
  0a00: s_nop 0
  0a04: s_nop 0
  0a08: image_sample_lz v45, [v44,v46], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0a14: s_andn2_wrexec_b64 s[48:49], s[48:49]
  0a18: s_cbranch_execnz -13                                 ; -> L_09e8
  0a1c: s_mov_b64 exec, s[18:19]
L_0a20:
  0a20: s_mov_b64 exec, s[4:5]
  0a24: v_add_f32_e32 v43, -1.0, v41
  0a28: v_rcp_f32_e32 v41, v41
  0a2c: v_fma_mix_f32 v1, v24, 1.0, -v23 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  0a34: s_mov_b64 s[4:5], exec
  0a38: s_waitcnt vmcnt(0)
  0a3c: v_add_f32_e32 v43, v43, v45
  0a40: v_rcp_f32_e32 v1, v1
  0a44: v_mul_legacy_f32_e64 v41, v43, v41 clamp
  0a4c: v_fma_mix_f32 v23, v41, 1.0, -v23 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0a54: v_mov_b32_e32 v41, 1.0
  0a58: v_mul_legacy_f32_e64 v23, v23, v1 clamp
  0a60: v_cmpx_lg_f32_e32 0, v40
  0a64: s_cbranch_execz 47                                   ; -> L_0b24
  0a68: v_and_b32_e32 v38, 31, v38
  0a6c: v_lshlrev_b32_e32 v36, 5, v36
  0a70: s_movk_i32 s0, 0x92
  0a74: s_mov_b32 s1, 0xc00000
  0a7c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  0a84: v_bfe_u32 v37, v37, 0, v38
  0a8c: v_lshrrev_b32_sdwa v32, v38, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
  0a94: s_mov_b32 s3, 0
  0a98: s_mov_b64 s[18:19], exec
  0a9c: s_mov_b64 s[48:49], exec
  0aa0: v_cvt_f32_ubyte0_e32 v37, v37
  0aa4: v_cvt_f32_u32_e32 v32, v32
  0aa8: v_add_f32_e32 v35, v35, v37
  0aac: v_add_f32_e32 v32, v34, v32
  0ab0: v_mul_legacy_f32_e32 v35, v42, v35
  0ab4: v_mul_legacy_f32_e32 v32, v39, v32
L_0ab8:
  0ab8: v_readfirstlane_b32 s8, v36
  0abc: v_cmpx_eq_u32_e32 s8, v36
  0ac0: s_load_dwordx8 s[8:15], s[6:7], s8
  0ac8: s_waitcnt lgkmcnt(0)
  0acc: s_nop 0
  0ad0: s_nop 0
  0ad4: s_nop 0
  0ad8: image_sample_lz v34, [v35,v32], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0ae4: s_andn2_wrexec_b64 s[48:49], s[48:49]
  0ae8: s_cbranch_execnz -13                                 ; -> L_0ab8
  0aec: s_mov_b64 exec, s[18:19]
  0af0: v_add_f32_e32 v32, -1.0, v33
  0af4: v_rcp_f32_e32 v33, v33
  0af8: v_fma_mix_f32 v31, v31, 1.0, -v30 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  0b00: s_waitcnt vmcnt(0)
  0b04: v_add_f32_e32 v32, v32, v34
  0b08: v_rcp_f32_e32 v31, v31
  0b0c: v_mul_legacy_f32_e64 v32, v32, v33 clamp
  0b14: v_fma_mix_f32 v30, v32, 1.0, -v30 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0b1c: v_mul_legacy_f32_e64 v41, v30, v31 clamp
L_0b24:
  0b24: s_mov_b64 exec, s[4:5]
  0b28: v_add_f32_e32 v25, 0xbf266666, v25                   ; 0xbf266666=-0.65f
  0b30: v_lshlrev_b32_e32 v29, 5, v29
  0b34: s_movk_i32 s0, 0x92
  0b38: s_mov_b32 s1, 0xc00000
  0b40: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  0b48: v_mad_legacy_f32 v25, 0x4036db6e, -v25, 1.0 clamp    ; 0x4036db6e=2.857143f
  0b54: s_mov_b32 s3, 0
  0b58: s_mov_b64 s[4:5], exec
  0b5c: s_mov_b64 s[18:19], exec
L_0b60:
  0b60: v_readfirstlane_b32 s8, v29
  0b64: v_cmpx_eq_u32_e32 s8, v29
  0b68: s_load_dwordx8 s[8:15], s[6:7], s8
  0b70: s_waitcnt lgkmcnt(0)
  0b74: s_nop 0
  0b78: s_nop 0
  0b7c: s_nop 0
  0b80: image_sample_lz v30, [v26,v27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0b8c: s_andn2_wrexec_b64 s[18:19], s[18:19]
  0b90: s_cbranch_execnz -13                                 ; -> L_0b60
  0b94: s_mov_b64 exec, s[4:5]
  0b98: v_fma_mix_f32 v22, v24, v22, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  0ba0: v_fma_mix_f32 v22, v22, v16, 0 op_sel_hi:[0,1,0]
  0ba8: v_mul_legacy_f32_e32 v16, v22, v28
  0bac: s_waitcnt vmcnt(0)
  0bb0: v_sub_f32_e32 v22, 1.0, v30
  0bb4: v_mul_legacy_f32_e32 v16, v16, v23
  0bb8: v_mul_legacy_f32_e32 v16, v16, v41
  0bbc: v_mul_legacy_f32_e32 v16, v16, v25
  0bc0: v_mul_legacy_f32_e32 v22, v16, v22
L_0bc4:
  0bc4: s_mov_b64 exec, s[16:17]
  0bc8: s_nop 0
  0bcc: s_nop 0
  0bd0: buffer_load_dword v16, v5, s[40:43], 0 idxen offset:16
  0bd8: s_waitcnt vmcnt(0)
  0bdc: v_cmp_gt_f32_e32 vcc, v22, v16
  0be0: v_cndmask_b32_e64 v16, 0, -1, vcc
L_0be8:
  0be8: s_mov_b64 exec, s[62:63]
  0bec: v_cmp_eq_u32_e64 s[2:3], -1, v16
  0bf4: v_mbcnt_lo_u32_b32 v22, -1, 0
  0bfc: s_ff1_i32_b64 s4, exec
  0c00: s_mov_b64 s[0:1], exec
  0c04: v_mbcnt_lo_u32_b32 v23, s2, 0
  0c0c: v_mbcnt_hi_u32_b32 v24, -1, v22
  0c14: v_mbcnt_hi_u32_b32 v22, s3, v23
  0c1c: v_mov_b32_e32 v23, 0
  0c20: v_cmpx_eq_i32_e32 s4, v24
  0c24: s_cbranch_execz 70                                   ; -> L_0d40
  0c28: s_bcnt1_i32_b64 s4, s[2:3]
  0c2c: v_mov_b32_e32 v23, s4
  0c30: s_or_saveexec_b64 s[2:3], -1
  0c34: v_cndmask_b32_e64 v1, 0, v23, s[2:3]
  0c3c: v_add_nc_u32_dpp v1, v1, v1 dpp8:[1,0,3,2,5,4,7,6]
  0c44: v_add_nc_u32_dpp v1, v1, v1 dpp8:[2,2,0,0,6,6,4,4]
  0c4c: v_add_nc_u32_dpp v1, v1, v1 dpp8:[4,4,4,4,0,0,0,0]
  0c54: v_add_nc_u32_dpp v1, v1, v1 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0c5c: v_permlanex16_b32 v2, v1, 0, 0
  0c64: v_add_nc_u32_e32 v1, v2, v1
  0c68: v_readlane_b32 s5, v1, 32
  0c70: v_add_nc_u32_e32 v1, s5, v1
  0c74: v_readlane_b32 s5, v1, 0
  0c7c: s_mov_b64 exec, s[2:3]
  0c80: v_mbcnt_lo_u32_b32 v23, -1, 0
  0c88: s_ff1_i32_b64 s6, exec
  0c8c: s_mov_b64 s[2:3], exec
  0c90: v_mbcnt_hi_u32_b32 v24, -1, v23
  0c98: v_mov_b32_e32 v23, 0
  0c9c: v_cmpx_eq_i32_e32 s6, v24
  0ca0: s_cbranch_execz 5                                    ; -> L_0cb8
  0ca4: v_mov_b32_e32 v23, s5
  0ca8: s_nop 0
  0cac: s_nop 0
  0cb0: buffer_atomic_add v23, off, s[20:23], 0 glc
L_0cb8:
  0cb8: s_mov_b64 exec, s[2:3]
  0cbc: s_waitcnt vmcnt(0)
  0cc0: v_readfirstlane_b32 s5, v23
  0cc4: v_mov_b32_e32 v23, s4
  0cc8: s_or_saveexec_b64 s[2:3], -1
  0ccc: v_cndmask_b32_e64 v1, 0, v23, s[2:3]
  0cd4: v_mov_b32_e32 v2, v1
  0cd8: v_add_nc_u32_dpp v2, v2, v2 row_shr:1 row_mask:0xf bank_mask:0xf bound_ctrl:1
  0ce0: v_add_nc_u32_dpp v2, v2, v2 row_shr:2 row_mask:0xf bank_mask:0xf
  0ce8: v_add_nc_u32_dpp v2, v2, v2 row_shr:4 row_mask:0xf bank_mask:0xf
  0cf0: v_add_nc_u32_dpp v2, v2, v2 row_shr:8 row_mask:0xf bank_mask:0xf
  0cf8: s_mov_b32 exec_lo, 0xffff0000
  0d00: s_mov_b32 exec_hi, 0xffff0000
  0d08: v_permlanex16_b32 v3, v2, -1, -1 op_sel:[1,0]
  0d10: v_add_nc_u32_e32 v2, v3, v2
  0d14: v_readlane_b32 s4, v2, 31
  0d1c: s_mov_b32 exec_lo, 0
  0d20: s_mov_b32 exec_hi, -1
  0d24: v_add_nc_u32_e32 v2, s4, v2
  0d28: s_mov_b32 exec_lo, -1
  0d2c: s_mov_b32 exec_hi, -1
  0d30: v_sub_nc_u32_e32 v2, v2, v1
  0d34: s_mov_b64 exec, s[2:3]
  0d38: v_mov_b32_e32 v23, v2
  0d3c: v_add_nc_u32_e32 v23, s5, v23
L_0d40:
  0d40: s_mov_b64 exec, s[0:1]
  0d44: v_readfirstlane_b32 s0, v23
  0d48: s_mov_b64 s[4:5], exec
  0d4c: v_cmpx_eq_u32_e32 -1, v16
  0d50: s_cbranch_execz 36                                   ; -> L_0de4
  0d54: v_add_nc_u32_e32 v16, s0, v22
  0d58: s_mov_b64 s[6:7], exec
  0d5c: v_cmpx_gt_u32_e32 s37, v16
  0d60: s_cbranch_execz 32                                   ; -> L_0de4
  0d64: s_nop 0
  0d68: s_nop 0
  0d6c: s_nop 0
  0d70: buffer_load_dword v25, v4, s[32:35], 0 idxen
  0d78: buffer_load_dwordx3 v[22:24], v15, s[44:47], 0 idxen offset:16
  0d80: s_load_dwordx4 s[0:3], s[58:59], 0x80
  0d88: v_lshl_or_b32 v21, v13, 16, v21
  0d90: s_waitcnt lgkmcnt(0)
  0d94: buffer_store_dword v21, v16, s[0:3], 0 idxen offset:24
  0d9c: s_waitcnt vmcnt(1)
  0da0: v_bfe_u32 v25, v25, 20, 10
  0da8: s_waitcnt vmcnt(0)
  0dac: v_fmac_f32_e32 v20, v24, v14
  0db0: v_fmac_f32_e32 v19, v23, v14
  0db4: v_fmac_f32_e32 v18, v22, v14
  0db8: v_sub_f32_e32 v15, 0, v24
  0dbc: v_sub_f32_e32 v14, 0, v23
  0dc0: v_sub_f32_e32 v13, 0, v22
  0dc4: buffer_store_dword v17, v16, s[0:3], 0 idxen offset:28
  0dcc: buffer_store_dwordx3 v[13:15], v16, s[0:3], 0 idxen offset:12
  0dd4: buffer_store_dwordx3 v[18:20], v16, s[0:3], 0 idxen
  0ddc: buffer_store_dword v25, v16, s[0:3], 0 idxen offset:32
L_0de4:
  0de4: s_mov_b64 exec, s[38:39]
  0de8: s_nop 0
  0dec: s_nop 0
  0df0: buffer_load_dword v4, v4, s[32:35], 0 idxen
  0df8: s_waitcnt vmcnt(0)
  0dfc: v_bfe_u32 v4, v4, 20, 10
  0e04: buffer_store_dword v6, v4, s[28:31], 0 idxen
  0e0c: buffer_store_dword v12, v4, s[28:31], 0 idxen offset:4
  0e14: buffer_store_dword v10, v4, s[28:31], 0 idxen offset:8
  0e1c: buffer_store_dword v11, v4, s[28:31], 0 idxen offset:12
  0e24: buffer_store_dword v5, v4, s[28:31], 0 idxen offset:16
  0e2c: buffer_store_dword v7, v4, s[28:31], 0 idxen offset:20
  0e34: buffer_store_dword v8, v4, s[28:31], 0 idxen offset:24
  0e3c: buffer_store_dword v9, v4, s[28:31], 0 idxen offset:28
L_0e44:
  0e44: s_mov_b64 exec, s[56:57]
  0e48: s_waitcnt lgkmcnt(0)
  0e4c: v_cmpx_eq_u32_e32 0, v0
  0e50: s_cbranch_execz 1                                    ; -> L_0e58
  0e54: s_branch 2                                           ; -> L_0e60
L_0e58:
  0e58: s_endpgm
  0e5c: s_nop 0
L_0e60:
  0e60: s_buffer_load_dword s0, s[24:27], 8
  0e68: s_waitcnt lgkmcnt(0)
  0e6c: v_mov_b32_e32 v0, s0
  0e70: buffer_atomic_umin v0, off, s[20:23], 0
  0e78: s_endpgm
