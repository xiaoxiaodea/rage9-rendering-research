; ============================================================================
; SHADER: water_micro_geom_renderer:CS_SurfacePrimitivesOptimized_12e6e205_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x805c (32500B, header) | INSNS: 5981 | BAD: 0 | CONST_POOL: 28B
; ----------------------------------------------------------------------------
; USED RESOURCES (47 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=19 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=21 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot=12 sgpr=s0  tbl_off=0x000 (  0) reg= 12 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x070 (112) reg=278 stride=308 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=251 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d0 (208) reg=250 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d8 (216) reg=287 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f0 (240) reg=301 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x100 (256) reg=308 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x140 (320) reg=274 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x150 (336) reg=285 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x158 (344) reg=265 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x180 (384) reg=275 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=292 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1c0 (448) reg=283 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x250 (592) reg=284 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x258 (600) reg=273 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x270 (624) reg=293 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x288 (648) reg=277 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2a0 (672) reg=247 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2a8 (680) reg=271 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x348 (840) reg=302 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x360 (864) reg=252 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x368 (872) reg=307 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x388 (904) reg=282 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x428 (1064) reg=322 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x430 (1072) reg=286 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x448 (1096) reg=248 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x450 (1104) reg=272 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x458 (1112) reg=289 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x4a8 (1192) reg= 28 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x4b8 (1208) reg= 39 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=318 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=312 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=309 stride=84 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=311 stride=32 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=310 stride=496 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=321 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=320 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 18 stride=44 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 17 stride=1 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 38 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 41 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=119 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=145 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=318 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=312 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=309 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=311 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=310 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=321 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=320 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=18 tbl_off=0x038
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s76, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s77, 0
  0010: s_load_dwordx4 s[56:59], s[4:5], 0x12a0
  0018: s_load_dwordx4 s[60:63], s[76:77], 64
  0020: s_load_dwordx4 s[48:51], s[76:77], 0x140
  0028: s_load_dwordx4 s[52:55], s[76:77], 0x160
  0030: v_or_b32_e32 v2, v1, v0
  0034: s_mov_b32 s8, s7
  0038: s_mov_b32 s7, 0
  003c: s_mov_b32 s24, exec_lo
  0040: v_cmpx_eq_u32_e32 0, v2
  0044: s_cbranch_execz 0x8c                                 ; -> L_0278
  0048: s_load_dwordx4 s[0:3], s[76:77], null
  0050: v_mov_b32_e32 v2, s8
  0054: s_mov_b32 s27, 0xffff00
  005c: s_waitcnt lgkmcnt(0)
  0060: buffer_load_format_xy v[2:3], v2, s[0:3], 0 idxen
  0068: s_waitcnt vmcnt(0)
  006c: v_readfirstlane_b32 s1, v3
  0070: v_mov_b32_e32 v3, 0
  0074: s_and_b32 s0, s1, 0x3fff
  007c: ds_write_b32 v3, v2 offset:108
  0084: s_mul_i32 s25, s0, 84
  008c: v_mov_b32_e32 v2, s1
  0090: s_buffer_load_dwordx16 s[8:23], s[60:63], s25
  0098: s_add_i32 s0, s25, 64
  009c: s_addk_i32 s25, 80
  00a0: s_buffer_load_dwordx4 s[0:3], s[60:63], s0
  00a8: s_buffer_load_dword s30, s[60:63], s25
  00b0: ds_write_b32 v3, v2 offset:104
  00b8: s_waitcnt lgkmcnt(0)
  00bc: v_mov_b32_e32 v5, s12
  00c0: s_bfe_u32 s25, s23, 0x100010
  00c8: s_lshl_b32 s23, s23, 8
  00cc: s_lshl_b32 s25, s25, 8
  00d0: s_bfe_u32 s26, s0, 0x80010
  00d8: ds_write_b32 v3, v5 offset:100
  00e0: v_mov_b32_e32 v5, s13
  00e4: s_or_b32 s25, s26, s25
  00e8: s_and_b32 s23, s23, s27
  00ec: s_lshr_b32 s26, s0, 24
  00f0: s_and_b32 s28, s0, 0xff
  00f8: ds_write_b32 v3, v5 offset:96
  0100: v_mov_b32_e32 v5, s14
  0104: s_or_b32 s23, s23, s26
  0108: s_bfe_u32 s26, s8, 0x100010
  0110: s_lshl_b32 s8, s8, 8
  0114: s_lshl_b32 s26, s26, 8
  0118: ds_write_b32 v3, v5 offset:92
  0120: v_mov_b32_e32 v5, s15
  0124: s_or_b32 s26, s28, s26
  0128: s_and_b32 s8, s8, s27
  012c: s_bfe_u32 s0, s0, 0x80008
  0134: s_lshr_b32 s29, s18, 25
  0138: ds_write_b32 v3, v5 offset:88
  0140: v_mov_b32_e32 v5, s16
  0144: s_or_b32 s28, s0, s8
  0148: s_mov_b32 s0, 0xffff
  0150: s_lshr_b32 s8, s22, 16
  0154: s_and_b32 s27, s19, s0
  0158: ds_write_b32 v3, v5 offset:84
  0160: v_mov_b32_e32 v5, s17
  0164: s_and_b32 s19, s22, s0
  0168: s_and_b32 s22, s1, 0xfffff
  0170: s_and_b32 s18, s20, s0
  0174: s_lshr_b32 s1, s2, 16
  0178: ds_write_b32 v3, v5 offset:80
  0180: v_mov_b32_e32 v5, s25
  0184: s_lshr_b32 s0, s20, 16
  0188: v_cvt_f32_f16_e32 v2, s1
  018c: v_cvt_f32_f16_e32 v4, s2
  0190: s_bfe_u32 s1, s30, 0x10010
  0198: ds_write_b32 v3, v5 offset:76
  01a0: v_mov_b32_e32 v5, s23
  01a4: ds_write_b32 v3, v5 offset:72
  01ac: v_mov_b32_e32 v5, s26
  01b0: ds_write_b32 v3, v5 offset:68
  01b8: v_mov_b32_e32 v5, s28
  01bc: ds_write_b32 v3, v5 offset:64
  01c4: v_mov_b32_e32 v5, s29
  01c8: ds_write_b32 v3, v5 offset:60
  01d0: v_mov_b32_e32 v5, s27
  01d4: ds_write_b32 v3, v5 offset:56
  01dc: v_mov_b32_e32 v5, s3
  01e0: ds_write_b32 v3, v5 offset:52
  01e8: v_mov_b32_e32 v5, s19
  01ec: ds_write_b32 v3, v5 offset:48
  01f4: v_mov_b32_e32 v5, s22
  01f8: ds_write_b32 v3, v5 offset:44
  0200: v_mov_b32_e32 v5, s8
  0204: ds_write_b32 v3, v5 offset:40
  020c: v_mov_b32_e32 v5, s18
  0210: ds_write_b32 v3, v5 offset:36
  0218: v_mov_b32_e32 v5, s0
  021c: ds_write_b32 v3, v5 offset:32
  0224: ds_write_b32 v3, v2 offset:28
  022c: ds_write_b32 v3, v4 offset:24
  0234: v_mov_b32_e32 v2, s1
  0238: ds_write_b32 v3, v2 offset:20
  0240: v_mov_b32_e32 v2, s9
  0244: ds_write_b32 v3, v2 offset:16
  024c: v_mov_b32_e32 v2, s10
  0250: ds_write_b32 v3, v2 offset:12
  0258: v_mov_b32_e32 v2, s21
  025c: ds_write_b32 v3, v2 offset:8
  0264: v_mov_b32_e32 v2, s11
  0268: ds_write_b32 v3, v2 offset:4
  0270: ds_write_b32 v3, v3
L_0278:
  0278: s_mov_b32 exec_lo, s24
  027c: s_waitcnt vmcnt(0), lgkmcnt(0)
  0280: s_waitcnt_vscnt null, 0
  0284: s_barrier
  0288: v_mov_b32_e32 v5, 0
  028c: s_mov_b32 s0, 3
  0290: v_or_b32_e32 v31, v1, v0
  0294: s_mov_b32 s24, exec_lo
  0298: ds_read_b32 v2, v5 offset:104
  02a0: ds_read_b32 v4, v5 offset:108
  02a8: ds_read_b32 v24, v5 offset:52
  02b0: ds_read_b32 v26, v5 offset:8
  02b8: ds_read_b32 v23, v5 offset:16
  02c0: ds_read_b32 v13, v5 offset:84
  02c8: ds_read_b32 v15, v5 offset:88
  02d0: ds_read_b32 v16, v5 offset:44
  02d8: ds_read_b32 v18, v5 offset:48
  02e0: ds_read_b32 v19, v5 offset:56
  02e8: ds_read_b32 v63, v5 offset:24
  02f0: ds_read_b32 v21, v5 offset:28
  02f8: ds_read_b32 v22, v5 offset:4
  0300: ds_read_b32 v62, v5 offset:12
  0308: ds_read_b32 v28, v5 offset:20
  0310: ds_read_b32 v10, v5 offset:64
  0318: ds_read_b32 v11, v5 offset:68
  0320: ds_read_b32 v8, v5 offset:72
  0328: ds_read_b32 v9, v5 offset:76
  0330: ds_read_b32 v14, v5 offset:80
  0338: ds_read_b32 v43, v5 offset:92
  0340: ds_read_b32 v7, v5 offset:96
  0348: ds_read_b32 v6, v5 offset:100
  0350: ds_read_b32 v3, v5 offset:60
  0358: ds_read_b32 v27, v5 offset:32
  0360: ds_read_b32 v32, v5 offset:36
  0368: ds_read_b32 v17, v5 offset:40
  0370: s_waitcnt lgkmcnt(26)
  0374: v_bfe_u32 v29, v2, 26, 4
  037c: s_waitcnt lgkmcnt(25)
  0380: v_lshlrev_b32_e32 v30, 3, v4
  0384: s_waitcnt lgkmcnt(20)
  0388: v_readfirstlane_b32 s90, v15
  038c: v_mov_b32_e32 v2, v5
  0390: v_lshlrev_b32_sdwa v39, s0, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0398: s_waitcnt lgkmcnt(14)
  039c: v_readfirstlane_b32 s88, v22
  03a0: v_readfirstlane_b32 s85, v21
  03a4: s_waitcnt lgkmcnt(12)
  03a8: v_readfirstlane_b32 s93, v28
  03ac: v_readfirstlane_b32 s96, v16
  03b0: v_readfirstlane_b32 s86, v18
  03b4: v_readfirstlane_b32 s87, v19
  03b8: v_readfirstlane_b32 s89, v13
  03bc: v_and_b32_e32 v15, 0x7fff8, v30
  03c4: v_readfirstlane_b32 s91, v29
  03c8: v_cmpx_gt_u32_e32 8, v31
  03cc: s_cbranch_execz 0x89                                 ; -> L_05f4
  03d0: v_add_nc_u32_e32 v2, v39, v0
  03d4: v_add_nc_u32_e32 v5, v15, v1
  03d8: s_buffer_load_dword s18, s[52:55], 4
  03e0: s_buffer_load_dwordx4 s[0:3], s[52:55], 0x80
  03e8: s_buffer_load_dwordx2 s[16:17], s[52:55], 0x80
  03f0: v_lshlrev_b32_e32 v13, s91, v2
  03f4: v_lshlrev_b32_e32 v16, s91, v5
  03f8: v_add_lshl_u32 v5, v5, 1, s91
  0400: v_add_lshl_u32 v2, v2, 1, s91
  0408: s_waitcnt lgkmcnt(0)
  040c: v_cvt_f32_u32_e32 v18, v9
  0410: v_cvt_f32_u32_e32 v13, v13
  0414: v_cvt_f32_u32_e32 v16, v16
  0418: v_cvt_f32_u32_e32 v19, v8
  041c: v_cvt_f32_u32_e32 v31, v2
  0420: v_cvt_f32_u32_e32 v5, v5
  0424: s_load_dwordx8 s[8:15], s[76:77], 0xc0
  042c: v_sub_f32_e32 v13, v13, v18
  0430: v_sub_f32_e32 v16, v16, v19
  0434: v_sub_f32_e32 v31, v31, v18
  0438: v_sub_f32_e32 v5, v5, v19
  043c: v_add_f32_e32 v19, v14, v43
  0440: v_cmp_ne_u32_e32 vcc_lo, 0, v3
  0444: v_fma_f32 v13, s18, v13, v6
  044c: v_fma_f32 v16, s18, v16, v7
  0454: v_fma_f32 v5, s18, v5, v7
  045c: v_fma_f32 v20, s18, v31, v6
  0464: v_fma_f32 v2, 0.5, v19, s2
  046c: v_add_f32_e32 v18, s0, v13
  0470: v_add_f32_e32 v13, s1, v16
  0474: v_add_f32_e32 v5, s17, v5
  0478: v_add_f32_e32 v16, s16, v20
  047c: s_cbranch_vccz 13                                    ; -> L_04b4
  0480: v_add_nc_u32_e32 v19, -5, v3
  0484: v_cmp_lt_u32_e32 vcc_lo, 3, v19
  0488: v_mov_b32_e32 v19, 0
  048c: s_cbranch_vccnz 42                                   ; -> L_0538
  0490: s_buffer_load_dword s0, s[52:55], 28
  0498: s_waitcnt lgkmcnt(0)
  049c: s_cmp_eq_u32 s0, 0
  04a0: s_cbranch_scc1 32                                    ; -> L_0524
  04a4: v_mov_b32_e32 v19, 0
  04a8: image_load v19, v19, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  04b0: s_branch 33                                          ; -> L_0538
L_04b4:
  04b4: s_buffer_load_dwordx4 s[0:3], s[56:59], 16
  04bc: s_waitcnt lgkmcnt(0)
  04c0: s_buffer_load_dword s3, s[52:55], 28
  04c8: v_add_f32_e64 v19, s0, s1
  04d0: s_waitcnt lgkmcnt(0)
  04d4: s_cmp_eq_u32 s3, 0
  04d8: v_add_f32_e32 v19, s2, v19
  04dc: s_cbranch_scc1 12                                    ; -> L_0510
  04e0: s_load_dwordx8 s[16:23], s[76:77], 0xa0
  04e8: v_mov_b32_e32 v20, 0
  04ec: s_waitcnt lgkmcnt(0)
  04f0: image_load v21, v20, s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  04f8: image_load v20, v20, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  0500: s_waitcnt vmcnt(0)
  0504: v_max_f32_e32 v20, v21, v20
  0508: v_add_f32_e32 v19, v20, v19
  050c: s_branch 10                                          ; -> L_0538
L_0510:
  0510: s_buffer_load_dword s0, s[52:55], 24
  0518: s_waitcnt lgkmcnt(0)
  051c: v_add_f32_e32 v19, s0, v19
  0520: s_branch 5                                           ; -> L_0538
L_0524:
  0524: s_buffer_load_dword s0, s[52:55], 24
  052c: s_waitcnt lgkmcnt(0)
  0530: v_mov_b32_e32 v19, s0
  0534: s_nop 0
L_0538:
  0538: v_cmp_ne_u32_e32 vcc_lo, 0, v3
  053c: s_waitcnt vmcnt(0)
  0540: v_sub_f32_e32 v2, v2, v19
  0544: s_cbranch_vccnz 8                                    ; -> L_0568
  0548: v_add_f32_e32 v18, 0xbf933333, v18                   ; 0xbf933333=-1.15f
  0550: v_add_f32_e32 v13, 0xbf933333, v13                   ; 0xbf933333=-1.15f
  0558: v_add_f32_e32 v16, 0x3f933333, v16                   ; 0x3f933333=1.15f
  0560: v_add_f32_e32 v5, 0x3f933333, v5                     ; 0x3f933333=1.15f
L_0568:
  0568: s_buffer_load_dword s1, s[48:51], 72
  0570: v_mov_b32_e32 v19, 0
  0574: s_mov_b32 s0, exec_lo
  0578: s_waitcnt lgkmcnt(0)
  057c: v_cmpx_ge_f32_e32 s1, v18
  0580: s_cbranch_execz 20                                   ; -> L_05d4
  0584: s_buffer_load_dword s2, s[48:51], 64
  058c: v_mov_b32_e32 v19, 0
  0590: s_mov_b32 s1, exec_lo
  0594: s_waitcnt lgkmcnt(0)
  0598: v_cmpx_le_f32_e32 s2, v16
  059c: s_cbranch_execz 13                                   ; -> L_05d4
  05a0: s_buffer_load_dword s3, s[48:51], 76
  05a8: v_mov_b32_e32 v19, 0
  05ac: s_mov_b32 s2, exec_lo
  05b0: s_waitcnt lgkmcnt(0)
  05b4: v_cmpx_ge_f32_e32 s3, v13
  05b8: s_cbranch_execz 6                                    ; -> L_05d4
  05bc: s_buffer_load_dword s3, s[48:51], 68
  05c4: s_waitcnt lgkmcnt(0)
  05c8: v_cmp_le_f32_e32 vcc_lo, s3, v5
  05cc: v_cndmask_b32_e64 v19, 0, -1, vcc_lo
L_05d4:
  05d4: s_mov_b32 exec_lo, s0
  05d8: v_mov_b32_e32 v5, 0
  05dc: s_mov_b32 s0, exec_lo
  05e0: v_cmpx_eq_u32_e32 -1, v19
  05e4: v_mov_b32_e32 v19, 0
  05e8: v_mov_b32_e32 v5, 1
  05ec: ds_add_u32 v19, v5
L_05f4:
  05f4: s_mov_b32 exec_lo, s24
  05f8: s_waitcnt vmcnt(0), lgkmcnt(0)
  05fc: s_waitcnt_vscnt null, 0
  0600: s_barrier
  0604: v_mov_b32_e32 v13, 0
  0608: ds_read_b32 v13, v13
  0610: s_waitcnt lgkmcnt(0)
  0614: v_cmp_eq_u32_e32 vcc_lo, 0, v13
  0618: s_cbranch_vccnz 0x1bfb                               ; -> L_7608
  061c: v_cmp_gt_u32_e32 vcc_lo, 9, v0
  0620: v_cmp_gt_u32_e64 s0, 9, v1
  0628: s_and_b32 s0, vcc_lo, s0
  062c: s_and_saveexec_b32 s80, s0
  0630: s_cbranch_execz 0x1bf4                               ; -> L_7604
  0634: v_add_nc_u32_e32 v4, v39, v0
  0638: v_add_nc_u32_e64 v38, s91, 3
  0640: s_load_dwordx4 s[16:19], s[76:77], 0x120
  0648: v_mov_b32_e32 v13, 0
  064c: v_mov_b32_e32 v21, -1.0
  0650: v_lshlrev_b32_e32 v4, s91, v4
  0654: v_lshrrev_b32_e32 v16, v38, v9
  0658: v_lshlrev_b32_e64 v18, v38, 1
  0660: v_mov_b32_e32 v28, v13
  0664: v_mov_b32_e32 v22, v21
  0668: v_cvt_f32_u32_e32 v35, v4
  066c: v_add_nc_u32_e32 v4, v15, v1
  0670: v_cvt_f32_u32_e32 v16, v16
  0674: v_cvt_f32_u32_e32 v34, v18
  0678: v_mov_b32_e32 v20, v21
  067c: v_mov_b32_e32 v19, v21
  0680: v_lshlrev_b32_e32 v4, s91, v4
  0684: v_mov_b32_e32 v25, v21
  0688: v_mul_legacy_f32_e32 v16, v16, v34
  068c: v_mov_b32_e32 v15, v13
  0690: v_mov_b32_e32 v29, v13
  0694: v_cvt_f32_u32_e32 v33, v4
  0698: v_lshrrev_b32_e32 v4, v38, v8
  069c: v_cvt_u32_f32_e32 v16, v16
  06a0: v_mov_b32_e32 v30, v13
  06a4: v_mov_b32_e32 v31, v13
  06a8: v_cvt_f32_u32_e32 v4, v4
  06ac: v_cvt_f32_u32_e32 v18, v16
  06b0: v_mul_legacy_f32_e32 v4, v4, v34
  06b4: v_cmp_ge_f32_e32 vcc_lo, v35, v18
  06b8: v_mov_b32_e32 v18, v13
  06bc: v_cvt_u32_f32_e32 v4, v4
  06c0: v_cvt_f32_u32_e32 v4, v4
  06c4: v_cmp_ge_f32_e64 s0, v33, v4
  06cc: v_mov_b32_e32 v4, v13
  06d0: s_and_b32 s0, vcc_lo, s0
  06d4: s_and_saveexec_b32 s81, s0
  06d8: s_cbranch_execz 0x1aaf                               ; -> L_7198
  06dc: v_bfm_b32 v4, v38, 0
  06e4: v_mov_b32_e32 v13, 0
  06e8: v_mov_b32_e32 v21, -1.0
  06ec: v_add_nc_u32_e32 v11, v4, v11
  06f0: v_add_nc_u32_e32 v4, v4, v10
  06f4: v_mov_b32_e32 v31, v13
  06f8: v_mov_b32_e32 v30, v13
  06fc: v_mov_b32_e32 v29, v13
  0700: v_lshrrev_b32_e32 v10, v38, v11
  0704: v_lshrrev_b32_e32 v4, v38, v4
  0708: v_mov_b32_e32 v28, v13
  070c: v_mov_b32_e32 v25, v21
  0710: v_mov_b32_e32 v15, v13
  0714: v_cvt_f32_u32_e32 v11, v10
  0718: v_cvt_f32_u32_e32 v4, v4
  071c: v_mov_b32_e32 v19, v21
  0720: v_mov_b32_e32 v20, v21
  0724: v_mov_b32_e32 v22, v21
  0728: v_mul_legacy_f32_e32 v10, v11, v34
  072c: v_mul_legacy_f32_e32 v4, v4, v34
  0730: v_mov_b32_e32 v18, v13
  0734: v_cvt_u32_f32_e32 v10, v10
  0738: v_cvt_u32_f32_e32 v4, v4
  073c: v_cvt_f32_u32_e32 v10, v10
  0740: v_cvt_f32_u32_e32 v4, v4
  0744: v_cmp_le_f32_e64 s0, v35, v10
  074c: v_cmp_le_f32_e32 vcc_lo, v33, v4
  0750: v_mov_b32_e32 v4, v13
  0754: s_and_b32 s0, s0, vcc_lo
  0758: s_and_saveexec_b32 s82, s0
  075c: s_cbranch_execz 0x1a8e                               ; -> L_7198
  0760: s_buffer_load_dword s1, s[52:55], 4
  0768: s_waitcnt lgkmcnt(0)
  076c: s_buffer_load_dwordx4 s[64:67], s[16:19], 0xc0
  0774: v_cvt_f32_u32_e32 v4, v9
  0778: v_cvt_f32_u32_e32 v8, v8
  077c: v_add_nc_u32_e32 v15, -1, v3
  0780: v_cmp_eq_u32_e64 s0, 0xffff, v17
  078c: v_add_f32_e64 v10, v14, v43 div:2
  0794: v_sub_f32_e32 v4, v35, v4
  0798: v_sub_f32_e32 v9, v33, v8
  079c: v_cmp_lt_u32_e32 vcc_lo, 3, v15
  07a0: v_readfirstlane_b32 s92, v10
  07a4: s_or_b32 s0, vcc_lo, s0
  07a8: v_cmp_eq_u32_e32 vcc_lo, 0, v3
  07ac: v_fma_f32 v8, s1, v4, v6
  07b4: v_fma_f32 v9, s1, v9, v7
  07bc: v_cndmask_b32_e64 v16, 0, 1.0, vcc_lo
  07c4: v_mul_legacy_f32_e32 v18, s1, v4
  07c8: s_and_b32 vcc_lo, exec_lo, s0
  07cc: s_waitcnt lgkmcnt(0)
  07d0: v_subrev_f32_e32 v11, s64, v8
  07d4: v_subrev_f32_e32 v10, s65, v9
  07d8: s_cbranch_vccnz 73                                   ; -> L_0900
  07dc: s_load_dwordx4 s[0:3], s[76:77], 32
  07e4: v_readfirstlane_b32 s8, v17
  07e8: v_ashrrev_i32_e32 v16, 31, v15
  07ec: s_lshl_b32 s8, s8, 4
  07f0: v_lshlrev_b64 v[15:16], 2, v[15:16]
  07f8: s_waitcnt lgkmcnt(0)
  07fc: s_buffer_load_dwordx4 s[0:3], s[0:3], s8
  0804: s_waitcnt lgkmcnt(0)
  0808: v_subrev_f32_e32 v13, s0, v8
  080c: v_subrev_f32_e32 v17, s1, v9
  0810: s_getpc_b64 s[0:1]
  0814: s_add_u32 s0, s0, 0x76e4
  081c: s_addc_u32 s1, s1, 0
  0820: v_add_co_u32 v4, vcc_lo, v15, s0
  0828: v_add_co_ci_u32_e32 v15, vcc_lo, s1, v16, vcc_lo
  082c: v_mul_legacy_f32_e32 v19, s2, v13
  0830: v_fma_f32 v30, -s2, v13, 1.0
  0838: v_readfirstlane_b32 s8, v4
  083c: v_ashrrev_i32_e32 v4, 31, v3
  0840: v_readfirstlane_b32 s9, v15
  0844: v_fma_f32 v13, -s3, v17, 1.0
  084c: v_mul_legacy_f32_e32 v22, s3, v17
  0850: v_lshlrev_b64 v[15:16], 2, v[3:4]
  0858: s_load_dword s10, s[8:9], null
  0860: v_add_co_u32 v4, vcc_lo, v15, s0
  0868: v_add_co_ci_u32_e32 v15, vcc_lo, s1, v16, vcc_lo
  086c: s_mov_b32 null, 0
  0870: v_readfirstlane_b32 s8, v4
  0874: v_readfirstlane_b32 s9, v15
  0878: v_add_nc_u32_e32 v15, 1, v3
  087c: s_load_dword s11, s[8:9], null
  0884: v_ashrrev_i32_e32 v16, 31, v15
  0888: v_lshlrev_b64 v[15:16], 2, v[15:16]
  0890: v_add_co_u32 v4, vcc_lo, v15, s0
  0898: v_add_co_ci_u32_e32 v15, vcc_lo, s1, v16, vcc_lo
  089c: s_mov_b32 null, 0
  08a0: v_readfirstlane_b32 s8, v4
  08a4: v_readfirstlane_b32 s9, v15
  08a8: v_add_nc_u32_e32 v15, 2, v3
  08ac: s_load_dword s8, s[8:9], null
  08b4: v_ashrrev_i32_e32 v16, 31, v15
  08b8: v_lshlrev_b64 v[15:16], 2, v[15:16]
  08c0: v_add_co_u32 v4, vcc_lo, v15, s0
  08c8: v_add_co_ci_u32_e32 v15, vcc_lo, s1, v16, vcc_lo
  08cc: v_readfirstlane_b32 s0, v4
  08d0: v_readfirstlane_b32 s1, v15
  08d4: v_mul_legacy_f32_e32 v15, v13, v19
  08d8: s_waitcnt lgkmcnt(0)
  08dc: v_mul_legacy_f32_e32 v13, s10, v13
  08e0: s_load_dword s0, s[0:1], null
  08e8: v_mul_legacy_f32_e32 v16, s11, v15
  08ec: v_mul_legacy_f32_e32 v15, s8, v19
  08f0: v_fmac_f32_e32 v16, v13, v30
  08f4: s_waitcnt lgkmcnt(0)
  08f8: v_fmac_f32_e32 v15, s0, v30
  08fc: v_fmac_f32_e32 v16, v15, v22
L_0900:
  0900: v_sub_f32_e32 v17, 1.0, v16
  0904: v_cmp_eq_u32_e32 vcc_lo, 0, v23
  0908: v_mov_b32_e32 v4, s92
  090c: s_cbranch_vccnz 0x19e                                ; -> L_0f88
  0910: v_sub_f32_e32 v4, s90, v6
  0914: v_subrev_f32_e32 v13, s89, v7
  0918: v_cvt_f32_u32_e32 v15, v32
  091c: v_cvt_f32_u32_e32 v19, v27
  0920: v_subrev_f32_e32 v20, s89, v9
  0924: v_rcp_f32_e32 v4, v4
  0928: s_movk_i32 s0, 0x92
  092c: v_rcp_iflag_f32_e32 v22, v15
  0930: v_rcp_iflag_f32_e32 v31, v19
  0934: s_mov_b32 s1, 0xc00000
  093c: v_rcp_f32_e32 v13, v13
  0940: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0948: s_mov_b32 s3, 0
  094c: s_mov_b32 s20, exec_lo
  0950: s_mov_b32 s21, exec_lo
  0954: v_mul_legacy_f32_e32 v38, v18, v4
  0958: v_mul_legacy_f32_e32 v39, v20, v13
  095c: v_mov_b32_e32 v4, v38
  0960: v_lshlrev_b32_e32 v20, 5, v23
  0964: v_mov_b32_e32 v13, v39
  0968: v_fmac_f32_e32 v4, 0xbeff0000, v22                   ; 0xbeff0000=-0.4980469f
  0970: v_fmac_f32_e32 v13, 0xbeff0000, v31                  ; 0xbeff0000=-0.4980469f
  0978: v_fract_f32_e32 v22, v4
  097c: v_fract_f32_e32 v25, v13
  0980: v_mul_legacy_f32_e32 v4, v22, v15
  0984: v_mul_legacy_f32_e32 v13, v25, v19
  0988: v_floor_f32_e32 v29, v4
  098c: v_mul_legacy_f32_e32 v4, s92, v16
  0990: v_floor_f32_e32 v30, v13
  0994: v_sub_f32_e32 v13, v14, v43
  0998: v_fma_f32 v42, v22, v15, -v29
  09a0: v_fma_f32 v21, v25, v19, -v30
L_09a8:
  09a8: v_readfirstlane_b32 s8, v20
  09ac: v_cmpx_eq_u32_e32 s8, v20
  09b0: s_load_dwordx8 s[8:15], s[6:7], s8
  09b8: s_waitcnt lgkmcnt(0)
  09bc: s_nop 0
  09c0: s_nop 0
  09c4: s_nop 0
  09c8: image_gather4_lz v[33:36], v[38:39], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  09d0: s_andn2_wrexec_b32 s21, s21
  09d4: s_cbranch_execnz -12                                 ; -> L_09a8
  09d8: s_mov_b32 exec_lo, s20
  09dc: s_waitcnt vmcnt(0)
  09e0: v_sub_f32_e32 v30, v33, v36
  09e4: v_sub_f32_e32 v22, v34, v35
  09e8: v_cmp_eq_u32_e64 vcc_lo, 0xfffff, s96
  09f4: v_fma_f32 v20, v30, v21, v36
  09fc: v_fma_f32 v19, v22, v21, v35
  0a04: v_sub_f32_e32 v19, v19, v20
  0a08: v_fmac_f32_e32 v20, v19, v42
  0a0c: v_fma_f32 v13, v20, v13, v43
  0a14: s_cbranch_vccnz 0x15b                                ; -> L_0f84
  0a18: v_cvt_f32_i32_e32 v19, v27
  0a1c: v_cvt_f32_i32_e32 v15, v32
  0a20: v_add_f32_e32 v20, -0.5, v39
  0a24: v_rcp_iflag_f32_e32 v19, v19
  0a28: v_rcp_iflag_f32_e32 v22, v15
  0a2c: v_add_f32_e32 v15, -0.5, v38
  0a30: v_add_f32_e64 v20, |v20|, |v20|
  0a38: v_add_f32_e64 v15, |v15|, |v15|
  0a40: v_sub_f32_e32 v25, 1.0, v19
  0a44: v_sub_f32_e32 v22, 1.0, v22
  0a48: v_cmp_gt_f32_e64 s0, v20, v25
  0a50: v_cmp_gt_f32_e32 vcc_lo, v15, v22
  0a54: s_or_b32 s0, vcc_lo, s0
  0a58: s_and_saveexec_b32 s20, s0
  0a5c: s_cbranch_execz 0x148                                ; -> L_0f80
  0a60: s_load_dwordx4 s[12:15], s[76:77], 96
  0a68: s_mov_b32 s1, s96
  0a6c: s_lshl_b32 s1, s96, 5
  0a70: v_lshlrev_b32_e32 v19, 5, v23
  0a74: s_or_b32 s2, s1, 8
  0a78: s_or_b32 s1, s1, 24
  0a7c: v_sub_f32_e32 v42, v15, v22
  0a80: v_sub_f32_e32 v15, v20, v25
  0a84: v_cvt_f32_i32_e32 v25, v27
  0a88: v_cvt_f32_i32_e32 v23, v32
  0a8c: v_cmp_lt_f32_e32 vcc_lo, 0.5, v39
  0a90: v_cmp_lt_f32_e64 s0, 0.5, v38
  0a98: v_add_f32_e32 v20, v13, v13
  0a9c: v_mul_legacy_f32_e32 v30, 0.5, v25
  0aa0: v_mul_legacy_f32_e32 v27, 0.5, v23
  0aa4: v_rcp_iflag_f32_e32 v29, v23
  0aa8: v_fma_f32 v23, v38, v23, -0.5
  0ab0: v_rcp_iflag_f32_e32 v31, v25
  0ab4: v_fma_f32 v25, v39, v25, -0.5
  0abc: v_mad_legacy_f32 v47, -v27, v42, 1.0 clamp
  0ac4: s_waitcnt lgkmcnt(0)
  0ac8: s_buffer_load_dwordx4 s[8:11], s[12:15], s2
  0ad0: s_buffer_load_dwordx2 s[2:3], s[12:15], s1
  0ad8: v_mul_legacy_f32_e64 v33, v27, v42 clamp
  0ae0: v_mul_legacy_f32_e64 v34, v30, v15 clamp
  0ae8: v_mad_legacy_f32 v35, -v30, v15, 1.0 clamp
  0af0: v_cndmask_b32_e64 v32, 0x40200000, -0.5, s0          ; 0x40200000=2.5f
  0afc: v_floor_f32_e32 v23, v23
  0b00: v_cndmask_b32_e64 v36, 0x40200000, -0.5, vcc_lo      ; 0x40200000=2.5f
  0b0c: v_floor_f32_e32 v25, v25
  0b10: v_mul_legacy_f32_e32 v30, v35, v33
  0b14: v_mul_legacy_f32_e32 v15, v34, v33
  0b18: v_mul_legacy_f32_e32 v27, v47, v34
  0b1c: v_add_f32_e32 v23, v32, v23
  0b20: v_mul_legacy_f32_e32 v13, v47, v13
  0b24: v_add_f32_e32 v25, v36, v25
  0b28: s_mov_b32 s21, exec_lo
  0b2c: v_mul_legacy_f32_e32 v22, v23, v29
  0b30: v_mul_legacy_f32_e32 v13, v13, v35
  0b34: v_mul_legacy_f32_e32 v23, v25, v31
  0b38: s_waitcnt lgkmcnt(0)
  0b3c: v_mov_b32_e32 v33, s10
  0b40: v_mov_b32_e32 v34, s11
  0b44: v_mov_b32_e32 v32, s8
  0b48: v_cndmask_b32_e32 v33, s2, v33, vcc_lo
  0b4c: v_cndmask_b32_e32 v34, s3, v34, vcc_lo
  0b50: v_cndmask_b32_e32 v29, s9, v32, vcc_lo
  0b54: v_cndmask_b32_e64 v25, v33, v34, s0
  0b5c: v_cmpx_lt_f32_e32 0, v30
  0b60: s_cbranch_execz 93                                   ; -> L_0cd8
  0b64: s_load_dwordx4 s[0:3], s[76:77], 96
  0b6c: s_mov_b32 s8, s96
  0b70: s_lshl_b32 s8, s96, 5
  0b74: v_cmp_lt_f32_e32 vcc_lo, 0.5, v38
  0b78: s_mov_b32 s22, exec_lo
  0b7c: s_waitcnt lgkmcnt(0)
  0b80: s_buffer_load_dwordx2 s[0:1], s[0:3], s8
  0b88: s_waitcnt lgkmcnt(0)
  0b8c: v_mov_b32_e32 v31, s1
  0b90: v_cndmask_b32_e32 v34, s0, v31, vcc_lo
  0b94: v_cmpx_eq_u32_e32 -1, v34
  0b98: s_cbranch_execz 1                                    ; -> L_0ba0
  0b9c: s_branch 48                                          ; -> L_0c60
L_0ba0:
  0ba0: s_andn2_b32 exec_lo, s22, exec_lo
  0ba4: s_cbranch_execz 76                                   ; -> L_0cd8
  0ba8: buffer_load_dword v28, v34, s[60:63], 0 idxen offset:4
  0bb0: buffer_load_dwordx3 v[31:33], v34, s[60:63], 0 idxen offset:16
  0bb8: buffer_load_dwordx3 v[34:36], v34, s[60:63], 0 idxen offset:28
  0bc0: s_movk_i32 s0, 0x92
  0bc4: s_mov_b32 s1, 0xc00000
  0bcc: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0bd4: s_mov_b32 s3, 0
  0bd8: s_mov_b32 s23, exec_lo
  0bdc: s_mov_b32 s24, exec_lo
  0be0: s_waitcnt vmcnt(2)
  0be4: v_lshlrev_b32_e32 v28, 5, v28
  0be8: s_waitcnt vmcnt(1)
  0bec: v_sub_f32_e32 v37, v8, v31
  0bf0: s_waitcnt vmcnt(0)
  0bf4: v_sub_f32_e32 v31, v34, v31
  0bf8: v_sub_f32_e32 v32, v32, v35
  0bfc: v_sub_f32_e32 v34, v9, v35
  0c00: v_rcp_f32_e32 v31, v31
  0c04: v_rcp_f32_e32 v32, v32
  0c08: v_mul_legacy_f32_e32 v31, v37, v31
  0c0c: v_mul_legacy_f32_e32 v32, v34, v32
L_0c10:
  0c10: v_readfirstlane_b32 s8, v28
  0c14: v_cmpx_eq_u32_e32 s8, v28
  0c18: s_load_dwordx8 s[8:15], s[6:7], s8
  0c20: s_waitcnt lgkmcnt(0)
  0c24: s_nop 0
  0c28: s_nop 0
  0c2c: s_nop 0
  0c30: image_sample_lz v34, v[31:32], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0c38: s_andn2_wrexec_b32 s24, s24
  0c3c: s_cbranch_execnz -12                                 ; -> L_0c10
  0c40: s_mov_b32 exec_lo, s23
  0c44: v_sub_f32_e32 v28, v36, v33
  0c48: s_waitcnt vmcnt(0)
  0c4c: v_fma_f32 v28, v34, v28, v33
  0c54: v_fmac_f32_e32 v13, v28, v30
  0c58: s_branch 31                                          ; -> L_0cd8
  0c5c: s_nop 0
L_0c60:
  0c60: s_movk_i32 s0, 0x92
  0c64: s_mov_b32 s1, 0xc00000
  0c6c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0c74: s_mov_b32 s3, 0
  0c78: s_mov_b32 s23, exec_lo
  0c7c: s_mov_b32 s24, exec_lo
L_0c80:
  0c80: v_readfirstlane_b32 s8, v19
  0c84: v_cmpx_eq_u32_e32 s8, v19
  0c88: s_load_dwordx8 s[8:15], s[6:7], s8
  0c90: s_waitcnt lgkmcnt(0)
  0c94: s_nop 0
  0c98: s_nop 0
  0c9c: s_nop 0
  0ca0: image_sample_lz v31, [v22,v39], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0cac: s_andn2_wrexec_b32 s24, s24
  0cb0: s_cbranch_execnz -13                                 ; -> L_0c80
  0cb4: s_mov_b32 exec_lo, s23
  0cb8: v_sub_f32_e32 v34, v14, v43
  0cbc: v_sub_f32_e32 v32, v20, v43
  0cc0: s_waitcnt vmcnt(0)
  0cc4: v_fmac_f32_e64 v32, -v31, v34
  0ccc: v_fmac_f32_e32 v13, v32, v30
  0cd0: s_branch 0x1c81                                      ; -> L_7ed8
  0cd4: s_nop 0
L_0cd8:
  0cd8: s_mov_b32 exec_lo, s21
  0cdc: s_mov_b32 s21, exec_lo
  0ce0: v_cmpx_lt_f32_e32 0, v27
  0ce4: s_cbranch_execz 82                                   ; -> L_0e30
  0ce8: s_mov_b32 s22, exec_lo
  0cec: v_cmpx_eq_u32_e32 -1, v29
  0cf0: s_cbranch_execz 1                                    ; -> L_0cf8
  0cf4: s_branch 48                                          ; -> L_0db8
L_0cf8:
  0cf8: s_andn2_b32 exec_lo, s22, exec_lo
  0cfc: s_cbranch_execz 76                                   ; -> L_0e30
  0d00: buffer_load_dword v21, v29, s[60:63], 0 idxen offset:4
  0d08: buffer_load_dwordx3 v[30:32], v29, s[60:63], 0 idxen offset:16
  0d10: buffer_load_dwordx3 v[33:35], v29, s[60:63], 0 idxen offset:28
  0d18: s_movk_i32 s0, 0x92
  0d1c: s_mov_b32 s1, 0xc00000
  0d24: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0d2c: s_mov_b32 s3, 0
  0d30: s_mov_b32 s23, exec_lo
  0d34: s_mov_b32 s24, exec_lo
  0d38: s_waitcnt vmcnt(2)
  0d3c: v_lshlrev_b32_e32 v21, 5, v21
  0d40: s_waitcnt vmcnt(1)
  0d44: v_sub_f32_e32 v28, v8, v30
  0d48: s_waitcnt vmcnt(0)
  0d4c: v_sub_f32_e32 v29, v33, v30
  0d50: v_sub_f32_e32 v30, v31, v34
  0d54: v_sub_f32_e32 v31, v9, v34
  0d58: v_rcp_f32_e32 v29, v29
  0d5c: v_rcp_f32_e32 v30, v30
  0d60: v_mul_legacy_f32_e32 v28, v28, v29
  0d64: v_mul_legacy_f32_e32 v29, v31, v30
L_0d68:
  0d68: v_readfirstlane_b32 s8, v21
  0d6c: v_cmpx_eq_u32_e32 s8, v21
  0d70: s_load_dwordx8 s[8:15], s[6:7], s8
  0d78: s_waitcnt lgkmcnt(0)
  0d7c: s_nop 0
  0d80: s_nop 0
  0d84: s_nop 0
  0d88: image_sample_lz v30, v[28:29], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0d90: s_andn2_wrexec_b32 s24, s24
  0d94: s_cbranch_execnz -12                                 ; -> L_0d68
  0d98: s_mov_b32 exec_lo, s23
  0d9c: v_sub_f32_e32 v21, v35, v32
  0da0: s_waitcnt vmcnt(0)
  0da4: v_fma_f32 v30, v30, v21, v32
  0dac: v_fmac_f32_e32 v13, v30, v27
  0db0: s_branch 31                                          ; -> L_0e30
  0db4: s_nop 0
L_0db8:
  0db8: s_movk_i32 s0, 0x92
  0dbc: s_mov_b32 s1, 0xc00000
  0dc4: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0dcc: s_mov_b32 s3, 0
  0dd0: s_mov_b32 s23, exec_lo
  0dd4: s_mov_b32 s24, exec_lo
L_0dd8:
  0dd8: v_readfirstlane_b32 s8, v19
  0ddc: v_cmpx_eq_u32_e32 s8, v19
  0de0: s_load_dwordx8 s[8:15], s[6:7], s8
  0de8: s_waitcnt lgkmcnt(0)
  0dec: s_nop 0
  0df0: s_nop 0
  0df4: s_nop 0
  0df8: image_sample_lz v28, [v38,v23], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0e04: s_andn2_wrexec_b32 s24, s24
  0e08: s_cbranch_execnz -13                                 ; -> L_0dd8
  0e0c: s_mov_b32 exec_lo, s23
  0e10: v_sub_f32_e32 v21, v14, v43
  0e14: v_sub_f32_e32 v30, v20, v43
  0e18: s_waitcnt vmcnt(0)
  0e1c: v_fmac_f32_e64 v30, -v28, v21
  0e24: v_fmac_f32_e32 v13, v30, v27
  0e28: s_branch 0x1c2d                                      ; -> L_7ee0
  0e2c: s_nop 0
L_0e30:
  0e30: s_mov_b32 exec_lo, s21
  0e34: s_mov_b32 s21, exec_lo
  0e38: v_cmpx_lt_f32_e32 0, v15
  0e3c: s_cbranch_execz 80                                   ; -> L_0f80
  0e40: s_mov_b32 s22, exec_lo
  0e44: v_cmpx_eq_u32_e32 -1, v25
  0e48: s_cbranch_execz 1                                    ; -> L_0e50
  0e4c: s_branch 48                                          ; -> L_0f10
L_0e50:
  0e50: s_andn2_b32 exec_lo, s22, exec_lo
  0e54: s_cbranch_execz 74                                   ; -> L_0f80
  0e58: buffer_load_dword v12, v25, s[60:63], 0 idxen offset:4
  0e60: buffer_load_dwordx3 v[19:21], v25, s[60:63], 0 idxen offset:16
  0e68: buffer_load_dwordx3 v[30:32], v25, s[60:63], 0 idxen offset:28
  0e70: s_movk_i32 s0, 0x92
  0e74: s_mov_b32 s1, 0xc00000
  0e7c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0e84: s_mov_b32 s3, 0
  0e88: s_mov_b32 s23, exec_lo
  0e8c: s_mov_b32 s24, exec_lo
  0e90: s_waitcnt vmcnt(2)
  0e94: v_lshlrev_b32_e32 v12, 5, v12
  0e98: s_waitcnt vmcnt(1)
  0e9c: v_sub_f32_e32 v14, v8, v19
  0ea0: s_waitcnt vmcnt(0)
  0ea4: v_sub_f32_e32 v19, v30, v19
  0ea8: v_sub_f32_e32 v20, v20, v31
  0eac: v_sub_f32_e32 v22, v9, v31
  0eb0: v_rcp_f32_e32 v19, v19
  0eb4: v_rcp_f32_e32 v20, v20
  0eb8: v_mul_legacy_f32_e32 v27, v14, v19
  0ebc: v_mul_legacy_f32_e32 v28, v22, v20
L_0ec0:
  0ec0: v_readfirstlane_b32 s8, v12
  0ec4: v_cmpx_eq_u32_e32 s8, v12
  0ec8: s_load_dwordx8 s[8:15], s[6:7], s8
  0ed0: s_waitcnt lgkmcnt(0)
  0ed4: s_nop 0
  0ed8: s_nop 0
  0edc: s_nop 0
  0ee0: image_sample_lz v20, v[27:28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0ee8: s_andn2_wrexec_b32 s24, s24
  0eec: s_cbranch_execnz -12                                 ; -> L_0ec0
  0ef0: s_mov_b32 exec_lo, s23
  0ef4: v_sub_f32_e32 v19, v32, v21
  0ef8: s_waitcnt vmcnt(0)
  0efc: v_fma_f32 v12, v20, v19, v21
  0f04: v_fmac_f32_e32 v13, v12, v15
  0f08: s_branch 29                                          ; -> L_0f80
  0f0c: s_nop 0
L_0f10:
  0f10: s_movk_i32 s0, 0x92
  0f14: s_mov_b32 s1, 0xc00000
  0f1c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0f24: s_mov_b32 s3, 0
  0f28: s_mov_b32 s23, exec_lo
  0f2c: s_mov_b32 s24, exec_lo
L_0f30:
  0f30: v_readfirstlane_b32 s8, v19
  0f34: v_cmpx_eq_u32_e32 s8, v19
  0f38: s_load_dwordx8 s[8:15], s[6:7], s8
  0f40: s_waitcnt lgkmcnt(0)
  0f44: s_nop 0
  0f48: s_nop 0
  0f4c: s_nop 0
  0f50: image_sample_lz v21, v[22:23], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0f58: s_andn2_wrexec_b32 s24, s24
  0f5c: s_cbranch_execnz -12                                 ; -> L_0f30
  0f60: s_mov_b32 exec_lo, s23
  0f64: v_sub_f32_e32 v14, v14, v43
  0f68: v_sub_f32_e32 v12, v20, v43
  0f6c: s_waitcnt vmcnt(0)
  0f70: v_fmac_f32_e64 v12, -v21, v14
  0f78: v_fmac_f32_e32 v13, v12, v15
  0f7c: s_branch 0x1bda                                      ; -> L_7ee8
L_0f80:
  0f80: s_mov_b32 exec_lo, s20
L_0f84:
  0f84: v_fmac_f32_e32 v4, v13, v17
L_0f88:
  0f88: v_mov_b32_e32 v23, 1.0
  0f8c: v_mov_b32_e32 v12, 0x3dcccccd                        ; 0x3dcccccd=0.1f
  0f94: v_mov_b32_e32 v14, 0
  0f98: v_cmp_eq_u32_e32 vcc_lo, 0, v26
  0f9c: v_mov_b32_e32 v15, v23
  0fa0: s_cbranch_vccnz 0x149                                ; -> L_14c8
  0fa4: v_sub_f32_e32 v12, s90, v6
  0fa8: v_subrev_f32_e32 v13, s89, v9
  0fac: v_lshlrev_b32_e32 v21, 5, v26
  0fb0: s_movk_i32 s0, 0x92
  0fb4: s_mov_b32 s1, 0xc00000
  0fbc: v_rcp_f32_e32 v12, v12
  0fc0: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0fc8: s_mov_b32 s3, 0
  0fcc: s_mov_b32 s20, exec_lo
  0fd0: s_mov_b32 s21, exec_lo
  0fd4: v_mul_legacy_f32_e32 v19, v18, v12
  0fd8: v_subrev_f32_e32 v12, s89, v7
  0fdc: v_rcp_f32_e32 v12, v12
  0fe0: v_mul_legacy_f32_e32 v20, v13, v12
  0fe4: s_nop 0
L_0fe8:
  0fe8: v_readfirstlane_b32 s8, v21
  0fec: v_cmpx_eq_u32_e32 s8, v21
  0ff0: s_load_dwordx8 s[8:15], s[6:7], s8
  0ff8: s_waitcnt lgkmcnt(0)
  0ffc: s_nop 0
  1000: s_nop 0
  1004: s_nop 0
  1008: image_sample_lz v[12:15], v[19:20], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  1010: s_andn2_wrexec_b32 s21, s21
  1014: s_cbranch_execnz -12                                 ; -> L_0fe8
  1018: s_mov_b32 exec_lo, s20
  101c: v_cmp_eq_u32_e64 vcc_lo, 0xfffff, s96
  1028: s_cbranch_vccnz 0x125                                ; -> L_14c0
  102c: s_mov_b32 s1, exec_lo
  1030: s_mov_b32 s2, exec_lo
  1034: s_nop 0
L_1038:
  1038: v_readfirstlane_b32 s0, v21
  103c: v_cmpx_eq_u32_e32 s0, v21
  1040: s_load_dwordx8 s[8:15], s[6:7], s0
  1048: s_waitcnt lgkmcnt(0)
  104c: s_lshr_b32 s0, s9, 30
  1050: s_andn2_wrexec_b32 s2, s2
  1054: s_cbranch_execnz -8                                  ; -> L_1038
  1058: s_mov_b32 exec_lo, s1
  105c: s_mov_b32 s1, exec_lo
  1060: s_mov_b32 s2, exec_lo
  1064: s_nop 0
L_1068:
  1068: v_readfirstlane_b32 s3, v21
  106c: v_cmpx_eq_u32_e32 s3, v21
  1070: s_load_dwordx8 s[8:15], s[6:7], s3
  1078: s_waitcnt lgkmcnt(0)
  107c: s_lshl_b32 s3, s10, 2
  1080: s_andn2_wrexec_b32 s2, s2
  1084: s_cbranch_execnz -8                                  ; -> L_1068
  1088: s_mov_b32 exec_lo, s1
  108c: s_or_b32 s0, s0, s3
  1090: s_mov_b32 s1, exec_lo
  1094: s_and_b32 s0, s0, 0xffff
  109c: s_mov_b32 s2, exec_lo
  10a0: s_add_i32 s0, s0, 1
  10a4: s_nop 0
L_10a8:
  10a8: v_readfirstlane_b32 s3, v21
  10ac: v_cmpx_eq_u32_e32 s3, v21
  10b0: s_load_dwordx8 s[8:15], s[6:7], s3
  10b8: s_waitcnt lgkmcnt(0)
  10bc: s_bfe_u32 s3, s10, 0x10000e
  10c4: s_andn2_wrexec_b32 s2, s2
  10c8: s_cbranch_execnz -9                                  ; -> L_10a8
  10cc: s_mov_b32 exec_lo, s1
  10d0: s_add_i32 s1, s3, 1
  10d4: s_mov_b32 s2, exec_lo
  10d8: s_mov_b32 s3, exec_lo
  10dc: s_nop 0
L_10e0:
  10e0: v_readfirstlane_b32 s8, v21
  10e4: v_cmpx_eq_u32_e32 s8, v21
  10e8: s_load_dwordx8 s[8:15], s[6:7], s8
  10f0: s_waitcnt lgkmcnt(0)
  10f4: s_bfe_u32 s8, s11, 0x4000c
  10fc: s_andn2_wrexec_b32 s3, s3
  1100: s_cbranch_execnz -9                                  ; -> L_10e0
  1104: s_mov_b32 exec_lo, s2
  1108: s_lshr_b32 s0, s0, s8
  110c: s_lshr_b32 s1, s1, s8
  1110: v_cvt_f32_i32_e32 v21, s0
  1114: v_cvt_f32_i32_e32 v22, s1
  1118: v_cvt_i32_f32_e32 v21, v21
  111c: v_cvt_i32_f32_e32 v22, v22
  1120: v_cvt_f32_i32_e32 v23, v21
  1124: v_cvt_f32_i32_e32 v25, v22
  1128: v_rcp_iflag_f32_e32 v27, v23
  112c: v_rcp_iflag_f32_e32 v28, v25
  1130: v_add_f32_e32 v23, -0.5, v19
  1134: v_add_f32_e32 v25, -0.5, v20
  1138: v_add_f32_e64 v23, |v23|, |v23|
  1140: v_add_f32_e64 v26, |v25|, |v25|
  1148: v_sub_f32_e32 v25, 1.0, v27
  114c: v_sub_f32_e32 v27, 1.0, v28
  1150: v_cmp_gt_f32_e32 vcc_lo, v23, v25
  1154: v_cmp_gt_f32_e64 s0, v26, v27
  115c: s_or_b32 s0, vcc_lo, s0
  1160: s_and_saveexec_b32 s20, s0
  1164: s_cbranch_execz 0xd5                                 ; -> L_14bc
  1168: s_load_dwordx4 s[0:3], s[76:77], 96
  1170: s_mov_b32 s8, s96
  1174: s_lshl_b32 s8, s96, 5
  1178: v_cmp_lt_f32_e32 vcc_lo, 0.5, v19
  117c: v_cvt_f32_i32_e64 v19, v22 div:2
  1184: v_cvt_f32_i32_e64 v21, v21 div:2
  118c: v_sub_f32_e32 v22, v23, v25
  1190: s_mov_b32 s21, exec_lo
  1194: v_mul_legacy_f32_e64 v21, v21, v22 clamp
  119c: s_waitcnt lgkmcnt(0)
  11a0: s_buffer_load_dwordx8 s[8:15], s[0:3], s8
  11a8: s_mov_b32 null, 0
  11ac: v_cmp_lt_f32_e64 s0, 0.5, v20
  11b4: v_sub_f32_e32 v20, v26, v27
  11b8: v_mul_legacy_f32_e64 v19, v19, v20 clamp
  11c0: s_waitcnt lgkmcnt(0)
  11c4: v_mov_b32_e32 v25, s9
  11c8: v_mov_b32_e32 v23, s10
  11cc: v_mov_b32_e32 v20, s12
  11d0: v_cndmask_b32_e32 v25, s8, v25, vcc_lo
  11d4: v_cndmask_b32_e64 v22, s11, v23, s0
  11dc: v_mov_b32_e32 v23, s13
  11e0: v_cndmask_b32_e64 v20, s14, v20, s0
  11e8: v_cmp_ne_u32_e64 s2, -1, v25
  11f0: v_cmp_ne_u32_e64 s1, -1, v22
  11f8: v_cndmask_b32_e64 v21, 0, v21, s2
  1200: v_cndmask_b32_e64 v26, 0, v19, s1
  1208: v_cndmask_b32_e64 v19, s15, v23, s0
  1210: v_sub_f32_e32 v27, 1.0, v21
  1214: v_sub_f32_e32 v30, 1.0, v26
  1218: v_cndmask_b32_e32 v19, v20, v19, vcc_lo
  121c: v_max_i32_e32 v20, v25, v22
  1220: v_mul_legacy_f32_e32 v37, v26, v21
  1224: v_mul_legacy_f32_e32 v28, v30, v27
  1228: v_cmp_eq_u32_e32 vcc_lo, -1, v19
  122c: v_mul_legacy_f32_e32 v23, v30, v21
  1230: v_mul_legacy_f32_e32 v21, v27, v26
  1234: s_waitcnt vmcnt(0)
  1238: v_mul_legacy_f32_e32 v38, v28, v15
  123c: v_cndmask_b32_e32 v20, v19, v20, vcc_lo
  1240: v_mul_legacy_f32_e32 v14, v28, v14
  1244: v_mul_legacy_f32_e32 v36, v28, v13
  1248: v_mul_legacy_f32_e32 v12, v28, v12
  124c: v_cmpx_lt_f32_e32 0, v23
  1250: s_cbranch_execz 47                                   ; -> L_1310
  1254: s_nop 0
  1258: s_nop 0
  125c: s_nop 0
  1260: buffer_load_dwordx2 v[26:27], v25, s[60:63], 0 idxen offset:16
  1268: buffer_load_dwordx2 v[33:34], v25, s[60:63], 0 idxen offset:28
  1270: buffer_load_dword v30, v25, s[60:63], 0 idxen offset:52
  1278: s_movk_i32 s0, 0x92
  127c: s_mov_b32 s1, 0xc00000
  1284: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  128c: s_mov_b32 s3, 0
  1290: s_mov_b32 s22, exec_lo
  1294: s_mov_b32 s23, exec_lo
  1298: s_waitcnt vmcnt(2)
  129c: v_sub_f32_e32 v25, v8, v26
  12a0: s_waitcnt vmcnt(1)
  12a4: v_sub_f32_e32 v26, v33, v26
  12a8: v_sub_f32_e32 v27, v27, v34
  12ac: v_rcp_f32_e32 v26, v26
  12b0: v_rcp_f32_e32 v27, v27
  12b4: v_mul_legacy_f32_e32 v25, v25, v26
  12b8: v_sub_f32_e32 v26, v9, v34
  12bc: v_mul_legacy_f32_e32 v26, v26, v27
  12c0: s_waitcnt vmcnt(0)
  12c4: v_lshlrev_b32_e32 v27, 5, v30
L_12c8:
  12c8: v_readfirstlane_b32 s8, v27
  12cc: v_cmpx_eq_u32_e32 s8, v27
  12d0: s_load_dwordx8 s[8:15], s[6:7], s8
  12d8: s_waitcnt lgkmcnt(0)
  12dc: s_nop 0
  12e0: s_nop 0
  12e4: s_nop 0
  12e8: image_sample_lz v[30:33], v[25:26], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  12f0: s_andn2_wrexec_b32 s23, s23
  12f4: s_cbranch_execnz -12                                 ; -> L_12c8
  12f8: s_mov_b32 exec_lo, s22
  12fc: s_waitcnt vmcnt(0)
  1300: v_fmac_f32_e32 v12, v30, v23
  1304: v_fmac_f32_e32 v36, v31, v23
  1308: v_fmac_f32_e32 v14, v32, v23
  130c: v_fmac_f32_e32 v38, v33, v23
L_1310:
  1310: s_mov_b32 exec_lo, s21
  1314: s_mov_b32 s21, exec_lo
  1318: v_cmpx_lt_f32_e32 0, v21
  131c: s_cbranch_execz 48                                   ; -> L_13e0
  1320: s_nop 0
  1324: s_nop 0
  1328: s_nop 0
  132c: buffer_load_dwordx2 v[25:26], v22, s[60:63], 0 idxen offset:16
  1334: buffer_load_dwordx2 v[27:28], v22, s[60:63], 0 idxen offset:28
  133c: buffer_load_dword v29, v22, s[60:63], 0 idxen offset:52
  1344: s_movk_i32 s0, 0x92
  1348: s_mov_b32 s1, 0xc00000
  1350: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  1358: s_mov_b32 s3, 0
  135c: s_mov_b32 s22, exec_lo
  1360: s_mov_b32 s23, exec_lo
  1364: s_waitcnt vmcnt(2)
  1368: v_sub_f32_e32 v22, v8, v25
  136c: s_waitcnt vmcnt(1)
  1370: v_sub_f32_e32 v23, v27, v25
  1374: v_sub_f32_e32 v25, v26, v28
  1378: v_rcp_f32_e32 v23, v23
  137c: v_rcp_f32_e32 v25, v25
  1380: v_mul_legacy_f32_e32 v22, v22, v23
  1384: v_sub_f32_e32 v23, v9, v28
  1388: v_mul_legacy_f32_e32 v23, v23, v25
  138c: s_waitcnt vmcnt(0)
  1390: v_lshlrev_b32_e32 v25, 5, v29
  1394: s_nop 0
L_1398:
  1398: v_readfirstlane_b32 s8, v25
  139c: v_cmpx_eq_u32_e32 s8, v25
  13a0: s_load_dwordx8 s[8:15], s[6:7], s8
  13a8: s_waitcnt lgkmcnt(0)
  13ac: s_nop 0
  13b0: s_nop 0
  13b4: s_nop 0
  13b8: image_sample_lz v[26:29], v[22:23], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  13c0: s_andn2_wrexec_b32 s23, s23
  13c4: s_cbranch_execnz -12                                 ; -> L_1398
  13c8: s_mov_b32 exec_lo, s22
  13cc: s_waitcnt vmcnt(0)
  13d0: v_fmac_f32_e32 v12, v26, v21
  13d4: v_fmac_f32_e32 v36, v27, v21
  13d8: v_fmac_f32_e32 v14, v28, v21
  13dc: v_fmac_f32_e32 v38, v29, v21
L_13e0:
  13e0: s_mov_b32 exec_lo, s21
  13e4: s_mov_b32 s21, exec_lo
  13e8: v_cmpx_lt_f32_e32 0, v37
  13ec: s_cbranch_execz 48                                   ; -> L_14b0
  13f0: s_nop 0
  13f4: s_nop 0
  13f8: s_nop 0
  13fc: buffer_load_dwordx2 v[21:22], v20, s[60:63], 0 idxen offset:16
  1404: buffer_load_dwordx2 v[27:28], v20, s[60:63], 0 idxen offset:28
  140c: buffer_load_dword v23, v20, s[60:63], 0 idxen offset:52
  1414: s_movk_i32 s0, 0x92
  1418: s_mov_b32 s1, 0xc00000
  1420: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  1428: s_mov_b32 s3, 0
  142c: s_mov_b32 s22, exec_lo
  1430: s_mov_b32 s23, exec_lo
  1434: s_waitcnt vmcnt(2)
  1438: v_sub_f32_e32 v20, v8, v21
  143c: s_waitcnt vmcnt(1)
  1440: v_sub_f32_e32 v21, v27, v21
  1444: v_sub_f32_e32 v22, v22, v28
  1448: v_rcp_f32_e32 v21, v21
  144c: v_rcp_f32_e32 v22, v22
  1450: v_mul_legacy_f32_e32 v20, v20, v21
  1454: v_sub_f32_e32 v21, v9, v28
  1458: v_mul_legacy_f32_e32 v21, v21, v22
  145c: s_waitcnt vmcnt(0)
  1460: v_lshlrev_b32_e32 v22, 5, v23
  1464: s_nop 0
L_1468:
  1468: v_readfirstlane_b32 s8, v22
  146c: v_cmpx_eq_u32_e32 s8, v22
  1470: s_load_dwordx8 s[8:15], s[6:7], s8
  1478: s_waitcnt lgkmcnt(0)
  147c: s_nop 0
  1480: s_nop 0
  1484: s_nop 0
  1488: image_sample_lz v[25:28], v[20:21], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  1490: s_andn2_wrexec_b32 s23, s23
  1494: s_cbranch_execnz -12                                 ; -> L_1468
  1498: s_mov_b32 exec_lo, s22
  149c: s_waitcnt vmcnt(0)
  14a0: v_fmac_f32_e32 v12, v25, v37
  14a4: v_fmac_f32_e32 v36, v26, v37
  14a8: v_fmac_f32_e32 v14, v27, v37
  14ac: v_fmac_f32_e32 v38, v28, v37
L_14b0:
  14b0: s_mov_b32 exec_lo, s21
  14b4: v_mov_b32_e32 v13, v36
  14b8: v_mov_b32_e32 v15, v38
L_14bc:
  14bc: s_mov_b32 exec_lo, s20
L_14c0:
  14c0: s_waitcnt vmcnt(0)
  14c4: v_mov_b32_e32 v23, v13
L_14c8:
  14c8: v_cmp_eq_u32_e64 vcc_lo, s88, 0
  14d0: v_mov_b32_e32 v21, -1.0
  14d4: v_mov_b32_e32 v13, 0
  14d8: s_cbranch_vccnz 0x96                                 ; -> L_1734
  14dc: v_subrev_f32_e32 v13, s89, v7
  14e0: v_sub_f32_e32 v25, s90, v6
  14e4: v_subrev_f32_e32 v20, s89, v9
  14e8: v_lshlrev_b32_e64 v26, 5, s88
  14f0: s_mov_b32 s0, exec_lo
  14f4: v_rcp_f32_e32 v13, v13
  14f8: s_mov_b32 s1, exec_lo
  14fc: v_rcp_f32_e32 v19, v25
  1500: v_mul_legacy_f32_e32 v13, v20, v13
  1504: v_mul_legacy_f32_e32 v18, v18, v19
L_1508:
  1508: v_readfirstlane_b32 s2, v26
  150c: v_cmpx_eq_u32_e32 s2, v26
  1510: s_load_dwordx8 s[8:15], s[6:7], s2
  1518: s_waitcnt lgkmcnt(0)
  151c: s_bfe_u32 s2, s10, 0x10000e
  1524: s_andn2_wrexec_b32 s1, s1
  1528: s_cbranch_execnz -9                                  ; -> L_1508
  152c: s_mov_b32 exec_lo, s0
  1530: s_add_i32 s0, s2, 1
  1534: s_mov_b32 s1, exec_lo
  1538: s_mov_b32 s2, exec_lo
  153c: s_nop 0
L_1540:
  1540: v_readfirstlane_b32 s3, v26
  1544: v_cmpx_eq_u32_e32 s3, v26
  1548: s_load_dwordx8 s[8:15], s[6:7], s3
  1550: s_waitcnt lgkmcnt(0)
  1554: s_bfe_u32 s3, s11, 0x4000c
  155c: s_andn2_wrexec_b32 s2, s2
  1560: s_cbranch_execnz -9                                  ; -> L_1540
  1564: s_mov_b32 exec_lo, s1
  1568: s_lshr_b32 s0, s0, s3
  156c: v_lshlrev_b32_e64 v19, 2, s87
  1574: v_cvt_f32_u32_e32 v20, s0
  1578: s_movk_i32 s0, 0x92
  157c: s_mov_b32 s1, 0xc00000
  1584: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  158c: v_cvt_f32_u32_e32 v21, v19
  1590: v_rcp_iflag_f32_e32 v32, v20
  1594: s_mov_b32 s3, 0
  1598: s_mov_b32 s20, exec_lo
  159c: s_mov_b32 s21, exec_lo
  15a0: v_add_f32_e32 v19, 0x40200000, v21                   ; 0x40200000=2.5f
  15a8: v_mul_legacy_f32_e32 v19, v19, v32
  15ac: s_nop 0
L_15b0:
  15b0: v_readfirstlane_b32 s8, v26
  15b4: v_cmpx_eq_u32_e32 s8, v26
  15b8: s_load_dwordx8 s[8:15], s[6:7], s8
  15c0: s_waitcnt lgkmcnt(0)
  15c4: s_nop 0
  15c8: s_nop 0
  15cc: s_nop 0
  15d0: image_sample_lz v20, [v13,v19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  15dc: s_andn2_wrexec_b32 s21, s21
  15e0: s_cbranch_execnz -13                                 ; -> L_15b0
  15e4: s_mov_b32 exec_lo, s20
  15e8: v_add_f32_e32 v22, 0x40600000, v21                   ; 0x40600000=3.5f
  15f0: s_waitcnt vmcnt(0)
  15f4: v_sub_f32_e32 v19, 1.0, v20
  15f8: s_mov_b32 s20, exec_lo
  15fc: s_mov_b32 s21, exec_lo
  1600: v_mul_legacy_f32_e32 v22, v22, v32
  1604: s_nop 0
L_1608:
  1608: v_readfirstlane_b32 s8, v26
  160c: v_cmpx_eq_u32_e32 s8, v26
  1610: s_load_dwordx8 s[8:15], s[6:7], s8
  1618: s_waitcnt lgkmcnt(0)
  161c: s_nop 0
  1620: s_nop 0
  1624: s_nop 0
  1628: image_sample_lz v20, [v13,v22], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1634: s_andn2_wrexec_b32 s21, s21
  1638: s_cbranch_execnz -13                                 ; -> L_1608
  163c: s_mov_b32 exec_lo, s20
  1640: v_add_f32_e32 v22, 0.5, v21
  1644: s_mov_b32 s20, exec_lo
  1648: s_mov_b32 s21, exec_lo
  164c: v_mul_legacy_f32_e32 v31, v22, v32
L_1650:
  1650: v_readfirstlane_b32 s8, v26
  1654: v_cmpx_eq_u32_e32 s8, v26
  1658: s_load_dwordx8 s[8:15], s[6:7], s8
  1660: s_waitcnt lgkmcnt(0)
  1664: s_nop 0
  1668: s_nop 0
  166c: s_nop 0
  1670: image_sample_lz v28, [v18,v31], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  167c: s_andn2_wrexec_b32 s21, s21
  1680: s_cbranch_execnz -13                                 ; -> L_1650
  1684: s_mov_b32 exec_lo, s20
  1688: v_add_f32_e32 v21, 0x3fc00000, v21                   ; 0x3fc00000=1.5f
  1690: s_waitcnt vmcnt(0)
  1694: v_sub_f32_e32 v22, 1.0, v28
  1698: s_mov_b32 s20, exec_lo
  169c: s_mov_b32 s21, exec_lo
  16a0: v_mul_legacy_f32_e32 v27, v21, v32
  16a4: s_nop 0
L_16a8:
  16a8: v_readfirstlane_b32 s8, v26
  16ac: v_cmpx_eq_u32_e32 s8, v26
  16b0: s_load_dwordx8 s[8:15], s[6:7], s8
  16b8: s_waitcnt lgkmcnt(0)
  16bc: s_nop 0
  16c0: s_nop 0
  16c4: s_nop 0
  16c8: image_sample_lz v21, [v18,v27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  16d4: s_andn2_wrexec_b32 s21, s21
  16d8: s_cbranch_execnz -13                                 ; -> L_16a8
  16dc: s_mov_b32 exec_lo, s20
  16e0: v_cmp_gt_i32_e32 vcc_lo, 0, v24
  16e4: s_cbranch_vccnz 24                                   ; -> L_1748
  16e8: v_sub_f32_e32 v26, v13, v22
  16ec: v_sub_f32_e32 v27, s89, v7
  16f0: s_waitcnt vmcnt(0)
  16f4: v_sub_f32_e32 v28, v21, v13
  16f8: v_sub_f32_e32 v31, v18, v19
  16fc: v_sub_f32_e32 v30, v20, v18
  1700: v_mul_legacy_f32_e32 v26, v26, v27
  1704: v_mul_legacy_f32_e32 v27, v28, v27
  1708: v_mul_legacy_f32_e32 v28, v31, v25
  170c: v_mul_legacy_f32_e32 v25, v30, v25
  1710: v_min_f32_e32 v26, v26, v27
  1714: v_min3_f32 v25, v28, v25, v26
  171c: v_fma_mix_f32 v25, v25, 1.0, -v24 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  1724: v_fma_mix_f32 v24, v25, v24, 0 op_sel_hi:[0,1,0] clamp
  172c: v_min_f32_e32 v23, v24, v23
  1730: s_branch 5                                           ; -> L_1748
L_1734:
  1734: v_mov_b32_e32 v18, v13
  1738: v_mov_b32_e32 v22, v21
  173c: v_mov_b32_e32 v20, v21
  1740: v_mov_b32_e32 v19, v21
  1744: s_nop 0
L_1748:
  1748: v_mov_b32_e32 v28, 0
  174c: v_mov_b32_e32 v25, -1.0
  1750: v_mov_b32_e32 v30, v9
  1754: v_mov_b32_e32 v31, v8
  1758: s_mov_b32 s67, exec_lo
  175c: v_mov_b32_e32 v29, v28
  1760: v_cmpx_lg_f32_e32 0, v15
  1764: s_cbranch_execz 0x1601                               ; -> L_6f6c
  1768: s_load_dwordx4 s[68:71], s[4:5], 0x12e0
  1770: s_buffer_load_dwordx2 s[2:3], s[52:55], 0x98
  1778: s_buffer_load_dwordx2 s[78:79], s[16:19], 0xc0
  1780: v_mul_legacy_f32_e32 v31, v9, v9
  1784: s_load_dwordx8 s[8:15], s[4:5], 0x360
  178c: v_fmac_f32_e32 v31, v8, v8
  1790: v_fmac_f32_e32 v31, v4, v4
  1794: s_waitcnt lgkmcnt(0)
  1798: s_buffer_load_dwordx4 s[24:27], s[68:71], null
  17a0: v_mul_legacy_f32_e64 v25, 0xbe800000, s2             ; 0xbe800000=-0.25f
  17ac: v_mul_legacy_f32_e64 v26, 0xbe800000, s3             ; 0xbe800000=-0.25f
  17b8: v_add_f32_e32 v24, s79, v10
  17bc: v_rcp_f32_e32 v28, v25
  17c0: v_add_f32_e32 v25, s78, v11
  17c4: v_rcp_f32_e32 v34, v26
  17c8: v_sqrt_f32_e32 v26, v31
  17cc: v_and_b32_e32 v30, 0x7fffffff, v28
  17d4: v_cmp_class_f32_e64 s0, v28, 0x204
  17e0: s_waitcnt lgkmcnt(0)
  17e4: v_fma_f32 v29, s24, v25, s26
  17ec: v_and_b32_e32 v31, 0x7fffffff, v34
  17f4: v_cmp_class_f32_e64 vcc_lo, v34, 0x204
  1800: v_fma_f32 v25, s25, v24, s27
  1808: v_cndmask_b32_e64 v28, v28, v30, s0
  1810: v_cmp_lt_f32_e64 s0, 0, v29
  1818: v_subrev_f32_e32 v35, s2, v26
  181c: v_cndmask_b32_e32 v27, v34, v31, vcc_lo
  1820: v_subrev_f32_e32 v24, s3, v26
  1824: v_cmp_lt_f32_e32 vcc_lo, 0, v25
  1828: v_mul_legacy_f32_e64 v24, v27, v24 clamp
  1830: v_mul_legacy_f32_e64 v27, v28, v35 clamp
  1838: s_and_b32 s0, s0, vcc_lo
  183c: s_and_saveexec_b32 s32, s0
  1840: s_cbranch_execz 0x3c3                                ; -> L_2750
  1844: v_cmp_gt_f32_e32 vcc_lo, 1.0, v29
  1848: v_cmp_gt_f32_e64 s0, 1.0, v25
  1850: s_and_b32 s0, vcc_lo, s0
  1854: s_and_saveexec_b32 s33, s0
  1858: s_cbranch_execz 0x3ba                                ; -> L_2744
  185c: s_load_dwordx8 s[16:23], s[4:5], 0x10c0
  1864: v_cmp_lt_f32_e32 vcc_lo, 0x3dcccccd, v29             ; 0x3dcccccd=0.1f
  186c: v_cmp_lt_f32_e64 s0, 0x3dcccccd, v25                 ; 0x3dcccccd=0.1f
  1878: s_and_b32 s0, vcc_lo, s0
  187c: s_and_saveexec_b32 s34, s0
  1880: s_cbranch_execz 0x235                                ; -> L_2158
  1884: v_cmp_gt_f32_e32 vcc_lo, 0x3f666666, v29             ; 0x3f666666=0.9f
  188c: v_cmp_gt_f32_e64 s0, 0x3f666666, v25                 ; 0x3f666666=0.9f
  1898: s_and_b32 s0, vcc_lo, s0
  189c: s_and_saveexec_b32 s35, s0
  18a0: s_cbranch_execz 0xb3                                 ; -> L_1b70
  18a4: v_add_f32_e32 v31, s79, v10
  18a8: v_add_f32_e32 v28, s78, v11
  18ac: v_fma_f32 v31, s25, v31, s27
  18b4: v_fma_f32 v30, s24, v28, s26
  18bc: v_mov_b32_e32 v28, 0
  18c0: v_cmp_gt_f32_e64 s0, 1.0, v31
  18c8: v_cmp_gt_f32_e32 vcc_lo, 1.0, v30
  18cc: s_and_b32 s0, vcc_lo, s0
  18d0: s_and_saveexec_b32 s26, s0
  18d4: s_cbranch_execz 0xa5                                 ; -> L_1b6c
  18d8: v_cmp_lt_f32_e32 vcc_lo, 0, v30
  18dc: v_cmp_lt_f32_e64 s0, 0, v31
  18e4: v_mov_b32_e32 v28, 0
  18e8: s_and_b32 s0, vcc_lo, s0
  18ec: s_and_saveexec_b32 s27, s0
  18f0: s_cbranch_execz 0x9e                                 ; -> L_1b6c
  18f4: s_buffer_load_dwordx2 s[24:25], s[68:71], 64
  18fc: v_fract_f32_e32 v28, v31
  1900: v_fract_f32_e32 v30, v30
  1904: s_mov_b32 s0, 0x3f6d413d                             ; 0x3f6d413d=0.9267767f
  190c: s_movk_i32 s40, 0x92
  1910: s_mov_b32 s41, 0xc00000
  1918: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1920: s_mov_b32 s43, 0
  1924: s_waitcnt lgkmcnt(0)
  1928: v_mul_legacy_f32_e32 v31, s25, v28
  192c: v_mul_legacy_f32_e32 v32, s24, v30
  1930: v_rcp_f32_e32 v45, s24
  1934: v_cvt_i32_f32_e32 v31, v31
  1938: v_cvt_i32_f32_e32 v32, v32
  193c: v_rcp_f32_e32 v46, s25
  1940: v_cvt_f32_i32_e32 v31, v31
  1944: v_cvt_f32_i32_e32 v32, v32
  1948: v_mul_legacy_f32_e32 v51, 0x3eff0000, v45            ; 0x3eff0000=0.4980469f
  1950: v_add_f32_e32 v31, 0.5, v31
  1954: v_add_f32_e32 v32, 0.5, v32
  1958: v_mul_legacy_f32_e32 v52, 0x3eff0000, v46            ; 0x3eff0000=0.4980469f
  1960: v_fma_f32 v28, v28, s25, -v31
  1968: v_fma_f32 v39, v30, s24, -v32
  1970: v_cmp_gt_f32_e32 vcc_lo, 0, v28
  1974: v_mul_legacy_f32_e32 v30, v39, v39
  1978: v_cndmask_b32_e64 v33, 1.0, -1.0, vcc_lo
  1980: v_cmp_gt_f32_e32 vcc_lo, 0, v39
  1984: v_fma_f32 v44, 0xbfda827a, v30, s0                   ; 0xbfda827a=-1.707107f
  1990: v_sub_f32_e32 v35, v28, v33
  1994: v_cndmask_b32_e64 v41, 1.0, -1.0, vcc_lo
  199c: v_mul_legacy_f32_e32 v28, v28, v28
  19a0: v_sub_f32_e32 v49, v31, v33
  19a4: v_mul_legacy_f32_e32 v37, v35, v35
  19a8: v_sub_f32_e32 v36, v39, v41
  19ac: v_mul_legacy_f32_e64 v35, 0x400d413d, |v35|          ; 0x400d413d=2.207107f
  19b8: v_fma_f32 v28, 0xbfda827a, v28, s0                   ; 0xbfda827a=-1.707107f
  19c4: v_sub_f32_e32 v47, v32, v41
  19c8: v_mul_legacy_f32_e32 v40, v49, v46
  19cc: v_mul_legacy_f32_e32 v38, v36, v36
  19d0: v_fma_f32 v42, 0x3f5a827a, v37, -v35                 ; 0x3f5a827a=0.8535534f
  19dc: v_mul_legacy_f32_e64 v36, 0x400d413d, |v36|          ; 0x400d413d=2.207107f
  19e8: v_fma_f32 v49, v49, v46, -v52
  19f0: v_add_f32_e32 v35, 0x3fb1f0ee, v42                   ; 0x3fb1f0ee=1.390165f
  19f8: v_fma_f32 v43, 0x3f5a827a, v38, -v36                 ; 0x3f5a827a=0.8535534f
  1a04: v_sub_f32_e32 v42, 0xbec7c3b8, v42                   ; 0xbec7c3b8=-0.3901651f
  1a0c: v_add_f32_e32 v36, v35, v28
  1a10: v_add_f32_e32 v30, 0x3fb1f0ee, v43                   ; 0x3fb1f0ee=1.390165f
  1a18: v_sub_f32_e32 v43, 0xbec7c3b8, v43                   ; 0xbec7c3b8=-0.3901651f
  1a20: v_sub_f32_e32 v42, v42, v28
  1a24: v_rcp_f32_e32 v36, v36
  1a28: v_add_f32_e32 v37, v30, v44
  1a2c: v_sub_f32_e32 v43, v43, v44
  1a30: v_rcp_f32_e32 v37, v37
  1a34: v_mul_legacy_f32_e32 v38, v35, v36
  1a38: v_fma_f32 v48, v33, v38, v31
  1a40: v_mul_legacy_f32_e32 v30, v30, v37
  1a44: v_mul_legacy_f32_e32 v37, v47, v45
  1a48: v_fma_f32 v47, v47, v45, -v51
  1a50: v_mul_legacy_f32_e32 v38, v48, v46
  1a54: v_fma_f32 v50, v41, v30, v32
  1a5c: v_fma_f32 v46, v48, v46, -v52
  1a64: v_fract_f32_e32 v47, v47
  1a68: v_fract_f32_e32 v48, v49
  1a6c: v_mul_legacy_f32_e32 v39, v50, v45
  1a70: image_gather4_lz v[30:33], v[37:38], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1a78: v_fma_f32 v45, v50, v45, -v51
  1a80: v_fract_f32_e32 v46, v46
  1a84: v_mul_legacy_f32_e32 v49, s24, v47
  1a88: image_gather4_lz v[34:37], v[39:40], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1a90: image_gather4_lz v[38:41], [v39,v38], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1a9c: v_fract_f32_e32 v45, v45
  1aa0: v_mul_legacy_f32_e32 v51, s25, v46
  1aa4: v_mul_legacy_f32_e32 v50, s25, v48
  1aa8: v_floor_f32_e32 v49, v49
  1aac: v_mul_legacy_f32_e32 v52, s24, v45
  1ab0: v_floor_f32_e32 v51, v51
  1ab4: v_floor_f32_e32 v50, v50
  1ab8: v_fma_f32 v47, v47, s24, -v49
  1ac0: v_floor_f32_e32 v44, v52
  1ac4: v_fma_f32 v46, v46, s25, -v51
  1acc: v_fma_f32 v48, v48, s25, -v50
  1ad4: v_sub_f32_e32 v49, 1.0, v47
  1ad8: v_fma_f32 v28, v45, s24, -v44
  1ae0: v_mul_legacy_f32_e32 v45, v46, v47
  1ae4: v_sub_f32_e32 v51, 1.0, v46
  1ae8: v_mul_legacy_f32_e32 v50, v49, v46
  1aec: v_sub_f32_e32 v44, 1.0, v48
  1af0: v_mul_legacy_f32_e32 v53, v48, v28
  1af4: v_sub_f32_e32 v52, 1.0, v28
  1af8: v_mul_legacy_f32_e32 v49, v51, v49
  1afc: v_mul_legacy_f32_e32 v48, v52, v48
  1b00: s_waitcnt vmcnt(2)
  1b04: v_mul_legacy_f32_e32 v31, v31, v45
  1b08: v_mul_legacy_f32_e32 v45, v46, v28
  1b0c: v_mul_legacy_f32_e32 v46, v52, v46
  1b10: s_waitcnt vmcnt(1)
  1b14: v_mul_legacy_f32_e32 v35, v35, v53
  1b18: v_fmac_f32_e32 v31, v30, v50
  1b1c: v_mul_legacy_f32_e32 v30, v51, v47
  1b20: v_mul_legacy_f32_e32 v47, v44, v52
  1b24: v_fmac_f32_e32 v35, v34, v48
  1b28: v_fmac_f32_e32 v31, v33, v49
  1b2c: s_waitcnt vmcnt(0)
  1b30: v_mul_legacy_f32_e32 v33, v39, v45
  1b34: v_mul_legacy_f32_e32 v34, v44, v28
  1b38: v_mul_legacy_f32_e32 v39, v51, v52
  1b3c: v_fmac_f32_e32 v35, v37, v47
  1b40: v_fmac_f32_e32 v31, v32, v30
  1b44: v_fmac_f32_e32 v33, v38, v46
  1b48: v_sub_f32_e32 v47, 1.0, v43
  1b4c: v_mul_legacy_f32_e32 v38, v51, v28
  1b50: v_fmac_f32_e32 v35, v36, v34
  1b54: v_mul_legacy_f32_e32 v28, v31, v43
  1b58: v_fmac_f32_e32 v33, v41, v39
  1b5c: v_sub_f32_e32 v30, v47, v42
  1b60: v_fmac_f32_e32 v28, v35, v42
  1b64: v_fmac_f32_e32 v33, v40, v38
  1b68: v_fmac_f32_e32 v28, v33, v30
L_1b6c:
  1b6c: s_mov_b32 exec_lo, s26
L_1b70:
  1b70: s_andn2_b32 exec_lo, s35, exec_lo
  1b74: s_cbranch_execz 0x177                                ; -> L_2154
  1b78: s_buffer_load_dwordx8 s[24:31], s[68:71], null
  1b80: v_fma_f32 v28, v29, 2.0, -1.0
  1b88: v_fma_f32 v25, v25, 2.0, -1.0
  1b90: v_add_f32_e32 v30, s79, v10
  1b94: v_add_f32_e32 v29, s78, v11
  1b98: v_sub_f32_e64 v31, 1.0, |v28|
  1ba0: v_sub_f32_e64 v25, 1.0, |v25|
  1ba8: v_min_f32_e32 v25, v31, v25
  1bac: v_mul_legacy_f32_e64 v25, 0x41200000, v25 clamp      ; 0x41200000=10f
  1bb8: s_waitcnt lgkmcnt(0)
  1bbc: v_fma_f32 v28, s24, v29, s26
  1bc4: v_fma_f32 v30, s25, v30, s27
  1bcc: v_mov_b32_e32 v29, 0
  1bd0: v_cmp_gt_f32_e32 vcc_lo, 1.0, v28
  1bd4: v_cmp_gt_f32_e64 s0, 1.0, v30
  1bdc: s_and_b32 s0, vcc_lo, s0
  1be0: s_and_saveexec_b32 s26, s0
  1be4: s_cbranch_execz 0xa5                                 ; -> L_1e7c
  1be8: v_cmp_lt_f32_e32 vcc_lo, 0, v28
  1bec: v_cmp_lt_f32_e64 s0, 0, v30
  1bf4: v_mov_b32_e32 v29, 0
  1bf8: s_and_b32 s0, vcc_lo, s0
  1bfc: s_and_saveexec_b32 s27, s0
  1c00: s_cbranch_execz 0x9e                                 ; -> L_1e7c
  1c04: s_buffer_load_dwordx2 s[24:25], s[68:71], 64
  1c0c: v_fract_f32_e32 v29, v30
  1c10: v_fract_f32_e32 v28, v28
  1c14: s_mov_b32 s0, 0x3f6d413d                             ; 0x3f6d413d=0.9267767f
  1c1c: s_movk_i32 s40, 0x92
  1c20: s_mov_b32 s41, 0xc00000
  1c28: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1c30: s_mov_b32 s43, 0
  1c34: s_waitcnt lgkmcnt(0)
  1c38: v_mul_legacy_f32_e32 v30, s25, v29
  1c3c: v_mul_legacy_f32_e32 v31, s24, v28
  1c40: v_rcp_f32_e32 v44, s24
  1c44: v_cvt_i32_f32_e32 v30, v30
  1c48: v_cvt_i32_f32_e32 v31, v31
  1c4c: v_rcp_f32_e32 v45, s25
  1c50: v_cvt_f32_i32_e32 v30, v30
  1c54: v_cvt_f32_i32_e32 v31, v31
  1c58: v_mul_legacy_f32_e32 v50, 0x3eff0000, v44            ; 0x3eff0000=0.4980469f
  1c60: v_add_f32_e32 v30, 0.5, v30
  1c64: v_add_f32_e32 v31, 0.5, v31
  1c68: v_mul_legacy_f32_e32 v51, 0x3eff0000, v45            ; 0x3eff0000=0.4980469f
  1c70: v_fma_f32 v29, v29, s25, -v30
  1c78: v_fma_f32 v28, v28, s24, -v31
  1c80: v_cmp_gt_f32_e32 vcc_lo, 0, v29
  1c84: v_cndmask_b32_e64 v32, 1.0, -1.0, vcc_lo
  1c8c: v_cmp_gt_f32_e32 vcc_lo, 0, v28
  1c90: v_sub_f32_e32 v34, v29, v32
  1c94: v_cndmask_b32_e64 v33, 1.0, -1.0, vcc_lo
  1c9c: v_mul_legacy_f32_e32 v29, v29, v29
  1ca0: v_sub_f32_e32 v48, v30, v32
  1ca4: v_mul_legacy_f32_e32 v36, v34, v34
  1ca8: v_sub_f32_e32 v35, v28, v33
  1cac: v_mul_legacy_f32_e64 v34, 0x400d413d, |v34|          ; 0x400d413d=2.207107f
  1cb8: v_mul_legacy_f32_e32 v28, v28, v28
  1cbc: v_fma_f32 v41, 0xbfda827a, v29, s0                   ; 0xbfda827a=-1.707107f
  1cc8: v_sub_f32_e32 v46, v31, v33
  1ccc: v_mul_legacy_f32_e32 v37, v35, v35
  1cd0: v_mul_legacy_f32_e64 v35, 0x400d413d, |v35|          ; 0x400d413d=2.207107f
  1cdc: v_fma_f32 v40, 0x3f5a827a, v36, -v34                 ; 0x3f5a827a=0.8535534f
  1ce8: v_fma_f32 v43, 0xbfda827a, v28, s0                   ; 0xbfda827a=-1.707107f
  1cf4: v_mul_legacy_f32_e32 v38, v48, v45
  1cf8: v_fma_f32 v48, v48, v45, -v51
  1d00: v_fma_f32 v42, 0x3f5a827a, v37, -v35                 ; 0x3f5a827a=0.8535534f
  1d0c: v_add_f32_e32 v39, 0x3fb1f0ee, v40                   ; 0x3fb1f0ee=1.390165f
  1d14: v_sub_f32_e32 v40, 0xbec7c3b8, v40                   ; 0xbec7c3b8=-0.3901651f
  1d1c: v_add_f32_e32 v28, 0x3fb1f0ee, v42                   ; 0x3fb1f0ee=1.390165f
  1d24: v_add_f32_e32 v34, v39, v41
  1d28: v_sub_f32_e32 v42, 0xbec7c3b8, v42                   ; 0xbec7c3b8=-0.3901651f
  1d30: v_sub_f32_e32 v40, v40, v41
  1d34: v_add_f32_e32 v35, v28, v43
  1d38: v_rcp_f32_e32 v34, v34
  1d3c: v_sub_f32_e32 v42, v42, v43
  1d40: v_rcp_f32_e32 v35, v35
  1d44: v_mul_legacy_f32_e32 v29, v39, v34
  1d48: v_mul_legacy_f32_e32 v28, v28, v35
  1d4c: v_fma_f32 v47, v32, v29, v30
  1d54: v_mul_legacy_f32_e32 v35, v46, v44
  1d58: v_fma_f32 v46, v46, v44, -v50
  1d60: v_fma_f32 v49, v33, v28, v31
  1d68: v_mul_legacy_f32_e32 v36, v47, v45
  1d6c: v_fma_f32 v45, v47, v45, -v51
  1d74: v_fract_f32_e32 v46, v46
  1d78: v_fract_f32_e32 v47, v48
  1d7c: v_mul_legacy_f32_e32 v37, v49, v44
  1d80: image_gather4_lz v[28:31], v[35:36], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1d88: v_fma_f32 v44, v49, v44, -v50
  1d90: v_fract_f32_e32 v45, v45
  1d94: v_mul_legacy_f32_e32 v48, s24, v46
  1d98: image_gather4_lz v[32:35], v[37:38], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1da0: image_gather4_lz v[36:39], [v37,v36], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1dac: v_fract_f32_e32 v44, v44
  1db0: v_mul_legacy_f32_e32 v50, s25, v45
  1db4: v_mul_legacy_f32_e32 v49, s25, v47
  1db8: v_floor_f32_e32 v48, v48
  1dbc: v_mul_legacy_f32_e32 v51, s24, v44
  1dc0: v_floor_f32_e32 v50, v50
  1dc4: v_floor_f32_e32 v49, v49
  1dc8: v_fma_f32 v46, v46, s24, -v48
  1dd0: v_floor_f32_e32 v43, v51
  1dd4: v_fma_f32 v45, v45, s25, -v50
  1ddc: v_fma_f32 v47, v47, s25, -v49
  1de4: v_sub_f32_e32 v48, 1.0, v46
  1de8: v_fma_f32 v41, v44, s24, -v43
  1df0: v_mul_legacy_f32_e32 v44, v45, v46
  1df4: v_sub_f32_e32 v50, 1.0, v45
  1df8: v_mul_legacy_f32_e32 v49, v48, v45
  1dfc: v_sub_f32_e32 v43, 1.0, v47
  1e00: v_mul_legacy_f32_e32 v52, v47, v41
  1e04: v_sub_f32_e32 v51, 1.0, v41
  1e08: v_mul_legacy_f32_e32 v48, v50, v48
  1e0c: v_mul_legacy_f32_e32 v47, v51, v47
  1e10: s_waitcnt vmcnt(2)
  1e14: v_mul_legacy_f32_e32 v29, v29, v44
  1e18: v_mul_legacy_f32_e32 v44, v45, v41
  1e1c: v_mul_legacy_f32_e32 v45, v51, v45
  1e20: s_waitcnt vmcnt(1)
  1e24: v_mul_legacy_f32_e32 v33, v33, v52
  1e28: v_fmac_f32_e32 v29, v28, v49
  1e2c: v_mul_legacy_f32_e32 v28, v50, v46
  1e30: v_mul_legacy_f32_e32 v46, v43, v51
  1e34: v_fmac_f32_e32 v33, v32, v47
  1e38: v_fmac_f32_e32 v29, v31, v48
  1e3c: s_waitcnt vmcnt(0)
  1e40: v_mul_legacy_f32_e32 v31, v37, v44
  1e44: v_mul_legacy_f32_e32 v32, v43, v41
  1e48: v_mul_legacy_f32_e32 v37, v50, v51
  1e4c: v_fmac_f32_e32 v33, v35, v46
  1e50: v_fmac_f32_e32 v29, v30, v28
  1e54: v_fmac_f32_e32 v31, v36, v45
  1e58: v_sub_f32_e32 v35, 1.0, v42
  1e5c: v_mul_legacy_f32_e32 v41, v50, v41
  1e60: v_fmac_f32_e32 v33, v34, v32
  1e64: v_mul_legacy_f32_e32 v29, v29, v42
  1e68: v_fmac_f32_e32 v31, v39, v37
  1e6c: v_sub_f32_e32 v28, v35, v40
  1e70: v_fmac_f32_e32 v29, v33, v40
  1e74: v_fmac_f32_e32 v31, v38, v41
  1e78: v_fmac_f32_e32 v29, v31, v28
L_1e7c:
  1e7c: s_mov_b32 exec_lo, s26
  1e80: v_add_f32_e32 v31, s79, v10
  1e84: v_add_f32_e32 v28, s78, v11
  1e88: v_fma_f32 v31, v31, s29, s31
  1e90: v_fma_f32 v30, v28, s28, s30
  1e98: v_mov_b32_e32 v28, 0
  1e9c: v_cmp_gt_f32_e64 s0, 1.0, v31
  1ea4: v_cmp_gt_f32_e32 vcc_lo, 1.0, v30
  1ea8: s_and_b32 s0, vcc_lo, s0
  1eac: s_and_saveexec_b32 s26, s0
  1eb0: s_cbranch_execz 0xa5                                 ; -> L_2148
  1eb4: v_cmp_lt_f32_e32 vcc_lo, 0, v30
  1eb8: v_cmp_lt_f32_e64 s0, 0, v31
  1ec0: v_mov_b32_e32 v28, 0
  1ec4: s_and_b32 s0, vcc_lo, s0
  1ec8: s_and_saveexec_b32 s27, s0
  1ecc: s_cbranch_execz 0x9e                                 ; -> L_2148
  1ed0: s_buffer_load_dwordx2 s[24:25], s[68:71], 72
  1ed8: v_fract_f32_e32 v28, v31
  1edc: v_fract_f32_e32 v30, v30
  1ee0: s_mov_b32 s0, 0x3f6d413d                             ; 0x3f6d413d=0.9267767f
  1ee8: s_mov_b32 s1, 0xc00000
  1ef0: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  1ef8: s_mov_b32 s3, 0
  1efc: s_waitcnt lgkmcnt(0)
  1f00: v_mul_legacy_f32_e32 v31, s25, v28
  1f04: v_mul_legacy_f32_e32 v32, s24, v30
  1f08: v_rcp_f32_e32 v45, s24
  1f0c: v_cvt_i32_f32_e32 v31, v31
  1f10: v_cvt_i32_f32_e32 v32, v32
  1f14: v_rcp_f32_e32 v46, s25
  1f18: v_cvt_f32_i32_e32 v31, v31
  1f1c: v_cvt_f32_i32_e32 v32, v32
  1f20: v_mul_legacy_f32_e32 v51, 0x3eff0000, v45            ; 0x3eff0000=0.4980469f
  1f28: v_add_f32_e32 v31, 0.5, v31
  1f2c: v_add_f32_e32 v32, 0.5, v32
  1f30: v_mul_legacy_f32_e32 v52, 0x3eff0000, v46            ; 0x3eff0000=0.4980469f
  1f38: v_fma_f32 v28, v28, s25, -v31
  1f40: v_fma_f32 v39, v30, s24, -v32
  1f48: v_cmp_gt_f32_e32 vcc_lo, 0, v28
  1f4c: v_mul_legacy_f32_e32 v30, v39, v39
  1f50: v_cndmask_b32_e64 v33, 1.0, -1.0, vcc_lo
  1f58: v_cmp_gt_f32_e32 vcc_lo, 0, v39
  1f5c: v_fma_f32 v44, 0xbfda827a, v30, s0                   ; 0xbfda827a=-1.707107f
  1f68: v_sub_f32_e32 v35, v28, v33
  1f6c: v_cndmask_b32_e64 v41, 1.0, -1.0, vcc_lo
  1f74: v_mul_legacy_f32_e32 v28, v28, v28
  1f78: v_sub_f32_e32 v49, v31, v33
  1f7c: v_mul_legacy_f32_e32 v37, v35, v35
  1f80: v_sub_f32_e32 v36, v39, v41
  1f84: v_mul_legacy_f32_e64 v35, 0x400d413d, |v35|          ; 0x400d413d=2.207107f
  1f90: v_fma_f32 v28, 0xbfda827a, v28, s0                   ; 0xbfda827a=-1.707107f
  1f9c: v_sub_f32_e32 v47, v32, v41
  1fa0: s_movk_i32 s0, 0x92
  1fa4: v_mul_legacy_f32_e32 v38, v36, v36
  1fa8: v_fma_f32 v42, 0x3f5a827a, v37, -v35                 ; 0x3f5a827a=0.8535534f
  1fb4: v_mul_legacy_f32_e64 v36, 0x400d413d, |v36|          ; 0x400d413d=2.207107f
  1fc0: v_mul_legacy_f32_e32 v40, v49, v46
  1fc4: v_fma_f32 v49, v49, v46, -v52
  1fcc: v_add_f32_e32 v35, 0x3fb1f0ee, v42                   ; 0x3fb1f0ee=1.390165f
  1fd4: v_fma_f32 v43, 0x3f5a827a, v38, -v36                 ; 0x3f5a827a=0.8535534f
  1fe0: v_sub_f32_e32 v42, 0xbec7c3b8, v42                   ; 0xbec7c3b8=-0.3901651f
  1fe8: v_add_f32_e32 v36, v35, v28
  1fec: v_add_f32_e32 v30, 0x3fb1f0ee, v43                   ; 0x3fb1f0ee=1.390165f
  1ff4: v_sub_f32_e32 v43, 0xbec7c3b8, v43                   ; 0xbec7c3b8=-0.3901651f
  1ffc: v_sub_f32_e32 v42, v42, v28
  2000: v_rcp_f32_e32 v36, v36
  2004: v_add_f32_e32 v37, v30, v44
  2008: v_sub_f32_e32 v43, v43, v44
  200c: v_rcp_f32_e32 v37, v37
  2010: v_mul_legacy_f32_e32 v38, v35, v36
  2014: v_fma_f32 v48, v33, v38, v31
  201c: v_mul_legacy_f32_e32 v30, v30, v37
  2020: v_mul_legacy_f32_e32 v37, v47, v45
  2024: v_fma_f32 v47, v47, v45, -v51
  202c: v_mul_legacy_f32_e32 v38, v48, v46
  2030: v_fma_f32 v50, v41, v30, v32
  2038: v_fma_f32 v46, v48, v46, -v52
  2040: v_fract_f32_e32 v47, v47
  2044: v_fract_f32_e32 v48, v49
  2048: v_mul_legacy_f32_e32 v39, v50, v45
  204c: image_gather4_lz v[30:33], v[37:38], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2054: v_fma_f32 v45, v50, v45, -v51
  205c: v_fract_f32_e32 v46, v46
  2060: v_mul_legacy_f32_e32 v49, s24, v47
  2064: image_gather4_lz v[34:37], v[39:40], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  206c: image_gather4_lz v[38:41], [v39,v38], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2078: v_fract_f32_e32 v45, v45
  207c: v_mul_legacy_f32_e32 v51, s25, v46
  2080: v_mul_legacy_f32_e32 v50, s25, v48
  2084: v_floor_f32_e32 v49, v49
  2088: v_mul_legacy_f32_e32 v52, s24, v45
  208c: v_floor_f32_e32 v51, v51
  2090: v_floor_f32_e32 v50, v50
  2094: v_fma_f32 v47, v47, s24, -v49
  209c: v_floor_f32_e32 v44, v52
  20a0: v_fma_f32 v46, v46, s25, -v51
  20a8: v_fma_f32 v48, v48, s25, -v50
  20b0: v_sub_f32_e32 v49, 1.0, v47
  20b4: v_fma_f32 v28, v45, s24, -v44
  20bc: v_mul_legacy_f32_e32 v45, v46, v47
  20c0: v_sub_f32_e32 v51, 1.0, v46
  20c4: v_mul_legacy_f32_e32 v50, v49, v46
  20c8: v_sub_f32_e32 v44, 1.0, v48
  20cc: v_mul_legacy_f32_e32 v53, v48, v28
  20d0: v_sub_f32_e32 v52, 1.0, v28
  20d4: v_mul_legacy_f32_e32 v49, v51, v49
  20d8: v_mul_legacy_f32_e32 v48, v52, v48
  20dc: s_waitcnt vmcnt(2)
  20e0: v_mul_legacy_f32_e32 v31, v31, v45
  20e4: v_mul_legacy_f32_e32 v45, v46, v28
  20e8: v_mul_legacy_f32_e32 v46, v52, v46
  20ec: s_waitcnt vmcnt(1)
  20f0: v_mul_legacy_f32_e32 v35, v35, v53
  20f4: v_fmac_f32_e32 v31, v30, v50
  20f8: v_mul_legacy_f32_e32 v30, v51, v47
  20fc: v_mul_legacy_f32_e32 v47, v44, v52
  2100: v_fmac_f32_e32 v35, v34, v48
  2104: v_fmac_f32_e32 v31, v33, v49
  2108: s_waitcnt vmcnt(0)
  210c: v_mul_legacy_f32_e32 v33, v39, v45
  2110: v_mul_legacy_f32_e32 v34, v44, v28
  2114: v_mul_legacy_f32_e32 v39, v51, v52
  2118: v_fmac_f32_e32 v35, v37, v47
  211c: v_fmac_f32_e32 v31, v32, v30
  2120: v_fmac_f32_e32 v33, v38, v46
  2124: v_sub_f32_e32 v47, 1.0, v43
  2128: v_mul_legacy_f32_e32 v38, v51, v28
  212c: v_fmac_f32_e32 v35, v36, v34
  2130: v_mul_legacy_f32_e32 v28, v31, v43
  2134: v_fmac_f32_e32 v33, v41, v39
  2138: v_sub_f32_e32 v30, v47, v42
  213c: v_fmac_f32_e32 v28, v35, v42
  2140: v_fmac_f32_e32 v33, v40, v38
  2144: v_fmac_f32_e32 v28, v33, v30
L_2148:
  2148: s_mov_b32 exec_lo, s26
  214c: v_sub_f32_e32 v31, v29, v28
  2150: v_fmac_f32_e32 v28, v31, v25
L_2154:
  2154: s_mov_b32 exec_lo, s35
L_2158:
  2158: s_andn2_b32 exec_lo, s34, exec_lo
  215c: s_cbranch_execz 0x177                                ; -> L_273c
  2160: s_buffer_load_dwordx8 s[24:31], s[68:71], null
  2168: v_fma_f32 v28, v29, 2.0, -1.0
  2170: v_fma_f32 v25, v25, 2.0, -1.0
  2178: v_add_f32_e32 v30, s79, v10
  217c: v_add_f32_e32 v29, s78, v11
  2180: v_sub_f32_e64 v31, 1.0, |v28|
  2188: v_sub_f32_e64 v25, 1.0, |v25|
  2190: v_min_f32_e32 v25, v31, v25
  2194: v_mul_legacy_f32_e64 v25, 0x41200000, v25 clamp      ; 0x41200000=10f
  21a0: s_waitcnt lgkmcnt(0)
  21a4: v_fma_f32 v28, s24, v29, s26
  21ac: v_fma_f32 v30, s25, v30, s27
  21b4: v_mov_b32_e32 v29, 0
  21b8: v_cmp_gt_f32_e32 vcc_lo, 1.0, v28
  21bc: v_cmp_gt_f32_e64 s0, 1.0, v30
  21c4: s_and_b32 s0, vcc_lo, s0
  21c8: s_and_saveexec_b32 s26, s0
  21cc: s_cbranch_execz 0xa5                                 ; -> L_2464
  21d0: v_cmp_lt_f32_e32 vcc_lo, 0, v28
  21d4: v_cmp_lt_f32_e64 s0, 0, v30
  21dc: v_mov_b32_e32 v29, 0
  21e0: s_and_b32 s0, vcc_lo, s0
  21e4: s_and_saveexec_b32 s27, s0
  21e8: s_cbranch_execz 0x9e                                 ; -> L_2464
  21ec: s_buffer_load_dwordx2 s[24:25], s[68:71], 64
  21f4: v_fract_f32_e32 v29, v30
  21f8: v_fract_f32_e32 v28, v28
  21fc: s_mov_b32 s0, 0x3f6d413d                             ; 0x3f6d413d=0.9267767f
  2204: s_movk_i32 s40, 0x92
  2208: s_mov_b32 s41, 0xc00000
  2210: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2218: s_mov_b32 s43, 0
  221c: s_waitcnt lgkmcnt(0)
  2220: v_mul_legacy_f32_e32 v30, s25, v29
  2224: v_mul_legacy_f32_e32 v31, s24, v28
  2228: v_rcp_f32_e32 v44, s24
  222c: v_cvt_i32_f32_e32 v30, v30
  2230: v_cvt_i32_f32_e32 v31, v31
  2234: v_rcp_f32_e32 v45, s25
  2238: v_cvt_f32_i32_e32 v30, v30
  223c: v_cvt_f32_i32_e32 v31, v31
  2240: v_mul_legacy_f32_e32 v50, 0x3eff0000, v44            ; 0x3eff0000=0.4980469f
  2248: v_add_f32_e32 v30, 0.5, v30
  224c: v_add_f32_e32 v31, 0.5, v31
  2250: v_mul_legacy_f32_e32 v51, 0x3eff0000, v45            ; 0x3eff0000=0.4980469f
  2258: v_fma_f32 v29, v29, s25, -v30
  2260: v_fma_f32 v28, v28, s24, -v31
  2268: v_cmp_gt_f32_e32 vcc_lo, 0, v29
  226c: v_cndmask_b32_e64 v32, 1.0, -1.0, vcc_lo
  2274: v_cmp_gt_f32_e32 vcc_lo, 0, v28
  2278: v_sub_f32_e32 v34, v29, v32
  227c: v_cndmask_b32_e64 v33, 1.0, -1.0, vcc_lo
  2284: v_mul_legacy_f32_e32 v29, v29, v29
  2288: v_sub_f32_e32 v48, v30, v32
  228c: v_mul_legacy_f32_e32 v36, v34, v34
  2290: v_sub_f32_e32 v35, v28, v33
  2294: v_mul_legacy_f32_e64 v34, 0x400d413d, |v34|          ; 0x400d413d=2.207107f
  22a0: v_mul_legacy_f32_e32 v28, v28, v28
  22a4: v_fma_f32 v41, 0xbfda827a, v29, s0                   ; 0xbfda827a=-1.707107f
  22b0: v_sub_f32_e32 v46, v31, v33
  22b4: v_mul_legacy_f32_e32 v37, v35, v35
  22b8: v_mul_legacy_f32_e64 v35, 0x400d413d, |v35|          ; 0x400d413d=2.207107f
  22c4: v_fma_f32 v40, 0x3f5a827a, v36, -v34                 ; 0x3f5a827a=0.8535534f
  22d0: v_fma_f32 v43, 0xbfda827a, v28, s0                   ; 0xbfda827a=-1.707107f
  22dc: v_mul_legacy_f32_e32 v38, v48, v45
  22e0: v_fma_f32 v48, v48, v45, -v51
  22e8: v_fma_f32 v42, 0x3f5a827a, v37, -v35                 ; 0x3f5a827a=0.8535534f
  22f4: v_add_f32_e32 v39, 0x3fb1f0ee, v40                   ; 0x3fb1f0ee=1.390165f
  22fc: v_sub_f32_e32 v40, 0xbec7c3b8, v40                   ; 0xbec7c3b8=-0.3901651f
  2304: v_add_f32_e32 v28, 0x3fb1f0ee, v42                   ; 0x3fb1f0ee=1.390165f
  230c: v_add_f32_e32 v34, v39, v41
  2310: v_sub_f32_e32 v42, 0xbec7c3b8, v42                   ; 0xbec7c3b8=-0.3901651f
  2318: v_sub_f32_e32 v40, v40, v41
  231c: v_add_f32_e32 v35, v28, v43
  2320: v_rcp_f32_e32 v34, v34
  2324: v_sub_f32_e32 v42, v42, v43
  2328: v_rcp_f32_e32 v35, v35
  232c: v_mul_legacy_f32_e32 v29, v39, v34
  2330: v_mul_legacy_f32_e32 v28, v28, v35
  2334: v_fma_f32 v47, v32, v29, v30
  233c: v_mul_legacy_f32_e32 v35, v46, v44
  2340: v_fma_f32 v46, v46, v44, -v50
  2348: v_fma_f32 v49, v33, v28, v31
  2350: v_mul_legacy_f32_e32 v36, v47, v45
  2354: v_fma_f32 v45, v47, v45, -v51
  235c: v_fract_f32_e32 v46, v46
  2360: v_fract_f32_e32 v47, v48
  2364: v_mul_legacy_f32_e32 v37, v49, v44
  2368: image_gather4_lz v[28:31], v[35:36], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2370: v_fma_f32 v44, v49, v44, -v50
  2378: v_fract_f32_e32 v45, v45
  237c: v_mul_legacy_f32_e32 v48, s24, v46
  2380: image_gather4_lz v[32:35], v[37:38], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2388: image_gather4_lz v[36:39], [v37,v36], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2394: v_fract_f32_e32 v44, v44
  2398: v_mul_legacy_f32_e32 v50, s25, v45
  239c: v_mul_legacy_f32_e32 v49, s25, v47
  23a0: v_floor_f32_e32 v48, v48
  23a4: v_mul_legacy_f32_e32 v51, s24, v44
  23a8: v_floor_f32_e32 v50, v50
  23ac: v_floor_f32_e32 v49, v49
  23b0: v_fma_f32 v46, v46, s24, -v48
  23b8: v_floor_f32_e32 v43, v51
  23bc: v_fma_f32 v45, v45, s25, -v50
  23c4: v_fma_f32 v47, v47, s25, -v49
  23cc: v_sub_f32_e32 v48, 1.0, v46
  23d0: v_fma_f32 v41, v44, s24, -v43
  23d8: v_mul_legacy_f32_e32 v44, v45, v46
  23dc: v_sub_f32_e32 v50, 1.0, v45
  23e0: v_mul_legacy_f32_e32 v49, v48, v45
  23e4: v_sub_f32_e32 v43, 1.0, v47
  23e8: v_mul_legacy_f32_e32 v52, v47, v41
  23ec: v_sub_f32_e32 v51, 1.0, v41
  23f0: v_mul_legacy_f32_e32 v48, v50, v48
  23f4: v_mul_legacy_f32_e32 v47, v51, v47
  23f8: s_waitcnt vmcnt(2)
  23fc: v_mul_legacy_f32_e32 v29, v29, v44
  2400: v_mul_legacy_f32_e32 v44, v45, v41
  2404: v_mul_legacy_f32_e32 v45, v51, v45
  2408: s_waitcnt vmcnt(1)
  240c: v_mul_legacy_f32_e32 v33, v33, v52
  2410: v_fmac_f32_e32 v29, v28, v49
  2414: v_mul_legacy_f32_e32 v28, v50, v46
  2418: v_mul_legacy_f32_e32 v46, v43, v51
  241c: v_fmac_f32_e32 v33, v32, v47
  2420: v_fmac_f32_e32 v29, v31, v48
  2424: s_waitcnt vmcnt(0)
  2428: v_mul_legacy_f32_e32 v31, v37, v44
  242c: v_mul_legacy_f32_e32 v32, v43, v41
  2430: v_mul_legacy_f32_e32 v37, v50, v51
  2434: v_fmac_f32_e32 v33, v35, v46
  2438: v_fmac_f32_e32 v29, v30, v28
  243c: v_fmac_f32_e32 v31, v36, v45
  2440: v_sub_f32_e32 v35, 1.0, v42
  2444: v_mul_legacy_f32_e32 v41, v50, v41
  2448: v_fmac_f32_e32 v33, v34, v32
  244c: v_mul_legacy_f32_e32 v29, v29, v42
  2450: v_fmac_f32_e32 v31, v39, v37
  2454: v_sub_f32_e32 v28, v35, v40
  2458: v_fmac_f32_e32 v29, v33, v40
  245c: v_fmac_f32_e32 v31, v38, v41
  2460: v_fmac_f32_e32 v29, v31, v28
L_2464:
  2464: s_mov_b32 exec_lo, s26
  2468: v_add_f32_e32 v31, s79, v10
  246c: v_add_f32_e32 v28, s78, v11
  2470: v_fma_f32 v31, v31, s29, s31
  2478: v_fma_f32 v30, v28, s28, s30
  2480: v_mov_b32_e32 v28, 0
  2484: v_cmp_gt_f32_e64 s0, 1.0, v31
  248c: v_cmp_gt_f32_e32 vcc_lo, 1.0, v30
  2490: s_and_b32 s0, vcc_lo, s0
  2494: s_and_saveexec_b32 s18, s0
  2498: s_cbranch_execz 0xa5                                 ; -> L_2730
  249c: v_cmp_lt_f32_e32 vcc_lo, 0, v30
  24a0: v_cmp_lt_f32_e64 s0, 0, v31
  24a8: v_mov_b32_e32 v28, 0
  24ac: s_and_b32 s0, vcc_lo, s0
  24b0: s_and_saveexec_b32 s19, s0
  24b4: s_cbranch_execz 0x9e                                 ; -> L_2730
  24b8: s_buffer_load_dwordx2 s[16:17], s[68:71], 72
  24c0: v_fract_f32_e32 v28, v31
  24c4: v_fract_f32_e32 v30, v30
  24c8: s_mov_b32 s0, 0x3f6d413d                             ; 0x3f6d413d=0.9267767f
  24d0: s_mov_b32 s1, 0xc00000
  24d8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  24e0: s_mov_b32 s3, 0
  24e4: s_waitcnt lgkmcnt(0)
  24e8: v_mul_legacy_f32_e32 v31, s17, v28
  24ec: v_mul_legacy_f32_e32 v32, s16, v30
  24f0: v_rcp_f32_e32 v45, s16
  24f4: v_cvt_i32_f32_e32 v31, v31
  24f8: v_cvt_i32_f32_e32 v32, v32
  24fc: v_rcp_f32_e32 v46, s17
  2500: v_cvt_f32_i32_e32 v31, v31
  2504: v_cvt_f32_i32_e32 v32, v32
  2508: v_mul_legacy_f32_e32 v51, 0x3eff0000, v45            ; 0x3eff0000=0.4980469f
  2510: v_add_f32_e32 v31, 0.5, v31
  2514: v_add_f32_e32 v32, 0.5, v32
  2518: v_mul_legacy_f32_e32 v52, 0x3eff0000, v46            ; 0x3eff0000=0.4980469f
  2520: v_fma_f32 v28, v28, s17, -v31
  2528: v_fma_f32 v39, v30, s16, -v32
  2530: v_cmp_gt_f32_e32 vcc_lo, 0, v28
  2534: v_mul_legacy_f32_e32 v30, v39, v39
  2538: v_cndmask_b32_e64 v33, 1.0, -1.0, vcc_lo
  2540: v_cmp_gt_f32_e32 vcc_lo, 0, v39
  2544: v_fma_f32 v44, 0xbfda827a, v30, s0                   ; 0xbfda827a=-1.707107f
  2550: v_sub_f32_e32 v35, v28, v33
  2554: v_cndmask_b32_e64 v41, 1.0, -1.0, vcc_lo
  255c: v_mul_legacy_f32_e32 v28, v28, v28
  2560: v_sub_f32_e32 v49, v31, v33
  2564: v_mul_legacy_f32_e32 v37, v35, v35
  2568: v_sub_f32_e32 v36, v39, v41
  256c: v_mul_legacy_f32_e64 v35, 0x400d413d, |v35|          ; 0x400d413d=2.207107f
  2578: v_fma_f32 v28, 0xbfda827a, v28, s0                   ; 0xbfda827a=-1.707107f
  2584: v_sub_f32_e32 v47, v32, v41
  2588: s_movk_i32 s0, 0x92
  258c: v_mul_legacy_f32_e32 v38, v36, v36
  2590: v_fma_f32 v42, 0x3f5a827a, v37, -v35                 ; 0x3f5a827a=0.8535534f
  259c: v_mul_legacy_f32_e64 v36, 0x400d413d, |v36|          ; 0x400d413d=2.207107f
  25a8: v_mul_legacy_f32_e32 v40, v49, v46
  25ac: v_fma_f32 v49, v49, v46, -v52
  25b4: v_add_f32_e32 v35, 0x3fb1f0ee, v42                   ; 0x3fb1f0ee=1.390165f
  25bc: v_fma_f32 v43, 0x3f5a827a, v38, -v36                 ; 0x3f5a827a=0.8535534f
  25c8: v_sub_f32_e32 v42, 0xbec7c3b8, v42                   ; 0xbec7c3b8=-0.3901651f
  25d0: v_add_f32_e32 v36, v35, v28
  25d4: v_add_f32_e32 v30, 0x3fb1f0ee, v43                   ; 0x3fb1f0ee=1.390165f
  25dc: v_sub_f32_e32 v43, 0xbec7c3b8, v43                   ; 0xbec7c3b8=-0.3901651f
  25e4: v_sub_f32_e32 v42, v42, v28
  25e8: v_rcp_f32_e32 v36, v36
  25ec: v_add_f32_e32 v37, v30, v44
  25f0: v_sub_f32_e32 v43, v43, v44
  25f4: v_rcp_f32_e32 v37, v37
  25f8: v_mul_legacy_f32_e32 v38, v35, v36
  25fc: v_fma_f32 v48, v33, v38, v31
  2604: v_mul_legacy_f32_e32 v30, v30, v37
  2608: v_mul_legacy_f32_e32 v37, v47, v45
  260c: v_fma_f32 v47, v47, v45, -v51
  2614: v_mul_legacy_f32_e32 v38, v48, v46
  2618: v_fma_f32 v50, v41, v30, v32
  2620: v_fma_f32 v46, v48, v46, -v52
  2628: v_fract_f32_e32 v47, v47
  262c: v_fract_f32_e32 v48, v49
  2630: v_mul_legacy_f32_e32 v39, v50, v45
  2634: image_gather4_lz v[30:33], v[37:38], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  263c: v_fma_f32 v45, v50, v45, -v51
  2644: v_fract_f32_e32 v46, v46
  2648: v_mul_legacy_f32_e32 v49, s16, v47
  264c: image_gather4_lz v[34:37], v[39:40], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2654: image_gather4_lz v[38:41], [v39,v38], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2660: v_fract_f32_e32 v45, v45
  2664: v_mul_legacy_f32_e32 v51, s17, v46
  2668: v_mul_legacy_f32_e32 v50, s17, v48
  266c: v_floor_f32_e32 v49, v49
  2670: v_mul_legacy_f32_e32 v52, s16, v45
  2674: v_floor_f32_e32 v51, v51
  2678: v_floor_f32_e32 v50, v50
  267c: v_fma_f32 v47, v47, s16, -v49
  2684: v_floor_f32_e32 v44, v52
  2688: v_fma_f32 v46, v46, s17, -v51
  2690: v_fma_f32 v48, v48, s17, -v50
  2698: v_sub_f32_e32 v49, 1.0, v47
  269c: v_fma_f32 v28, v45, s16, -v44
  26a4: v_mul_legacy_f32_e32 v45, v46, v47
  26a8: v_sub_f32_e32 v51, 1.0, v46
  26ac: v_mul_legacy_f32_e32 v50, v49, v46
  26b0: v_sub_f32_e32 v44, 1.0, v48
  26b4: v_mul_legacy_f32_e32 v53, v48, v28
  26b8: v_sub_f32_e32 v52, 1.0, v28
  26bc: v_mul_legacy_f32_e32 v49, v51, v49
  26c0: v_mul_legacy_f32_e32 v48, v52, v48
  26c4: s_waitcnt vmcnt(2)
  26c8: v_mul_legacy_f32_e32 v31, v31, v45
  26cc: v_mul_legacy_f32_e32 v45, v46, v28
  26d0: v_mul_legacy_f32_e32 v46, v52, v46
  26d4: s_waitcnt vmcnt(1)
  26d8: v_mul_legacy_f32_e32 v35, v35, v53
  26dc: v_fmac_f32_e32 v31, v30, v50
  26e0: v_mul_legacy_f32_e32 v30, v51, v47
  26e4: v_mul_legacy_f32_e32 v47, v44, v52
  26e8: v_fmac_f32_e32 v35, v34, v48
  26ec: v_fmac_f32_e32 v31, v33, v49
  26f0: s_waitcnt vmcnt(0)
  26f4: v_mul_legacy_f32_e32 v33, v39, v45
  26f8: v_mul_legacy_f32_e32 v34, v44, v28
  26fc: v_mul_legacy_f32_e32 v39, v51, v52
  2700: v_fmac_f32_e32 v35, v37, v47
  2704: v_fmac_f32_e32 v31, v32, v30
  2708: v_fmac_f32_e32 v33, v38, v46
  270c: v_sub_f32_e32 v47, 1.0, v43
  2710: v_mul_legacy_f32_e32 v38, v51, v28
  2714: v_fmac_f32_e32 v35, v36, v34
  2718: v_mul_legacy_f32_e32 v28, v31, v43
  271c: v_fmac_f32_e32 v33, v41, v39
  2720: v_sub_f32_e32 v30, v47, v42
  2724: v_fmac_f32_e32 v28, v35, v42
  2728: v_fmac_f32_e32 v33, v40, v38
  272c: v_fmac_f32_e32 v28, v33, v30
L_2730:
  2730: s_mov_b32 exec_lo, s18
  2734: v_sub_f32_e32 v31, v29, v28
  2738: v_fmac_f32_e32 v28, v31, v25
L_273c:
  273c: s_mov_b32 exec_lo, s34
  2740: v_mov_b32_e32 v25, 0
L_2744:
  2744: s_andn2_b32 exec_lo, s33, exec_lo
  2748: v_mov_b32_e32 v25, 1
  274c: s_mov_b32 exec_lo, s33
L_2750:
  2750: s_andn2_b32 exec_lo, s32, exec_lo
  2754: v_mov_b32_e32 v25, 1
  2758: s_mov_b32 exec_lo, s32
  275c: s_waitcnt lgkmcnt(0)
  2760: s_mov_b32 s18, exec_lo
  2764: v_cmpx_ne_u32_e32 0, v25
  2768: s_cbranch_execz 0xb5                                 ; -> L_2a40
  276c: s_buffer_load_dwordx4 s[0:3], s[68:71], 16
  2774: v_add_f32_e32 v25, s78, v11
  2778: v_add_f32_e32 v28, s79, v10
  277c: s_waitcnt lgkmcnt(0)
  2780: v_fma_f32 v25, s0, v25, s2
  2788: v_fma_f32 v29, s1, v28, s3
  2790: v_mov_b32_e32 v28, 0
  2794: v_cmp_gt_f32_e32 vcc_lo, 1.0, v25
  2798: v_cmp_gt_f32_e64 s0, 1.0, v29
  27a0: s_and_b32 s0, vcc_lo, s0
  27a4: s_and_saveexec_b32 s19, s0
  27a8: s_cbranch_execz 0xa5                                 ; -> L_2a40
  27ac: v_cmp_lt_f32_e32 vcc_lo, 0, v25
  27b0: v_cmp_lt_f32_e64 s0, 0, v29
  27b8: v_mov_b32_e32 v28, 0
  27bc: s_and_b32 s0, vcc_lo, s0
  27c0: s_and_saveexec_b32 s20, s0
  27c4: s_cbranch_execz 0x9e                                 ; -> L_2a40
  27c8: s_buffer_load_dwordx2 s[16:17], s[68:71], 72
  27d0: v_fract_f32_e32 v28, v29
  27d4: v_fract_f32_e32 v25, v25
  27d8: s_mov_b32 s0, 0x3f6d413d                             ; 0x3f6d413d=0.9267767f
  27e0: s_mov_b32 s1, 0xc00000
  27e8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  27f0: s_mov_b32 s3, 0
  27f4: s_waitcnt lgkmcnt(0)
  27f8: v_mul_legacy_f32_e32 v29, s17, v28
  27fc: v_mul_legacy_f32_e32 v30, s16, v25
  2800: v_rcp_f32_e32 v43, s16
  2804: v_cvt_i32_f32_e32 v29, v29
  2808: v_cvt_i32_f32_e32 v30, v30
  280c: v_rcp_f32_e32 v44, s17
  2810: v_cvt_f32_i32_e32 v29, v29
  2814: v_cvt_f32_i32_e32 v30, v30
  2818: v_mul_legacy_f32_e32 v49, 0x3eff0000, v43            ; 0x3eff0000=0.4980469f
  2820: v_add_f32_e32 v29, 0.5, v29
  2824: v_add_f32_e32 v30, 0.5, v30
  2828: v_mul_legacy_f32_e32 v50, 0x3eff0000, v44            ; 0x3eff0000=0.4980469f
  2830: v_fma_f32 v28, v28, s17, -v29
  2838: v_fma_f32 v25, v25, s16, -v30
  2840: v_cmp_gt_f32_e32 vcc_lo, 0, v28
  2844: v_cndmask_b32_e64 v31, 1.0, -1.0, vcc_lo
  284c: v_cmp_gt_f32_e32 vcc_lo, 0, v25
  2850: v_sub_f32_e32 v33, v28, v31
  2854: v_cndmask_b32_e64 v32, 1.0, -1.0, vcc_lo
  285c: v_mul_legacy_f32_e32 v28, v28, v28
  2860: v_sub_f32_e32 v47, v29, v31
  2864: v_mul_legacy_f32_e32 v35, v33, v33
  2868: v_sub_f32_e32 v34, v25, v32
  286c: v_mul_legacy_f32_e64 v33, 0x400d413d, |v33|          ; 0x400d413d=2.207107f
  2878: v_mul_legacy_f32_e32 v25, v25, v25
  287c: v_fma_f32 v41, 0xbfda827a, v28, s0                   ; 0xbfda827a=-1.707107f
  2888: v_sub_f32_e32 v45, v30, v32
  288c: v_mul_legacy_f32_e32 v36, v34, v34
  2890: v_mul_legacy_f32_e64 v34, 0x400d413d, |v34|          ; 0x400d413d=2.207107f
  289c: v_fma_f32 v40, 0x3f5a827a, v35, -v33                 ; 0x3f5a827a=0.8535534f
  28a8: v_fma_f32 v25, 0xbfda827a, v25, s0                   ; 0xbfda827a=-1.707107f
  28b4: s_movk_i32 s0, 0x92
  28b8: v_fma_f32 v42, 0x3f5a827a, v36, -v34                 ; 0x3f5a827a=0.8535534f
  28c4: v_add_f32_e32 v28, 0x3fb1f0ee, v40                   ; 0x3fb1f0ee=1.390165f
  28cc: v_sub_f32_e32 v40, 0xbec7c3b8, v40                   ; 0xbec7c3b8=-0.3901651f
  28d4: v_add_f32_e32 v38, 0x3fb1f0ee, v42                   ; 0x3fb1f0ee=1.390165f
  28dc: v_add_f32_e32 v34, v28, v41
  28e0: v_sub_f32_e32 v42, 0xbec7c3b8, v42                   ; 0xbec7c3b8=-0.3901651f
  28e8: v_sub_f32_e32 v40, v40, v41
  28ec: v_add_f32_e32 v35, v38, v25
  28f0: v_rcp_f32_e32 v34, v34
  28f4: v_sub_f32_e32 v25, v42, v25
  28f8: v_rcp_f32_e32 v35, v35
  28fc: v_mul_legacy_f32_e32 v28, v28, v34
  2900: v_mul_legacy_f32_e32 v33, v38, v35
  2904: v_fma_f32 v46, v31, v28, v29
  290c: v_mul_legacy_f32_e32 v35, v45, v43
  2910: v_mul_legacy_f32_e32 v38, v47, v44
  2914: v_fma_f32 v45, v45, v43, -v49
  291c: v_fma_f32 v48, v32, v33, v30
  2924: v_mul_legacy_f32_e32 v36, v46, v44
  2928: v_fma_f32 v47, v47, v44, -v50
  2930: v_fma_f32 v44, v46, v44, -v50
  2938: v_fract_f32_e32 v45, v45
  293c: v_mul_legacy_f32_e32 v37, v48, v43
  2940: image_gather4_lz v[28:31], v[35:36], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2948: v_fma_f32 v43, v48, v43, -v49
  2950: v_fract_f32_e32 v44, v44
  2954: v_fract_f32_e32 v46, v47
  2958: image_gather4_lz v[32:35], v[37:38], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2960: image_gather4_lz v[36:39], [v37,v36], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  296c: v_mul_legacy_f32_e32 v47, s16, v45
  2970: v_mul_legacy_f32_e32 v49, s17, v44
  2974: v_fract_f32_e32 v43, v43
  2978: v_mul_legacy_f32_e32 v48, s17, v46
  297c: v_floor_f32_e32 v47, v47
  2980: v_floor_f32_e32 v49, v49
  2984: v_mul_legacy_f32_e32 v50, s16, v43
  2988: v_floor_f32_e32 v48, v48
  298c: v_fma_f32 v45, v45, s16, -v47
  2994: v_fma_f32 v44, v44, s17, -v49
  299c: v_floor_f32_e32 v42, v50
  29a0: v_fma_f32 v46, v46, s17, -v48
  29a8: v_sub_f32_e32 v47, 1.0, v45
  29ac: v_sub_f32_e32 v49, 1.0, v44
  29b0: v_fma_f32 v41, v43, s16, -v42
  29b8: v_mul_legacy_f32_e32 v43, v44, v45
  29bc: v_sub_f32_e32 v42, 1.0, v46
  29c0: v_mul_legacy_f32_e32 v48, v47, v44
  29c4: v_mul_legacy_f32_e32 v47, v49, v47
  29c8: v_mul_legacy_f32_e32 v51, v46, v41
  29cc: v_sub_f32_e32 v50, 1.0, v41
  29d0: v_mul_legacy_f32_e32 v46, v50, v46
  29d4: s_waitcnt vmcnt(2)
  29d8: v_mul_legacy_f32_e32 v29, v29, v43
  29dc: v_mul_legacy_f32_e32 v43, v44, v41
  29e0: v_mul_legacy_f32_e32 v44, v50, v44
  29e4: s_waitcnt vmcnt(1)
  29e8: v_mul_legacy_f32_e32 v33, v33, v51
  29ec: v_fmac_f32_e32 v29, v28, v48
  29f0: v_mul_legacy_f32_e32 v28, v49, v45
  29f4: v_mul_legacy_f32_e32 v45, v42, v50
  29f8: v_fmac_f32_e32 v33, v32, v46
  29fc: s_waitcnt vmcnt(0)
  2a00: v_mul_legacy_f32_e32 v46, v37, v43
  2a04: v_fmac_f32_e32 v29, v31, v47
  2a08: v_mul_legacy_f32_e32 v32, v42, v41
  2a0c: v_mul_legacy_f32_e32 v37, v49, v50
  2a10: v_fmac_f32_e32 v33, v35, v45
  2a14: v_fmac_f32_e32 v46, v36, v44
  2a18: v_fmac_f32_e32 v29, v30, v28
  2a1c: v_sub_f32_e32 v30, 1.0, v25
  2a20: v_mul_legacy_f32_e32 v35, v49, v41
  2a24: v_fmac_f32_e32 v33, v34, v32
  2a28: v_fmac_f32_e32 v46, v39, v37
  2a2c: v_mul_legacy_f32_e32 v28, v29, v25
  2a30: v_sub_f32_e32 v25, v30, v40
  2a34: v_fmac_f32_e32 v46, v38, v35
  2a38: v_fmac_f32_e32 v28, v33, v40
  2a3c: v_fmac_f32_e32 v28, v46, v25
L_2a40:
  2a40: s_mov_b32 exec_lo, s18
  2a44: s_buffer_load_dwordx4 s[0:3], s[68:71], 32
  2a4c: v_add_f32_e32 v25, s78, v11
  2a50: v_add_f32_e32 v30, s79, v10
  2a54: s_waitcnt lgkmcnt(0)
  2a58: v_fma_f32 v29, s0, v25, s2
  2a60: v_fma_f32 v25, s1, v30, s3
  2a68: v_mov_b32_e32 v30, 0
  2a6c: v_cmp_gt_f32_e32 vcc_lo, 1.0, v29
  2a70: v_cmp_gt_f32_e64 s0, 1.0, v25
  2a78: s_and_b32 s0, vcc_lo, s0
  2a7c: s_and_saveexec_b32 s18, s0
  2a80: s_cbranch_execz 0xb4                                 ; -> L_2d54
  2a84: v_cmp_lt_f32_e32 vcc_lo, 0, v29
  2a88: v_cmp_lt_f32_e64 s0, 0, v25
  2a90: v_mov_b32_e32 v30, 0
  2a94: s_and_b32 s0, vcc_lo, s0
  2a98: s_and_saveexec_b32 s19, s0
  2a9c: s_cbranch_execz 0xad                                 ; -> L_2d54
  2aa0: s_buffer_load_dwordx2 s[16:17], s[68:71], 80
  2aa8: v_fract_f32_e32 v30, v25
  2aac: v_fract_f32_e32 v31, v29
  2ab0: s_mov_b32 s0, 0x3f6d413d                             ; 0x3f6d413d=0.9267767f
  2ab8: s_load_dwordx8 s[8:15], s[4:5], 0x1160
  2ac0: s_mov_b32 s1, 0xc00000
  2ac8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  2ad0: s_mov_b32 s3, 0
  2ad4: v_fma_f32 v29, v29, 2.0, -1.0
  2adc: v_fma_f32 v25, v25, 2.0, -1.0
  2ae4: v_sub_f32_e64 v29, 1.0, |v29|
  2aec: v_sub_f32_e64 v25, 1.0, |v25|
  2af4: v_min_f32_e32 v25, v29, v25
  2af8: s_waitcnt lgkmcnt(0)
  2afc: v_mul_legacy_f32_e32 v32, s17, v30
  2b00: v_mul_legacy_f32_e32 v33, s16, v31
  2b04: v_rcp_f32_e32 v47, s17
  2b08: v_mul_legacy_f32_e64 v25, 0x40555555, v25 clamp      ; 0x40555555=3.333333f
  2b14: v_cvt_i32_f32_e32 v32, v32
  2b18: v_cvt_i32_f32_e32 v33, v33
  2b1c: v_cvt_f32_i32_e32 v32, v32
  2b20: v_cvt_f32_i32_e32 v33, v33
  2b24: v_mul_legacy_f32_e32 v53, 0x3eff0000, v47            ; 0x3eff0000=0.4980469f
  2b2c: v_add_f32_e32 v32, 0.5, v32
  2b30: v_add_f32_e32 v33, 0.5, v33
  2b34: v_fma_f32 v39, v30, s17, -v32
  2b3c: v_fma_f32 v46, v31, s16, -v33
  2b44: v_cmp_gt_f32_e32 vcc_lo, 0, v39
  2b48: v_mul_legacy_f32_e32 v30, v39, v39
  2b4c: v_mul_legacy_f32_e32 v31, v46, v46
  2b50: v_cndmask_b32_e64 v41, 1.0, -1.0, vcc_lo
  2b58: v_cmp_gt_f32_e32 vcc_lo, 0, v46
  2b5c: v_fma_f32 v43, 0xbfda827a, v30, s0                   ; 0xbfda827a=-1.707107f
  2b68: v_fma_f32 v45, 0xbfda827a, v31, s0                   ; 0xbfda827a=-1.707107f
  2b74: s_movk_i32 s0, 0x92
  2b78: v_sub_f32_e32 v36, v39, v41
  2b7c: v_cndmask_b32_e64 v40, 1.0, -1.0, vcc_lo
  2b84: v_sub_f32_e32 v50, v32, v41
  2b88: v_mul_legacy_f32_e32 v38, v36, v36
  2b8c: v_sub_f32_e32 v37, v46, v40
  2b90: v_mul_legacy_f32_e64 v36, 0x400d413d, |v36|          ; 0x400d413d=2.207107f
  2b9c: v_rcp_f32_e32 v46, s16
  2ba0: v_sub_f32_e32 v48, v33, v40
  2ba4: v_mul_legacy_f32_e32 v39, v37, v37
  2ba8: v_mul_legacy_f32_e64 v37, 0x400d413d, |v37|          ; 0x400d413d=2.207107f
  2bb4: v_fma_f32 v42, 0x3f5a827a, v38, -v36                 ; 0x3f5a827a=0.8535534f
  2bc0: v_fma_f32 v44, 0x3f5a827a, v39, -v37                 ; 0x3f5a827a=0.8535534f
  2bcc: v_add_f32_e32 v30, 0x3fb1f0ee, v42                   ; 0x3fb1f0ee=1.390165f
  2bd4: v_mul_legacy_f32_e32 v52, 0x3eff0000, v46            ; 0x3eff0000=0.4980469f
  2bdc: v_sub_f32_e32 v42, 0xbec7c3b8, v42                   ; 0xbec7c3b8=-0.3901651f
  2be4: v_add_f32_e32 v31, 0x3fb1f0ee, v44                   ; 0x3fb1f0ee=1.390165f
  2bec: v_add_f32_e32 v36, v30, v43
  2bf0: v_sub_f32_e32 v44, 0xbec7c3b8, v44                   ; 0xbec7c3b8=-0.3901651f
  2bf8: v_sub_f32_e32 v42, v42, v43
  2bfc: v_add_f32_e32 v37, v31, v45
  2c00: v_rcp_f32_e32 v36, v36
  2c04: v_sub_f32_e32 v44, v44, v45
  2c08: v_rcp_f32_e32 v37, v37
  2c0c: v_mul_legacy_f32_e32 v30, v30, v36
  2c10: v_mul_legacy_f32_e32 v31, v31, v37
  2c14: v_fma_f32 v49, v41, v30, v32
  2c1c: v_mul_legacy_f32_e32 v37, v48, v46
  2c20: v_fma_f32 v48, v48, v46, -v52
  2c28: v_fma_f32 v51, v40, v31, v33
  2c30: v_mul_legacy_f32_e32 v38, v49, v47
  2c34: v_mul_legacy_f32_e32 v40, v50, v47
  2c38: v_fma_f32 v50, v50, v47, -v53
  2c40: v_fma_f32 v47, v49, v47, -v53
  2c48: v_mul_legacy_f32_e32 v39, v51, v46
  2c4c: image_gather4_lz v[30:33], v[37:38], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2c54: v_fma_f32 v46, v51, v46, -v52
  2c5c: v_fract_f32_e32 v48, v48
  2c60: v_fract_f32_e32 v47, v47
  2c64: image_gather4_lz v[34:37], v[39:40], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2c6c: image_gather4_lz v[38:41], [v39,v38], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2c78: v_fract_f32_e32 v49, v50
  2c7c: v_mul_legacy_f32_e32 v50, s16, v48
  2c80: v_mul_legacy_f32_e32 v52, s17, v47
  2c84: v_fract_f32_e32 v46, v46
  2c88: v_mul_legacy_f32_e32 v51, s17, v49
  2c8c: v_floor_f32_e32 v50, v50
  2c90: v_floor_f32_e32 v52, v52
  2c94: v_mul_legacy_f32_e32 v53, s16, v46
  2c98: v_floor_f32_e32 v51, v51
  2c9c: v_fma_f32 v48, v48, s16, -v50
  2ca4: v_fma_f32 v47, v47, s17, -v52
  2cac: v_floor_f32_e32 v45, v53
  2cb0: v_fma_f32 v49, v49, s17, -v51
  2cb8: v_sub_f32_e32 v50, 1.0, v48
  2cbc: v_sub_f32_e32 v52, 1.0, v47
  2cc0: v_fma_f32 v43, v46, s16, -v45
  2cc8: v_mul_legacy_f32_e32 v46, v47, v48
  2ccc: v_sub_f32_e32 v45, 1.0, v49
  2cd0: v_mul_legacy_f32_e32 v51, v50, v47
  2cd4: v_mul_legacy_f32_e32 v50, v52, v50
  2cd8: v_mul_legacy_f32_e32 v54, v49, v43
  2cdc: v_sub_f32_e32 v53, 1.0, v43
  2ce0: v_mul_legacy_f32_e32 v49, v53, v49
  2ce4: s_waitcnt vmcnt(2)
  2ce8: v_mul_legacy_f32_e32 v31, v31, v46
  2cec: v_mul_legacy_f32_e32 v46, v47, v43
  2cf0: v_mul_legacy_f32_e32 v47, v53, v47
  2cf4: s_waitcnt vmcnt(1)
  2cf8: v_mul_legacy_f32_e32 v35, v35, v54
  2cfc: v_fmac_f32_e32 v31, v30, v51
  2d00: s_waitcnt vmcnt(0)
  2d04: v_mul_legacy_f32_e32 v46, v39, v46
  2d08: v_mul_legacy_f32_e32 v30, v52, v48
  2d0c: v_mul_legacy_f32_e32 v48, v45, v53
  2d10: v_fmac_f32_e32 v35, v34, v49
  2d14: v_fmac_f32_e32 v31, v33, v50
  2d18: v_mul_legacy_f32_e32 v34, v45, v43
  2d1c: v_fmac_f32_e32 v46, v38, v47
  2d20: v_mul_legacy_f32_e32 v39, v52, v53
  2d24: v_fmac_f32_e32 v35, v37, v48
  2d28: v_fmac_f32_e32 v31, v32, v30
  2d2c: v_sub_f32_e32 v47, 1.0, v44
  2d30: v_mul_legacy_f32_e32 v43, v52, v43
  2d34: v_fmac_f32_e32 v46, v41, v39
  2d38: v_fmac_f32_e32 v35, v36, v34
  2d3c: v_mul_legacy_f32_e32 v36, v31, v44
  2d40: v_sub_f32_e32 v29, v47, v42
  2d44: v_fmac_f32_e32 v46, v40, v43
  2d48: v_fmac_f32_e32 v36, v35, v42
  2d4c: v_fmac_f32_e32 v36, v46, v29
  2d50: v_mul_legacy_f32_e32 v30, v36, v25
L_2d54:
  2d54: s_mov_b32 exec_lo, s18
  2d58: v_add_f32_e32 v25, v30, v28
  2d5c: v_cmp_lt_u32_e32 vcc_lo, 4, v3
  2d60: v_mov_b32_e32 v28, 0
  2d64: v_fmac_f32_e32 v4, v25, v23
  2d68: v_mov_b32_e32 v25, -1.0
  2d6c: s_cbranch_vccnz 81                                   ; -> L_2eb4
  2d70: s_buffer_load_dwordx4 s[72:75], s[56:59], 0x1b0
  2d78: v_mov_b32_e32 v31, 0
  2d7c: s_mov_b32 s16, exec_lo
  2d80: s_waitcnt lgkmcnt(0)
  2d84: v_rcp_f32_e32 v25, s72
  2d88: v_subrev_f32_e32 v28, s74, v11
  2d8c: v_subrev_f32_e32 v30, s75, v10
  2d90: v_rcp_f32_e32 v29, s73
  2d94: v_mul_legacy_f32_e32 v28, v28, v25
  2d98: v_mul_legacy_f32_e32 v29, v30, v29
  2d9c: v_fma_f32 v25, v28, 2.0, -1.0
  2da4: v_fma_f32 v30, v29, 2.0, -1.0
  2dac: v_max_f32_e64 v25, |v25|, |v30| clamp
  2db4: v_add_f32_e32 v25, 0xbf4ccccd, v25                   ; 0xbf4ccccd=-0.8f
  2dbc: v_mul_legacy_f32_e64 v25, 0x40a00001, v25 clamp      ; 0x40a00001=5f
  2dc8: v_fmaak_f32 v30, -2.0, v25, 0x40400000               ; 0x40400000=3f
  2dd0: v_mul_legacy_f32_e32 v25, v25, v25
  2dd4: v_mul_legacy_f32_e32 v25, v25, v30
  2dd8: v_cmpx_gt_f32_e32 1.0, v25
  2ddc: s_cbranch_execz 15                                   ; -> L_2e1c
  2de0: s_load_dwordx8 s[8:15], s[4:5], 0xa80
  2de8: v_sub_f32_e32 v29, 1.0, v29
  2dec: s_movk_i32 s0, 0x92
  2df0: s_mov_b32 s1, 0xc00000
  2df8: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  2e00: s_mov_b32 s3, 0
  2e04: s_waitcnt lgkmcnt(0)
  2e08: image_sample_lz v28, v[28:29], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2e10: v_sub_f32_e32 v29, 1.0, v25
  2e14: s_waitcnt vmcnt(0)
  2e18: v_mul_legacy_f32_e32 v31, v28, v29
L_2e1c:
  2e1c: s_mov_b32 exec_lo, s16
  2e20: s_load_dwordx8 s[24:31], s[4:5], 0x1120
  2e28: s_mov_b32 s8, exec_lo
  2e2c: v_cmpx_lt_f32_e32 0, v25
  2e30: s_cbranch_execz 20                                   ; -> L_2e84
  2e34: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x1c0
  2e3c: s_waitcnt lgkmcnt(0)
  2e40: v_rcp_f32_e32 v28, s0
  2e44: v_subrev_f32_e32 v30, s2, v11
  2e48: v_subrev_f32_e32 v32, s3, v10
  2e4c: s_movk_i32 s0, 0x92
  2e50: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  2e58: v_rcp_f32_e32 v29, s1
  2e5c: s_mov_b32 s1, 0xc00000
  2e64: s_mov_b32 s3, 0
  2e68: v_mul_legacy_f32_e32 v28, v30, v28
  2e6c: v_fma_f32 v29, -v32, v29, 1.0
  2e74: image_sample_lz v28, v[28:29], s[24:31], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2e7c: s_waitcnt vmcnt(0)
  2e80: v_fmac_f32_e32 v31, v28, v25
L_2e84:
  2e84: s_mov_b32 exec_lo, s8
  2e88: v_cmp_ne_u32_e32 vcc_lo, 0, v3
  2e8c: v_mov_b32_e32 v25, -1.0
  2e90: v_mov_b32_e32 v38, 0
  2e94: s_cbranch_vccz 11                                    ; -> L_2ec4
  2e98: v_mov_b32_e32 v37, v38
  2e9c: v_mov_b32_e32 v39, v38
  2ea0: v_mov_b32_e32 v30, v9
  2ea4: v_mov_b32_e32 v31, v8
  2ea8: v_mov_b32_e32 v28, v38
  2eac: v_mov_b32_e32 v29, v38
  2eb0: s_branch 0x719                                       ; -> L_4b18
L_2eb4:
  2eb4: v_mov_b32_e32 v30, v9
  2eb8: v_mov_b32_e32 v31, v8
  2ebc: v_mov_b32_e32 v29, v28
  2ec0: s_branch 0xd6d                                       ; -> L_6478
L_2ec4:
  2ec4: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x1f8
  2ecc: v_mul_legacy_f32_e32 v32, 0x44c80000, v31            ; 0x44c80000=1600f
  2ed4: v_mov_b32_e32 v29, 0
  2ed8: s_mov_b32 s20, exec_lo
  2edc: v_mov_b32_e32 v28, v29
  2ee0: v_mov_b32_e32 v30, v29
  2ee4: s_waitcnt lgkmcnt(0)
  2ee8: v_rcp_f32_e32 v31, s2
  2eec: v_subrev_f32_e32 v25, s0, v11
  2ef0: v_subrev_f32_e32 v33, s1, v10
  2ef4: v_rcp_f32_e32 v34, s3
  2ef8: v_mul_legacy_f32_e32 v31, v25, v31
  2efc: v_mul_legacy_f32_e32 v33, v33, v34
  2f00: v_fma_f32 v25, v31, 2.0, -1.0
  2f08: v_fma_f32 v34, v33, 2.0, -1.0
  2f10: v_max_f32_e64 v25, |v25|, |v34| clamp
  2f18: v_add_f32_e32 v25, 0xbf4ccccd, v25                   ; 0xbf4ccccd=-0.8f
  2f20: v_mul_legacy_f32_e64 v25, 0x40a00001, v25 clamp      ; 0x40a00001=5f
  2f2c: v_fmaak_f32 v34, -2.0, v25, 0x40400000               ; 0x40400000=3f
  2f34: v_mul_legacy_f32_e32 v25, v25, v25
  2f38: v_mul_legacy_f32_e32 v25, v25, v34
  2f3c: v_cmpx_gt_f32_e32 1.0, v25
  2f40: s_cbranch_execz 0x7d                                 ; -> L_3138
  2f44: s_buffer_load_dwordx2 s[18:19], s[56:59], 0x200
  2f4c: v_mul_legacy_f32_e32 v28, 0.5, v31
  2f50: v_sub_f32_e64 v30, 1.0, v33 div:2
  2f58: s_load_dwordx8 s[8:15], s[4:5], 0x600
  2f60: s_movk_i32 s16, 0x92
  2f64: s_mov_b32 s17, 0xc00000
  2f6c: s_waitcnt lgkmcnt(0)
  2f70: v_fma_f32 v29, v28, s18, -0.5
  2f78: v_fma_f32 v30, v30, s19, -0.5
  2f80: v_floor_f32_e32 v29, v29
  2f84: v_fract_f32_e32 v33, v30
  2f88: v_floor_f32_e32 v30, v30
  2f8c: v_sub_f32_e32 v31, -0.5, v29
  2f90: v_mul_legacy_f32_e32 v34, v33, v33
  2f94: v_add_f32_e32 v41, -0.5, v30
  2f98: v_add_f32_e32 v46, 0x3fc00000, v29                   ; 0x3fc00000=1.5f
  2fa0: v_add_f32_e32 v30, 0x3fc00000, v30                   ; 0x3fc00000=1.5f
  2fa8: v_fmac_f32_e32 v31, s18, v28
  2fac: v_sub_f32_e32 v28, 1.0, v33
  2fb0: v_mul_legacy_f32_e32 v33, v34, v33
  2fb4: v_fma_f32 v34, 0xc0c00000, v34, 4.0                  ; 0xc0c00000=-6f
  2fc0: v_sub_f32_e32 v35, 1.0, v31
  2fc4: v_mul_legacy_f32_e32 v37, v31, v31
  2fc8: v_mul_legacy_f32_e32 v47, v28, v28
  2fcc: v_fmac_f32_e32 v34, 0x40400000, v33                  ; 0x40400000=3f
  2fd4: v_mul_legacy_f32_e32 v33, 0x3e2aaaab, v33            ; 0x3e2aaaab=0.1666667f
  2fdc: v_mul_legacy_f32_e32 v38, v35, v35
  2fe0: v_mul_legacy_f32_e32 v31, v37, v31
  2fe4: v_fma_f32 v37, 0xc0c00000, v37, 4.0                  ; 0xc0c00000=-6f
  2ff0: v_mul_legacy_f32_e32 v39, v47, v28
  2ff4: v_mul_legacy_f32_e32 v40, v38, v35
  2ff8: v_fmac_f32_e32 v37, 0x40400000, v31                  ; 0x40400000=3f
  3000: v_fma_f32 v42, 0xbe2aaaab, v39, 1.0                  ; 0xbe2aaaab=-0.1666667f
  300c: v_mul_legacy_f32_e32 v39, 0x3e2aaaab, v34            ; 0x3e2aaaab=0.1666667f
  3014: v_fma_f32 v43, 0xbe2aaaab, v40, 1.0                  ; 0xbe2aaaab=-0.1666667f
  3020: v_fmac_f32_e32 v42, 0xbe2aaaab, v34                  ; 0xbe2aaaab=-0.1666667f
  3028: v_fmac_f32_e32 v34, v47, v28
  302c: v_mul_legacy_f32_e32 v47, 0x3e2aaaab, v37            ; 0x3e2aaaab=0.1666667f
  3034: v_fmac_f32_e32 v43, 0xbe2aaaab, v37                  ; 0xbe2aaaab=-0.1666667f
  303c: v_fmac_f32_e32 v37, v38, v35
  3040: v_add_f32_e32 v38, -0.5, v29
  3044: v_mul_legacy_f32_e32 v44, 0x3e2aaaab, v34            ; 0x3e2aaaab=0.1666667f
  304c: v_rcp_f32_e64 v34, s18 mul:2
  3054: v_mul_legacy_f32_e32 v28, 0x3e2aaaab, v31            ; 0x3e2aaaab=0.1666667f
  305c: v_mul_legacy_f32_e32 v45, 0x3e2aaaab, v37            ; 0x3e2aaaab=0.1666667f
  3064: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  306c: v_rcp_f32_e32 v35, v44
  3070: v_rcp_f32_e32 v36, v45
  3074: v_rcp_f32_e64 v37, s19 mul:2
  307c: v_fmac_f32_e32 v41, v39, v35
  3080: s_mov_b32 s19, 0
  3084: v_rcp_f32_e32 v40, v42
  3088: v_fmac_f32_e32 v38, v47, v36
  308c: v_rcp_f32_e32 v29, v43
  3090: v_mul_legacy_f32_e32 v36, v41, v37
  3094: v_mul_legacy_f32_e32 v35, v38, v34
  3098: v_fmac_f32_e32 v30, v33, v40
  309c: v_fmac_f32_e32 v46, v28, v29
  30a0: v_mul_legacy_f32_e32 v40, v30, v37
  30a4: image_sample_lz v[28:30], v[35:36], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  30ac: v_mul_legacy_f32_e32 v39, v46, v34
  30b0: image_sample_lz v[33:35], [v35,v40], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  30bc: image_sample_lz v[36:38], [v39,v36], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  30c8: image_sample_lz v[39:41], v[39:40], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  30d0: s_waitcnt vmcnt(3)
  30d4: v_mul_legacy_f32_e32 v46, v28, v45
  30d8: v_mul_legacy_f32_e32 v29, v29, v45
  30dc: v_mul_legacy_f32_e32 v30, v30, v45
  30e0: s_waitcnt vmcnt(2)
  30e4: v_mul_legacy_f32_e32 v31, v33, v45
  30e8: v_mul_legacy_f32_e32 v33, v34, v45
  30ec: v_mul_legacy_f32_e32 v34, v35, v45
  30f0: s_waitcnt vmcnt(1)
  30f4: v_fmac_f32_e32 v46, v36, v43
  30f8: v_fmac_f32_e32 v29, v37, v43
  30fc: v_fmac_f32_e32 v30, v38, v43
  3100: s_waitcnt vmcnt(0)
  3104: v_fmac_f32_e32 v31, v39, v43
  3108: v_fmac_f32_e32 v33, v40, v43
  310c: v_mul_legacy_f32_e32 v37, v46, v44
  3110: v_mul_legacy_f32_e32 v39, v29, v44
  3114: v_fmac_f32_e32 v34, v41, v43
  3118: v_mul_legacy_f32_e32 v35, v30, v44
  311c: v_sub_f32_e32 v36, 1.0, v25
  3120: v_fmac_f32_e32 v37, v31, v42
  3124: v_fmac_f32_e32 v39, v33, v42
  3128: v_fmac_f32_e32 v35, v34, v42
  312c: v_mul_legacy_f32_e32 v30, v37, v36
  3130: v_mul_legacy_f32_e32 v28, v39, v36
  3134: v_mul_legacy_f32_e32 v29, v35, v36
L_3138:
  3138: s_mov_b32 exec_lo, s20
  313c: s_load_dwordx8 s[8:15], s[4:5], 0x500
  3144: s_mov_b32 s22, exec_lo
  3148: v_cmpx_lt_f32_e32 0, v25
  314c: s_cbranch_execz 0x7d                                 ; -> L_3344
  3150: s_buffer_load_dwordx4 s[16:19], s[56:59], 0x1e8
  3158: s_buffer_load_dwordx2 s[20:21], s[56:59], 0x208
  3160: s_waitcnt lgkmcnt(0)
  3164: v_rcp_f32_e32 v34, s18
  3168: v_subrev_f32_e32 v31, s16, v11
  316c: v_subrev_f32_e32 v33, s17, v10
  3170: s_movk_i32 s16, 0x92
  3174: s_mov_b32 s17, 0xc00000
  317c: v_rcp_f32_e32 v35, s19
  3180: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3188: s_mov_b32 s19, 0
  318c: v_mul_legacy_f32_e32 v31, v31, v34
  3190: v_rcp_f32_e32 v34, s20
  3194: v_fma_f32 v33, -v33, v35, 1.0
  319c: v_fma_f32 v31, s20, v31, -0.5
  31a4: v_rcp_f32_e32 v35, s21
  31a8: v_fma_f32 v33, s21, v33, -0.5
  31b0: v_floor_f32_e32 v36, v31
  31b4: v_fract_f32_e32 v31, v31
  31b8: v_floor_f32_e32 v37, v33
  31bc: v_fract_f32_e32 v33, v33
  31c0: v_mul_legacy_f32_e32 v38, v31, v31
  31c4: v_mul_legacy_f32_e32 v39, v33, v33
  31c8: v_mul_legacy_f32_e32 v40, v38, v31
  31cc: v_sub_f32_e32 v31, 1.0, v31
  31d0: v_fma_f32 v38, 0xc0c00000, v38, 4.0                  ; 0xc0c00000=-6f
  31dc: v_mul_legacy_f32_e32 v41, v39, v33
  31e0: v_sub_f32_e32 v33, 1.0, v33
  31e4: v_mul_legacy_f32_e32 v42, v31, v31
  31e8: v_fma_f32 v39, 0xc0c00000, v39, 4.0                  ; 0xc0c00000=-6f
  31f4: v_fmac_f32_e32 v38, 0x40400000, v40                  ; 0x40400000=3f
  31fc: v_mul_legacy_f32_e32 v40, 0x3e2aaaab, v40            ; 0x3e2aaaab=0.1666667f
  3204: v_mul_legacy_f32_e32 v43, v33, v33
  3208: v_mul_legacy_f32_e32 v44, v42, v31
  320c: v_fmac_f32_e32 v39, 0x40400000, v41                  ; 0x40400000=3f
  3214: v_mul_legacy_f32_e32 v46, 0x3e2aaaab, v38            ; 0x3e2aaaab=0.1666667f
  321c: v_mul_legacy_f32_e32 v41, 0x3e2aaaab, v41            ; 0x3e2aaaab=0.1666667f
  3224: v_mul_legacy_f32_e32 v45, v43, v33
  3228: v_fma_f32 v48, 0xbe2aaaab, v44, 1.0                  ; 0xbe2aaaab=-0.1666667f
  3234: v_mul_legacy_f32_e32 v47, 0x3e2aaaab, v39            ; 0x3e2aaaab=0.1666667f
  323c: v_fma_f32 v45, 0xbe2aaaab, v45, 1.0                  ; 0xbe2aaaab=-0.1666667f
  3248: v_fmac_f32_e32 v48, 0xbe2aaaab, v38                  ; 0xbe2aaaab=-0.1666667f
  3250: v_fmac_f32_e32 v38, v42, v31
  3254: v_add_f32_e32 v42, -0.5, v37
  3258: v_fmac_f32_e32 v45, 0xbe2aaaab, v39                  ; 0xbe2aaaab=-0.1666667f
  3260: v_fmac_f32_e32 v39, v43, v33
  3264: v_mul_legacy_f32_e32 v31, 0x3e2aaaab, v38            ; 0x3e2aaaab=0.1666667f
  326c: v_rcp_f32_e32 v44, v48
  3270: v_mul_legacy_f32_e32 v50, 0x3e2aaaab, v39            ; 0x3e2aaaab=0.1666667f
  3278: v_add_f32_e32 v39, -0.5, v36
  327c: v_rcp_f32_e32 v38, v31
  3280: v_rcp_f32_e32 v33, v50
  3284: v_rcp_f32_e32 v49, v45
  3288: v_fmac_f32_e32 v39, v46, v38
  328c: v_fmac_f32_e32 v42, v47, v33
  3290: v_add_f32_e32 v33, 0x3fc00000, v36                   ; 0x3fc00000=1.5f
  3298: v_add_f32_e32 v36, 0x3fc00000, v37                   ; 0x3fc00000=1.5f
  32a0: v_mul_legacy_f32_e32 v38, v39, v34
  32a4: v_mul_legacy_f32_e32 v39, v42, v35
  32a8: v_fmac_f32_e32 v33, v40, v44
  32ac: v_fmac_f32_e32 v36, v41, v49
  32b0: v_mul_legacy_f32_e32 v42, v33, v34
  32b4: v_mul_legacy_f32_e32 v43, v36, v35
  32b8: image_sample_lz v[33:35], v[38:39], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  32c0: image_sample_lz v[36:38], [v38,v43], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  32cc: image_sample_lz v[39:41], [v42,v39], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  32d8: image_sample_lz v[42:44], v[42:43], s[8:15], s[16:19] dmask:0xe dim:SQ_RSRC_IMG_2D
  32e0: s_waitcnt vmcnt(3)
  32e4: v_mul_legacy_f32_e32 v33, v33, v31
  32e8: v_mul_legacy_f32_e32 v47, v34, v31
  32ec: v_mul_legacy_f32_e32 v35, v35, v31
  32f0: s_waitcnt vmcnt(2)
  32f4: v_mul_legacy_f32_e32 v37, v37, v31
  32f8: v_mul_legacy_f32_e32 v38, v38, v31
  32fc: s_waitcnt vmcnt(1)
  3300: v_fmac_f32_e32 v33, v39, v48
  3304: v_fmac_f32_e32 v47, v40, v48
  3308: v_fmac_f32_e32 v35, v41, v48
  330c: v_mul_legacy_f32_e32 v39, v36, v31
  3310: s_waitcnt vmcnt(0)
  3314: v_fmac_f32_e32 v37, v43, v48
  3318: v_mul_legacy_f32_e32 v40, v33, v50
  331c: v_mul_legacy_f32_e32 v34, v47, v50
  3320: v_mul_legacy_f32_e32 v35, v35, v50
  3324: v_fmac_f32_e32 v39, v42, v48
  3328: v_fmac_f32_e32 v38, v44, v48
  332c: v_fmac_f32_e32 v34, v37, v45
  3330: v_fmac_f32_e32 v40, v39, v45
  3334: v_fmac_f32_e32 v35, v38, v45
  3338: v_fmac_f32_e32 v28, v34, v25
  333c: v_fmac_f32_e32 v30, v40, v25
  3340: v_fmac_f32_e32 v29, v35, v25
L_3344:
  3344: s_mov_b32 exec_lo, s22
  3348: v_fma_f32 v25, v30, 2.0, -1.0
  3350: s_buffer_load_dword s32, s[56:59], 0x1e4
  3358: v_fma_f32 v29, v29, 2.0, -1.0
  3360: v_mul_legacy_f32_e32 v31, v25, v25
  3364: v_fmac_f32_e32 v31, v29, v29
  3368: v_mul_legacy_f32_e32 v29, 0x437f0000, v28            ; 0x437f0000=255f
  3370: v_sqrt_f32_e32 v25, v31
  3374: v_cvt_u32_f32_e32 v29, v29
  3378: s_waitcnt lgkmcnt(0)
  337c: v_cmp_eq_f32_e64 s16, s32, 0
  3384: v_add_f32_e32 v25, 0xbe20a0a1, v25                   ; 0xbe20a0a1=-0.1568628f
  338c: v_cndmask_b32_e64 v31, 0, 1.0, s16
  3394: s_mov_b32 s16, exec_lo
  3398: v_mul_legacy_f32_e64 v30, 0x3f97d05f, v25 clamp      ; 0x3f97d05f=1.186046f
  33a4: v_lshrrev_b32_e32 v25, 6, v29
  33a8: v_mul_legacy_f32_e32 v29, v31, v30
  33ac: v_cmpx_eq_u32_e32 3, v25
  33b0: v_mul_legacy_f32_e32 v30, 0x437f0000, v28            ; 0x437f0000=255f
  33b8: v_mul_legacy_f32_e32 v28, 0x40ff0000, v28            ; 0x40ff0000=7.96875f
  33c0: v_cvt_u32_f32_e32 v30, v30
  33c4: v_bfe_u32 v33, v30, 5, 1
  33cc: s_andn2_b32 exec_lo, s16, exec_lo
  33d0: v_cmp_eq_u32_e32 vcc_lo, 0, v25
  33d4: v_mul_legacy_f32_e32 v28, 0x407f0000, v28            ; 0x407f0000=3.984375f
  33dc: v_cndmask_b32_e64 v33, 0, 1, vcc_lo
  33e4: s_mov_b32 exec_lo, s16
  33e8: s_buffer_load_dwordx4 s[16:19], s[56:59], 0x230
  33f0: v_cmp_eq_u32_e32 vcc_lo, 1, v25
  33f4: v_fract_f32_e32 v28, v28
  33f8: s_waitcnt lgkmcnt(0)
  33fc: v_mov_b32_e32 v30, s17
  3400: v_cndmask_b32_e32 v30, s16, v30, vcc_lo
  3404: v_cmp_eq_u32_e32 vcc_lo, 2, v25
  3408: s_mov_b32 s16, 0x42700000                            ; 0x42700000=60f
  3410: v_cndmask_b32_e64 v30, v30, s18, vcc_lo
  3418: v_cmp_eq_u32_e32 vcc_lo, 3, v25
  341c: v_fma_f32 v25, v28, s16, 0xc0a00000                  ; 0xc0a00000=-5f
  3428: s_mov_b32 s16, exec_lo
  342c: v_cndmask_b32_e64 v36, v30, s19, vcc_lo
  3434: v_cmpx_eq_u32_e32 0, v33
  3438: s_cbranch_execz 4                                    ; -> L_344c
  343c: s_buffer_load_dword s17, s[56:59], 0x218
  3444: s_waitcnt lgkmcnt(0)
  3448: v_add_f32_e32 v25, s17, v25
L_344c:
  344c: s_mov_b32 exec_lo, s16
  3450: v_mul_legacy_f32_e32 v34, v25, v36
  3454: v_mov_b32_e32 v38, 0
  3458: v_mov_b32_e32 v25, -1.0
  345c: v_mov_b32_e32 v30, v9
  3460: v_mov_b32_e32 v31, v8
  3464: v_cmp_ge_f32_e32 vcc_lo, 0x424e995e, v34             ; 0x424e995e=51.64977f
  346c: v_mov_b32_e32 v37, v38
  3470: v_mov_b32_e32 v39, v38
  3474: v_mov_b32_e32 v28, v38
  3478: s_mov_b32 s83, exec_lo
  347c: v_cndmask_b32_e32 v35, 0, v29, vcc_lo
  3480: v_mov_b32_e32 v29, v38
  3484: v_cmpx_lt_f32_e32 0, v35
  3488: s_cbranch_execz 0x5a1                                ; -> L_4b10
  348c: v_rcp_f32_e32 v30, s2
  3490: v_subrev_f32_e32 v28, s0, v11
  3494: v_subrev_f32_e32 v29, s1, v10
  3498: v_max_f32_e32 v25, 0, v34
  349c: s_mov_b32 s33, exec_lo
  34a0: v_rcp_f32_e32 v31, s3
  34a4: v_mul_legacy_f32_e32 v38, v28, v30
  34a8: v_mul_legacy_f32_e32 v37, v29, v31
  34ac: v_fma_f32 v28, v38, 2.0, -1.0
  34b4: v_fma_f32 v29, v37, 2.0, -1.0
  34bc: v_max_f32_e64 v28, |v28|, |v29| clamp
  34c4: v_add_f32_e32 v28, 0xbf4ccccd, v28                   ; 0xbf4ccccd=-0.8f
  34cc: v_mul_legacy_f32_e64 v28, 0x40a00001, v28 clamp      ; 0x40a00001=5f
  34d8: v_fmaak_f32 v29, -2.0, v28, 0x40400000               ; 0x40400000=3f
  34e0: v_mul_legacy_f32_e32 v28, v28, v28
  34e4: v_mul_legacy_f32_e32 v28, v28, v29
  34e8: v_mov_b32_e32 v29, 0
  34ec: v_mov_b32_e32 v30, v29
  34f0: v_mov_b32_e32 v31, v29
  34f4: v_mov_b32_e32 v40, v29
  34f8: v_cmpx_gt_f32_e32 1.0, v28
  34fc: s_cbranch_execz 0x85                                 ; -> L_3714
  3500: s_buffer_load_dwordx2 s[0:1], s[56:59], 0x200
  3508: v_mul_legacy_f32_e32 v39, 0.5, v38
  350c: v_sub_f32_e64 v31, 1.0, v37 div:2
  3514: s_load_dwordx8 s[16:23], s[4:5], 0x600
  351c: s_mov_b32 s43, 0
  3520: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3528: s_mov_b32 s41, 0xc00000
  3530: s_movk_i32 s40, 0x92
  3534: s_waitcnt lgkmcnt(0)
  3538: v_fma_f32 v30, v39, s0, -0.5
  3540: v_fma_f32 v31, v31, s1, -0.5
  3548: v_floor_f32_e32 v30, v30
  354c: v_fract_f32_e32 v38, v31
  3550: v_floor_f32_e32 v31, v31
  3554: v_sub_f32_e32 v37, -0.5, v30
  3558: v_sub_f32_e32 v29, 1.0, v38
  355c: v_mul_legacy_f32_e32 v40, v38, v38
  3560: v_add_f32_e32 v43, -0.5, v30
  3564: v_add_f32_e32 v46, -0.5, v31
  3568: v_fmac_f32_e32 v37, s0, v39
  356c: v_mul_legacy_f32_e32 v47, v29, v29
  3570: v_mul_legacy_f32_e32 v38, v40, v38
  3574: v_fma_f32 v40, 0xc0c00000, v40, 4.0                  ; 0xc0c00000=-6f
  3580: v_add_f32_e32 v30, 0x3fc00000, v30                   ; 0x3fc00000=1.5f
  3588: v_sub_f32_e32 v39, 1.0, v37
  358c: v_mul_legacy_f32_e32 v42, v37, v37
  3590: v_mul_legacy_f32_e32 v44, v47, v29
  3594: v_fmac_f32_e32 v40, 0x40400000, v38                  ; 0x40400000=3f
  359c: v_add_f32_e32 v31, 0x3fc00000, v31                   ; 0x3fc00000=1.5f
  35a4: v_mul_legacy_f32_e32 v41, v39, v39
  35a8: v_mul_legacy_f32_e32 v37, v42, v37
  35ac: v_fma_f32 v42, 0xc0c00000, v42, 4.0                  ; 0xc0c00000=-6f
  35b8: v_fma_f32 v53, 0xbe2aaaab, v44, 1.0                  ; 0xbe2aaaab=-0.1666667f
  35c4: v_mul_legacy_f32_e32 v44, 0x3e2aaaab, v40            ; 0x3e2aaaab=0.1666667f
  35cc: v_mul_legacy_f32_e32 v45, v41, v39
  35d0: v_mul_legacy_f32_e32 v38, 0x3e2aaaab, v38            ; 0x3e2aaaab=0.1666667f
  35d8: v_fmac_f32_e32 v42, 0x40400000, v37                  ; 0x40400000=3f
  35e0: v_fmac_f32_e32 v53, 0xbe2aaaab, v40                  ; 0xbe2aaaab=-0.1666667f
  35e8: v_fmac_f32_e32 v40, v47, v29
  35ec: v_fma_f32 v54, 0xbe2aaaab, v45, 1.0                  ; 0xbe2aaaab=-0.1666667f
  35f8: v_mul_legacy_f32_e32 v37, 0x3e2aaaab, v37            ; 0x3e2aaaab=0.1666667f
  3600: v_mul_legacy_f32_e32 v45, 0x3e2aaaab, v42            ; 0x3e2aaaab=0.1666667f
  3608: v_rcp_f32_e32 v47, v53
  360c: v_mul_legacy_f32_e32 v29, 0x3e2aaaab, v40            ; 0x3e2aaaab=0.1666667f
  3614: v_fmac_f32_e32 v54, 0xbe2aaaab, v42                  ; 0xbe2aaaab=-0.1666667f
  361c: v_fmac_f32_e32 v42, v41, v39
  3620: v_rcp_f32_e64 v41, s0 mul:2
  3628: v_mul_legacy_f32_e32 v55, 0x3e2aaaab, v42            ; 0x3e2aaaab=0.1666667f
  3630: v_rcp_f32_e32 v39, v29
  3634: v_fmac_f32_e32 v31, v38, v47
  3638: v_rcp_f32_e32 v40, v55
  363c: v_rcp_f32_e64 v42, s1 mul:2
  3644: v_fmac_f32_e32 v46, v44, v39
  3648: v_rcp_f32_e32 v48, v54
  364c: v_fmac_f32_e32 v43, v45, v40
  3650: v_mul_legacy_f32_e32 v47, v46, v42
  3654: v_mul_legacy_f32_e32 v45, v43, v41
  3658: v_mul_legacy_f32_e32 v31, v31, v42
  365c: v_fmac_f32_e32 v30, v37, v48
  3660: v_mul_legacy_f32_e32 v30, v30, v41
  3664: image_sample_lz v[37:40], [v45,v47], s[16:23], s[40:43] dmask:0xf dim:SQ_RSRC_IMG_2D
  3670: image_sample_lz v[41:44], [v30,v47], s[16:23], s[40:43] dmask:0xf dim:SQ_RSRC_IMG_2D
  367c: image_sample_lz v[45:48], [v45,v31], s[16:23], s[40:43] dmask:0xf dim:SQ_RSRC_IMG_2D
  3688: image_sample_lz v[49:52], v[30:31], s[16:23], s[40:43] dmask:0xf dim:SQ_RSRC_IMG_2D
  3690: s_waitcnt vmcnt(3)
  3694: v_mul_legacy_f32_e32 v30, v40, v55
  3698: v_mul_legacy_f32_e32 v31, v39, v55
  369c: v_mul_legacy_f32_e32 v38, v38, v55
  36a0: v_mul_legacy_f32_e32 v37, v37, v55
  36a4: s_waitcnt vmcnt(2)
  36a8: v_fmac_f32_e32 v30, v44, v54
  36ac: s_waitcnt vmcnt(1)
  36b0: v_mul_legacy_f32_e32 v44, v47, v55
  36b4: v_fmac_f32_e32 v38, v42, v54
  36b8: v_mul_legacy_f32_e32 v39, v45, v55
  36bc: v_mul_legacy_f32_e32 v40, v46, v55
  36c0: v_fmac_f32_e32 v31, v43, v54
  36c4: v_mul_legacy_f32_e32 v47, v48, v55
  36c8: v_fmac_f32_e32 v37, v41, v54
  36cc: s_waitcnt vmcnt(0)
  36d0: v_fmac_f32_e32 v44, v51, v54
  36d4: v_fmac_f32_e32 v40, v50, v54
  36d8: v_mul_legacy_f32_e32 v46, v31, v29
  36dc: v_mul_legacy_f32_e32 v38, v38, v29
  36e0: v_fmac_f32_e32 v47, v52, v54
  36e4: v_mul_legacy_f32_e32 v30, v30, v29
  36e8: v_fmac_f32_e32 v39, v49, v54
  36ec: v_mul_legacy_f32_e32 v42, v37, v29
  36f0: v_sub_f32_e32 v43, 1.0, v28
  36f4: v_fmac_f32_e32 v38, v40, v53
  36f8: v_fmac_f32_e32 v30, v47, v53
  36fc: v_fmac_f32_e32 v46, v44, v53
  3700: v_fmac_f32_e32 v42, v39, v53
  3704: v_mul_legacy_f32_e32 v31, v38, v43
  3708: v_mul_legacy_f32_e32 v29, v30, v43
  370c: v_mul_legacy_f32_e32 v30, v46, v43
  3710: v_mul_legacy_f32_e32 v40, v42, v43
L_3714:
  3714: s_mov_b32 exec_lo, s33
  3718: s_mov_b32 s18, exec_lo
  371c: v_cmpx_lt_f32_e32 0, v28
  3720: s_cbranch_execz 0x86                                 ; -> L_393c
  3724: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x1e8
  372c: s_buffer_load_dwordx2 s[16:17], s[56:59], 0x208
  3734: s_waitcnt lgkmcnt(0)
  3738: v_rcp_f32_e32 v39, s2
  373c: v_subrev_f32_e32 v37, s0, v11
  3740: v_subrev_f32_e32 v38, s1, v10
  3744: s_movk_i32 s0, 0x92
  3748: s_mov_b32 s1, 0xc00000
  3750: v_rcp_f32_e32 v41, s3
  3754: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  375c: s_mov_b32 s3, 0
  3760: v_mul_legacy_f32_e32 v37, v37, v39
  3764: v_rcp_f32_e32 v39, s16
  3768: v_fma_f32 v38, -v38, v41, 1.0
  3770: v_fma_f32 v37, s16, v37, -0.5
  3778: v_rcp_f32_e32 v41, s17
  377c: v_fma_f32 v38, s17, v38, -0.5
  3784: v_floor_f32_e32 v42, v37
  3788: v_fract_f32_e32 v37, v37
  378c: v_floor_f32_e32 v43, v38
  3790: v_fract_f32_e32 v38, v38
  3794: v_mul_legacy_f32_e32 v44, v37, v37
  3798: v_mul_legacy_f32_e32 v45, v38, v38
  379c: v_mul_legacy_f32_e32 v46, v44, v37
  37a0: v_sub_f32_e32 v37, 1.0, v37
  37a4: v_fma_f32 v44, 0xc0c00000, v44, 4.0                  ; 0xc0c00000=-6f
  37b0: v_mul_legacy_f32_e32 v47, v45, v38
  37b4: v_sub_f32_e32 v38, 1.0, v38
  37b8: v_mul_legacy_f32_e32 v48, v37, v37
  37bc: v_fma_f32 v45, 0xc0c00000, v45, 4.0                  ; 0xc0c00000=-6f
  37c8: v_fmac_f32_e32 v44, 0x40400000, v46                  ; 0x40400000=3f
  37d0: v_mul_legacy_f32_e32 v46, 0x3e2aaaab, v46            ; 0x3e2aaaab=0.1666667f
  37d8: v_mul_legacy_f32_e32 v49, v38, v38
  37dc: v_mul_legacy_f32_e32 v50, v48, v37
  37e0: v_fmac_f32_e32 v45, 0x40400000, v47                  ; 0x40400000=3f
  37e8: v_mul_legacy_f32_e32 v52, 0x3e2aaaab, v44            ; 0x3e2aaaab=0.1666667f
  37f0: v_mul_legacy_f32_e32 v47, 0x3e2aaaab, v47            ; 0x3e2aaaab=0.1666667f
  37f8: v_mul_legacy_f32_e32 v51, v49, v38
  37fc: v_fma_f32 v57, 0xbe2aaaab, v50, 1.0                  ; 0xbe2aaaab=-0.1666667f
  3808: v_mul_legacy_f32_e32 v53, 0x3e2aaaab, v45            ; 0x3e2aaaab=0.1666667f
  3810: v_fma_f32 v58, 0xbe2aaaab, v51, 1.0                  ; 0xbe2aaaab=-0.1666667f
  381c: v_fmac_f32_e32 v57, 0xbe2aaaab, v44                  ; 0xbe2aaaab=-0.1666667f
  3824: v_fmac_f32_e32 v44, v48, v37
  3828: v_add_f32_e32 v48, -0.5, v42
  382c: v_add_f32_e32 v42, 0x3fc00000, v42                   ; 0x3fc00000=1.5f
  3834: v_fmac_f32_e32 v58, 0xbe2aaaab, v45                  ; 0xbe2aaaab=-0.1666667f
  383c: v_fmac_f32_e32 v45, v49, v38
  3840: v_mul_legacy_f32_e32 v37, 0x3e2aaaab, v44            ; 0x3e2aaaab=0.1666667f
  3848: v_rcp_f32_e32 v50, v57
  384c: v_add_f32_e32 v49, -0.5, v43
  3850: v_mul_legacy_f32_e32 v38, 0x3e2aaaab, v45            ; 0x3e2aaaab=0.1666667f
  3858: v_rcp_f32_e32 v44, v37
  385c: v_rcp_f32_e32 v45, v38
  3860: v_fmac_f32_e32 v42, v46, v50
  3864: v_rcp_f32_e32 v51, v58
  3868: v_fmac_f32_e32 v48, v52, v44
  386c: v_add_f32_e32 v44, 0x3fc00000, v43                   ; 0x3fc00000=1.5f
  3874: v_fmac_f32_e32 v49, v53, v45
  3878: v_fmac_f32_e32 v44, v47, v51
  387c: v_mul_legacy_f32_e32 v47, v48, v39
  3880: v_mul_legacy_f32_e32 v49, v49, v41
  3884: v_mul_legacy_f32_e32 v39, v42, v39
  3888: v_mul_legacy_f32_e32 v53, v44, v41
  388c: image_sample_lz v[41:44], [v47,v49], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  3898: image_sample_lz v[45:48], [v47,v53], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  38a4: image_sample_lz v[49:52], [v39,v49], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  38b0: image_sample_lz v[53:56], [v39,v53], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  38bc: s_waitcnt vmcnt(3)
  38c0: v_mul_legacy_f32_e32 v39, v41, v37
  38c4: v_mul_legacy_f32_e32 v41, v42, v37
  38c8: v_mul_legacy_f32_e32 v42, v43, v37
  38cc: v_mul_legacy_f32_e32 v43, v44, v37
  38d0: s_waitcnt vmcnt(2)
  38d4: v_mul_legacy_f32_e32 v44, v46, v37
  38d8: s_waitcnt vmcnt(1)
  38dc: v_fmac_f32_e32 v39, v49, v57
  38e0: v_fmac_f32_e32 v41, v50, v57
  38e4: v_fmac_f32_e32 v42, v51, v57
  38e8: v_fmac_f32_e32 v43, v52, v57
  38ec: s_waitcnt vmcnt(0)
  38f0: v_fmac_f32_e32 v44, v54, v57
  38f4: v_mul_legacy_f32_e32 v39, v39, v38
  38f8: v_mul_legacy_f32_e32 v41, v41, v38
  38fc: v_mul_legacy_f32_e32 v42, v42, v38
  3900: v_mul_legacy_f32_e32 v38, v43, v38
  3904: v_mul_legacy_f32_e32 v43, v45, v37
  3908: v_mul_legacy_f32_e32 v45, v47, v37
  390c: v_mul_legacy_f32_e32 v47, v48, v37
  3910: v_fmac_f32_e32 v41, v44, v58
  3914: v_fmac_f32_e32 v43, v53, v57
  3918: v_fmac_f32_e32 v45, v55, v57
  391c: v_fmac_f32_e32 v47, v56, v57
  3920: v_fmac_f32_e32 v31, v41, v28
  3924: v_fmac_f32_e32 v39, v43, v58
  3928: v_fmac_f32_e32 v42, v45, v58
  392c: v_fmac_f32_e32 v38, v47, v58
  3930: v_fmac_f32_e32 v40, v39, v28
  3934: v_fmac_f32_e32 v30, v42, v28
  3938: v_fmac_f32_e32 v29, v38, v28
L_393c:
  393c: s_mov_b32 exec_lo, s18
  3940: v_fma_f32 v31, v31, 2.0, -1.0
  3948: v_fma_f32 v28, v29, 2.0, -1.0
  3950: v_mul_legacy_f32_e32 v38, 0x437f0000, v30            ; 0x437f0000=255f
  3958: v_cmp_eq_f32_e64 s0, s32, 0
  3960: v_mul_legacy_f32_e32 v29, v31, v31
  3964: v_cvt_u32_f32_e32 v38, v38
  3968: v_cndmask_b32_e64 v39, 0, 1.0, s0
  3970: s_mov_b32 s0, exec_lo
  3974: v_fmac_f32_e32 v29, v28, v28
  3978: v_sqrt_f32_e32 v37, v29
  397c: v_rsq_f32_e32 v29, v29
  3980: v_add_f32_e32 v37, 0xbe20a0a1, v37                   ; 0xbe20a0a1=-0.1568628f
  3988: v_mul_legacy_f32_e64 v37, 0x3f97d05f, v37 clamp      ; 0x3f97d05f=1.186046f
  3994: v_mul_legacy_f32_e32 v28, v28, v29
  3998: v_mul_legacy_f32_e32 v29, v31, v29
  399c: v_lshrrev_b32_e32 v31, 6, v38
  39a0: v_mul_legacy_f32_e32 v37, v39, v37
  39a4: v_cmpx_eq_u32_e32 3, v31
  39a8: v_mul_legacy_f32_e32 v38, 0x437f0000, v30            ; 0x437f0000=255f
  39b0: v_mul_legacy_f32_e32 v30, 0x40ff0000, v30            ; 0x40ff0000=7.96875f
  39b8: v_cvt_u32_f32_e32 v38, v38
  39bc: v_bfe_u32 v39, v38, 5, 1
  39c4: s_andn2_b32 exec_lo, s0, exec_lo
  39c8: v_cmp_eq_u32_e32 vcc_lo, 0, v31
  39cc: v_mul_legacy_f32_e32 v30, 0x407f0000, v30            ; 0x407f0000=3.984375f
  39d4: v_cndmask_b32_e64 v39, 0, 1, vcc_lo
  39dc: s_mov_b32 exec_lo, s0
  39e0: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x220
  39e8: s_buffer_load_dword s0, s[56:59], 0x214
  39f0: v_lshlrev_b32_e32 v38, 3, v31
  39f4: v_cmp_eq_u32_e32 vcc_lo, 1, v31
  39f8: v_fract_f32_e32 v30, v30
  39fc: s_mov_b32 s1, 0x42700000                             ; 0x42700000=60f
  3a04: v_fma_f32 v43, v30, s1, 0xc0a00000                   ; 0xc0a00000=-5f
  3a10: v_cmp_eq_u32_e64 s1, 3, v31
  3a18: s_waitcnt lgkmcnt(0)
  3a1c: v_mov_b32_e32 v41, s9
  3a20: v_bfe_u32 v44, s0, v38, 8
  3a28: v_mov_b32_e32 v38, s13
  3a2c: v_cmp_eq_u32_e64 s0, 2, v31
  3a34: v_cndmask_b32_e32 v41, s8, v41, vcc_lo
  3a38: v_cndmask_b32_e32 v38, s12, v38, vcc_lo
  3a3c: v_cndmask_b32_e64 v41, v41, s10, s0
  3a44: v_cndmask_b32_e64 v38, v38, s14, s0
  3a4c: s_mov_b32 s0, exec_lo
  3a50: v_cndmask_b32_e64 v42, v41, s11, s1
  3a58: v_cndmask_b32_e64 v38, v38, s15, s1
  3a60: v_cmpx_eq_u32_e32 0, v39
  3a64: s_cbranch_execz 4                                    ; -> L_3a78
  3a68: s_buffer_load_dword s1, s[56:59], 0x218
  3a70: s_waitcnt lgkmcnt(0)
  3a74: v_add_f32_e32 v43, s1, v43
L_3a78:
  3a78: s_mov_b32 exec_lo, s0
  3a7c: v_mul_legacy_f32_e32 v30, v43, v38
  3a80: v_mov_b32_e32 v46, 0
  3a84: s_mov_b32 s84, exec_lo
  3a88: v_cmp_ge_f32_e32 vcc_lo, 0x424e995e, v30             ; 0x424e995e=51.64977f
  3a90: v_mov_b32_e32 v45, v46
  3a94: v_mov_b32_e32 v47, v46
  3a98: v_mov_b32_e32 v48, v46
  3a9c: v_mov_b32_e32 v43, v46
  3aa0: v_cndmask_b32_e32 v41, 0, v37, vcc_lo
  3aa4: v_mov_b32_e32 v37, v46
  3aa8: v_cmpx_lt_f32_e32 0, v41
  3aac: s_cbranch_execz 0x3d7                                ; -> L_4a0c
  3ab0: v_mul_legacy_f32_e32 v37, 0x40a3d70a, v40            ; 0x40a3d70a=5.12f
  3ab8: v_mul_legacy_f32_e32 v43, 0x43e56042, v40            ; 0x43e56042=458.752f
  3ac0: v_mov_b32_e32 v47, 0x40400000                        ; 0x40400000=3f
  3ac8: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x280
  3ad0: v_cmp_eq_u32_e32 vcc_lo, 1, v31
  3ad4: v_floor_f32_e32 v45, v37
  3ad8: v_floor_f32_e32 v46, v43
  3adc: v_fract_f32_e32 v37, v37
  3ae0: v_fract_f32_e32 v43, v43
  3ae4: v_add_f32_e32 v48, 1.0, v45
  3ae8: v_add_f32_e32 v49, 1.0, v46
  3aec: v_mul_legacy_f32_e32 v45, 0x40490fdb, v45            ; 0x40490fdb=3.141593f
  3af4: v_mul_legacy_f32_e32 v46, 0x40490fdb, v46            ; 0x40490fdb=3.141593f
  3afc: v_mul_legacy_f32_e32 v50, v37, v37
  3b00: v_mul_legacy_f32_e32 v48, 0x40490fdb, v48            ; 0x40490fdb=3.141593f
  3b08: v_mul_legacy_f32_e32 v49, 0x40490fdb, v49            ; 0x40490fdb=3.141593f
  3b10: v_fract_f32_e32 v45, v45
  3b14: v_fract_f32_e32 v46, v46
  3b18: v_mac_f32_e32 v47, -2.0, v37
  3b1c: v_fract_f32_e32 v48, v48
  3b20: v_fract_f32_e32 v49, v49
  3b24: v_add_f32_e32 v51, 0x4215c28f, v45                   ; 0x4215c28f=37.44f
  3b2c: v_add_f32_e32 v53, 0x4215c28f, v46                   ; 0x4215c28f=37.44f
  3b34: v_mul_legacy_f32_e32 v47, v50, v47
  3b38: v_add_f32_e32 v52, 0x4215c28f, v48                   ; 0x4215c28f=37.44f
  3b40: v_add_f32_e32 v37, 0x4215c28f, v49                   ; 0x4215c28f=37.44f
  3b48: v_mul_legacy_f32_e32 v45, v51, v45
  3b4c: v_mul_legacy_f32_e32 v46, v53, v46
  3b50: v_mul_legacy_f32_e32 v51, v43, v43
  3b54: v_mul_legacy_f32_e32 v48, v52, v48
  3b58: v_mul_legacy_f32_e32 v37, v37, v49
  3b5c: v_mul_legacy_f32_e32 v49, v45, v45
  3b60: v_mul_legacy_f32_e32 v53, v46, v46
  3b64: v_fma_f32 v43, v43, -2.0, 0x40400000                 ; 0x40400000=3f
  3b70: v_mul_legacy_f32_e32 v52, v48, v48
  3b74: v_mul_legacy_f32_e32 v50, v37, v37
  3b78: v_fmac_f32_e32 v49, v45, v45
  3b7c: s_waitcnt lgkmcnt(0)
  3b80: v_mov_b32_e32 v45, s1
  3b84: v_fmac_f32_e32 v53, v46, v46
  3b88: v_fmac_f32_e32 v52, v48, v48
  3b8c: v_fmac_f32_e32 v50, v37, v37
  3b90: v_fract_f32_e32 v37, v49
  3b94: v_cndmask_b32_e32 v45, s0, v45, vcc_lo
  3b98: v_cmp_eq_u32_e32 vcc_lo, 2, v31
  3b9c: v_fract_f32_e32 v46, v52
  3ba0: v_fract_f32_e32 v48, v50
  3ba4: v_fract_f32_e32 v49, v53
  3ba8: v_mul_legacy_f32_e32 v43, v51, v43
  3bac: v_cndmask_b32_e64 v45, v45, s2, vcc_lo
  3bb4: v_sub_f32_e32 v46, v46, v37
  3bb8: v_cmp_eq_u32_e32 vcc_lo, 3, v31
  3bbc: v_sub_f32_e32 v48, v48, v49
  3bc0: s_mov_b32 s0, exec_lo
  3bc4: v_fmac_f32_e32 v37, v47, v46
  3bc8: v_mul_legacy_f32_e32 v47, 0x44000000, v40            ; 0x44000000=512f
  3bd0: v_fmac_f32_e32 v49, v43, v48
  3bd4: v_cndmask_b32_e64 v43, v45, s3, vcc_lo
  3bdc: v_fmac_f32_e32 v42, -2.0, v37
  3be0: v_mul_legacy_f32_e32 v37, v43, v41
  3be4: v_fmac_f32_e32 v42, 0xbd4ccccd, v49                  ; 0xbd4ccccd=-0.05f
  3bec: v_cmpx_lt_f32_e32 0, v37
  3bf0: s_cbranch_execz 18                                   ; -> L_3c3c
  3bf4: s_mov_b32 s1, 0x3ca3d70a                             ; 0x3ca3d70a=0.02f
  3bfc: v_mad_legacy_f32 v43, -v30, s1, 1.0 clamp
  3c04: s_mov_b32 s1, exec_lo
  3c08: v_mul_legacy_f32_e32 v46, v43, v43
  3c0c: v_mul_legacy_f32_e64 v43, 0x3ca3d70a, v30 clamp      ; 0x3ca3d70a=0.02f
  3c18: v_mul_legacy_f32_e32 v37, v46, v37
  3c1c: v_cmpx_eq_u32_e32 0, v39
  3c20: v_mul_legacy_f32_e32 v43, 0x40a00000, v43            ; 0x40a00000=5f
  3c28: v_min_f32_e32 v43, 1.0, v43
  3c2c: v_add_f32_e32 v43, -1.0, v43
  3c30: v_fma_f32 v43, -v43, v43, 1.0
  3c38: v_mul_legacy_f32_e32 v37, v43, v37
L_3c3c:
  3c3c: s_mov_b32 exec_lo, s0
  3c40: v_mul_legacy_f32_e32 v43, 0x3dcccccd, v30            ; 0x3dcccccd=0.1f
  3c48: v_fract_f32_e32 v48, v42
  3c4c: s_mov_b32 s0, exec_lo
  3c50: v_cmpx_le_f32_e32 1.0, v43
  3c54: v_fma_f32 v43, 0x3e19999a, v30, -0.5                 ; 0x3e19999a=0.15f
  3c60: v_log_f32_e32 v43, v43
  3c64: v_mul_legacy_f32_e32 v43, 0x3f2aaaab, v43            ; 0x3f2aaaab=0.6666667f
  3c6c: v_exp_f32_e32 v43, v43
  3c70: s_mov_b32 exec_lo, s0
  3c74: v_floor_f32_e32 v45, v42
  3c78: v_add_f32_e32 v43, v43, v48
  3c7c: v_mov_b32_e32 v49, 0x40200000                        ; 0x40200000=2.5f
  3c84: v_cmp_ne_u32_e32 vcc_lo, 0, v39
  3c88: v_ffbl_b32_e32 v52, v44
  3c8c: v_cvt_u32_f32_e32 v45, v45
  3c90: v_floor_f32_e32 v43, v43
  3c94: v_cmp_ne_u32_e64 s0, 3, v31
  3c9c: v_cndmask_b32_e32 v49, 0x40900000, v49, vcc_lo       ; 0x40900000=4.5f
  3ca4: s_load_dwordx8 s[8:15], s[4:5], 0x960
  3cac: v_and_b32_e32 v46, 1, v45
  3cb0: v_cvt_u32_f32_e32 v43, v43
  3cb4: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  3cbc: s_mov_b32 s1, 0xc00000
  3cc4: s_mov_b32 s3, 0
  3cc8: v_fract_f32_e32 v55, v47
  3ccc: v_add_nc_u32_e32 v43, v46, v43
  3cd0: v_and_b32_e32 v43, -2, v43
  3cd4: v_sub_nc_u32_e32 v50, v43, v46
  3cd8: v_add_nc_u32_e32 v43, v50, v45
  3cdc: v_cvt_f32_u32_e32 v50, v50
  3ce0: v_and_b32_e32 v45, 0x7ff, v43
  3ce8: v_sub_f32_e32 v48, v50, v48
  3cec: v_cvt_f32_u32_e32 v45, v45
  3cf0: v_mul_legacy_f32_e32 v45, 0x40490fdb, v45            ; 0x40490fdb=3.141593f
  3cf8: v_fract_f32_e32 v45, v45
  3cfc: v_add_f32_e32 v46, 0x4215c28f, v45                   ; 0x4215c28f=37.44f
  3d04: v_mul_legacy_f32_e32 v45, v46, v45
  3d08: v_mul_legacy_f32_e32 v46, v45, v45
  3d0c: v_fmac_f32_e32 v46, v45, v45
  3d10: v_fract_f32_e32 v45, v46
  3d14: v_mul_legacy_f32_e32 v46, 4.0, v45
  3d18: v_cvt_u32_f32_e32 v46, v46
  3d1c: v_lshlrev_b32_e64 v51, v46, 1
  3d24: v_and_b32_e32 v51, v51, v44
  3d28: v_cmp_eq_u32_e32 vcc_lo, 0, v51
  3d2c: v_cndmask_b32_e64 v51, 0.5, v49, s0
  3d34: v_cndmask_b32_e32 v49, v46, v52, vcc_lo
  3d38: v_cmp_lt_f32_e32 vcc_lo, 0.5, v45
  3d3c: v_fmac_f32_e32 v45, 2.0, v40
  3d40: v_cmp_ne_u32_e64 s0, 2, v49
  3d48: v_cndmask_b32_e64 v46, 0, 1.0, vcc_lo
  3d50: v_cndmask_b32_e64 v51, 0x40d00000, v51, s0           ; 0x40d00000=6.5f
  3d5c: s_mov_b32 s0, 0
  3d60: v_add_f32_e32 v46, v51, v46
  3d64: v_floor_f32_e32 v51, v47
  3d68: v_fma_f32 v46, 0xbe000000, v46, 1.0                  ; 0xbe000000=-0.125f
  3d74: v_add_f32_e32 v52, 1.0, v51
  3d78: v_mul_legacy_f32_e32 v51, 0x40490fdb, v51            ; 0x40490fdb=3.141593f
  3d80: s_waitcnt lgkmcnt(0)
  3d84: image_sample_lz v[45:46], v[45:46], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  3d8c: v_mul_legacy_f32_e32 v52, 0x40490fdb, v52            ; 0x40490fdb=3.141593f
  3d94: v_fract_f32_e32 v51, v51
  3d98: s_mov_b32 s0, exec_lo
  3d9c: v_fract_f32_e32 v52, v52
  3da0: v_add_f32_e32 v53, 0x4215c28f, v51                   ; 0x4215c28f=37.44f
  3da8: v_add_f32_e32 v54, 0x4215c28f, v52                   ; 0x4215c28f=37.44f
  3db0: v_mul_legacy_f32_e32 v51, v53, v51
  3db4: v_mul_legacy_f32_e32 v52, v54, v52
  3db8: v_mul_legacy_f32_e32 v53, v51, v51
  3dbc: v_mul_legacy_f32_e32 v54, v52, v52
  3dc0: v_fmac_f32_e32 v53, v51, v51
  3dc4: v_fmaak_f32 v51, -2.0, v55, 0x40400000               ; 0x40400000=3f
  3dcc: v_fmac_f32_e32 v54, v52, v52
  3dd0: v_mul_legacy_f32_e32 v52, v55, v55
  3dd4: v_fract_f32_e32 v53, v53
  3dd8: v_fract_f32_e32 v54, v54
  3ddc: v_mul_legacy_f32_e32 v51, v52, v51
  3de0: v_max_f32_e64 v52, v48, v48 clamp
  3de8: v_sub_f32_e32 v50, v54, v53
  3dec: v_fmac_f32_e32 v53, v51, v50
  3df0: v_fma_f32 v51, v52, 0.5, 0.5
  3df8: s_waitcnt vmcnt(0)
  3dfc: v_fmac_f32_e32 v45, 0x3d4ccccd, v53                  ; 0x3d4ccccd=0.05f
  3e04: v_fmac_f32_e32 v48, v45, v51
  3e08: v_mul_legacy_f32_e32 v45, v45, v51
  3e0c: v_max_f32_e32 v50, 0, v48
  3e10: v_add_f32_e32 v50, 1.0, v50
  3e14: v_cmpx_le_f32_e32 1.0, v50
  3e18: v_log_f32_e32 v50, v50
  3e1c: v_mul_legacy_f32_e32 v50, 0x3fc00000, v50            ; 0x3fc00000=1.5f
  3e24: v_exp_f32_e32 v50, v50
  3e28: v_add_f32_e32 v50, -1.0, v50
  3e2c: v_fma_f32 v50, 0x3f2aaaab, v50, 1.0                  ; 0x3f2aaaab=0.6666667f
  3e38: s_mov_b32 exec_lo, s0
  3e3c: v_max_f32_e32 v51, 0, v48
  3e40: s_mov_b32 s0, exec_lo
  3e44: v_cmpx_le_f32_e32 1.0, v51
  3e48: v_log_f32_e32 v51, v51
  3e4c: v_mul_legacy_f32_e32 v51, 0x3fc00000, v51            ; 0x3fc00000=1.5f
  3e54: v_exp_f32_e32 v51, v51
  3e58: v_add_f32_e32 v51, -1.0, v51
  3e5c: v_fma_f32 v51, 0x3f2aaaab, v51, 1.0                  ; 0x3f2aaaab=0.6666667f
  3e68: s_mov_b32 exec_lo, s0
  3e6c: s_mov_b32 s0, exec_lo
  3e70: v_cmpx_ne_u32_e32 0, v39
  3e74: v_sub_f32_e32 v52, 1.0, v46
  3e78: v_sub_f32_e64 v53, 1.0, v51 clamp
  3e80: v_mul_legacy_f32_e32 v52, v52, v52
  3e84: v_mul_legacy_f32_e32 v52, 0x3e99999a, v52            ; 0x3e99999a=0.3f
  3e8c: v_fmac_f32_e32 v51, v52, v53
  3e90: s_mov_b32 exec_lo, s0
  3e94: v_sub_f32_e32 v52, 1.0, v45
  3e98: v_max_f32_e64 v48, -v48, -v48 clamp
  3ea0: v_cvt_f32_u32_e32 v43, v43
  3ea4: v_sub_f32_e32 v50, v50, v51
  3ea8: s_mov_b32 s8, exec_lo
  3eac: v_rcp_f32_e32 v52, v52
  3eb0: v_sub_f32_e32 v43, 0x404a8efc, v43                   ; 0x404a8efc=3.164977f
  3eb8: v_mul_legacy_f32_e32 v48, v48, v52
  3ebc: v_fma_f32 v48, -v48, v48, 1.0
  3ec4: v_fma_f32 v45, v45, -v48, v42
  3ecc: v_rcp_f32_e32 v48, v50
  3ed0: v_add_f32_e32 v50, v43, v45
  3ed4: v_fma_f32 v45, 0x3dcccccd, v30, -v51                 ; 0x3dcccccd=0.1f
  3ee0: v_mul_legacy_f32_e32 v43, 0x3e75dc15, v50            ; 0x3e75dc15=0.2400974f
  3ee8: v_mul_legacy_f32_e32 v48, v45, v48
  3eec: v_cvt_f32_i32_e32 v45, v49
  3ef0: v_max_f32_e64 v51, v43, v43 clamp
  3ef8: v_cmpx_lg_f32_e32 v43, v51
  3efc: v_mov_b32_e32 v46, 0
  3f00: s_andn2_b32 exec_lo, s8, exec_lo
  3f04: s_cbranch_execz 25                                   ; -> L_3f6c
  3f08: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x260
  3f10: v_cvt_i32_f32_e32 v49, v45
  3f14: v_cmp_eq_u32_e32 vcc_lo, 1, v49
  3f18: s_waitcnt lgkmcnt(0)
  3f1c: v_mov_b32_e32 v51, s1
  3f20: v_cndmask_b32_e32 v51, s0, v51, vcc_lo
  3f24: v_cmp_eq_u32_e32 vcc_lo, 2, v49
  3f28: s_mov_b32 s0, exec_lo
  3f2c: v_cndmask_b32_e64 v51, v51, s2, vcc_lo
  3f34: v_cmp_eq_u32_e32 vcc_lo, 3, v49
  3f38: v_cndmask_b32_e64 v49, v51, s3, vcc_lo
  3f40: v_sub_f32_e32 v51, 1.0, v46
  3f44: v_sub_f32_e32 v49, v43, v49
  3f48: v_mul_legacy_f32_e64 v49, 0x42055556, v49 clamp      ; 0x42055556=33.33334f
  3f54: v_fmac_f32_e32 v46, v49, v51
  3f58: v_max_f32_e64 v49, v48, v48 clamp
  3f60: v_mul_legacy_f32_e32 v46, v46, v41
  3f64: v_cmpx_lg_f32_e32 v48, v49
  3f68: v_mov_b32_e32 v46, 0
L_3f6c:
  3f6c: s_mov_b32 exec_lo, s8
  3f70: s_buffer_load_dwordx16 s[8:23], s[56:59], 0x240
  3f78: v_cvt_i32_f32_e32 v49, v45
  3f7c: v_add_f32_e64 v50, v50, v50 clamp
  3f84: s_mov_b32 s0, exec_lo
  3f88: v_cmp_eq_u32_e64 s46, 1, v49
  3f90: v_cmp_eq_u32_e32 vcc_lo, 2, v49
  3f94: v_cmp_eq_u32_e64 s1, 3, v49
  3f9c: v_mul_legacy_f32_e32 v46, v50, v46
  3fa0: s_waitcnt lgkmcnt(0)
  3fa4: v_mov_b32_e32 v51, s13
  3fa8: v_mov_b32_e32 v52, s9
  3fac: v_mov_b32_e32 v53, s21
  3fb0: v_mov_b32_e32 v54, s17
  3fb4: v_cndmask_b32_e64 v51, s12, v51, s46
  3fbc: v_cndmask_b32_e64 v52, s8, v52, s46
  3fc4: v_cndmask_b32_e64 v49, s20, v53, s46
  3fcc: v_cndmask_b32_e64 v53, s16, v54, s46
  3fd4: v_cndmask_b32_e64 v51, v51, s14, vcc_lo
  3fdc: v_cndmask_b32_e64 v52, v52, s10, vcc_lo
  3fe4: v_cndmask_b32_e64 v49, v49, s22, vcc_lo
  3fec: v_cndmask_b32_e64 v53, v53, s18, vcc_lo
  3ff4: v_cndmask_b32_e64 v54, v51, s15, s1
  3ffc: v_cndmask_b32_e64 v52, v52, s11, s1
  4004: v_cndmask_b32_e64 v49, v49, s23, s1
  400c: v_cndmask_b32_e64 v53, v53, s19, s1
  4014: v_sub_f32_e32 v55, v54, v52
  4018: v_add_f32_e32 v51, 0x3c75c28f, v49                   ; 0x3c75c28f=0.015f
  4020: v_sub_f32_e32 v56, v53, v54
  4024: v_sub_f32_e32 v49, 0x3f7c28f6, v49                   ; 0x3f7c28f6=0.985f
  402c: v_sub_f32_e32 v58, v43, v53
  4030: v_fma_f32 v57, 0.5, v55, v52
  4038: v_fmac_f32_e32 v52, -0.5, v55
  403c: v_rcp_f32_e32 v55, v56
  4040: v_sub_f32_e32 v56, v51, v53
  4044: v_sub_f32_e32 v54, v43, v54
  4048: v_sub_f32_e32 v59, v43, v51
  404c: v_sub_f32_e32 v57, v57, v52
  4050: v_rcp_f32_e32 v49, v49
  4054: v_sub_f32_e32 v60, v43, v52
  4058: v_rcp_f32_e32 v56, v56
  405c: v_and_b32_e32 v53, 0x7fffffff, v55
  4064: v_cmp_class_f32_e64 vcc_lo, v55, 0x204
  4070: v_rcp_f32_e32 v57, v57
  4074: v_and_b32_e32 v52, 0x7fffffff, v49
  407c: v_cndmask_b32_e32 v53, v55, v53, vcc_lo
  4080: v_cmp_class_f32_e64 vcc_lo, v49, 0x204
  408c: v_and_b32_e32 v55, 0x7fffffff, v56
  4094: v_cndmask_b32_e32 v49, v49, v52, vcc_lo
  4098: v_cmp_class_f32_e64 vcc_lo, v56, 0x204
  40a4: v_and_b32_e32 v61, 0x7fffffff, v57
  40ac: v_mul_legacy_f32_e64 v52, v53, v54 clamp
  40b4: v_mov_b32_e32 v54, v43
  40b8: v_mul_legacy_f32_e64 v53, v49, v59 clamp
  40c0: v_cndmask_b32_e32 v55, v56, v55, vcc_lo
  40c4: v_cmp_class_f32_e64 vcc_lo, v57, 0x204
  40d0: v_mad_legacy_f32 v50, -v55, v58, 1.0 clamp
  40d8: v_cndmask_b32_e32 v56, v57, v61, vcc_lo
  40dc: v_mul_legacy_f32_e64 v49, v56, v60 clamp
  40e4: v_cmpx_eq_u32_e32 0, v39
  40e8: v_sub_f32_e32 v54, 1.0, v53
  40ec: v_mul_legacy_f32_e32 v46, v54, v46
  40f0: v_min_f32_e32 v54, v43, v51
  40f4: s_mov_b32 exec_lo, s0
  40f8: s_load_dwordx8 s[32:39], s[4:5], 0xaa0
  4100: v_sub_f32_e32 v51, 1.0, v48
  4104: s_mov_b32 s0, 0x3f99999a                             ; 0x3f99999a=1.2f
  410c: s_load_dwordx8 s[40:47], s[4:5], 0x1140
  4114: v_fma_f32 v48, v54, s0, 0xbe4ccccd                   ; 0xbe4ccccd=-0.2f
  4120: v_mul_legacy_f32_e32 v54, 0x3e4ccccd, v54            ; 0x3e4ccccd=0.2f
  4128: v_fma_f32 v55, -v51, v51, 1.0
  4130: s_mov_b32 s0, 0x3f7c0000                             ; 0x3f7c0000=0.984375f
  4138: v_rndne_f32_e32 v57, v45
  413c: s_mov_b32 s3, 0
  4140: v_max_f32_e32 v48, v54, v48
  4144: v_fma_f32 v58, v55, s0, 0x3c400000                   ; 0x3c400000=0.01171875f
  4150: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  4158: s_mov_b32 s1, 0xc00000
  4160: s_movk_i32 s0, 0x92
  4164: v_fmaak_f32 v52, -0.5, v52, 0x3f4ccccd               ; 0x3f4ccccd=0.8f
  416c: v_cmp_ne_u32_e32 vcc_lo, 0, v39
  4170: v_mov_b32_e32 v60, 0x4059999a                        ; 0x4059999a=3.4f
  4178: s_waitcnt lgkmcnt(0)
  417c: image_sample_lz v[54:56], [v48,v58,v57], s[32:39], s[0:3] dmask:0xb dim:SQ_RSRC_IMG_2D_ARRAY
  4188: image_sample_lz v[57:58], [v48,v58,v57], s[40:47], s[0:3] dmask:0xc dim:SQ_RSRC_IMG_2D_ARRAY
  4194: v_nop
  4198: s_mov_b32 s0, 0x3e4ccccd                             ; 0x3e4ccccd=0.2f
  41a0: s_mov_b32 s1, 0x40570a3d                             ; 0x40570a3d=3.36f
  41a8: v_fma_f32 v48, 0x3dccccce, v53, s0                   ; 0x3dccccce=0.1f
  41b4: v_cmp_eq_u32_e64 s0, 3, v31
  41bc: v_cndmask_b32_e64 v53, 0, 1.0, vcc_lo
  41c4: v_fmac_f32_e64 v52, -v48, v38
  41cc: v_mul_legacy_f32_e32 v48, v48, v38
  41d0: v_fmac_f32_e32 v48, v52, v50
  41d4: v_mov_b32_e32 v52, 0x3e19999a                        ; 0x3e19999a=0.15f
  41dc: v_cvt_i32_f32_e32 v50, v45
  41e0: v_rcp_f32_e32 v48, v48
  41e4: v_cndmask_b32_e64 v52, 0x3d4ccccd, v52, s0           ; 0x3d4ccccd=0.05f
  41f0: v_cmp_eq_u32_e32 vcc_lo, 3, v50
  41f4: v_add_f32_e32 v50, -1.0, v46
  41f8: v_mul_legacy_f32_e32 v52, v53, v52
  41fc: v_fma_f32 v49, v50, v49, 0.5
  4204: v_cndmask_b32_e32 v50, 0x3fd9999a, v60, vcc_lo       ; 0x3fd9999a=1.7f
  420c: v_and_b32_e32 v59, 0x7fffffff, v48
  4214: v_cmp_class_f32_e64 s0, v48, 0x204
  4220: v_mul_legacy_f32_e32 v52, v52, v46
  4224: v_cndmask_b32_e64 v48, v48, v59, s0
  422c: s_mov_b32 s0, 0x3fd70a3d                             ; 0x3fd70a3d=1.68f
  4234: v_rcp_f32_e32 v59, v38
  4238: s_waitcnt vmcnt(1)
  423c: v_sub_f32_e32 v56, 1.0, v56
  4240: v_fma_f32 v53, v54, s1, 0xc0133333                   ; 0xc0133333=-2.3f
  424c: v_fma_f32 v54, v54, s0, 0xbf933333                   ; 0xbf933333=-1.15f
  4258: v_mul_f32_e32 v50, v50, v55
  425c: s_mov_b32 s0, exec_lo
  4260: v_mad_legacy_f32 v48, -v48, v56, 1.0 clamp
  4268: v_max_f32_e64 v56, v51, v51 clamp
  4270: v_add_f32_e64 v51, v49, v49 clamp
  4278: v_mad_f32 v49, v49, -2.0, 1.0 clamp
  4280: v_mul_legacy_f32_e32 v55, v52, v48
  4284: v_cndmask_b32_e32 v52, v54, v53, vcc_lo
  4288: v_mul_legacy_f32_e32 v53, 0x3dcccccd, v30            ; 0x3dcccccd=0.1f
  4290: s_waitcnt vmcnt(0)
  4294: v_fmac_f32_e32 v51, v49, v58
  4298: v_mul_legacy_f32_e32 v49, v50, v46
  429c: v_mul_legacy_f32_e32 v50, v55, v56
  42a0: v_mul_legacy_f32_e32 v52, v52, v46
  42a4: v_fma_f32 v49, v49, v51, -v50
  42ac: v_mul_legacy_f32_e32 v50, v57, v46
  42b0: v_mul_legacy_f32_e32 v51, v52, v51
  42b4: v_fract_f32_e32 v57, v42
  42b8: v_mul_legacy_f32_e32 v52, v58, v46
  42bc: v_mul_legacy_f32_e32 v49, v49, v59
  42c0: v_mul_legacy_f32_e32 v50, v50, v48
  42c4: v_mul_legacy_f32_e32 v51, v51, v59
  42c8: v_fmac_f32_e32 v49, v55, v56
  42cc: v_cmpx_le_f32_e32 1.0, v53
  42d0: v_fma_f32 v53, 0x3e19999a, v30, -0.5                 ; 0x3e19999a=0.15f
  42dc: v_log_f32_e32 v53, v53
  42e0: v_mul_legacy_f32_e32 v53, 0x3f2aaaab, v53            ; 0x3f2aaaab=0.6666667f
  42e8: v_exp_f32_e32 v53, v53
  42ec: s_mov_b32 exec_lo, s0
  42f0: v_floor_f32_e32 v54, v42
  42f4: v_add_f32_e32 v53, v53, v57
  42f8: v_mov_b32_e32 v56, 0x40200000                        ; 0x40200000=2.5f
  4300: v_cmp_ne_u32_e32 vcc_lo, 0, v39
  4304: v_ffbl_b32_e32 v60, v44
  4308: v_cvt_u32_f32_e32 v54, v54
  430c: v_floor_f32_e32 v53, v53
  4310: v_cmp_ne_u32_e64 s0, 3, v31
  4318: v_cndmask_b32_e32 v56, 0x40900000, v56, vcc_lo       ; 0x40900000=4.5f
  4320: s_load_dwordx8 s[32:39], s[4:5], 0x960
  4328: v_and_b32_e32 v55, 1, v54
  432c: v_cvt_u32_f32_e32 v53, v53
  4330: s_mov_b32 s43, 0
  4334: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  433c: s_mov_b32 s41, 0xc00000
  4344: v_add_nc_u32_e32 v55, 1, v55
  4348: s_mov_b32 s40, 0
  434c: v_add_nc_u32_e32 v53, v55, v53
  4350: v_and_b32_e32 v53, -2, v53
  4354: v_sub_nc_u32_e32 v58, v53, v55
  4358: v_add_nc_u32_e32 v55, v58, v54
  435c: v_cvt_f32_u32_e32 v58, v58
  4360: v_and_b32_e32 v53, 0x7ff, v55
  4368: v_cvt_f32_u32_e32 v53, v53
  436c: v_mul_legacy_f32_e32 v53, 0x40490fdb, v53            ; 0x40490fdb=3.141593f
  4374: v_fract_f32_e32 v53, v53
  4378: v_add_f32_e32 v54, 0x4215c28f, v53                   ; 0x4215c28f=37.44f
  4380: v_mul_legacy_f32_e32 v53, v54, v53
  4384: v_mul_legacy_f32_e32 v54, v53, v53
  4388: v_fmac_f32_e32 v54, v53, v53
  438c: v_fract_f32_e32 v53, v54
  4390: v_mul_legacy_f32_e32 v54, 4.0, v53
  4394: v_cvt_u32_f32_e32 v54, v54
  4398: v_lshlrev_b32_e64 v59, v54, 1
  43a0: v_and_b32_e32 v44, v59, v44
  43a4: v_cmp_eq_u32_e32 vcc_lo, 0, v44
  43a8: v_cndmask_b32_e64 v44, 0.5, v56, s0
  43b0: v_cndmask_b32_e32 v56, v54, v60, vcc_lo
  43b4: v_cmp_lt_f32_e32 vcc_lo, 0.5, v53
  43b8: v_fmac_f32_e32 v53, 2.0, v40
  43bc: v_cmp_ne_u32_e64 s0, 2, v56
  43c4: v_cndmask_b32_e64 v54, 0, 1.0, vcc_lo
  43cc: v_cndmask_b32_e64 v44, 0x40d00000, v44, s0           ; 0x40d00000=6.5f
  43d8: s_mov_b32 s0, exec_lo
  43dc: v_add_f32_e32 v44, v44, v54
  43e0: v_fma_f32 v40, 0xbe000000, v44, 1.0                  ; 0xbe000000=-0.125f
  43ec: s_waitcnt lgkmcnt(0)
  43f0: image_sample_lz v[53:54], [v53,v40], s[32:39], s[40:43] dmask:0x9 dim:SQ_RSRC_IMG_2D
  43fc: v_floor_f32_e32 v40, v47
  4400: v_fract_f32_e32 v47, v47
  4404: v_add_f32_e32 v44, 1.0, v40
  4408: v_mul_legacy_f32_e32 v40, 0x40490fdb, v40            ; 0x40490fdb=3.141593f
  4410: v_mul_legacy_f32_e32 v44, 0x40490fdb, v44            ; 0x40490fdb=3.141593f
  4418: v_fract_f32_e32 v40, v40
  441c: v_fract_f32_e32 v44, v44
  4420: v_add_f32_e32 v59, 0x4215c28f, v40                   ; 0x4215c28f=37.44f
  4428: v_add_f32_e32 v60, 0x4215c28f, v44                   ; 0x4215c28f=37.44f
  4430: v_mul_legacy_f32_e32 v40, v59, v40
  4434: v_mul_legacy_f32_e32 v44, v60, v44
  4438: v_mul_legacy_f32_e32 v59, v40, v40
  443c: v_mul_legacy_f32_e32 v60, v44, v44
  4440: v_fmac_f32_e32 v59, v40, v40
  4444: v_fmaak_f32 v40, -2.0, v47, 0x40400000               ; 0x40400000=3f
  444c: v_fmac_f32_e32 v60, v44, v44
  4450: v_mul_legacy_f32_e32 v44, v47, v47
  4454: v_fract_f32_e32 v47, v59
  4458: v_fract_f32_e32 v59, v60
  445c: v_mul_legacy_f32_e32 v44, v44, v40
  4460: v_sub_f32_e32 v40, v58, v57
  4464: v_sub_f32_e32 v59, v59, v47
  4468: v_fmac_f32_e32 v47, v44, v59
  446c: v_max_f32_e64 v44, v40, v40 clamp
  4474: v_fma_f32 v44, v44, 0.5, 0.5
  447c: s_waitcnt vmcnt(0)
  4480: v_fmac_f32_e32 v53, 0x3d4ccccd, v47                  ; 0x3d4ccccd=0.05f
  4488: v_fmac_f32_e32 v40, v53, v44
  448c: v_mul_legacy_f32_e32 v44, v53, v44
  4490: v_max_f32_e32 v47, 0, v40
  4494: v_add_f32_e32 v47, 1.0, v47
  4498: v_cmpx_le_f32_e32 1.0, v47
  449c: v_log_f32_e32 v47, v47
  44a0: v_mul_legacy_f32_e32 v47, 0x3fc00000, v47            ; 0x3fc00000=1.5f
  44a8: v_exp_f32_e32 v47, v47
  44ac: v_add_f32_e32 v47, -1.0, v47
  44b0: v_fma_f32 v47, 0x3f2aaaab, v47, 1.0                  ; 0x3f2aaaab=0.6666667f
  44bc: s_mov_b32 exec_lo, s0
  44c0: v_max_f32_e32 v53, 0, v40
  44c4: s_mov_b32 s0, exec_lo
  44c8: v_cmpx_le_f32_e32 1.0, v53
  44cc: v_log_f32_e32 v53, v53
  44d0: v_mul_legacy_f32_e32 v53, 0x3fc00000, v53            ; 0x3fc00000=1.5f
  44d8: v_exp_f32_e32 v53, v53
  44dc: v_add_f32_e32 v53, -1.0, v53
  44e0: v_fma_f32 v53, 0x3f2aaaab, v53, 1.0                  ; 0x3f2aaaab=0.6666667f
  44ec: s_mov_b32 exec_lo, s0
  44f0: s_mov_b32 s0, exec_lo
  44f4: v_cmpx_ne_u32_e32 0, v39
  44f8: v_sub_f32_e32 v57, 1.0, v54
  44fc: v_sub_f32_e64 v58, 1.0, v53 clamp
  4504: v_mul_legacy_f32_e32 v57, v57, v57
  4508: v_mul_legacy_f32_e32 v57, 0x3e99999a, v57            ; 0x3e99999a=0.3f
  4510: v_fmac_f32_e32 v53, v57, v58
  4514: s_mov_b32 exec_lo, s0
  4518: v_sub_f32_e32 v57, 1.0, v44
  451c: v_max_f32_e64 v40, -v40, -v40 clamp
  4524: v_cvt_f32_u32_e32 v55, v55
  4528: v_sub_f32_e32 v47, v47, v53
  452c: s_mov_b32 s16, exec_lo
  4530: v_rcp_f32_e32 v57, v57
  4534: v_mul_legacy_f32_e32 v40, v40, v57
  4538: v_fma_f32 v40, -v40, v40, 1.0
  4540: v_fmac_f32_e64 v42, -v40, v44
  4548: v_sub_f32_e32 v40, 0x404a8efc, v55                   ; 0x404a8efc=3.164977f
  4550: v_rcp_f32_e32 v44, v47
  4554: v_add_f32_e32 v47, v40, v42
  4558: v_fma_f32 v42, 0x3dcccccd, v30, -v53                 ; 0x3dcccccd=0.1f
  4564: v_mul_legacy_f32_e32 v40, 0x3e75dc15, v47            ; 0x3e75dc15=0.2400974f
  456c: v_mul_legacy_f32_e32 v44, v42, v44
  4570: v_cvt_f32_i32_e32 v42, v56
  4574: v_max_f32_e64 v53, v40, v40 clamp
  457c: v_cmpx_lg_f32_e32 v40, v53
  4580: v_mov_b32_e32 v41, 0
  4584: s_andn2_b32 exec_lo, s16, exec_lo
  4588: s_cbranch_execz 26                                   ; -> L_45f4
  458c: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x260
  4594: v_cvt_i32_f32_e32 v53, v42
  4598: v_cmp_eq_u32_e32 vcc_lo, 1, v53
  459c: s_waitcnt lgkmcnt(0)
  45a0: v_mov_b32_e32 v55, s1
  45a4: v_cndmask_b32_e32 v55, s0, v55, vcc_lo
  45a8: v_cmp_eq_u32_e32 vcc_lo, 2, v53
  45ac: s_mov_b32 s0, exec_lo
  45b0: v_cndmask_b32_e64 v55, v55, s2, vcc_lo
  45b8: v_cmp_eq_u32_e32 vcc_lo, 3, v53
  45bc: v_cndmask_b32_e64 v53, v55, s3, vcc_lo
  45c4: v_sub_f32_e32 v55, 1.0, v54
  45c8: v_sub_f32_e32 v53, v40, v53
  45cc: v_mul_legacy_f32_e64 v53, 0x42055556, v53 clamp      ; 0x42055556=33.33334f
  45d8: v_fma_f32 v53, v53, v55, v54
  45e0: v_max_f32_e64 v54, v44, v44 clamp
  45e8: v_mul_legacy_f32_e32 v41, v53, v41
  45ec: v_cmpx_lg_f32_e32 v44, v54
  45f0: v_mov_b32_e32 v41, 0
L_45f4:
  45f4: s_mov_b32 exec_lo, s16
  45f8: v_add_f32_e64 v47, v47, v47 clamp
  4600: v_mov_b32_e32 v53, s21
  4604: v_mul_legacy_f32_e32 v41, v47, v41
  4608: v_cvt_i32_f32_e32 v47, v42
  460c: v_cmp_eq_u32_e32 vcc_lo, 1, v47
  4610: v_cmp_eq_u32_e64 s0, 2, v47
  4618: v_cmp_eq_u32_e64 s1, 3, v47
  4620: v_mov_b32_e32 v47, s13
  4624: v_cndmask_b32_e32 v53, s20, v53, vcc_lo
  4628: v_cndmask_b32_e32 v47, s12, v47, vcc_lo
  462c: v_cndmask_b32_e64 v53, v53, s22, s0
  4634: v_cndmask_b32_e64 v47, v47, s14, s0
  463c: v_cndmask_b32_e64 v56, v53, s23, s1
  4644: v_cndmask_b32_e64 v54, v47, s15, s1
  464c: v_mov_b32_e32 v47, s9
  4650: v_add_f32_e32 v53, 0x3c75c28f, v56                   ; 0x3c75c28f=0.015f
  4658: v_sub_f32_e32 v56, 0x3f7c28f6, v56                   ; 0x3f7c28f6=0.985f
  4660: v_cndmask_b32_e32 v47, s8, v47, vcc_lo
  4664: v_rcp_f32_e32 v56, v56
  4668: v_cndmask_b32_e64 v47, v47, s10, s0
  4670: v_cndmask_b32_e64 v47, v47, s11, s1
  4678: s_buffer_load_dwordx4 s[8:11], s[56:59], 0x260
  4680: v_sub_f32_e32 v55, v54, v47
  4684: v_fma_f32 v57, 0.5, v55, v47
  468c: v_fmac_f32_e32 v47, -0.5, v55
  4690: v_sub_f32_e32 v55, v57, v47
  4694: v_sub_f32_e32 v47, v40, v47
  4698: v_rcp_f32_e32 v55, v55
  469c: v_and_b32_e32 v57, 0x7fffffff, v55
  46a4: v_cmp_class_f32_e64 s2, v55, 0x204
  46b0: v_cndmask_b32_e64 v55, v55, v57, s2
  46b8: v_mul_legacy_f32_e64 v47, v55, v47 clamp
  46c0: s_waitcnt lgkmcnt(0)
  46c4: v_mov_b32_e32 v55, s9
  46c8: v_cndmask_b32_e32 v55, s8, v55, vcc_lo
  46cc: v_cndmask_b32_e64 v55, v55, s10, s0
  46d4: s_mov_b32 s0, exec_lo
  46d8: v_cndmask_b32_e64 v55, v55, s11, s1
  46e0: v_sub_f32_e32 v57, v55, v54
  46e4: v_sub_f32_e32 v54, v40, v54
  46e8: v_rcp_f32_e32 v57, v57
  46ec: v_and_b32_e32 v58, 0x7fffffff, v57
  46f4: v_cmp_class_f32_e64 vcc_lo, v57, 0x204
  4700: v_cndmask_b32_e32 v57, v57, v58, vcc_lo
  4704: v_mul_legacy_f32_e64 v54, v57, v54 clamp
  470c: v_sub_f32_e32 v57, v53, v55
  4710: v_sub_f32_e32 v55, v40, v55
  4714: v_rcp_f32_e32 v57, v57
  4718: v_and_b32_e32 v58, 0x7fffffff, v57
  4720: v_cmp_class_f32_e64 vcc_lo, v57, 0x204
  472c: v_cndmask_b32_e32 v57, v57, v58, vcc_lo
  4730: v_cmp_class_f32_e64 vcc_lo, v56, 0x204
  473c: v_mad_legacy_f32 v55, -v57, v55, 1.0 clamp
  4744: v_and_b32_e32 v57, 0x7fffffff, v56
  474c: v_cndmask_b32_e32 v56, v56, v57, vcc_lo
  4750: v_sub_f32_e32 v57, v40, v53
  4754: v_mul_legacy_f32_e64 v56, v56, v57 clamp
  475c: v_mov_b32_e32 v57, v40
  4760: v_cmpx_eq_u32_e32 0, v39
  4764: v_sub_f32_e32 v57, 1.0, v56
  4768: v_mul_legacy_f32_e32 v41, v57, v41
  476c: v_min_f32_e32 v57, v40, v53
  4770: s_mov_b32 exec_lo, s0
  4774: s_load_dwordx8 s[8:15], s[4:5], 0xaa0
  477c: v_sub_f32_e32 v44, 1.0, v44
  4780: s_mov_b32 s0, 0x3f99999a                             ; 0x3f99999a=1.2f
  4788: v_rndne_f32_e32 v60, v42
  478c: v_fma_f32 v53, v57, s0, 0xbe4ccccd                   ; 0xbe4ccccd=-0.2f
  4798: v_mul_legacy_f32_e32 v57, 0x3e4ccccd, v57            ; 0x3e4ccccd=0.2f
  47a0: v_fma_f32 v58, -v44, v44, 1.0
  47a8: s_mov_b32 s0, 0x3f7c0000                             ; 0x3f7c0000=0.984375f
  47b0: s_mov_b32 s3, 0
  47b4: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  47bc: v_max_f32_e32 v53, v57, v53
  47c0: v_fma_f32 v61, v58, s0, 0x3c400000                   ; 0x3c400000=0.01171875f
  47cc: s_mov_b32 s1, 0xc00000
  47d4: s_movk_i32 s0, 0x92
  47d8: s_load_dwordx8 s[40:47], s[4:5], 0x1140
  47e0: v_fmaak_f32 v54, -0.5, v54, 0x3f4ccccd               ; 0x3f4ccccd=0.8f
  47e8: v_cmp_ne_u32_e32 vcc_lo, 0, v39
  47ec: v_cvt_i32_f32_e32 v45, v45
  47f0: v_cvt_i32_f32_e32 v42, v42
  47f4: v_max_f32_e64 v44, v44, v44 clamp
  47fc: s_waitcnt lgkmcnt(0)
  4800: image_sample_lz v[57:59], [v53,v61,v60], s[8:15], s[0:3] dmask:0xb dim:SQ_RSRC_IMG_2D_ARRAY
  480c: v_cndmask_b32_e64 v39, 0, 1.0, vcc_lo
  4814: v_cmp_eq_u32_e32 vcc_lo, 3, v42
  4818: image_sample_lz v[60:61], [v53,v61,v60], s[40:47], s[0:3] dmask:0xc dim:SQ_RSRC_IMG_2D_ARRAY
  4824: v_nop
  4828: s_mov_b32 s0, 0x3e4ccccd                             ; 0x3e4ccccd=0.2f
  4830: s_mov_b32 s2, 0x40570a3d                             ; 0x40570a3d=3.36f
  4838: v_fma_f32 v53, 0x3dccccce, v56, s0                   ; 0x3dccccce=0.1f
  4844: v_cmp_eq_u32_e64 s0, 3, v31
  484c: v_mov_b32_e32 v56, s21
  4850: v_fmac_f32_e64 v54, -v53, v38
  4858: v_mul_legacy_f32_e32 v53, v53, v38
  485c: v_rcp_f32_e32 v38, v38
  4860: v_fmac_f32_e32 v53, v54, v55
  4864: v_mov_b32_e32 v54, 0x4059999a                        ; 0x4059999a=3.4f
  486c: v_mov_b32_e32 v55, 0x3e19999a                        ; 0x3e19999a=0.15f
  4874: v_rcp_f32_e32 v53, v53
  4878: v_readfirstlane_b32 s1, v54
  487c: v_cndmask_b32_e64 v31, 0x3d4ccccd, v55, s0           ; 0x3d4ccccd=0.05f
  4888: v_add_f32_e32 v55, -1.0, v41
  488c: v_mul_legacy_f32_e32 v31, v39, v31
  4890: v_mov_b32_e32 v39, s1
  4894: s_mov_b32 s1, 0x3fd70a3d                             ; 0x3fd70a3d=1.68f
  489c: v_and_b32_e32 v54, 0x7fffffff, v53
  48a4: v_cmp_class_f32_e64 s0, v53, 0x204
  48b0: v_fma_f32 v47, v55, v47, 0.5
  48b8: v_mov_b32_e32 v55, s21
  48bc: v_cndmask_b32_e32 v39, 0x3fd9999a, v39, vcc_lo       ; 0x3fd9999a=1.7f
  48c4: v_mul_legacy_f32_e32 v31, v31, v41
  48c8: v_cndmask_b32_e64 v53, v53, v54, s0
  48d0: v_cmp_eq_u32_e64 s0, 1, v45
  48d8: v_cndmask_b32_e64 v56, s20, v56, s0
  48e0: v_cmp_eq_u32_e64 s0, 2, v45
  48e8: v_cndmask_b32_e64 v56, v56, s22, s0
  48f0: v_cmp_eq_u32_e64 s0, 3, v45
  48f8: v_cndmask_b32_e64 v45, v56, s23, s0
  4900: v_cmp_gt_f32_e64 s0, v43, v45
  4908: v_sub_f32_e32 v43, 1.0, v52
  490c: s_waitcnt vmcnt(1)
  4910: v_sub_f32_e32 v54, 1.0, v59
  4914: v_mul_f32_e32 v39, v39, v58
  4918: v_add_f32_e64 v59, v47, v47 clamp
  4920: v_mad_f32 v47, v47, -2.0, 1.0 clamp
  4928: v_mad_legacy_f32 v53, -v53, v54, 1.0 clamp
  4930: v_fma_f32 v54, v57, s2, 0xc0133333                   ; 0xc0133333=-2.3f
  493c: v_fma_f32 v57, v57, s1, 0xbf933333                   ; 0xbf933333=-1.15f
  4948: v_cmp_eq_u32_e64 s1, 1, v42
  4950: v_mul_legacy_f32_e32 v39, v39, v41
  4954: v_mul_legacy_f32_e32 v31, v31, v53
  4958: v_cndmask_b32_e32 v54, v57, v54, vcc_lo
  495c: v_cndmask_b32_e64 v55, s20, v55, s1
  4964: v_cmp_eq_u32_e64 s1, 2, v42
  496c: s_waitcnt vmcnt(0)
  4970: v_fmac_f32_e32 v59, v47, v61
  4974: v_fma_f32 v47, -v61, v41, 1.0
  497c: v_mul_legacy_f32_e32 v54, v54, v41
  4980: v_mul_legacy_f32_e32 v45, v60, v41
  4984: v_cndmask_b32_e64 v42, v55, s22, s1
  498c: v_mul_legacy_f32_e32 v55, v31, v44
  4990: v_cndmask_b32_e64 v47, 1.0, v47, s0
  4998: v_mul_legacy_f32_e32 v52, v54, v59
  499c: v_mul_legacy_f32_e32 v45, v45, v53
  49a0: v_cndmask_b32_e64 v42, v42, s23, vcc_lo
  49a8: v_fma_f32 v39, v39, v59, -v55
  49b0: v_mul_legacy_f32_e32 v51, v47, v51
  49b4: v_mul_legacy_f32_e32 v50, v50, v47
  49b8: v_mul_legacy_f32_e32 v46, v47, v46
  49bc: v_cmp_gt_f32_e32 vcc_lo, v40, v42
  49c0: v_mul_legacy_f32_e32 v42, v52, v38
  49c4: v_mul_legacy_f32_e32 v38, v39, v38
  49c8: v_cndmask_b32_e32 v40, 1.0, v43, vcc_lo
  49cc: v_cmp_lt_f32_e32 vcc_lo, 0x41200000, v30             ; 0x41200000=10f
  49d4: v_fmac_f32_e32 v38, v31, v44
  49d8: v_fmac_f32_e32 v50, v45, v40
  49dc: v_mul_legacy_f32_e32 v45, v47, v49
  49e0: v_cndmask_b32_e64 v30, 0, 1.0, vcc_lo
  49e8: v_fmac_f32_e32 v51, v40, v42
  49ec: v_fmac_f32_e32 v46, v40, v41
  49f0: v_max_f32_e32 v37, v50, v37
  49f4: v_fmac_f32_e32 v45, v40, v38
  49f8: v_max3_f32 v43, v48, v53, v30
  4a00: v_mul_legacy_f32_e32 v47, v28, v51
  4a04: v_mul_legacy_f32_e64 v48, v29, -v51
L_4a0c:
  4a0c: s_mov_b32 exec_lo, s84
  4a10: v_mov_b32_e32 v39, 0
  4a14: v_mov_b32_e32 v30, v9
  4a18: v_mov_b32_e32 v31, v8
  4a1c: s_mov_b32 s0, exec_lo
  4a20: v_mov_b32_e32 v28, v39
  4a24: v_mov_b32_e32 v29, v39
  4a28: v_cmpx_lt_f32_e32 0, v46
  4a2c: v_mov_b32_e32 v29, v48
  4a30: v_mov_b32_e32 v28, v47
  4a34: v_mov_b32_e32 v39, v45
  4a38: v_add_f32_e32 v30, v47, v9
  4a3c: v_add_f32_e32 v31, v48, v8
  4a40: v_add_f32_e32 v10, v47, v10
  4a44: v_add_f32_e32 v11, v48, v11
  4a48: s_mov_b32 exec_lo, s0
  4a4c: v_rcp_f32_e32 v47, v36
  4a50: v_mov_b32_e32 v36, 0
  4a54: s_mov_b32 s8, exec_lo
  4a58: v_mul_legacy_f32_e32 v38, v24, v47
  4a5c: v_cmpx_ne_u32_e32 0, v33
  4a60: s_cbranch_execz 30                                   ; -> L_4adc
  4a64: s_load_dwordx4 s[0:3], s[76:77], 0x120
  4a6c: v_add_f32_e32 v36, 0xc0a00000, v34                   ; 0xc0a00000=-5f
  4a74: v_add_f32_e32 v41, 0xc4480666, v32                   ; 0xc4480666=-800.1f
  4a7c: v_add_f32_e64 v40, 0xc1100000, v34 clamp             ; 0xc1100000=-9f
  4a88: v_add_f32_e32 v32, 0xc447fe14, v32                   ; 0xc447fe14=-799.97f
  4a90: v_mad_legacy_f32 v36, 0x3e124925, -v36, 1.0 clamp    ; 0x3e124925=0.1428571f
  4a9c: v_fmac_f32_e32 v41, 0x3e052000, v40                  ; 0x3e052000=0.1300049f
  4aa4: v_fma_f32 v36, -v36, v36, 1.0
  4aac: v_sub_f32_e32 v42, v32, v41
  4ab0: s_waitcnt lgkmcnt(0)
  4ab4: s_buffer_load_dword s0, s[0:3], 0xc8
  4abc: s_waitcnt lgkmcnt(0)
  4ac0: v_subrev_f32_e32 v46, s0, v4
  4ac4: v_sub_f32_e32 v47, v46, v32
  4ac8: v_sub_f32_e32 v32, v41, v46
  4acc: v_fmac_f32_e32 v42, v36, v47
  4ad0: v_fmac_f32_e32 v32, v42, v43
  4ad4: v_min_f32_e32 v32, 0, v32
  4ad8: v_mul_legacy_f32_e32 v36, v32, v35
L_4adc:
  4adc: s_mov_b32 exec_lo, s8
  4ae0: v_add_f32_e32 v39, v36, v39
  4ae4: s_mov_b32 s0, exec_lo
  4ae8: v_add_f32_e32 v4, v39, v4
  4aec: v_cmpx_ne_u32_e32 0, v33
  4af0: v_add_f32_e32 v32, 0xc226995e, v34                   ; 0xc226995e=-41.64977f
  4af8: v_mul_legacy_f32_e32 v33, 0xbe4ccccd, v35            ; 0xbe4ccccd=-0.2f
  4b00: v_mad_legacy_f32 v32, 0x3dcccccd, -v32, 1.0 clamp    ; 0x3dcccccd=0.1f
  4b0c: v_fmac_f32_e32 v39, v33, v32
L_4b10:
  4b10: s_mov_b32 exec_lo, s83
  4b14: s_nop 0
L_4b18:
  4b18: v_rcp_f32_e32 v32, s72
  4b1c: v_subrev_f32_e32 v34, s74, v11
  4b20: v_subrev_f32_e32 v35, s75, v10
  4b24: s_mov_b32 s16, exec_lo
  4b28: v_rcp_f32_e32 v33, s73
  4b2c: v_mul_legacy_f32_e32 v34, v34, v32
  4b30: v_mul_legacy_f32_e32 v35, v35, v33
  4b34: v_fma_f32 v32, v34, 2.0, -1.0
  4b3c: v_fma_f32 v33, v35, 2.0, -1.0
  4b44: v_max_f32_e64 v32, |v32|, |v33| clamp
  4b4c: v_add_f32_e32 v32, 0xbf4ccccd, v32                   ; 0xbf4ccccd=-0.8f
  4b54: v_mul_legacy_f32_e64 v32, 0x40a00001, v32 clamp      ; 0x40a00001=5f
  4b60: v_fmaak_f32 v33, -2.0, v32, 0x40400000               ; 0x40400000=3f
  4b68: v_mul_legacy_f32_e32 v32, v32, v32
  4b6c: v_mul_legacy_f32_e32 v33, v32, v33
  4b70: v_mov_b32_e32 v32, 0
  4b74: v_cmpx_gt_f32_e32 1.0, v33
  4b78: s_cbranch_execz 15                                   ; -> L_4bb8
  4b7c: s_load_dwordx8 s[8:15], s[4:5], 0xa80
  4b84: v_sub_f32_e32 v35, 1.0, v35
  4b88: s_movk_i32 s0, 0x92
  4b8c: s_mov_b32 s1, 0xc00000
  4b94: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  4b9c: s_mov_b32 s3, 0
  4ba0: s_waitcnt lgkmcnt(0)
  4ba4: image_sample_lz v32, v[34:35], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4bac: v_sub_f32_e32 v34, 1.0, v33
  4bb0: s_waitcnt vmcnt(0)
  4bb4: v_mul_legacy_f32_e32 v32, v32, v34
L_4bb8:
  4bb8: s_mov_b32 exec_lo, s16
  4bbc: s_mov_b32 s8, exec_lo
  4bc0: v_cmpx_lt_f32_e32 0, v33
  4bc4: s_cbranch_execz 20                                   ; -> L_4c18
  4bc8: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x1c0
  4bd0: s_waitcnt lgkmcnt(0)
  4bd4: v_rcp_f32_e32 v34, s0
  4bd8: v_subrev_f32_e32 v36, s2, v11
  4bdc: v_subrev_f32_e32 v40, s3, v10
  4be0: s_movk_i32 s0, 0x92
  4be4: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  4bec: v_rcp_f32_e32 v35, s1
  4bf0: s_mov_b32 s1, 0xc00000
  4bf8: s_mov_b32 s3, 0
  4bfc: v_mul_legacy_f32_e32 v34, v36, v34
  4c00: v_fma_f32 v35, -v40, v35, 1.0
  4c08: image_sample_lz v34, v[34:35], s[24:31], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4c10: s_waitcnt vmcnt(0)
  4c14: v_fmac_f32_e32 v32, v34, v33
L_4c18:
  4c18: s_mov_b32 exec_lo, s8
  4c1c: s_waitcnt lgkmcnt(0)
  4c20: s_load_dwordx8 s[24:31], s[4:5], 0x340
  4c28: s_buffer_load_dword s83, s[56:59], 56
  4c30: s_buffer_load_dwordx8 s[16:23], s[56:59], 0x190
  4c38: s_load_dwordx8 s[32:39], s[4:5], 0xd80
  4c40: s_buffer_load_dwordx4 s[40:43], s[56:59], 16
  4c48: s_load_dwordx8 s[8:15], s[4:5], 0x320
  4c50: v_min_f32_e32 v34, 0, v39
  4c54: s_movk_i32 s0, 0x92
  4c58: s_mov_b32 s1, 0xc00000
  4c60: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  4c68: s_mov_b32 s3, 0
  4c6c: s_movk_i32 s72, 0x92
  4c70: s_mov_b32 s73, 0xc00000
  4c78: s_brev_b32 s74, 40
  4c7c: s_mov_b32 s75, 0
  4c80: s_buffer_load_dwordx4 s[44:47], s[56:59], 40
  4c88: v_mul_legacy_f32_e32 v27, v27, v16
  4c8c: v_mul_legacy_f32_e32 v40, v24, v16
  4c90: v_mov_b32_e32 v33, 1.0
  4c94: s_waitcnt lgkmcnt(0)
  4c98: v_mul_legacy_f32_e64 v35, s83, 0.15915494
  4ca0: v_fma_f32 v36, v11, s16, s18 clamp
  4ca8: v_fma_f32 v39, v10, s17, s19 clamp
  4cb0: v_add_f32_e64 v41, s20, -1.0
  4cb8: v_add_f32_e64 v42, s21, -1.0
  4cc0: v_trunc_f32_e32 v35, v35
  4cc4: v_max_f32_e64 v47, v36, v36 clamp
  4ccc: v_max_f32_e64 v48, v39, v39 clamp
  4cd4: image_sample_lz v[43:46], [v36,v39], s[32:39], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  4ce0: image_sample_lz v55, [v36,v39], s[24:31], s[72:75] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4cec: v_fma_f32 v35, s83, 0.15915494, -v35
  4cf4: v_fma_f32 v36, s20, v47, -0.5
  4cfc: v_fma_f32 v39, s21, v48, -0.5
  4d04: v_max_f32_e64 v47, 0x38d1b717, s40                   ; 0x38d1b717=0.0001f
  4d10: v_max_f32_e64 v56, 0x38d1b717, s41                   ; 0x38d1b717=0.0001f
  4d1c: v_sin_f32_e32 v57, v35
  4d20: v_min_f32_e32 v36, v36, v41
  4d24: v_min_f32_e32 v41, v39, v42
  4d28: v_max_f32_e64 v58, 0x38d1b717, s42                   ; 0x38d1b717=0.0001f
  4d34: s_mov_b32 s32, exec_lo
  4d38: v_rcp_f32_e32 v59, v47
  4d3c: v_floor_f32_e32 v42, v36
  4d40: v_floor_f32_e32 v47, v41
  4d44: v_fract_f32_e32 v39, v36
  4d48: v_fract_f32_e32 v36, v41
  4d4c: v_cos_f32_e32 v35, v35
  4d50: v_add_f32_e32 v41, 0.5, v42
  4d54: v_add_f32_e32 v42, 0.5, v47
  4d58: v_mul_legacy_f32_e32 v41, s22, v41
  4d5c: v_mul_legacy_f32_e32 v42, s23, v42
  4d60: image_gather4_lz v[47:50], v[41:42], s[8:15], s[0:3] dmask:0x2 dim:SQ_RSRC_IMG_2D
  4d68: image_gather4_lz v[51:54], v[41:42], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4d70: s_waitcnt vmcnt(3)
  4d74: v_fma_f32 v43, v43, 2.0, -1.0
  4d7c: s_waitcnt vmcnt(2)
  4d80: v_fmac_f32_e32 v34, 0x44c80000, v55                  ; 0x44c80000=1600f
  4d88: v_fma_f32 v44, v44, 2.0, -1.0
  4d90: v_sub_f32_e32 v45, v45, v46
  4d94: v_mul_legacy_f32_e32 v43, v43, v57
  4d98: v_fmac_f32_e32 v34, 0xc4c80000, v32                  ; 0xc4c80000=-1600f
  4da0: v_fma_f32 v45, s47, v45, v46
  4da8: v_fma_f32 v32, v44, v35, -v43
  4db0: v_max_f32_e32 v55, 0, v34
  4db4: v_sub_f32_e32 v46, 1.0, v45
  4db8: v_fma_f32 v45, v45, -0.5, 1.0
  4dc0: v_sub_f32_e64 v32, 1.0, v32 clamp
  4dc8: v_fma_f32 v32, s44, v32, s45
  4dd0: v_med3_f32 v32, v32, s46, 1.0
  4dd8: s_waitcnt vmcnt(1)
  4ddc: v_sub_f32_e32 v34, v48, v47
  4de0: v_sub_f32_e32 v35, v49, v50
  4de4: s_waitcnt vmcnt(0)
  4de8: v_sub_f32_e32 v44, v53, v54
  4dec: v_sub_f32_e32 v43, v52, v51
  4df0: v_fma_f32 v34, v34, v39, v47
  4df8: v_fma_f32 v47, v35, v39, v50
  4e00: v_fma_f32 v48, v44, v39, v54
  4e08: v_fma_f32 v35, v43, v39, v51
  4e10: v_sub_f32_e32 v34, v34, v47
  4e14: v_sub_f32_e32 v35, v35, v48
  4e18: v_fmac_f32_e32 v47, v34, v36
  4e1c: v_fmac_f32_e32 v48, v35, v36
  4e20: v_max_f32_e64 v34, v47, v47 clamp
  4e28: v_mul_legacy_f32_e32 v34, 0x41700000, v34            ; 0x41700000=15f
  4e30: v_cvt_i32_f32_e32 v49, v34
  4e34: v_cmp_gt_i32_e32 vcc_lo, 15, v49
  4e38: v_add_nc_u32_e32 v34, 5, v49
  4e3c: v_add_co_ci_u32_e32 v43, vcc_lo, 5, v49, vcc_lo
  4e40: buffer_load_dwordx2 v[34:35], v34, s[56:59], 0 idxen
  4e48: v_cvt_f32_i32_e32 v49, v49
  4e4c: buffer_load_dwordx2 v[43:44], v43, s[56:59], 0 idxen
  4e54: v_fma_f32 v47, 0x41700000, v47, -v49 clamp           ; 0x41700000=15f
  4e60: s_waitcnt vmcnt(0)
  4e64: v_sub_f32_e32 v44, v44, v35
  4e68: v_sub_f32_e32 v43, v43, v34
  4e6c: v_fmac_f32_e32 v35, v44, v47
  4e70: v_fmac_f32_e32 v34, v43, v47
  4e74: v_mul_legacy_f32_e32 v35, s42, v35
  4e78: v_mul_legacy_f32_e32 v34, s41, v34
  4e7c: v_mul_legacy_f32_e32 v44, v35, v32
  4e80: v_mul_legacy_f32_e32 v32, v34, v32
  4e84: v_rcp_f32_e32 v35, v56
  4e88: v_mul_legacy_f32_e32 v34, v44, v46
  4e8c: v_mul_legacy_f32_e32 v43, v32, v45
  4e90: v_med3_f32 v34, v55, 0, v34
  4e98: v_fmac_f32_e64 v55, -v44, v46
  4ea0: v_rcp_f32_e32 v44, v58
  4ea4: v_mul_legacy_f32_e32 v46, s40, v48
  4ea8: v_med3_f32 v43, v55, 0, v43
  4eb0: v_fmac_f32_e64 v55, -v32, v45
  4eb8: v_med3_f32 v32, v55, 0, v46
  4ec0: v_mul_legacy_f32_e64 v46, v43, v35 clamp
  4ec8: v_mul_legacy_f32_e64 v34, v34, v44 clamp
  4ed0: v_mul_legacy_f32_e64 v43, v32, v59 clamp
  4ed8: v_mul_legacy_f32_e32 v35, v27, v46
  4edc: v_mul_legacy_f32_e32 v34, v40, v34
  4ee0: v_mov_b32_e32 v27, v10
  4ee4: v_mov_b32_e32 v32, v11
  4ee8: v_mul_legacy_f32_e32 v40, v43, v16
  4eec: v_cmpx_lt_f32_e32 0, v40
  4ef0: s_cbranch_execz 0x86                                 ; -> L_510c
  4ef4: s_load_dwordx8 s[8:15], s[4:5], 0x320
  4efc: s_load_dwordx8 s[40:47], s[4:5], 0x3c0
  4f04: s_load_dwordx8 s[24:31], s[4:5], 0xe20
  4f0c: s_waitcnt lgkmcnt(0)
  4f10: image_gather4_lz v[41:44], v[41:42], s[8:15], s[0:3] dmask:0x4 dim:SQ_RSRC_IMG_2D
  4f18: v_nop
  4f1c: s_buffer_load_dword s0, s[56:59], null
  4f24: s_load_dwordx8 s[8:15], s[4:5], 0xda0
  4f2c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  4f34: s_mov_b32 s1, 0xc00000
  4f3c: s_mov_b32 s3, 0
  4f40: s_waitcnt vmcnt(0)
  4f44: v_sub_f32_e32 v27, 0.5, v41
  4f48: v_sub_f32_e32 v32, 0.5, v44
  4f4c: v_add_f32_e32 v33, 0.5, v41
  4f50: v_add_f32_e32 v27, v27, v42
  4f54: v_add_f32_e32 v32, v32, v43
  4f58: v_fract_f32_e32 v27, v27
  4f5c: v_fract_f32_e32 v32, v32
  4f60: v_add_f32_e32 v42, -0.5, v27
  4f64: v_add_f32_e32 v46, -0.5, v32
  4f68: v_fmac_f32_e32 v33, v42, v39
  4f6c: v_fma_f32 v27, v46, v39, v44
  4f74: v_sub_f32_e32 v32, v33, v27
  4f78: v_fract_f32_e32 v32, v32
  4f7c: v_add_f32_e32 v42, -0.5, v32
  4f80: v_fmac_f32_e32 v27, v42, v36
  4f84: s_waitcnt lgkmcnt(0)
  4f88: v_mul_legacy_f32_e32 v42, s0, v10
  4f8c: v_mul_legacy_f32_e32 v32, 0xc1000000, v27            ; 0xc1000000=-8f
  4f94: v_floor_f32_e32 v36, v32
  4f98: v_mul_legacy_f32_e32 v32, 0x3e000000, v36            ; 0x3e000000=0.125f
  4fa0: v_trunc_f32_e32 v39, v32
  4fa4: v_fma_f32 v32, 0x3e000000, v36, -v39                 ; 0x3e000000=0.125f
  4fb0: v_mul_legacy_f32_e32 v36, 0xbf490fdb, v36            ; 0xbf490fdb=-0.7853982f
  4fb8: v_sin_f32_e32 v39, v32
  4fbc: v_fmac_f32_e32 v36, 0xc0c90fdb, v27                  ; 0xc0c90fdb=-6.283185f
  4fc4: v_cos_f32_e32 v43, v32
  4fc8: v_mul_legacy_f32_e32 v32, s0, v11
  4fcc: s_mov_b32 s0, 0
  4fd0: v_mul_legacy_f32_e64 v27, 0x3fa2f983, v36 clamp      ; 0x3fa2f983=1.273239f
  4fdc: v_add_f32_e32 v27, -0.5, v27
  4fe0: v_sub_f32_e32 v33, v43, v39
  4fe4: v_add_f32_e32 v41, v39, v43
  4fe8: v_mul_legacy_f32_e32 v46, v32, v43
  4fec: v_fma_f32 v27, 0x40a00000, v27, 0.5                  ; 0x40a00000=5f
  4ff8: v_mul_legacy_f32_e32 v45, 0x3f3504f3, v33            ; 0x3f3504f3=0.7071068f
  5000: v_mul_legacy_f32_e32 v44, 0x3f3504f3, v41            ; 0x3f3504f3=0.7071068f
  5008: v_mul_legacy_f32_e32 v33, v32, v39
  500c: v_fmac_f32_e32 v46, v42, v39
  5010: v_sub_f32_e64 v36, 1.0, v27 clamp
  5018: v_mul_legacy_f32_e32 v48, v32, v45
  501c: v_mul_legacy_f32_e32 v41, v32, v44
  5020: v_fma_f32 v47, v42, v43, -v33
  5028: v_max_f32_e64 v51, v27, v27 clamp
  5030: v_mul_legacy_f32_e32 v52, v36, v40
  5034: v_fmac_f32_e32 v48, v42, v44
  5038: v_fma_f32 v49, v42, v45, -v41
  5040: image_sample_lz v[32:33], [v46,v47], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  504c: image_sample_lz v[41:42], [v48,v49], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  5058: image_sample_lz v50, [v46,v47], s[40:47], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5064: image_sample_lz v46, [v46,v47], s[24:31], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5070: image_sample_lz v47, [v48,v49], s[40:47], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  507c: image_sample_lz v48, [v48,v49], s[24:31], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5088: s_waitcnt vmcnt(5)
  508c: v_mul_legacy_f32_e32 v49, v32, v39
  5090: v_mul_legacy_f32_e32 v39, v39, v33
  5094: v_fmac_f32_e32 v49, v43, v33
  5098: v_fma_f32 v27, v32, v43, -v39
  50a0: s_waitcnt vmcnt(4)
  50a4: v_mul_legacy_f32_e32 v32, v44, v42
  50a8: v_mul_legacy_f32_e32 v44, v41, v44
  50ac: s_waitcnt vmcnt(3)
  50b0: v_mul_legacy_f32_e32 v33, v50, v36
  50b4: v_mul_legacy_f32_e32 v39, v51, v40
  50b8: v_mul_legacy_f32_e32 v43, v27, v52
  50bc: v_fma_f32 v41, v41, v45, -v32
  50c4: v_fmac_f32_e32 v44, v45, v42
  50c8: v_mul_legacy_f32_e32 v42, v49, v52
  50cc: s_waitcnt vmcnt(2)
  50d0: v_fmac_f32_e32 v4, v46, v52
  50d4: s_waitcnt vmcnt(1)
  50d8: v_fmac_f32_e32 v33, v47, v51
  50dc: v_mov_b32_e32 v32, v11
  50e0: v_fmac_f32_e32 v43, v41, v39
  50e4: v_mov_b32_e32 v27, v10
  50e8: v_fmac_f32_e32 v42, v44, v39
  50ec: s_waitcnt vmcnt(0)
  50f0: v_fmac_f32_e32 v4, v48, v39
  50f4: v_fma_f32 v33, v33, v40, 1.0
  50fc: v_fmac_f32_e32 v32, 0x3f28f5c3, v43                  ; 0x3f28f5c3=0.66f
  5104: v_fmac_f32_e32 v27, 0x3f28f5c3, v42                  ; 0x3f28f5c3=0.66f
L_510c:
  510c: s_mov_b32 exec_lo, s32
  5110: s_mov_b32 s32, exec_lo
  5114: v_cmpx_lt_f32_e32 0, v35
  5118: s_cbranch_execz 32                                   ; -> L_519c
  511c: s_buffer_load_dword s1, s[56:59], 4
  5124: s_load_dwordx8 s[8:15], s[4:5], 0x700
  512c: s_load_dwordx8 s[40:47], s[4:5], 0xd20
  5134: s_load_dwordx8 s[24:31], s[4:5], 0x400
  513c: s_mov_b32 s0, 0
  5140: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  5148: s_mov_b32 s3, 0
  514c: v_mul_legacy_f32_e32 v46, 0x3f28f5c3, v35            ; 0x3f28f5c3=0.66f
  5154: s_waitcnt lgkmcnt(0)
  5158: v_mul_legacy_f32_e32 v39, s1, v32
  515c: v_mul_legacy_f32_e32 v40, s1, v27
  5160: s_mov_b32 s1, 0xc00000
  5168: image_sample_lz v41, v[39:40], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5170: image_sample_lz v42, v[39:40], s[40:47], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5178: image_sample_lz v[39:40], v[39:40], s[24:31], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  5180: s_waitcnt vmcnt(2)
  5184: v_fmac_f32_e32 v4, v41, v35
  5188: s_waitcnt vmcnt(1)
  518c: v_fmac_f32_e32 v33, v42, v35
  5190: s_waitcnt vmcnt(0)
  5194: v_fmac_f32_e32 v32, v46, v39
  5198: v_fmac_f32_e32 v27, v46, v40
L_519c:
  519c: s_mov_b32 exec_lo, s32
  51a0: s_mov_b32 s16, exec_lo
  51a4: v_cmpx_lt_f32_e32 0, v34
  51a8: s_cbranch_execz 0xf6                                 ; -> L_5584
  51ac: v_mul_legacy_f32_e32 v43, 0xbd888889, v27            ; 0xbd888889=-0.06666667f
  51b4: v_mul_legacy_f32_e32 v44, 0x3e088889, v27            ; 0x3e088889=0.1333333f
  51bc: s_load_dwordx8 s[8:15], s[4:5], 0x940
  51c4: s_mov_b32 s17, exec_lo
  51c8: v_fmac_f32_e32 v43, 0x3dec7b91, v32                  ; 0x3dec7b91=0.1154701f
  51d0: v_fract_f32_e32 v36, v44
  51d4: v_floor_f32_e32 v49, v44
  51d8: v_fract_f32_e32 v35, v43
  51dc: v_floor_f32_e32 v48, v43
  51e0: v_sub_f32_e32 v39, 1.0, v35
  51e4: v_sub_f32_e32 v39, v39, v36
  51e8: v_cmp_lt_f32_e32 vcc_lo, 0x80000000, v39             ; 0x80000000=-0f
  51f0: v_cndmask_b32_e64 v46, 1.0, 0, vcc_lo
  51f8: v_fma_f32 v45, v46, -2.0, 1.0
  5200: v_mul_legacy_f32_e32 v39, v39, v45
  5204: v_fma_f32 v36, v45, v36, v46
  520c: v_fma_f32 v35, v45, v35, v46
  5214: v_cvt_i32_f32_e32 v45, v46
  5218: v_log_f32_e32 v41, v39
  521c: v_cvt_f32_i32_e32 v45, v45
  5220: v_log_f32_e32 v40, v36
  5224: v_add_f32_e32 v51, v49, v45
  5228: v_log_f32_e32 v42, v35
  522c: v_mul_legacy_f32_e32 v41, 0x42160000, v41            ; 0x42160000=37.5f
  5234: v_mul_legacy_f32_e32 v40, 0x42160000, v40            ; 0x42160000=37.5f
  523c: v_exp_f32_e32 v41, v41
  5240: v_mul_legacy_f32_e32 v42, 0x42160000, v42            ; 0x42160000=37.5f
  5248: v_exp_f32_e32 v40, v40
  524c: v_mul_legacy_f32_e32 v39, v41, v39
  5250: v_exp_f32_e32 v42, v42
  5254: v_sub_f32_e32 v41, 1.0, v46
  5258: v_fma_f32 v47, v36, v40, v39
  5260: v_mul_legacy_f32_e32 v36, v36, v40
  5264: v_cvt_i32_f32_e32 v41, v41
  5268: v_fmac_f32_e32 v47, v35, v42
  526c: v_cvt_f32_i32_e32 v50, v41
  5270: v_add_f32_e32 v41, v48, v45
  5274: v_mul_legacy_f32_e32 v35, v35, v42
  5278: v_rcp_f32_e32 v47, v47
  527c: v_add_f32_e32 v45, v49, v50
  5280: v_add_f32_e32 v48, v48, v50
  5284: v_cvt_i32_f32_e32 v41, v41
  5288: v_cvt_i32_f32_e32 v42, v45
  528c: v_mul_legacy_f32_e32 v45, v39, v47
  5290: v_mul_legacy_f32_e32 v40, v36, v47
  5294: v_mul_legacy_f32_e32 v35, v35, v47
  5298: v_cvt_i32_f32_e32 v36, v48
  529c: v_cvt_i32_f32_e32 v39, v51
  52a0: v_cmpx_lt_f32_e32 0x3c23d70a, v45                    ; 0x3c23d70a=0.01f
  52a8: s_cbranch_execz 63                                   ; -> L_53a8
  52ac: v_cvt_i32_f32_e32 v46, v46
  52b0: v_floor_f32_e32 v43, v43
  52b4: v_floor_f32_e32 v44, v44
  52b8: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  52c0: s_mov_b32 s1, 0xc00000
  52c8: v_cvt_f32_i32_e32 v46, v46
  52cc: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  52d4: s_mov_b32 s3, 0
  52d8: v_add_f32_e32 v43, v43, v46
  52dc: v_add_f32_e32 v44, v44, v46
  52e0: v_cvt_i32_f32_e32 v43, v43
  52e4: v_cvt_i32_f32_e32 v44, v44
  52e8: v_mad_u32_u24 v43, 0xc083c5, v43, s0
  52f4: v_mad_u32_u24 v44, 0xc083c5, v44, s0
  5300: s_buffer_load_dword s0, s[56:59], 8
  5308: v_mad_u32_u24 v43, 0xc083c5, v44, v43
  5314: v_mad_u32_u24 v44, 0xc083c5, v43, v44
  5320: v_lshrrev_b32_e32 v46, 12, v43
  5324: v_lshrrev_b32_e32 v47, 12, v44
  5328: v_xor_b32_e32 v43, v46, v43
  532c: v_xor_b32_e32 v44, v47, v44
  5330: v_mad_u32_u24 v43, 0xc083c5, v44, v43
  533c: v_mad_u32_u24 v44, 0xc083c5, v43, v44
  5348: v_lshrrev_b32_e32 v46, 12, v43
  534c: v_and_b32_e32 v43, 0xffffff, v43
  5354: v_lshrrev_b32_e32 v47, 12, v44
  5358: v_and_b32_e32 v44, 0xffffff, v44
  5360: v_xor_b32_e32 v43, v43, v46
  5364: v_xor_b32_e32 v44, v44, v47
  5368: v_cvt_f32_u32_e32 v43, v43
  536c: s_waitcnt lgkmcnt(0)
  5370: v_mul_legacy_f32_e32 v47, s0, v27
  5374: v_cvt_f32_u32_e32 v44, v44
  5378: v_mul_legacy_f32_e32 v46, 0x33800000, v43            ; 0x33800000=f16(0,0.23438)
  5380: v_fmac_f32_e32 v47, 0x33800000, v44                  ; 0x33800000=f16(0,0.23438)
  5388: v_fmac_f32_e32 v46, s0, v32
  538c: s_mov_b32 s0, 0
  5390: image_sample_lz v43, [v46,v47], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  539c: v_mul_legacy_f32_e32 v46, v45, v34
  53a0: s_waitcnt vmcnt(0)
  53a4: v_fmac_f32_e32 v4, v46, v43
L_53a8:
  53a8: s_mov_b32 exec_lo, s17
  53ac: s_mov_b32 s17, exec_lo
  53b0: v_cmpx_lt_f32_e32 0x3c23d70a, v40                    ; 0x3c23d70a=0.01f
  53b8: s_cbranch_execz 54                                   ; -> L_5494
  53bc: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  53c4: s_mov_b32 s1, 0xc00000
  53cc: v_mad_u32_u24 v41, 0xc083c5, v41, s0
  53d8: v_mad_u32_u24 v42, 0xc083c5, v42, s0
  53e4: s_buffer_load_dword s0, s[56:59], 8
  53ec: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  53f4: s_mov_b32 s3, 0
  53f8: v_mad_u32_u24 v41, 0xc083c5, v42, v41
  5404: v_mad_u32_u24 v42, 0xc083c5, v41, v42
  5410: v_lshrrev_b32_e32 v43, 12, v41
  5414: v_lshrrev_b32_e32 v44, 12, v42
  5418: v_xor_b32_e32 v41, v43, v41
  541c: v_xor_b32_e32 v42, v44, v42
  5420: v_mad_u32_u24 v41, 0xc083c5, v42, v41
  542c: v_mad_u32_u24 v42, 0xc083c5, v41, v42
  5438: v_lshrrev_b32_e32 v43, 12, v41
  543c: v_and_b32_e32 v41, 0xffffff, v41
  5444: v_lshrrev_b32_e32 v44, 12, v42
  5448: v_and_b32_e32 v42, 0xffffff, v42
  5450: v_xor_b32_e32 v41, v41, v43
  5454: v_xor_b32_e32 v42, v42, v44
  5458: v_cvt_f32_u32_e32 v41, v41
  545c: s_waitcnt lgkmcnt(0)
  5460: v_mul_legacy_f32_e32 v44, s0, v27
  5464: v_cvt_f32_u32_e32 v42, v42
  5468: v_mul_legacy_f32_e32 v43, 0x33800000, v41            ; 0x33800000=f16(0,0.23438)
  5470: v_fmac_f32_e32 v44, 0x33800000, v42                  ; 0x33800000=f16(0,0.23438)
  5478: v_fmac_f32_e32 v43, s0, v32
  547c: s_mov_b32 s0, 0
  5480: image_sample_lz v41, v[43:44], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5488: v_mul_legacy_f32_e32 v43, v40, v34
  548c: s_waitcnt vmcnt(0)
  5490: v_fmac_f32_e32 v4, v43, v41
L_5494:
  5494: s_mov_b32 exec_lo, s17
  5498: s_mov_b32 s17, exec_lo
  549c: v_cmpx_lt_f32_e32 0x3c23d70a, v35                    ; 0x3c23d70a=0.01f
  54a4: s_cbranch_execz 55                                   ; -> L_5584
  54a8: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  54b0: s_mov_b32 s1, 0xc00000
  54b8: v_mad_u32_u24 v36, 0xc083c5, v36, s0
  54c4: v_mad_u32_u24 v39, 0xc083c5, v39, s0
  54d0: s_buffer_load_dword s0, s[56:59], 8
  54d8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  54e0: s_mov_b32 s3, 0
  54e4: v_mul_legacy_f32_e32 v34, v35, v34
  54e8: v_mad_u32_u24 v36, 0xc083c5, v39, v36
  54f4: v_mad_u32_u24 v39, 0xc083c5, v36, v39
  5500: v_lshrrev_b32_e32 v43, 12, v36
  5504: v_lshrrev_b32_e32 v41, 12, v39
  5508: v_xor_b32_e32 v36, v43, v36
  550c: v_xor_b32_e32 v39, v41, v39
  5510: v_mad_u32_u24 v36, 0xc083c5, v39, v36
  551c: v_mad_u32_u24 v39, 0xc083c5, v36, v39
  5528: v_lshrrev_b32_e32 v40, 12, v36
  552c: v_and_b32_e32 v43, 0xffffff, v36
  5534: v_lshrrev_b32_e32 v41, 12, v39
  5538: v_and_b32_e32 v39, 0xffffff, v39
  5540: v_xor_b32_e32 v36, v43, v40
  5544: v_xor_b32_e32 v39, v39, v41
  5548: v_cvt_f32_u32_e32 v36, v36
  554c: s_waitcnt lgkmcnt(0)
  5550: v_mul_legacy_f32_e32 v41, s0, v27
  5554: v_cvt_f32_u32_e32 v39, v39
  5558: v_mul_legacy_f32_e32 v43, 0x33800000, v36            ; 0x33800000=f16(0,0.23438)
  5560: v_fmac_f32_e32 v41, 0x33800000, v39                  ; 0x33800000=f16(0,0.23438)
  5568: v_fmac_f32_e32 v43, s0, v32
  556c: s_mov_b32 s0, 0
  5570: image_sample_lz v39, [v43,v41], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  557c: s_waitcnt vmcnt(0)
  5580: v_fmac_f32_e32 v4, v34, v39
L_5584:
  5584: s_mov_b32 exec_lo, s16
  5588: s_mov_b32 s18, exec_lo
  558c: v_cmpx_lt_f32_e32 0, v38
  5590: s_cbranch_execz 0x168                                ; -> L_5b34
  5594: v_mov_b32_e32 v35, 0
  5598: s_mov_b32 s19, exec_lo
  559c: v_cmpx_lt_f32_e32 0, v37
  55a0: s_cbranch_execz 0x162                                ; -> L_5b2c
  55a4: s_buffer_load_dwordx2 s[16:17], s[52:55], 0x90
  55ac: v_mul_legacy_f32_e32 v36, 0x405db3d7, v32            ; 0x405db3d7=3.464102f
  55b4: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  55bc: s_waitcnt lgkmcnt(0)
  55c0: v_mul_legacy_f32_e64 v34, 0x3ccccccd, s17            ; 0x3ccccccd=0.025f
  55cc: v_mul_legacy_f32_e32 v41, v34, v27
  55d0: v_fma_f32 v39, v34, v27, v41
  55d8: v_mul_legacy_f32_e32 v45, 4.0, v41
  55dc: v_fma_f32 v44, v36, v34, -v39
  55e4: v_fract_f32_e32 v41, v45
  55e8: v_floor_f32_e32 v36, v45
  55ec: v_fract_f32_e32 v40, v44
  55f0: v_floor_f32_e32 v39, v44
  55f4: v_sub_f32_e32 v34, 1.0, v40
  55f8: v_sub_f32_e32 v42, v34, v41
  55fc: v_cmp_lt_f32_e32 vcc_lo, 0x80000000, v42             ; 0x80000000=-0f
  5604: v_cndmask_b32_e64 v47, 1.0, 0, vcc_lo
  560c: v_sub_f32_e32 v34, 1.0, v47
  5610: v_cvt_i32_f32_e32 v35, v47
  5614: v_fma_f32 v50, v47, -2.0, 1.0
  561c: v_cvt_i32_f32_e32 v34, v34
  5620: v_cvt_f32_i32_e32 v35, v35
  5624: v_mul_legacy_f32_e32 v42, v42, v50
  5628: v_fma_f32 v41, v50, v41, v47
  5630: v_fma_f32 v40, v50, v40, v47
  5638: v_cvt_f32_i32_e32 v34, v34
  563c: v_add_f32_e32 v43, v39, v35
  5640: v_add_f32_e32 v35, v36, v35
  5644: v_log_f32_e32 v50, v42
  5648: v_add_f32_e32 v46, v36, v34
  564c: v_add_f32_e32 v34, v39, v34
  5650: v_cvt_i32_f32_e32 v36, v43
  5654: v_cvt_i32_f32_e32 v35, v35
  5658: v_log_f32_e32 v55, v41
  565c: v_cvt_i32_f32_e32 v39, v46
  5660: v_cvt_i32_f32_e32 v34, v34
  5664: v_mad_u32_u24 v43, 0xc083c5, v36, s0
  5670: v_mad_u32_u24 v48, 0xc083c5, v35, s0
  567c: v_mad_u32_u24 v46, 0xc083c5, v39, s0
  5688: v_mad_u32_u24 v49, 0xc083c5, v34, s0
  5694: v_mad_u32_u24 v43, 0xc083c5, v46, v43
  56a0: v_mad_u32_u24 v49, 0xc083c5, v48, v49
  56ac: v_mad_u32_u24 v46, 0xc083c5, v43, v46
  56b8: v_mad_u32_u24 v48, 0xc083c5, v49, v48
  56c4: v_lshrrev_b32_e32 v51, 12, v43
  56c8: v_lshrrev_b32_e32 v53, 12, v49
  56cc: v_lshrrev_b32_e32 v52, 12, v46
  56d0: v_lshrrev_b32_e32 v54, 12, v48
  56d4: v_xor_b32_e32 v43, v51, v43
  56d8: v_xor_b32_e32 v49, v53, v49
  56dc: v_xor_b32_e32 v46, v52, v46
  56e0: v_xor_b32_e32 v48, v54, v48
  56e4: v_mad_u32_u24 v43, 0xc083c5, v46, v43
  56f0: v_mad_u32_u24 v48, 0xc083c5, v48, v49
  56fc: v_mul_legacy_f32_e32 v49, 0x428c0000, v50            ; 0x428c0000=70f
  5704: v_log_f32_e32 v46, v40
  5708: v_mul_legacy_f32_e32 v50, 0x428c0000, v55            ; 0x428c0000=70f
  5710: v_lshrrev_b32_e32 v51, 12, v43
  5714: v_and_b32_e32 v43, 0xffffff, v43
  571c: v_lshrrev_b32_e32 v52, 12, v48
  5720: v_and_b32_e32 v48, 0xffffff, v48
  5728: v_exp_f32_e32 v49, v49
  572c: v_xor_b32_e32 v43, v43, v51
  5730: v_xor_b32_e32 v48, v48, v52
  5734: v_mul_legacy_f32_e32 v46, 0x428c0000, v46            ; 0x428c0000=70f
  573c: v_exp_f32_e32 v50, v50
  5740: v_cvt_f32_u32_e32 v43, v43
  5744: v_cvt_f32_u32_e32 v48, v48
  5748: v_mul_legacy_f32_e32 v42, v49, v42
  574c: v_exp_f32_e32 v46, v46
  5750: v_mul_legacy_f32_e32 v49, 0x33800000, v43            ; 0x33800000=f16(0,0.23438)
  5758: v_mul_legacy_f32_e32 v51, 0x33800000, v48            ; 0x33800000=f16(0,0.23438)
  5760: v_fma_f32 v52, v41, v50, v42
  5768: v_trunc_f32_e32 v49, v49
  576c: v_mul_legacy_f32_e32 v41, v41, v50
  5770: v_trunc_f32_e32 v51, v51
  5774: v_fmac_f32_e32 v52, v40, v46
  5778: v_fma_f32 v49, 0x33800000, v43, -v49                 ; 0x33800000=f16(0,0.23438)
  5784: v_mov_b32_e32 v43, 0
  5788: v_fma_f32 v48, 0x33800000, v48, -v51                 ; 0x33800000=f16(0,0.23438)
  5794: v_mul_legacy_f32_e64 v51, 0x3e000000, s17            ; 0x3e000000=0.125f
  57a0: v_rcp_f32_e32 v54, v52
  57a4: v_mul_legacy_f32_e32 v40, v40, v46
  57a8: s_mov_b32 s17, exec_lo
  57ac: v_mul_legacy_f32_e32 v53, v51, v32
  57b0: v_cos_f32_e32 v55, v49
  57b4: v_mul_legacy_f32_e32 v52, v51, v27
  57b8: v_sin_f32_e32 v57, v48
  57bc: v_mul_legacy_f32_e32 v51, v42, v54
  57c0: v_mul_legacy_f32_e32 v46, v41, v54
  57c4: v_mul_legacy_f32_e32 v40, v40, v54
  57c8: v_cos_f32_e32 v56, v48
  57cc: v_mul_legacy_f32_e32 v48, v55, v53
  57d0: v_sin_f32_e32 v49, v49
  57d4: v_mul_legacy_f32_e32 v50, v53, v57
  57d8: v_mul_legacy_f32_e32 v41, v56, v53
  57dc: v_mul_legacy_f32_e32 v42, v53, v49
  57e0: v_fmac_f32_e32 v48, v52, v49
  57e4: v_fmac_f32_e32 v41, v52, v57
  57e8: v_fma_f32 v49, v52, v55, -v42
  57f0: v_fma_f32 v42, v52, v56, -v50
  57f8: v_mov_b32_e32 v50, v43
  57fc: v_cmpx_lt_f32_e32 0x3c23d70a, v51                    ; 0x3c23d70a=0.01f
  5804: s_cbranch_execz 72                                   ; -> L_5928
  5808: v_cvt_i32_f32_e32 v43, v47
  580c: v_floor_f32_e32 v44, v44
  5810: v_floor_f32_e32 v45, v45
  5814: s_load_dwordx8 s[8:15], s[4:5], 0x560
  581c: s_mov_b32 s3, 0
  5820: v_cvt_f32_i32_e32 v43, v43
  5824: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  582c: s_mov_b32 s1, 0xc00000
  5834: v_add_f32_e32 v45, v45, v43
  5838: v_add_f32_e32 v43, v44, v43
  583c: v_cvt_i32_f32_e32 v44, v45
  5840: v_cvt_i32_f32_e32 v43, v43
  5844: v_mad_u32_u24 v44, 0xc083c5, v44, s0
  5850: v_mad_u32_u24 v43, 0xc083c5, v43, s0
  585c: s_mov_b32 s0, 0
  5860: v_mad_u32_u24 v43, 0xc083c5, v44, v43
  586c: v_mad_u32_u24 v44, 0xc083c5, v43, v44
  5878: v_lshrrev_b32_e32 v45, 12, v43
  587c: v_lshrrev_b32_e32 v47, 12, v44
  5880: v_xor_b32_e32 v43, v45, v43
  5884: v_xor_b32_e32 v44, v47, v44
  5888: v_mad_u32_u24 v43, 0xc083c5, v44, v43
  5894: v_and_b32_e32 v45, 0xffffff, v43
  589c: v_lshrrev_b32_e32 v47, 12, v43
  58a0: v_mad_u32_u24 v43, 0xc083c5, v43, v44
  58ac: v_xor_b32_e32 v45, v45, v47
  58b0: v_and_b32_e32 v50, 0xffffff, v43
  58b8: v_lshrrev_b32_e32 v43, 12, v43
  58bc: v_cvt_f32_u32_e32 v45, v45
  58c0: v_xor_b32_e32 v43, v50, v43
  58c4: v_mul_legacy_f32_e32 v47, 0x33800000, v45            ; 0x33800000=f16(0,0.23438)
  58cc: v_cvt_f32_u32_e32 v43, v43
  58d0: v_trunc_f32_e32 v47, v47
  58d4: v_fma_f32 v47, 0x33800000, v45, -v47                 ; 0x33800000=f16(0,0.23438)
  58e0: v_sin_f32_e32 v44, v47
  58e4: v_cos_f32_e32 v47, v47
  58e8: v_mul_legacy_f32_e32 v50, v47, v53
  58ec: v_mul_legacy_f32_e32 v53, v53, v44
  58f0: v_fmac_f32_e32 v50, v52, v44
  58f4: v_fma_f32 v47, v52, v47, -v53
  58fc: v_fmac_f32_e32 v50, 0x33800000, v45                  ; 0x33800000=f16(0,0.23438)
  5904: v_fmac_f32_e32 v47, 0x33800000, v43                  ; 0x33800000=f16(0,0.23438)
  590c: s_waitcnt lgkmcnt(0)
  5910: image_sample_lz v[44:45], [v50,v47], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  591c: s_waitcnt vmcnt(0)
  5920: v_mul_legacy_f32_e32 v43, v45, v51
  5924: v_mul_legacy_f32_e32 v50, v44, v51
L_5928:
  5928: s_mov_b32 exec_lo, s17
  592c: s_mov_b32 s17, exec_lo
  5930: v_cmpx_lt_f32_e32 0x3c23d70a, v46                    ; 0x3c23d70a=0.01f
  5938: s_cbranch_execz 53                                   ; -> L_5a10
  593c: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  5944: s_load_dwordx8 s[8:15], s[4:5], 0x560
  594c: v_mad_u32_u24 v39, 0xc083c5, v39, s0
  5958: v_mad_u32_u24 v36, 0xc083c5, v36, s0
  5964: s_mov_b32 s3, 0
  5968: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  5970: s_mov_b32 s1, 0xc00000
  5978: s_mov_b32 s0, 0
  597c: v_mad_u32_u24 v36, 0xc083c5, v39, v36
  5988: v_mad_u32_u24 v39, 0xc083c5, v36, v39
  5994: v_lshrrev_b32_e32 v47, 12, v36
  5998: v_lshrrev_b32_e32 v45, 12, v39
  599c: v_xor_b32_e32 v36, v47, v36
  59a0: v_xor_b32_e32 v39, v45, v39
  59a4: v_mad_u32_u24 v36, 0xc083c5, v39, v36
  59b0: v_mad_u32_u24 v39, 0xc083c5, v36, v39
  59bc: v_and_b32_e32 v47, 0xffffff, v36
  59c4: v_lshrrev_b32_e32 v36, 12, v36
  59c8: v_and_b32_e32 v45, 0xffffff, v39
  59d0: v_lshrrev_b32_e32 v39, 12, v39
  59d4: v_xor_b32_e32 v36, v47, v36
  59d8: v_xor_b32_e32 v39, v45, v39
  59dc: v_cvt_f32_u32_e32 v47, v36
  59e0: v_cvt_f32_u32_e32 v39, v39
  59e4: v_fmac_f32_e32 v48, 0x33800000, v47                  ; 0x33800000=f16(0,0.23438)
  59ec: v_fmac_f32_e32 v49, 0x33800000, v39                  ; 0x33800000=f16(0,0.23438)
  59f4: s_waitcnt lgkmcnt(0)
  59f8: image_sample_lz v[44:45], [v48,v49], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  5a04: s_waitcnt vmcnt(0)
  5a08: v_fmac_f32_e32 v43, v45, v46
  5a0c: v_fmac_f32_e32 v50, v44, v46
L_5a10:
  5a10: s_mov_b32 exec_lo, s17
  5a14: s_mov_b32 s17, exec_lo
  5a18: v_cmpx_lt_f32_e32 0x3c23d70a, v40                    ; 0x3c23d70a=0.01f
  5a20: s_cbranch_execz 52                                   ; -> L_5af4
  5a24: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  5a2c: s_load_dwordx8 s[8:15], s[4:5], 0x560
  5a34: v_mad_u32_u24 v35, 0xc083c5, v35, s0
  5a40: v_mad_u32_u24 v34, 0xc083c5, v34, s0
  5a4c: s_mov_b32 s3, 0
  5a50: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  5a58: s_mov_b32 s1, 0xc00000
  5a60: s_mov_b32 s0, 0
  5a64: v_mad_u32_u24 v34, 0xc083c5, v35, v34
  5a70: v_mad_u32_u24 v35, 0xc083c5, v34, v35
  5a7c: v_lshrrev_b32_e32 v36, 12, v34
  5a80: v_lshrrev_b32_e32 v46, 12, v35
  5a84: v_xor_b32_e32 v34, v36, v34
  5a88: v_xor_b32_e32 v35, v46, v35
  5a8c: v_mad_u32_u24 v34, 0xc083c5, v35, v34
  5a98: v_mad_u32_u24 v35, 0xc083c5, v34, v35
  5aa4: v_and_b32_e32 v36, 0xffffff, v34
  5aac: v_lshrrev_b32_e32 v34, 12, v34
  5ab0: v_and_b32_e32 v46, 0xffffff, v35
  5ab8: v_lshrrev_b32_e32 v35, 12, v35
  5abc: v_xor_b32_e32 v34, v36, v34
  5ac0: v_xor_b32_e32 v35, v46, v35
  5ac4: v_cvt_f32_u32_e32 v34, v34
  5ac8: v_cvt_f32_u32_e32 v35, v35
  5acc: v_fmac_f32_e32 v41, 0x33800000, v34                  ; 0x33800000=f16(0,0.23438)
  5ad4: v_fmac_f32_e32 v42, 0x33800000, v35                  ; 0x33800000=f16(0,0.23438)
  5adc: s_waitcnt lgkmcnt(0)
  5ae0: image_sample_lz v[41:42], v[41:42], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  5ae8: s_waitcnt vmcnt(0)
  5aec: v_fmac_f32_e32 v43, v42, v40
  5af0: v_fmac_f32_e32 v50, v41, v40
L_5af4:
  5af4: s_mov_b32 exec_lo, s17
  5af8: v_rcp_f32_e32 v34, v50
  5afc: v_add_f32_e32 v35, -1.0, v37
  5b00: v_add_f32_e32 v35, v35, v50
  5b04: v_and_b32_e32 v36, 0x7fffffff, v34
  5b0c: v_cmp_class_f32_e64 vcc_lo, v34, 0x204
  5b18: v_cndmask_b32_e32 v34, v34, v36, vcc_lo
  5b1c: v_mul_legacy_f32_e64 v34, v34, v35 clamp
  5b24: v_mul_legacy_f32_e32 v35, s16, v43
  5b28: v_mul_legacy_f32_e32 v35, v35, v34
L_5b2c:
  5b2c: s_mov_b32 exec_lo, s19
  5b30: v_fmac_f32_e32 v4, v35, v38
L_5b34:
  5b34: s_mov_b32 exec_lo, s18
  5b38: s_buffer_load_dword s1, s[52:55], 0x9c
  5b40: s_buffer_load_dword s0, s[56:59], 12
  5b48: s_waitcnt lgkmcnt(0)
  5b4c: v_cmp_gt_f32_e32 vcc_lo, s1, v26
  5b50: v_sub_f32_e32 v26, s0, v33
  5b54: v_mul_legacy_f32_e64 v26, 0x40400000, v26 clamp      ; 0x40400000=3f
  5b60: v_cmp_lt_f32_e64 s0, 0, v26
  5b68: s_and_b32 s0, s0, vcc_lo
  5b6c: s_and_saveexec_b32 s16, s0
  5b70: s_cbranch_execz 0x10f                                ; -> L_5fb0
  5b74: s_buffer_load_dword s0, s[52:55], 0x94
  5b7c: s_buffer_load_dword s17, s[56:59], 28
  5b84: v_mul_legacy_f32_e32 v35, 0x405db3d7, v32            ; 0x405db3d7=3.464102f
  5b8c: v_mov_b32_e32 v33, 0
  5b90: s_mov_b32 s18, exec_lo
  5b94: s_waitcnt lgkmcnt(0)
  5b98: v_mul_legacy_f32_e64 v38, 0x3ccccccd, s0             ; 0x3ccccccd=0.025f
  5ba4: v_mul_legacy_f32_e64 v42, 0x3e000000, s0             ; 0x3e000000=0.125f
  5bb0: v_mul_legacy_f32_e32 v36, v38, v27
  5bb4: v_fma_f32 v37, v38, v27, v36
  5bbc: v_mul_legacy_f32_e32 v44, 4.0, v36
  5bc0: v_fma_f32 v43, v35, v38, -v37
  5bc8: v_fract_f32_e32 v35, v44
  5bcc: v_floor_f32_e32 v49, v44
  5bd0: v_fract_f32_e32 v39, v43
  5bd4: v_floor_f32_e32 v45, v43
  5bd8: v_sub_f32_e32 v36, 1.0, v39
  5bdc: v_sub_f32_e32 v36, v36, v35
  5be0: v_cmp_lt_f32_e32 vcc_lo, 0x80000000, v36             ; 0x80000000=-0f
  5be8: v_cndmask_b32_e64 v46, 1.0, 0, vcc_lo
  5bf0: v_fma_f32 v37, v46, -2.0, 1.0
  5bf8: v_mul_legacy_f32_e32 v36, v36, v37
  5bfc: v_fma_f32 v38, v37, v35, v46
  5c04: v_fma_f32 v37, v37, v39, v46
  5c0c: v_log_f32_e32 v35, v36
  5c10: v_log_f32_e32 v34, v38
  5c14: v_log_f32_e32 v39, v37
  5c18: v_mul_legacy_f32_e32 v35, 0x428c0000, v35            ; 0x428c0000=70f
  5c20: v_mul_legacy_f32_e32 v34, 0x428c0000, v34            ; 0x428c0000=70f
  5c28: v_exp_f32_e32 v35, v35
  5c2c: v_mul_legacy_f32_e32 v39, 0x428c0000, v39            ; 0x428c0000=70f
  5c34: v_exp_f32_e32 v40, v34
  5c38: v_sub_f32_e32 v34, 1.0, v46
  5c3c: v_mul_legacy_f32_e32 v36, v35, v36
  5c40: v_exp_f32_e32 v39, v39
  5c44: v_cvt_i32_f32_e32 v47, v34
  5c48: v_cvt_i32_f32_e32 v35, v46
  5c4c: v_mul_legacy_f32_e32 v34, v42, v32
  5c50: v_fma_f32 v41, v38, v40, v36
  5c58: v_mul_legacy_f32_e32 v38, v38, v40
  5c5c: v_cvt_f32_i32_e32 v47, v47
  5c60: v_cvt_f32_i32_e32 v48, v35
  5c64: v_mul_legacy_f32_e32 v35, v42, v27
  5c68: v_fmac_f32_e32 v41, v37, v39
  5c6c: v_add_f32_e32 v42, v49, v47
  5c70: v_add_f32_e32 v50, v45, v48
  5c74: v_add_f32_e32 v48, v49, v48
  5c78: v_add_f32_e32 v45, v45, v47
  5c7c: v_rcp_f32_e32 v51, v41
  5c80: v_mul_legacy_f32_e32 v40, v37, v39
  5c84: v_cvt_i32_f32_e32 v41, v50
  5c88: v_cvt_i32_f32_e32 v42, v42
  5c8c: v_cvt_i32_f32_e32 v37, v45
  5c90: v_mul_legacy_f32_e32 v45, v36, v51
  5c94: v_mul_legacy_f32_e32 v39, v38, v51
  5c98: v_mul_legacy_f32_e32 v36, v40, v51
  5c9c: v_cvt_i32_f32_e32 v38, v48
  5ca0: v_mov_b32_e32 v40, v33
  5ca4: v_cmpx_lt_f32_e32 0x3c23d70a, v45                    ; 0x3c23d70a=0.01f
  5cac: s_cbranch_execz 62                                   ; -> L_5da8
  5cb0: v_cvt_i32_f32_e32 v33, v46
  5cb4: v_floor_f32_e32 v40, v43
  5cb8: v_floor_f32_e32 v43, v44
  5cbc: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  5cc4: s_load_dwordx8 s[8:15], s[4:5], 0x560
  5ccc: v_cvt_f32_i32_e32 v33, v33
  5cd0: v_mov_b32_e32 v44, v35
  5cd4: s_mov_b32 s3, 0
  5cd8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  5ce0: s_mov_b32 s1, 0xc00000
  5ce8: v_add_f32_e32 v43, v43, v33
  5cec: v_add_f32_e32 v33, v40, v33
  5cf0: v_cvt_i32_f32_e32 v40, v43
  5cf4: v_cvt_i32_f32_e32 v33, v33
  5cf8: v_mad_u32_u24 v40, 0xc083c5, v40, s0
  5d04: v_mad_u32_u24 v33, 0xc083c5, v33, s0
  5d10: s_mov_b32 s0, 0
  5d14: v_mad_u32_u24 v33, 0xc083c5, v40, v33
  5d20: v_mad_u32_u24 v40, 0xc083c5, v33, v40
  5d2c: v_lshrrev_b32_e32 v43, 12, v33
  5d30: v_lshrrev_b32_e32 v47, 12, v40
  5d34: v_xor_b32_e32 v33, v43, v33
  5d38: v_xor_b32_e32 v40, v47, v40
  5d3c: v_mad_u32_u24 v33, 0xc083c5, v40, v33
  5d48: v_mad_u32_u24 v40, 0xc083c5, v33, v40
  5d54: v_and_b32_e32 v43, 0xffffff, v33
  5d5c: v_lshrrev_b32_e32 v33, 12, v33
  5d60: v_and_b32_e32 v47, 0xffffff, v40
  5d68: v_lshrrev_b32_e32 v40, 12, v40
  5d6c: v_xor_b32_e32 v33, v43, v33
  5d70: v_mov_b32_e32 v43, v34
  5d74: v_xor_b32_e32 v40, v47, v40
  5d78: v_cvt_f32_u32_e32 v33, v33
  5d7c: v_cvt_f32_u32_e32 v47, v40
  5d80: v_fmac_f32_e32 v43, 0x33800000, v33                  ; 0x33800000=f16(0,0.23438)
  5d88: v_fmac_f32_e32 v44, 0x33800000, v47                  ; 0x33800000=f16(0,0.23438)
  5d90: s_waitcnt lgkmcnt(0)
  5d94: image_sample_lz v[43:44], v[43:44], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  5d9c: s_waitcnt vmcnt(0)
  5da0: v_mul_legacy_f32_e32 v33, v44, v45
  5da4: v_mul_legacy_f32_e32 v40, v43, v45
L_5da8:
  5da8: s_mov_b32 exec_lo, s18
  5dac: s_mov_b32 s18, exec_lo
  5db0: v_cmpx_lt_f32_e32 0x3c23d70a, v39                    ; 0x3c23d70a=0.01f
  5db8: s_cbranch_execz 54                                   ; -> L_5e94
  5dbc: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  5dc4: s_load_dwordx8 s[8:15], s[4:5], 0x560
  5dcc: v_mad_u32_u24 v42, 0xc083c5, v42, s0
  5dd8: v_mad_u32_u24 v41, 0xc083c5, v41, s0
  5de4: s_mov_b32 s3, 0
  5de8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  5df0: s_mov_b32 s1, 0xc00000
  5df8: s_mov_b32 s0, 0
  5dfc: v_mad_u32_u24 v41, 0xc083c5, v42, v41
  5e08: v_mad_u32_u24 v42, 0xc083c5, v41, v42
  5e14: v_lshrrev_b32_e32 v43, 12, v41
  5e18: v_lshrrev_b32_e32 v44, 12, v42
  5e1c: v_xor_b32_e32 v41, v43, v41
  5e20: v_xor_b32_e32 v42, v44, v42
  5e24: v_mad_u32_u24 v41, 0xc083c5, v42, v41
  5e30: v_mad_u32_u24 v42, 0xc083c5, v41, v42
  5e3c: v_and_b32_e32 v43, 0xffffff, v41
  5e44: v_lshrrev_b32_e32 v41, 12, v41
  5e48: v_and_b32_e32 v44, 0xffffff, v42
  5e50: v_lshrrev_b32_e32 v42, 12, v42
  5e54: v_xor_b32_e32 v41, v43, v41
  5e58: v_mov_b32_e32 v43, v34
  5e5c: v_xor_b32_e32 v42, v44, v42
  5e60: v_cvt_f32_u32_e32 v41, v41
  5e64: v_mov_b32_e32 v44, v35
  5e68: v_cvt_f32_u32_e32 v42, v42
  5e6c: v_fmac_f32_e32 v43, 0x33800000, v41                  ; 0x33800000=f16(0,0.23438)
  5e74: v_fmac_f32_e32 v44, 0x33800000, v42                  ; 0x33800000=f16(0,0.23438)
  5e7c: s_waitcnt lgkmcnt(0)
  5e80: image_sample_lz v[41:42], v[43:44], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  5e88: s_waitcnt vmcnt(0)
  5e8c: v_fmac_f32_e32 v33, v42, v39
  5e90: v_fmac_f32_e32 v40, v41, v39
L_5e94:
  5e94: s_mov_b32 exec_lo, s18
  5e98: s_mov_b32 s18, exec_lo
  5e9c: v_cmpx_lt_f32_e32 0x3c23d70a, v36                    ; 0x3c23d70a=0.01f
  5ea4: s_cbranch_execz 52                                   ; -> L_5f78
  5ea8: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  5eb0: s_load_dwordx8 s[8:15], s[4:5], 0x560
  5eb8: v_mad_u32_u24 v38, 0xc083c5, v38, s0
  5ec4: v_mad_u32_u24 v37, 0xc083c5, v37, s0
  5ed0: s_mov_b32 s3, 0
  5ed4: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  5edc: s_mov_b32 s1, 0xc00000
  5ee4: s_mov_b32 s0, 0
  5ee8: v_mad_u32_u24 v37, 0xc083c5, v38, v37
  5ef4: v_mad_u32_u24 v38, 0xc083c5, v37, v38
  5f00: v_lshrrev_b32_e32 v39, 12, v37
  5f04: v_lshrrev_b32_e32 v41, 12, v38
  5f08: v_xor_b32_e32 v37, v39, v37
  5f0c: v_xor_b32_e32 v38, v41, v38
  5f10: v_mad_u32_u24 v37, 0xc083c5, v38, v37
  5f1c: v_mad_u32_u24 v38, 0xc083c5, v37, v38
  5f28: v_and_b32_e32 v39, 0xffffff, v37
  5f30: v_lshrrev_b32_e32 v37, 12, v37
  5f34: v_and_b32_e32 v41, 0xffffff, v38
  5f3c: v_lshrrev_b32_e32 v38, 12, v38
  5f40: v_xor_b32_e32 v37, v39, v37
  5f44: v_xor_b32_e32 v38, v41, v38
  5f48: v_cvt_f32_u32_e32 v37, v37
  5f4c: v_cvt_f32_u32_e32 v38, v38
  5f50: v_fmac_f32_e32 v34, 0x33800000, v37                  ; 0x33800000=f16(0,0.23438)
  5f58: v_fmac_f32_e32 v35, 0x33800000, v38                  ; 0x33800000=f16(0,0.23438)
  5f60: s_waitcnt lgkmcnt(0)
  5f64: image_sample_lz v[34:35], v[34:35], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  5f6c: s_waitcnt vmcnt(0)
  5f70: v_fmac_f32_e32 v33, v35, v36
  5f74: v_fmac_f32_e32 v40, v34, v36
L_5f78:
  5f78: s_mov_b32 exec_lo, s18
  5f7c: v_rcp_f32_e32 v34, v40
  5f80: v_add_f32_e32 v26, -1.0, v26
  5f84: v_mul_legacy_f32_e32 v33, s17, v33
  5f88: v_add_f32_e32 v26, v26, v40
  5f8c: v_and_b32_e32 v35, 0x7fffffff, v34
  5f94: v_cmp_class_f32_e64 vcc_lo, v34, 0x204
  5fa0: v_cndmask_b32_e32 v35, v34, v35, vcc_lo
  5fa4: v_mul_legacy_f32_e64 v26, v35, v26 clamp
  5fac: v_mul_legacy_f32_e32 v26, v33, v26
L_5fb0:
  5fb0: s_mov_b32 exec_lo, s16
  5fb4: s_buffer_load_dwordx4 s[0:3], s[52:55], 0xc0
  5fbc: v_fmac_f32_e32 v4, v26, v24
  5fc0: v_mul_legacy_f32_e32 v26, v24, v16
  5fc4: s_mov_b32 s16, exec_lo
  5fc8: s_waitcnt lgkmcnt(0)
  5fcc: v_subrev_f32_e32 v33, s0, v11
  5fd0: v_subrev_f32_e32 v34, s1, v10
  5fd4: v_mul_legacy_f32_e32 v33, s2, v33
  5fd8: v_mul_legacy_f32_e32 v34, s2, v34
  5fdc: v_fma_f32 v35, v33, 2.0, -1.0
  5fe4: v_fma_f32 v36, v34, 2.0, -1.0
  5fec: v_sub_f32_e64 v35, 1.0, |v35|
  5ff4: v_sub_f32_e64 v36, 1.0, |v36|
  5ffc: v_min_f32_e64 v35, v35, v36 clamp mul:4
  6004: v_mov_b32_e32 v36, 0
  6008: v_cmpx_lt_f32_e32 0, v35
  600c: s_cbranch_execz 13                                   ; -> L_6044
  6010: s_load_dwordx8 s[8:15], s[4:5], 0x10a0
  6018: s_movk_i32 s0, 0x1b6
  601c: s_mov_b32 s1, 0xc00000
  6024: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  602c: s_mov_b32 s3, 0
  6030: s_waitcnt lgkmcnt(0)
  6034: image_sample_lz v33, v[33:34], s[8:15], s[0:3] dmask:0x4 dim:SQ_RSRC_IMG_2D
  603c: s_waitcnt vmcnt(0)
  6040: v_mul_legacy_f32_e32 v36, v33, v35
L_6044:
  6044: s_mov_b32 exec_lo, s16
  6048: v_mul_legacy_f32_e32 v26, v26, v36
  604c: s_mov_b32 s16, exec_lo
  6050: v_cmpx_lg_f32_e32 0, v26
  6054: s_cbranch_execz 0x106                                ; -> L_6470
  6058: v_mul_legacy_f32_e32 v41, 0xbc4ccccd, v27            ; 0xbc4ccccd=-0.0125f
  6060: v_mul_legacy_f32_e32 v42, 0x3ccccccd, v27            ; 0x3ccccccd=0.025f
  6068: v_mul_legacy_f32_e32 v27, 0x3d000000, v27            ; 0x3d000000=0.03125f
  6070: s_mov_b32 s17, exec_lo
  6074: v_fmac_f32_e32 v41, 0x3cb15cac, v32                  ; 0x3cb15cac=0.02165063f
  607c: v_fract_f32_e32 v34, v42
  6080: v_floor_f32_e32 v45, v42
  6084: v_mul_legacy_f32_e32 v32, 0x3d000000, v32            ; 0x3d000000=0.03125f
  608c: v_fract_f32_e32 v33, v41
  6090: v_floor_f32_e32 v40, v41
  6094: v_sub_f32_e32 v35, 1.0, v33
  6098: v_sub_f32_e32 v38, v35, v34
  609c: v_cmp_lt_f32_e32 vcc_lo, 0x80000000, v38             ; 0x80000000=-0f
  60a4: v_cndmask_b32_e64 v44, 1.0, 0, vcc_lo
  60ac: v_fma_f32 v39, v44, -2.0, 1.0
  60b4: v_mul_legacy_f32_e32 v35, v38, v39
  60b8: v_fma_f32 v37, v39, v34, v44
  60c0: v_fma_f32 v33, v39, v33, v44
  60c8: v_log_f32_e32 v34, v35
  60cc: v_log_f32_e32 v36, v37
  60d0: v_log_f32_e32 v38, v33
  60d4: v_mul_legacy_f32_e32 v34, 0x428c0000, v34            ; 0x428c0000=70f
  60dc: v_mul_legacy_f32_e32 v36, 0x428c0000, v36            ; 0x428c0000=70f
  60e4: v_exp_f32_e32 v34, v34
  60e8: v_mul_legacy_f32_e32 v38, 0x428c0000, v38            ; 0x428c0000=70f
  60f0: v_exp_f32_e32 v36, v36
  60f4: v_mul_legacy_f32_e32 v43, v34, v35
  60f8: v_exp_f32_e32 v38, v38
  60fc: v_sub_f32_e32 v34, 1.0, v44
  6100: v_cvt_i32_f32_e32 v35, v44
  6104: v_fma_f32 v39, v37, v36, v43
  610c: v_cvt_i32_f32_e32 v34, v34
  6110: v_cvt_f32_i32_e32 v35, v35
  6114: v_fmac_f32_e32 v39, v33, v38
  6118: v_cvt_f32_i32_e32 v46, v34
  611c: v_add_f32_e32 v47, v40, v35
  6120: v_add_f32_e32 v49, v45, v35
  6124: v_mov_b32_e32 v34, 0
  6128: v_rcp_f32_e32 v48, v39
  612c: v_mul_legacy_f32_e32 v33, v33, v38
  6130: v_add_f32_e32 v35, v45, v46
  6134: v_add_f32_e32 v45, v40, v46
  6138: v_cvt_i32_f32_e32 v39, v47
  613c: v_mul_legacy_f32_e32 v47, v37, v36
  6140: v_cvt_i32_f32_e32 v36, v49
  6144: v_cvt_i32_f32_e32 v40, v35
  6148: v_cvt_i32_f32_e32 v35, v45
  614c: v_mov_b32_e32 v38, v34
  6150: v_mul_legacy_f32_e32 v43, v43, v48
  6154: v_mul_legacy_f32_e32 v37, v47, v48
  6158: v_mul_legacy_f32_e32 v33, v33, v48
  615c: v_cmpx_lt_f32_e32 0x3c23d70a, v43                    ; 0x3c23d70a=0.01f
  6164: s_cbranch_execz 62                                   ; -> L_6260
  6168: v_cvt_i32_f32_e32 v34, v44
  616c: v_floor_f32_e32 v47, v41
  6170: v_floor_f32_e32 v41, v42
  6174: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  617c: s_load_dwordx8 s[8:15], s[4:5], 0x560
  6184: v_cvt_f32_i32_e32 v34, v34
  6188: v_mov_b32_e32 v42, v27
  618c: s_mov_b32 s3, 0
  6190: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6198: s_mov_b32 s1, 0xc00000
  61a0: v_add_f32_e32 v41, v41, v34
  61a4: v_add_f32_e32 v34, v47, v34
  61a8: v_cvt_i32_f32_e32 v38, v41
  61ac: v_cvt_i32_f32_e32 v34, v34
  61b0: v_mad_u32_u24 v47, 0xc083c5, v38, s0
  61bc: v_mad_u32_u24 v34, 0xc083c5, v34, s0
  61c8: s_mov_b32 s0, 0
  61cc: v_mad_u32_u24 v34, 0xc083c5, v47, v34
  61d8: v_mad_u32_u24 v38, 0xc083c5, v34, v47
  61e4: v_lshrrev_b32_e32 v41, 12, v34
  61e8: v_lshrrev_b32_e32 v47, 12, v38
  61ec: v_xor_b32_e32 v34, v41, v34
  61f0: v_xor_b32_e32 v47, v47, v38
  61f4: v_mad_u32_u24 v34, 0xc083c5, v47, v34
  6200: v_mad_u32_u24 v38, 0xc083c5, v34, v47
  620c: v_and_b32_e32 v41, 0xffffff, v34
  6214: v_lshrrev_b32_e32 v34, 12, v34
  6218: v_and_b32_e32 v47, 0xffffff, v38
  6220: v_lshrrev_b32_e32 v38, 12, v38
  6224: v_xor_b32_e32 v34, v41, v34
  6228: v_mov_b32_e32 v41, v32
  622c: v_xor_b32_e32 v38, v47, v38
  6230: v_cvt_f32_u32_e32 v34, v34
  6234: v_cvt_f32_u32_e32 v47, v38
  6238: v_fmac_f32_e32 v41, 0x33800000, v34                  ; 0x33800000=f16(0,0.23438)
  6240: v_fmac_f32_e32 v42, 0x33800000, v47                  ; 0x33800000=f16(0,0.23438)
  6248: s_waitcnt lgkmcnt(0)
  624c: image_sample_lz v[41:42], v[41:42], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  6254: s_waitcnt vmcnt(0)
  6258: v_mul_legacy_f32_e32 v34, v42, v43
  625c: v_mul_legacy_f32_e32 v38, v41, v43
L_6260:
  6260: s_mov_b32 exec_lo, s17
  6264: s_mov_b32 s17, exec_lo
  6268: v_cmpx_lt_f32_e32 0x3c23d70a, v37                    ; 0x3c23d70a=0.01f
  6270: s_cbranch_execz 54                                   ; -> L_634c
  6274: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  627c: s_load_dwordx8 s[8:15], s[4:5], 0x560
  6284: v_mad_u32_u24 v40, 0xc083c5, v40, s0
  6290: v_mad_u32_u24 v39, 0xc083c5, v39, s0
  629c: s_mov_b32 s3, 0
  62a0: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  62a8: s_mov_b32 s1, 0xc00000
  62b0: s_mov_b32 s0, 0
  62b4: v_mad_u32_u24 v39, 0xc083c5, v40, v39
  62c0: v_mad_u32_u24 v40, 0xc083c5, v39, v40
  62cc: v_lshrrev_b32_e32 v41, 12, v39
  62d0: v_lshrrev_b32_e32 v42, 12, v40
  62d4: v_xor_b32_e32 v39, v41, v39
  62d8: v_xor_b32_e32 v40, v42, v40
  62dc: v_mad_u32_u24 v39, 0xc083c5, v40, v39
  62e8: v_mad_u32_u24 v40, 0xc083c5, v39, v40
  62f4: v_and_b32_e32 v41, 0xffffff, v39
  62fc: v_lshrrev_b32_e32 v39, 12, v39
  6300: v_and_b32_e32 v42, 0xffffff, v40
  6308: v_lshrrev_b32_e32 v40, 12, v40
  630c: v_xor_b32_e32 v39, v41, v39
  6310: v_mov_b32_e32 v41, v32
  6314: v_xor_b32_e32 v40, v42, v40
  6318: v_cvt_f32_u32_e32 v39, v39
  631c: v_mov_b32_e32 v42, v27
  6320: v_cvt_f32_u32_e32 v40, v40
  6324: v_fmac_f32_e32 v41, 0x33800000, v39                  ; 0x33800000=f16(0,0.23438)
  632c: v_fmac_f32_e32 v42, 0x33800000, v40                  ; 0x33800000=f16(0,0.23438)
  6334: s_waitcnt lgkmcnt(0)
  6338: image_sample_lz v[39:40], v[41:42], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  6340: s_waitcnt vmcnt(0)
  6344: v_fmac_f32_e32 v34, v40, v37
  6348: v_fmac_f32_e32 v38, v39, v37
L_634c:
  634c: s_mov_b32 exec_lo, s17
  6350: s_mov_b32 s17, exec_lo
  6354: v_cmpx_lt_f32_e32 0x3c23d70a, v33                    ; 0x3c23d70a=0.01f
  635c: s_cbranch_execz 53                                   ; -> L_6434
  6360: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  6368: s_load_dwordx8 s[8:15], s[4:5], 0x560
  6370: v_mad_u32_u24 v36, 0xc083c5, v36, s0
  637c: v_mad_u32_u24 v35, 0xc083c5, v35, s0
  6388: s_mov_b32 s3, 0
  638c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6394: s_mov_b32 s1, 0xc00000
  639c: s_mov_b32 s0, 0
  63a0: v_mad_u32_u24 v35, 0xc083c5, v36, v35
  63ac: v_mad_u32_u24 v36, 0xc083c5, v35, v36
  63b8: v_lshrrev_b32_e32 v37, 12, v35
  63bc: v_lshrrev_b32_e32 v39, 12, v36
  63c0: v_xor_b32_e32 v35, v37, v35
  63c4: v_xor_b32_e32 v36, v39, v36
  63c8: v_mad_u32_u24 v35, 0xc083c5, v36, v35
  63d4: v_mad_u32_u24 v36, 0xc083c5, v35, v36
  63e0: v_and_b32_e32 v37, 0xffffff, v35
  63e8: v_lshrrev_b32_e32 v35, 12, v35
  63ec: v_and_b32_e32 v39, 0xffffff, v36
  63f4: v_lshrrev_b32_e32 v36, 12, v36
  63f8: v_xor_b32_e32 v35, v37, v35
  63fc: v_xor_b32_e32 v36, v39, v36
  6400: v_cvt_f32_u32_e32 v35, v35
  6404: v_cvt_f32_u32_e32 v36, v36
  6408: v_fmac_f32_e32 v32, 0x33800000, v35                  ; 0x33800000=f16(0,0.23438)
  6410: v_fmac_f32_e32 v27, 0x33800000, v36                  ; 0x33800000=f16(0,0.23438)
  6418: s_waitcnt lgkmcnt(0)
  641c: image_sample_lz v[35:36], [v32,v27], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  6428: s_waitcnt vmcnt(0)
  642c: v_fmac_f32_e32 v34, v36, v33
  6430: v_fmac_f32_e32 v38, v35, v33
L_6434:
  6434: s_mov_b32 exec_lo, s17
  6438: v_rcp_f32_e32 v27, v38
  643c: v_add_f32_e32 v35, -1.0, v26
  6440: v_add_f32_e32 v26, v35, v38
  6444: v_and_b32_e32 v32, 0x7fffffff, v27
  644c: v_cmp_class_f32_e64 vcc_lo, v27, 0x204
  6458: v_cndmask_b32_e32 v27, v27, v32, vcc_lo
  645c: v_mul_legacy_f32_e64 v26, v27, v26 clamp
  6464: v_mul_legacy_f32_e32 v27, 0x3dcccccd, v34            ; 0x3dcccccd=0.1f
  646c: v_fmac_f32_e32 v4, v27, v26
L_6470:
  6470: s_mov_b32 exec_lo, s16
  6474: s_nop 0
L_6478:
  6478: s_mov_b32 s24, exec_lo
  647c: v_cmpx_lt_f32_e32 0, v24
  6480: s_cbranch_execz 0x2ba                                ; -> L_6f6c
  6484: s_buffer_load_dword s20, s[56:59], 0x154
  648c: s_buffer_load_dword s0, s[56:59], 0x188
  6494: v_mov_b32_e32 v27, 0
  6498: v_mov_b32_e32 v26, v27
  649c: v_mov_b32_e32 v32, v27
  64a0: s_waitcnt lgkmcnt(0)
  64a4: s_cmp_eq_u32 s0, 0
  64a8: s_cbranch_scc1 74                                    ; -> L_65d4
  64ac: s_buffer_load_dwordx4 s[16:19], s[68:71], 48
  64b4: v_add_f32_e32 v26, s78, v11
  64b8: v_add_f32_e32 v27, s79, v10
  64bc: s_waitcnt lgkmcnt(0)
  64c0: v_fma_f32 v26, s16, v26, s18
  64c8: v_fma_f32 v27, s17, v27, s19
  64d0: v_max_f32_e64 v32, v26, v26 clamp
  64d8: v_max_f32_e64 v33, v27, v27 clamp
  64e0: v_cmp_eq_f32_e32 vcc_lo, v32, v26
  64e4: v_cmp_eq_f32_e64 s0, v33, v27
  64ec: v_mov_b32_e32 v32, 0
  64f0: s_and_b32 s0, vcc_lo, s0
  64f4: s_and_saveexec_b32 s21, s0
  64f8: s_cbranch_execz 11                                   ; -> L_6528
  64fc: s_load_dwordx8 s[8:15], s[4:5], 0x680
  6504: s_mov_b32 s0, 0
  6508: s_mov_b32 s1, 0xc00000
  6510: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6518: s_mov_b32 s3, 0
  651c: s_waitcnt lgkmcnt(0)
  6520: image_sample_lz v32, v[26:27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
L_6528:
  6528: s_mov_b32 exec_lo, s21
  652c: v_nop
  6530: s_buffer_load_dword s0, s[52:55], 0xa4
  6538: s_waitcnt vmcnt(0)
  653c: v_mul_legacy_f32_e32 v26, 0x3fc00000, v32            ; 0x3fc00000=1.5f
  6544: v_mov_b32_e32 v27, 0
  6548: s_mov_b32 s21, exec_lo
  654c: v_mov_b32_e32 v32, v27
  6550: s_waitcnt lgkmcnt(0)
  6554: v_mul_legacy_f32_e32 v26, s0, v26
  6558: v_cmpx_lt_f32_e32 0, v26
  655c: s_cbranch_execz 28                                   ; -> L_65d0
  6560: s_load_dwordx8 s[8:15], s[4:5], 0x9c0
  6568: v_add_f32_e32 v27, s78, v11
  656c: v_add_f32_e32 v32, s79, v10
  6570: s_mov_b32 s0, 0
  6574: s_mov_b32 s1, 0xc00000
  657c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6584: v_fma_f32 v33, s16, v27, s18
  658c: v_fma_f32 v34, s17, v32, s19
  6594: s_mov_b32 s3, 0
  6598: s_waitcnt lgkmcnt(0)
  659c: image_sample_lz v[32:33], v[33:34], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  65a4: v_nop
  65a8: s_buffer_load_dword s0, s[52:55], 0xa0
  65b0: s_waitcnt vmcnt(0)
  65b4: v_mul_legacy_f32_e32 v27, 0xbdcccccd, v32            ; 0xbdcccccd=-0.1f
  65bc: v_mul_legacy_f32_e32 v33, 0xbdcccccd, v33            ; 0xbdcccccd=-0.1f
  65c4: s_waitcnt lgkmcnt(0)
  65c8: v_mul_legacy_f32_e32 v32, s0, v27
  65cc: v_mul_legacy_f32_e32 v27, s0, v33
L_65d0:
  65d0: s_mov_b32 exec_lo, s21
L_65d4:
  65d4: s_load_dwordx4 s[16:19], s[4:5], 0x1e0
  65dc: v_cmp_eq_u32_e32 vcc_lo, 0, v3
  65e0: s_cbranch_vccnz 0x179                                ; -> L_6bc8
  65e4: v_cmp_eq_u32_e32 vcc_lo, 0, v62
  65e8: s_cbranch_vccnz 0x148                                ; -> L_6b0c
  65ec: v_subrev_f32_e32 v34, s89, v7
  65f0: v_sub_f32_e32 v33, s90, v6
  65f4: v_subrev_f32_e32 v35, s89, v30
  65f8: v_lshlrev_b32_e32 v37, 5, v62
  65fc: s_movk_i32 s0, 0x92
  6600: v_rcp_f32_e32 v34, v34
  6604: s_mov_b32 s1, 0xc00000
  660c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6614: s_mov_b32 s3, 0
  6618: s_mov_b32 s21, exec_lo
  661c: v_rcp_f32_e32 v33, v33
  6620: s_mov_b32 s22, exec_lo
  6624: v_mul_legacy_f32_e32 v36, v35, v34
  6628: v_sub_f32_e32 v34, v31, v6
  662c: v_mul_legacy_f32_e32 v35, v34, v33
L_6630:
  6630: v_readfirstlane_b32 s8, v37
  6634: v_cmpx_eq_u32_e32 s8, v37
  6638: s_load_dwordx8 s[8:15], s[6:7], s8
  6640: s_waitcnt vmcnt(0), lgkmcnt(0)
  6644: s_nop 0
  6648: s_nop 0
  664c: s_nop 0
  6650: image_sample_lz v[33:34], v[35:36], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  6658: s_andn2_wrexec_b32 s22, s22
  665c: s_cbranch_execnz -12                                 ; -> L_6630
  6660: s_mov_b32 exec_lo, s21
  6664: v_cmp_eq_u32_e64 vcc_lo, 0xfffff, s96
  6670: s_cbranch_vccnz 0x11a                                ; -> L_6adc
  6674: s_mov_b32 s1, exec_lo
  6678: s_mov_b32 s2, exec_lo
  667c: s_nop 0
L_6680:
  6680: v_readfirstlane_b32 s0, v37
  6684: v_cmpx_eq_u32_e32 s0, v37
  6688: s_load_dwordx8 s[8:15], s[6:7], s0
  6690: s_waitcnt lgkmcnt(0)
  6694: s_lshr_b32 s0, s9, 30
  6698: s_andn2_wrexec_b32 s2, s2
  669c: s_cbranch_execnz -8                                  ; -> L_6680
  66a0: s_mov_b32 exec_lo, s1
  66a4: s_mov_b32 s1, exec_lo
  66a8: s_mov_b32 s2, exec_lo
  66ac: s_nop 0
L_66b0:
  66b0: v_readfirstlane_b32 s3, v37
  66b4: v_cmpx_eq_u32_e32 s3, v37
  66b8: s_load_dwordx8 s[8:15], s[6:7], s3
  66c0: s_waitcnt lgkmcnt(0)
  66c4: s_lshl_b32 s3, s10, 2
  66c8: s_andn2_wrexec_b32 s2, s2
  66cc: s_cbranch_execnz -8                                  ; -> L_66b0
  66d0: s_mov_b32 exec_lo, s1
  66d4: s_or_b32 s0, s0, s3
  66d8: s_mov_b32 s1, exec_lo
  66dc: s_and_b32 s0, s0, 0xffff
  66e4: s_mov_b32 s2, exec_lo
  66e8: s_add_i32 s0, s0, 1
  66ec: s_nop 0
L_66f0:
  66f0: v_readfirstlane_b32 s3, v37
  66f4: v_cmpx_eq_u32_e32 s3, v37
  66f8: s_load_dwordx8 s[8:15], s[6:7], s3
  6700: s_waitcnt lgkmcnt(0)
  6704: s_bfe_u32 s3, s10, 0x10000e
  670c: s_andn2_wrexec_b32 s2, s2
  6710: s_cbranch_execnz -9                                  ; -> L_66f0
  6714: s_mov_b32 exec_lo, s1
  6718: s_add_i32 s1, s3, 1
  671c: s_mov_b32 s2, exec_lo
  6720: s_mov_b32 s3, exec_lo
  6724: s_nop 0
L_6728:
  6728: v_readfirstlane_b32 s8, v37
  672c: v_cmpx_eq_u32_e32 s8, v37
  6730: s_load_dwordx8 s[8:15], s[6:7], s8
  6738: s_waitcnt lgkmcnt(0)
  673c: s_bfe_u32 s8, s11, 0x4000c
  6744: s_andn2_wrexec_b32 s3, s3
  6748: s_cbranch_execnz -9                                  ; -> L_6728
  674c: s_mov_b32 exec_lo, s2
  6750: s_lshr_b32 s0, s0, s8
  6754: s_lshr_b32 s1, s1, s8
  6758: v_cvt_f32_i32_e32 v37, s0
  675c: v_cvt_f32_i32_e32 v38, s1
  6760: v_cvt_i32_f32_e32 v43, v37
  6764: v_cvt_i32_f32_e32 v42, v38
  6768: v_cvt_f32_i32_e32 v37, v43
  676c: v_cvt_f32_i32_e32 v38, v42
  6770: v_rcp_iflag_f32_e32 v40, v37
  6774: v_rcp_iflag_f32_e32 v41, v38
  6778: v_add_f32_e32 v37, -0.5, v35
  677c: v_add_f32_e32 v38, -0.5, v36
  6780: v_add_f32_e64 v37, |v37|, |v37|
  6788: v_add_f32_e64 v39, |v38|, |v38|
  6790: v_sub_f32_e32 v38, 1.0, v40
  6794: v_sub_f32_e32 v40, 1.0, v41
  6798: v_cmp_gt_f32_e32 vcc_lo, v37, v38
  679c: v_cmp_gt_f32_e64 s0, v39, v40
  67a4: s_or_b32 s0, vcc_lo, s0
  67a8: s_and_saveexec_b32 s21, s0
  67ac: s_cbranch_execz 0xca                                 ; -> L_6ad8
  67b0: s_load_dwordx4 s[0:3], s[76:77], 96
  67b8: s_mov_b32 s8, s96
  67bc: s_lshl_b32 s8, s96, 5
  67c0: v_cmp_lt_f32_e32 vcc_lo, 0.5, v35
  67c4: v_sub_f32_e32 v37, v37, v38
  67c8: v_cvt_f32_i32_e64 v35, v42 div:2
  67d0: s_mov_b32 s22, exec_lo
  67d4: s_waitcnt lgkmcnt(0)
  67d8: s_buffer_load_dwordx8 s[8:15], s[0:3], s8
  67e0: s_mov_b32 null, 0
  67e4: v_cmp_lt_f32_e64 s0, 0.5, v36
  67ec: v_sub_f32_e32 v36, v39, v40
  67f0: v_cvt_f32_i32_e64 v39, v43 div:2
  67f8: v_mul_legacy_f32_e64 v35, v35, v36 clamp
  6800: v_mul_legacy_f32_e64 v37, v39, v37 clamp
  6808: s_waitcnt lgkmcnt(0)
  680c: v_mov_b32_e32 v38, s10
  6810: v_mov_b32_e32 v40, s9
  6814: v_mov_b32_e32 v36, s12
  6818: v_mov_b32_e32 v39, s13
  681c: v_cndmask_b32_e64 v38, s11, v38, s0
  6824: v_cndmask_b32_e32 v40, s8, v40, vcc_lo
  6828: v_cndmask_b32_e64 v36, s14, v36, s0
  6830: v_cmp_ne_u32_e64 s1, -1, v38
  6838: v_cmp_ne_u32_e64 s2, -1, v40
  6840: v_cndmask_b32_e64 v47, 0, v35, s1
  6848: v_cndmask_b32_e64 v35, s15, v39, s0
  6850: v_cndmask_b32_e64 v37, 0, v37, s2
  6858: v_sub_f32_e32 v39, 1.0, v47
  685c: v_cndmask_b32_e32 v35, v36, v35, vcc_lo
  6860: v_sub_f32_e32 v42, 1.0, v37
  6864: v_max_i32_e32 v36, v40, v38
  6868: v_cmp_eq_u32_e32 vcc_lo, -1, v35
  686c: v_mul_legacy_f32_e32 v43, v39, v42
  6870: v_mul_legacy_f32_e32 v39, v39, v37
  6874: v_cndmask_b32_e32 v36, v35, v36, vcc_lo
  6878: v_mul_legacy_f32_e32 v35, v47, v37
  687c: v_mul_legacy_f32_e32 v37, v42, v47
  6880: s_waitcnt vmcnt(0)
  6884: v_mul_legacy_f32_e32 v34, v43, v34
  6888: v_mul_legacy_f32_e32 v33, v43, v33
  688c: v_cmpx_lt_f32_e32 0, v39
  6890: s_cbranch_execz 45                                   ; -> L_6948
  6894: s_nop 0
  6898: s_nop 0
  689c: s_nop 0
  68a0: buffer_load_dword v45, v40, s[60:63], 0 idxen offset:8
  68a8: buffer_load_dwordx2 v[41:42], v40, s[60:63], 0 idxen offset:16
  68b0: buffer_load_dwordx2 v[43:44], v40, s[60:63], 0 idxen offset:28
  68b8: s_movk_i32 s0, 0x92
  68bc: s_mov_b32 s1, 0xc00000
  68c4: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  68cc: s_mov_b32 s3, 0
  68d0: s_mov_b32 s23, exec_lo
  68d4: s_mov_b32 s25, exec_lo
  68d8: s_waitcnt vmcnt(2)
  68dc: v_lshlrev_b32_e32 v40, 5, v45
  68e0: s_waitcnt vmcnt(1)
  68e4: v_sub_f32_e32 v47, v31, v41
  68e8: s_waitcnt vmcnt(0)
  68ec: v_sub_f32_e32 v41, v43, v41
  68f0: v_sub_f32_e32 v42, v42, v44
  68f4: v_sub_f32_e32 v43, v30, v44
  68f8: v_rcp_f32_e32 v41, v41
  68fc: v_rcp_f32_e32 v42, v42
  6900: v_mul_legacy_f32_e32 v41, v47, v41
  6904: v_mul_legacy_f32_e32 v42, v43, v42
L_6908:
  6908: v_readfirstlane_b32 s8, v40
  690c: v_cmpx_eq_u32_e32 s8, v40
  6910: s_load_dwordx8 s[8:15], s[6:7], s8
  6918: s_waitcnt lgkmcnt(0)
  691c: s_nop 0
  6920: s_nop 0
  6924: s_nop 0
  6928: image_sample_lz v[44:45], v[41:42], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  6930: s_andn2_wrexec_b32 s25, s25
  6934: s_cbranch_execnz -12                                 ; -> L_6908
  6938: s_mov_b32 exec_lo, s23
  693c: s_waitcnt vmcnt(0)
  6940: v_fmac_f32_e32 v33, v44, v39
  6944: v_fmac_f32_e32 v34, v45, v39
L_6948:
  6948: s_mov_b32 exec_lo, s22
  694c: s_mov_b32 s22, exec_lo
  6950: v_cmpx_lt_f32_e32 0, v37
  6954: s_cbranch_execz 46                                   ; -> L_6a10
  6958: s_nop 0
  695c: s_nop 0
  6960: s_nop 0
  6964: buffer_load_dword v43, v38, s[60:63], 0 idxen offset:8
  696c: buffer_load_dwordx2 v[46:47], v38, s[60:63], 0 idxen offset:16
  6974: buffer_load_dwordx2 v[41:42], v38, s[60:63], 0 idxen offset:28
  697c: s_movk_i32 s0, 0x92
  6980: s_mov_b32 s1, 0xc00000
  6988: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6990: s_mov_b32 s3, 0
  6994: s_mov_b32 s23, exec_lo
  6998: s_mov_b32 s25, exec_lo
  699c: s_waitcnt vmcnt(2)
  69a0: v_lshlrev_b32_e32 v38, 5, v43
  69a4: s_waitcnt vmcnt(1)
  69a8: v_sub_f32_e32 v45, v31, v46
  69ac: s_waitcnt vmcnt(0)
  69b0: v_sub_f32_e32 v39, v41, v46
  69b4: v_sub_f32_e32 v40, v47, v42
  69b8: v_sub_f32_e32 v41, v30, v42
  69bc: v_rcp_f32_e32 v39, v39
  69c0: v_rcp_f32_e32 v40, v40
  69c4: v_mul_legacy_f32_e32 v39, v45, v39
  69c8: v_mul_legacy_f32_e32 v40, v41, v40
  69cc: s_nop 0
L_69d0:
  69d0: v_readfirstlane_b32 s8, v38
  69d4: v_cmpx_eq_u32_e32 s8, v38
  69d8: s_load_dwordx8 s[8:15], s[6:7], s8
  69e0: s_waitcnt lgkmcnt(0)
  69e4: s_nop 0
  69e8: s_nop 0
  69ec: s_nop 0
  69f0: image_sample_lz v[43:44], v[39:40], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  69f8: s_andn2_wrexec_b32 s25, s25
  69fc: s_cbranch_execnz -12                                 ; -> L_69d0
  6a00: s_mov_b32 exec_lo, s23
  6a04: s_waitcnt vmcnt(0)
  6a08: v_fmac_f32_e32 v33, v43, v37
  6a0c: v_fmac_f32_e32 v34, v44, v37
L_6a10:
  6a10: s_mov_b32 exec_lo, s22
  6a14: s_mov_b32 s22, exec_lo
  6a18: v_cmpx_lt_f32_e32 0, v35
  6a1c: s_cbranch_execz 46                                   ; -> L_6ad8
  6a20: s_nop 0
  6a24: s_nop 0
  6a28: s_nop 0
  6a2c: buffer_load_dword v41, v36, s[60:63], 0 idxen offset:8
  6a34: buffer_load_dwordx2 v[37:38], v36, s[60:63], 0 idxen offset:16
  6a3c: buffer_load_dwordx2 v[39:40], v36, s[60:63], 0 idxen offset:28
  6a44: s_movk_i32 s0, 0x92
  6a48: s_mov_b32 s1, 0xc00000
  6a50: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6a58: s_mov_b32 s3, 0
  6a5c: s_mov_b32 s23, exec_lo
  6a60: s_mov_b32 s25, exec_lo
  6a64: s_waitcnt vmcnt(2)
  6a68: v_lshlrev_b32_e32 v36, 5, v41
  6a6c: s_waitcnt vmcnt(1)
  6a70: v_sub_f32_e32 v43, v31, v37
  6a74: s_waitcnt vmcnt(0)
  6a78: v_sub_f32_e32 v37, v39, v37
  6a7c: v_sub_f32_e32 v38, v38, v40
  6a80: v_sub_f32_e32 v39, v30, v40
  6a84: v_rcp_f32_e32 v37, v37
  6a88: v_rcp_f32_e32 v38, v38
  6a8c: v_mul_legacy_f32_e32 v37, v43, v37
  6a90: v_mul_legacy_f32_e32 v38, v39, v38
  6a94: s_nop 0
L_6a98:
  6a98: v_readfirstlane_b32 s8, v36
  6a9c: v_cmpx_eq_u32_e32 s8, v36
  6aa0: s_load_dwordx8 s[8:15], s[6:7], s8
  6aa8: s_waitcnt lgkmcnt(0)
  6aac: s_nop 0
  6ab0: s_nop 0
  6ab4: s_nop 0
  6ab8: image_sample_lz v[40:41], v[37:38], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  6ac0: s_andn2_wrexec_b32 s25, s25
  6ac4: s_cbranch_execnz -12                                 ; -> L_6a98
  6ac8: s_mov_b32 exec_lo, s23
  6acc: s_waitcnt vmcnt(0)
  6ad0: v_fmac_f32_e32 v33, v40, v35
  6ad4: v_fmac_f32_e32 v34, v41, v35
L_6ad8:
  6ad8: s_mov_b32 exec_lo, s21
L_6adc:
  6adc: s_buffer_load_dword s0, s[52:55], 0xa0
  6ae4: s_waitcnt vmcnt(0)
  6ae8: v_fma_f32 v33, v33, 2.0, -1.0
  6af0: v_fma_f32 v34, v34, 2.0, -1.0
  6af8: s_waitcnt lgkmcnt(0)
  6afc: v_fmac_f32_e64 v32, -s0, v33
  6b04: v_fmac_f32_e64 v27, -v34, s0
L_6b0c:
  6b0c: s_buffer_load_dwordx4 s[0:3], s[52:55], 0xc0
  6b14: s_buffer_load_dword s8, s[52:55], 0xa4
  6b1c: v_mov_b32_e32 v33, 0
  6b20: s_mov_b32 s21, exec_lo
  6b24: s_waitcnt lgkmcnt(0)
  6b28: v_subrev_f32_e32 v34, s0, v11
  6b2c: v_mul_legacy_f32_e32 v14, s8, v14
  6b30: v_mul_legacy_f32_e32 v34, s2, v34
  6b34: v_fma_f32 v35, v34, 2.0, -1.0
  6b3c: v_sub_f32_e64 v36, 1.0, |v35|
  6b44: v_subrev_f32_e32 v35, s1, v10
  6b48: v_mul_legacy_f32_e32 v35, s2, v35
  6b4c: v_fma_f32 v37, v35, 2.0, -1.0
  6b54: v_sub_f32_e64 v37, 1.0, |v37|
  6b5c: v_min_f32_e64 v36, v36, v37 clamp mul:4
  6b64: v_cmpx_lt_f32_e32 0, v36
  6b68: s_cbranch_execz 13                                   ; -> L_6ba0
  6b6c: s_load_dwordx8 s[8:15], s[4:5], 0x10a0
  6b74: s_movk_i32 s0, 0x1b6
  6b78: s_mov_b32 s1, 0xc00000
  6b80: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6b88: s_mov_b32 s3, 0
  6b8c: s_waitcnt lgkmcnt(0)
  6b90: image_sample_lz v33, v[34:35], s[8:15], s[0:3] dmask:0x4 dim:SQ_RSRC_IMG_2D
  6b98: s_waitcnt vmcnt(0)
  6b9c: v_mul_legacy_f32_e32 v33, v33, v36
L_6ba0:
  6ba0: s_mov_b32 exec_lo, s21
  6ba4: v_cmp_eq_u32_e32 vcc_lo, 0, v62
  6ba8: v_add_f32_e32 v35, v33, v14
  6bac: s_cbranch_vccnz 8                                    ; -> L_6bd0
  6bb0: v_fma_f32 v14, v12, v12, 1.0
  6bb8: v_mul_legacy_f32_e32 v23, v12, v17
  6bbc: v_mul_legacy_f32_e32 v39, s20, v14
  6bc0: v_mul_legacy_f32_e32 v14, v23, v24
  6bc4: s_branch 34                                          ; -> L_6c50
L_6bc8:
  6bc8: v_mov_b32_e32 v43, s20
  6bcc: s_branch 86                                          ; -> L_6d28
L_6bd0:
  6bd0: s_buffer_load_dword s8, s[52:55], 0xa0
  6bd8: s_buffer_load_dwordx4 s[0:3], s[56:59], 0x168
  6be0: v_mul_legacy_f32_e32 v14, v23, v63
  6be4: v_mul_legacy_f32_e64 v23, 0x41200000, v26 clamp      ; 0x41200000=10f
  6bf0: v_cmp_eq_u32_e64 vcc_lo, s93, 0
  6bf8: v_mov_b32_e32 v39, s20
  6bfc: v_mul_legacy_f32_e32 v14, v14, v24
  6c00: v_madak_f32 v34, -2.0, v23, 0x40400000               ; 0x40400000=3f
  6c08: v_mul_legacy_f32_e32 v23, v23, v23
  6c0c: v_mul_legacy_f32_e32 v23, v23, v34
  6c10: s_waitcnt lgkmcnt(0)
  6c14: v_mul_legacy_f32_e32 v14, s2, v14
  6c18: v_mul_legacy_f32_e64 v43, s8, s0
  6c20: v_mul_legacy_f32_e64 v41, s8, s1
  6c28: v_cndmask_b32_e32 v14, 0, v14, vcc_lo
  6c2c: v_mul_legacy_f32_e32 v34, v43, v14
  6c30: v_fmac_f32_e32 v32, v43, v14
  6c34: v_mul_legacy_f32_e32 v37, v41, v14
  6c38: v_fmac_f32_e32 v27, v41, v14
  6c3c: v_fma_f32 v32, v32, v23, -v34
  6c44: v_fma_f32 v27, v27, v23, -v37
  6c4c: s_nop 0
L_6c50:
  6c50: v_fmac_f32_e32 v26, v35, v17
  6c54: v_mul_legacy_f32_e32 v17, v35, v17
  6c58: s_mov_b32 s25, exec_lo
  6c5c: v_rcp_f32_e32 v23, v26
  6c60: v_mul_legacy_f32_e32 v17, v17, v23
  6c64: v_fma_f32 v16, -v17, v16, 1.0
  6c6c: v_mul_legacy_f32_e32 v43, v16, v39
  6c70: v_cmpx_lt_f32_e32 0, v14
  6c74: s_cbranch_execz 36                                   ; -> L_6d08
  6c78: s_buffer_load_dwordx4 s[0:3], s[16:19], 0x414
  6c80: s_buffer_load_dword s26, s[56:59], 0x150
  6c88: s_load_dwordx8 s[8:15], s[4:5], 0x540
  6c90: s_mov_b32 s20, 0
  6c94: s_mov_b32 s21, 0xc00000
  6c9c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6ca4: s_mov_b32 s23, 0
  6ca8: s_waitcnt lgkmcnt(0)
  6cac: v_fma_f32 v16, s0, v32, v11
  6cb4: v_fma_f32 v17, s0, v27, v10
  6cbc: v_fma_f32 v23, s1, v32, v11
  6cc4: v_fma_f32 v33, s1, v27, v10
  6ccc: v_mul_legacy_f32_e32 v16, s26, v16
  6cd0: v_mul_legacy_f32_e32 v17, s26, v17
  6cd4: v_fma_f32 v34, v23, s26, 0.5
  6cdc: v_fma_f32 v35, v33, s26, 0.5
  6ce4: image_sample_lz v16, v[16:17], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6cec: image_sample_lz v17, v[34:35], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6cf4: s_waitcnt vmcnt(1)
  6cf8: v_mul_legacy_f32_e32 v23, s2, v16
  6cfc: s_waitcnt vmcnt(0)
  6d00: v_fmac_f32_e32 v23, s3, v17
  6d04: v_fmac_f32_e32 v4, v23, v14
L_6d08:
  6d08: s_mov_b32 exec_lo, s25
  6d0c: v_mul_legacy_f32_e32 v14, 0x3f8e38e4, v15            ; 0x3f8e38e4=1.111111f
  6d14: v_cmp_gt_f32_e32 vcc_lo, 0x3f666666, v15             ; 0x3f666666=0.9f
  6d1c: v_mul_legacy_f32_e32 v14, v14, v14
  6d20: v_cndmask_b32_e32 v15, v15, v14, vcc_lo
  6d24: s_nop 0
L_6d28:
  6d28: s_mov_b32 s20, exec_lo
  6d2c: v_cmpx_lt_f32_e32 0, v26
  6d30: s_cbranch_execz 0x8e                                 ; -> L_6f6c
  6d34: v_mul_legacy_f32_e32 v14, 0x3e4ccccd, v11            ; 0x3e4ccccd=0.2f
  6d3c: v_mul_legacy_f32_e32 v17, 0x3e4ccccd, v10            ; 0x3e4ccccd=0.2f
  6d44: s_waitcnt lgkmcnt(0)
  6d48: s_buffer_load_dword s0, s[16:19], 0x408
  6d50: s_buffer_load_dword s1, s[16:19], 0x608
  6d58: s_load_dwordx8 s[8:15], s[4:5], 0x560
  6d60: v_floor_f32_e32 v16, v14
  6d64: v_floor_f32_e32 v23, v17
  6d68: v_fract_f32_e32 v14, v14
  6d6c: v_fract_f32_e32 v17, v17
  6d70: s_mov_b32 s3, 0
  6d74: v_add_f32_e32 v33, 1.0, v16
  6d78: v_add_f32_e32 v34, 1.0, v23
  6d7c: v_mul_legacy_f32_e32 v16, 0x40490fdb, v16            ; 0x40490fdb=3.141593f
  6d84: v_mul_legacy_f32_e32 v23, 0x40490fdb, v23            ; 0x40490fdb=3.141593f
  6d8c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  6d94: v_mul_legacy_f32_e32 v33, 0x40490fdb, v33            ; 0x40490fdb=3.141593f
  6d9c: v_mul_legacy_f32_e32 v34, 0x40490fdb, v34            ; 0x40490fdb=3.141593f
  6da4: v_fract_f32_e32 v16, v16
  6da8: v_fract_f32_e32 v23, v23
  6dac: s_buffer_load_dword s16, s[56:59], 0x18c
  6db4: v_fract_f32_e32 v33, v33
  6db8: v_fract_f32_e32 v34, v34
  6dbc: v_mul_legacy_f32_e32 v16, 0x451c4000, v16            ; 0x451c4000=2500f
  6dc4: v_mul_legacy_f32_e32 v33, 0x451c4000, v33            ; 0x451c4000=2500f
  6dcc: v_mul_legacy_f32_e32 v35, v16, v34
  6dd0: v_mul_legacy_f32_e32 v16, v16, v23
  6dd4: v_mul_legacy_f32_e32 v34, v33, v34
  6dd8: v_mul_legacy_f32_e32 v23, v33, v23
  6ddc: v_fract_f32_e32 v33, v35
  6de0: v_fract_f32_e32 v16, v16
  6de4: s_waitcnt lgkmcnt(0)
  6de8: v_mul_legacy_f32_e64 v35, s1, 0.15915494
  6df0: v_fract_f32_e32 v34, v34
  6df4: v_fract_f32_e32 v23, v23
  6df8: s_mov_b32 s1, 0xc00000
  6e00: v_min_f32_e32 v26, s16, v26
  6e04: v_sub_f32_e32 v39, v34, v33
  6e08: v_sub_f32_e32 v23, v23, v16
  6e0c: v_fmac_f32_e32 v33, v39, v14
  6e10: v_fmac_f32_e32 v16, v23, v14
  6e14: v_sub_f32_e32 v14, v33, v16
  6e18: v_fmac_f32_e32 v16, s0, v35
  6e1c: s_buffer_load_dword s0, s[56:59], 0x158
  6e24: v_fmac_f32_e32 v16, v14, v17
  6e28: v_floor_f32_e32 v14, v16
  6e2c: v_fract_f32_e32 v45, v16
  6e30: v_add_f32_e32 v16, v16, v16
  6e34: v_add_f32_e32 v17, 1.0, v14
  6e38: v_mul_legacy_f32_e32 v14, 0x40490fdb, v14            ; 0x40490fdb=3.141593f
  6e40: v_fract_f32_e32 v38, v16
  6e44: v_add_f32_e32 v46, -1.0, v45
  6e48: v_mul_legacy_f32_e32 v17, 0x40490fdb, v17            ; 0x40490fdb=3.141593f
  6e50: s_waitcnt lgkmcnt(0)
  6e54: v_mul_legacy_f32_e32 v34, s0, v11
  6e58: v_mul_legacy_f32_e32 v35, s0, v10
  6e5c: v_mul_legacy_f32_e32 v44, s0, v27
  6e60: v_fract_f32_e32 v14, v14
  6e64: v_mul_legacy_f32_e32 v32, s0, v32
  6e68: v_fract_f32_e32 v37, v17
  6e6c: v_fmac_f32_e32 v35, s0, v10
  6e70: v_fmac_f32_e32 v34, s0, v11
  6e74: v_fma_f32 v23, v45, v44, v14
  6e7c: v_fma_f32 v41, v45, v32, v14
  6e84: v_fma_f32 v36, v46, v32, v37
  6e8c: v_fmac_f32_e32 v37, v46, v44
  6e90: v_add_f32_e32 v17, -1.0, v38
  6e94: v_fma_f32 v39, v38, v32, v34
  6e9c: v_fma_f32 v40, v38, v44, v35
  6ea4: v_fmac_f32_e32 v41, s0, v11
  6ea8: v_fmac_f32_e32 v23, s0, v10
  6eac: v_fmac_f32_e32 v35, v17, v44
  6eb0: v_fmac_f32_e32 v34, v17, v32
  6eb4: v_fmac_f32_e32 v37, s0, v10
  6eb8: v_fmac_f32_e32 v36, s0, v11
  6ebc: s_mov_b32 s0, 0
  6ec0: image_sample_lz v[16:17], v[39:40], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  6ec8: image_sample_lz v[32:33], [v41,v23], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  6ed4: image_sample_lz v[34:35], v[34:35], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  6edc: image_sample_lz v[39:40], v[36:37], s[8:15], s[0:3] dmask:0x9 dim:SQ_RSRC_IMG_2D
  6ee4: s_waitcnt vmcnt(1)
  6ee8: v_sub_f32_e32 v23, v34, v16
  6eec: s_waitcnt vmcnt(0)
  6ef0: v_sub_f32_e32 v27, v39, v32
  6ef4: v_fma_f32 v14, v23, v38, v16
  6efc: v_fma_f32 v16, v27, v45, v32
  6f04: v_sub_f32_e32 v27, v35, v17
  6f08: v_sub_f32_e32 v32, v40, v33
  6f0c: v_add_f32_e32 v35, -1.0, v26
  6f10: v_fmac_f32_e32 v16, 0.5, v14
  6f14: v_fmac_f32_e32 v17, v27, v38
  6f18: v_fma_f32 v23, v32, v45, v33
  6f20: v_mul_legacy_f32_e32 v27, v43, v24
  6f24: v_mul_legacy_f32_e32 v14, 0x3f2aaaab, v16            ; 0x3f2aaaab=0.6666667f
  6f2c: v_fmac_f32_e32 v35, 0x3f2aaaab, v16                  ; 0x3f2aaaab=0.6666667f
  6f34: v_fmac_f32_e32 v23, 0.5, v17
  6f38: v_rcp_f32_e32 v14, v14
  6f3c: v_mul_legacy_f32_e32 v16, 0x3f2aaaab, v23            ; 0x3f2aaaab=0.6666667f
  6f44: v_mul_legacy_f32_e32 v23, v27, v16
  6f48: v_and_b32_e32 v17, 0x7fffffff, v14
  6f50: v_cmp_class_f32_e64 vcc_lo, v14, 0x204
  6f5c: v_cndmask_b32_e32 v14, v14, v17, vcc_lo
  6f60: v_mul_legacy_f32_e64 v14, v14, v35 clamp
  6f68: v_fmac_f32_e32 v4, v23, v14
L_6f6c:
  6f6c: s_mov_b32 exec_lo, s67
  6f70: s_waitcnt lgkmcnt(0)
  6f74: s_load_dwordx4 s[16:19], s[4:5], 0x1c0
  6f7c: v_mov_b32_e32 v12, 0x461c4000                        ; 0x461c4000=10000f
  6f84: v_subrev_f32_e32 v4, s66, v4
  6f88: s_waitcnt lgkmcnt(0)
  6f8c: s_buffer_load_dword s0, s[16:19], null
  6f94: s_waitcnt lgkmcnt(0)
  6f98: s_bfe_u32 s20, s0, 0x80000
  6fa0: s_cmp_eq_u32 s20, 0
  6fa4: s_cbranch_scc1 94                                    ; -> L_7120
  6fa8: s_buffer_load_dword s0, s[16:19], null
  6fb0: s_load_dwordx8 s[8:15], s[4:5], 0xa20
  6fb8: v_subrev_f32_e32 v14, s64, v31
  6fbc: v_subrev_f32_e32 v16, s65, v30
  6fc0: v_mov_b32_e32 v12, 0x461c4000                        ; 0x461c4000=10000f
  6fc8: s_mov_b32 s23, 0
  6fcc: s_waitcnt lgkmcnt(0)
  6fd0: s_bfe_u32 s4, s0, 0x80010
L_6fd8:
  6fd8: s_mul_i32 s5, s23, 72
  6fe0: s_add_i32 s30, s5, 12
  6fe4: s_buffer_load_dwordx4 s[0:3], s[16:19], s30
  6fec: s_waitcnt lgkmcnt(0)
  6ff0: v_subrev_f32_e32 v17, s0, v14
  6ff4: v_subrev_f32_e32 v23, s1, v16
  6ff8: v_fma_f32 v24, v17, s2, -0.5
  7000: v_fma_f32 v26, v23, s3, -0.5
  7008: v_mul_legacy_f32_e32 v17, s2, v17
  700c: v_mul_legacy_f32_e32 v23, s3, v23
  7010: v_sub_f32_e64 v24, 0.5, |v24|
  7018: v_sub_f32_e64 v26, 0.5, |v26|
  7020: v_max_f32_e32 v24, 0, v24
  7024: v_max_f32_e32 v26, 0, v26
  7028: v_cmp_lg_f32_e32 vcc_lo, 0, v24
  702c: v_cmp_lg_f32_e64 s0, 0, v26
  7034: s_and_b32 s0, vcc_lo, s0
  7038: s_and_saveexec_b32 s21, s0
  703c: s_cbranch_execz 52                                   ; -> L_7110
  7040: v_cvt_f32_ubyte0_e32 v24, s4
  7044: s_sub_i32 s1, 0, s4
  7048: v_rcp_iflag_f32_e32 v24, v24
  704c: v_mul_legacy_f32_e32 v24, 0x4f7ffffe, v24
  7054: v_cvt_u32_f32_e32 v24, v24
  7058: v_readfirstlane_b32 s0, v24
  705c: s_mul_i32 s1, s1, s0
  7060: s_mul_hi_u32 s1, s0, s1
  7064: s_add_i32 s0, s0, s1
  7068: s_mul_hi_u32 s2, s23, s0
  706c: s_buffer_load_dwordx2 s[0:1], s[16:19], 4
  7074: s_mul_i32 s3, s2, s4
  7078: s_add_i32 s22, s2, 1
  707c: s_sub_i32 s3, s23, s3
  7080: s_cmp_le_u32 s4, s3
  7084: s_cselect_b32 s2, s22, s2
  7088: s_sub_i32 s22, s3, s4
  708c: s_cmp_le_u32 s4, s3
  7090: s_cselect_b32 s22, s22, s3
  7094: s_add_i32 s3, s2, 1
  7098: s_cmp_le_u32 s4, s22
  709c: s_cselect_b32 s2, s3, s2
  70a0: s_add_i32 s5, s5, 28
  70a4: s_mul_i32 s3, s2, s4
  70a8: v_cvt_f32_u32_e32 v24, s2
  70ac: s_sub_i32 s3, s23, s3
  70b0: s_waitcnt lgkmcnt(0)
  70b4: v_mul_legacy_f32_e32 v33, s1, v23
  70b8: v_mul_legacy_f32_e32 v23, s0, v17
  70bc: v_cvt_f32_u32_e32 v26, s3
  70c0: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  70c8: s_mov_b32 s3, 0
  70cc: v_fmac_f32_e32 v23, s0, v24
  70d0: v_fmac_f32_e32 v33, s1, v26
  70d4: s_mov_b32 s1, 0xc00000
  70dc: s_movk_i32 s0, 0x92
  70e0: image_sample_lz v17, [v23,v33], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  70ec: v_nop
  70f0: s_buffer_load_dwordx4 s[0:3], s[16:19], s5
  70f8: s_waitcnt vmcnt(0), lgkmcnt(0)
  70fc: v_fma_f32 v17, -s2, v17, s1
  7104: v_max_f32_e32 v17, s0, v17
  7108: v_min_f32_e32 v12, v17, v12
  710c: s_nop 0
L_7110:
  7110: s_mov_b32 exec_lo, s21
  7114: s_add_i32 s23, s23, 1
  7118: s_cmp_eq_u32 s23, s20
  711c: s_cbranch_scc0 -82                                   ; -> L_6fd8
L_7120:
  7120: s_buffer_load_dword s0, s[16:19], 0x130
  7128: v_add_f32_e32 v11, 0x45800000, v11                   ; 0x45800000=4096f
  7130: v_mul_legacy_f32_e64 v10, 0x3870f0f1, |v10|          ; 0x3870f0f1=5.744485e-05f
  713c: v_sub_f32_e32 v8, v8, v31
  7140: v_sub_f32_e32 v9, v9, v30
  7144: v_mul_legacy_f32_e64 v11, 0x38888889, |v11|          ; 0x38888889=6.510417e-05f
  7150: v_max_f32_e32 v10, v11, v10
  7154: v_add_f32_e32 v10, 0xbf7fbe77, v10                   ; 0xbf7fbe77=-0.999f
  715c: s_waitcnt lgkmcnt(0)
  7160: v_subrev_f32_e32 v11, s0, v4
  7164: v_mul_legacy_f32_e64 v10, 0x447a00d3, v10 clamp      ; 0x447a00d3=1000.013f
  7170: v_min_f32_e32 v4, v11, v12
  7174: v_madak_f32 v11, -2.0, v10, 0x40400000               ; 0x40400000=3f
  717c: v_mul_legacy_f32_e32 v10, v10, v10
  7180: v_add_f32_e32 v4, s66, v4
  7184: v_mul_legacy_f32_e32 v10, v10, v11
  7188: v_sub_f32_e32 v11, s92, v4
  718c: v_fmac_f32_e32 v31, v10, v8
  7190: v_fmac_f32_e32 v30, v10, v9
  7194: v_fmac_f32_e32 v4, v10, v11
L_7198:
  7198: s_mov_b32 exec_lo, s81
  719c: v_cmp_eq_u32_e64 vcc_lo, s88, 0
  71a4: s_cbranch_vccnz 0xfd                                 ; -> L_759c
  71a8: s_buffer_load_dword s0, s[52:55], 4
  71b0: v_lshlrev_b32_e64 v8, s91, 1
  71b8: s_mov_b32 s1, exec_lo
  71bc: v_cvt_f32_u32_e32 v8, v8
  71c0: v_mul_legacy_f32_e32 v9, 0xc1000000, v8              ; 0xc1000000=-8f
  71c8: v_mul_legacy_f32_e32 v8, 0x41000000, v8              ; 0x41000000=8f
  71d0: s_waitcnt lgkmcnt(0)
  71d4: v_mul_legacy_f32_e32 v11, s0, v8
  71d8: v_sub_f32_e32 v8, s90, v6
  71dc: v_mul_legacy_f32_e32 v24, s0, v9
  71e0: v_sub_f32_e32 v9, s89, v7
  71e4: v_rcp_f32_e32 v17, v8
  71e8: v_rcp_f32_e32 v14, v9
  71ec: v_fma_f32 v16, v24, v17, v19
  71f4: v_fma_f32 v12, v11, v17, v20
  71fc: v_fmac_f32_e32 v22, v24, v14
  7200: v_cmp_gt_f32_e32 vcc_lo, v18, v16
  7204: v_cmp_lt_f32_e64 s0, v18, v12
  720c: s_waitcnt vmcnt(0)
  7210: v_fmac_f32_e32 v21, v11, v14
  7214: v_lshlrev_b32_e64 v11, 5, s88
  721c: s_and_b32 s0, vcc_lo, s0
  7220: v_cmp_gt_f32_e32 vcc_lo, v13, v22
  7224: s_and_b32 s0, s0, vcc_lo
  7228: v_cmp_lt_f32_e32 vcc_lo, v13, v21
  722c: v_med3_f32 v21, v18, v19, v20
  7234: s_and_b32 s4, s0, vcc_lo
  7238: s_mov_b32 s0, exec_lo
  723c: s_nop 0
L_7240:
  7240: v_readfirstlane_b32 s2, v11
  7244: v_cmpx_eq_u32_e32 s2, v11
  7248: s_load_dwordx8 s[8:15], s[6:7], s2
  7250: s_waitcnt lgkmcnt(0)
  7254: s_bfe_u32 s2, s10, 0x10000e
  725c: s_andn2_wrexec_b32 s1, s1
  7260: s_cbranch_execnz -9                                  ; -> L_7240
  7264: s_mov_b32 exec_lo, s0
  7268: s_add_i32 s0, s2, 1
  726c: s_mov_b32 s1, exec_lo
  7270: s_mov_b32 s2, exec_lo
  7274: s_nop 0
L_7278:
  7278: v_readfirstlane_b32 s3, v11
  727c: v_cmpx_eq_u32_e32 s3, v11
  7280: s_load_dwordx8 s[8:15], s[6:7], s3
  7288: s_waitcnt lgkmcnt(0)
  728c: s_bfe_u32 s3, s11, 0x4000c
  7294: s_andn2_wrexec_b32 s2, s2
  7298: s_cbranch_execnz -9                                  ; -> L_7278
  729c: s_mov_b32 exec_lo, s1
  72a0: s_lshr_b32 s0, s0, s3
  72a4: v_lshlrev_b32_e64 v12, 2, s87
  72ac: v_cvt_f32_u32_e32 v14, s0
  72b0: s_movk_i32 s0, 0x92
  72b4: s_mov_b32 s1, 0xc00000
  72bc: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  72c4: v_cvt_f32_u32_e32 v12, v12
  72c8: v_rcp_iflag_f32_e32 v14, v14
  72cc: s_mov_b32 s3, 0
  72d0: s_mov_b32 s5, exec_lo
  72d4: s_mov_b32 s16, exec_lo
  72d8: v_add_f32_e32 v16, 0.5, v12
  72dc: v_mul_legacy_f32_e32 v19, v16, v14
L_72e0:
  72e0: v_readfirstlane_b32 s8, v11
  72e4: v_cmpx_eq_u32_e32 s8, v11
  72e8: s_load_dwordx8 s[8:15], s[6:7], s8
  72f0: s_waitcnt lgkmcnt(0)
  72f4: s_nop 0
  72f8: s_nop 0
  72fc: s_nop 0
  7300: image_sample_lz v17, [v21,v19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  730c: s_andn2_wrexec_b32 s16, s16
  7310: s_cbranch_execnz -13                                 ; -> L_72e0
  7314: s_mov_b32 exec_lo, s5
  7318: v_add_f32_e32 v16, 0x3fc00000, v12                   ; 0x3fc00000=1.5f
  7320: s_waitcnt vmcnt(0)
  7324: v_sub_f32_e32 v23, 1.0, v17
  7328: s_mov_b32 s5, exec_lo
  732c: s_mov_b32 s16, exec_lo
  7330: v_mul_legacy_f32_e32 v19, v16, v14
  7334: s_nop 0
L_7338:
  7338: v_readfirstlane_b32 s8, v11
  733c: v_cmpx_eq_u32_e32 s8, v11
  7340: s_load_dwordx8 s[8:15], s[6:7], s8
  7348: s_waitcnt lgkmcnt(0)
  734c: s_nop 0
  7350: s_nop 0
  7354: s_nop 0
  7358: image_sample_lz v16, [v21,v19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7364: s_andn2_wrexec_b32 s16, s16
  7368: s_cbranch_execnz -13                                 ; -> L_7338
  736c: s_mov_b32 exec_lo, s5
  7370: s_waitcnt vmcnt(0)
  7374: v_med3_f32 v11, v13, v23, v16
  737c: v_fmac_f32_e32 v6, v21, v8
  7380: v_cndmask_b32_e64 v8, 0, 1.0, s4
  7388: s_mov_b32 s0, 1
  738c: v_sub_f32_e32 v10, 1.0, v11
  7390: v_mov_b32_e32 v31, v6
  7394: v_mul_legacy_f32_e32 v15, v8, v15
  7398: v_fmac_f32_e32 v7, v10, v9
  739c: v_mov_b32_e32 v30, v7
  73a0: v_cmp_eq_u32_e64 vcc_lo, 0xffff, s86
  73ac: s_cbranch_vccnz 0x80                                 ; -> L_75b0
L_73b0:
  73b0: s_load_dwordx4 s[4:7], s[76:77], 0x80
  73b8: s_load_dwordx4 s[0:3], s[76:77], 0x120
  73c0: s_mov_b32 s8, s86
  73c4: s_mul_i32 s8, s86, 0x1f0
  73cc: v_cmp_le_f32_e32 vcc_lo, 0, v25
  73d0: s_addk_i32 s8, 0x1e0
  73d4: v_sub_f32_e32 v6, v31, v29
  73d8: v_sub_f32_e32 v7, v30, v28
  73dc: v_cndmask_b32_e32 v6, v31, v6, vcc_lo
  73e0: v_cndmask_b32_e32 v8, v30, v7, vcc_lo
  73e4: s_waitcnt lgkmcnt(0)
  73e8: s_buffer_load_dword s18, s[4:7], s8
  73f0: s_buffer_load_dwordx2 s[16:17], s[0:3], 0xc0
  73f8: s_waitcnt lgkmcnt(0)
  73fc: s_cmp_eq_u32 s18, 0
  7400: v_subrev_f32_e32 v7, s16, v6
  7404: v_subrev_f32_e32 v6, s17, v8
  7408: s_cbranch_scc1 91                                    ; -> L_7578
  740c: s_mov_b32 s20, 0
L_7410:
  7410: s_mul_i32 s19, s20, 48
  7414: s_mov_b32 s0, s86
  7418: s_mul_i32 s0, s86, 0x1f0
  7420: s_or_b32 s12, s19, 12
  7424: s_add_i32 s1, s0, s19
  7428: s_add_i32 s8, s0, s12
  742c: s_buffer_load_dwordx4 s[0:3], s[4:7], s1
  7434: s_buffer_load_dwordx4 s[8:11], s[4:7], s8
  743c: s_waitcnt lgkmcnt(0)
  7440: v_fma_f32 v8, v6, s1, s2
  7448: v_fma_f32 v9, v6, s9, s10
  7450: v_fmac_f32_e32 v8, s0, v7
  7454: v_fmac_f32_e32 v9, s8, v7
  7458: v_cmp_lt_f32_e32 vcc_lo, 0, v8
  745c: v_cmp_lt_f32_e64 s0, 0, v9
  7464: s_and_b32 s0, vcc_lo, s0
  7468: s_and_saveexec_b32 s2, s0
  746c: s_cbranch_execz 10                                   ; -> L_7498
  7470: s_mov_b32 s1, s86
  7474: s_add_i32 s0, s19, 24
  7478: s_mul_i32 s1, s86, 0x1f0
  7480: s_add_i32 s1, s1, s0
  7484: s_buffer_load_dwordx2 s[0:1], s[4:7], s1
  748c: s_waitcnt lgkmcnt(0)
  7490: v_mov_b32_e32 v6, s1
  7494: v_mov_b32_e32 v7, s0
L_7498:
  7498: s_mov_b32 exec_lo, s2
  749c: s_movk_i32 s14, 0xf0
  74a0: s_add_i32 s13, s19, 0x108
  74a8: s_add_i32 s2, s12, s14
  74ac: s_mul_i32 s12, s86, 0x1f0
  74b4: s_add_i32 s0, s19, s14
  74b8: s_add_i32 s8, s12, s2
  74bc: s_add_i32 s0, s12, s0
  74c0: s_mov_b32 s1, s86
  74c4: s_add_i32 s12, s12, s13
  74c8: s_buffer_load_dwordx4 s[0:3], s[4:7], s0
  74d0: s_buffer_load_dwordx4 s[8:11], s[4:7], s8
  74d8: s_buffer_load_dwordx4 s[12:15], s[4:7], s12
  74e0: s_waitcnt lgkmcnt(0)
  74e4: v_fma_f32 v8, v6, s1, s2
  74ec: v_fma_f32 v9, v6, s9, s10
  74f4: v_fma_f32 v10, v6, s13, s14
  74fc: v_fmac_f32_e32 v8, s0, v7
  7500: v_fmac_f32_e32 v9, s8, v7
  7504: v_fmac_f32_e32 v10, s12, v7
  7508: s_mov_b32 null, 0
  750c: v_cmp_lt_f32_e64 s0, 0, v8
  7514: v_cmp_lt_f32_e32 vcc_lo, 0, v9
  7518: v_cmp_lt_f32_e64 s1, 0, v10
  7520: s_and_b32 s0, s0, vcc_lo
  7524: s_and_b32 s0, s0, s1
  7528: s_and_saveexec_b32 s2, s0
  752c: s_cbranch_execz 14                                   ; -> L_7568
  7530: s_mov_b32 s1, s86
  7534: s_add_i32 s0, s19, 0xf0
  753c: s_mul_i32 s1, s86, 0x1f0
  7544: s_add_i32 s1, s1, s0
  7548: s_buffer_load_dwordx2 s[0:1], s[4:7], s1
  7550: s_waitcnt lgkmcnt(0)
  7554: v_fmac_f32_e64 v7, -s0, v8
  755c: v_fmac_f32_e64 v6, -s1, v8
  7564: s_nop 0
L_7568:
  7568: s_mov_b32 exec_lo, s2
  756c: s_add_i32 s20, s20, 1
  7570: s_cmp_eq_u32 s20, s18
  7574: s_cbranch_scc0 -90                                   ; -> L_7410
L_7578:
  7578: v_add_f32_e32 v7, s16, v7
  757c: v_add_f32_e32 v6, s17, v6
  7580: v_cmp_gt_f32_e32 vcc_lo, 0, v25
  7584: v_add_f32_e32 v8, v7, v29
  7588: v_add_f32_e32 v9, v6, v28
  758c: v_cndmask_b32_e32 v31, v8, v7, vcc_lo
  7590: v_cndmask_b32_e32 v30, v9, v6, vcc_lo
  7594: v_mov_b32_e32 v6, 1
  7598: s_branch 7                                           ; -> L_75b8
L_759c:
  759c: s_mov_b32 s0, 0
  75a0: v_cmp_eq_u32_e64 vcc_lo, 0xffff, s86
  75ac: s_cbranch_vccz -128                                  ; -> L_73b0
L_75b0:
  75b0: v_mov_b32_e32 v6, s0
  75b4: s_nop 0
L_75b8:
  75b8: v_lshl_add_u32 v7, v0, 3, v0
  75c0: v_cmp_lg_f32_e32 vcc_lo, 0, v15
  75c4: v_add_nc_u32_e32 v7, v1, v7
  75c8: v_cndmask_b32_e64 v9, 0, 1, vcc_lo
  75d0: v_cmp_ne_u32_e32 vcc_lo, 0, v6
  75d4: v_lshlrev_b32_e32 v8, 2, v7
  75d8: v_cndmask_b32_e64 v6, 0, 1, vcc_lo
  75e0: v_lshl_add_u32 v13, v7, 3, v8
  75e8: v_lshlrev_b32_e32 v7, 2, v7
  75ec: ds_write2_b32 v13, v31, v30 offset0:190 offset1:191
  75f4: ds_write_b32 v13, v4 offset:768
  75fc: ds_write2_b32 v7, v6, v9 offset0:28 offset1:109
L_7604:
  7604: s_mov_b32 exec_lo, s80
L_7608:
  7608: s_waitcnt vmcnt(0), lgkmcnt(0)
  760c: s_waitcnt_vscnt null, 0
  7610: s_barrier
  7614: v_cmpx_ne_u32_e32 0, v5
  7618: s_cbranch_execz 0x22e                                ; -> L_7ed4
  761c: v_lshl_add_u32 v4, v0, 3, v0
  7624: v_add_nc_u32_e32 v4, v1, v4
  7628: v_lshlrev_b32_e32 v5, 2, v4
  762c: ds_read2_b32 v[10:11], v5 offset0:109 offset1:110
  7634: ds_read2_b32 v[12:13], v5 offset0:118 offset1:119
  763c: s_waitcnt lgkmcnt(0)
  7640: v_or_b32_e32 v6, v12, v10
  7644: v_or3_b32 v5, v6, v13, v11
  764c: v_cmpx_ne_u32_e32 0, v5
  7650: s_cbranch_execz 0x220                                ; -> L_7ed4
  7654: v_lshl_add_u32 v0, v0, 3, v0
  765c: v_lshlrev_b32_e32 v5, 2, v4
  7660: s_buffer_load_dwordx4 s[0:3], s[52:55], 0x80
  7668: v_add_nc_u32_e32 v6, v1, v0
  766c: v_lshl_add_u32 v5, v4, 3, v5
  7674: v_lshlrev_b32_e32 v4, 2, v4
  7678: v_lshlrev_b32_e32 v7, 2, v6
  767c: ds_read2_b32 v[0:1], v5 offset0:217 offset1:218
  7684: ds_read2_b32 v[8:9], v4 offset0:37 offset1:38
  768c: v_lshlrev_b32_e32 v16, 2, v6
  7690: ds_read2_b32 v[14:15], v7 offset0:28 offset1:29
  7698: v_lshl_add_u32 v4, v6, 3, v16
  76a0: ds_read2_b32 v[16:17], v5 offset0:219 offset1:220
  76a8: ds_read2_b32 v[18:19], v5 offset0:221 offset1:222
  76b0: ds_read2_b32 v[20:21], v4 offset0:190 offset1:191
  76b8: ds_read2_b32 v[22:23], v4 offset0:192 offset1:193
  76c0: ds_read2_b32 v[24:25], v5 offset0:194 offset1:195
  76c8: s_waitcnt lgkmcnt(0)
  76cc: v_add_f32_e32 v6, s0, v0
  76d0: v_add_f32_e32 v4, s1, v1
  76d4: v_or_b32_e32 v9, v9, v15
  76d8: v_add_f32_e32 v0, s2, v16
  76dc: v_or3_b32 v8, v9, v8, v14
  76e4: v_add_f32_e32 v7, s0, v17
  76e8: v_add_f32_e32 v5, s1, v18
  76ec: v_add_f32_e32 v16, s0, v20
  76f0: v_add_f32_e32 v9, s0, v23
  76f4: v_cmp_eq_u32_e64 s0, 0, v3
  76fc: v_cmp_ne_u32_e32 vcc_lo, 0, v8
  7700: v_add_f32_e32 v1, s2, v19
  7704: v_add_f32_e32 v37, s1, v21
  7708: v_add_f32_e32 v14, s2, v22
  770c: v_add_f32_e32 v38, s1, v24
  7710: v_add_f32_e32 v3, s2, v25
  7714: v_mov_b32_e32 v18, -1
  7718: s_or_b32 s0, s0, vcc_lo
  771c: s_and_saveexec_b32 s4, s0
  7720: s_cbranch_execz 0xd7                                 ; -> L_7a80
  7724: s_buffer_load_dword s1, s[48:51], 72
  772c: v_min_f32_e32 v19, v9, v7
  7730: v_subrev_f32_e32 v17, s85, v2
  7734: s_mov_b32 s0, exec_lo
  7738: v_min3_f32 v18, v16, v6, v19
  7740: v_mov_b32_e32 v19, 0
  7744: s_waitcnt lgkmcnt(0)
  7748: v_cmpx_ge_f32_e32 s1, v18
  774c: s_cbranch_execz 29                                   ; -> L_77c4
  7750: s_buffer_load_dword s2, s[48:51], 64
  7758: v_max_f32_e32 v19, v9, v7
  775c: s_mov_b32 s1, exec_lo
  7760: v_max3_f32 v18, v16, v6, v19
  7768: v_mov_b32_e32 v19, 0
  776c: s_waitcnt lgkmcnt(0)
  7770: v_cmpx_le_f32_e32 s2, v18
  7774: s_cbranch_execz 19                                   ; -> L_77c4
  7778: s_buffer_load_dword s3, s[48:51], 76
  7780: v_min_f32_e32 v18, v38, v5
  7784: v_mov_b32_e32 v19, 0
  7788: s_mov_b32 s2, exec_lo
  778c: v_min3_f32 v18, v37, v4, v18
  7794: s_waitcnt lgkmcnt(0)
  7798: v_cmpx_ge_f32_e32 s3, v18
  779c: s_cbranch_execz 9                                    ; -> L_77c4
  77a0: s_buffer_load_dword s3, s[48:51], 68
  77a8: v_max_f32_e32 v18, v38, v5
  77ac: v_max3_f32 v18, v37, v4, v18
  77b4: s_waitcnt lgkmcnt(0)
  77b8: v_cmp_le_f32_e32 vcc_lo, s3, v18
  77bc: v_cndmask_b32_e64 v19, 0, -1, vcc_lo
L_77c4:
  77c4: s_mov_b32 exec_lo, s0
  77c8: v_mov_b32_e32 v18, 0
  77cc: s_mov_b32 s5, exec_lo
  77d0: v_cmpx_eq_u32_e32 -1, v19
  77d4: s_cbranch_execz 0xaa                                 ; -> L_7a80
  77d8: s_buffer_load_dword s0, s[48:51], 0xdc
  77e0: v_mov_b32_e32 v19, -1
  77e4: s_waitcnt lgkmcnt(0)
  77e8: s_cmp_lg_u32 s0, 1
  77ec: s_cbranch_scc1 53                                    ; -> L_78c4
  77f0: s_buffer_load_dwordx4 s[0:3], s[48:51], 0xe0
  77f8: s_waitcnt lgkmcnt(0)
  77fc: v_mul_legacy_f32_e32 v18, s1, v37
  7800: v_mul_legacy_f32_e32 v19, s1, v4
  7804: v_mul_legacy_f32_e32 v22, s1, v38
  7808: v_fma_f32 v20, s2, v14, s3
  7810: v_fma_f32 v21, s2, v0, s3
  7818: v_fmac_f32_e32 v18, s0, v16
  781c: v_fmac_f32_e32 v19, s0, v6
  7820: v_mul_legacy_f32_e32 v24, s1, v5
  7824: v_fma_f32 v23, s2, v3, s3
  782c: v_fmac_f32_e32 v22, s0, v9
  7830: v_add_f32_e32 v20, v18, v20
  7834: v_add_f32_e32 v21, v19, v21
  7838: v_fma_f32 v25, s2, v1, s3
  7840: v_fmac_f32_e32 v24, s0, v7
  7844: v_add_f32_e32 v23, v22, v23
  7848: v_fma_f32 v17, s2, v17, s3
  7850: v_and_b32_e32 v26, v21, v20
  7854: v_or_b32_e32 v20, v21, v20
  7858: v_add_f32_e32 v25, v24, v25
  785c: v_add_f32_e32 v18, v18, v17
  7860: v_and_b32_e32 v26, v26, v23
  7864: v_add_f32_e32 v19, v19, v17
  7868: v_or3_b32 v20, v20, v23, v25
  7870: v_add_f32_e32 v22, v22, v17
  7874: v_add_f32_e32 v17, v24, v17
  7878: v_and_b32_e32 v21, v26, v25
  787c: v_or3_b32 v23, v20, v18, v19
  7884: v_and_b32_e32 v21, v21, v18
  7888: v_or3_b32 v18, v23, v22, v17
  7890: v_and_b32_e32 v19, v21, v19
  7894: v_lshrrev_b32_e32 v18, 31, v18
  7898: v_and_b32_e32 v19, v19, v22
  789c: v_and_b32_e32 v18, 1, v18
  78a0: v_and_b32_e32 v17, v19, v17
  78a4: v_cmp_eq_u32_e32 vcc_lo, 1, v18
  78a8: v_and_b32_e32 v17, 0x80000000, v17                   ; 0x80000000=-0f
  78b0: v_cmp_eq_u32_e64 s0, 0, v17
  78b8: s_and_b32 s0, s0, vcc_lo
  78bc: v_cndmask_b32_e64 v19, 0, -1, s0
L_78c4:
  78c4: v_mov_b32_e32 v18, 0
  78c8: s_mov_b32 s6, exec_lo
  78cc: v_cmpx_eq_u32_e32 -1, v19
  78d0: s_cbranch_execz 0x6b                                 ; -> L_7a80
  78d4: s_buffer_load_dword s0, s[48:51], 0xd8
  78dc: v_mov_b32_e32 v18, -1
  78e0: s_waitcnt lgkmcnt(0)
  78e4: s_cmp_lg_u32 s0, 0
  78e8: s_cbranch_scc1 0x65                                  ; -> L_7a80
  78ec: s_buffer_load_dword s0, s[48:51], 92
  78f4: v_bfrev_b32_e32 v17, 1
  78f8: s_waitcnt lgkmcnt(0)
  78fc: s_cmp_lg_u32 s0, 0
  7900: s_cbranch_scc1 20                                    ; -> L_7954
  7904: s_buffer_load_dwordx4 s[0:3], s[48:51], 80
  790c: s_waitcnt lgkmcnt(0)
  7910: v_fma_f32 v17, s1, v37, s2
  7918: v_fma_f32 v23, s1, v4, s2
  7920: v_fma_f32 v18, s1, v5, s2
  7928: v_fma_f32 v20, s1, v38, s2
  7930: v_fmac_f32_e32 v17, s0, v16
  7934: v_fmac_f32_e32 v23, s0, v6
  7938: v_fmac_f32_e32 v18, s0, v7
  793c: v_fmac_f32_e32 v20, s0, v9
  7940: v_or_b32_e32 v17, v23, v17
  7944: v_or3_b32 v17, v17, v18, v20
  794c: v_and_b32_e32 v17, 0x80000000, v17                   ; 0x80000000=-0f
L_7954:
  7954: s_buffer_load_dword s0, s[48:51], 0x6c
  795c: s_waitcnt lgkmcnt(0)
  7960: s_cmp_eq_u32 s0, 0
  7964: s_cbranch_scc0 19                                    ; -> L_79b4
  7968: s_buffer_load_dwordx4 s[0:3], s[48:51], 96
  7970: s_waitcnt lgkmcnt(0)
  7974: v_fma_f32 v18, s1, v37, s2
  797c: v_fma_f32 v19, s1, v4, s2
  7984: v_fma_f32 v20, s1, v5, s2
  798c: v_fma_f32 v23, s1, v38, s2
  7994: v_fmac_f32_e32 v18, s0, v16
  7998: v_fmac_f32_e32 v19, s0, v6
  799c: v_fmac_f32_e32 v20, s0, v7
  79a0: v_fmac_f32_e32 v23, s0, v9
  79a4: v_or_b32_e32 v18, v19, v18
  79a8: v_or3_b32 v18, v18, v20, v23
  79b0: v_and_b32_e32 v17, v18, v17
L_79b4:
  79b4: s_buffer_load_dword s0, s[48:51], 0x7c
  79bc: s_waitcnt lgkmcnt(0)
  79c0: s_cmp_lg_u32 s0, 0
  79c4: s_cbranch_scc1 19                                    ; -> L_7a14
  79c8: s_buffer_load_dwordx4 s[0:3], s[48:51], 0x70
  79d0: s_waitcnt lgkmcnt(0)
  79d4: v_fma_f32 v18, s1, v37, s2
  79dc: v_fma_f32 v19, s1, v4, s2
  79e4: v_fma_f32 v20, s1, v5, s2
  79ec: v_fma_f32 v23, s1, v38, s2
  79f4: v_fmac_f32_e32 v18, s0, v16
  79f8: v_fmac_f32_e32 v19, s0, v6
  79fc: v_fmac_f32_e32 v20, s0, v7
  7a00: v_fmac_f32_e32 v23, s0, v9
  7a04: v_or_b32_e32 v18, v19, v18
  7a08: v_or3_b32 v18, v18, v20, v23
  7a10: v_and_b32_e32 v17, v18, v17
L_7a14:
  7a14: s_buffer_load_dword s0, s[48:51], 0x8c
  7a1c: s_waitcnt lgkmcnt(0)
  7a20: s_cmp_lg_u32 s0, 0
  7a24: s_cbranch_scc1 19                                    ; -> L_7a74
  7a28: s_buffer_load_dwordx4 s[0:3], s[48:51], 0x80
  7a30: s_waitcnt lgkmcnt(0)
  7a34: v_fma_f32 v18, s1, v37, s2
  7a3c: v_fma_f32 v19, s1, v4, s2
  7a44: v_fma_f32 v20, s1, v5, s2
  7a4c: v_fma_f32 v23, s1, v38, s2
  7a54: v_fmac_f32_e32 v18, s0, v16
  7a58: v_fmac_f32_e32 v19, s0, v6
  7a5c: v_fmac_f32_e32 v20, s0, v7
  7a60: v_fmac_f32_e32 v23, s0, v9
  7a64: v_or_b32_e32 v18, v19, v18
  7a68: v_or3_b32 v18, v18, v20, v23
  7a70: v_and_b32_e32 v17, v18, v17
L_7a74:
  7a74: v_cmp_ne_u32_e32 vcc_lo, 0, v17
  7a78: v_cndmask_b32_e64 v18, 0, -1, vcc_lo
L_7a80:
  7a80: s_mov_b32 exec_lo, s4
  7a84: v_cmpx_eq_u32_e32 -1, v18
  7a88: s_cbranch_execz 0x112                                ; -> L_7ed4
  7a8c: s_load_dwordx4 s[8:11], s[76:77], 0xe0
  7a94: s_load_dwordx4 s[4:7], s[76:77], 0x100
  7a9c: v_cmp_ne_u32_e32 vcc_lo, 0, v11
  7aa0: v_cmp_ne_u32_e64 s0, 0, v10
  7aa8: v_cmp_ne_u32_e64 s1, 0, v12
  7ab0: s_and_b32 s0, s0, vcc_lo
  7ab4: s_and_b32 s0, s1, s0
  7ab8: s_and_saveexec_b32 s0, s0
  7abc: s_cbranch_execz 0x7e                                 ; -> L_7cb8
  7ac0: v_mov_b32_e32 v10, 1
  7ac4: s_buffer_load_dword s1, s[48:51], 32
  7acc: s_waitcnt lgkmcnt(0)
  7ad0: buffer_atomic_add v10, off, s[4:7], 0 glc
  7ad8: s_waitcnt vmcnt(0)
  7adc: v_add_nc_u32_e32 v17, 1, v10
  7ae0: v_cmp_ge_u32_e32 vcc_lo, s1, v17
  7ae4: s_mov_b32 s1, exec_lo
  7ae8: v_cndmask_b32_e32 v10, 0x7ffffff, v10, vcc_lo
  7af0: v_cmp_ne_u32_e32 vcc_lo, 0x7ffffff, v10
  7af8: v_add_nc_u32_e32 v10, 1, v10
  7afc: v_cndmask_b32_e64 v17, 0, 1, vcc_lo
  7b04: buffer_atomic_add v17, off, s[4:7], 0 offset:4
  7b0c: v_cmpx_ne_u32_e32 0x7ffffff, v10
  7b14: s_cbranch_execz 0x68                                 ; -> L_7cb8
  7b18: v_sub_f32_e32 v17, v3, v14
  7b1c: v_sub_f32_e32 v35, v6, v16
  7b20: v_sub_f32_e32 v19, v9, v16
  7b24: v_sub_f32_e32 v24, v4, v37
  7b28: v_sub_f32_e32 v20, v38, v37
  7b2c: v_sub_f32_e32 v21, v0, v14
  7b30: v_mul_legacy_f32_e32 v22, v17, v35
  7b34: v_sub_f32_e32 v32, v38, v4
  7b38: v_mul_legacy_f32_e32 v30, v19, v24
  7b3c: v_sub_f32_e32 v43, v16, v9
  7b40: v_mul_legacy_f32_e32 v26, v20, v21
  7b44: v_fma_f32 v27, v19, v21, -v22
  7b4c: v_sub_f32_e32 v28, v37, v38
  7b50: v_fma_f32 v34, v20, v35, -v30
  7b58: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  7b60: v_fma_mixlo_f16 v20, v20, v35, -v30
  7b68: v_fma_f32 v18, v17, v24, -v26
  7b70: v_mul_legacy_f32_e32 v8, v38, v27
  7b74: v_sub_f32_e32 v29, v9, v6
  7b78: v_fma_mixlo_f16 v19, v19, v21, -v22
  7b80: v_fma_mixlo_f16 v17, v17, v24, -v26
  7b88: v_mul_legacy_f32_e32 v16, v24, v16
  7b8c: v_fmac_f32_e32 v8, v9, v18
  7b90: v_lshlrev_b32_e32 v20, 16, v20
  7b94: v_mul_legacy_f32_e32 v31, v32, v6
  7b98: v_cvt_f16_f32_sdwa v24, v24 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  7ba0: v_cvt_f16_f32_e64 v18, -v35
  7ba8: v_mul_legacy_f32_e32 v33, v28, v9
  7bac: v_cvt_f16_f32_sdwa v21, v28 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  7bb4: v_cvt_f16_f32_e64 v22, -v43
  7bbc: v_cvt_f16_f32_sdwa v25, v32 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  7bc4: v_cvt_f16_f32_e64 v27, -v29
  7bcc: v_fma_f32 v15, v35, v37, -v16
  7bd4: v_fma_f32 v16, v29, v4, -v31
  7bdc: v_or_b32_sdwa v31, v24, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  7be4: v_min3_f32 v24, v3, v14, v0
  7bec: v_subrev_f32_e32 v23, s85, v2
  7bf0: v_fma_f32 v39, -v3, v34, -v8
  7bf8: v_lshlrev_b32_e32 v17, 16, v17
  7bfc: v_lshlrev_b32_e32 v19, 16, v19
  7c00: v_or_b32_e32 v20, 0xbc00, v20
  7c08: v_max3_f32 v14, v3, v14, v0
  7c10: v_fma_f32 v33, v43, v38, -v33
  7c18: v_or_b32_sdwa v21, v21, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  7c20: v_or_b32_sdwa v27, v25, v27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  7c28: buffer_store_dword v17, v10, s[8:11], 0 idxen
  7c30: buffer_store_dword v19, v10, s[8:11], 0 idxen offset:4
  7c38: buffer_store_dword v20, v10, s[8:11], 0 idxen offset:8
  7c40: buffer_store_dword v39, v10, s[8:11], 0 idxen offset:12
  7c48: buffer_store_dword v23, v10, s[8:11], 0 idxen offset:16
  7c50: v_add_f32_e32 v17, 0x43960000, v24                   ; 0x43960000=300f
  7c58: v_add_f32_e32 v14, 0x43960000, v14                   ; 0x43960000=300f
  7c60: v_add_f32_e32 v19, 0x43960000, v23                   ; 0x43960000=300f
  7c68: buffer_store_dword v21, v10, s[8:11], 0 idxen offset:20
  7c70: buffer_store_dword v33, v10, s[8:11], 0 idxen offset:24
  7c78: buffer_store_dword v31, v10, s[8:11], 0 idxen offset:28
  7c80: buffer_store_dword v15, v10, s[8:11], 0 idxen offset:32
  7c88: buffer_store_dword v27, v10, s[8:11], 0 idxen offset:36
  7c90: buffer_store_dword v16, v10, s[8:11], 0 idxen offset:40
  7c98: buffer_atomic_umin v17, off, s[4:7], 0 offset:8
  7ca0: buffer_atomic_umax v14, off, s[4:7], 0 offset:12
  7ca8: buffer_atomic_umin v19, off, s[4:7], 0 offset:16
  7cb0: buffer_atomic_umax v19, off, s[4:7], 0 offset:20
L_7cb8:
  7cb8: s_mov_b32 exec_lo, s0
  7cbc: v_cmp_ne_u32_e32 vcc_lo, 0, v12
  7cc0: v_cmp_ne_u32_e64 s0, 0, v13
  7cc8: v_cmp_ne_u32_e64 s1, 0, v11
  7cd0: s_and_b32 s0, vcc_lo, s0
  7cd4: s_and_b32 s0, s0, s1
  7cd8: s_and_saveexec_b32 s0, s0
  7cdc: s_cbranch_execz 0x7d                                 ; -> L_7ed4
  7ce0: v_mov_b32_e32 v10, 1
  7ce4: s_buffer_load_dword s0, s[48:51], 32
  7cec: s_waitcnt lgkmcnt(0)
  7cf0: buffer_atomic_add v10, off, s[4:7], 0 glc
  7cf8: s_waitcnt vmcnt(0)
  7cfc: v_add_nc_u32_e32 v11, 1, v10
  7d00: v_cmp_ge_u32_e32 vcc_lo, s0, v11
  7d04: v_cndmask_b32_e32 v10, 0x7ffffff, v10, vcc_lo
  7d0c: v_cmp_ne_u32_e32 vcc_lo, 0x7ffffff, v10
  7d14: v_add_nc_u32_e32 v10, 1, v10
  7d18: v_cndmask_b32_e64 v11, 0, 1, vcc_lo
  7d20: buffer_atomic_add v11, off, s[4:7], 0 offset:4
  7d28: v_cmpx_ne_u32_e32 0x7ffffff, v10
  7d30: s_cbranch_execz 0x68                                 ; -> L_7ed4
  7d34: v_sub_f32_e32 v25, v0, v1
  7d38: v_sub_f32_e32 v12, v9, v7
  7d3c: v_sub_f32_e32 v13, v6, v7
  7d40: v_sub_f32_e32 v14, v4, v5
  7d44: v_sub_f32_e32 v15, v3, v1
  7d48: v_sub_f32_e32 v30, v38, v5
  7d4c: v_mul_legacy_f32_e32 v16, v12, v25
  7d50: v_sub_f32_e32 v35, v4, v38
  7d54: v_sub_f32_e32 v39, v7, v6
  7d58: v_mul_legacy_f32_e32 v19, v15, v14
  7d5c: v_mul_legacy_f32_e32 v23, v30, v13
  7d60: v_fma_f32 v27, v15, v13, -v16
  7d68: v_mul_legacy_f32_e32 v7, v30, v7
  7d6c: v_sub_f32_e32 v21, v5, v4
  7d70: v_fma_f32 v31, v30, v25, -v19
  7d78: v_sub_f32_e32 v47, v6, v9
  7d7c: v_mul_legacy_f32_e32 v17, v4, v27
  7d80: v_mul_legacy_f32_e32 v29, v35, v9
  7d84: v_fma_f32 v27, v12, v14, -v23
  7d8c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  7d94: v_fma_mixlo_f16 v11, v12, v14, -v23
  7d9c: v_fma_mixlo_f16 v9, v30, v25, -v19
  7da4: v_fmac_f32_e32 v17, v6, v31
  7da8: v_fma_mixlo_f16 v8, v15, v13, -v16
  7db0: v_fma_f32 v5, v12, v5, -v7
  7db8: v_cvt_f16_f32_sdwa v15, v30 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  7dc0: v_cvt_f16_f32_e64 v12, -v12
  7dc8: v_mul_legacy_f32_e32 v26, v21, v6
  7dcc: v_fma_f32 v19, -v0, v27, -v17
  7dd4: v_lshlrev_b32_e32 v7, 16, v9
  7dd8: v_lshlrev_b32_e32 v9, 16, v11
  7ddc: v_cvt_f16_f32_sdwa v11, v21 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  7de4: v_cvt_f16_f32_e64 v13, -v39
  7dec: v_cvt_f16_f32_sdwa v16, v35 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  7df4: v_cvt_f16_f32_e64 v17, -v47
  7dfc: v_or_b32_sdwa v12, v15, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  7e04: v_min3_f32 v15, v0, v1, v3
  7e0c: v_max3_f32 v0, v0, v1, v3
  7e14: v_subrev_f32_e32 v43, s85, v2
  7e18: v_lshlrev_b32_e32 v8, 16, v8
  7e1c: v_or_b32_sdwa v11, v11, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  7e24: v_fma_f32 v4, v39, v4, -v26
  7e2c: v_fma_f32 v23, v47, v38, -v29
  7e34: v_or_b32_e32 v9, 0xbc00, v9
  7e3c: v_or_b32_sdwa v13, v16, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  7e44: v_add_f32_e32 v1, 0x43960000, v15                    ; 0x43960000=300f
  7e4c: v_add_f32_e32 v0, 0x43960000, v0                     ; 0x43960000=300f
  7e54: v_add_f32_e32 v2, 0x43960000, v43                    ; 0x43960000=300f
  7e5c: buffer_store_dword v7, v10, s[8:11], 0 idxen
  7e64: buffer_store_dword v8, v10, s[8:11], 0 idxen offset:4
  7e6c: buffer_store_dword v9, v10, s[8:11], 0 idxen offset:8
  7e74: buffer_store_dword v19, v10, s[8:11], 0 idxen offset:12
  7e7c: buffer_store_dword v11, v10, s[8:11], 0 idxen offset:20
  7e84: buffer_store_dword v4, v10, s[8:11], 0 idxen offset:24
  7e8c: buffer_store_dword v12, v10, s[8:11], 0 idxen offset:28
  7e94: buffer_store_dword v5, v10, s[8:11], 0 idxen offset:32
  7e9c: buffer_store_dword v43, v10, s[8:11], 0 idxen offset:16
  7ea4: buffer_store_dword v13, v10, s[8:11], 0 idxen offset:36
  7eac: buffer_store_dword v23, v10, s[8:11], 0 idxen offset:40
  7eb4: buffer_atomic_umin v1, off, s[4:7], 0 offset:8
  7ebc: buffer_atomic_umax v0, off, s[4:7], 0 offset:12
  7ec4: buffer_atomic_umin v2, off, s[4:7], 0 offset:16
  7ecc: buffer_atomic_umax v2, off, s[4:7], 0 offset:20
L_7ed4:
  7ed4: s_endpgm
L_7ed8:
  7ed8: s_branch -7375                                       ; -> L_0ba0
  7edc: s_nop 0
L_7ee0:
  7ee0: s_branch -7291                                       ; -> L_0cf8
  7ee4: s_nop 0
L_7ee8:
  7ee8: s_branch -7207                                       ; -> L_0e50
  7eec: s_endpgm
  7ef0: s_endpgm

; === EMBEDDED CONSTANT POOL (28 bytes / 7 dwords) ===
;   +0000: 0x3f800000 0x3f800000 0x00000000 0x00000000  | f32:          1          1          0          0
;   +0010: 0x3f800000 0x3f800000 0x00000000             | f32:          1          1          0
