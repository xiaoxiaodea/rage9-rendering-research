; ============================================================================
; SHADER: ShallowWaterSim:CS_SweepX_5143d5cc_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x754 (1516B, header) | INSNS: 303 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 92 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 83 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 81 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 12 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  9 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=83 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=81 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_mul_i32 s36, s2, 15
  0010: s_load_dwordx8 s[8:15], s[4:5], null
  0018: s_load_dwordx8 s[24:31], s[4:5], 32
  0020: s_lshl_b32 s37, s6, 4
  0024: v_lshl_add_u32 v8, v1, 4, v0
  002c: v_add_nc_u32_e32 v1, s37, v1
  0030: v_add_nc_u32_e32 v2, s36, v0
  0034: s_load_dwordx8 s[16:23], s[4:5], 64
  003c: s_load_dwordx4 s[32:35], s[4:5], 0x80
  0044: v_cmp_eq_u32_e64 s[2:3], 0, v1
  004c: s_waitcnt lgkmcnt(0)
  0050: image_load v7, [v2,v1], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  005c: s_buffer_load_dwordx2 s[0:1], s[32:35], 16
  0064: s_waitcnt lgkmcnt(0)
  0068: s_add_i32 s6, s0, -1
  006c: s_add_i32 s7, s1, -1
  0070: v_cmp_eq_u32_e64 s[0:1], 0, v2
  0078: v_cmp_eq_u32_e32 vcc, s6, v2
  007c: v_cmp_eq_u32_e64 s[6:7], s7, v1
  0084: s_or_b64 s[2:3], s[0:1], s[2:3]
  0088: s_or_b64 s[2:3], s[2:3], vcc
  008c: s_or_b64 s[6:7], s[6:7], s[2:3]
  0090: s_and_saveexec_b64 s[2:3], s[6:7]
  0094: s_cbranch_execz 9                                    ; -> L_00bc
  0098: s_and_saveexec_b64 s[0:1], s[0:1]
  009c: s_cbranch_execz 2                                    ; -> L_00a8
  00a0: s_waitcnt vmcnt(0)
  00a4: v_or_b32_e32 v7, 32, v7
L_00a8:
  00a8: s_andn2_b64 exec, s[0:1], exec
  00ac: s_cbranch_execz 3                                    ; -> L_00bc
  00b0: s_waitcnt vmcnt(0)
  00b4: v_or_b32_e32 v6, 64, v7
  00b8: v_cndmask_b32_e32 v7, v7, v6, vcc
L_00bc:
  00bc: s_mov_b64 exec, s[2:3]
  00c0: image_load v[3:6], [v2,v1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00cc: v_lshrrev_b32_e32 v9, 4, v8
  00d0: v_and_b32_e32 v10, 15, v8
  00d4: s_mov_b64 s[0:1], exec
  00d8: v_lshl_add_u32 v9, v9, 4, v9
  00e0: v_add_nc_u32_e32 v9, v9, v10
  00e4: v_lshlrev_b32_e32 v10, 4, v9
  00e8: s_waitcnt vmcnt(0)
  00ec: ds_write2_b32 v10, v5, v6 offset0:6 offset1:7
  00f4: ds_write2_b32 v10, v3, v4 offset0:4 offset1:5
  00fc: v_cmpx_gt_u32_e32 17, v8
  0100: s_cbranch_execz 13                                   ; -> L_0138
  0104: s_add_i32 s2, s36, -1
  0108: v_add_nc_u32_e32 v11, s37, v8
  010c: v_mov_b32_e32 v10, s2
  0110: v_lshlrev_b32_e32 v14, 4, v8
  0114: image_load v[10:13], v[10:11], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  011c: v_lshl_add_u32 v14, v8, 8, v14
  0124: s_waitcnt vmcnt(0)
  0128: ds_write2_b32 v14, v12, v13 offset0:2 offset1:3
  0130: ds_write2_b32 v14, v10, v11 offset1:1
L_0138:
  0138: s_mov_b64 exec, s[0:1]
  013c: s_waitcnt lgkmcnt(0)
  0140: s_barrier
  0144: v_lshlrev_b32_e32 v14, 4, v9
  0148: v_and_b32_e32 v12, 96, v7
  0150: s_mov_b64 s[0:1], exec
  0154: ds_read2_b32 v[10:11], v14 offset1:1
  015c: ds_read_b32 v9, v14 offset:8
  0164: v_cmpx_ne_u32_e32 0, v12
  0168: s_cbranch_execz 43                                   ; -> L_0218
  016c: ds_read2_b32 v[12:13], v14 offset0:3 offset1:11
  0174: ds_read2_b32 v[14:15], v14 offset0:9 offset1:10
  017c: v_and_b32_e32 v17, 32, v7
  0180: v_mov_b32_e32 v16, 1.0
  0184: s_mov_b64 s[2:3], exec
  0188: v_cmpx_eq_u32_e32 0, v17
  018c: s_cbranch_execz 11                                   ; -> L_01bc
  0190: s_waitcnt lgkmcnt(0)
  0194: v_lshrrev_b32_e32 v14, 6, v7
  0198: v_and_b32_e32 v14, 1, v14
  019c: v_cmp_eq_u32_e32 vcc, 1, v14
  01a0: v_cndmask_b32_e32 v17, 0, v12, vcc
  01a4: v_cndmask_b32_e32 v12, 0, v13, vcc
  01a8: v_cndmask_b32_e32 v14, 0, v11, vcc
  01ac: v_cndmask_b32_e32 v15, 0, v9, vcc
  01b0: v_cndmask_b32_e64 v16, 0, -1.0, vcc
  01b8: v_mov_b32_e32 v13, v17
L_01bc:
  01bc: s_mov_b64 exec, s[2:3]
  01c0: s_waitcnt lgkmcnt(1)
  01c4: v_cmp_nlt_f32_e32 vcc, 0xc47a0000, v12               ; 0xc47a0000=-1000f
  01cc: s_or_b64 s[2:3], s[6:7], vcc
  01d0: s_and_saveexec_b64 s[2:3], s[2:3]
  01d4: s_cbranch_execz 16                                   ; -> L_0218
  01d8: s_buffer_load_dword s18, s[32:35], 52
  01e0: s_buffer_load_dword s16, s[32:35], 0x68
  01e8: s_waitcnt lgkmcnt(0)
  01ec: v_mul_legacy_f32_e32 v3, v14, v16
  01f0: v_mul_legacy_f32_e32 v15, v15, v16
  01f4: v_mov_b32_e32 v6, v13
  01f8: v_min_f32_e32 v3, 0, v3
  01fc: v_mul_legacy_f32_e32 v5, v15, v16
  0200: v_mul_legacy_f32_e32 v4, v3, v16
  0204: v_sub_f32_e32 v3, s18, v13
  0208: s_cmp_eq_u32 s16, 0
  020c: s_cselect_b64 s[16:17], exec, 0
  0210: v_cndmask_b32_e64 v3, v3, s18, s[16:17]
L_0218:
  0218: s_mov_b64 exec, s[0:1]
  021c: s_waitcnt lgkmcnt(0)
  0220: s_barrier
  0224: v_rcp_f32_e32 v12, v10
  0228: v_max_f32_e32 v22, 0, v3
  022c: v_cmp_le_f32_e32 vcc, 0, v10
  0230: v_max_f32_e32 v20, 0, v10
  0234: v_mul_legacy_f32_e32 v18, v4, v4
  0238: v_rcp_f32_e32 v14, v3
  023c: v_cmp_lt_f32_e64 s[0:1], 0, v20
  0244: v_mul_legacy_f32_e32 v13, v11, v12
  0248: v_mul_legacy_f32_e32 v12, v9, v12
  024c: v_rcp_f32_e32 v19, v22
  0250: v_mul_legacy_f32_e32 v15, v4, v14
  0254: v_cndmask_b32_e32 v16, 0, v12, vcc
  0258: v_cndmask_b32_e32 v12, 0, v13, vcc
  025c: v_cmp_le_f32_e32 vcc, 0, v3
  0260: v_mul_legacy_f32_e32 v14, v5, v14
  0264: v_sqrt_f32_e32 v23, v20
  0268: v_cndmask_b32_e32 v21, 0, v15, vcc
  026c: v_cndmask_b32_e32 v17, 0, v14, vcc
  0270: v_mul_legacy_f32_e32 v14, v18, v19
  0274: v_mul_legacy_f32_e32 v19, v12, v20
  0278: v_rcp_f32_e32 v13, v20
  027c: v_mul_legacy_f32_e32 v15, v11, v11
  0280: v_cmp_gt_f32_e32 vcc, 0, v22
  0284: v_mul_legacy_f32_e32 v18, v22, v22
  0288: v_mul_legacy_f32_e32 v16, v19, v16
  028c: v_mul_legacy_f32_e32 v19, v21, v22
  0290: v_mul_legacy_f32_e32 v24, 0x40485a09, v23            ; 0x40485a09=3.130495f
  0298: s_and_b64 s[0:1], s[0:1], vcc
  029c: v_mul_legacy_f32_e32 v13, v15, v13
  02a0: v_mul_legacy_f32_e32 v15, v20, v20
  02a4: v_mul_legacy_f32_e32 v17, v19, v17
  02a8: s_and_saveexec_b64 s[16:17], s[0:1]
  02ac: v_sub_f32_e32 v19, v12, v24
  02b0: v_fmac_f32_e32 v12, 0x40c85a09, v23                  ; 0x40c85a09=6.260991f
  02b8: s_andn2_b64 exec, s[16:17], exec
  02bc: s_cbranch_execz 46                                   ; -> L_0378
  02c0: v_sqrt_f32_e32 v26, v22
  02c4: v_cmp_gt_f32_e64 s[0:1], 0, v20
  02cc: v_cmp_lt_f32_e64 s[2:3], 0, v22
  02d4: s_and_b64 s[2:3], s[0:1], s[2:3]
  02d8: v_mul_legacy_f32_e32 v25, 0x40485a09, v26            ; 0x40485a09=3.130495f
  02e0: s_and_saveexec_b64 s[2:3], s[2:3]
  02e4: v_mov_b32_e32 v19, v21
  02e8: v_add_f32_e32 v12, v25, v21
  02ec: v_fmac_f32_e32 v19, 0xc0c85a09, v26                  ; 0xc0c85a09=-6.260991f
  02f4: s_andn2_b64 exec, s[2:3], exec
  02f8: s_cbranch_execz 31                                   ; -> L_0378
  02fc: v_bfrev_b32_e32 v19, 1
  0300: v_mov_b32_e32 v27, 0
  0304: s_and_b64 s[0:1], s[0:1], vcc
  0308: s_xor_b64 s[0:1], s[0:1], -1
  030c: s_and_saveexec_b64 s[0:1], s[0:1]
  0310: s_cbranch_execz 23                                   ; -> L_0370
  0314: v_add_f32_e32 v19, v26, v23
  0318: v_mul_legacy_f32_e32 v23, v23, v12
  031c: v_add_f32_e64 v20, v22, v20 div:2
  0324: v_sub_f32_e32 v27, v12, v24
  0328: v_rcp_f32_e32 v19, v19
  032c: v_fmac_f32_e32 v23, v26, v21
  0330: v_add_f32_e32 v26, v25, v21
  0334: v_sub_f32_e32 v21, v21, v25
  0338: v_sqrt_f32_e32 v20, v20
  033c: v_mul_legacy_f32_e32 v22, v23, v19
  0340: v_add_f32_e32 v23, v24, v12
  0344: v_mov_b32_e32 v19, v22
  0348: v_fmac_f32_e32 v22, 0xc0485a09, v20                  ; 0xc0485a09=-3.130495f
  0350: v_fmac_f32_e32 v19, 0x40485a09, v20                  ; 0x40485a09=3.130495f
  0358: v_min_f32_e32 v20, v23, v19
  035c: v_max_f32_e32 v23, v26, v19
  0360: v_min3_f32 v19, v27, v22, v20
  0368: v_max3_f32 v27, v21, v22, v23
L_0370:
  0370: s_mov_b64 exec, s[0:1]
  0374: v_mov_b32_e32 v12, v27
L_0378:
  0378: s_mov_b64 exec, s[16:17]
  037c: v_cmp_le_f32_e32 vcc, 0, v19
  0380: v_cmp_lt_f32_e64 s[0:1], 0, v19
  0388: v_cmp_gt_f32_e64 s[2:3], 0, v12
  0390: v_cndmask_b32_e32 v20, 0, v10, vcc
  0394: v_cndmask_b32_e32 v21, 0, v11, vcc
  0398: v_cndmask_b32_e32 v22, 0, v9, vcc
  039c: s_or_b64 s[0:1], s[2:3], s[0:1]
  03a0: s_xor_b64 s[0:1], s[0:1], -1
  03a4: s_and_saveexec_b64 s[0:1], s[0:1]
  03a8: s_cbranch_execz 20                                   ; -> L_03fc
  03ac: v_sub_f32_e32 v15, v15, v18
  03b0: v_sub_f32_e32 v21, v11, v4
  03b4: v_fmac_f32_e32 v13, 0x409ccccd, v15                  ; 0x409ccccd=4.9f
  03bc: v_sub_f32_e32 v15, v12, v19
  03c0: v_fmac_f32_e32 v21, v12, v3
  03c4: v_sub_f32_e32 v13, v13, v14
  03c8: v_sub_f32_e32 v14, v16, v17
  03cc: v_rcp_f32_e32 v15, v15
  03d0: v_fmac_f32_e64 v21, -v19, v10
  03d8: v_fmac_f32_e32 v13, v12, v4
  03dc: v_fmac_f32_e32 v14, v12, v5
  03e0: v_fmac_f32_e64 v13, -v19, v11
  03e8: v_fmac_f32_e64 v14, -v19, v9
  03f0: v_mul_legacy_f32_e32 v20, v21, v15
  03f4: v_mul_legacy_f32_e32 v21, v13, v15
  03f8: v_mul_legacy_f32_e32 v22, v14, v15
L_03fc:
  03fc: s_mov_b64 exec, s[0:1]
  0400: v_cmp_ge_f32_e32 vcc, 0, v12
  0404: v_lshlrev_b32_e32 v13, 2, v8
  0408: v_min_f32_e32 v16, 0, v19
  040c: v_min_f32_e32 v23, 0, v12
  0410: v_cndmask_b32_e32 v17, v20, v3, vcc
  0414: v_cndmask_b32_e32 v18, v21, v4, vcc
  0418: v_cndmask_b32_e32 v20, v22, v5, vcc
  041c: v_lshl_add_u32 v15, v8, 3, v13
  0424: v_sub_f32_e32 v13, v17, v10
  0428: v_sub_f32_e32 v25, v18, v11
  042c: v_sub_f32_e32 v14, v20, v9
  0430: v_sub_f32_e32 v8, v3, v17
  0434: v_sub_f32_e32 v9, v4, v18
  0438: v_mul_legacy_f32_e32 v17, v16, v13
  043c: v_mul_legacy_f32_e32 v18, v16, v25
  0440: v_sub_f32_e32 v10, v5, v20
  0444: v_mul_legacy_f32_e32 v20, v14, v16
  0448: v_add_nc_u32_e32 v16, 0x1100, v15
  0450: v_fmac_f32_e32 v17, v23, v8
  0454: v_fmac_f32_e32 v18, v23, v9
  0458: v_fmac_f32_e32 v20, v23, v10
  045c: ds_write2_b32 v16, v17, v18 offset1:1
  0464: ds_write_b32 v15, v20 offset:4360
  046c: s_waitcnt lgkmcnt(0)
  0470: s_barrier
  0474: v_cmpx_gt_u32_e32 15, v0
  0478: s_cbranch_execz 91                                   ; -> L_05e8
  047c: v_and_b32_e32 v0, 1, v7
  0480: v_cmp_eq_u32_e32 vcc, 0, v0
  0484: s_or_b64 s[0:1], s[6:7], vcc
  0488: s_xor_b64 s[0:1], s[0:1], -1
  048c: s_and_saveexec_b64 s[0:1], s[0:1]
  0490: s_cbranch_execz 77                                   ; -> L_05c8
  0494: v_mov_b32_e32 v0, 0
  0498: s_mov_b64 s[2:3], exec
  049c: v_mov_b32_e32 v22, v0
  04a0: v_mov_b32_e32 v17, v0
  04a4: v_cmpx_le_f32_e32 0, v3
  04a8: s_cbranch_execz 31                                   ; -> L_0528
  04ac: v_mov_b32_e32 v0, 0
  04b0: s_buffer_load_dword s6, s[32:35], 24
  04b8: ds_read2_b32 v[26:27], v16 offset0:3 offset1:4
  04c0: ds_read_b32 v21, v15 offset:4372
  04c8: v_max_f32_e32 v12, 0, v12
  04cc: image_load v18, v0, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  04d4: v_max_f32_e32 v0, 0, v19
  04d8: v_mov_b32_e32 v17, v3
  04dc: v_mov_b32_e32 v22, v4
  04e0: s_waitcnt lgkmcnt(0)
  04e4: v_rcp_f32_e32 v19, s6
  04e8: v_fma_f32 v11, v0, v25, v27
  04f0: v_fmac_f32_e32 v21, v0, v14
  04f4: v_fmac_f32_e32 v26, v0, v13
  04f8: v_mov_b32_e32 v0, v5
  04fc: v_fmac_f32_e32 v11, v12, v9
  0500: v_fmac_f32_e32 v21, v12, v10
  0504: v_fmac_f32_e32 v26, v12, v8
  0508: s_waitcnt vmcnt(0)
  050c: v_mul_legacy_f32_e32 v3, v18, v19
  0510: v_fmac_f32_e64 v0, -v21, v3
  0518: v_fmac_f32_e64 v22, -v11, v3
  0520: v_fmac_f32_e64 v17, -v26, v3
L_0528:
  0528: s_mov_b64 exec, s[2:3]
  052c: s_buffer_load_dword s2, s[32:35], 64
  0534: v_bfi_b32 v4, 0x7fffffff, 1.0, v22
  0540: v_cmp_lg_f32_e32 vcc, 0, v22
  0544: v_mul_legacy_f32_e32 v8, v22, v22
  0548: v_mul_legacy_f32_e32 v9, v0, v0
  054c: v_bfi_b32 v5, 0x7fffffff, 1.0, v0
  0558: v_max_f32_e32 v3, 0, v17
  055c: v_cndmask_b32_e32 v11, 0, v4, vcc
  0560: v_cmp_lg_f32_e32 vcc, 0, v0
  0564: v_cndmask_b32_e32 v7, 0, v5, vcc
  0568: s_waitcnt lgkmcnt(0)
  056c: v_mul_legacy_f32_e32 v8, s2, v8
  0570: v_mul_legacy_f32_e32 v9, s2, v9
  0574: v_cmp_class_f32_e64 s[2:3], v3, 3
  057c: v_fmac_f32_e64 v22, -v8, v11
  0584: v_fmac_f32_e64 v0, -v9, v7
  058c: s_and_saveexec_b64 s[2:3], s[2:3]
  0590: s_cbranch_execz 4                                    ; -> L_05a4
  0594: s_buffer_load_dword s6, s[32:35], 52
  059c: s_waitcnt lgkmcnt(0)
  05a0: v_mov_b32_e32 v3, s6
L_05a4:
  05a4: s_mov_b64 exec, s[2:3]
  05a8: v_cmp_class_f32_e64 s[2:3], v22, 3
  05b0: v_cndmask_b32_e64 v4, v22, 0, s[2:3]
  05b8: v_cmp_class_f32_e64 s[2:3], v0, 3
  05c0: v_cndmask_b32_e64 v5, v0, 0, s[2:3]
L_05c8:
  05c8: s_mov_b64 exec, s[0:1]
  05cc: s_load_dwordx8 s[0:7], s[4:5], 96
  05d4: s_waitcnt lgkmcnt(0)
  05d8: s_nop 0
  05dc: image_store v[3:6], [v2,v1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_05e8:
  05e8: s_endpgm
