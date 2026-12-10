; ============================================================================
; SHADER: TAA_Utilities:CS_Disocclusion_6789256b_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xb90 (2600B, header) | INSNS: 485 | BAD: 0 | CONST_POOL: 104B
; ----------------------------------------------------------------------------
; USED RESOURCES (9 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=133 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=134 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=138 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=132 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=139 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 15 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 14 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 22 stride=0 dw=4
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=140 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=141 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=142 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=139 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=14 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=133 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=134 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=138 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=132 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s60, s5
  0008: s_mov_b32 s61, 0
  000c: s_lshl_b32 s70, s6, 3
  0010: s_load_dwordx8 s[8:15], s[60:61], 0xc0
  0018: s_load_dwordx4 s[48:51], s[60:61], 0x100
  0020: s_load_dwordx8 s[16:23], s[60:61], 0xe0
  0028: s_load_dwordx8 s[24:31], s[60:61], 0xa0
  0030: s_lshl_b32 s71, s7, 3
  0034: v_add_nc_u32_e32 v21, s70, v0
  0038: v_add_nc_u32_e32 v3, s71, v1
  003c: v_lshl_add_u32 v7, v1, 3, v0
  0044: s_add_i32 s70, s70, -1
  0048: s_add_i32 s71, s71, -1
  004c: v_cvt_f32_u32_e32 v4, v21
  0050: v_cvt_f32_u32_e32 v5, v3
  0054: v_cmp_gt_i32_e32 vcc, 0x64, v7
  005c: v_add_f32_e32 v4, 0.5, v4
  0060: v_add_f32_e32 v6, 0.5, v5
  0064: s_waitcnt lgkmcnt(0)
  0068: s_buffer_load_dwordx4 s[56:59], s[48:51], null
  0070: s_load_dwordx4 s[52:55], s[60:61], null
  0078: s_load_dwordx8 s[32:39], s[60:61], 96
  0080: s_load_dwordx8 s[40:47], s[60:61], 0x80
  0088: s_waitcnt lgkmcnt(0)
  008c: v_mul_f32_e32 v5, s58, v4
  0090: v_mul_f32_e32 v6, s59, v6
  0094: s_and_saveexec_b64 s[62:63], vcc
  0098: s_cbranch_execz 39                                   ; -> L_0138
  009c: s_load_dwordx8 s[0:7], s[60:61], 32
  00a4: v_mov_b32_e32 v4, v7
  00a8: s_mov_b64 s[64:65], exec
  00ac: s_mov_b64 s[66:67], exec
  00b0: s_branch 3                                           ; -> L_00c0
  00b4: s_nop 0
L_00b8:
  00b8: s_and_b64 exec, s[68:69], s[66:67]
  00bc: s_nop 0
L_00c0:
  00c0: v_mul_hi_i32 v8, 0x66666667, v4                      ; 0x66666667=f16(1639,1638)
  00cc: s_mov_b64 s[68:69], exec
  00d0: v_lshrrev_b32_e32 v9, 31, v8
  00d4: v_ashrrev_i32_e32 v8, 2, v8
  00d8: v_add_nc_u32_e32 v8, v8, v9
  00dc: v_lshlrev_b32_e32 v9, 1, v8
  00e0: v_add_nc_u32_e32 v11, s71, v8
  00e4: v_lshl_add_u32 v9, v8, 3, v9
  00ec: v_sub_nc_u32_e32 v9, v4, v9
  00f0: v_add_nc_u32_e32 v4, 64, v4
  00f4: v_add_nc_u32_e32 v10, s70, v9
  00f8: s_waitcnt lgkmcnt(0)
  00fc: image_load v10, v[10:11], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0104: v_lshlrev_b32_e32 v11, 1, v9
  0108: v_lshl_add_u32 v9, v9, 3, v11
  0110: v_add_lshl_u32 v8, v8, v9, 2
  0118: s_waitcnt vmcnt(0)
  011c: ds_write_b32 v8, v10
  0124: v_cmpx_lt_i32_e32 99, v4
  012c: s_nop 0
  0130: s_andn2_b64 s[66:67], s[66:67], exec
  0134: s_cbranch_scc1 -32                                   ; -> L_00b8
L_0138:
  0138: s_mov_b64 exec, s[62:63]
  013c: v_mov_b32_e32 v9, 0
  0140: v_add_nc_u32_e32 v12, -1, v21
  0144: v_add_nc_u32_e32 v10, -1, v3
  0148: v_mov_b32_e32 v19, 0xff7fffff
  0150: s_mov_b64 s[4:5], exec
  0154: v_mov_b32_e32 v23, v9
  0158: s_waitcnt lgkmcnt(0)
  015c: v_or_b32_e32 v11, v10, v12
  0160: v_cmpx_lt_i32_e32 -1, v11
  0164: s_cbranch_execz 31                                   ; -> L_01e4
  0168: v_cvt_f32_i32_e32 v4, v12
  016c: v_cvt_f32_i32_e32 v8, v10
  0170: v_mov_b32_e32 v9, 0
  0174: v_mov_b32_e32 v19, 0xff7fffff
  017c: v_cmp_le_f32_e64 s[0:1], s56, v4
  0184: v_cmp_le_f32_e64 s[2:3], s57, v8
  018c: v_mov_b32_e32 v23, v9
  0190: s_or_b64 s[0:1], s[0:1], s[2:3]
  0194: s_xor_b64 s[0:1], s[0:1], -1
  0198: s_and_saveexec_b64 s[2:3], s[0:1]
  019c: s_cbranch_execz 17                                   ; -> L_01e4
  01a0: v_lshlrev_b32_e32 v11, 1, v0
  01a4: v_lshl_add_u32 v4, v0, 3, v11
  01ac: v_add_lshl_u32 v4, v1, v4, 2
  01b4: ds_read_b32 v4, v4
  01bc: s_waitcnt lgkmcnt(0)
  01c0: v_cmp_lt_f32_e64 s[0:1], 0xff7fffff, v4
  01cc: v_max_f32_e32 v19, 0xff7fffff, v4
  01d4: v_cndmask_b32_e64 v23, 0, v12, s[0:1]
  01dc: v_cndmask_b32_e64 v9, 0, v10, s[0:1]
L_01e4:
  01e4: s_mov_b64 exec, s[4:5]
  01e8: v_or_b32_e32 v11, v3, v12
  01ec: s_mov_b64 s[4:5], exec
  01f0: v_cmpx_lt_i32_e32 -1, v11
  01f4: s_cbranch_execz 25                                   ; -> L_025c
  01f8: v_cvt_f32_i32_e32 v11, v12
  01fc: v_cvt_f32_i32_e32 v13, v3
  0200: v_cmp_le_f32_e64 s[0:1], s56, v11
  0208: v_cmp_le_f32_e64 s[2:3], s57, v13
  0210: s_or_b64 s[0:1], s[0:1], s[2:3]
  0214: s_xor_b64 s[0:1], s[0:1], -1
  0218: s_and_saveexec_b64 s[2:3], s[0:1]
  021c: s_cbranch_execz 15                                   ; -> L_025c
  0220: v_lshlrev_b32_e32 v11, 1, v0
  0224: v_lshl_add_u32 v11, v0, 3, v11
  022c: v_add_lshl_u32 v11, v1, v11, 2
  0234: ds_read_b32 v14, v11 offset:4
  023c: s_waitcnt lgkmcnt(0)
  0240: v_cmp_gt_f32_e64 s[0:1], v14, v19
  0248: v_max_f32_e32 v19, v14, v19
  024c: v_cndmask_b32_e64 v23, v23, v12, s[0:1]
  0254: v_cndmask_b32_e64 v9, v9, v3, s[0:1]
L_025c:
  025c: s_mov_b64 exec, s[4:5]
  0260: v_add_nc_u32_e32 v11, 1, v3
  0264: s_mov_b64 s[4:5], exec
  0268: v_or_b32_e32 v13, v11, v12
  026c: v_cmpx_lt_i32_e32 -1, v13
  0270: s_cbranch_execz 25                                   ; -> L_02d8
  0274: v_cvt_f32_i32_e32 v13, v12
  0278: v_cvt_f32_i32_e32 v14, v11
  027c: v_cmp_le_f32_e64 s[0:1], s56, v13
  0284: v_cmp_le_f32_e64 s[2:3], s57, v14
  028c: s_or_b64 s[0:1], s[0:1], s[2:3]
  0290: s_xor_b64 s[0:1], s[0:1], -1
  0294: s_and_saveexec_b64 s[2:3], s[0:1]
  0298: s_cbranch_execz 15                                   ; -> L_02d8
  029c: v_lshlrev_b32_e32 v13, 1, v0
  02a0: v_lshl_add_u32 v15, v0, 3, v13
  02a8: v_add_lshl_u32 v13, v1, v15, 2
  02b0: ds_read_b32 v13, v13 offset:8
  02b8: s_waitcnt lgkmcnt(0)
  02bc: v_cmp_gt_f32_e64 s[0:1], v13, v19
  02c4: v_max_f32_e32 v19, v13, v19
  02c8: v_cndmask_b32_e64 v23, v23, v12, s[0:1]
  02d0: v_cndmask_b32_e64 v9, v9, v11, s[0:1]
L_02d8:
  02d8: s_mov_b64 exec, s[4:5]
  02dc: v_or_b32_e32 v12, v10, v21
  02e0: s_mov_b64 s[4:5], exec
  02e4: v_cmpx_lt_i32_e32 -1, v12
  02e8: s_cbranch_execz 25                                   ; -> L_0350
  02ec: v_cvt_f32_i32_e32 v12, v21
  02f0: v_cvt_f32_i32_e32 v13, v10
  02f4: v_cmp_le_f32_e64 s[0:1], s56, v12
  02fc: v_cmp_le_f32_e64 s[2:3], s57, v13
  0304: s_or_b64 s[0:1], s[0:1], s[2:3]
  0308: s_xor_b64 s[0:1], s[0:1], -1
  030c: s_and_saveexec_b64 s[2:3], s[0:1]
  0310: s_cbranch_execz 15                                   ; -> L_0350
  0314: v_lshlrev_b32_e32 v15, 1, v0
  0318: v_lshl_add_u32 v12, v0, 3, v15
  0320: v_add_lshl_u32 v12, v1, v12, 2
  0328: ds_read_b32 v12, v12 offset:40
  0330: s_waitcnt lgkmcnt(0)
  0334: v_cmp_gt_f32_e64 s[0:1], v12, v19
  033c: v_max_f32_e32 v19, v12, v19
  0340: v_cndmask_b32_e64 v23, v23, v21, s[0:1]
  0348: v_cndmask_b32_e64 v9, v9, v10, s[0:1]
L_0350:
  0350: s_mov_b64 exec, s[4:5]
  0354: v_or_b32_e32 v12, v3, v21
  0358: s_mov_b64 s[4:5], exec
  035c: v_cmpx_lt_i32_e32 -1, v12
  0360: s_cbranch_execz 25                                   ; -> L_03c8
  0364: v_cvt_f32_i32_e32 v12, v21
  0368: v_cvt_f32_i32_e32 v13, v3
  036c: v_cmp_le_f32_e64 s[0:1], s56, v12
  0374: v_cmp_le_f32_e64 s[2:3], s57, v13
  037c: s_or_b64 s[0:1], s[0:1], s[2:3]
  0380: s_xor_b64 s[0:1], s[0:1], -1
  0384: s_and_saveexec_b64 s[2:3], s[0:1]
  0388: s_cbranch_execz 15                                   ; -> L_03c8
  038c: v_lshlrev_b32_e32 v15, 1, v0
  0390: v_lshl_add_u32 v12, v0, 3, v15
  0398: v_add_lshl_u32 v12, v1, v12, 2
  03a0: ds_read_b32 v12, v12 offset:44
  03a8: s_waitcnt lgkmcnt(0)
  03ac: v_cmp_gt_f32_e64 s[0:1], v12, v19
  03b4: v_max_f32_e32 v19, v12, v19
  03b8: v_cndmask_b32_e64 v23, v23, v21, s[0:1]
  03c0: v_cndmask_b32_e64 v9, v9, v3, s[0:1]
L_03c8:
  03c8: s_mov_b64 exec, s[4:5]
  03cc: v_or_b32_e32 v12, v11, v21
  03d0: s_mov_b64 s[4:5], exec
  03d4: v_cmpx_lt_i32_e32 -1, v12
  03d8: s_cbranch_execz 25                                   ; -> L_0440
  03dc: v_cvt_f32_i32_e32 v12, v21
  03e0: v_cvt_f32_i32_e32 v13, v11
  03e4: v_cmp_le_f32_e64 s[0:1], s56, v12
  03ec: v_cmp_le_f32_e64 s[2:3], s57, v13
  03f4: s_or_b64 s[0:1], s[0:1], s[2:3]
  03f8: s_xor_b64 s[0:1], s[0:1], -1
  03fc: s_and_saveexec_b64 s[2:3], s[0:1]
  0400: s_cbranch_execz 15                                   ; -> L_0440
  0404: v_lshlrev_b32_e32 v15, 1, v0
  0408: v_lshl_add_u32 v12, v0, 3, v15
  0410: v_add_lshl_u32 v12, v1, v12, 2
  0418: ds_read_b32 v12, v12 offset:48
  0420: s_waitcnt lgkmcnt(0)
  0424: v_cmp_gt_f32_e64 s[0:1], v12, v19
  042c: v_max_f32_e32 v19, v12, v19
  0430: v_cndmask_b32_e64 v23, v23, v21, s[0:1]
  0438: v_cndmask_b32_e64 v9, v9, v11, s[0:1]
L_0440:
  0440: s_mov_b64 exec, s[4:5]
  0444: v_add_nc_u32_e32 v12, 1, v21
  0448: s_mov_b64 s[4:5], exec
  044c: v_or_b32_e32 v13, v10, v12
  0450: v_cmpx_lt_i32_e32 -1, v13
  0454: s_cbranch_execz 25                                   ; -> L_04bc
  0458: v_cvt_f32_i32_e32 v13, v12
  045c: v_cvt_f32_i32_e32 v14, v10
  0460: v_cmp_le_f32_e64 s[0:1], s56, v13
  0468: v_cmp_le_f32_e64 s[2:3], s57, v14
  0470: s_or_b64 s[0:1], s[0:1], s[2:3]
  0474: s_xor_b64 s[0:1], s[0:1], -1
  0478: s_and_saveexec_b64 s[2:3], s[0:1]
  047c: s_cbranch_execz 15                                   ; -> L_04bc
  0480: v_lshlrev_b32_e32 v13, 1, v0
  0484: v_lshl_add_u32 v15, v0, 3, v13
  048c: v_add_lshl_u32 v13, v1, v15, 2
  0494: ds_read_b32 v13, v13 offset:80
  049c: s_waitcnt lgkmcnt(0)
  04a0: v_cmp_gt_f32_e64 s[0:1], v13, v19
  04a8: v_max_f32_e32 v19, v13, v19
  04ac: v_cndmask_b32_e64 v23, v23, v12, s[0:1]
  04b4: v_cndmask_b32_e64 v9, v9, v10, s[0:1]
L_04bc:
  04bc: s_mov_b64 exec, s[4:5]
  04c0: v_or_b32_e32 v10, v3, v12
  04c4: s_mov_b64 s[4:5], exec
  04c8: v_cmpx_lt_i32_e32 -1, v10
  04cc: s_cbranch_execz 25                                   ; -> L_0534
  04d0: v_cvt_f32_i32_e32 v10, v12
  04d4: v_cvt_f32_i32_e32 v13, v3
  04d8: v_cmp_le_f32_e64 s[0:1], s56, v10
  04e0: v_cmp_le_f32_e64 s[2:3], s57, v13
  04e8: s_or_b64 s[0:1], s[0:1], s[2:3]
  04ec: s_xor_b64 s[0:1], s[0:1], -1
  04f0: s_and_saveexec_b64 s[2:3], s[0:1]
  04f4: s_cbranch_execz 15                                   ; -> L_0534
  04f8: v_lshlrev_b32_e32 v10, 1, v0
  04fc: v_lshl_add_u32 v10, v0, 3, v10
  0504: v_add_lshl_u32 v10, v1, v10, 2
  050c: ds_read_b32 v10, v10 offset:84
  0514: s_waitcnt lgkmcnt(0)
  0518: v_cmp_gt_f32_e64 s[0:1], v10, v19
  0520: v_max_f32_e32 v19, v10, v19
  0524: v_cndmask_b32_e64 v23, v23, v12, s[0:1]
  052c: v_cndmask_b32_e64 v9, v9, v3, s[0:1]
L_0534:
  0534: s_mov_b64 exec, s[4:5]
  0538: v_or_b32_e32 v10, v11, v12
  053c: s_mov_b64 s[4:5], exec
  0540: v_cmpx_lt_i32_e32 -1, v10
  0544: s_cbranch_execz 25                                   ; -> L_05ac
  0548: v_cvt_f32_i32_e32 v10, v12
  054c: v_cvt_f32_i32_e32 v13, v11
  0550: v_cmp_le_f32_e64 s[0:1], s56, v10
  0558: v_cmp_le_f32_e64 s[2:3], s57, v13
  0560: s_or_b64 s[0:1], s[0:1], s[2:3]
  0564: s_xor_b64 s[0:1], s[0:1], -1
  0568: s_and_saveexec_b64 s[2:3], s[0:1]
  056c: s_cbranch_execz 15                                   ; -> L_05ac
  0570: v_lshlrev_b32_e32 v10, 1, v0
  0574: v_lshl_add_u32 v10, v0, 3, v10
  057c: v_add_lshl_u32 v10, v1, v10, 2
  0584: ds_read_b32 v10, v10 offset:88
  058c: s_waitcnt lgkmcnt(0)
  0590: v_cmp_gt_f32_e64 s[0:1], v10, v19
  0598: v_max_f32_e32 v19, v10, v19
  059c: v_cndmask_b32_e64 v23, v23, v12, s[0:1]
  05a4: v_cndmask_b32_e64 v9, v9, v11, s[0:1]
L_05ac:
  05ac: s_mov_b64 exec, s[4:5]
  05b0: s_nop 0
  05b4: s_nop 0
  05b8: image_load v[8:9], [v23,v9], s[40:47] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  05c4: s_waitcnt vmcnt(0)
  05c8: v_cmp_lt_f32_e64 s[0:1], 0x3c23d70a, |v8|            ; 0x3c23d70a=0.01f
  05d4: v_cmp_lt_f32_e64 s[2:3], 0x3c23d70a, |v9|            ; 0x3c23d70a=0.01f
  05e0: s_or_b64 s[0:1], s[0:1], s[2:3]
  05e4: v_cndmask_b32_e64 v10, 0, 1.0, s[0:1]
  05ec: v_mul_f32_e32 v8, v8, v10
  05f0: v_mul_f32_e32 v9, v9, v10
  05f4: v_mac_f32_e32 v5, s58, v8
  05f8: v_mac_f32_e32 v6, s59, v9
  05fc: s_and_saveexec_b64 s[40:41], vcc
  0600: s_cbranch_execz 45                                   ; -> L_06b8
  0604: s_load_dwordx8 s[0:7], s[60:61], 64
  060c: s_mov_b64 s[42:43], exec
  0610: s_mov_b64 s[44:45], exec
  0614: s_branch 2                                           ; -> L_0620
L_0618:
  0618: s_and_b64 exec, s[46:47], s[44:45]
  061c: s_nop 0
L_0620:
  0620: v_mul_hi_i32 v8, 0x66666667, v7                      ; 0x66666667=f16(1639,1638)
  062c: s_mov_b64 s[46:47], exec
  0630: v_lshrrev_b32_e32 v9, 31, v8
  0634: v_ashrrev_i32_e32 v8, 2, v8
  0638: v_add_nc_u32_e32 v8, v8, v9
  063c: v_lshlrev_b32_e32 v9, 1, v8
  0640: v_add_nc_u32_e32 v10, s71, v8
  0644: v_lshl_add_u32 v9, v8, 3, v9
  064c: v_sub_nc_u32_e32 v9, v7, v9
  0650: v_add_nc_u32_e32 v9, s70, v9
  0654: s_waitcnt lgkmcnt(0)
  0658: image_load v8, v[9:10], s[0:7] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  0660: v_lshlrev_b32_e32 v10, 2, v7
  0664: v_add_nc_u32_e32 v7, 64, v7
  0668: s_waitcnt vmcnt(0)
  066c: v_and_b32_e32 v9, 3, v8
  0670: v_and_b32_e32 v8, 7, v8
  0674: v_cmp_eq_u32_e32 vcc, 1, v9
  0678: v_cndmask_b32_e64 v9, 0, 1, vcc
  0680: v_cmp_eq_u32_e32 vcc, 2, v8
  0684: v_cndmask_b32_e64 v8, 0, 4, vcc
  068c: v_or_b32_e32 v8, v9, v8
  0690: v_cmp_eq_u32_e32 vcc, 0, v8
  0694: v_cndmask_b32_e64 v9, 0, 8, vcc
  069c: v_or_b32_e32 v8, v9, v8
  06a0: ds_write_b32 v10, v8 offset:400
  06a8: v_cmpx_lt_i32_e32 99, v7
  06b0: s_andn2_b64 s[44:45], s[44:45], exec
  06b4: s_cbranch_scc1 -40                                   ; -> L_0618
L_06b8:
  06b8: s_mov_b64 exec, s[40:41]
  06bc: v_mad_f32 v7, v6, s57, -0.5
  06c4: v_mad_f32 v5, v5, s56, -0.5
  06cc: s_waitcnt lgkmcnt(0)
  06d0: v_lshlrev_b32_e32 v11, 1, v1
  06d4: s_mov_b64 s[0:1], exec
  06d8: v_floor_f32_e32 v8, v7
  06dc: v_floor_f32_e32 v6, v5
  06e0: v_fract_f32_e32 v7, v7
  06e4: v_lshl_add_u32 v1, v1, 3, v11
  06ec: v_cvt_i32_f32_e32 v18, v8
  06f0: v_cvt_i32_f32_e32 v17, v6
  06f4: v_add_lshl_u32 v16, v0, v1, 2
  06fc: image_load v15, v[17:18], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0704: ds_read2_b32 v[0:1], v16 offset0:102 offset1:112
  070c: ds_read2_b32 v[9:10], v16 offset0:100 offset1:101
  0714: ds_read2_b32 v[11:12], v16 offset0:110 offset1:111
  071c: ds_read2_b32 v[22:23], v16 offset0:120 offset1:121
  0724: ds_read_b32 v16, v16 offset:488
  072c: s_waitcnt lgkmcnt(3)
  0730: v_or3_b32 v6, v10, v9, v0
  0738: v_fract_f32_e32 v9, v5
  073c: s_waitcnt lgkmcnt(2)
  0740: v_or3_b32 v0, v6, v11, v12
  0748: v_sub_f32_e32 v11, 1.0, v7
  074c: s_waitcnt lgkmcnt(1)
  0750: v_or3_b32 v2, v0, v1, v22
  0758: v_sub_f32_e32 v1, 1.0, v9
  075c: v_mul_legacy_f32_e32 v0, v7, v9
  0760: s_waitcnt lgkmcnt(0)
  0764: v_or3_b32 v5, v2, v23, v16
  076c: v_mul_legacy_f32_e32 v10, v11, v1
  0770: v_mul_legacy_f32_e32 v11, v11, v9
  0774: v_mul_legacy_f32_e32 v1, v1, v7
  0778: v_mov_b32_e32 v7, -1
  077c: s_waitcnt vmcnt(0)
  0780: v_and_b32_e32 v9, v15, v5
  0784: v_cmpx_ne_u32_e32 0, v9
  0788: s_cbranch_execz 24                                   ; -> L_07ec
  078c: s_nop 0
  0790: s_nop 0
  0794: s_nop 0
  0798: image_load v7, v[17:18], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  07a0: s_buffer_load_dwordx2 s[2:3], s[52:55], 8
  07a8: s_waitcnt lgkmcnt(0)
  07ac: v_add_f32_e64 v9, s3, 1.0
  07b4: v_sub_f32_e32 v12, v9, v19
  07b8: v_rcp_f32_e32 v12, v12
  07bc: v_mul_legacy_f32_e32 v12, s2, v12
  07c0: s_waitcnt vmcnt(0)
  07c4: v_sub_f32_e32 v7, v9, v7
  07c8: v_rcp_f32_e32 v7, v7
  07cc: v_fmac_f32_e64 v12, -s2, v7 clamp
  07d4: s_buffer_load_dword s2, s[48:51], 20
  07dc: s_waitcnt lgkmcnt(0)
  07e0: v_cmp_lt_f32_e32 vcc, s2, v12
  07e4: v_cndmask_b32_e64 v7, 0, -1, vcc
L_07ec:
  07ec: s_mov_b64 exec, s[0:1]
  07f0: v_add_nc_u32_e32 v9, 1, v17
  07f4: v_cmp_eq_u32_e32 vcc, -1, v7
  07f8: s_mov_b64 s[0:1], exec
  07fc: image_load v12, [v9,v18], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0808: v_cndmask_b32_e64 v7, 0, 1.0, vcc
  0810: v_mul_legacy_f32_e32 v22, v7, v10
  0814: s_waitcnt vmcnt(0)
  0818: v_and_b32_e32 v13, v12, v5
  081c: v_mov_b32_e32 v12, -1
  0820: v_cmpx_ne_u32_e32 0, v13
  0824: s_cbranch_execz 25                                   ; -> L_088c
  0828: s_nop 0
  082c: s_nop 0
  0830: s_nop 0
  0834: image_load v12, [v9,v18], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0840: s_buffer_load_dwordx2 s[2:3], s[52:55], 8
  0848: s_waitcnt lgkmcnt(0)
  084c: v_add_f32_e64 v13, s3, 1.0
  0854: v_sub_f32_e32 v14, v13, v19
  0858: v_rcp_f32_e32 v14, v14
  085c: v_mul_legacy_f32_e32 v14, s2, v14
  0860: s_waitcnt vmcnt(0)
  0864: v_sub_f32_e32 v12, v13, v12
  0868: v_rcp_f32_e32 v12, v12
  086c: v_fmac_f32_e64 v14, -s2, v12 clamp
  0874: s_buffer_load_dword s2, s[48:51], 20
  087c: s_waitcnt lgkmcnt(0)
  0880: v_cmp_lt_f32_e32 vcc, s2, v14
  0884: v_cndmask_b32_e64 v12, 0, -1, vcc
L_088c:
  088c: s_mov_b64 exec, s[0:1]
  0890: v_add_nc_u32_e32 v18, 1, v18
  0894: v_cmp_eq_u32_e32 vcc, -1, v12
  0898: v_add_f32_e32 v10, v11, v10
  089c: s_mov_b64 s[0:1], exec
  08a0: image_load v7, v[17:18], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  08a8: v_cndmask_b32_e64 v12, 0, 1.0, vcc
  08b0: v_fmac_f32_e32 v22, v12, v11
  08b4: v_mov_b32_e32 v11, -1
  08b8: s_waitcnt vmcnt(0)
  08bc: v_and_b32_e32 v12, v7, v5
  08c0: v_cmpx_ne_u32_e32 0, v12
  08c4: s_cbranch_execz 24                                   ; -> L_0928
  08c8: s_nop 0
  08cc: s_nop 0
  08d0: s_nop 0
  08d4: image_load v6, v[17:18], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  08dc: s_buffer_load_dwordx2 s[2:3], s[52:55], 8
  08e4: s_waitcnt lgkmcnt(0)
  08e8: v_add_f32_e64 v13, s3, 1.0
  08f0: v_sub_f32_e32 v12, v13, v19
  08f4: v_rcp_f32_e32 v12, v12
  08f8: v_mul_legacy_f32_e32 v12, s2, v12
  08fc: s_waitcnt vmcnt(0)
  0900: v_sub_f32_e32 v6, v13, v6
  0904: v_rcp_f32_e32 v6, v6
  0908: v_fmac_f32_e64 v12, -s2, v6 clamp
  0910: s_buffer_load_dword s2, s[48:51], 20
  0918: s_waitcnt lgkmcnt(0)
  091c: v_cmp_lt_f32_e32 vcc, s2, v12
  0920: v_cndmask_b32_e64 v11, 0, -1, vcc
L_0928:
  0928: s_mov_b64 exec, s[0:1]
  092c: s_nop 0
  0930: s_nop 0
  0934: image_load v6, [v9,v18], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0940: v_cmp_eq_u32_e32 vcc, -1, v11
  0944: s_mov_b64 s[0:1], exec
  0948: v_cndmask_b32_e64 v11, 0, 1.0, vcc
  0950: v_fmac_f32_e32 v22, v11, v1
  0954: v_add_f32_e32 v1, v1, v10
  0958: s_waitcnt vmcnt(0)
  095c: v_and_b32_e32 v10, v6, v5
  0960: v_mov_b32_e32 v6, -1
  0964: v_cmpx_ne_u32_e32 0, v10
  0968: s_cbranch_execz 25                                   ; -> L_09d0
  096c: s_nop 0
  0970: s_nop 0
  0974: s_nop 0
  0978: image_load v6, [v9,v18], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0984: s_buffer_load_dwordx2 s[2:3], s[52:55], 8
  098c: s_waitcnt lgkmcnt(0)
  0990: v_add_f32_e64 v8, s3, 1.0
  0998: v_sub_f32_e32 v4, v8, v19
  099c: v_rcp_f32_e32 v4, v4
  09a0: v_mul_legacy_f32_e32 v4, s2, v4
  09a4: s_waitcnt vmcnt(0)
  09a8: v_sub_f32_e32 v6, v8, v6
  09ac: v_rcp_f32_e32 v6, v6
  09b0: v_fmac_f32_e64 v4, -s2, v6 clamp
  09b8: s_buffer_load_dword s2, s[48:51], 20
  09c0: s_waitcnt lgkmcnt(0)
  09c4: v_cmp_lt_f32_e32 vcc, s2, v4
  09c8: v_cndmask_b32_e64 v6, 0, -1, vcc
L_09d0:
  09d0: s_mov_b64 exec, s[0:1]
  09d4: v_add_f32_e32 v1, v0, v1
  09d8: v_cmp_eq_u32_e32 vcc, -1, v6
  09dc: v_mov_b32_e32 v6, v5
  09e0: v_mov_b32_e32 v8, v5
  09e4: v_rcp_f32_e32 v1, v1
  09e8: v_cndmask_b32_e64 v7, 0, 1.0, vcc
  09f0: v_fmac_f32_e32 v22, v7, v0
  09f4: v_mov_b32_e32 v7, v5
  09f8: v_mul_legacy_f32_e32 v9, v22, v1
  09fc: v_mov_b32_e32 v10, v9
  0a00: v_mov_b32_e32 v11, v9
  0a04: v_mov_b32_e32 v12, v9
  0a08: image_store v[5:8], [v21,v3], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a14: image_store v[9:12], [v21,v3], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a20: s_endpgm
  0a24: s_endpgm

; === EMBEDDED CONSTANT POOL (104 bytes / 26 dwords) ===
;   +0000: 0x00000000 0x00000001 0x00000000 0x00000001  | f32:          0 1.4013e-45          0 1.4013e-45
;   +0010: 0x00000000 0x00000000 0x00000001 0x00000001  | f32:          0          0 1.4013e-45 1.4013e-45
;   +0020: 0xffffffff 0xffffffff 0xffffffff 0x00000000  | f32: NaN/Inf NaN/Inf NaN/Inf          0
;   +0030: 0xffffffff 0x00000001 0x00000000 0xffffffff  | f32: NaN/Inf 1.4013e-45          0 NaN/Inf
;   +0040: 0x00000000 0x00000000 0x00000000 0x00000001  | f32:          0          0          0 1.4013e-45
;   +0050: 0x00000001 0xffffffff 0x00000001 0x00000000  | f32: 1.4013e-45 NaN/Inf 1.4013e-45          0
;   +0060: 0x00000001 0x00000001                        | f32: 1.4013e-45 1.4013e-45
