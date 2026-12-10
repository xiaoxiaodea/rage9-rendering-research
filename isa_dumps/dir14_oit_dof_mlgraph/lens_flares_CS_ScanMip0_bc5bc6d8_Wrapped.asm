; ============================================================================
; SHADER: lens_flares:CS_ScanMip0_bc5bc6d8_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xb34 (2508B, header) | INSNS: 481 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (6 entries):
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=189 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 16 stride=48 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 15 stride=48 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 22 stride=4 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 21 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=192 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=193 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=104 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=21 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=189 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s24, s5
  0008: s_mov_b32 s25, 0
  000c: v_lshlrev_b32_e32 v2, 3, v1
  0010: s_load_dwordx4 s[16:19], s[24:25], 64
  0018: s_load_dwordx4 s[0:3], s[24:25], 0x80
  0020: v_sub_nc_u32_e32 v3, 0, v0
  0024: v_lshlrev_b32_e32 v28, 1, v0
  0028: v_lshlrev_b32_e32 v27, 1, v1
  002c: s_load_dwordx8 s[8:15], s[24:25], null
  0034: v_cmp_eq_u32_e32 vcc, v2, v3
  0038: s_waitcnt lgkmcnt(0)
  003c: s_buffer_load_dwordx2 s[4:5], s[0:3], null
  0044: s_buffer_load_dwordx2 s[26:27], s[0:3], 16
  004c: s_buffer_load_dword s20, s[0:3], 28
  0054: s_buffer_load_dword s7, s[0:3], 36
  005c: s_waitcnt lgkmcnt(0)
  0060: s_add_i32 s4, s4, -1
  0064: s_add_i32 s5, s5, -1
  0068: s_add_i32 s6, s20, s6
  006c: v_mov_b32_e32 v2, s6
  0070: s_and_b32 s6, s7, 31
  0074: buffer_load_dwordx2 v[10:11], v2, s[16:19], 0 idxen
  007c: buffer_load_dwordx2 v[12:13], v2, s[16:19], 0 idxen offset:8
  0084: buffer_load_dwordx4 v[6:9], v2, s[16:19], 0 idxen offset:32
  008c: buffer_load_dwordx4 v[2:5], v2, s[16:19], 0 idxen offset:16
  0094: s_waitcnt vmcnt(3)
  0098: v_readfirstlane_b32 s20, v10
  009c: v_readfirstlane_b32 s21, v11
  00a0: s_waitcnt vmcnt(2)
  00a4: v_readfirstlane_b32 s22, v12
  00a8: v_readfirstlane_b32 s23, v13
  00ac: s_lshr_b32 s7, s20, s6
  00b0: s_lshr_b32 s6, s21, s6
  00b4: v_add_nc_u32_e32 v10, s7, v28
  00b8: v_add_nc_u32_e32 v11, s6, v27
  00bc: s_waitcnt vmcnt(1)
  00c0: v_readfirstlane_b32 s6, v8
  00c4: v_readfirstlane_b32 s7, v9
  00c8: v_med3_u32 v10, v10, 0, s4
  00d0: v_med3_u32 v11, v11, 0, s5
  00d8: v_readfirstlane_b32 s4, v6
  00dc: v_readfirstlane_b32 s5, v7
  00e0: v_cvt_f32_u32_e32 v10, v10
  00e4: v_cvt_f32_u32_e32 v11, v11
  00e8: v_add_f32_e32 v6, 0.5, v10
  00ec: v_add_f32_e32 v10, 0.5, v11
  00f0: v_mul_legacy_f32_e32 v6, s26, v6
  00f4: v_mul_legacy_f32_e32 v7, s27, v10
  00f8: s_and_saveexec_b64 s[16:17], vcc
  00fc: v_mov_b32_e32 v8, 0
  0100: v_mov_b32_e32 v9, 8
  0104: ds_write_b32 v8, v8 offset:64
  010c: ds_write2_b32 v8, v8, v8 offset0:2 offset1:3
  0114: ds_write2_b32 v8, v9, v9 offset1:1
  011c: ds_write2_b32 v8, v8, v8 offset0:6 offset1:7
  0124: ds_write2_b32 v8, v9, v9 offset0:4 offset1:5
  012c: ds_write2_b32 v8, v8, v8 offset0:10 offset1:11
  0134: ds_write2_b32 v8, v9, v9 offset0:8 offset1:9
  013c: ds_write2_b32 v8, v8, v8 offset0:14 offset1:15
  0144: ds_write2_b32 v8, v9, v9 offset0:12 offset1:13
  014c: s_mov_b64 exec, s[16:17]
  0150: s_movk_i32 s16, 0x92
  0154: s_mov_b32 s17, 0xc00000
  015c: s_brev_b32 s18, 40
  0160: s_mov_b32 s19, 0
  0164: s_waitcnt lgkmcnt(0)
  0168: image_gather4_lz v[21:24], v[6:7], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0170: image_gather4_lz v[11:14], v[6:7], s[8:15], s[16:19] dmask:0x4 dim:SQ_RSRC_IMG_2D
  0178: image_gather4_lz v[16:19], v[6:7], s[8:15], s[16:19] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0180: v_lshlrev_b32_e32 v35, 5, v1
  0184: v_or_b32_e32 v20, 1, v28
  0188: v_lshlrev_b32_e32 v30, 1, v1
  018c: v_bfe_u32 v29, v0, 2, 1
  0194: v_lshrrev_b32_e32 v7, 2, v1
  0198: v_or_b32_e32 v31, 16, v35
  019c: v_add_nc_u32_e32 v43, v35, v20
  01a0: v_add_nc_u32_e32 v33, v35, v28
  01a4: v_and_b32_e32 v30, 8, v30
  01a8: v_lshlrev_b32_e32 v34, 3, v29
  01ac: v_add_nc_u32_e32 v35, v31, v28
  01b0: v_add_nc_u32_e32 v42, v31, v20
  01b4: v_lshlrev_b32_e32 v36, 2, v43
  01b8: v_lshlrev_b32_e32 v38, 2, v33
  01bc: v_mov_b32_e32 v46, 0
  01c0: v_lshlrev_b32_e32 v37, 2, v35
  01c4: v_lshlrev_b32_e32 v39, 2, v42
  01c8: v_mov_b32_e32 v55, 8
  01cc: v_lshlrev_b32_e32 v8, 1, v7
  01d0: v_sub_nc_u32_e32 v28, v28, v34
  01d4: v_lshl_add_u32 v34, v35, 3, v37
  01dc: v_sub_nc_u32_e32 v30, v27, v30
  01e0: v_lshl_add_u32 v27, v42, 3, v39
  01e8: v_lshl_add_u32 v32, v43, 3, v36
  01f0: v_lshl_add_u32 v33, v33, 3, v38
  01f8: v_lshrrev_b32_e32 v6, 2, v0
  01fc: v_mov_b32_e32 v26, 0
  0200: v_mov_b32_e32 v51, 0
  0204: v_mov_b32_e32 v15, 0
  0208: v_mov_b32_e32 v47, v46
  020c: v_and_or_b32 v29, v8, 2, v29
  0214: v_mov_b32_e32 v38, v46
  0218: v_mov_b32_e32 v10, v55
  021c: s_mov_b64 s[8:9], exec
  0220: s_waitcnt vmcnt(1)
  0224: ds_write2_b32 v34, v11, v22 offset0:19 offset1:20
  022c: s_waitcnt vmcnt(0)
  0230: ds_write2_b32 v34, v21, v16 offset0:17 offset1:18
  0238: ds_write2_b32 v27, v17, v12 offset0:18 offset1:19
  0240: ds_write_b32 v32, v23 offset:68
  0248: v_max3_f32 v34, v24, v19, v14
  0250: ds_write2_b32 v32, v18, v13 offset0:18 offset1:19
  0258: ds_write2_b32 v33, v24, v19 offset0:17 offset1:18
  0260: ds_write_b32 v33, v14 offset:76
  0268: v_cmpx_lt_f32_e32 0, v34
  026c: v_mov_b32_e32 v26, v28
  0270: v_mov_b32_e32 v51, v30
  0274: v_mov_b32_e32 v38, v24
  0278: v_mov_b32_e32 v47, v19
  027c: v_mov_b32_e32 v46, v14
  0280: v_mov_b32_e32 v15, 1
  0284: v_min_u32_e32 v55, 8, v30
  0288: v_min_u32_e32 v10, 8, v28
  028c: s_mov_b64 exec, s[8:9]
  0290: v_max3_f32 v14, v21, v16, v11
  0298: s_mov_b64 s[8:9], exec
  029c: v_cmpx_lt_f32_e32 0, v14
  02a0: v_or_b32_e32 v14, 1, v30
  02a4: v_add_f32_e32 v38, v38, v21
  02a8: v_add_f32_e32 v47, v47, v16
  02ac: v_add_f32_e32 v46, v46, v11
  02b0: v_add_nc_u32_e32 v15, 1, v15
  02b4: v_min_u32_e32 v10, v10, v28
  02b8: v_min_u32_e32 v55, v55, v14
  02bc: v_max_u32_e32 v51, v51, v14
  02c0: v_mov_b32_e32 v26, v28
  02c4: s_mov_b64 exec, s[8:9]
  02c8: v_max3_f32 v11, v23, v18, v13
  02d0: s_mov_b64 s[8:9], exec
  02d4: v_cmpx_lt_f32_e32 0, v11
  02d8: v_or_b32_e32 v11, 1, v28
  02dc: v_add_f32_e32 v38, v38, v23
  02e0: v_add_f32_e32 v47, v47, v18
  02e4: v_add_f32_e32 v46, v46, v13
  02e8: v_add_nc_u32_e32 v15, 1, v15
  02ec: v_min_u32_e32 v10, v10, v11
  02f0: v_min_u32_e32 v55, v55, v30
  02f4: v_max_u32_e32 v26, v26, v11
  02f8: v_max_u32_e32 v51, v51, v30
  02fc: s_mov_b64 exec, s[8:9]
  0300: v_max3_f32 v11, v22, v17, v12
  0308: s_mov_b64 s[8:9], exec
  030c: v_cmpx_lt_f32_e32 0, v11
  0310: v_or_b32_e32 v11, 1, v28
  0314: v_or_b32_e32 v13, 1, v30
  0318: v_add_f32_e32 v38, v38, v22
  031c: v_add_f32_e32 v47, v47, v17
  0320: v_add_f32_e32 v46, v46, v12
  0324: v_add_nc_u32_e32 v15, 1, v15
  0328: v_min_u32_e32 v10, v10, v11
  032c: v_min_u32_e32 v55, v55, v13
  0330: v_max_u32_e32 v26, v26, v11
  0334: v_max_u32_e32 v51, v51, v13
  0338: s_mov_b64 exec, s[8:9]
  033c: v_mov_b32_e32 v12, 0
  0340: v_lshlrev_b32_e32 v13, 4, v29
  0344: v_lshlrev_b32_e32 v11, 3, v1
  0348: s_movk_i32 s10, 0xc44
  034c: s_mov_b64 s[8:9], exec
  0350: ds_add_u32 v12, v15 offset:64
  0358: ds_min_u32 v13, v10
  0360: ds_min_u32 v13, v55 offset:4
  0368: ds_max_u32 v13, v26 offset:8
  0370: ds_max_u32 v13, v51 offset:12
  0378: v_add_nc_u32_e32 v12, v0, v11
  037c: v_or_b32_e32 v10, v1, v0
  0380: v_cvt_f32_ubyte0_e32 v13, v15
  0384: v_lshl_add_u32 v12, v12, 4, s10
  038c: v_and_b32_e32 v14, 1, v10
  0390: ds_write2_b32 v12, v46, v13 offset0:2 offset1:3
  0398: ds_write2_b32 v12, v38, v47 offset1:1
  03a0: s_waitcnt lgkmcnt(0)
  03a4: v_cmpx_eq_u32_e32 0, v14
  03a8: s_cbranch_execz 57                                   ; -> L_0490
  03ac: v_add_nc_u32_e32 v17, 1, v0
  03b0: v_lshlrev_b32_e32 v1, 1, v1
  03b4: v_add_nc_u32_e32 v18, 8, v11
  03b8: v_lshrrev_b32_e32 v27, 1, v0
  03bc: ds_read2_b32 v[13:14], v12 offset1:1
  03c4: v_add_nc_u32_e32 v11, v17, v11
  03c8: v_and_b32_e32 v1, 0xffffffc, v1
  03d0: v_add_nc_u32_e32 v0, v0, v18
  03d4: ds_read2_b32 v[15:16], v12 offset0:2 offset1:3
  03dc: v_add_nc_u32_e32 v12, v17, v18
  03e0: v_lshl_add_u32 v11, v11, 4, s10
  03e8: v_add_nc_u32_e32 v9, v27, v1
  03ec: v_lshl_add_u32 v19, v0, 4, s10
  03f4: v_lshl_add_u32 v23, v12, 4, s10
  03fc: ds_read2_b32 v[0:1], v11 offset1:1
  0404: ds_read2_b32 v[26:27], v11 offset0:2 offset1:3
  040c: ds_read2_b32 v[17:18], v19 offset1:1
  0414: ds_read2_b32 v[19:20], v19 offset0:2 offset1:3
  041c: ds_read2_b32 v[21:22], v23 offset1:1
  0424: ds_read2_b32 v[23:24], v23 offset0:2 offset1:3
  042c: v_lshl_add_u32 v30, v9, 4, 0x1044
  0438: s_waitcnt lgkmcnt(5)
  043c: v_add_f32_e32 v1, v1, v14
  0440: s_waitcnt lgkmcnt(4)
  0444: v_add_f32_e32 v14, v26, v15
  0448: v_add_f32_e32 v0, v0, v13
  044c: v_add_f32_e32 v15, v27, v16
  0450: s_waitcnt lgkmcnt(3)
  0454: v_add_f32_e32 v1, v1, v18
  0458: s_waitcnt lgkmcnt(2)
  045c: v_add_f32_e32 v14, v14, v19
  0460: v_add_f32_e32 v0, v0, v17
  0464: v_add_f32_e32 v15, v15, v20
  0468: s_waitcnt lgkmcnt(1)
  046c: v_add_f32_e32 v1, v1, v22
  0470: s_waitcnt lgkmcnt(0)
  0474: v_add_f32_e32 v11, v14, v23
  0478: v_add_f32_e32 v0, v0, v21
  047c: v_add_f32_e32 v12, v15, v24
  0480: ds_write2_b32 v30, v0, v1 offset1:1
  0488: ds_write2_b32 v30, v11, v12 offset0:2 offset1:3
L_0490:
  0490: s_mov_b64 exec, s[8:9]
  0494: v_and_b32_e32 v0, 3, v10
  0498: s_mov_b64 s[8:9], exec
  049c: s_waitcnt lgkmcnt(0)
  04a0: v_cmpx_eq_u32_e32 0, v0
  04a4: s_cbranch_execz 60                                   ; -> L_0598
  04a8: v_lshlrev_b32_e32 v0, 1, v6
  04ac: v_lshlrev_b32_e32 v1, 2, v8
  04b0: s_movk_i32 s10, 0x1044
  04b4: v_lshl_add_u32 v6, v7, 1, v6
  04bc: v_or_b32_e32 v8, 1, v0
  04c0: v_add_nc_u32_e32 v10, v0, v1
  04c4: v_add_nc_u32_e32 v9, 4, v1
  04c8: v_lshl_add_u32 v6, v6, 4, 0x1144
  04d4: v_add_nc_u32_e32 v1, v8, v1
  04d8: v_lshl_add_u32 v10, v10, 4, s10
  04e0: v_add_nc_u32_e32 v0, v0, v9
  04e4: v_add_nc_u32_e32 v14, v8, v9
  04e8: v_lshl_add_u32 v12, v1, 4, s10
  04f0: v_lshl_add_u32 v16, v0, 4, s10
  04f8: ds_read2_b32 v[0:1], v10 offset1:1
  0500: ds_read2_b32 v[8:9], v10 offset0:2 offset1:3
  0508: ds_read2_b32 v[10:11], v12 offset1:1
  0510: ds_read2_b32 v[23:24], v12 offset0:2 offset1:3
  0518: v_lshl_add_u32 v20, v14, 4, s10
  0520: ds_read2_b32 v[14:15], v16 offset1:1
  0528: ds_read2_b32 v[16:17], v16 offset0:2 offset1:3
  0530: ds_read2_b32 v[18:19], v20 offset1:1
  0538: ds_read2_b32 v[20:21], v20 offset0:2 offset1:3
  0540: s_waitcnt lgkmcnt(5)
  0544: v_add_f32_e32 v0, v10, v0
  0548: v_add_f32_e32 v1, v11, v1
  054c: s_waitcnt lgkmcnt(4)
  0550: v_add_f32_e32 v23, v23, v8
  0554: v_add_f32_e32 v27, v24, v9
  0558: s_waitcnt lgkmcnt(3)
  055c: v_add_f32_e32 v0, v0, v14
  0560: v_add_f32_e32 v1, v1, v15
  0564: s_waitcnt lgkmcnt(2)
  0568: v_add_f32_e32 v7, v23, v16
  056c: v_add_f32_e32 v8, v27, v17
  0570: s_waitcnt lgkmcnt(1)
  0574: v_add_f32_e32 v0, v0, v18
  0578: v_add_f32_e32 v1, v1, v19
  057c: s_waitcnt lgkmcnt(0)
  0580: v_add_f32_e32 v7, v7, v20
  0584: v_add_f32_e32 v8, v8, v21
  0588: ds_write2_b32 v6, v7, v8 offset0:2 offset1:3
  0590: ds_write2_b32 v6, v0, v1 offset1:1
L_0598:
  0598: s_mov_b64 exec, s[8:9]
  059c: s_waitcnt lgkmcnt(0)
  05a0: s_and_saveexec_b64 s[8:9], vcc
  05a4: s_cbranch_execz 0x108                                ; -> L_09c8
  05a8: v_mov_b32_e32 v0, 0
  05ac: s_buffer_load_dword s0, s[0:3], 40
  05b4: s_load_dwordx4 s[8:11], s[24:25], 32
  05bc: s_load_dwordx4 s[12:15], s[24:25], 96
  05c4: ds_read_b32 v1, v0 offset:64
  05cc: s_waitcnt lgkmcnt(0)
  05d0: v_cvt_f32_u32_e32 v1, v1
  05d4: v_mul_legacy_f32_e32 v1, 0x3b800000, v1              ; 0x3b800000=0.00390625f
  05dc: v_cmp_le_f32_e32 vcc, s0, v1
  05e0: s_and_b64 vcc, exec, vcc
  05e4: s_cbranch_vccnz 84                                   ; -> L_0738
  05e8: s_add_u32 s0, 0x1150, 0
  05f0: s_mov_b64 s[2:3], exec
  05f4: v_mov_b32_e32 v1, s0
  05f8: s_add_u32 s0, 0x1170, 0
  0600: s_ff1_i32_b64 s4, exec
  0604: v_mov_b32_e32 v2, s0
  0608: s_mov_b64 s[0:1], exec
  060c: ds_read2_b32 v[6:7], v1 offset1:4
  0614: ds_read2_b32 v[2:3], v2 offset1:4
  061c: s_waitcnt lgkmcnt(1)
  0620: v_cmp_lt_f32_e32 vcc, 0, v6
  0624: v_cndmask_b32_e64 v1, 0, 1, vcc
  062c: v_cmp_lt_f32_e32 vcc, 0, v7
  0630: v_add_co_ci_u32_e32 v1, vcc, 0, v1, vcc
  0634: s_waitcnt lgkmcnt(0)
  0638: v_cmp_lt_f32_e32 vcc, 0, v2
  063c: v_cndmask_b32_e64 v4, 0, 1, vcc
  0644: v_cmp_lt_f32_e32 vcc, 0, v3
  0648: v_add_co_ci_u32_e32 v1, vcc, v1, v4, vcc
  064c: v_mbcnt_lo_u32_b32 v4, -1, 0
  0654: v_mbcnt_hi_u32_b32 v4, -1, v4
  065c: v_cmpx_eq_i32_e32 s4, v4
  0660: s_cbranch_execz 5                                    ; -> L_0678
  0664: s_bcnt1_i32_b64 s2, s[2:3]
  0668: v_mov_b32_e32 v11, 1
  066c: v_mul_u32_u24_e32 v0, s2, v1
  0670: buffer_atomic_add v0, v11, s[12:15], 0 idxen glc
L_0678:
  0678: s_mov_b64 exec, s[0:1]
  067c: v_mbcnt_lo_u32_b32 v4, exec_lo, 0
  0684: s_waitcnt vmcnt(0)
  0688: v_readfirstlane_b32 s0, v0
  068c: v_cmp_eq_f32_e32 vcc, 0, v6
  0690: v_mbcnt_hi_u32_b32 v0, exec_hi, v4
  0698: s_and_b64 vcc, exec, vcc
  069c: v_mad_u32_u24 v19, v0, v1, s0
  06a4: s_cbranch_vccnz 76                                   ; -> L_07d8
  06a8: v_mov_b32_e32 v1, 0x1000
  06b0: v_mov_b32_e32 v12, 0
  06b4: v_rcp_f32_e32 v14, v6
  06b8: v_mov_b32_e32 v15, v6
  06bc: s_mov_b32 s4, 1
  06c0: ds_read2_b32 v[4:5], v1 offset0:81 offset1:82
  06c8: ds_read2_b32 v[8:9], v12 offset1:1
  06d0: ds_read2_b32 v[10:11], v12 offset0:2 offset1:3
  06d8: ds_read_b32 v1, v12 offset:4428
  06e0: s_waitcnt lgkmcnt(3)
  06e4: v_mul_legacy_f32_e32 v12, v4, v14
  06e8: s_waitcnt lgkmcnt(2)
  06ec: v_sub_nc_u32_e32 v17, 1, v9
  06f0: v_sub_nc_u32_e32 v23, 1, v8
  06f4: v_mul_legacy_f32_e32 v13, v5, v14
  06f8: v_add_nc_u32_e32 v4, s20, v8
  06fc: v_add_nc_u32_e32 v5, s21, v9
  0700: s_waitcnt lgkmcnt(1)
  0704: v_add_nc_u32_e32 v17, v17, v11
  0708: v_add_nc_u32_e32 v16, v23, v10
  070c: s_waitcnt lgkmcnt(0)
  0710: v_mul_legacy_f32_e32 v14, v1, v14
  0714: buffer_store_dwordx2 v[4:5], v19, s[8:11], 0 idxen
  071c: buffer_store_dwordx2 v[16:17], v19, s[8:11], 0 idxen offset:8
  0724: buffer_store_dwordx4 v[12:15], v19, s[8:11], 0 idxen offset:16
  072c: buffer_store_dwordx4 v[8:11], v19, s[8:11], 0 idxen offset:32
  0734: s_branch 42                                          ; -> L_07e0
L_0738:
  0738: v_mbcnt_lo_u32_b32 v0, -1, 0
  0740: s_mov_b64 s[0:1], exec
  0744: s_ff1_i32_b64 s16, exec
  0748: s_mov_b64 s[2:3], exec
  074c: v_mbcnt_hi_u32_b32 v1, -1, v0
  0754: v_mov_b32_e32 v0, 0
  0758: v_cmpx_eq_i32_e32 s16, v1
  075c: s_cbranch_execz 5                                    ; -> L_0774
  0760: s_bcnt1_i32_b64 s0, s[0:1]
  0764: v_mov_b32_e32 v1, 1
  0768: v_mov_b32_e32 v0, s0
  076c: buffer_atomic_add v0, v1, s[12:15], 0 idxen glc
L_0774:
  0774: s_mov_b64 exec, s[2:3]
  0778: s_waitcnt vmcnt(0)
  077c: v_readfirstlane_b32 s0, v0
  0780: v_mbcnt_lo_u32_b32 v0, exec_lo, 0
  0788: v_mbcnt_hi_u32_b32 v0, exec_hi, v0
  0790: v_add_nc_u32_e32 v6, s0, v0
  0794: v_mov_b32_e32 v0, s20
  0798: v_mov_b32_e32 v1, s21
  079c: buffer_store_dwordx2 v[0:1], v6, s[8:11], 0 idxen
  07a4: v_mov_b32_e32 v0, s22
  07a8: v_mov_b32_e32 v1, s23
  07ac: buffer_store_dwordx2 v[0:1], v6, s[8:11], 0 idxen offset:8
  07b4: buffer_store_dwordx4 v[2:5], v6, s[8:11], 0 idxen offset:16
  07bc: v_mov_b32_e32 v0, s4
  07c0: v_mov_b32_e32 v1, s5
  07c4: v_mov_b32_e32 v2, s6
  07c8: v_mov_b32_e32 v3, s7
  07cc: buffer_store_dwordx4 v[0:3], v6, s[8:11], 0 idxen offset:32
  07d4: s_branch 0x7c                                        ; -> L_09c8
L_07d8:
  07d8: s_mov_b32 s4, 0
  07dc: s_nop 0
L_07e0:
  07e0: v_cmp_lg_f32_e32 vcc, 0, v7
  07e4: s_lshr_b32 s0, s22, 1
  07e8: s_and_b64 vcc, exec, vcc
  07ec: s_cbranch_vccz 36                                    ; -> L_0880
  07f0: v_mov_b32_e32 v1, 0
  07f4: s_add_i32 s1, s0, s20
  07f8: v_add_nc_u32_e32 v14, s4, v19
  07fc: v_rcp_f32_e32 v6, v7
  0800: ds_read2_b32 v[8:9], v1 offset0:4 offset1:5
  0808: ds_read2_b32 v[10:11], v1 offset0:6 offset1:7
  0810: s_waitcnt lgkmcnt(1)
  0814: v_sub_nc_u32_e32 v4, 1, v8
  0818: v_sub_nc_u32_e32 v5, 1, v9
  081c: v_add_nc_u32_e32 v12, s1, v8
  0820: v_add_nc_u32_e32 v13, s21, v9
  0824: s_add_i32 s1, s4, 1
  0828: s_waitcnt lgkmcnt(0)
  082c: v_add_nc_u32_e32 v4, v4, v10
  0830: v_add_nc_u32_e32 v5, v5, v11
  0834: s_mov_b32 s4, s1
  0838: buffer_store_dwordx2 v[12:13], v14, s[8:11], 0 idxen
  0840: buffer_store_dwordx4 v[8:11], v14, s[8:11], 0 idxen offset:32
  0848: buffer_store_dwordx2 v[4:5], v14, s[8:11], 0 idxen offset:8
  0850: v_mov_b32_e32 v4, 0x1000
  0858: ds_read_b32 v1, v1 offset:4444
  0860: ds_read2_b32 v[4:5], v4 offset0:85 offset1:86
  0868: s_waitcnt lgkmcnt(0)
  086c: v_mul_legacy_f32_e32 v4, v4, v6
  0870: v_mul_legacy_f32_e32 v5, v5, v6
  0874: v_mul_legacy_f32_e32 v6, v1, v6
  0878: buffer_store_dwordx4 v[4:7], v14, s[8:11], 0 idxen offset:16
L_0880:
  0880: v_cmp_lg_f32_e32 vcc, 0, v2
  0884: s_lshr_b32 s1, s23, 1
  0888: s_and_b64 vcc, exec, vcc
  088c: s_cbranch_vccz 38                                    ; -> L_0928
  0890: v_mov_b32_e32 v1, 0x1000
  0898: v_mov_b32_e32 v10, 0
  089c: v_rcp_f32_e32 v14, v2
  08a0: s_add_i32 s3, s1, s21
  08a4: v_add_nc_u32_e32 v15, s4, v19
  08a8: ds_read2_b32 v[8:9], v1 offset0:89 offset1:90
  08b0: ds_read2_b32 v[4:5], v10 offset0:8 offset1:9
  08b8: ds_read2_b32 v[6:7], v10 offset0:10 offset1:11
  08c0: ds_read_b32 v23, v10 offset:4460
  08c8: v_mov_b32_e32 v11, v2
  08cc: s_add_i32 s2, s4, 1
  08d0: s_mov_b32 s4, s2
  08d4: s_waitcnt lgkmcnt(3)
  08d8: v_mul_legacy_f32_e32 v8, v8, v14
  08dc: s_waitcnt lgkmcnt(2)
  08e0: v_sub_nc_u32_e32 v12, 1, v4
  08e4: v_sub_nc_u32_e32 v13, 1, v5
  08e8: v_mul_legacy_f32_e32 v9, v9, v14
  08ec: v_add_nc_u32_e32 v1, s20, v4
  08f0: v_add_nc_u32_e32 v2, s3, v5
  08f4: s_waitcnt lgkmcnt(1)
  08f8: v_add_nc_u32_e32 v12, v12, v6
  08fc: v_add_nc_u32_e32 v13, v13, v7
  0900: s_waitcnt lgkmcnt(0)
  0904: v_mul_legacy_f32_e32 v10, v23, v14
  0908: buffer_store_dwordx2 v[1:2], v15, s[8:11], 0 idxen
  0910: buffer_store_dwordx2 v[12:13], v15, s[8:11], 0 idxen offset:8
  0918: buffer_store_dwordx4 v[8:11], v15, s[8:11], 0 idxen offset:16
  0920: buffer_store_dwordx4 v[4:7], v15, s[8:11], 0 idxen offset:32
L_0928:
  0928: v_cmp_lg_f32_e32 vcc, 0, v3
  092c: s_and_b64 vcc, exec, vcc
  0930: s_cbranch_vccz 37                                    ; -> L_09c8
  0934: v_mov_b32_e32 v10, 0
  0938: v_add_nc_u32_e32 v11, s4, v19
  093c: s_add_i32 s0, s0, s20
  0940: s_add_i32 s1, s1, s21
  0944: ds_read2_b32 v[4:5], v10 offset0:12 offset1:13
  094c: ds_read2_b32 v[6:7], v10 offset0:14 offset1:15
  0954: s_waitcnt lgkmcnt(1)
  0958: v_sub_nc_u32_e32 v1, 1, v4
  095c: v_sub_nc_u32_e32 v0, 1, v5
  0960: v_add_nc_u32_e32 v9, s1, v5
  0964: v_add_nc_u32_e32 v8, s0, v4
  0968: s_waitcnt lgkmcnt(0)
  096c: buffer_store_dwordx4 v[4:7], v11, s[8:11], 0 idxen offset:32
  0974: v_add_nc_u32_e32 v1, v1, v6
  0978: v_add_nc_u32_e32 v2, v0, v7
  097c: v_mov_b32_e32 v0, 0x1000
  0984: buffer_store_dwordx2 v[8:9], v11, s[8:11], 0 idxen
  098c: v_rcp_f32_e32 v7, v3
  0990: buffer_store_dwordx2 v[1:2], v11, s[8:11], 0 idxen offset:8
  0998: ds_read_b32 v2, v10 offset:4476
  09a0: ds_read2_b32 v[0:1], v0 offset0:93 offset1:94
  09a8: s_waitcnt lgkmcnt(1)
  09ac: v_mul_legacy_f32_e32 v2, v2, v7
  09b0: s_waitcnt lgkmcnt(0)
  09b4: v_mul_legacy_f32_e32 v0, v0, v7
  09b8: v_mul_legacy_f32_e32 v1, v1, v7
  09bc: buffer_store_dwordx4 v[0:3], v11, s[8:11], 0 idxen offset:16
  09c4: s_endpgm
L_09c8:
  09c8: s_endpgm
