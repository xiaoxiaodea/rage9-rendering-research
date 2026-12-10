; ============================================================================
; SHADER: indirect_light_probes:CS_Primary_Shade_e186f854_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x17600 (95384B, header) | INSNS: 17365 | BAD: 0 | CONST_POOL: 32B
; ----------------------------------------------------------------------------
; USED RESOURCES (75 entries):
;   sampler root=immediate_sampler slot=17 sgpr=s0  tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   sampler root=immediate_sampler slot=21 sgpr=s0  tbl_off=0x000 (  0) reg= 20 stride=0 dw=4
;   sampler root=immediate_sampler slot= 4 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   sampler root=immediate_sampler slot=12 sgpr=s0  tbl_off=0x000 (  0) reg= 15 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg= 12 stride=0 dw=4
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 8 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 22 stride=136 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=353 stride=92 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg=125 stride=56 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x060 ( 96) reg=249 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x070 (112) reg=354 stride=20 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x088 (136) reg= 92 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a0 (160) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg=142 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d0 (208) reg= 23 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d8 (216) reg= 55 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg= 44 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x108 (264) reg=141 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x120 (288) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x128 (296) reg=123 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg=153 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x148 (328) reg= 36 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x160 (352) reg=111 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x168 (360) reg=198 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x170 (368) reg=279 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x178 (376) reg=109 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x188 (392) reg= 35 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x190 (400) reg=283 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x198 (408) reg=265 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg= 34 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a8 (424) reg=199 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b0 (432) reg= 63 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1c8 (456) reg=200 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d8 (472) reg= 66 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1e0 (480) reg= 79 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1f8 (504) reg=248 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x208 (520) reg=127 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x210 (528) reg=110 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x218 (536) reg= 33 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x220 (544) reg=259 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x228 (552) reg=138 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x230 (560) reg=284 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x238 (568) reg=261 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x240 (576) reg= 74 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x258 (600) reg= 62 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x280 (640) reg=154 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x290 (656) reg=262 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x298 (664) reg= 24 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2a8 (680) reg=112 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2d0 (720) reg=260 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x2e0 (736) reg= 10 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x2e8 (744) reg= 12 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg= 11 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x300 (768) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=339 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 90 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=370 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=371 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=344 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 45 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 36 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg= 31 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg= 19 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg=  3 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=347 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=143 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=327 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=353 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=134 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=126 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=339 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=342 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=90 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=341 tbl_off=0x030
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s88, exec_lo
  0008: s_wqm_b32 exec_lo, exec_lo
  000c: s_mov_b32 s72, s5
  0010: s_mov_b32 s5, 0
  0014: s_mov_b32 s73, 0
  0018: s_mov_b32 s2, s7
  001c: s_load_dwordx8 s[8:15], s[72:73], 0x120
  0024: s_load_dwordx4 s[16:19], s[4:5], 0x280
  002c: s_load_dwordx4 s[24:27], s[4:5], 0x4a0
  0034: s_load_dwordx4 s[32:35], s[72:73], null
  003c: s_load_dwordx4 s[20:23], s[72:73], 0x100
  0044: s_load_dwordx4 s[36:39], s[72:73], 0x200
  004c: s_load_dwordx4 s[28:31], s[72:73], 0x220
  0054: s_mov_b32 s41, 0xc083c5
  005c: s_mov_b32 s7, 0
  0060: s_waitcnt lgkmcnt(0)
  0064: s_buffer_load_dwordx2 s[0:1], s[16:19], 0x408
  006c: s_buffer_load_dword s40, s[16:19], 0x588
  0074: s_buffer_load_dwordx4 s[48:51], s[36:39], 0xc0
  007c: s_buffer_load_dwordx4 s[28:31], s[28:31], 8
  0084: s_waitcnt lgkmcnt(0)
  0088: v_cvt_f32_u32_e32 v5, s1
  008c: s_mul_i32 s31, s40, s40
  0090: s_mul_i32 s3, s1, s0
  0094: s_lshr_b32 s38, s31, 5
  0098: v_cvt_f32_u32_e32 v4, s3
  009c: v_cvt_f32_u32_e32 v6, s38
  00a0: v_rcp_iflag_f32_e32 v8, v5
  00a4: v_cvt_f32_u32_e32 v7, s0
  00a8: s_sub_i32 s39, 0, s38
  00ac: v_rcp_iflag_f32_e32 v4, v4
  00b0: v_rcp_iflag_f32_e32 v5, v6
  00b4: v_cvt_f32_u32_e32 v6, s40
  00b8: v_rcp_iflag_f32_e32 v9, v7
  00bc: v_rcp_iflag_f32_e32 v10, v6
  00c0: v_mul_legacy_f32_e32 v6, 0x4f7ffffe, v8
  00c8: v_mul_legacy_f32_e32 v4, 0x4f7ffffe, v4
  00d0: v_mul_legacy_f32_e32 v5, 0x4f7ffffe, v5
  00d8: v_mul_legacy_f32_e32 v7, 0x4f7ffffe, v9
  00e0: v_cvt_u32_f32_e32 v6, v6
  00e4: v_cvt_u32_f32_e32 v4, v4
  00e8: v_cvt_u32_f32_e32 v5, v5
  00ec: v_readfirstlane_b32 s36, v6
  00f0: v_readfirstlane_b32 s37, v4
  00f4: v_readfirstlane_b32 s42, v5
  00f8: v_cvt_u32_f32_e32 v4, v7
  00fc: s_mul_i32 s39, s39, s42
  0100: v_readfirstlane_b32 s31, v4
  0104: s_mul_hi_u32 s39, s42, s39
  0108: s_add_i32 s42, s42, s39
  010c: s_mul_hi_u32 s39, s2, s42
  0110: s_mul_i32 s43, s39, s38
  0114: s_add_i32 s42, s39, 1
  0118: s_sub_i32 s2, s2, s43
  011c: s_cmp_le_u32 s38, s2
  0120: s_cselect_b32 s39, s42, s39
  0124: s_sub_i32 s42, s2, s38
  0128: s_cmp_le_u32 s38, s2
  012c: s_cselect_b32 s2, s42, s2
  0130: s_add_i32 s42, s39, 1
  0134: s_cmp_le_u32 s38, s2
  0138: s_cselect_b32 s42, s42, s39
  013c: s_sub_i32 s39, s2, s38
  0140: v_mov_b32_e32 v4, s42
  0144: s_cmp_le_u32 s38, s2
  0148: s_cselect_b32 s38, s39, s2
  014c: s_lshr_b32 s46, s40, 3
  0150: buffer_load_format_xy v[6:7], v4, s[32:35], 0 idxen
  0158: v_cvt_f32_u32_e32 v4, s46
  015c: s_sub_i32 s32, 0, s46
  0160: v_rcp_iflag_f32_e32 v4, v4
  0164: v_mul_legacy_f32_e32 v4, 0x4f7ffffe, v4
  016c: v_cvt_u32_f32_e32 v4, v4
  0170: v_readfirstlane_b32 s33, v4
  0174: s_mul_i32 s32, s32, s33
  0178: s_mul_hi_u32 s32, s33, s32
  017c: s_add_i32 s33, s33, s32
  0180: s_mul_hi_u32 s32, s38, s33
  0184: s_mul_i32 s33, s32, s46
  0188: s_sub_i32 s34, s38, s33
  018c: s_sub_i32 s33, s34, s46
  0190: s_cmp_le_u32 s46, s34
  0194: s_cselect_b32 s33, s33, s34
  0198: s_sub_i32 s35, s33, s46
  019c: s_cmp_le_u32 s46, s33
  01a0: s_cselect_b32 s38, s35, s33
  01a4: s_add_i32 s35, s32, 1
  01a8: s_cmp_le_u32 s46, s34
  01ac: v_lshl_add_u32 v4, s38, 3, v0
  01b4: s_cselect_b32 s32, s35, s32
  01b8: s_add_i32 s34, s32, 1
  01bc: s_cmp_le_u32 s46, s33
  01c0: v_mul_lo_u32 v11, s40, v4
  01c8: s_cselect_b32 s2, s34, s32
  01cc: v_cvt_f32_u32_e32 v12, v4
  01d0: v_lshl_add_u32 v5, s2, 2, v1
  01d8: v_add_f32_e32 v12, 0.5, v12
  01dc: v_add_nc_u32_e32 v11, v11, v5
  01e0: v_cvt_f32_u32_e32 v13, v5
  01e4: v_mad_u32_u24 v11, v11, s41, 0x3c6ef35f              ; 0x3c6ef35f=0.01458439f
  01f0: v_add_f32_e32 v13, 0.5, v13
  01f4: s_waitcnt vmcnt(0)
  01f8: v_readfirstlane_b32 s32, v6
  01fc: v_readfirstlane_b32 s51, v7
  0200: s_lshr_b32 s2, s32, 29
  0204: s_and_b32 s32, s32, 0xfffffff
  020c: s_mul_i32 s30, s2, s30
  0210: s_add_i32 s30, s30, s32
  0214: v_mov_b32_e32 v6, s30
  0218: buffer_load_format_x v6, v6, s[24:27], 0 idxen
  0220: s_waitcnt vmcnt(0)
  0224: v_readfirstlane_b32 s24, v6
  0228: s_bfe_u32 s89, s24, 0xc0011
  0230: s_cmp_lg_u32 s89, 0
  0234: s_cselect_b32 s95, exec_lo, 0
  0238: s_sub_i32 s24, 0, s3
  023c: s_mul_i32 s24, s24, s37
  0240: s_mul_hi_u32 s24, s37, s24
  0244: s_add_i32 s37, s37, s24
  0248: s_mul_hi_u32 s24, s32, s37
  024c: s_mul_i32 s25, s24, s3
  0250: s_add_i32 s26, s24, 1
  0254: s_sub_i32 s25, s32, s25
  0258: s_cmp_le_u32 s3, s25
  025c: s_cselect_b32 s24, s26, s24
  0260: s_sub_i32 s26, s25, s3
  0264: s_cmp_le_u32 s3, s25
  0268: s_cselect_b32 s26, s26, s25
  026c: s_add_i32 s25, s24, 1
  0270: s_cmp_le_u32 s3, s26
  0274: s_cselect_b32 s24, s25, s24
  0278: s_sub_i32 s3, 0, s1
  027c: v_cvt_f32_u32_e32 v6, s24
  0280: s_mul_i32 s3, s3, s36
  0284: s_mul_hi_u32 s3, s36, s3
  0288: s_add_i32 s36, s36, s3
  028c: v_add_f32_e32 v6, 0.5, v6
  0290: s_mul_hi_u32 s24, s32, s36
  0294: s_mul_i32 s3, s24, s1
  0298: s_add_i32 s25, s24, 1
  029c: s_sub_i32 s3, s32, s3
  02a0: v_mul_legacy_f32_e32 v6, v6, v9
  02a4: s_cmp_le_u32 s1, s3
  02a8: s_cselect_b32 s24, s25, s24
  02ac: s_sub_i32 s25, s3, s1
  02b0: s_cmp_le_u32 s1, s3
  02b4: v_fma_f32 v6, v6, 2.0, -1.0
  02bc: s_cselect_b32 s3, s25, s3
  02c0: s_add_i32 s25, s24, 1
  02c4: s_cmp_le_u32 s1, s3
  02c8: s_cselect_b32 s24, s25, s24
  02cc: s_sub_i32 s25, 0, s0
  02d0: s_mul_i32 s25, s25, s31
  02d4: s_mul_hi_u32 s25, s31, s25
  02d8: s_add_i32 s31, s31, s25
  02dc: s_mul_hi_u32 s25, s24, s31
  02e0: s_mul_i32 s25, s25, s0
  02e4: s_sub_i32 s24, s24, s25
  02e8: s_sub_i32 s25, s24, s0
  02ec: s_cmp_le_u32 s0, s24
  02f0: s_cselect_b32 s24, s25, s24
  02f4: s_sub_i32 s25, s24, s0
  02f8: s_cmp_le_u32 s0, s24
  02fc: s_cselect_b32 s24, s25, s24
  0300: s_sub_i32 s0, s3, s1
  0304: s_cmp_le_u32 s1, s3
  0308: v_cvt_f32_u32_e32 v7, s24
  030c: s_cselect_b32 s1, s0, s3
  0310: s_lshl_b32 s0, s2, 4
  0314: v_cvt_f32_u32_e32 v14, s1
  0318: s_add_i32 s30, s0, 0x410
  0320: s_add_i32 s24, s0, 0x46c
  0328: s_buffer_load_dwordx4 s[0:3], s[16:19], s30
  0330: v_add_f32_e32 v7, 0.5, v7
  0334: s_buffer_load_dword s24, s[16:19], s24
  033c: v_add_f32_e32 v14, 0.5, v14
  0340: s_bfe_u32 s25, s41, 0x180000
  0348: v_mul_legacy_f32_e32 v7, v7, v9
  034c: v_mul_legacy_f32_e32 v8, v14, v8
  0350: v_fma_f32 v7, v7, 2.0, -1.0
  0358: v_fma_f32 v8, v8, 2.0, -1.0
  0360: s_waitcnt lgkmcnt(0)
  0364: v_fma_f32 v26, s3, v6, s0
  036c: v_fma_f32 v27, s3, v7, s1
  0374: v_fma_f32 v25, s24, v8, s2
  037c: v_add_f32_e32 v6, 0xbe800000, v26                    ; 0xbe800000=-0.25f
  0384: v_add_f32_e32 v7, 0xbe800000, v27                    ; 0xbe800000=-0.25f
  038c: v_add_f32_e32 v8, 0xbe800000, v25                    ; 0xbe800000=-0.25f
  0394: v_subrev_f32_e32 v6, s48, v6
  0398: v_subrev_f32_e32 v7, s49, v7
  039c: v_subrev_f32_e32 v8, s50, v8
  03a0: v_floor_f32_e32 v6, v6
  03a4: v_floor_f32_e32 v7, v7
  03a8: v_floor_f32_e32 v8, v8
  03ac: v_readfirstlane_b32 s1, v6
  03b0: v_readfirstlane_b32 s2, v7
  03b4: v_readfirstlane_b32 s0, v8
  03b8: s_bfe_u32 s1, s1, 0x180000
  03c0: s_bfe_u32 s2, s2, 0x180000
  03c8: s_mul_i32 s1, s1, s25
  03cc: s_mul_i32 s3, s2, s25
  03d0: s_add_u32 s2, 0x3c6ef35f, s1                         ; 0x3c6ef35f=0.01458439f
  03d8: s_add_u32 s1, 0x3c6ef35f, s3                         ; 0x3c6ef35f=0.01458439f
  03e0: s_bfe_u32 s0, s0, 0x180000
  03e8: v_mad_u32_u24 v6, s1, v11, s2
  03f0: s_mul_i32 s0, s0, s25
  03f4: s_add_u32 s0, 0x3c6ef35f, s0                         ; 0x3c6ef35f=0.01458439f
  03fc: v_mad_u32_u24 v16, v6, s0, s1
  0404: v_lshrrev_b32_e32 v8, 12, v6
  0408: v_mad_u32_u24 v9, v6, v16, s0
  0410: v_lshrrev_b32_e32 v14, 12, v16
  0414: v_xor_b32_e32 v6, v8, v6
  0418: s_mov_b32 s0, exec_lo
  041c: v_mad_u32_u24 v8, v16, v9, v11
  0424: v_xor_b32_e32 v7, v14, v16
  0428: v_lshrrev_b32_e32 v11, 12, v9
  042c: v_lshrrev_b32_e32 v14, 12, v8
  0430: v_xor_b32_e32 v9, v11, v9
  0434: v_xor_b32_e32 v8, v14, v8
  0438: v_mad_u32_u24 v6, v7, v8, v6
  0440: v_mad_u32_u24 v7, v6, v9, v7
  0448: v_and_b32_e32 v6, 0xffffff, v6
  0450: v_and_b32_e32 v7, 0xffffff, v7
  0458: v_cvt_f32_u32_e32 v6, v6
  045c: v_cvt_f32_u32_e32 v7, v7
  0460: v_fma_f32 v6, 0x33800000, v6, -0.5                   ; 0x33800000=f16(0,0.23438)
  046c: v_fma_f32 v7, 0x33800000, v7, -0.5                   ; 0x33800000=f16(0,0.23438)
  0478: v_fmac_f32_e32 v12, s28, v6
  047c: v_fmac_f32_e32 v13, s28, v7
  0480: v_mul_legacy_f32_e32 v6, v12, v10
  0484: v_mov_b32_e32 v12, 0
  0488: v_mul_legacy_f32_e32 v7, v13, v10
  048c: v_fma_f32 v9, v6, 2.0, -1.0
  0494: v_fma_f32 v10, v7, 2.0, -1.0
  049c: v_sub_f32_e64 v7, 1.0, |v9|
  04a4: v_and_b32_e32 v6, 0x7fffffff, v9
  04ac: v_sub_f32_e64 v8, v7, |v10|
  04b4: v_and_b32_e32 v7, 0x7fffffff, v10
  04bc: v_sub_f32_e64 v11, 1.0, |v8|
  04c4: v_cmpx_lg_f32_e32 0, v11
  04c8: v_rcp_f32_e32 v12, v11
  04cc: v_sub_f32_e32 v6, v7, v6
  04d0: v_fma_f32 v6, v6, v12, 1.0
  04d8: v_mul_legacy_f32_e32 v12, 0x3f490fdb, v6             ; 0x3f490fdb=0.7853982f
  04e0: s_mov_b32 exec_lo, s0
  04e4: v_mul_lo_u32 v6, s40, v5
  04ec: s_mul_i32 s0, s40, s51
  04f0: s_lshr_b32 s90, s51, 7
  04f4: s_mul_i32 s0, s0, s40
  04f8: s_and_b32 s91, s51, 0x7f
  0500: v_fma_f32 v21, -v11, v11, 1.0
  0508: v_cmp_gt_f32_e32 vcc_lo, 0, v10
  050c: v_add3_u32 v6, s0, v4, v6
  0514: s_add_i32 s0, s40, 2
  0518: v_and_b32_e32 v10, 0x7fffffff, v21
  0520: s_mul_i32 s1, s0, s91
  0524: s_mul_i32 s0, s0, s90
  0528: v_lshlrev_b32_e32 v7, 1, v6
  052c: v_add3_u32 v17, v5, s0, 1
  0534: v_add3_u32 v16, v4, s1, 1
  053c: v_cmp_gt_f32_e64 s0, 0, v9
  0544: v_lshl_add_u32 v6, v6, 2, v7
  054c: v_or_b32_e32 v13, 1, v6
  0550: v_add_nc_u32_e32 v14, 2, v6
  0554: buffer_load_format_x v7, v6, s[20:23], 0 idxen
  055c: v_add_nc_u32_e32 v15, 3, v6
  0560: v_add_nc_u32_e32 v19, 5, v6
  0564: buffer_load_format_x v13, v13, s[20:23], 0 idxen
  056c: buffer_load_format_x v14, v14, s[20:23], 0 idxen
  0574: v_add_nc_u32_e32 v6, 4, v6
  0578: buffer_load_format_x v18, v15, s[20:23], 0 idxen
  0580: image_load v15, v[16:17], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0588: buffer_load_format_x v16, v6, s[20:23], 0 idxen
  0590: buffer_load_format_x v6, v19, s[20:23], 0 idxen
  0598: v_mul_legacy_f32_e32 v17, 0.15915494, v12
  059c: s_mov_b32 s12, exec_lo
  05a0: v_trunc_f32_e32 v17, v17
  05a4: v_fma_f32 v12, v12, 0.15915494, -v17
  05ac: v_fma_f32 v17, -v11, v11, 2.0
  05b4: v_sin_f32_e32 v19, v12
  05b8: v_cos_f32_e32 v12, v12
  05bc: v_sqrt_f32_e32 v20, v17
  05c0: v_and_b32_e32 v30, 0x7fffffff, v19
  05c8: v_and_b32_e32 v22, 0x7fffffff, v12
  05d0: v_mul_legacy_f32_e32 v11, v20, v11
  05d4: v_cndmask_b32_e64 v20, v22, -|v12|, s0
  05dc: s_waitcnt vmcnt(5)
  05e0: v_lshl_or_b32 v17, v13, 8, v7
  05e8: v_cndmask_b32_e64 v13, v30, -|v19|, vcc_lo
  05f0: v_cmp_gt_f32_e32 vcc_lo, 0, v8
  05f4: v_and_b32_e32 v19, 1, v7
  05f8: s_waitcnt vmcnt(4)
  05fc: v_lshl_or_b32 v9, v14, 16, v17
  0604: v_mul_legacy_f32_e32 v13, v13, v11
  0608: v_cndmask_b32_e64 v12, v10, -|v21|, vcc_lo
  0610: v_mul_legacy_f32_e32 v14, v20, v11
  0614: s_waitcnt vmcnt(3)
  0618: v_lshl_or_b32 v8, v18, 24, v9
  0620: v_cmpx_eq_u32_e32 0, v19
  0624: s_cbranch_execz 64                                   ; -> L_0728
  0628: v_bfe_u32 v9, v9, 16, 5
  0630: v_bfe_u32 v10, v8, 21, 5
  0638: v_bfe_u32 v11, v8, 26, 5
  0640: v_bfe_u32 v19, v7, 1, 1
  0648: v_bfe_u32 v33, v7, 2, 1
  0650: v_cvt_f32_ubyte0_e32 v9, v9
  0654: v_cvt_f32_ubyte0_e32 v10, v10
  0658: v_cvt_f32_ubyte0_e32 v11, v11
  065c: v_mul_legacy_f32_e32 v30, 0x3d042108, v9             ; 0x3d042108=0.03225806f
  0664: v_bfe_u32 v9, v17, 11, 5
  066c: v_mul_legacy_f32_e32 v29, 0x3d042108, v10            ; 0x3d042108=0.03225806f
  0674: v_bfe_u32 v10, v17, 6, 5
  067c: v_mul_legacy_f32_e32 v28, 0x3d042108, v11            ; 0x3d042108=0.03225806f
  0684: v_cvt_f32_ubyte0_e32 v9, v9
  0688: v_cvt_f32_ubyte0_e32 v10, v10
  068c: v_fma_f32 v9, 0x3d842108, v9, -1.0                   ; 0x3d842108=0.06451613f
  0698: v_fma_f32 v10, 0x3d842108, v10, -1.0                 ; 0x3d842108=0.06451613f
  06a4: v_sub_f32_e64 v11, 1.0, |v9|
  06ac: v_cmp_le_f32_e32 vcc_lo, 0, v9
  06b0: v_cmp_le_f32_e64 s0, 0, v10
  06b8: v_sub_f32_e64 v11, v11, |v10|
  06c0: v_max_f32_e64 v17, -v11, -v11 clamp
  06c8: v_cndmask_b32_e64 v18, v17, -v17, vcc_lo
  06d0: v_cndmask_b32_e64 v17, v17, -v17, s0
  06d8: v_cmp_gt_i32_e32 vcc_lo, 0, v8
  06dc: v_add_f32_e32 v9, v18, v9
  06e0: v_add_f32_e32 v10, v17, v10
  06e4: v_mul_legacy_f32_e32 v18, v10, v10
  06e8: v_fmac_f32_e32 v18, v9, v9
  06ec: v_fmac_f32_e32 v18, v11, v11
  06f0: v_rsq_f32_e32 v20, v18
  06f4: v_mul_legacy_f32_e32 v39, v9, v20
  06f8: v_bfe_u32 v9, v7, 3, 3
  0700: v_mov_b32_e32 v7, 0
  0704: v_mul_legacy_f32_e32 v37, v20, v11
  0708: v_mul_legacy_f32_e32 v38, v10, v20
  070c: v_cndmask_b32_e64 v11, 0, -1, vcc_lo
  0714: v_cvt_f32_ubyte0_e32 v9, v9
  0718: v_mov_b32_e32 v8, v7
  071c: v_mul_legacy_f32_e32 v46, 0x3e124925, v9             ; 0x3e124925=0.1428571f
  0724: v_mov_b32_e32 v9, v7
L_0728:
  0728: s_andn2_b32 exec_lo, s12, exec_lo
  072c: s_cbranch_execz 47                                   ; -> L_07ec
  0730: s_load_dwordx4 s[0:3], s[4:5], 0x220
  0738: s_load_dwordx4 s[8:11], s[4:5], 0x280
  0740: v_lshrrev_b32_e32 v7, 17, v8
  0744: v_lshrrev_b32_e32 v8, 7, v9
  0748: v_lshlrev_b32_e32 v9, 3, v17
  074c: v_mov_b32_e32 v28, 0
  0750: v_mov_b32_e32 v33, 0
  0754: v_and_b32_e32 v7, 0x7fe0, v7
  075c: v_and_b32_e32 v8, 0x7fe0, v8
  0764: v_and_b32_e32 v9, 0x7fe0, v9
  076c: v_mov_b32_e32 v19, 0
  0770: v_mov_b32_e32 v29, v28
  0774: v_mov_b32_e32 v30, v28
  0778: v_mov_b32_e32 v37, v28
  077c: v_mov_b32_e32 v38, v28
  0780: v_mov_b32_e32 v39, v28
  0784: v_mov_b32_e32 v46, v28
  0788: s_waitcnt lgkmcnt(0)
  078c: s_buffer_load_dword s1, s[0:3], 8
  0794: s_buffer_load_dword s0, s[8:11], 0x724
  079c: s_waitcnt lgkmcnt(0)
  07a0: v_fma_mix_f32 v7, s1, v7, 0 op_sel_hi:[0,1,0]
  07a8: v_fma_mix_f32 v10, s1, v8, 0 op_sel_hi:[0,1,0]
  07b0: v_fma_mix_f32 v11, s1, v9, 0 op_sel_hi:[0,1,0]
  07b8: v_mul_legacy_f32_e32 v8, s0, v7
  07bc: v_mul_legacy_f32_e32 v9, s0, v10
  07c0: v_mul_legacy_f32_e32 v7, s0, v11
  07c4: v_cmp_lg_f32_e32 vcc_lo, 0, v8
  07c8: s_mov_b32 null, 0
  07cc: v_cmp_lg_f32_e64 s0, 0, v9
  07d4: v_cmp_lg_f32_e64 s1, 0, v7
  07dc: s_or_b32 s0, vcc_lo, s0
  07e0: s_or_b32 s0, s1, s0
  07e4: v_cndmask_b32_e64 v11, 0, -1, s0
L_07ec:
  07ec: s_mov_b32 exec_lo, s12
  07f0: s_waitcnt vmcnt(1)
  07f4: v_and_b32_e32 v17, 63, v16
  07f8: s_waitcnt vmcnt(0)
  07fc: v_lshlrev_b32_e32 v10, 6, v6
  0800: v_lshrrev_b32_e32 v16, 6, v16
  0804: v_mov_b32_e32 v22, 0
  0808: v_max_f32_e32 v18, 0, v15
  080c: s_mov_b32 s92, exec_lo
  0810: v_and_or_b32 v10, v10, 0x1fc0, v17
  081c: v_and_b32_e32 v16, 1, v16
  0820: v_mov_b32_e32 v23, v22
  0824: v_mov_b32_e32 v24, v22
  0828: v_cmp_ne_u32_e64 s1, 0x1ffd, v10
  0834: v_cmp_ne_u32_e64 s2, 0, v10
  083c: v_cmp_eq_u32_e64 s8, 1, v16
  0844: s_and_b32 s28, s2, s1
  0848: v_cndmask_b32_e64 v31, 0, 1.0, s28
  0850: v_cmpx_eq_u32_e32 -1, v11
  0854: s_cbranch_execz 0x5a8a                               ; -> L_17280
  0858: s_load_dwordx4 s[12:15], s[72:73], 96
  0860: v_mov_b32_e32 v15, s51
  0864: s_waitcnt lgkmcnt(0)
  0868: buffer_load_format_x v15, v15, s[12:15], 0 idxen
  0870: s_waitcnt vmcnt(0)
  0874: v_cvt_f32_f16_e32 v15, v15
  0878: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v15             ; 0xc47a0000=-1000f
  0880: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0884: s_cbranch_vccnz 7                                    ; -> L_08a4
  0888: s_load_dwordx4 s[12:15], s[72:73], 0x220
  0890: s_waitcnt lgkmcnt(0)
  0894: s_buffer_load_dword s0, s[12:15], 0x13c
  089c: s_waitcnt lgkmcnt(0)
  08a0: v_mov_b32_e32 v15, s0
L_08a4:
  08a4: s_buffer_load_dword s97, s[16:19], 0x7ec
  08ac: v_subrev_f32_e32 v16, s50, v25
  08b0: v_cmp_lg_f32_e64 s9, 0xc47a0000, v15                 ; 0xc47a0000=-1000f
  08bc: v_mov_b32_e32 v17, 1.0
  08c0: v_cmp_lt_f32_e32 vcc_lo, v16, v15
  08c4: s_and_b32 s0, s9, vcc_lo
  08c8: s_xor_b32 s3, s0, -1
  08cc: v_writelane_b32 v112, s3, 0
  08d4: s_waitcnt lgkmcnt(0)
  08d8: s_cmp_lg_u32 s97, 0
  08dc: s_cselect_b32 s98, exec_lo, 0
  08e0: s_and_b32 s36, s98, s3
  08e4: s_andn2_b32 vcc_lo, exec_lo, s36
  08e8: s_cbranch_vccnz 42                                   ; -> L_0994
  08ec: s_load_dwordx4 s[20:23], s[4:5], 0xbc0
  08f4: s_lshl_b32 s3, s97, 5
  08f8: v_subrev_f32_e32 v23, s49, v27
  08fc: s_load_dwordx8 s[12:19], s[6:7], s3
  0904: v_subrev_f32_e32 v20, s48, v26
  0908: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0910: s_mov_b32 s27, 0
  0914: s_waitcnt lgkmcnt(0)
  0918: s_buffer_load_dwordx2 s[10:11], s[20:23], 0x210
  0920: s_buffer_load_dwordx2 s[24:25], s[20:23], 0x220
  0928: s_buffer_load_dword s3, s[20:23], 0xb30
  0930: s_waitcnt lgkmcnt(0)
  0934: v_sub_f32_e64 v21, 1.0, s25
  093c: v_fma_f32 v20, s10, v20, s24
  0944: s_mov_b32 s25, 0xc00000
  094c: s_movk_i32 s24, 0x1b6
  0950: v_fmac_f32_e64 v21, -v23, s11
  0958: image_sample_lz v17, v[20:21], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0960: v_rcp_f32_e64 v20, s3 mul:2
  0968: v_and_b32_e32 v21, 0x7fffffff, v20
  0970: v_cmp_class_f32_e64 vcc_lo, v20, 0x204
  097c: v_cndmask_b32_e32 v20, v20, v21, vcc_lo
  0980: s_waitcnt vmcnt(0)
  0984: v_sub_f32_e32 v17, v16, v17
  0988: v_add_f32_e32 v17, s3, v17
  098c: v_mul_legacy_f32_e64 v17, v20, v17 clamp
L_0994:
  0994: s_mov_b32 s86, exec_lo
  0998: v_cmpx_gt_f32_e32 0x461c4000, v18                    ; 0x461c4000=10000f
  09a0: s_cbranch_execz 0x4473                               ; -> L_11b70
  09a4: s_load_dwordx4 s[12:15], s[72:73], 0x220
  09ac: v_mul_legacy_f32_e32 v32, v13, v38
  09b0: v_fma_f32 v36, v18, v12, v25
  09b8: v_cmp_ne_u32_e64 s3, 0, v19
  09c0: v_fma_f32 v34, v18, v14, v26
  09c8: v_fma_f32 v35, v18, v13, v27
  09d0: v_fma_f32 v23, -v14, v39, -v32
  09d8: v_subrev_f32_e32 v19, s50, v36
  09dc: v_fmac_f32_e32 v32, v14, v39
  09e0: s_or_b32 s8, s8, s0
  09e4: v_writelane_b32 v112, s86, 1
  09ec: v_fmac_f32_e64 v23, -v12, v37
  09f4: v_sub_f32_e32 v24, v15, v19
  09f8: v_fmac_f32_e64 v32, v12, v37 mul:2
  0a00: s_and_b32 vcc_lo, s9, s8
  0a04: v_sub_f32_e32 v47, 0, v14
  0a08: v_med3_f32 v56, v23, 0x38d1b717, 1.0                 ; 0x38d1b717=0.0001f
  0a14: v_max_f32_e32 v23, 0, v24
  0a18: v_sub_f32_e32 v48, 0, v13
  0a1c: v_sub_f32_e32 v17, 0, v12
  0a20: s_waitcnt lgkmcnt(0)
  0a24: s_buffer_load_dword s96, s[12:15], 84
  0a2c: v_subrev_f32_e32 v20, s48, v34
  0a30: v_subrev_f32_e32 v21, s49, v35
  0a34: v_fma_f32 v44, v39, -v32, v14
  0a3c: v_fma_f32 v43, v38, -v32, v13
  0a44: v_fma_f32 v45, v37, -v32, v12
  0a4c: v_cndmask_b32_e32 v32, 0, v23, vcc_lo
  0a50: v_mov_b32_e32 v50, 0
  0a54: s_waitcnt lgkmcnt(0)
  0a58: s_and_b32 s8, s96, 0x100000
  0a60: s_cmp_eq_u32 s8, 0
  0a64: s_cbranch_scc1 10                                    ; -> L_0a90
  0a68: s_load_dwordx4 s[8:11], s[72:73], 0x220
  0a70: s_waitcnt lgkmcnt(0)
  0a74: s_buffer_load_dword s12, s[8:11], 0x64
  0a7c: s_buffer_load_dword s8, s[8:11], 0x214
  0a84: s_waitcnt lgkmcnt(0)
  0a88: v_mul_legacy_f32_e32 v22, s12, v18
  0a8c: v_max_f32_e32 v50, s8, v22
L_0a90:
  0a90: v_mov_b32_e32 v49, 0
  0a94: v_mov_b32_e32 v42, 0
  0a98: s_mov_b32 s8, exec_lo
  0a9c: v_mov_b32_e32 v41, v49
  0aa0: v_mov_b32_e32 v40, v49
  0aa4: v_cmpx_lt_f32_e32 0, v46
  0aa8: s_cbranch_execz 30                                   ; -> L_0b24
  0aac: v_max_f32_e64 v49, v46, v46 clamp
  0ab4: v_mov_b32_e32 v40, 0
  0ab8: s_mov_b32 s9, exec_lo
  0abc: v_mul_legacy_f32_e32 v23, 0x3e4ccccd, v49            ; 0x3e4ccccd=0.2f
  0ac4: v_add_f32_e64 v22, v49, v49 clamp
  0acc: v_cmpx_lt_f32_e32 0, v23
  0ad0: v_max_f32_e32 v23, 0x38d1b717, v23                   ; 0x38d1b717=0.0001f
  0ad8: v_mul_legacy_f32_e32 v24, v22, v22
  0adc: s_mov_b32 s10, 0x3dbb208e                            ; 0x3dbb208e=0.09137069f
  0ae4: v_rcp_f32_e32 v23, v23
  0ae8: v_fma_f32 v24, v24, s10, 0xbdc4f9d9                  ; 0xbdc4f9d9=-0.09617967f
  0af4: v_mul_legacy_f32_e32 v23, v23, v24
  0af8: v_exp_f32_e32 v23, v23
  0afc: v_mul_legacy_f32_e32 v24, 0x3e800000, v23            ; 0x3e800000=0.25f
  0b04: v_fmaak_f32 v23, v23, v23, 0x40400000                ; 0x40400000=3f
  0b0c: v_mul_legacy_f32_e32 v40, v24, v23
  0b10: s_mov_b32 exec_lo, s9
  0b14: v_fma_f32 v41, 0xbf19999a, v22, 1.0                  ; 0xbf19999a=-0.6f
  0b20: v_mov_b32_e32 v42, 16
L_0b24:
  0b24: s_mov_b32 exec_lo, s8
  0b28: s_load_dwordx4 s[8:11], s[72:73], 0x220
  0b30: s_xor_b32 s68, s28, -1
  0b34: s_waitcnt lgkmcnt(0)
  0b38: s_buffer_load_dword s8, s[8:11], 48
  0b40: s_waitcnt lgkmcnt(0)
  0b44: v_rcp_f32_e64 v22, s8 mul:2
  0b4c: v_fma_f32 v24, -0.5, s8, v18
  0b54: v_and_b32_e32 v23, 0x7fffffff, v22
  0b5c: v_cmp_class_f32_e64 vcc_lo, v22, 0x204
  0b68: v_cndmask_b32_e32 v22, v22, v23, vcc_lo
  0b6c: v_cmp_ne_u32_e32 vcc_lo, 0, v33
  0b70: v_mad_legacy_f32 v51, -v22, v24, 1.0 clamp
  0b78: s_and_b32 s8, vcc_lo, s68
  0b7c: v_writelane_b32 v112, s8, 2
  0b84: s_and_saveexec_b32 s69, s8
  0b88: s_cbranch_execz 0x3c5                                ; -> L_1aa0
  0b8c: v_max_f32_e64 v22, |v14|, |v13|
  0b94: v_min_f32_e64 v23, |v14|, |v13|
  0b9c: s_mov_b32 s8, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  0ba4: s_mov_b32 s12, 0xbccdf082                            ; 0xbccdf082=-0.0251391f
  0bac: v_mad_u32_u24 v24, 0xc083c5, v12, s8
  0bb8: v_add_f32_e32 v22, 0x1f800000, v22                   ; 0x1f800000=f16(0,0.0073242)
  0bc0: v_mad_u32_u24 v38, 0xc083c5, v13, s8
  0bcc: v_mad_u32_u24 v37, 0xc083c5, v14, s8
  0bd8: s_load_dwordx4 s[8:11], s[4:5], 0x280
  0be0: v_sub_f32_e64 v41, 1.0, |v12|
  0be8: v_rcp_f32_e32 v22, v22
  0bec: v_cmp_lt_f32_e64 vcc_lo, |v14|, |v13|
  0bf4: v_and_b32_e32 v44, 0x80000000, v14                   ; 0x80000000=-0f
  0bfc: v_sub_f32_e32 v45, 1.0, v28
  0c00: v_sub_f32_e32 v46, 1.0, v29
  0c04: v_sqrt_f32_e32 v42, v41
  0c08: s_mov_b32 s20, 0
  0c0c: v_mul_legacy_f32_e32 v22, v23, v22
  0c10: v_mad_u32_u24 v23, v38, v24, v37
  0c18: v_fma_f32 v37, v22, s12, 0x3d2ba368                  ; 0x3d2ba368=0.04190388f
  0c24: v_mad_u32_u24 v33, v23, v24, v38
  0c2c: s_load_dwordx4 s[12:15], s[72:73], 0x220
  0c34: v_lshrrev_b32_e32 v38, 12, v23
  0c38: s_waitcnt lgkmcnt(0)
  0c3c: s_buffer_load_dword s18, s[8:11], 0x3e8
  0c44: v_fmaak_f32 v37, v37, v22, 0x3db4962e                ; 0x3db4962e=0.08817707f
  0c4c: v_mad_u32_u24 v24, v23, v33, v24
  0c54: v_lshrrev_b32_e32 v40, 12, v33
  0c58: v_xor_b32_e32 v23, v38, v23
  0c5c: s_buffer_load_dword s17, s[8:11], 0x690
  0c64: v_fmaak_f32 v37, v37, v22, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  0c6c: v_lshrrev_b32_e32 v39, 12, v24
  0c70: v_xor_b32_e32 v33, v40, v33
  0c74: v_fmaak_f32 v37, v37, v22, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  0c7c: v_xor_b32_e32 v24, v39, v24
  0c80: v_fmaak_f32 v37, v37, v22, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  0c88: v_mad_u32_u24 v38, v33, v24, v23
  0c90: s_buffer_load_dword s16, s[12:15], 36
  0c98: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x634
  0ca0: v_fma_f32 v23, -v37, v22, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  0cac: v_fmaak_f32 v22, v37, v22, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  0cb4: v_mad_u32_u24 v33, v38, v24, v33
  0cbc: v_cndmask_b32_e32 v43, v22, v23, vcc_lo
  0cc0: v_mad_u32_u24 v37, v38, v33, v24
  0cc8: v_and_b32_e32 v39, 0xffffff, v33
  0cd0: v_cmp_gt_f32_e32 vcc_lo, 0, v12
  0cd4: v_mov_b32_e32 v22, v29
  0cd8: v_fma_f32 v40, -v43, v42, 1.0
  0ce0: v_fma_f32 v41, v42, -v43, v42
  0ce8: v_cvt_f32_u32_e32 v47, v39
  0cec: s_waitcnt lgkmcnt(0)
  0cf0: v_fma_f32 v23, s18, v14, v34
  0cf8: v_fma_f32 v33, s18, v12, v36
  0d00: v_fma_f32 v24, s18, v13, v35
  0d08: v_and_b32_e32 v48, 0xffffff, v37
  0d10: v_cndmask_b32_e32 v51, v41, v40, vcc_lo
  0d14: v_fmac_f32_e32 v22, s16, v46
  0d18: v_fma_f32 v49, s17, v33, s10
  0d20: v_mul_legacy_f32_e32 v39, s16, v45
  0d24: v_cvt_f32_u32_e32 v40, v48
  0d28: v_fma_f32 v37, s11, v24, s9
  0d30: v_fma_f32 v50, s11, v23, s8
  0d38: v_mul_legacy_f32_e32 v47, 0x33800000, v47            ; 0x33800000=f16(0,0.23438)
  0d40: v_mul_legacy_f32_e32 v42, v43, v42
  0d44: v_xor_b32_e32 v48, v51, v44
  0d48: s_mov_b32 s18, exec_lo
  0d4c: s_mov_b32 s17, exec_lo
  0d50: s_branch 23                                          ; -> L_0db0
  0d54: s_nop 0
L_0d58:
  0d58: s_and_b32 exec_lo, s8, s18
  0d5c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  0d64: s_add_i32 s20, s20, 1
  0d68: s_lshl_b32 s12, s20, 4
  0d6c: s_add_i32 s13, s12, 0x634
  0d74: s_add_i32 s19, s12, 0x690
  0d7c: s_waitcnt lgkmcnt(0)
  0d80: s_buffer_load_dwordx4 s[12:15], s[8:11], s13
  0d88: s_buffer_load_dword s8, s[8:11], s19
  0d90: s_waitcnt lgkmcnt(0)
  0d94: v_fma_f32 v50, s15, v23, s12
  0d9c: v_fma_f32 v37, s15, v24, s13
  0da4: v_fma_f32 v49, s8, v33, s14
  0dac: s_nop 0
L_0db0:
  0db0: s_mov_b32 null, 0
  0db4: v_cmp_ge_f32_e64 s8, |v50|, 1.0
  0dbc: v_cmp_ge_f32_e64 s9, |v37|, 1.0
  0dc4: v_cmp_ge_f32_e64 s10, |v49|, 1.0
  0dcc: v_mov_b32_e32 v43, s20
  0dd0: v_and_b32_e32 v44, 0x7fffffff, v50
  0dd8: v_and_b32_e32 v45, 0x7fffffff, v37
  0de0: v_and_b32_e32 v46, 0x7fffffff, v49
  0de8: v_mov_b32_e32 v51, 0
  0dec: s_or_b32 s8, s8, s9
  0df0: s_or_b32 s8, s8, s10
  0df4: s_and_saveexec_b32 s12, s8
  0df8: s_cbranch_execz 11                                   ; -> L_0e28
  0dfc: s_nop 0
  0e00: s_load_dwordx4 s[8:11], s[4:5], 0x280
  0e08: s_waitcnt lgkmcnt(0)
  0e0c: s_buffer_load_dword s8, s[8:11], 0x730
  0e14: s_waitcnt lgkmcnt(0)
  0e18: s_add_i32 s8, s8, -1
  0e1c: s_cmp_gt_u32 s8, s20
  0e20: s_cselect_b32 s8, -1, 0
  0e24: v_mov_b32_e32 v51, s8
L_0e28:
  0e28: s_mov_b32 exec_lo, s12
  0e2c: v_cmp_eq_u32_e64 s8, -1, v51
  0e34: s_xor_b32 s8, s8, -1
  0e38: s_and_saveexec_b32 s8, s8
  0e3c: s_nop 0
  0e40: s_andn2_b32 s18, s18, exec_lo
  0e44: s_cbranch_scc1 -60                                   ; -> L_0d58
  0e48: s_mov_b32 exec_lo, s17
  0e4c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  0e54: v_fma_f32 v51, v37, 0.5, 0.5
  0e5c: v_fma_f32 v50, v50, 0.5, 0.5
  0e64: v_and_b32_e32 v52, 0xffffff, v38
  0e6c: v_fma_f32 v49, v49, 0.5, 0.5
  0e74: v_mul_legacy_f32_e32 v40, 0x33800000, v40            ; 0x33800000=f16(0,0.23438)
  0e7c: v_cvt_f32_u32_e32 v43, v43
  0e80: v_sub_f32_e32 v41, 1.0, v41
  0e84: v_cvt_f32_u32_e32 v52, v52
  0e88: v_max3_f32 v46, v44, v45, v46
  0e90: v_mov_b32_e32 v44, 0
  0e94: v_add_f32_e32 v39, v39, v28
  0e98: v_cndmask_b32_e32 v41, v42, v41, vcc_lo
  0e9c: v_mul_legacy_f32_e32 v52, 0x33800000, v52            ; 0x33800000=f16(0,0.23438)
  0ea4: s_mov_b32 s37, exec_lo
  0ea8: v_mov_b32_e32 v45, v44
  0eac: s_waitcnt lgkmcnt(0)
  0eb0: s_buffer_load_dwordx2 s[30:31], s[8:11], 0x58c
  0eb8: s_buffer_load_dword s11, s[8:11], 0x730
  0ec0: s_waitcnt lgkmcnt(0)
  0ec4: v_cvt_f32_u32_e32 v37, s30
  0ec8: v_cvt_f32_u32_e32 v38, s31
  0ecc: s_add_i32 s11, s11, -1
  0ed0: v_fma_f32 v51, v37, v51, -0.5
  0ed8: v_fma_f32 v50, v37, v50, -0.5
  0ee0: v_fma_f32 v49, v38, v49, -0.5
  0ee8: v_max_f32_e32 v51, 0, v51
  0eec: v_max_f32_e32 v53, 0, v50
  0ef0: v_max_f32_e32 v54, 0, v49
  0ef4: v_fract_f32_e32 v50, v51
  0ef8: v_fract_f32_e32 v49, v53
  0efc: v_floor_f32_e32 v51, v51
  0f00: v_cmp_lt_f32_e64 s9, v47, v50
  0f08: v_cmp_lt_f32_e64 s10, v52, v49
  0f10: v_fract_f32_e32 v47, v54
  0f14: v_cndmask_b32_e64 v52, 0, 1.0, s9
  0f1c: v_cndmask_b32_e64 v56, 0, 1, s10
  0f24: v_cmp_lt_f32_e64 s8, v40, v47
  0f2c: v_cndmask_b32_e64 v40, 0, 1.0, s10
  0f34: v_sub_f32_e32 v52, v52, v50
  0f38: v_xor_b32_e32 v57, 1, v56
  0f3c: v_cndmask_b32_e64 v55, 0, 1.0, s8
  0f44: v_sub_f32_e32 v40, v40, v49
  0f48: v_mul_legacy_f32_e32 v52, v52, v13
  0f4c: v_sub_f32_e32 v55, v55, v47
  0f50: v_fma_f32 v40, v40, v14, v52
  0f58: v_fmac_f32_e32 v40, v55, v12
  0f5c: v_cmp_gt_f32_e64 s10, 0, v40
  0f64: v_cndmask_b32_e64 v40, v56, v57, s10
  0f6c: v_cvt_f32_ubyte0_e32 v58, v40
  0f70: v_sub_f32_e32 v58, v58, v49
  0f74: v_fmac_f32_e32 v52, v58, v14
  0f78: v_cndmask_b32_e64 v58, 0, 1, s9
  0f80: v_fmac_f32_e32 v52, v55, v12
  0f84: v_xor_b32_e32 v59, 1, v58
  0f88: v_cmp_gt_f32_e64 s9, 0, v52
  0f90: v_cndmask_b32_e64 v52, v58, v59, s9
  0f98: v_cndmask_b32_e64 v40, v40, v56, s9
  0fa0: v_cvt_f32_ubyte0_e32 v60, v52
  0fa4: v_cvt_f32_ubyte0_e32 v61, v40
  0fa8: v_sub_f32_e32 v60, v60, v50
  0fac: v_sub_f32_e32 v61, v61, v49
  0fb0: v_mul_legacy_f32_e32 v60, v60, v13
  0fb4: v_fmac_f32_e32 v60, v61, v14
  0fb8: v_fmac_f32_e32 v60, v55, v12
  0fbc: v_cmp_gt_f32_e64 s9, 0, v60
  0fc4: v_cndmask_b32_e64 v52, v52, v58, s9
  0fcc: v_cndmask_b32_e64 v40, v40, v56, s9
  0fd4: s_xor_b32 s10, s8, s9
  0fd8: v_cndmask_b32_e64 v61, 0, 1.0, s10
  0fe0: v_cvt_f32_ubyte0_e32 v55, v52
  0fe4: v_cvt_f32_ubyte0_e32 v60, v40
  0fe8: v_sub_f32_e32 v61, v61, v47
  0fec: v_sub_f32_e32 v55, v55, v50
  0ff0: v_sub_f32_e32 v60, v60, v49
  0ff4: v_mul_legacy_f32_e32 v55, v55, v13
  0ff8: v_fmac_f32_e32 v55, v60, v14
  0ffc: v_cndmask_b32_e64 v60, 0, 1, s10
  1004: v_fmac_f32_e32 v55, v61, v12
  1008: v_cmp_gt_f32_e64 s9, 0, v55
  1010: v_cndmask_b32_e64 v55, 0, 1, s8
  1018: v_cndmask_b32_e64 v52, v52, v59, s9
  1020: v_cndmask_b32_e64 v40, v40, v57, s9
  1028: v_cndmask_b32_e64 v60, v60, v55, s9
  1030: v_xor_b32_e32 v55, 1, v55
  1034: v_cvt_f32_ubyte0_e32 v61, v52
  1038: v_cvt_f32_ubyte0_e32 v62, v40
  103c: v_cvt_f32_ubyte0_e32 v63, v60
  1040: v_sub_f32_e32 v61, v61, v50
  1044: v_sub_f32_e32 v62, v62, v49
  1048: v_sub_f32_e32 v63, v63, v47
  104c: v_mul_legacy_f32_e32 v61, v61, v13
  1050: v_fmac_f32_e32 v61, v62, v14
  1054: v_fmac_f32_e32 v61, v63, v12
  1058: v_and_b32_e32 v63, 0x80000000, v13                   ; 0x80000000=-0f
  1060: v_cmp_gt_f32_e64 s8, 0, v61
  1068: v_cndmask_b32_e64 v52, v52, v58, s8
  1070: v_cndmask_b32_e64 v57, v40, v57, s8
  1078: v_cndmask_b32_e64 v60, v60, v55, s8
  1080: v_sub_f32_e32 v58, 1.0, v30
  1084: v_cvt_f32_ubyte0_e32 v40, v52
  1088: v_cvt_f32_i32_e32 v61, v57
  108c: v_cvt_f32_ubyte0_e32 v62, v60
  1090: v_sub_f32_e32 v50, v40, v50
  1094: v_sub_f32_e32 v49, v61, v49
  1098: v_sub_f32_e32 v47, v62, v47
  109c: v_mov_b32_e32 v40, v30
  10a0: v_mul_legacy_f32_e32 v61, v50, v13
  10a4: v_cvt_u32_f32_e32 v50, v43
  10a8: v_fmac_f32_e32 v40, s16, v58
  10ac: v_fmac_f32_e32 v61, v49, v14
  10b0: v_cmp_eq_u32_e64 s8, s11, v50
  10b8: v_xor_b32_e32 v49, v41, v63
  10bc: v_fmac_f32_e32 v61, v47, v12
  10c0: v_cndmask_b32_e64 v58, 0, v46, s8
  10c8: v_floor_f32_e32 v47, v53
  10cc: v_floor_f32_e32 v46, v54
  10d0: v_cmp_gt_f32_e32 vcc_lo, 0, v61
  10d4: v_cndmask_b32_e32 v42, v52, v59, vcc_lo
  10d8: v_cndmask_b32_e32 v41, v57, v56, vcc_lo
  10dc: v_cndmask_b32_e32 v43, v60, v55, vcc_lo
  10e0: v_mov_b32_e32 v52, v44
  10e4: v_cmpx_gt_f32_e32 1.0, v58
  10e8: s_cbranch_execz 0x269                                ; -> L_1a90
  10ec: v_cvt_i32_f32_e32 v44, v47
  10f0: v_cvt_i32_f32_e32 v45, v51
  10f4: v_mul_lo_u32 v51, s30, v50
  10fc: s_add_i32 s38, s30, -1
  1100: v_cvt_i32_f32_e32 v46, v46
  1104: v_add_nc_u32_e32 v47, v41, v44
  1108: v_add_nc_u32_e32 v52, v42, v45
  110c: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  1114: s_add_i32 s39, s31, -1
  1118: v_mov_b32_e32 v57, 0
  111c: v_med3_i32 v56, v47, 0, s38
  1124: v_med3_i32 v58, v52, 0, s38
  112c: v_mul_lo_u32 v47, v51, s30
  1134: v_add_nc_u32_e32 v52, v43, v46
  1138: v_mov_b32_e32 v54, v57
  113c: v_mul_lo_u32 v51, s31, v56
  1144: v_mul_lo_u32 v53, s31, v58
  114c: v_mov_b32_e32 v55, v57
  1150: v_med3_i32 v59, v52, 0, s39
  1158: v_mul_lo_u32 v47, v47, s31
  1160: v_mul_lo_u32 v51, v51, s30
  1168: v_add_nc_u32_e32 v52, v53, v59
  116c: v_add3_u32 v51, v52, v51, v47
  1174: s_waitcnt lgkmcnt(0)
  1178: buffer_load_format_x v51, v51, s[8:11], 0 idxen
  1180: s_waitcnt vmcnt(0)
  1184: v_lshrrev_b32_e32 v52, 29, v51
  1188: v_cmp_eq_u32_e32 vcc_lo, -1, v51
  118c: v_and_b32_e32 v53, 1, v52
  1190: v_cmp_eq_u32_e64 s8, 1, v53
  1198: v_mov_b32_e32 v53, v57
  119c: s_or_b32 s8, vcc_lo, s8
  11a0: s_xor_b32 s8, s8, -1
  11a4: s_and_saveexec_b32 s22, s8
  11a8: s_cbranch_execz 0xe4                                 ; -> L_153c
  11ac: s_load_dwordx4 s[8:11], s[4:5], 0x220
  11b4: s_load_dwordx4 s[12:15], s[4:5], 0x280
  11bc: v_lshlrev_b32_e32 v53, 4, v50
  11c0: v_cvt_f32_u32_e32 v55, v58
  11c4: v_rcp_f32_e32 v54, v37
  11c8: v_cvt_f32_u32_e32 v56, v56
  11cc: v_cvt_f32_u32_e32 v58, v59
  11d0: s_mov_b32 s16, 0xbccdf082                            ; 0xbccdf082=-0.0251391f
  11d8: v_add_f32_e32 v55, 0.5, v55
  11dc: v_rcp_f32_e32 v57, v38
  11e0: v_add_f32_e32 v56, 0.5, v56
  11e4: v_and_b32_e32 v64, 0x7f, v51
  11ec: s_mov_b32 s19, 0
  11f0: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  11f8: v_mul_legacy_f32_e32 v55, v55, v54
  11fc: v_mul_legacy_f32_e32 v54, v56, v54
  1200: v_add_f32_e32 v56, 0.5, v58
  1204: s_mov_b32 s17, 0xc00000
  120c: v_and_b32_e32 v52, 4, v52
  1210: v_fma_f32 v55, v55, 2.0, -1.0
  1218: v_fma_f32 v54, v54, 2.0, -1.0
  1220: s_waitcnt lgkmcnt(0)
  1224: buffer_load_dwordx4 v[60:63], v53, s[12:15], 0 offen offset:1428
  122c: buffer_load_dword v53, v53, s[12:15], 0 offen offset:1520
  1234: v_mul_legacy_f32_e32 v56, v56, v57
  1238: s_buffer_load_dword s23, s[8:11], 8
  1240: s_buffer_load_dwordx2 s[20:21], s[12:15], 0x6d4
  1248: s_load_dwordx8 s[8:15], s[4:5], 0x820
  1250: s_waitcnt vmcnt(1)
  1254: v_fmac_f32_e32 v61, v63, v55
  1258: v_fma_f32 v55, v56, 2.0, -1.0
  1260: v_fmac_f32_e32 v60, v63, v54
  1264: v_sub_f32_e32 v54, v61, v24
  1268: s_waitcnt vmcnt(0)
  126c: v_fmac_f32_e32 v62, v53, v55
  1270: v_sub_f32_e32 v53, v60, v23
  1274: v_sub_f32_e32 v61, v61, v35
  1278: v_sub_f32_e32 v60, v60, v34
  127c: v_mul_legacy_f32_e32 v63, v54, v54
  1280: v_sub_f32_e32 v55, v62, v33
  1284: v_sub_f32_e32 v62, v62, v36
  1288: v_fmac_f32_e32 v63, v53, v53
  128c: v_fmac_f32_e32 v63, v55, v55
  1290: v_rsq_f32_e32 v56, v63
  1294: v_sqrt_f32_e32 v63, v63
  1298: v_mul_legacy_f32_e64 v54, v54, -v56
  12a0: v_mul_legacy_f32_e64 v53, v53, -v56
  12a8: v_mul_legacy_f32_e32 v55, v55, v56
  12ac: v_max_f32_e64 v57, |v53|, |v54|
  12b4: v_min_f32_e64 v58, |v53|, |v54|
  12bc: v_cmp_lt_f32_e64 vcc_lo, |v53|, |v54|
  12c4: v_and_b32_e32 v54, 0x80000000, v54                   ; 0x80000000=-0f
  12cc: v_and_b32_e32 v53, 0x80000000, v53                   ; 0x80000000=-0f
  12d4: v_add_f32_e32 v57, 0x1f800000, v57                   ; 0x1f800000=f16(0,0.0073242)
  12dc: v_rcp_f32_e32 v57, v57
  12e0: v_mul_legacy_f32_e32 v57, v58, v57
  12e4: v_fma_f32 v58, v57, s16, 0x3d2ba368                  ; 0x3d2ba368=0.04190388f
  12f0: s_movk_i32 s16, 0x92
  12f4: v_fmaak_f32 v58, v58, v57, 0x3db4962e                ; 0x3db4962e=0.08817707f
  12fc: v_fmaak_f32 v58, v58, v57, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  1304: v_fmaak_f32 v56, v58, v57, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  130c: v_sub_f32_e64 v58, 1.0, |v55|
  1314: v_fmaak_f32 v56, v56, v57, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  131c: v_sqrt_f32_e32 v58, v58
  1320: v_fma_f32 v59, -v56, v57, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  132c: v_fmaak_f32 v56, v56, v57, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  1334: v_bfe_u32 v57, v51, 7, 10
  133c: v_bfe_u32 v51, v51, 17, 12
  1344: v_cndmask_b32_e32 v56, v56, v59, vcc_lo
  1348: v_mul_u32_u24_e32 v59, 10, v64
  134c: v_mul_u32_u24_e32 v57, 10, v57
  1350: v_cmp_lt_f32_e32 vcc_lo, 0x80000000, v55             ; 0x80000000=-0f
  1358: v_fma_f32 v64, v58, -v56, v58
  1360: v_or_b32_e32 v59, 1, v59
  1364: v_or_b32_e32 v57, 1, v57
  1368: v_mul_legacy_f32_e32 v55, v56, v58
  136c: v_fma_f32 v56, -v56, v58, 1.0
  1374: v_sub_f32_e32 v58, 1.0, v64
  1378: v_cvt_f32_u32_e32 v59, v59
  137c: v_cvt_f32_u32_e32 v57, v57
  1380: v_cndmask_b32_e32 v56, v64, v56, vcc_lo
  1384: v_cndmask_b32_e32 v55, v55, v58, vcc_lo
  1388: v_add_f32_e32 v64, 4.0, v59
  138c: v_add_f32_e32 v58, 4.0, v57
  1390: v_cmp_eq_u32_e32 vcc_lo, 0, v52
  1394: v_xor_b32_e32 v65, v56, v53
  1398: v_xor_b32_e32 v66, v55, v54
  139c: v_cndmask_b32_e32 v52, 0x1ffd, v51, vcc_lo
  13a4: v_fmac_f32_e32 v64, 4.0, v65
  13a8: v_fmac_f32_e32 v58, 4.0, v66
  13ac: s_waitcnt lgkmcnt(0)
  13b0: v_mul_legacy_f32_e32 v53, s20, v64
  13b4: v_mul_legacy_f32_e32 v54, s21, v58
  13b8: v_fma_f32 v58, v48, 4.0, 4.0
  13c0: v_fma_f32 v64, v49, 4.0, 4.0
  13c8: image_gather4_lz v[53:56], [v53,v54], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  13d4: v_nop
  13d8: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  13e0: v_add_f32_e32 v57, v64, v57
  13e4: v_add_f32_e32 v58, v58, v59
  13e8: v_mul_legacy_f32_e32 v64, v61, v61
  13ec: v_mul_legacy_f32_e32 v57, s21, v57
  13f0: v_mul_legacy_f32_e32 v58, s20, v58
  13f4: v_fmac_f32_e32 v64, v60, v60
  13f8: v_fmac_f32_e32 v64, v62, v62
  13fc: v_rsq_f32_e32 v64, v64
  1400: s_waitcnt lgkmcnt(0)
  1404: image_sample_lz v[57:59], [v58,v57], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1410: v_mul_legacy_f32_e32 v61, v64, v61
  1414: v_mul_legacy_f32_e32 v60, v64, v60
  1418: v_mul_legacy_f32_e32 v61, v61, v13
  141c: v_fmac_f32_e32 v61, v60, v14
  1420: s_waitcnt vmcnt(1)
  1424: v_cmp_ge_f32_e64 s10, |v55|, v63
  142c: v_cmp_ge_f32_e64 s8, |v53|, v63
  1434: v_cmp_ge_f32_e64 s9, |v54|, v63
  143c: v_cmp_ge_f32_e64 s11, |v56|, v63
  1444: v_fma_f32 v53, v65, 4.0, 0x40600000                  ; 0x40600000=3.5f
  1450: v_cndmask_b32_e64 v55, 0, 1.0, s10
  1458: v_cndmask_b32_e64 v63, 0, 1.0, s8
  1460: v_cndmask_b32_e64 v56, 0, 1.0, s9
  1468: v_cndmask_b32_e64 v54, 0, 1.0, s11
  1470: v_fract_f32_e32 v53, v53
  1474: v_fma_f32 v65, v66, 4.0, 0x40600000                  ; 0x40600000=3.5f
  1480: s_mov_b32 s9, exec_lo
  1484: v_sub_f32_e32 v56, v56, v63
  1488: v_sub_f32_e32 v55, v55, v54
  148c: v_fmac_f32_e32 v63, v53, v56
  1490: v_fmac_f32_e32 v54, v55, v53
  1494: v_mul_legacy_f32_e32 v53, v64, v62
  1498: v_fract_f32_e32 v55, v65
  149c: v_sub_f32_e32 v56, v63, v54
  14a0: v_fmac_f32_e32 v61, v53, v12
  14a4: s_waitcnt vmcnt(0)
  14a8: v_mul_legacy_f32_e32 v53, s23, v57
  14ac: v_fmac_f32_e32 v54, v56, v55
  14b0: v_max_f32_e32 v56, 0, v61
  14b4: v_mul_legacy_f32_e32 v55, s23, v59
  14b8: v_max_f32_e32 v60, 0, v54
  14bc: v_mul_legacy_f32_e32 v54, s23, v58
  14c0: v_mul_legacy_f32_e32 v51, v60, v56
  14c4: v_cmpx_eq_u32_e32 0x1fff, v10
  14cc: s_cbranch_execz 11                                   ; -> L_14fc
  14d0: v_cmp_ne_u32_e32 vcc_lo, 0, v52
  14d4: v_cmp_ne_u32_e64 s8, 0x1ffd, v52
  14e0: s_and_b32 s8, vcc_lo, s8
  14e4: s_and_saveexec_b32 s8, s8
  14e8: v_mul_legacy_f32_e32 v52, v51, v31
  14ec: s_andn2_b32 exec_lo, s8, exec_lo
  14f0: v_sub_f32_e32 v52, 1.0, v31
  14f4: v_mul_legacy_f32_e32 v52, v51, v52
  14f8: s_mov_b32 exec_lo, s8
L_14fc:
  14fc: s_andn2_b32 exec_lo, s9, exec_lo
  1500: v_cmp_eq_u32_e32 vcc_lo, v52, v10
  1504: v_cndmask_b32_e64 v52, 0, 1.0, vcc_lo
  150c: v_cmp_eq_u32_e32 vcc_lo, 0x1ffe, v10
  1514: v_mul_legacy_f32_e32 v52, v51, v52
  1518: v_cndmask_b32_e32 v52, v52, v51, vcc_lo
  151c: s_mov_b32 exec_lo, s9
  1520: v_mul_legacy_f32_e32 v51, v52, v52
  1524: v_cmp_gt_f32_e32 vcc_lo, 0x3e4ccccd, v52             ; 0x3e4ccccd=0.2f
  152c: v_mul_legacy_f32_e32 v51, 0x41c7ffff, v51            ; 0x41c7ffff=25f
  1534: v_mul_legacy_f32_e32 v51, v51, v52
  1538: v_cndmask_b32_e32 v57, v52, v51, vcc_lo
L_153c:
  153c: s_mov_b32 exec_lo, s22
  1540: s_mov_b32 s40, exec_lo
  1544: v_cmpx_gt_f32_e32 0x3c23d70a, v57                    ; 0x3c23d70a=0.01f
  154c: s_cbranch_execz 0x148                                ; -> L_1a70
  1550: v_lshlrev_b32_e32 v51, 4, v50
  1554: v_fma_f32 v48, v48, 4.0, 4.0
  155c: v_fma_f32 v49, v49, 4.0, 4.0
  1564: v_cmp_eq_u32_e32 vcc_lo, 0x1fff, v10
  156c: v_cmp_eq_u32_e64 s8, 0x1ffe, v10
  1578: v_add_nc_u32_e32 v50, 0x594, v51
  1580: v_add_nc_u32_e32 v51, 0x5e4, v51
  1588: v_sub_f32_e32 v52, 1.0, v31
  158c: s_mov_b32 s41, exec_lo
  1590: s_mov_b32 s42, exec_lo
  1594: s_mov_b32 s46, 0
  1598: s_movk_i32 s32, 0x92
  159c: s_mov_b32 s33, 0xc00000
  15a4: s_mov_b32 s34, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  15ac: s_mov_b32 s35, 0
  15b0: s_branch 3                                           ; -> L_15c0
  15b4: s_nop 0
L_15b8:
  15b8: s_and_b32 exec_lo, s9, s42
  15bc: s_nop 0
L_15c0:
  15c0: s_lshr_b32 s12, s46, 2
  15c4: s_bfe_u32 s13, s46, 0x10001
  15cc: s_and_b32 s16, s46, 1
  15d0: v_cmp_ne_u32_e64 s9, s12, v41
  15d8: v_cmp_ne_u32_e64 s10, s13, v42
  15e0: v_cmp_ne_u32_e64 s11, s16, v43
  15e8: s_or_b32 s9, s9, s10
  15ec: s_or_b32 s9, s11, s9
  15f0: s_and_saveexec_b32 s43, s9
  15f4: s_cbranch_execz 0x112                                ; -> L_1a40
  15f8: v_add_nc_u32_e32 v53, s12, v44
  15fc: v_add_nc_u32_e32 v54, s13, v45
  1600: s_load_dwordx4 s[12:15], s[4:5], 0x2c0
  1608: v_mov_b32_e32 v57, 0
  160c: v_med3_i32 v58, v53, 0, s38
  1614: v_med3_i32 v60, v54, 0, s38
  161c: v_add_nc_u32_e32 v54, s16, v46
  1620: v_mul_lo_u32 v53, s31, v58
  1628: v_mul_lo_u32 v55, s31, v60
  1630: v_med3_i32 v61, v54, 0, s39
  1638: v_mul_lo_u32 v53, v53, s30
  1640: v_add_nc_u32_e32 v54, v55, v61
  1644: v_mov_b32_e32 v55, v57
  1648: v_add3_u32 v53, v54, v53, v47
  1650: v_mov_b32_e32 v54, v57
  1654: s_waitcnt lgkmcnt(0)
  1658: buffer_load_format_x v59, v53, s[12:15], 0 idxen
  1660: s_waitcnt vmcnt(0)
  1664: v_lshrrev_b32_e32 v56, 29, v59
  1668: v_cmp_eq_u32_e64 s9, -1, v59
  1670: v_and_b32_e32 v53, 1, v56
  1674: v_cmp_eq_u32_e64 s10, 1, v53
  167c: v_mov_b32_e32 v53, v57
  1680: s_or_b32 s9, s9, s10
  1684: s_xor_b32 s9, s9, -1
  1688: s_and_saveexec_b32 s44, s9
  168c: s_cbranch_execz 0xec                                 ; -> L_1a40
  1690: s_load_dwordx4 s[20:23], s[4:5], 0x220
  1698: s_load_dwordx4 s[24:27], s[4:5], 0x280
  16a0: v_cvt_f32_u32_e32 v53, v60
  16a4: v_rcp_f32_e32 v54, v37
  16a8: v_cvt_f32_u32_e32 v55, v58
  16ac: v_cvt_f32_u32_e32 v57, v61
  16b0: v_and_b32_e32 v60, 0x7f, v59
  16b8: v_add_f32_e32 v53, 0.5, v53
  16bc: v_rcp_f32_e32 v58, v38
  16c0: v_bfe_u32 v62, v59, 17, 12
  16c8: v_add_f32_e32 v55, 0.5, v55
  16cc: v_add_f32_e32 v57, 0.5, v57
  16d0: v_bfe_u32 v59, v59, 7, 10
  16d8: v_mul_legacy_f32_e32 v53, v53, v54
  16dc: v_mul_u32_u24_e32 v61, 10, v60
  16e0: v_mul_legacy_f32_e32 v54, v55, v54
  16e4: s_mov_b32 s9, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  16ec: s_load_dwordx8 s[56:63], s[4:5], 0x820
  16f4: v_mul_legacy_f32_e32 v55, v57, v58
  16f8: v_fma_f32 v63, v53, 2.0, -1.0
  1700: v_mul_u32_u24_e32 v53, 10, v59
  1704: s_waitcnt lgkmcnt(0)
  1708: buffer_load_dwordx4 v[57:60], v50, s[24:27], 0 offen
  1710: buffer_load_dword v65, v51, s[24:27], 0 offen offset:12
  1718: v_fma_f32 v64, v54, 2.0, -1.0
  1720: v_fma_f32 v66, v55, 2.0, -1.0
  1728: v_or_b32_e32 v54, 1, v61
  172c: v_or_b32_e32 v53, 1, v53
  1730: s_buffer_load_dword s45, s[20:23], 8
  1738: s_buffer_load_dwordx2 s[10:11], s[24:27], 0x6d4
  1740: s_load_dwordx8 s[20:27], s[4:5], 0x8a0
  1748: v_cvt_f32_u32_e32 v54, v54
  174c: v_cvt_f32_u32_e32 v53, v53
  1750: v_and_b32_e32 v56, 4, v56
  1754: v_add_f32_e32 v61, 4.0, v54
  1758: v_add_f32_e32 v67, 4.0, v53
  175c: v_add_f32_e32 v54, v48, v54
  1760: v_add_f32_e32 v53, v49, v53
  1764: s_waitcnt lgkmcnt(0)
  1768: v_mul_legacy_f32_e32 v54, s10, v54
  176c: v_mul_legacy_f32_e32 v53, s11, v53
  1770: image_sample_lz v[53:55], [v54,v53], s[20:27], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
  177c: s_waitcnt vmcnt(2)
  1780: v_fma_f32 v63, v60, v63, v58
  1788: v_fma_f32 v64, v60, v64, v57
  1790: s_waitcnt vmcnt(1)
  1794: v_fma_f32 v65, v65, v66, v59
  179c: v_sub_f32_e32 v57, v63, v24
  17a0: v_sub_f32_e32 v58, v64, v23
  17a4: v_sub_f32_e32 v59, v65, v33
  17a8: v_sub_f32_e32 v65, v65, v36
  17ac: v_mul_legacy_f32_e32 v66, v57, v57
  17b0: v_fmac_f32_e32 v66, v58, v58
  17b4: v_fmac_f32_e32 v66, v59, v59
  17b8: v_rsq_f32_e32 v60, v66
  17bc: v_sqrt_f32_e32 v66, v66
  17c0: s_waitcnt vmcnt(0)
  17c4: v_mul_legacy_f32_e32 v53, s45, v53
  17c8: v_mul_legacy_f32_e32 v54, s45, v54
  17cc: v_mul_legacy_f32_e64 v58, v58, -v60
  17d4: v_mul_legacy_f32_e64 v57, v57, -v60
  17dc: v_mul_legacy_f32_e32 v59, v59, v60
  17e0: v_mul_legacy_f32_e32 v55, s45, v55
  17e4: v_max_f32_e64 v68, |v58|, |v57|
  17ec: v_min_f32_e64 v69, |v58|, |v57|
  17f4: v_add_f32_e32 v68, 0x1f800000, v68                   ; 0x1f800000=f16(0,0.0073242)
  17fc: v_rcp_f32_e32 v68, v68
  1800: v_mul_legacy_f32_e32 v68, v69, v68
  1804: v_fma_f32 v69, v68, s9, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  1810: v_cmp_lt_f32_e64 s9, |v58|, |v57|
  1818: v_and_b32_e32 v58, 0x80000000, v58                   ; 0x80000000=-0f
  1820: v_and_b32_e32 v57, 0x80000000, v57                   ; 0x80000000=-0f
  1828: v_fma_f32 v69, v69, v68, 0x3db4962e                  ; 0x3db4962e=0.08817707f
  1834: v_fma_f32 v69, v69, v68, 0xbe7d450e                  ; 0xbe7d450e=-0.2473337f
  1840: v_fma_f32 v60, v69, v68, 0x3bc9c25a                  ; 0x3bc9c25a=0.006157202f
  184c: v_sub_f32_e64 v69, 1.0, |v59|
  1854: v_fma_f32 v60, v60, v68, 0x3f22dfbe                  ; 0x3f22dfbe=0.6362265f
  1860: v_sqrt_f32_e32 v69, v69
  1864: v_fma_f32 v70, v60, v68, 0x36887c4b                  ; 0x36887c4b=4.067585e-06f
  1870: v_fma_f32 v60, -v60, v68, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  187c: v_cndmask_b32_e64 v60, v70, v60, s9
  1884: v_cmp_lt_f32_e64 s9, 0x80000000, v59                 ; 0x80000000=-0f
  1890: v_fma_f32 v68, v69, -v60, v69
  1898: v_mul_legacy_f32_e32 v59, v60, v69
  189c: v_fma_f32 v60, -v60, v69, 1.0
  18a4: v_sub_f32_e32 v69, 1.0, v68
  18a8: v_cndmask_b32_e64 v60, v68, v60, s9
  18b0: v_cndmask_b32_e64 v59, v59, v69, s9
  18b8: v_xor_b32_e32 v68, v60, v58
  18bc: v_xor_b32_e32 v69, v59, v57
  18c0: v_fmac_f32_e32 v61, 4.0, v68
  18c4: v_fmac_f32_e32 v67, 4.0, v69
  18c8: v_mul_legacy_f32_e32 v57, s10, v61
  18cc: v_sub_f32_e32 v61, v63, v35
  18d0: v_sub_f32_e32 v63, v64, v34
  18d4: v_mul_legacy_f32_e32 v58, s11, v67
  18d8: v_fma_f32 v67, v68, 4.0, 0x40600000                  ; 0x40600000=3.5f
  18e4: v_mul_legacy_f32_e32 v64, v61, v61
  18e8: image_gather4_lz v[57:60], [v57,v58], s[56:63], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  18f4: v_fmac_f32_e32 v64, v63, v63
  18f8: v_fmac_f32_e32 v64, v65, v65
  18fc: v_rsq_f32_e32 v64, v64
  1900: v_mul_legacy_f32_e32 v61, v64, v61
  1904: v_mul_legacy_f32_e32 v63, v64, v63
  1908: v_mul_legacy_f32_e32 v61, v61, v13
  190c: v_fmac_f32_e32 v61, v63, v14
  1910: s_waitcnt vmcnt(0)
  1914: v_cmp_ge_f32_e64 s9, |v57|, v66
  191c: v_cndmask_b32_e64 v57, 0, 1.0, s9
  1924: v_cmp_ge_f32_e64 s9, |v58|, v66
  192c: v_cndmask_b32_e64 v58, 0, 1.0, s9
  1934: v_cmp_ge_f32_e64 s9, |v59|, v66
  193c: v_sub_f32_e32 v58, v58, v57
  1940: v_cndmask_b32_e64 v59, 0, 1.0, s9
  1948: v_cmp_ge_f32_e64 s9, |v60|, v66
  1950: v_fract_f32_e32 v66, v67
  1954: v_fma_f32 v67, v69, 4.0, 0x40600000                  ; 0x40600000=3.5f
  1960: v_cndmask_b32_e64 v60, 0, 1.0, s9
  1968: v_fmac_f32_e32 v57, v66, v58
  196c: v_mul_legacy_f32_e32 v58, v64, v65
  1970: v_cmp_eq_u32_e64 s9, 0, v56
  1978: v_sub_f32_e32 v59, v59, v60
  197c: v_fmac_f32_e32 v61, v58, v12
  1980: v_fmac_f32_e32 v60, v59, v66
  1984: v_fract_f32_e32 v59, v67
  1988: v_max_f32_e32 v58, 0, v61
  198c: v_sub_f32_e32 v57, v57, v60
  1990: v_fmac_f32_e32 v60, v57, v59
  1994: v_cndmask_b32_e64 v57, 0x1ffd, v62, s9
  19a0: v_max_f32_e32 v59, 0, v60
  19a4: v_mul_legacy_f32_e32 v56, v59, v58
  19a8: s_and_saveexec_b32 s11, vcc_lo
  19ac: s_cbranch_execz 16                                   ; -> L_19f0
  19b0: v_cmp_ne_u32_e64 s9, 0, v57
  19b8: v_cmp_ne_u32_e64 s10, 0x1ffd, v57
  19c4: s_and_b32 s9, s9, s10
  19c8: s_and_saveexec_b32 s9, s9
  19cc: s_nop 0
  19d0: v_mul_legacy_f32_e32 v57, v56, v31
  19d4: s_nop 0
  19d8: s_andn2_b32 exec_lo, s9, exec_lo
  19dc: s_nop 0
  19e0: v_mul_legacy_f32_e32 v57, v56, v52
  19e4: s_nop 0
  19e8: s_mov_b32 exec_lo, s9
  19ec: s_nop 0
L_19f0:
  19f0: s_andn2_b32 exec_lo, s11, exec_lo
  19f4: s_nop 0
  19f8: v_cmp_eq_u32_e64 s9, v57, v10
  1a00: v_cndmask_b32_e64 v57, 0, 1.0, s9
  1a08: v_mul_legacy_f32_e32 v57, v56, v57
  1a0c: v_cndmask_b32_e64 v57, v57, v56, s8
  1a14: s_nop 0
  1a18: s_mov_b32 exec_lo, s11
  1a1c: v_mul_legacy_f32_e32 v56, v57, v57
  1a20: v_cmp_gt_f32_e64 s9, 0x3e4ccccd, v57                 ; 0x3e4ccccd=0.2f
  1a2c: v_mul_legacy_f32_e32 v56, 0x41c7ffff, v56            ; 0x41c7ffff=25f
  1a34: v_mul_legacy_f32_e32 v56, v56, v57
  1a38: v_cndmask_b32_e64 v57, v57, v56, s9
L_1a40:
  1a40: s_mov_b32 exec_lo, s43
  1a44: s_add_i32 s46, s46, 1
  1a48: v_cmp_le_f32_e64 s9, 0x3c23d70a, v57                 ; 0x3c23d70a=0.01f
  1a54: s_cmp_gt_u32 s46, 7
  1a58: s_cselect_b32 s10, exec_lo, 0
  1a5c: s_or_b32 s9, s9, s10
  1a60: s_and_saveexec_b32 s9, s9
  1a64: s_nop 0
  1a68: s_andn2_b32 s42, s42, exec_lo
  1a6c: s_cbranch_scc1 -302                                  ; -> L_15b8
L_1a70:
  1a70: s_mov_b32 exec_lo, s40
  1a74: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v57             ; 0x3c23d70a=0.01f
  1a7c: v_cndmask_b32_e64 v24, 0, 1.0, vcc_lo
  1a84: v_mul_legacy_f32_e32 v52, v24, v53
  1a88: v_mul_legacy_f32_e32 v45, v24, v54
  1a8c: v_mul_legacy_f32_e32 v44, v24, v55
L_1a90:
  1a90: s_mov_b32 exec_lo, s37
  1a94: v_mul_legacy_f32_e32 v24, v45, v22
  1a98: v_mul_legacy_f32_e32 v23, v52, v40
  1a9c: v_mul_legacy_f32_e32 v22, v44, v39
L_1aa0:
  1aa0: s_andn2_b32 exec_lo, s69, exec_lo
  1aa4: s_cbranch_execz 0x2ce1                               ; -> L_ce2c
  1aa8: v_sub_f32_e32 v23, v38, v13
  1aac: v_sub_f32_e32 v24, v39, v14
  1ab0: v_sub_f32_e32 v33, v37, v12
  1ab4: s_mov_b32 s9, 0x3e4ccccd                             ; 0x3e4ccccd=0.2f
  1abc: s_mov_b32 s8, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  1ac4: v_mul_legacy_f32_e32 v22, v23, v23
  1ac8: s_andn2_b32 vcc_lo, exec_lo, s36
  1acc: v_fmac_f32_e32 v22, v24, v24
  1ad0: v_fmac_f32_e32 v22, v33, v33
  1ad4: v_rsq_f32_e32 v46, v22
  1ad8: v_mul_legacy_f32_e64 v22, v18, 4.0 clamp
  1ae0: v_fma_f32 v22, v22, s9, 0x3d4ccccd                   ; 0x3d4ccccd=0.05f
  1aec: v_min_f32_e32 v52, v22, v18
  1af0: v_mul_legacy_f32_e32 v24, v52, v24
  1af4: v_mul_legacy_f32_e32 v33, v52, v33
  1af8: v_fma_f32 v22, v24, v46, v34
  1b00: v_mul_legacy_f32_e32 v24, v52, v23
  1b04: v_fma_f32 v23, v24, v46, v35
  1b0c: v_fma_f32 v24, v33, v46, v36
  1b14: v_mad_u32_u24 v33, 0xc083c5, v47, s8
  1b20: v_mad_u32_u24 v46, 0xc083c5, v48, s8
  1b2c: v_mad_u32_u24 v47, 0xc083c5, v17, s8
  1b38: v_mad_u32_u24 v33, v46, v47, v33
  1b40: v_lshrrev_b32_e32 v48, 12, v33
  1b44: v_mad_u32_u24 v46, v33, v47, v46
  1b4c: v_xor_b32_e32 v48, v48, v33
  1b50: v_lshrrev_b32_e32 v52, 12, v46
  1b54: v_mad_u32_u24 v33, v33, v46, v47
  1b5c: v_xor_b32_e32 v52, v52, v46
  1b60: v_lshrrev_b32_e32 v46, 12, v33
  1b64: v_xor_b32_e32 v33, v46, v33
  1b68: v_mad_u32_u24 v46, v52, v33, v48
  1b70: v_mad_u32_u24 v47, v46, v33, v52
  1b78: v_mad_u32_u24 v33, v46, v47, v33
  1b80: v_and_b32_e32 v33, 0xffffff, v33
  1b88: v_cvt_f32_u32_e32 v33, v33
  1b8c: v_mul_legacy_f32_e32 v57, 0x33800000, v33            ; 0x33800000=f16(0,0.23438)
  1b94: v_and_b32_e32 v33, 0xffffff, v47
  1b9c: v_cvt_f32_u32_e32 v33, v33
  1ba0: v_mul_legacy_f32_e32 v58, 0x33800000, v33            ; 0x33800000=f16(0,0.23438)
  1ba8: v_and_b32_e32 v33, 0xffffff, v46
  1bb0: v_cvt_f32_u32_e32 v33, v33
  1bb4: v_mul_legacy_f32_e32 v59, 0x33800000, v33            ; 0x33800000=f16(0,0.23438)
  1bbc: v_mov_b32_e32 v33, 1.0
  1bc0: s_cbranch_vccnz 43                                   ; -> L_1c70
  1bc4: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  1bcc: s_lshl_b32 s8, s97, 5
  1bd0: s_load_dwordx8 s[8:15], s[6:7], s8
  1bd8: s_waitcnt lgkmcnt(0)
  1bdc: s_buffer_load_dwordx2 s[20:21], s[16:19], 0x210
  1be4: s_buffer_load_dwordx2 s[22:23], s[16:19], 0x220
  1bec: s_waitcnt lgkmcnt(0)
  1bf0: v_sub_f32_e64 v47, 1.0, s23
  1bf8: v_fma_f32 v46, s20, v20, s22
  1c00: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1c08: s_movk_i32 s20, 0x1b6
  1c0c: s_mov_b32 s23, 0
  1c10: v_fmac_f32_e64 v47, -v21, s21
  1c18: s_mov_b32 s21, 0xc00000
  1c20: image_sample_lz v33, [v46,v47], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1c2c: v_nop
  1c30: s_buffer_load_dword s8, s[16:19], 0xb30
  1c38: s_waitcnt lgkmcnt(0)
  1c3c: v_rcp_f32_e64 v46, s8 mul:2
  1c44: v_and_b32_e32 v47, 0x7fffffff, v46
  1c4c: v_cmp_class_f32_e64 vcc_lo, v46, 0x204
  1c58: v_cndmask_b32_e32 v46, v46, v47, vcc_lo
  1c5c: s_waitcnt vmcnt(0)
  1c60: v_sub_f32_e32 v33, v19, v33
  1c64: v_add_f32_e32 v33, s8, v33
  1c68: v_mul_legacy_f32_e64 v33, v46, v33 clamp
L_1c70:
  1c70: v_max_f32_e64 v46, |v44|, |v43|
  1c78: v_min_f32_e64 v47, |v44|, |v43|
  1c80: s_mov_b32 s8, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  1c88: v_sub_f32_e64 v48, 1.0, |v45|
  1c90: v_cmp_lt_f32_e64 vcc_lo, |v44|, |v43|
  1c98: v_add_f32_e32 v46, 0x1f800000, v46                   ; 0x1f800000=f16(0,0.0073242)
  1ca0: s_mov_b32 s16, exec_lo
  1ca4: s_mov_b32 s17, exec_lo
  1ca8: v_sqrt_f32_e32 v48, v48
  1cac: s_mov_b32 s19, 0
  1cb0: v_rcp_f32_e32 v46, v46
  1cb4: v_mul_legacy_f32_e32 v46, v47, v46
  1cb8: v_fma_f32 v47, v46, s8, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  1cc4: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1ccc: v_fmaak_f32 v47, v47, v46, 0x3db4962e                ; 0x3db4962e=0.08817707f
  1cd4: v_fmaak_f32 v47, v47, v46, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  1cdc: v_fmaak_f32 v47, v47, v46, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  1ce4: v_fmaak_f32 v47, v47, v46, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  1cec: s_waitcnt lgkmcnt(0)
  1cf0: s_buffer_load_dwordx4 s[52:55], s[8:11], 0x634
  1cf8: s_buffer_load_dword s8, s[8:11], 0x690
  1d00: v_fmaak_f32 v52, v47, v46, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  1d08: v_fma_f32 v46, -v47, v46, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  1d14: v_cndmask_b32_e32 v46, v52, v46, vcc_lo
  1d18: v_cmp_gt_f32_e32 vcc_lo, 0, v45
  1d1c: v_and_b32_e32 v52, 0x80000000, v44                   ; 0x80000000=-0f
  1d24: v_fma_f32 v45, v48, -v46, v48
  1d2c: v_fma_f32 v47, -v46, v48, 1.0
  1d34: v_mul_legacy_f32_e32 v44, v46, v48
  1d38: s_waitcnt lgkmcnt(0)
  1d3c: v_fma_f32 v53, s55, v22, s52
  1d44: v_cndmask_b32_e32 v47, v45, v47, vcc_lo
  1d48: v_fma_f32 v55, s55, v23, s53
  1d50: v_writelane_b32 v112, s8, 3
  1d58: v_fma_f32 v54, s8, v24, s54
  1d60: v_xor_b32_e32 v61, v47, v52
  1d64: s_branch 22                                          ; -> L_1dc0
L_1d68:
  1d68: s_and_b32 exec_lo, s8, s17
  1d6c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1d74: s_add_i32 s19, s19, 1
  1d78: s_lshl_b32 s12, s19, 4
  1d7c: s_add_i32 s13, s12, 0x634
  1d84: s_add_i32 s18, s12, 0x690
  1d8c: s_waitcnt lgkmcnt(0)
  1d90: s_buffer_load_dwordx4 s[12:15], s[8:11], s13
  1d98: s_buffer_load_dword s8, s[8:11], s18
  1da0: s_waitcnt lgkmcnt(0)
  1da4: v_fma_f32 v53, s15, v22, s12
  1dac: v_fma_f32 v55, s15, v23, s13
  1db4: v_fma_f32 v54, s8, v24, s14
  1dbc: s_nop 0
L_1dc0:
  1dc0: s_mov_b32 null, 0
  1dc4: v_cmp_ge_f32_e64 s8, |v53|, 1.0
  1dcc: v_cmp_ge_f32_e64 s9, |v55|, 1.0
  1dd4: v_cmp_ge_f32_e64 s10, |v54|, 1.0
  1ddc: v_mov_b32_e32 v47, s19
  1de0: v_and_b32_e32 v46, 0x7fffffff, v53
  1de8: v_and_b32_e32 v48, 0x7fffffff, v55
  1df0: v_and_b32_e32 v52, 0x7fffffff, v54
  1df8: v_mov_b32_e32 v60, 0
  1dfc: s_or_b32 s8, s8, s9
  1e00: s_or_b32 s8, s8, s10
  1e04: s_and_saveexec_b32 s12, s8
  1e08: s_cbranch_execz 11                                   ; -> L_1e38
  1e0c: s_nop 0
  1e10: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1e18: s_waitcnt lgkmcnt(0)
  1e1c: s_buffer_load_dword s8, s[8:11], 0x730
  1e24: s_waitcnt lgkmcnt(0)
  1e28: s_add_i32 s8, s8, -1
  1e2c: s_cmp_gt_u32 s8, s19
  1e30: s_cselect_b32 s8, -1, 0
  1e34: v_mov_b32_e32 v60, s8
L_1e38:
  1e38: s_mov_b32 exec_lo, s12
  1e3c: v_cmp_eq_u32_e64 s8, -1, v60
  1e44: s_xor_b32 s8, s8, -1
  1e48: s_and_saveexec_b32 s8, s8
  1e4c: s_nop 0
  1e50: s_andn2_b32 s17, s17, exec_lo
  1e54: s_cbranch_scc1 -60                                   ; -> L_1d68
  1e58: s_mov_b32 exec_lo, s16
  1e5c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1e64: v_fma_f32 v55, v55, 0.5, 0.5
  1e6c: v_fma_f32 v53, v53, 0.5, 0.5
  1e74: v_fma_f32 v54, v54, 0.5, 0.5
  1e7c: v_cvt_f32_u32_e32 v47, v47
  1e80: v_sub_f32_e32 v45, 1.0, v45
  1e84: v_max3_f32 v46, v46, v48, v52
  1e8c: s_mov_b32 s30, exec_lo
  1e90: v_cndmask_b32_e32 v44, v44, v45, vcc_lo
  1e94: v_and_b32_e32 v45, 0x80000000, v43                   ; 0x80000000=-0f
  1e9c: s_waitcnt lgkmcnt(0)
  1ea0: s_buffer_load_dwordx2 s[74:75], s[8:11], 0x58c
  1ea8: s_buffer_load_dword s80, s[8:11], 0x730
  1eb0: s_waitcnt lgkmcnt(0)
  1eb4: v_cvt_f32_u32_e32 v110, s74
  1eb8: v_cvt_f32_u32_e32 v60, s75
  1ebc: v_fma_f32 v55, v110, v55, -0.5
  1ec4: v_fma_f32 v53, v110, v53, -0.5
  1ecc: s_add_i32 s45, s80, -1
  1ed0: v_readfirstlane_b32 s8, v60
  1ed4: v_max_f32_e32 v68, 0, v55
  1ed8: v_max_f32_e32 v69, 0, v53
  1edc: v_fma_f32 v54, s8, v54, -0.5
  1ee4: v_fract_f32_e32 v53, v68
  1ee8: v_writelane_b32 v112, s8, 4
  1ef0: v_floor_f32_e32 v68, v68
  1ef4: v_max_f32_e32 v67, 0, v54
  1ef8: v_fract_f32_e32 v54, v69
  1efc: v_cmp_lt_f32_e64 s9, v58, v53
  1f04: v_floor_f32_e32 v69, v69
  1f08: v_fract_f32_e32 v55, v67
  1f0c: v_cmp_lt_f32_e64 s10, v59, v54
  1f14: v_cndmask_b32_e64 v60, 0, 1.0, s9
  1f1c: v_floor_f32_e32 v67, v67
  1f20: v_cmp_lt_f32_e64 s8, v57, v55
  1f28: v_cndmask_b32_e64 v62, 0, 1.0, s10
  1f30: v_sub_f32_e32 v60, v60, v53
  1f34: v_cndmask_b32_e64 v70, 0, 1, s10
  1f3c: v_cndmask_b32_e64 v63, 0, 1.0, s8
  1f44: v_sub_f32_e32 v62, v62, v54
  1f48: v_mul_legacy_f32_e32 v60, v60, v38
  1f4c: v_xor_b32_e32 v64, 1, v70
  1f50: v_sub_f32_e32 v63, v63, v55
  1f54: v_fma_f32 v62, v62, v39, v60
  1f5c: v_fmac_f32_e32 v62, v63, v37
  1f60: v_cmp_gt_f32_e64 s10, 0, v62
  1f68: v_cndmask_b32_e64 v62, v70, v64, s10
  1f70: v_cvt_f32_ubyte0_e32 v65, v62
  1f74: v_sub_f32_e32 v65, v65, v54
  1f78: v_fmac_f32_e32 v60, v65, v39
  1f7c: v_cndmask_b32_e64 v65, 0, 1, s9
  1f84: v_fmac_f32_e32 v60, v63, v37
  1f88: v_xor_b32_e32 v71, 1, v65
  1f8c: v_cmp_gt_f32_e64 s9, 0, v60
  1f94: v_cndmask_b32_e64 v60, v65, v71, s9
  1f9c: v_cndmask_b32_e64 v62, v62, v70, s9
  1fa4: v_cvt_f32_ubyte0_e32 v66, v60
  1fa8: v_cvt_f32_ubyte0_e32 v72, v62
  1fac: v_sub_f32_e32 v66, v66, v53
  1fb0: v_sub_f32_e32 v72, v72, v54
  1fb4: v_mul_legacy_f32_e32 v66, v66, v38
  1fb8: v_fmac_f32_e32 v66, v72, v39
  1fbc: v_fmac_f32_e32 v66, v63, v37
  1fc0: v_cmp_gt_f32_e64 s9, 0, v66
  1fc8: v_cndmask_b32_e64 v60, v60, v65, s9
  1fd0: v_cndmask_b32_e64 v62, v62, v70, s9
  1fd8: s_xor_b32 s10, s8, s9
  1fdc: v_cndmask_b32_e64 v72, 0, 1.0, s10
  1fe4: v_cvt_f32_ubyte0_e32 v63, v60
  1fe8: v_cvt_f32_ubyte0_e32 v66, v62
  1fec: v_sub_f32_e32 v72, v72, v55
  1ff0: v_sub_f32_e32 v63, v63, v53
  1ff4: v_sub_f32_e32 v66, v66, v54
  1ff8: v_mul_legacy_f32_e32 v63, v63, v38
  1ffc: v_fmac_f32_e32 v63, v66, v39
  2000: v_cndmask_b32_e64 v66, 0, 1, s10
  2008: v_fmac_f32_e32 v63, v72, v37
  200c: v_cmp_gt_f32_e64 s9, 0, v63
  2014: v_cndmask_b32_e64 v63, 0, 1, s8
  201c: v_cndmask_b32_e64 v60, v60, v71, s9
  2024: v_cndmask_b32_e64 v62, v62, v64, s9
  202c: v_cndmask_b32_e64 v66, v66, v63, s9
  2034: v_cvt_f32_ubyte0_e32 v72, v60
  2038: v_cvt_f32_ubyte0_e32 v73, v62
  203c: v_cvt_f32_ubyte0_e32 v74, v66
  2040: v_sub_f32_e32 v72, v72, v53
  2044: v_sub_f32_e32 v73, v73, v54
  2048: v_sub_f32_e32 v74, v74, v55
  204c: v_mul_legacy_f32_e32 v72, v72, v38
  2050: v_fmac_f32_e32 v72, v73, v39
  2054: v_xor_b32_e32 v73, 1, v63
  2058: v_xor_b32_e32 v63, v44, v45
  205c: v_fmac_f32_e32 v72, v74, v37
  2060: v_cmp_gt_f32_e64 s8, 0, v72
  2068: v_cndmask_b32_e64 v72, v60, v65, s8
  2070: v_cndmask_b32_e64 v74, v62, v64, s8
  2078: v_cndmask_b32_e64 v75, v66, v73, s8
  2080: v_cvt_f32_ubyte0_e32 v60, v72
  2084: v_cvt_f32_i32_e32 v62, v74
  2088: v_sub_f32_e32 v53, v60, v53
  208c: v_sub_f32_e32 v54, v62, v54
  2090: v_cvt_f32_ubyte0_e32 v60, v75
  2094: v_cvt_u32_f32_e32 v62, v47
  2098: v_mov_b32_e32 v47, 0
  209c: v_mul_legacy_f32_e32 v53, v53, v38
  20a0: v_sub_f32_e32 v55, v60, v55
  20a4: v_cmp_eq_u32_e64 s8, s45, v62
  20ac: v_mov_b32_e32 v52, v47
  20b0: v_fmac_f32_e32 v53, v54, v39
  20b4: v_mov_b32_e32 v64, v47
  20b8: v_mov_b32_e32 v65, v47
  20bc: v_cndmask_b32_e64 v43, 0, v46, s8
  20c4: v_mov_b32_e32 v54, v47
  20c8: v_fmac_f32_e32 v53, v55, v37
  20cc: v_mov_b32_e32 v55, v47
  20d0: v_mov_b32_e32 v66, v47
  20d4: v_mov_b32_e32 v60, v47
  20d8: v_mov_b32_e32 v48, v47
  20dc: v_cmp_gt_f32_e32 vcc_lo, 0, v53
  20e0: v_mov_b32_e32 v53, v47
  20e4: v_cndmask_b32_e32 v44, v75, v73, vcc_lo
  20e8: v_cndmask_b32_e32 v45, v72, v71, vcc_lo
  20ec: v_cndmask_b32_e32 v46, v74, v70, vcc_lo
  20f0: v_cmpx_gt_f32_e32 1.0, v43
  20f4: s_cbranch_execz 0x36c                                ; -> L_2ea8
  20f8: v_cvt_i32_f32_e32 v47, v69
  20fc: v_cvt_i32_f32_e32 v48, v68
  2100: s_add_i32 s31, s74, -1
  2104: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  210c: s_mul_i32 s12, s74, s74
  2110: v_add_nc_u32_e32 v52, v46, v47
  2114: v_add_nc_u32_e32 v53, v45, v48
  2118: s_add_i32 s36, s75, -1
  211c: s_mul_i32 s12, s12, s75
  2120: v_mov_b32_e32 v81, 0
  2124: v_med3_i32 v65, v52, 0, s31
  212c: v_cvt_i32_f32_e32 v52, v67
  2130: v_med3_i32 v66, v53, 0, s31
  2138: v_mov_b32_e32 v73, v81
  213c: v_mul_lo_u32 v54, s75, v65
  2144: v_add_nc_u32_e32 v53, v44, v52
  2148: v_mul_lo_u32 v55, s75, v66
  2150: v_mov_b32_e32 v74, v81
  2154: v_mov_b32_e32 v75, v81
  2158: v_mov_b32_e32 v76, v81
  215c: v_med3_i32 v67, v53, 0, s36
  2164: v_mul_lo_u32 v53, s12, v62
  216c: v_mul_lo_u32 v54, v54, s74
  2174: s_load_dwordx4 s[12:15], s[4:5], 0x420
  217c: v_mov_b32_e32 v77, v81
  2180: v_add_nc_u32_e32 v55, v55, v67
  2184: v_mov_b32_e32 v78, v81
  2188: v_mov_b32_e32 v82, v81
  218c: v_add3_u32 v54, v55, v54, v53
  2194: s_waitcnt lgkmcnt(0)
  2198: buffer_load_format_x v55, v54, s[8:11], 0 idxen
  21a0: buffer_load_format_x v54, v54, s[12:15], 0 idxen
  21a8: s_waitcnt vmcnt(1)
  21ac: v_lshrrev_b32_e32 v64, 29, v55
  21b0: v_bfe_u32 v60, v55, 29, 1
  21b8: v_cmp_eq_u32_e32 vcc_lo, -1, v55
  21bc: v_and_b32_e32 v68, 1, v64
  21c0: v_cmp_eq_u32_e64 s11, 0, v60
  21c8: s_waitcnt vmcnt(0)
  21cc: v_cmp_gt_f32_e64 s10, 1.0, v54
  21d4: v_cmp_lt_f32_e64 s9, 0, v54
  21dc: v_cmp_eq_u32_e64 s8, 1, v68
  21e4: v_and_b32_e32 v68, 0x1ffff, v55
  21ec: s_and_b32 s10, s11, s10
  21f0: v_cndmask_b32_e64 v60, 0, 1.0, s9
  21f8: v_cndmask_b32_e64 v54, 0, 1.0, s10
  2200: s_or_b32 s8, vcc_lo, s8
  2204: s_xor_b32 s8, s8, -1
  2208: s_and_saveexec_b32 s37, s8
  220c: s_cbranch_execz 0x149                                ; -> L_2734
  2210: s_load_dwordx4 s[24:27], s[4:5], 0x280
  2218: s_load_dwordx8 s[8:15], s[4:5], 0x820
  2220: s_load_dwordx4 s[32:35], s[4:5], 0x100
  2228: v_readlane_b32 s20, v112, 4
  2230: v_cvt_f32_u32_e32 v67, v67
  2234: v_and_b32_e32 v69, 0x7f, v55
  223c: v_lshlrev_b32_e32 v73, 4, v62
  2240: s_load_dwordx4 s[16:19], s[4:5], 0x220
  2248: v_rcp_f32_e32 v70, s20
  224c: v_add_f32_e32 v67, 0.5, v67
  2250: v_mul_u32_u24_e32 v85, 10, v69
  2254: v_cvt_f32_u32_e32 v66, v66
  2258: v_cvt_f32_u32_e32 v65, v65
  225c: v_rcp_f32_e32 v83, v110
  2260: v_lshrrev_b32_e32 v84, 7, v68
  2264: s_mov_b32 s22, 0x3f62dfcf                            ; 0x3f62dfcf=0.8862275f
  226c: v_add_f32_e32 v66, 0.5, v66
  2270: v_add_f32_e32 v65, 0.5, v65
  2274: v_mul_legacy_f32_e32 v67, v67, v70
  2278: v_mul_legacy_f32_e32 v90, 0x3f82fc67, v38            ; 0x3f82fc67=1.023328f
  2280: s_waitcnt lgkmcnt(0)
  2284: buffer_load_dword v86, v73, s[24:27], 0 offen offset:1520
  228c: v_mul_legacy_f32_e32 v91, 0x3f82fc67, v39            ; 0x3f82fc67=1.023328f
  2294: buffer_load_dwordx4 v[69:72], v68, s[32:35], 0 idxen offset:32
  229c: buffer_load_dwordx2 v[81:82], v68, s[32:35], 0 idxen offset:48
  22a4: buffer_load_dwordx4 v[73:76], v73, s[24:27], 0 offen offset:1428
  22ac: v_mul_legacy_f32_e32 v66, v66, v83
  22b0: v_mul_legacy_f32_e32 v65, v65, v83
  22b4: v_fma_f32 v89, v67, 2.0, -1.0
  22bc: s_mov_b32 s21, 0xbccdf082                            ; 0xbccdf082=-0.0251391f
  22c4: v_mul_legacy_f32_e32 v92, 0x3f82fc67, v37            ; 0x3f82fc67=1.023328f
  22cc: v_fma_f32 v87, v66, 2.0, -1.0
  22d4: v_fma_f32 v88, v65, 2.0, -1.0
  22dc: buffer_load_dwordx4 v[77:80], v68, s[32:35], 0 idxen
  22e4: buffer_load_dwordx4 v[65:68], v68, s[32:35], 0 idxen offset:16
  22ec: v_mul_u32_u24_e32 v84, 10, v84
  22f0: v_or_b32_e32 v85, 1, v85
  22f4: s_buffer_load_dwordx2 s[24:25], s[24:27], 0x6d4
  22fc: s_movk_i32 s20, 0x92
  2300: s_mov_b32 s23, 0
  2304: v_or_b32_e32 v84, 1, v84
  2308: v_cvt_f32_u32_e32 v85, v85
  230c: v_and_b32_e32 v64, 4, v64
  2310: v_bfe_u32 v55, v55, 17, 12
  2318: v_cvt_f32_u32_e32 v84, v84
  231c: s_waitcnt vmcnt(2)
  2320: v_fmac_f32_e32 v74, v76, v87
  2324: v_fmac_f32_e32 v73, v76, v88
  2328: v_fmac_f32_e32 v75, v86, v89
  232c: v_mul_legacy_f32_e32 v76, 0x405db3d7, v76            ; 0x405db3d7=3.464102f
  2334: v_sub_f32_e32 v74, v74, v23
  2338: v_sub_f32_e32 v73, v73, v22
  233c: v_sub_f32_e32 v75, v75, v24
  2340: s_waitcnt vmcnt(1)
  2344: v_fma_mix_f32 v87, v77, s22, 0 op_sel_hi:[1,0,0]
  234c: v_fma_mix_f32 v77, v77, s22, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2354: v_mul_legacy_f32_e32 v86, v74, v74
  2358: v_fma_mix_f32 v89, v78, s22, 0 op_sel_hi:[1,0,0]
  2360: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2368: v_fma_mix_f32 v78, v78, v91, v87 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2370: v_fma_mix_f32 v77, v79, v90, v77 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2378: v_fmac_f32_e32 v86, v73, v73
  237c: v_fma_mix_f32 v87, v80, v90, v89 op_sel_hi:[1,0,0]
  2384: v_mul_legacy_f32_e32 v76, v76, v83
  2388: v_fma_mix_f32 v78, v79, v90, v78 op_sel_hi:[1,0,0]
  2390: v_fma_mix_f32 v77, v80, v91, v77 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2398: v_fmac_f32_e32 v86, v75, v75
  239c: s_waitcnt vmcnt(0)
  23a0: v_fma_mix_f32 v87, v66, v92, v87 op_sel_hi:[1,0,0]
  23a8: v_fma_mix_f32 v78, v65, v92, v78 op_sel_hi:[1,0,0]
  23b0: v_fma_mix_f32 v65, v65, v92, v77 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  23b8: v_rsq_f32_e32 v88, v86
  23bc: v_fma_mix_f32 v66, v66, v91, v87 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  23c4: v_sqrt_f32_e32 v83, v86
  23c8: v_mul_legacy_f32_e64 v79, v73, -v88
  23d0: v_mul_legacy_f32_e64 v80, v74, -v88
  23d8: v_mul_legacy_f32_e32 v75, v75, v88
  23dc: v_max_f32_e64 v89, |v79|, |v80|
  23e4: v_min_f32_e64 v90, |v79|, |v80|
  23ec: v_cmp_lt_f32_e64 vcc_lo, |v79|, |v80|
  23f4: v_and_b32_e32 v79, 0x80000000, v79                   ; 0x80000000=-0f
  23fc: v_and_b32_e32 v80, 0x80000000, v80                   ; 0x80000000=-0f
  2404: v_add_f32_e32 v89, 0x1f800000, v89                   ; 0x1f800000=f16(0,0.0073242)
  240c: v_rcp_f32_e32 v89, v89
  2410: v_mul_legacy_f32_e32 v89, v90, v89
  2414: v_fma_f32 v90, v89, s21, 0x3d2ba368                  ; 0x3d2ba368=0.04190388f
  2420: s_mov_b32 s21, 0xc00000
  2428: v_fmaak_f32 v90, v90, v89, 0x3db4962e                ; 0x3db4962e=0.08817707f
  2430: v_fmaak_f32 v90, v90, v89, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  2438: v_fmaak_f32 v90, v90, v89, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  2440: v_fmaak_f32 v90, v90, v89, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  2448: v_fmaak_f32 v93, v90, v89, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  2450: v_fma_f32 v89, -v90, v89, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  245c: v_sub_f32_e64 v90, 1.0, |v75|
  2464: v_cndmask_b32_e32 v89, v93, v89, vcc_lo
  2468: v_sqrt_f32_e32 v90, v90
  246c: v_cmp_lt_f32_e32 vcc_lo, 0x80000000, v75             ; 0x80000000=-0f
  2474: v_fma_f32 v77, v90, -v89, v90
  247c: v_fma_f32 v92, -v89, v90, 1.0
  2484: v_mul_legacy_f32_e32 v89, v89, v90
  2488: v_sub_f32_e32 v90, 1.0, v77
  248c: v_cndmask_b32_e32 v77, v77, v92, vcc_lo
  2490: v_mul_legacy_f32_e32 v92, v38, v38
  2494: v_cndmask_b32_e32 v89, v89, v90, vcc_lo
  2498: v_xor_b32_e32 v93, v77, v79
  249c: v_add_f32_e32 v77, 4.0, v85
  24a0: v_mul_legacy_f32_e32 v90, 0x3f5bab79, v39            ; 0x3f5bab79=0.8580852f
  24a8: v_add_f32_e32 v79, 4.0, v84
  24ac: v_xor_b32_e32 v80, v89, v80
  24b0: v_fma_f32 v89, v39, v39, -v92
  24b8: v_fmac_f32_e32 v77, 4.0, v93
  24bc: v_mul_legacy_f32_e32 v87, v90, v37
  24c0: v_mul_legacy_f32_e32 v90, v90, v38
  24c4: v_fmac_f32_e32 v79, 4.0, v80
  24c8: v_mul_legacy_f32_e32 v89, 0x3edbab79, v89            ; 0x3edbab79=0.4290426f
  24d0: s_waitcnt lgkmcnt(0)
  24d4: v_mul_legacy_f32_e32 v77, s24, v77
  24d8: v_fma_mix_f32 v78, v67, v87, v78 op_sel_hi:[1,0,0]
  24e0: v_fma_mix_f32 v91, v67, v87, v65 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  24e8: v_mul_legacy_f32_e32 v79, s25, v79
  24ec: v_fma_mix_f32 v87, v68, v87, v66 op_sel_hi:[1,0,0]
  24f4: v_fma_mix_f32 v92, v68, v89, v78 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  24fc: v_fma_f32 v78, v63, 4.0, 4.0
  2504: image_gather4_lz v[65:68], [v77,v79], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2510: v_nop
  2514: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  251c: v_fma_f32 v77, v61, 4.0, 4.0
  2524: v_add_f32_e32 v78, v78, v84
  2528: v_mul_legacy_f32_e32 v84, 0x3f5bab79, v38            ; 0x3f5bab79=0.8580852f
  2530: v_add_f32_e32 v77, v77, v85
  2534: v_mul_legacy_f32_e32 v85, v37, v37
  2538: v_mul_legacy_f32_e32 v78, s25, v78
  253c: v_mul_legacy_f32_e32 v84, v84, v37
  2540: v_mul_legacy_f32_e32 v77, s24, v77
  2544: v_fma_mix_f32 v91, v69, v84, v91 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  254c: v_fma_mix_f32 v87, v70, v84, v87 op_sel_hi:[1,0,0]
  2554: v_fma_mix_f32 v69, v69, v84, v92 op_sel_hi:[1,0,0]
  255c: v_fma_mix_f32 v70, v70, v89, v91 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2564: s_waitcnt lgkmcnt(0)
  2568: image_sample_lz v[77:79], [v77,v78], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2574: v_nop
  2578: s_buffer_load_dword s8, s[16:19], 8
  2580: v_fma_mix_f32 v84, v72, v90, v87 op_sel_hi:[1,0,0]
  2588: s_mov_b32 s9, 0x3f3e3d6f                             ; 0x3f3e3d6f=0.7431249f
  2590: v_fma_mix_f32 v69, v71, v90, v69 op_sel_hi:[1,0,0]
  2598: v_fma_f32 v85, v85, s9, 0xbe7da73e                   ; 0xbe7da73e=-0.2477083f
  25a4: v_fma_mix_f32 v70, v71, v90, v70 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25ac: v_fma_mix_f32 v71, v72, v89, v84 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25b4: v_mul_legacy_f32_e32 v72, v88, v73
  25b8: v_mul_legacy_f32_e32 v73, v88, v74
  25bc: v_fma_f32 v74, v93, 4.0, 0x40600000                  ; 0x40600000=3.5f
  25c8: v_fma_mix_f32 v70, v81, v85, v70 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25d0: v_fma_mix_f32 v69, v81, v85, v69 op_sel_hi:[1,0,0]
  25d8: v_fma_mix_f32 v71, v82, v85, v71 op_sel_hi:[1,0,0]
  25e0: v_mul_legacy_f32_e32 v73, v73, v38
  25e4: v_fract_f32_e32 v74, v74
  25e8: v_max_f32_e32 v70, 0, v70
  25ec: v_max_f32_e32 v69, 0, v69
  25f0: v_max_f32_e32 v71, 0, v71
  25f4: v_fmac_f32_e32 v73, v72, v39
  25f8: s_mov_b32 s9, exec_lo
  25fc: v_fmac_f32_e32 v73, v75, v37
  2600: s_waitcnt vmcnt(1)
  2604: v_min_f32_e64 v65, |v65|, v76
  260c: v_min_f32_e64 v66, |v66|, v76
  2614: v_min_f32_e64 v67, |v67|, v76
  261c: v_min_f32_e64 v68, |v68|, v76
  2624: v_fma_f32 v76, v80, 4.0, 0x40600000                  ; 0x40600000=3.5f
  2630: v_sub_f32_e32 v66, v66, v65
  2634: v_sub_f32_e32 v67, v67, v68
  2638: v_fmac_f32_e32 v65, v66, v74
  263c: s_waitcnt lgkmcnt(0)
  2640: v_mul_legacy_f32_e32 v66, s8, v69
  2644: v_fmac_f32_e32 v68, v67, v74
  2648: v_mul_legacy_f32_e32 v67, s8, v70
  264c: v_fract_f32_e32 v70, v76
  2650: v_mul_legacy_f32_e32 v69, s8, v71
  2654: v_log_f32_e64 v66, v66 div:2
  265c: v_sub_f32_e32 v65, v65, v68
  2660: s_waitcnt vmcnt(0)
  2664: v_mul_legacy_f32_e32 v76, s8, v77
  2668: v_log_f32_e64 v67, v67 div:2
  2670: v_fmac_f32_e32 v68, v65, v70
  2674: v_mul_legacy_f32_e32 v77, s8, v78
  2678: v_mul_legacy_f32_e32 v78, s8, v79
  267c: v_log_f32_e64 v69, v69 div:2
  2684: v_cmp_ge_f32_e32 vcc_lo, v68, v83
  2688: v_max_f32_e32 v68, 0, v73
  268c: v_exp_f32_e32 v73, v66
  2690: v_cndmask_b32_e64 v65, 0, 1.0, vcc_lo
  2698: v_cmp_eq_u32_e32 vcc_lo, 0, v64
  269c: v_exp_f32_e32 v74, v67
  26a0: v_max_f32_e32 v65, 0, v65
  26a4: v_cndmask_b32_e32 v64, 0x1ffd, v55, vcc_lo
  26ac: v_exp_f32_e32 v75, v69
  26b0: v_mul_legacy_f32_e32 v55, v65, v68
  26b4: v_cmpx_eq_u32_e32 0x1fff, v10
  26bc: s_cbranch_execz 11                                   ; -> L_26ec
  26c0: v_cmp_ne_u32_e32 vcc_lo, 0, v64
  26c4: v_cmp_ne_u32_e64 s8, 0x1ffd, v64
  26d0: s_and_b32 s8, vcc_lo, s8
  26d4: s_and_saveexec_b32 s8, s8
  26d8: v_mul_legacy_f32_e32 v64, v55, v31
  26dc: s_andn2_b32 exec_lo, s8, exec_lo
  26e0: v_sub_f32_e32 v64, 1.0, v31
  26e4: v_mul_legacy_f32_e32 v64, v55, v64
  26e8: s_mov_b32 exec_lo, s8
L_26ec:
  26ec: s_andn2_b32 exec_lo, s9, exec_lo
  26f0: v_cmp_eq_u32_e32 vcc_lo, v64, v10
  26f4: v_cndmask_b32_e64 v64, 0, 1.0, vcc_lo
  26fc: v_cmp_eq_u32_e32 vcc_lo, 0x1ffe, v10
  2704: v_mul_legacy_f32_e32 v64, v55, v64
  2708: v_cndmask_b32_e32 v64, v64, v55, vcc_lo
  270c: s_mov_b32 exec_lo, s9
  2710: v_mul_legacy_f32_e32 v55, v64, v64
  2714: v_cmp_gt_f32_e32 vcc_lo, 0x3e4ccccd, v64             ; 0x3e4ccccd=0.2f
  271c: v_mov_b32_e32 v82, v60
  2720: v_mul_legacy_f32_e32 v55, 0x41c7ffff, v55            ; 0x41c7ffff=25f
  2728: v_mul_legacy_f32_e32 v55, v55, v64
  272c: v_cndmask_b32_e32 v81, v64, v55, vcc_lo
  2730: v_mul_legacy_f32_e32 v54, v81, v54
L_2734:
  2734: s_mov_b32 exec_lo, s37
  2738: s_mov_b32 s37, exec_lo
  273c: v_cmpx_gt_f32_e32 0x3c23d70a, v81                    ; 0x3c23d70a=0.01f
  2744: s_cbranch_execz 0x1c8                                ; -> L_2e68
  2748: v_mul_legacy_f32_e32 v65, v38, v38
  274c: v_mul_legacy_f32_e32 v67, 0x3f5bab79, v38            ; 0x3f5bab79=0.8580852f
  2754: v_mul_legacy_f32_e32 v68, 0x3f5bab79, v39            ; 0x3f5bab79=0.8580852f
  275c: v_mul_legacy_f32_e32 v70, v37, v37
  2760: v_lshlrev_b32_e32 v71, 4, v62
  2764: v_fma_f32 v69, v39, v39, -v65
  276c: s_mov_b32 s8, 0x3f3e3d6f                             ; 0x3f3e3d6f=0.7431249f
  2774: v_mul_legacy_f32_e32 v66, v68, v37
  2778: v_fma_f32 v62, v70, s8, 0xbe7da73e                   ; 0xbe7da73e=-0.2477083f
  2784: v_add_nc_u32_e32 v70, 0x594, v71
  278c: v_mul_legacy_f32_e32 v55, 0x3f82fc67, v38            ; 0x3f82fc67=1.023328f
  2794: v_mul_legacy_f32_e32 v64, 0x3f82fc67, v37            ; 0x3f82fc67=1.023328f
  279c: v_mul_legacy_f32_e32 v65, 0x3f82fc67, v39            ; 0x3f82fc67=1.023328f
  27a4: v_mul_legacy_f32_e32 v67, v67, v37
  27a8: v_mul_legacy_f32_e32 v68, v68, v38
  27ac: v_mul_legacy_f32_e32 v69, 0x3edbab79, v69            ; 0x3edbab79=0.4290426f
  27b4: v_fma_f32 v61, v61, 4.0, 4.0
  27bc: v_fma_f32 v63, v63, 4.0, 4.0
  27c4: v_add_nc_u32_e32 v71, 0x5e4, v71
  27cc: v_cmp_eq_u32_e32 vcc_lo, 0x1fff, v10
  27d4: v_cmp_eq_u32_e64 s8, 0x1ffe, v10
  27e0: v_sub_f32_e32 v72, 1.0, v31
  27e4: s_mov_b32 s38, exec_lo
  27e8: s_mov_b32 s39, exec_lo
  27ec: s_mov_b32 s42, 0
  27f0: s_branch 3                                           ; -> L_2800
  27f4: s_nop 0
L_27f8:
  27f8: s_and_b32 exec_lo, s9, s39
  27fc: s_nop 0
L_2800:
  2800: s_lshr_b32 s12, s42, 2
  2804: s_bfe_u32 s13, s42, 0x10001
  280c: s_and_b32 s16, s42, 1
  2810: v_cmp_ne_u32_e64 s9, s12, v46
  2818: v_cmp_ne_u32_e64 s10, s13, v45
  2820: v_cmp_ne_u32_e64 s11, s16, v44
  2828: s_or_b32 s9, s9, s10
  282c: s_or_b32 s9, s11, s9
  2830: s_and_saveexec_b32 s40, s9
  2834: s_cbranch_execz 0x180                                ; -> L_2e38
  2838: v_add_nc_u32_e32 v54, s12, v47
  283c: v_add_nc_u32_e32 v60, s13, v48
  2840: s_load_dwordx4 s[12:15], s[4:5], 0x2c0
  2848: v_mov_b32_e32 v81, 0
  284c: v_med3_i32 v84, v54, 0, s31
  2854: v_med3_i32 v85, v60, 0, s31
  285c: v_add_nc_u32_e32 v60, s16, v52
  2860: s_load_dwordx4 s[16:19], s[4:5], 0x420
  2868: v_mov_b32_e32 v74, v81
  286c: v_mul_lo_u32 v54, s75, v84
  2874: v_mul_lo_u32 v73, s75, v85
  287c: v_med3_i32 v86, v60, 0, s36
  2884: v_mov_b32_e32 v75, v81
  2888: v_mov_b32_e32 v76, v81
  288c: v_mov_b32_e32 v77, v81
  2890: v_mov_b32_e32 v78, v81
  2894: v_mov_b32_e32 v82, v81
  2898: v_mul_lo_u32 v54, v54, s74
  28a0: v_add_nc_u32_e32 v60, v73, v86
  28a4: v_add3_u32 v54, v60, v54, v53
  28ac: s_waitcnt lgkmcnt(0)
  28b0: buffer_load_format_x v79, v54, s[12:15], 0 idxen
  28b8: buffer_load_format_x v54, v54, s[16:19], 0 idxen
  28c0: s_waitcnt vmcnt(1)
  28c4: v_lshrrev_b32_e32 v80, 29, v79
  28c8: v_bfe_u32 v60, v79, 29, 1
  28d0: s_waitcnt vmcnt(0)
  28d4: v_cmp_gt_f32_e64 s12, 1.0, v54
  28dc: v_cmp_lt_f32_e64 s11, 0, v54
  28e4: v_cmp_eq_u32_e64 s9, -1, v79
  28ec: v_and_b32_e32 v73, 1, v80
  28f0: v_cmp_eq_u32_e64 s13, 0, v60
  28f8: v_and_b32_e32 v83, 0x1ffff, v79
  2900: v_cndmask_b32_e64 v60, 0, 1.0, s11
  2908: v_cmp_eq_u32_e64 s10, 1, v73
  2910: s_and_b32 s12, s13, s12
  2914: v_mov_b32_e32 v73, v81
  2918: v_cndmask_b32_e64 v54, 0, 1.0, s12
  2920: s_or_b32 s9, s9, s10
  2924: s_xor_b32 s9, s9, -1
  2928: s_and_saveexec_b32 s41, s9
  292c: s_cbranch_execz 0x142                                ; -> L_2e38
  2930: s_load_dwordx4 s[24:27], s[4:5], 0x280
  2938: s_load_dwordx8 s[12:19], s[4:5], 0x820
  2940: v_cvt_f32_u32_e32 v81, v85
  2944: v_rcp_f32_e32 v78, v110
  2948: v_cvt_f32_u32_e32 v82, v84
  294c: v_cvt_f32_u32_e32 v84, v86
  2950: s_load_dwordx4 s[20:23], s[4:5], 0x100
  2958: v_add_f32_e32 v81, 0.5, v81
  295c: s_load_dwordx4 s[32:35], s[4:5], 0x220
  2964: v_add_f32_e32 v82, 0.5, v82
  2968: v_add_f32_e32 v89, 0.5, v84
  296c: v_mul_legacy_f32_e32 v81, v81, v78
  2970: v_mul_legacy_f32_e32 v82, v82, v78
  2974: v_fma_f32 v81, v81, 2.0, -1.0
  297c: v_fma_f32 v82, v82, 2.0, -1.0
  2984: s_waitcnt lgkmcnt(0)
  2988: buffer_load_dwordx4 v[73:76], v70, s[24:27], 0 offen
  2990: buffer_load_dword v77, v71, s[24:27], 0 offen offset:12
  2998: v_readlane_b32 s9, v112, 4
  29a0: s_buffer_load_dwordx2 s[10:11], s[24:27], 0x6d4
  29a8: s_mov_b32 s27, 0
  29ac: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  29b4: buffer_load_dwordx4 v[84:87], v83, s[20:23], 0 idxen
  29bc: v_rcp_f32_e32 v88, s9
  29c0: s_mov_b32 s9, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  29c8: s_mov_b32 s25, 0xc00000
  29d0: s_movk_i32 s24, 0x92
  29d4: s_buffer_load_dword s32, s[32:35], 8
  29dc: v_mul_legacy_f32_e32 v88, v89, v88
  29e0: v_and_b32_e32 v89, 0x7f, v79
  29e8: v_bfe_u32 v79, v79, 17, 12
  29f0: s_waitcnt vmcnt(2)
  29f4: v_fmac_f32_e32 v74, v76, v81
  29f8: v_fmac_f32_e32 v73, v76, v82
  29fc: v_fma_f32 v81, v88, 2.0, -1.0
  2a04: v_mul_legacy_f32_e32 v76, 0x405db3d7, v76            ; 0x405db3d7=3.464102f
  2a0c: v_sub_f32_e32 v100, v74, v23
  2a10: s_waitcnt vmcnt(1)
  2a14: v_fma_f32 v74, v77, v81, v75
  2a1c: v_sub_f32_e32 v75, v73, v22
  2a20: v_mul_legacy_f32_e32 v76, v76, v78
  2a24: v_mul_legacy_f32_e32 v77, v100, v100
  2a28: v_sub_f32_e32 v73, v74, v24
  2a2c: v_fmac_f32_e32 v77, v75, v75
  2a30: v_fmac_f32_e32 v77, v73, v73
  2a34: v_rsq_f32_e32 v101, v77
  2a38: v_sqrt_f32_e32 v77, v77
  2a3c: v_mul_legacy_f32_e64 v81, v75, -v101
  2a44: v_mul_legacy_f32_e64 v74, v100, -v101
  2a4c: v_mul_legacy_f32_e32 v102, v73, v101
  2a50: v_mul_legacy_f32_e32 v75, v101, v75
  2a54: v_max_f32_e64 v82, |v81|, |v74|
  2a5c: v_min_f32_e64 v88, |v81|, |v74|
  2a64: v_add_f32_e32 v82, 0x1f800000, v82                   ; 0x1f800000=f16(0,0.0073242)
  2a6c: v_rcp_f32_e32 v82, v82
  2a70: v_mul_legacy_f32_e32 v82, v88, v82
  2a74: v_fma_f32 v88, v82, s9, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  2a80: v_cmp_lt_f32_e64 s9, |v81|, |v74|
  2a88: v_and_b32_e32 v74, 0x80000000, v74                   ; 0x80000000=-0f
  2a90: v_and_b32_e32 v81, 0x80000000, v81                   ; 0x80000000=-0f
  2a98: v_fma_f32 v88, v88, v82, 0x3db4962e                  ; 0x3db4962e=0.08817707f
  2aa4: v_fma_f32 v88, v88, v82, 0xbe7d450e                  ; 0xbe7d450e=-0.2473337f
  2ab0: v_fma_f32 v73, v88, v82, 0x3bc9c25a                  ; 0x3bc9c25a=0.006157202f
  2abc: v_sub_f32_e64 v88, 1.0, |v102|
  2ac4: v_fma_f32 v73, v73, v82, 0x3f22dfbe                  ; 0x3f22dfbe=0.6362265f
  2ad0: v_sqrt_f32_e32 v92, v88
  2ad4: v_fma_f32 v88, -v73, v82, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  2ae0: v_fma_f32 v73, v73, v82, 0x36887c4b                  ; 0x36887c4b=4.067585e-06f
  2aec: v_lshrrev_b32_e32 v82, 7, v83
  2af0: v_cndmask_b32_e64 v73, v73, v88, s9
  2af8: v_mul_u32_u24_e32 v82, 10, v82
  2afc: v_mul_u32_u24_e32 v88, 10, v89
  2b00: v_cmp_lt_f32_e64 s9, 0x80000000, v102                ; 0x80000000=-0f
  2b0c: v_fma_f32 v93, v92, -v73, v92
  2b14: v_or_b32_e32 v82, 1, v82
  2b18: v_or_b32_e32 v94, 1, v88
  2b1c: v_mul_legacy_f32_e32 v95, v73, v92
  2b20: v_fma_f32 v73, -v73, v92, 1.0
  2b28: v_sub_f32_e32 v92, 1.0, v93
  2b2c: buffer_load_dwordx4 v[88:91], v83, s[20:23], 0 idxen offset:16
  2b34: v_cvt_f32_u32_e32 v103, v94
  2b38: v_cvt_f32_u32_e32 v82, v82
  2b3c: v_cndmask_b32_e64 v73, v93, v73, s9
  2b44: v_cndmask_b32_e64 v92, v95, v92, s9
  2b4c: s_mov_b32 s9, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  2b54: v_add_f32_e32 v97, 4.0, v103
  2b58: v_add_f32_e32 v96, 4.0, v82
  2b5c: v_xor_b32_e32 v104, v73, v81
  2b60: v_xor_b32_e32 v105, v92, v74
  2b64: buffer_load_dwordx4 v[92:95], v83, s[20:23], 0 idxen offset:32
  2b6c: v_add_f32_e32 v81, v63, v82
  2b70: v_add_f32_e32 v82, v61, v103
  2b74: v_fmac_f32_e32 v97, 4.0, v104
  2b78: v_fmac_f32_e32 v96, 4.0, v105
  2b7c: s_waitcnt vmcnt(2)
  2b80: v_fma_mix_f32 v103, v85, s9, 0 op_sel_hi:[1,0,0]
  2b88: s_waitcnt lgkmcnt(0)
  2b8c: v_mul_legacy_f32_e32 v81, s11, v81
  2b90: v_mul_legacy_f32_e32 v82, s10, v82
  2b94: v_mul_legacy_f32_e32 v73, s10, v97
  2b98: v_mul_legacy_f32_e32 v74, s11, v96
  2b9c: v_fma_mix_f32 v106, v84, s9, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2ba4: v_fma_mix_f32 v84, v84, s9, 0 op_sel_hi:[1,0,0]
  2bac: v_fma_mix_f32 v103, v87, v55, v103 op_sel_hi:[1,0,0]
  2bb4: image_gather4_lz v[96:99], [v73,v74], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2bc0: buffer_load_dwordx2 v[73:74], v83, s[20:23], 0 idxen offset:48
  2bc8: v_nop
  2bcc: s_load_dwordx8 s[12:19], s[4:5], 0x8a0
  2bd4: v_fma_mix_f32 v84, v85, v65, v84 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2bdc: v_fma_mix_f32 v85, v86, v55, v106 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2be4: v_fma_mix_f32 v84, v86, v55, v84 op_sel_hi:[1,0,0]
  2bec: v_fma_mix_f32 v85, v87, v65, v85 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2bf4: s_waitcnt lgkmcnt(0)
  2bf8: image_sample_lz v[81:83], [v82,v81], s[12:19], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c04: s_waitcnt vmcnt(4)
  2c08: v_fma_mix_f32 v103, v89, v64, v103 op_sel_hi:[1,0,0]
  2c10: v_fma_mix_f32 v84, v88, v64, v84 op_sel_hi:[1,0,0]
  2c18: v_fma_mix_f32 v85, v88, v64, v85 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2c20: v_fma_mix_f32 v86, v89, v65, v103 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2c28: v_fma_mix_f32 v84, v90, v66, v84 op_sel_hi:[1,0,0]
  2c30: v_fma_mix_f32 v85, v90, v66, v85 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2c38: v_fma_mix_f32 v86, v91, v66, v86 op_sel_hi:[1,0,0]
  2c40: v_fma_mix_f32 v84, v91, v69, v84 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2c48: s_waitcnt vmcnt(3)
  2c4c: v_fma_mix_f32 v85, v92, v67, v85 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2c54: v_fma_mix_f32 v86, v93, v67, v86 op_sel_hi:[1,0,0]
  2c5c: v_fma_mix_f32 v84, v92, v67, v84 op_sel_hi:[1,0,0]
  2c64: v_fma_mix_f32 v85, v93, v69, v85 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2c6c: v_fma_mix_f32 v78, v95, v68, v86 op_sel_hi:[1,0,0]
  2c74: v_fma_mix_f32 v84, v94, v68, v84 op_sel_hi:[1,0,0]
  2c7c: v_fma_mix_f32 v85, v94, v68, v85 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2c84: v_fma_f32 v86, v104, 4.0, 0x40600000                 ; 0x40600000=3.5f
  2c90: s_waitcnt vmcnt(2)
  2c94: v_min_f32_e64 v87, |v99|, v76
  2c9c: v_fma_mix_f32 v78, v95, v69, v78 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2ca4: v_min_f32_e64 v88, |v98|, v76
  2cac: v_min_f32_e64 v89, |v97|, v76
  2cb4: v_min_f32_e64 v76, |v96|, v76
  2cbc: s_waitcnt vmcnt(1)
  2cc0: v_fma_mix_f32 v74, v74, v62, v78 op_sel_hi:[1,0,0]
  2cc8: v_fma_mix_f32 v78, v73, v62, v85 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2cd0: v_fma_mix_f32 v73, v73, v62, v84 op_sel_hi:[1,0,0]
  2cd8: v_fract_f32_e32 v84, v86
  2cdc: v_sub_f32_e32 v85, v89, v76
  2ce0: v_sub_f32_e32 v86, v88, v87
  2ce4: v_fma_f32 v89, v105, 4.0, 0x40600000                 ; 0x40600000=3.5f
  2cf0: v_max_f32_e32 v73, 0, v73
  2cf4: v_max_f32_e32 v78, 0, v78
  2cf8: v_fmac_f32_e32 v76, v85, v84
  2cfc: v_fmac_f32_e32 v87, v86, v84
  2d00: v_max_f32_e32 v74, 0, v74
  2d04: v_mul_legacy_f32_e32 v88, v101, v100
  2d08: v_fract_f32_e32 v85, v89
  2d0c: v_mul_legacy_f32_e32 v78, s32, v78
  2d10: v_sub_f32_e32 v76, v76, v87
  2d14: v_mul_legacy_f32_e32 v74, s32, v74
  2d18: v_mul_legacy_f32_e32 v84, v88, v38
  2d1c: v_mul_legacy_f32_e32 v73, s32, v73
  2d20: v_log_f32_e64 v78, v78 div:2
  2d28: v_fmac_f32_e32 v87, v76, v85
  2d2c: v_fmac_f32_e32 v84, v75, v39
  2d30: v_log_f32_e64 v73, v73 div:2
  2d38: v_cmp_ge_f32_e64 s9, v87, v77
  2d40: v_and_b32_e32 v77, 4, v80
  2d44: v_fmac_f32_e32 v84, v102, v37
  2d48: v_log_f32_e64 v74, v74 div:2
  2d50: v_cndmask_b32_e64 v76, 0, 1.0, s9
  2d58: v_cmp_eq_u32_e64 s9, 0, v77
  2d60: v_max_f32_e32 v84, 0, v84
  2d64: s_waitcnt vmcnt(0)
  2d68: v_mul_legacy_f32_e32 v77, s32, v82
  2d6c: v_exp_f32_e32 v73, v73
  2d70: v_max_f32_e32 v85, 0, v76
  2d74: v_cndmask_b32_e64 v80, 0x1ffd, v79, s9
  2d80: v_mul_legacy_f32_e32 v76, s32, v81
  2d84: v_exp_f32_e32 v75, v74
  2d88: v_mul_legacy_f32_e32 v79, v85, v84
  2d8c: v_exp_f32_e32 v74, v78
  2d90: v_mul_legacy_f32_e32 v78, s32, v83
  2d94: s_and_saveexec_b32 s11, vcc_lo
  2d98: s_cbranch_execz 17                                   ; -> L_2de0
  2d9c: s_nop 0
  2da0: v_cmp_ne_u32_e64 s9, 0, v80
  2da8: v_cmp_ne_u32_e64 s10, 0x1ffd, v80
  2db4: s_and_b32 s9, s9, s10
  2db8: s_and_saveexec_b32 s9, s9
  2dbc: s_nop 0
  2dc0: v_mul_legacy_f32_e32 v80, v79, v31
  2dc4: s_nop 0
  2dc8: s_andn2_b32 exec_lo, s9, exec_lo
  2dcc: s_nop 0
  2dd0: v_mul_legacy_f32_e32 v80, v79, v72
  2dd4: s_nop 0
  2dd8: s_mov_b32 exec_lo, s9
  2ddc: s_nop 0
L_2de0:
  2de0: s_andn2_b32 exec_lo, s11, exec_lo
  2de4: s_nop 0
  2de8: v_cmp_eq_u32_e64 s9, v80, v10
  2df0: v_cndmask_b32_e64 v80, 0, 1.0, s9
  2df8: v_mul_legacy_f32_e32 v80, v79, v80
  2dfc: v_cndmask_b32_e64 v80, v80, v79, s8
  2e04: s_nop 0
  2e08: s_mov_b32 exec_lo, s11
  2e0c: v_mul_legacy_f32_e32 v79, v80, v80
  2e10: v_cmp_gt_f32_e64 s9, 0x3e4ccccd, v80                 ; 0x3e4ccccd=0.2f
  2e1c: v_mov_b32_e32 v82, v60
  2e20: v_mul_legacy_f32_e32 v79, 0x41c7ffff, v79            ; 0x41c7ffff=25f
  2e28: v_mul_legacy_f32_e32 v79, v79, v80
  2e2c: v_cndmask_b32_e64 v81, v80, v79, s9
  2e34: v_mul_legacy_f32_e32 v54, v81, v54
L_2e38:
  2e38: s_mov_b32 exec_lo, s40
  2e3c: s_add_i32 s42, s42, 1
  2e40: v_cmp_le_f32_e64 s9, 0x3c23d70a, v81                 ; 0x3c23d70a=0.01f
  2e4c: s_cmp_gt_u32 s42, 7
  2e50: s_cselect_b32 s10, exec_lo, 0
  2e54: s_or_b32 s9, s9, s10
  2e58: s_and_saveexec_b32 s9, s9
  2e5c: s_nop 0
  2e60: s_andn2_b32 s39, s39, exec_lo
  2e64: s_cbranch_scc1 -412                                  ; -> L_27f8
L_2e68:
  2e68: s_mov_b32 exec_lo, s37
  2e6c: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v81             ; 0x3c23d70a=0.01f
  2e74: v_cndmask_b32_e64 v47, 0, 1.0, vcc_lo
  2e7c: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v54             ; 0x3c23d70a=0.01f
  2e84: v_mul_legacy_f32_e32 v53, v47, v76
  2e88: v_cndmask_b32_e64 v48, 0, 1.0, vcc_lo
  2e90: v_mul_legacy_f32_e32 v54, v47, v77
  2e94: v_mul_legacy_f32_e32 v55, v47, v78
  2e98: v_mul_legacy_f32_e32 v52, v47, v73
  2e9c: v_mul_legacy_f32_e32 v64, v47, v74
  2ea0: v_mul_legacy_f32_e32 v65, v47, v75
  2ea4: v_mul_legacy_f32_e32 v66, v48, v82
L_2ea8:
  2ea8: s_mov_b32 exec_lo, s30
  2eac: v_cmp_eq_f32_e32 vcc_lo, 0, v47
  2eb0: v_mul_legacy_f32_e32 v44, v52, v52
  2eb4: v_mul_legacy_f32_e32 v45, v64, v64
  2eb8: v_mul_legacy_f32_e32 v24, v65, v65
  2ebc: s_mov_b32 s8, exec_lo
  2ec0: v_cndmask_b32_e32 v52, v66, v60, vcc_lo
  2ec4: v_cmpx_eq_f32_e32 0, v48
  2ec8: v_mov_b32_e32 v52, 0
  2ecc: s_mov_b32 s9, exec_lo
  2ed0: v_cmpx_lt_f32_e32 1.0, v43
  2ed4: v_add_f32_e32 v46, 0xbf733333, v43                   ; 0xbf733333=-0.95f
  2edc: v_cndmask_b32_e64 v47, 0, 1.0, s1
  2ee4: v_mul_legacy_f32_e64 v46, 0x419ffffe, v46 clamp      ; 0x419ffffe=20f
  2ef0: v_mul_legacy_f32_e32 v47, v33, v47
  2ef4: v_mul_legacy_f32_e32 v52, v47, v46
  2ef8: s_mov_b32 exec_lo, s8
  2efc: v_add_f32_e32 v43, 0xbf733333, v43                   ; 0xbf733333=-0.95f
  2f04: s_or_b32 s8, s2, s0
  2f08: v_mul_legacy_f32_e64 v43, 0x419ffffe, v43 clamp      ; 0x419ffffe=20f
  2f14: v_cmp_nlt_f32_e32 vcc_lo, 0, v43
  2f18: s_or_b32 s8, s8, vcc_lo
  2f1c: s_xor_b32 s8, s8, -1
  2f20: s_and_saveexec_b32 s20, s8
  2f24: s_cbranch_execz 0x83                                 ; -> L_3134
  2f28: s_load_dwordx4 s[8:11], s[4:5], 0x220
  2f30: s_load_dwordx4 s[12:15], s[4:5], 0x280
  2f38: v_mov_b32_e32 v46, 0
  2f3c: v_mov_b32_e32 v47, 1.0
  2f40: v_mul_legacy_f32_e32 v84, 0x3f82fc67, v37            ; 0x3f82fc67=1.023328f
  2f48: s_waitcnt lgkmcnt(0)
  2f4c: s_buffer_load_dword s21, s[8:11], 8
  2f54: s_buffer_load_dwordx4 s[16:19], s[12:15], 0x7cc
  2f5c: s_load_dwordx8 s[8:15], s[4:5], 0x680
  2f64: s_waitcnt lgkmcnt(0)
  2f68: s_mov_b32 s19, 0
  2f6c: v_fma_f32 v22, s18, v22, s16
  2f74: v_fma_f32 v23, s18, v23, s17
  2f7c: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2f84: s_mov_b32 s17, 0xc00000
  2f8c: s_movk_i32 s16, 0x92
  2f90: image_sample_lz v[60:63], [v22,v23,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  2f9c: v_mov_b32_e32 v46, 2.0
  2fa0: image_sample_lz v[64:67], [v22,v23,v47], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  2fac: image_sample_lz v[68:71], [v22,v23,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  2fb8: v_mov_b32_e32 v46, 0x40400000                        ; 0x40400000=3f
  2fc0: v_mov_b32_e32 v47, 4.0
  2fc4: image_sample_lz v[72:75], [v22,v23,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  2fd0: v_mov_b32_e32 v46, 0x40a00000                        ; 0x40a00000=5f
  2fd8: image_sample_lz v[76:79], [v22,v23,v47], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  2fe4: image_sample_lz v[80:83], [v22,v23,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  2ff0: v_mov_b32_e32 v46, 0x40c00000                        ; 0x40c00000=6f
  2ff8: image_sample_lz v[46:48], [v22,v23,v46], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  3004: v_mul_legacy_f32_e32 v22, 0x3f82fc67, v39            ; 0x3f82fc67=1.023328f
  300c: v_mul_legacy_f32_e32 v23, 0x3f82fc67, v38            ; 0x3f82fc67=1.023328f
  3014: s_mov_b32 s8, 0x3f3e3d6f                             ; 0x3f3e3d6f=0.7431249f
  301c: s_waitcnt vmcnt(6)
  3020: v_mul_legacy_f32_e32 v63, v63, v22
  3024: v_mul_legacy_f32_e32 v62, 0x3f62dfcf, v62            ; 0x3f62dfcf=0.8862275f
  302c: v_mul_legacy_f32_e32 v61, 0x3f62dfcf, v61            ; 0x3f62dfcf=0.8862275f
  3034: v_fmac_f32_e32 v63, 0x3f62dfcf, v60                  ; 0x3f62dfcf=0.8862275f
  303c: s_waitcnt vmcnt(5)
  3040: v_fmac_f32_e32 v62, v66, v23
  3044: v_fmac_f32_e32 v61, v65, v23
  3048: v_mul_legacy_f32_e32 v60, v38, v38
  304c: v_mul_legacy_f32_e32 v65, 0x3f5bab79, v39            ; 0x3f5bab79=0.8580852f
  3054: v_fmac_f32_e32 v63, v64, v23
  3058: s_waitcnt vmcnt(4)
  305c: v_fmac_f32_e32 v62, v70, v84
  3060: v_fmac_f32_e32 v61, v67, v22
  3064: v_fma_f32 v60, v39, v39, -v60
  306c: v_mul_legacy_f32_e32 v23, v65, v37
  3070: v_fmac_f32_e32 v63, v68, v84
  3074: v_fmac_f32_e32 v62, v71, v22
  3078: v_fmac_f32_e32 v61, v69, v84
  307c: v_mul_legacy_f32_e32 v64, 0x3f5bab79, v38            ; 0x3f5bab79=0.8580852f
  3084: v_mul_legacy_f32_e32 v60, 0x3edbab79, v60            ; 0x3edbab79=0.4290426f
  308c: s_waitcnt vmcnt(3)
  3090: v_fmac_f32_e32 v63, v72, v23
  3094: v_fmac_f32_e32 v62, v74, v23
  3098: v_fmac_f32_e32 v61, v73, v23
  309c: v_mul_legacy_f32_e32 v22, v64, v37
  30a0: v_mul_legacy_f32_e32 v23, v65, v38
  30a4: v_fmac_f32_e32 v63, v75, v60
  30a8: v_mul_legacy_f32_e32 v64, v37, v37
  30ac: s_waitcnt vmcnt(2)
  30b0: v_fmac_f32_e32 v61, v77, v22
  30b4: v_fmac_f32_e32 v62, v78, v22
  30b8: v_fmac_f32_e32 v63, v76, v22
  30bc: v_fma_f32 v22, v64, s8, 0xbe7da73e                   ; 0xbe7da73e=-0.2477083f
  30c8: v_fmac_f32_e32 v61, v79, v60
  30cc: s_waitcnt vmcnt(1)
  30d0: v_fmac_f32_e32 v62, v82, v23
  30d4: v_fmac_f32_e32 v63, v80, v23
  30d8: v_fmac_f32_e32 v61, v81, v23
  30dc: v_fmac_f32_e32 v62, v83, v60
  30e0: s_waitcnt vmcnt(0)
  30e4: v_fmac_f32_e32 v63, v46, v22
  30e8: v_fmac_f32_e32 v61, v47, v22
  30ec: v_fmac_f32_e32 v62, v48, v22
  30f0: v_sub_f32_e32 v22, 1.0, v31
  30f4: v_mul_legacy_f32_e32 v23, s21, v63
  30f8: v_mul_legacy_f32_e32 v46, s21, v61
  30fc: v_mul_legacy_f32_e32 v47, s21, v62
  3100: v_mul_legacy_f32_e32 v22, v33, v22
  3104: v_max_f32_e32 v23, 0, v23
  3108: v_max_f32_e32 v46, 0, v46
  310c: v_max_f32_e32 v47, 0, v47
  3110: v_fma_f32 v23, v22, v23, -v44
  3118: v_fma_f32 v46, v22, v46, -v45
  3120: v_fma_f32 v22, v22, v47, -v24
  3128: v_fmac_f32_e32 v44, v23, v43
  312c: v_fmac_f32_e32 v45, v46, v43
  3130: v_fmac_f32_e32 v24, v22, v43
L_3134:
  3134: s_mov_b32 exec_lo, s20
  3138: v_mov_b32_e32 v63, 0
  313c: v_mul_legacy_f32_e32 v60, 0x3ea2f983, v44            ; 0x3ea2f983=0.3183099f
  3144: v_mov_b32_e32 v44, 1.0
  3148: v_mul_legacy_f32_e32 v61, 0x3ea2f983, v45            ; 0x3ea2f983=0.3183099f
  3150: v_mul_legacy_f32_e32 v62, 0x3ea2f983, v24            ; 0x3ea2f983=0.3183099f
  3158: v_mov_b32_e32 v22, v63
  315c: v_mov_b32_e32 v24, v63
  3160: v_mov_b32_e32 v47, v44
  3164: v_mov_b32_e32 v48, v44
  3168: v_mov_b32_e32 v23, v63
  316c: v_mov_b32_e32 v43, v63
  3170: v_mov_b32_e32 v45, v63
  3174: v_mov_b32_e32 v46, v63
  3178: s_and_b32 s8, s96, 4
  317c: s_cmp_eq_u32 s8, 0
  3180: s_cbranch_scc1 0x58c                                 ; -> L_47b4
  3184: s_load_dwordx8 s[8:15], s[4:5], 0x900
  318c: v_mov_b32_e32 v22, 0.5
  3190: s_movk_i32 s16, 0x92
  3194: s_mov_b32 s17, 0xc00000
  319c: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  31a4: s_mov_b32 s19, 0
  31a8: v_mov_b32_e32 v63, 0
  31ac: s_mov_b32 s30, exec_lo
  31b0: s_waitcnt lgkmcnt(0)
  31b4: image_sample_lz v[43:45], [v56,v22], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  31c0: s_waitcnt vmcnt(0)
  31c4: v_sub_f32_e32 v22, v44, v43
  31c8: v_mul_legacy_f32_e32 v43, v45, v60
  31cc: v_mul_legacy_f32_e32 v24, v45, v61
  31d0: v_mul_legacy_f32_e32 v23, v45, v62
  31d4: v_mul_legacy_f32_e32 v22, 0x3d23d70a, v22            ; 0x3d23d70a=0.04f
  31dc: v_cmpx_ne_u32_e32 0, v42
  31e0: s_cbranch_execz 0x4f0                                ; -> L_45a4
  31e4: s_load_dwordx4 s[8:11], s[4:5], 0x280
  31ec: v_mov_b32_e32 v63, 0
  31f0: s_mov_b32 s31, exec_lo
  31f4: s_waitcnt lgkmcnt(0)
  31f8: s_buffer_load_dword s8, s[8:11], 0x7dc
  3200: s_waitcnt lgkmcnt(0)
  3204: v_cmpx_lt_f32_e32 s8, v49
  3208: s_cbranch_execz 0x4e6                                ; -> L_45a4
  320c: v_sub_f32_e32 v44, v14, v39
  3210: v_mov_b32_e32 v45, v34
  3214: v_sub_f32_e32 v46, v13, v38
  3218: v_mov_b32_e32 v47, v35
  321c: v_sub_f32_e32 v56, v12, v37
  3220: v_mov_b32_e32 v48, v36
  3224: v_fmac_f32_e32 v45, 0x3e800000, v44                  ; 0x3e800000=0.25f
  322c: v_readlane_b32 s8, v112, 3
  3234: v_fmac_f32_e32 v47, 0x3e800000, v46                  ; 0x3e800000=0.25f
  323c: v_sub_f32_e32 v44, 0, v37
  3240: v_fmac_f32_e32 v48, 0x3e800000, v56                  ; 0x3e800000=0.25f
  3248: v_fma_f32 v56, s55, v45, s52
  3250: s_mov_b32 s16, exec_lo
  3254: v_fma_f32 v63, s55, v47, s53
  325c: s_mov_b32 s17, exec_lo
  3260: v_fma_f32 v64, s8, v48, s54
  3268: s_mov_b32 s19, 0
  326c: s_branch 22                                          ; -> L_32c8
L_3270:
  3270: s_and_b32 exec_lo, s8, s17
  3274: s_load_dwordx4 s[8:11], s[4:5], 0x280
  327c: s_add_i32 s19, s19, 1
  3280: s_lshl_b32 s12, s19, 4
  3284: s_add_i32 s13, s12, 0x634
  328c: s_add_i32 s18, s12, 0x690
  3294: s_waitcnt lgkmcnt(0)
  3298: s_buffer_load_dwordx4 s[12:15], s[8:11], s13
  32a0: s_buffer_load_dword s8, s[8:11], s18
  32a8: s_waitcnt lgkmcnt(0)
  32ac: v_fma_f32 v56, s15, v45, s12
  32b4: v_fma_f32 v63, s15, v47, s13
  32bc: v_fma_f32 v64, s8, v48, s14
  32c4: s_nop 0
L_32c8:
  32c8: s_mov_b32 null, 0
  32cc: v_cmp_lt_f32_e64 s8, |v56|, 1.0
  32d4: v_cmp_lt_f32_e64 s9, |v63|, 1.0
  32dc: v_cmp_lt_f32_e64 s10, |v64|, 1.0
  32e4: v_mov_b32_e32 v67, s19
  32e8: v_and_b32_e32 v65, 0x7fffffff, v56
  32f0: v_and_b32_e32 v66, 0x7fffffff, v63
  32f8: s_and_b32 s8, s8, s9
  32fc: v_and_b32_e32 v68, 0x7fffffff, v64
  3304: s_and_b32 s8, s8, s10
  3308: s_cmp_le_u32 s45, s19
  330c: s_cselect_b32 s9, exec_lo, 0
  3310: s_or_b32 s8, s8, s9
  3314: s_and_saveexec_b32 s8, s8
  3318: s_andn2_b32 s17, s17, exec_lo
  331c: s_cbranch_scc1 -44                                   ; -> L_3270
  3320: s_mov_b32 exec_lo, s16
  3324: v_fma_f32 v70, v56, 0.5, 0.5
  332c: v_cvt_f32_u32_e32 v56, v67
  3330: v_fma_f32 v63, v63, 0.5, 0.5
  3338: v_cndmask_b32_e64 v46, v10, 0x1ffe, s3
  3344: v_fma_f32 v64, v64, 0.5, 0.5
  334c: v_readlane_b32 s3, v112, 4
  3354: v_cvt_u32_f32_e32 v69, v56
  3358: v_max3_f32 v56, v65, v66, v68
  3360: v_fma_f32 v65, v110, v70, -0.5
  3368: v_fma_f32 v63, v110, v63, -0.5
  3370: v_fma_f32 v64, s3, v64, -0.5
  3378: v_cmp_eq_u32_e32 vcc_lo, s45, v69
  337c: s_mov_b32 s36, exec_lo
  3380: v_max_f32_e32 v66, 0, v65
  3384: v_max_f32_e32 v67, 0, v63
  3388: v_max_f32_e32 v68, 0, v64
  338c: v_cndmask_b32_e32 v56, 0, v56, vcc_lo
  3390: v_floor_f32_e32 v63, v66
  3394: v_fract_f32_e32 v66, v66
  3398: v_floor_f32_e32 v64, v67
  339c: v_fract_f32_e32 v67, v67
  33a0: v_floor_f32_e32 v65, v68
  33a4: v_fract_f32_e32 v68, v68
  33a8: v_cmp_lt_f32_e64 s3, v59, v66
  33b0: v_cmp_lt_f32_e64 s8, v58, v67
  33b8: v_cmp_lt_f32_e32 vcc_lo, v57, v68
  33bc: v_cndmask_b32_e64 v70, 0, 1.0, s3
  33c4: v_cndmask_b32_e64 v57, 0, 1, s3
  33cc: v_cndmask_b32_e64 v71, 0, 1.0, s8
  33d4: v_cndmask_b32_e64 v58, 0, 1, s8
  33dc: v_cndmask_b32_e64 v72, 0, 1.0, vcc_lo
  33e4: v_sub_f32_e32 v70, v70, v66
  33e8: v_cndmask_b32_e64 v59, 0, 1, vcc_lo
  33f0: v_sub_f32_e32 v71, v71, v67
  33f4: v_sub_f32_e32 v72, v72, v68
  33f8: v_mul_legacy_f32_e32 v70, v70, v39
  33fc: v_fma_f32 v70, v71, -v38, -v70
  3404: v_fmac_f32_e32 v70, v72, v44
  3408: v_cmp_gt_f32_e64 s3, 0, v70
  3410: v_xor_b32_e32 v70, 1, v57
  3414: v_cndmask_b32_e64 v73, v57, v70, s3
  341c: v_cvt_f32_ubyte0_e32 v74, v73
  3420: v_sub_f32_e32 v74, v74, v66
  3424: v_mul_legacy_f32_e32 v74, v74, v39
  3428: v_fma_f32 v71, v71, -v38, -v74
  3430: v_fmac_f32_e32 v71, v72, v44
  3434: v_cmp_gt_f32_e64 s3, 0, v71
  343c: v_xor_b32_e32 v71, 1, v58
  3440: v_cndmask_b32_e64 v73, v73, v57, s3
  3448: v_cndmask_b32_e64 v74, v58, v71, s3
  3450: v_cvt_f32_ubyte0_e32 v75, v73
  3454: v_cvt_f32_ubyte0_e32 v76, v74
  3458: v_sub_f32_e32 v75, v75, v66
  345c: v_sub_f32_e32 v76, v76, v67
  3460: v_mul_legacy_f32_e32 v75, v75, v39
  3464: v_fma_f32 v75, v76, -v38, -v75
  346c: v_fmac_f32_e32 v75, v72, v44
  3470: v_cmp_gt_f32_e64 s3, 0, v75
  3478: v_cndmask_b32_e64 v72, v73, v57, s3
  3480: v_cndmask_b32_e64 v73, v74, v58, s3
  3488: s_xor_b32 s3, vcc_lo, s3
  348c: v_cndmask_b32_e64 v77, 0, 1.0, s3
  3494: v_cvt_f32_ubyte0_e32 v75, v72
  3498: v_cvt_f32_ubyte0_e32 v76, v73
  349c: v_cndmask_b32_e64 v74, 0, 1, s3
  34a4: v_sub_f32_e32 v77, v77, v68
  34a8: v_sub_f32_e32 v75, v75, v66
  34ac: v_sub_f32_e32 v76, v76, v67
  34b0: v_mul_legacy_f32_e32 v75, v75, v39
  34b4: v_fma_f32 v75, v76, -v38, -v75
  34bc: v_fmac_f32_e32 v75, v77, v44
  34c0: v_cmp_gt_f32_e32 vcc_lo, 0, v75
  34c4: v_cndmask_b32_e32 v72, v72, v70, vcc_lo
  34c8: v_cndmask_b32_e32 v73, v73, v71, vcc_lo
  34cc: v_cndmask_b32_e32 v74, v74, v59, vcc_lo
  34d0: v_xor_b32_e32 v59, 1, v59
  34d4: v_cvt_f32_ubyte0_e32 v75, v72
  34d8: v_cvt_f32_ubyte0_e32 v76, v73
  34dc: v_cvt_f32_ubyte0_e32 v77, v74
  34e0: v_sub_f32_e32 v75, v75, v66
  34e4: v_sub_f32_e32 v76, v76, v67
  34e8: v_sub_f32_e32 v77, v77, v68
  34ec: v_mul_legacy_f32_e32 v75, v75, v39
  34f0: v_fma_f32 v75, v76, -v38, -v75
  34f8: v_fmac_f32_e32 v75, v77, v44
  34fc: v_cmp_gt_f32_e32 vcc_lo, 0, v75
  3500: v_cndmask_b32_e32 v70, v72, v70, vcc_lo
  3504: v_cndmask_b32_e32 v58, v73, v58, vcc_lo
  3508: v_cndmask_b32_e32 v72, v74, v59, vcc_lo
  350c: v_cvt_f32_i32_e32 v73, v70
  3510: v_cvt_f32_ubyte0_e32 v74, v58
  3514: v_cvt_f32_ubyte0_e32 v75, v72
  3518: v_sub_f32_e32 v66, v73, v66
  351c: v_sub_f32_e32 v67, v74, v67
  3520: v_sub_f32_e32 v68, v75, v68
  3524: v_mul_legacy_f32_e32 v66, v66, v39
  3528: v_fma_f32 v66, v67, -v38, -v66
  3530: v_fmac_f32_e32 v66, v68, v44
  3534: v_cmp_gt_f32_e32 vcc_lo, 0, v66
  3538: v_mov_b32_e32 v66, 0
  353c: v_cndmask_b32_e32 v57, v70, v57, vcc_lo
  3540: v_cndmask_b32_e32 v58, v58, v71, vcc_lo
  3544: v_cndmask_b32_e32 v59, v72, v59, vcc_lo
  3548: v_mov_b32_e32 v68, v66
  354c: v_mov_b32_e32 v67, v66
  3550: v_mov_b32_e32 v70, v66
  3554: v_mov_b32_e32 v71, v66
  3558: v_mov_b32_e32 v72, v66
  355c: v_mov_b32_e32 v73, v66
  3560: v_cmpx_gt_f32_e32 1.0, v56
  3564: s_cbranch_execz 0x35f                                ; -> L_42e4
  3568: v_cvt_i32_f32_e32 v63, v63
  356c: v_cvt_i32_f32_e32 v64, v64
  3570: s_add_i32 s37, s74, -1
  3574: v_cvt_i32_f32_e32 v65, v65
  3578: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  3580: v_add_nc_u32_e32 v66, v57, v63
  3584: v_add_nc_u32_e32 v67, v58, v64
  3588: s_mul_i32 s3, s74, s74
  358c: s_add_i32 s38, s75, -1
  3590: s_mul_i32 s3, s3, s75
  3594: v_med3_i32 v73, v66, 0, s37
  359c: v_med3_i32 v74, v67, 0, s37
  35a4: v_add_nc_u32_e32 v66, v59, v65
  35a8: s_load_dwordx4 s[12:15], s[4:5], 0x420
  35b0: v_mov_b32_e32 v85, 0
  35b4: v_mul_lo_u32 v67, s75, v73
  35bc: v_mul_lo_u32 v68, s75, v74
  35c4: v_med3_i32 v75, v66, 0, s38
  35cc: v_mul_lo_u32 v66, s3, v69
  35d4: v_mov_b32_e32 v82, v85
  35d8: v_mov_b32_e32 v81, v85
  35dc: v_mov_b32_e32 v80, v85
  35e0: v_mov_b32_e32 v86, v85
  35e4: v_mul_lo_u32 v67, v67, s74
  35ec: v_add_nc_u32_e32 v68, v68, v75
  35f0: v_add3_u32 v67, v68, v67, v66
  35f8: s_waitcnt lgkmcnt(0)
  35fc: buffer_load_format_x v70, v67, s[8:11], 0 idxen
  3604: buffer_load_format_x v67, v67, s[12:15], 0 idxen
  360c: s_waitcnt vmcnt(1)
  3610: v_lshrrev_b32_e32 v71, 29, v70
  3614: v_bfe_u32 v68, v70, 29, 1
  361c: s_waitcnt vmcnt(0)
  3620: v_cmp_gt_f32_e64 s9, 1.0, v67
  3628: v_cmp_lt_f32_e64 s8, 0, v67
  3630: v_cmp_eq_u32_e32 vcc_lo, -1, v70
  3634: v_and_b32_e32 v72, 1, v71
  3638: v_cmp_eq_u32_e64 s10, 0, v68
  3640: v_cndmask_b32_e64 v67, 0, 1.0, s8
  3648: v_cmp_eq_u32_e64 s3, 1, v72
  3650: s_and_b32 s9, s10, s9
  3654: v_and_b32_e32 v72, 0x1ffff, v70
  365c: v_cndmask_b32_e64 v68, 0, 1.0, s9
  3664: s_or_b32 s3, vcc_lo, s3
  3668: s_xor_b32 s3, s3, -1
  366c: s_and_saveexec_b32 s32, s3
  3670: s_cbranch_execz 0x146                                ; -> L_3b8c
  3674: s_load_dwordx4 s[24:27], s[4:5], 0x100
  367c: s_load_dwordx4 s[16:19], s[4:5], 0x280
  3684: v_lshlrev_b32_e32 v84, 4, v69
  3688: v_cvt_f32_u32_e32 v74, v74
  368c: v_rcp_f32_e32 v85, v110
  3690: v_cvt_f32_u32_e32 v73, v73
  3694: v_cvt_f32_u32_e32 v75, v75
  3698: s_load_dwordx8 s[8:15], s[4:5], 0x820
  36a0: v_add_f32_e32 v74, 0.5, v74
  36a4: s_load_dwordx4 s[20:23], s[4:5], 0x220
  36ac: v_add_f32_e32 v73, 0.5, v73
  36b0: v_add_f32_e32 v75, 0.5, v75
  36b4: v_and_b32_e32 v87, 0x7f, v70
  36bc: v_mul_legacy_f32_e32 v100, 0xbf82fc67, v37           ; 0xbf82fc67=-1.023328f
  36c4: v_mul_legacy_f32_e32 v74, v74, v85
  36c8: v_mul_legacy_f32_e32 v73, v73, v85
  36cc: v_mul_legacy_f32_e32 v101, 0xbf5bab79, v39           ; 0xbf5bab79=-0.8580852f
  36d4: v_mul_u32_u24_e32 v96, 10, v87
  36d8: v_and_b32_e32 v71, 4, v71
  36dc: v_fma_f32 v74, v74, 2.0, -1.0
  36e4: v_fma_f32 v73, v73, 2.0, -1.0
  36ec: s_waitcnt lgkmcnt(0)
  36f0: buffer_load_dwordx4 v[76:79], v84, s[16:19], 0 offen offset:1428
  36f8: buffer_load_dwordx2 v[92:93], v72, s[24:27], 0 idxen offset:48
  3700: buffer_load_dwordx4 v[80:83], v72, s[24:27], 0 idxen offset:32
  3708: buffer_load_dword v84, v84, s[16:19], 0 offen offset:1520
  3710: v_readlane_b32 s3, v112, 4
  3718: v_or_b32_e32 v96, 1, v96
  371c: v_bfe_u32 v70, v70, 17, 12
  3724: v_rcp_f32_e32 v86, s3
  3728: s_mov_b32 s3, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  3730: v_cvt_f32_u32_e32 v96, v96
  3734: v_mul_legacy_f32_e32 v75, v75, v86
  3738: s_waitcnt vmcnt(3)
  373c: v_fmac_f32_e32 v77, v79, v74
  3740: v_fma_f32 v74, v75, 2.0, -1.0
  3748: v_fma_f32 v79, v79, v73, v76
  3750: v_sub_f32_e32 v73, v77, v47
  3754: s_waitcnt vmcnt(0)
  3758: v_fmac_f32_e32 v78, v84, v74
  375c: v_sub_f32_e32 v74, v79, v45
  3760: v_sub_f32_e32 v77, v77, v35
  3764: v_sub_f32_e32 v79, v79, v34
  3768: v_mul_legacy_f32_e32 v94, v73, v73
  376c: v_sub_f32_e32 v75, v78, v48
  3770: v_sub_f32_e32 v78, v78, v36
  3774: v_fmac_f32_e32 v94, v74, v74
  3778: v_fmac_f32_e32 v94, v75, v75
  377c: v_rsq_f32_e32 v76, v94
  3780: v_mul_legacy_f32_e64 v88, v73, -v76
  3788: v_mul_legacy_f32_e64 v89, v74, -v76
  3790: v_mul_legacy_f32_e32 v90, v75, v76
  3794: v_max_f32_e64 v73, |v89|, |v88|
  379c: v_min_f32_e64 v74, |v89|, |v88|
  37a4: v_sub_f32_e64 v85, 1.0, |v90|
  37ac: v_cmp_lt_f32_e64 vcc_lo, |v89|, |v88|
  37b4: v_and_b32_e32 v88, 0x80000000, v88                   ; 0x80000000=-0f
  37bc: v_add_f32_e32 v73, 0x1f800000, v73                   ; 0x1f800000=f16(0,0.0073242)
  37c4: v_and_b32_e32 v89, 0x80000000, v89                   ; 0x80000000=-0f
  37cc: v_sqrt_f32_e32 v91, v85
  37d0: v_rcp_f32_e32 v73, v73
  37d4: v_mul_legacy_f32_e32 v84, v74, v73
  37d8: v_fma_f32 v73, v84, s3, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  37e4: s_buffer_load_dword s3, s[20:23], 8
  37ec: s_buffer_load_dwordx2 s[16:17], s[16:19], 0x6d4
  37f4: s_mov_b32 s19, 0
  37f8: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3800: v_fmaak_f32 v73, v73, v84, 0x3db4962e                ; 0x3db4962e=0.08817707f
  3808: v_fmaak_f32 v73, v73, v84, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  3810: v_fmaak_f32 v73, v73, v84, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  3818: v_fmaak_f32 v86, v73, v84, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  3820: buffer_load_dwordx4 v[73:76], v72, s[24:27], 0 idxen
  3828: v_fma_f32 v85, -v86, v84, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  3834: v_fmaak_f32 v84, v86, v84, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  383c: v_lshrrev_b32_e32 v86, 7, v72
  3840: v_cndmask_b32_e32 v95, v84, v85, vcc_lo
  3844: v_mul_u32_u24_e32 v97, 10, v86
  3848: buffer_load_dwordx4 v[84:87], v72, s[24:27], 0 idxen offset:16
  3850: v_cmp_lt_f32_e32 vcc_lo, 0x80000000, v90             ; 0x80000000=-0f
  3858: v_fma_f32 v72, v91, -v95, v91
  3860: v_or_b32_e32 v97, 1, v97
  3864: v_mul_legacy_f32_e32 v90, v95, v91
  3868: v_fma_f32 v91, -v95, v91, 1.0
  3870: v_sub_f32_e32 v95, 1.0, v72
  3874: v_cvt_f32_u32_e32 v97, v97
  3878: v_cndmask_b32_e32 v72, v72, v91, vcc_lo
  387c: v_cndmask_b32_e32 v90, v90, v95, vcc_lo
  3880: v_add_f32_e32 v91, 4.0, v97
  3884: v_add_f32_e32 v95, 4.0, v96
  3888: v_xor_b32_e32 v72, v72, v89
  388c: v_mul_legacy_f32_e32 v97, 0xbf82fc67, v39            ; 0xbf82fc67=-1.023328f
  3894: v_xor_b32_e32 v96, v90, v88
  3898: v_cmp_eq_u32_e32 vcc_lo, 0, v71
  389c: v_fmac_f32_e32 v95, 4.0, v72
  38a0: v_fma_f32 v72, v72, 4.0, 0x40600000                  ; 0x40600000=3.5f
  38ac: v_fmac_f32_e32 v91, 4.0, v96
  38b0: v_cndmask_b32_e32 v71, 0x1ffd, v70, vcc_lo
  38b8: s_waitcnt lgkmcnt(0)
  38bc: v_mul_legacy_f32_e32 v88, s16, v95
  38c0: s_movk_i32 s16, 0x92
  38c4: v_mul_legacy_f32_e32 v89, s17, v91
  38c8: s_mov_b32 s17, 0xc00000
  38d0: v_mul_legacy_f32_e32 v95, 0xbf82fc67, v38            ; 0xbf82fc67=-1.023328f
  38d8: v_fract_f32_e32 v72, v72
  38dc: image_gather4_lz v[88:91], [v88,v89], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  38e8: v_nop
  38ec: s_mov_b32 s8, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  38f4: s_waitcnt vmcnt(2)
  38f8: v_fma_mix_f32 v98, v74, s8, 0 op_sel_hi:[1,0,0]
  3900: v_fma_mix_f32 v99, v73, s8, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3908: v_fma_mix_f32 v73, v73, s8, 0 op_sel_hi:[1,0,0]
  3910: v_fma_mix_f32 v98, v76, v95, v98 op_sel_hi:[1,0,0]
  3918: v_fma_mix_f32 v73, v74, v97, v73 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3920: v_fma_mix_f32 v74, v75, v95, v99 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3928: v_mul_legacy_f32_e32 v99, v38, v38
  392c: v_fma_mix_f32 v73, v75, v95, v73 op_sel_hi:[1,0,0]
  3934: v_fma_mix_f32 v74, v76, v97, v74 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  393c: s_waitcnt vmcnt(1)
  3940: v_fma_mix_f32 v98, v85, v100, v98 op_sel_hi:[1,0,0]
  3948: v_fma_f32 v76, v39, v39, -v99
  3950: v_mul_legacy_f32_e32 v75, v101, v44
  3954: v_fma_mix_f32 v73, v84, v100, v73 op_sel_hi:[1,0,0]
  395c: v_fma_mix_f32 v74, v84, v100, v74 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3964: v_fma_mix_f32 v84, v85, v97, v98 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  396c: v_mul_legacy_f32_e32 v95, 0xbf5bab79, v38            ; 0xbf5bab79=-0.8580852f
  3974: v_mul_legacy_f32_e32 v97, v77, v77
  3978: v_mul_legacy_f32_e32 v76, 0x3edbab79, v76            ; 0x3edbab79=0.4290426f
  3980: v_fma_mix_f32 v73, v86, v75, v73 op_sel_hi:[1,0,0]
  3988: v_fma_mix_f32 v74, v86, v75, v74 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3990: v_mul_legacy_f32_e32 v85, v95, v44
  3994: v_fma_mix_f32 v84, v87, v75, v84 op_sel_hi:[1,0,0]
  399c: v_mul_legacy_f32_e32 v95, 0x3f5bab79, v39            ; 0x3f5bab79=0.8580852f
  39a4: v_fma_mix_f32 v73, v87, v76, v73 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  39ac: v_sqrt_f32_e32 v87, v94
  39b0: v_mul_legacy_f32_e32 v86, 0xbf723897, v37            ; 0xbf723897=-0.946176f
  39b8: v_fmac_f32_e32 v97, v79, v79
  39bc: v_fma_mix_f32 v74, v80, v85, v74 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  39c4: v_mul_legacy_f32_e32 v75, v95, v38
  39c8: v_fma_mix_f32 v84, v81, v85, v84 op_sel_hi:[1,0,0]
  39d0: v_fma_mix_f32 v73, v80, v85, v73 op_sel_hi:[1,0,0]
  39d8: v_fmaak_f32 v86, v86, v44, 0xbea17b0f                ; 0xbea17b0f=-0.315392f
  39e0: v_fma_mix_f32 v74, v81, v76, v74 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  39e8: v_fmac_f32_e32 v97, v78, v78
  39ec: v_fma_mix_f32 v84, v83, v75, v84 op_sel_hi:[1,0,0]
  39f4: v_fma_mix_f32 v73, v82, v75, v73 op_sel_hi:[1,0,0]
  39fc: v_mul_legacy_f32_e32 v80, 0x3f490fdb, v86            ; 0x3f490fdb=0.7853982f
  3a04: v_fma_mix_f32 v74, v82, v75, v74 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3a0c: v_rsq_f32_e32 v81, v97
  3a10: v_fma_mix_f32 v75, v83, v76, v84 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3a18: s_waitcnt vmcnt(0)
  3a1c: v_cmp_ge_f32_e64 s8, |v88|, v87
  3a24: v_cmp_ge_f32_e64 s9, |v89|, v87
  3a2c: v_cmp_ge_f32_e64 s11, |v91|, v87
  3a34: v_cmp_ge_f32_e64 s10, |v90|, v87
  3a3c: v_fma_mix_f32 v75, v93, v80, v75 op_sel_hi:[1,0,0]
  3a44: v_fma_mix_f32 v74, v92, v80, v74 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3a4c: v_fma_mix_f32 v73, v92, v80, v73 op_sel_hi:[1,0,0]
  3a54: v_cndmask_b32_e64 v83, 0, 1.0, s8
  3a5c: v_cndmask_b32_e64 v82, 0, 1.0, s9
  3a64: v_cndmask_b32_e64 v76, 0, 1.0, s11
  3a6c: v_cndmask_b32_e64 v80, 0, 1.0, s10
  3a74: v_mul_legacy_f32_e32 v77, v81, v77
  3a78: v_max_f32_e32 v73, 0, v73
  3a7c: v_max_f32_e32 v74, 0, v74
  3a80: v_max_f32_e32 v75, 0, v75
  3a84: v_sub_f32_e32 v82, v82, v83
  3a88: v_sub_f32_e32 v80, v80, v76
  3a8c: v_mul_legacy_f32_e32 v73, s3, v73
  3a90: v_mul_legacy_f32_e32 v74, s3, v74
  3a94: v_mul_legacy_f32_e32 v75, s3, v75
  3a98: v_mul_legacy_f32_e32 v79, v81, v79
  3a9c: v_mul_legacy_f32_e64 v77, -v38, v77
  3aa4: v_fma_f32 v84, v96, 4.0, 0x40600000                  ; 0x40600000=3.5f
  3ab0: v_fmac_f32_e32 v76, v80, v72
  3ab4: v_fmac_f32_e32 v83, v72, v82
  3ab8: v_mul_legacy_f32_e32 v72, v81, v78
  3abc: v_fmac_f32_e64 v77, -v39, v79
  3ac4: v_log_f32_e64 v73, v73 div:2
  3acc: v_fract_f32_e32 v78, v84
  3ad0: v_sub_f32_e32 v79, v83, v76
  3ad4: s_mov_b32 s8, exec_lo
  3ad8: v_fmac_f32_e32 v77, v72, v44
  3adc: v_log_f32_e64 v74, v74 div:2
  3ae4: v_fmac_f32_e32 v76, v79, v78
  3ae8: v_max_f32_e32 v72, 0, v77
  3aec: v_log_f32_e64 v75, v75 div:2
  3af4: v_exp_f32_e32 v82, v73
  3af8: v_max_f32_e32 v73, 0x3a83126f, v76                   ; 0x3a83126f=0.001f
  3b00: v_exp_f32_e32 v80, v75
  3b04: v_mul_legacy_f32_e32 v70, v73, v72
  3b08: v_exp_f32_e32 v81, v74
  3b0c: v_cmpx_eq_u32_e32 0x1fff, v46
  3b14: s_cbranch_execz 11                                   ; -> L_3b44
  3b18: v_cmp_ne_u32_e32 vcc_lo, 0, v71
  3b1c: v_cmp_ne_u32_e64 s3, 0x1ffd, v71
  3b28: s_and_b32 s3, vcc_lo, s3
  3b2c: s_and_saveexec_b32 s3, s3
  3b30: v_mul_legacy_f32_e32 v71, v70, v31
  3b34: s_andn2_b32 exec_lo, s3, exec_lo
  3b38: v_sub_f32_e32 v71, 1.0, v31
  3b3c: v_mul_legacy_f32_e32 v71, v70, v71
  3b40: s_mov_b32 exec_lo, s3
L_3b44:
  3b44: s_andn2_b32 exec_lo, s8, exec_lo
  3b48: v_cmp_eq_u32_e32 vcc_lo, v71, v46
  3b4c: v_cndmask_b32_e64 v71, 0, 1.0, vcc_lo
  3b54: v_cmp_eq_u32_e32 vcc_lo, 0x1ffe, v46
  3b5c: v_mul_legacy_f32_e32 v71, v70, v71
  3b60: v_cndmask_b32_e32 v71, v71, v70, vcc_lo
  3b64: s_mov_b32 exec_lo, s8
  3b68: v_mul_legacy_f32_e32 v70, v71, v71
  3b6c: v_cmp_gt_f32_e32 vcc_lo, 0x3e4ccccd, v71             ; 0x3e4ccccd=0.2f
  3b74: v_mov_b32_e32 v86, v67
  3b78: v_mul_legacy_f32_e32 v70, 0x41c7ffff, v70            ; 0x41c7ffff=25f
  3b80: v_mul_legacy_f32_e32 v70, v70, v71
  3b84: v_cndmask_b32_e32 v85, v71, v70, vcc_lo
  3b88: v_mul_legacy_f32_e32 v68, v85, v68
L_3b8c:
  3b8c: s_mov_b32 exec_lo, s32
  3b90: s_mov_b32 s39, exec_lo
  3b94: v_cmpx_gt_f32_e32 0x3c23d70a, v85                    ; 0x3c23d70a=0.01f
  3b9c: s_cbranch_execz 0x1c4                                ; -> L_42b0
  3ba0: v_mul_legacy_f32_e32 v71, 0xbf723897, v37            ; 0xbf723897=-0.946176f
  3ba8: v_mul_legacy_f32_e32 v72, v38, v38
  3bac: v_mul_legacy_f32_e32 v73, 0xbf5bab79, v39            ; 0xbf5bab79=-0.8580852f
  3bb4: v_mul_legacy_f32_e32 v74, 0xbf5bab79, v38            ; 0xbf5bab79=-0.8580852f
  3bbc: v_lshlrev_b32_e32 v78, 4, v69
  3bc0: v_fmaak_f32 v75, v71, v44, 0xbea17b0f                ; 0xbea17b0f=-0.315392f
  3bc8: v_fma_f32 v76, v39, v39, -v72
  3bd0: v_mul_legacy_f32_e32 v77, 0x3f5bab79, v39            ; 0x3f5bab79=0.8580852f
  3bd8: v_mul_legacy_f32_e32 v69, v74, v44
  3bdc: v_mul_legacy_f32_e32 v70, 0xbf82fc67, v38            ; 0xbf82fc67=-1.023328f
  3be4: v_mul_legacy_f32_e32 v71, 0xbf82fc67, v37            ; 0xbf82fc67=-1.023328f
  3bec: v_mul_legacy_f32_e32 v72, 0xbf82fc67, v39            ; 0xbf82fc67=-1.023328f
  3bf4: v_mul_legacy_f32_e32 v74, v77, v38
  3bf8: v_add_nc_u32_e32 v77, 0x594, v78
  3c00: v_mul_legacy_f32_e32 v73, v73, v44
  3c04: v_mul_legacy_f32_e32 v75, 0x3f490fdb, v75            ; 0x3f490fdb=0.7853982f
  3c0c: v_mul_legacy_f32_e32 v76, 0x3edbab79, v76            ; 0x3edbab79=0.4290426f
  3c14: v_add_nc_u32_e32 v78, 0x5e4, v78
  3c1c: v_cmp_eq_u32_e32 vcc_lo, 0x1fff, v46
  3c24: v_cmp_eq_u32_e64 s3, 0x1ffe, v46
  3c30: v_sub_f32_e32 v79, 1.0, v31
  3c34: s_mov_b32 s40, exec_lo
  3c38: s_mov_b32 s46, exec_lo
  3c3c: s_mov_b32 s44, 0
  3c40: s_branch 3                                           ; -> L_3c50
  3c44: s_nop 0
L_3c48:
  3c48: s_and_b32 exec_lo, s8, s46
  3c4c: s_nop 0
L_3c50:
  3c50: s_lshr_b32 s11, s44, 2
  3c54: s_bfe_u32 s13, s44, 0x10001
  3c5c: s_and_b32 s12, s44, 1
  3c60: v_cmp_ne_u32_e64 s8, s11, v57
  3c68: v_cmp_ne_u32_e64 s9, s13, v58
  3c70: v_cmp_ne_u32_e64 s10, s12, v59
  3c78: s_or_b32 s8, s8, s9
  3c7c: s_or_b32 s8, s10, s8
  3c80: s_and_saveexec_b32 s42, s8
  3c84: s_cbranch_execz 0x17e                                ; -> L_4280
  3c88: v_add_nc_u32_e32 v67, s11, v63
  3c8c: v_add_nc_u32_e32 v68, s13, v64
  3c90: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  3c98: v_mov_b32_e32 v85, 0
  3c9c: v_med3_i32 v88, v67, 0, s37
  3ca4: v_med3_i32 v89, v68, 0, s37
  3cac: v_add_nc_u32_e32 v68, s12, v65
  3cb0: s_load_dwordx4 s[12:15], s[4:5], 0x420
  3cb8: v_mov_b32_e32 v82, v85
  3cbc: v_mul_lo_u32 v67, s75, v88
  3cc4: v_mul_lo_u32 v80, s75, v89
  3ccc: v_med3_i32 v90, v68, 0, s38
  3cd4: v_mov_b32_e32 v81, v85
  3cd8: v_mov_b32_e32 v86, v85
  3cdc: v_mul_lo_u32 v67, v67, s74
  3ce4: v_add_nc_u32_e32 v68, v80, v90
  3ce8: v_add3_u32 v67, v68, v67, v66
  3cf0: s_waitcnt lgkmcnt(0)
  3cf4: buffer_load_format_x v83, v67, s[8:11], 0 idxen
  3cfc: buffer_load_format_x v67, v67, s[12:15], 0 idxen
  3d04: s_waitcnt vmcnt(1)
  3d08: v_lshrrev_b32_e32 v84, 29, v83
  3d0c: v_bfe_u32 v68, v83, 29, 1
  3d14: s_waitcnt vmcnt(0)
  3d18: v_cmp_gt_f32_e64 s11, 1.0, v67
  3d20: v_cmp_lt_f32_e64 s10, 0, v67
  3d28: v_cmp_eq_u32_e64 s8, -1, v83
  3d30: v_and_b32_e32 v80, 1, v84
  3d34: v_cmp_eq_u32_e64 s12, 0, v68
  3d3c: v_and_b32_e32 v87, 0x1ffff, v83
  3d44: v_cndmask_b32_e64 v67, 0, 1.0, s10
  3d4c: v_cmp_eq_u32_e64 s9, 1, v80
  3d54: s_and_b32 s11, s12, s11
  3d58: v_mov_b32_e32 v80, v85
  3d5c: v_cndmask_b32_e64 v68, 0, 1.0, s11
  3d64: s_or_b32 s8, s8, s9
  3d68: s_xor_b32 s8, s8, -1
  3d6c: s_and_saveexec_b32 s43, s8
  3d70: s_cbranch_execz 0x143                                ; -> L_4280
  3d74: s_nop 0
  3d78: s_load_dwordx4 s[24:27], s[4:5], 0x280
  3d80: s_load_dwordx8 s[12:19], s[4:5], 0x820
  3d88: v_cvt_f32_u32_e32 v82, v89
  3d8c: v_rcp_f32_e32 v81, v110
  3d90: v_cvt_f32_u32_e32 v85, v88
  3d94: v_cvt_f32_u32_e32 v88, v90
  3d98: s_load_dwordx4 s[20:23], s[4:5], 0x100
  3da0: v_add_f32_e32 v82, 0.5, v82
  3da4: s_load_dwordx4 s[32:35], s[4:5], 0x220
  3dac: v_add_f32_e32 v85, 0.5, v85
  3db0: s_mov_b32 s9, 0xc00000
  3db8: v_and_b32_e32 v84, 4, v84
  3dbc: v_mul_legacy_f32_e32 v82, v82, v81
  3dc0: v_mul_legacy_f32_e32 v81, v85, v81
  3dc4: v_add_f32_e32 v85, 0.5, v88
  3dc8: v_fma_f32 v82, v82, 2.0, -1.0
  3dd0: v_fma_f32 v81, v81, 2.0, -1.0
  3dd8: s_waitcnt lgkmcnt(0)
  3ddc: buffer_load_dwordx4 v[91:94], v77, s[24:27], 0 offen
  3de4: buffer_load_dword v80, v78, s[24:27], 0 offen offset:12
  3dec: v_readlane_b32 s8, v112, 4
  3df4: buffer_load_dwordx4 v[95:98], v87, s[20:23], 0 idxen
  3dfc: v_rcp_f32_e32 v86, s8
  3e00: s_mov_b32 s8, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  3e08: s_buffer_load_dword s32, s[32:35], 8
  3e10: s_buffer_load_dwordx2 s[10:11], s[24:27], 0x6d4
  3e18: v_mul_legacy_f32_e32 v85, v85, v86
  3e1c: v_fma_f32 v85, v85, 2.0, -1.0
  3e24: s_waitcnt vmcnt(2)
  3e28: v_fma_f32 v82, v94, v82, v92
  3e30: v_fma_f32 v86, v94, v81, v91
  3e38: s_waitcnt vmcnt(1)
  3e3c: v_fma_f32 v85, v80, v85, v93
  3e44: v_sub_f32_e32 v81, v82, v47
  3e48: v_sub_f32_e32 v80, v86, v45
  3e4c: v_sub_f32_e32 v88, v85, v48
  3e50: v_sub_f32_e32 v82, v82, v35
  3e54: v_sub_f32_e32 v86, v86, v34
  3e58: v_mul_legacy_f32_e32 v92, v81, v81
  3e5c: v_sub_f32_e32 v85, v85, v36
  3e60: v_fmac_f32_e32 v92, v80, v80
  3e64: v_fmac_f32_e32 v92, v88, v88
  3e68: v_rsq_f32_e32 v89, v92
  3e6c: v_mul_legacy_f32_e64 v81, v81, -v89
  3e74: v_mul_legacy_f32_e64 v80, v80, -v89
  3e7c: v_mul_legacy_f32_e32 v93, v88, v89
  3e80: v_max_f32_e64 v90, |v80|, |v81|
  3e88: v_min_f32_e64 v91, |v80|, |v81|
  3e90: v_sub_f32_e64 v89, 1.0, |v93|
  3e98: v_add_f32_e32 v90, 0x1f800000, v90                   ; 0x1f800000=f16(0,0.0073242)
  3ea0: v_sqrt_f32_e32 v94, v89
  3ea4: v_rcp_f32_e32 v90, v90
  3ea8: v_mul_legacy_f32_e32 v90, v91, v90
  3eac: v_fma_f32 v91, v90, s8, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  3eb8: v_cmp_lt_f32_e64 s8, |v80|, |v81|
  3ec0: v_and_b32_e32 v81, 0x80000000, v81                   ; 0x80000000=-0f
  3ec8: v_and_b32_e32 v80, 0x80000000, v80                   ; 0x80000000=-0f
  3ed0: v_fma_f32 v91, v91, v90, 0x3db4962e                  ; 0x3db4962e=0.08817707f
  3edc: v_fma_f32 v91, v91, v90, 0xbe7d450e                  ; 0xbe7d450e=-0.2473337f
  3ee8: v_fma_f32 v88, v91, v90, 0x3bc9c25a                  ; 0x3bc9c25a=0.006157202f
  3ef4: v_and_b32_e32 v91, 0x7f, v83
  3efc: v_bfe_u32 v83, v83, 17, 12
  3f04: v_fma_f32 v88, v88, v90, 0x3f22dfbe                  ; 0x3f22dfbe=0.6362265f
  3f10: v_mul_u32_u24_e32 v100, 10, v91
  3f14: v_fma_f32 v89, -v88, v90, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  3f20: v_fma_f32 v88, v88, v90, 0x36887c4b                  ; 0x36887c4b=4.067585e-06f
  3f2c: v_lshrrev_b32_e32 v90, 7, v87
  3f30: v_or_b32_e32 v100, 1, v100
  3f34: v_cndmask_b32_e64 v99, v88, v89, s8
  3f3c: v_mul_u32_u24_e32 v101, 10, v90
  3f40: v_cmp_lt_f32_e64 s8, 0x80000000, v93                 ; 0x80000000=-0f
  3f4c: buffer_load_dwordx4 v[88:91], v87, s[20:23], 0 idxen offset:16
  3f54: v_cvt_f32_u32_e32 v103, v100
  3f58: v_fma_f32 v102, v94, -v99, v94
  3f60: v_or_b32_e32 v101, 1, v101
  3f64: v_mul_legacy_f32_e32 v93, v99, v94
  3f68: v_fma_f32 v94, -v99, v94, 1.0
  3f70: v_add_f32_e32 v103, 4.0, v103
  3f74: v_sub_f32_e32 v99, 1.0, v102
  3f78: v_cvt_f32_u32_e32 v104, v101
  3f7c: v_cndmask_b32_e64 v94, v102, v94, s8
  3f84: v_cndmask_b32_e64 v93, v93, v99, s8
  3f8c: v_add_f32_e32 v104, 4.0, v104
  3f90: buffer_load_dwordx4 v[99:102], v87, s[20:23], 0 idxen offset:32
  3f98: v_xor_b32_e32 v94, v94, v80
  3f9c: s_movk_i32 s8, 0x92
  3fa0: v_xor_b32_e32 v93, v93, v81
  3fa4: v_fmac_f32_e32 v103, 4.0, v94
  3fa8: v_fmac_f32_e32 v104, 4.0, v93
  3fac: v_fma_f32 v93, v93, 4.0, 0x40600000                  ; 0x40600000=3.5f
  3fb8: s_waitcnt lgkmcnt(0)
  3fbc: v_mul_legacy_f32_e32 v103, s10, v103
  3fc0: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3fc8: v_mul_legacy_f32_e32 v104, s11, v104
  3fcc: s_mov_b32 s11, 0
  3fd0: buffer_load_dwordx2 v[80:81], v87, s[20:23], 0 idxen offset:48
  3fd8: image_gather4_lz v[103:106], [v103,v104], s[12:19], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3fe4: v_nop
  3fe8: s_mov_b32 s8, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  3ff0: s_waitcnt vmcnt(4)
  3ff4: v_fma_mix_f32 v87, v96, s8, 0 op_sel_hi:[1,0,0]
  3ffc: v_fma_mix_f32 v107, v95, s8, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4004: v_fma_mix_f32 v95, v95, s8, 0 op_sel_hi:[1,0,0]
  400c: v_fma_mix_f32 v87, v98, v70, v87 op_sel_hi:[1,0,0]
  4014: v_fma_mix_f32 v95, v96, v72, v95 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  401c: v_fma_mix_f32 v96, v97, v70, v107 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4024: v_fma_mix_f32 v95, v97, v70, v95 op_sel_hi:[1,0,0]
  402c: v_fma_mix_f32 v96, v98, v72, v96 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4034: s_waitcnt vmcnt(3)
  4038: v_fma_mix_f32 v87, v89, v71, v87 op_sel_hi:[1,0,0]
  4040: v_fma_mix_f32 v95, v88, v71, v95 op_sel_hi:[1,0,0]
  4048: v_fma_mix_f32 v88, v88, v71, v96 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4050: v_fma_mix_f32 v87, v89, v72, v87 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4058: v_mul_legacy_f32_e32 v89, v82, v82
  405c: v_fma_mix_f32 v88, v90, v73, v88 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4064: v_fma_mix_f32 v90, v90, v73, v95 op_sel_hi:[1,0,0]
  406c: v_fma_mix_f32 v87, v91, v73, v87 op_sel_hi:[1,0,0]
  4074: v_fmac_f32_e32 v89, v86, v86
  4078: v_fma_mix_f32 v90, v91, v76, v90 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4080: v_sqrt_f32_e32 v91, v92
  4084: s_waitcnt vmcnt(2)
  4088: v_fma_mix_f32 v88, v99, v69, v88 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4090: v_fma_mix_f32 v87, v100, v69, v87 op_sel_hi:[1,0,0]
  4098: v_fmac_f32_e32 v89, v85, v85
  409c: v_fma_mix_f32 v90, v99, v69, v90 op_sel_hi:[1,0,0]
  40a4: v_fma_mix_f32 v88, v100, v76, v88 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  40ac: v_fma_mix_f32 v87, v102, v74, v87 op_sel_hi:[1,0,0]
  40b4: v_rsq_f32_e32 v89, v89
  40b8: v_fma_mix_f32 v90, v101, v74, v90 op_sel_hi:[1,0,0]
  40c0: v_fma_mix_f32 v88, v101, v74, v88 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  40c8: v_fma_mix_f32 v87, v102, v76, v87 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  40d0: s_waitcnt vmcnt(1)
  40d4: v_fma_mix_f32 v81, v81, v75, v87 op_sel_hi:[1,0,0]
  40dc: s_waitcnt vmcnt(0)
  40e0: v_cmp_ge_f32_e64 s9, |v104|, v91
  40e8: v_cmp_ge_f32_e64 s8, |v103|, v91
  40f0: v_cmp_ge_f32_e64 s10, |v105|, v91
  40f8: v_cmp_ge_f32_e64 s11, |v106|, v91
  4100: v_fma_mix_f32 v87, v80, v75, v88 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  4108: v_fma_mix_f32 v80, v80, v75, v90 op_sel_hi:[1,0,0]
  4110: v_fma_f32 v88, v94, 4.0, 0x40600000                  ; 0x40600000=3.5f
  411c: v_cndmask_b32_e64 v94, 0, 1.0, s8
  4124: v_cndmask_b32_e64 v92, 0, 1.0, s9
  412c: v_cndmask_b32_e64 v90, 0, 1.0, s11
  4134: v_cndmask_b32_e64 v91, 0, 1.0, s10
  413c: v_mul_legacy_f32_e32 v82, v89, v82
  4140: v_max_f32_e32 v80, 0, v80
  4144: v_max_f32_e32 v87, 0, v87
  4148: v_max_f32_e32 v81, 0, v81
  414c: v_fract_f32_e32 v88, v88
  4150: v_sub_f32_e32 v92, v92, v94
  4154: v_sub_f32_e32 v91, v91, v90
  4158: v_mul_legacy_f32_e32 v87, s32, v87
  415c: v_mul_legacy_f32_e32 v86, v89, v86
  4160: v_mul_legacy_f32_e64 v82, -v38, v82
  4168: v_mul_legacy_f32_e32 v81, s32, v81
  416c: v_mul_legacy_f32_e32 v80, s32, v80
  4170: v_fmac_f32_e32 v90, v91, v88
  4174: v_fmac_f32_e32 v94, v88, v92
  4178: v_fmac_f32_e64 v82, -v39, v86
  4180: v_mul_legacy_f32_e32 v85, v89, v85
  4184: v_log_f32_e64 v86, v80 div:2
  418c: v_cmp_eq_u32_e64 s8, 0, v84
  4194: v_sub_f32_e32 v88, v94, v90
  4198: v_fmac_f32_e32 v82, v85, v44
  419c: v_log_f32_e64 v80, v81 div:2
  41a4: v_fract_f32_e32 v81, v93
  41a8: v_cndmask_b32_e64 v84, 0x1ffd, v83, s8
  41b4: v_max_f32_e32 v85, 0, v82
  41b8: v_log_f32_e64 v87, v87 div:2
  41c0: v_fmac_f32_e32 v90, v88, v81
  41c4: v_exp_f32_e32 v82, v86
  41c8: v_max_f32_e32 v86, 0x3a83126f, v90                   ; 0x3a83126f=0.001f
  41d0: v_exp_f32_e32 v80, v80
  41d4: v_mul_legacy_f32_e32 v83, v86, v85
  41d8: v_exp_f32_e32 v81, v87
  41dc: s_and_saveexec_b32 s10, vcc_lo
  41e0: s_cbranch_execz 17                                   ; -> L_4228
  41e4: s_nop 0
  41e8: v_cmp_ne_u32_e64 s8, 0, v84
  41f0: v_cmp_ne_u32_e64 s9, 0x1ffd, v84
  41fc: s_and_b32 s8, s8, s9
  4200: s_and_saveexec_b32 s8, s8
  4204: s_nop 0
  4208: v_mul_legacy_f32_e32 v84, v83, v31
  420c: s_nop 0
  4210: s_andn2_b32 exec_lo, s8, exec_lo
  4214: s_nop 0
  4218: v_mul_legacy_f32_e32 v84, v83, v79
  421c: s_nop 0
  4220: s_mov_b32 exec_lo, s8
  4224: s_nop 0
L_4228:
  4228: s_andn2_b32 exec_lo, s10, exec_lo
  422c: s_nop 0
  4230: v_cmp_eq_u32_e64 s8, v84, v46
  4238: v_cndmask_b32_e64 v84, 0, 1.0, s8
  4240: v_mul_legacy_f32_e32 v84, v83, v84
  4244: v_cndmask_b32_e64 v84, v84, v83, s3
  424c: s_nop 0
  4250: s_mov_b32 exec_lo, s10
  4254: v_mul_legacy_f32_e32 v83, v84, v84
  4258: v_cmp_gt_f32_e64 s8, 0x3e4ccccd, v84                 ; 0x3e4ccccd=0.2f
  4264: v_mov_b32_e32 v86, v67
  4268: v_mul_legacy_f32_e32 v83, 0x41c7ffff, v83            ; 0x41c7ffff=25f
  4270: v_mul_legacy_f32_e32 v83, v83, v84
  4274: v_cndmask_b32_e64 v85, v84, v83, s8
  427c: v_mul_legacy_f32_e32 v68, v85, v68
L_4280:
  4280: s_mov_b32 exec_lo, s42
  4284: s_add_i32 s44, s44, 1
  4288: v_cmp_le_f32_e64 s8, 0x3c23d70a, v85                 ; 0x3c23d70a=0.01f
  4294: s_cmp_gt_u32 s44, 7
  4298: s_cselect_b32 s9, exec_lo, 0
  429c: s_or_b32 s8, s8, s9
  42a0: s_and_saveexec_b32 s8, s8
  42a4: s_nop 0
  42a8: s_andn2_b32 s46, s46, exec_lo
  42ac: s_cbranch_scc1 -410                                  ; -> L_3c48
L_42b0:
  42b0: s_mov_b32 exec_lo, s39
  42b4: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v85             ; 0x3c23d70a=0.01f
  42bc: v_cndmask_b32_e64 v66, 0, 1.0, vcc_lo
  42c4: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v68             ; 0x3c23d70a=0.01f
  42cc: v_mul_legacy_f32_e32 v73, v66, v82
  42d0: v_cndmask_b32_e64 v68, 0, 1.0, vcc_lo
  42d8: v_mul_legacy_f32_e32 v72, v66, v81
  42dc: v_mul_legacy_f32_e32 v71, v66, v80
  42e0: v_mul_legacy_f32_e32 v70, v68, v86
L_42e4:
  42e4: s_mov_b32 exec_lo, s36
  42e8: v_cmp_eq_f32_e32 vcc_lo, 0, v66
  42ec: v_mul_legacy_f32_e32 v48, v73, v73
  42f0: v_mul_legacy_f32_e32 v47, v72, v72
  42f4: v_mul_legacy_f32_e32 v45, v71, v71
  42f8: s_mov_b32 s3, exec_lo
  42fc: v_cndmask_b32_e32 v63, v70, v67, vcc_lo
  4300: v_cmpx_eq_f32_e32 0, v68
  4304: v_mov_b32_e32 v63, 0
  4308: s_mov_b32 s8, exec_lo
  430c: v_cmpx_lt_f32_e32 1.0, v56
  4310: v_cmp_ne_u32_e32 vcc_lo, 0x1ffd, v46
  4318: v_add_f32_e32 v57, 0xbf733333, v56                   ; 0xbf733333=-0.95f
  4320: v_cndmask_b32_e64 v58, 0, 1.0, vcc_lo
  4328: v_mul_legacy_f32_e64 v57, 0x419ffffe, v57 clamp      ; 0x419ffffe=20f
  4334: v_mul_legacy_f32_e32 v58, v33, v58
  4338: v_mul_legacy_f32_e32 v63, v58, v57
  433c: s_mov_b32 exec_lo, s3
  4340: v_add_f32_e32 v56, 0xbf733333, v56                   ; 0xbf733333=-0.95f
  4348: v_cmp_ne_u32_e64 s3, 0, v46
  4350: v_mul_legacy_f32_e64 v56, 0x419ffffe, v56 clamp      ; 0x419ffffe=20f
  435c: s_or_b32 s3, s3, s0
  4360: v_cmp_nlt_f32_e32 vcc_lo, 0, v56
  4364: s_or_b32 s8, s28, vcc_lo
  4368: s_or_b32 s3, s3, s8
  436c: s_xor_b32 s3, s3, -1
  4370: s_and_saveexec_b32 s3, s3
  4374: s_cbranch_execz 0x85                                 ; -> L_458c
  4378: s_load_dwordx4 s[8:11], s[4:5], 0x220
  4380: s_load_dwordx4 s[12:15], s[4:5], 0x280
  4388: v_mov_b32_e32 v46, 0
  438c: v_mov_b32_e32 v59, 1.0
  4390: v_mul_legacy_f32_e32 v88, 0xbf82fc67, v38            ; 0xbf82fc67=-1.023328f
  4398: v_mul_legacy_f32_e32 v89, 0xbf82fc67, v37            ; 0xbf82fc67=-1.023328f
  43a0: s_waitcnt lgkmcnt(0)
  43a4: s_buffer_load_dword s20, s[8:11], 8
  43ac: s_buffer_load_dwordx4 s[16:19], s[12:15], 0x7cc
  43b4: s_load_dwordx8 s[8:15], s[4:5], 0x680
  43bc: s_waitcnt lgkmcnt(0)
  43c0: s_mov_b32 s19, 0
  43c4: v_fma_f32 v57, s18, v34, s16
  43cc: v_fma_f32 v58, s18, v35, s17
  43d4: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  43dc: s_mov_b32 s17, 0xc00000
  43e4: s_movk_i32 s16, 0x92
  43e8: image_sample_lz v[64:67], [v57,v58,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  43f4: v_mov_b32_e32 v46, 2.0
  43f8: image_sample_lz v[68:71], [v57,v58,v59], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  4404: image_sample_lz v[72:75], [v57,v58,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  4410: v_mov_b32_e32 v46, 0x40400000                        ; 0x40400000=3f
  4418: v_mov_b32_e32 v59, 4.0
  441c: image_sample_lz v[76:79], [v57,v58,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  4428: v_mov_b32_e32 v46, 0x40a00000                        ; 0x40a00000=5f
  4430: image_sample_lz v[80:83], [v57,v58,v59], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  443c: image_sample_lz v[84:87], [v57,v58,v46], s[8:15], s[16:19] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  4448: v_mov_b32_e32 v46, 0x40c00000                        ; 0x40c00000=6f
  4450: image_sample_lz v[57:59], [v57,v58,v46], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  445c: v_mul_legacy_f32_e32 v46, 0xbf82fc67, v39            ; 0xbf82fc67=-1.023328f
  4464: s_waitcnt vmcnt(6)
  4468: v_mul_legacy_f32_e32 v67, v67, v46
  446c: v_mul_legacy_f32_e32 v66, 0x3f62dfcf, v66            ; 0x3f62dfcf=0.8862275f
  4474: v_mul_legacy_f32_e32 v65, 0x3f62dfcf, v65            ; 0x3f62dfcf=0.8862275f
  447c: v_fmac_f32_e32 v67, 0x3f62dfcf, v64                  ; 0x3f62dfcf=0.8862275f
  4484: s_waitcnt vmcnt(5)
  4488: v_fmac_f32_e32 v66, v70, v88
  448c: v_fmac_f32_e32 v65, v69, v88
  4490: v_mul_legacy_f32_e32 v64, v38, v38
  4494: v_mul_legacy_f32_e32 v69, 0xbf5bab79, v39            ; 0xbf5bab79=-0.8580852f
  449c: v_fmac_f32_e32 v67, v68, v88
  44a0: s_waitcnt vmcnt(4)
  44a4: v_fmac_f32_e32 v66, v74, v89
  44a8: v_fmac_f32_e32 v65, v71, v46
  44ac: v_fma_f32 v64, v39, v39, -v64
  44b4: v_mul_legacy_f32_e32 v68, v69, v44
  44b8: v_fmac_f32_e32 v67, v72, v89
  44bc: v_fmac_f32_e32 v66, v75, v46
  44c0: v_fmac_f32_e32 v65, v73, v89
  44c4: v_mul_legacy_f32_e32 v69, 0xbf5bab79, v38            ; 0xbf5bab79=-0.8580852f
  44cc: v_mul_legacy_f32_e32 v64, 0x3edbab79, v64            ; 0x3edbab79=0.4290426f
  44d4: s_waitcnt vmcnt(3)
  44d8: v_fmac_f32_e32 v67, v76, v68
  44dc: v_fmac_f32_e32 v66, v78, v68
  44e0: v_fmac_f32_e32 v65, v77, v68
  44e4: v_mul_legacy_f32_e32 v46, v69, v44
  44e8: v_mul_legacy_f32_e32 v69, 0x3f5bab79, v39            ; 0x3f5bab79=0.8580852f
  44f0: v_fmac_f32_e32 v67, v79, v64
  44f4: s_waitcnt vmcnt(2)
  44f8: v_fmac_f32_e32 v65, v81, v46
  44fc: v_mul_legacy_f32_e32 v68, v69, v38
  4500: v_fmac_f32_e32 v66, v82, v46
  4504: v_mul_legacy_f32_e32 v69, 0xbf723897, v37            ; 0xbf723897=-0.946176f
  450c: v_fmac_f32_e32 v67, v80, v46
  4510: v_fmac_f32_e32 v65, v83, v64
  4514: s_waitcnt vmcnt(1)
  4518: v_fmac_f32_e32 v66, v86, v68
  451c: v_fmaak_f32 v44, v69, v44, 0xbea17b0f                ; 0xbea17b0f=-0.315392f
  4524: v_fmac_f32_e32 v67, v84, v68
  4528: v_fmac_f32_e32 v65, v85, v68
  452c: v_fmac_f32_e32 v66, v87, v64
  4530: v_mul_legacy_f32_e32 v44, 0x3f490fdb, v44            ; 0x3f490fdb=0.7853982f
  4538: s_waitcnt vmcnt(0)
  453c: v_fmac_f32_e32 v67, v57, v44
  4540: v_fmac_f32_e32 v65, v58, v44
  4544: v_fmac_f32_e32 v66, v59, v44
  4548: v_sub_f32_e32 v44, 1.0, v31
  454c: v_mul_legacy_f32_e32 v46, s20, v67
  4550: v_mul_legacy_f32_e32 v57, s20, v65
  4554: v_mul_legacy_f32_e32 v58, s20, v66
  4558: v_mul_legacy_f32_e32 v44, v33, v44
  455c: v_max_f32_e32 v46, 0, v46
  4560: v_max_f32_e32 v57, 0, v57
  4564: v_max_f32_e32 v58, 0, v58
  4568: v_fma_f32 v46, v44, v46, -v48
  4570: v_fma_f32 v57, v44, v57, -v47
  4578: v_fma_f32 v44, v44, v58, -v45
  4580: v_fmac_f32_e32 v48, v46, v56
  4584: v_fmac_f32_e32 v47, v57, v56
  4588: v_fmac_f32_e32 v45, v44, v56
L_458c:
  458c: s_mov_b32 exec_lo, s3
  4590: v_mul_legacy_f32_e32 v46, 0x3d9ba11b, v40            ; 0x3d9ba11b=0.07599088f
  4598: v_fmac_f32_e32 v43, v46, v48
  459c: v_fmac_f32_e32 v24, v46, v47
  45a0: v_fmac_f32_e32 v23, v46, v45
L_45a4:
  45a4: s_mov_b32 exec_lo, s30
  45a8: s_load_dwordx4 s[24:27], s[4:5], 0x280
  45b0: s_load_dwordx4 s[8:11], s[4:5], 0x2e0
  45b8: s_mov_b32 s38, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  45c0: s_mov_b32 s37, 0xc00000
  45c8: s_movk_i32 s36, 0x92
  45cc: s_mov_b32 s39, 0
  45d0: v_mul_legacy_f32_e32 v45, v35, v35
  45d4: v_sub_f32_e32 v53, v53, v60
  45d8: v_sub_f32_e32 v54, v54, v61
  45dc: v_sub_f32_e32 v55, v55, v62
  45e0: v_fmac_f32_e32 v45, v34, v34
  45e4: v_fmac_f32_e32 v45, v36, v36
  45e8: s_waitcnt lgkmcnt(0)
  45ec: s_buffer_load_dwordx2 s[30:31], s[8:11], 0x6ec
  45f4: s_buffer_load_dword s28, s[8:11], 0x6d0
  45fc: s_buffer_load_dwordx4 s[32:35], s[8:11], 0x6dc
  4604: s_load_dwordx8 s[8:15], s[4:5], 0x4c0
  460c: s_load_dwordx8 s[56:63], s[4:5], 0xa00
  4614: s_buffer_load_dword s3, s[24:27], 0x6e8
  461c: s_buffer_load_dwordx4 s[16:19], s[24:27], 0x798
  4624: v_sqrt_f32_e32 v45, v45
  4628: s_waitcnt lgkmcnt(0)
  462c: v_mov_b32_e32 v47, s31
  4630: v_subrev_f32_e32 v57, s28, v19
  4634: v_fma_f32 v44, s33, v20, s30
  463c: v_sub_f32_e64 v48, s32, s28
  4644: v_fmac_f32_e32 v47, s34, v21
  4648: v_rcp_f32_e32 v56, s18
  464c: v_fma_f32 v45, s16, v45, s17 clamp
  4654: s_mov_b32 s16, 0x3d23d70a                            ; 0x3d23d70a=0.04f
  465c: image_sample_lz v46, [v44,v47], s[8:15], s[36:39] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4668: image_sample_lz v44, [v44,v47], s[56:63], s[36:39] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4674: v_nop
  4678: s_buffer_load_dwordx8 s[8:15], s[24:27], 0x7a8
  4680: v_sub_f32_e32 v47, 1.0, v31
  4684: v_and_b32_e32 v59, 0x7fffffff, v56
  468c: v_cmp_class_f32_e64 vcc_lo, v56, 0x204
  4698: v_sub_f32_e32 v45, v47, v45
  469c: v_cndmask_b32_e32 v56, v56, v59, vcc_lo
  46a0: v_max_f32_e32 v45, 0, v45
  46a4: s_waitcnt lgkmcnt(0)
  46a8: v_sub_f32_e64 v58, s11, s8
  46b0: v_sub_f32_e64 v47, s13, s10
  46b8: v_fma_f32 v58, v58, v45, s8
  46c0: v_sub_f32_e32 v64, 1.0, v58
  46c4: v_add_f32_e32 v58, -1.0, v58
  46c8: s_waitcnt vmcnt(1)
  46cc: v_fmac_f32_e64 v57, -v48, v46
  46d4: v_max3_f32 v46, 0x3d23d70a, s16, s16                 ; 0x3d23d70a=0.04f
  46e0: v_sub_f32_e64 v48, s12, s9
  46e8: v_subrev_f32_e32 v57, s15, v57
  46ec: v_add_f32_e32 v46, 0xbda3d70a, v46                   ; 0xbda3d70a=-0.08f
  46f4: v_fma_f32 v48, v48, v45, s9
  46fc: v_fma_f32 v45, v47, v45, s10
  4704: s_waitcnt vmcnt(0)
  4708: v_fmac_f32_e64 v57, -s18, v44
  4710: v_mul_legacy_f32_e64 v46, 0x3f8b2164, v46 clamp      ; 0x3f8b2164=1.086957f
  471c: v_sub_f32_e32 v59, 1.0, v48
  4720: v_sub_f32_e32 v47, 1.0, v45
  4724: v_add_f32_e32 v45, -1.0, v45
  4728: v_mul_legacy_f32_e64 v56, v56, v57 clamp
  4730: v_add_f32_e32 v48, -1.0, v48
  4734: v_mul_legacy_f32_e32 v46, 0x3f100000, v46            ; 0x3f100000=0.5625f
  473c: v_mul_legacy_f32_e64 v44, v44, s14 clamp
  4744: v_fmac_f32_e32 v45, v47, v56
  4748: v_fmac_f32_e32 v58, v64, v56
  474c: v_fmac_f32_e32 v48, v59, v56
  4750: v_sub_f32_e32 v47, 1.0, v22
  4754: v_fmac_f32_e32 v60, v46, v53
  4758: v_fmac_f32_e32 v61, v46, v54
  475c: v_fmac_f32_e32 v62, v46, v55
  4760: v_fma_f32 v45, v45, v44, 1.0
  4768: v_fma_f32 v46, v48, v44, 1.0
  4770: v_fma_f32 v44, v58, v44, 1.0
  4778: v_mul_legacy_f32_e32 v53, v43, v47
  477c: v_mul_legacy_f32_e32 v24, v24, v47
  4780: v_mul_legacy_f32_e32 v23, v23, v47
  4784: v_mul_legacy_f32_e32 v54, v60, v22
  4788: v_mul_legacy_f32_e32 v55, v61, v22
  478c: v_mul_legacy_f32_e32 v48, s3, v44
  4790: v_mul_legacy_f32_e32 v47, s3, v46
  4794: v_mul_legacy_f32_e32 v44, s3, v45
  4798: v_mul_legacy_f32_e32 v22, v62, v22
  479c: v_mul_legacy_f32_e32 v46, v53, v48
  47a0: v_mul_legacy_f32_e32 v45, v24, v47
  47a4: v_mul_legacy_f32_e32 v43, v23, v44
  47a8: v_mul_legacy_f32_e32 v22, v22, v44
  47ac: v_mul_legacy_f32_e32 v24, v55, v47
  47b0: v_mul_legacy_f32_e32 v23, v54, v48
L_47b4:
  47b4: v_writelane_b32 v112, s45, 5
  47bc: s_and_b32 s3, s96, 1
  47c0: s_mov_b32 s80, s69
  47c4: s_cmp_eq_u32 s3, 0
  47c8: s_cbranch_scc1 0xe1c                                 ; -> L_803c
  47cc: s_load_dwordx4 s[12:15], s[4:5], 0x280
  47d4: v_mov_b32_e32 v60, -1
  47d8: s_mov_b32 s16, exec_lo
  47dc: s_waitcnt lgkmcnt(0)
  47e0: s_buffer_load_dwordx4 s[8:11], s[12:15], 0x6dc
  47e8: s_buffer_load_dwordx4 s[40:43], s[12:15], 0x6f8
  47f0: s_waitcnt lgkmcnt(0)
  47f4: v_subrev_f32_e32 v55, s8, v34
  47f8: v_subrev_f32_e32 v54, s9, v35
  47fc: v_subrev_f32_e32 v53, s10, v36
  4800: v_and_b32_e32 v56, 0x7fffffff, v55
  4808: v_and_b32_e32 v57, 0x7fffffff, v54
  4810: v_and_b32_e32 v58, 0x7fffffff, v53
  4818: v_max3_f32 v56, v56, v57, v58
  4820: v_mul_legacy_f32_e64 v58, 0x3d000000, s40            ; 0x3d000000=0.03125f
  482c: v_mul_legacy_f32_e32 v56, s42, v56
  4830: v_log_f32_e32 v56, v56
  4834: v_cvt_u32_f32_e32 v56, v56
  4838: v_lshlrev_b32_e64 v57, v56, 1
  4840: v_cmp_lt_u32_e64 s3, 5, v56
  4848: v_cvt_f32_u32_e32 v57, v57
  484c: v_mul_legacy_f32_e32 v57, v58, v57
  4850: v_cmpx_gt_u32_e32 6, v56
  4854: s_cbranch_execz 32                                   ; -> L_48d8
  4858: s_load_dwordx4 s[8:11], s[4:5], 0x280
  4860: v_rcp_f32_e32 v58, v57
  4864: v_mul_legacy_f32_e32 v59, v55, v58
  4868: v_mul_legacy_f32_e32 v62, v54, v58
  486c: v_mul_legacy_f32_e32 v58, v53, v58
  4870: v_fma_f32 v59, v59, 0.5, 0.5
  4878: v_fma_f32 v62, v62, 0.5, 0.5
  4880: v_fma_f32 v58, v58, 0.5, 0.5
  4888: s_waitcnt lgkmcnt(0)
  488c: s_buffer_load_dword s8, s[8:11], 0x6ec
  4894: s_waitcnt lgkmcnt(0)
  4898: v_cvt_f32_i32_e32 v60, s8
  489c: v_mul_lo_u32 v61, s8, v56
  48a4: v_mul_legacy_f32_e32 v59, v60, v59
  48a8: v_mul_legacy_f32_e32 v58, v60, v58
  48ac: v_cvt_u32_f32_e32 v59, v59
  48b0: v_cvt_u32_f32_e32 v58, v58
  48b4: v_add_nc_u32_e32 v59, v61, v59
  48b8: v_mul_legacy_f32_e32 v61, v60, v62
  48bc: v_mul_lo_u32 v59, v59, s8
  48c4: v_cvt_u32_f32_e32 v61, v61
  48c8: v_add_nc_u32_e32 v59, v59, v61
  48cc: v_mul_lo_u32 v59, v59, s8
  48d4: v_add_nc_u32_e32 v60, v59, v58
L_48d8:
  48d8: s_mov_b32 exec_lo, s16
  48dc: v_mov_b32_e32 v58, 1
  48e0: v_mov_b32_e32 v59, 0
  48e4: s_mov_b32 s12, exec_lo
  48e8: v_cmpx_ne_u32_e32 -1, v60
  48ec: s_cbranch_execz 18                                   ; -> L_4938
  48f0: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  48f8: v_lshlrev_b32_e32 v58, 3, v60
  48fc: s_waitcnt lgkmcnt(0)
  4900: buffer_load_format_x v58, v58, s[8:11], 0 idxen
  4908: s_waitcnt vmcnt(0)
  490c: v_lshrrev_b32_e32 v59, 7, v58
  4910: v_and_b32_e32 v59, 1, v59
  4914: v_cmp_eq_u32_e32 vcc_lo, 1, v59
  4918: v_and_b32_e32 v59, 0xffffff7f, v58
  4920: s_or_b32 s8, vcc_lo, s68
  4924: v_cmp_ne_u32_e32 vcc_lo, 0, v59
  4928: v_cndmask_b32_e64 v58, 0, 1, s8
  4930: v_cndmask_b32_e64 v59, 0, 1, vcc_lo
L_4938:
  4938: s_mov_b32 exec_lo, s12
  493c: v_mov_b32_e32 v62, 1.0
  4940: s_mov_b32 s40, exec_lo
  4944: v_mov_b32_e32 v61, v62
  4948: v_mov_b32_e32 v60, v62
  494c: v_mov_b32_e32 v64, v62
  4950: v_cmpx_ne_u32_e32 0, v58
  4954: s_cbranch_execz 0x24a                                ; -> L_5280
  4958: v_cmp_lt_f32_e64 s8, 0, v49
  4960: v_mov_b32_e32 v60, 0
  4964: s_and_saveexec_b32 s9, s8
  4968: s_cbranch_execz 12                                   ; -> L_499c
  496c: s_load_dwordx4 s[12:15], s[72:73], 32
  4974: s_waitcnt lgkmcnt(0)
  4978: s_buffer_load_dwordx4 s[12:15], s[12:15], 0x110
  4980: s_waitcnt lgkmcnt(0)
  4984: v_mul_legacy_f32_e32 v60, s13, v38
  4988: v_fmac_f32_e32 v60, s12, v39
  498c: v_fmac_f32_e32 v60, s14, v37
  4990: v_cmp_lt_f32_e32 vcc_lo, 0, v60
  4994: v_cndmask_b32_e64 v60, 0, -1, vcc_lo
L_499c:
  499c: s_mov_b32 exec_lo, s9
  49a0: s_load_dwordx4 s[20:23], s[72:73], 0x1e0
  49a8: v_cmp_eq_u32_e32 vcc_lo, -1, v60
  49ac: v_mov_b32_e32 v65, 0
  49b0: v_mov_b32_e32 v64, 1.0
  49b4: v_cndmask_b32_e32 v52, v52, v63, vcc_lo
  49b8: v_mov_b32_e32 v66, v65
  49bc: s_waitcnt lgkmcnt(0)
  49c0: s_buffer_load_dwordx8 s[12:19], s[20:23], 0x210
  49c8: s_buffer_load_dwordx4 s[20:23], s[20:23], 0x230
  49d0: s_load_dwordx4 s[24:27], s[4:5], 0x280
  49d8: s_waitcnt lgkmcnt(0)
  49dc: v_mul_legacy_f32_e32 v61, s12, v34
  49e0: v_mul_legacy_f32_e32 v62, s16, v34
  49e4: v_mul_legacy_f32_e32 v63, s20, v34
  49e8: s_buffer_load_dwordx2 s[10:11], s[24:27], 0x244
  49f0: v_fmac_f32_e32 v61, s13, v35
  49f4: v_fmac_f32_e32 v62, s17, v35
  49f8: v_fmac_f32_e32 v63, s21, v35
  49fc: v_fmac_f32_e32 v61, s14, v36
  4a00: v_fmac_f32_e32 v62, s18, v36
  4a04: v_fmac_f32_e32 v63, s22, v36
  4a08: v_add_f32_e32 v61, s15, v61
  4a0c: v_add_f32_e32 v62, s19, v62
  4a10: v_add_f32_e32 v63, s23, v63
  4a14: v_fma_f32 v67, v61, 2.0, -1.0
  4a1c: v_fma_f32 v69, v62, 2.0, -1.0
  4a24: v_cmp_gt_f32_e64 s9, |v67|, 1.0
  4a2c: v_cmp_gt_f32_e64 s12, |v69|, 1.0
  4a34: v_and_b32_e32 v68, 0x7fffffff, v67
  4a3c: v_and_b32_e32 v69, 0x7fffffff, v69
  4a44: v_mov_b32_e32 v67, v65
  4a48: s_or_b32 s9, s9, s12
  4a4c: s_xor_b32 s9, s9, -1
  4a50: s_and_saveexec_b32 s9, s9
  4a54: s_cbranch_execz 19                                   ; -> L_4aa4
  4a58: s_load_dwordx8 s[12:19], s[4:5], 0x860
  4a60: v_mov_b32_e32 v64, 1.0
  4a64: s_movk_i32 s20, 0x92
  4a68: s_mov_b32 s21, 0xc00000
  4a70: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4a78: s_mov_b32 s23, 0
  4a7c: s_waitcnt lgkmcnt(0)
  4a80: image_sample_l v[65:67], [v61,v62,v64], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4a8c: v_max_f32_e32 v61, v68, v69
  4a90: v_add_f32_e32 v61, 0xbf666666, v61                   ; 0xbf666666=-0.9f
  4a98: v_mul_legacy_f32_e64 v64, 0x41200000, v61 clamp      ; 0x41200000=10f
L_4aa4:
  4aa4: s_mov_b32 exec_lo, s9
  4aa8: s_waitcnt vmcnt(0)
  4aac: v_fma_f32 v61, v66, v63, -v65
  4ab4: s_load_dwordx4 s[12:15], s[72:73], 0x1e0
  4abc: v_mov_b32_e32 v62, 1.0
  4ac0: v_max_f32_e32 v61, 0, v61
  4ac4: v_min_f32_e32 v61, v67, v61
  4ac8: v_mul_legacy_f32_e32 v61, 0xbfb8aa3b, v61            ; 0xbfb8aa3b=-1.442695f
  4ad0: v_exp_f32_e32 v61, v61
  4ad4: s_waitcnt lgkmcnt(0)
  4ad8: s_buffer_load_dword s42, s[12:15], 60
  4ae0: v_add_f32_e64 v63, v61, s11 clamp
  4ae8: v_sub_f32_e32 v61, s10, v63
  4aec: v_fmac_f32_e32 v63, v61, v64
  4af0: s_waitcnt lgkmcnt(0)
  4af4: s_cmp_eq_u32 s42, 0
  4af8: s_cbranch_scc1 0x1c6                                 ; -> L_5214
  4afc: s_load_dwordx4 s[12:15], s[4:5], 0x2e0
  4b04: v_mov_b32_e32 v62, 1.0
  4b08: s_waitcnt lgkmcnt(0)
  4b0c: s_buffer_load_dword s9, s[12:15], 0x70c
  4b14: s_waitcnt lgkmcnt(0)
  4b18: s_and_b32 s9, s9, 32
  4b1c: s_cmp_eq_u32 s9, 0
  4b20: s_cselect_b32 s9, exec_lo, 0
  4b24: s_lshr_b32 s10, s96, 28
  4b28: s_and_b32 s10, 1, s10
  4b2c: s_cmp_eq_u32 s10, 1
  4b30: s_cselect_b32 s10, exec_lo, 0
  4b34: s_or_b32 s9, s10, s9
  4b38: s_and_b32 vcc_lo, exec_lo, s9
  4b3c: s_cbranch_vccnz 0x1b5                                ; -> L_5214
  4b40: v_mul_legacy_f32_e32 v61, v35, v35
  4b44: s_load_dwordx4 s[12:15], s[72:73], 32
  4b4c: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  4b54: v_cmp_eq_u32_e32 vcc_lo, -1, v60
  4b58: v_mov_b32_e32 v68, 0
  4b5c: v_fmac_f32_e32 v61, v34, v34
  4b60: v_cndmask_b32_e64 v65, v37, -v37, vcc_lo
  4b68: v_cndmask_b32_e64 v62, v38, -v38, vcc_lo
  4b70: v_fmac_f32_e32 v61, v36, v36
  4b74: v_mov_b32_e32 v70, v68
  4b78: v_sqrt_f32_e32 v64, v61
  4b7c: v_cndmask_b32_e64 v61, v39, -v39, vcc_lo
  4b84: v_cmp_eq_u32_e32 vcc_lo, 0x1ffd, v10
  4b8c: s_waitcnt lgkmcnt(0)
  4b90: s_buffer_load_dword s9, s[16:19], 0x178
  4b98: s_buffer_load_dwordx4 s[44:47], s[12:15], 0x110
  4ba0: v_mul_legacy_f32_e64 v60, 0x3e800000, v64 clamp      ; 0x3e800000=0.25f
  4bac: v_mul_legacy_f32_e32 v66, s29, v60
  4bb0: v_cndmask_b32_e64 v60, 1.0, 0x3e800000, vcc_lo       ; 0x3e800000=0.25f
  4bbc: v_fma_f32 v61, v66, v61, v34
  4bc4: v_fma_f32 v62, v66, v62, v35
  4bcc: v_fma_f32 v65, v66, v65, v36
  4bd4: s_waitcnt lgkmcnt(0)
  4bd8: v_fmac_f32_e64 v65, -s46, v66
  4be0: v_fmac_f32_e64 v62, -s45, v66
  4be8: v_fmac_f32_e64 v61, -s44, v66
  4bf0: v_mul_legacy_f32_e64 v66, s9, 0.5
  4bf8: s_and_saveexec_b32 s16, s8
  4bfc: s_cbranch_execz 23                                   ; -> L_4c5c
  4c00: s_load_dwordx4 s[12:15], s[4:5], 0x480
  4c08: s_load_dwordx4 s[8:11], s[4:5], 0xc0
  4c10: s_waitcnt lgkmcnt(0)
  4c14: s_buffer_load_dword s12, s[12:15], 12
  4c1c: s_waitcnt lgkmcnt(0)
  4c20: s_lshr_b32 s12, s12, 16
  4c24: s_lshl_b32 s12, s12, 5
  4c28: s_or_b32 s12, s12, 24
  4c2c: s_buffer_load_dword s9, s[8:11], s12
  4c34: s_waitcnt lgkmcnt(0)
  4c38: s_bfe_u32 s8, s9, 0x10014
  4c40: s_and_b32 s9, s9, 0x300000
  4c48: v_mov_b32_e32 v70, s8
  4c4c: s_cmp_eq_u32 s9, 0x200000
  4c54: s_cselect_b32 s9, 1, 0
  4c58: v_mov_b32_e32 v68, s9
L_4c5c:
  4c5c: s_mov_b32 exec_lo, s16
  4c60: s_load_dwordx4 s[56:59], s[72:73], 0x1e0
  4c68: v_cmp_ne_u32_e32 vcc_lo, 0, v70
  4c6c: v_sub_f32_e32 v82, 0.5, v66
  4c70: v_mov_b32_e32 v74, 8
  4c74: s_waitcnt lgkmcnt(0)
  4c78: s_buffer_load_dwordx8 s[28:35], s[56:59], null
  4c80: s_buffer_load_dwordx4 s[36:39], s[56:59], 32
  4c88: s_buffer_load_dwordx16 s[8:23], s[56:59], 0x90
  4c90: s_waitcnt lgkmcnt(0)
  4c94: s_buffer_load_dwordx16 s[12:27], s[56:59], 0xd0
  4c9c: v_mul_legacy_f32_e32 v71, s28, v61
  4ca0: v_mul_legacy_f32_e32 v80, s29, v61
  4ca4: v_mul_legacy_f32_e32 v72, s30, v61
  4ca8: v_fmac_f32_e32 v71, s32, v62
  4cac: v_fmac_f32_e32 v80, s33, v62
  4cb0: v_fmac_f32_e32 v72, s34, v62
  4cb4: v_fmac_f32_e32 v71, s36, v65
  4cb8: v_fmac_f32_e32 v80, s37, v65
  4cbc: v_fmac_f32_e32 v72, s38, v65
  4cc0: s_waitcnt lgkmcnt(0)
  4cc4: v_fma_f32 v67, s8, v71, s12
  4ccc: v_fma_f32 v69, s9, v80, s13
  4cd4: v_cmp_ne_u32_e64 s8, 0, v68
  4cdc: v_fma_f32 v68, s10, v72, s14
  4ce4: s_mov_b32 s9, exec_lo
  4ce8: v_max_f32_e64 v66, |v67|, |v69|
  4cf0: v_cmpx_lt_f32_e32 v66, v82
  4cf4: s_cbranch_execz 9                                    ; -> L_4d1c
  4cf8: s_load_dwordx4 s[12:15], s[4:5], 0x2e0
  4d00: s_waitcnt lgkmcnt(0)
  4d04: s_buffer_load_dword s10, s[12:15], 0x52c
  4d0c: s_waitcnt lgkmcnt(0)
  4d10: s_cmp_eq_u32 s10, 1.0
  4d14: s_cselect_b32 s10, 9, 8
  4d18: v_mov_b32_e32 v74, s10
L_4d1c:
  4d1c: s_mov_b32 exec_lo, s9
  4d20: s_buffer_load_dwordx16 s[24:39], s[56:59], 0xd0
  4d28: s_waitcnt lgkmcnt(0)
  4d2c: s_buffer_load_dwordx16 s[12:27], s[56:59], 0x90
  4d34: s_waitcnt lgkmcnt(0)
  4d38: s_load_dwordx4 s[12:15], s[72:73], 0x1e0
  4d40: v_or_b32_e32 v76, 2, v74
  4d44: v_fma_f32 v73, s16, v71, s28
  4d4c: v_fma_f32 v77, s17, v80, s29
  4d54: s_waitcnt lgkmcnt(0)
  4d58: s_buffer_load_dwordx4 s[56:59], s[12:15], 0x280
  4d60: v_fma_f32 v75, s20, v71, s32
  4d68: v_fma_f32 v78, s21, v80, s33
  4d70: v_fma_f32 v81, s25, v80, s37
  4d78: v_max_f32_e64 v70, |v73|, |v77|
  4d80: v_fma_f32 v79, s18, v72, s30
  4d88: v_fma_f32 v80, s22, v72, s34
  4d90: v_cmp_lt_f32_e64 s9, v70, v82
  4d98: v_cndmask_b32_e64 v83, v74, v76, s9
  4da0: v_fma_f32 v76, s24, v71, s36
  4da8: v_max_f32_e64 v71, |v75|, |v78|
  4db0: v_mov_b32_e32 v74, s38
  4db4: v_or_b32_e32 v84, 4, v83
  4db8: s_waitcnt lgkmcnt(0)
  4dbc: s_cmp_eq_u32 s59, 0
  4dc0: v_cmp_lt_f32_e64 s9, v71, v82
  4dc8: v_fmac_f32_e32 v74, s26, v72
  4dcc: v_max_f32_e64 v72, |v76|, |v81|
  4dd4: v_cndmask_b32_e64 v82, v83, v84, s9
  4ddc: s_cbranch_scc1 44                                    ; -> L_4e90
  4de0: s_load_dwordx4 s[24:27], s[72:73], 0x1e0
  4de8: s_mov_b32 s10, exec_lo
  4dec: s_waitcnt lgkmcnt(0)
  4df0: s_buffer_load_dwordx8 s[12:19], s[24:27], 0x250
  4df8: s_buffer_load_dwordx4 s[20:23], s[24:27], 0x270
  4e00: s_waitcnt lgkmcnt(0)
  4e04: v_mul_legacy_f32_e32 v83, s12, v61
  4e08: v_mul_legacy_f32_e32 v84, s14, v61
  4e0c: v_mul_legacy_f32_e32 v85, s15, v61
  4e10: v_fmac_f32_e32 v83, s16, v62
  4e14: v_fmac_f32_e32 v84, s18, v62
  4e18: v_fmac_f32_e32 v85, s19, v62
  4e1c: v_fmac_f32_e32 v83, s20, v65
  4e20: v_fmac_f32_e32 v84, s22, v65
  4e24: v_fmac_f32_e32 v85, s23, v65
  4e28: v_add_f32_e32 v86, s56, v83
  4e2c: v_add_f32_e32 v83, s58, v84
  4e30: v_add_f32_e32 v84, s59, v85
  4e34: v_mov_b32_e32 v85, 0
  4e38: v_cmpx_lt_f32_e64 |v86|, v84
  4e40: s_cbranch_execz 14                                   ; -> L_4e7c
  4e44: s_buffer_load_dwordx8 s[12:19], s[24:27], 0x250
  4e4c: v_cmp_le_f32_e64 s9, 0, v83
  4e54: s_waitcnt lgkmcnt(0)
  4e58: v_mul_legacy_f32_e32 v61, s13, v61
  4e5c: v_fmac_f32_e32 v61, s17, v62
  4e60: v_fmac_f32_e32 v61, s21, v65
  4e64: v_add_f32_e32 v61, s57, v61
  4e68: v_cmp_lt_f32_e64 s11, |v61|, v84
  4e70: s_and_b32 s9, s11, s9
  4e74: v_cndmask_b32_e64 v85, 0, -1, s9
L_4e7c:
  4e7c: s_mov_b32 exec_lo, s10
  4e80: v_cmp_eq_u32_e64 s9, -1, v85
  4e88: v_cndmask_b32_e64 v82, 8, v82, s9
L_4e90:
  4e90: v_ffbl_b32_e32 v61, v82
  4e94: s_mov_b32 s14, exec_lo
  4e98: v_cmp_eq_u32_e64 s11, 1, v61
  4ea0: v_cmp_eq_u32_e64 s12, 2, v61
  4ea8: v_cmp_eq_u32_e64 s9, 3, v61
  4eb0: v_cmp_eq_u32_e64 s10, 0, v61
  4eb8: v_cndmask_b32_e64 v62, v69, v77, s11
  4ec0: v_cndmask_b32_e64 v65, v67, v73, s11
  4ec8: v_cvt_f32_i32_e32 v69, v61
  4ecc: v_cndmask_b32_e64 v67, v68, v79, s11
  4ed4: v_add_f32_e64 v73, s42, -1.0
  4edc: v_cndmask_b32_e64 v62, v62, v78, s12
  4ee4: v_cndmask_b32_e64 v65, v65, v75, s12
  4eec: v_add_f32_e32 v68, 0.5, v69
  4ef0: v_cndmask_b32_e64 v67, v67, v80, s12
  4ef8: v_cndmask_b32_e64 v62, v62, v81, s9
  4f00: v_cndmask_b32_e64 v65, v65, v76, s9
  4f08: v_cndmask_b32_e64 v61, v67, v74, s9
  4f10: v_add_f32_e32 v62, v68, v62
  4f14: v_add_f32_e32 v67, 0.5, v65
  4f18: v_mov_b32_e32 v65, 0
  4f1c: v_mul_legacy_f32_e32 v68, 0x3e800000, v62            ; 0x3e800000=0.25f
  4f24: v_cmpx_eq_f32_e32 v69, v73
  4f28: v_cndmask_b32_e64 v62, v66, v70, s11
  4f30: v_cndmask_b32_e64 v62, v62, v71, s12
  4f38: v_cndmask_b32_e64 v62, v62, v72, s9
  4f40: v_cmp_lt_f32_e64 s13, 0.5, v62
  4f48: v_cndmask_b32_e64 v65, 0, -1, s13
  4f50: s_mov_b32 exec_lo, s14
  4f54: s_load_dwordx4 s[24:27], s[72:73], 0x1e0
  4f5c: v_mul_legacy_f32_e32 v66, s45, v38
  4f60: v_fmac_f32_e32 v66, s44, v39
  4f64: v_fmac_f32_e32 v66, s46, v37
  4f68: s_waitcnt lgkmcnt(0)
  4f6c: s_buffer_load_dwordx8 s[16:23], s[24:27], 0x110
  4f74: s_buffer_load_dwordx4 s[24:27], s[24:27], 0x130
  4f7c: s_waitcnt lgkmcnt(0)
  4f80: v_mov_b32_e32 v62, s21
  4f84: v_mov_b32_e32 v69, s17
  4f88: v_mov_b32_e32 v70, s25
  4f8c: v_cndmask_b32_e64 v62, s20, v62, s11
  4f94: v_cndmask_b32_e64 v69, s16, v69, s11
  4f9c: v_cndmask_b32_e64 v70, s24, v70, s11
  4fa4: v_cndmask_b32_e64 v62, v62, s22, s12
  4fac: v_cndmask_b32_e64 v69, v69, s18, s12
  4fb4: v_cndmask_b32_e64 v71, v70, s26, s12
  4fbc: v_cndmask_b32_e64 v70, v62, s23, s9
  4fc4: v_cndmask_b32_e64 v69, v69, s19, s9
  4fcc: v_cndmask_b32_e64 v62, v71, s27, s9
  4fd4: s_and_saveexec_b32 s2, s2
  4fd8: s_cbranch_execz 15                                   ; -> L_5018
  4fdc: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  4fe4: s_waitcnt lgkmcnt(0)
  4fe8: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x140
  4ff0: s_waitcnt lgkmcnt(0)
  4ff4: v_mov_b32_e32 v71, s17
  4ff8: v_cndmask_b32_e64 v71, s16, v71, s11
  5000: v_cndmask_b32_e64 v71, v71, s18, s12
  5008: v_cndmask_b32_e64 v71, v71, s19, s9
  5010: v_mul_legacy_f32_e32 v70, v71, v70
  5014: v_mul_legacy_f32_e32 v69, v71, v69
L_5018:
  5018: s_mov_b32 exec_lo, s2
  501c: s_load_dwordx4 s[12:15], s[72:73], 0x1e0
  5024: v_add_f32_e64 v72, v66, 1.0 clamp
  502c: v_mul_legacy_f32_e32 v70, v70, v60
  5030: v_mul_legacy_f32_e32 v60, v69, v60
  5034: s_waitcnt lgkmcnt(0)
  5038: s_buffer_load_dword s2, s[12:15], 0x150
  5040: s_waitcnt lgkmcnt(0)
  5044: v_rcp_f32_e32 v71, s2
  5048: v_cmp_lt_f32_e64 s2, 0, v66
  5050: s_and_b32 s2, s8, s2
  5054: s_and_b32 s2, s10, s2
  5058: v_mul_legacy_f32_e32 v69, v72, v71
  505c: v_fma_f32 v69, v70, v69, v60
  5064: v_min_f32_e32 v62, v69, v62
  5068: v_mov_b32_e32 v69, 0x3e800000                        ; 0x3e800000=0.25f
  5070: s_and_saveexec_b32 s2, s2
  5074: v_sub_f32_e64 v69, 1.0, |v66|
  507c: s_mov_b32 s8, 0x40e00000                             ; 0x40e00000=7f
  5084: v_fma_f32 v70, 0x40e00000, v69, 2.0                  ; 0x40e00000=7f
  5090: v_fma_f32 v69, v69, s8, 0x40100000                   ; 0x40100000=2.25f
  509c: v_mul_legacy_f32_e32 v60, v70, v60
  50a0: s_mov_b32 exec_lo, s2
  50a4: s_load_dwordx8 s[20:27], s[4:5], 0x720
  50ac: s_load_dwordx8 s[12:19], s[4:5], 0x5a0
  50b4: v_sub_f32_e32 v70, v61, v60
  50b8: s_movk_i32 s28, 0x92
  50bc: s_mov_b32 s29, 0xc00000
  50c4: s_brev_b32 s30, 40
  50c8: s_mov_b32 s31, 0
  50cc: v_fmac_f32_e64 v70, -v62, v69
  50d4: s_movk_i32 s56, 0x3092
  50d8: s_mov_b32 s57, 0xc00000
  50e0: s_mov_b32 s58, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  50e8: s_mov_b32 s59, 0
  50ec: v_mov_b32_e32 v62, 1.0
  50f0: s_mov_b32 s2, exec_lo
  50f4: v_mov_b32_e32 v61, v62
  50f8: v_mov_b32_e32 v60, v62
  50fc: s_waitcnt lgkmcnt(0)
  5100: image_sample_lz v71, [v67,v68], s[20:27], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  510c: image_sample_c_lz v69, [v70,v67,v68], s[12:19], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5118: s_waitcnt vmcnt(1)
  511c: v_cmpx_lt_f32_e32 v71, v70
  5120: s_cbranch_execz 12                                   ; -> L_5154
  5124: s_load_dwordx8 s[12:19], s[4:5], 0x6a0
  512c: s_movk_i32 s20, 0x92
  5130: s_mov_b32 s21, 0xc00000
  5138: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  5140: s_mov_b32 s23, 0
  5144: s_waitcnt lgkmcnt(0)
  5148: image_sample_lz v[60:62], [v67,v68], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_5154:
  5154: s_mov_b32 exec_lo, s2
  5158: s_and_saveexec_b32 s2, vcc_lo
  515c: s_cbranch_execz 10                                   ; -> L_5188
  5160: v_mul_legacy_f32_e64 v66, 0x40a00000, v66 clamp      ; 0x40a00000=5f
  516c: v_madak_f32 v67, -2.0, v66, 0x40400000               ; 0x40400000=3f
  5174: v_mul_legacy_f32_e32 v66, v66, v66
  5178: v_fma_f32 v66, -v66, v67, 1.0 clamp
  5180: s_waitcnt vmcnt(0)
  5184: v_mul_legacy_f32_e32 v69, v66, v69
L_5188:
  5188: s_mov_b32 exec_lo, s2
  518c: v_cmp_eq_u32_e32 vcc_lo, -1, v65
  5190: s_xor_b32 s2, vcc_lo, -1
  5194: s_and_saveexec_b32 s2, s2
  5198: s_cbranch_execz 28                                   ; -> L_520c
  519c: v_mov_b32_e32 v65, 0
  51a0: s_and_saveexec_b32 s12, s9
  51a4: s_cbranch_execz 10                                   ; -> L_51d0
  51a8: s_load_dwordx4 s[8:11], s[72:73], 0x1e0
  51b0: s_waitcnt lgkmcnt(0)
  51b4: s_buffer_load_dword s8, s[8:11], 0x1c8
  51bc: s_waitcnt lgkmcnt(0)
  51c0: s_and_b32 s8, 1, s8
  51c4: s_cmp_eq_u32 s8, 1
  51c8: s_cselect_b32 s8, -1, 0
  51cc: v_mov_b32_e32 v65, s8
L_51d0:
  51d0: s_mov_b32 exec_lo, s12
  51d4: v_cmp_lt_f32_e32 vcc_lo, 0x41800000, v64             ; 0x41800000=16f
  51dc: s_waitcnt vmcnt(0)
  51e0: v_sub_f32_e32 v52, v52, v69
  51e4: v_cndmask_b32_e64 v64, 0, 1.0, vcc_lo
  51ec: v_cmp_eq_u32_e32 vcc_lo, -1, v65
  51f0: v_cndmask_b32_e64 v65, 0, 1.0, vcc_lo
  51f8: v_fmac_f32_e32 v65, v64, v31
  51fc: v_min_f32_e32 v64, 1.0, v65
  5200: v_fma_f32 v52, v64, v52, v69
  5208: v_min_f32_e32 v52, v69, v52
L_520c:
  520c: s_mov_b32 exec_lo, s2
  5210: s_branch 3                                           ; -> L_5220
L_5214:
  5214: v_mov_b32_e32 v61, v62
  5218: v_mov_b32_e32 v60, v62
  521c: s_nop 0
L_5220:
  5220: v_mul_legacy_f32_e32 v63, v63, v33
  5224: s_and_b32 s2, s96, 0x800
  522c: s_cmp_eq_u32 s2, 0
  5230: v_mul_legacy_f32_e32 v52, v63, v52
  5234: s_cbranch_scc1 17                                    ; -> L_527c
  5238: s_load_dwordx4 s[8:11], s[4:5], 0x2e0
  5240: v_sub_f32_e32 v63, 1.0, v31
  5244: v_mul_legacy_f32_e32 v63, v52, v63
  5248: s_waitcnt lgkmcnt(0)
  524c: s_buffer_load_dword s2, s[8:11], 0x70c
  5254: s_lshr_b32 s8, s96, 7
  5258: s_and_b32 s8, 1, s8
  525c: s_cmp_eq_u32 s8, 1
  5260: s_cselect_b32 s8, exec_lo, 0
  5264: v_cndmask_b32_e64 v64, v63, v52, s8
  526c: s_waitcnt lgkmcnt(0)
  5270: s_and_b32 s2, s2, 64
  5274: s_cmp_eq_u32 s2, 0
  5278: s_cbranch_scc0 1                                     ; -> L_5280
L_527c:
  527c: v_mov_b32_e32 v64, 0
L_5280:
  5280: s_mov_b32 exec_lo, s40
  5284: s_load_dwordx4 s[12:15], s[4:5], 0x280
  528c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  5294: s_lshr_b32 s2, s96, 1
  5298: v_cmp_ne_u32_e32 vcc_lo, 0, v59
  529c: s_and_b32 s16, 1, s2
  52a0: v_cmp_ne_u32_e64 s2, 0, v58
  52a8: s_cmp_eq_u32 s16, 1
  52ac: v_mul_legacy_f32_e32 v51, s41, v51
  52b0: v_cndmask_b32_e64 v58, 0, 1.0, s2
  52b8: s_cselect_b32 s2, exec_lo, 0
  52bc: s_and_b32 vcc_lo, s2, vcc_lo
  52c0: v_cndmask_b32_e32 v52, 0, v51, vcc_lo
  52c4: s_waitcnt lgkmcnt(0)
  52c8: s_buffer_load_dword s12, s[12:15], 0x710
  52d0: s_buffer_load_dwordx4 s[60:63], s[8:11], 0x730
  52d8: s_buffer_load_dword s2, s[8:11], 0x73c
  52e0: s_buffer_load_dwordx4 s[56:59], s[8:11], 0x740
  52e8: s_waitcnt lgkmcnt(0)
  52ec: v_mul_legacy_f32_e32 v58, s12, v58
  52f0: v_mov_b32_e32 v59, s62
  52f4: v_mov_b32_e32 v65, s61
  52f8: v_mov_b32_e32 v66, s58
  52fc: v_mov_b32_e32 v67, s57
  5300: v_mov_b32_e32 v68, s56
  5304: v_mov_b32_e32 v63, s60
  5308: s_and_b32 s8, s2, 8
  530c: s_cmp_eq_u32 s8, 0
  5310: s_cbranch_scc1 0x69                                  ; -> L_54b8
  5314: s_load_dwordx4 s[8:11], s[4:5], 0xc00
  531c: s_movk_i32 s64, 0x92
  5320: s_mov_b32 s65, 0xc00000
  5328: s_mov_b32 s66, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  5330: s_mov_b32 s67, 0
  5334: s_waitcnt lgkmcnt(0)
  5338: s_buffer_load_dwordx8 s[8:15], s[8:11], null
  5340: s_load_dwordx8 s[24:31], s[4:5], 0x840
  5348: s_load_dwordx8 s[16:23], s[4:5], 0x5e0
  5350: s_load_dwordx8 s[40:47], s[4:5], 0xaa0
  5358: s_load_dwordx8 s[32:39], s[4:5], 0x580
  5360: s_waitcnt lgkmcnt(0)
  5364: v_rcp_f32_e32 v59, s14
  5368: v_subrev_f32_e32 v67, s12, v20
  536c: v_subrev_f32_e32 v68, s13, v21
  5370: s_waitcnt vmcnt(0)
  5374: v_subrev_f32_e32 v69, s8, v20
  5378: v_subrev_f32_e32 v70, s9, v21
  537c: v_rcp_f32_e32 v63, s15
  5380: v_fma_f32 v81, -0.5, s14, v20
  5388: v_fma_f32 v82, -0.5, s15, v21
  5390: v_rcp_f32_e32 v65, s10
  5394: v_mul_legacy_f32_e32 v59, v67, v59
  5398: v_subrev_f32_e32 v81, s12, v81
  539c: v_subrev_f32_e32 v82, s13, v82
  53a0: v_rcp_f32_e32 v66, s11
  53a4: v_fma_f32 v63, -v68, v63, 1.0
  53ac: v_mul_legacy_f32_e32 v77, v69, v65
  53b0: v_fma_f32 v78, -v70, v66, 1.0
  53b8: image_sample_lz v[65:68], [v59,v63], s[24:31], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  53c4: image_sample_lz v[69:72], [v77,v78], s[16:23], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  53d0: image_sample_lz v[73:76], [v59,v63], s[40:47], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  53dc: image_sample_lz v[77:80], [v77,v78], s[32:39], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  53e8: v_mul_legacy_f32_e64 v59, s14, 0.5
  53f0: v_mul_legacy_f32_e64 v63, s15, 0.5
  53f8: v_rcp_f32_e32 v59, v59
  53fc: v_rcp_f32_e32 v63, v63
  5400: v_mul_legacy_f32_e64 v59, |v81|, v59 clamp
  5408: v_mul_legacy_f32_e64 v63, |v82|, v63 clamp
  5410: v_max_f32_e32 v59, v59, v63
  5414: v_add_f32_e32 v59, 0xbf4ccccd, v59                   ; 0xbf4ccccd=-0.8f
  541c: v_mul_legacy_f32_e64 v59, 0x40a00001, v59 clamp      ; 0x40a00001=5f
  5428: v_madak_f32 v63, -2.0, v59, 0x40400000               ; 0x40400000=3f
  5430: v_mul_legacy_f32_e32 v59, v59, v59
  5434: v_mul_legacy_f32_e32 v59, v59, v63
  5438: s_waitcnt vmcnt(2)
  543c: v_sub_f32_e32 v63, v69, v65
  5440: v_sub_f32_e32 v69, v70, v66
  5444: v_sub_f32_e32 v70, v71, v67
  5448: v_sub_f32_e32 v71, v72, v68
  544c: s_waitcnt vmcnt(0)
  5450: v_sub_f32_e32 v72, v77, v73
  5454: v_sub_f32_e32 v77, v78, v74
  5458: v_sub_f32_e32 v78, v79, v75
  545c: v_sub_f32_e32 v79, v80, v76
  5460: v_fma_f32 v63, v59, v63, v65
  5468: v_fma_f32 v65, v59, v69, v66
  5470: v_fma_f32 v66, v59, v70, v67
  5478: v_fma_f32 v67, v59, v71, v68
  5480: v_fma_f32 v68, v59, v72, v73
  5488: v_fma_f32 v70, v59, v79, v76
  5490: v_fma_f32 v69, v59, v77, v74
  5498: v_fma_f32 v71, v59, v78, v75
  54a0: v_mul_legacy_f32_e32 v59, v66, v67
  54a4: v_mul_legacy_f32_e32 v63, v63, v67
  54a8: v_mul_legacy_f32_e32 v65, v65, v67
  54ac: v_mul_legacy_f32_e32 v68, v68, v70
  54b0: v_mul_legacy_f32_e32 v67, v69, v70
  54b4: v_mul_legacy_f32_e32 v66, v71, v70
L_54b8:
  54b8: s_and_b32 s9, s96, 2
  54bc: s_and_b32 s8, s2, 40
  54c0: v_writelane_b32 v112, s9, 6
  54c8: s_cmp_lg_u32 s8, 40
  54cc: s_cbranch_scc1 6                                     ; -> L_54e8
  54d0: v_mul_legacy_f32_e32 v63, s60, v63
  54d4: v_mul_legacy_f32_e32 v65, s61, v65
  54d8: v_mul_legacy_f32_e32 v59, s62, v59
  54dc: v_mul_legacy_f32_e32 v68, s56, v68
  54e0: v_mul_legacy_f32_e32 v67, s57, v67
  54e4: v_mul_legacy_f32_e32 v66, s58, v66
L_54e8:
  54e8: s_and_b32 s2, s2, 16
  54ec: s_cmp_eq_u32 s2, 0
  54f0: s_cbranch_scc1 18                                    ; -> L_553c
  54f4: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  54fc: s_waitcnt lgkmcnt(0)
  5500: s_buffer_load_dwordx8 s[8:15], s[8:11], 0x700
  5508: s_waitcnt vmcnt(0), lgkmcnt(0)
  550c: v_sub_f32_e32 v69, s8, v63
  5510: v_sub_f32_e32 v70, s9, v65
  5514: v_sub_f32_e32 v71, s10, v59
  5518: v_sub_f32_e32 v72, s12, v68
  551c: v_sub_f32_e32 v73, s13, v67
  5520: v_sub_f32_e32 v74, s14, v66
  5524: v_fmac_f32_e32 v63, s11, v69
  5528: v_fmac_f32_e32 v65, s11, v70
  552c: v_fmac_f32_e32 v59, s11, v71
  5530: v_fmac_f32_e32 v68, s11, v72
  5534: v_fmac_f32_e32 v67, s11, v73
  5538: v_fmac_f32_e32 v66, s11, v74
L_553c:
  553c: s_waitcnt vmcnt(0)
  5540: v_mul_legacy_f32_e32 v69, 0.5, v18
  5544: v_cmp_lt_f32_e32 vcc_lo, 0, v49
  5548: v_max_f32_e32 v63, v68, v63
  554c: v_max_f32_e32 v65, v67, v65
  5550: v_max_f32_e32 v66, v66, v59
  5554: v_max_f32_e32 v69, v50, v69
  5558: s_xor_b32 s2, s3, -1
  555c: v_cndmask_b32_e32 v49, v50, v69, vcc_lo
  5560: v_mov_b32_e32 v50, -1
  5564: s_and_saveexec_b32 s2, s2
  5568: s_cbranch_execz 32                                   ; -> L_55ec
  556c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  5574: v_rcp_f32_e32 v50, v57
  5578: v_mul_legacy_f32_e32 v55, v55, v50
  557c: v_mul_legacy_f32_e32 v54, v54, v50
  5580: v_mul_legacy_f32_e32 v50, v53, v50
  5584: v_fma_f32 v55, v55, 0.5, 0.5
  558c: v_fma_f32 v54, v54, 0.5, 0.5
  5594: v_fma_f32 v50, v50, 0.5, 0.5
  559c: s_waitcnt lgkmcnt(0)
  55a0: s_buffer_load_dword s3, s[8:11], 0x6ec
  55a8: s_waitcnt lgkmcnt(0)
  55ac: v_cvt_f32_i32_e32 v57, s3
  55b0: v_mul_lo_u32 v56, s3, v56
  55b8: v_mul_legacy_f32_e32 v55, v57, v55
  55bc: v_mul_legacy_f32_e32 v54, v57, v54
  55c0: v_mul_legacy_f32_e32 v50, v57, v50
  55c4: v_cvt_u32_f32_e32 v55, v55
  55c8: v_cvt_u32_f32_e32 v53, v54
  55cc: v_cvt_u32_f32_e32 v50, v50
  55d0: v_add_nc_u32_e32 v55, v56, v55
  55d4: v_mul_lo_u32 v55, v55, s3
  55dc: v_add_nc_u32_e32 v53, v55, v53
  55e0: v_mul_lo_u32 v53, v53, s3
  55e8: v_add_nc_u32_e32 v50, v53, v50
L_55ec:
  55ec: s_mov_b32 exec_lo, s2
  55f0: v_mov_b32_e32 v53, 0
  55f4: v_cmp_ne_u32_e32 vcc_lo, -1, v50
  55f8: v_lshlrev_b32_e32 v50, 3, v50
  55fc: v_mov_b32_e32 v56, 1
  5600: v_mov_b32_e32 v54, v53
  5604: v_mov_b32_e32 v59, v53
  5608: v_cndmask_b32_e32 v50, -1, v50, vcc_lo
  560c: s_and_saveexec_b32 s2, vcc_lo
  5610: s_cbranch_execz 21                                   ; -> L_5668
  5614: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  561c: s_waitcnt lgkmcnt(0)
  5620: buffer_load_format_x v53, v50, s[8:11], 0 idxen
  5628: s_waitcnt vmcnt(0)
  562c: v_lshrrev_b32_e32 v54, 7, v53
  5630: v_and_b32_e32 v55, 0xffffff7f, v53
  5638: v_and_b32_e32 v54, 1, v54
  563c: v_cmp_eq_u32_e32 vcc_lo, 1, v54
  5640: v_and_b32_e32 v54, 0xff, v53
  5648: v_and_b32_e32 v53, 0xffffff00, v53
  5650: s_or_b32 s3, vcc_lo, s68
  5654: v_cmp_ne_u32_e32 vcc_lo, 0, v55
  5658: v_cndmask_b32_e64 v56, 0, 1, s3
  5660: v_cndmask_b32_e64 v59, 0, 1, vcc_lo
L_5668:
  5668: s_mov_b32 exec_lo, s2
  566c: v_mov_b32_e32 v55, 0
  5670: v_cmp_ne_u32_e32 vcc_lo, 0, v56
  5674: v_cmp_lt_f32_e64 s2, 0, v58
  567c: v_mov_b32_e32 v56, v55
  5680: v_mov_b32_e32 v57, v55
  5684: s_and_b32 s2, s2, vcc_lo
  5688: s_and_saveexec_b32 s44, s2
  568c: s_cbranch_execz 0x92                                 ; -> L_58d8
  5690: s_load_dwordx4 s[32:35], s[72:73], 32
  5698: v_mul_legacy_f32_e32 v55, 0x3903126f, v19            ; 0x3903126f=0.000125f
  56a0: s_load_dwordx8 s[8:15], s[4:5], 0xa60
  56a8: s_load_dwordx4 s[36:39], s[4:5], 0x340
  56b0: s_load_dwordx8 s[16:23], s[4:5], 0x780
  56b8: s_mov_b32 s43, 0
  56bc: v_log_f32_e32 v55, v55
  56c0: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  56c8: s_mov_b32 s41, 0xc00000
  56d0: s_movk_i32 s40, 0x92
  56d4: v_mul_legacy_f32_e32 v55, 0x3e800000, v55            ; 0x3e800000=0.25f
  56dc: s_waitcnt lgkmcnt(0)
  56e0: s_buffer_load_dwordx4 s[24:27], s[32:35], 0x120
  56e8: v_exp_f32_e32 v55, v55
  56ec: s_buffer_load_dwordx4 s[28:31], s[32:35], 0x13c
  56f4: image_sample_lz v[67:69], v55, s[8:15], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  56fc: v_nop
  5700: s_buffer_load_dwordx4 s[8:11], s[32:35], 0x148
  5708: s_buffer_load_dword s2, s[36:39], 0xb4
  5710: s_waitcnt lgkmcnt(0)
  5714: v_mul_legacy_f32_e32 v56, s25, v38
  5718: v_fma_f32 v56, -s24, v39, -v56
  5720: v_fmac_f32_e64 v56, -s26, v37
  5728: v_sqrt_f32_e64 v57, |v56|
  5730: v_cmp_gt_f32_e32 vcc_lo, 0, v56
  5734: v_mov_b32_e32 v56, 1.0
  5738: v_cndmask_b32_e64 v55, v57, -v57, vcc_lo
  5740: v_mul_legacy_f32_e32 v57, v60, v64
  5744: v_mul_legacy_f32_e32 v60, v61, v64
  5748: v_mul_legacy_f32_e32 v61, v62, v64
  574c: v_add_f32_e64 v64, s8, -1.0
  5754: v_fma_f32 v55, v55, 0.5, 0.5
  575c: v_mul_legacy_f32_e32 v57, v57, v58
  5760: v_mul_legacy_f32_e32 v60, v60, v58
  5764: v_mul_legacy_f32_e32 v61, v61, v58
  5768: v_add_f32_e64 v62, s9, -1.0
  5770: image_sample_lz v[55:56], [v55,v56], s[16:23], s[40:43] dmask:0x3 dim:SQ_RSRC_IMG_2D
  577c: v_mul_legacy_f32_e32 v57, s2, v57
  5780: v_mul_legacy_f32_e32 v58, s2, v60
  5784: v_mul_legacy_f32_e32 v60, s2, v61
  5788: v_add_f32_e64 v61, s10, -1.0
  5790: v_fma_f32 v64, v64, v31, 1.0
  5798: v_mul_legacy_f32_e32 v57, s28, v57
  579c: v_mul_legacy_f32_e32 v58, s29, v58
  57a0: v_mul_legacy_f32_e32 v60, s30, v60
  57a4: v_fma_f32 v62, v62, v31, 1.0
  57ac: v_fma_f32 v61, v61, v31, 1.0
  57b4: s_mov_b32 s8, exec_lo
  57b8: s_waitcnt vmcnt(1)
  57bc: v_mul_legacy_f32_e32 v57, v57, v67
  57c0: v_mul_legacy_f32_e32 v67, v58, v68
  57c4: v_mul_legacy_f32_e32 v58, v60, v69
  57c8: v_mul_legacy_f32_e32 v57, v57, v64
  57cc: v_mul_legacy_f32_e32 v60, v67, v62
  57d0: v_mul_legacy_f32_e32 v58, v58, v61
  57d4: v_cmpx_lt_f32_e32 0, v32
  57d8: s_cbranch_execz 45                                   ; -> L_5890
  57dc: v_cmp_lt_f32_e32 vcc_lo, 0, v57
  57e0: v_cmp_lt_f32_e64 s2, 0, v60
  57e8: v_cmp_lt_f32_e64 s3, 0, v58
  57f0: s_or_b32 s2, vcc_lo, s2
  57f4: s_or_b32 s2, s3, s2
  57f8: s_and_saveexec_b32 s2, s2
  57fc: s_cbranch_execz 36                                   ; -> L_5890
  5800: v_max_f32_e64 v61, 0x38d1b717, -s26                  ; 0x38d1b717=0.0001f
  580c: v_med3_f32 v62, -s26, 0x38d1b717, 1.0                ; 0x38d1b717=0.0001f
  5818: v_mul_legacy_f32_e32 v64, 0xbfb8aa3b, v63            ; 0xbfb8aa3b=-1.442695f
  5820: v_mul_legacy_f32_e32 v67, 0xbfb8aa3b, v65            ; 0xbfb8aa3b=-1.442695f
  5828: v_mul_legacy_f32_e32 v68, 0xbfb8aa3b, v66            ; 0xbfb8aa3b=-1.442695f
  5830: v_rcp_f32_e32 v61, v61
  5834: v_sub_f32_e32 v62, 1.0, v62
  5838: s_mov_b32 s3, 0xbf7ae148                             ; 0xbf7ae148=-0.98f
  5840: v_mul_legacy_f32_e32 v69, v62, v62
  5844: v_mul_legacy_f32_e32 v61, v61, v32
  5848: v_max_f32_e32 v61, 0, v61
  584c: v_mul_legacy_f32_e32 v64, v64, v61
  5850: v_mul_legacy_f32_e32 v67, v67, v61
  5854: v_mul_legacy_f32_e32 v61, v68, v61
  5858: v_mul_legacy_f32_e32 v68, v69, v69
  585c: v_exp_f32_e32 v64, v64
  5860: v_mul_legacy_f32_e32 v62, v68, v62
  5864: v_exp_f32_e32 v67, v67
  5868: v_fma_f32 v62, v62, s3, 0x3f7ae148                   ; 0x3f7ae148=0.98f
  5874: v_exp_f32_e32 v61, v61
  5878: v_mul_legacy_f32_e32 v57, v64, v57
  587c: v_mul_legacy_f32_e32 v60, v67, v60
  5880: v_mul_legacy_f32_e32 v57, v57, v62
  5884: v_mul_legacy_f32_e32 v58, v61, v58
  5888: v_mul_legacy_f32_e32 v60, v60, v62
  588c: v_mul_legacy_f32_e32 v58, v58, v62
L_5890:
  5890: s_mov_b32 exec_lo, s8
  5894: v_cmp_eq_u32_e32 vcc_lo, 16, v42
  5898: v_cmp_lt_f32_e64 s2, 0, v40
  58a0: v_mul_legacy_f32_e32 v61, 0x3f747643, v40            ; 0x3f747643=0.9549295f
  58a8: v_mul_legacy_f32_e32 v62, 0x3ea2f983, v41            ; 0x3ea2f983=0.3183099f
  58b0: s_and_b32 vcc_lo, vcc_lo, s2
  58b4: v_cndmask_b32_e32 v61, 0, v61, vcc_lo
  58b8: v_cndmask_b32_e32 v62, 0x3ea2f983, v62, vcc_lo       ; 0x3ea2f983=0.3183099f
  58c0: s_waitcnt vmcnt(0)
  58c4: v_mul_legacy_f32_e32 v61, v61, v56
  58c8: v_fmac_f32_e32 v61, v62, v55
  58cc: v_mul_legacy_f32_e32 v57, v61, v57
  58d0: v_mul_legacy_f32_e32 v56, v61, v60
  58d4: v_mul_legacy_f32_e32 v55, v61, v58
L_58d8:
  58d8: s_mov_b32 exec_lo, s44
  58dc: v_cmp_ne_u32_e32 vcc_lo, 0, v59
  58e0: v_cmp_lt_f32_e64 s2, 0, v52
  58e8: s_mov_b32 s79, 0
  58ec: s_and_b32 s2, s2, vcc_lo
  58f0: s_and_saveexec_b32 s11, s2
  58f4: s_cbranch_execz 0x839                                ; -> L_79dc
  58f8: v_cmp_eq_u32_e32 vcc_lo, 16, v42
  58fc: v_cmp_lt_f32_e64 s9, 0, v40
  5904: v_mul_legacy_f32_e32 v61, 0xbfb8aa3b, v63            ; 0xbfb8aa3b=-1.442695f
  590c: v_mul_legacy_f32_e32 v62, 0xbfb8aa3b, v65            ; 0xbfb8aa3b=-1.442695f
  5914: v_cmp_eq_u32_e64 s2, 0x1ffe, v10
  5920: v_sub_f32_e32 v58, 1.0, v31
  5924: v_mul_legacy_f32_e32 v59, 0x3851b717, v49            ; 0x3851b717=5e-05f
  592c: v_cmp_ne_u32_e64 s3, 0, v42
  5934: v_mul_legacy_f32_e32 v60, 0x3e800000, v49            ; 0x3e800000=0.25f
  593c: v_cmp_lt_f32_e64 s8, 0, v32
  5944: v_mul_legacy_f32_e32 v63, 0xbfb8aa3b, v66            ; 0xbfb8aa3b=-1.442695f
  594c: v_mul_legacy_f32_e32 v64, 0x3f747643, v40            ; 0x3f747643=0.9549295f
  5954: v_mul_legacy_f32_e32 v65, 0x3ea2f983, v41            ; 0x3ea2f983=0.3183099f
  595c: s_and_b32 s9, vcc_lo, s9
L_5960:
  5960: v_mov_b32_e32 v66, v53
  5964: s_cmp_eq_u32 s79, 0
  5968: s_cbranch_scc1 17                                    ; -> L_59b0
  596c: s_nop 0
  5970: s_add_i32 s10, s79, -1
  5974: v_mov_b32_e32 v66, 0
  5978: s_and_b32 s10, s10, 31
  597c: s_lshl_b32 s10, 1, s10
  5980: v_and_b32_e32 v67, s10, v54
  5984: s_mov_b32 s10, exec_lo
  5988: v_cmpx_ne_u32_e32 0, v67
  598c: s_cbranch_execz 6                                    ; -> L_59a8
  5990: s_load_dwordx4 s[12:15], s[4:5], 0x3e0
  5998: v_add_nc_u32_e32 v66, s79, v50
  599c: s_waitcnt lgkmcnt(0)
  59a0: buffer_load_format_x v66, v66, s[12:15], 0 idxen
L_59a8:
  59a8: s_mov_b32 exec_lo, s10
  59ac: s_nop 0
L_59b0:
  59b0: s_or_saveexec_b32 s10, -1
  59b4: v_nop
  59b8: s_and_b32 s12, s88, s10
  59bc: s_waitcnt vmcnt(0)
  59c0: v_cndmask_b32_e64 v2, 0, v66, s12
  59c8: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  59d0: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  59d8: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  59e0: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  59e8: v_permlanex16_b32 v3, v2, 0, 0
  59f0: v_or_b32_e32 v2, v3, v2
  59f4: v_readlane_b32 s12, v2, 0
  59fc: s_mov_b32 exec_lo, s10
  5a00: s_cmp_eq_u32 s12, 0
  5a04: s_cbranch_scc1 0x7f2                                 ; -> L_79d0
  5a08: v_mov_b32_e32 v67, s12
  5a0c: s_lshl_b32 s70, s79, 5
  5a10: s_add_i32 s70, s70, -8
  5a14: s_branch 2                                           ; -> L_5a20
L_5a18:
  5a18: v_mov_b32_e32 v67, s10
  5a1c: s_nop 0
L_5a20:
  5a20: v_readfirstlane_b32 s71, v67
  5a24: s_mov_b32 s77, exec_lo
  5a28: s_ff1_i32_b32 s10, s71
  5a2c: s_and_b32 s12, s10, 31
  5a30: s_lshl_b32 s76, 1, s12
  5a34: v_and_b32_e32 v67, s76, v66
  5a38: v_cmpx_ne_u32_e32 0, v67
  5a3c: s_cbranch_execz 0x7de                                ; -> L_79b8
  5a40: s_add_i32 s10, s70, s10
  5a44: v_mov_b32_e32 v75, 0
  5a48: s_lshl_b32 s104, s10, 9
  5a4c: s_load_dwordx4 s[28:31], s[4:5], 0x320
  5a54: s_or_b32 s10, s104, 96
  5a5c: s_waitcnt lgkmcnt(0)
  5a60: s_buffer_load_dwordx16 s[12:27], s[28:31], s104
  5a68: s_buffer_load_dwordx4 s[36:39], s[28:31], s10
  5a70: s_waitcnt lgkmcnt(0)
  5a74: v_fma_mix_f32 v67, s17, s17, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  5a7c: v_sub_f32_e32 v72, s13, v35
  5a80: v_sub_f32_e32 v71, s12, v34
  5a84: v_sub_f32_e32 v70, s14, v36
  5a88: s_and_b32 s10, s18, 0x20000
  5a90: v_fma_mix_f32 v67, s17, s17, v67 op_sel_hi:[1,1,0]
  5a98: v_mul_legacy_f32_e32 v69, v72, v72
  5a9c: s_bfe_u32 s12, s39, 0x10018
  5aa4: v_cvt_f32_f16_sdwa v95, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  5aac: s_or_b32 s10, s10, s12
  5ab0: v_fma_mix_f32 v67, s18, s18, v67 op_sel_hi:[1,1,0]
  5ab8: v_fmac_f32_e32 v69, v71, v71
  5abc: s_cmp_lg_u32 s10, 0
  5ac0: v_cvt_f32_f16_e32 v98, s23
  5ac4: v_rsq_f32_e32 v67, v67
  5ac8: v_fmac_f32_e32 v69, v70, v70
  5acc: v_sqrt_f32_e32 v68, v69
  5ad0: v_fma_mix_f32 v91, v67, s17, 0 op_sel_hi:[0,1,0]
  5ad8: v_fma_mix_f32 v88, v67, s17, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  5ae0: v_fma_mix_f32 v92, v67, s18, 0 op_sel_hi:[0,1,0]
  5ae8: v_fma_mix_f32 v67, s20, s20, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  5af0: v_fma_mix_f32 v67, s20, s20, v67 op_sel_hi:[1,1,0]
  5af8: v_fma_mix_f32 v67, s21, s21, v67 op_sel_hi:[1,1,0]
  5b00: v_rsq_f32_e32 v67, v67
  5b04: v_fma_mix_f32 v100, v67, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  5b0c: v_fma_mix_f32 v101, v67, s20, 0 op_sel_hi:[0,1,0]
  5b14: v_fma_mix_f32 v102, v67, s21, 0 op_sel_hi:[0,1,0]
  5b1c: v_mul_legacy_f32_e32 v67, v100, v92
  5b20: v_fma_f32 v103, v102, v88, -v67
  5b28: v_mul_legacy_f32_e32 v67, v102, v91
  5b2c: v_fma_f32 v67, v101, v92, -v67
  5b34: v_mov_b32_e32 v2, v67
  5b38: v_mul_legacy_f32_e32 v67, v101, v88
  5b3c: v_fma_f32 v111, v100, v91, -v67
  5b44: v_rsq_f32_e32 v67, v69
  5b48: v_mul_legacy_f32_e32 v73, v67, v71
  5b4c: v_mul_legacy_f32_e32 v74, v67, v72
  5b50: v_mul_legacy_f32_e32 v67, v67, v70
  5b54: s_cbranch_scc1 0x204                                 ; -> L_6368
  5b58: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5b60: s_or_b32 s10, s104, 0xc0
  5b68: s_or_b32 s16, s104, 0xe0
  5b70: s_or_b32 s17, s104, 0x100
  5b78: s_or_b32 s18, s104, 0x120
  5b80: s_or_b32 s19, s104, 0x140
  5b88: s_or_b32 s20, s104, 0x160
  5b90: s_or_b32 s21, s104, 0x180
  5b98: s_waitcnt lgkmcnt(0)
  5b9c: s_buffer_load_dwordx4 s[28:31], s[12:15], s10
  5ba4: s_buffer_load_dwordx4 s[32:35], s[12:15], s16
  5bac: s_buffer_load_dwordx4 s[40:43], s[12:15], s17
  5bb4: s_buffer_load_dwordx4 s[44:47], s[12:15], s18
  5bbc: s_buffer_load_dwordx4 s[56:59], s[12:15], s19
  5bc4: s_buffer_load_dwordx4 s[60:63], s[12:15], s20
  5bcc: s_buffer_load_dwordx4 s[64:67], s[12:15], s21
  5bd4: s_and_saveexec_b32 s10, s2
  5bd8: s_cbranch_execz 0x8b                                 ; -> L_5e08
  5bdc: s_nop 0
  5be0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5be8: s_add_u32 s17, s104, 24
  5bec: s_mov_b32 s16, 0x1000000
  5bf4: s_waitcnt lgkmcnt(0)
  5bf8: s_buffer_load_dword s12, s[12:15], s17
  5c00: s_waitcnt lgkmcnt(0)
  5c04: s_lshr_b32 s13, s12, 20
  5c08: s_and_b32 s13, 1, s13
  5c0c: s_cmp_eq_u32 s13, 1
  5c10: s_cselect_b32 s13, exec_lo, 0
  5c14: s_lshr_b32 s14, s12, 21
  5c18: v_cndmask_b32_e64 v75, 1.0, v31, s13
  5c20: s_and_b32 s14, 1, s14
  5c24: s_cmp_eq_u32 s14, 1
  5c28: v_mul_legacy_f32_e32 v76, v75, v58
  5c2c: s_cselect_b32 s13, exec_lo, 0
  5c30: s_and_b32 s12, s12, s16
  5c34: s_cmp_lg_u32 s12, 0
  5c38: v_cndmask_b32_e64 v75, v75, v76, s13
  5c40: s_cbranch_scc0 95                                    ; -> L_5dc0
  5c44: s_nop 0
  5c48: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5c50: s_add_u32 s16, s104, 60
  5c54: v_mov_b32_e32 v76, 1.0
  5c58: s_waitcnt lgkmcnt(0)
  5c5c: s_buffer_load_dword s12, s[12:15], s16
  5c64: s_waitcnt lgkmcnt(0)
  5c68: s_lshr_b32 s16, s12, 24
  5c6c: s_cmp_lg_u32 s16, 0
  5c70: s_cbranch_scc0 67                                    ; -> L_5d80
  5c74: s_nop 0
  5c78: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5c80: s_movk_i32 s17, 0xa0
  5c84: s_add_i32 s17, s104, s17
  5c88: s_cmp_lg_u32 s16, 1
  5c8c: s_waitcnt lgkmcnt(0)
  5c90: s_buffer_load_dwordx4 s[12:15], s[12:15], s17
  5c98: s_waitcnt lgkmcnt(0)
  5c9c: v_mul_legacy_f32_e64 v76, -v72, s13
  5ca4: v_fmac_f32_e64 v76, -v71, s12
  5cac: v_fmac_f32_e64 v76, -v70, s14
  5cb4: v_add_f32_e64 v76, v76, s15 clamp
  5cbc: v_mul_legacy_f32_e32 v76, v76, v76
  5cc0: s_cbranch_scc0 47                                    ; -> L_5d80
  5cc4: s_nop 0
  5cc8: s_mov_b32 s18, 1
  5ccc: s_nop 0
L_5cd0:
  5cd0: s_cmp_eq_u32 s18, 2
  5cd4: s_cselect_b32 s12, s32, s28
  5cd8: s_cselect_b32 s15, s35, s31
  5cdc: s_cselect_b32 s14, s34, s30
  5ce0: s_cselect_b32 s13, s33, s29
  5ce4: s_cmp_eq_u32 s18, 3
  5ce8: s_cselect_b32 s27, s40, s12
  5cec: s_cselect_b32 s26, s43, s15
  5cf0: s_cselect_b32 s93, s42, s14
  5cf4: s_cselect_b32 s94, s41, s13
  5cf8: s_cmp_eq_u32 s18, 4
  5cfc: s_cselect_b32 s12, s44, s27
  5d00: s_cselect_b32 s15, s47, s26
  5d04: s_cselect_b32 s14, s46, s93
  5d08: s_cselect_b32 s13, s45, s94
  5d0c: s_cmp_eq_u32 s18, 5
  5d10: s_cselect_b32 s27, s56, s12
  5d14: s_cselect_b32 s26, s59, s15
  5d18: s_cselect_b32 s93, s58, s14
  5d1c: s_cselect_b32 s94, s57, s13
  5d20: s_cmp_eq_u32 s18, 6
  5d24: s_cselect_b32 s12, s60, s27
  5d28: s_cselect_b32 s15, s63, s26
  5d2c: s_cselect_b32 s14, s62, s93
  5d30: s_cselect_b32 s13, s61, s94
  5d34: s_cmp_eq_u32 s18, 7
  5d38: s_cselect_b32 s13, s65, s13
  5d3c: s_cselect_b32 s17, s64, s12
  5d40: v_mul_legacy_f32_e64 v77, -v72, s13
  5d48: s_cselect_b32 s14, s66, s14
  5d4c: s_cselect_b32 s12, s67, s15
  5d50: s_add_i32 s18, s18, 1
  5d54: v_fmac_f32_e64 v77, -v71, s17
  5d5c: s_cmp_eq_u32 s18, s16
  5d60: v_fmac_f32_e64 v77, -v70, s14
  5d68: v_add_f32_e64 v77, v77, s12 clamp
  5d70: v_mul_legacy_f32_e32 v77, v77, v77
  5d74: v_mul_legacy_f32_e32 v76, v77, v76
  5d78: s_cbranch_scc0 -43                                   ; -> L_5cd0
  5d7c: s_nop 0
L_5d80:
  5d80: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5d88: s_add_u32 s16, s104, 24
  5d8c: v_sub_f32_e32 v77, 1.0, v76
  5d90: s_waitcnt lgkmcnt(0)
  5d94: s_buffer_load_dword s12, s[12:15], s16
  5d9c: s_waitcnt lgkmcnt(0)
  5da0: s_lshr_b32 s12, s12, 27
  5da4: s_and_b32 s12, 1, s12
  5da8: s_cmp_eq_u32 s12, 1
  5dac: s_cselect_b32 s12, exec_lo, 0
  5db0: v_cndmask_b32_e64 v76, v76, v77, s12
  5db8: v_mul_legacy_f32_e32 v75, v76, v75
  5dbc: s_nop 0
L_5dc0:
  5dc0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5dc8: v_max_f32_e32 v76, 0x38d1b717, v59                   ; 0x38d1b717=0.0001f
  5dd0: v_rcp_f32_e32 v76, v76
  5dd4: s_waitcnt lgkmcnt(0)
  5dd8: s_buffer_load_dwordx16 s[12:27], s[12:15], s104
  5de0: s_waitcnt lgkmcnt(0)
  5de4: s_movk_i32 s12, 0x7fe0
  5de8: s_lshr_b32 s13, s16, 17
  5dec: v_fma_mix_f32 v76, v76, s23, 0 op_sel_hi:[0,1,0] clamp
  5df4: s_and_b32 s12, s12, s13
  5df8: v_fma_mix_f32 v75, s12, v75, 0 op_sel_hi:[1,0,0]
  5e00: v_mul_legacy_f32_e32 v75, v75, v76
  5e04: s_nop 0
L_5e08:
  5e08: s_andn2_b32 exec_lo, s10, exec_lo
  5e0c: s_lshr_b32 s12, s38, 16
  5e10: s_cbranch_execz 0x153                                ; -> L_6360
  5e14: s_nop 0
  5e18: s_cmp_lg_u32 s12, 0
  5e1c: v_cmp_ne_u32_e32 vcc_lo, s12, v10
  5e20: s_cselect_b32 s13, exec_lo, 0
  5e24: s_cmpk_lg_i32 s12, 0x1fff
  5e28: s_cselect_b32 s14, exec_lo, 0
  5e2c: s_and_b32 s13, s13, s14
  5e30: s_cmpk_lg_i32 s12, 0x1ffd
  5e34: s_cselect_b32 s14, exec_lo, 0
  5e38: s_and_b32 s12, s14, s13
  5e3c: s_or_b32 s12, s1, s12
  5e40: s_and_b32 s12, vcc_lo, s12
  5e44: s_and_saveexec_b32 s38, s12
  5e48: s_cbranch_execz 0xb9                                 ; -> L_6130
  5e4c: s_nop 0
  5e50: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5e58: s_add_u32 s16, s104, 16
  5e5c: s_movk_i32 s17, 0x1ff
  5e60: v_mov_b32_e32 v75, 0
  5e64: s_waitcnt lgkmcnt(0)
  5e68: s_buffer_load_dword s12, s[12:15], s16
  5e70: s_waitcnt lgkmcnt(0)
  5e74: s_bfe_u32 s16, s12, 0x90009
  5e7c: s_bfe_u32 s12, s39, 0x10019
  5e84: s_cmp_lg_u32 s12, 0
  5e88: s_cselect_b32 s12, exec_lo, 0
  5e8c: s_cmp_eq_u32 s17, s16
  5e90: s_cselect_b32 s13, exec_lo, 0
  5e94: s_or_b32 s12, s13, s12
  5e98: s_and_b32 vcc_lo, exec_lo, s12
  5e9c: s_cbranch_vccnz 22                                   ; -> L_5ef8
  5ea0: v_cvt_f32_ubyte3_e32 v75, s36
  5ea4: v_mul_legacy_f32_e32 v75, 0x3b808081, v75            ; 0x3b808081=0.003921569f
  5eac: v_cmp_ge_f32_e32 vcc_lo, 0x3f7d70a4, v75             ; 0x3f7d70a4=0.99f
  5eb4: v_mov_b32_e32 v75, 0
  5eb8: s_and_b32 vcc_lo, exec_lo, vcc_lo
  5ebc: s_cbranch_vccnz 14                                   ; -> L_5ef8
  5ec0: s_load_dwordx4 s[12:15], s[4:5], null
  5ec8: s_movk_i32 s17, 0x88
  5ecc: s_mul_i32 s16, s16, s17
  5ed0: s_waitcnt lgkmcnt(0)
  5ed4: s_buffer_load_dword s12, s[12:15], s16
  5edc: s_waitcnt lgkmcnt(0)
  5ee0: s_bfe_u32 s12, s12, 0x10007
  5ee8: s_cmp_lg_u32 s12, 0
  5eec: s_cselect_b32 s12, -1, 0
  5ef0: v_mov_b32_e32 v75, s12
  5ef4: s_nop 0
L_5ef8:
  5ef8: v_cmp_eq_u32_e32 vcc_lo, -1, v75
  5efc: v_mov_b32_e32 v75, 0
  5f00: s_and_b32 vcc_lo, exec_lo, vcc_lo
  5f04: s_cbranch_vccz 0x8a                                  ; -> L_6130
  5f08: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5f10: s_add_u32 s17, s104, 24
  5f14: s_mov_b32 s16, 0x1000000
  5f1c: s_waitcnt lgkmcnt(0)
  5f20: s_buffer_load_dword s12, s[12:15], s17
  5f28: s_waitcnt lgkmcnt(0)
  5f2c: s_lshr_b32 s13, s12, 20
  5f30: s_and_b32 s13, 1, s13
  5f34: s_cmp_eq_u32 s13, 1
  5f38: s_cselect_b32 s13, exec_lo, 0
  5f3c: s_lshr_b32 s14, s12, 21
  5f40: v_cndmask_b32_e64 v75, 1.0, v31, s13
  5f48: s_and_b32 s14, 1, s14
  5f4c: s_cmp_eq_u32 s14, 1
  5f50: v_mul_legacy_f32_e32 v76, v75, v58
  5f54: s_cselect_b32 s13, exec_lo, 0
  5f58: s_and_b32 s12, s12, s16
  5f5c: s_cmp_lg_u32 s12, 0
  5f60: v_cndmask_b32_e64 v75, v75, v76, s13
  5f68: s_cbranch_scc0 95                                    ; -> L_60e8
  5f6c: s_nop 0
  5f70: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5f78: s_add_u32 s16, s104, 60
  5f7c: v_mov_b32_e32 v76, 1.0
  5f80: s_waitcnt lgkmcnt(0)
  5f84: s_buffer_load_dword s12, s[12:15], s16
  5f8c: s_waitcnt lgkmcnt(0)
  5f90: s_lshr_b32 s16, s12, 24
  5f94: s_cmp_lg_u32 s16, 0
  5f98: s_cbranch_scc0 67                                    ; -> L_60a8
  5f9c: s_nop 0
  5fa0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  5fa8: s_movk_i32 s17, 0xa0
  5fac: s_add_i32 s17, s104, s17
  5fb0: s_cmp_lg_u32 s16, 1
  5fb4: s_waitcnt lgkmcnt(0)
  5fb8: s_buffer_load_dwordx4 s[12:15], s[12:15], s17
  5fc0: s_waitcnt lgkmcnt(0)
  5fc4: v_mul_legacy_f32_e64 v76, -v72, s13
  5fcc: v_fmac_f32_e64 v76, -v71, s12
  5fd4: v_fmac_f32_e64 v76, -v70, s14
  5fdc: v_add_f32_e64 v76, v76, s15 clamp
  5fe4: v_mul_legacy_f32_e32 v76, v76, v76
  5fe8: s_cbranch_scc0 47                                    ; -> L_60a8
  5fec: s_nop 0
  5ff0: s_mov_b32 s18, 1
  5ff4: s_nop 0
L_5ff8:
  5ff8: s_cmp_eq_u32 s18, 2
  5ffc: s_cselect_b32 s12, s32, s28
  6000: s_cselect_b32 s15, s35, s31
  6004: s_cselect_b32 s14, s34, s30
  6008: s_cselect_b32 s13, s33, s29
  600c: s_cmp_eq_u32 s18, 3
  6010: s_cselect_b32 s27, s40, s12
  6014: s_cselect_b32 s26, s43, s15
  6018: s_cselect_b32 s93, s42, s14
  601c: s_cselect_b32 s94, s41, s13
  6020: s_cmp_eq_u32 s18, 4
  6024: s_cselect_b32 s12, s44, s27
  6028: s_cselect_b32 s15, s47, s26
  602c: s_cselect_b32 s14, s46, s93
  6030: s_cselect_b32 s13, s45, s94
  6034: s_cmp_eq_u32 s18, 5
  6038: s_cselect_b32 s27, s56, s12
  603c: s_cselect_b32 s26, s59, s15
  6040: s_cselect_b32 s93, s58, s14
  6044: s_cselect_b32 s94, s57, s13
  6048: s_cmp_eq_u32 s18, 6
  604c: s_cselect_b32 s12, s60, s27
  6050: s_cselect_b32 s15, s63, s26
  6054: s_cselect_b32 s14, s62, s93
  6058: s_cselect_b32 s13, s61, s94
  605c: s_cmp_eq_u32 s18, 7
  6060: s_cselect_b32 s13, s65, s13
  6064: s_cselect_b32 s17, s64, s12
  6068: v_mul_legacy_f32_e64 v77, -v72, s13
  6070: s_cselect_b32 s14, s66, s14
  6074: s_cselect_b32 s12, s67, s15
  6078: s_add_i32 s18, s18, 1
  607c: v_fmac_f32_e64 v77, -v71, s17
  6084: s_cmp_eq_u32 s18, s16
  6088: v_fmac_f32_e64 v77, -v70, s14
  6090: v_add_f32_e64 v77, v77, s12 clamp
  6098: v_mul_legacy_f32_e32 v77, v77, v77
  609c: v_mul_legacy_f32_e32 v76, v77, v76
  60a0: s_cbranch_scc0 -43                                   ; -> L_5ff8
  60a4: s_nop 0
L_60a8:
  60a8: s_load_dwordx4 s[12:15], s[4:5], 0x320
  60b0: s_add_u32 s16, s104, 24
  60b4: v_sub_f32_e32 v77, 1.0, v76
  60b8: s_waitcnt lgkmcnt(0)
  60bc: s_buffer_load_dword s12, s[12:15], s16
  60c4: s_waitcnt lgkmcnt(0)
  60c8: s_lshr_b32 s12, s12, 27
  60cc: s_and_b32 s12, 1, s12
  60d0: s_cmp_eq_u32 s12, 1
  60d4: s_cselect_b32 s12, exec_lo, 0
  60d8: v_cndmask_b32_e64 v76, v76, v77, s12
  60e0: v_mul_legacy_f32_e32 v75, v76, v75
  60e4: s_nop 0
L_60e8:
  60e8: s_load_dwordx4 s[12:15], s[4:5], 0x320
  60f0: v_max_f32_e32 v76, 0x38d1b717, v59                   ; 0x38d1b717=0.0001f
  60f8: v_rcp_f32_e32 v76, v76
  60fc: s_waitcnt lgkmcnt(0)
  6100: s_buffer_load_dwordx16 s[12:27], s[12:15], s104
  6108: s_waitcnt lgkmcnt(0)
  610c: s_movk_i32 s12, 0x7fe0
  6110: s_lshr_b32 s13, s16, 17
  6114: v_fma_mix_f32 v76, v76, s23, 0 op_sel_hi:[0,1,0] clamp
  611c: s_and_b32 s12, s12, s13
  6120: v_fma_mix_f32 v75, s12, v75, 0 op_sel_hi:[1,0,0]
  6128: v_mul_legacy_f32_e32 v75, v75, v76
  612c: s_nop 0
L_6130:
  6130: s_andn2_b32 exec_lo, s38, exec_lo
  6134: s_cbranch_execz 0x8a                                 ; -> L_6360
  6138: s_load_dwordx4 s[12:15], s[4:5], 0x320
  6140: s_add_u32 s17, s104, 24
  6144: s_mov_b32 s16, 0x1000000
  614c: s_waitcnt lgkmcnt(0)
  6150: s_buffer_load_dword s12, s[12:15], s17
  6158: s_waitcnt lgkmcnt(0)
  615c: s_lshr_b32 s13, s12, 20
  6160: s_and_b32 s13, 1, s13
  6164: s_cmp_eq_u32 s13, 1
  6168: s_cselect_b32 s13, exec_lo, 0
  616c: s_lshr_b32 s14, s12, 21
  6170: v_cndmask_b32_e64 v75, 1.0, v31, s13
  6178: s_and_b32 s14, 1, s14
  617c: s_cmp_eq_u32 s14, 1
  6180: v_mul_legacy_f32_e32 v76, v75, v58
  6184: s_cselect_b32 s13, exec_lo, 0
  6188: s_and_b32 s12, s12, s16
  618c: s_cmp_lg_u32 s12, 0
  6190: v_cndmask_b32_e64 v75, v75, v76, s13
  6198: s_cbranch_scc0 95                                    ; -> L_6318
  619c: s_nop 0
  61a0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  61a8: s_add_u32 s16, s104, 60
  61ac: v_mov_b32_e32 v76, 1.0
  61b0: s_waitcnt lgkmcnt(0)
  61b4: s_buffer_load_dword s12, s[12:15], s16
  61bc: s_waitcnt lgkmcnt(0)
  61c0: s_lshr_b32 s16, s12, 24
  61c4: s_cmp_lg_u32 s16, 0
  61c8: s_cbranch_scc0 67                                    ; -> L_62d8
  61cc: s_nop 0
  61d0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  61d8: s_movk_i32 s17, 0xa0
  61dc: s_add_i32 s17, s104, s17
  61e0: s_cmp_lg_u32 s16, 1
  61e4: s_waitcnt lgkmcnt(0)
  61e8: s_buffer_load_dwordx4 s[12:15], s[12:15], s17
  61f0: s_waitcnt lgkmcnt(0)
  61f4: v_mul_legacy_f32_e64 v76, -v72, s13
  61fc: v_fmac_f32_e64 v76, -v71, s12
  6204: v_fmac_f32_e64 v76, -v70, s14
  620c: v_add_f32_e64 v76, v76, s15 clamp
  6214: v_mul_legacy_f32_e32 v76, v76, v76
  6218: s_cbranch_scc0 47                                    ; -> L_62d8
  621c: s_nop 0
  6220: s_mov_b32 s18, 1
  6224: s_nop 0
L_6228:
  6228: s_cmp_eq_u32 s18, 2
  622c: s_cselect_b32 s12, s32, s28
  6230: s_cselect_b32 s15, s35, s31
  6234: s_cselect_b32 s14, s34, s30
  6238: s_cselect_b32 s13, s33, s29
  623c: s_cmp_eq_u32 s18, 3
  6240: s_cselect_b32 s27, s40, s12
  6244: s_cselect_b32 s26, s43, s15
  6248: s_cselect_b32 s93, s42, s14
  624c: s_cselect_b32 s94, s41, s13
  6250: s_cmp_eq_u32 s18, 4
  6254: s_cselect_b32 s12, s44, s27
  6258: s_cselect_b32 s15, s47, s26
  625c: s_cselect_b32 s14, s46, s93
  6260: s_cselect_b32 s13, s45, s94
  6264: s_cmp_eq_u32 s18, 5
  6268: s_cselect_b32 s27, s56, s12
  626c: s_cselect_b32 s26, s59, s15
  6270: s_cselect_b32 s93, s58, s14
  6274: s_cselect_b32 s94, s57, s13
  6278: s_cmp_eq_u32 s18, 6
  627c: s_cselect_b32 s12, s60, s27
  6280: s_cselect_b32 s15, s63, s26
  6284: s_cselect_b32 s14, s62, s93
  6288: s_cselect_b32 s13, s61, s94
  628c: s_cmp_eq_u32 s18, 7
  6290: s_cselect_b32 s13, s65, s13
  6294: s_cselect_b32 s17, s64, s12
  6298: v_mul_legacy_f32_e64 v77, -v72, s13
  62a0: s_cselect_b32 s14, s66, s14
  62a4: s_cselect_b32 s12, s67, s15
  62a8: s_add_i32 s18, s18, 1
  62ac: v_fmac_f32_e64 v77, -v71, s17
  62b4: s_cmp_eq_u32 s18, s16
  62b8: v_fmac_f32_e64 v77, -v70, s14
  62c0: v_add_f32_e64 v77, v77, s12 clamp
  62c8: v_mul_legacy_f32_e32 v77, v77, v77
  62cc: v_mul_legacy_f32_e32 v76, v77, v76
  62d0: s_cbranch_scc0 -43                                   ; -> L_6228
  62d4: s_nop 0
L_62d8:
  62d8: s_load_dwordx4 s[12:15], s[4:5], 0x320
  62e0: s_add_u32 s16, s104, 24
  62e4: v_sub_f32_e32 v77, 1.0, v76
  62e8: s_waitcnt lgkmcnt(0)
  62ec: s_buffer_load_dword s12, s[12:15], s16
  62f4: s_waitcnt lgkmcnt(0)
  62f8: s_lshr_b32 s12, s12, 27
  62fc: s_and_b32 s12, 1, s12
  6300: s_cmp_eq_u32 s12, 1
  6304: s_cselect_b32 s12, exec_lo, 0
  6308: v_cndmask_b32_e64 v76, v76, v77, s12
  6310: v_mul_legacy_f32_e32 v75, v76, v75
  6314: s_nop 0
L_6318:
  6318: s_load_dwordx4 s[12:15], s[4:5], 0x320
  6320: v_max_f32_e32 v76, 0x38d1b717, v59                   ; 0x38d1b717=0.0001f
  6328: v_rcp_f32_e32 v76, v76
  632c: s_waitcnt lgkmcnt(0)
  6330: s_buffer_load_dwordx16 s[12:27], s[12:15], s104
  6338: s_waitcnt lgkmcnt(0)
  633c: s_movk_i32 s12, 0x7fe0
  6340: s_lshr_b32 s13, s16, 17
  6344: v_fma_mix_f32 v76, v76, s23, 0 op_sel_hi:[0,1,0] clamp
  634c: s_and_b32 s12, s12, s13
  6350: v_fma_mix_f32 v75, s12, v75, 0 op_sel_hi:[1,0,0]
  6358: v_mul_legacy_f32_e32 v75, v75, v76
  635c: s_nop 0
L_6360:
  6360: s_mov_b32 exec_lo, s10
  6364: s_nop 0
L_6368:
  6368: s_load_dwordx4 s[12:15], s[4:5], 0x320
  6370: s_add_u32 s10, s104, 24
  6374: v_mov_b32_e32 v76, 0
  6378: s_waitcnt lgkmcnt(0)
  637c: s_mov_b32 s44, exec_lo
  6380: v_mov_b32_e32 v80, v76
  6384: v_mov_b32_e32 v81, v76
  6388: v_mov_b32_e32 v82, v76
  638c: v_mov_b32_e32 v79, v76
  6390: v_mov_b32_e32 v78, v76
  6394: s_buffer_load_dword s10, s[12:15], s10
  639c: s_waitcnt lgkmcnt(0)
  63a0: s_lshr_b32 s10, s10, 30
  63a4: v_cmpx_lg_f32_e32 0, v75
  63a8: s_cbranch_execz 0x571                                ; -> L_7970
  63ac: s_nop 0
  63b0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  63b8: s_add_u32 s16, s104, 16
  63bc: s_waitcnt lgkmcnt(0)
  63c0: s_buffer_load_dword s13, s[12:15], s16
  63c8: s_movk_i32 s12, 0x1ff
  63cc: s_waitcnt lgkmcnt(0)
  63d0: s_bfe_u32 s33, s13, 0x90009
  63d8: s_cmp_lg_u32 s33, s12
  63dc: s_cbranch_scc1 6                                     ; -> L_63f8
  63e0: v_cvt_f32_ubyte3_e32 v76, s36
  63e4: v_mov_b32_e32 v77, 1.0
  63e8: v_mul_legacy_f32_e32 v76, 0x3b808081, v76            ; 0x3b808081=0.003921569f
  63f0: s_branch 0xbb                                        ; -> L_66e0
  63f4: s_nop 0
L_63f8:
  63f8: s_load_dwordx4 s[12:15], s[4:5], null
  6400: s_movk_i32 s30, 0x88
  6404: v_mul_legacy_f32_e32 v76, v38, v74
  6408: s_mul_i32 s33, s33, s30
  640c: v_fmac_f32_e32 v76, v39, v73
  6410: v_fmac_f32_e32 v76, v37, v67
  6414: v_cmp_ge_f32_e32 vcc_lo, 0, v76
  6418: s_waitcnt lgkmcnt(0)
  641c: s_buffer_load_dword s32, s[12:15], s33
  6424: s_and_b32 s12, s3, vcc_lo
  6428: v_cndmask_b32_e64 v76, 0, 0x3d99999a, s12            ; 0x3d99999a=0.075f
  6434: s_waitcnt lgkmcnt(0)
  6438: s_bfe_u32 s12, s32, 0x20000
  6440: s_cmp_eq_u32 s12, 3
  6444: s_cbranch_scc0 70                                    ; -> L_6560
  6448: s_load_dwordx4 s[20:23], s[4:5], null
  6450: s_load_dwordx4 s[12:15], s[4:5], 0x280
  6458: s_movk_i32 s18, 92
  645c: s_movk_i32 s19, 0x64
  6460: s_add_i32 s17, s33, 48
  6464: s_add_i32 s40, s33, 4
  6468: s_add_i32 s16, s33, 16
  646c: s_add_i32 s47, s33, s18
  6470: s_add_i32 s46, s33, s19
  6474: s_movk_i32 s28, 0x3092
  6478: s_mov_b32 s29, 0xc00000
  6480: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6488: s_mov_b32 s31, 0
  648c: s_waitcnt lgkmcnt(0)
  6490: s_buffer_load_dwordx4 s[24:27], s[20:23], s17
  6498: s_buffer_load_dwordx4 s[32:35], s[12:15], 0xdc
  64a0: s_buffer_load_dwordx8 s[12:19], s[20:23], s16
  64a8: s_waitcnt lgkmcnt(0)
  64ac: s_buffer_load_dword s35, s[20:23], s40
  64b4: v_add_f32_e32 v77, s26, v35
  64b8: v_add_f32_e32 v78, s25, v34
  64bc: v_add_f32_e32 v79, s27, v36
  64c0: v_add_f32_e32 v77, s33, v77
  64c4: v_add_f32_e32 v78, s32, v78
  64c8: v_add_f32_e32 v79, s34, v79
  64cc: v_mul_legacy_f32_e32 v81, s19, v77
  64d0: v_mul_legacy_f32_e32 v80, v77, v77
  64d4: v_mul_legacy_f32_e32 v82, s13, v77
  64d8: v_mul_legacy_f32_e32 v77, s16, v77
  64dc: s_buffer_load_dword s19, s[20:23], s47
  64e4: v_fmac_f32_e32 v81, s18, v78
  64e8: v_fmac_f32_e32 v80, v78, v78
  64ec: s_buffer_load_dword s18, s[20:23], s46
  64f4: s_waitcnt lgkmcnt(0)
  64f8: s_lshl_b32 s20, s35, 5
  64fc: v_fmac_f32_e32 v82, s12, v78
  6500: v_fmac_f32_e32 v81, s24, v79
  6504: v_fmac_f32_e32 v80, v79, v79
  6508: v_fmac_f32_e32 v77, s15, v78
  650c: s_load_dwordx8 s[20:27], s[6:7], s20
  6514: v_fmac_f32_e32 v82, s14, v79
  6518: v_rcp_f32_e32 v81, v81
  651c: v_fmac_f32_e32 v77, s17, v79
  6520: v_sqrt_f32_e32 v80, v80
  6524: v_mul_legacy_f32_e32 v78, v82, v81
  6528: v_mul_legacy_f32_e32 v77, v77, v81
  652c: v_sub_f32_e32 v76, v80, v76
  6530: v_fma_f32 v78, v78, -0.5, 0.5
  6538: v_fma_f32 v77, v77, 0.5, 0.5
  6540: v_fma_f32 v76, s19, v76, -s18
  6548: s_waitcnt lgkmcnt(0)
  654c: image_sample_c_lz v77, [v76,v78,v77], s[20:27], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6558: s_branch 89                                          ; -> L_66c0
  655c: s_nop 0
L_6560:
  6560: s_load_dwordx4 s[20:23], s[4:5], null
  6568: s_load_dwordx4 s[12:15], s[4:5], 0x280
  6570: s_add_i32 s16, s33, 48
  6574: s_waitcnt lgkmcnt(0)
  6578: s_buffer_load_dwordx4 s[24:27], s[20:23], s16
  6580: s_buffer_load_dwordx4 s[28:31], s[12:15], 0xdc
  6588: s_add_i32 s12, s33, 16
  658c: s_buffer_load_dwordx8 s[12:19], s[20:23], s12
  6594: s_waitcnt lgkmcnt(0)
  6598: v_add_f32_e32 v77, s26, v35
  659c: v_add_f32_e32 v78, s25, v34
  65a0: v_add_f32_e32 v79, s27, v36
  65a4: v_add_f32_e32 v77, s29, v77
  65a8: v_add_f32_e32 v78, s28, v78
  65ac: v_add_f32_e32 v79, s30, v79
  65b0: v_mul_legacy_f32_e32 v80, s13, v77
  65b4: v_mul_legacy_f32_e32 v81, s16, v77
  65b8: v_mul_legacy_f32_e32 v77, s19, v77
  65bc: s_movk_i32 s13, 0x64
  65c0: v_fmac_f32_e32 v80, s12, v78
  65c4: v_fmac_f32_e32 v81, s15, v78
  65c8: v_fmac_f32_e32 v77, s18, v78
  65cc: s_add_i32 s12, s33, 4
  65d0: s_add_i32 s13, s33, s13
  65d4: v_fmac_f32_e32 v80, s14, v79
  65d8: v_fmac_f32_e32 v81, s17, v79
  65dc: v_fmac_f32_e32 v77, s24, v79
  65e0: s_buffer_load_dword s12, s[20:23], s12
  65e8: s_movk_i32 s14, 92
  65ec: v_mul_legacy_f32_e32 v78, v80, v80
  65f0: s_add_i32 s33, s33, s14
  65f4: s_buffer_load_dword s24, s[20:23], s33
  65fc: s_buffer_load_dword s20, s[20:23], s13
  6604: v_fmac_f32_e32 v78, v81, v81
  6608: s_bfe_u32 s21, s32, 0x10006
  6610: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6618: s_mov_b32 s23, 0
  661c: v_fmac_f32_e32 v78, v77, v77
  6620: v_rsq_f32_e32 v79, v78
  6624: s_waitcnt lgkmcnt(0)
  6628: s_lshl_b32 s12, s12, 5
  662c: v_sqrt_f32_e32 v78, v78
  6630: s_load_dwordx8 s[12:19], s[6:7], s12
  6638: v_mul_legacy_f32_e64 v77, -v77, v79
  6640: v_mul_legacy_f32_e64 v81, -v81, v79
  6648: v_mul_legacy_f32_e64 v79, -v80, v79
  6650: v_sub_f32_e32 v76, v78, v76
  6654: v_cubeid_f32 v80, v79, v81, v77
  665c: v_cubema_f32 v82, v79, v81, v77
  6664: v_cubesc_f32 v83, v79, v81, v77
  666c: v_cubetc_f32 v77, v79, v81, v77
  6674: v_fma_f32 v76, s24, v76, -s20
  667c: v_cvt_u32_f32_e32 v80, v80
  6680: v_rcp_f32_e64 v82, |v82|
  6688: s_movk_i32 s20, 0x3092
  668c: v_lshrrev_b32_e32 v78, s21, v80
  6690: s_mov_b32 s21, 0xc00000
  6698: v_cvt_f32_u32_e32 v78, v78
  669c: v_fma_f32 v77, v82, v77, 0.5
  66a4: v_fma_f32 v79, v82, v83, 0.5
  66ac: s_waitcnt lgkmcnt(0)
  66b0: image_sample_c_lz v77, [v76,v79,v77,v78], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
  66bc: s_nop 0
L_66c0:
  66c0: v_cvt_f32_ubyte3_e32 v76, s36
  66c4: s_waitcnt vmcnt(0)
  66c8: v_add_f32_e32 v77, -1.0, v77
  66cc: v_mul_legacy_f32_e32 v76, 0x3b808081, v76            ; 0x3b808081=0.003921569f
  66d4: v_fma_f32 v77, v76, v77, 1.0
  66dc: s_nop 0
L_66e0:
  66e0: v_add_f32_e32 v77, -1.0, v77
  66e4: s_mov_b32 s36, exec_lo
  66e8: v_fma_f32 v76, v76, v77, 1.0
  66f0: v_mul_legacy_f32_e32 v77, v76, v75
  66f4: v_mov_b32_e32 v76, 0
  66f8: v_mov_b32_e32 v80, v76
  66fc: v_mov_b32_e32 v81, v76
  6700: v_mov_b32_e32 v82, v76
  6704: v_mov_b32_e32 v79, v76
  6708: v_mov_b32_e32 v78, v76
  670c: v_cmpx_lg_f32_e32 0, v77
  6710: s_cbranch_execz 0x497                                ; -> L_7970
  6714: s_nop 0
  6718: s_load_dwordx4 s[32:35], s[4:5], 0x320
  6720: s_load_dwordx4 s[12:15], s[4:5], 0x320
  6728: s_add_i32 s30, s104, 80
  6730: s_add_i32 s29, s104, 76
  6738: s_add_i32 s28, s104, 0x70
  6740: s_add_i32 s38, s104, 64
  6744: s_mov_b32 s47, 0xffffff
  674c: v_mul_legacy_f32_e32 v81, v72, v88
  6750: v_mul_legacy_f32_e32 v82, v38, v74
  6754: v_fmac_f32_e32 v81, v71, v91
  6758: v_fmac_f32_e32 v82, v39, v73
  675c: v_fmac_f32_e32 v81, v70, v92
  6760: v_fmac_f32_e32 v82, v37, v67
  6764: s_waitcnt lgkmcnt(0)
  6768: s_buffer_load_dwordx4 s[40:43], s[32:35], s30
  6770: s_buffer_load_dwordx16 s[12:27], s[12:15], s104
  6778: s_waitcnt lgkmcnt(0)
  677c: s_buffer_load_dword s12, s[32:35], s29
  6784: s_buffer_load_dwordx4 s[28:31], s[32:35], s28
  678c: s_buffer_load_dwordx2 s[38:39], s[32:35], s38
  6794: v_sub_f32_e32 v86, 0, v81
  6798: s_waitcnt lgkmcnt(0)
  679c: s_lshr_b32 s31, s40, 16
  67a0: s_and_b32 s56, s24, s47
  67a4: v_cvt_f32_f16_e32 v76, s27
  67a8: s_cmp_lg_u32 s56, 0
  67ac: v_fma_mix_f32 v78, s23, s23, 0 op_sel_hi:[1,1,0]
  67b4: s_cselect_b32 s46, exec_lo, 0
  67b8: s_and_b32 s47, s12, s47
  67bc: v_cvt_f32_f16_e32 v75, s30
  67c0: s_cmp_lg_u32 s47, 0
  67c4: v_readfirstlane_b32 s57, v76
  67c8: s_cselect_b32 s45, exec_lo, 0
  67cc: s_bfe_u32 s12, s16, 0x40012
  67d4: v_cvt_f32_ubyte0_e32 v79, s12
  67d8: s_lshr_b32 s12, s30, 16
  67dc: s_lshr_b32 s30, s29, 16
  67e0: v_cvt_f32_f16_e32 v76, s12
  67e4: s_cmp_lg_u32 s10, 1
  67e8: v_readfirstlane_b32 s33, v79
  67ec: s_cbranch_scc1 0xcc                                  ; -> L_6b20
  67f0: v_cvt_f32_ubyte3_e32 v87, s38
  67f4: v_fma_f32 v81, -v88, v86, -v72
  67fc: v_fma_f32 v83, -v91, v86, -v71
  6804: v_fma_f32 v84, -v92, v86, -v70
  680c: s_load_dwordx4 s[20:23], s[4:5], 0x320
  6814: v_mul_legacy_f32_e32 v79, 0x3b808081, v87            ; 0x3b808081=0.003921569f
  681c: s_load_dwordx8 s[12:19], s[4:5], 0x780
  6824: s_mov_b32 s10, 0xbc257eb5                            ; 0xbc257eb5=-0.01010101f
  682c: v_cmp_gt_f32_e32 vcc_lo, 0, v82
  6830: s_mov_b32 s27, 0
  6834: v_fmac_f32_e32 v72, v88, v79
  6838: v_fmac_f32_e32 v71, v91, v79
  683c: v_fmac_f32_e32 v70, v92, v79
  6840: v_add_f32_e32 v79, v78, v60
  6844: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  684c: v_mul_legacy_f32_e32 v80, v72, v72
  6850: s_mov_b32 s25, 0xc00000
  6858: s_movk_i32 s24, 0x92
  685c: v_mul_legacy_f32_e32 v85, v81, v81
  6860: v_mul_legacy_f32_e32 v81, v88, v74
  6864: v_fmac_f32_e32 v80, v71, v71
  6868: v_fma_mix_f32 v90, s39, 1.0, -s39 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  6870: v_fmac_f32_e32 v85, v83, v83
  6874: v_fma_f32 v83, v91, -v73, -v81
  687c: v_fmac_f32_e32 v80, v70, v70
  6880: v_fmac_f32_e32 v85, v84, v84
  6884: v_fmac_f32_e64 v83, -v92, v67 clamp
  688c: v_add_f32_e32 v79, v79, v80
  6890: v_sqrt_f32_e64 v80, |v82|
  6898: v_fma_mix_f32 v82, v86, 1.0, -s43 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  68a0: v_fmac_f32_e32 v86, 0xbb808081, v87                  ; 0xbb808081=-0.003921569f
  68a8: v_rcp_f32_e32 v79, v79
  68ac: v_max_f32_e32 v82, 0, v82
  68b0: v_cndmask_b32_e64 v80, v80, -v80, vcc_lo
  68b8: v_fma_mix_f32 v82, v82, s43, 0 op_sel_hi:[0,1,0] clamp
  68c0: v_sqrt_f32_e32 v85, v85
  68c4: s_andn2_b32 vcc_lo, exec_lo, s46
  68c8: v_mul_legacy_f32_e32 v78, v78, v79
  68cc: v_fma_f32 v80, v80, 0.5, 0.5
  68d4: v_mul_legacy_f32_e32 v84, v82, v82
  68d8: v_fma_f32 v82, v82, -2.0, 0x40400000                 ; 0x40400000=3f
  68e4: v_rsq_f32_e32 v79, v78
  68e8: v_mul_legacy_f32_e32 v78, s42, v78
  68ec: v_mul_legacy_f32_e32 v84, v84, v90
  68f0: v_fma_mix_f32 v82, v84, v82, s39 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  68f8: v_fma_f32 v79, 0x3c257eb5, v79, s10 clamp            ; 0x3c257eb5=0.01010101f
  6904: v_mul_legacy_f32_e64 v82, v82, v85 clamp
  690c: v_sqrt_f32_e32 v79, v79
  6910: s_waitcnt lgkmcnt(0)
  6914: image_sample_lz v[79:80], [v80,v79], s[12:19], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  6920: v_nop
  6924: s_buffer_load_dwordx16 s[12:27], s[20:23], s104
  692c: s_waitcnt lgkmcnt(0)
  6930: v_fma_mix_f32 v89, s15, v69, 0 op_sel_hi:[1,0,0]
  6938: v_fma_mix_f32 v83, v83, s19, s19 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  6940: v_fma_f32 v90, s57, v69, s26 clamp
  6948: v_fma_f32 v88, -v89, v89, 1.0 clamp
  6950: v_mul_legacy_f32_e32 v84, v83, v83
  6954: v_fma_f32 v89, -v83, v83, 0x40400000                 ; 0x40400000=3f
  6960: v_fma_f32 v85, v83, -v83, v83
  6968: v_mul_legacy_f32_e32 v88, v88, v88
  696c: v_mul_legacy_f32_e32 v84, v84, v84
  6970: v_fmac_f32_e64 v89, -v83, v83
  6978: v_mul_legacy_f32_e32 v77, v88, v77
  697c: v_fma_f32 v88, v82, -2.0, 0x40400000                 ; 0x40400000=3f
  6988: v_mul_legacy_f32_e32 v82, v82, v82
  698c: v_fmac_f32_e32 v85, v84, v89
  6990: v_mul_legacy_f32_e32 v77, v77, v90
  6994: v_fma_f32 v82, -v82, v88, 1.0
  699c: v_mul_legacy_f32_e32 v77, v77, v83
  69a0: v_mul_legacy_f32_e32 v77, v77, v85
  69a4: v_mov_b32_e32 v85, 1.0
  69a8: v_mul_legacy_f32_e32 v77, v77, v82
  69ac: v_mov_b32_e32 v83, v85
  69b0: v_mov_b32_e32 v84, v85
  69b4: v_mul_legacy_f32_e32 v78, v78, v77
  69b8: s_waitcnt vmcnt(0)
  69bc: v_mul_legacy_f32_e32 v80, v78, v80
  69c0: v_mul_legacy_f32_e32 v79, v78, v79
  69c4: s_cbranch_vccnz 44                                   ; -> L_6a78
  69c8: s_load_dwordx4 s[12:15], s[4:5], 0x320
  69d0: s_add_u32 s10, s104, 40
  69d4: v_fmac_f32_e32 v81, v91, v73
  69d8: v_mul_legacy_f32_e32 v77, v100, v74
  69dc: v_mul_legacy_f32_e32 v74, v2, v74
  69e0: v_fma_mix_f32 v82, s28, 0.5, 0 op_sel_hi:[1,0,0]
  69e8: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  69f0: v_fmac_f32_e32 v81, v92, v67
  69f4: v_fmac_f32_e32 v77, v101, v73
  69f8: v_fmac_f32_e32 v74, v103, v73
  69fc: s_mov_b32 s21, 0xc00000
  6a04: s_movk_i32 s20, 0x1b6
  6a08: s_mov_b32 s23, 0
  6a0c: v_fmac_f32_e32 v77, v102, v67
  6a10: v_fmac_f32_e32 v74, v111, v67
  6a14: s_waitcnt lgkmcnt(0)
  6a18: s_buffer_load_dword s10, s[12:15], s10
  6a20: s_lshl_b32 s12, s56, 5
  6a24: s_load_dwordx8 s[12:19], s[6:7], s12
  6a2c: s_waitcnt lgkmcnt(0)
  6a30: v_fma_mix_f32 v73, s10, v81, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  6a38: v_fma_mix_f32 v74, s10, v74, 0 op_sel_hi:[1,0,0]
  6a40: v_fma_mix_f32 v77, v77, s10, 0 op_sel_hi:[0,1,0]
  6a48: v_fma_mix_f32 v81, s28, 0.5, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  6a50: v_rcp_f32_e32 v73, v73
  6a54: v_mul_legacy_f32_e32 v77, v77, v73
  6a58: v_mul_legacy_f32_e32 v73, v74, v73
  6a5c: v_fma_f32 v74, -v81, v77, 0.5
  6a64: v_fma_f32 v73, v82, v73, 0.5
  6a6c: image_sample_lz v[83:85], [v73,v74], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_6a78:
  6a78: v_mov_b32_e32 v89, 1.0
  6a7c: s_andn2_b32 vcc_lo, exec_lo, s45
  6a80: v_mov_b32_e32 v88, v89
  6a84: v_mov_b32_e32 v87, v89
  6a88: s_cbranch_vccnz 0x311                                ; -> L_76d0
  6a8c: s_nop 0
  6a90: v_mul_legacy_f32_e32 v73, v72, v2
  6a94: v_mul_legacy_f32_e32 v72, v72, v100
  6a98: s_lshl_b32 s10, s47, 5
  6a9c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6aa4: s_load_dwordx8 s[12:19], s[6:7], s10
  6aac: s_mov_b32 s21, 0xc00000
  6ab4: v_fma_f32 v72, -v71, v101, -v72
  6abc: v_fma_f32 v71, -v71, v103, -v73
  6ac4: v_add_f32_e32 v73, 1.0, v86
  6ac8: s_movk_i32 s20, 0x92
  6acc: s_mov_b32 s23, 0
  6ad0: v_fmac_f32_e64 v72, -v70, v102
  6ad8: v_fmac_f32_e64 v71, -v70, v111
  6ae0: v_rcp_f32_e32 v73, v73
  6ae4: v_fma_mix_f32 v70, s40, v86, 0 op_sel_hi:[1,0,0] clamp
  6aec: v_fma_mix_f32 v72, v72, s30, 0 op_sel_hi:[0,1,0]
  6af4: v_fma_mix_f32 v71, v71, s29, 0 op_sel_hi:[0,1,0]
  6afc: v_mul_legacy_f32_e32 v70, s33, v70
  6b00: v_fmac_f32_e32 v75, v71, v73
  6b04: v_fmac_f32_e64 v76, -v72, v73
  6b0c: s_waitcnt lgkmcnt(0)
  6b10: image_sample_l v[87:89], [v75,v76,v70], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  6b1c: s_branch 0x2ec                                       ; -> L_76d0
L_6b20:
  6b20: s_cmp_lg_u32 s10, 0
  6b24: s_cbranch_scc0 0x8c                                  ; -> L_6d58
  6b28: s_cmp_lg_u32 s10, 2
  6b2c: s_cbranch_scc1 0x10e                                 ; -> L_6f68
  6b30: s_load_dwordx4 s[12:15], s[4:5], 0x320
  6b38: s_load_dwordx8 s[28:35], s[4:5], 0x780
  6b40: v_mul_legacy_f32_e32 v69, 0.5, v95
  6b44: s_mov_b32 s10, 0xbc257eb5                            ; 0xbc257eb5=-0.01010101f
  6b4c: v_mov_b32_e32 v85, 1.0
  6b50: v_mov_b32_e32 v83, v85
  6b54: v_mov_b32_e32 v84, v85
  6b58: s_waitcnt lgkmcnt(0)
  6b5c: s_buffer_load_dwordx16 s[12:27], s[12:15], s104
  6b64: s_waitcnt lgkmcnt(0)
  6b68: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  6b70: s_mov_b32 s21, 0xc00000
  6b78: s_movk_i32 s20, 0x92
  6b7c: v_fma_mix_f32 v70, s23, v88, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  6b84: v_fma_f32 v71, v88, -v69, s13
  6b8c: v_fma_mix_f32 v72, s23, v91, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  6b94: v_fma_mix_f32 v76, s23, v92, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  6b9c: v_fma_f32 v75, v91, -v69, s12
  6ba4: v_mul_legacy_f32_e32 v73, v70, v70
  6ba8: v_sub_f32_e32 v74, v35, v71
  6bac: v_fma_f32 v79, v92, -v69, s14
  6bb4: s_mov_b32 s23, 0
  6bb8: v_fmac_f32_e32 v73, v72, v72
  6bbc: v_mul_legacy_f32_e32 v69, v74, v70
  6bc0: v_sub_f32_e32 v74, v34, v75
  6bc4: v_sub_f32_e32 v80, v36, v79
  6bc8: v_fmac_f32_e32 v73, v76, v76
  6bcc: v_fmac_f32_e32 v69, v74, v72
  6bd0: v_rcp_f32_e32 v73, v73
  6bd4: v_fmac_f32_e32 v69, v80, v76
  6bd8: v_mul_legacy_f32_e64 v69, v69, v73 clamp
  6be0: v_fmac_f32_e32 v71, v69, v70
  6be4: v_fmac_f32_e32 v75, v69, v72
  6be8: v_fmac_f32_e32 v79, v69, v76
  6bec: v_sub_f32_e32 v72, v71, v35
  6bf0: v_sub_f32_e32 v76, v75, v34
  6bf4: v_sub_f32_e32 v80, v79, v36
  6bf8: v_sub_f32_e32 v71, s13, v71
  6bfc: v_sub_f32_e32 v75, s12, v75
  6c00: v_mul_legacy_f32_e32 v69, v72, v72
  6c04: v_fmac_f32_e32 v69, v76, v76
  6c08: v_fmac_f32_e32 v69, v80, v80
  6c0c: v_rsq_f32_e32 v70, v69
  6c10: v_add_f32_e32 v73, v69, v60
  6c14: v_fma_f32 v82, v69, s57, s26 clamp
  6c1c: v_rcp_f32_e32 v73, v73
  6c20: v_mul_legacy_f32_e32 v74, v72, v70
  6c24: v_mul_legacy_f32_e32 v81, v76, v70
  6c28: v_mul_legacy_f32_e32 v70, v80, v70
  6c2c: v_mul_legacy_f32_e32 v74, v38, v74
  6c30: v_mul_legacy_f32_e32 v78, v78, v73
  6c34: v_fmac_f32_e32 v74, v39, v81
  6c38: v_cvt_f32_ubyte3_e32 v81, s24
  6c3c: v_fmac_f32_e32 v74, v37, v70
  6c40: v_rsq_f32_e32 v70, v78
  6c44: v_mul_legacy_f32_e32 v81, 0x3b808081, v81            ; 0x3b808081=0.003921569f
  6c4c: v_cmp_gt_f32_e32 vcc_lo, 0, v74
  6c50: v_sqrt_f32_e64 v73, |v74|
  6c58: v_fmac_f32_e32 v72, v71, v81
  6c5c: v_fmac_f32_e32 v76, v75, v81
  6c60: v_fma_f32 v70, 0x3c257eb5, v70, s10 clamp            ; 0x3c257eb5=0.01010101f
  6c6c: v_mul_legacy_f32_e32 v71, v2, v72
  6c70: v_cndmask_b32_e64 v73, v73, -v73, vcc_lo
  6c78: v_sqrt_f32_e32 v70, v70
  6c7c: v_fmac_f32_e32 v71, v103, v76
  6c80: s_andn2_b32 vcc_lo, exec_lo, s46
  6c84: v_fma_f32 v73, v73, 0.5, 0.5
  6c8c: image_sample_lz v[73:74], [v73,v70], s[28:35], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D
  6c98: v_fma_mix_f32 v70, v69, s15, 0 op_sel_hi:[0,1,0]
  6ca0: v_fma_f32 v70, -v70, v70, 1.0 clamp
  6ca8: v_mul_legacy_f32_e32 v70, v70, v70
  6cac: v_mul_legacy_f32_e32 v70, v70, v77
  6cb0: v_sub_f32_e32 v77, s14, v79
  6cb4: v_mul_legacy_f32_e32 v79, v100, v72
  6cb8: v_mul_legacy_f32_e32 v75, v70, v82
  6cbc: v_mul_legacy_f32_e32 v70, v88, v72
  6cc0: v_mul_legacy_f32_e32 v72, s42, v78
  6cc4: v_fmac_f32_e32 v80, v77, v81
  6cc8: v_fmac_f32_e32 v79, v101, v76
  6ccc: v_fmac_f32_e32 v70, v91, v76
  6cd0: v_mul_legacy_f32_e32 v78, v72, v75
  6cd4: v_fmac_f32_e32 v71, v111, v80
  6cd8: v_fma_f32 v72, -v102, v80, -v79
  6ce0: v_fmac_f32_e32 v70, v92, v80
  6ce4: s_waitcnt vmcnt(0)
  6ce8: v_mul_legacy_f32_e32 v80, v78, v74
  6cec: v_mul_legacy_f32_e32 v79, v78, v73
  6cf0: s_cbranch_vccnz 0x6f                                 ; -> L_6eb0
  6cf4: s_nop 0
  6cf8: s_lshl_b32 s10, s56, 5
  6cfc: v_cubema_f32 v73, v71, v72, v70
  6d04: s_load_dwordx8 s[12:19], s[6:7], s10
  6d0c: v_cubesc_f32 v74, v71, v72, v70
  6d14: v_mov_b32_e32 v75, 0x3fc00000                        ; 0x3fc00000=1.5f
  6d1c: v_cubetc_f32 v76, v71, v72, v70
  6d24: v_rcp_f32_e64 v73, |v73|
  6d2c: v_cubeid_f32 v77, v71, v72, v70
  6d34: v_mad_f32 v74, v74, v73, v75
  6d3c: v_mac_f32_e32 v75, v76, v73
  6d40: s_waitcnt lgkmcnt(0)
  6d44: image_sample_lz v[83:85], [v74,v75,v77], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  6d50: s_branch 87                                          ; -> L_6eb0
  6d54: s_nop 0
L_6d58:
  6d58: v_add_f32_e32 v70, v69, v60
  6d5c: s_load_dwordx4 s[20:23], s[4:5], 0x320
  6d64: s_load_dwordx8 s[12:19], s[4:5], 0x780
  6d6c: v_sqrt_f32_e64 v71, |v82|
  6d74: s_mov_b32 s10, 0xbc257eb5                            ; 0xbc257eb5=-0.01010101f
  6d7c: v_cmp_gt_f32_e32 vcc_lo, 0, v82
  6d80: s_mov_b32 s31, 0
  6d84: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  6d8c: v_rcp_f32_e32 v70, v70
  6d90: s_mov_b32 s29, 0xc00000
  6d98: s_movk_i32 s28, 0x92
  6d9c: v_mul_legacy_f32_e32 v79, v100, v74
  6da0: v_mov_b32_e32 v85, 1.0
  6da4: v_cndmask_b32_e64 v71, v71, -v71, vcc_lo
  6dac: s_andn2_b32 vcc_lo, exec_lo, s46
  6db0: v_fmac_f32_e32 v79, v101, v73
  6db4: v_mov_b32_e32 v83, v85
  6db8: v_mul_legacy_f32_e32 v72, v70, v78
  6dbc: v_fma_f32 v71, v71, 0.5, 0.5
  6dc4: v_mov_b32_e32 v84, v85
  6dc8: v_rsq_f32_e32 v70, v72
  6dcc: v_mul_legacy_f32_e32 v72, s42, v72
  6dd0: v_fma_f32 v70, 0x3c257eb5, v70, s10 clamp            ; 0x3c257eb5=0.01010101f
  6ddc: v_sqrt_f32_e32 v70, v70
  6de0: s_waitcnt lgkmcnt(0)
  6de4: image_sample_lz v[75:76], [v71,v70], s[12:19], s[28:31] dmask:0x3 dim:SQ_RSRC_IMG_2D
  6df0: v_nop
  6df4: s_buffer_load_dwordx16 s[12:27], s[20:23], s104
  6dfc: v_mul_legacy_f32_e32 v71, v2, v74
  6e00: v_fmac_f32_e32 v71, v103, v73
  6e04: v_fmac_f32_e32 v71, v111, v67
  6e08: s_waitcnt lgkmcnt(0)
  6e0c: v_fma_mix_f32 v70, s15, v69, 0 op_sel_hi:[1,0,0]
  6e14: v_fma_f32 v78, s57, v69, s26 clamp
  6e1c: v_fma_f32 v70, -v70, v70, 1.0 clamp
  6e24: v_mul_legacy_f32_e32 v70, v70, v70
  6e28: v_mul_legacy_f32_e32 v77, v70, v77
  6e2c: v_mul_legacy_f32_e32 v70, v88, v74
  6e30: v_mul_legacy_f32_e32 v74, v77, v78
  6e34: v_fmac_f32_e32 v70, v91, v73
  6e38: v_mul_legacy_f32_e32 v78, v72, v74
  6e3c: v_fma_f32 v72, -v102, v67, -v79
  6e44: v_fmac_f32_e32 v70, v92, v67
  6e48: s_waitcnt vmcnt(0)
  6e4c: v_mul_legacy_f32_e32 v80, v78, v76
  6e50: v_mul_legacy_f32_e32 v79, v78, v75
  6e54: s_cbranch_vccnz 22                                   ; -> L_6eb0
  6e58: s_lshl_b32 s10, s56, 5
  6e5c: v_cubema_f32 v73, v71, v72, v70
  6e64: s_load_dwordx8 s[12:19], s[6:7], s10
  6e6c: v_cubesc_f32 v74, v71, v72, v70
  6e74: v_mov_b32_e32 v75, 0x3fc00000                        ; 0x3fc00000=1.5f
  6e7c: v_cubetc_f32 v76, v71, v72, v70
  6e84: v_rcp_f32_e64 v73, |v73|
  6e8c: v_cubeid_f32 v77, v71, v72, v70
  6e94: v_mad_f32 v74, v74, v73, v75
  6e9c: v_mac_f32_e32 v75, v76, v73
  6ea0: s_waitcnt lgkmcnt(0)
  6ea4: image_sample_lz v[83:85], [v74,v75,v77], s[12:19], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_6eb0:
  6eb0: v_mov_b32_e32 v89, 1.0
  6eb4: s_andn2_b32 vcc_lo, exec_lo, s45
  6eb8: v_mov_b32_e32 v88, v89
  6ebc: v_mov_b32_e32 v87, v89
  6ec0: s_cbranch_vccnz 0x203                                ; -> L_76d0
  6ec4: s_nop 0
  6ec8: s_load_dwordx4 s[12:15], s[4:5], 0x320
  6ed0: s_lshl_b32 s16, s47, 5
  6ed4: s_add_u32 s10, s104, 44
  6ed8: v_cubema_f32 v73, v71, v72, v70
  6ee0: v_cubesc_f32 v74, v71, v72, v70
  6ee8: v_cubetc_f32 v76, v71, v72, v70
  6ef0: v_mov_b32_e32 v75, 0x3fc00000                        ; 0x3fc00000=1.5f
  6ef8: s_mov_b32 s20, 0x42200000                            ; 0x42200000=40f
  6f00: v_rcp_f32_e64 v73, |v73|
  6f08: v_cubeid_f32 v70, v71, v72, v70
  6f10: s_mov_b32 s21, 0xc00000
  6f18: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6f20: s_mov_b32 s23, 0
  6f24: v_mad_f32 v71, v74, v73, v75
  6f2c: v_mac_f32_e32 v75, v76, v73
  6f30: s_waitcnt lgkmcnt(0)
  6f34: s_buffer_load_dword s10, s[12:15], s10
  6f3c: s_load_dwordx8 s[12:19], s[6:7], s16
  6f44: s_waitcnt lgkmcnt(0)
  6f48: v_fma_mix_f32 v72, s20, s10, 0 op_sel_hi:[0,1,0]
  6f50: s_mov_b32 s20, 0
  6f54: image_sample_l v[87:89], [v71,v75,v70,v72], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  6f60: s_branch 0x1db                                       ; -> L_76d0
  6f64: s_nop 0
L_6f68:
  6f68: v_mov_b32_e32 v89, 1.0
  6f6c: v_mov_b32_e32 v80, 0
  6f70: s_mov_b32 s32, exec_lo
  6f74: v_mov_b32_e32 v88, v89
  6f78: v_mov_b32_e32 v87, v89
  6f7c: v_mov_b32_e32 v85, v89
  6f80: v_mov_b32_e32 v84, v89
  6f84: v_mov_b32_e32 v83, v89
  6f88: v_mov_b32_e32 v79, v80
  6f8c: v_mov_b32_e32 v78, v80
  6f90: v_cmpx_gt_f32_e32 0x80000000, v81                    ; 0x80000000=-0f
  6f98: s_cbranch_execz 0x1cb                                ; -> L_76c8
  6f9c: s_nop 0
  6fa0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  6fa8: v_mul_legacy_f32_e32 v73, v72, v100
  6fac: v_mul_legacy_f32_e32 v74, v72, v2
  6fb0: v_fma_f32 v78, v98, -v101, v71
  6fb8: v_fma_f32 v79, v98, -v100, v72
  6fc0: v_fma_f32 v80, v98, -v102, v70
  6fc8: v_fma_f32 v73, -v71, v101, -v73
  6fd0: v_fma_f32 v74, -v71, v103, -v74
  6fd8: v_fma_f32 v83, v101, v98, v71
  6fe0: v_fma_f32 v84, v100, v98, v72
  6fe8: v_fma_f32 v85, v102, v98, v70
  6ff0: v_fmac_f32_e64 v73, -v70, v102
  6ff8: v_fmac_f32_e64 v74, -v70, v111
  7000: v_fmac_f32_e64 v79, -v2, v95
  7008: v_fmac_f32_e32 v84, v2, v95
  700c: v_fmac_f32_e64 v78, -v103, v95
  7014: v_cmp_le_f32_e64 s10, 0, v73
  701c: v_fma_f32 v89, -v74, v2, -v72
  7024: v_cmp_le_f32_e32 vcc_lo, 0, v74
  7028: v_fma_f32 v88, -v74, v103, -v71
  7030: s_waitcnt lgkmcnt(0)
  7034: s_buffer_load_dwordx16 s[12:27], s[12:15], s104
  703c: v_cndmask_b32_e64 v93, -v98, v98, s10
  7044: v_fma_f32 v90, -v74, v111, -v70
  704c: v_fmac_f32_e64 v80, -v111, v95
  7054: v_fmac_f32_e32 v83, v103, v95
  7058: v_fmac_f32_e32 v85, v111, v95
  705c: v_fmac_f32_e64 v89, -v93, v100
  7064: v_fma_f32 v91, -v73, v101, -v71
  706c: v_cndmask_b32_e64 v95, -v95, v95, vcc_lo
  7074: v_fma_f32 v92, -v73, v100, -v72
  707c: v_fma_f32 v94, -v73, v102, -v70
  7084: v_fmac_f32_e64 v88, -v93, v101
  708c: v_fmac_f32_e64 v90, -v93, v102
  7094: v_mul_legacy_f32_e32 v87, v84, v84
  7098: v_mul_legacy_f32_e32 v96, v89, v89
  709c: v_fmac_f32_e64 v91, -v95, v103
  70a4: v_fmac_f32_e64 v92, -v95, v2
  70ac: v_fmac_f32_e64 v94, -v95, v111
  70b4: v_fmac_f32_e32 v87, v83, v83
  70b8: v_fmac_f32_e32 v96, v88, v88
  70bc: s_waitcnt lgkmcnt(0)
  70c0: v_fma_mix_f32 v93, v2, s23, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  70c8: v_fma_mix_f32 v95, v103, s23, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  70d0: v_fma_mix_f32 v97, v111, s23, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  70d8: v_mul_legacy_f32_e32 v86, v79, v79
  70dc: v_fmac_f32_e32 v87, v85, v85
  70e0: v_fma_f32 v106, v100, v98, -v93
  70e8: v_fma_f32 v105, v101, v98, -v95
  70f0: v_add_f32_e32 v95, v106, v72
  70f4: v_fma_f32 v104, v102, v98, -v97
  70fc: v_mul_legacy_f32_e32 v93, v92, v92
  7100: v_fmac_f32_e32 v96, v90, v90
  7104: v_add_f32_e32 v97, v105, v71
  7108: v_mul_legacy_f32_e32 v98, v95, v95
  710c: v_rsq_f32_e32 v87, v87
  7110: v_fmac_f32_e32 v86, v78, v78
  7114: v_fmac_f32_e32 v93, v91, v91
  7118: v_add_f32_e32 v99, v104, v70
  711c: v_fmac_f32_e32 v98, v97, v97
  7120: v_rsq_f32_e32 v96, v96
  7124: v_fmac_f32_e32 v86, v80, v80
  7128: v_fmac_f32_e32 v93, v94, v94
  712c: v_sub_f32_e32 v72, v72, v106
  7130: v_fmac_f32_e32 v98, v99, v99
  7134: v_mul_legacy_f32_e32 v83, v87, v83
  7138: v_rsq_f32_e32 v86, v86
  713c: v_mul_legacy_f32_e32 v84, v87, v84
  7140: v_mul_legacy_f32_e32 v85, v87, v85
  7144: v_sub_f32_e32 v71, v71, v105
  7148: v_mul_legacy_f32_e32 v89, v96, v89
  714c: v_rsq_f32_e32 v93, v93
  7150: v_mul_legacy_f32_e32 v88, v96, v88
  7154: v_mul_legacy_f32_e32 v90, v96, v90
  7158: v_mul_legacy_f32_e32 v96, v72, v72
  715c: v_sub_f32_e32 v70, v70, v104
  7160: v_rsq_f32_e32 v87, v98
  7164: v_mul_legacy_f32_e32 v78, v86, v78
  7168: v_mul_legacy_f32_e32 v89, v89, v100
  716c: v_fmac_f32_e32 v96, v71, v71
  7170: v_mul_legacy_f32_e32 v80, v86, v80
  7174: v_mul_legacy_f32_e32 v92, v93, v92
  7178: v_mul_legacy_f32_e32 v91, v93, v91
  717c: v_mul_legacy_f32_e32 v93, v93, v94
  7180: v_fmac_f32_e32 v96, v70, v70
  7184: v_fmac_f32_e32 v89, v88, v101
  7188: v_mul_legacy_f32_e32 v94, v87, v99
  718c: v_mul_legacy_f32_e32 v97, v87, v97
  7190: v_mul_legacy_f32_e32 v87, v87, v95
  7194: v_rsq_f32_e32 v96, v96
  7198: v_mul_legacy_f32_e32 v79, v86, v79
  719c: v_mul_legacy_f32_e32 v95, v94, v78
  71a0: v_mul_legacy_f32_e32 v99, v85, v97
  71a4: v_mul_legacy_f32_e32 v88, v87, v80
  71a8: v_mul_legacy_f32_e32 v101, v84, v94
  71ac: v_fmac_f32_e32 v89, v90, v102
  71b0: v_fma_f32 v95, v97, v80, -v95
  71b8: v_fma_f32 v99, v83, v94, -v99
  71c0: v_mul_legacy_f32_e32 v98, v97, v79
  71c4: v_mul_legacy_f32_e32 v90, v83, v87
  71c8: v_mul_legacy_f32_e32 v70, v96, v70
  71cc: v_fma_f32 v88, v94, v79, -v88
  71d4: v_mul_legacy_f32_e32 v100, v95, v95
  71d8: v_fma_f32 v101, v85, v87, -v101
  71e0: v_mul_legacy_f32_e32 v102, v99, v99
  71e4: v_mul_legacy_f32_e32 v92, v92, v2
  71e8: v_fma_f32 v98, v87, v78, -v98
  71f0: v_fmac_f32_e32 v100, v88, v88
  71f4: v_mul_legacy_f32_e32 v72, v96, v72
  71f8: v_mul_legacy_f32_e32 v71, v96, v71
  71fc: v_mul_legacy_f32_e32 v96, v70, v83
  7200: v_fma_f32 v90, v84, v97, -v90
  7208: v_fmac_f32_e32 v102, v101, v101
  720c: v_fmac_f32_e32 v92, v91, v103
  7210: v_fmac_f32_e32 v100, v98, v98
  7214: v_mul_legacy_f32_e32 v91, v72, v85
  7218: v_mul_legacy_f32_e32 v103, v71, v80
  721c: v_fmac_f32_e32 v102, v90, v90
  7220: v_fma_f32 v96, v71, v85, -v96
  7228: v_rsq_f32_e32 v100, v100
  722c: v_mul_legacy_f32_e32 v104, v71, v84
  7230: v_mul_legacy_f32_e32 v106, v70, v79
  7234: v_fma_f32 v103, v70, v78, -v103
  723c: v_fma_f32 v91, v70, v84, -v91
  7244: v_rsq_f32_e32 v102, v102
  7248: v_mul_legacy_f32_e32 v105, v96, v96
  724c: v_mul_legacy_f32_e32 v107, v72, v78
  7250: v_fma_f32 v104, v72, v83, -v104
  7258: v_fma_f32 v106, v72, v80, -v106
  7260: v_mul_legacy_f32_e32 v108, v103, v103
  7264: v_fmac_f32_e32 v105, v91, v91
  7268: v_fma_f32 v107, v71, v79, -v107
  7270: v_mul_legacy_f32_e32 v95, v100, v95
  7274: v_mul_legacy_f32_e32 v88, v100, v88
  7278: v_fmac_f32_e32 v108, v106, v106
  727c: v_mul_legacy_f32_e32 v99, v102, v99
  7280: v_fmac_f32_e32 v105, v104, v104
  7284: v_mul_legacy_f32_e32 v98, v100, v98
  7288: v_mul_legacy_f32_e32 v101, v102, v101
  728c: v_fmac_f32_e32 v108, v107, v107
  7290: v_mul_legacy_f32_e32 v109, v95, v99
  7294: v_rsq_f32_e32 v100, v105
  7298: v_fmac_f32_e32 v92, v93, v111
  729c: v_mul_legacy_f32_e32 v90, v102, v90
  72a0: v_cndmask_b32_e64 v89, v89, -v89, s10
  72a8: v_fmac_f32_e32 v109, v88, v101
  72ac: v_rsq_f32_e32 v93, v108
  72b0: s_mov_b32 s10, 0x3c9f7a3d                            ; 0x3c9f7a3d=0.01946747f
  72b8: v_cndmask_b32_e64 v92, v92, -v92, vcc_lo
  72c0: v_mul_legacy_f32_e32 v79, v38, v79
  72c4: v_fmac_f32_e32 v109, v98, v90
  72c8: v_mul_legacy_f32_e32 v96, v100, v96
  72cc: v_mul_legacy_f32_e32 v91, v100, v91
  72d0: v_mul_legacy_f32_e32 v100, v100, v104
  72d4: v_mul_legacy_f32_e32 v87, v38, v87
  72d8: v_fma_f32 v108, 0xbb8edf71, |v109|, s10              ; 0xbb8edf71=-0.004360132f
  72e4: v_mul_legacy_f32_e32 v99, v99, v96
  72e8: v_mul_legacy_f32_e32 v103, v93, v103
  72ec: v_mul_legacy_f32_e32 v106, v93, v106
  72f0: v_mul_legacy_f32_e32 v93, v93, v107
  72f4: v_fma_f32 v104, v108, |v109|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  7300: v_fmac_f32_e32 v99, v101, v91
  7304: v_mul_legacy_f32_e32 v96, v96, v103
  7308: v_mul_legacy_f32_e32 v95, v103, v95
  730c: v_sub_f32_e64 v101, 1.0, |v109|
  7314: v_fma_f32 v104, v104, |v109|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  7320: v_fmac_f32_e32 v99, v90, v100
  7324: v_fmac_f32_e32 v96, v91, v106
  7328: v_fmac_f32_e32 v95, v106, v88
  732c: v_sqrt_f32_e32 v90, v101
  7330: v_fma_f32 v91, v104, |v109|, 0xbe5bae85              ; 0xbe5bae85=-0.2145329f
  733c: v_fma_f32 v101, 0xbb8edf71, |v99|, s10               ; 0xbb8edf71=-0.004360132f
  7348: v_fmac_f32_e32 v96, v100, v93
  734c: v_fmac_f32_e32 v95, v93, v98
  7350: v_sub_f32_e64 v93, 1.0, |v99|
  7358: v_fma_f32 v91, v91, |v109|, 0x3fc90fdb               ; 0x3fc90fdb=1.570796f
  7364: v_fma_f32 v88, v101, |v99|, 0xbd38da84               ; 0xbd38da84=-0.04513027f
  7370: v_fma_f32 v101, 0xbb8edf71, |v96|, s10               ; 0xbb8edf71=-0.004360132f
  737c: v_fma_f32 v98, 0xbb8edf71, |v95|, s10                ; 0xbb8edf71=-0.004360132f
  7388: v_sqrt_f32_e32 v93, v93
  738c: v_mul_legacy_f32_e32 v103, v91, v90
  7390: v_fma_f32 v88, v88, |v99|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  739c: v_fma_f32 v90, -v91, v90, 0x40490fdb                 ; 0x40490fdb=3.141593f
  73a8: v_fma_f32 v91, v101, |v96|, 0xbd38da84               ; 0xbd38da84=-0.04513027f
  73b4: v_sub_f32_e64 v101, 1.0, |v96|
  73bc: v_fma_f32 v98, v98, |v95|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  73c8: v_fma_f32 v88, v88, |v99|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  73d4: v_sub_f32_e64 v104, 1.0, |v95|
  73dc: v_fma_f32 v91, v91, |v96|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  73e8: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v109            ; 0x80000000=-0f
  73f0: v_fma_f32 v98, v98, |v95|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  73fc: v_fma_f32 v88, v88, |v99|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  7408: v_sqrt_f32_e32 v101, v101
  740c: v_fma_f32 v91, v91, |v96|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  7418: v_cndmask_b32_e32 v90, v90, v103, vcc_lo
  741c: v_fmac_f32_e32 v79, v39, v78
  7420: v_fma_mix_f32 v86, s15, v69, 0 op_sel_hi:[1,0,0]
  7428: v_fma_f32 v98, v98, |v95|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  7434: v_fmac_f32_e32 v87, v39, v97
  7438: v_mul_legacy_f32_e32 v78, v38, v84
  743c: v_mul_legacy_f32_e32 v72, v38, v72
  7440: v_mul_legacy_f32_e32 v103, v88, v93
  7444: v_fma_f32 v91, v91, |v96|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  7450: v_fma_f32 v88, -v88, v93, 0x40490fdb                 ; 0x40490fdb=3.141593f
  745c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v99             ; 0x80000000=-0f
  7464: v_sqrt_f32_e32 v104, v104
  7468: v_fmac_f32_e32 v72, v39, v71
  746c: v_fmac_f32_e32 v78, v39, v83
  7470: v_mul_legacy_f32_e32 v93, v91, v101
  7474: v_cndmask_b32_e32 v88, v88, v103, vcc_lo
  7478: v_add_f32_e32 v90, 0xc0c90fdb, v90                   ; 0xc0c90fdb=-6.283185f
  7480: v_fma_f32 v86, -v86, v86, 1.0 clamp
  7488: v_fma_mix_f32 v89, v89, s19, s19 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  7490: v_mov_b32_e32 v102, 0x40400000                       ; 0x40400000=3f
  7498: v_fma_f32 v105, s57, v69, s26 clamp
  74a0: v_mul_legacy_f32_e32 v71, s42, v77
  74a4: v_fmac_f32_e32 v79, v37, v80
  74a8: v_fmac_f32_e32 v87, v37, v94
  74ac: v_fma_f32 v91, -v91, v101, 0x40490fdb                ; 0x40490fdb=3.141593f
  74b8: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v96             ; 0x80000000=-0f
  74c0: v_fma_f32 v98, v98, |v95|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  74cc: v_fma_mix_f32 v92, v92, s22, s22 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  74d4: v_max_f32_e64 v77, v79, v79 clamp
  74dc: v_fmac_f32_e32 v78, v37, v85
  74e0: v_cndmask_b32_e32 v91, v91, v93, vcc_lo
  74e4: v_add_f32_e32 v88, v90, v88
  74e8: v_mac_f32_e32 v102, -2.0, v89
  74ec: v_mul_legacy_f32_e32 v71, v71, v105
  74f0: v_mul_legacy_f32_e32 v93, v98, v104
  74f4: v_fma_f32 v96, -v98, v104, 0x40490fdb                ; 0x40490fdb=3.141593f
  7500: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v95             ; 0x80000000=-0f
  7508: v_max_f32_e64 v80, v87, v87 clamp
  7510: v_mul_f32_e32 v83, v86, v89
  7514: v_fmac_f32_e32 v72, v37, v70
  7518: v_fma_f32 v100, v92, -2.0, 0x40400000                ; 0x40400000=3f
  7524: v_mul_legacy_f32_e32 v71, v71, v102
  7528: v_add_f32_e32 v70, v80, v77
  752c: v_max_f32_e64 v77, v78, v78 clamp
  7534: v_cndmask_b32_e32 v90, v96, v93, vcc_lo
  7538: v_add_f32_e32 v88, v88, v91
  753c: v_mul_f32_e32 v80, v83, v92
  7540: v_max_f32_e64 v79, -v79, -v79 clamp
  7548: v_max_f32_e64 v83, -v87, -v87 clamp
  7550: v_add_f32_e32 v70, v70, v77
  7554: v_add_f32_e32 v84, v88, v90
  7558: v_mul_f32_e32 v77, v80, v80
  755c: v_mul_legacy_f32_e32 v71, v71, v100
  7560: v_max_f32_e64 v80, v72, v72 clamp
  7568: v_add_f32_e32 v79, v83, v79
  756c: v_max_f32_e64 v78, -v78, -v78 clamp
  7574: v_max_f32_e32 v83, 0, v84
  7578: v_mul_legacy_f32_e32 v71, v71, v77
  757c: v_add_f32_e32 v70, v70, v80
  7580: v_max_f32_e64 v77, v82, v82 clamp
  7588: v_add_f32_e32 v79, v79, v78
  758c: v_max_f32_e64 v72, -v72, -v72 clamp
  7594: v_mul_legacy_f32_e32 v78, v71, v83
  7598: v_mov_b32_e32 v85, 1.0
  759c: v_fmac_f32_e32 v70, 4.0, v77
  75a0: s_andn2_b32 vcc_lo, exec_lo, s46
  75a4: v_add_f32_e32 v71, v79, v72
  75a8: v_mul_legacy_f32_e32 v72, 0x3d22f983, v78            ; 0x3d22f983=0.03978873f
  75b0: v_mul_legacy_f32_e32 v77, 0x3da2f983, v78            ; 0x3da2f983=0.07957747f
  75b8: v_mov_b32_e32 v84, v85
  75bc: v_mov_b32_e32 v83, v85
  75c0: v_mul_legacy_f32_e32 v79, v72, v70
  75c4: v_mul_legacy_f32_e32 v80, v77, v71
  75c8: s_cbranch_vccnz 29                                   ; -> L_7640
  75cc: s_nop 0
  75d0: s_lshl_b32 s10, s56, 5
  75d4: v_sub_f32_e32 v72, 1.0, v81
  75d8: s_load_dwordx8 s[12:19], s[6:7], s10
  75e0: v_fma_mix_f32 v70, v74, s31, 0 op_sel_hi:[0,1,0]
  75e8: v_fma_mix_f32 v71, v73, s40, 0 op_sel_hi:[0,1,0]
  75f0: s_movk_i32 s20, 0x92
  75f4: v_rcp_f32_e64 v72, v72 div:2
  75fc: s_mov_b32 s21, 0xc00000
  7604: v_fma_mix_f32 v70, v70, s28, 0 op_sel_hi:[0,1,0]
  760c: v_fma_mix_f32 v71, v71, s28, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  7614: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  761c: s_mov_b32 s23, 0
  7620: v_fma_f32 v70, v70, v72, 0.5
  7628: v_fma_f32 v71, -v71, v72, 0.5
  7630: s_waitcnt lgkmcnt(0)
  7634: image_sample_lz v[83:85], [v70,v71], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_7640:
  7640: v_mov_b32_e32 v89, 1.0
  7644: s_andn2_b32 vcc_lo, exec_lo, s45
  7648: v_mov_b32_e32 v88, v89
  764c: v_mov_b32_e32 v87, v89
  7650: s_cbranch_vccnz 29                                   ; -> L_76c8
  7654: s_nop 0
  7658: s_lshl_b32 s10, s47, 5
  765c: v_sub_f32_e32 v70, 1.0, v81
  7660: s_load_dwordx8 s[12:19], s[6:7], s10
  7668: v_fma_mix_f32 v71, s31, 1.0, s40 op_sel_hi:[1,0,1]
  7670: v_mul_legacy_f32_e32 v72, -0.5, v81
  7674: v_fma_mix_f32 v74, v74, s29, 0 op_sel_hi:[0,1,0]
  767c: v_rcp_f32_e32 v70, v70
  7680: v_fma_mix_f32 v73, v73, s30, 0 op_sel_hi:[0,1,0]
  7688: s_movk_i32 s20, 0x92
  768c: v_mul_legacy_f32_e64 v71, v72, v71 clamp
  7694: s_mov_b32 s21, 0xc00000
  769c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  76a4: s_mov_b32 s23, 0
  76a8: v_fmac_f32_e32 v75, v74, v70
  76ac: v_fmac_f32_e64 v76, -v73, v70
  76b4: v_mul_legacy_f32_e32 v70, s33, v71
  76b8: s_waitcnt lgkmcnt(0)
  76bc: image_sample_l v[87:89], [v75,v76,v70], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_76c8:
  76c8: s_mov_b32 exec_lo, s32
  76cc: s_nop 0
L_76d0:
  76d0: v_nop
  76d4: s_load_dwordx4 s[16:19], s[4:5], 0x320
  76dc: s_lshr_b32 s20, s41, 9
  76e0: s_add_u32 s21, s104, 16
  76e4: s_load_dwordx4 s[12:15], s[4:5], 0x360
  76ec: s_movk_i32 s10, 0x1ff
  76f0: v_cvt_f32_ubyte0_e32 v70, s20
  76f4: s_waitcnt vmcnt(0)
  76f8: v_add_f32_e32 v71, -1.0, v87
  76fc: v_add_f32_e32 v72, -1.0, v88
  7700: v_add_f32_e32 v73, -1.0, v89
  7704: s_andn2_b32 vcc_lo, exec_lo, s46
  7708: v_mul_legacy_f32_e32 v74, 0x3b808081, v70            ; 0x3b808081=0.003921569f
  7710: v_fma_f32 v70, v71, v74, 1.0
  7718: v_fma_f32 v71, v72, v74, 1.0
  7720: v_fma_f32 v72, v73, v74, 1.0
  7728: s_waitcnt lgkmcnt(0)
  772c: s_buffer_load_dword s16, s[16:19], s21
  7734: s_waitcnt lgkmcnt(0)
  7738: s_and_b32 s10, s16, s10
  773c: s_lshl_b32 s10, s10, 4
  7740: s_buffer_load_dwordx4 s[12:15], s[12:15], s10
  7748: s_waitcnt lgkmcnt(0)
  774c: v_mul_legacy_f32_e64 v73, s12, s15
  7754: v_mul_legacy_f32_e64 v74, s13, s15
  775c: v_mul_legacy_f32_e64 v75, s14, s15
  7764: s_cbranch_vccnz 44                                   ; -> L_7818
  7768: s_mov_b32 s10, 0xffffff
  7770: s_and_b32 s10, s38, s10
  7774: s_cmp_eq_u32 s10, 0
  7778: s_cbranch_scc1 21                                    ; -> L_77d0
  777c: s_nop 0
  7780: v_sub_f32_e32 v76, 1.0, v84
  7784: v_cvt_f32_ubyte0_e32 v77, s10
  7788: v_cvt_f32_ubyte1_e32 v82, s10
  778c: v_cvt_f32_ubyte2_e32 v85, s10
  7790: v_mov_b32_e32 v81, v76
  7794: v_mov_b32_e32 v84, v76
  7798: v_fmac_f32_e64 v76, 0x3b808081, v85 clamp            ; 0x3b808081=0.003921569f
  77a4: v_fmac_f32_e64 v81, 0x3b808081, v77 clamp            ; 0x3b808081=0.003921569f
  77b0: v_fmac_f32_e64 v84, 0x3b808081, v82 clamp            ; 0x3b808081=0.003921569f
  77bc: v_mul_legacy_f32_e32 v85, v76, v83
  77c0: v_mul_legacy_f32_e32 v77, v81, v83
  77c4: v_mul_legacy_f32_e32 v84, v84, v83
  77c8: v_mov_b32_e32 v83, v77
  77cc: s_nop 0
L_77d0:
  77d0: s_load_dwordx4 s[12:15], s[4:5], 0x320
  77d8: s_add_u32 s10, s104, 52
  77dc: v_sub_f32_e32 v76, 1.0, v85
  77e0: v_sub_f32_e32 v77, 1.0, v84
  77e4: v_sub_f32_e32 v81, 1.0, v83
  77e8: s_waitcnt lgkmcnt(0)
  77ec: s_buffer_load_dword s10, s[12:15], s10
  77f4: s_waitcnt lgkmcnt(0)
  77f8: v_fma_mix_f32 v69, s10, v69, s37 op_sel_hi:[1,0,0] clamp
  7800: v_fmac_f32_e32 v83, v69, v81
  7804: v_fmac_f32_e32 v84, v69, v77
  7808: v_fmac_f32_e32 v85, v69, v76
  780c: v_mul_legacy_f32_e32 v73, v83, v73
  7810: v_mul_legacy_f32_e32 v74, v84, v74
  7814: v_mul_legacy_f32_e32 v75, v85, v75
L_7818:
  7818: s_load_dwordx4 s[12:15], s[4:5], 0x320
  7820: s_add_u32 s10, s104, 24
  7824: s_waitcnt lgkmcnt(0)
  7828: s_buffer_load_dword s10, s[12:15], s10
  7830: s_waitcnt lgkmcnt(0)
  7834: s_lshr_b32 s10, s10, 18
  7838: s_and_b32 s10, 1, s10
  783c: s_cmp_eq_u32 s10, 1
  7840: s_cselect_b32 s10, exec_lo, 0
  7844: s_and_saveexec_b32 s12, s8
  7848: v_max_f32_e32 v69, 0x38d1b717, v67                   ; 0x38d1b717=0.0001f
  7850: v_rcp_f32_e32 v69, v69
  7854: v_mul_legacy_f32_e32 v69, v69, v32
  7858: v_max_f32_e32 v69, 0x3dcccccd, v69                   ; 0x3dcccccd=0.1f
  7860: v_min_f32_e32 v68, v69, v68
  7864: s_nop 0
  7868: s_mov_b32 exec_lo, s12
  786c: v_mov_b32_e32 v76, 1.0
  7870: s_or_b32 s12, s8, s10
  7874: v_mov_b32_e32 v77, v76
  7878: v_mov_b32_e32 v69, v76
  787c: s_and_saveexec_b32 s12, s12
  7880: v_mul_legacy_f32_e32 v69, v61, v68
  7884: v_mul_legacy_f32_e32 v76, v62, v68
  7888: v_mul_legacy_f32_e32 v68, v63, v68
  788c: v_exp_f32_e32 v69, v69
  7890: v_exp_f32_e32 v77, v76
  7894: v_exp_f32_e32 v76, v68
  7898: s_mov_b32 exec_lo, s12
  789c: s_xor_b32 s12, s8, s10
  78a0: s_and_saveexec_b32 s12, s12
  78a4: s_cbranch_execz 24                                   ; -> L_7908
  78a8: v_cndmask_b32_e64 v68, 1.0, -1.0, s10
  78b0: s_andn2_b32 vcc_lo, exec_lo, s10
  78b4: v_mul_legacy_f32_e32 v67, v68, v67
  78b8: v_max_f32_e32 v67, 0, v67
  78bc: s_cbranch_vccnz 4                                    ; -> L_78d0
  78c0: v_mul_legacy_f32_e32 v68, v67, v67
  78c4: v_mul_legacy_f32_e32 v67, v68, v67
  78c8: s_branch 11                                          ; -> L_78f8
  78cc: s_nop 0
L_78d0:
  78d0: v_sub_f32_e32 v67, 1.0, v67
  78d4: s_mov_b32 s10, 0xbf7ae148                            ; 0xbf7ae148=-0.98f
  78dc: v_mul_legacy_f32_e32 v68, v67, v67
  78e0: v_mul_legacy_f32_e32 v68, v68, v68
  78e4: v_mul_legacy_f32_e32 v67, v68, v67
  78e8: v_fma_f32 v67, v67, s10, 0x3f7ae148                  ; 0x3f7ae148=0.98f
  78f4: s_nop 0
L_78f8:
  78f8: v_mul_legacy_f32_e32 v69, v67, v69
  78fc: v_mul_legacy_f32_e32 v77, v67, v77
  7900: v_mul_legacy_f32_e32 v76, v67, v76
  7904: s_nop 0
L_7908:
  7908: s_mov_b32 exec_lo, s12
  790c: s_load_dwordx4 s[12:15], s[4:5], 0x320
  7914: s_add_u32 s10, s104, 60
  7918: v_mul_legacy_f32_e32 v69, v69, v73
  791c: v_mul_legacy_f32_e32 v67, v76, v75
  7920: v_mul_legacy_f32_e32 v68, v77, v74
  7924: v_mul_legacy_f32_e32 v73, 0x3b808081, v80            ; 0x3b808081=0.003921569f
  792c: v_mul_legacy_f32_e32 v70, v69, v70
  7930: v_mul_legacy_f32_e32 v72, v67, v72
  7934: v_mul_legacy_f32_e32 v71, v68, v71
  7938: v_cndmask_b32_e64 v81, v69, v70, s45
  7940: v_cndmask_b32_e64 v76, v67, v72, s45
  7948: v_cndmask_b32_e64 v80, v68, v71, s45
  7950: s_waitcnt lgkmcnt(0)
  7954: s_buffer_load_dword s10, s[12:15], s10
  795c: s_waitcnt lgkmcnt(0)
  7960: s_bfe_u32 s10, s10, 0x80010
  7968: v_cvt_f32_ubyte0_e32 v74, s10
  796c: v_mul_legacy_f32_e32 v82, v73, v74
L_7970:
  7970: s_mov_b32 exec_lo, s44
  7974: s_mov_b32 s10, exec_lo
  7978: v_cmpx_lt_f32_e32 0, v78
  797c: s_nop 0
  7980: v_cndmask_b32_e64 v67, 0, v64, s9
  7988: v_cndmask_b32_e64 v68, 0x3ea2f983, v65, s9           ; 0x3ea2f983=0.3183099f
  7994: v_mul_legacy_f32_e32 v69, v81, v52
  7998: v_mul_legacy_f32_e32 v70, v76, v52
  799c: v_mul_legacy_f32_e32 v67, v67, v82
  79a0: v_fmac_f32_e32 v67, v68, v79
  79a4: v_mul_legacy_f32_e32 v68, v80, v52
  79a8: v_fmac_f32_e32 v57, v67, v69
  79ac: v_fmac_f32_e32 v56, v67, v68
  79b0: v_fmac_f32_e32 v55, v67, v70
  79b4: s_nop 0
L_79b8:
  79b8: s_mov_b32 exec_lo, s77
  79bc: s_xor_b32 s10, s76, s71
  79c0: s_cmp_eq_u32 s71, s76
  79c4: s_cbranch_scc0 -2028                                 ; -> L_5a18
  79c8: s_mov_b32 s69, s80
  79cc: s_nop 0
L_79d0:
  79d0: s_add_i32 s79, s79, 1
  79d4: s_cmp_eq_u32 s79, 8
  79d8: s_cbranch_scc0 -2079                                 ; -> L_5960
L_79dc:
  79dc: s_mov_b32 exec_lo, s11
  79e0: v_readlane_b32 s1, v112, 6
  79e8: v_add_f32_e32 v46, v57, v46
  79ec: v_add_f32_e32 v45, v56, v45
  79f0: v_add_f32_e32 v43, v55, v43
  79f4: s_cmp_eq_u32 s1, 0
  79f8: s_cbranch_scc1 0x190                                 ; -> L_803c
  79fc: s_load_dwordx4 s[8:11], s[4:5], 0x2e0
  7a04: s_waitcnt lgkmcnt(0)
  7a08: s_buffer_load_dword s1, s[8:11], 0x70c
  7a10: s_waitcnt lgkmcnt(0)
  7a14: s_lshr_b32 s1, s1, 4
  7a18: s_and_b32 s1, 1, s1
  7a1c: s_cmp_eq_u32 s1, 1
  7a20: s_cselect_b32 s1, exec_lo, 0
  7a24: s_and_b32 s1, s1, s68
  7a28: s_and_saveexec_b32 s3, s1
  7a2c: s_cbranch_execz 0x182                                ; -> L_8038
  7a30: v_mul_legacy_f32_e64 v50, 0xbd800000, s48            ; 0xbd800000=-0.0625f
  7a3c: v_mul_legacy_f32_e64 v52, 0xbd800000, s49            ; 0xbd800000=-0.0625f
  7a48: v_add_f32_e32 v53, 0xc1000000, v34                   ; 0xc1000000=-8f
  7a50: v_add_f32_e32 v54, 0xc1000000, v35                   ; 0xc1000000=-8f
  7a58: s_mov_b32 s28, exec_lo
  7a5c: v_cvt_i32_f32_e32 v50, v50
  7a60: v_cvt_i32_f32_e32 v52, v52
  7a64: v_subrev_f32_e32 v53, s48, v53
  7a68: v_subrev_f32_e32 v54, s49, v54
  7a6c: v_cvt_f32_i32_e32 v50, v50
  7a70: v_cvt_f32_i32_e32 v52, v52
  7a74: v_fmac_f32_e32 v53, 0xc1800000, v50                  ; 0xc1800000=-16f
  7a7c: v_fmac_f32_e32 v54, 0xc1800000, v52                  ; 0xc1800000=-16f
  7a84: v_mul_legacy_f32_e32 v50, 0x3d800000, v53            ; 0x3d800000=0.0625f
  7a8c: v_mul_legacy_f32_e32 v52, 0x3d800000, v54            ; 0x3d800000=0.0625f
  7a94: v_mul_legacy_f32_e32 v53, 0x3d800000, v19            ; 0x3d800000=0.0625f
  7a9c: v_ceil_f32_e32 v50, v50
  7aa0: v_ceil_f32_e32 v52, v52
  7aa4: v_ceil_f32_e32 v53, v53
  7aa8: v_cvt_i32_f32_e32 v50, v50
  7aac: v_cvt_i32_f32_e32 v52, v52
  7ab0: v_cvt_i32_f32_e32 v53, v53
  7ab4: v_add_nc_u32_e32 v50, 15, v50
  7ab8: v_add_nc_u32_e32 v52, 15, v52
  7abc: v_add_nc_u32_e32 v53, 1, v53
  7ac0: v_or3_b32 v54, v52, v50, v53
  7ac8: v_cmpx_lt_i32_e32 -1, v54
  7acc: s_cbranch_execz 0x15a                                ; -> L_8038
  7ad0: v_cmp_gt_i32_e32 vcc_lo, 30, v50
  7ad4: v_cmp_gt_i32_e64 s1, 30, v52
  7adc: v_cmp_gt_i32_e64 s2, 15, v53
  7ae4: s_and_b32 s1, vcc_lo, s1
  7ae8: s_and_b32 s1, s1, s2
  7aec: s_and_saveexec_b32 s29, s1
  7af0: s_cbranch_execz 0x151                                ; -> L_8038
  7af4: s_load_dwordx4 s[8:11], s[4:5], 0x1c0
  7afc: v_mul_lo_u32 v53, 0x384, v53
  7b08: v_mul_lo_u32 v52, v52, 30
  7b10: s_mov_b32 s16, exec_lo
  7b14: v_add3_u32 v53, v52, v50, v53
  7b1c: v_mov_b32_e32 v52, 0
  7b20: v_mov_b32_e32 v50, -1
  7b24: s_waitcnt lgkmcnt(0)
  7b28: buffer_load_dword v54, v53, s[8:11], 0 idxen offset:16
  7b30: s_waitcnt vmcnt(0)
  7b34: v_cmpx_ne_u32_e32 0, v54
  7b38: s_cbranch_execz 0x6b                                 ; -> L_7ce8
  7b3c: v_mov_b32_e32 v55, 0
  7b40: v_mov_b32_e32 v50, -1
  7b44: s_mov_b32 s17, exec_lo
  7b48: s_mov_b32 s18, exec_lo
  7b4c: s_mov_b32 s19, 0
  7b50: v_mov_b32_e32 v52, v55
  7b54: s_branch 2                                           ; -> L_7b60
L_7b58:
  7b58: s_and_b32 exec_lo, s1, s18
  7b5c: s_nop 0
L_7b60:
  7b60: s_load_dwordx4 s[8:11], s[4:5], 0x80
  7b68: s_load_dwordx4 s[12:15], s[4:5], 0x1c0
  7b70: s_lshl_b32 s1, s19, 1
  7b74: s_and_b32 s1, s1, -4
  7b78: s_waitcnt lgkmcnt(0)
  7b7c: buffer_load_dword v56, v53, s[12:15], s1 idxen
  7b84: v_nop
  7b88: s_lshl_b32 s1, s19, 4
  7b8c: s_and_b32 s1, s1, 16
  7b90: s_waitcnt vmcnt(0)
  7b94: v_bfe_u32 v56, v56, s1, 11
  7b9c: buffer_load_dwordx3 v[62:64], v56, s[8:11], 0 idxen
  7ba4: buffer_load_dwordx3 v[65:67], v56, s[8:11], 0 idxen offset:16
  7bac: buffer_load_dword v68, v56, s[8:11], 0 idxen offset:12
  7bb4: buffer_load_dword v69, v56, s[8:11], 0 idxen offset:44
  7bbc: buffer_load_dword v70, v56, s[8:11], 0 idxen offset:52
  7bc4: buffer_load_dwordx4 v[58:61], v56, s[8:11], 0 idxen offset:64
  7bcc: buffer_load_dword v57, v56, s[8:11], 0 idxen offset:56
  7bd4: s_waitcnt vmcnt(6)
  7bd8: v_sub_f32_e32 v63, v63, v35
  7bdc: v_sub_f32_e32 v62, v62, v34
  7be0: v_sub_f32_e32 v64, v64, v36
  7be4: v_mul_legacy_f32_e32 v71, v63, v63
  7be8: s_waitcnt vmcnt(1)
  7bec: v_cmp_lg_f32_e32 vcc_lo, 0, v58
  7bf0: v_cmp_lg_f32_e64 s1, 0, v59
  7bf8: v_cmp_lg_f32_e64 s2, 0, v60
  7c00: v_fmac_f32_e32 v71, v62, v62
  7c04: s_or_b32 s1, vcc_lo, s1
  7c08: s_or_b32 s1, s2, s1
  7c0c: v_fmac_f32_e32 v71, v64, v64
  7c10: v_rsq_f32_e32 v72, v71
  7c14: v_mul_legacy_f32_e32 v73, v63, v72
  7c18: v_mul_legacy_f32_e32 v74, v62, v72
  7c1c: v_mul_legacy_f32_e32 v72, v64, v72
  7c20: v_mul_legacy_f32_e32 v66, v66, v73
  7c24: v_fma_f32 v65, v65, -v74, -v66
  7c2c: v_mul_legacy_f32_e64 v66, |v68|, |v68|
  7c34: v_fmac_f32_e64 v65, -v67, v72 clamp
  7c3c: v_rcp_f32_e32 v66, v66
  7c40: v_sub_f32_e32 v65, v65, v69
  7c44: v_mul_legacy_f32_e64 v65, v65, v70 clamp
  7c4c: v_mul_legacy_f32_e32 v69, v66, v71
  7c50: v_fma_f32 v68, -v65, v65, 0x40400000                 ; 0x40400000=3f
  7c5c: v_mul_legacy_f32_e32 v67, v65, v65
  7c60: v_fma_f32 v66, v65, -v65, v65
  7c68: v_fmac_f32_e64 v68, -v65, v65
  7c70: v_mul_legacy_f32_e32 v70, v67, v67
  7c74: v_fma_f32 v67, -v69, v69, 1.0 clamp
  7c7c: v_fmac_f32_e32 v66, v70, v68
  7c80: v_mov_b32_e32 v68, 1.0
  7c84: s_and_saveexec_b32 s1, s1
  7c88: v_mul_legacy_f32_e32 v59, v59, v63
  7c8c: v_fma_f32 v58, v58, -v62, -v59
  7c94: v_fmac_f32_e64 v58, -v60, v64
  7c9c: v_add_f32_e64 v58, v58, v61 clamp
  7ca4: v_mul_legacy_f32_e32 v68, v58, v58
  7ca8: s_mov_b32 exec_lo, s1
  7cac: v_mul_legacy_f32_e32 v58, v67, v67
  7cb0: s_add_i32 s19, s19, 1
  7cb4: s_mov_b32 s1, exec_lo
  7cb8: v_mul_legacy_f32_e32 v58, v58, v65
  7cbc: v_mul_legacy_f32_e32 v58, v58, v66
  7cc0: v_mul_legacy_f32_e32 v58, v58, v68
  7cc4: s_waitcnt vmcnt(0)
  7cc8: v_mul_legacy_f32_e32 v57, v58, v57
  7ccc: v_cmp_gt_f32_e32 vcc_lo, v57, v55
  7cd0: v_max_f32_e32 v55, v57, v55
  7cd4: v_cndmask_b32_e32 v52, v52, v58, vcc_lo
  7cd8: v_cndmask_b32_e32 v50, v50, v56, vcc_lo
  7cdc: v_cmpx_eq_u32_e32 s19, v54
  7ce0: s_andn2_b32 s18, s18, exec_lo
  7ce4: s_cbranch_scc1 -100                                  ; -> L_7b58
L_7ce8:
  7ce8: s_mov_b32 exec_lo, s16
  7cec: s_mov_b32 s2, exec_lo
  7cf0: v_cmpx_ne_u32_e32 -1, v50
  7cf4: s_cbranch_execz 0xd0                                 ; -> L_8038
  7cf8: s_load_dwordx4 s[8:11], s[4:5], 0x80
  7d00: v_mov_b32_e32 v55, 0
  7d04: s_mov_b32 s30, exec_lo
  7d08: v_mov_b32_e32 v56, v55
  7d0c: v_mov_b32_e32 v57, v55
  7d10: s_waitcnt lgkmcnt(0)
  7d14: buffer_load_dwordx2 v[53:54], v50, s[8:11], 0 idxen offset:84
  7d1c: v_cmpx_lg_f32_e32 0, v52
  7d20: s_cbranch_execz 0xc1                                 ; -> L_8028
  7d24: s_load_dwordx4 s[16:19], s[4:5], 0x80
  7d2c: s_load_dwordx8 s[8:15], s[4:5], 0x780
  7d34: s_mov_b32 s1, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  7d3c: s_waitcnt lgkmcnt(0)
  7d40: buffer_load_dwordx3 v[56:58], v50, s[16:19], 0 idxen
  7d48: buffer_load_dword v55, v50, s[16:19], 0 idxen offset:28
  7d50: buffer_load_dword v62, v50, s[16:19], 0 idxen offset:56
  7d58: buffer_load_dword v63, v50, s[16:19], 0 idxen offset:80
  7d60: v_nop
  7d64: s_mov_b32 s19, 0
  7d68: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  7d70: s_mov_b32 s17, 0xc00000
  7d78: s_movk_i32 s16, 0x92
  7d7c: s_waitcnt vmcnt(3)
  7d80: v_sub_f32_e32 v57, v57, v35
  7d84: v_sub_f32_e32 v56, v56, v34
  7d88: v_sub_f32_e32 v60, v58, v36
  7d8c: v_min_f32_e32 v58, 0x40a00000, v49                   ; 0x40a00000=5f
  7d94: v_mul_legacy_f32_e32 v59, v57, v57
  7d98: v_max_f32_e32 v58, 0x3727c5ac, v58                   ; 0x3727c5ac=1e-05f
  7da0: v_fmac_f32_e32 v59, v56, v56
  7da4: v_mul_legacy_f32_e32 v64, v58, v58
  7da8: v_fmac_f32_e32 v59, v60, v60
  7dac: v_add_f32_e32 v49, v59, v49
  7db0: v_rsq_f32_e32 v61, v59
  7db4: v_fmac_f32_e32 v49, v58, v58
  7db8: v_rcp_f32_e32 v49, v49
  7dbc: v_mul_legacy_f32_e32 v57, v61, v57
  7dc0: v_mul_legacy_f32_e32 v58, v61, v56
  7dc4: v_mul_legacy_f32_e32 v59, v61, v60
  7dc8: v_mul_legacy_f32_e32 v38, v38, v57
  7dcc: v_fmac_f32_e32 v38, v39, v58
  7dd0: v_mul_legacy_f32_e32 v39, v64, v49
  7dd4: v_fmac_f32_e32 v38, v37, v59
  7dd8: v_rsq_f32_e32 v49, v39
  7ddc: v_cmp_gt_f32_e32 vcc_lo, 0, v38
  7de0: v_sqrt_f32_e64 v56, |v38|
  7de8: v_fma_f32 v49, v49, s1, 0xbc257eb5 clamp             ; 0xbc257eb5=-0.01010101f
  7df4: s_mov_b32 s1, exec_lo
  7df8: v_cndmask_b32_e64 v38, v56, -v56, vcc_lo
  7e00: v_sqrt_f32_e32 v49, v49
  7e04: s_waitcnt vmcnt(0)
  7e08: v_cvt_f32_ubyte2_e32 v56, v63
  7e0c: v_fma_f32 v38, v38, 0.5, 0.5
  7e14: image_sample_lz v[60:61], [v38,v49], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D
  7e20: v_rcp_f32_e32 v38, v64
  7e24: v_cvt_f32_ubyte1_e32 v49, v63
  7e28: s_movk_i32 s8, 0xff
  7e2c: v_mul_legacy_f32_e32 v49, 0x3b808081, v49            ; 0x3b808081=0.003921569f
  7e34: v_mul_legacy_f32_e32 v38, v38, v52
  7e38: v_cvt_f32_ubyte0_e32 v52, v63
  7e3c: v_mul_legacy_f32_e32 v63, v38, v39
  7e40: v_mul_legacy_f32_e32 v38, v62, v51
  7e44: v_mul_legacy_f32_e32 v39, 0x3b808081, v56            ; 0x3b808081=0.003921569f
  7e4c: v_mul_legacy_f32_e32 v56, 0x3b808081, v52            ; 0x3b808081=0.003921569f
  7e54: s_waitcnt vmcnt(0)
  7e58: v_mul_legacy_f32_e32 v52, v63, v61
  7e5c: v_mul_legacy_f32_e32 v51, v63, v60
  7e60: v_cmpx_ne_u32_sdwa v55, s8 src0_sel:BYTE_0 src1_sel:DWORD
  7e68: s_cbranch_execz 61                                   ; -> L_7f60
  7e6c: s_load_dwordx4 s[8:11], s[4:5], 0x80
  7e74: v_cvt_f32_ubyte0_sdwa v55, v55 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
  7e7c: s_movk_i32 s16, 0x92
  7e80: s_mov_b32 s17, 0xc00000
  7e88: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  7e90: s_mov_b32 s19, 0
  7e94: s_waitcnt lgkmcnt(0)
  7e98: buffer_load_dwordx3 v[60:62], v50, s[8:11], 0 idxen offset:16
  7ea0: buffer_load_dwordx3 v[63:65], v50, s[8:11], 0 idxen offset:32
  7ea8: buffer_load_dword v66, v50, s[8:11], 0 idxen offset:44
  7eb0: buffer_load_dword v50, v50, s[8:11], 0 idxen offset:48
  7eb8: v_nop
  7ebc: s_load_dwordx8 s[8:15], s[72:73], 0x160
  7ec4: s_waitcnt vmcnt(2)
  7ec8: v_mul_legacy_f32_e32 v68, v65, v60
  7ecc: v_mul_legacy_f32_e32 v69, v63, v61
  7ed0: v_mul_legacy_f32_e32 v67, v64, v62
  7ed4: v_fma_f32 v68, v63, v62, -v68
  7edc: v_fma_f32 v69, v64, v60, -v69
  7ee4: v_mul_legacy_f32_e32 v64, v64, v57
  7ee8: v_fma_f32 v67, v65, v61, -v67
  7ef0: v_mul_legacy_f32_e32 v68, v68, v57
  7ef4: v_mul_legacy_f32_e32 v57, v61, v57
  7ef8: v_fmac_f32_e32 v64, v63, v58
  7efc: v_fmac_f32_e32 v68, v67, v58
  7f00: v_fmac_f32_e32 v57, v60, v58
  7f04: v_fmac_f32_e32 v64, v65, v59
  7f08: v_fmac_f32_e32 v68, v69, v59
  7f0c: v_fmac_f32_e32 v57, v62, v59
  7f10: s_waitcnt vmcnt(1)
  7f14: v_mul_legacy_f32_e32 v59, v66, v64
  7f18: v_mul_legacy_f32_e32 v58, v68, v66
  7f1c: s_waitcnt vmcnt(0)
  7f20: v_mul_legacy_f32_e32 v50, v57, v50
  7f24: v_rcp_f32_e32 v50, v50
  7f28: v_mul_legacy_f32_e32 v57, v58, v50
  7f2c: v_mul_legacy_f32_e32 v50, v59, v50
  7f30: v_fma_f32 v57, v57, 0.5, 0.5
  7f38: v_fma_f32 v50, v50, -0.5, 0.5
  7f40: s_waitcnt lgkmcnt(0)
  7f44: image_sample_lz v[57:59], [v57,v50,v55], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  7f50: s_waitcnt vmcnt(0)
  7f54: v_mul_legacy_f32_e32 v56, v57, v56
  7f58: v_mul_legacy_f32_e32 v49, v58, v49
  7f5c: v_mul_legacy_f32_e32 v39, v59, v39
L_7f60:
  7f60: s_mov_b32 exec_lo, s1
  7f64: v_or_b32_e32 v50, v53, v54
  7f68: s_mov_b32 s1, exec_lo
  7f6c: v_cmpx_ne_u32_e32 0, v50
  7f70: s_cbranch_execz 25                                   ; -> L_7fd8
  7f74: s_load_dwordx8 s[8:15], s[4:5], 0x960
  7f7c: s_load_dwordx8 s[16:23], s[4:5], 0x6c0
  7f84: s_mov_b32 s24, 0
  7f88: s_mov_b32 s25, 0xc00000
  7f90: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  7f98: s_mov_b32 s27, 0
  7f9c: s_waitcnt lgkmcnt(0)
  7fa0: image_sample v[57:59], [v53,v54], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  7fac: image_sample v50, [v53,v54], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7fb8: s_waitcnt vmcnt(1)
  7fbc: v_mul_legacy_f32_e32 v53, v57, v56
  7fc0: v_mul_legacy_f32_e32 v49, v58, v49
  7fc4: v_mul_legacy_f32_e32 v39, v59, v39
  7fc8: s_waitcnt vmcnt(0)
  7fcc: v_mul_legacy_f32_e32 v56, v53, v50
  7fd0: v_mul_legacy_f32_e32 v49, v49, v50
  7fd4: v_mul_legacy_f32_e32 v39, v39, v50
L_7fd8:
  7fd8: s_mov_b32 exec_lo, s1
  7fdc: v_cmp_lt_f32_e64 s1, 0, v40
  7fe4: v_cmp_eq_u32_e32 vcc_lo, 16, v42
  7fe8: v_mul_legacy_f32_e32 v40, 0x3f747643, v40            ; 0x3f747643=0.9549295f
  7ff0: v_mul_legacy_f32_e32 v41, 0x3ea2f983, v41            ; 0x3ea2f983=0.3183099f
  7ff8: s_and_b32 vcc_lo, vcc_lo, s1
  7ffc: v_cndmask_b32_e32 v42, 0, v40, vcc_lo
  8000: v_cndmask_b32_e32 v41, 0x3ea2f983, v41, vcc_lo       ; 0x3ea2f983=0.3183099f
  8008: v_mul_legacy_f32_e32 v40, v42, v52
  800c: v_mul_legacy_f32_e32 v42, v56, v38
  8010: v_fmac_f32_e32 v40, v41, v51
  8014: v_mul_legacy_f32_e32 v41, v49, v38
  8018: v_mul_legacy_f32_e32 v38, v39, v38
  801c: v_mul_legacy_f32_e32 v57, v42, v40
  8020: v_mul_legacy_f32_e32 v56, v41, v40
  8024: v_mul_legacy_f32_e32 v55, v38, v40
L_8028:
  8028: s_mov_b32 exec_lo, s30
  802c: v_add_f32_e32 v46, v57, v46
  8030: v_add_f32_e32 v45, v56, v45
  8034: v_add_f32_e32 v43, v55, v43
L_8038:
  8038: s_mov_b32 exec_lo, s3
L_803c:
  803c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  8044: v_mul_legacy_f32_e32 v35, v35, v35
  8048: v_cmp_eq_u32_e32 vcc_lo, 0, v10
  804c: v_fmac_f32_e32 v35, v34, v34
  8050: v_fmac_f32_e32 v35, v36, v36
  8054: v_sqrt_f32_e32 v34, v35
  8058: s_waitcnt lgkmcnt(0)
  805c: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x768
  8064: s_buffer_load_dword s28, s[8:11], 0x748
  806c: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x7e0
  8074: s_waitcnt lgkmcnt(0)
  8078: v_fma_f32 v35, v34, s12, s13 clamp
  8080: v_fma_f32 v34, v34, s14, s15 clamp
  8088: v_cmp_gt_f32_e64 s1, s28, 0
  8090: v_mul_legacy_f32_e32 v34, v34, v35
  8094: s_and_b32 s1, vcc_lo, s1
  8098: v_mul_legacy_f32_e32 v36, v34, v31
  809c: v_fmac_f32_e32 v46, s8, v36
  80a0: v_fmac_f32_e32 v45, s9, v36
  80a4: v_fmac_f32_e32 v43, s10, v36
  80a8: s_and_saveexec_b32 s1, s1
  80ac: s_cbranch_execz 87                                   ; -> L_820c
  80b0: s_load_dwordx4 s[20:23], s[4:5], 0xbc0
  80b8: v_mul_legacy_f32_e32 v42, s28, v34
  80bc: v_max_f32_e64 v34, v37, v37 clamp
  80c4: s_waitcnt lgkmcnt(0)
  80c8: s_buffer_load_dwordx4 s[24:27], s[20:23], 0x8b0
  80d0: s_load_dwordx8 s[8:15], s[4:5], 0x8c0
  80d8: s_buffer_load_dwordx4 s[16:19], s[20:23], 0x8d0
  80e0: s_waitcnt lgkmcnt(0)
  80e4: v_fma_f32 v35, s26, v20, s24
  80ec: v_fma_f32 v36, s27, v21, s25
  80f4: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  80fc: s_mov_b32 s25, 0xc00000
  8104: s_movk_i32 s24, 0x1b6
  8108: s_mov_b32 s27, 0
  810c: image_sample_lz v[38:40], v[35:36], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  8114: v_nop
  8118: s_load_dwordx4 s[12:15], s[4:5], 0x280
  8120: s_load_dwordx4 s[8:11], s[4:5], 0x2e0
  8128: v_mov_b32_e32 v36, 1.0
  812c: s_waitcnt lgkmcnt(0)
  8130: s_buffer_load_dword s24, s[12:15], 0x74c
  8138: s_buffer_load_dwordx2 s[2:3], s[12:15], 0x760
  8140: s_buffer_load_dwordx4 s[12:15], s[20:23], 0xb44
  8148: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x4fc
  8150: s_waitcnt lgkmcnt(0)
  8154: v_fma_f32 v35, v19, s2, s3 clamp
  815c: v_cmp_eq_f32_e64 s2, s18, -1.0
  8164: v_log_f32_e32 v35, v35
  8168: s_and_b32 vcc_lo, exec_lo, s2
  816c: v_mul_legacy_f32_e32 v35, s24, v35
  8170: v_exp_f32_e32 v41, v35
  8174: v_mov_b32_e32 v35, s14
  8178: v_mul_legacy_f32_e32 v34, v34, v41
  817c: s_waitcnt vmcnt(0)
  8180: v_fmac_f32_e32 v35, v40, v42
  8184: v_fma_f32 v37, v39, v42, s13
  818c: v_fma_f32 v38, v38, v42, s12
  8194: s_cbranch_vccnz 17                                   ; -> L_81dc
  8198: v_subrev_f32_e32 v36, s17, v21
  819c: v_subrev_f32_e32 v39, s16, v20
  81a0: v_mul_legacy_f32_e32 v36, v36, v36
  81a4: v_fmac_f32_e32 v36, v39, v39
  81a8: v_sub_f32_e64 v39, 1.0, s19
  81b0: v_sqrt_f32_e32 v36, v36
  81b4: v_rcp_f32_e32 v39, v39
  81b8: v_fma_f32 v36, s18, v36, -s19
  81c0: v_mul_legacy_f32_e64 v36, v36, v39 clamp
  81c8: v_madak_f32 v39, -2.0, v36, 0x40400000               ; 0x40400000=3f
  81d0: v_mul_legacy_f32_e32 v36, v36, v36
  81d4: v_fmaak_f32 v36, v36, v39, 0x38d1b717                ; 0x38d1b717=0.0001f
L_81dc:
  81dc: v_mul_legacy_f32_e32 v37, v37, v47
  81e0: v_mul_legacy_f32_e32 v35, v35, v44
  81e4: v_mul_legacy_f32_e32 v38, v38, v48
  81e8: v_mul_legacy_f32_e32 v37, s9, v37
  81ec: v_mul_legacy_f32_e32 v35, s10, v35
  81f0: v_mul_legacy_f32_e32 v39, s8, v38
  81f4: v_mul_legacy_f32_e32 v47, v37, v34
  81f8: v_mul_legacy_f32_e32 v39, v39, v34
  81fc: v_mul_legacy_f32_e32 v34, v35, v34
  8200: v_fmac_f32_e32 v45, v47, v36
  8204: v_fmac_f32_e32 v46, v39, v36
  8208: v_fmac_f32_e32 v43, v34, v36
L_820c:
  820c: s_mov_b32 exec_lo, s1
  8210: v_fmac_f32_e32 v23, v46, v30
  8214: v_fmac_f32_e32 v24, v45, v29
  8218: v_fmac_f32_e32 v22, v43, v28
  821c: s_and_b32 s1, s96, 0x400020
  8224: s_cmp_eq_u32 s1, 0
  8228: s_cbranch_scc1 0x12e8                                ; -> L_cdcc
  822c: v_rcp_f32_e32 v30, v12
  8230: v_cmp_lg_f32_e32 vcc_lo, 0, v12
  8234: v_sub_f32_e32 v34, v15, v16
  8238: v_cmp_lt_f32_e64 s1, 0, v32
  8240: v_subrev_f32_e32 v29, s48, v26
  8244: v_subrev_f32_e32 v28, s49, v27
  8248: s_and_b32 s2, s96, 32
  824c: s_cmp_eq_u32 s2, 0
  8250: v_cndmask_b32_e32 v35, 0, v30, vcc_lo
  8254: v_mul_legacy_f32_e32 v30, v34, v35
  8258: v_mov_b32_e32 v35, 1.0
  825c: v_max_f32_e32 v39, 0x38d1b717, v30                   ; 0x38d1b717=0.0001f
  8264: v_mov_b32_e32 v30, 0
  8268: v_mov_b32_e32 v36, v35
  826c: v_mov_b32_e32 v34, v35
  8270: v_mov_b32_e32 v38, v30
  8274: v_mov_b32_e32 v37, v30
  8278: s_cbranch_scc1 0x87e                                 ; -> L_a474
  827c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  8284: v_mul_legacy_f32_e32 v35, v27, v27
  8288: v_mov_b32_e32 v42, 0
  828c: s_and_b32 s2, s0, s1
  8290: v_fmac_f32_e32 v35, v26, v26
  8294: v_mov_b32_e32 v37, v42
  8298: v_mov_b32_e32 v44, v42
  829c: v_fmac_f32_e32 v35, v25, v25
  82a0: v_sqrt_f32_e32 v30, v35
  82a4: s_waitcnt lgkmcnt(0)
  82a8: s_buffer_load_dwordx4 s[8:11], s[8:11], 0xb70
  82b0: s_waitcnt lgkmcnt(0)
  82b4: v_fma_f32 v34, v30, s10, s11 clamp
  82bc: v_fma_f32 v35, v18, s8, s9 clamp
  82c4: v_mul_legacy_f32_e32 v34, v34, v35
  82c8: v_mov_b32_e32 v35, 1.0
  82cc: v_cmp_eq_f32_e32 vcc_lo, 0, v34
  82d0: v_mov_b32_e32 v43, v35
  82d4: v_mov_b32_e32 v38, v35
  82d8: s_or_b32 s2, s2, vcc_lo
  82dc: s_xor_b32 s2, s2, -1
  82e0: s_and_saveexec_b32 s81, s2
  82e4: s_cbranch_execz 0x7d7                                ; -> L_a244
  82e8: s_andn2_b32 vcc_lo, exec_lo, s0
  82ec: s_cbranch_vccnz 8                                    ; -> L_8310
  82f0: v_mov_b32_e32 v37, v18
  82f4: v_fma_f32 v46, v39, v12, v25
  82fc: v_fma_f32 v48, v39, v13, v27
  8304: v_fma_f32 v47, v39, v14, v26
  830c: s_branch 6                                           ; -> L_8328
L_8310:
  8310: v_mov_b32_e32 v47, v26
  8314: v_mov_b32_e32 v48, v27
  8318: v_mov_b32_e32 v46, v25
  831c: v_cndmask_b32_e64 v37, v18, v39, s1
  8324: s_nop 0
L_8328:
  8328: s_load_dwordx4 s[12:15], s[4:5], 0x280
  8330: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  8338: v_mul_legacy_f32_e32 v36, v13, v13
  833c: v_mov_b32_e32 v35, -1.0
  8340: v_fmac_f32_e32 v36, v14, v14
  8344: v_mov_b32_e32 v38, v35
  8348: v_fmac_f32_e32 v36, v12, v12
  834c: v_mul_legacy_f32_e32 v45, 4.0, v36
  8350: v_cmp_eq_f32_e64 s2, 0, v36
  8358: s_waitcnt lgkmcnt(0)
  835c: s_buffer_load_dwordx2 s[78:79], s[12:15], 0x258
  8364: s_buffer_load_dwordx4 s[32:35], s[8:11], 0x3e0
  836c: s_buffer_load_dwordx2 s[76:77], s[8:11], 0x918
  8374: s_waitcnt lgkmcnt(0)
  8378: v_subrev_f32_e32 v40, s79, v28
  837c: v_subrev_f32_e32 v41, s78, v29
  8380: v_add_f32_e32 v42, s76, v16
  8384: v_add_f32_e64 v44, s32, s76
  838c: v_mul_legacy_f32_e32 v43, v40, v40
  8390: v_mul_legacy_f32_e32 v40, v40, v13
  8394: v_fmac_f32_e32 v43, v41, v41
  8398: v_fmac_f32_e32 v40, v41, v14
  839c: v_fmac_f32_e32 v43, v42, v42
  83a0: v_fmac_f32_e64 v40, v42, v12 mul:2
  83a8: v_sqrt_f32_e32 v41, v43
  83ac: v_fmac_f32_e64 v43, -v44, v44
  83b4: v_mul_legacy_f32_e32 v42, v45, v43
  83b8: v_subrev_f32_e32 v41, s76, v41
  83bc: v_fma_f32 v42, v40, v40, -v42
  83c4: v_subrev_f32_e32 v41, s32, v41
  83c8: v_cmp_gt_f32_e32 vcc_lo, 0, v42
  83cc: v_mul_legacy_f32_e64 v41, v41, s34 clamp
  83d4: s_or_b32 s3, s2, vcc_lo
  83d8: s_xor_b32 s3, s3, -1
  83dc: s_and_saveexec_b32 s3, s3
  83e0: v_sqrt_f32_e32 v35, v42
  83e4: v_add_f32_e32 v38, v36, v36
  83e8: v_rcp_f32_e32 v42, v38
  83ec: v_sub_f32_e64 v43, -v40, v35
  83f4: v_sub_f32_e32 v35, v35, v40
  83f8: v_mul_legacy_f32_e32 v38, v43, v42
  83fc: v_mul_legacy_f32_e32 v35, v35, v42
  8400: s_mov_b32 exec_lo, s3
  8404: v_cmp_ge_f32_e32 vcc_lo, 0, v41
  8408: v_cmp_lt_f32_e64 s3, 0, v41
  8410: s_and_b32 vcc_lo, exec_lo, vcc_lo
  8414: s_cbranch_vccnz 7                                    ; -> L_8434
  8418: v_min_f32_e32 v35, v38, v35
  841c: v_add_f32_e64 v38, s77, s77
  8424: v_cmp_gt_f32_e32 vcc_lo, 0, v35
  8428: v_cndmask_b32_e32 v38, v35, v38, vcc_lo
  842c: v_mov_b32_e32 v35, 0
  8430: s_branch 3                                           ; -> L_8440
L_8434:
  8434: v_max_f32_e32 v35, v38, v35
  8438: v_add_f32_e64 v38, s77, s77
L_8440:
  8440: v_cndmask_b32_e64 v43, v35, v37, s3
  8448: v_min_f32_e32 v38, v38, v37
  844c: v_mov_b32_e32 v42, 0
  8450: v_mov_b32_e32 v35, 1.0
  8454: s_mov_b32 s77, exec_lo
  8458: v_min_f32_e32 v41, v43, v37
  845c: v_cndmask_b32_e64 v40, 0, v38, s3
  8464: v_mov_b32_e32 v44, v42
  8468: v_mov_b32_e32 v38, v35
  846c: v_mov_b32_e32 v43, v35
  8470: v_mov_b32_e32 v37, v42
  8474: v_cmpx_lt_f32_e32 v40, v41
  8478: s_cbranch_execz 0x770                                ; -> L_a23c
  847c: v_subrev_f32_e32 v37, s49, v48
  8480: v_subrev_f32_e32 v38, s48, v47
  8484: v_subrev_f32_e32 v35, s50, v46
  8488: v_add_f32_e64 v48, s33, s76
  8490: v_subrev_f32_e32 v42, s79, v37
  8494: v_subrev_f32_e32 v43, s78, v38
  8498: v_add_f32_e32 v47, s76, v35
  849c: v_mul_legacy_f32_e32 v46, v42, v42
  84a0: v_mul_legacy_f32_e32 v44, v42, v13
  84a4: v_fmac_f32_e32 v46, v43, v43
  84a8: v_fmac_f32_e32 v44, v43, v14
  84ac: v_fmac_f32_e32 v46, v47, v47
  84b0: v_fmac_f32_e64 v44, v47, v12 mul:2
  84b8: v_fmac_f32_e64 v46, -v48, v48
  84c0: v_mul_legacy_f32_e32 v42, v45, v46
  84c4: v_fma_f32 v46, v44, v44, -v42
  84cc: v_mov_b32_e32 v42, -1.0
  84d0: v_cmp_gt_f32_e32 vcc_lo, 0, v46
  84d4: v_mov_b32_e32 v43, v42
  84d8: s_or_b32 s3, s2, vcc_lo
  84dc: s_xor_b32 s3, s3, -1
  84e0: s_and_saveexec_b32 s3, s3
  84e4: v_sqrt_f32_e32 v42, v46
  84e8: v_add_f32_e32 v43, v36, v36
  84ec: v_rcp_f32_e32 v46, v43
  84f0: v_sub_f32_e64 v43, -v44, v42
  84f8: v_sub_f32_e32 v47, v42, v44
  84fc: v_mul_legacy_f32_e32 v43, v43, v46
  8500: v_mul_legacy_f32_e32 v42, v47, v46
  8504: s_mov_b32 exec_lo, s3
  8508: s_load_dwordx4 s[8:11], s[4:5], 0xb80
  8510: v_mov_b32_e32 v44, -1.0
  8514: v_mov_b32_e32 v46, v44
  8518: s_waitcnt lgkmcnt(0)
  851c: s_buffer_load_dwordx4 s[8:11], s[8:11], 32
  8524: s_waitcnt lgkmcnt(0)
  8528: v_fma_f32 v48, 0x3a83126f, v37, -s10                 ; 0x3a83126f=0.001f
  8534: v_fma_f32 v50, 0x3a83126f, v35, -s11                 ; 0x3a83126f=0.001f
  8540: v_fma_f32 v49, 0x3a83126f, v38, -s9                  ; 0x3a83126f=0.001f
  854c: v_mul_legacy_f32_e32 v47, v48, v13
  8550: v_mul_legacy_f32_e32 v48, v48, v48
  8554: v_add_f32_e32 v50, s8, v50
  8558: v_fmac_f32_e32 v47, v49, v14
  855c: v_fmac_f32_e32 v48, v49, v49
  8560: v_fmac_f32_e64 v47, v50, v12 mul:2
  8568: v_fmac_f32_e32 v48, v50, v50
  856c: v_fmac_f32_e64 v48, -s8, s8
  8574: v_mul_legacy_f32_e32 v45, v45, v48
  8578: v_fma_f32 v45, v47, v47, -v45
  8580: v_cmp_gt_f32_e32 vcc_lo, 0, v45
  8584: s_or_b32 s2, s2, vcc_lo
  8588: s_xor_b32 s2, s2, -1
  858c: s_and_saveexec_b32 s2, s2
  8590: v_sqrt_f32_e32 v44, v45
  8594: v_add_f32_e32 v45, v36, v36
  8598: v_rcp_f32_e32 v45, v45
  859c: v_sub_f32_e64 v46, -v47, v44
  85a4: v_sub_f32_e32 v44, v44, v47
  85a8: v_mul_legacy_f32_e32 v46, v46, v45
  85ac: v_mul_legacy_f32_e32 v44, v44, v45
  85b0: s_mov_b32 exec_lo, s2
  85b4: v_mul_legacy_f32_e32 v47, 0x447a0000, v46            ; 0x447a0000=1000f
  85bc: v_mul_legacy_f32_e32 v44, 0x447a0000, v44            ; 0x447a0000=1000f
  85c4: v_cmp_lt_f32_e32 vcc_lo, 0, v47
  85c8: v_cmp_lt_f32_e64 s2, 0, v44
  85d0: s_and_b32 s2, vcc_lo, s2
  85d4: s_and_saveexec_b32 s2, s2
  85d8: s_cbranch_execz 14                                   ; -> L_8614
  85dc: s_load_dwordx4 s[8:11], s[72:73], 0xe0
  85e4: s_mov_b32 s3, exec_lo
  85e8: s_waitcnt lgkmcnt(0)
  85ec: s_buffer_load_dword s8, s[8:11], 56
  85f4: s_waitcnt lgkmcnt(0)
  85f8: v_cmpx_lt_f32_e32 s8, v41
  85fc: v_min3_f32 v44, v41, v47, v44
  8604: v_mov_b32_e32 v45, 0
  8608: s_andn2_b32 exec_lo, s3, exec_lo
  860c: v_mov_b32_e32 v45, 1
  8610: s_mov_b32 exec_lo, s3
L_8614:
  8614: s_andn2_b32 exec_lo, s2, exec_lo
  8618: v_mov_b32_e32 v45, 1
  861c: s_mov_b32 exec_lo, s2
  8620: s_mov_b32 s3, exec_lo
  8624: v_cmpx_ne_u32_e32 0, v45
  8628: v_max_f32_e32 v44, v43, v42
  862c: v_cmp_lt_f32_e64 s2, 0, v42
  8634: v_cmp_lt_f32_e32 vcc_lo, 0, v43
  8638: v_min_f32_e32 v42, v41, v44
  863c: s_or_b32 vcc_lo, vcc_lo, s2
  8640: v_cndmask_b32_e32 v44, 0, v42, vcc_lo
  8644: s_mov_b32 exec_lo, s3
  8648: s_load_dwordx4 s[12:15], s[4:5], 0xb80
  8650: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  8658: v_rsq_f32_e32 v36, v36
  865c: s_waitcnt lgkmcnt(0)
  8660: s_buffer_load_dwordx4 s[8:11], s[16:19], 0x490
  8668: s_buffer_load_dword s2, s[16:19], 0x808
  8670: s_buffer_load_dwordx4 s[40:43], s[12:15], 0xb4
  8678: s_buffer_load_dwordx4 s[36:39], s[12:15], 0xe0
  8680: s_waitcnt lgkmcnt(0)
  8684: v_min_f32_e32 v42, s2, v44
  8688: s_mov_b32 s2, exec_lo
  868c: v_sub_f32_e32 v43, v42, v40
  8690: v_mul_legacy_f32_e32 v44, 0x3ba3d70a, v43            ; 0x3ba3d70a=0.005f
  8698: v_rndne_f32_e32 v44, v44
  869c: v_max_f32_e32 v44, 1.0, v44
  86a0: v_rcp_f32_e32 v44, v44
  86a4: v_mul_legacy_f32_e32 v44, v43, v44
  86a8: v_max_f32_e32 v43, 0x3c23d70a, v43                   ; 0x3c23d70a=0.01f
  86b0: v_max_f32_e32 v44, 0x358637bd, v44                   ; 0x358637bd=1e-06f
  86b8: v_min_f32_e32 v43, v44, v43
  86bc: v_fma_f32 v44, 0.5, v43, v40
  86c4: v_min_f32_e32 v44, v44, v42
  86c8: v_fma_f32 v63, v44, v13, v37
  86d0: v_fma_f32 v62, v44, v14, v38
  86d8: v_fma_f32 v45, v44, v12, v35
  86e0: v_subrev_f32_e32 v46, s79, v63
  86e4: v_subrev_f32_e32 v44, s78, v62
  86e8: v_add_f32_e32 v48, s76, v45
  86ec: v_mul_legacy_f32_e32 v47, v46, v46
  86f0: v_mul_legacy_f32_e32 v46, v36, v13
  86f4: v_fmac_f32_e32 v47, v44, v44
  86f8: v_mul_legacy_f32_e32 v44, v36, v14
  86fc: v_mul_legacy_f32_e32 v49, s9, v46
  8700: v_mul_legacy_f32_e32 v36, v36, v12
  8704: v_mul_legacy_f32_e64 v46, s36, v40 clamp
  870c: v_fmac_f32_e32 v47, v48, v48
  8710: v_fmac_f32_e32 v49, s8, v44
  8714: v_sqrt_f32_e32 v44, v47
  8718: v_fmac_f32_e32 v49, s10, v36
  871c: v_sub_f32_e32 v36, s41, v46
  8720: v_mul_legacy_f32_e32 v47, s42, v36
  8724: v_med3_f32 v36, v49, -1.0, 1.0
  872c: v_subrev_f32_e32 v50, s76, v44
  8730: v_cmpx_gt_f32_e32 s41, v46
  8734: v_add_f32_e32 v47, v47, v46
  8738: v_mul_legacy_f32_e32 v46, s41, v46
  873c: v_rcp_f32_e32 v47, v47
  8740: v_mul_legacy_f32_e32 v47, v46, v47
  8744: s_andn2_b32 exec_lo, s2, exec_lo
  8748: v_sub_f32_e32 v48, 0x3f800008, v46                   ; 0x3f800008=1.000001f
  8750: v_add_f32_e32 v46, -1.0, v46
  8754: v_sub_f32_e32 v47, v48, v47
  8758: v_sub_f32_e64 v48, 1.0, s41
  8760: v_rcp_f32_e32 v47, v47
  8764: v_mul_legacy_f32_e32 v46, v46, v48
  8768: v_fma_f32 v47, v46, v47, 1.0
  8770: s_mov_b32 exec_lo, s2
  8774: v_mul_legacy_f32_e64 v46, 0x3983126f, v50 clamp      ; 0x3983126f=0.00025f
  8780: s_load_dwordx4 s[16:19], s[4:5], 0x2e0
  8788: s_load_dwordx8 s[8:15], s[4:5], 0x660
  8790: v_mov_b32_e32 v48, 0x3ec00000                        ; 0x3ec00000=0.375f
  8798: s_mov_b32 s23, 0
  879c: v_log_f32_e64 v46, v46 div:2
  87a4: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  87ac: s_mov_b32 s21, 0xc00000
  87b4: s_movk_i32 s20, 0x92
  87b8: v_mov_b32_e32 v49, 0x3e000000                        ; 0x3e000000=0.125f
  87c0: v_fma_f32 v44, v44, s37, s38 clamp
  87c8: v_max_f32_e64 v47, v47, v47 clamp
  87d0: v_mov_b32_e32 v64, 0
  87d4: s_mov_b32 s24, exec_lo
  87d8: v_exp_f32_e32 v46, v46
  87dc: v_mov_b32_e32 v57, v64
  87e0: v_mov_b32_e32 v59, v64
  87e4: v_mov_b32_e32 v60, v64
  87e8: s_waitcnt lgkmcnt(0)
  87ec: s_buffer_load_dword s33, s[16:19], 0x6dc
  87f4: s_waitcnt vmcnt(0)
  87f8: image_sample_lz v[53:55], [v46,v48], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  8804: v_mov_b32_e32 v48, 0x3f200000                        ; 0x3f200000=0.625f
  880c: image_sample_lz v[66:68], [v46,v49], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  8818: image_sample_lz v[69:71], [v46,v48], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  8824: v_nop
  8828: s_load_dwordx4 s[8:11], s[4:5], 0xb80
  8830: s_load_dwordx4 s[12:15], s[4:5], 0xbc0
  8838: v_add_f32_e64 v46, s40, -1.0
  8840: v_fma_f32 v47, v46, v47, 1.0
  8848: s_waitcnt lgkmcnt(0)
  884c: s_buffer_load_dwordx2 s[2:3], s[12:15], 0x480
  8854: s_buffer_load_dwordx2 s[84:85], s[8:11], 0xc0
  885c: s_waitcnt lgkmcnt(0)
  8860: v_writelane_b32 v112, s2, 6
  8868: v_sub_f32_e64 v49, s85, s84
  8870: v_writelane_b32 v112, s3, 7
  8878: v_fma_f32 v44, v49, v44, s84
  8880: v_mul_legacy_f32_e32 v58, v44, v47
  8884: s_waitcnt vmcnt(2)
  8888: v_mul_legacy_f32_e32 v51, v55, v58
  888c: v_mul_legacy_f32_e32 v52, v54, v58
  8890: v_mul_legacy_f32_e32 v53, v53, v58
  8894: v_mov_b32_e32 v54, 1.0
  8898: s_waitcnt vmcnt(1)
  889c: v_mul_legacy_f32_e32 v55, v68, v58
  88a0: v_mul_legacy_f32_e32 v56, v67, v58
  88a4: s_waitcnt vmcnt(0)
  88a8: v_mul_legacy_f32_e32 v47, v71, v58
  88ac: v_max3_f32 v65, v53, v52, v51
  88b4: v_mul_legacy_f32_e32 v48, v70, v58
  88b8: v_mul_legacy_f32_e32 v44, v69, v58
  88bc: v_mul_legacy_f32_e32 v58, v66, v58
  88c0: v_mul_legacy_f32_e32 v61, s2, v65
  88c4: v_cmpx_gt_f32_e32 s33, v45
  88c8: s_cbranch_execz 66                                   ; -> L_89d4
  88cc: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  88d4: s_mov_b32 s23, 0
  88d8: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  88e0: v_mov_b32_e32 v64, 0
  88e4: v_mov_b32_e32 v59, v64
  88e8: v_mov_b32_e32 v60, v64
  88ec: s_waitcnt lgkmcnt(0)
  88f0: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x210
  88f8: s_buffer_load_dwordx2 s[20:21], s[16:19], 0x220
  8900: s_load_dwordx8 s[8:15], s[4:5], 0x5c0
  8908: s_waitcnt lgkmcnt(0)
  890c: v_sub_f32_e64 v54, 1.0, s21
  8914: v_fma_f32 v57, s2, v62, s20
  891c: s_mov_b32 s21, 0xc00000
  8924: s_movk_i32 s20, 0x1b6
  8928: v_fmac_f32_e64 v54, -s3, v63
  8930: s_buffer_load_dword s3, s[16:19], 0xa7c
  8938: s_buffer_load_dword s2, s[16:19], 0xb30
  8940: image_sample_lz v[66:68], [v57,v54], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  894c: s_waitcnt lgkmcnt(0)
  8950: v_add_f32_e64 v54, 0x33d6bf95, s3                    ; 0x33d6bf95=1e-07f
  895c: v_rcp_f32_e32 v54, v54
  8960: s_waitcnt vmcnt(0)
  8964: v_sub_f32_e32 v57, v66, v45
  8968: v_mul_legacy_f32_e64 v54, v57, v54 clamp
  8970: v_subrev_f32_e32 v57, s2, v67
  8974: s_mov_b32 s2, exec_lo
  8978: v_mul_legacy_f32_e32 v66, v54, v68
  897c: v_cmp_lt_f32_e32 vcc_lo, v45, v57
  8980: v_mov_b32_e32 v57, v64
  8984: v_cndmask_b32_e64 v54, 1.0, 0, vcc_lo
  898c: v_cmpx_lt_f32_e32 0, v66
  8990: s_cbranch_execz 16                                   ; -> L_89d4
  8994: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  899c: s_waitcnt lgkmcnt(0)
  89a0: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  89a8: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  89b0: s_waitcnt lgkmcnt(0)
  89b4: v_mul_legacy_f32_e32 v57, s12, v66
  89b8: v_mul_legacy_f32_e32 v59, s13, v66
  89bc: v_mul_legacy_f32_e32 v60, s14, v66
  89c0: v_fmac_f32_e32 v44, s8, v66
  89c4: v_fmac_f32_e32 v48, s9, v66
  89c8: v_fmac_f32_e32 v47, s10, v66
  89cc: v_max3_f32 v64, v57, v59, v60
L_89d4:
  89d4: s_mov_b32 exec_lo, s24
  89d8: s_load_dwordx4 s[24:27], s[4:5], 0xbc0
  89e0: v_rcp_f32_e32 v66, s32
  89e4: s_mov_b32 s28, 0
  89e8: s_mov_b32 s29, 0xc00000
  89f0: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  89f8: s_mov_b32 s31, 0
  89fc: s_mov_b32 s2, exec_lo
  8a00: v_mad_legacy_f32 v66, -v50, v66, 1.0 clamp
  8a08: s_waitcnt lgkmcnt(0)
  8a0c: s_buffer_load_dwordx4 s[44:47], s[24:27], 0x320
  8a14: s_buffer_load_dwordx2 s[86:87], s[24:27], 0x848
  8a1c: s_buffer_load_dword s35, s[24:27], 0x3f0
  8a24: s_load_dwordx8 s[16:23], s[4:5], 0x640
  8a2c: s_buffer_load_dwordx8 s[8:15], s[24:27], 0x420
  8a34: s_buffer_load_dwordx4 s[60:63], s[24:27], 0x380
  8a3c: s_waitcnt lgkmcnt(0)
  8a40: v_fma_f32 v67, s86, v66, v62
  8a48: v_fma_f32 v66, s87, v66, v63
  8a50: v_subrev_f32_e32 v68, s12, v50
  8a54: v_fma_f32 v67, v67, s35, 0.5
  8a5c: v_fma_f32 v66, v66, s35, 0.5
  8a64: v_mad_legacy_f32 v68, -v68, s13, 1.0 clamp
  8a6c: image_sample_lz v66, [v67,v66], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  8a78: v_subrev_f32_e32 v67, s8, v50
  8a7c: v_mad_legacy_f32 v67, -v67, s9, 1.0 clamp
  8a84: v_mul_legacy_f32_e32 v69, v67, v67
  8a88: v_mul_legacy_f32_e32 v67, v69, v67
  8a8c: v_mul_legacy_f32_e32 v69, v68, v68
  8a90: v_mul_legacy_f32_e32 v67, s10, v67
  8a94: v_mul_legacy_f32_e32 v68, v69, v68
  8a98: v_fmac_f32_e32 v67, s14, v68
  8a9c: v_mul_legacy_f32_e32 v68, s44, v67
  8aa0: v_mul_legacy_f32_e32 v69, s45, v67
  8aa4: v_mul_legacy_f32_e32 v70, s46, v67
  8aa8: v_fmac_f32_e32 v57, s44, v67
  8aac: v_fmac_f32_e32 v59, s45, v67
  8ab0: v_fmac_f32_e32 v60, s46, v67
  8ab4: v_fmac_f32_e32 v44, s60, v67
  8ab8: v_max3_f32 v68, v68, v69, v70
  8ac0: v_fmac_f32_e32 v48, s61, v67
  8ac4: v_fmac_f32_e32 v47, s62, v67
  8ac8: v_mov_b32_e32 v67, 0
  8acc: v_add_f32_e32 v68, v68, v64
  8ad0: s_waitcnt vmcnt(0)
  8ad4: v_cmpx_lg_f32_e32 0, v66
  8ad8: s_cbranch_execz 20                                   ; -> L_8b2c
  8adc: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  8ae4: v_subrev_f32_e32 v50, s32, v50
  8ae8: v_mul_legacy_f32_e64 v50, v50, s34 clamp
  8af0: s_waitcnt lgkmcnt(0)
  8af4: s_buffer_load_dword s12, s[8:11], 0x83c
  8afc: s_buffer_load_dword s3, s[8:11], 0xa9c
  8b04: s_waitcnt lgkmcnt(0)
  8b08: v_add_f32_e64 v64, 0xbd4ccccd, s12                   ; 0xbd4ccccd=-0.05f
  8b14: v_sub_f32_e32 v50, v50, v64
  8b18: v_mad_legacy_f32 v50, 0x41a00000, -v50, 1.0 clamp    ; 0x41a00000=20f
  8b24: v_mul_legacy_f32_e32 v50, v50, v66
  8b28: v_mul_legacy_f32_e32 v67, s3, v50
L_8b2c:
  8b2c: s_mov_b32 exec_lo, s2
  8b30: s_load_dwordx4 s[12:15], s[4:5], 0xba0
  8b38: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  8b40: v_add_f32_e32 v62, s48, v62
  8b44: v_add_f32_e32 v63, s49, v63
  8b48: v_add_f32_e32 v64, s50, v45
  8b4c: s_waitcnt lgkmcnt(0)
  8b50: s_buffer_load_dwordx2 s[2:3], s[12:15], 0x5a20
  8b58: s_buffer_load_dwordx4 s[56:59], s[8:11], 0x340
  8b60: s_buffer_load_dwordx4 s[64:67], s[8:11], 0x3a0
  8b68: s_waitcnt lgkmcnt(0)
  8b6c: v_mul_legacy_f32_e64 v50, s3, 0.5
  8b74: v_mul_legacy_f32_e32 v69, s58, v67
  8b78: v_mul_legacy_f32_e32 v70, s57, v67
  8b7c: v_mul_legacy_f32_e32 v71, s56, v67
  8b80: v_writelane_b32 v112, s2, 8
  8b88: v_rcp_f32_e32 v66, v50
  8b8c: v_fmac_f32_e32 v47, s66, v67
  8b90: v_fmac_f32_e32 v48, s65, v67
  8b94: v_max3_f32 v69, v71, v70, v69
  8b9c: v_writelane_b32 v112, s3, 9
  8ba4: v_fmac_f32_e32 v44, s64, v67
  8ba8: v_fmac_f32_e32 v60, s58, v67
  8bac: v_fmac_f32_e32 v59, s57, v67
  8bb0: v_add_f32_e32 v72, v68, v69
  8bb4: s_mov_b32 null, 0
  8bb8: v_readlane_b32 s8, v112, 6
  8bc0: v_mul_legacy_f32_e32 v70, v63, v66
  8bc4: v_mul_legacy_f32_e32 v71, v62, v66
  8bc8: v_mul_legacy_f32_e32 v66, v64, v66
  8bcc: v_readlane_b32 s9, v112, 7
  8bd4: v_add_f32_e32 v65, v72, v65
  8bd8: v_fma_f32 v69, v70, 0.5, 0.5 clamp
  8be0: v_fma_f32 v68, v71, 0.5, 0.5 clamp
  8be8: v_fma_f32 v70, v66, 0.5, 0.5 clamp
  8bf0: v_fmac_f32_e32 v57, s56, v67
  8bf4: v_mov_b32_e32 v66, 0
  8bf8: v_cmp_lt_f32_e32 vcc_lo, 0, v69
  8bfc: v_cmp_lt_f32_e64 s2, 0, v68
  8c04: v_cmp_lt_f32_e64 s3, 0, v70
  8c0c: v_fmac_f32_e32 v61, s9, v72
  8c10: v_mov_b32_e32 v67, v65
  8c14: s_and_b32 s2, s2, vcc_lo
  8c18: s_and_b32 s2, s2, s3
  8c1c: s_and_saveexec_b32 s39, s2
  8c20: s_cbranch_execz 0xf8                                 ; -> L_9004
  8c24: v_cmp_gt_f32_e32 vcc_lo, 1.0, v68
  8c28: v_cmp_gt_f32_e64 s3, 1.0, v69
  8c30: v_cmp_gt_f32_e64 s2, 1.0, v70
  8c38: v_mov_b32_e32 v66, 0
  8c3c: v_mov_b32_e32 v67, v65
  8c40: s_and_b32 s3, vcc_lo, s3
  8c44: s_and_b32 s2, s3, s2
  8c48: s_and_saveexec_b32 s2, s2
  8c4c: s_cbranch_execz 0xed                                 ; -> L_9004
  8c50: v_readlane_b32 s8, v112, 8
  8c58: s_mov_b32 s59, 0
  8c5c: v_readlane_b32 s9, v112, 9
  8c64: v_mul_legacy_f32_e32 v66, s8, v68
  8c68: v_mul_legacy_f32_e32 v67, s8, v69
  8c6c: v_mul_legacy_f32_e32 v68, s8, v70
  8c70: v_add_f32_e64 v69, s8, -1.0
  8c78: v_cvt_u32_f32_e32 v66, v66
  8c7c: v_cvt_u32_f32_e32 v67, v67
  8c80: v_cvt_u32_f32_e32 v68, v68
  8c84: v_cvt_f32_u32_e32 v66, v66
  8c88: v_cvt_f32_u32_e32 v67, v67
  8c8c: v_cvt_f32_u32_e32 v68, v68
  8c90: v_min_f32_e32 v66, v69, v66
  8c94: v_min_f32_e32 v67, v69, v67
  8c98: v_min_f32_e64 v70, v69, v68 mul:2
  8ca0: v_cvt_u32_f32_e32 v68, v66
  8ca4: v_cvt_u32_f32_e32 v69, v67
  8ca8: v_cvt_u32_f32_e32 v70, v70
  8cac: v_mov_b32_e32 v66, 0
  8cb0: v_mov_b32_e32 v67, v65
  8cb4: s_nop 0
L_8cb8:
  8cb8: s_load_dwordx8 s[8:15], s[4:5], 0x7e0
  8cc0: v_add_nc_u32_e32 v71, s59, v70
  8cc4: s_waitcnt lgkmcnt(0)
  8cc8: image_load v71, [v68,v69,v71], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  8cd4: s_or_saveexec_b32 s3, -1
  8cd8: v_nop
  8cdc: s_and_b32 s8, s88, s3
  8ce0: s_waitcnt vmcnt(0)
  8ce4: v_cndmask_b32_e64 v2, 0, v71, s8
  8cec: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  8cf4: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  8cfc: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  8d04: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  8d0c: v_permlanex16_b32 v3, v2, 0, 0
  8d14: v_or_b32_e32 v2, v3, v2
  8d18: v_readlane_b32 s8, v2, 0
  8d20: s_mov_b32 exec_lo, s3
  8d24: s_cmp_eq_u32 s8, 0
  8d28: s_cbranch_scc1 0xb3                                  ; -> L_8ff8
  8d2c: s_nop 0
  8d30: v_mov_b32_e32 v72, s8
  8d34: v_max3_f32 v71, 0, 0, 0
  8d3c: s_lshl_b32 s3, s59, 5
  8d40: s_branch 3                                           ; -> L_8d50
  8d44: s_nop 0
L_8d48:
  8d48: v_mov_b32_e32 v72, s8
  8d4c: s_nop 0
L_8d50:
  8d50: v_readfirstlane_b32 s40, v72
  8d54: s_ff1_i32_b32 s8, s40
  8d58: s_add_i32 s47, s8, s3
  8d5c: s_and_b32 s8, s8, 31
  8d60: s_lshl_b32 s43, 1, s8
  8d64: s_lshl_b32 s8, s47, 1
  8d68: s_mul_i32 s47, s47, 9
  8d6c: s_or_b32 s8, s8, 1
  8d70: v_mov_b32_e32 v72, s8
  8d74: s_load_dwordx4 s[8:11], s[4:5], 0x180
  8d7c: s_waitcnt lgkmcnt(0)
  8d80: buffer_load_format_xyz v[72:74], v72, s[8:11], 0 idxen
  8d88: v_nop
  8d8c: s_add_i32 s8, s47, 0x5a8
  8d94: s_lshl_b32 s8, s8, 4
  8d98: s_load_dwordx4 s[68:71], s[4:5], 0xba0
  8da0: s_waitcnt lgkmcnt(0)
  8da4: s_buffer_load_dwordx16 s[8:23], s[68:71], s8
  8dac: s_waitcnt lgkmcnt(0)
  8db0: s_add_i32 s11, s47, 0x5a3
  8db8: s_lshl_b32 s11, s11, 4
  8dbc: s_buffer_load_dwordx8 s[24:31], s[68:71], s11
  8dc4: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  8dcc: s_waitcnt lgkmcnt(0)
  8dd0: v_subrev_f32_e32 v75, s24, v62
  8dd4: v_subrev_f32_e32 v76, s25, v63
  8dd8: v_subrev_f32_e32 v77, s26, v64
  8ddc: v_mul_legacy_f32_e32 v80, s10, v75
  8de0: v_mul_legacy_f32_e32 v79, s9, v75
  8de4: v_mul_legacy_f32_e32 v78, s8, v75
  8de8: v_mov_b32_e32 v75, s22
  8dec: s_bfe_u32 s8, s31, 0x10002
  8df4: v_fmac_f32_e32 v80, s14, v76
  8df8: v_fmac_f32_e32 v79, s13, v76
  8dfc: v_fmac_f32_e32 v78, s12, v76
  8e00: v_cndmask_b32_e32 v75, 0x38d1b717, v75, vcc_lo       ; 0x38d1b717=0.0001f
  8e08: s_cmp_lg_u32 s8, 1
  8e0c: v_fmac_f32_e32 v80, s18, v77
  8e10: v_fmac_f32_e32 v79, s17, v77
  8e14: v_fmac_f32_e32 v78, s16, v77
  8e18: v_fma_f32 v76, s21, v80, 1.0
  8e20: v_fmac_f32_e64 v76, -s22, v79
  8e28: v_mul_legacy_f32_e32 v79, 4.0, v79
  8e2c: v_mul_legacy_f32_e32 v77, v76, v76
  8e30: v_fmac_f32_e32 v77, v79, v75
  8e34: v_add_f32_e32 v75, v75, v75
  8e38: v_sqrt_f32_e32 v77, v77
  8e3c: v_rcp_f32_e32 v75, v75
  8e40: v_sub_f32_e32 v76, v77, v76
  8e44: v_mul_legacy_f32_e32 v75, v76, v75
  8e48: v_fma_f32 v76, v75, s22, 1.0
  8e50: v_fma_f32 v77, v75, s23, 1.0
  8e58: v_rcp_f32_e32 v76, v76
  8e5c: v_mul_legacy_f32_e32 v76, v80, v76
  8e60: v_fmac_f32_e32 v77, s20, v76
  8e64: v_rcp_f32_e32 v77, v77
  8e68: v_mul_legacy_f32_e32 v77, v78, v77
  8e6c: s_cbranch_scc1 14                                    ; -> L_8ea8
  8e70: v_cmp_lt_f32_e64 s8, |v77|, 1.0
  8e78: v_cndmask_b32_e64 v78, 0, 1.0, s8
  8e80: v_cmp_lt_f32_e64 s8, |v75|, 1.0
  8e88: v_cndmask_b32_e64 v77, 0, 1.0, s8
  8e90: v_cmp_lt_f32_e64 s8, |v76|, 1.0
  8e98: v_cndmask_b32_e64 v75, 0, 1.0, s8
  8ea0: s_branch 11                                          ; -> L_8ed0
  8ea4: s_nop 0
L_8ea8:
  8ea8: v_mul_legacy_f32_e32 v75, v75, v75
  8eac: v_fmac_f32_e32 v75, v76, v76
  8eb0: v_fmac_f32_e32 v75, v77, v77
  8eb4: v_sqrt_f32_e32 v75, v75
  8eb8: v_cmp_gt_f32_e32 vcc_lo, 1.0, v75
  8ebc: v_cndmask_b32_e64 v75, 0, 1.0, vcc_lo
  8ec4: v_mov_b32_e32 v77, v75
  8ec8: v_mov_b32_e32 v78, v75
  8ecc: s_nop 0
L_8ed0:
  8ed0: s_addk_i32 s47, 0x5a7
  8ed4: s_buffer_load_dwordx8 s[8:15], s[68:71], s11
  8edc: s_waitcnt lgkmcnt(0)
  8ee0: s_lshl_b32 s8, s47, 4
  8ee4: v_mul_legacy_f32_e32 v76, 0x3b808081, v78            ; 0x3b808081=0.003921569f
  8eec: s_or_b32 s13, s8, 12
  8ef0: s_load_dwordx4 s[8:11], s[4:5], 0xba0
  8ef8: v_mul_legacy_f32_e32 v76, v76, v77
  8efc: v_mul_legacy_f32_e32 v75, v76, v75
  8f00: v_fma_mix_f32 v77, v71, s12, 0 op_sel_hi:[0,1,0]
  8f08: v_fma_mix_f32 v78, v71, s14, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  8f10: s_waitcnt lgkmcnt(0)
  8f14: s_buffer_load_dword s8, s[8:11], s13
  8f1c: s_bfe_u32 s9, s15, 0x20000
  8f24: s_waitcnt lgkmcnt(0)
  8f28: v_cvt_f32_ubyte0_e32 v76, s8
  8f2c: s_bfe_u32 s8, s15, 0x50008
  8f34: v_mul_legacy_f32_e32 v75, v75, v76
  8f38: s_waitcnt vmcnt(0)
  8f3c: v_mul_legacy_f32_e32 v76, v75, v73
  8f40: v_cvt_f32_ubyte0_e32 v73, s8
  8f44: v_mul_legacy_f32_e32 v72, v75, v72
  8f48: v_mul_legacy_f32_e32 v74, v75, v74
  8f4c: s_xor_b32 s8, s43, s40
  8f50: s_cmp_eq_u32 s9, 0
  8f54: s_cbranch_scc1 24                                    ; -> L_8fb8
  8f58: v_sub_f32_e32 v79, 1.0, v75
  8f5c: v_sub_f32_e32 v72, v72, v44
  8f60: v_sub_f32_e32 v76, v76, v48
  8f64: v_sub_f32_e32 v74, v74, v47
  8f68: v_sub_f32_e32 v77, v77, v67
  8f6c: v_sub_f32_e32 v78, v78, v61
  8f70: v_mul_legacy_f32_e32 v53, v79, v53
  8f74: v_mul_legacy_f32_e32 v52, v79, v52
  8f78: v_mul_legacy_f32_e32 v51, v79, v51
  8f7c: v_sub_f32_e32 v79, v71, v65
  8f80: v_fmac_f32_e64 v57, -v75, v57
  8f88: v_fmac_f32_e64 v59, -v75, v59
  8f90: v_fmac_f32_e64 v60, -v75, v60
  8f98: v_mul_legacy_f32_e32 v72, v72, v75
  8f9c: v_mul_legacy_f32_e32 v76, v76, v75
  8fa0: v_mul_legacy_f32_e32 v74, v74, v75
  8fa4: v_mul_legacy_f32_e32 v77, v77, v75
  8fa8: v_mul_legacy_f32_e32 v78, v78, v75
  8fac: v_mul_legacy_f32_e32 v79, v79, v75
  8fb0: s_branch 3                                           ; -> L_8fc0
  8fb4: s_nop 0
L_8fb8:
  8fb8: v_mov_b32_e32 v79, v71
  8fbc: s_nop 0
L_8fc0:
  8fc0: v_add_f32_e32 v80, -1.0, v66
  8fc4: v_sub_f32_e32 v81, 1.0, v66
  8fc8: v_add_f32_e32 v67, v67, v77
  8fcc: v_add_f32_e32 v61, v61, v78
  8fd0: v_add_f32_e32 v47, v47, v74
  8fd4: v_mul_legacy_f32_e32 v80, 0x3d042108, v80            ; 0x3d042108=0.03225806f
  8fdc: v_add_f32_e32 v48, v48, v76
  8fe0: v_add_f32_e32 v44, v44, v72
  8fe4: v_add_f32_e32 v65, v79, v65
  8fe8: s_cmp_eq_u32 s40, s43
  8fec: v_fmac_f32_e32 v81, v80, v73
  8ff0: v_fmac_f32_e32 v66, v81, v75
  8ff4: s_cbranch_scc0 -172                                  ; -> L_8d48
L_8ff8:
  8ff8: s_add_i32 s59, s59, 1
  8ffc: s_cmp_eq_u32 s59, 2
  9000: s_cbranch_scc0 -211                                  ; -> L_8cb8
L_9004:
  9004: s_mov_b32 exec_lo, s39
  9008: v_cmp_lt_f32_e32 vcc_lo, 0, v65
  900c: v_rcp_f32_e32 v65, v65
  9010: s_mov_b32 s28, exec_lo
  9014: v_mul_legacy_f32_e32 v68, v65, v61
  9018: v_mul_legacy_f32_e32 v67, v65, v67
  901c: v_cndmask_b32_e32 v65, v61, v68, vcc_lo
  9020: v_cndmask_b32_e32 v61, 1.0, v67, vcc_lo
  9024: v_mov_b32_e32 v67, 0
  9028: v_mov_b32_e32 v68, v67
  902c: v_mov_b32_e32 v69, v67
  9030: v_cmpx_eq_f32_e32 0, v66
  9034: s_cbranch_execz 0x10b                                ; -> L_9464
  9038: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  9040: s_waitcnt lgkmcnt(0)
  9044: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  904c: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  9054: s_waitcnt lgkmcnt(0)
  9058: v_mul_legacy_f32_e32 v66, s8, v62
  905c: v_mul_legacy_f32_e32 v67, s12, v62
  9060: v_mul_legacy_f32_e32 v68, s16, v62
  9064: v_fmac_f32_e32 v66, s9, v63
  9068: v_fmac_f32_e32 v67, s13, v63
  906c: v_fmac_f32_e32 v68, s17, v63
  9070: v_fmac_f32_e32 v66, s10, v64
  9074: v_fmac_f32_e32 v67, s14, v64
  9078: v_fmac_f32_e32 v68, s18, v64
  907c: v_add_f32_e32 v66, s11, v66
  9080: v_add_f32_e32 v67, s15, v67
  9084: v_add_f32_e32 v64, s19, v68
  9088: v_fma_f32 v69, v66, 2.0, -1.0
  9090: v_fma_f32 v70, v67, 2.0, -1.0
  9098: v_cmp_gt_f32_e64 s2, |v69|, 1.0
  90a0: v_cmp_gt_f32_e64 s3, |v70|, 1.0
  90a8: v_and_b32_e32 v69, 0x7fffffff, v69
  90b0: v_and_b32_e32 v68, 0x7fffffff, v70
  90b8: s_or_b32 s2, s2, s3
  90bc: s_and_saveexec_b32 s2, s2
  90c0: v_mov_b32_e32 v70, 0
  90c4: v_mov_b32_e32 v66, 1.0
  90c8: v_mov_b32_e32 v71, v70
  90cc: v_mov_b32_e32 v72, v70
  90d0: s_andn2_b32 exec_lo, s2, exec_lo
  90d4: s_cbranch_execz 19                                   ; -> L_9124
  90d8: s_load_dwordx8 s[8:15], s[4:5], 0x860
  90e0: v_mov_b32_e32 v70, 1.0
  90e4: s_movk_i32 s16, 0x92
  90e8: s_mov_b32 s17, 0xc00000
  90f0: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  90f8: s_mov_b32 s19, 0
  90fc: s_waitcnt lgkmcnt(0)
  9100: image_sample_l v[70:72], [v66,v67,v70], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  910c: v_max_f32_e32 v66, v69, v68
  9110: v_add_f32_e32 v66, 0xbf666666, v66                   ; 0xbf666666=-0.9f
  9118: v_mul_legacy_f32_e64 v66, 0x41200000, v66 clamp      ; 0x41200000=10f
L_9124:
  9124: s_mov_b32 exec_lo, s2
  9128: s_load_dwordx4 s[20:23], s[4:5], 0xbc0
  9130: s_waitcnt vmcnt(0)
  9134: v_fma_f32 v64, v71, v64, -v70
  913c: s_load_dwordx8 s[8:15], s[4:5], 0xa60
  9144: s_movk_i32 s24, 0x92
  9148: s_mov_b32 s25, 0xc00000
  9150: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  9158: v_max_f32_e32 v64, 0, v64
  915c: s_mov_b32 s27, 0
  9160: v_mov_b32_e32 v71, 0
  9164: v_min_f32_e32 v64, v72, v64
  9168: v_mul_legacy_f32_e32 v64, 0xbfb8aa3b, v64            ; 0xbfb8aa3b=-1.442695f
  9170: s_waitcnt lgkmcnt(0)
  9174: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x444
  917c: v_exp_f32_e32 v64, v64
  9180: s_buffer_load_dwordx4 s[16:19], s[20:23], 0x450
  9188: s_waitcnt lgkmcnt(0)
  918c: v_add_f32_e64 v72, v64, s2 clamp
  9194: v_sub_f32_e32 v64, s3, v72
  9198: v_fmac_f32_e32 v72, v64, v66
  919c: v_mul_legacy_f32_e32 v64, 0x3903126f, v45            ; 0x3903126f=0.000125f
  91a4: v_log_f32_e32 v64, v64
  91a8: v_mul_legacy_f32_e32 v64, 0x3e800000, v64            ; 0x3e800000=0.25f
  91b0: v_exp_f32_e32 v64, v64
  91b4: image_sample_lz v[66:68], v64, s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_1D
  91bc: v_nop
  91c0: s_load_dwordx4 s[8:11], s[4:5], 0x340
  91c8: s_waitcnt lgkmcnt(0)
  91cc: s_buffer_load_dword s2, s[8:11], 0xf0
  91d4: s_load_dwordx4 s[8:11], s[4:5], 0x280
  91dc: s_waitcnt lgkmcnt(0)
  91e0: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x7cc
  91e8: s_waitcnt lgkmcnt(0)
  91ec: v_fma_f32 v69, s10, v62, s8
  91f4: v_fma_f32 v70, s10, v63, s9
  91fc: s_load_dwordx8 s[8:15], s[4:5], 0x680
  9204: s_waitcnt lgkmcnt(0)
  9208: image_sample_lz v[62:64], [v69,v70,v71], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  9214: v_nop
  9218: s_load_dwordx4 s[8:11], s[4:5], 0x220
  9220: s_waitcnt lgkmcnt(0)
  9224: s_buffer_load_dword s3, s[8:11], 8
  922c: s_load_dwordx8 s[8:15], s[4:5], 0x620
  9234: s_waitcnt lgkmcnt(0)
  9238: image_sample_lz v[69:71], [v69,v70,v71], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  9244: v_nop
  9248: s_buffer_load_dword s8, s[20:23], 0x86c
  9250: s_mov_b32 null, 0
  9254: v_cmp_class_f32_e64 s9, -2.0, 0x204
  9260: s_waitcnt lgkmcnt(0)
  9264: v_mul_legacy_f32_e64 v45, s8, v45 clamp
  926c: s_buffer_load_dword s8, s[20:23], 0x948
  9274: s_waitcnt vmcnt(1)
  9278: v_mul_legacy_f32_e32 v73, 0x3f62dfcf, v62            ; 0x3f62dfcf=0.8862275f
  9280: v_mul_legacy_f32_e32 v74, 0x3f62dfcf, v63            ; 0x3f62dfcf=0.8862275f
  9288: v_mul_legacy_f32_e32 v75, 0x3f62dfcf, v64            ; 0x3f62dfcf=0.8862275f
  9290: v_mul_legacy_f32_e32 v73, s3, v73
  9294: v_mul_legacy_f32_e32 v74, s3, v74
  9298: v_mul_legacy_f32_e32 v75, s3, v75
  929c: s_waitcnt vmcnt(0)
  92a0: v_sub_f32_e32 v62, v69, v62
  92a4: v_sub_f32_e32 v63, v70, v63
  92a8: v_sub_f32_e32 v64, v71, v64
  92ac: v_cndmask_b32_e64 v69, -2.0, 2.0, s9
  92b4: v_add_f32_e32 v70, v36, v36
  92b8: v_mul_legacy_f32_e32 v62, 0x3f62dfcf, v62            ; 0x3f62dfcf=0.8862275f
  92c0: v_mul_legacy_f32_e32 v63, 0x3f62dfcf, v63            ; 0x3f62dfcf=0.8862275f
  92c8: v_mul_legacy_f32_e32 v64, 0x3f62dfcf, v64            ; 0x3f62dfcf=0.8862275f
  92d0: v_mul_legacy_f32_e32 v62, s3, v62
  92d4: v_mul_legacy_f32_e32 v63, s3, v63
  92d8: v_mul_legacy_f32_e32 v64, s3, v64
  92dc: s_buffer_load_dword s3, s[20:23], 0xa18
  92e4: v_fmac_f32_e32 v73, v62, v45
  92e8: v_fmac_f32_e32 v74, v63, v45
  92ec: v_fmac_f32_e32 v75, v64, v45
  92f0: v_mul_legacy_f32_e32 v45, v73, v61
  92f4: v_mul_legacy_f32_e32 v62, v74, v61
  92f8: v_mul_legacy_f32_e32 v63, v75, v61
  92fc: s_waitcnt lgkmcnt(0)
  9300: v_mul_legacy_f32_e32 v64, s3, v54
  9304: s_buffer_load_dword s3, s[20:23], 0xa2c
  930c: v_mul_legacy_f32_e32 v45, v45, v64
  9310: v_mul_legacy_f32_e32 v62, v62, v64
  9314: v_mul_legacy_f32_e32 v63, v63, v64
  9318: v_max3_f32 v64, v57, v59, v60
  9320: v_fma_f32 v64, s8, v64, -1.0
  9328: v_mul_legacy_f32_e64 v64, v64, v69 clamp
  9330: s_waitcnt lgkmcnt(0)
  9334: v_mul_legacy_f32_e32 v53, s3, v53
  9338: v_mul_legacy_f32_e32 v64, v64, v65
  933c: v_fma_f32 v69, v64, v64, 1.0
  9344: v_fma_f32 v65, -v64, v64, 1.0
  934c: v_fmac_f32_e64 v69, -v70, v64
  9354: v_log_f32_e32 v64, v69
  9358: v_mul_legacy_f32_e32 v64, 0x3fc00000, v64            ; 0x3fc00000=1.5f
  9360: v_exp_f32_e32 v64, v64
  9364: v_rcp_f32_e32 v64, v64
  9368: v_mul_legacy_f32_e32 v64, v65, v64
  936c: v_mul_legacy_f32_e32 v65, v72, v54
  9370: v_mul_legacy_f32_e32 v64, 0x3da2f983, v64            ; 0x3da2f983=0.07957747f
  9378: v_mul_legacy_f32_e32 v69, s16, v65
  937c: v_mul_legacy_f32_e32 v66, v69, v66
  9380: v_mul_legacy_f32_e32 v69, s17, v65
  9384: v_mul_legacy_f32_e32 v65, s18, v65
  9388: v_mul_legacy_f32_e32 v66, s2, v66
  938c: v_mul_legacy_f32_e32 v67, v69, v67
  9390: v_mul_legacy_f32_e32 v65, v65, v68
  9394: v_mul_legacy_f32_e32 v69, v53, v45
  9398: v_fma_f32 v66, v66, v64, v45
  93a0: v_mul_legacy_f32_e32 v67, s2, v67
  93a4: v_mul_legacy_f32_e32 v65, s2, v65
  93a8: s_load_dwordx4 s[8:11], s[4:5], 0x2e0
  93b0: v_mul_legacy_f32_e32 v45, s3, v52
  93b4: v_fmac_f32_e32 v69, v66, v57
  93b8: v_fma_f32 v70, v67, v64, v62
  93c0: v_add_f32_e32 v67, 0xbe800000, v72                   ; 0xbe800000=-0.25f
  93c8: v_mul_legacy_f32_e32 v68, v45, v62
  93cc: v_mul_legacy_f32_e32 v45, s3, v51
  93d0: v_mul_legacy_f32_e64 v67, 0x3faaaaab, v67 clamp      ; 0x3faaaaab=1.333333f
  93dc: v_fmac_f32_e32 v68, v70, v59
  93e0: v_mul_legacy_f32_e32 v58, v58, v67
  93e4: v_mul_legacy_f32_e32 v56, v56, v67
  93e8: v_mul_legacy_f32_e32 v55, v55, v67
  93ec: v_mul_legacy_f32_e32 v67, v45, v63
  93f0: v_fma_f32 v45, v65, v64, v63
  93f8: s_waitcnt lgkmcnt(0)
  93fc: s_buffer_load_dword s2, s[8:11], 0x4c8
  9404: v_fmac_f32_e32 v67, v45, v60
  9408: s_waitcnt lgkmcnt(0)
  940c: v_med3_f32 v58, v58, 0, s2
  9414: v_med3_f32 v56, v56, 0, s2
  941c: v_med3_f32 v55, v55, 0, s2
  9424: s_load_dwordx4 s[8:11], s[72:73], 0x1e0
  942c: v_mul_legacy_f32_e32 v45, v58, v54
  9430: v_mul_legacy_f32_e32 v51, v56, v54
  9434: v_mul_legacy_f32_e32 v52, v55, v54
  9438: s_waitcnt lgkmcnt(0)
  943c: s_buffer_load_dword s2, s[8:11], 60
  9444: s_waitcnt lgkmcnt(0)
  9448: s_cmp_eq_u32 s2, 0
  944c: s_cselect_b32 s2, exec_lo, 0
  9450: v_cndmask_b32_e64 v61, 1.0, v61, s2
  9458: v_fmac_f32_e32 v69, v45, v61
  945c: v_fmac_f32_e32 v68, v51, v61
  9460: v_fmac_f32_e32 v67, v52, v61
L_9464:
  9464: s_mov_b32 exec_lo, s28
  9468: v_mul_legacy_f32_e32 v43, 0xbfb8aa3b, v43            ; 0xbfb8aa3b=-1.442695f
  9470: v_max_f32_e32 v52, 0x358637bd, v44                   ; 0x358637bd=1e-06f
  9478: v_sub_f32_e32 v41, v41, v40
  947c: s_mov_b32 s68, exec_lo
  9480: v_mul_legacy_f32_e32 v45, v43, v44
  9484: v_mul_legacy_f32_e32 v51, v43, v48
  9488: v_mul_legacy_f32_e32 v43, v43, v47
  948c: v_max_f32_e32 v48, 0x358637bd, v48                   ; 0x358637bd=1e-06f
  9494: v_max_f32_e32 v47, 0x358637bd, v47                   ; 0x358637bd=1e-06f
  949c: v_exp_f32_e32 v45, v45
  94a0: v_exp_f32_e32 v44, v51
  94a4: v_exp_f32_e32 v43, v43
  94a8: v_rcp_f32_e32 v51, v52
  94ac: v_rcp_f32_e32 v53, v48
  94b0: v_sub_f32_e32 v48, 1.0, v44
  94b4: v_sub_f32_e32 v52, 1.0, v43
  94b8: v_rcp_f32_e32 v54, v47
  94bc: v_sub_f32_e32 v47, 1.0, v45
  94c0: v_mul_legacy_f32_e32 v56, v52, v67
  94c4: v_mul_legacy_f32_e32 v55, v48, v68
  94c8: v_add_f32_e32 v52, 0xc3480000, v41                   ; 0xc3480000=-200f
  94d0: v_mul_legacy_f32_e32 v47, v47, v69
  94d4: v_mul_legacy_f32_e32 v41, v56, v54
  94d8: v_mul_legacy_f32_e32 v48, v47, v51
  94dc: v_mul_legacy_f32_e32 v47, v55, v53
  94e0: v_add_f32_e32 v51, 0x43480000, v40                   ; 0x43480000=200f
  94e8: v_cmpx_lt_f32_e32 0, v52
  94ec: s_cbranch_execz 0x346                                ; -> L_a208
  94f0: v_sub_f32_e32 v40, v42, v51
  94f4: s_mov_b32 s2, exec_lo
  94f8: v_max_f32_e32 v40, 0x3c23d70a, v40                   ; 0x3c23d70a=0.01f
  9500: v_min_f32_e32 v40, v52, v40
  9504: v_fma_f32 v52, 0.5, v40, v51
  950c: v_mul_legacy_f32_e64 v51, s36, v51 clamp
  9514: v_min_f32_e32 v42, v52, v42
  9518: v_fmac_f32_e32 v37, v42, v13
  951c: v_fmac_f32_e32 v38, v42, v14
  9520: v_fmac_f32_e32 v35, v42, v12
  9524: v_subrev_f32_e32 v52, s79, v37
  9528: v_subrev_f32_e32 v42, s78, v38
  952c: v_add_f32_e32 v53, s76, v35
  9530: v_mul_legacy_f32_e32 v52, v52, v52
  9534: v_fmac_f32_e32 v52, v42, v42
  9538: v_fmac_f32_e32 v52, v53, v53
  953c: v_sqrt_f32_e32 v42, v52
  9540: v_sub_f32_e32 v52, s41, v51
  9544: v_mul_legacy_f32_e32 v52, s42, v52
  9548: v_subrev_f32_e32 v62, s76, v42
  954c: v_cmpx_gt_f32_e32 s41, v51
  9550: v_add_f32_e32 v52, v52, v51
  9554: v_mul_legacy_f32_e32 v51, s41, v51
  9558: v_rcp_f32_e32 v52, v52
  955c: v_mul_legacy_f32_e32 v51, v51, v52
  9560: s_andn2_b32 exec_lo, s2, exec_lo
  9564: v_sub_f32_e32 v53, 0x3f800008, v51                   ; 0x3f800008=1.000001f
  956c: v_add_f32_e32 v51, -1.0, v51
  9570: v_sub_f32_e32 v52, v53, v52
  9574: v_sub_f32_e64 v53, 1.0, s41
  957c: v_rcp_f32_e32 v52, v52
  9580: v_mul_legacy_f32_e32 v51, v51, v53
  9584: v_fma_f32 v51, v51, v52, 1.0
  958c: s_mov_b32 exec_lo, s2
  9590: v_mul_legacy_f32_e64 v52, 0x3983126f, v62 clamp      ; 0x3983126f=0.00025f
  959c: s_load_dwordx8 s[8:15], s[4:5], 0x660
  95a4: s_mov_b32 s19, 0
  95a8: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  95b0: s_mov_b32 s17, 0xc00000
  95b8: v_log_f32_e64 v52, v52 div:2
  95c0: s_movk_i32 s16, 0x92
  95c4: v_mov_b32_e32 v56, 0x3f200000                        ; 0x3f200000=0.625f
  95cc: v_mov_b32_e32 v57, 0x3e000000                        ; 0x3e000000=0.125f
  95d4: v_fma_f32 v42, v42, s37, s38 clamp
  95dc: v_max_f32_e64 v51, v51, v51 clamp
  95e4: v_mov_b32_e32 v64, 0
  95e8: v_mov_b32_e32 v60, 1.0
  95ec: s_mov_b32 s24, exec_lo
  95f0: v_fma_f32 v42, v49, v42, s84
  95f8: v_exp_f32_e32 v55, v52
  95fc: v_mov_b32_e32 v52, 0x3ec00000                        ; 0x3ec00000=0.375f
  9604: v_fma_f32 v46, v46, v51, 1.0
  960c: v_mov_b32_e32 v51, v64
  9610: s_waitcnt lgkmcnt(0)
  9614: image_sample_lz v[52:54], [v55,v52], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  9620: image_sample_lz v[65:67], [v55,v57], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  962c: image_sample_lz v[68:70], [v55,v56], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  9638: v_mul_legacy_f32_e32 v56, v42, v46
  963c: v_readlane_b32 s2, v112, 6
  9644: v_readlane_b32 s3, v112, 7
  964c: s_waitcnt vmcnt(2)
  9650: v_mul_legacy_f32_e32 v57, v54, v56
  9654: v_mul_legacy_f32_e32 v58, v53, v56
  9658: v_mul_legacy_f32_e32 v59, v52, v56
  965c: v_mov_b32_e32 v52, v64
  9660: v_mov_b32_e32 v53, v64
  9664: s_waitcnt vmcnt(0)
  9668: v_mul_legacy_f32_e32 v42, v70, v56
  966c: v_mul_legacy_f32_e32 v46, v69, v56
  9670: v_max3_f32 v63, v59, v58, v57
  9678: v_mul_legacy_f32_e32 v49, v68, v56
  967c: v_mul_legacy_f32_e32 v54, v67, v56
  9680: v_mul_legacy_f32_e32 v55, v66, v56
  9684: v_mul_legacy_f32_e32 v56, v65, v56
  9688: v_mul_legacy_f32_e32 v61, s2, v63
  968c: v_cmpx_gt_f32_e32 s33, v35
  9690: s_cbranch_execz 66                                   ; -> L_979c
  9694: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  969c: s_mov_b32 s23, 0
  96a0: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  96a8: v_mov_b32_e32 v64, 0
  96ac: s_waitcnt lgkmcnt(0)
  96b0: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x210
  96b8: s_buffer_load_dwordx2 s[20:21], s[16:19], 0x220
  96c0: s_load_dwordx8 s[8:15], s[4:5], 0x5c0
  96c8: s_waitcnt lgkmcnt(0)
  96cc: v_sub_f32_e64 v51, 1.0, s21
  96d4: v_fma_f32 v52, s2, v38, s20
  96dc: s_mov_b32 s21, 0xc00000
  96e4: s_movk_i32 s20, 0x1b6
  96e8: v_fmac_f32_e64 v51, -s3, v37
  96f0: s_buffer_load_dword s3, s[16:19], 0xa7c
  96f8: s_buffer_load_dword s2, s[16:19], 0xb30
  9700: image_sample_lz v[51:53], [v52,v51], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  970c: s_waitcnt lgkmcnt(0)
  9710: v_add_f32_e64 v60, 0x33d6bf95, s3                    ; 0x33d6bf95=1e-07f
  971c: v_rcp_f32_e32 v60, v60
  9720: s_waitcnt vmcnt(0)
  9724: v_sub_f32_e32 v51, v51, v35
  9728: v_subrev_f32_e32 v52, s2, v52
  972c: s_mov_b32 s2, exec_lo
  9730: v_mul_legacy_f32_e64 v51, v51, v60 clamp
  9738: v_cmp_lt_f32_e32 vcc_lo, v35, v52
  973c: v_mov_b32_e32 v52, v64
  9740: v_mul_legacy_f32_e32 v65, v51, v53
  9744: v_mov_b32_e32 v51, v64
  9748: v_mov_b32_e32 v53, v64
  974c: v_cndmask_b32_e64 v60, 1.0, 0, vcc_lo
  9754: v_cmpx_lt_f32_e32 0, v65
  9758: s_cbranch_execz 16                                   ; -> L_979c
  975c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  9764: s_waitcnt lgkmcnt(0)
  9768: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  9770: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  9778: s_waitcnt lgkmcnt(0)
  977c: v_mul_legacy_f32_e32 v51, s12, v65
  9780: v_mul_legacy_f32_e32 v52, s13, v65
  9784: v_mul_legacy_f32_e32 v53, s14, v65
  9788: v_fmac_f32_e32 v49, s8, v65
  978c: v_fmac_f32_e32 v46, s9, v65
  9790: v_fmac_f32_e32 v42, s10, v65
  9794: v_max3_f32 v64, v51, v52, v53
L_979c:
  979c: s_mov_b32 exec_lo, s24
  97a0: v_rcp_f32_e32 v65, s32
  97a4: s_load_dwordx8 s[8:15], s[4:5], 0x640
  97ac: s_mov_b32 s20, 0
  97b0: s_mov_b32 s21, 0xc00000
  97b8: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  97c0: s_mov_b32 s23, 0
  97c4: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  97cc: s_mov_b32 s2, exec_lo
  97d0: v_mad_legacy_f32 v65, -v62, v65, 1.0 clamp
  97d8: v_fma_f32 v66, s86, v65, v38
  97e0: v_fma_f32 v65, s87, v65, v37
  97e8: v_fma_f32 v66, v66, s35, 0.5
  97f0: v_fma_f32 v65, v65, s35, 0.5
  97f8: s_waitcnt lgkmcnt(0)
  97fc: image_sample_lz v66, [v66,v65], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  9808: v_nop
  980c: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x420
  9814: v_mov_b32_e32 v65, 0
  9818: s_waitcnt lgkmcnt(0)
  981c: v_subrev_f32_e32 v67, s8, v62
  9820: v_mad_legacy_f32 v67, -v67, s9, 1.0 clamp
  9828: v_mul_legacy_f32_e32 v68, v67, v67
  982c: v_mul_legacy_f32_e32 v67, v68, v67
  9830: v_subrev_f32_e32 v68, s12, v62
  9834: v_mul_legacy_f32_e32 v67, s10, v67
  9838: v_mad_legacy_f32 v68, -v68, s13, 1.0 clamp
  9840: v_mul_legacy_f32_e32 v69, v68, v68
  9844: v_mul_legacy_f32_e32 v68, v69, v68
  9848: v_fmac_f32_e32 v67, s14, v68
  984c: v_mul_legacy_f32_e32 v68, s44, v67
  9850: v_mul_legacy_f32_e32 v69, s45, v67
  9854: v_mul_legacy_f32_e32 v70, s46, v67
  9858: v_fmac_f32_e32 v51, s44, v67
  985c: v_fmac_f32_e32 v52, s45, v67
  9860: v_fmac_f32_e32 v53, s46, v67
  9864: v_fmac_f32_e32 v49, s60, v67
  9868: v_max3_f32 v68, v68, v69, v70
  9870: v_fmac_f32_e32 v46, s61, v67
  9874: v_fmac_f32_e32 v42, s62, v67
  9878: v_add_f32_e32 v64, v68, v64
  987c: s_waitcnt vmcnt(0)
  9880: v_cmpx_lg_f32_e32 0, v66
  9884: s_cbranch_execz 20                                   ; -> L_98d8
  9888: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  9890: v_subrev_f32_e32 v62, s32, v62
  9894: v_mul_legacy_f32_e64 v62, v62, s34 clamp
  989c: s_waitcnt lgkmcnt(0)
  98a0: s_buffer_load_dword s12, s[8:11], 0x83c
  98a8: s_buffer_load_dword s3, s[8:11], 0xa9c
  98b0: s_waitcnt lgkmcnt(0)
  98b4: v_add_f32_e64 v65, 0xbd4ccccd, s12                   ; 0xbd4ccccd=-0.05f
  98c0: v_sub_f32_e32 v62, v62, v65
  98c4: v_mad_legacy_f32 v62, 0x41a00000, -v62, 1.0 clamp    ; 0x41a00000=20f
  98d0: v_mul_legacy_f32_e32 v62, v62, v66
  98d4: v_mul_legacy_f32_e32 v65, s3, v62
L_98d8:
  98d8: s_mov_b32 exec_lo, s2
  98dc: v_rcp_f32_e32 v62, v50
  98e0: v_mul_legacy_f32_e32 v66, s58, v65
  98e4: v_mul_legacy_f32_e32 v67, s57, v65
  98e8: v_mul_legacy_f32_e32 v68, s56, v65
  98ec: v_add_f32_e32 v38, s48, v38
  98f0: v_add_f32_e32 v37, s49, v37
  98f4: v_add_f32_e32 v50, s50, v35
  98f8: v_readlane_b32 s8, v112, 6
  9900: v_max3_f32 v66, v68, v67, v66
  9908: v_readlane_b32 s9, v112, 7
  9910: v_mul_legacy_f32_e32 v67, v37, v62
  9914: v_mul_legacy_f32_e32 v68, v38, v62
  9918: v_mul_legacy_f32_e32 v62, v50, v62
  991c: v_add_f32_e32 v64, v64, v66
  9920: v_fmac_f32_e32 v42, s66, v65
  9924: v_fma_f32 v67, v67, 0.5, 0.5 clamp
  992c: v_fma_f32 v66, v68, 0.5, 0.5 clamp
  9934: v_fma_f32 v68, v62, 0.5, 0.5 clamp
  993c: v_add_f32_e32 v62, v64, v63
  9940: v_fmac_f32_e32 v61, s9, v64
  9944: v_cmp_lt_f32_e32 vcc_lo, 0, v67
  9948: v_cmp_lt_f32_e64 s2, 0, v66
  9950: v_cmp_lt_f32_e64 s3, 0, v68
  9958: v_mov_b32_e32 v63, 0
  995c: v_fmac_f32_e32 v46, s65, v65
  9960: v_fmac_f32_e32 v49, s64, v65
  9964: v_fmac_f32_e32 v53, s58, v65
  9968: v_fmac_f32_e32 v52, s57, v65
  996c: v_fmac_f32_e32 v51, s56, v65
  9970: v_mov_b32_e32 v64, v62
  9974: s_and_b32 s2, s2, vcc_lo
  9978: s_and_b32 s2, s2, s3
  997c: s_and_saveexec_b32 s36, s2
  9980: s_cbranch_execz 0xf6                                 ; -> L_9d5c
  9984: v_cmp_gt_f32_e32 vcc_lo, 1.0, v66
  9988: v_cmp_gt_f32_e64 s3, 1.0, v67
  9990: v_cmp_gt_f32_e64 s2, 1.0, v68
  9998: v_mov_b32_e32 v63, 0
  999c: v_mov_b32_e32 v64, v62
  99a0: s_and_b32 s3, vcc_lo, s3
  99a4: s_and_b32 s2, s3, s2
  99a8: s_and_saveexec_b32 s2, s2
  99ac: s_cbranch_execz 0xeb                                 ; -> L_9d5c
  99b0: v_readlane_b32 s8, v112, 8
  99b8: s_mov_b32 s41, 0
  99bc: v_readlane_b32 s9, v112, 9
  99c4: v_mul_legacy_f32_e32 v63, s8, v66
  99c8: v_mul_legacy_f32_e32 v64, s8, v67
  99cc: v_mul_legacy_f32_e32 v65, s8, v68
  99d0: v_add_f32_e64 v66, s8, -1.0
  99d8: v_cvt_u32_f32_e32 v63, v63
  99dc: v_cvt_u32_f32_e32 v64, v64
  99e0: v_cvt_u32_f32_e32 v65, v65
  99e4: v_cvt_f32_u32_e32 v63, v63
  99e8: v_cvt_f32_u32_e32 v64, v64
  99ec: v_cvt_f32_u32_e32 v65, v65
  99f0: v_min_f32_e32 v63, v66, v63
  99f4: v_min_f32_e32 v64, v66, v64
  99f8: v_min_f32_e64 v67, v66, v65 mul:2
  9a00: v_cvt_u32_f32_e32 v65, v63
  9a04: v_cvt_u32_f32_e32 v66, v64
  9a08: v_cvt_u32_f32_e32 v67, v67
  9a0c: v_mov_b32_e32 v63, 0
  9a10: v_mov_b32_e32 v64, v62
  9a14: s_nop 0
L_9a18:
  9a18: s_load_dwordx8 s[8:15], s[4:5], 0x7e0
  9a20: v_add_nc_u32_e32 v68, s41, v67
  9a24: s_waitcnt lgkmcnt(0)
  9a28: image_load v68, [v65,v66,v68], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  9a34: s_or_saveexec_b32 s3, -1
  9a38: v_nop
  9a3c: s_and_b32 s8, s88, s3
  9a40: s_waitcnt vmcnt(0)
  9a44: v_cndmask_b32_e64 v2, 0, v68, s8
  9a4c: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  9a54: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  9a5c: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  9a64: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  9a6c: v_permlanex16_b32 v3, v2, 0, 0
  9a74: v_or_b32_e32 v2, v3, v2
  9a78: v_readlane_b32 s8, v2, 0
  9a80: s_mov_b32 exec_lo, s3
  9a84: s_cmp_eq_u32 s8, 0
  9a88: s_cbranch_scc1 0xb1                                  ; -> L_9d50
  9a8c: s_nop 0
  9a90: v_mov_b32_e32 v69, s8
  9a94: v_max3_f32 v68, 0, 0, 0
  9a9c: s_lshl_b32 s3, s41, 5
  9aa0: s_branch 3                                           ; -> L_9ab0
  9aa4: s_nop 0
L_9aa8:
  9aa8: v_mov_b32_e32 v69, s8
  9aac: s_nop 0
L_9ab0:
  9ab0: s_load_dwordx4 s[8:11], s[4:5], 0x180
  9ab8: v_readfirstlane_b32 s37, v69
  9abc: s_load_dwordx4 s[32:35], s[4:5], 0xba0
  9ac4: s_ff1_i32_b32 s40, s37
  9ac8: s_add_i32 s38, s40, s3
  9acc: s_lshl_b32 s12, s38, 1
  9ad0: s_mul_i32 s38, s38, 9
  9ad4: s_or_b32 s12, s12, 1
  9ad8: v_mov_b32_e32 v69, s12
  9adc: s_waitcnt lgkmcnt(0)
  9ae0: buffer_load_format_xyz v[69:71], v69, s[8:11], 0 idxen
  9ae8: v_nop
  9aec: s_add_i32 s8, s38, 0x5a3
  9af4: s_lshl_b32 s39, s8, 4
  9af8: s_add_i32 s8, s38, 0x5a8
  9b00: s_buffer_load_dwordx8 s[24:31], s[32:35], s39
  9b08: s_lshl_b32 s8, s8, 4
  9b0c: s_buffer_load_dwordx16 s[8:23], s[32:35], s8
  9b14: s_waitcnt lgkmcnt(0)
  9b18: v_subrev_f32_e32 v74, s24, v38
  9b1c: v_subrev_f32_e32 v75, s25, v37
  9b20: v_subrev_f32_e32 v76, s26, v50
  9b24: v_mov_b32_e32 v78, s22
  9b28: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  9b30: v_mul_legacy_f32_e32 v73, s10, v74
  9b34: v_mul_legacy_f32_e32 v72, s9, v74
  9b38: v_mul_legacy_f32_e32 v74, s8, v74
  9b3c: s_and_b32 s8, s40, 31
  9b40: v_cndmask_b32_e32 v78, 0x38d1b717, v78, vcc_lo       ; 0x38d1b717=0.0001f
  9b48: v_fmac_f32_e32 v73, s14, v75
  9b4c: v_fmac_f32_e32 v72, s13, v75
  9b50: v_fmac_f32_e32 v74, s12, v75
  9b54: s_bfe_u32 s9, s31, 0x10002
  9b5c: v_fmac_f32_e32 v73, s18, v76
  9b60: v_fmac_f32_e32 v72, s17, v76
  9b64: v_fmac_f32_e32 v74, s16, v76
  9b68: s_lshl_b32 s16, 1, s8
  9b6c: s_cmp_lg_u32 s9, 1
  9b70: v_fma_f32 v77, s21, v73, 1.0
  9b78: v_fmac_f32_e64 v77, -s22, v72
  9b80: v_mul_legacy_f32_e32 v72, 4.0, v72
  9b84: v_mul_legacy_f32_e32 v79, v77, v77
  9b88: v_fmac_f32_e32 v79, v72, v78
  9b8c: v_add_f32_e32 v72, v78, v78
  9b90: v_sqrt_f32_e32 v78, v79
  9b94: v_rcp_f32_e32 v72, v72
  9b98: v_sub_f32_e32 v77, v78, v77
  9b9c: v_mul_legacy_f32_e32 v72, v77, v72
  9ba0: v_fma_f32 v77, v72, s22, 1.0
  9ba8: v_fma_f32 v78, v72, s23, 1.0
  9bb0: v_rcp_f32_e32 v77, v77
  9bb4: v_mul_legacy_f32_e32 v73, v73, v77
  9bb8: v_fmac_f32_e32 v78, s20, v73
  9bbc: v_rcp_f32_e32 v75, v78
  9bc0: v_mul_legacy_f32_e32 v74, v74, v75
  9bc4: s_cbranch_scc1 14                                    ; -> L_9c00
  9bc8: v_cmp_lt_f32_e64 s8, |v74|, 1.0
  9bd0: v_cndmask_b32_e64 v75, 0, 1.0, s8
  9bd8: v_cmp_lt_f32_e64 s8, |v72|, 1.0
  9be0: v_cndmask_b32_e64 v74, 0, 1.0, s8
  9be8: v_cmp_lt_f32_e64 s8, |v73|, 1.0
  9bf0: v_cndmask_b32_e64 v72, 0, 1.0, s8
  9bf8: s_branch 11                                          ; -> L_9c28
  9bfc: s_nop 0
L_9c00:
  9c00: v_mul_legacy_f32_e32 v72, v72, v72
  9c04: v_fmac_f32_e32 v72, v73, v73
  9c08: v_fmac_f32_e32 v72, v74, v74
  9c0c: v_sqrt_f32_e32 v72, v72
  9c10: v_cmp_gt_f32_e32 vcc_lo, 1.0, v72
  9c14: v_cndmask_b32_e64 v72, 0, 1.0, vcc_lo
  9c1c: v_mov_b32_e32 v74, v72
  9c20: v_mov_b32_e32 v75, v72
  9c24: s_nop 0
L_9c28:
  9c28: s_addk_i32 s38, 0x5a7
  9c2c: s_buffer_load_dwordx8 s[8:15], s[32:35], s39
  9c34: s_waitcnt lgkmcnt(0)
  9c38: s_lshl_b32 s8, s38, 4
  9c3c: v_mul_legacy_f32_e32 v73, 0x3b808081, v75            ; 0x3b808081=0.003921569f
  9c44: s_or_b32 s13, s8, 12
  9c48: s_load_dwordx4 s[8:11], s[4:5], 0xba0
  9c50: v_mul_legacy_f32_e32 v73, v73, v74
  9c54: v_mul_legacy_f32_e32 v72, v73, v72
  9c58: v_fma_mix_f32 v74, v68, s12, 0 op_sel_hi:[0,1,0]
  9c60: v_fma_mix_f32 v75, v68, s14, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  9c68: s_waitcnt lgkmcnt(0)
  9c6c: s_buffer_load_dword s8, s[8:11], s13
  9c74: s_bfe_u32 s9, s15, 0x20000
  9c7c: s_waitcnt lgkmcnt(0)
  9c80: v_cvt_f32_ubyte0_e32 v73, s8
  9c84: s_bfe_u32 s8, s15, 0x50008
  9c8c: v_mul_legacy_f32_e32 v72, v72, v73
  9c90: s_waitcnt vmcnt(0)
  9c94: v_mul_legacy_f32_e32 v73, v72, v70
  9c98: v_cvt_f32_ubyte0_e32 v70, s8
  9c9c: v_mul_legacy_f32_e32 v69, v72, v69
  9ca0: v_mul_legacy_f32_e32 v71, v72, v71
  9ca4: s_xor_b32 s8, s16, s37
  9ca8: s_cmp_eq_u32 s9, 0
  9cac: s_cbranch_scc1 24                                    ; -> L_9d10
  9cb0: v_sub_f32_e32 v76, 1.0, v72
  9cb4: v_sub_f32_e32 v69, v69, v49
  9cb8: v_sub_f32_e32 v73, v73, v46
  9cbc: v_sub_f32_e32 v71, v71, v42
  9cc0: v_sub_f32_e32 v74, v74, v64
  9cc4: v_sub_f32_e32 v75, v75, v61
  9cc8: v_mul_legacy_f32_e32 v59, v76, v59
  9ccc: v_mul_legacy_f32_e32 v58, v76, v58
  9cd0: v_mul_legacy_f32_e32 v57, v76, v57
  9cd4: v_sub_f32_e32 v76, v68, v62
  9cd8: v_fmac_f32_e64 v51, -v72, v51
  9ce0: v_fmac_f32_e64 v52, -v72, v52
  9ce8: v_fmac_f32_e64 v53, -v72, v53
  9cf0: v_mul_legacy_f32_e32 v69, v69, v72
  9cf4: v_mul_legacy_f32_e32 v73, v73, v72
  9cf8: v_mul_legacy_f32_e32 v71, v71, v72
  9cfc: v_mul_legacy_f32_e32 v74, v74, v72
  9d00: v_mul_legacy_f32_e32 v75, v75, v72
  9d04: v_mul_legacy_f32_e32 v76, v76, v72
  9d08: s_branch 3                                           ; -> L_9d18
  9d0c: s_nop 0
L_9d10:
  9d10: v_mov_b32_e32 v76, v68
  9d14: s_nop 0
L_9d18:
  9d18: v_add_f32_e32 v77, -1.0, v63
  9d1c: v_sub_f32_e32 v78, 1.0, v63
  9d20: v_add_f32_e32 v64, v64, v74
  9d24: v_add_f32_e32 v61, v61, v75
  9d28: v_add_f32_e32 v42, v42, v71
  9d2c: v_mul_legacy_f32_e32 v77, 0x3d042108, v77            ; 0x3d042108=0.03225806f
  9d34: v_add_f32_e32 v46, v46, v73
  9d38: v_add_f32_e32 v49, v49, v69
  9d3c: v_add_f32_e32 v62, v76, v62
  9d40: s_cmp_eq_u32 s37, s16
  9d44: v_fmac_f32_e32 v78, v77, v70
  9d48: v_fmac_f32_e32 v63, v78, v72
  9d4c: s_cbranch_scc0 -170                                  ; -> L_9aa8
L_9d50:
  9d50: s_add_i32 s41, s41, 1
  9d54: s_cmp_eq_u32 s41, 2
  9d58: s_cbranch_scc0 -209                                  ; -> L_9a18
L_9d5c:
  9d5c: s_mov_b32 exec_lo, s36
  9d60: v_cmp_lt_f32_e32 vcc_lo, 0, v62
  9d64: v_rcp_f32_e32 v62, v62
  9d68: s_mov_b32 s69, exec_lo
  9d6c: v_mul_legacy_f32_e32 v65, v62, v61
  9d70: v_mul_legacy_f32_e32 v64, v62, v64
  9d74: v_cndmask_b32_e32 v62, v61, v65, vcc_lo
  9d78: v_cndmask_b32_e32 v61, 1.0, v64, vcc_lo
  9d7c: v_mov_b32_e32 v64, 0
  9d80: v_mov_b32_e32 v65, v64
  9d84: v_mov_b32_e32 v66, v64
  9d88: v_cmpx_eq_f32_e32 0, v63
  9d8c: s_cbranch_execz 0xfd                                 ; -> L_a184
  9d90: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  9d98: s_waitcnt lgkmcnt(0)
  9d9c: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  9da4: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  9dac: s_waitcnt lgkmcnt(0)
  9db0: v_mul_legacy_f32_e32 v63, s8, v38
  9db4: v_mul_legacy_f32_e32 v65, s12, v38
  9db8: v_mul_legacy_f32_e32 v66, s16, v38
  9dbc: v_fmac_f32_e32 v63, s9, v37
  9dc0: v_fmac_f32_e32 v65, s13, v37
  9dc4: v_fmac_f32_e32 v66, s17, v37
  9dc8: v_fmac_f32_e32 v63, s10, v50
  9dcc: v_fmac_f32_e32 v65, s14, v50
  9dd0: v_fmac_f32_e32 v66, s18, v50
  9dd4: v_add_f32_e32 v64, s11, v63
  9dd8: v_add_f32_e32 v65, s15, v65
  9ddc: v_add_f32_e32 v63, s19, v66
  9de0: v_fma_f32 v67, v64, 2.0, -1.0
  9de8: v_fma_f32 v68, v65, 2.0, -1.0
  9df0: v_cmp_gt_f32_e64 s2, |v67|, 1.0
  9df8: v_cmp_gt_f32_e64 s3, |v68|, 1.0
  9e00: v_and_b32_e32 v50, 0x7fffffff, v67
  9e08: v_and_b32_e32 v67, 0x7fffffff, v68
  9e10: s_or_b32 s2, s2, s3
  9e14: s_and_saveexec_b32 s2, s2
  9e18: v_mov_b32_e32 v64, 0
  9e1c: v_mov_b32_e32 v50, 1.0
  9e20: v_mov_b32_e32 v65, v64
  9e24: v_mov_b32_e32 v66, v64
  9e28: s_andn2_b32 exec_lo, s2, exec_lo
  9e2c: s_cbranch_execz 19                                   ; -> L_9e7c
  9e30: s_load_dwordx8 s[8:15], s[4:5], 0x860
  9e38: v_mov_b32_e32 v66, 1.0
  9e3c: s_movk_i32 s16, 0x92
  9e40: s_mov_b32 s17, 0xc00000
  9e48: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  9e50: s_mov_b32 s19, 0
  9e54: v_max_f32_e32 v50, v50, v67
  9e58: v_add_f32_e32 v50, 0xbf666666, v50                   ; 0xbf666666=-0.9f
  9e60: v_mul_legacy_f32_e64 v50, 0x41200000, v50 clamp      ; 0x41200000=10f
  9e6c: s_waitcnt lgkmcnt(0)
  9e70: image_sample_l v[64:66], [v64,v65,v66], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_9e7c:
  9e7c: s_mov_b32 exec_lo, s2
  9e80: s_load_dwordx4 s[36:39], s[4:5], 0xbc0
  9e88: s_load_dwordx4 s[40:43], s[72:73], 0x1e0
  9e90: s_load_dwordx4 s[44:47], s[4:5], 0x220
  9e98: s_load_dwordx4 s[56:59], s[4:5], 0x280
  9ea0: v_mul_legacy_f32_e32 v67, 0x3903126f, v35            ; 0x3903126f=0.000125f
  9ea8: s_load_dwordx8 s[8:15], s[4:5], 0x680
  9eb0: s_load_dwordx8 s[16:23], s[4:5], 0x620
  9eb8: s_load_dwordx8 s[24:31], s[4:5], 0xa60
  9ec0: s_waitcnt vmcnt(0)
  9ec4: v_fma_f32 v63, v65, v63, -v64
  9ecc: v_log_f32_e32 v67, v67
  9ed0: v_add_f32_e32 v71, v36, v36
  9ed4: s_movk_i32 s32, 0x92
  9ed8: s_mov_b32 s33, 0xc00000
  9ee0: v_max_f32_e32 v63, 0, v63
  9ee4: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  9eec: s_mov_b32 s35, 0
  9ef0: v_mov_b32_e32 v68, 0
  9ef4: v_cmp_class_f32_e64 s2, -2.0, 0x204
  9f00: v_min_f32_e32 v66, v66, v63
  9f04: v_mul_legacy_f32_e32 v36, 0x3e800000, v67            ; 0x3e800000=0.25f
  9f0c: v_max3_f32 v69, v51, v52, v53
  9f14: s_load_dwordx4 s[60:63], s[4:5], 0x2e0
  9f1c: s_waitcnt lgkmcnt(0)
  9f20: s_buffer_load_dword s70, s[44:47], 8
  9f28: s_buffer_load_dwordx4 s[44:47], s[56:59], 0x7cc
  9f30: s_buffer_load_dword s56, s[36:39], 0x86c
  9f38: v_exp_f32_e32 v36, v36
  9f3c: s_buffer_load_dword s58, s[36:39], 0x948
  9f44: s_buffer_load_dword s57, s[36:39], 0xa18
  9f4c: s_waitcnt lgkmcnt(0)
  9f50: s_buffer_load_dword s47, s[36:39], 0xa2c
  9f58: s_buffer_load_dword s40, s[40:43], 60
  9f60: v_cndmask_b32_e64 v70, -2.0, 2.0, s2
  9f68: s_buffer_load_dwordx2 s[2:3], s[36:39], 0x444
  9f70: s_buffer_load_dwordx4 s[36:39], s[36:39], 0x450
  9f78: s_load_dwordx4 s[64:67], s[4:5], 0x340
  9f80: image_sample_lz v[63:65], v36, s[24:31], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_1D
  9f88: v_mul_legacy_f32_e32 v36, 0xbfb8aa3b, v66            ; 0xbfb8aa3b=-1.442695f
  9f90: v_exp_f32_e32 v72, v36
  9f94: s_buffer_load_dword s25, s[60:63], 0x4c8
  9f9c: v_fma_f32 v38, s46, v38, s44
  9fa4: v_fma_f32 v66, s46, v37, s45
  9fac: v_mul_legacy_f32_e64 v73, s56, v35 clamp
  9fb4: v_fma_f32 v69, s58, v69, -1.0
  9fbc: v_mul_legacy_f32_e32 v74, s57, v60
  9fc0: s_waitcnt lgkmcnt(0)
  9fc4: v_mul_legacy_f32_e32 v59, s47, v59
  9fc8: image_sample_lz v[35:37], [v38,v66,v68], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  9fd4: image_sample_lz v[66:68], [v38,v66,v68], s[16:23], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  9fe0: v_mul_legacy_f32_e64 v38, v69, v70 clamp
  9fe8: v_mul_legacy_f32_e32 v58, s47, v58
  9fec: s_buffer_load_dword s24, s[64:67], 0xf0
  9ff4: v_mul_legacy_f32_e32 v57, s47, v57
  9ff8: s_cmp_eq_u32 s40, 0
  9ffc: v_mul_legacy_f32_e32 v38, v38, v62
  a000: v_add_f32_e64 v62, v72, s2 clamp
  a008: s_cselect_b32 s2, exec_lo, 0
  a00c: v_cndmask_b32_e64 v69, 1.0, v61, s2
  a014: v_fma_f32 v70, v38, v38, 1.0
  a01c: v_sub_f32_e32 v72, s3, v62
  a020: v_fma_f32 v75, -v38, v38, 1.0
  a028: v_fmac_f32_e64 v70, -v71, v38
  a030: v_fmac_f32_e32 v62, v72, v50
  a034: v_log_f32_e32 v38, v70
  a038: v_mul_legacy_f32_e32 v50, v62, v60
  a03c: v_add_f32_e32 v62, 0xbe800000, v62                   ; 0xbe800000=-0.25f
  a044: v_mul_legacy_f32_e32 v70, s36, v50
  a048: v_mul_legacy_f32_e64 v62, 0x3faaaaab, v62 clamp      ; 0x3faaaaab=1.333333f
  a054: v_mul_legacy_f32_e32 v71, s37, v50
  a058: v_mul_legacy_f32_e32 v50, s38, v50
  a05c: v_mul_legacy_f32_e32 v38, 0x3fc00000, v38            ; 0x3fc00000=1.5f
  a064: v_mul_legacy_f32_e32 v56, v56, v62
  a068: v_mul_legacy_f32_e32 v55, v55, v62
  a06c: v_mul_legacy_f32_e32 v54, v54, v62
  a070: v_exp_f32_e32 v38, v38
  a074: v_med3_f32 v56, v56, 0, s25
  a07c: v_med3_f32 v55, v55, 0, s25
  a084: v_med3_f32 v54, v54, 0, s25
  a08c: v_mul_legacy_f32_e32 v56, v56, v60
  a090: v_mul_legacy_f32_e32 v55, v55, v60
  a094: v_mul_legacy_f32_e32 v54, v54, v60
  a098: v_rcp_f32_e32 v38, v38
  a09c: v_mul_legacy_f32_e32 v38, v75, v38
  a0a0: v_mul_legacy_f32_e32 v38, 0x3da2f983, v38            ; 0x3da2f983=0.07957747f
  a0a8: s_waitcnt vmcnt(2)
  a0ac: v_mul_legacy_f32_e32 v60, v70, v63
  a0b0: v_mul_legacy_f32_e32 v62, v71, v64
  a0b4: v_mul_legacy_f32_e32 v50, v50, v65
  a0b8: s_waitcnt lgkmcnt(0)
  a0bc: v_mul_legacy_f32_e32 v60, s24, v60
  a0c0: v_mul_legacy_f32_e32 v62, s24, v62
  a0c4: v_mul_legacy_f32_e32 v50, s24, v50
  a0c8: s_waitcnt vmcnt(1)
  a0cc: v_mul_legacy_f32_e32 v63, 0x3f62dfcf, v35            ; 0x3f62dfcf=0.8862275f
  a0d4: s_waitcnt vmcnt(0)
  a0d8: v_sub_f32_e32 v64, v67, v36
  a0dc: v_sub_f32_e32 v65, v68, v37
  a0e0: v_sub_f32_e32 v35, v66, v35
  a0e4: v_mul_legacy_f32_e32 v36, 0x3f62dfcf, v36            ; 0x3f62dfcf=0.8862275f
  a0ec: v_mul_legacy_f32_e32 v37, 0x3f62dfcf, v37            ; 0x3f62dfcf=0.8862275f
  a0f4: v_mul_legacy_f32_e32 v64, 0x3f62dfcf, v64            ; 0x3f62dfcf=0.8862275f
  a0fc: v_mul_legacy_f32_e32 v65, 0x3f62dfcf, v65            ; 0x3f62dfcf=0.8862275f
  a104: v_mul_legacy_f32_e32 v35, 0x3f62dfcf, v35            ; 0x3f62dfcf=0.8862275f
  a10c: v_mul_legacy_f32_e32 v63, s70, v63
  a110: v_mul_legacy_f32_e32 v36, s70, v36
  a114: v_mul_legacy_f32_e32 v64, s70, v64
  a118: v_mul_legacy_f32_e32 v37, s70, v37
  a11c: v_mul_legacy_f32_e32 v35, s70, v35
  a120: v_mul_legacy_f32_e32 v65, s70, v65
  a124: v_fmac_f32_e32 v36, v64, v73
  a128: v_fmac_f32_e32 v63, v35, v73
  a12c: v_fmac_f32_e32 v37, v65, v73
  a130: v_mul_legacy_f32_e32 v36, v36, v61
  a134: v_mul_legacy_f32_e32 v35, v63, v61
  a138: v_mul_legacy_f32_e32 v37, v37, v61
  a13c: v_mul_legacy_f32_e32 v36, v36, v74
  a140: v_mul_legacy_f32_e32 v35, v35, v74
  a144: v_mul_legacy_f32_e32 v37, v37, v74
  a148: v_fma_f32 v61, v62, v38, v36
  a150: v_mul_legacy_f32_e32 v65, v58, v36
  a154: v_fma_f32 v60, v60, v38, v35
  a15c: v_mul_legacy_f32_e32 v66, v59, v35
  a160: v_mul_legacy_f32_e32 v64, v57, v37
  a164: v_fma_f32 v35, v50, v38, v37
  a16c: v_fmac_f32_e32 v65, v61, v52
  a170: v_fmac_f32_e32 v66, v60, v51
  a174: v_fmac_f32_e32 v64, v35, v53
  a178: v_fmac_f32_e32 v65, v55, v69
  a17c: v_fmac_f32_e32 v66, v56, v69
  a180: v_fmac_f32_e32 v64, v54, v69
L_a184:
  a184: s_mov_b32 exec_lo, s69
  a188: v_mul_legacy_f32_e32 v35, 0xbfb8aa3b, v40            ; 0xbfb8aa3b=-1.442695f
  a190: v_max_f32_e32 v38, 0x358637bd, v49                   ; 0x358637bd=1e-06f
  a198: v_max_f32_e32 v40, 0x358637bd, v46                   ; 0x358637bd=1e-06f
  a1a0: v_mul_legacy_f32_e32 v36, v35, v49
  a1a4: v_mul_legacy_f32_e32 v37, v35, v46
  a1a8: v_mul_legacy_f32_e32 v35, v35, v42
  a1ac: v_max_f32_e32 v42, 0x358637bd, v42                   ; 0x358637bd=1e-06f
  a1b4: v_rcp_f32_e32 v38, v38
  a1b8: v_exp_f32_e32 v36, v36
  a1bc: v_exp_f32_e32 v37, v37
  a1c0: v_exp_f32_e32 v35, v35
  a1c4: v_sub_f32_e32 v46, 1.0, v36
  a1c8: v_sub_f32_e32 v49, 1.0, v37
  a1cc: v_rcp_f32_e32 v40, v40
  a1d0: v_mul_legacy_f32_e32 v46, v46, v66
  a1d4: v_sub_f32_e32 v50, 1.0, v35
  a1d8: v_rcp_f32_e32 v42, v42
  a1dc: v_mul_legacy_f32_e32 v49, v49, v65
  a1e0: v_mul_legacy_f32_e32 v38, v46, v38
  a1e4: v_mul_legacy_f32_e32 v50, v50, v64
  a1e8: v_mul_legacy_f32_e32 v46, v49, v40
  a1ec: v_fmac_f32_e32 v48, v38, v45
  a1f0: v_mul_legacy_f32_e32 v45, v36, v45
  a1f4: v_mul_legacy_f32_e32 v42, v50, v42
  a1f8: v_fmac_f32_e32 v47, v46, v44
  a1fc: v_mul_legacy_f32_e32 v44, v37, v44
  a200: v_fmac_f32_e32 v41, v42, v43
  a204: v_mul_legacy_f32_e32 v43, v35, v43
L_a208:
  a208: s_mov_b32 exec_lo, s68
  a20c: v_add_f32_e32 v36, -1.0, v44
  a210: v_add_f32_e32 v35, -1.0, v45
  a214: v_add_f32_e32 v37, -1.0, v43
  a218: v_mul_legacy_f32_e32 v44, v47, v34
  a21c: v_mul_legacy_f32_e32 v42, v41, v34
  a220: v_fma_f32 v38, v36, v34, 1.0
  a228: v_fma_f32 v43, v35, v34, 1.0
  a230: v_fma_f32 v35, v37, v34, 1.0
  a238: v_mul_legacy_f32_e32 v37, v48, v34
L_a23c:
  a23c: s_mov_b32 exec_lo, s77
  a240: s_mov_b32 s69, s80
L_a244:
  a244: s_mov_b32 exec_lo, s81
  a248: s_mov_b32 s12, exec_lo
  a24c: v_cmpx_gt_f32_e32 0x461c4000, v18                    ; 0x461c4000=10000f
  a254: s_cbranch_execz 13                                   ; -> L_a28c
  a258: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  a260: s_waitcnt lgkmcnt(0)
  a264: s_buffer_load_dwordx2 s[2:3], s[8:11], 0xa10
  a26c: s_waitcnt lgkmcnt(0)
  a270: v_fma_f32 v34, v18, s2, s3 clamp
  a278: v_max_f32_e32 v41, 0x3d4ccccd, v34                   ; 0x3d4ccccd=0.05f
  a280: v_mul_legacy_f32_e32 v43, v41, v43
  a284: v_mul_legacy_f32_e32 v38, v41, v38
  a288: v_mul_legacy_f32_e32 v35, v41, v35
L_a28c:
  a28c: s_mov_b32 exec_lo, s12
  a290: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  a298: s_waitcnt lgkmcnt(0)
  a29c: s_buffer_load_dword s2, s[8:11], 0x870
  a2a4: s_waitcnt lgkmcnt(0)
  a2a8: v_cmp_ge_f32_e64 s2, v30, |s2|
  a2b0: s_and_b32 vcc_lo, exec_lo, s2
  a2b4: s_cbranch_vccnz 99                                   ; -> L_a444
  a2b8: v_cubema_f32 v34, v14, v13, v12
  a2c0: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  a2c8: v_cubesc_f32 v36, v14, v13, v12
  a2d0: v_cubetc_f32 v40, v14, v13, v12
  a2d8: v_mov_b32_e32 v30, 0x3fc00000                        ; 0x3fc00000=1.5f
  a2e0: v_rcp_f32_e64 v41, |v34|
  a2e8: v_cubeid_f32 v34, v14, v13, v12
  a2f0: s_movk_i32 s16, 0x92
  a2f4: s_mov_b32 s17, 0xc00000
  a2fc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  a304: s_mov_b32 s19, 0
  a308: v_mad_f32 v36, v36, v41, v30
  a310: v_mac_f32_e32 v30, v40, v41
  a314: s_waitcnt lgkmcnt(0)
  a318: image_sample_lz v[45:47], [v36,v30,v34], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  a324: v_nop
  a328: s_load_dwordx4 s[12:15], s[4:5], 0x280
  a330: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  a338: s_waitcnt lgkmcnt(0)
  a33c: s_buffer_load_dwordx2 s[2:3], s[12:15], 0x258
  a344: s_buffer_load_dword s20, s[8:11], 0x918
  a34c: s_load_dwordx4 s[12:15], s[4:5], 0x220
  a354: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x3e0
  a35c: s_waitcnt lgkmcnt(0)
  a360: v_subrev_f32_e32 v40, s3, v28
  a364: v_subrev_f32_e32 v41, s3, v21
  a368: v_subrev_f32_e32 v48, s2, v29
  a36c: v_subrev_f32_e32 v49, s2, v20
  a370: v_add_f32_e32 v50, s20, v16
  a374: v_mul_legacy_f32_e32 v40, v40, v40
  a378: v_mul_legacy_f32_e32 v41, v41, v41
  a37c: v_add_f32_e32 v51, s20, v19
  a380: s_buffer_load_dword s3, s[12:15], 8
  a388: v_fmac_f32_e32 v40, v48, v48
  a38c: v_fmac_f32_e32 v41, v49, v49
  a390: v_fmac_f32_e32 v40, v50, v50
  a394: v_fmac_f32_e32 v41, v51, v51
  a398: v_sqrt_f32_e32 v40, v40
  a39c: v_sqrt_f32_e32 v41, v41
  a3a0: v_subrev_f32_e32 v40, s20, v40
  a3a4: v_subrev_f32_e32 v41, s20, v41
  a3a8: v_subrev_f32_e32 v40, s8, v40
  a3ac: v_subrev_f32_e32 v41, s8, v41
  a3b0: v_mul_legacy_f32_e64 v40, v40, s10 clamp
  a3b8: v_mul_legacy_f32_e64 v41, v41, s10 clamp
  a3c0: v_cmp_lt_f32_e32 vcc_lo, 0, v40
  a3c4: v_cmp_lt_f32_e64 s2, 0, v41
  a3cc: s_xor_b32 s2, vcc_lo, s2
  a3d0: s_waitcnt vmcnt(0), lgkmcnt(0)
  a3d4: v_mul_legacy_f32_e32 v40, s3, v45
  a3d8: v_mul_legacy_f32_e32 v41, s3, v46
  a3dc: v_mul_legacy_f32_e32 v45, s3, v47
  a3e0: s_and_saveexec_b32 s2, s2
  a3e4: s_cbranch_execz 22                                   ; -> L_a440
  a3e8: s_load_dwordx8 s[8:15], s[4:5], 0xa40
  a3f0: s_waitcnt lgkmcnt(0)
  a3f4: image_sample_lz v[46:48], [v36,v30,v34], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  a400: s_waitcnt vmcnt(0)
  a404: v_fma_f32 v30, v46, v37, v40
  a40c: v_fmac_f32_e32 v37, v40, v43
  a410: v_fma_f32 v34, v47, v44, v41
  a418: v_fmac_f32_e32 v44, v41, v38
  a41c: v_fma_f32 v36, v48, v42, v45
  a424: v_fmac_f32_e32 v42, v45, v35
  a428: v_mul_legacy_f32_e32 v43, v46, v43
  a42c: v_mul_legacy_f32_e32 v38, v47, v38
  a430: v_cndmask_b32_e32 v37, v37, v30, vcc_lo
  a434: v_cndmask_b32_e32 v44, v44, v34, vcc_lo
  a438: v_cndmask_b32_e32 v42, v42, v36, vcc_lo
  a43c: v_mul_legacy_f32_e32 v35, v48, v35
L_a440:
  a440: s_mov_b32 exec_lo, s2
L_a444:
  a444: v_add_f32_e32 v36, -1.0, v38
  a448: v_add_f32_e32 v34, -1.0, v43
  a44c: v_add_f32_e32 v35, -1.0, v35
  a450: v_mul_legacy_f32_e32 v37, v37, v33
  a454: v_mul_legacy_f32_e32 v38, v44, v33
  a458: v_mul_legacy_f32_e32 v30, v42, v33
  a45c: v_fma_f32 v34, v34, v33, 1.0
  a464: v_fma_f32 v36, v36, v33, 1.0
  a46c: v_fma_f32 v35, v35, v33, 1.0
L_a474:
  a474: s_lshr_b32 s2, s96, 22
  a478: v_mov_b32_e32 v33, 0
  a47c: v_mov_b32_e32 v42, 1.0
  a480: s_and_b32 s2, 1, s2
  a484: s_cmp_eq_u32 s2, 1
  a488: v_mov_b32_e32 v43, v33
  a48c: v_mov_b32_e32 v41, v42
  a490: v_mov_b32_e32 v40, v42
  a494: v_mov_b32_e32 v44, v33
  a498: s_cselect_b32 s2, exec_lo, 0
  a49c: s_or_b32 s3, s0, s1
  a4a0: s_and_b32 s2, s3, s2
  a4a4: s_and_saveexec_b32 s68, s2
  a4a8: s_cbranch_execz 0xa2f                                ; -> L_cd68
  a4ac: s_andn2_b32 vcc_lo, exec_lo, s0
  a4b0: s_cbranch_vccnz 5                                    ; -> L_a4c8
  a4b4: v_min_f32_e32 v33, v18, v39
  a4b8: v_cmp_lt_f32_e32 vcc_lo, 0, v12
  a4bc: v_mov_b32_e32 v39, 0
  a4c0: v_cndmask_b32_e32 v40, v18, v33, vcc_lo
  a4c4: s_branch 8                                           ; -> L_a4e8
L_a4c8:
  a4c8: v_sub_f32_e32 v33, v18, v39
  a4cc: v_cndmask_b32_e64 v39, 0, v39, s1
  a4d4: v_max_f32_e32 v33, 0x38d1b717, v33                   ; 0x38d1b717=0.0001f
  a4dc: v_cndmask_b32_e64 v40, 0, v33, s1
  a4e4: s_nop 0
L_a4e8:
  a4e8: s_load_dwordx4 s[56:59], s[4:5], 0xbc0
  a4f0: v_readlane_b32 s70, v112, 5
  a4f8: v_fmac_f32_e32 v29, v39, v14
  a4fc: v_fmac_f32_e32 v28, v39, v13
  a500: v_fma_f32 v41, v39, v12, v16
  a508: s_waitcnt lgkmcnt(0)
  a50c: s_buffer_load_dwordx4 s[60:63], s[56:59], 0x730
  a514: s_buffer_load_dword s2, s[56:59], 0x73c
  a51c: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x740
  a524: s_waitcnt lgkmcnt(0)
  a528: v_mov_b32_e32 v33, s62
  a52c: v_mov_b32_e32 v42, s61
  a530: v_mov_b32_e32 v46, s10
  a534: v_mov_b32_e32 v45, s9
  a538: v_mov_b32_e32 v47, s8
  a53c: v_mov_b32_e32 v43, s60
  a540: s_and_b32 s3, s2, 8
  a544: s_cmp_eq_u32 s3, 0
  a548: s_cbranch_scc1 0x67                                  ; -> L_a6e8
  a54c: s_load_dwordx4 s[8:11], s[4:5], 0xc00
  a554: s_movk_i32 s64, 0x92
  a558: s_mov_b32 s65, 0xc00000
  a560: s_mov_b32 s66, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  a568: s_mov_b32 s67, 0
  a56c: s_waitcnt lgkmcnt(0)
  a570: s_buffer_load_dwordx8 s[8:15], s[8:11], null
  a578: s_load_dwordx8 s[24:31], s[4:5], 0x840
  a580: s_load_dwordx8 s[16:23], s[4:5], 0x5e0
  a588: s_load_dwordx8 s[40:47], s[4:5], 0xaa0
  a590: s_load_dwordx8 s[32:39], s[4:5], 0x580
  a598: s_waitcnt lgkmcnt(0)
  a59c: v_rcp_f32_e32 v33, s14
  a5a0: v_subrev_f32_e32 v44, s12, v29
  a5a4: v_subrev_f32_e32 v45, s13, v28
  a5a8: v_subrev_f32_e32 v46, s8, v29
  a5ac: v_subrev_f32_e32 v47, s9, v28
  a5b0: v_rcp_f32_e32 v39, s15
  a5b4: v_fma_f32 v58, -0.5, s14, v29
  a5bc: v_fma_f32 v59, -0.5, s15, v28
  a5c4: v_rcp_f32_e32 v42, s10
  a5c8: v_mul_legacy_f32_e32 v33, v44, v33
  a5cc: v_subrev_f32_e32 v58, s12, v58
  a5d0: v_subrev_f32_e32 v59, s13, v59
  a5d4: v_rcp_f32_e32 v43, s11
  a5d8: v_fma_f32 v39, -v45, v39, 1.0
  a5e0: s_waitcnt vmcnt(0)
  a5e4: v_mul_legacy_f32_e32 v54, v46, v42
  a5e8: v_fma_f32 v55, -v47, v43, 1.0
  a5f0: image_sample_lz v[42:45], [v33,v39], s[24:31], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  a5fc: image_sample_lz v[46:49], [v54,v55], s[16:23], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  a608: image_sample_lz v[50:53], [v33,v39], s[40:47], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  a614: image_sample_lz v[54:57], [v54,v55], s[32:39], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  a620: v_mul_legacy_f32_e64 v33, s14, 0.5
  a628: v_mul_legacy_f32_e64 v39, s15, 0.5
  a630: v_rcp_f32_e32 v33, v33
  a634: v_rcp_f32_e32 v39, v39
  a638: v_mul_legacy_f32_e64 v33, |v58|, v33 clamp
  a640: v_mul_legacy_f32_e64 v39, |v59|, v39 clamp
  a648: v_max_f32_e32 v33, v33, v39
  a64c: v_add_f32_e32 v33, 0xbf4ccccd, v33                   ; 0xbf4ccccd=-0.8f
  a654: v_mul_legacy_f32_e64 v33, 0x40a00001, v33 clamp      ; 0x40a00001=5f
  a660: v_madak_f32 v39, -2.0, v33, 0x40400000               ; 0x40400000=3f
  a668: v_mul_legacy_f32_e32 v33, v33, v33
  a66c: v_mul_legacy_f32_e32 v33, v33, v39
  a670: s_waitcnt vmcnt(2)
  a674: v_sub_f32_e32 v39, v46, v42
  a678: v_sub_f32_e32 v46, v47, v43
  a67c: v_sub_f32_e32 v47, v48, v44
  a680: v_sub_f32_e32 v48, v49, v45
  a684: s_waitcnt vmcnt(0)
  a688: v_sub_f32_e32 v49, v54, v50
  a68c: v_sub_f32_e32 v54, v55, v51
  a690: v_sub_f32_e32 v55, v56, v52
  a694: v_sub_f32_e32 v56, v57, v53
  a698: v_fma_f32 v39, v33, v39, v42
  a6a0: v_fma_f32 v42, v33, v46, v43
  a6a8: v_fmac_f32_e32 v45, v33, v48
  a6ac: v_fma_f32 v46, v33, v49, v50
  a6b4: v_fmac_f32_e32 v44, v33, v47
  a6b8: v_fma_f32 v49, v33, v56, v53
  a6c0: v_fma_f32 v48, v33, v54, v51
  a6c8: v_fma_f32 v50, v33, v55, v52
  a6d0: v_mul_legacy_f32_e32 v43, v39, v45
  a6d4: v_mul_legacy_f32_e32 v42, v42, v45
  a6d8: v_mul_legacy_f32_e32 v33, v44, v45
  a6dc: v_mul_legacy_f32_e32 v47, v46, v49
  a6e0: v_mul_legacy_f32_e32 v45, v48, v49
  a6e4: v_mul_legacy_f32_e32 v46, v50, v49
L_a6e8:
  a6e8: s_and_b32 s3, s2, 40
  a6ec: s_cmp_lg_u32 s3, 40
  a6f0: s_cbranch_scc1 9                                     ; -> L_a718
  a6f4: s_buffer_load_dwordx4 s[8:11], s[56:59], 0x740
  a6fc: v_mul_legacy_f32_e32 v43, s60, v43
  a700: v_mul_legacy_f32_e32 v42, s61, v42
  a704: v_mul_legacy_f32_e32 v33, s62, v33
  a708: s_waitcnt lgkmcnt(0)
  a70c: v_mul_legacy_f32_e32 v47, s8, v47
  a710: v_mul_legacy_f32_e32 v45, s9, v45
  a714: v_mul_legacy_f32_e32 v46, s10, v46
L_a718:
  a718: s_and_b32 s2, s2, 16
  a71c: s_cmp_eq_u32 s2, 0
  a720: s_cbranch_scc1 18                                    ; -> L_a76c
  a724: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  a72c: s_waitcnt lgkmcnt(0)
  a730: s_buffer_load_dwordx8 s[8:15], s[8:11], 0x700
  a738: s_waitcnt lgkmcnt(0)
  a73c: v_sub_f32_e32 v39, s8, v43
  a740: v_sub_f32_e32 v44, s9, v42
  a744: v_sub_f32_e32 v48, s10, v33
  a748: v_sub_f32_e32 v49, s12, v47
  a74c: v_sub_f32_e32 v50, s13, v45
  a750: v_sub_f32_e32 v51, s14, v46
  a754: v_fmac_f32_e32 v43, s11, v39
  a758: v_fmac_f32_e32 v42, s11, v44
  a75c: v_fmac_f32_e32 v33, s11, v48
  a760: v_fmac_f32_e32 v47, s11, v49
  a764: v_fmac_f32_e32 v45, s11, v50
  a768: v_fmac_f32_e32 v46, s11, v51
L_a76c:
  a76c: v_cndmask_b32_e64 v39, 1.0, -1.0, s0
  a774: v_mov_b32_e32 v48, 0xbe99999a                        ; 0xbe99999a=-0.3f
  a77c: v_mul_legacy_f32_e32 v44, v13, v13
  a780: s_mov_b32 s2, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  a788: v_max_f32_e32 v45, v45, v42
  a78c: v_mul_legacy_f32_e32 v49, v12, v39
  a790: v_mul_legacy_f32_e32 v50, -2.0, v39
  a794: v_cndmask_b32_e64 v48, 0x3e99999a, v48, s0           ; 0x3e99999a=0.3f
  a7a0: v_fmac_f32_e32 v44, v14, v14
  a7a4: s_mov_b32 s3, exec_lo
  a7a8: s_mov_b32 s17, 0
  a7ac: v_fma_f32 v58, v50, v49, v12
  a7b4: v_add_f32_e32 v49, s49, v28
  a7b8: v_add_f32_e32 v50, s50, v41
  a7bc: v_add_f32_e32 v52, v58, v48
  a7c0: v_mad_u32_u24 v59, 0xc083c5, v49, s2
  a7cc: v_mad_u32_u24 v60, 0xc083c5, v50, s2
  a7d8: v_fma_f32 v48, v52, v52, v44
  a7e0: s_waitcnt vmcnt(0)
  a7e4: v_rsq_f32_e32 v53, v48
  a7e8: v_mul_legacy_f32_e32 v56, v53, v14
  a7ec: v_mul_legacy_f32_e32 v51, v53, v13
  a7f0: v_mul_legacy_f32_e32 v52, v53, v52
  a7f4: v_max_f32_e64 v48, |v56|, |v51|
  a7fc: v_min_f32_e64 v55, |v56|, |v51|
  a804: v_cmp_lt_f32_e64 vcc_lo, |v56|, |v51|
  a80c: v_add_f32_e32 v48, 0x1f800000, v48                   ; 0x1f800000=f16(0,0.0073242)
  a814: v_rcp_f32_e32 v54, v48
  a818: v_add_f32_e32 v48, s48, v29
  a81c: v_mad_u32_u24 v57, 0xc083c5, v48, s2
  a828: s_mov_b32 s2, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  a830: v_mul_legacy_f32_e32 v54, v55, v54
  a834: v_mad_u32_u24 v55, v59, v60, v57
  a83c: v_fma_f32 v57, v54, s2, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  a848: v_mad_u32_u24 v59, v55, v60, v59
  a850: v_lshrrev_b32_e32 v61, 12, v55
  a854: v_readlane_b32 s2, v112, 3
  a85c: v_fmaak_f32 v57, v57, v54, 0x3db4962e                ; 0x3db4962e=0.08817707f
  a864: v_mad_u32_u24 v60, v55, v59, v60
  a86c: v_lshrrev_b32_e32 v62, 12, v59
  a870: v_xor_b32_e32 v55, v61, v55
  a874: v_fmaak_f32 v57, v57, v54, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  a87c: v_lshrrev_b32_e32 v63, 12, v60
  a880: v_fmaak_f32 v53, v57, v54, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  a888: v_xor_b32_e32 v57, v62, v59
  a88c: v_xor_b32_e32 v59, v63, v60
  a890: v_sub_f32_e64 v60, 1.0, |v52|
  a898: v_and_b32_e32 v63, 0x80000000, v56                   ; 0x80000000=-0f
  a8a0: v_fmaak_f32 v61, v53, v54, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  a8a8: v_mad_u32_u24 v53, v57, v59, v55
  a8b0: v_sqrt_f32_e32 v62, v60
  a8b4: v_fma_f32 v60, s55, v49, s53
  a8bc: v_fmaak_f32 v55, v61, v54, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  a8c4: v_fma_f32 v54, -v61, v54, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  a8d0: v_mad_u32_u24 v57, v53, v59, v57
  a8d8: v_cndmask_b32_e32 v61, v55, v54, vcc_lo
  a8dc: v_cmp_gt_f32_e32 vcc_lo, 0, v52
  a8e0: v_mad_u32_u24 v52, v53, v57, v59
  a8e8: v_and_b32_e32 v57, 0xffffff, v57
  a8f0: v_fma_f32 v55, s55, v48, s52
  a8f8: v_fma_f32 v54, v62, -v61, v62
  a900: v_fma_f32 v59, -v61, v62, 1.0
  a908: v_and_b32_e32 v52, 0xffffff, v52
  a910: v_cvt_f32_u32_e32 v57, v57
  a914: v_cndmask_b32_e32 v59, v54, v59, vcc_lo
  a918: v_cvt_f32_u32_e32 v56, v52
  a91c: v_mul_legacy_f32_e32 v52, 0x33800000, v57            ; 0x33800000=f16(0,0.23438)
  a924: v_mul_legacy_f32_e32 v57, v61, v62
  a928: v_fma_f32 v62, s2, v50, s54
  a930: v_xor_b32_e32 v59, v59, v63
  a934: s_mov_b32 s2, exec_lo
  a938: s_branch 23                                          ; -> L_a998
  a93c: s_nop 0
L_a940:
  a940: s_and_b32 exec_lo, s8, s3
  a944: s_load_dwordx4 s[8:11], s[4:5], 0x280
  a94c: s_add_i32 s17, s17, 1
  a950: s_lshl_b32 s12, s17, 4
  a954: s_add_i32 s13, s12, 0x634
  a95c: s_add_i32 s16, s12, 0x690
  a964: s_waitcnt lgkmcnt(0)
  a968: s_buffer_load_dwordx4 s[12:15], s[8:11], s13
  a970: s_buffer_load_dword s8, s[8:11], s16
  a978: s_waitcnt lgkmcnt(0)
  a97c: v_fma_f32 v55, s15, v48, s12
  a984: v_fma_f32 v60, s15, v49, s13
  a98c: v_fma_f32 v62, s8, v50, s14
  a994: s_nop 0
L_a998:
  a998: s_mov_b32 null, 0
  a99c: v_cmp_lt_f32_e64 s8, |v55|, 1.0
  a9a4: v_cmp_lt_f32_e64 s9, |v60|, 1.0
  a9ac: v_cmp_lt_f32_e64 s10, |v62|, 1.0
  a9b4: v_mov_b32_e32 v65, s17
  a9b8: v_and_b32_e32 v63, 0x7fffffff, v55
  a9c0: v_and_b32_e32 v64, 0x7fffffff, v60
  a9c8: s_and_b32 s8, s8, s9
  a9cc: v_and_b32_e32 v66, 0x7fffffff, v62
  a9d4: s_and_b32 s8, s8, s10
  a9d8: s_cmp_le_u32 s70, s17
  a9dc: s_cselect_b32 s9, exec_lo, 0
  a9e0: s_or_b32 s8, s8, s9
  a9e4: s_and_saveexec_b32 s8, s8
  a9e8: s_andn2_b32 s3, s3, exec_lo
  a9ec: s_cbranch_scc1 -44                                   ; -> L_a940
  a9f0: s_mov_b32 exec_lo, s2
  a9f4: v_sub_f32_e32 v54, 1.0, v54
  a9f8: v_and_b32_e32 v51, 0x80000000, v51                   ; 0x80000000=-0f
  aa00: v_readlane_b32 s2, v112, 4
  aa08: v_and_b32_e32 v53, 0xffffff, v53
  aa10: v_mul_legacy_f32_e32 v56, 0x33800000, v56            ; 0x33800000=f16(0,0.23438)
  aa18: v_cndmask_b32_e32 v54, v57, v54, vcc_lo
  aa1c: v_cvt_f32_u32_e32 v57, v65
  aa20: v_mov_b32_e32 v75, 0
  aa24: v_cvt_f32_u32_e32 v53, v53
  aa28: v_max_f32_e32 v47, v47, v43
  aa2c: v_xor_b32_e32 v61, v54, v51
  aa30: v_fma_f32 v51, v55, 0.5, 0.5
  aa38: v_fma_f32 v55, v62, 0.5, 0.5
  aa40: v_fma_f32 v54, v60, 0.5, 0.5
  aa48: v_cvt_u32_f32_e32 v57, v57
  aa4c: v_max3_f32 v60, v63, v64, v66
  aa54: v_fma_f32 v51, v110, v51, -0.5
  aa5c: v_fma_f32 v55, s2, v55, -0.5
  aa64: v_fma_f32 v54, v110, v54, -0.5
  aa6c: v_cmp_eq_u32_e32 vcc_lo, s70, v57
  aa70: v_mul_legacy_f32_e32 v53, 0x33800000, v53            ; 0x33800000=f16(0,0.23438)
  aa78: v_max_f32_e32 v51, 0, v51
  aa7c: v_max_f32_e32 v55, 0, v55
  aa80: v_max_f32_e32 v54, 0, v54
  aa84: v_cndmask_b32_e32 v60, 0, v60, vcc_lo
  aa88: v_max_f32_e32 v46, v46, v33
  aa8c: v_floor_f32_e32 v67, v51
  aa90: v_floor_f32_e32 v69, v55
  aa94: v_fract_f32_e32 v55, v55
  aa98: v_floor_f32_e32 v68, v54
  aa9c: v_fract_f32_e32 v54, v54
  aaa0: v_fract_f32_e32 v51, v51
  aaa4: v_mov_b32_e32 v76, v75
  aaa8: v_cmp_lt_f32_e32 vcc_lo, v56, v55
  aaac: v_mov_b32_e32 v70, v75
  aab0: v_cmp_lt_f32_e64 s3, v52, v54
  aab8: v_cmp_lt_f32_e64 s2, v53, v51
  aac0: v_mov_b32_e32 v66, v75
  aac4: v_cndmask_b32_e64 v54, 0, 1.0, vcc_lo
  aacc: v_cndmask_b32_e64 v53, 0, 1, vcc_lo
  aad4: v_cndmask_b32_e64 v52, 0, 1, s3
  aadc: v_cndmask_b32_e64 v51, 0, 1, s2
  aae4: s_mov_b32 s28, exec_lo
  aae8: v_sub_f32_e32 v54, v54, v55
  aaec: v_xor_b32_e32 v62, 1, v52
  aaf0: v_mul_legacy_f32_e32 v54, v54, v39
  aaf4: v_cmp_gt_f32_e64 s2, 0, v54
  aafc: v_xor_b32_e32 v54, 1, v51
  ab00: v_cndmask_b32_e64 v63, v52, v62, s2
  ab08: v_cndmask_b32_e64 v56, v51, v54, s2
  ab10: v_cndmask_b32_e64 v63, v63, v52, s2
  ab18: v_cndmask_b32_e64 v56, v56, v51, s2
  ab20: s_xor_b32 s2, vcc_lo, s2
  ab24: v_cndmask_b32_e64 v65, 0, 1.0, s2
  ab2c: v_cndmask_b32_e64 v64, 0, 1, s2
  ab34: v_sub_f32_e32 v65, v65, v55
  ab38: v_mul_legacy_f32_e32 v65, v65, v39
  ab3c: v_cmp_gt_f32_e32 vcc_lo, 0, v65
  ab40: v_cndmask_b32_e32 v64, v64, v53, vcc_lo
  ab44: v_xor_b32_e32 v53, 1, v53
  ab48: v_cndmask_b32_e32 v63, v63, v62, vcc_lo
  ab4c: v_cvt_f32_ubyte0_e32 v65, v64
  ab50: v_sub_f32_e32 v65, v65, v55
  ab54: v_mul_legacy_f32_e32 v65, v65, v39
  ab58: v_cmp_gt_f32_e64 s2, 0, v65
  ab60: v_mov_b32_e32 v65, v75
  ab64: s_or_b32 vcc_lo, s2, vcc_lo
  ab68: v_cndmask_b32_e64 v52, v63, v52, s2
  ab70: v_cndmask_b32_e32 v54, v56, v54, vcc_lo
  ab74: v_cndmask_b32_e64 v56, v64, v53, s2
  ab7c: v_mov_b32_e32 v64, v75
  ab80: v_cvt_f32_ubyte0_e32 v63, v56
  ab84: v_sub_f32_e32 v55, v63, v55
  ab88: v_mov_b32_e32 v63, 0
  ab8c: v_mul_legacy_f32_e32 v55, v55, v39
  ab90: v_cmp_gt_f32_e32 vcc_lo, 0, v55
  ab94: v_cndmask_b32_e32 v55, v52, v62, vcc_lo
  ab98: v_cndmask_b32_e32 v51, v54, v51, vcc_lo
  ab9c: v_cndmask_b32_e32 v56, v56, v53, vcc_lo
  aba0: v_mov_b32_e32 v62, v75
  aba4: v_mov_b32_e32 v52, v75
  aba8: v_mov_b32_e32 v53, v75
  abac: v_mov_b32_e32 v54, v75
  abb0: v_cmpx_gt_f32_e32 1.0, v60
  abb4: s_cbranch_execz 0x134                                ; -> L_b088
  abb8: v_cvt_i32_f32_e32 v52, v67
  abbc: v_cvt_i32_f32_e32 v53, v68
  abc0: s_add_i32 s29, s74, -1
  abc4: v_cvt_i32_f32_e32 v54, v69
  abc8: s_load_dwordx4 s[12:15], s[4:5], 0x2c0
  abd0: v_add_nc_u32_e32 v62, v51, v52
  abd4: v_add_nc_u32_e32 v63, v55, v53
  abd8: s_mul_i32 s2, s74, s74
  abdc: v_add_nc_u32_e32 v64, v56, v54
  abe0: s_add_i32 s30, s75, -1
  abe4: v_med3_i32 v62, v62, 0, s29
  abec: v_med3_i32 v63, v63, 0, s29
  abf4: s_mul_i32 s2, s2, s75
  abf8: v_med3_i32 v64, v64, 0, s30
  ac00: s_load_dwordx4 s[8:11], s[4:5], 0x420
  ac08: v_mul_lo_u32 v62, s75, v62
  ac10: v_mul_lo_u32 v66, s75, v63
  ac18: v_mul_lo_u32 v57, s2, v57
  ac20: v_mov_b32_e32 v65, 0
  ac24: v_mov_b32_e32 v63, 0
  ac28: v_mul_lo_u32 v62, v62, s74
  ac30: v_add_nc_u32_e32 v64, v66, v64
  ac34: v_mov_b32_e32 v68, v65
  ac38: v_mov_b32_e32 v71, v65
  ac3c: v_mov_b32_e32 v72, v65
  ac40: v_mov_b32_e32 v73, v65
  ac44: v_mov_b32_e32 v69, v65
  ac48: v_mov_b32_e32 v70, v65
  ac4c: v_add3_u32 v62, v64, v62, v57
  ac54: v_mov_b32_e32 v74, v65
  ac58: s_waitcnt lgkmcnt(0)
  ac5c: buffer_load_format_x v67, v62, s[12:15], 0 idxen
  ac64: buffer_load_format_x v62, v62, s[8:11], 0 idxen
  ac6c: s_waitcnt vmcnt(1)
  ac70: v_lshrrev_b32_e32 v64, 29, v67
  ac74: v_bfe_u32 v66, v67, 29, 1
  ac7c: s_waitcnt vmcnt(0)
  ac80: v_cmp_gt_f32_e64 s2, 1.0, v62
  ac88: v_cmp_lt_f32_e64 s9, 0, v62
  ac90: v_cmp_eq_u32_e32 vcc_lo, -1, v67
  ac94: v_and_b32_e32 v64, 1, v64
  ac98: v_cmp_eq_u32_e64 s8, 0, v66
  aca0: v_and_b32_e32 v66, 0x1ffff, v67
  aca8: v_cndmask_b32_e64 v62, 0, 1.0, s9
  acb0: v_cmp_eq_u32_e64 s3, 1, v64
  acb8: s_and_b32 s2, s8, s2
  acbc: v_cndmask_b32_e64 v64, 0, 1.0, s2
  acc4: s_or_b32 s2, vcc_lo, s3
  acc8: s_xor_b32 s2, s2, -1
  accc: s_and_saveexec_b32 s31, s2
  acd0: s_cbranch_execz 62                                   ; -> L_adcc
  acd4: s_load_dwordx4 s[16:19], s[4:5], 0x100
  acdc: s_load_dwordx4 s[20:23], s[4:5], 0x280
  ace4: s_load_dwordx4 s[24:27], s[4:5], 0x220
  acec: v_and_b32_e32 v65, 0x7f, v67
  acf4: v_lshrrev_b32_e32 v63, 7, v66
  acf8: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  ad00: v_fma_f32 v67, v59, 4.0, 4.0
  ad08: v_fma_f32 v68, v61, 4.0, 4.0
  ad10: v_mul_u32_u24_e32 v65, 10, v65
  ad14: v_mul_u32_u24_e32 v63, 10, v63
  ad18: v_or_b32_e32 v65, 1, v65
  ad1c: v_or_b32_e32 v63, 1, v63
  ad20: v_cvt_f32_u32_e32 v65, v65
  ad24: v_cvt_f32_u32_e32 v63, v63
  ad28: s_waitcnt lgkmcnt(0)
  ad2c: s_buffer_load_dword s24, s[24:27], 8
  ad34: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x6d4
  ad3c: v_add_f32_e32 v63, v68, v63
  ad40: v_add_f32_e32 v65, v67, v65
  ad44: buffer_load_dwordx2 v[67:68], v66, s[16:19], 0 idxen
  ad4c: v_nop
  ad50: s_mov_b32 s19, 0
  ad54: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  ad5c: s_mov_b32 s17, 0xc00000
  ad64: s_movk_i32 s16, 0x92
  ad68: s_waitcnt lgkmcnt(0)
  ad6c: v_mul_legacy_f32_e32 v65, s2, v65
  ad70: v_mul_legacy_f32_e32 v63, s3, v63
  ad74: s_mov_b32 s2, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  ad7c: image_sample_lz v[75:77], [v65,v63], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  ad88: v_mov_b32_e32 v63, v66
  ad8c: v_mov_b32_e32 v65, 1.0
  ad90: s_waitcnt vmcnt(1)
  ad94: v_fma_mix_f32 v69, v68, s2, 0 op_sel_hi:[1,0,0]
  ad9c: v_fma_mix_f32 v71, v67, s2, 0 op_sel_hi:[1,0,0]
  ada4: v_fma_mix_f32 v67, v67, s2, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  adac: v_mov_b32_e32 v68, v62
  adb0: v_mul_legacy_f32_e32 v69, s24, v69
  adb4: v_mul_legacy_f32_e32 v74, s24, v71
  adb8: v_mul_legacy_f32_e32 v70, s24, v67
  adbc: s_waitcnt vmcnt(0)
  adc0: v_mul_legacy_f32_e32 v71, s24, v77
  adc4: v_mul_legacy_f32_e32 v72, s24, v76
  adc8: v_mul_legacy_f32_e32 v73, s24, v75
L_adcc:
  adcc: s_mov_b32 exec_lo, s31
  add0: s_mov_b32 s31, exec_lo
  add4: v_cmpx_gt_f32_e32 0x3c23d70a, v65                    ; 0x3c23d70a=0.01f
  addc: s_cbranch_execz 0x9a                                 ; -> L_b048
  ade0: v_fma_f32 v66, v59, 4.0, 4.0
  ade8: v_fma_f32 v67, v61, 4.0, 4.0
  adf0: s_mov_b32 s32, exec_lo
  adf4: s_mov_b32 s33, exec_lo
  adf8: s_mov_b32 s36, 0
  adfc: s_branch 2                                           ; -> L_ae08
L_ae00:
  ae00: s_and_b32 exec_lo, s2, s33
  ae04: s_nop 0
L_ae08:
  ae08: s_lshr_b32 s8, s36, 2
  ae0c: s_bfe_u32 s9, s36, 0x10001
  ae14: s_and_b32 s12, s36, 1
  ae18: v_cmp_ne_u32_e32 vcc_lo, s8, v51
  ae1c: v_cmp_ne_u32_e64 s2, s9, v55
  ae24: v_cmp_ne_u32_e64 s3, s12, v56
  ae2c: s_or_b32 s2, vcc_lo, s2
  ae30: s_or_b32 s2, s3, s2
  ae34: s_and_saveexec_b32 s34, s2
  ae38: s_cbranch_execz 0x79                                 ; -> L_b020
  ae3c: s_nop 0
  ae40: v_add_nc_u32_e32 v62, s8, v52
  ae44: v_add_nc_u32_e32 v63, s9, v53
  ae48: v_add_nc_u32_e32 v64, s12, v54
  ae4c: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  ae54: s_load_dwordx4 s[12:15], s[4:5], 0x420
  ae5c: v_med3_i32 v62, v62, 0, s29
  ae64: v_med3_i32 v63, v63, 0, s29
  ae6c: v_med3_i32 v64, v64, 0, s30
  ae74: v_mov_b32_e32 v65, 0
  ae78: v_mul_lo_u32 v62, s75, v62
  ae80: v_mul_lo_u32 v63, s75, v63
  ae88: v_mov_b32_e32 v74, v65
  ae8c: v_mov_b32_e32 v70, v65
  ae90: v_mov_b32_e32 v69, v65
  ae94: v_mov_b32_e32 v73, v65
  ae98: v_mov_b32_e32 v72, v65
  ae9c: v_mul_lo_u32 v62, v62, s74
  aea4: v_add_nc_u32_e32 v63, v63, v64
  aea8: v_mov_b32_e32 v71, v65
  aeac: v_mov_b32_e32 v68, v65
  aeb0: v_add3_u32 v62, v63, v62, v57
  aeb8: s_waitcnt lgkmcnt(0)
  aebc: buffer_load_format_x v76, v62, s[8:11], 0 idxen
  aec4: buffer_load_format_x v62, v62, s[12:15], 0 idxen
  aecc: s_waitcnt vmcnt(1)
  aed0: v_lshrrev_b32_e32 v63, 29, v76
  aed4: v_bfe_u32 v64, v76, 29, 1
  aedc: s_waitcnt vmcnt(0)
  aee0: v_cmp_gt_f32_e64 s8, 1.0, v62
  aee8: v_cmp_lt_f32_e64 s3, 0, v62
  aef0: v_cmp_eq_u32_e32 vcc_lo, -1, v76
  aef4: v_and_b32_e32 v63, 1, v63
  aef8: v_cmp_eq_u32_e64 s9, 0, v64
  af00: v_and_b32_e32 v75, 0x1ffff, v76
  af08: v_cndmask_b32_e64 v62, 0, 1.0, s3
  af10: v_cmp_eq_u32_e64 s2, 1, v63
  af18: s_and_b32 s8, s9, s8
  af1c: v_mov_b32_e32 v63, 0
  af20: v_cndmask_b32_e64 v64, 0, 1.0, s8
  af28: s_or_b32 s2, vcc_lo, s2
  af2c: s_xor_b32 s2, s2, -1
  af30: s_and_saveexec_b32 s35, s2
  af34: s_cbranch_execz 58                                   ; -> L_b020
  af38: s_load_dwordx4 s[16:19], s[4:5], 0x100
  af40: s_load_dwordx4 s[20:23], s[4:5], 0x280
  af48: s_load_dwordx4 s[24:27], s[4:5], 0x220
  af50: v_lshrrev_b32_e32 v63, 7, v75
  af54: v_and_b32_e32 v65, 0x7f, v76
  af5c: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  af64: v_mul_u32_u24_e32 v63, 10, v63
  af68: v_mul_u32_u24_e32 v65, 10, v65
  af6c: v_or_b32_e32 v63, 1, v63
  af70: v_or_b32_e32 v65, 1, v65
  af74: v_cvt_f32_u32_e32 v63, v63
  af78: v_cvt_f32_u32_e32 v65, v65
  af7c: s_waitcnt lgkmcnt(0)
  af80: buffer_load_dwordx2 v[68:69], v75, s[16:19], 0 idxen
  af88: v_nop
  af8c: s_mov_b32 s19, 0
  af90: s_buffer_load_dword s24, s[24:27], 8
  af98: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x6d4
  afa0: v_add_f32_e32 v63, v67, v63
  afa4: v_add_f32_e32 v65, v66, v65
  afa8: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  afb0: s_mov_b32 s17, 0xc00000
  afb8: s_movk_i32 s16, 0x92
  afbc: s_waitcnt lgkmcnt(0)
  afc0: v_mul_legacy_f32_e32 v65, s2, v65
  afc4: v_mul_legacy_f32_e32 v63, s3, v63
  afc8: s_mov_b32 s2, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  afd0: image_sample_lz v[76:78], [v65,v63], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  afdc: v_mov_b32_e32 v63, v75
  afe0: v_mov_b32_e32 v65, 1.0
  afe4: s_waitcnt vmcnt(1)
  afe8: v_fma_mix_f32 v70, v68, s2, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  aff0: v_fma_mix_f32 v71, v68, s2, 0 op_sel_hi:[1,0,0]
  aff8: v_fma_mix_f32 v69, v69, s2, 0 op_sel_hi:[1,0,0]
  b000: v_mov_b32_e32 v68, v62
  b004: v_mul_legacy_f32_e32 v70, s24, v70
  b008: v_mul_legacy_f32_e32 v74, s24, v71
  b00c: v_mul_legacy_f32_e32 v69, s24, v69
  b010: s_waitcnt vmcnt(0)
  b014: v_mul_legacy_f32_e32 v71, s24, v78
  b018: v_mul_legacy_f32_e32 v72, s24, v77
  b01c: v_mul_legacy_f32_e32 v73, s24, v76
L_b020:
  b020: s_mov_b32 exec_lo, s34
  b024: s_add_i32 s36, s36, 1
  b028: v_cmp_le_f32_e32 vcc_lo, 0x3c23d70a, v65             ; 0x3c23d70a=0.01f
  b030: s_cmp_gt_u32 s36, 7
  b034: s_cselect_b32 s2, exec_lo, 0
  b038: s_or_b32 s2, vcc_lo, s2
  b03c: s_and_saveexec_b32 s2, s2
  b040: s_andn2_b32 s33, s33, exec_lo
  b044: s_cbranch_scc1 -146                                  ; -> L_ae00
L_b048:
  b048: s_mov_b32 exec_lo, s31
  b04c: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v65             ; 0x3c23d70a=0.01f
  b054: v_cndmask_b32_e64 v75, 0, 1.0, vcc_lo
  b05c: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v64             ; 0x3c23d70a=0.01f
  b064: v_mul_legacy_f32_e32 v66, v75, v73
  b068: v_cndmask_b32_e64 v76, 0, 1.0, vcc_lo
  b070: v_mul_legacy_f32_e32 v53, v75, v70
  b074: v_mul_legacy_f32_e32 v65, v75, v72
  b078: v_mul_legacy_f32_e32 v64, v75, v71
  b07c: v_mul_legacy_f32_e32 v54, v75, v74
  b080: v_mul_legacy_f32_e32 v52, v75, v69
  b084: v_mul_legacy_f32_e32 v70, v76, v68
L_b088:
  b088: s_mov_b32 exec_lo, s28
  b08c: v_cmp_eq_f32_e32 vcc_lo, 0, v75
  b090: s_mov_b32 s2, exec_lo
  b094: v_cndmask_b32_e32 v51, v70, v62, vcc_lo
  b098: v_cmpx_eq_f32_e32 0, v76
  b09c: v_mov_b32_e32 v51, 0
  b0a0: s_mov_b32 s3, exec_lo
  b0a4: v_cmpx_lt_f32_e32 1.0, v60
  b0a8: v_add_f32_e32 v51, 0xbf733333, v60                   ; 0xbf733333=-0.95f
  b0b0: v_mul_legacy_f32_e64 v51, 0x419ffffe, v51 clamp      ; 0x419ffffe=20f
  b0bc: s_mov_b32 exec_lo, s2
  b0c0: v_mov_b32_e32 v56, 0
  b0c4: s_and_b32 vcc_lo, exec_lo, s0
  b0c8: v_mov_b32_e32 v57, v56
  b0cc: v_mov_b32_e32 v55, v56
  b0d0: s_cbranch_vccnz 0x1ec                                ; -> L_b884
  b0d4: s_load_dwordx4 s[16:19], s[4:5], 0x280
  b0dc: v_lshrrev_b32_e32 v55, 7, v63
  b0e0: v_and_b32_e32 v57, 0x7f, v63
  b0e8: s_load_dwordx8 s[8:15], s[4:5], 0x820
  b0f0: v_fma_f32 v59, v59, 4.0, 4.0
  b0f8: v_cmp_gt_f32_e32 vcc_lo, 1.0, v60
  b0fc: v_lshlrev_b32_e32 v56, 1, v55
  b100: v_lshl_add_u32 v55, v55, 3, v56
  b108: v_mul_u32_u24_e32 v56, 10, v57
  b10c: v_fma_f32 v57, v61, 4.0, 4.0
  b114: v_or_b32_e32 v55, 1, v55
  b118: v_or_b32_e32 v56, 1, v56
  b11c: s_waitcnt lgkmcnt(0)
  b120: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x6d4
  b128: v_cvt_f32_u32_e32 v55, v55
  b12c: v_cvt_f32_u32_e32 v56, v56
  b130: s_mov_b32 s19, 0
  b134: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  b13c: s_mov_b32 s17, 0xc00000
  b144: v_add_f32_e32 v55, v57, v55
  b148: v_add_f32_e32 v56, v59, v56
  b14c: s_movk_i32 s16, 0x92
  b150: s_waitcnt lgkmcnt(0)
  b154: v_mul_legacy_f32_e32 v56, s2, v56
  b158: v_mul_legacy_f32_e32 v55, s3, v55
  b15c: s_mov_b32 s2, exec_lo
  b160: image_sample_lz v55, [v56,v55], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  b16c: v_mov_b32_e32 v56, 0
  b170: v_mov_b32_e32 v57, v56
  b174: s_waitcnt vmcnt(0)
  b178: v_add_f32_e32 v55, 0xc47a0000, v55                   ; 0xc47a0000=-1000f
  b180: v_mul_legacy_f32_e64 v55, 0x3a83126f, v55 clamp      ; 0x3a83126f=0.001f
  b18c: v_cndmask_b32_e32 v59, 1.0, v55, vcc_lo
  b190: v_mov_b32_e32 v55, v56
  b194: v_cmpx_gt_f32_e32 1.0, v59
  b198: v_sub_f32_e32 v56, 1.0, v59
  b19c: v_mul_legacy_f32_e32 v55, v56, v66
  b1a0: v_mul_legacy_f32_e32 v57, v56, v65
  b1a4: v_mul_legacy_f32_e32 v56, v56, v64
  b1a8: s_mov_b32 exec_lo, s2
  b1ac: s_mov_b32 s36, exec_lo
  b1b0: v_cmpx_lt_f32_e32 0, v59
  b1b4: s_cbranch_execz 0x1a6                                ; -> L_b850
  b1b8: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  b1c0: s_waitcnt lgkmcnt(0)
  b1c4: s_buffer_load_dword s37, s[8:11], 0x918
  b1cc: s_buffer_load_dwordx4 s[24:27], s[8:11], 0x3e0
  b1d4: s_waitcnt lgkmcnt(0)
  b1d8: s_mov_b32 s25, exec_lo
  b1dc: v_add_f32_e32 v60, s37, v41
  b1e0: v_mul_legacy_f32_e32 v60, v60, v60
  b1e4: v_cmpx_gt_f32_e32 0, v58
  b1e8: s_cbranch_execz 94                                   ; -> L_b364
  b1ec: s_load_dwordx4 s[32:35], s[4:5], 0x2e0
  b1f4: s_load_dwordx8 s[8:15], s[4:5], 0x520
  b1fc: s_load_dwordx4 s[16:19], s[4:5], 0x220
  b204: s_load_dwordx4 s[20:23], s[4:5], 0x280
  b20c: v_rcp_f32_e64 v62, -v58
  b214: v_max_f32_e32 v61, 0, v41
  b218: s_movk_i32 s28, 0x92
  b21c: s_mov_b32 s29, 0xc00000
  b224: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  b22c: s_mov_b32 s31, 0
  b230: v_mul_legacy_f32_e32 v61, v61, v62
  b234: v_fma_f32 v62, v61, v14, v29
  b23c: s_waitcnt lgkmcnt(0)
  b240: s_buffer_load_dwordx2 s[2:3], s[32:35], 0x6ec
  b248: s_buffer_load_dwordx2 s[32:33], s[32:35], 0x6e0
  b250: v_fma_f32 v61, v61, v13, v28
  b258: s_waitcnt lgkmcnt(0)
  b25c: v_mov_b32_e32 v63, s3
  b260: v_fma_f32 v62, s32, v62, s2
  b268: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x258
  b270: v_fmac_f32_e32 v63, s33, v61
  b274: image_sample_lz v[61:63], [v62,v63], s[8:15], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  b280: s_waitcnt lgkmcnt(0)
  b284: v_subrev_f32_e32 v64, s3, v28
  b288: v_subrev_f32_e32 v65, s2, v29
  b28c: s_buffer_load_dword s3, s[16:19], 8
  b294: s_mov_b32 s2, exec_lo
  b298: v_fmac_f32_e32 v60, v64, v64
  b29c: v_fmac_f32_e32 v60, v65, v65
  b2a0: v_sqrt_f32_e32 v60, v60
  b2a4: v_subrev_f32_e32 v60, s37, v60
  b2a8: v_subrev_f32_e32 v60, s24, v60
  b2ac: v_mul_legacy_f32_e64 v64, v60, s26 clamp
  b2b4: s_waitcnt vmcnt(0), lgkmcnt(0)
  b2b8: v_mul_legacy_f32_e32 v60, s3, v61
  b2bc: v_mul_legacy_f32_e32 v61, s3, v62
  b2c0: v_mul_legacy_f32_e32 v62, s3, v63
  b2c4: v_cmpx_lt_f32_e32 0, v64
  b2c8: s_cbranch_execz 37                                   ; -> L_b360
  b2cc: v_cubema_f32 v63, v14, v13, v58
  b2d4: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  b2dc: s_load_dwordx8 s[16:23], s[4:5], 0xa40
  b2e4: v_cubetc_f32 v64, v14, v13, v58
  b2ec: v_cubesc_f32 v65, v14, v13, v58
  b2f4: v_rcp_f32_e64 v63, |v63|
  b2fc: v_mov_b32_e32 v66, 0x3fc00000                        ; 0x3fc00000=1.5f
  b304: v_cubeid_f32 v58, v14, v13, v58
  b30c: v_mad_f32 v67, v65, v63, v66
  b314: v_mac_f32_e32 v66, v64, v63
  b318: s_waitcnt lgkmcnt(0)
  b31c: image_sample_lz v[63:65], [v67,v66,v58], s[8:15], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  b328: image_sample_lz v[66:68], [v67,v66,v58], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  b334: s_waitcnt vmcnt(1)
  b338: v_mul_legacy_f32_e32 v58, s3, v63
  b33c: v_mul_legacy_f32_e32 v63, s3, v64
  b340: v_mul_legacy_f32_e32 v64, s3, v65
  b344: s_waitcnt vmcnt(0)
  b348: v_fmac_f32_e32 v58, v66, v60
  b34c: v_fmac_f32_e32 v63, v67, v61
  b350: v_fmac_f32_e32 v64, v68, v62
  b354: v_mov_b32_e32 v60, v58
  b358: v_mov_b32_e32 v61, v63
  b35c: v_mov_b32_e32 v62, v64
L_b360:
  b360: s_mov_b32 exec_lo, s2
L_b364:
  b364: s_andn2_b32 exec_lo, s25, exec_lo
  b368: s_cbranch_execz 0x135                                ; -> L_b840
  b36c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  b374: s_waitcnt lgkmcnt(0)
  b378: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x258
  b380: s_waitcnt lgkmcnt(0)
  b384: v_subrev_f32_e32 v61, s3, v28
  b388: v_subrev_f32_e32 v62, s2, v29
  b38c: s_mov_b32 s2, exec_lo
  b390: v_fmac_f32_e32 v60, v61, v61
  b394: v_mul_legacy_f32_e32 v61, v49, v49
  b398: v_fmac_f32_e32 v60, v62, v62
  b39c: v_fmac_f32_e32 v61, v48, v48
  b3a0: v_sqrt_f32_e32 v60, v60
  b3a4: v_fmac_f32_e32 v61, v50, v50
  b3a8: v_subrev_f32_e32 v60, s37, v60
  b3ac: v_subrev_f32_e32 v62, s24, v60
  b3b0: v_sqrt_f32_e32 v60, v61
  b3b4: v_mov_b32_e32 v61, 0
  b3b8: v_mul_legacy_f32_e64 v62, v62, s26 clamp
  b3c0: v_cmpx_ge_f32_e32 0, v62
  b3c4: v_add_f32_e32 v61, 0xc2c80000, v60                   ; 0xc2c80000=-100f
  b3cc: v_mul_legacy_f32_e64 v61, 0x3ca3d70a, v61 clamp      ; 0x3ca3d70a=0.02f
  b3d8: s_mov_b32 exec_lo, s2
  b3dc: v_mov_b32_e32 v62, 0
  b3e0: s_mov_b32 s24, exec_lo
  b3e4: v_mov_b32_e32 v63, v62
  b3e8: v_mov_b32_e32 v64, v62
  b3ec: v_cmpx_lt_f32_e32 0, v61
  b3f0: s_cbranch_execz 0xc2                                 ; -> L_b6fc
  b3f4: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  b3fc: v_mov_b32_e32 v62, 0
  b400: v_mov_b32_e32 v65, v62
  b404: v_mov_b32_e32 v64, v62
  b408: s_waitcnt lgkmcnt(0)
  b40c: s_buffer_load_dwordx2 s[20:21], s[8:11], 0xadc
  b414: s_waitcnt lgkmcnt(0)
  b418: v_cvt_f32_u32_e32 v63, s20
  b41c: v_rcp_iflag_f32_e32 v66, v63
  b420: v_fma_f32 v66, v66, 0.5, 1.0
  b428: v_mul_legacy_f32_e32 v66, s21, v66
  b42c: v_cmp_gt_f32_e64 s2, |v48|, v66
  b434: v_cmp_gt_f32_e64 s3, |v49|, v66
  b43c: s_or_b32 s2, s2, s3
  b440: s_xor_b32 s2, s2, -1
  b444: s_and_saveexec_b32 s26, s2
  b448: s_cbranch_execz 0xa8                                 ; -> L_b6ec
  b44c: v_rcp_f32_e32 v62, v63
  b450: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  b458: s_sub_i32 s3, 0, s20
  b45c: v_add_f32_e64 v70, |v14|, v58
  b464: v_add_f32_e64 v71, v13, v14 div:2
  b46c: v_rcp_f32_e32 v64, s21
  b470: s_mov_b32 s23, 0
  b474: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  b47c: v_add_f32_e64 v70, v70, |v13|
  b484: v_mul_legacy_f32_e32 v62, 0x4f7ffffe, v62
  b48c: v_cvt_u32_f32_e32 v62, v62
  b490: v_fma_f32 v65, v29, v64, 1.0
  b498: v_fma_f32 v64, v28, v64, 1.0
  b4a0: v_readfirstlane_b32 s2, v62
  b4a4: v_fma_f32 v75, v63, v65, -0.5
  b4ac: v_fma_f32 v74, v63, v64, -0.5
  b4b4: s_mul_i32 s3, s3, s2
  b4b8: v_cvt_i32_f32_e32 v62, v75
  b4bc: v_cvt_i32_f32_e32 v63, v74
  b4c0: s_mul_hi_u32 s3, s2, s3
  b4c4: v_fract_f32_e32 v75, v75
  b4c8: s_add_i32 s2, s2, s3
  b4cc: v_add_nc_u32_e32 v66, 1, v62
  b4d0: v_mul_hi_u32 v64, v63, s2
  b4d8: v_mul_hi_u32 v65, v62, s2
  b4e0: v_add_nc_u32_e32 v68, 1, v63
  b4e4: s_waitcnt lgkmcnt(0)
  b4e8: s_buffer_load_dword s3, s[8:11], 0xb10
  b4f0: v_mul_hi_u32 v67, v66, s2
  b4f8: s_load_dwordx4 s[16:19], s[4:5], 0x220
  b500: s_load_dwordx8 s[8:15], s[4:5], 0x880
  b508: v_mul_hi_u32 v69, v68, s2
  b510: v_mul_lo_u32 v64, v64, s20
  b518: v_mul_lo_u32 v65, v65, s20
  b520: v_fract_f32_e32 v74, v74
  b524: v_sub_f32_e32 v77, 1.0, v75
  b528: v_mul_lo_u32 v67, v67, s20
  b530: v_sub_f32_e32 v76, 1.0, v74
  b534: v_sub_nc_u32_e32 v63, v63, v64
  b538: v_sub_nc_u32_e32 v62, v62, v65
  b53c: v_mul_lo_u32 v64, v69, s20
  b544: v_rcp_f32_e32 v65, v70
  b548: v_sub_nc_u32_e32 v66, v66, v67
  b54c: v_subrev_nc_u32_e32 v69, s20, v63
  b550: v_cmp_le_u32_e32 vcc_lo, s20, v63
  b554: v_subrev_nc_u32_e32 v67, s20, v62
  b558: v_cmp_le_u32_e64 s2, s20, v62
  b560: v_sub_f32_e64 v70, v14, v13 div:2
  b568: v_sub_nc_u32_e32 v64, v68, v64
  b56c: v_cndmask_b32_e32 v63, v63, v69, vcc_lo
  b570: v_cmp_le_u32_e32 vcc_lo, s20, v66
  b574: v_cndmask_b32_e64 v62, v62, v67, s2
  b57c: v_subrev_nc_u32_e32 v67, s20, v66
  b580: v_fma_f32 v68, v71, v65, 0.5
  b588: s_waitcnt lgkmcnt(0)
  b58c: v_cvt_f32_u32_e32 v69, s3
  b590: v_fma_f32 v65, v70, v65, 0.5
  b598: s_mul_i32 s21, s3, s20
  b59c: v_cndmask_b32_e32 v66, v66, v67, vcc_lo
  b5a0: v_subrev_nc_u32_e32 v67, s20, v64
  b5a4: v_cmp_le_u32_e64 s2, s20, v64
  b5ac: v_subrev_nc_u32_e32 v70, s20, v63
  b5b0: v_cmp_le_u32_e64 s3, s20, v63
  b5b8: v_subrev_nc_u32_e32 v71, s20, v62
  b5bc: v_cmp_le_u32_e32 vcc_lo, s20, v62
  b5c0: v_cndmask_b32_e64 v64, v64, v67, s2
  b5c8: v_cvt_f32_u32_e32 v72, s21
  b5cc: v_cndmask_b32_e64 v63, v63, v70, s3
  b5d4: v_mul_legacy_f32_e32 v65, v65, v69
  b5d8: v_cndmask_b32_e32 v62, v62, v71, vcc_lo
  b5dc: v_add_f32_e32 v73, -0.5, v69
  b5e0: v_mul_legacy_f32_e32 v68, v68, v69
  b5e4: v_subrev_nc_u32_e32 v67, s20, v66
  b5e8: v_cmp_le_u32_e32 vcc_lo, s20, v66
  b5ec: v_rcp_iflag_f32_e32 v71, v72
  b5f0: v_med3_f32 v70, v65, 0.5, v73
  b5f8: v_cvt_f32_i32_e32 v63, v63
  b5fc: v_med3_f32 v68, v68, 0.5, v73
  b604: v_cndmask_b32_e32 v65, v66, v67, vcc_lo
  b608: v_cvt_f32_i32_e32 v62, v62
  b60c: v_subrev_nc_u32_e32 v66, s20, v64
  b610: v_cmp_le_u32_e32 vcc_lo, s20, v64
  b614: v_fma_f32 v63, v69, v63, v70
  b61c: v_cvt_f32_i32_e32 v65, v65
  b620: v_fma_f32 v62, v69, v62, v68
  b628: s_mov_b32 s21, 0xc00000
  b630: v_cndmask_b32_e32 v64, v64, v66, vcc_lo
  b634: s_movk_i32 s20, 0x92
  b638: v_fmac_f32_e32 v68, v69, v65
  b63c: v_mul_legacy_f32_e32 v72, v62, v71
  b640: v_mul_legacy_f32_e32 v65, v63, v71
  b644: v_cvt_f32_i32_e32 v64, v64
  b648: v_mul_legacy_f32_e32 v78, v76, v77
  b64c: v_mul_legacy_f32_e32 v73, v68, v71
  b650: s_buffer_load_dword s2, s[16:19], 8
  b658: v_mul_legacy_f32_e32 v76, v76, v75
  b65c: v_fmac_f32_e32 v70, v69, v64
  b660: image_sample_lz v[62:64], [v72,v65], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  b66c: image_sample_lz v[65:67], [v73,v65], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  b678: v_mul_legacy_f32_e32 v71, v70, v71
  b67c: image_sample_lz v[68:70], [v72,v71], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  b688: image_sample_lz v[71:73], [v73,v71], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  b694: s_waitcnt vmcnt(3)
  b698: v_mul_legacy_f32_e32 v64, v64, v78
  b69c: v_mul_legacy_f32_e32 v63, v63, v78
  b6a0: v_mul_legacy_f32_e32 v78, v62, v78
  b6a4: v_mul_legacy_f32_e32 v62, v77, v74
  b6a8: s_waitcnt vmcnt(2)
  b6ac: v_fmac_f32_e32 v64, v67, v76
  b6b0: v_fmac_f32_e32 v63, v66, v76
  b6b4: v_fmac_f32_e32 v78, v65, v76
  b6b8: v_mul_legacy_f32_e32 v65, v74, v75
  b6bc: s_waitcnt vmcnt(1)
  b6c0: v_fmac_f32_e32 v64, v70, v62
  b6c4: v_fmac_f32_e32 v63, v69, v62
  b6c8: v_fmac_f32_e32 v78, v68, v62
  b6cc: s_waitcnt vmcnt(0)
  b6d0: v_fmac_f32_e32 v64, v73, v65
  b6d4: v_fmac_f32_e32 v63, v72, v65
  b6d8: v_fmac_f32_e32 v78, v71, v65
  b6dc: s_waitcnt lgkmcnt(0)
  b6e0: v_mul_legacy_f32_e32 v62, s2, v64
  b6e4: v_mul_legacy_f32_e32 v65, s2, v63
  b6e8: v_mul_legacy_f32_e32 v64, s2, v78
L_b6ec:
  b6ec: s_mov_b32 exec_lo, s26
  b6f0: v_mul_legacy_f32_e32 v64, v64, v61
  b6f4: v_mul_legacy_f32_e32 v63, v65, v61
  b6f8: v_mul_legacy_f32_e32 v62, v62, v61
L_b6fc:
  b6fc: s_mov_b32 exec_lo, s24
  b700: v_cmp_eq_f32_e32 vcc_lo, 0, v64
  b704: v_cmp_eq_f32_e64 s2, 0, v63
  b70c: v_cmp_eq_f32_e64 s3, 0, v62
  b714: s_and_b32 s2, vcc_lo, s2
  b718: s_and_b32 s2, s2, s3
  b71c: v_cndmask_b32_e64 v61, v61, 0, s2
  b724: s_mov_b32 s2, exec_lo
  b728: v_cmpx_gt_f32_e32 1.0, v61
  b72c: s_cbranch_execz 40                                   ; -> L_b7d0
  b730: v_cubema_f32 v65, v14, v13, v58
  b738: s_load_dwordx4 s[16:19], s[4:5], 0x220
  b740: s_load_dwordx8 s[8:15], s[4:5], 0xb40
  b748: v_cubetc_f32 v66, v14, v13, v58
  b750: v_cubesc_f32 v68, v14, v13, v58
  b758: v_rcp_f32_e64 v65, |v65|
  b760: v_mov_b32_e32 v67, 0x3fc00000                        ; 0x3fc00000=1.5f
  b768: v_cubeid_f32 v58, v14, v13, v58
  b770: s_mov_b32 s23, 0
  b774: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  b77c: s_mov_b32 s21, 0xc00000
  b784: s_movk_i32 s20, 0x92
  b788: v_mad_f32 v68, v68, v65, v67
  b790: v_mac_f32_e32 v67, v66, v65
  b794: s_waitcnt lgkmcnt(0)
  b798: s_buffer_load_dword s3, s[16:19], 8
  b7a0: image_sample_lz v[65:67], [v68,v67,v58], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  b7ac: v_sub_f32_e32 v58, 1.0, v61
  b7b0: s_waitcnt vmcnt(0)
  b7b4: v_mul_legacy_f32_e32 v61, v65, v58
  b7b8: v_mul_legacy_f32_e32 v65, v66, v58
  b7bc: v_mul_legacy_f32_e32 v58, v67, v58
  b7c0: s_waitcnt lgkmcnt(0)
  b7c4: v_fmac_f32_e32 v64, s3, v61
  b7c8: v_fmac_f32_e32 v63, s3, v65
  b7cc: v_fmac_f32_e32 v62, s3, v58
L_b7d0:
  b7d0: s_mov_b32 exec_lo, s2
  b7d4: s_load_dwordx4 s[8:11], s[4:5], 0x280
  b7dc: s_waitcnt lgkmcnt(0)
  b7e0: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x71c
  b7e8: s_buffer_load_dword s8, s[8:11], 0x728
  b7f0: s_waitcnt lgkmcnt(0)
  b7f4: v_rcp_f32_e32 v58, s3
  b7f8: v_and_b32_e32 v61, 0x7fffffff, v58
  b800: v_cmp_class_f32_e64 vcc_lo, v58, 0x204
  b80c: v_cndmask_b32_e32 v58, v58, v61, vcc_lo
  b810: v_sub_f32_e64 v61, 1.0, s2
  b818: v_mul_legacy_f32_e64 v58, v58, v60 clamp
  b820: v_fma_f32 v58, v58, v61, s2
  b828: v_mul_legacy_f32_e32 v60, v58, v64
  b82c: v_mul_legacy_f32_e32 v61, v58, v63
  b830: v_mul_legacy_f32_e32 v58, v58, v62
  b834: v_mul_legacy_f32_e32 v60, s8, v60
  b838: v_mul_legacy_f32_e32 v61, s8, v61
  b83c: v_mul_legacy_f32_e32 v62, s8, v58
L_b840:
  b840: s_mov_b32 exec_lo, s25
  b844: v_fmac_f32_e32 v55, v60, v59
  b848: v_fmac_f32_e32 v57, v61, v59
  b84c: v_fmac_f32_e32 v56, v62, v59
L_b850:
  b850: s_mov_b32 exec_lo, s36
  b854: v_mul_legacy_f32_e32 v58, v49, v49
  b858: v_fmac_f32_e32 v58, v48, v48
  b85c: v_fmac_f32_e32 v58, v50, v50
  b860: v_sqrt_f32_e32 v58, v58
  b864: v_add_f32_e32 v58, 0xc1a00000, v58                   ; 0xc1a00000=-20f
  b86c: v_mul_legacy_f32_e64 v58, 0x3d4ccccd, v58 clamp      ; 0x3d4ccccd=0.05f
  b878: v_mul_legacy_f32_e32 v55, v58, v55
  b87c: v_mul_legacy_f32_e32 v57, v58, v57
  b880: v_mul_legacy_f32_e32 v56, v58, v56
L_b884:
  b884: v_mov_b32_e32 v58, 0
  b888: s_andn2_b32 vcc_lo, exec_lo, s0
  b88c: v_mov_b32_e32 v59, v58
  b890: v_mov_b32_e32 v60, v58
  b894: s_cbranch_vccnz 0x382                                ; -> L_c6a0
  b898: s_load_dwordx4 s[12:15], s[4:5], 0x280
  b8a0: s_waitcnt lgkmcnt(0)
  b8a4: s_buffer_load_dwordx4 s[8:11], s[12:15], 0x6dc
  b8ac: s_buffer_load_dword s2, s[12:15], 0x6f8
  b8b4: s_buffer_load_dword s3, s[12:15], 0x700
  b8bc: s_waitcnt lgkmcnt(0)
  b8c0: v_subrev_f32_e32 v60, s8, v48
  b8c4: v_subrev_f32_e32 v59, s9, v49
  b8c8: v_subrev_f32_e32 v58, s10, v50
  b8cc: v_mul_legacy_f32_e64 v64, 0x3d000000, s2             ; 0x3d000000=0.03125f
  b8d8: s_mov_b32 s2, exec_lo
  b8dc: v_and_b32_e32 v61, 0x7fffffff, v60
  b8e4: v_and_b32_e32 v62, 0x7fffffff, v59
  b8ec: v_and_b32_e32 v63, 0x7fffffff, v58
  b8f4: v_max3_f32 v61, v61, v62, v63
  b8fc: v_mul_legacy_f32_e32 v62, v49, v49
  b900: v_mul_legacy_f32_e32 v61, s3, v61
  b904: v_fmac_f32_e32 v62, v48, v48
  b908: v_log_f32_e32 v61, v61
  b90c: v_fmac_f32_e32 v62, v50, v50
  b910: v_sqrt_f32_e32 v65, v62
  b914: v_cvt_u32_f32_e32 v61, v61
  b918: v_lshlrev_b32_e64 v63, v61, 1
  b920: v_cvt_f32_u32_e32 v63, v63
  b924: v_mul_legacy_f32_e32 v62, v64, v63
  b928: v_mov_b32_e32 v63, -1
  b92c: v_cmpx_gt_u32_e32 6, v61
  b930: s_cbranch_execz 32                                   ; -> L_b9b4
  b934: s_load_dwordx4 s[8:11], s[4:5], 0x280
  b93c: v_rcp_f32_e32 v62, v62
  b940: v_mul_legacy_f32_e32 v60, v60, v62
  b944: v_mul_legacy_f32_e32 v59, v59, v62
  b948: v_mul_legacy_f32_e32 v58, v58, v62
  b94c: v_fma_f32 v60, v60, 0.5, 0.5
  b954: v_fma_f32 v59, v59, 0.5, 0.5
  b95c: v_fma_f32 v58, v58, 0.5, 0.5
  b964: s_waitcnt lgkmcnt(0)
  b968: s_buffer_load_dword s3, s[8:11], 0x6ec
  b970: s_waitcnt lgkmcnt(0)
  b974: v_cvt_f32_i32_e32 v63, s3
  b978: v_mul_lo_u32 v61, s3, v61
  b980: v_mul_legacy_f32_e32 v60, v63, v60
  b984: v_mul_legacy_f32_e32 v59, v63, v59
  b988: v_mul_legacy_f32_e32 v58, v63, v58
  b98c: v_cvt_u32_f32_e32 v60, v60
  b990: v_cvt_u32_f32_e32 v59, v59
  b994: v_cvt_u32_f32_e32 v58, v58
  b998: v_add_nc_u32_e32 v60, v61, v60
  b99c: v_mul_lo_u32 v60, v60, s3
  b9a4: v_add_nc_u32_e32 v59, v60, v59
  b9a8: v_mul_lo_u32 v59, v59, s3
  b9b0: v_add_nc_u32_e32 v63, v59, v58
L_b9b4:
  b9b4: s_mov_b32 exec_lo, s2
  b9b8: v_mov_b32_e32 v62, 0
  b9bc: v_cmp_ne_u32_e32 vcc_lo, -1, v63
  b9c0: v_lshlrev_b32_e32 v58, 3, v63
  b9c4: v_mov_b32_e32 v63, v62
  b9c8: v_mov_b32_e32 v64, v62
  b9cc: v_cndmask_b32_e32 v61, -1, v58, vcc_lo
  b9d0: s_and_saveexec_b32 s2, vcc_lo
  b9d4: s_cbranch_execz 15                                   ; -> L_ba14
  b9d8: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  b9e0: s_waitcnt lgkmcnt(0)
  b9e4: buffer_load_format_x v58, v61, s[8:11], 0 idxen
  b9ec: s_waitcnt vmcnt(0)
  b9f0: v_and_b32_e32 v59, 0xffffff7f, v58
  b9f8: v_and_b32_e32 v63, 0xff, v58
  ba00: v_and_b32_e32 v62, 0xffffff00, v58
  ba08: v_cmp_ne_u32_e32 vcc_lo, 0, v59
  ba0c: v_cndmask_b32_e64 v64, 0, 1, vcc_lo
L_ba14:
  ba14: s_mov_b32 exec_lo, s2
  ba18: v_mov_b32_e32 v58, 0
  ba1c: s_mov_b32 s24, exec_lo
  ba20: v_mov_b32_e32 v59, v58
  ba24: v_mov_b32_e32 v60, v58
  ba28: v_cmpx_ne_u32_e32 0, v64
  ba2c: s_cbranch_execz 0x31b                                ; -> L_c69c
  ba30: v_mov_b32_e32 v58, 0
  ba34: v_mul_legacy_f32_e32 v64, 0x36a7c5ac, v65            ; 0x36a7c5ac=5e-06f
  ba3c: v_mul_legacy_f32_e32 v65, 0x3ccccccd, v65            ; 0x3ccccccd=0.025f
  ba44: s_mov_b32 s32, 0
  ba48: v_mov_b32_e32 v59, v58
  ba4c: v_mov_b32_e32 v60, v58
L_ba50:
  ba50: v_mov_b32_e32 v66, v62
  ba54: s_cmp_eq_u32 s32, 0
  ba58: s_cbranch_scc1 17                                    ; -> L_baa0
  ba5c: s_nop 0
  ba60: s_add_i32 s2, s32, -1
  ba64: v_mov_b32_e32 v66, 0
  ba68: s_and_b32 s2, s2, 31
  ba6c: s_lshl_b32 s2, 1, s2
  ba70: v_and_b32_e32 v67, s2, v63
  ba74: s_mov_b32 s2, exec_lo
  ba78: v_cmpx_ne_u32_e32 0, v67
  ba7c: s_cbranch_execz 6                                    ; -> L_ba98
  ba80: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  ba88: v_add_nc_u32_e32 v66, s32, v61
  ba8c: s_waitcnt lgkmcnt(0)
  ba90: buffer_load_format_x v66, v66, s[8:11], 0 idxen
L_ba98:
  ba98: s_mov_b32 exec_lo, s2
  ba9c: s_nop 0
L_baa0:
  baa0: s_or_saveexec_b32 s2, -1
  baa4: s_and_b32 s3, s88, s2
  baa8: s_waitcnt vmcnt(0)
  baac: v_cndmask_b32_e64 v2, 0, v66, s3
  bab4: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  babc: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  bac4: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  bacc: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  bad4: v_permlanex16_b32 v3, v2, 0, 0
  badc: v_or_b32_e32 v2, v3, v2
  bae0: v_readlane_b32 s3, v2, 0
  bae8: s_mov_b32 exec_lo, s2
  baec: s_cmp_eq_u32 s3, 0
  baf0: s_cbranch_scc1 0x2e7                                 ; -> L_c690
  baf4: s_nop 0
  baf8: v_mov_b32_e32 v67, s3
  bafc: s_lshl_b32 s25, s32, 5
  bb00: s_add_i32 s25, s25, -8
  bb04: s_branch 2                                           ; -> L_bb10
L_bb08:
  bb08: v_mov_b32_e32 v67, s2
  bb0c: s_nop 0
L_bb10:
  bb10: v_readfirstlane_b32 s26, v67
  bb14: s_mov_b32 s28, exec_lo
  bb18: s_ff1_i32_b32 s2, s26
  bb1c: s_and_b32 s3, s2, 31
  bb20: s_lshl_b32 s27, 1, s3
  bb24: v_and_b32_e32 v67, s27, v66
  bb28: v_cmpx_ne_u32_e32 0, v67
  bb2c: s_cbranch_execz 0x2d4                                ; -> L_c680
  bb30: s_load_dwordx4 s[16:19], s[4:5], 0x320
  bb38: s_add_i32 s2, s25, s2
  bb3c: s_lshl_b32 s29, s2, 9
  bb40: s_waitcnt lgkmcnt(0)
  bb44: s_buffer_load_dwordx8 s[8:15], s[16:19], s29
  bb4c: s_waitcnt lgkmcnt(0)
  bb50: s_or_b32 s15, s29, 32
  bb54: s_buffer_load_dwordx4 s[20:23], s[16:19], s15
  bb5c: v_fma_mix_f32 v67, s13, s13, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  bb64: v_sub_f32_e32 v71, s9, v49
  bb68: v_sub_f32_e32 v72, s8, v48
  bb6c: s_waitcnt lgkmcnt(0)
  bb70: v_fma_mix_f32 v68, s20, s20, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  bb78: v_sub_f32_e32 v70, s10, v50
  bb7c: v_fma_mix_f32 v67, s13, s13, v67 op_sel_hi:[1,1,0]
  bb84: v_mul_legacy_f32_e32 v74, v71, v71
  bb88: s_lshr_b32 s31, s23, 16
  bb8c: v_fma_mix_f32 v68, s20, s20, v68 op_sel_hi:[1,1,0]
  bb94: v_cvt_f32_f16_e32 v82, s23
  bb98: v_fma_mix_f32 v67, s14, s14, v67 op_sel_hi:[1,1,0]
  bba0: v_fmac_f32_e32 v74, v72, v72
  bba4: v_cvt_f32_f16_e32 v81, s31
  bba8: v_fma_mix_f32 v68, s21, s21, v68 op_sel_hi:[1,1,0]
  bbb0: s_and_b32 s2, s14, 0x20000
  bbb8: v_rsq_f32_e32 v67, v67
  bbbc: v_fmac_f32_e32 v74, v70, v70
  bbc0: s_cmp_lg_u32 s2, 0
  bbc4: v_rsq_f32_e32 v68, v68
  bbc8: v_rsq_f32_e32 v69, v74
  bbcc: v_fma_mix_f32 v79, v67, s13, 0 op_sel_hi:[0,1,0]
  bbd4: v_fma_mix_f32 v80, v67, s13, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  bbdc: v_fma_mix_f32 v78, v67, s14, 0 op_sel_hi:[0,1,0]
  bbe4: v_fma_mix_f32 v77, v68, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  bbec: v_fma_mix_f32 v76, v68, s20, 0 op_sel_hi:[0,1,0]
  bbf4: v_fma_mix_f32 v75, v68, s21, 0 op_sel_hi:[0,1,0]
  bbfc: v_mul_legacy_f32_e32 v67, v77, v78
  bc00: v_mul_legacy_f32_e32 v86, v76, v80
  bc04: v_mul_legacy_f32_e32 v68, v75, v79
  bc08: v_mul_legacy_f32_e32 v83, v69, v72
  bc0c: v_mul_legacy_f32_e32 v85, v69, v71
  bc10: v_mul_legacy_f32_e32 v84, v69, v70
  bc14: v_fma_f32 v69, v75, v80, -v67
  bc1c: v_fma_f32 v73, v76, v78, -v68
  bc24: v_fma_f32 v68, v77, v79, -v86
  bc2c: v_mov_b32_e32 v67, 0
  bc30: s_cbranch_scc1 83                                    ; -> L_bd80
  bc34: s_nop 0
  bc38: s_add_u32 s14, s29, 24
  bc3c: s_mov_b32 s8, 0x1000000
  bc44: s_buffer_load_dword s3, s[16:19], s14
  bc4c: s_waitcnt lgkmcnt(0)
  bc50: s_lshr_b32 s2, s3, 20
  bc54: s_and_b32 s2, 1, s2
  bc58: s_cmp_eq_u32 s2, 1
  bc5c: s_cselect_b32 s2, 0, 1.0
  bc60: s_and_b32 s3, s3, s8
  bc64: v_mov_b32_e32 v67, s2
  bc68: s_cmp_eq_u32 s3, 0
  bc6c: s_cbranch_scc1 52                                    ; -> L_bd40
  bc70: s_load_dwordx4 s[8:11], s[4:5], 0x320
  bc78: s_add_i32 s3, s29, 60
  bc7c: v_mov_b32_e32 v67, 1.0
  bc80: s_waitcnt lgkmcnt(0)
  bc84: s_buffer_load_dword s3, s[8:11], s3
  bc8c: s_mov_b32 s8, 0x1000000
  bc94: s_waitcnt lgkmcnt(0)
  bc98: s_cmp_lt_u32 s3, s8
  bc9c: s_cbranch_scc1 28                                    ; -> L_bd10
  bca0: v_mov_b32_e32 v67, 1.0
  bca4: s_lshr_b32 s3, s3, 24
  bca8: s_mov_b32 s13, 0
  bcac: s_nop 0
L_bcb0:
  bcb0: s_load_dwordx4 s[8:11], s[4:5], 0x320
  bcb8: s_lshl_b32 s12, s13, 5
  bcbc: s_add_i32 s13, s13, 1
  bcc0: s_or_b32 s12, s12, 16
  bcc4: s_add_i32 s14, s12, 0x90
  bccc: s_add_i32 s12, s29, s14
  bcd0: s_cmp_ge_u32 s13, s3
  bcd4: s_waitcnt lgkmcnt(0)
  bcd8: s_buffer_load_dwordx4 s[8:11], s[8:11], s12
  bce0: s_waitcnt lgkmcnt(0)
  bce4: v_mul_legacy_f32_e64 v86, -v71, s9
  bcec: v_fmac_f32_e64 v86, -v72, s8
  bcf4: v_fmac_f32_e64 v86, -v70, s10
  bcfc: v_add_f32_e64 v86, v86, s11 clamp
  bd04: v_mul_legacy_f32_e32 v86, v86, v86
  bd08: v_mul_legacy_f32_e32 v67, v86, v67
  bd0c: s_cbranch_scc0 -24                                   ; -> L_bcb0
L_bd10:
  bd10: s_add_u32 s14, s29, 24
  bd14: v_sub_f32_e32 v86, 1.0, v67
  bd18: s_buffer_load_dword s3, s[16:19], s14
  bd20: s_waitcnt lgkmcnt(0)
  bd24: s_lshr_b32 s3, s3, 27
  bd28: s_and_b32 s3, 1, s3
  bd2c: s_cmp_eq_u32 s3, 1
  bd30: s_cselect_b32 s3, exec_lo, 0
  bd34: v_cndmask_b32_e64 v67, v67, v86, s3
  bd3c: v_mul_legacy_f32_e32 v67, s2, v67
L_bd40:
  bd40: s_add_u32 s14, s29, 16
  bd44: v_max_f32_e32 v86, 0x38d1b717, v64                   ; 0x38d1b717=0.0001f
  bd4c: s_buffer_load_dword s2, s[16:19], s14
  bd54: v_rcp_f32_e32 v86, v86
  bd58: v_fma_mix_f32 v86, v86, s23, 0 op_sel_hi:[0,1,0] clamp
  bd60: s_waitcnt lgkmcnt(0)
  bd64: s_lshr_b32 s2, s2, 17
  bd68: s_and_b32 s2, 0x7fe0, s2
  bd70: v_fma_mix_f32 v67, s2, v67, 0 op_sel_hi:[1,0,0]
  bd78: v_mul_legacy_f32_e32 v67, v67, v86
  bd7c: s_nop 0
L_bd80:
  bd80: s_add_u32 s14, s29, 24
  bd84: v_mov_b32_e32 v87, 0
  bd88: s_buffer_load_dword s2, s[16:19], s14
  bd90: s_mov_b32 s30, exec_lo
  bd94: v_mov_b32_e32 v88, v87
  bd98: v_mov_b32_e32 v89, v87
  bd9c: v_mov_b32_e32 v86, v87
  bda0: s_waitcnt lgkmcnt(0)
  bda4: s_lshr_b32 s12, s2, 30
  bda8: v_cmpx_lg_f32_e32 0, v67
  bdac: s_cbranch_execz 0x22a                                ; -> L_c658
  bdb0: s_load_dwordx4 s[8:11], s[4:5], 0x320
  bdb8: s_add_i32 s2, s29, 56
  bdbc: s_add_i32 s13, s29, 88
  bdc4: v_mul_legacy_f32_e32 v88, v71, v80
  bdc8: v_fma_mix_f32 v86, s23, s23, 0 op_sel_hi:[1,1,0]
  bdd0: s_cmp_lg_u32 s12, 1
  bdd4: v_fmac_f32_e32 v88, v72, v79
  bdd8: v_fmac_f32_e32 v88, v70, v78
  bddc: s_waitcnt lgkmcnt(0)
  bde0: s_buffer_load_dwordx2 s[2:3], s[8:11], s2
  bde8: s_buffer_load_dwordx2 s[20:21], s[8:11], s13
  bdf0: s_waitcnt lgkmcnt(0)
  bdf4: v_cvt_f32_f16_e32 v87, s3
  bdf8: s_cbranch_scc1 87                                    ; -> L_bf58
  bdfc: s_nop 0
  be00: s_buffer_load_dwordx8 s[8:15], s[16:19], s29
  be08: v_fma_f32 v69, v74, v87, s2 clamp
  be10: v_fma_f32 v73, -v79, -v88, -v72
  be18: v_fma_f32 v75, -v78, -v88, -v70
  be20: s_add_i32 s2, s29, 64
  be24: s_waitcnt lgkmcnt(0)
  be28: v_fma_mix_f32 v68, s11, v74, 0 op_sel_hi:[1,0,0]
  be30: v_fma_f32 v74, -v80, -v88, -v71
  be38: s_load_dwordx4 s[8:11], s[4:5], 0x320
  be40: v_fma_f32 v68, -v68, v68, 1.0 clamp
  be48: v_mul_legacy_f32_e32 v74, v74, v74
  be4c: v_mul_legacy_f32_e32 v68, v68, v68
  be50: v_fmac_f32_e32 v74, v73, v73
  be54: v_mul_legacy_f32_e32 v67, v68, v67
  be58: v_fmac_f32_e32 v74, v75, v75
  be5c: v_mul_legacy_f32_e32 v67, v67, v69
  be60: v_sqrt_f32_e32 v73, v74
  be64: v_mul_legacy_f32_e32 v74, v80, v85
  be68: s_waitcnt lgkmcnt(0)
  be6c: s_buffer_load_dwordx2 s[2:3], s[8:11], s2
  be74: v_add_f32_e32 v69, v86, v65
  be78: v_fma_f32 v74, v79, -v83, -v74
  be80: v_fmac_f32_e64 v74, -v78, v84 clamp
  be88: v_fma_mix_f32 v74, v74, s15, s15 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  be90: v_mul_legacy_f32_e32 v75, v74, v74
  be94: v_fma_f32 v76, -v74, v74, 0x40400000                 ; 0x40400000=3f
  bea0: v_fma_f32 v77, v74, -v74, v74
  bea8: s_waitcnt lgkmcnt(0)
  beac: v_cvt_f32_ubyte3_e32 v68, s2
  beb0: v_fma_mix_f32 v81, s3, 1.0, -s3 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  beb8: v_mul_legacy_f32_e32 v75, v75, v75
  bebc: v_fmac_f32_e64 v76, -v74, v74
  bec4: v_mul_legacy_f32_e32 v67, v67, v74
  bec8: v_mul_legacy_f32_e32 v68, 0x3b808081, v68            ; 0x3b808081=0.003921569f
  bed0: v_fmac_f32_e32 v77, v75, v76
  bed4: v_fma_mix_f32 v75, -v88, 1.0, -s21 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  bedc: v_fmac_f32_e32 v71, v68, v80
  bee0: v_fmac_f32_e32 v72, v68, v79
  bee4: v_fmac_f32_e32 v70, v68, v78
  bee8: v_mul_legacy_f32_e32 v67, v67, v77
  beec: v_max_f32_e32 v75, 0, v75
  bef0: v_mul_legacy_f32_e32 v68, v71, v71
  bef4: v_fma_mix_f32 v75, v75, s21, 0 op_sel_hi:[0,1,0] clamp
  befc: v_fmac_f32_e32 v68, v72, v72
  bf00: v_fma_f32 v76, v75, -2.0, 0x40400000                 ; 0x40400000=3f
  bf0c: v_mul_legacy_f32_e32 v75, v75, v75
  bf10: v_fmac_f32_e32 v68, v70, v70
  bf14: v_mul_legacy_f32_e32 v75, v75, v81
  bf18: v_add_f32_e32 v68, v69, v68
  bf1c: v_fma_mix_f32 v75, v75, v76, s3 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  bf24: v_rcp_f32_e32 v68, v68
  bf28: v_mul_legacy_f32_e64 v73, v75, v73 clamp
  bf30: v_mul_legacy_f32_e32 v75, v73, v73
  bf34: v_fma_f32 v73, v73, -2.0, 0x40400000                 ; 0x40400000=3f
  bf40: v_mul_legacy_f32_e32 v68, v86, v68
  bf44: v_fma_f32 v73, -v75, v73, 1.0
  bf4c: v_mul_legacy_f32_e32 v67, v67, v73
  bf50: s_branch 55                                          ; -> L_c030
  bf54: s_nop 0
L_bf58:
  bf58: s_cmp_lg_u32 s12, 0
  bf5c: s_cbranch_scc0 56                                    ; -> L_c040
  bf60: s_cmp_lg_u32 s12, 2
  bf64: s_cbranch_scc1 74                                    ; -> L_c090
  bf68: s_buffer_load_dwordx4 s[8:11], s[16:19], s29
  bf70: v_mul_legacy_f32_e32 v69, 0.5, v81
  bf74: v_fma_mix_f32 v68, s31, v80, 0 op_sel_hi:[1,0,0]
  bf7c: v_fma_mix_f32 v70, s31, v79, 0 op_sel_hi:[1,0,0]
  bf84: v_fma_mix_f32 v73, s31, v78, 0 op_sel_hi:[1,0,0]
  bf8c: v_mul_legacy_f32_e32 v71, v68, v68
  bf90: v_fmac_f32_e32 v71, v70, v70
  bf94: v_fmac_f32_e32 v71, v73, v73
  bf98: s_waitcnt lgkmcnt(0)
  bf9c: v_fma_f32 v72, v80, -v69, s9
  bfa4: v_fma_f32 v74, v79, -v69, s8
  bfac: v_fma_f32 v69, v78, -v69, s10
  bfb4: v_rcp_f32_e32 v71, v71
  bfb8: v_sub_f32_e32 v75, v49, v72
  bfbc: v_sub_f32_e32 v76, v48, v74
  bfc0: v_sub_f32_e32 v77, v50, v69
  bfc4: v_sub_f32_e32 v72, v72, v49
  bfc8: v_sub_f32_e32 v74, v74, v48
  bfcc: v_mul_legacy_f32_e32 v75, v75, v68
  bfd0: v_fmac_f32_e32 v75, v76, v70
  bfd4: v_fmac_f32_e32 v75, v77, v73
  bfd8: v_mul_legacy_f32_e64 v71, v75, v71 clamp
  bfe0: v_fmac_f32_e32 v72, v71, v68
  bfe4: v_sub_f32_e32 v68, v69, v50
  bfe8: v_fmac_f32_e32 v74, v71, v70
  bfec: v_mul_legacy_f32_e32 v69, v72, v72
  bff0: v_fmac_f32_e32 v68, v71, v73
  bff4: v_fmac_f32_e32 v69, v74, v74
  bff8: v_fmac_f32_e32 v69, v68, v68
  bffc: v_fma_mix_f32 v68, v69, s11, 0 op_sel_hi:[0,1,0]
  c004: v_add_f32_e32 v70, v69, v65
  c008: v_fma_f32 v69, v87, v69, s2 clamp
  c010: v_fma_f32 v68, -v68, v68, 1.0 clamp
  c018: v_rcp_f32_e32 v70, v70
  c01c: v_mul_legacy_f32_e32 v68, v68, v68
  c020: v_mul_legacy_f32_e32 v67, v68, v67
  c024: v_mul_legacy_f32_e32 v68, v86, v70
  c028: v_mul_legacy_f32_e32 v67, v67, v69
  c02c: s_nop 0
L_c030:
  c030: v_mul_legacy_f32_e32 v68, s20, v68
  c034: v_mul_legacy_f32_e32 v86, v68, v67
  c038: s_branch 0x175                                       ; -> L_c610
  c03c: s_nop 0
L_c040:
  c040: s_add_u32 s14, s29, 12
  c044: v_add_f32_e32 v68, v74, v65
  c048: s_buffer_load_dword s3, s[16:19], s14
  c050: v_fma_f32 v70, v74, v87, s2 clamp
  c058: v_rcp_f32_e32 v68, v68
  c05c: v_mul_legacy_f32_e32 v68, v68, v86
  c060: v_mul_legacy_f32_e32 v68, s20, v68
  c064: s_waitcnt lgkmcnt(0)
  c068: v_fma_mix_f32 v69, s3, v74, 0 op_sel_hi:[1,0,0]
  c070: v_fma_f32 v69, -v69, v69, 1.0 clamp
  c078: v_mul_legacy_f32_e32 v69, v69, v69
  c07c: v_mul_legacy_f32_e32 v67, v69, v67
  c080: v_mul_legacy_f32_e32 v67, v67, v70
  c084: v_mul_legacy_f32_e32 v86, v68, v67
  c088: s_branch 0x161                                       ; -> L_c610
  c08c: s_nop 0
L_c090:
  c090: v_mov_b32_e32 v86, 0
  c094: s_mov_b32 s3, exec_lo
  c098: v_cmpx_gt_f32_e32 0x80000000, v88                    ; 0x80000000=-0f
  c0a0: s_cbranch_execz 0x159                                ; -> L_c608
  c0a4: s_nop 0
  c0a8: v_mul_legacy_f32_e32 v78, v71, v77
  c0ac: v_mul_legacy_f32_e32 v80, v71, v73
  c0b0: v_fma_f32 v79, v74, v87, s2 clamp
  c0b8: v_fma_mix_f32 v83, v69, s31, 0 op_sel_hi:[0,1,0]
  c0c0: v_fma_mix_f32 v84, v73, s31, 0 op_sel_hi:[0,1,0]
  c0c8: v_fma_f32 v78, -v72, v76, -v78
  c0d0: v_fma_f32 v80, -v72, v69, -v80
  c0d8: v_fma_mix_f32 v85, v68, s31, 0 op_sel_hi:[0,1,0]
  c0e0: v_fma_f32 v86, v82, -v76, v72
  c0e8: v_fma_f32 v87, v82, -v77, v71
  c0f0: v_fmac_f32_e64 v78, -v70, v75
  c0f8: v_fmac_f32_e64 v80, -v70, v68
  c100: v_fma_f32 v88, v82, -v75, v70
  c108: v_fma_f32 v89, v76, v82, v72
  c110: v_fma_f32 v90, v77, v82, v71
  c118: v_cmp_le_f32_e64 s2, 0, v78
  c120: v_fma_f32 v92, -v80, v73, -v71
  c128: v_fma_f32 v94, -v80, v69, -v72
  c130: v_fma_f32 v91, v75, v82, v70
  c138: v_fma_f32 v84, v77, v82, -v84
  c140: v_cndmask_b32_e64 v93, -v82, v82, s2
  c148: v_fma_f32 v83, v76, v82, -v83
  c150: v_fma_f32 v82, v75, v82, -v85
  c158: v_fma_f32 v85, -v80, v68, -v70
  c160: v_add_f32_e32 v96, v84, v71
  c164: v_fmac_f32_e64 v92, -v93, v77
  c16c: v_fmac_f32_e64 v94, -v93, v76
  c174: v_fmac_f32_e64 v87, -v73, v81
  c17c: v_fmac_f32_e64 v85, -v93, v75
  c184: v_add_f32_e32 v93, v83, v72
  c188: v_mul_legacy_f32_e32 v95, v92, v92
  c18c: v_mul_legacy_f32_e32 v99, v96, v96
  c190: v_fmac_f32_e64 v86, -v69, v81
  c198: v_mul_legacy_f32_e32 v98, v87, v87
  c19c: v_fmac_f32_e64 v88, -v68, v81
  c1a4: v_fmac_f32_e32 v95, v94, v94
  c1a8: v_add_f32_e32 v97, v82, v70
  c1ac: v_fmac_f32_e32 v99, v93, v93
  c1b0: v_fmac_f32_e32 v98, v86, v86
  c1b4: v_cmp_le_f32_e32 vcc_lo, 0, v80
  c1b8: v_fmac_f32_e32 v95, v85, v85
  c1bc: v_fmac_f32_e32 v90, v73, v81
  c1c0: v_sub_f32_e32 v83, v72, v83
  c1c4: v_sub_f32_e32 v84, v71, v84
  c1c8: v_fmac_f32_e32 v89, v69, v81
  c1cc: v_rsq_f32_e32 v95, v95
  c1d0: v_fmac_f32_e32 v91, v68, v81
  c1d4: v_fma_f32 v72, -v78, v76, -v72
  c1dc: v_fma_f32 v71, -v78, v77, -v71
  c1e4: v_cndmask_b32_e64 v81, -v81, v81, vcc_lo
  c1ec: v_fma_f32 v78, -v78, v75, -v70
  c1f4: v_fmac_f32_e32 v98, v88, v88
  c1f8: v_fmac_f32_e32 v99, v97, v97
  c1fc: v_mul_legacy_f32_e32 v80, v90, v90
  c200: v_fmac_f32_e64 v71, -v81, v73
  c208: v_mul_legacy_f32_e32 v92, v95, v92
  c20c: v_mul_legacy_f32_e32 v94, v95, v94
  c210: v_fmac_f32_e64 v72, -v81, v69
  c218: v_fmac_f32_e64 v78, -v81, v68
  c220: v_mul_legacy_f32_e32 v81, v95, v85
  c224: v_mul_legacy_f32_e32 v77, v92, v77
  c228: v_rsq_f32_e32 v85, v99
  c22c: v_fmac_f32_e32 v80, v89, v89
  c230: v_sub_f32_e32 v70, v70, v82
  c234: v_mul_legacy_f32_e32 v100, v71, v71
  c238: v_fmac_f32_e32 v77, v94, v76
  c23c: v_rsq_f32_e32 v76, v98
  c240: v_fmac_f32_e32 v80, v91, v91
  c244: s_buffer_load_dwordx8 s[8:15], s[16:19], s29
  c24c: v_fmac_f32_e32 v100, v72, v72
  c250: v_fmac_f32_e32 v77, v81, v75
  c254: v_mul_legacy_f32_e32 v82, v85, v97
  c258: v_rsq_f32_e32 v80, v80
  c25c: v_mul_legacy_f32_e32 v92, v85, v96
  c260: v_mul_legacy_f32_e32 v85, v85, v93
  c264: v_fmac_f32_e32 v100, v78, v78
  c268: v_mul_legacy_f32_e32 v81, v76, v86
  c26c: v_mul_legacy_f32_e32 v86, v76, v88
  c270: v_mul_legacy_f32_e32 v88, v84, v84
  c274: v_mul_legacy_f32_e32 v76, v76, v87
  c278: v_rsq_f32_e32 v75, v100
  c27c: v_mul_legacy_f32_e32 v93, v82, v81
  c280: v_mul_legacy_f32_e32 v87, v92, v86
  c284: v_fmac_f32_e32 v88, v83, v83
  c288: v_mul_legacy_f32_e32 v94, v85, v76
  c28c: v_mul_legacy_f32_e32 v91, v80, v91
  c290: v_fma_f32 v93, v85, v86, -v93
  c298: v_fma_f32 v87, v82, v76, -v87
  c2a0: v_fmac_f32_e32 v88, v70, v70
  c2a4: v_mul_legacy_f32_e32 v89, v80, v89
  c2a8: v_mul_legacy_f32_e32 v80, v80, v90
  c2ac: v_mul_legacy_f32_e32 v95, v93, v93
  c2b0: v_mul_legacy_f32_e32 v90, v91, v85
  c2b4: v_rsq_f32_e32 v88, v88
  c2b8: v_fma_f32 v94, v92, v81, -v94
  c2c0: v_mul_legacy_f32_e32 v96, v80, v82
  c2c4: v_fmac_f32_e32 v95, v87, v87
  c2c8: v_fma_f32 v82, v89, v82, -v90
  c2d0: v_mul_legacy_f32_e32 v71, v75, v71
  c2d4: v_mul_legacy_f32_e32 v72, v75, v72
  c2d8: v_fma_f32 v96, v91, v92, -v96
  c2e0: v_fmac_f32_e32 v95, v94, v94
  c2e4: v_mul_legacy_f32_e32 v97, v82, v82
  c2e8: v_mul_legacy_f32_e32 v92, v89, v92
  c2ec: v_mul_legacy_f32_e32 v70, v88, v70
  c2f0: v_mul_legacy_f32_e32 v84, v88, v84
  c2f4: v_rsq_f32_e32 v95, v95
  c2f8: v_mul_legacy_f32_e32 v83, v88, v83
  c2fc: v_fma_f32 v85, v80, v85, -v92
  c304: v_fmac_f32_e32 v97, v96, v96
  c308: v_mul_legacy_f32_e32 v88, v70, v89
  c30c: v_mul_legacy_f32_e32 v92, v84, v91
  c310: v_mul_legacy_f32_e32 v71, v71, v73
  c314: v_mul_legacy_f32_e32 v98, v70, v76
  c318: v_fmac_f32_e32 v97, v85, v85
  c31c: v_mul_legacy_f32_e32 v75, v75, v78
  c320: v_mul_legacy_f32_e32 v73, v95, v87
  c324: v_fma_f32 v87, v83, v91, -v88
  c32c: v_fma_f32 v91, v70, v80, -v92
  c334: v_mul_legacy_f32_e32 v92, v83, v86
  c338: v_rsq_f32_e32 v88, v97
  c33c: v_mul_legacy_f32_e32 v80, v83, v80
  c340: v_mul_legacy_f32_e32 v97, v87, v87
  c344: v_fma_f32 v86, v84, v86, -v98
  c34c: v_fma_f32 v70, v70, v81, -v92
  c354: v_mul_legacy_f32_e32 v81, v84, v81
  c358: v_fma_f32 v80, v84, v89, -v80
  c360: v_fmac_f32_e32 v97, v91, v91
  c364: v_mul_legacy_f32_e32 v93, v95, v93
  c368: v_mul_legacy_f32_e32 v84, v70, v70
  c36c: v_mul_legacy_f32_e32 v82, v88, v82
  c370: v_fma_f32 v76, v83, v76, -v81
  c378: v_fmac_f32_e32 v97, v80, v80
  c37c: v_mul_legacy_f32_e32 v89, v88, v96
  c380: v_fmac_f32_e32 v84, v86, v86
  c384: v_mul_legacy_f32_e32 v81, v93, v82
  c388: v_fmac_f32_e32 v71, v72, v69
  c38c: v_rsq_f32_e32 v83, v97
  c390: v_mul_legacy_f32_e32 v92, v95, v94
  c394: v_fmac_f32_e32 v84, v76, v76
  c398: v_mul_legacy_f32_e32 v85, v88, v85
  c39c: v_fmac_f32_e32 v81, v73, v89
  c3a0: v_cndmask_b32_e64 v77, v77, -v77, s2
  c3a8: s_mov_b32 s2, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  c3b0: v_rsq_f32_e32 v69, v84
  c3b4: v_fmac_f32_e32 v71, v75, v68
  c3b8: v_fmac_f32_e32 v81, v92, v85
  c3bc: v_mul_legacy_f32_e32 v72, v83, v87
  c3c0: v_mul_legacy_f32_e32 v68, v83, v91
  c3c4: v_mul_legacy_f32_e32 v80, v83, v80
  c3c8: v_cndmask_b32_e64 v71, v71, -v71, vcc_lo
  c3d0: v_fma_f32 v75, 0xbb8edf71, |v81|, s2                 ; 0xbb8edf71=-0.004360132f
  c3dc: v_mul_legacy_f32_e32 v78, v82, v72
  c3e0: v_sub_f32_e64 v83, 1.0, |v81|
  c3e8: v_mul_legacy_f32_e32 v70, v69, v70
  c3ec: v_mul_legacy_f32_e32 v82, v69, v86
  c3f0: v_fma_f32 v75, v75, |v81|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  c3fc: v_fmac_f32_e32 v78, v89, v68
  c400: v_mul_legacy_f32_e32 v69, v69, v76
  c404: v_mul_legacy_f32_e32 v72, v72, v70
  c408: v_mul_legacy_f32_e32 v70, v70, v93
  c40c: v_fma_f32 v75, v75, |v81|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  c418: v_fmac_f32_e32 v78, v85, v80
  c41c: v_sqrt_f32_e32 v76, v83
  c420: v_fmac_f32_e32 v72, v68, v82
  c424: v_fmac_f32_e32 v70, v82, v73
  c428: v_fma_f32 v68, v75, |v81|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  c434: v_fma_f32 v75, 0xbb8edf71, |v78|, s2                 ; 0xbb8edf71=-0.004360132f
  c440: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v81             ; 0x80000000=-0f
  c448: v_fmac_f32_e32 v72, v80, v69
  c44c: v_fmac_f32_e32 v70, v69, v92
  c450: v_fma_f32 v68, v68, |v81|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  c45c: v_fma_f32 v75, v75, |v78|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  c468: s_waitcnt lgkmcnt(0)
  c46c: v_fma_mix_f32 v74, s11, v74, 0 op_sel_hi:[1,0,0]
  c474: v_fma_f32 v73, 0xbb8edf71, |v72|, s2                 ; 0xbb8edf71=-0.004360132f
  c480: v_fma_f32 v83, 0xbb8edf71, |v70|, s2                 ; 0xbb8edf71=-0.004360132f
  c48c: v_mul_legacy_f32_e32 v82, v68, v76
  c490: v_fma_f32 v75, v75, |v78|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  c49c: v_fma_f32 v68, -v68, v76, 0x40490fdb                 ; 0x40490fdb=3.141593f
  c4a8: v_fma_f32 v69, v73, |v72|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  c4b4: v_sub_f32_e64 v73, 1.0, |v78|
  c4bc: v_sub_f32_e64 v76, 1.0, |v72|
  c4c4: v_fma_f32 v75, v75, |v78|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  c4d0: v_fma_f32 v83, v83, |v70|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  c4dc: v_fma_f32 v69, v69, |v72|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  c4e8: v_sqrt_f32_e32 v73, v73
  c4ec: v_cndmask_b32_e32 v68, v68, v82, vcc_lo
  c4f0: v_fma_f32 v75, v75, |v78|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  c4fc: v_fma_f32 v82, v83, |v70|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  c508: v_fma_f32 v69, v69, |v72|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  c514: v_sqrt_f32_e32 v76, v76
  c518: v_sub_f32_e64 v81, 1.0, |v70|
  c520: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v78             ; 0x80000000=-0f
  c528: v_mul_legacy_f32_e32 v67, s20, v67
  c52c: v_fma_f32 v69, v69, |v72|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  c538: v_mul_legacy_f32_e32 v83, v75, v73
  c53c: v_fma_f32 v73, -v75, v73, 0x40490fdb                 ; 0x40490fdb=3.141593f
  c548: v_sqrt_f32_e32 v75, v81
  c54c: v_fma_f32 v81, v82, |v70|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  c558: v_fma_f32 v74, -v74, v74, 1.0 clamp
  c560: v_mul_legacy_f32_e32 v82, v69, v76
  c564: v_fma_f32 v69, -v69, v76, 0x40490fdb                 ; 0x40490fdb=3.141593f
  c570: v_cndmask_b32_e32 v73, v73, v83, vcc_lo
  c574: v_add_f32_e32 v68, 0xc0c90fdb, v68                   ; 0xc0c90fdb=-6.283185f
  c57c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v72             ; 0x80000000=-0f
  c584: v_fma_f32 v76, v81, |v70|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  c590: v_fma_mix_f32 v77, v77, s15, s15 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  c598: v_mov_b32_e32 v90, 0x40400000                        ; 0x40400000=3f
  c5a0: v_fma_mix_f32 v71, v71, s22, s22 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  c5a8: v_cndmask_b32_e32 v69, v69, v82, vcc_lo
  c5ac: v_add_f32_e32 v68, v68, v73
  c5b0: v_mul_legacy_f32_e32 v72, v76, v75
  c5b4: v_mac_f32_e32 v90, -2.0, v77
  c5b8: v_mul_legacy_f32_e32 v67, v67, v79
  c5bc: v_fma_f32 v75, -v76, v75, 0x40490fdb                 ; 0x40490fdb=3.141593f
  c5c8: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v70             ; 0x80000000=-0f
  c5d0: v_mul_f32_e32 v73, v74, v77
  c5d4: v_add_f32_e32 v68, v68, v69
  c5d8: v_fma_f32 v80, v71, -2.0, 0x40400000                 ; 0x40400000=3f
  c5e4: v_mul_legacy_f32_e32 v67, v67, v90
  c5e8: v_cndmask_b32_e32 v70, v75, v72, vcc_lo
  c5ec: v_mul_f32_e32 v69, v73, v71
  c5f0: v_mul_legacy_f32_e32 v67, v67, v80
  c5f4: v_add_f32_e32 v68, v68, v70
  c5f8: v_mul_f32_e32 v69, v69, v69
  c5fc: v_max_f32_e32 v68, 0, v68
  c600: v_mul_legacy_f32_e32 v67, v67, v69
  c604: v_mul_legacy_f32_e32 v86, v67, v68
L_c608:
  c608: s_mov_b32 exec_lo, s3
  c60c: s_nop 0
L_c610:
  c610: s_add_u32 s14, s29, 16
  c614: s_buffer_load_dword s2, s[16:19], s14
  c61c: s_load_dwordx4 s[8:11], s[4:5], 0x360
  c624: s_waitcnt lgkmcnt(0)
  c628: s_and_b32 s2, s2, 0x1ff
  c630: s_lshl_b32 s2, s2, 4
  c634: s_buffer_load_dwordx4 s[8:11], s[8:11], s2
  c63c: s_waitcnt lgkmcnt(0)
  c640: v_mul_legacy_f32_e64 v89, s8, s11
  c648: v_mul_legacy_f32_e64 v88, s9, s11
  c650: v_mul_legacy_f32_e64 v87, s10, s11
L_c658:
  c658: s_mov_b32 exec_lo, s30
  c65c: s_mov_b32 s2, exec_lo
  c660: v_cmpx_lt_f32_e32 0, v86
  c664: s_nop 0
  c668: v_mul_legacy_f32_e32 v67, 0x3da2f983, v86            ; 0x3da2f983=0.07957747f
  c670: v_fmac_f32_e32 v60, v67, v89
  c674: v_fmac_f32_e32 v59, v67, v88
  c678: v_fmac_f32_e32 v58, v67, v87
  c67c: s_nop 0
L_c680:
  c680: s_mov_b32 exec_lo, s28
  c684: s_xor_b32 s2, s27, s26
  c688: s_cmp_eq_u32 s26, s27
  c68c: s_cbranch_scc0 -738                                  ; -> L_bb08
L_c690:
  c690: s_add_i32 s32, s32, 1
  c694: s_cmp_eq_u32 s32, 8
  c698: s_cbranch_scc0 -787                                  ; -> L_ba50
L_c69c:
  c69c: s_mov_b32 exec_lo, s24
L_c6a0:
  c6a0: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  c6a8: s_waitcnt lgkmcnt(0)
  c6ac: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  c6b4: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  c6bc: s_load_dwordx4 s[20:23], s[4:5], 0x280
  c6c4: s_waitcnt lgkmcnt(0)
  c6c8: v_mul_legacy_f32_e32 v48, s8, v29
  c6cc: v_mul_legacy_f32_e32 v49, s12, v29
  c6d0: v_mul_legacy_f32_e32 v50, s16, v29
  c6d4: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x244
  c6dc: v_fmac_f32_e32 v48, s9, v28
  c6e0: v_fmac_f32_e32 v49, s13, v28
  c6e4: v_fmac_f32_e32 v50, s17, v28
  c6e8: v_mov_b32_e32 v28, 1.0
  c6ec: v_fmac_f32_e32 v48, s10, v41
  c6f0: v_fmac_f32_e32 v49, s14, v41
  c6f4: v_fmac_f32_e32 v50, s18, v41
  c6f8: v_add_f32_e32 v29, s11, v48
  c6fc: v_add_f32_e32 v61, s15, v49
  c700: v_mov_b32_e32 v48, 0
  c704: v_add_f32_e32 v62, s19, v50
  c708: v_fma_f32 v63, v29, 2.0, -1.0
  c710: v_fma_f32 v64, v61, 2.0, -1.0
  c718: v_mov_b32_e32 v49, v48
  c71c: v_mov_b32_e32 v50, v48
  c720: v_cmp_gt_f32_e64 s8, |v63|, 1.0
  c728: v_cmp_gt_f32_e64 s9, |v64|, 1.0
  c730: v_and_b32_e32 v63, 0x7fffffff, v63
  c738: v_and_b32_e32 v64, 0x7fffffff, v64
  c740: s_or_b32 s8, s8, s9
  c744: s_xor_b32 s8, s8, -1
  c748: s_and_saveexec_b32 s20, s8
  c74c: s_cbranch_execz 19                                   ; -> L_c79c
  c750: s_load_dwordx8 s[8:15], s[4:5], 0x860
  c758: v_mov_b32_e32 v28, 1.0
  c75c: s_movk_i32 s16, 0x92
  c760: s_mov_b32 s17, 0xc00000
  c768: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  c770: s_mov_b32 s19, 0
  c774: s_waitcnt lgkmcnt(0)
  c778: image_sample_l v[48:50], [v29,v61,v28], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  c784: v_max_f32_e32 v28, v63, v64
  c788: v_add_f32_e32 v28, 0xbf666666, v28                   ; 0xbf666666=-0.9f
  c790: v_mul_legacy_f32_e64 v28, 0x41200000, v28 clamp      ; 0x41200000=10f
L_c79c:
  c79c: s_mov_b32 exec_lo, s20
  c7a0: s_waitcnt vmcnt(0)
  c7a4: v_fma_f32 v29, v49, v62, -v48
  c7ac: v_mul_legacy_f32_e64 v48, 0xb903126f, s50            ; 0xb903126f=-0.000125f
  c7b8: s_load_dwordx8 s[16:23], s[4:5], 0xa60
  c7c0: s_movk_i32 s40, 0x92
  c7c4: s_mov_b32 s41, 0xc00000
  c7cc: v_max_f32_e32 v29, 0, v29
  c7d0: v_log_f32_e32 v48, v48
  c7d4: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  c7dc: s_mov_b32 s43, 0
  c7e0: s_load_dwordx4 s[28:31], s[4:5], 0x280
  c7e8: v_min_f32_e32 v29, v50, v29
  c7ec: v_fmac_f32_e32 v44, v12, v12
  c7f0: s_load_dwordx4 s[24:27], s[4:5], 0x340
  c7f8: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x740
  c800: v_mul_legacy_f32_e32 v61, 0xbfb8aa3b, v47            ; 0xbfb8aa3b=-1.442695f
  c808: v_rcp_f32_e32 v47, v47
  c80c: v_mul_legacy_f32_e32 v48, 0x3e800000, v48            ; 0x3e800000=0.25f
  c814: v_mul_legacy_f32_e32 v29, 0xbfb8aa3b, v29            ; 0xbfb8aa3b=-1.442695f
  c81c: v_min_f32_e32 v40, 0x43160000, v40                   ; 0x43160000=150f
  c824: v_sub_f32_e32 v66, 1.0, v12
  c828: v_rsq_f32_e32 v44, v44
  c82c: v_sub_f32_e32 v41, v15, v41
  c830: v_mul_legacy_f32_e32 v62, 0xbfb8aa3b, v45            ; 0xbfb8aa3b=-1.442695f
  c838: s_waitcnt lgkmcnt(0)
  c83c: s_load_dwordx4 s[8:11], s[72:73], 32
  c844: v_mul_legacy_f32_e32 v63, 0xbfb8aa3b, v46            ; 0xbfb8aa3b=-1.442695f
  c84c: v_exp_f32_e32 v48, v48
  c850: v_mul_legacy_f32_e32 v43, v43, v47
  c854: v_max_f32_e32 v41, 0, v41
  c858: v_mul_legacy_f32_e32 v82, v62, v40
  c85c: s_buffer_load_dwordx4 s[28:31], s[28:31], 0xec
  c864: v_mul_legacy_f32_e32 v64, v44, v13
  c868: v_mul_legacy_f32_e32 v65, v44, v14
  c86c: v_mul_legacy_f32_e32 v44, v44, v12
  c870: v_mul_legacy_f32_e64 v70, s12, 0.5
  c878: v_fma_f32 v67, s12, s12, 1.0
  c880: image_sample_lz v[48:50], v48, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  c888: v_fma_f32 v68, s13, s13, 1.0
  c890: v_fma_f32 v69, s14, s14, 1.0
  c898: v_fma_f32 v75, v70, v70, 1.0
  c8a0: v_mul_legacy_f32_e64 v71, s13, 0.5
  c8a8: v_mul_legacy_f32_e64 v72, s14, 0.5
  c8b0: v_mul_legacy_f32_e64 v78, 0x3e800000, s14            ; 0x3e800000=0.25f
  c8bc: v_mul_legacy_f32_e64 v73, 0x3e800000, s12            ; 0x3e800000=0.25f
  c8c8: v_mul_legacy_f32_e64 v74, 0x3e800000, s13            ; 0x3e800000=0.25f
  c8d4: v_fma_f32 v76, v71, v71, 1.0
  c8dc: v_fma_f32 v77, v72, v72, 1.0
  c8e4: v_fma_f32 v47, v78, v78, 1.0
  c8ec: v_exp_f32_e32 v29, v29
  c8f0: v_mul_legacy_f32_e32 v79, v61, v41
  c8f4: s_waitcnt lgkmcnt(0)
  c8f8: v_mul_legacy_f32_e32 v64, s29, v64
  c8fc: v_mul_legacy_f32_e32 v81, v62, v41
  c900: v_mul_legacy_f32_e32 v84, v63, v41
  c904: v_rcp_f32_e32 v45, v45
  c908: v_mul_legacy_f32_e32 v83, v63, v40
  c90c: v_fmac_f32_e32 v64, s28, v65
  c910: v_fma_f32 v65, v73, v73, 1.0
  c918: v_mul_legacy_f32_e32 v54, 0x3d35914b, v54            ; 0x3d35914b=0.04432802f
  c920: v_add_f32_e64 v29, v29, s3 clamp
  c928: v_exp_f32_e32 v79, v79
  c92c: v_fmac_f32_e64 v64, s30, v44 mul:2
  c934: v_fma_f32 v44, v74, v74, 1.0
  c93c: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x12c
  c944: v_mul_legacy_f32_e32 v45, v42, v45
  c948: v_max_f32_e64 v42, 0x38d1b717, s30                   ; 0x38d1b717=0.0001f
  c954: v_fmac_f32_e64 v75, -v64, v70
  c95c: v_fmac_f32_e64 v67, -v64, s12
  c964: v_fmac_f32_e64 v68, -v64, s13
  c96c: v_fmac_f32_e64 v69, -v64, s14
  c974: v_fmac_f32_e64 v76, -v64, v71
  c97c: v_log_f32_e32 v75, v75
  c980: v_fmac_f32_e64 v77, -v64, v72
  c988: v_fmac_f32_e64 v65, -v64, v73
  c990: v_fmac_f32_e64 v44, -v64, v74
  c998: v_fmac_f32_e64 v47, -v64, v78
  c9a0: v_log_f32_e32 v67, v67
  c9a4: v_fma_f32 v70, -v70, v70, 1.0
  c9ac: v_fma_f32 v71, -v71, v71, 1.0
  c9b4: s_buffer_load_dword s3, s[24:27], 84
  c9bc: v_fma_f32 v72, -v72, v72, 1.0
  c9c4: v_log_f32_e32 v68, v68
  c9c8: v_mul_legacy_f32_e32 v53, 0x3d35914b, v53            ; 0x3d35914b=0.04432802f
  c9d0: v_mul_legacy_f32_e32 v52, 0x3d35914b, v52            ; 0x3d35914b=0.04432802f
  c9d8: s_waitcnt lgkmcnt(0)
  c9dc: v_readlane_b32 s11, v112, 0
  c9e4: v_log_f32_e32 v69, v69
  c9e8: v_mul_legacy_f32_e32 v64, 0x3fc00000, v67            ; 0x3fc00000=1.5f
  c9f0: s_or_b32 s1, s1, s11
  c9f4: v_mul_legacy_f32_e32 v67, 0x3fc00000, v68            ; 0x3fc00000=1.5f
  c9fc: v_log_f32_e32 v76, v76
  ca00: s_xor_b32 s1, s1, -1
  ca04: v_mul_legacy_f32_e32 v68, 0x3fc00000, v69            ; 0x3fc00000=1.5f
  ca0c: v_mul_legacy_f32_e32 v69, 0x3fc00000, v75            ; 0x3fc00000=1.5f
  ca14: v_log_f32_e32 v77, v77
  ca18: v_mul_legacy_f32_e32 v75, 0x3fc00000, v76            ; 0x3fc00000=1.5f
  ca20: v_exp_f32_e32 v69, v69
  ca24: v_exp_f32_e32 v75, v75
  ca28: v_mul_legacy_f32_e32 v76, 0x3fc00000, v77            ; 0x3fc00000=1.5f
  ca30: v_rcp_f32_e32 v69, v69
  ca34: v_rcp_f32_e32 v42, v42
  ca38: v_mul_legacy_f32_e32 v69, v70, v69
  ca3c: v_sub_f32_e32 v70, s2, v29
  ca40: v_rcp_f32_e32 v75, v75
  ca44: v_fma_f32 v77, v17, v42, 1.0
  ca4c: v_fmac_f32_e32 v29, v70, v28
  ca50: v_exp_f32_e32 v81, v81
  ca54: v_mul_legacy_f32_e32 v42, v41, v42
  ca58: v_fma_f32 v28, -s12, s12, 1.0
  ca60: v_fma_f32 v70, -s13, s13, 1.0
  ca68: v_mul_legacy_f32_e32 v29, v29, v51
  ca6c: v_mul_legacy_f32_e32 v51, v40, v66
  ca70: v_mul_legacy_f32_e32 v71, v71, v75
  ca74: v_mul_legacy_f32_e32 v75, v77, v40
  ca78: v_log_f32_e32 v65, v65
  ca7c: v_mul_legacy_f32_e32 v85, v63, v42
  ca80: v_mul_legacy_f32_e32 v80, v61, v51
  ca84: v_mul_legacy_f32_e32 v41, v61, v75
  ca88: v_log_f32_e32 v44, v44
  ca8c: v_exp_f32_e32 v80, v80
  ca90: v_mul_legacy_f32_e32 v65, 0x3fc00000, v65            ; 0x3fc00000=1.5f
  ca98: v_log_f32_e32 v47, v47
  ca9c: v_mul_legacy_f32_e32 v44, 0x3fc00000, v44            ; 0x3fc00000=1.5f
  caa4: v_sub_f32_e32 v80, 1.0, v80
  caa8: v_exp_f32_e32 v64, v64
  caac: v_mul_legacy_f32_e32 v79, v79, v80
  cab0: v_mul_legacy_f32_e32 v80, v62, v51
  cab4: v_exp_f32_e32 v67, v67
  cab8: v_mul_legacy_f32_e32 v47, 0x3fc00000, v47            ; 0x3fc00000=1.5f
  cac0: v_mul_legacy_f32_e32 v51, v63, v51
  cac4: v_exp_f32_e32 v80, v80
  cac8: v_exp_f32_e32 v68, v68
  cacc: v_sub_f32_e32 v80, 1.0, v80
  cad0: v_exp_f32_e32 v41, v41
  cad4: v_mul_legacy_f32_e32 v80, v81, v80
  cad8: v_mul_legacy_f32_e32 v81, v61, v40
  cadc: v_mul_legacy_f32_e32 v40, v61, v42
  cae0: v_exp_f32_e32 v76, v76
  cae4: v_mul_legacy_f32_e32 v61, v62, v42
  cae8: v_mul_legacy_f32_e32 v42, v62, v75
  caec: v_sub_f32_e32 v41, 1.0, v41
  caf0: v_mul_legacy_f32_e32 v62, v63, v75
  caf4: v_rcp_f32_e32 v64, v64
  caf8: v_exp_f32_e32 v40, v40
  cafc: v_rcp_f32_e32 v67, v67
  cb00: v_mul_legacy_f32_e32 v28, v28, v64
  cb04: v_exp_f32_e32 v65, v65
  cb08: v_mul_legacy_f32_e32 v63, v40, v41
  cb0c: v_mul_legacy_f32_e32 v28, 0x3da2f983, v28            ; 0x3da2f983=0.07957747f
  cb14: v_exp_f32_e32 v44, v44
  cb18: v_mul_legacy_f32_e32 v64, v70, v67
  cb1c: v_fma_f32 v70, -v73, v73, 1.0
  cb24: v_fmac_f32_e32 v28, 0x3d22f983, v69                  ; 0x3d22f983=0.03978873f
  cb2c: v_mul_legacy_f32_e32 v69, s8, v29
  cb30: v_exp_f32_e32 v47, v47
  cb34: v_mul_legacy_f32_e32 v64, 0x3da2f983, v64            ; 0x3da2f983=0.07957747f
  cb3c: v_mul_legacy_f32_e32 v69, s3, v69
  cb40: v_rcp_f32_e32 v68, v68
  cb44: v_fmac_f32_e32 v64, 0x3d22f983, v71                  ; 0x3d22f983=0.03978873f
  cb4c: v_mul_legacy_f32_e32 v71, s9, v29
  cb50: v_mul_legacy_f32_e32 v29, s10, v29
  cb54: v_exp_f32_e32 v40, v42
  cb58: v_fma_f32 v42, -s14, s14, 1.0
  cb60: v_mul_legacy_f32_e32 v71, s3, v71
  cb64: v_mul_legacy_f32_e32 v29, s3, v29
  cb68: v_rcp_f32_e32 v76, v76
  cb6c: v_mul_legacy_f32_e32 v67, v42, v68
  cb70: v_rcp_f32_e32 v65, v65
  cb74: v_mul_legacy_f32_e32 v67, 0x3da2f983, v67            ; 0x3da2f983=0.07957747f
  cb7c: v_sub_f32_e32 v40, 1.0, v40
  cb80: v_exp_f32_e32 v62, v62
  cb84: v_mul_legacy_f32_e32 v68, v72, v76
  cb88: v_fma_f32 v72, -v74, v74, 1.0
  cb90: v_fma_f32 v74, -v78, v78, 1.0
  cb98: v_rcp_f32_e32 v44, v44
  cb9c: v_mul_legacy_f32_e32 v65, v70, v65
  cba0: v_fmac_f32_e32 v67, 0x3d22f983, v68                  ; 0x3d22f983=0.03978873f
  cba8: v_rcp_f32_e32 v47, v47
  cbac: v_sub_f32_e32 v62, 1.0, v62
  cbb0: v_fmac_f32_e32 v28, 0x3ca2f983, v65                  ; 0x3ca2f983=0.01989437f
  cbb8: v_exp_f32_e32 v41, v61
  cbbc: v_mul_legacy_f32_e32 v44, v72, v44
  cbc0: v_exp_f32_e32 v76, v85
  cbc4: v_mul_legacy_f32_e32 v47, v74, v47
  cbc8: v_fmac_f32_e32 v64, 0x3ca2f983, v44                  ; 0x3ca2f983=0.01989437f
  cbd0: v_exp_f32_e32 v51, v51
  cbd4: v_mul_legacy_f32_e32 v61, v41, v40
  cbd8: v_fmac_f32_e32 v67, 0x3ca2f983, v47                  ; 0x3ca2f983=0.01989437f
  cbe0: v_rcp_f32_e32 v75, v77
  cbe4: v_mul_legacy_f32_e32 v62, v76, v62
  cbe8: v_exp_f32_e32 v40, v81
  cbec: v_sub_f32_e32 v51, 1.0, v51
  cbf0: v_exp_f32_e32 v41, v82
  cbf4: v_mul_legacy_f32_e64 v63, v63, v75 clamp
  cbfc: v_exp_f32_e32 v42, v83
  cc00: v_sub_f32_e64 v70, 1.0, v40 clamp
  cc08: v_exp_f32_e32 v73, v84
  cc0c: v_sub_f32_e64 v72, 1.0, v41 clamp
  cc14: v_rcp_f32_e32 v66, v66
  cc18: v_sub_f32_e64 v74, 1.0, v42 clamp
  cc20: v_rcp_f32_e32 v46, v46
  cc24: v_mul_legacy_f32_e32 v46, v33, v46
  cc28: s_waitcnt vmcnt(0)
  cc2c: v_mul_legacy_f32_e32 v29, v29, v50
  cc30: v_mul_legacy_f32_e32 v44, v69, v48
  cc34: v_mul_legacy_f32_e32 v47, v71, v49
  cc38: v_mul_legacy_f32_e64 v48, v61, v75 clamp
  cc40: v_mul_legacy_f32_e64 v49, v62, v75 clamp
  cc48: v_mul_legacy_f32_e32 v29, v29, v67
  cc4c: v_mul_legacy_f32_e32 v28, v44, v28
  cc50: v_mul_legacy_f32_e32 v44, v47, v64
  cc54: v_mul_legacy_f32_e32 v47, v73, v51
  cc58: v_mul_legacy_f32_e64 v50, v79, v66 clamp
  cc60: v_mul_legacy_f32_e32 v29, v29, v49
  cc64: v_mul_legacy_f32_e32 v28, v28, v63
  cc68: v_mul_legacy_f32_e32 v48, v44, v48
  cc6c: v_mul_legacy_f32_e64 v44, v80, v66 clamp
  cc74: v_mul_legacy_f32_e64 v47, v47, v66 clamp
  cc7c: v_fmac_f32_e32 v29, v74, v58
  cc80: v_fmac_f32_e32 v28, v70, v60
  cc84: v_fmac_f32_e32 v48, v72, v59
  cc88: v_fmac_f32_e32 v29, v52, v47
  cc8c: v_fmac_f32_e32 v28, v54, v50
  cc90: v_fmac_f32_e32 v48, v53, v44
  cc94: v_mul_legacy_f32_e32 v33, v29, v46
  cc98: v_mul_legacy_f32_e32 v44, v28, v43
  cc9c: v_mul_legacy_f32_e32 v43, v48, v45
  cca0: s_and_saveexec_b32 s1, s1
  cca4: s_cbranch_execz 21                                   ; -> L_ccfc
  cca8: v_mul_legacy_f32_e64 v28, v17, -v39
  ccb0: v_fma_f32 v29, -v28, v28, 1.0
  ccb8: v_fma_f32 v29, 0xbfa947ae, v29, 1.0                  ; 0xbfa947ae=-1.3225f
  ccc4: v_sqrt_f32_e32 v45, v29
  ccc8: v_cmp_le_f32_e32 vcc_lo, 0, v29
  cccc: v_fmac_f32_e32 v45, 0x3f933333, v28                  ; 0x3f933333=1.15f
  ccd4: v_mul_legacy_f32_e32 v47, v45, v39
  ccd8: v_fmac_f32_e32 v47, 0xbf933333, v12                  ; 0xbf933333=-1.15f
  cce0: v_cndmask_b32_e32 v28, 0, v47, vcc_lo
  cce4: v_cmp_lg_f32_e32 vcc_lo, 0, v28
  cce8: v_cndmask_b32_e64 v47, 0, 1.0, vcc_lo
  ccf0: v_mul_legacy_f32_e32 v40, v47, v40
  ccf4: v_mul_legacy_f32_e32 v41, v47, v41
  ccf8: v_mul_legacy_f32_e32 v42, v47, v42
L_ccfc:
  ccfc: s_mov_b32 exec_lo, s1
  cd00: s_and_b32 vcc_lo, exec_lo, s0
  cd04: s_cbranch_vccnz 24                                   ; -> L_cd68
  cd08: v_mul_legacy_f32_e32 v28, v39, v17
  cd0c: s_mov_b32 s1, 0x3f7ae148                             ; 0x3f7ae148=0.98f
  cd14: v_max_f32_e32 v28, 0x38d1b717, v28                   ; 0x38d1b717=0.0001f
  cd1c: v_sub_f32_e32 v28, 1.0, v28
  cd20: v_mul_legacy_f32_e32 v29, v28, v28
  cd24: v_mul_legacy_f32_e32 v29, v29, v29
  cd28: v_mul_legacy_f32_e32 v28, v29, v28
  cd2c: v_fma_f32 v46, v28, s1, 0x3ca3d70a                   ; 0x3ca3d70a=0.02f
  cd38: v_fma_f32 v28, 0xbf7ae148, v28, s1                   ; 0xbf7ae148=-0.98f
  cd44: v_mul_legacy_f32_e32 v39, v46, v56
  cd48: v_mul_legacy_f32_e32 v45, v46, v57
  cd4c: v_mul_legacy_f32_e32 v29, v46, v55
  cd50: v_fmac_f32_e32 v39, v28, v33
  cd54: v_fmac_f32_e32 v45, v28, v43
  cd58: v_fmac_f32_e32 v29, v28, v44
  cd5c: v_mov_b32_e32 v33, v39
  cd60: v_mov_b32_e32 v43, v45
  cd64: v_mov_b32_e32 v44, v29
L_cd68:
  cd68: s_mov_b32 exec_lo, s68
  cd6c: v_fma_f32 v28, v40, v37, v44
  cd74: v_fma_f32 v29, v41, v38, v43
  cd7c: v_fmac_f32_e32 v38, v43, v36
  cd80: v_fma_f32 v39, v42, v30, v33
  cd88: v_fmac_f32_e32 v37, v44, v34
  cd8c: v_fmac_f32_e32 v30, v33, v35
  cd90: v_mul_legacy_f32_e32 v35, v35, v22
  cd94: v_cndmask_b32_e64 v43, v38, v29, s0
  cd9c: v_mul_legacy_f32_e32 v24, v36, v24
  cda0: v_cndmask_b32_e64 v46, v37, v28, s0
  cda8: v_cndmask_b32_e64 v29, v30, v39, s0
  cdb0: v_mul_legacy_f32_e32 v23, v34, v23
  cdb4: v_fmac_f32_e32 v43, v24, v41
  cdb8: v_fmac_f32_e32 v29, v35, v42
  cdbc: v_fmac_f32_e32 v46, v23, v40
  cdc0: v_mov_b32_e32 v24, v43
  cdc4: v_mov_b32_e32 v22, v29
  cdc8: v_mov_b32_e32 v23, v46
L_cdcc:
  cdcc: s_andn2_b32 vcc_lo, exec_lo, s95
  cdd0: s_cbranch_vccnz 22                                   ; -> L_ce2c
  cdd4: s_load_dwordx4 s[8:11], s[72:73], 32
  cddc: v_sub_f32_e32 v28, 1.0, v31
  cde0: s_waitcnt lgkmcnt(0)
  cde4: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x148
  cdec: s_waitcnt lgkmcnt(0)
  cdf0: v_add_f32_e64 v29, s8, -1.0
  cdf8: v_add_f32_e64 v30, s9, -1.0
  ce00: v_add_f32_e64 v31, s10, -1.0
  ce08: v_fma_f32 v29, v29, v28, 1.0
  ce10: v_fma_f32 v30, v30, v28, 1.0
  ce18: v_fma_f32 v28, v31, v28, 1.0
  ce20: v_mul_legacy_f32_e32 v23, v29, v23
  ce24: v_mul_legacy_f32_e32 v24, v30, v24
  ce28: v_mul_legacy_f32_e32 v22, v28, v22
L_ce2c:
  ce2c: s_mov_b32 exec_lo, s69
  ce30: v_readlane_b32 s1, v112, 2
  ce38: s_and_b32 s2, s96, 0x400020
  ce40: s_xor_b32 s1, s1, -1
  ce44: s_cmp_eq_u32 s2, 0
  ce48: s_cselect_b32 s2, exec_lo, 0
  ce4c: s_or_b32 s1, s1, s2
  ce50: s_xor_b32 s1, s1, -1
  ce54: s_and_saveexec_b32 s84, s1
  ce58: s_cbranch_execz 0x1336                               ; -> L_11b34
  ce5c: v_cmp_nlt_f32_e32 vcc_lo, 0, v32
  ce60: v_mov_b32_e32 v37, 1.0
  ce64: s_and_b32 s1, vcc_lo, s98
  ce68: s_and_saveexec_b32 s1, s1
  ce6c: s_cbranch_execz 42                                   ; -> L_cf18
  ce70: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  ce78: s_lshl_b32 s8, s97, 5
  ce7c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  ce84: s_load_dwordx8 s[8:15], s[6:7], s8
  ce8c: s_mov_b32 s23, 0
  ce90: s_waitcnt lgkmcnt(0)
  ce94: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x210
  ce9c: s_buffer_load_dwordx2 s[20:21], s[16:19], 0x220
  cea4: s_waitcnt lgkmcnt(0)
  cea8: v_sub_f32_e64 v31, 1.0, s21
  ceb0: v_fma_f32 v28, s2, v20, s20
  ceb8: s_mov_b32 s21, 0xc00000
  cec0: s_movk_i32 s20, 0x1b6
  cec4: s_buffer_load_dword s2, s[16:19], 0xb30
  cecc: v_fmac_f32_e64 v31, -v21, s3
  ced4: image_sample_lz v28, [v28,v31], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  cee0: s_waitcnt lgkmcnt(0)
  cee4: v_rcp_f32_e64 v29, s2 mul:2
  ceec: v_and_b32_e32 v30, 0x7fffffff, v29
  cef4: v_cmp_class_f32_e64 vcc_lo, v29, 0x204
  cf00: v_cndmask_b32_e32 v29, v29, v30, vcc_lo
  cf04: s_waitcnt vmcnt(0)
  cf08: v_sub_f32_e32 v28, v19, v28
  cf0c: v_add_f32_e32 v28, s2, v28
  cf10: v_mul_legacy_f32_e64 v37, v29, v28 clamp
L_cf18:
  cf18: s_mov_b32 exec_lo, s1
  cf1c: v_rcp_f32_e32 v30, v12
  cf20: v_cmp_lg_f32_e32 vcc_lo, 0, v12
  cf24: v_sub_f32_e32 v31, v15, v16
  cf28: v_cmp_lt_f32_e64 s1, 0, v32
  cf30: v_mov_b32_e32 v32, 1.0
  cf34: v_subrev_f32_e32 v29, s48, v26
  cf38: v_subrev_f32_e32 v28, s49, v27
  cf3c: s_and_b32 s2, s96, 32
  cf40: v_mov_b32_e32 v33, v32
  cf44: v_cndmask_b32_e32 v30, 0, v30, vcc_lo
  cf48: s_cmp_eq_u32 s2, 0
  cf4c: v_mul_legacy_f32_e32 v30, v31, v30
  cf50: v_mov_b32_e32 v31, v32
  cf54: v_max_f32_e32 v36, 0x38d1b717, v30                   ; 0x38d1b717=0.0001f
  cf5c: v_mov_b32_e32 v30, 0
  cf60: v_mov_b32_e32 v35, v30
  cf64: v_mov_b32_e32 v34, v30
  cf68: s_cbranch_scc1 0x844                                 ; -> L_f07c
  cf6c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  cf74: v_mul_legacy_f32_e32 v31, v27, v27
  cf78: v_mov_b32_e32 v38, 0
  cf7c: s_and_b32 s2, s0, s1
  cf80: v_fmac_f32_e32 v31, v26, v26
  cf84: v_mov_b32_e32 v43, v38
  cf88: v_mov_b32_e32 v41, v38
  cf8c: v_fmac_f32_e32 v31, v25, v25
  cf90: v_sqrt_f32_e32 v30, v31
  cf94: s_waitcnt lgkmcnt(0)
  cf98: s_buffer_load_dwordx4 s[8:11], s[8:11], 0xb70
  cfa0: s_waitcnt lgkmcnt(0)
  cfa4: v_fma_f32 v31, v30, s10, s11 clamp
  cfac: v_fma_f32 v32, v18, s8, s9 clamp
  cfb4: v_mul_legacy_f32_e32 v31, v31, v32
  cfb8: v_mov_b32_e32 v32, 1.0
  cfbc: v_cmp_eq_f32_e32 vcc_lo, 0, v31
  cfc0: v_mov_b32_e32 v40, v32
  cfc4: v_mov_b32_e32 v35, v32
  cfc8: s_or_b32 s2, s2, vcc_lo
  cfcc: s_xor_b32 s2, s2, -1
  cfd0: s_and_saveexec_b32 s85, s2
  cfd4: s_cbranch_execz 0x79d                                ; -> L_ee4c
  cfd8: s_andn2_b32 vcc_lo, exec_lo, s0
  cfdc: s_cbranch_vccnz 5                                    ; -> L_cff4
  cfe0: v_mov_b32_e32 v34, v18
  cfe4: v_fmac_f32_e32 v25, v36, v12
  cfe8: v_fmac_f32_e32 v27, v36, v13
  cfec: v_fmac_f32_e32 v26, v36, v14
  cff0: s_branch 3                                           ; -> L_d000
L_cff4:
  cff4: v_cndmask_b32_e64 v34, v18, v36, s1
  cffc: s_nop 0
L_d000:
  d000: s_load_dwordx4 s[12:15], s[4:5], 0x280
  d008: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  d010: v_mul_legacy_f32_e32 v39, v13, v13
  d014: v_mov_b32_e32 v32, -1.0
  d018: v_fmac_f32_e32 v39, v14, v14
  d01c: v_mov_b32_e32 v33, v32
  d020: v_fmac_f32_e32 v39, v12, v12
  d024: v_mul_legacy_f32_e32 v42, 4.0, v39
  d028: v_cmp_eq_f32_e64 s2, 0, v39
  d030: s_waitcnt lgkmcnt(0)
  d034: s_buffer_load_dwordx2 s[74:75], s[12:15], 0x258
  d03c: s_buffer_load_dwordx4 s[32:35], s[8:11], 0x3e0
  d044: s_buffer_load_dwordx2 s[6:7], s[8:11], 0x918
  d04c: s_waitcnt lgkmcnt(0)
  d050: v_subrev_f32_e32 v35, s75, v28
  d054: v_subrev_f32_e32 v44, s74, v29
  d058: v_add_f32_e32 v46, s6, v16
  d05c: v_add_f32_e64 v43, s32, s6
  d064: v_mul_legacy_f32_e32 v41, v35, v35
  d068: v_mul_legacy_f32_e32 v35, v35, v13
  d06c: v_fmac_f32_e32 v41, v44, v44
  d070: v_fmac_f32_e32 v35, v44, v14
  d074: v_fmac_f32_e32 v41, v46, v46
  d078: v_fmac_f32_e64 v35, v46, v12 mul:2
  d080: v_sqrt_f32_e32 v38, v41
  d084: v_fmac_f32_e64 v41, -v43, v43
  d08c: v_mul_legacy_f32_e32 v40, v42, v41
  d090: v_subrev_f32_e32 v38, s6, v38
  d094: v_fma_f32 v40, v35, v35, -v40
  d09c: v_subrev_f32_e32 v38, s32, v38
  d0a0: v_cmp_gt_f32_e32 vcc_lo, 0, v40
  d0a4: v_mul_legacy_f32_e64 v38, v38, s34 clamp
  d0ac: s_or_b32 s3, s2, vcc_lo
  d0b0: s_xor_b32 s3, s3, -1
  d0b4: s_and_saveexec_b32 s3, s3
  d0b8: v_sqrt_f32_e32 v32, v40
  d0bc: v_add_f32_e32 v33, v39, v39
  d0c0: v_rcp_f32_e32 v40, v33
  d0c4: v_sub_f32_e64 v33, -v35, v32
  d0cc: v_sub_f32_e32 v35, v32, v35
  d0d0: v_mul_legacy_f32_e32 v33, v33, v40
  d0d4: v_mul_legacy_f32_e32 v32, v35, v40
  d0d8: s_mov_b32 exec_lo, s3
  d0dc: v_cmp_ge_f32_e32 vcc_lo, 0, v38
  d0e0: v_cmp_lt_f32_e64 s3, 0, v38
  d0e8: s_and_b32 vcc_lo, exec_lo, vcc_lo
  d0ec: s_cbranch_vccnz 7                                    ; -> L_d10c
  d0f0: v_min_f32_e32 v32, v33, v32
  d0f4: v_add_f32_e64 v33, s7, s7
  d0fc: v_cmp_gt_f32_e32 vcc_lo, 0, v32
  d100: v_cndmask_b32_e32 v33, v32, v33, vcc_lo
  d104: v_mov_b32_e32 v32, 0
  d108: s_branch 3                                           ; -> L_d118
L_d10c:
  d10c: v_max_f32_e32 v32, v33, v32
  d110: v_add_f32_e64 v33, s7, s7
L_d118:
  d118: v_min_f32_e32 v33, v33, v34
  d11c: v_cndmask_b32_e64 v35, v32, v34, s3
  d124: v_mov_b32_e32 v38, 0
  d128: v_mov_b32_e32 v32, 1.0
  d12c: s_mov_b32 s86, exec_lo
  d130: v_cndmask_b32_e64 v33, 0, v33, s3
  d138: v_min_f32_e32 v34, v35, v34
  d13c: v_mov_b32_e32 v41, v38
  d140: v_mov_b32_e32 v35, v32
  d144: v_mov_b32_e32 v40, v32
  d148: v_mov_b32_e32 v43, v38
  d14c: v_cmpx_lt_f32_e32 v33, v34
  d150: s_cbranch_execz 0x73e                                ; -> L_ee4c
  d154: v_subrev_f32_e32 v27, s49, v27
  d158: v_subrev_f32_e32 v32, s48, v26
  d15c: v_subrev_f32_e32 v25, s50, v25
  d160: v_add_f32_e64 v43, s33, s6
  d168: v_subrev_f32_e32 v26, s75, v27
  d16c: v_subrev_f32_e32 v35, s74, v32
  d170: v_add_f32_e32 v47, s6, v25
  d174: v_mul_legacy_f32_e32 v40, v26, v26
  d178: v_mul_legacy_f32_e32 v45, v26, v13
  d17c: v_mov_b32_e32 v26, -1.0
  d180: v_fmac_f32_e32 v40, v35, v35
  d184: v_fmac_f32_e32 v45, v35, v14
  d188: v_fmac_f32_e32 v40, v47, v47
  d18c: v_fmac_f32_e64 v45, v47, v12 mul:2
  d194: v_fmac_f32_e64 v40, -v43, v43
  d19c: v_mul_legacy_f32_e32 v35, v42, v40
  d1a0: v_fma_f32 v40, v45, v45, -v35
  d1a8: v_mov_b32_e32 v35, v26
  d1ac: v_cmp_gt_f32_e32 vcc_lo, 0, v40
  d1b0: s_or_b32 s3, s2, vcc_lo
  d1b4: s_xor_b32 s3, s3, -1
  d1b8: s_and_saveexec_b32 s3, s3
  d1bc: v_sqrt_f32_e32 v26, v40
  d1c0: v_add_f32_e32 v35, v39, v39
  d1c4: v_rcp_f32_e32 v40, v35
  d1c8: v_sub_f32_e64 v35, -v45, v26
  d1d0: v_sub_f32_e32 v26, v26, v45
  d1d4: v_mul_legacy_f32_e32 v35, v35, v40
  d1d8: v_mul_legacy_f32_e32 v26, v26, v40
  d1dc: s_mov_b32 exec_lo, s3
  d1e0: s_load_dwordx4 s[8:11], s[4:5], 0xb80
  d1e8: v_mov_b32_e32 v38, -1.0
  d1ec: v_mov_b32_e32 v40, v38
  d1f0: s_waitcnt lgkmcnt(0)
  d1f4: s_buffer_load_dwordx4 s[8:11], s[8:11], 32
  d1fc: s_waitcnt lgkmcnt(0)
  d200: v_fma_f32 v43, 0x3a83126f, v27, -s10                 ; 0x3a83126f=0.001f
  d20c: v_fma_f32 v45, 0x3a83126f, v25, -s11                 ; 0x3a83126f=0.001f
  d218: v_fma_f32 v44, 0x3a83126f, v32, -s9                  ; 0x3a83126f=0.001f
  d224: v_mul_legacy_f32_e32 v47, v43, v13
  d228: v_mul_legacy_f32_e32 v43, v43, v43
  d22c: v_add_f32_e32 v45, s8, v45
  d230: v_fmac_f32_e32 v47, v44, v14
  d234: v_fmac_f32_e32 v43, v44, v44
  d238: v_fmac_f32_e64 v47, v45, v12 mul:2
  d240: v_fmac_f32_e32 v43, v45, v45
  d244: v_fmac_f32_e64 v43, -s8, s8
  d24c: v_mul_legacy_f32_e32 v42, v42, v43
  d250: v_fma_f32 v42, v47, v47, -v42
  d258: v_cmp_gt_f32_e32 vcc_lo, 0, v42
  d25c: s_or_b32 s2, s2, vcc_lo
  d260: s_xor_b32 s2, s2, -1
  d264: s_and_saveexec_b32 s2, s2
  d268: v_sqrt_f32_e32 v38, v42
  d26c: v_add_f32_e32 v40, v39, v39
  d270: v_rcp_f32_e32 v42, v40
  d274: v_sub_f32_e64 v40, -v47, v38
  d27c: v_sub_f32_e32 v43, v38, v47
  d280: v_mul_legacy_f32_e32 v40, v40, v42
  d284: v_mul_legacy_f32_e32 v38, v43, v42
  d288: s_mov_b32 exec_lo, s2
  d28c: v_mul_legacy_f32_e32 v40, 0x447a0000, v40            ; 0x447a0000=1000f
  d294: v_mul_legacy_f32_e32 v43, 0x447a0000, v38            ; 0x447a0000=1000f
  d29c: v_cmp_lt_f32_e32 vcc_lo, 0, v40
  d2a0: v_cmp_lt_f32_e64 s2, 0, v43
  d2a8: s_and_b32 s2, vcc_lo, s2
  d2ac: s_and_saveexec_b32 s2, s2
  d2b0: s_cbranch_execz 14                                   ; -> L_d2ec
  d2b4: s_load_dwordx4 s[8:11], s[72:73], 0xe0
  d2bc: s_mov_b32 s3, exec_lo
  d2c0: s_waitcnt lgkmcnt(0)
  d2c4: s_buffer_load_dword s7, s[8:11], 56
  d2cc: s_waitcnt lgkmcnt(0)
  d2d0: v_cmpx_lt_f32_e32 s7, v34
  d2d4: v_min3_f32 v38, v34, v40, v43
  d2dc: v_mov_b32_e32 v40, 0
  d2e0: s_andn2_b32 exec_lo, s3, exec_lo
  d2e4: v_mov_b32_e32 v40, 1
  d2e8: s_mov_b32 exec_lo, s3
L_d2ec:
  d2ec: s_andn2_b32 exec_lo, s2, exec_lo
  d2f0: v_mov_b32_e32 v40, 1
  d2f4: s_mov_b32 exec_lo, s2
  d2f8: s_mov_b32 s3, exec_lo
  d2fc: v_cmpx_ne_u32_e32 0, v40
  d300: v_max_f32_e32 v43, v35, v26
  d304: v_cmp_lt_f32_e64 s2, 0, v26
  d30c: v_cmp_lt_f32_e32 vcc_lo, 0, v35
  d310: v_min_f32_e32 v26, v34, v43
  d314: s_or_b32 vcc_lo, vcc_lo, s2
  d318: v_cndmask_b32_e32 v38, 0, v26, vcc_lo
  d31c: s_mov_b32 exec_lo, s3
  d320: s_load_dwordx4 s[12:15], s[4:5], 0xb80
  d328: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  d330: v_rsq_f32_e32 v40, v39
  d334: s_waitcnt lgkmcnt(0)
  d338: s_buffer_load_dwordx4 s[8:11], s[16:19], 0x490
  d340: s_buffer_load_dword s2, s[16:19], 0x808
  d348: s_buffer_load_dwordx4 s[40:43], s[12:15], 0xb4
  d350: s_buffer_load_dwordx4 s[36:39], s[12:15], 0xe0
  d358: s_waitcnt lgkmcnt(0)
  d35c: v_min_f32_e32 v35, s2, v38
  d360: s_mov_b32 s2, exec_lo
  d364: v_sub_f32_e32 v26, v35, v33
  d368: v_mul_legacy_f32_e32 v38, 0x3ba3d70a, v26            ; 0x3ba3d70a=0.005f
  d370: v_rndne_f32_e32 v38, v38
  d374: v_max_f32_e32 v38, 1.0, v38
  d378: v_rcp_f32_e32 v43, v38
  d37c: v_mul_legacy_f32_e32 v38, v26, v43
  d380: v_max_f32_e32 v43, 0x3c23d70a, v26                   ; 0x3c23d70a=0.01f
  d388: v_max_f32_e32 v38, 0x358637bd, v38                   ; 0x358637bd=1e-06f
  d390: v_min_f32_e32 v38, v38, v43
  d394: v_fma_f32 v26, 0.5, v38, v33
  d39c: v_min_f32_e32 v26, v26, v35
  d3a0: v_fma_f32 v58, v26, v13, v27
  d3a8: v_fma_f32 v57, v26, v14, v32
  d3b0: v_fma_f32 v39, v26, v12, v25
  d3b8: v_mul_legacy_f32_e32 v26, v40, v14
  d3bc: v_subrev_f32_e32 v41, s75, v58
  d3c0: v_subrev_f32_e32 v47, s74, v57
  d3c4: v_add_f32_e32 v43, s6, v39
  d3c8: v_mul_legacy_f32_e32 v42, v41, v41
  d3cc: v_mul_legacy_f32_e32 v41, v40, v13
  d3d0: v_fmac_f32_e32 v42, v47, v47
  d3d4: v_mul_legacy_f32_e32 v44, s9, v41
  d3d8: v_mul_legacy_f32_e64 v41, s36, v33 clamp
  d3e0: v_fmac_f32_e32 v42, v43, v43
  d3e4: v_mul_legacy_f32_e32 v43, v40, v12
  d3e8: v_fmac_f32_e32 v44, s8, v26
  d3ec: v_sub_f32_e32 v26, s41, v41
  d3f0: v_sqrt_f32_e32 v40, v42
  d3f4: v_fmac_f32_e32 v44, s10, v43
  d3f8: v_mul_legacy_f32_e32 v42, s42, v26
  d3fc: v_med3_f32 v26, v44, -1.0, 1.0
  d404: v_subrev_f32_e32 v45, s6, v40
  d408: v_cmpx_gt_f32_e32 s41, v41
  d40c: v_add_f32_e32 v42, v42, v41
  d410: v_mul_legacy_f32_e32 v41, s41, v41
  d414: v_rcp_f32_e32 v42, v42
  d418: v_mul_legacy_f32_e32 v42, v41, v42
  d41c: s_andn2_b32 exec_lo, s2, exec_lo
  d420: v_sub_f32_e32 v43, 0x3f800008, v41                   ; 0x3f800008=1.000001f
  d428: v_add_f32_e32 v41, -1.0, v41
  d42c: v_sub_f32_e32 v42, v43, v42
  d430: v_sub_f32_e64 v43, 1.0, s41
  d438: v_rcp_f32_e32 v42, v42
  d43c: v_mul_legacy_f32_e32 v41, v41, v43
  d440: v_fma_f32 v42, v41, v42, 1.0
  d448: s_mov_b32 exec_lo, s2
  d44c: v_mul_legacy_f32_e64 v41, 0x3983126f, v45 clamp      ; 0x3983126f=0.00025f
  d458: s_load_dwordx4 s[16:19], s[4:5], 0x2e0
  d460: s_load_dwordx8 s[8:15], s[4:5], 0x660
  d468: v_mov_b32_e32 v47, 0x3ec00000                        ; 0x3ec00000=0.375f
  d470: s_mov_b32 s23, 0
  d474: v_log_f32_e64 v41, v41 div:2
  d47c: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  d484: s_mov_b32 s21, 0xc00000
  d48c: s_movk_i32 s20, 0x92
  d490: v_mov_b32_e32 v43, 0x3f200000                        ; 0x3f200000=0.625f
  d498: v_max_f32_e64 v42, v42, v42 clamp
  d4a0: v_mov_b32_e32 v59, 0
  d4a4: v_mov_b32_e32 v52, 1.0
  d4a8: s_mov_b32 s24, exec_lo
  d4ac: v_exp_f32_e32 v46, v41
  d4b0: v_add_f32_e64 v41, s40, -1.0
  d4b8: s_waitcnt vmcnt(0)
  d4bc: v_mov_b32_e32 v53, v59
  d4c0: v_fma_f32 v42, v41, v42, 1.0
  d4c8: s_waitcnt lgkmcnt(0)
  d4cc: s_buffer_load_dword s7, s[16:19], 0x6dc
  d4d4: image_sample_lz v[48:50], [v46,v47], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  d4e0: v_mov_b32_e32 v47, 0x3e000000                        ; 0x3e000000=0.125f
  d4e8: image_sample_lz v[61:63], [v46,v47], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  d4f4: image_sample_lz v[54:56], [v46,v43], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  d500: v_nop
  d504: s_load_dwordx4 s[8:11], s[4:5], 0xb80
  d50c: s_load_dwordx4 s[12:15], s[4:5], 0xbc0
  d514: v_fma_f32 v43, v40, s37, s38 clamp
  d51c: s_waitcnt lgkmcnt(0)
  d520: s_buffer_load_dwordx2 s[76:77], s[12:15], 0x480
  d528: s_buffer_load_dwordx2 s[80:81], s[8:11], 0xc0
  d530: s_waitcnt lgkmcnt(0)
  d534: v_sub_f32_e64 v44, s81, s80
  d53c: v_fma_f32 v40, v44, v43, s80
  d544: v_mul_legacy_f32_e32 v64, v40, v42
  d548: s_waitcnt vmcnt(2)
  d54c: v_mul_legacy_f32_e32 v46, v50, v64
  d550: v_mul_legacy_f32_e32 v47, v49, v64
  d554: v_mul_legacy_f32_e32 v48, v48, v64
  d558: v_mov_b32_e32 v49, v59
  d55c: v_mov_b32_e32 v50, v59
  d560: s_waitcnt vmcnt(1)
  d564: v_mul_legacy_f32_e32 v51, v63, v64
  d568: v_max3_f32 v60, v48, v47, v46
  d570: s_waitcnt vmcnt(0)
  d574: v_mul_legacy_f32_e32 v42, v56, v64
  d578: v_mul_legacy_f32_e32 v43, v55, v64
  d57c: v_mul_legacy_f32_e32 v40, v54, v64
  d580: v_mul_legacy_f32_e32 v54, v62, v64
  d584: v_mul_legacy_f32_e32 v55, v61, v64
  d588: v_mul_legacy_f32_e32 v56, s76, v60
  d58c: v_cmpx_gt_f32_e32 s7, v39
  d590: s_cbranch_execz 66                                   ; -> L_d69c
  d594: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  d59c: s_mov_b32 s23, 0
  d5a0: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  d5a8: v_mov_b32_e32 v59, 0
  d5ac: v_mov_b32_e32 v53, v59
  d5b0: s_waitcnt lgkmcnt(0)
  d5b4: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x210
  d5bc: s_buffer_load_dwordx2 s[20:21], s[16:19], 0x220
  d5c4: s_load_dwordx8 s[8:15], s[4:5], 0x5c0
  d5cc: s_waitcnt lgkmcnt(0)
  d5d0: v_sub_f32_e64 v49, 1.0, s21
  d5d8: v_fma_f32 v50, s2, v57, s20
  d5e0: s_mov_b32 s21, 0xc00000
  d5e8: s_movk_i32 s20, 0x1b6
  d5ec: v_fmac_f32_e64 v49, -s3, v58
  d5f4: s_buffer_load_dword s3, s[16:19], 0xa7c
  d5fc: s_buffer_load_dword s2, s[16:19], 0xb30
  d604: image_sample_lz v[61:63], [v50,v49], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  d610: s_waitcnt lgkmcnt(0)
  d614: v_add_f32_e64 v49, 0x33d6bf95, s3                    ; 0x33d6bf95=1e-07f
  d620: v_rcp_f32_e32 v49, v49
  d624: s_waitcnt vmcnt(0)
  d628: v_sub_f32_e32 v50, v61, v39
  d62c: v_mul_legacy_f32_e64 v49, v50, v49 clamp
  d634: v_subrev_f32_e32 v50, s2, v62
  d638: s_mov_b32 s2, exec_lo
  d63c: v_mul_legacy_f32_e32 v61, v49, v63
  d640: v_cmp_lt_f32_e32 vcc_lo, v39, v50
  d644: v_mov_b32_e32 v49, v59
  d648: v_mov_b32_e32 v50, v59
  d64c: v_cndmask_b32_e64 v52, 1.0, 0, vcc_lo
  d654: v_cmpx_lt_f32_e32 0, v61
  d658: s_cbranch_execz 16                                   ; -> L_d69c
  d65c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  d664: s_waitcnt lgkmcnt(0)
  d668: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  d670: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  d678: s_waitcnt lgkmcnt(0)
  d67c: v_mul_legacy_f32_e32 v49, s12, v61
  d680: v_mul_legacy_f32_e32 v50, s13, v61
  d684: v_mul_legacy_f32_e32 v53, s14, v61
  d688: v_fmac_f32_e32 v40, s8, v61
  d68c: v_fmac_f32_e32 v43, s9, v61
  d690: v_fmac_f32_e32 v42, s10, v61
  d694: v_max3_f32 v59, v49, v50, v53
L_d69c:
  d69c: s_mov_b32 exec_lo, s24
  d6a0: s_load_dwordx4 s[56:59], s[4:5], 0xbc0
  d6a8: v_rcp_f32_e32 v61, s32
  d6ac: s_mov_b32 s24, 0
  d6b0: s_mov_b32 s25, 0xc00000
  d6b8: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  d6c0: s_mov_b32 s27, 0
  d6c4: s_mov_b32 s2, exec_lo
  d6c8: v_mad_legacy_f32 v61, -v45, v61, 1.0 clamp
  d6d0: s_waitcnt lgkmcnt(0)
  d6d4: s_buffer_load_dwordx4 s[44:47], s[56:59], 0x320
  d6dc: s_buffer_load_dwordx2 s[82:83], s[56:59], 0x848
  d6e4: s_buffer_load_dword s33, s[56:59], 0x3f0
  d6ec: s_load_dwordx8 s[16:23], s[4:5], 0x640
  d6f4: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x420
  d6fc: s_buffer_load_dwordx4 s[64:67], s[56:59], 0x380
  d704: s_waitcnt lgkmcnt(0)
  d708: v_fma_f32 v62, s82, v61, v57
  d710: v_fma_f32 v61, s83, v61, v58
  d718: v_subrev_f32_e32 v63, s12, v45
  d71c: v_fma_f32 v62, v62, s33, 0.5
  d724: v_fma_f32 v61, v61, s33, 0.5
  d72c: v_mad_legacy_f32 v63, -v63, s13, 1.0 clamp
  d734: image_sample_lz v61, [v62,v61], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  d740: v_subrev_f32_e32 v62, s8, v45
  d744: v_mad_legacy_f32 v62, -v62, s9, 1.0 clamp
  d74c: v_mul_legacy_f32_e32 v64, v62, v62
  d750: v_mul_legacy_f32_e32 v62, v64, v62
  d754: v_mul_legacy_f32_e32 v64, v63, v63
  d758: v_mul_legacy_f32_e32 v62, s10, v62
  d75c: v_mul_legacy_f32_e32 v63, v64, v63
  d760: v_fmac_f32_e32 v62, s14, v63
  d764: v_mul_legacy_f32_e32 v63, s44, v62
  d768: v_mul_legacy_f32_e32 v64, s45, v62
  d76c: v_mul_legacy_f32_e32 v65, s46, v62
  d770: v_fmac_f32_e32 v49, s44, v62
  d774: v_fmac_f32_e32 v50, s45, v62
  d778: v_fmac_f32_e32 v53, s46, v62
  d77c: v_fmac_f32_e32 v40, s64, v62
  d780: v_max3_f32 v63, v63, v64, v65
  d788: v_fmac_f32_e32 v43, s65, v62
  d78c: v_fmac_f32_e32 v42, s66, v62
  d790: v_mov_b32_e32 v62, 0
  d794: v_add_f32_e32 v63, v63, v59
  d798: s_waitcnt vmcnt(0)
  d79c: v_cmpx_lg_f32_e32 0, v61
  d7a0: s_cbranch_execz 20                                   ; -> L_d7f4
  d7a4: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  d7ac: v_subrev_f32_e32 v45, s32, v45
  d7b0: v_mul_legacy_f32_e64 v45, v45, s34 clamp
  d7b8: s_waitcnt lgkmcnt(0)
  d7bc: s_buffer_load_dword s12, s[8:11], 0x83c
  d7c4: s_buffer_load_dword s3, s[8:11], 0xa9c
  d7cc: s_waitcnt lgkmcnt(0)
  d7d0: v_add_f32_e64 v59, 0xbd4ccccd, s12                   ; 0xbd4ccccd=-0.05f
  d7dc: v_sub_f32_e32 v45, v45, v59
  d7e0: v_mad_legacy_f32 v45, 0x41a00000, -v45, 1.0 clamp    ; 0x41a00000=20f
  d7ec: v_mul_legacy_f32_e32 v45, v45, v61
  d7f0: v_mul_legacy_f32_e32 v62, s3, v45
L_d7f4:
  d7f4: s_mov_b32 exec_lo, s2
  d7f8: s_load_dwordx4 s[12:15], s[4:5], 0xba0
  d800: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  d808: v_add_f32_e32 v57, s48, v57
  d80c: v_add_f32_e32 v58, s49, v58
  d810: v_add_f32_e32 v59, s50, v39
  d814: s_waitcnt lgkmcnt(0)
  d818: s_buffer_load_dwordx2 s[78:79], s[12:15], 0x5a20
  d820: s_buffer_load_dwordx4 s[52:55], s[8:11], 0x340
  d828: s_buffer_load_dwordx4 s[60:63], s[8:11], 0x3a0
  d830: s_waitcnt lgkmcnt(0)
  d834: v_mul_legacy_f32_e64 v45, s79, 0.5
  d83c: v_mul_legacy_f32_e32 v64, s54, v62
  d840: v_mul_legacy_f32_e32 v65, s53, v62
  d844: v_mul_legacy_f32_e32 v66, s52, v62
  d848: v_fmac_f32_e32 v42, s62, v62
  d84c: v_rcp_f32_e32 v61, v45
  d850: v_fmac_f32_e32 v43, s61, v62
  d854: v_fmac_f32_e32 v40, s60, v62
  d858: v_max3_f32 v64, v66, v65, v64
  d860: v_fmac_f32_e32 v53, s54, v62
  d864: v_fmac_f32_e32 v50, s53, v62
  d868: v_fmac_f32_e32 v49, s52, v62
  d86c: v_add_f32_e32 v67, v63, v64
  d870: v_mul_legacy_f32_e32 v65, v58, v61
  d874: v_mul_legacy_f32_e32 v66, v57, v61
  d878: v_mul_legacy_f32_e32 v61, v59, v61
  d87c: v_add_f32_e32 v60, v67, v60
  d880: v_fmac_f32_e32 v56, s77, v67
  d884: v_fma_f32 v64, v65, 0.5, 0.5 clamp
  d88c: v_fma_f32 v63, v66, 0.5, 0.5 clamp
  d894: v_fma_f32 v65, v61, 0.5, 0.5 clamp
  d89c: v_mov_b32_e32 v61, 0
  d8a0: v_mov_b32_e32 v62, v60
  d8a4: v_cmp_lt_f32_e32 vcc_lo, 0, v64
  d8a8: v_cmp_lt_f32_e64 s2, 0, v63
  d8b0: v_cmp_lt_f32_e64 s3, 0, v65
  d8b8: s_and_b32 s2, s2, vcc_lo
  d8bc: s_and_b32 s2, s2, s3
  d8c0: s_and_saveexec_b32 s35, s2
  d8c4: s_cbranch_execz 0xf1                                 ; -> L_dc8c
  d8c8: v_cmp_gt_f32_e32 vcc_lo, 1.0, v63
  d8cc: v_cmp_gt_f32_e64 s3, 1.0, v64
  d8d4: v_cmp_gt_f32_e64 s2, 1.0, v65
  d8dc: v_mov_b32_e32 v61, 0
  d8e0: v_mov_b32_e32 v62, v60
  d8e4: s_and_b32 s3, vcc_lo, s3
  d8e8: s_and_b32 s2, s3, s2
  d8ec: s_and_saveexec_b32 s2, s2
  d8f0: s_cbranch_execz 0xe6                                 ; -> L_dc8c
  d8f4: v_mul_legacy_f32_e32 v61, s78, v63
  d8f8: v_mul_legacy_f32_e32 v62, s78, v64
  d8fc: v_mul_legacy_f32_e32 v63, s78, v65
  d900: v_add_f32_e64 v64, s78, -1.0
  d908: s_mov_b32 s55, 0
  d90c: v_cvt_u32_f32_e32 v61, v61
  d910: v_cvt_u32_f32_e32 v62, v62
  d914: v_cvt_u32_f32_e32 v63, v63
  d918: v_cvt_f32_u32_e32 v61, v61
  d91c: v_cvt_f32_u32_e32 v62, v62
  d920: v_cvt_f32_u32_e32 v63, v63
  d924: v_min_f32_e32 v61, v64, v61
  d928: v_min_f32_e32 v62, v64, v62
  d92c: v_min_f32_e64 v65, v64, v63 mul:2
  d934: v_cvt_u32_f32_e32 v63, v61
  d938: v_cvt_u32_f32_e32 v64, v62
  d93c: v_cvt_u32_f32_e32 v65, v65
  d940: v_mov_b32_e32 v61, 0
  d944: v_mov_b32_e32 v62, v60
L_d948:
  d948: s_load_dwordx8 s[8:15], s[4:5], 0x7e0
  d950: v_add_nc_u32_e32 v66, s55, v65
  d954: s_waitcnt lgkmcnt(0)
  d958: image_load v66, [v63,v64,v66], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  d964: s_or_saveexec_b32 s3, -1
  d968: v_nop
  d96c: s_and_b32 s8, s88, s3
  d970: s_waitcnt vmcnt(0)
  d974: v_cndmask_b32_e64 v2, 0, v66, s8
  d97c: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  d984: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  d98c: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  d994: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  d99c: v_permlanex16_b32 v3, v2, 0, 0
  d9a4: v_or_b32_e32 v2, v3, v2
  d9a8: v_readlane_b32 s8, v2, 0
  d9b0: s_mov_b32 exec_lo, s3
  d9b4: s_cmp_eq_u32 s8, 0
  d9b8: s_cbranch_scc1 0xb1                                  ; -> L_dc80
  d9bc: s_nop 0
  d9c0: v_mov_b32_e32 v67, s8
  d9c4: v_max3_f32 v66, 0, 0, 0
  d9cc: s_lshl_b32 s3, s55, 5
  d9d0: s_branch 3                                           ; -> L_d9e0
  d9d4: s_nop 0
L_d9d8:
  d9d8: v_mov_b32_e32 v67, s8
  d9dc: s_nop 0
L_d9e0:
  d9e0: s_load_dwordx4 s[8:11], s[4:5], 0x180
  d9e8: v_readfirstlane_b32 s39, v67
  d9ec: s_load_dwordx4 s[68:71], s[4:5], 0xba0
  d9f4: s_ff1_i32_b32 s47, s39
  d9f8: s_add_i32 s40, s47, s3
  d9fc: s_lshl_b32 s12, s40, 1
  da00: s_mul_i32 s40, s40, 9
  da04: s_or_b32 s12, s12, 1
  da08: v_mov_b32_e32 v67, s12
  da0c: s_waitcnt lgkmcnt(0)
  da10: buffer_load_format_xyz v[67:69], v67, s[8:11], 0 idxen
  da18: v_nop
  da1c: s_add_i32 s8, s40, 0x5a3
  da24: s_lshl_b32 s43, s8, 4
  da28: s_add_i32 s8, s40, 0x5a8
  da30: s_buffer_load_dwordx8 s[24:31], s[68:71], s43
  da38: s_lshl_b32 s8, s8, 4
  da3c: s_buffer_load_dwordx16 s[8:23], s[68:71], s8
  da44: s_waitcnt lgkmcnt(0)
  da48: v_subrev_f32_e32 v72, s24, v57
  da4c: v_subrev_f32_e32 v73, s25, v58
  da50: v_subrev_f32_e32 v74, s26, v59
  da54: v_mov_b32_e32 v76, s22
  da58: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  da60: v_mul_legacy_f32_e32 v71, s10, v72
  da64: v_mul_legacy_f32_e32 v70, s9, v72
  da68: v_mul_legacy_f32_e32 v72, s8, v72
  da6c: s_and_b32 s8, s47, 31
  da70: v_cndmask_b32_e32 v76, 0x38d1b717, v76, vcc_lo       ; 0x38d1b717=0.0001f
  da78: v_fmac_f32_e32 v71, s14, v73
  da7c: v_fmac_f32_e32 v70, s13, v73
  da80: v_fmac_f32_e32 v72, s12, v73
  da84: s_bfe_u32 s9, s31, 0x10002
  da8c: v_fmac_f32_e32 v71, s18, v74
  da90: v_fmac_f32_e32 v70, s17, v74
  da94: v_fmac_f32_e32 v72, s16, v74
  da98: s_lshl_b32 s16, 1, s8
  da9c: s_cmp_lg_u32 s9, 1
  daa0: v_fma_f32 v75, s21, v71, 1.0
  daa8: v_fmac_f32_e64 v75, -s22, v70
  dab0: v_mul_legacy_f32_e32 v70, 4.0, v70
  dab4: v_mul_legacy_f32_e32 v77, v75, v75
  dab8: v_fmac_f32_e32 v77, v70, v76
  dabc: v_add_f32_e32 v70, v76, v76
  dac0: v_sqrt_f32_e32 v76, v77
  dac4: v_rcp_f32_e32 v70, v70
  dac8: v_sub_f32_e32 v75, v76, v75
  dacc: v_mul_legacy_f32_e32 v70, v75, v70
  dad0: v_fma_f32 v75, v70, s22, 1.0
  dad8: v_fma_f32 v76, v70, s23, 1.0
  dae0: v_rcp_f32_e32 v75, v75
  dae4: v_mul_legacy_f32_e32 v71, v71, v75
  dae8: v_fmac_f32_e32 v76, s20, v71
  daec: v_rcp_f32_e32 v73, v76
  daf0: v_mul_legacy_f32_e32 v72, v72, v73
  daf4: s_cbranch_scc1 14                                    ; -> L_db30
  daf8: v_cmp_lt_f32_e64 s8, |v72|, 1.0
  db00: v_cndmask_b32_e64 v73, 0, 1.0, s8
  db08: v_cmp_lt_f32_e64 s8, |v70|, 1.0
  db10: v_cndmask_b32_e64 v72, 0, 1.0, s8
  db18: v_cmp_lt_f32_e64 s8, |v71|, 1.0
  db20: v_cndmask_b32_e64 v70, 0, 1.0, s8
  db28: s_branch 11                                          ; -> L_db58
  db2c: s_nop 0
L_db30:
  db30: v_mul_legacy_f32_e32 v70, v70, v70
  db34: v_fmac_f32_e32 v70, v71, v71
  db38: v_fmac_f32_e32 v70, v72, v72
  db3c: v_sqrt_f32_e32 v70, v70
  db40: v_cmp_gt_f32_e32 vcc_lo, 1.0, v70
  db44: v_cndmask_b32_e64 v70, 0, 1.0, vcc_lo
  db4c: v_mov_b32_e32 v72, v70
  db50: v_mov_b32_e32 v73, v70
  db54: s_nop 0
L_db58:
  db58: s_addk_i32 s40, 0x5a7
  db5c: s_buffer_load_dwordx8 s[8:15], s[68:71], s43
  db64: s_waitcnt lgkmcnt(0)
  db68: s_lshl_b32 s8, s40, 4
  db6c: v_mul_legacy_f32_e32 v71, 0x3b808081, v73            ; 0x3b808081=0.003921569f
  db74: s_or_b32 s13, s8, 12
  db78: s_load_dwordx4 s[8:11], s[4:5], 0xba0
  db80: v_mul_legacy_f32_e32 v71, v71, v72
  db84: v_mul_legacy_f32_e32 v70, v71, v70
  db88: v_fma_mix_f32 v72, v66, s12, 0 op_sel_hi:[0,1,0]
  db90: v_fma_mix_f32 v73, v66, s14, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  db98: s_waitcnt lgkmcnt(0)
  db9c: s_buffer_load_dword s8, s[8:11], s13
  dba4: s_bfe_u32 s9, s15, 0x20000
  dbac: s_waitcnt lgkmcnt(0)
  dbb0: v_cvt_f32_ubyte0_e32 v71, s8
  dbb4: s_bfe_u32 s8, s15, 0x50008
  dbbc: v_mul_legacy_f32_e32 v70, v70, v71
  dbc0: s_waitcnt vmcnt(0)
  dbc4: v_mul_legacy_f32_e32 v71, v70, v68
  dbc8: v_cvt_f32_ubyte0_e32 v68, s8
  dbcc: v_mul_legacy_f32_e32 v67, v70, v67
  dbd0: v_mul_legacy_f32_e32 v69, v70, v69
  dbd4: s_xor_b32 s8, s16, s39
  dbd8: s_cmp_eq_u32 s9, 0
  dbdc: s_cbranch_scc1 24                                    ; -> L_dc40
  dbe0: v_sub_f32_e32 v74, 1.0, v70
  dbe4: v_sub_f32_e32 v67, v67, v40
  dbe8: v_sub_f32_e32 v71, v71, v43
  dbec: v_sub_f32_e32 v69, v69, v42
  dbf0: v_sub_f32_e32 v72, v72, v62
  dbf4: v_sub_f32_e32 v73, v73, v56
  dbf8: v_mul_legacy_f32_e32 v48, v74, v48
  dbfc: v_mul_legacy_f32_e32 v47, v74, v47
  dc00: v_mul_legacy_f32_e32 v46, v74, v46
  dc04: v_sub_f32_e32 v74, v66, v60
  dc08: v_fmac_f32_e64 v49, -v70, v49
  dc10: v_fmac_f32_e64 v50, -v70, v50
  dc18: v_fmac_f32_e64 v53, -v70, v53
  dc20: v_mul_legacy_f32_e32 v67, v67, v70
  dc24: v_mul_legacy_f32_e32 v71, v71, v70
  dc28: v_mul_legacy_f32_e32 v69, v69, v70
  dc2c: v_mul_legacy_f32_e32 v72, v72, v70
  dc30: v_mul_legacy_f32_e32 v73, v73, v70
  dc34: v_mul_legacy_f32_e32 v74, v74, v70
  dc38: s_branch 3                                           ; -> L_dc48
  dc3c: s_nop 0
L_dc40:
  dc40: v_mov_b32_e32 v74, v66
  dc44: s_nop 0
L_dc48:
  dc48: v_add_f32_e32 v75, -1.0, v61
  dc4c: v_sub_f32_e32 v76, 1.0, v61
  dc50: v_add_f32_e32 v62, v62, v72
  dc54: v_add_f32_e32 v56, v56, v73
  dc58: v_add_f32_e32 v42, v42, v69
  dc5c: v_mul_legacy_f32_e32 v75, 0x3d042108, v75            ; 0x3d042108=0.03225806f
  dc64: v_add_f32_e32 v43, v43, v71
  dc68: v_add_f32_e32 v40, v40, v67
  dc6c: v_add_f32_e32 v60, v74, v60
  dc70: s_cmp_eq_u32 s39, s16
  dc74: v_fmac_f32_e32 v76, v75, v68
  dc78: v_fmac_f32_e32 v61, v76, v70
  dc7c: s_cbranch_scc0 -170                                  ; -> L_d9d8
L_dc80:
  dc80: s_add_i32 s55, s55, 1
  dc84: s_cmp_eq_u32 s55, 2
  dc88: s_cbranch_scc0 -209                                  ; -> L_d948
L_dc8c:
  dc8c: s_mov_b32 exec_lo, s35
  dc90: v_cmp_lt_f32_e32 vcc_lo, 0, v60
  dc94: v_rcp_f32_e32 v60, v60
  dc98: s_mov_b32 s35, exec_lo
  dc9c: v_mul_legacy_f32_e32 v63, v60, v56
  dca0: v_mul_legacy_f32_e32 v62, v60, v62
  dca4: v_cndmask_b32_e32 v60, v56, v63, vcc_lo
  dca8: v_cndmask_b32_e32 v56, 1.0, v62, vcc_lo
  dcac: v_mov_b32_e32 v62, 0
  dcb0: v_mov_b32_e32 v63, v62
  dcb4: v_mov_b32_e32 v64, v62
  dcb8: v_cmpx_eq_f32_e32 0, v61
  dcbc: s_cbranch_execz 0xfe                                 ; -> L_e0b8
  dcc0: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  dcc8: s_waitcnt lgkmcnt(0)
  dccc: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  dcd4: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  dcdc: s_waitcnt lgkmcnt(0)
  dce0: v_mul_legacy_f32_e32 v61, s8, v57
  dce4: v_mul_legacy_f32_e32 v62, s12, v57
  dce8: v_mul_legacy_f32_e32 v63, s16, v57
  dcec: v_fmac_f32_e32 v61, s9, v58
  dcf0: v_fmac_f32_e32 v62, s13, v58
  dcf4: v_fmac_f32_e32 v63, s17, v58
  dcf8: v_fmac_f32_e32 v61, s10, v59
  dcfc: v_fmac_f32_e32 v62, s14, v59
  dd00: v_fmac_f32_e32 v63, s18, v59
  dd04: v_add_f32_e32 v61, s11, v61
  dd08: v_add_f32_e32 v62, s15, v62
  dd0c: v_add_f32_e32 v59, s19, v63
  dd10: v_fma_f32 v64, v61, 2.0, -1.0
  dd18: v_fma_f32 v66, v62, 2.0, -1.0
  dd20: v_cmp_gt_f32_e64 s2, |v64|, 1.0
  dd28: v_cmp_gt_f32_e64 s3, |v66|, 1.0
  dd30: v_and_b32_e32 v65, 0x7fffffff, v64
  dd38: v_and_b32_e32 v66, 0x7fffffff, v66
  dd40: s_or_b32 s2, s2, s3
  dd44: s_and_saveexec_b32 s2, s2
  dd48: v_mov_b32_e32 v62, 0
  dd4c: v_mov_b32_e32 v61, 1.0
  dd50: v_mov_b32_e32 v63, v62
  dd54: v_mov_b32_e32 v64, v62
  dd58: s_andn2_b32 exec_lo, s2, exec_lo
  dd5c: s_cbranch_execz 19                                   ; -> L_ddac
  dd60: s_load_dwordx8 s[8:15], s[4:5], 0x860
  dd68: v_mov_b32_e32 v63, 1.0
  dd6c: s_movk_i32 s16, 0x92
  dd70: s_mov_b32 s17, 0xc00000
  dd78: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  dd80: s_mov_b32 s19, 0
  dd84: s_waitcnt lgkmcnt(0)
  dd88: image_sample_l v[62:64], [v61,v62,v63], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  dd94: v_max_f32_e32 v61, v65, v66
  dd98: v_add_f32_e32 v61, 0xbf666666, v61                   ; 0xbf666666=-0.9f
  dda0: v_mul_legacy_f32_e64 v61, 0x41200000, v61 clamp      ; 0x41200000=10f
L_ddac:
  ddac: s_mov_b32 exec_lo, s2
  ddb0: s_load_dwordx4 s[8:11], s[4:5], 0x220
  ddb8: s_load_dwordx4 s[12:15], s[4:5], 0x280
  ddc0: v_mul_legacy_f32_e32 v65, 0x3903126f, v39            ; 0x3903126f=0.000125f
  ddc8: v_mov_b32_e32 v68, 0
  ddcc: s_mov_b32 s71, 0
  ddd0: s_mov_b32 s70, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  ddd8: s_mov_b32 s69, 0xc00000
  dde0: v_log_f32_e32 v71, v65
  dde4: s_movk_i32 s68, 0x92
  dde8: v_cmp_class_f32_e64 s3, -2.0, 0x204
  ddf4: s_waitcnt vmcnt(0)
  ddf8: v_fma_f32 v59, v63, v59, -v62
  de00: s_waitcnt lgkmcnt(0)
  de04: s_buffer_load_dword s39, s[8:11], 8
  de0c: s_buffer_load_dwordx4 s[24:27], s[12:15], 0x7cc
  de14: s_load_dwordx8 s[8:15], s[4:5], 0x680
  de1c: s_load_dwordx8 s[16:23], s[4:5], 0x620
  de24: s_waitcnt lgkmcnt(0)
  de28: v_fma_f32 v57, s26, v57, s24
  de30: v_fma_f32 v58, s26, v58, s25
  de38: s_load_dwordx8 s[24:31], s[4:5], 0xa60
  de40: image_sample_lz v[65:67], [v57,v58,v68], s[16:23], s[68:71] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  de4c: image_sample_lz v[68:70], [v57,v58,v68], s[8:15], s[68:71] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  de58: v_mul_legacy_f32_e32 v57, 0x3e800000, v71            ; 0x3e800000=0.25f
  de60: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  de68: s_load_dwordx4 s[12:15], s[72:73], 0x1e0
  de70: v_cndmask_b32_e64 v58, -2.0, 2.0, s3
  de78: v_exp_f32_e32 v57, v57
  de7c: s_waitcnt lgkmcnt(0)
  de80: image_sample_lz v[71:73], v57, s[24:31], s[68:71] dmask:0x7 dim:SQ_RSRC_IMG_1D
  de88: v_max3_f32 v57, v49, v50, v53
  de90: s_buffer_load_dword s23, s[8:11], 0x86c
  de98: s_buffer_load_dword s2, s[8:11], 0x948
  dea0: s_buffer_load_dword s20, s[12:15], 60
  dea8: s_buffer_load_dword s21, s[8:11], 0xa2c
  deb0: s_buffer_load_dword s22, s[8:11], 0xa18
  deb8: s_load_dwordx4 s[12:15], s[4:5], 0x2e0
  dec0: s_load_dwordx4 s[16:19], s[4:5], 0x340
  dec8: s_waitcnt lgkmcnt(0)
  decc: v_mul_legacy_f32_e64 v39, s23, v39 clamp
  ded4: v_fma_f32 v57, s2, v57, -1.0
  dedc: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x444
  dee4: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x450
  deec: v_mul_legacy_f32_e32 v48, s21, v48
  def0: v_mul_legacy_f32_e32 v47, s21, v47
  def4: v_mul_legacy_f32_e64 v57, v57, v58 clamp
  defc: v_max_f32_e32 v58, 0, v59
  df00: v_add_f32_e32 v59, v26, v26
  df04: v_mul_legacy_f32_e32 v46, s21, v46
  df08: s_cmp_eq_u32 s20, 0
  df0c: v_mul_legacy_f32_e32 v57, v57, v60
  df10: v_min_f32_e32 v58, v64, v58
  df14: v_fma_f32 v60, v57, v57, 1.0
  df1c: v_mul_legacy_f32_e32 v58, 0xbfb8aa3b, v58            ; 0xbfb8aa3b=-1.442695f
  df24: v_fmac_f32_e64 v60, -v59, v57
  df2c: v_exp_f32_e32 v58, v58
  df30: v_fma_f32 v57, -v57, v57, 1.0
  df38: v_log_f32_e32 v59, v60
  df3c: s_waitcnt lgkmcnt(0)
  df40: v_add_f32_e64 v58, v58, s2 clamp
  df48: v_mul_legacy_f32_e32 v59, 0x3fc00000, v59            ; 0x3fc00000=1.5f
  df50: v_sub_f32_e32 v60, s3, v58
  df54: s_buffer_load_dword s2, s[12:15], 0x4c8
  df5c: s_buffer_load_dword s3, s[16:19], 0xf0
  df64: v_exp_f32_e32 v59, v59
  df68: v_fmac_f32_e32 v58, v60, v61
  df6c: v_rcp_f32_e32 v59, v59
  df70: v_mul_legacy_f32_e32 v57, v57, v59
  df74: v_mul_legacy_f32_e32 v57, 0x3da2f983, v57            ; 0x3da2f983=0.07957747f
  df7c: s_waitcnt vmcnt(1)
  df80: v_sub_f32_e32 v62, v67, v70
  df84: v_sub_f32_e32 v63, v66, v69
  df88: v_sub_f32_e32 v64, v65, v68
  df8c: v_mul_legacy_f32_e32 v65, 0x3f62dfcf, v70            ; 0x3f62dfcf=0.8862275f
  df94: v_mul_legacy_f32_e32 v66, v58, v52
  df98: v_mul_legacy_f32_e32 v62, 0x3f62dfcf, v62            ; 0x3f62dfcf=0.8862275f
  dfa0: v_mul_legacy_f32_e32 v61, 0x3f62dfcf, v63            ; 0x3f62dfcf=0.8862275f
  dfa8: v_mul_legacy_f32_e32 v60, 0x3f62dfcf, v64            ; 0x3f62dfcf=0.8862275f
  dfb0: v_mul_legacy_f32_e32 v63, 0x3f62dfcf, v68            ; 0x3f62dfcf=0.8862275f
  dfb8: v_mul_legacy_f32_e32 v64, 0x3f62dfcf, v69            ; 0x3f62dfcf=0.8862275f
  dfc0: v_mul_legacy_f32_e32 v62, s39, v62
  dfc4: v_mul_legacy_f32_e32 v65, s39, v65
  dfc8: v_mul_legacy_f32_e32 v61, s39, v61
  dfcc: v_mul_legacy_f32_e32 v60, s39, v60
  dfd0: v_mul_legacy_f32_e32 v64, s39, v64
  dfd4: v_mul_legacy_f32_e32 v63, s39, v63
  dfd8: v_add_f32_e32 v58, 0xbe800000, v58                   ; 0xbe800000=-0.25f
  dfe0: v_fmac_f32_e32 v65, v62, v39
  dfe4: v_mul_legacy_f32_e32 v67, s8, v66
  dfe8: v_fmac_f32_e32 v64, v61, v39
  dfec: v_fmac_f32_e32 v63, v60, v39
  dff0: v_mul_legacy_f32_e32 v68, s9, v66
  dff4: v_mul_legacy_f32_e32 v66, s10, v66
  dff8: v_mul_legacy_f32_e64 v58, 0x3faaaaab, v58 clamp      ; 0x3faaaaab=1.333333f
  e004: v_mul_legacy_f32_e32 v39, s22, v52
  e008: s_waitcnt vmcnt(0)
  e00c: v_mul_legacy_f32_e32 v61, v67, v71
  e010: v_mul_legacy_f32_e32 v60, v68, v72
  e014: v_mul_legacy_f32_e32 v59, v66, v73
  e018: v_mul_legacy_f32_e32 v62, v65, v56
  e01c: v_mul_legacy_f32_e32 v64, v64, v56
  e020: v_mul_legacy_f32_e32 v63, v63, v56
  e024: v_mul_legacy_f32_e32 v55, v55, v58
  e028: v_mul_legacy_f32_e32 v54, v54, v58
  e02c: v_mul_legacy_f32_e32 v51, v51, v58
  e030: s_waitcnt lgkmcnt(0)
  e034: v_mul_legacy_f32_e32 v58, s3, v61
  e038: v_mul_legacy_f32_e32 v61, v63, v39
  e03c: v_mul_legacy_f32_e32 v63, v64, v39
  e040: v_mul_legacy_f32_e32 v60, s3, v60
  e044: v_mul_legacy_f32_e32 v39, v62, v39
  e048: v_mul_legacy_f32_e32 v59, s3, v59
  e04c: v_med3_f32 v51, v51, 0, s2
  e054: v_mul_legacy_f32_e32 v64, v48, v61
  e058: v_fma_f32 v60, v60, v57, v63
  e060: v_mul_legacy_f32_e32 v63, v47, v63
  e064: v_med3_f32 v54, v54, 0, s2
  e06c: v_med3_f32 v55, v55, 0, s2
  e074: v_fma_f32 v59, v59, v57, v39
  e07c: v_mul_legacy_f32_e32 v62, v46, v39
  e080: v_fma_f32 v57, v58, v57, v61
  e088: s_cselect_b32 s2, exec_lo, 0
  e08c: v_mul_legacy_f32_e32 v46, v55, v52
  e090: v_cndmask_b32_e64 v39, 1.0, v56, s2
  e098: v_mul_legacy_f32_e32 v47, v54, v52
  e09c: v_fmac_f32_e32 v64, v57, v49
  e0a0: v_fmac_f32_e32 v63, v60, v50
  e0a4: v_mul_legacy_f32_e32 v48, v51, v52
  e0a8: v_fmac_f32_e32 v62, v59, v53
  e0ac: v_fmac_f32_e32 v64, v46, v39
  e0b0: v_fmac_f32_e32 v63, v47, v39
  e0b4: v_fmac_f32_e32 v62, v48, v39
L_e0b8:
  e0b8: s_mov_b32 exec_lo, s35
  e0bc: v_mul_legacy_f32_e32 v38, 0xbfb8aa3b, v38            ; 0xbfb8aa3b=-1.442695f
  e0c4: v_max_f32_e32 v47, 0x358637bd, v40                   ; 0x358637bd=1e-06f
  e0cc: v_sub_f32_e32 v34, v34, v33
  e0d0: s_mov_b32 s67, exec_lo
  e0d4: v_mul_legacy_f32_e32 v39, v38, v40
  e0d8: v_mul_legacy_f32_e32 v46, v38, v43
  e0dc: v_mul_legacy_f32_e32 v38, v38, v42
  e0e0: v_max_f32_e32 v43, 0x358637bd, v43                   ; 0x358637bd=1e-06f
  e0e8: v_max_f32_e32 v42, 0x358637bd, v42                   ; 0x358637bd=1e-06f
  e0f0: v_exp_f32_e32 v40, v39
  e0f4: v_exp_f32_e32 v39, v46
  e0f8: v_exp_f32_e32 v38, v38
  e0fc: v_rcp_f32_e32 v46, v47
  e100: v_rcp_f32_e32 v48, v43
  e104: v_sub_f32_e32 v43, 1.0, v39
  e108: v_sub_f32_e32 v47, 1.0, v38
  e10c: v_rcp_f32_e32 v49, v42
  e110: v_sub_f32_e32 v42, 1.0, v40
  e114: v_mul_legacy_f32_e32 v51, v47, v62
  e118: v_mul_legacy_f32_e32 v50, v43, v63
  e11c: v_add_f32_e32 v47, 0xc3480000, v34                   ; 0xc3480000=-200f
  e124: v_mul_legacy_f32_e32 v42, v42, v64
  e128: v_mul_legacy_f32_e32 v34, v51, v49
  e12c: v_mul_legacy_f32_e32 v43, v42, v46
  e130: v_mul_legacy_f32_e32 v42, v50, v48
  e134: v_add_f32_e32 v46, 0x43480000, v33                   ; 0x43480000=200f
  e13c: v_cmpx_lt_f32_e32 0, v47
  e140: s_cbranch_execz 0x335                                ; -> L_ee18
  e144: v_sub_f32_e32 v33, v35, v46
  e148: s_mov_b32 s2, exec_lo
  e14c: v_max_f32_e32 v33, 0x3c23d70a, v33                   ; 0x3c23d70a=0.01f
  e154: v_min_f32_e32 v33, v47, v33
  e158: v_fma_f32 v47, 0.5, v33, v46
  e160: v_mul_legacy_f32_e64 v46, s36, v46 clamp
  e168: v_min_f32_e32 v35, v47, v35
  e16c: v_fmac_f32_e32 v27, v35, v13
  e170: v_fmac_f32_e32 v32, v35, v14
  e174: v_fmac_f32_e32 v25, v35, v12
  e178: v_subrev_f32_e32 v47, s75, v27
  e17c: v_subrev_f32_e32 v35, s74, v32
  e180: v_add_f32_e32 v48, s6, v25
  e184: v_mul_legacy_f32_e32 v47, v47, v47
  e188: v_fmac_f32_e32 v47, v35, v35
  e18c: v_fmac_f32_e32 v47, v48, v48
  e190: v_sqrt_f32_e32 v35, v47
  e194: v_sub_f32_e32 v47, s41, v46
  e198: v_mul_legacy_f32_e32 v47, s42, v47
  e19c: v_subrev_f32_e32 v57, s6, v35
  e1a0: v_cmpx_gt_f32_e32 s41, v46
  e1a4: v_add_f32_e32 v47, v47, v46
  e1a8: v_mul_legacy_f32_e32 v46, s41, v46
  e1ac: v_rcp_f32_e32 v47, v47
  e1b0: v_mul_legacy_f32_e32 v46, v46, v47
  e1b4: s_andn2_b32 exec_lo, s2, exec_lo
  e1b8: v_sub_f32_e32 v48, 0x3f800008, v46                   ; 0x3f800008=1.000001f
  e1c0: v_add_f32_e32 v46, -1.0, v46
  e1c4: v_sub_f32_e32 v47, v48, v47
  e1c8: v_sub_f32_e64 v48, 1.0, s41
  e1d0: v_rcp_f32_e32 v47, v47
  e1d4: v_mul_legacy_f32_e32 v46, v46, v48
  e1d8: v_fma_f32 v46, v46, v47, 1.0
  e1e0: s_mov_b32 exec_lo, s2
  e1e4: v_mul_legacy_f32_e64 v47, 0x3983126f, v57 clamp      ; 0x3983126f=0.00025f
  e1f0: s_load_dwordx8 s[8:15], s[4:5], 0x660
  e1f8: s_mov_b32 s19, 0
  e1fc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  e204: s_mov_b32 s17, 0xc00000
  e20c: v_log_f32_e64 v47, v47 div:2
  e214: s_movk_i32 s16, 0x92
  e218: v_mov_b32_e32 v51, 0x3f200000                        ; 0x3f200000=0.625f
  e220: v_mov_b32_e32 v52, 0x3e000000                        ; 0x3e000000=0.125f
  e228: v_fma_f32 v35, v35, s37, s38 clamp
  e230: v_max_f32_e64 v46, v46, v46 clamp
  e238: v_mov_b32_e32 v59, 0
  e23c: v_mov_b32_e32 v55, 1.0
  e240: s_mov_b32 s24, exec_lo
  e244: v_fma_f32 v35, v44, v35, s80
  e24c: v_exp_f32_e32 v50, v47
  e250: v_mov_b32_e32 v47, 0x3ec00000                        ; 0x3ec00000=0.375f
  e258: v_fma_f32 v41, v41, v46, 1.0
  e260: v_mov_b32_e32 v46, v59
  e264: s_waitcnt lgkmcnt(0)
  e268: image_sample_lz v[47:49], [v50,v47], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  e274: image_sample_lz v[60:62], [v50,v52], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  e280: image_sample_lz v[63:65], [v50,v51], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  e28c: v_mul_legacy_f32_e32 v51, v35, v41
  e290: s_waitcnt vmcnt(2)
  e294: v_mul_legacy_f32_e32 v52, v49, v51
  e298: v_mul_legacy_f32_e32 v53, v48, v51
  e29c: v_mul_legacy_f32_e32 v54, v47, v51
  e2a0: v_mov_b32_e32 v47, v59
  e2a4: v_mov_b32_e32 v48, v59
  e2a8: s_waitcnt vmcnt(0)
  e2ac: v_mul_legacy_f32_e32 v35, v65, v51
  e2b0: v_mul_legacy_f32_e32 v41, v64, v51
  e2b4: v_max3_f32 v58, v54, v53, v52
  e2bc: v_mul_legacy_f32_e32 v44, v63, v51
  e2c0: v_mul_legacy_f32_e32 v49, v62, v51
  e2c4: v_mul_legacy_f32_e32 v50, v61, v51
  e2c8: v_mul_legacy_f32_e32 v51, v60, v51
  e2cc: v_mul_legacy_f32_e32 v56, s76, v58
  e2d0: v_cmpx_gt_f32_e32 s7, v25
  e2d4: s_cbranch_execz 66                                   ; -> L_e3e0
  e2d8: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  e2e0: s_mov_b32 s23, 0
  e2e4: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  e2ec: s_mov_b32 s21, 0xc00000
  e2f4: s_movk_i32 s20, 0x1b6
  e2f8: v_mov_b32_e32 v59, 0
  e2fc: s_waitcnt lgkmcnt(0)
  e300: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x210
  e308: s_buffer_load_dwordx2 s[6:7], s[16:19], 0x220
  e310: s_load_dwordx8 s[8:15], s[4:5], 0x5c0
  e318: s_waitcnt lgkmcnt(0)
  e31c: v_sub_f32_e64 v47, 1.0, s7
  e324: v_fma_f32 v46, s2, v32, s6
  e32c: v_fmac_f32_e64 v47, -s3, v27
  e334: s_buffer_load_dword s3, s[16:19], 0xa7c
  e33c: s_buffer_load_dword s2, s[16:19], 0xb30
  e344: image_sample_lz v[46:48], [v46,v47], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  e350: s_waitcnt lgkmcnt(0)
  e354: v_add_f32_e64 v55, 0x33d6bf95, s3                    ; 0x33d6bf95=1e-07f
  e360: v_rcp_f32_e32 v55, v55
  e364: s_waitcnt vmcnt(0)
  e368: v_sub_f32_e32 v46, v46, v25
  e36c: v_subrev_f32_e32 v47, s2, v47
  e370: s_mov_b32 s2, exec_lo
  e374: v_mul_legacy_f32_e64 v46, v46, v55 clamp
  e37c: v_cmp_lt_f32_e32 vcc_lo, v25, v47
  e380: v_mov_b32_e32 v47, v59
  e384: v_mul_legacy_f32_e32 v60, v46, v48
  e388: v_mov_b32_e32 v46, v59
  e38c: v_mov_b32_e32 v48, v59
  e390: v_cndmask_b32_e64 v55, 1.0, 0, vcc_lo
  e398: v_cmpx_lt_f32_e32 0, v60
  e39c: s_cbranch_execz 16                                   ; -> L_e3e0
  e3a0: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  e3a8: s_waitcnt lgkmcnt(0)
  e3ac: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  e3b4: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  e3bc: s_waitcnt lgkmcnt(0)
  e3c0: v_mul_legacy_f32_e32 v46, s12, v60
  e3c4: v_mul_legacy_f32_e32 v47, s13, v60
  e3c8: v_mul_legacy_f32_e32 v48, s14, v60
  e3cc: v_fmac_f32_e32 v44, s8, v60
  e3d0: v_fmac_f32_e32 v41, s9, v60
  e3d4: v_fmac_f32_e32 v35, s10, v60
  e3d8: v_max3_f32 v59, v46, v47, v48
L_e3e0:
  e3e0: s_mov_b32 exec_lo, s24
  e3e4: v_rcp_f32_e32 v60, s32
  e3e8: s_load_dwordx8 s[8:15], s[4:5], 0x640
  e3f0: s_mov_b32 s16, 0
  e3f4: s_mov_b32 s17, 0xc00000
  e3fc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  e404: s_mov_b32 s19, 0
  e408: s_mov_b32 s2, exec_lo
  e40c: v_mad_legacy_f32 v60, -v57, v60, 1.0 clamp
  e414: v_fma_f32 v61, s82, v60, v32
  e41c: v_fma_f32 v60, s83, v60, v27
  e424: v_fma_f32 v61, v61, s33, 0.5
  e42c: v_fma_f32 v60, v60, s33, 0.5
  e434: s_waitcnt lgkmcnt(0)
  e438: image_sample_lz v60, [v61,v60], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  e444: v_nop
  e448: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x420
  e450: s_waitcnt lgkmcnt(0)
  e454: v_subrev_f32_e32 v61, s8, v57
  e458: v_subrev_f32_e32 v62, s12, v57
  e45c: v_mad_legacy_f32 v61, -v61, s9, 1.0 clamp
  e464: v_mad_legacy_f32 v62, -v62, s13, 1.0 clamp
  e46c: v_mul_legacy_f32_e32 v63, v61, v61
  e470: v_mul_legacy_f32_e32 v61, v63, v61
  e474: v_mul_legacy_f32_e32 v63, v62, v62
  e478: v_mul_legacy_f32_e32 v61, s10, v61
  e47c: v_mul_legacy_f32_e32 v62, v63, v62
  e480: v_fmac_f32_e32 v61, s14, v62
  e484: v_mul_legacy_f32_e32 v62, s44, v61
  e488: v_mul_legacy_f32_e32 v63, s45, v61
  e48c: v_mul_legacy_f32_e32 v64, s46, v61
  e490: v_fmac_f32_e32 v46, s44, v61
  e494: v_fmac_f32_e32 v47, s45, v61
  e498: v_fmac_f32_e32 v48, s46, v61
  e49c: v_fmac_f32_e32 v44, s64, v61
  e4a0: v_max3_f32 v62, v62, v63, v64
  e4a8: v_fmac_f32_e32 v41, s65, v61
  e4ac: v_fmac_f32_e32 v35, s66, v61
  e4b0: v_add_f32_e32 v61, v62, v59
  e4b4: v_mov_b32_e32 v59, 0
  e4b8: s_waitcnt vmcnt(0)
  e4bc: v_cmpx_lg_f32_e32 0, v60
  e4c0: s_cbranch_execz 20                                   ; -> L_e514
  e4c4: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  e4cc: v_subrev_f32_e32 v57, s32, v57
  e4d0: v_mul_legacy_f32_e64 v57, v57, s34 clamp
  e4d8: s_waitcnt lgkmcnt(0)
  e4dc: s_buffer_load_dword s6, s[8:11], 0x83c
  e4e4: s_buffer_load_dword s3, s[8:11], 0xa9c
  e4ec: s_waitcnt lgkmcnt(0)
  e4f0: v_add_f32_e64 v59, 0xbd4ccccd, s6                    ; 0xbd4ccccd=-0.05f
  e4fc: v_sub_f32_e32 v57, v57, v59
  e500: v_mad_legacy_f32 v57, 0x41a00000, -v57, 1.0 clamp    ; 0x41a00000=20f
  e50c: v_mul_legacy_f32_e32 v57, v57, v60
  e510: v_mul_legacy_f32_e32 v59, s3, v57
L_e514:
  e514: s_mov_b32 exec_lo, s2
  e518: v_rcp_f32_e32 v57, v45
  e51c: v_mul_legacy_f32_e32 v60, s54, v59
  e520: v_mul_legacy_f32_e32 v62, s53, v59
  e524: v_mul_legacy_f32_e32 v63, s52, v59
  e528: v_add_f32_e32 v32, s48, v32
  e52c: v_add_f32_e32 v27, s49, v27
  e530: v_add_f32_e32 v45, s50, v25
  e534: v_fmac_f32_e32 v35, s62, v59
  e538: v_max3_f32 v60, v63, v62, v60
  e540: v_fmac_f32_e32 v41, s61, v59
  e544: v_mul_legacy_f32_e32 v62, v27, v57
  e548: v_mul_legacy_f32_e32 v63, v32, v57
  e54c: v_mul_legacy_f32_e32 v57, v45, v57
  e550: v_add_f32_e32 v64, v61, v60
  e554: v_fmac_f32_e32 v44, s60, v59
  e558: v_fma_f32 v61, v62, 0.5, 0.5 clamp
  e560: v_fma_f32 v60, v63, 0.5, 0.5 clamp
  e568: v_fma_f32 v62, v57, 0.5, 0.5 clamp
  e570: v_add_f32_e32 v57, v64, v58
  e574: v_mov_b32_e32 v58, 0
  e578: v_cmp_lt_f32_e32 vcc_lo, 0, v61
  e57c: v_cmp_lt_f32_e64 s2, 0, v60
  e584: v_cmp_lt_f32_e64 s3, 0, v62
  e58c: v_fmac_f32_e32 v48, s54, v59
  e590: v_fmac_f32_e32 v47, s53, v59
  e594: v_fmac_f32_e32 v46, s52, v59
  e598: v_fmac_f32_e32 v56, s77, v64
  e59c: v_mov_b32_e32 v59, v57
  e5a0: s_and_b32 s2, s2, vcc_lo
  e5a4: s_and_b32 s2, s2, s3
  e5a8: s_and_saveexec_b32 s6, s2
  e5ac: s_cbranch_execz 0xef                                 ; -> L_e96c
  e5b0: v_cmp_gt_f32_e32 vcc_lo, 1.0, v60
  e5b4: v_cmp_gt_f32_e64 s3, 1.0, v61
  e5bc: v_cmp_gt_f32_e64 s2, 1.0, v62
  e5c4: v_mov_b32_e32 v58, 0
  e5c8: v_mov_b32_e32 v59, v57
  e5cc: s_and_b32 s3, vcc_lo, s3
  e5d0: s_and_b32 s2, s3, s2
  e5d4: s_and_saveexec_b32 s2, s2
  e5d8: s_cbranch_execz 0xe4                                 ; -> L_e96c
  e5dc: v_mul_legacy_f32_e32 v58, s78, v60
  e5e0: v_mul_legacy_f32_e32 v59, s78, v61
  e5e4: v_mul_legacy_f32_e32 v60, s78, v62
  e5e8: v_add_f32_e64 v61, s78, -1.0
  e5f0: s_mov_b32 s39, 0
  e5f4: v_cvt_u32_f32_e32 v58, v58
  e5f8: v_cvt_u32_f32_e32 v59, v59
  e5fc: v_cvt_u32_f32_e32 v60, v60
  e600: v_cvt_f32_u32_e32 v58, v58
  e604: v_cvt_f32_u32_e32 v59, v59
  e608: v_cvt_f32_u32_e32 v60, v60
  e60c: v_min_f32_e32 v58, v61, v58
  e610: v_min_f32_e32 v59, v61, v59
  e614: v_min_f32_e64 v62, v61, v60 mul:2
  e61c: v_cvt_u32_f32_e32 v60, v58
  e620: v_cvt_u32_f32_e32 v61, v59
  e624: v_cvt_u32_f32_e32 v62, v62
  e628: v_mov_b32_e32 v58, 0
  e62c: v_mov_b32_e32 v59, v57
L_e630:
  e630: s_load_dwordx8 s[8:15], s[4:5], 0x7e0
  e638: v_add_nc_u32_e32 v63, s39, v62
  e63c: s_waitcnt lgkmcnt(0)
  e640: image_load v63, [v60,v61,v63], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  e64c: s_or_saveexec_b32 s3, -1
  e650: s_and_b32 s7, s88, s3
  e654: s_waitcnt vmcnt(0)
  e658: v_cndmask_b32_e64 v2, 0, v63, s7
  e660: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  e668: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  e670: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  e678: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  e680: v_permlanex16_b32 v3, v2, 0, 0
  e688: v_or_b32_e32 v2, v3, v2
  e68c: v_readlane_b32 s7, v2, 0
  e694: s_mov_b32 exec_lo, s3
  e698: s_cmp_eq_u32 s7, 0
  e69c: s_cbranch_scc1 0xb0                                  ; -> L_e960
  e6a0: v_mov_b32_e32 v64, s7
  e6a4: v_max3_f32 v63, 0, 0, 0
  e6ac: s_lshl_b32 s3, s39, 5
  e6b0: s_branch 3                                           ; -> L_e6c0
  e6b4: s_nop 0
L_e6b8:
  e6b8: v_mov_b32_e32 v64, s8
  e6bc: s_nop 0
L_e6c0:
  e6c0: s_load_dwordx4 s[8:11], s[4:5], 0x180
  e6c8: v_readfirstlane_b32 s7, v64
  e6cc: s_load_dwordx4 s[32:35], s[4:5], 0xba0
  e6d4: s_ff1_i32_b32 s38, s7
  e6d8: s_add_i32 s36, s38, s3
  e6dc: s_lshl_b32 s12, s36, 1
  e6e0: s_mul_i32 s36, s36, 9
  e6e4: s_or_b32 s12, s12, 1
  e6e8: v_mov_b32_e32 v64, s12
  e6ec: s_waitcnt lgkmcnt(0)
  e6f0: buffer_load_format_xyz v[64:66], v64, s[8:11], 0 idxen
  e6f8: v_nop
  e6fc: s_add_i32 s8, s36, 0x5a3
  e704: s_lshl_b32 s37, s8, 4
  e708: s_add_i32 s8, s36, 0x5a8
  e710: s_buffer_load_dwordx8 s[24:31], s[32:35], s37
  e718: s_lshl_b32 s8, s8, 4
  e71c: s_buffer_load_dwordx16 s[8:23], s[32:35], s8
  e724: s_waitcnt lgkmcnt(0)
  e728: v_subrev_f32_e32 v69, s24, v32
  e72c: v_subrev_f32_e32 v70, s25, v27
  e730: v_subrev_f32_e32 v71, s26, v45
  e734: v_mov_b32_e32 v73, s22
  e738: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  e740: v_mul_legacy_f32_e32 v68, s10, v69
  e744: v_mul_legacy_f32_e32 v67, s9, v69
  e748: v_mul_legacy_f32_e32 v69, s8, v69
  e74c: s_and_b32 s8, s38, 31
  e750: v_cndmask_b32_e32 v73, 0x38d1b717, v73, vcc_lo       ; 0x38d1b717=0.0001f
  e758: v_fmac_f32_e32 v68, s14, v70
  e75c: v_fmac_f32_e32 v67, s13, v70
  e760: v_fmac_f32_e32 v69, s12, v70
  e764: s_bfe_u32 s9, s31, 0x10002
  e76c: v_fmac_f32_e32 v68, s18, v71
  e770: v_fmac_f32_e32 v67, s17, v71
  e774: v_fmac_f32_e32 v69, s16, v71
  e778: s_lshl_b32 s16, 1, s8
  e77c: s_cmp_lg_u32 s9, 1
  e780: v_fma_f32 v72, s21, v68, 1.0
  e788: v_fmac_f32_e64 v72, -s22, v67
  e790: v_mul_legacy_f32_e32 v67, 4.0, v67
  e794: v_mul_legacy_f32_e32 v74, v72, v72
  e798: v_fmac_f32_e32 v74, v67, v73
  e79c: v_add_f32_e32 v67, v73, v73
  e7a0: v_sqrt_f32_e32 v73, v74
  e7a4: v_rcp_f32_e32 v67, v67
  e7a8: v_sub_f32_e32 v72, v73, v72
  e7ac: v_mul_legacy_f32_e32 v67, v72, v67
  e7b0: v_fma_f32 v72, v67, s22, 1.0
  e7b8: v_fma_f32 v73, v67, s23, 1.0
  e7c0: v_rcp_f32_e32 v72, v72
  e7c4: v_mul_legacy_f32_e32 v68, v68, v72
  e7c8: v_fmac_f32_e32 v73, s20, v68
  e7cc: v_rcp_f32_e32 v70, v73
  e7d0: v_mul_legacy_f32_e32 v69, v69, v70
  e7d4: s_cbranch_scc1 14                                    ; -> L_e810
  e7d8: v_cmp_lt_f32_e64 s8, |v69|, 1.0
  e7e0: v_cndmask_b32_e64 v70, 0, 1.0, s8
  e7e8: v_cmp_lt_f32_e64 s8, |v67|, 1.0
  e7f0: v_cndmask_b32_e64 v69, 0, 1.0, s8
  e7f8: v_cmp_lt_f32_e64 s8, |v68|, 1.0
  e800: v_cndmask_b32_e64 v67, 0, 1.0, s8
  e808: s_branch 11                                          ; -> L_e838
  e80c: s_nop 0
L_e810:
  e810: v_mul_legacy_f32_e32 v67, v67, v67
  e814: v_fmac_f32_e32 v67, v68, v68
  e818: v_fmac_f32_e32 v67, v69, v69
  e81c: v_sqrt_f32_e32 v67, v67
  e820: v_cmp_gt_f32_e32 vcc_lo, 1.0, v67
  e824: v_cndmask_b32_e64 v67, 0, 1.0, vcc_lo
  e82c: v_mov_b32_e32 v69, v67
  e830: v_mov_b32_e32 v70, v67
  e834: s_nop 0
L_e838:
  e838: s_addk_i32 s36, 0x5a7
  e83c: s_buffer_load_dwordx8 s[8:15], s[32:35], s37
  e844: s_waitcnt lgkmcnt(0)
  e848: s_lshl_b32 s8, s36, 4
  e84c: v_mul_legacy_f32_e32 v68, 0x3b808081, v70            ; 0x3b808081=0.003921569f
  e854: s_or_b32 s13, s8, 12
  e858: s_load_dwordx4 s[8:11], s[4:5], 0xba0
  e860: v_mul_legacy_f32_e32 v68, v68, v69
  e864: v_mul_legacy_f32_e32 v67, v68, v67
  e868: v_fma_mix_f32 v69, v63, s12, 0 op_sel_hi:[0,1,0]
  e870: v_fma_mix_f32 v70, v63, s14, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  e878: s_waitcnt lgkmcnt(0)
  e87c: s_buffer_load_dword s8, s[8:11], s13
  e884: s_bfe_u32 s9, s15, 0x20000
  e88c: s_waitcnt lgkmcnt(0)
  e890: v_cvt_f32_ubyte0_e32 v68, s8
  e894: s_bfe_u32 s8, s15, 0x50008
  e89c: v_mul_legacy_f32_e32 v67, v67, v68
  e8a0: s_waitcnt vmcnt(0)
  e8a4: v_mul_legacy_f32_e32 v68, v67, v65
  e8a8: v_cvt_f32_ubyte0_e32 v65, s8
  e8ac: v_mul_legacy_f32_e32 v64, v67, v64
  e8b0: v_mul_legacy_f32_e32 v66, v67, v66
  e8b4: s_xor_b32 s8, s16, s7
  e8b8: s_cmp_eq_u32 s9, 0
  e8bc: s_cbranch_scc1 24                                    ; -> L_e920
  e8c0: v_sub_f32_e32 v71, 1.0, v67
  e8c4: v_sub_f32_e32 v64, v64, v44
  e8c8: v_sub_f32_e32 v68, v68, v41
  e8cc: v_sub_f32_e32 v66, v66, v35
  e8d0: v_sub_f32_e32 v69, v69, v59
  e8d4: v_sub_f32_e32 v70, v70, v56
  e8d8: v_mul_legacy_f32_e32 v54, v71, v54
  e8dc: v_mul_legacy_f32_e32 v53, v71, v53
  e8e0: v_mul_legacy_f32_e32 v52, v71, v52
  e8e4: v_sub_f32_e32 v71, v63, v57
  e8e8: v_fmac_f32_e64 v46, -v67, v46
  e8f0: v_fmac_f32_e64 v47, -v67, v47
  e8f8: v_fmac_f32_e64 v48, -v67, v48
  e900: v_mul_legacy_f32_e32 v64, v64, v67
  e904: v_mul_legacy_f32_e32 v68, v68, v67
  e908: v_mul_legacy_f32_e32 v66, v66, v67
  e90c: v_mul_legacy_f32_e32 v69, v69, v67
  e910: v_mul_legacy_f32_e32 v70, v70, v67
  e914: v_mul_legacy_f32_e32 v71, v71, v67
  e918: s_branch 3                                           ; -> L_e928
  e91c: s_nop 0
L_e920:
  e920: v_mov_b32_e32 v71, v63
  e924: s_nop 0
L_e928:
  e928: v_add_f32_e32 v72, -1.0, v58
  e92c: v_sub_f32_e32 v73, 1.0, v58
  e930: v_add_f32_e32 v59, v59, v69
  e934: v_add_f32_e32 v56, v56, v70
  e938: v_add_f32_e32 v35, v35, v66
  e93c: v_mul_legacy_f32_e32 v72, 0x3d042108, v72            ; 0x3d042108=0.03225806f
  e944: v_add_f32_e32 v41, v41, v68
  e948: v_add_f32_e32 v44, v44, v64
  e94c: v_add_f32_e32 v57, v71, v57
  e950: s_cmp_eq_u32 s7, s16
  e954: v_fmac_f32_e32 v73, v72, v65
  e958: v_fmac_f32_e32 v58, v73, v67
  e95c: s_cbranch_scc0 -170                                  ; -> L_e6b8
L_e960:
  e960: s_add_i32 s39, s39, 1
  e964: s_cmp_eq_u32 s39, 2
  e968: s_cbranch_scc0 -207                                  ; -> L_e630
L_e96c:
  e96c: s_mov_b32 exec_lo, s6
  e970: v_cmp_lt_f32_e32 vcc_lo, 0, v57
  e974: v_rcp_f32_e32 v57, v57
  e978: s_mov_b32 s6, exec_lo
  e97c: v_mul_legacy_f32_e32 v60, v57, v56
  e980: v_mul_legacy_f32_e32 v59, v57, v59
  e984: v_cndmask_b32_e32 v57, v56, v60, vcc_lo
  e988: v_cndmask_b32_e32 v56, 1.0, v59, vcc_lo
  e98c: v_mov_b32_e32 v59, 0
  e990: v_mov_b32_e32 v60, v59
  e994: v_mov_b32_e32 v61, v59
  e998: v_cmpx_eq_f32_e32 0, v58
  e99c: s_cbranch_execz 0xfd                                 ; -> L_ed94
  e9a0: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  e9a8: s_waitcnt lgkmcnt(0)
  e9ac: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  e9b4: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  e9bc: s_waitcnt lgkmcnt(0)
  e9c0: v_mul_legacy_f32_e32 v58, s8, v32
  e9c4: v_mul_legacy_f32_e32 v60, s12, v32
  e9c8: v_mul_legacy_f32_e32 v61, s16, v32
  e9cc: v_fmac_f32_e32 v58, s9, v27
  e9d0: v_fmac_f32_e32 v60, s13, v27
  e9d4: v_fmac_f32_e32 v61, s17, v27
  e9d8: v_fmac_f32_e32 v58, s10, v45
  e9dc: v_fmac_f32_e32 v60, s14, v45
  e9e0: v_fmac_f32_e32 v61, s18, v45
  e9e4: v_add_f32_e32 v59, s11, v58
  e9e8: v_add_f32_e32 v60, s15, v60
  e9ec: v_add_f32_e32 v58, s19, v61
  e9f0: v_fma_f32 v62, v59, 2.0, -1.0
  e9f8: v_fma_f32 v63, v60, 2.0, -1.0
  ea00: v_cmp_gt_f32_e64 s2, |v62|, 1.0
  ea08: v_cmp_gt_f32_e64 s3, |v63|, 1.0
  ea10: v_and_b32_e32 v45, 0x7fffffff, v62
  ea18: v_and_b32_e32 v62, 0x7fffffff, v63
  ea20: s_or_b32 s2, s2, s3
  ea24: s_and_saveexec_b32 s2, s2
  ea28: v_mov_b32_e32 v59, 0
  ea2c: v_mov_b32_e32 v45, 1.0
  ea30: v_mov_b32_e32 v60, v59
  ea34: v_mov_b32_e32 v61, v59
  ea38: s_andn2_b32 exec_lo, s2, exec_lo
  ea3c: s_cbranch_execz 19                                   ; -> L_ea8c
  ea40: s_load_dwordx8 s[8:15], s[4:5], 0x860
  ea48: v_mov_b32_e32 v61, 1.0
  ea4c: s_movk_i32 s16, 0x92
  ea50: s_mov_b32 s17, 0xc00000
  ea58: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  ea60: s_mov_b32 s19, 0
  ea64: v_max_f32_e32 v45, v45, v62
  ea68: v_add_f32_e32 v45, 0xbf666666, v45                   ; 0xbf666666=-0.9f
  ea70: v_mul_legacy_f32_e64 v45, 0x41200000, v45 clamp      ; 0x41200000=10f
  ea7c: s_waitcnt lgkmcnt(0)
  ea80: image_sample_l v[59:61], [v59,v60,v61], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_ea8c:
  ea8c: s_mov_b32 exec_lo, s2
  ea90: s_load_dwordx4 s[36:39], s[4:5], 0xbc0
  ea98: s_load_dwordx4 s[40:43], s[72:73], 0x1e0
  eaa0: s_load_dwordx4 s[44:47], s[4:5], 0x220
  eaa8: s_load_dwordx4 s[52:55], s[4:5], 0x280
  eab0: v_mul_legacy_f32_e32 v62, 0x3903126f, v25            ; 0x3903126f=0.000125f
  eab8: s_load_dwordx8 s[8:15], s[4:5], 0x680
  eac0: s_load_dwordx8 s[16:23], s[4:5], 0x620
  eac8: s_load_dwordx8 s[24:31], s[4:5], 0xa60
  ead0: s_waitcnt vmcnt(0)
  ead4: v_fma_f32 v58, v60, v58, -v59
  eadc: v_log_f32_e32 v62, v62
  eae0: v_add_f32_e32 v66, v26, v26
  eae4: s_movk_i32 s32, 0x92
  eae8: s_mov_b32 s33, 0xc00000
  eaf0: v_max_f32_e32 v58, 0, v58
  eaf4: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  eafc: s_mov_b32 s35, 0
  eb00: v_mov_b32_e32 v63, 0
  eb04: v_cmp_class_f32_e64 s2, -2.0, 0x204
  eb10: v_min_f32_e32 v61, v61, v58
  eb14: v_mul_legacy_f32_e32 v26, 0x3e800000, v62            ; 0x3e800000=0.25f
  eb1c: v_max3_f32 v64, v46, v47, v48
  eb24: s_load_dwordx4 s[56:59], s[4:5], 0x2e0
  eb2c: s_waitcnt lgkmcnt(0)
  eb30: s_buffer_load_dword s7, s[44:47], 8
  eb38: s_buffer_load_dwordx4 s[44:47], s[52:55], 0x7cc
  eb40: s_buffer_load_dword s52, s[36:39], 0x86c
  eb48: v_exp_f32_e32 v26, v26
  eb4c: s_buffer_load_dword s54, s[36:39], 0x948
  eb54: s_buffer_load_dword s53, s[36:39], 0xa18
  eb5c: s_waitcnt lgkmcnt(0)
  eb60: s_buffer_load_dword s47, s[36:39], 0xa2c
  eb68: s_buffer_load_dword s40, s[40:43], 60
  eb70: v_cndmask_b32_e64 v65, -2.0, 2.0, s2
  eb78: s_buffer_load_dwordx2 s[2:3], s[36:39], 0x444
  eb80: s_buffer_load_dwordx4 s[36:39], s[36:39], 0x450
  eb88: s_load_dwordx4 s[60:63], s[4:5], 0x340
  eb90: image_sample_lz v[58:60], v26, s[24:31], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_1D
  eb98: v_mul_legacy_f32_e32 v26, 0xbfb8aa3b, v61            ; 0xbfb8aa3b=-1.442695f
  eba0: v_exp_f32_e32 v67, v26
  eba4: s_buffer_load_dword s25, s[56:59], 0x4c8
  ebac: v_fma_f32 v32, s46, v32, s44
  ebb4: v_fma_f32 v61, s46, v27, s45
  ebbc: v_mul_legacy_f32_e64 v68, s52, v25 clamp
  ebc4: v_fma_f32 v64, s54, v64, -1.0
  ebcc: v_mul_legacy_f32_e32 v69, s53, v55
  ebd0: s_waitcnt lgkmcnt(0)
  ebd4: v_mul_legacy_f32_e32 v54, s47, v54
  ebd8: image_sample_lz v[25:27], [v32,v61,v63], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  ebe4: image_sample_lz v[61:63], [v32,v61,v63], s[16:23], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  ebf0: v_mul_legacy_f32_e64 v32, v64, v65 clamp
  ebf8: v_mul_legacy_f32_e32 v53, s47, v53
  ebfc: s_buffer_load_dword s24, s[60:63], 0xf0
  ec04: v_mul_legacy_f32_e32 v52, s47, v52
  ec08: s_cmp_eq_u32 s40, 0
  ec0c: v_mul_legacy_f32_e32 v32, v32, v57
  ec10: v_add_f32_e64 v57, v67, s2 clamp
  ec18: s_cselect_b32 s2, exec_lo, 0
  ec1c: v_cndmask_b32_e64 v64, 1.0, v56, s2
  ec24: v_fma_f32 v65, v32, v32, 1.0
  ec2c: v_sub_f32_e32 v67, s3, v57
  ec30: v_fma_f32 v70, -v32, v32, 1.0
  ec38: v_fmac_f32_e64 v65, -v66, v32
  ec40: v_fmac_f32_e32 v57, v67, v45
  ec44: v_log_f32_e32 v32, v65
  ec48: v_mul_legacy_f32_e32 v45, v57, v55
  ec4c: v_add_f32_e32 v57, 0xbe800000, v57                   ; 0xbe800000=-0.25f
  ec54: v_mul_legacy_f32_e32 v65, s36, v45
  ec58: v_mul_legacy_f32_e64 v57, 0x3faaaaab, v57 clamp      ; 0x3faaaaab=1.333333f
  ec64: v_mul_legacy_f32_e32 v66, s37, v45
  ec68: v_mul_legacy_f32_e32 v45, s38, v45
  ec6c: v_mul_legacy_f32_e32 v32, 0x3fc00000, v32            ; 0x3fc00000=1.5f
  ec74: v_mul_legacy_f32_e32 v51, v51, v57
  ec78: v_mul_legacy_f32_e32 v50, v50, v57
  ec7c: v_mul_legacy_f32_e32 v49, v49, v57
  ec80: v_exp_f32_e32 v32, v32
  ec84: v_med3_f32 v51, v51, 0, s25
  ec8c: v_med3_f32 v50, v50, 0, s25
  ec94: v_med3_f32 v49, v49, 0, s25
  ec9c: v_mul_legacy_f32_e32 v51, v51, v55
  eca0: v_mul_legacy_f32_e32 v50, v50, v55
  eca4: v_mul_legacy_f32_e32 v49, v49, v55
  eca8: v_rcp_f32_e32 v32, v32
  ecac: v_mul_legacy_f32_e32 v32, v70, v32
  ecb0: v_mul_legacy_f32_e32 v32, 0x3da2f983, v32            ; 0x3da2f983=0.07957747f
  ecb8: s_waitcnt vmcnt(2)
  ecbc: v_mul_legacy_f32_e32 v55, v65, v58
  ecc0: v_mul_legacy_f32_e32 v57, v66, v59
  ecc4: v_mul_legacy_f32_e32 v45, v45, v60
  ecc8: s_waitcnt lgkmcnt(0)
  eccc: v_mul_legacy_f32_e32 v55, s24, v55
  ecd0: v_mul_legacy_f32_e32 v57, s24, v57
  ecd4: v_mul_legacy_f32_e32 v45, s24, v45
  ecd8: s_waitcnt vmcnt(1)
  ecdc: v_mul_legacy_f32_e32 v58, 0x3f62dfcf, v25            ; 0x3f62dfcf=0.8862275f
  ece4: s_waitcnt vmcnt(0)
  ece8: v_sub_f32_e32 v59, v62, v26
  ecec: v_sub_f32_e32 v60, v63, v27
  ecf0: v_sub_f32_e32 v25, v61, v25
  ecf4: v_mul_legacy_f32_e32 v26, 0x3f62dfcf, v26            ; 0x3f62dfcf=0.8862275f
  ecfc: v_mul_legacy_f32_e32 v27, 0x3f62dfcf, v27            ; 0x3f62dfcf=0.8862275f
  ed04: v_mul_legacy_f32_e32 v59, 0x3f62dfcf, v59            ; 0x3f62dfcf=0.8862275f
  ed0c: v_mul_legacy_f32_e32 v60, 0x3f62dfcf, v60            ; 0x3f62dfcf=0.8862275f
  ed14: v_mul_legacy_f32_e32 v25, 0x3f62dfcf, v25            ; 0x3f62dfcf=0.8862275f
  ed1c: v_mul_legacy_f32_e32 v58, s7, v58
  ed20: v_mul_legacy_f32_e32 v26, s7, v26
  ed24: v_mul_legacy_f32_e32 v59, s7, v59
  ed28: v_mul_legacy_f32_e32 v27, s7, v27
  ed2c: v_mul_legacy_f32_e32 v25, s7, v25
  ed30: v_mul_legacy_f32_e32 v60, s7, v60
  ed34: v_fmac_f32_e32 v26, v59, v68
  ed38: v_fmac_f32_e32 v58, v25, v68
  ed3c: v_fmac_f32_e32 v27, v60, v68
  ed40: v_mul_legacy_f32_e32 v26, v26, v56
  ed44: v_mul_legacy_f32_e32 v25, v58, v56
  ed48: v_mul_legacy_f32_e32 v27, v27, v56
  ed4c: v_mul_legacy_f32_e32 v26, v26, v69
  ed50: v_mul_legacy_f32_e32 v25, v25, v69
  ed54: v_mul_legacy_f32_e32 v27, v27, v69
  ed58: v_fma_f32 v56, v57, v32, v26
  ed60: v_mul_legacy_f32_e32 v60, v53, v26
  ed64: v_fma_f32 v55, v55, v32, v25
  ed6c: v_mul_legacy_f32_e32 v61, v54, v25
  ed70: v_mul_legacy_f32_e32 v59, v52, v27
  ed74: v_fma_f32 v25, v45, v32, v27
  ed7c: v_fmac_f32_e32 v60, v56, v47
  ed80: v_fmac_f32_e32 v61, v55, v46
  ed84: v_fmac_f32_e32 v59, v25, v48
  ed88: v_fmac_f32_e32 v60, v50, v64
  ed8c: v_fmac_f32_e32 v61, v51, v64
  ed90: v_fmac_f32_e32 v59, v49, v64
L_ed94:
  ed94: s_mov_b32 exec_lo, s6
  ed98: v_mul_legacy_f32_e32 v46, 0xbfb8aa3b, v33            ; 0xbfb8aa3b=-1.442695f
  eda0: v_max_f32_e32 v32, 0x358637bd, v44                   ; 0x358637bd=1e-06f
  eda8: v_max_f32_e32 v33, 0x358637bd, v41                   ; 0x358637bd=1e-06f
  edb0: v_mul_legacy_f32_e32 v25, v46, v35
  edb4: v_mul_legacy_f32_e32 v26, v46, v44
  edb8: v_mul_legacy_f32_e32 v27, v46, v41
  edbc: v_max_f32_e32 v35, 0x358637bd, v35                   ; 0x358637bd=1e-06f
  edc4: v_rcp_f32_e32 v32, v32
  edc8: v_exp_f32_e32 v26, v26
  edcc: v_exp_f32_e32 v27, v27
  edd0: v_exp_f32_e32 v25, v25
  edd4: v_sub_f32_e32 v47, 1.0, v26
  edd8: v_sub_f32_e32 v46, 1.0, v27
  eddc: v_rcp_f32_e32 v33, v33
  ede0: v_mul_legacy_f32_e32 v41, v47, v61
  ede4: v_sub_f32_e32 v45, 1.0, v25
  ede8: v_rcp_f32_e32 v35, v35
  edec: v_mul_legacy_f32_e32 v44, v46, v60
  edf0: v_mul_legacy_f32_e32 v46, v41, v32
  edf4: v_mul_legacy_f32_e32 v45, v45, v59
  edf8: v_mul_legacy_f32_e32 v33, v44, v33
  edfc: v_fmac_f32_e32 v43, v46, v40
  ee00: v_mul_legacy_f32_e32 v40, v26, v40
  ee04: v_mul_legacy_f32_e32 v35, v45, v35
  ee08: v_fmac_f32_e32 v42, v33, v39
  ee0c: v_mul_legacy_f32_e32 v39, v27, v39
  ee10: v_fmac_f32_e32 v34, v35, v38
  ee14: v_mul_legacy_f32_e32 v38, v25, v38
L_ee18:
  ee18: s_mov_b32 exec_lo, s67
  ee1c: v_add_f32_e32 v25, -1.0, v40
  ee20: v_add_f32_e32 v26, -1.0, v39
  ee24: v_add_f32_e32 v38, -1.0, v38
  ee28: v_mul_legacy_f32_e32 v43, v43, v31
  ee2c: v_mul_legacy_f32_e32 v41, v42, v31
  ee30: v_fma_f32 v40, v25, v31, 1.0
  ee38: v_fma_f32 v35, v26, v31, 1.0
  ee40: v_fma_f32 v32, v38, v31, 1.0
  ee48: v_mul_legacy_f32_e32 v38, v34, v31
L_ee4c:
  ee4c: s_mov_b32 exec_lo, s85
  ee50: s_mov_b32 s6, exec_lo
  ee54: v_cmpx_gt_f32_e32 0x461c4000, v18                    ; 0x461c4000=10000f
  ee5c: s_cbranch_execz 13                                   ; -> L_ee94
  ee60: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  ee68: s_waitcnt lgkmcnt(0)
  ee6c: s_buffer_load_dwordx2 s[2:3], s[8:11], 0xa10
  ee74: s_waitcnt lgkmcnt(0)
  ee78: v_fma_f32 v25, v18, s2, s3 clamp
  ee80: v_max_f32_e32 v25, 0x3d4ccccd, v25                   ; 0x3d4ccccd=0.05f
  ee88: v_mul_legacy_f32_e32 v40, v25, v40
  ee8c: v_mul_legacy_f32_e32 v35, v25, v35
  ee90: v_mul_legacy_f32_e32 v32, v25, v32
L_ee94:
  ee94: s_mov_b32 exec_lo, s6
  ee98: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  eea0: s_waitcnt lgkmcnt(0)
  eea4: s_buffer_load_dword s2, s[8:11], 0x870
  eeac: s_waitcnt lgkmcnt(0)
  eeb0: v_cmp_ge_f32_e64 s2, v30, |s2|
  eeb8: s_and_b32 vcc_lo, exec_lo, s2
  eebc: s_cbranch_vccnz 99                                   ; -> L_f04c
  eec0: v_cubema_f32 v26, v14, v13, v12
  eec8: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  eed0: v_cubesc_f32 v34, v14, v13, v12
  eed8: v_cubetc_f32 v30, v14, v13, v12
  eee0: v_mov_b32_e32 v25, 0x3fc00000                        ; 0x3fc00000=1.5f
  eee8: v_rcp_f32_e64 v31, |v26|
  eef0: v_cubeid_f32 v26, v14, v13, v12
  eef8: s_movk_i32 s16, 0x92
  eefc: s_mov_b32 s17, 0xc00000
  ef04: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  ef0c: s_mov_b32 s19, 0
  ef10: v_mad_f32 v27, v34, v31, v25
  ef18: v_mac_f32_e32 v25, v30, v31
  ef1c: s_waitcnt lgkmcnt(0)
  ef20: image_sample_lz v[44:46], [v27,v25,v26], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  ef2c: v_nop
  ef30: s_load_dwordx4 s[12:15], s[4:5], 0x280
  ef38: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  ef40: s_waitcnt lgkmcnt(0)
  ef44: s_buffer_load_dwordx2 s[2:3], s[12:15], 0x258
  ef4c: s_buffer_load_dword s6, s[8:11], 0x918
  ef54: s_load_dwordx4 s[12:15], s[4:5], 0x220
  ef5c: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x3e0
  ef64: s_waitcnt lgkmcnt(0)
  ef68: v_subrev_f32_e32 v30, s3, v28
  ef6c: v_subrev_f32_e32 v21, s3, v21
  ef70: v_subrev_f32_e32 v31, s2, v29
  ef74: v_subrev_f32_e32 v20, s2, v20
  ef78: v_add_f32_e32 v33, s6, v16
  ef7c: v_mul_legacy_f32_e32 v30, v30, v30
  ef80: v_mul_legacy_f32_e32 v21, v21, v21
  ef84: v_add_f32_e32 v19, s6, v19
  ef88: s_buffer_load_dword s3, s[12:15], 8
  ef90: v_fmac_f32_e32 v30, v31, v31
  ef94: v_fmac_f32_e32 v21, v20, v20
  ef98: v_fmac_f32_e32 v30, v33, v33
  ef9c: v_fmac_f32_e32 v21, v19, v19
  efa0: v_sqrt_f32_e32 v19, v30
  efa4: v_sqrt_f32_e32 v20, v21
  efa8: v_subrev_f32_e32 v19, s6, v19
  efac: v_subrev_f32_e32 v20, s6, v20
  efb0: v_subrev_f32_e32 v19, s8, v19
  efb4: v_subrev_f32_e32 v20, s8, v20
  efb8: v_mul_legacy_f32_e64 v19, v19, s10 clamp
  efc0: v_mul_legacy_f32_e64 v20, v20, s10 clamp
  efc8: v_cmp_lt_f32_e32 vcc_lo, 0, v19
  efcc: v_cmp_lt_f32_e64 s2, 0, v20
  efd4: s_xor_b32 s2, vcc_lo, s2
  efd8: s_waitcnt vmcnt(0), lgkmcnt(0)
  efdc: v_mul_legacy_f32_e32 v34, s3, v44
  efe0: v_mul_legacy_f32_e32 v20, s3, v45
  efe4: v_mul_legacy_f32_e32 v21, s3, v46
  efe8: s_and_saveexec_b32 s2, s2
  efec: s_cbranch_execz 22                                   ; -> L_f048
  eff0: s_load_dwordx8 s[8:15], s[4:5], 0xa40
  eff8: s_waitcnt lgkmcnt(0)
  effc: image_sample_lz v[25:27], [v27,v25,v26], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  f008: s_waitcnt vmcnt(0)
  f00c: v_fma_f32 v30, v25, v43, v34
  f014: v_fmac_f32_e32 v43, v34, v40
  f018: v_fma_f32 v31, v26, v41, v20
  f020: v_fmac_f32_e32 v41, v20, v35
  f024: v_fma_f32 v33, v27, v38, v21
  f02c: v_fmac_f32_e32 v38, v21, v32
  f030: v_mul_legacy_f32_e32 v40, v25, v40
  f034: v_mul_legacy_f32_e32 v35, v26, v35
  f038: v_cndmask_b32_e32 v43, v43, v30, vcc_lo
  f03c: v_cndmask_b32_e32 v41, v41, v31, vcc_lo
  f040: v_cndmask_b32_e32 v38, v38, v33, vcc_lo
  f044: v_mul_legacy_f32_e32 v32, v27, v32
L_f048:
  f048: s_mov_b32 exec_lo, s2
L_f04c:
  f04c: v_add_f32_e32 v20, -1.0, v35
  f050: v_add_f32_e32 v27, -1.0, v32
  f054: v_add_f32_e32 v19, -1.0, v40
  f058: v_mul_legacy_f32_e32 v34, v43, v37
  f05c: v_mul_legacy_f32_e32 v35, v41, v37
  f060: v_mul_legacy_f32_e32 v30, v38, v37
  f064: v_fma_f32 v33, v20, v37, 1.0
  f06c: v_fma_f32 v31, v19, v37, 1.0
  f074: v_fma_f32 v32, v27, v37, 1.0
L_f07c:
  f07c: s_lshr_b32 s2, s96, 22
  f080: v_mov_b32_e32 v19, 0
  f084: v_mov_b32_e32 v26, 1.0
  f088: s_and_b32 s2, 1, s2
  f08c: s_cmp_eq_u32 s2, 1
  f090: v_mov_b32_e32 v38, v19
  f094: v_mov_b32_e32 v25, v26
  f098: v_mov_b32_e32 v21, v26
  f09c: v_mov_b32_e32 v27, v19
  f0a0: s_cselect_b32 s2, exec_lo, 0
  f0a4: s_or_b32 s3, s0, s1
  f0a8: s_and_b32 s2, s3, s2
  f0ac: s_and_saveexec_b32 s64, s2
  f0b0: s_cbranch_execz 0xa87                                ; -> L_11ad0
  f0b4: s_andn2_b32 vcc_lo, exec_lo, s0
  f0b8: s_cbranch_vccnz 5                                    ; -> L_f0d0
  f0bc: v_min_f32_e32 v19, v18, v36
  f0c0: v_cmp_lt_f32_e32 vcc_lo, 0, v12
  f0c4: v_cndmask_b32_e32 v21, v18, v19, vcc_lo
  f0c8: v_mov_b32_e32 v19, 0
  f0cc: s_branch 8                                           ; -> L_f0f0
L_f0d0:
  f0d0: v_sub_f32_e32 v18, v18, v36
  f0d4: v_cndmask_b32_e64 v19, 0, v36, s1
  f0dc: v_max_f32_e32 v18, 0x38d1b717, v18                   ; 0x38d1b717=0.0001f
  f0e4: v_cndmask_b32_e64 v21, 0, v18, s1
  f0ec: s_nop 0
L_f0f0:
  f0f0: s_load_dwordx4 s[52:55], s[4:5], 0xbc0
  f0f8: v_fmac_f32_e32 v29, v19, v14
  f0fc: v_fmac_f32_e32 v28, v19, v13
  f100: v_fmac_f32_e32 v16, v19, v12
  f104: s_waitcnt lgkmcnt(0)
  f108: s_buffer_load_dwordx4 s[56:59], s[52:55], 0x730
  f110: s_buffer_load_dword s2, s[52:55], 0x73c
  f118: s_buffer_load_dwordx8 s[8:15], s[52:55], 0x740
  f120: s_waitcnt lgkmcnt(0)
  f124: v_mov_b32_e32 v18, s58
  f128: v_mov_b32_e32 v19, s57
  f12c: v_mov_b32_e32 v39, s10
  f130: v_mov_b32_e32 v27, s9
  f134: v_mov_b32_e32 v40, s8
  f138: v_mov_b32_e32 v25, s56
  f13c: s_and_b32 s3, s2, 8
  f140: s_cmp_eq_u32 s3, 0
  f144: s_cbranch_scc1 0x64                                  ; -> L_f2d8
  f148: s_load_dwordx4 s[8:11], s[4:5], 0xc00
  f150: s_movk_i32 s60, 0x92
  f154: s_mov_b32 s61, 0xc00000
  f15c: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  f164: s_mov_b32 s63, 0
  f168: s_waitcnt lgkmcnt(0)
  f16c: s_buffer_load_dwordx8 s[8:15], s[8:11], null
  f174: s_load_dwordx8 s[24:31], s[4:5], 0x840
  f17c: s_load_dwordx8 s[16:23], s[4:5], 0x5e0
  f184: s_load_dwordx8 s[40:47], s[4:5], 0xaa0
  f18c: s_load_dwordx8 s[32:39], s[4:5], 0x580
  f194: s_waitcnt lgkmcnt(0)
  f198: v_rcp_f32_e32 v18, s14
  f19c: v_subrev_f32_e32 v39, s12, v29
  f1a0: v_subrev_f32_e32 v26, s13, v28
  f1a4: v_subrev_f32_e32 v27, s8, v29
  f1a8: v_subrev_f32_e32 v43, s9, v28
  f1ac: v_rcp_f32_e32 v19, s15
  f1b0: v_rcp_f32_e32 v20, s10
  f1b4: v_mul_legacy_f32_e32 v18, v39, v18
  f1b8: v_rcp_f32_e32 v25, s11
  f1bc: v_fma_f32 v19, -v26, v19, 1.0
  f1c4: v_mul_legacy_f32_e32 v26, v27, v20
  f1c8: v_fma_f32 v20, -0.5, s14, v29
  f1d0: v_fma_f32 v27, -v43, v25, 1.0
  f1d8: image_sample_lz v[36:39], v[18:19], s[24:31], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  f1e0: v_fma_f32 v25, -0.5, s15, v28
  f1e8: v_subrev_f32_e32 v20, s12, v20
  f1ec: image_sample_lz v[40:43], v[26:27], s[16:23], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  f1f4: image_sample_lz v[44:47], v[18:19], s[40:47], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  f1fc: image_sample_lz v[48:51], v[26:27], s[32:39], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  f204: v_mul_legacy_f32_e64 v18, s14, 0.5
  f20c: v_mul_legacy_f32_e64 v19, s15, 0.5
  f214: v_subrev_f32_e32 v25, s13, v25
  f218: v_rcp_f32_e32 v18, v18
  f21c: v_rcp_f32_e32 v19, v19
  f220: v_mul_legacy_f32_e64 v18, |v20|, v18 clamp
  f228: v_mul_legacy_f32_e64 v19, |v25|, v19 clamp
  f230: v_max_f32_e32 v18, v18, v19
  f234: v_add_f32_e32 v18, 0xbf4ccccd, v18                   ; 0xbf4ccccd=-0.8f
  f23c: v_mul_legacy_f32_e64 v18, 0x40a00001, v18 clamp      ; 0x40a00001=5f
  f248: v_madak_f32 v19, -2.0, v18, 0x40400000               ; 0x40400000=3f
  f250: v_mul_legacy_f32_e32 v18, v18, v18
  f254: v_mul_legacy_f32_e32 v18, v18, v19
  f258: s_waitcnt vmcnt(2)
  f25c: v_sub_f32_e32 v19, v40, v36
  f260: v_sub_f32_e32 v20, v41, v37
  f264: v_sub_f32_e32 v26, v43, v39
  f268: s_waitcnt vmcnt(0)
  f26c: v_sub_f32_e32 v27, v48, v44
  f270: v_sub_f32_e32 v25, v42, v38
  f274: v_sub_f32_e32 v40, v49, v45
  f278: v_sub_f32_e32 v41, v50, v46
  f27c: v_sub_f32_e32 v42, v51, v47
  f280: v_fma_f32 v19, v18, v19, v36
  f288: v_fma_f32 v20, v18, v20, v37
  f290: v_fma_f32 v36, v18, v25, v38
  f298: v_fma_f32 v26, v18, v26, v39
  f2a0: v_fma_f32 v27, v18, v27, v44
  f2a8: v_fma_f32 v37, v18, v40, v45
  f2b0: v_fma_f32 v38, v18, v42, v47
  f2b8: v_fma_f32 v39, v18, v41, v46
  f2c0: v_mul_legacy_f32_e32 v25, v19, v26
  f2c4: v_mul_legacy_f32_e32 v19, v20, v26
  f2c8: v_mul_legacy_f32_e32 v18, v36, v26
  f2cc: v_mul_legacy_f32_e32 v40, v27, v38
  f2d0: v_mul_legacy_f32_e32 v27, v37, v38
  f2d4: v_mul_legacy_f32_e32 v39, v39, v38
L_f2d8:
  f2d8: s_and_b32 s3, s2, 40
  f2dc: s_cmp_lg_u32 s3, 40
  f2e0: s_cbranch_scc1 9                                     ; -> L_f308
  f2e4: s_buffer_load_dwordx4 s[8:11], s[52:55], 0x740
  f2ec: v_mul_legacy_f32_e32 v25, s56, v25
  f2f0: v_mul_legacy_f32_e32 v19, s57, v19
  f2f4: v_mul_legacy_f32_e32 v18, s58, v18
  f2f8: s_waitcnt lgkmcnt(0)
  f2fc: v_mul_legacy_f32_e32 v40, s8, v40
  f300: v_mul_legacy_f32_e32 v27, s9, v27
  f304: v_mul_legacy_f32_e32 v39, s10, v39
L_f308:
  f308: s_and_b32 s2, s2, 16
  f30c: s_cmp_eq_u32 s2, 0
  f310: s_cbranch_scc1 18                                    ; -> L_f35c
  f314: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  f31c: s_waitcnt lgkmcnt(0)
  f320: s_buffer_load_dwordx8 s[8:15], s[8:11], 0x700
  f328: s_waitcnt lgkmcnt(0)
  f32c: v_sub_f32_e32 v20, s8, v25
  f330: v_sub_f32_e32 v26, s9, v19
  f334: v_sub_f32_e32 v36, s10, v18
  f338: v_sub_f32_e32 v37, s12, v40
  f33c: v_sub_f32_e32 v38, s13, v27
  f340: v_sub_f32_e32 v41, s14, v39
  f344: v_fmac_f32_e32 v25, s11, v20
  f348: v_fmac_f32_e32 v19, s11, v26
  f34c: v_fmac_f32_e32 v18, s11, v36
  f350: v_fmac_f32_e32 v40, s11, v37
  f354: v_fmac_f32_e32 v27, s11, v38
  f358: v_fmac_f32_e32 v39, s11, v41
L_f35c:
  f35c: v_cndmask_b32_e64 v20, 1.0, -1.0, s0
  f364: v_mov_b32_e32 v36, 0xbe99999a                        ; 0xbe99999a=-0.3f
  f36c: v_mul_legacy_f32_e32 v26, v13, v13
  f370: s_mov_b32 s2, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  f378: s_load_dwordx4 s[12:15], s[4:5], 0x280
  f380: v_mul_legacy_f32_e32 v37, v12, v20
  f384: v_mul_legacy_f32_e32 v38, -2.0, v20
  f388: v_cndmask_b32_e64 v43, 0x3e99999a, v36, s0           ; 0x3e99999a=0.3f
  f394: v_fmac_f32_e32 v26, v14, v14
  f398: v_max_f32_e32 v27, v27, v19
  f39c: s_mov_b32 s3, exec_lo
  f3a0: v_fma_f32 v48, v38, v37, v12
  f3a8: v_add_f32_e32 v37, s49, v28
  f3ac: v_add_f32_e32 v38, s50, v16
  f3b0: s_mov_b32 s6, exec_lo
  f3b4: s_mov_b32 s16, 0
  f3b8: v_add_f32_e32 v42, v48, v43
  f3bc: v_mad_u32_u24 v49, 0xc083c5, v37, s2
  f3c8: v_mad_u32_u24 v50, 0xc083c5, v38, s2
  f3d4: v_fma_f32 v36, v42, v42, v26
  f3dc: s_waitcnt lgkmcnt(0)
  f3e0: s_buffer_load_dwordx4 s[8:11], s[12:15], 0x634
  f3e8: v_rsq_f32_e32 v43, v36
  f3ec: v_mul_legacy_f32_e32 v45, v43, v14
  f3f0: v_mul_legacy_f32_e32 v41, v43, v13
  f3f4: v_mul_legacy_f32_e32 v42, v43, v42
  f3f8: v_max_f32_e64 v36, |v45|, |v41|
  f400: v_min_f32_e64 v46, |v45|, |v41|
  f408: v_cmp_lt_f32_e64 vcc_lo, |v45|, |v41|
  f410: v_add_f32_e32 v36, 0x1f800000, v36                   ; 0x1f800000=f16(0,0.0073242)
  f418: v_rcp_f32_e32 v44, v36
  f41c: v_add_f32_e32 v36, s48, v29
  f420: v_mad_u32_u24 v47, 0xc083c5, v36, s2
  f42c: s_mov_b32 s2, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  f434: v_mul_legacy_f32_e32 v46, v46, v44
  f438: v_mad_u32_u24 v44, v49, v50, v47
  f440: v_fma_f32 v47, v46, s2, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  f44c: v_mad_u32_u24 v49, v44, v50, v49
  f454: v_lshrrev_b32_e32 v51, 12, v44
  f458: s_buffer_load_dword s2, s[12:15], 0x690
  f460: v_fmaak_f32 v47, v47, v46, 0x3db4962e                ; 0x3db4962e=0.08817707f
  f468: v_mad_u32_u24 v50, v44, v49, v50
  f470: v_lshrrev_b32_e32 v52, 12, v49
  f474: v_xor_b32_e32 v44, v51, v44
  f478: v_fmaak_f32 v47, v47, v46, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  f480: s_waitcnt vmcnt(0)
  f484: v_lshrrev_b32_e32 v53, 12, v50
  f488: v_fmaak_f32 v43, v47, v46, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  f490: v_xor_b32_e32 v47, v52, v49
  f494: v_xor_b32_e32 v49, v53, v50
  f498: v_sub_f32_e64 v50, 1.0, |v42|
  f4a0: s_waitcnt lgkmcnt(0)
  f4a4: v_fma_f32 v52, s11, v36, s8
  f4ac: v_fmaak_f32 v43, v43, v46, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  f4b4: v_fma_f32 v53, s11, v37, s9
  f4bc: v_mad_u32_u24 v44, v47, v49, v44
  f4c4: v_sqrt_f32_e32 v50, v50
  f4c8: v_fma_f32 v55, s2, v38, s10
  f4d0: v_fmaak_f32 v51, v43, v46, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  f4d8: v_fma_f32 v43, -v43, v46, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  f4e4: v_mad_u32_u24 v46, v44, v49, v47
  f4ec: v_cndmask_b32_e32 v43, v51, v43, vcc_lo
  f4f0: v_mad_u32_u24 v47, v44, v46, v49
  f4f8: v_and_b32_e32 v46, 0xffffff, v46
  f500: v_cmp_gt_f32_e32 vcc_lo, 0, v42
  f504: v_and_b32_e32 v51, 0x80000000, v45                   ; 0x80000000=-0f
  f50c: v_fma_f32 v42, v50, -v43, v50
  f514: v_fma_f32 v49, -v43, v50, 1.0
  f51c: v_and_b32_e32 v45, 0xffffff, v47
  f524: v_cvt_f32_u32_e32 v46, v46
  f528: v_mul_legacy_f32_e32 v43, v43, v50
  f52c: v_cndmask_b32_e32 v47, v42, v49, vcc_lo
  f530: v_cvt_f32_u32_e32 v54, v45
  f534: v_mul_legacy_f32_e32 v45, 0x33800000, v46            ; 0x33800000=f16(0,0.23438)
  f53c: v_xor_b32_e32 v49, v47, v51
  f540: s_branch 21                                          ; -> L_f598
  f544: s_nop 0
L_f548:
  f548: s_and_b32 exec_lo, s2, s6
  f54c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  f554: s_add_i32 s16, s16, 1
  f558: s_lshl_b32 s2, s16, 4
  f55c: s_add_i32 s7, s2, 0x634
  f564: s_addk_i32 s2, 0x690
  f568: s_waitcnt lgkmcnt(0)
  f56c: s_buffer_load_dwordx4 s[12:15], s[8:11], s7
  f574: s_buffer_load_dword s2, s[8:11], s2
  f57c: s_waitcnt lgkmcnt(0)
  f580: v_fma_f32 v52, s15, v36, s12
  f588: v_fma_f32 v53, s15, v37, s13
  f590: v_fma_f32 v55, s2, v38, s14
L_f598:
  f598: s_mov_b32 null, 0
  f59c: v_cmp_ge_f32_e64 s2, |v52|, 1.0
  f5a4: v_cmp_ge_f32_e64 s7, |v53|, 1.0
  f5ac: v_cmp_ge_f32_e64 s8, |v55|, 1.0
  f5b4: v_mov_b32_e32 v50, s16
  f5b8: v_and_b32_e32 v46, 0x7fffffff, v52
  f5c0: v_and_b32_e32 v47, 0x7fffffff, v53
  f5c8: v_and_b32_e32 v51, 0x7fffffff, v55
  f5d0: v_mov_b32_e32 v56, 0
  f5d4: s_or_b32 s2, s2, s7
  f5d8: s_or_b32 s2, s2, s8
  f5dc: s_and_saveexec_b32 s2, s2
  f5e0: s_cbranch_execz 11                                   ; -> L_f610
  f5e4: s_nop 0
  f5e8: s_load_dwordx4 s[8:11], s[4:5], 0x280
  f5f0: s_waitcnt lgkmcnt(0)
  f5f4: s_buffer_load_dword s7, s[8:11], 0x730
  f5fc: s_waitcnt lgkmcnt(0)
  f600: s_add_i32 s7, s7, -1
  f604: s_cmp_gt_u32 s7, s16
  f608: s_cselect_b32 s7, -1, 0
  f60c: v_mov_b32_e32 v56, s7
L_f610:
  f610: s_mov_b32 exec_lo, s2
  f614: v_cmp_eq_u32_e64 s2, -1, v56
  f61c: s_xor_b32 s2, s2, -1
  f620: s_and_saveexec_b32 s2, s2
  f624: s_nop 0
  f628: s_andn2_b32 s6, s6, exec_lo
  f62c: s_cbranch_scc1 -58                                   ; -> L_f548
  f630: s_mov_b32 exec_lo, s3
  f634: s_load_dwordx4 s[8:11], s[4:5], 0x280
  f63c: v_fma_f32 v55, v55, 0.5, 0.5
  f644: v_mul_legacy_f32_e32 v54, 0x33800000, v54            ; 0x33800000=f16(0,0.23438)
  f64c: v_fma_f32 v53, v53, 0.5, 0.5
  f654: v_fma_f32 v52, v52, 0.5, 0.5
  f65c: v_and_b32_e32 v44, 0xffffff, v44
  f664: v_cvt_f32_u32_e32 v50, v50
  f668: v_sub_f32_e32 v42, 1.0, v42
  f66c: v_max3_f32 v46, v46, v47, v51
  f674: v_mov_b32_e32 v47, 0
  f678: v_cvt_f32_u32_e32 v44, v44
  f67c: v_and_b32_e32 v41, 0x80000000, v41                   ; 0x80000000=-0f
  f684: v_cndmask_b32_e32 v42, v43, v42, vcc_lo
  f688: v_max_f32_e32 v39, v39, v18
  f68c: v_max_f32_e32 v40, v40, v25
  f690: v_mul_legacy_f32_e32 v44, 0x33800000, v44            ; 0x33800000=f16(0,0.23438)
  f698: v_mov_b32_e32 v43, v47
  f69c: v_xor_b32_e32 v51, v42, v41
  f6a0: v_mov_b32_e32 v41, v47
  f6a4: v_mov_b32_e32 v42, v47
  f6a8: s_waitcnt lgkmcnt(0)
  f6ac: s_buffer_load_dwordx2 s[28:29], s[8:11], 0x58c
  f6b4: s_buffer_load_dword s8, s[8:11], 0x730
  f6bc: v_mov_b32_e32 v65, v47
  f6c0: s_mov_b32 s30, exec_lo
  f6c4: s_waitcnt lgkmcnt(0)
  f6c8: v_cvt_f32_u32_e32 v56, s29
  f6cc: s_add_i32 s8, s8, -1
  f6d0: v_fma_f32 v55, v56, v55, -0.5
  f6d8: v_max_f32_e32 v59, 0, v55
  f6dc: v_fract_f32_e32 v55, v59
  f6e0: v_floor_f32_e32 v59, v59
  f6e4: v_cmp_lt_f32_e64 s3, v54, v55
  f6ec: v_cndmask_b32_e64 v54, 0, 1.0, s3
  f6f4: v_cndmask_b32_e64 v56, 0, 1, s3
  f6fc: v_sub_f32_e32 v54, v54, v55
  f700: v_xor_b32_e32 v62, 1, v56
  f704: v_mul_legacy_f32_e32 v54, v54, v20
  f708: v_cmp_gt_f32_e64 s2, 0, v54
  f710: s_xor_b32 s6, s3, s2
  f714: v_cndmask_b32_e64 v54, 0, 1.0, s6
  f71c: v_cndmask_b32_e64 v57, 0, 1, s6
  f724: v_sub_f32_e32 v54, v54, v55
  f728: v_mul_legacy_f32_e32 v54, v54, v20
  f72c: v_cmp_gt_f32_e64 s3, 0, v54
  f734: v_cvt_f32_u32_e32 v54, s28
  f738: v_cndmask_b32_e64 v57, v57, v56, s3
  f740: v_fma_f32 v53, v54, v53, -0.5
  f748: v_fma_f32 v52, v54, v52, -0.5
  f750: v_cvt_f32_ubyte0_e32 v58, v57
  f754: v_max_f32_e32 v60, 0, v53
  f758: v_max_f32_e32 v61, 0, v52
  f75c: v_sub_f32_e32 v53, v58, v55
  f760: v_fract_f32_e32 v52, v60
  f764: v_mov_b32_e32 v58, v47
  f768: v_floor_f32_e32 v60, v60
  f76c: v_mul_legacy_f32_e32 v53, v53, v20
  f770: v_cmp_lt_f32_e64 s6, v45, v52
  f778: v_fract_f32_e32 v45, v61
  f77c: v_floor_f32_e32 v61, v61
  f780: v_cndmask_b32_e64 v52, 0, 1, s6
  f788: v_cmp_lt_f32_e64 s7, v44, v45
  f790: v_cmp_gt_f32_e64 s6, 0, v53
  f798: v_xor_b32_e32 v45, 1, v52
  f79c: v_cndmask_b32_e64 v63, 0, 1, s7
  f7a4: v_cndmask_b32_e64 v44, v57, v62, s6
  f7ac: v_cndmask_b32_e64 v54, v52, v45, s2
  f7b4: v_xor_b32_e32 v53, 1, v63
  f7b8: v_cvt_f32_ubyte0_e32 v56, v44
  f7bc: v_cndmask_b32_e64 v54, v54, v52, s2
  f7c4: v_cndmask_b32_e64 v57, v63, v53, s2
  f7cc: v_sub_f32_e32 v55, v56, v55
  f7d0: v_cndmask_b32_e64 v54, v54, v45, s3
  f7d8: v_cndmask_b32_e64 v56, v57, v63, s2
  f7e0: v_mul_legacy_f32_e32 v55, v55, v20
  f7e4: v_cvt_u32_f32_e32 v57, v50
  f7e8: s_or_b32 s2, s6, s3
  f7ec: v_cndmask_b32_e64 v66, v54, v52, s6
  f7f4: v_cndmask_b32_e64 v64, v56, v53, s2
  f7fc: v_cmp_gt_f32_e32 vcc_lo, 0, v55
  f800: v_cmp_eq_u32_e64 s2, s8, v57
  f808: v_mov_b32_e32 v52, 0
  f80c: v_mov_b32_e32 v54, v47
  f810: v_mov_b32_e32 v55, v47
  f814: v_mov_b32_e32 v56, v47
  f818: v_cndmask_b32_e64 v50, 0, v46, s2
  f820: v_mov_b32_e32 v53, v47
  f824: v_cndmask_b32_e32 v44, v44, v62, vcc_lo
  f828: v_cndmask_b32_e32 v45, v66, v45, vcc_lo
  f82c: v_cndmask_b32_e32 v46, v64, v63, vcc_lo
  f830: v_cmpx_gt_f32_e32 1.0, v50
  f834: s_cbranch_execz 0x13a                                ; -> L_fd20
  f838: v_cvt_i32_f32_e32 v41, v61
  f83c: v_cvt_i32_f32_e32 v42, v60
  f840: s_add_i32 s31, s28, -1
  f844: v_cvt_i32_f32_e32 v43, v59
  f848: s_load_dwordx4 s[12:15], s[4:5], 0x2c0
  f850: v_add_nc_u32_e32 v47, v46, v41
  f854: v_add_nc_u32_e32 v52, v45, v42
  f858: s_mul_i32 s2, s28, s28
  f85c: v_add_nc_u32_e32 v53, v44, v43
  f860: s_add_i32 s32, s29, -1
  f864: v_med3_i32 v47, v47, 0, s31
  f86c: v_med3_i32 v52, v52, 0, s31
  f874: s_mul_i32 s2, s2, s29
  f878: v_med3_i32 v53, v53, 0, s32
  f880: s_load_dwordx4 s[8:11], s[4:5], 0x420
  f888: v_mul_lo_u32 v54, s29, v47
  f890: v_mul_lo_u32 v56, s29, v52
  f898: v_mul_lo_u32 v47, s2, v57
  f8a0: v_mov_b32_e32 v55, 0
  f8a4: v_mov_b32_e32 v52, 0
  f8a8: v_mul_lo_u32 v54, v54, s28
  f8b0: v_add_nc_u32_e32 v53, v56, v53
  f8b4: v_mov_b32_e32 v58, v55
  f8b8: v_mov_b32_e32 v60, v55
  f8bc: v_mov_b32_e32 v62, v55
  f8c0: v_mov_b32_e32 v63, v55
  f8c4: v_mov_b32_e32 v59, v55
  f8c8: v_mov_b32_e32 v61, v55
  f8cc: v_add3_u32 v53, v53, v54, v47
  f8d4: v_mov_b32_e32 v64, v55
  f8d8: s_waitcnt lgkmcnt(0)
  f8dc: buffer_load_format_x v57, v53, s[12:15], 0 idxen
  f8e4: buffer_load_format_x v53, v53, s[8:11], 0 idxen
  f8ec: s_waitcnt vmcnt(1)
  f8f0: v_lshrrev_b32_e32 v54, 29, v57
  f8f4: v_bfe_u32 v56, v57, 29, 1
  f8fc: s_waitcnt vmcnt(0)
  f900: v_cmp_gt_f32_e64 s2, 1.0, v53
  f908: v_cmp_lt_f32_e64 s7, 0, v53
  f910: v_cmp_eq_u32_e32 vcc_lo, -1, v57
  f914: v_and_b32_e32 v54, 1, v54
  f918: v_cmp_eq_u32_e64 s6, 0, v56
  f920: v_and_b32_e32 v56, 0x1ffff, v57
  f928: v_cndmask_b32_e64 v53, 0, 1.0, s7
  f930: v_cmp_eq_u32_e64 s3, 1, v54
  f938: s_and_b32 s2, s6, s2
  f93c: v_cndmask_b32_e64 v54, 0, 1.0, s2
  f944: s_or_b32 s2, vcc_lo, s3
  f948: s_xor_b32 s2, s2, -1
  f94c: s_and_saveexec_b32 s6, s2
  f950: s_cbranch_execz 62                                   ; -> L_fa4c
  f954: s_load_dwordx4 s[16:19], s[4:5], 0x100
  f95c: s_load_dwordx4 s[20:23], s[4:5], 0x280
  f964: s_load_dwordx4 s[24:27], s[4:5], 0x220
  f96c: v_and_b32_e32 v55, 0x7f, v57
  f974: v_lshrrev_b32_e32 v52, 7, v56
  f978: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  f980: v_fma_f32 v57, v49, 4.0, 4.0
  f988: v_fma_f32 v58, v51, 4.0, 4.0
  f990: v_mul_u32_u24_e32 v55, 10, v55
  f994: v_mul_u32_u24_e32 v52, 10, v52
  f998: v_or_b32_e32 v55, 1, v55
  f99c: v_or_b32_e32 v52, 1, v52
  f9a0: v_cvt_f32_u32_e32 v55, v55
  f9a4: v_cvt_f32_u32_e32 v52, v52
  f9a8: s_waitcnt lgkmcnt(0)
  f9ac: s_buffer_load_dword s7, s[24:27], 8
  f9b4: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x6d4
  f9bc: v_add_f32_e32 v52, v58, v52
  f9c0: v_add_f32_e32 v55, v57, v55
  f9c4: buffer_load_dwordx2 v[57:58], v56, s[16:19], 0 idxen
  f9cc: v_nop
  f9d0: s_mov_b32 s19, 0
  f9d4: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  f9dc: s_mov_b32 s17, 0xc00000
  f9e4: s_movk_i32 s16, 0x92
  f9e8: s_waitcnt lgkmcnt(0)
  f9ec: v_mul_legacy_f32_e32 v55, s2, v55
  f9f0: v_mul_legacy_f32_e32 v52, s3, v52
  f9f4: s_mov_b32 s2, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  f9fc: image_sample_lz v[65:67], [v55,v52], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  fa08: v_mov_b32_e32 v52, v56
  fa0c: v_mov_b32_e32 v55, 1.0
  fa10: s_waitcnt vmcnt(1)
  fa14: v_fma_mix_f32 v59, v58, s2, 0 op_sel_hi:[1,0,0]
  fa1c: v_fma_mix_f32 v60, v57, s2, 0 op_sel_hi:[1,0,0]
  fa24: v_fma_mix_f32 v57, v57, s2, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  fa2c: v_mov_b32_e32 v58, v53
  fa30: v_mul_legacy_f32_e32 v59, s7, v59
  fa34: v_mul_legacy_f32_e32 v64, s7, v60
  fa38: v_mul_legacy_f32_e32 v61, s7, v57
  fa3c: s_waitcnt vmcnt(0)
  fa40: v_mul_legacy_f32_e32 v60, s7, v67
  fa44: v_mul_legacy_f32_e32 v62, s7, v66
  fa48: v_mul_legacy_f32_e32 v63, s7, v65
L_fa4c:
  fa4c: s_mov_b32 exec_lo, s6
  fa50: s_mov_b32 s33, exec_lo
  fa54: v_cmpx_gt_f32_e32 0x3c23d70a, v55                    ; 0x3c23d70a=0.01f
  fa5c: s_cbranch_execz 0x9a                                 ; -> L_fcc8
  fa60: v_fma_f32 v56, v49, 4.0, 4.0
  fa68: v_fma_f32 v57, v51, 4.0, 4.0
  fa70: s_mov_b32 s34, exec_lo
  fa74: s_mov_b32 s46, exec_lo
  fa78: s_mov_b32 s37, 0
  fa7c: s_branch 2                                           ; -> L_fa88
L_fa80:
  fa80: s_and_b32 exec_lo, s2, s46
  fa84: s_nop 0
L_fa88:
  fa88: s_lshr_b32 s7, s37, 2
  fa8c: s_bfe_u32 s8, s37, 0x10001
  fa94: s_and_b32 s6, s37, 1
  fa98: v_cmp_ne_u32_e32 vcc_lo, s7, v46
  fa9c: v_cmp_ne_u32_e64 s2, s8, v45
  faa4: v_cmp_ne_u32_e64 s3, s6, v44
  faac: s_or_b32 s2, vcc_lo, s2
  fab0: s_or_b32 s2, s3, s2
  fab4: s_and_saveexec_b32 s36, s2
  fab8: s_cbranch_execz 0x79                                 ; -> L_fca0
  fabc: s_nop 0
  fac0: v_add_nc_u32_e32 v52, s7, v41
  fac4: v_add_nc_u32_e32 v53, s8, v42
  fac8: v_add_nc_u32_e32 v54, s6, v43
  facc: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  fad4: s_load_dwordx4 s[12:15], s[4:5], 0x420
  fadc: v_med3_i32 v52, v52, 0, s31
  fae4: v_med3_i32 v53, v53, 0, s31
  faec: v_med3_i32 v54, v54, 0, s32
  faf4: v_mov_b32_e32 v55, 0
  faf8: v_mul_lo_u32 v52, s29, v52
  fb00: v_mul_lo_u32 v53, s29, v53
  fb08: v_mov_b32_e32 v64, v55
  fb0c: v_mov_b32_e32 v61, v55
  fb10: v_mov_b32_e32 v59, v55
  fb14: v_mov_b32_e32 v63, v55
  fb18: v_mov_b32_e32 v62, v55
  fb1c: v_mul_lo_u32 v52, v52, s28
  fb24: v_add_nc_u32_e32 v53, v53, v54
  fb28: v_mov_b32_e32 v60, v55
  fb2c: v_mov_b32_e32 v58, v55
  fb30: v_add3_u32 v52, v53, v52, v47
  fb38: s_waitcnt lgkmcnt(0)
  fb3c: buffer_load_format_x v66, v52, s[8:11], 0 idxen
  fb44: buffer_load_format_x v52, v52, s[12:15], 0 idxen
  fb4c: s_waitcnt vmcnt(1)
  fb50: v_lshrrev_b32_e32 v53, 29, v66
  fb54: v_bfe_u32 v54, v66, 29, 1
  fb5c: s_waitcnt vmcnt(0)
  fb60: v_cmp_gt_f32_e64 s6, 1.0, v52
  fb68: v_cmp_lt_f32_e64 s3, 0, v52
  fb70: v_cmp_eq_u32_e32 vcc_lo, -1, v66
  fb74: v_and_b32_e32 v53, 1, v53
  fb78: v_cmp_eq_u32_e64 s7, 0, v54
  fb80: v_mov_b32_e32 v52, 0
  fb84: v_and_b32_e32 v65, 0x1ffff, v66
  fb8c: v_cmp_eq_u32_e64 s2, 1, v53
  fb94: s_and_b32 s6, s7, s6
  fb98: v_cndmask_b32_e64 v53, 0, 1.0, s3
  fba0: v_cndmask_b32_e64 v54, 0, 1.0, s6
  fba8: s_or_b32 s2, vcc_lo, s2
  fbac: s_xor_b32 s2, s2, -1
  fbb0: s_and_saveexec_b32 s6, s2
  fbb4: s_cbranch_execz 58                                   ; -> L_fca0
  fbb8: s_load_dwordx4 s[16:19], s[4:5], 0x100
  fbc0: s_load_dwordx4 s[20:23], s[4:5], 0x280
  fbc8: s_load_dwordx4 s[24:27], s[4:5], 0x220
  fbd0: v_lshrrev_b32_e32 v52, 7, v65
  fbd4: v_and_b32_e32 v55, 0x7f, v66
  fbdc: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  fbe4: v_mul_u32_u24_e32 v52, 10, v52
  fbe8: v_mul_u32_u24_e32 v55, 10, v55
  fbec: v_or_b32_e32 v52, 1, v52
  fbf0: v_or_b32_e32 v55, 1, v55
  fbf4: v_cvt_f32_u32_e32 v52, v52
  fbf8: v_cvt_f32_u32_e32 v55, v55
  fbfc: s_waitcnt lgkmcnt(0)
  fc00: buffer_load_dwordx2 v[58:59], v65, s[16:19], 0 idxen
  fc08: v_nop
  fc0c: s_mov_b32 s19, 0
  fc10: s_buffer_load_dword s7, s[24:27], 8
  fc18: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x6d4
  fc20: v_add_f32_e32 v52, v57, v52
  fc24: v_add_f32_e32 v55, v56, v55
  fc28: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  fc30: s_mov_b32 s17, 0xc00000
  fc38: s_movk_i32 s16, 0x92
  fc3c: s_waitcnt lgkmcnt(0)
  fc40: v_mul_legacy_f32_e32 v55, s2, v55
  fc44: v_mul_legacy_f32_e32 v52, s3, v52
  fc48: s_mov_b32 s2, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  fc50: image_sample_lz v[66:68], [v55,v52], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  fc5c: v_mov_b32_e32 v52, v65
  fc60: v_mov_b32_e32 v55, 1.0
  fc64: s_waitcnt vmcnt(1)
  fc68: v_fma_mix_f32 v61, v58, s2, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  fc70: v_fma_mix_f32 v60, v58, s2, 0 op_sel_hi:[1,0,0]
  fc78: v_fma_mix_f32 v59, v59, s2, 0 op_sel_hi:[1,0,0]
  fc80: v_mov_b32_e32 v58, v53
  fc84: v_mul_legacy_f32_e32 v61, s7, v61
  fc88: v_mul_legacy_f32_e32 v64, s7, v60
  fc8c: v_mul_legacy_f32_e32 v59, s7, v59
  fc90: s_waitcnt vmcnt(0)
  fc94: v_mul_legacy_f32_e32 v60, s7, v68
  fc98: v_mul_legacy_f32_e32 v62, s7, v67
  fc9c: v_mul_legacy_f32_e32 v63, s7, v66
L_fca0:
  fca0: s_mov_b32 exec_lo, s36
  fca4: s_add_i32 s37, s37, 1
  fca8: v_cmp_le_f32_e32 vcc_lo, 0x3c23d70a, v55             ; 0x3c23d70a=0.01f
  fcb0: s_cmp_gt_u32 s37, 7
  fcb4: s_cselect_b32 s2, exec_lo, 0
  fcb8: s_or_b32 s2, vcc_lo, s2
  fcbc: s_and_saveexec_b32 s2, s2
  fcc0: s_andn2_b32 s46, s46, exec_lo
  fcc4: s_cbranch_scc1 -146                                  ; -> L_fa80
L_fcc8:
  fcc8: s_mov_b32 exec_lo, s33
  fccc: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v55             ; 0x3c23d70a=0.01f
  fcd4: v_cndmask_b32_e64 v47, 0, 1.0, vcc_lo
  fcdc: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v54             ; 0x3c23d70a=0.01f
  fce4: v_mul_legacy_f32_e32 v41, v64, v47
  fce8: v_mul_legacy_f32_e32 v42, v61, v47
  fcec: v_mul_legacy_f32_e32 v43, v59, v47
  fcf0: v_cndmask_b32_e64 v65, 0, 1.0, vcc_lo
  fcf8: v_mul_legacy_f32_e32 v54, v47, v63
  fcfc: v_mul_legacy_f32_e32 v55, v47, v62
  fd00: v_mul_legacy_f32_e32 v56, v47, v60
  fd04: v_mul_f32_e32 v41, 0x3d35914b, v41                   ; 0x3d35914b=0.04432802f
  fd0c: v_mul_legacy_f32_e32 v58, v65, v58
  fd10: v_mul_f32_e32 v42, 0x3d35914b, v42                   ; 0x3d35914b=0.04432802f
  fd18: v_mul_f32_e32 v43, 0x3d35914b, v43                   ; 0x3d35914b=0.04432802f
L_fd20:
  fd20: s_mov_b32 exec_lo, s30
  fd24: v_cmp_eq_f32_e32 vcc_lo, 0, v47
  fd28: s_mov_b32 s2, exec_lo
  fd2c: v_cndmask_b32_e32 v44, v58, v53, vcc_lo
  fd30: v_cmpx_eq_f32_e32 0, v65
  fd34: v_mov_b32_e32 v44, 0
  fd38: s_mov_b32 s3, exec_lo
  fd3c: v_cmpx_lt_f32_e32 1.0, v50
  fd40: v_add_f32_e32 v44, 0xbf733333, v50                   ; 0xbf733333=-0.95f
  fd48: v_mul_legacy_f32_e64 v44, 0x419ffffe, v44 clamp      ; 0x419ffffe=20f
  fd54: s_mov_b32 exec_lo, s2
  fd58: v_mov_b32_e32 v46, 0
  fd5c: s_and_b32 vcc_lo, exec_lo, s0
  fd60: v_mov_b32_e32 v47, v46
  fd64: v_mov_b32_e32 v45, v46
  fd68: s_cbranch_vccnz 0x1ec                                ; -> L_1051c
  fd6c: s_load_dwordx4 s[16:19], s[4:5], 0x280
  fd74: v_lshrrev_b32_e32 v45, 7, v52
  fd78: v_and_b32_e32 v47, 0x7f, v52
  fd80: s_load_dwordx8 s[8:15], s[4:5], 0x820
  fd88: v_fma_f32 v49, v49, 4.0, 4.0
  fd90: v_cmp_gt_f32_e32 vcc_lo, 1.0, v50
  fd94: v_lshlrev_b32_e32 v46, 1, v45
  fd98: v_lshl_add_u32 v45, v45, 3, v46
  fda0: v_mul_u32_u24_e32 v46, 10, v47
  fda4: v_fma_f32 v47, v51, 4.0, 4.0
  fdac: v_or_b32_e32 v45, 1, v45
  fdb0: v_or_b32_e32 v46, 1, v46
  fdb4: s_waitcnt lgkmcnt(0)
  fdb8: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x6d4
  fdc0: v_cvt_f32_u32_e32 v45, v45
  fdc4: v_cvt_f32_u32_e32 v46, v46
  fdc8: s_mov_b32 s19, 0
  fdcc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  fdd4: s_mov_b32 s17, 0xc00000
  fddc: v_add_f32_e32 v45, v47, v45
  fde0: v_add_f32_e32 v46, v49, v46
  fde4: s_movk_i32 s16, 0x92
  fde8: s_waitcnt lgkmcnt(0)
  fdec: v_mul_legacy_f32_e32 v46, s2, v46
  fdf0: v_mul_legacy_f32_e32 v47, s3, v45
  fdf4: s_mov_b32 s2, exec_lo
  fdf8: image_sample_lz v45, [v46,v47], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  fe04: v_mov_b32_e32 v46, 0
  fe08: v_mov_b32_e32 v47, v46
  fe0c: s_waitcnt vmcnt(0)
  fe10: v_add_f32_e32 v45, 0xc47a0000, v45                   ; 0xc47a0000=-1000f
  fe18: v_mul_legacy_f32_e64 v45, 0x3a83126f, v45 clamp      ; 0x3a83126f=0.001f
  fe24: v_cndmask_b32_e32 v49, 1.0, v45, vcc_lo
  fe28: v_mov_b32_e32 v45, v46
  fe2c: v_cmpx_gt_f32_e32 1.0, v49
  fe30: v_sub_f32_e32 v46, 1.0, v49
  fe34: v_mul_legacy_f32_e32 v45, v46, v54
  fe38: v_mul_legacy_f32_e32 v47, v46, v55
  fe3c: v_mul_legacy_f32_e32 v46, v46, v56
  fe40: s_mov_b32 exec_lo, s2
  fe44: s_mov_b32 s36, exec_lo
  fe48: v_cmpx_lt_f32_e32 0, v49
  fe4c: s_cbranch_execz 0x1a6                                ; -> L_104e8
  fe50: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  fe58: s_waitcnt lgkmcnt(0)
  fe5c: s_buffer_load_dword s37, s[8:11], 0x918
  fe64: s_buffer_load_dwordx4 s[24:27], s[8:11], 0x3e0
  fe6c: s_waitcnt lgkmcnt(0)
  fe70: s_mov_b32 s25, exec_lo
  fe74: v_add_f32_e32 v50, s37, v16
  fe78: v_mul_legacy_f32_e32 v50, v50, v50
  fe7c: v_cmpx_gt_f32_e32 0, v48
  fe80: s_cbranch_execz 94                                   ; -> L_fffc
  fe84: s_load_dwordx4 s[32:35], s[4:5], 0x2e0
  fe8c: s_load_dwordx8 s[8:15], s[4:5], 0x520
  fe94: s_load_dwordx4 s[16:19], s[4:5], 0x220
  fe9c: s_load_dwordx4 s[20:23], s[4:5], 0x280
  fea4: v_rcp_f32_e64 v52, -v48
  feac: v_max_f32_e32 v51, 0, v16
  feb0: s_movk_i32 s28, 0x92
  feb4: s_mov_b32 s29, 0xc00000
  febc: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  fec4: s_mov_b32 s31, 0
  fec8: v_mul_legacy_f32_e32 v51, v51, v52
  fecc: v_fma_f32 v52, v51, v14, v29
  fed4: s_waitcnt lgkmcnt(0)
  fed8: s_buffer_load_dwordx2 s[2:3], s[32:35], 0x6ec
  fee0: s_buffer_load_dwordx2 s[6:7], s[32:35], 0x6e0
  fee8: v_fma_f32 v51, v51, v13, v28
  fef0: s_waitcnt lgkmcnt(0)
  fef4: v_mov_b32_e32 v53, s3
  fef8: v_fma_f32 v52, s6, v52, s2
  ff00: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x258
  ff08: v_fmac_f32_e32 v53, s7, v51
  ff0c: image_sample_lz v[51:53], [v52,v53], s[8:15], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  ff18: s_waitcnt lgkmcnt(0)
  ff1c: v_subrev_f32_e32 v54, s3, v28
  ff20: v_subrev_f32_e32 v55, s2, v29
  ff24: s_buffer_load_dword s3, s[16:19], 8
  ff2c: s_mov_b32 s2, exec_lo
  ff30: v_fmac_f32_e32 v50, v54, v54
  ff34: v_fmac_f32_e32 v50, v55, v55
  ff38: v_sqrt_f32_e32 v50, v50
  ff3c: v_subrev_f32_e32 v50, s37, v50
  ff40: v_subrev_f32_e32 v50, s24, v50
  ff44: v_mul_legacy_f32_e64 v54, v50, s26 clamp
  ff4c: s_waitcnt vmcnt(0), lgkmcnt(0)
  ff50: v_mul_legacy_f32_e32 v50, s3, v51
  ff54: v_mul_legacy_f32_e32 v51, s3, v52
  ff58: v_mul_legacy_f32_e32 v52, s3, v53
  ff5c: v_cmpx_lt_f32_e32 0, v54
  ff60: s_cbranch_execz 37                                   ; -> L_fff8
  ff64: v_cubema_f32 v53, v14, v13, v48
  ff6c: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  ff74: s_load_dwordx8 s[16:23], s[4:5], 0xa40
  ff7c: v_cubetc_f32 v54, v14, v13, v48
  ff84: v_cubesc_f32 v55, v14, v13, v48
  ff8c: v_rcp_f32_e64 v53, |v53|
  ff94: v_mov_b32_e32 v56, 0x3fc00000                        ; 0x3fc00000=1.5f
  ff9c: v_cubeid_f32 v48, v14, v13, v48
  ffa4: v_mad_f32 v57, v55, v53, v56
  ffac: v_mac_f32_e32 v56, v54, v53
  ffb0: s_waitcnt lgkmcnt(0)
  ffb4: image_sample_lz v[53:55], [v57,v56,v48], s[8:15], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  ffc0: image_sample_lz v[56:58], [v57,v56,v48], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  ffcc: s_waitcnt vmcnt(1)
  ffd0: v_mul_legacy_f32_e32 v48, s3, v53
  ffd4: v_mul_legacy_f32_e32 v53, s3, v54
  ffd8: v_mul_legacy_f32_e32 v54, s3, v55
  ffdc: s_waitcnt vmcnt(0)
  ffe0: v_fmac_f32_e32 v48, v56, v50
  ffe4: v_fmac_f32_e32 v53, v57, v51
  ffe8: v_fmac_f32_e32 v54, v58, v52
  ffec: v_mov_b32_e32 v50, v48
  fff0: v_mov_b32_e32 v51, v53
  fff4: v_mov_b32_e32 v52, v54
L_fff8:
  fff8: s_mov_b32 exec_lo, s2
L_fffc:
  fffc: s_andn2_b32 exec_lo, s25, exec_lo
  10000: s_cbranch_execz 0x135                                ; -> L_104d8
  10004: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1000c: s_waitcnt lgkmcnt(0)
  10010: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x258
  10018: s_waitcnt lgkmcnt(0)
  1001c: v_subrev_f32_e32 v51, s3, v28
  10020: v_subrev_f32_e32 v52, s2, v29
  10024: s_mov_b32 s2, exec_lo
  10028: v_fmac_f32_e32 v50, v51, v51
  1002c: v_mul_legacy_f32_e32 v51, v37, v37
  10030: v_fmac_f32_e32 v50, v52, v52
  10034: v_fmac_f32_e32 v51, v36, v36
  10038: v_sqrt_f32_e32 v50, v50
  1003c: v_fmac_f32_e32 v51, v38, v38
  10040: v_subrev_f32_e32 v50, s37, v50
  10044: v_subrev_f32_e32 v52, s24, v50
  10048: v_sqrt_f32_e32 v50, v51
  1004c: v_mov_b32_e32 v51, 0
  10050: v_mul_legacy_f32_e64 v52, v52, s26 clamp
  10058: v_cmpx_ge_f32_e32 0, v52
  1005c: v_add_f32_e32 v51, 0xc2c80000, v50                   ; 0xc2c80000=-100f
  10064: v_mul_legacy_f32_e64 v51, 0x3ca3d70a, v51 clamp      ; 0x3ca3d70a=0.02f
  10070: s_mov_b32 exec_lo, s2
  10074: v_mov_b32_e32 v52, 0
  10078: s_mov_b32 s24, exec_lo
  1007c: v_mov_b32_e32 v53, v52
  10080: v_mov_b32_e32 v54, v52
  10084: v_cmpx_lt_f32_e32 0, v51
  10088: s_cbranch_execz 0xc2                                 ; -> L_10394
  1008c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  10094: v_mov_b32_e32 v52, 0
  10098: v_mov_b32_e32 v55, v52
  1009c: v_mov_b32_e32 v54, v52
  100a0: s_waitcnt lgkmcnt(0)
  100a4: s_buffer_load_dwordx2 s[6:7], s[8:11], 0xadc
  100ac: s_waitcnt lgkmcnt(0)
  100b0: v_cvt_f32_u32_e32 v53, s6
  100b4: v_rcp_iflag_f32_e32 v56, v53
  100b8: v_fma_f32 v56, v56, 0.5, 1.0
  100c0: v_mul_legacy_f32_e32 v56, s7, v56
  100c4: v_cmp_gt_f32_e64 s2, |v36|, v56
  100cc: v_cmp_gt_f32_e64 s3, |v37|, v56
  100d4: s_or_b32 s2, s2, s3
  100d8: s_xor_b32 s2, s2, -1
  100dc: s_and_saveexec_b32 s26, s2
  100e0: s_cbranch_execz 0xa8                                 ; -> L_10384
  100e4: v_rcp_f32_e32 v52, v53
  100e8: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  100f0: s_sub_i32 s3, 0, s6
  100f4: v_add_f32_e64 v60, |v14|, v48
  100fc: v_add_f32_e64 v61, v13, v14 div:2
  10104: v_rcp_f32_e32 v54, s7
  10108: s_mov_b32 s23, 0
  1010c: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  10114: v_add_f32_e64 v60, v60, |v13|
  1011c: s_mov_b32 s21, 0xc00000
  10124: v_mul_legacy_f32_e32 v52, 0x4f7ffffe, v52
  1012c: s_movk_i32 s20, 0x92
  10130: v_cvt_u32_f32_e32 v52, v52
  10134: v_fma_f32 v55, v29, v54, 1.0
  1013c: v_fma_f32 v54, v28, v54, 1.0
  10144: v_readfirstlane_b32 s2, v52
  10148: v_fma_f32 v65, v53, v55, -0.5
  10150: v_fma_f32 v64, v53, v54, -0.5
  10158: s_mul_i32 s3, s3, s2
  1015c: v_cvt_i32_f32_e32 v52, v65
  10160: v_cvt_i32_f32_e32 v53, v64
  10164: s_mul_hi_u32 s3, s2, s3
  10168: v_fract_f32_e32 v65, v65
  1016c: s_add_i32 s2, s2, s3
  10170: v_add_nc_u32_e32 v56, 1, v52
  10174: v_mul_hi_u32 v54, v53, s2
  1017c: v_mul_hi_u32 v55, v52, s2
  10184: v_add_nc_u32_e32 v58, 1, v53
  10188: s_waitcnt lgkmcnt(0)
  1018c: s_buffer_load_dword s3, s[8:11], 0xb10
  10194: v_mul_hi_u32 v57, v56, s2
  1019c: s_load_dwordx4 s[16:19], s[4:5], 0x220
  101a4: s_load_dwordx8 s[8:15], s[4:5], 0x880
  101ac: v_mul_hi_u32 v59, v58, s2
  101b4: v_mul_lo_u32 v54, v54, s6
  101bc: v_mul_lo_u32 v55, v55, s6
  101c4: v_fract_f32_e32 v64, v64
  101c8: v_sub_f32_e32 v67, 1.0, v65
  101cc: v_mul_lo_u32 v57, v57, s6
  101d4: v_sub_f32_e32 v66, 1.0, v64
  101d8: v_sub_nc_u32_e32 v53, v53, v54
  101dc: v_sub_nc_u32_e32 v52, v52, v55
  101e0: v_mul_lo_u32 v54, v59, s6
  101e8: v_rcp_f32_e32 v55, v60
  101ec: v_sub_nc_u32_e32 v56, v56, v57
  101f0: v_subrev_nc_u32_e32 v59, s6, v53
  101f4: v_cmp_le_u32_e32 vcc_lo, s6, v53
  101f8: v_subrev_nc_u32_e32 v57, s6, v52
  101fc: v_cmp_le_u32_e64 s2, s6, v52
  10204: v_sub_f32_e64 v60, v14, v13 div:2
  1020c: v_sub_nc_u32_e32 v54, v58, v54
  10210: v_cndmask_b32_e32 v53, v53, v59, vcc_lo
  10214: v_cmp_le_u32_e32 vcc_lo, s6, v56
  10218: v_cndmask_b32_e64 v52, v52, v57, s2
  10220: v_subrev_nc_u32_e32 v57, s6, v56
  10224: v_fma_f32 v58, v61, v55, 0.5
  1022c: s_waitcnt lgkmcnt(0)
  10230: v_cvt_f32_u32_e32 v59, s3
  10234: v_fma_f32 v55, v60, v55, 0.5
  1023c: s_mul_i32 s7, s3, s6
  10240: v_cndmask_b32_e32 v56, v56, v57, vcc_lo
  10244: v_subrev_nc_u32_e32 v57, s6, v54
  10248: v_cmp_le_u32_e64 s2, s6, v54
  10250: v_subrev_nc_u32_e32 v60, s6, v53
  10254: v_cmp_le_u32_e64 s3, s6, v53
  1025c: v_subrev_nc_u32_e32 v61, s6, v52
  10260: v_cmp_le_u32_e32 vcc_lo, s6, v52
  10264: v_cndmask_b32_e64 v54, v54, v57, s2
  1026c: v_mul_legacy_f32_e32 v55, v55, v59
  10270: v_cndmask_b32_e64 v53, v53, v60, s3
  10278: v_add_f32_e32 v63, -0.5, v59
  1027c: v_cndmask_b32_e32 v52, v52, v61, vcc_lo
  10280: v_mul_legacy_f32_e32 v58, v58, v59
  10284: v_cvt_f32_u32_e32 v62, s7
  10288: v_subrev_nc_u32_e32 v57, s6, v56
  1028c: v_cmp_le_u32_e32 vcc_lo, s6, v56
  10290: v_med3_f32 v60, v55, 0.5, v63
  10298: v_cvt_f32_i32_e32 v53, v53
  1029c: v_med3_f32 v58, v58, 0.5, v63
  102a4: v_cvt_f32_i32_e32 v52, v52
  102a8: v_cndmask_b32_e32 v55, v56, v57, vcc_lo
  102ac: v_rcp_iflag_f32_e32 v61, v62
  102b0: v_subrev_nc_u32_e32 v56, s6, v54
  102b4: v_cmp_le_u32_e32 vcc_lo, s6, v54
  102b8: v_fma_f32 v52, v59, v52, v58
  102c0: v_cvt_f32_i32_e32 v55, v55
  102c4: v_fma_f32 v53, v59, v53, v60
  102cc: v_mul_legacy_f32_e32 v68, v66, v67
  102d0: v_cndmask_b32_e32 v54, v54, v56, vcc_lo
  102d4: s_buffer_load_dword s2, s[16:19], 8
  102dc: v_fmac_f32_e32 v58, v59, v55
  102e0: v_mul_legacy_f32_e32 v62, v52, v61
  102e4: v_mul_legacy_f32_e32 v55, v53, v61
  102e8: v_cvt_f32_i32_e32 v54, v54
  102ec: v_mul_legacy_f32_e32 v66, v66, v65
  102f0: v_mul_legacy_f32_e32 v63, v58, v61
  102f4: v_fmac_f32_e32 v60, v59, v54
  102f8: image_sample_lz v[52:54], [v62,v55], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  10304: image_sample_lz v[55:57], [v63,v55], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  10310: v_mul_legacy_f32_e32 v61, v60, v61
  10314: image_sample_lz v[58:60], [v62,v61], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  10320: image_sample_lz v[61:63], [v63,v61], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1032c: s_waitcnt vmcnt(3)
  10330: v_mul_legacy_f32_e32 v54, v54, v68
  10334: v_mul_legacy_f32_e32 v53, v53, v68
  10338: v_mul_legacy_f32_e32 v68, v52, v68
  1033c: v_mul_legacy_f32_e32 v52, v67, v64
  10340: s_waitcnt vmcnt(2)
  10344: v_fmac_f32_e32 v54, v57, v66
  10348: v_fmac_f32_e32 v53, v56, v66
  1034c: v_fmac_f32_e32 v68, v55, v66
  10350: v_mul_legacy_f32_e32 v55, v64, v65
  10354: s_waitcnt vmcnt(1)
  10358: v_fmac_f32_e32 v54, v60, v52
  1035c: v_fmac_f32_e32 v53, v59, v52
  10360: v_fmac_f32_e32 v68, v58, v52
  10364: s_waitcnt vmcnt(0)
  10368: v_fmac_f32_e32 v54, v63, v55
  1036c: v_fmac_f32_e32 v53, v62, v55
  10370: v_fmac_f32_e32 v68, v61, v55
  10374: s_waitcnt lgkmcnt(0)
  10378: v_mul_legacy_f32_e32 v52, s2, v54
  1037c: v_mul_legacy_f32_e32 v55, s2, v53
  10380: v_mul_legacy_f32_e32 v54, s2, v68
L_10384:
  10384: s_mov_b32 exec_lo, s26
  10388: v_mul_legacy_f32_e32 v54, v54, v51
  1038c: v_mul_legacy_f32_e32 v53, v55, v51
  10390: v_mul_legacy_f32_e32 v52, v52, v51
L_10394:
  10394: s_mov_b32 exec_lo, s24
  10398: v_cmp_eq_f32_e32 vcc_lo, 0, v54
  1039c: v_cmp_eq_f32_e64 s2, 0, v53
  103a4: v_cmp_eq_f32_e64 s3, 0, v52
  103ac: s_and_b32 s2, vcc_lo, s2
  103b0: s_and_b32 s2, s2, s3
  103b4: v_cndmask_b32_e64 v51, v51, 0, s2
  103bc: s_mov_b32 s2, exec_lo
  103c0: v_cmpx_gt_f32_e32 1.0, v51
  103c4: s_cbranch_execz 40                                   ; -> L_10468
  103c8: v_cubema_f32 v55, v14, v13, v48
  103d0: s_load_dwordx4 s[16:19], s[4:5], 0x220
  103d8: s_load_dwordx8 s[8:15], s[4:5], 0xb40
  103e0: v_cubetc_f32 v56, v14, v13, v48
  103e8: v_cubesc_f32 v58, v14, v13, v48
  103f0: v_rcp_f32_e64 v55, |v55|
  103f8: v_mov_b32_e32 v57, 0x3fc00000                        ; 0x3fc00000=1.5f
  10400: v_cubeid_f32 v48, v14, v13, v48
  10408: s_mov_b32 s23, 0
  1040c: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  10414: s_mov_b32 s21, 0xc00000
  1041c: s_movk_i32 s20, 0x92
  10420: v_mad_f32 v58, v58, v55, v57
  10428: v_mac_f32_e32 v57, v56, v55
  1042c: s_waitcnt lgkmcnt(0)
  10430: s_buffer_load_dword s3, s[16:19], 8
  10438: image_sample_lz v[55:57], [v58,v57,v48], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  10444: v_sub_f32_e32 v48, 1.0, v51
  10448: s_waitcnt vmcnt(0)
  1044c: v_mul_legacy_f32_e32 v51, v55, v48
  10450: v_mul_legacy_f32_e32 v55, v56, v48
  10454: v_mul_legacy_f32_e32 v48, v57, v48
  10458: s_waitcnt lgkmcnt(0)
  1045c: v_fmac_f32_e32 v54, s3, v51
  10460: v_fmac_f32_e32 v53, s3, v55
  10464: v_fmac_f32_e32 v52, s3, v48
L_10468:
  10468: s_mov_b32 exec_lo, s2
  1046c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  10474: s_waitcnt lgkmcnt(0)
  10478: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x71c
  10480: s_buffer_load_dword s6, s[8:11], 0x728
  10488: s_waitcnt lgkmcnt(0)
  1048c: v_rcp_f32_e32 v48, s3
  10490: v_and_b32_e32 v51, 0x7fffffff, v48
  10498: v_cmp_class_f32_e64 vcc_lo, v48, 0x204
  104a4: v_cndmask_b32_e32 v48, v48, v51, vcc_lo
  104a8: v_sub_f32_e64 v51, 1.0, s2
  104b0: v_mul_legacy_f32_e64 v48, v48, v50 clamp
  104b8: v_fma_f32 v48, v48, v51, s2
  104c0: v_mul_legacy_f32_e32 v50, v48, v54
  104c4: v_mul_legacy_f32_e32 v51, v48, v53
  104c8: v_mul_legacy_f32_e32 v48, v48, v52
  104cc: v_mul_legacy_f32_e32 v50, s6, v50
  104d0: v_mul_legacy_f32_e32 v51, s6, v51
  104d4: v_mul_legacy_f32_e32 v52, s6, v48
L_104d8:
  104d8: s_mov_b32 exec_lo, s25
  104dc: v_fmac_f32_e32 v45, v50, v49
  104e0: v_fmac_f32_e32 v47, v51, v49
  104e4: v_fmac_f32_e32 v46, v52, v49
L_104e8:
  104e8: s_mov_b32 exec_lo, s36
  104ec: v_mul_legacy_f32_e32 v48, v37, v37
  104f0: v_fmac_f32_e32 v48, v36, v36
  104f4: v_fmac_f32_e32 v48, v38, v38
  104f8: v_sqrt_f32_e32 v48, v48
  104fc: v_add_f32_e32 v48, 0xc1a00000, v48                   ; 0xc1a00000=-20f
  10504: v_mul_legacy_f32_e64 v48, 0x3d4ccccd, v48 clamp      ; 0x3d4ccccd=0.05f
  10510: v_mul_legacy_f32_e32 v45, v48, v45
  10514: v_mul_legacy_f32_e32 v47, v48, v47
  10518: v_mul_legacy_f32_e32 v46, v48, v46
L_1051c:
  1051c: v_mov_b32_e32 v48, 0
  10520: s_andn2_b32 vcc_lo, exec_lo, s0
  10524: v_mov_b32_e32 v49, v48
  10528: v_mov_b32_e32 v50, v48
  1052c: s_cbranch_vccnz 0x3bc                                ; -> L_11420
  10530: s_load_dwordx4 s[12:15], s[4:5], 0x280
  10538: s_waitcnt lgkmcnt(0)
  1053c: s_buffer_load_dwordx4 s[8:11], s[12:15], 0x6dc
  10544: s_buffer_load_dword s2, s[12:15], 0x6f8
  1054c: s_buffer_load_dword s3, s[12:15], 0x700
  10554: s_waitcnt lgkmcnt(0)
  10558: v_subrev_f32_e32 v50, s8, v36
  1055c: v_subrev_f32_e32 v49, s9, v37
  10560: v_subrev_f32_e32 v48, s10, v38
  10564: v_mul_legacy_f32_e64 v54, 0x3d000000, s2             ; 0x3d000000=0.03125f
  10570: s_mov_b32 s2, exec_lo
  10574: v_and_b32_e32 v51, 0x7fffffff, v50
  1057c: v_and_b32_e32 v52, 0x7fffffff, v49
  10584: v_and_b32_e32 v53, 0x7fffffff, v48
  1058c: v_max3_f32 v51, v51, v52, v53
  10594: v_mul_legacy_f32_e32 v52, v37, v37
  10598: v_mul_legacy_f32_e32 v51, s3, v51
  1059c: v_fmac_f32_e32 v52, v36, v36
  105a0: v_log_f32_e32 v51, v51
  105a4: v_fmac_f32_e32 v52, v38, v38
  105a8: v_sqrt_f32_e32 v55, v52
  105ac: v_cvt_u32_f32_e32 v51, v51
  105b0: v_lshlrev_b32_e64 v53, v51, 1
  105b8: v_cvt_f32_u32_e32 v53, v53
  105bc: v_mul_legacy_f32_e32 v52, v54, v53
  105c0: v_mov_b32_e32 v53, -1
  105c4: v_cmpx_gt_u32_e32 6, v51
  105c8: s_cbranch_execz 32                                   ; -> L_1064c
  105cc: s_load_dwordx4 s[8:11], s[4:5], 0x280
  105d4: v_rcp_f32_e32 v52, v52
  105d8: v_mul_legacy_f32_e32 v50, v50, v52
  105dc: v_mul_legacy_f32_e32 v49, v49, v52
  105e0: v_mul_legacy_f32_e32 v48, v48, v52
  105e4: v_fma_f32 v50, v50, 0.5, 0.5
  105ec: v_fma_f32 v49, v49, 0.5, 0.5
  105f4: v_fma_f32 v48, v48, 0.5, 0.5
  105fc: s_waitcnt lgkmcnt(0)
  10600: s_buffer_load_dword s3, s[8:11], 0x6ec
  10608: s_waitcnt lgkmcnt(0)
  1060c: v_cvt_f32_i32_e32 v53, s3
  10610: v_mul_lo_u32 v51, s3, v51
  10618: v_mul_legacy_f32_e32 v50, v53, v50
  1061c: v_mul_legacy_f32_e32 v49, v53, v49
  10620: v_mul_legacy_f32_e32 v48, v53, v48
  10624: v_cvt_u32_f32_e32 v50, v50
  10628: v_cvt_u32_f32_e32 v49, v49
  1062c: v_cvt_u32_f32_e32 v48, v48
  10630: v_add_nc_u32_e32 v50, v51, v50
  10634: v_mul_lo_u32 v50, v50, s3
  1063c: v_add_nc_u32_e32 v49, v50, v49
  10640: v_mul_lo_u32 v49, v49, s3
  10648: v_add_nc_u32_e32 v53, v49, v48
L_1064c:
  1064c: s_mov_b32 exec_lo, s2
  10650: v_cmp_ne_u32_e32 vcc_lo, -1, v53
  10654: v_lshlrev_b32_e32 v48, 3, v53
  10658: v_mov_b32_e32 v52, 0
  1065c: v_mov_b32_e32 v49, -1
  10660: v_cndmask_b32_e32 v51, -1, v48, vcc_lo
  10664: v_mov_b32_e32 v53, v52
  10668: s_and_saveexec_b32 s2, vcc_lo
  1066c: s_cbranch_execz 15                                   ; -> L_106ac
  10670: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  10678: s_waitcnt lgkmcnt(0)
  1067c: buffer_load_format_x v48, v51, s[8:11], 0 idxen
  10684: s_waitcnt vmcnt(0)
  10688: v_and_b32_e32 v49, 0xffffff7f, v48
  10690: v_and_b32_e32 v53, 0xff, v48
  10698: v_and_b32_e32 v52, 0xffffff00, v48
  106a0: v_cmp_eq_u32_e32 vcc_lo, 0, v49
  106a4: v_cndmask_b32_e64 v49, 0, -1, vcc_lo
L_106ac:
  106ac: s_mov_b32 exec_lo, s2
  106b0: v_mov_b32_e32 v48, 0
  106b4: v_cmp_eq_u32_e32 vcc_lo, -1, v49
  106b8: v_mov_b32_e32 v49, v48
  106bc: v_mov_b32_e32 v50, v48
  106c0: s_xor_b32 s2, vcc_lo, -1
  106c4: s_and_saveexec_b32 s44, s2
  106c8: s_cbranch_execz 0x354                                ; -> L_1141c
  106cc: v_mov_b32_e32 v48, 0
  106d0: v_mul_legacy_f32_e32 v54, 0x36a7c5ac, v55            ; 0x36a7c5ac=5e-06f
  106d8: v_mul_legacy_f32_e32 v55, 0x3ccccccd, v55            ; 0x3ccccccd=0.025f
  106e0: s_mov_b32 s62, 0
  106e4: v_mov_b32_e32 v49, v48
  106e8: v_mov_b32_e32 v50, v48
  106ec: s_nop 0
L_106f0:
  106f0: v_mov_b32_e32 v56, v52
  106f4: s_cmp_eq_u32 s62, 0
  106f8: s_cbranch_scc1 17                                    ; -> L_10740
  106fc: s_nop 0
  10700: s_add_i32 s2, s62, -1
  10704: v_mov_b32_e32 v56, 0
  10708: s_and_b32 s2, s2, 31
  1070c: s_lshl_b32 s2, 1, s2
  10710: v_and_b32_e32 v57, s2, v53
  10714: s_mov_b32 s2, exec_lo
  10718: v_cmpx_ne_u32_e32 0, v57
  1071c: s_cbranch_execz 6                                    ; -> L_10738
  10720: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  10728: v_add_nc_u32_e32 v56, s62, v51
  1072c: s_waitcnt lgkmcnt(0)
  10730: buffer_load_format_x v56, v56, s[8:11], 0 idxen
L_10738:
  10738: s_mov_b32 exec_lo, s2
  1073c: s_nop 0
L_10740:
  10740: s_or_saveexec_b32 s2, -1
  10744: s_and_b32 s3, s88, s2
  10748: s_waitcnt vmcnt(0)
  1074c: v_cndmask_b32_e64 v2, 0, v56, s3
  10754: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  1075c: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  10764: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  1076c: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  10774: v_permlanex16_b32 v3, v2, 0, 0
  1077c: v_or_b32_e32 v2, v3, v2
  10780: v_readlane_b32 s3, v2, 0
  10788: s_mov_b32 exec_lo, s2
  1078c: s_cmp_eq_u32 s3, 0
  10790: s_cbranch_scc1 0x31f                                 ; -> L_11410
  10794: s_nop 0
  10798: v_mov_b32_e32 v57, s3
  1079c: s_lshl_b32 s45, s62, 5
  107a0: s_add_i32 s45, s45, -8
  107a4: s_branch 2                                           ; -> L_107b0
L_107a8:
  107a8: v_mov_b32_e32 v57, s2
  107ac: s_nop 0
L_107b0:
  107b0: v_readfirstlane_b32 s46, v57
  107b4: s_mov_b32 s56, exec_lo
  107b8: s_ff1_i32_b32 s2, s46
  107bc: s_and_b32 s3, s2, 31
  107c0: s_lshl_b32 s47, 1, s3
  107c4: v_and_b32_e32 v57, s47, v56
  107c8: v_cmpx_ne_u32_e32 0, v57
  107cc: s_cbranch_execz 0x30c                                ; -> L_11400
  107d0: s_load_dwordx4 s[16:19], s[4:5], 0x320
  107d8: s_add_i32 s2, s45, s2
  107dc: s_lshl_b32 s57, s2, 9
  107e0: s_waitcnt lgkmcnt(0)
  107e4: s_buffer_load_dwordx8 s[8:15], s[16:19], s57
  107ec: s_waitcnt lgkmcnt(0)
  107f0: s_or_b32 s15, s57, 32
  107f4: s_buffer_load_dwordx4 s[20:23], s[16:19], s15
  107fc: s_or_b32 s15, s57, 56
  10800: s_buffer_load_dwordx2 s[2:3], s[16:19], s15
  10808: v_fma_mix_f32 v57, s13, s13, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  10810: v_sub_f32_e32 v64, s9, v37
  10814: v_sub_f32_e32 v63, s8, v36
  10818: s_waitcnt lgkmcnt(0)
  1081c: v_fma_mix_f32 v58, s20, s20, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  10824: v_sub_f32_e32 v60, s10, v38
  10828: v_fma_mix_f32 v57, s13, s13, v57 op_sel_hi:[1,1,0]
  10830: v_mul_legacy_f32_e32 v61, v64, v64
  10834: s_lshr_b32 s58, s23, 16
  10838: v_fma_mix_f32 v58, s20, s20, v58 op_sel_hi:[1,1,0]
  10840: v_cvt_f32_f16_e32 v70, s23
  10844: v_fma_mix_f32 v57, s14, s14, v57 op_sel_hi:[1,1,0]
  1084c: v_fmac_f32_e32 v61, v63, v63
  10850: v_cvt_f32_f16_e32 v68, s58
  10854: v_fma_mix_f32 v58, s21, s21, v58 op_sel_hi:[1,1,0]
  1085c: s_and_b32 s6, s14, 0x20000
  10864: v_rsq_f32_e32 v57, v57
  10868: v_fmac_f32_e32 v61, v60, v60
  1086c: s_cmp_lg_u32 s6, 0
  10870: v_rsq_f32_e32 v58, v58
  10874: v_rsq_f32_e32 v59, v61
  10878: v_fma_mix_f32 v71, v57, s13, 0 op_sel_hi:[0,1,0]
  10880: v_fma_mix_f32 v72, v57, s13, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  10888: v_fma_mix_f32 v69, v57, s14, 0 op_sel_hi:[0,1,0]
  10890: v_fma_mix_f32 v67, v58, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  10898: v_fma_mix_f32 v66, v58, s20, 0 op_sel_hi:[0,1,0]
  108a0: v_fma_mix_f32 v65, v58, s21, 0 op_sel_hi:[0,1,0]
  108a8: v_mul_legacy_f32_e32 v57, v67, v69
  108ac: v_mul_legacy_f32_e32 v76, v66, v72
  108b0: v_mul_legacy_f32_e32 v58, v65, v71
  108b4: v_mul_legacy_f32_e32 v74, v59, v63
  108b8: v_mul_legacy_f32_e32 v75, v59, v64
  108bc: v_mul_legacy_f32_e32 v73, v59, v60
  108c0: v_fma_f32 v59, v65, v72, -v57
  108c8: v_fma_f32 v62, v66, v69, -v58
  108d0: v_fma_f32 v58, v67, v71, -v76
  108d8: v_mov_b32_e32 v57, 0
  108dc: s_cbranch_scc1 0x8e                                  ; -> L_10b18
  108e0: s_add_u32 s6, s57, 24
  108e4: s_buffer_load_dword s7, s[16:19], s6
  108ec: s_waitcnt lgkmcnt(0)
  108f0: s_lshr_b32 s6, s7, 20
  108f4: s_and_b32 s6, 1, s6
  108f8: s_cmp_eq_u32 s6, 1
  108fc: s_cselect_b32 s6, 0, 1.0
  10900: s_and_b32 s7, s7, 0x1000000
  10908: v_mov_b32_e32 v57, s6
  1090c: s_cmp_eq_u32 s7, 0
  10910: s_cbranch_scc1 0x71                                  ; -> L_10ad8
  10914: s_nop 0
  10918: v_mov_b32_e32 v57, 1.0
  1091c: s_lshr_b32 s7, s3, 24
  10920: s_cmp_eq_u32 s7, 0
  10924: s_cbranch_scc1 96                                    ; -> L_10aa8
  10928: s_load_dwordx4 s[8:11], s[4:5], 0x320
  10930: s_add_i32 s12, s57, 0xa0
  10938: s_cmp_eq_u32 s7, 1
  1093c: s_waitcnt lgkmcnt(0)
  10940: s_buffer_load_dwordx4 s[8:11], s[8:11], s12
  10948: s_waitcnt lgkmcnt(0)
  1094c: v_mul_legacy_f32_e64 v57, -v64, s9
  10954: v_fmac_f32_e64 v57, -v63, s8
  1095c: v_fmac_f32_e64 v57, -v60, s10
  10964: v_add_f32_e64 v57, v57, s11 clamp
  1096c: v_mul_legacy_f32_e32 v57, v57, v57
  10970: s_cbranch_scc1 77                                    ; -> L_10aa8
  10974: s_nop 0
  10978: s_load_dwordx4 s[40:43], s[4:5], 0x320
  10980: s_or_b32 s14, s57, 0xc0
  10988: s_or_b32 s12, s57, 0xe0
  10990: s_or_b32 s20, s57, 0x100
  10998: s_or_b32 s21, s57, 0x120
  109a0: s_or_b32 s32, s57, 0x140
  109a8: s_or_b32 s36, s57, 0x160
  109b0: s_or_b32 s63, s57, 0x180
  109b8: s_waitcnt lgkmcnt(0)
  109bc: s_buffer_load_dwordx4 s[8:11], s[40:43], s14
  109c4: s_buffer_load_dwordx4 s[12:15], s[40:43], s12
  109cc: s_buffer_load_dwordx4 s[24:27], s[40:43], s20
  109d4: s_buffer_load_dwordx4 s[28:31], s[40:43], s21
  109dc: s_buffer_load_dwordx4 s[32:35], s[40:43], s32
  109e4: s_buffer_load_dwordx4 s[36:39], s[40:43], s36
  109ec: s_buffer_load_dwordx4 s[40:43], s[40:43], s63
  109f4: s_mov_b32 s63, 1
L_109f8:
  109f8: s_cmp_eq_u32 s63, 2
  109fc: s_waitcnt lgkmcnt(0)
  10a00: s_cselect_b32 s20, s12, s8
  10a04: s_cselect_b32 s60, s15, s11
  10a08: s_cselect_b32 s78, s14, s10
  10a0c: s_cselect_b32 s21, s13, s9
  10a10: s_cmp_eq_u32 s63, 3
  10a14: s_cselect_b32 s20, s24, s20
  10a18: s_cselect_b32 s60, s27, s60
  10a1c: s_cselect_b32 s59, s26, s78
  10a20: s_cselect_b32 s21, s25, s21
  10a24: s_cmp_eq_u32 s63, 4
  10a28: s_cselect_b32 s20, s28, s20
  10a2c: s_cselect_b32 s60, s31, s60
  10a30: s_cselect_b32 s59, s30, s59
  10a34: s_cselect_b32 s21, s29, s21
  10a38: s_cmp_eq_u32 s63, 5
  10a3c: s_cselect_b32 s78, s32, s20
  10a40: s_cselect_b32 s60, s35, s60
  10a44: s_cselect_b32 s59, s34, s59
  10a48: s_cselect_b32 s79, s33, s21
  10a4c: s_cmp_eq_u32 s63, 6
  10a50: s_cselect_b32 s20, s36, s78
  10a54: s_cselect_b32 s60, s39, s60
  10a58: s_cselect_b32 s78, s38, s59
  10a5c: s_cselect_b32 s21, s37, s79
  10a60: s_cmp_eq_u32 s63, 7
  10a64: s_cselect_b32 s21, s41, s21
  10a68: s_cselect_b32 s61, s40, s20
  10a6c: v_mul_legacy_f32_e64 v76, -v64, s21
  10a74: s_cselect_b32 s59, s42, s78
  10a78: s_cselect_b32 s20, s43, s60
  10a7c: s_add_i32 s63, s63, 1
  10a80: v_fmac_f32_e64 v76, -v63, s61
  10a88: s_cmp_eq_u32 s63, s7
  10a8c: v_fmac_f32_e64 v76, -v60, s59
  10a94: v_add_f32_e64 v76, v76, s20 clamp
  10a9c: v_mul_legacy_f32_e32 v76, v76, v76
  10aa0: v_mul_legacy_f32_e32 v57, v76, v57
  10aa4: s_cbranch_scc0 -44                                   ; -> L_109f8
L_10aa8:
  10aa8: s_add_u32 s7, s57, 24
  10aac: v_sub_f32_e32 v76, 1.0, v57
  10ab0: s_buffer_load_dword s7, s[16:19], s7
  10ab8: s_waitcnt lgkmcnt(0)
  10abc: s_lshr_b32 s7, s7, 27
  10ac0: s_and_b32 s7, 1, s7
  10ac4: s_cmp_eq_u32 s7, 1
  10ac8: s_cselect_b32 s7, exec_lo, 0
  10acc: v_cndmask_b32_e64 v57, v57, v76, s7
  10ad4: v_mul_legacy_f32_e32 v57, s6, v57
L_10ad8:
  10ad8: s_add_u32 s6, s57, 16
  10adc: v_max_f32_e32 v76, 0x38d1b717, v54                   ; 0x38d1b717=0.0001f
  10ae4: s_buffer_load_dword s6, s[16:19], s6
  10aec: v_rcp_f32_e32 v76, v76
  10af0: v_fma_mix_f32 v76, v76, s23, 0 op_sel_hi:[0,1,0] clamp
  10af8: s_waitcnt lgkmcnt(0)
  10afc: s_lshr_b32 s6, s6, 17
  10b00: s_and_b32 s6, 0x7fe0, s6
  10b08: v_fma_mix_f32 v57, s6, v57, 0 op_sel_hi:[1,0,0]
  10b10: v_mul_legacy_f32_e32 v57, v57, v76
  10b14: s_nop 0
L_10b18:
  10b18: s_add_u32 s6, s57, 24
  10b1c: v_mov_b32_e32 v77, 0
  10b20: s_buffer_load_dword s6, s[16:19], s6
  10b28: s_mov_b32 s24, exec_lo
  10b2c: v_mov_b32_e32 v78, v77
  10b30: v_mov_b32_e32 v79, v77
  10b34: v_mov_b32_e32 v76, v77
  10b38: s_waitcnt lgkmcnt(0)
  10b3c: s_lshr_b32 s12, s6, 30
  10b40: v_cmpx_lg_f32_e32 0, v57
  10b44: s_cbranch_execz 0x224                                ; -> L_113d8
  10b48: s_load_dwordx4 s[8:11], s[4:5], 0x320
  10b50: s_add_i32 s6, s57, 88
  10b58: v_mul_legacy_f32_e32 v78, v64, v72
  10b5c: v_fma_mix_f32 v76, s23, s23, 0 op_sel_hi:[1,1,0]
  10b64: v_cvt_f32_f16_e32 v77, s3
  10b68: s_cmp_lg_u32 s12, 1
  10b6c: v_fmac_f32_e32 v78, v63, v71
  10b70: v_fmac_f32_e32 v78, v60, v69
  10b74: s_waitcnt lgkmcnt(0)
  10b78: s_buffer_load_dwordx2 s[6:7], s[8:11], s6
  10b80: s_cbranch_scc1 87                                    ; -> L_10ce0
  10b84: s_nop 0
  10b88: s_load_dwordx4 s[8:11], s[4:5], 0x320
  10b90: s_add_i32 s3, s57, 64
  10b94: v_fma_f32 v58, -v72, -v78, -v64
  10b9c: v_fma_f32 v62, -v71, -v78, -v63
  10ba4: s_waitcnt lgkmcnt(0)
  10ba8: v_fma_mix_f32 v59, -v78, 1.0, -s7 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  10bb0: v_mul_legacy_f32_e32 v65, v72, v75
  10bb4: v_fma_f32 v67, -v69, -v78, -v60
  10bbc: v_mul_legacy_f32_e32 v58, v58, v58
  10bc0: v_max_f32_e32 v59, 0, v59
  10bc4: v_fma_f32 v65, v71, -v74, -v65
  10bcc: v_fmac_f32_e32 v58, v62, v62
  10bd0: v_fma_mix_f32 v59, v59, s7, 0 op_sel_hi:[0,1,0] clamp
  10bd8: v_fmac_f32_e64 v65, -v69, v73 clamp
  10be0: v_fmac_f32_e32 v58, v67, v67
  10be4: v_fma_f32 v67, v59, -2.0, 0x40400000                 ; 0x40400000=3f
  10bf0: s_buffer_load_dwordx2 s[20:21], s[8:11], s3
  10bf8: s_buffer_load_dwordx8 s[8:15], s[16:19], s57
  10c00: v_mul_legacy_f32_e32 v59, v59, v59
  10c04: v_sqrt_f32_e32 v58, v58
  10c08: s_waitcnt lgkmcnt(0)
  10c0c: v_cvt_f32_ubyte3_e32 v66, s20
  10c10: v_fma_mix_f32 v68, s21, 1.0, -s21 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  10c18: v_fma_mix_f32 v65, v65, s15, s15 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  10c20: v_mul_legacy_f32_e32 v62, 0x3b808081, v66            ; 0x3b808081=0.003921569f
  10c28: v_fma_f32 v66, v77, v61, s2 clamp
  10c30: v_fma_mix_f32 v61, s11, v61, 0 op_sel_hi:[1,0,0]
  10c38: v_mul_legacy_f32_e32 v59, v59, v68
  10c3c: v_fmac_f32_e32 v64, v72, v62
  10c40: v_fmac_f32_e32 v63, v71, v62
  10c44: v_fma_f32 v61, -v61, v61, 1.0 clamp
  10c4c: v_fmac_f32_e32 v60, v69, v62
  10c50: v_mul_legacy_f32_e32 v62, v65, v65
  10c54: v_mul_legacy_f32_e32 v64, v64, v64
  10c58: v_fma_mix_f32 v59, v59, v67, s21 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  10c60: v_mul_legacy_f32_e32 v61, v61, v61
  10c64: v_mul_legacy_f32_e32 v62, v62, v62
  10c68: v_fmac_f32_e32 v64, v63, v63
  10c6c: v_fma_f32 v63, -v65, v65, 0x40400000                 ; 0x40400000=3f
  10c78: v_mul_legacy_f32_e32 v57, v61, v57
  10c7c: v_fma_f32 v61, v65, -v65, v65
  10c84: v_mul_legacy_f32_e64 v58, v59, v58 clamp
  10c8c: v_fmac_f32_e32 v64, v60, v60
  10c90: v_add_f32_e32 v60, v76, v55
  10c94: v_mul_legacy_f32_e32 v57, v57, v66
  10c98: v_fmac_f32_e64 v63, -v65, v65
  10ca0: v_add_f32_e32 v60, v60, v64
  10ca4: v_mul_legacy_f32_e32 v57, v57, v65
  10ca8: v_fmac_f32_e32 v61, v62, v63
  10cac: v_rcp_f32_e32 v59, v60
  10cb0: v_mul_legacy_f32_e32 v60, v58, v58
  10cb4: v_fma_f32 v58, v58, -2.0, 0x40400000                 ; 0x40400000=3f
  10cc0: v_mul_legacy_f32_e32 v57, v57, v61
  10cc4: v_fma_f32 v58, -v60, v58, 1.0
  10ccc: v_mul_legacy_f32_e32 v59, v76, v59
  10cd0: v_mul_legacy_f32_e32 v57, v57, v58
  10cd4: v_mul_legacy_f32_e32 v58, s6, v59
  10cd8: v_mul_legacy_f32_e32 v76, v58, v57
  10cdc: s_branch 0x1ac                                       ; -> L_11390
L_10ce0:
  10ce0: s_cmp_lg_u32 s12, 0
  10ce4: s_cbranch_scc0 54                                    ; -> L_10dc0
  10ce8: s_cmp_lg_u32 s12, 2
  10cec: s_cbranch_scc1 72                                    ; -> L_10e10
  10cf0: s_buffer_load_dwordx4 s[8:11], s[16:19], s57
  10cf8: v_mul_legacy_f32_e32 v59, 0.5, v68
  10cfc: v_fma_mix_f32 v58, s58, v72, 0 op_sel_hi:[1,0,0]
  10d04: v_fma_mix_f32 v60, s58, v71, 0 op_sel_hi:[1,0,0]
  10d0c: v_fma_mix_f32 v63, s58, v69, 0 op_sel_hi:[1,0,0]
  10d14: v_mul_legacy_f32_e32 v61, v58, v58
  10d18: v_fmac_f32_e32 v61, v60, v60
  10d1c: v_fmac_f32_e32 v61, v63, v63
  10d20: s_waitcnt lgkmcnt(0)
  10d24: v_fma_f32 v62, v72, -v59, s9
  10d2c: v_fma_f32 v64, v71, -v59, s8
  10d34: v_fma_f32 v59, v69, -v59, s10
  10d3c: v_rcp_f32_e32 v61, v61
  10d40: v_sub_f32_e32 v65, v37, v62
  10d44: v_sub_f32_e32 v66, v36, v64
  10d48: v_sub_f32_e32 v67, v38, v59
  10d4c: v_sub_f32_e32 v62, v62, v37
  10d50: v_sub_f32_e32 v64, v64, v36
  10d54: v_mul_legacy_f32_e32 v65, v65, v58
  10d58: v_fmac_f32_e32 v65, v66, v60
  10d5c: v_fmac_f32_e32 v65, v67, v63
  10d60: v_mul_legacy_f32_e64 v61, v65, v61 clamp
  10d68: v_fmac_f32_e32 v62, v61, v58
  10d6c: v_sub_f32_e32 v58, v59, v38
  10d70: v_fmac_f32_e32 v64, v61, v60
  10d74: v_mul_legacy_f32_e32 v59, v62, v62
  10d78: v_fmac_f32_e32 v58, v61, v63
  10d7c: v_fmac_f32_e32 v59, v64, v64
  10d80: v_fmac_f32_e32 v59, v58, v58
  10d84: v_fma_mix_f32 v58, v59, s11, 0 op_sel_hi:[0,1,0]
  10d8c: v_add_f32_e32 v60, v59, v55
  10d90: v_fma_f32 v59, v59, v77, s2 clamp
  10d98: v_fma_f32 v58, -v58, v58, 1.0 clamp
  10da0: v_rcp_f32_e32 v60, v60
  10da4: v_mul_legacy_f32_e32 v58, v58, v58
  10da8: v_mul_legacy_f32_e32 v57, v58, v57
  10dac: v_mul_legacy_f32_e32 v58, v76, v60
  10db0: v_mul_legacy_f32_e32 v57, v57, v59
  10db4: v_mul_legacy_f32_e32 v58, s6, v58
  10db8: v_mul_legacy_f32_e32 v76, v58, v57
  10dbc: s_branch 0x174                                       ; -> L_11390
L_10dc0:
  10dc0: s_add_u32 s14, s57, 12
  10dc4: v_add_f32_e32 v58, v61, v55
  10dc8: s_buffer_load_dword s3, s[16:19], s14
  10dd0: v_fma_f32 v60, v77, v61, s2 clamp
  10dd8: v_rcp_f32_e32 v58, v58
  10ddc: v_mul_legacy_f32_e32 v58, v58, v76
  10de0: s_waitcnt lgkmcnt(0)
  10de4: v_mul_legacy_f32_e32 v58, s6, v58
  10de8: v_fma_mix_f32 v59, s3, v61, 0 op_sel_hi:[1,0,0]
  10df0: v_fma_f32 v59, -v59, v59, 1.0 clamp
  10df8: v_mul_legacy_f32_e32 v59, v59, v59
  10dfc: v_mul_legacy_f32_e32 v57, v59, v57
  10e00: v_mul_legacy_f32_e32 v57, v57, v60
  10e04: v_mul_legacy_f32_e32 v76, v58, v57
  10e08: s_branch 0x161                                       ; -> L_11390
  10e0c: s_nop 0
L_10e10:
  10e10: v_mov_b32_e32 v76, 0
  10e14: s_mov_b32 s3, exec_lo
  10e18: v_cmpx_gt_f32_e32 0x80000000, v78                    ; 0x80000000=-0f
  10e20: s_cbranch_execz 0x159                                ; -> L_11388
  10e24: s_nop 0
  10e28: v_mul_legacy_f32_e32 v69, v64, v67
  10e2c: v_mul_legacy_f32_e32 v72, v64, v62
  10e30: v_fma_f32 v71, v77, v61, s2 clamp
  10e38: v_fma_mix_f32 v73, v59, s58, 0 op_sel_hi:[0,1,0]
  10e40: v_fma_mix_f32 v74, v62, s58, 0 op_sel_hi:[0,1,0]
  10e48: v_fma_f32 v69, -v63, v66, -v69
  10e50: v_fma_f32 v72, -v63, v59, -v72
  10e58: v_fma_mix_f32 v75, v58, s58, 0 op_sel_hi:[0,1,0]
  10e60: v_fma_f32 v76, v70, -v66, v63
  10e68: v_fma_f32 v77, v70, -v67, v64
  10e70: v_fmac_f32_e64 v69, -v60, v65
  10e78: v_fmac_f32_e64 v72, -v60, v58
  10e80: v_fma_f32 v78, v70, -v65, v60
  10e88: v_fma_f32 v79, v66, v70, v63
  10e90: v_fma_f32 v80, v67, v70, v64
  10e98: v_cmp_le_f32_e64 s2, 0, v69
  10ea0: v_fma_f32 v82, -v72, v62, -v64
  10ea8: v_fma_f32 v84, -v72, v59, -v63
  10eb0: v_fma_f32 v81, v65, v70, v60
  10eb8: v_fma_f32 v74, v67, v70, -v74
  10ec0: v_cndmask_b32_e64 v83, -v70, v70, s2
  10ec8: v_fma_f32 v73, v66, v70, -v73
  10ed0: v_fma_f32 v70, v65, v70, -v75
  10ed8: v_fma_f32 v75, -v72, v58, -v60
  10ee0: v_add_f32_e32 v86, v74, v64
  10ee4: v_fmac_f32_e64 v82, -v83, v67
  10eec: v_fmac_f32_e64 v84, -v83, v66
  10ef4: v_fmac_f32_e64 v77, -v62, v68
  10efc: v_fmac_f32_e64 v75, -v83, v65
  10f04: v_add_f32_e32 v83, v73, v63
  10f08: v_mul_legacy_f32_e32 v85, v82, v82
  10f0c: v_mul_legacy_f32_e32 v89, v86, v86
  10f10: v_fmac_f32_e64 v76, -v59, v68
  10f18: v_mul_legacy_f32_e32 v88, v77, v77
  10f1c: v_fmac_f32_e64 v78, -v58, v68
  10f24: v_fmac_f32_e32 v85, v84, v84
  10f28: v_fmac_f32_e32 v80, v62, v68
  10f2c: v_cmp_le_f32_e32 vcc_lo, 0, v72
  10f30: v_fmac_f32_e32 v88, v76, v76
  10f34: v_add_f32_e32 v87, v70, v60
  10f38: v_fmac_f32_e32 v85, v75, v75
  10f3c: v_fmac_f32_e32 v89, v83, v83
  10f40: v_sub_f32_e32 v73, v63, v73
  10f44: v_sub_f32_e32 v74, v64, v74
  10f48: v_fmac_f32_e32 v79, v59, v68
  10f4c: v_rsq_f32_e32 v85, v85
  10f50: v_mul_legacy_f32_e32 v72, v80, v80
  10f54: v_fmac_f32_e32 v81, v58, v68
  10f58: v_fma_f32 v63, -v69, v66, -v63
  10f60: v_fma_f32 v64, -v69, v67, -v64
  10f68: v_cndmask_b32_e64 v68, -v68, v68, vcc_lo
  10f70: v_fma_f32 v69, -v69, v65, -v60
  10f78: v_fmac_f32_e32 v88, v78, v78
  10f7c: v_fmac_f32_e32 v89, v87, v87
  10f80: v_fmac_f32_e32 v72, v79, v79
  10f84: v_mul_legacy_f32_e32 v82, v85, v82
  10f88: v_mul_legacy_f32_e32 v84, v85, v84
  10f8c: v_fmac_f32_e64 v64, -v68, v62
  10f94: v_fmac_f32_e64 v63, -v68, v59
  10f9c: v_fmac_f32_e64 v69, -v68, v58
  10fa4: v_mul_legacy_f32_e32 v67, v82, v67
  10fa8: v_mul_legacy_f32_e32 v68, v85, v75
  10fac: v_rsq_f32_e32 v75, v89
  10fb0: v_fmac_f32_e32 v72, v81, v81
  10fb4: v_sub_f32_e32 v60, v60, v70
  10fb8: v_fmac_f32_e32 v67, v84, v66
  10fbc: v_mul_legacy_f32_e32 v90, v64, v64
  10fc0: v_rsq_f32_e32 v66, v88
  10fc4: s_buffer_load_dwordx8 s[8:15], s[16:19], s57
  10fcc: s_waitcnt lgkmcnt(0)
  10fd0: v_mul_legacy_f32_e32 v57, s6, v57
  10fd4: v_fmac_f32_e32 v67, v68, v65
  10fd8: v_fmac_f32_e32 v90, v63, v63
  10fdc: v_rsq_f32_e32 v70, v72
  10fe0: v_mul_legacy_f32_e32 v72, v75, v87
  10fe4: v_mul_legacy_f32_e32 v82, v75, v86
  10fe8: v_mul_legacy_f32_e32 v75, v75, v83
  10fec: v_fmac_f32_e32 v90, v69, v69
  10ff0: v_mul_legacy_f32_e32 v68, v66, v76
  10ff4: v_mul_legacy_f32_e32 v76, v66, v78
  10ff8: v_mul_legacy_f32_e32 v78, v74, v74
  10ffc: v_mul_legacy_f32_e32 v66, v66, v77
  11000: v_rsq_f32_e32 v65, v90
  11004: v_mul_legacy_f32_e32 v83, v72, v68
  11008: v_mul_legacy_f32_e32 v77, v82, v76
  1100c: v_fmac_f32_e32 v78, v73, v73
  11010: v_mul_legacy_f32_e32 v84, v75, v66
  11014: v_mul_legacy_f32_e32 v81, v70, v81
  11018: v_fma_f32 v83, v75, v76, -v83
  11020: v_fma_f32 v77, v72, v66, -v77
  11028: v_fmac_f32_e32 v78, v60, v60
  1102c: v_mul_legacy_f32_e32 v79, v70, v79
  11030: v_mul_legacy_f32_e32 v70, v70, v80
  11034: v_mul_legacy_f32_e32 v85, v83, v83
  11038: v_mul_legacy_f32_e32 v80, v81, v75
  1103c: v_rsq_f32_e32 v78, v78
  11040: v_fma_f32 v84, v82, v68, -v84
  11048: v_mul_legacy_f32_e32 v86, v70, v72
  1104c: v_fmac_f32_e32 v85, v77, v77
  11050: v_fma_f32 v72, v79, v72, -v80
  11058: v_mul_legacy_f32_e32 v64, v65, v64
  1105c: v_mul_legacy_f32_e32 v63, v65, v63
  11060: v_fma_f32 v86, v81, v82, -v86
  11068: v_fmac_f32_e32 v85, v84, v84
  1106c: v_mul_legacy_f32_e32 v87, v72, v72
  11070: v_mul_legacy_f32_e32 v82, v79, v82
  11074: v_mul_legacy_f32_e32 v60, v78, v60
  11078: v_mul_legacy_f32_e32 v74, v78, v74
  1107c: v_rsq_f32_e32 v85, v85
  11080: v_mul_legacy_f32_e32 v73, v78, v73
  11084: v_fma_f32 v75, v70, v75, -v82
  1108c: v_fmac_f32_e32 v87, v86, v86
  11090: v_mul_legacy_f32_e32 v78, v60, v79
  11094: v_mul_legacy_f32_e32 v82, v74, v81
  11098: v_mul_legacy_f32_e32 v62, v64, v62
  1109c: v_mul_legacy_f32_e32 v88, v60, v66
  110a0: v_fmac_f32_e32 v87, v75, v75
  110a4: v_mul_legacy_f32_e32 v65, v65, v69
  110a8: v_mul_legacy_f32_e32 v64, v85, v77
  110ac: v_fma_f32 v77, v73, v81, -v78
  110b4: v_fma_f32 v81, v60, v70, -v82
  110bc: v_mul_legacy_f32_e32 v82, v73, v76
  110c0: v_rsq_f32_e32 v78, v87
  110c4: v_mul_legacy_f32_e32 v70, v73, v70
  110c8: v_mul_legacy_f32_e32 v87, v77, v77
  110cc: v_fma_f32 v76, v74, v76, -v88
  110d4: v_fma_f32 v60, v60, v68, -v82
  110dc: v_mul_legacy_f32_e32 v68, v74, v68
  110e0: v_fma_f32 v70, v74, v79, -v70
  110e8: v_fmac_f32_e32 v87, v81, v81
  110ec: v_mul_legacy_f32_e32 v83, v85, v83
  110f0: v_mul_legacy_f32_e32 v74, v60, v60
  110f4: v_mul_legacy_f32_e32 v72, v78, v72
  110f8: v_fma_f32 v66, v73, v66, -v68
  11100: v_fmac_f32_e32 v87, v70, v70
  11104: v_mul_legacy_f32_e32 v79, v78, v86
  11108: v_fmac_f32_e32 v74, v76, v76
  1110c: v_mul_legacy_f32_e32 v68, v83, v72
  11110: v_fmac_f32_e32 v62, v63, v59
  11114: v_rsq_f32_e32 v73, v87
  11118: v_mul_legacy_f32_e32 v82, v85, v84
  1111c: v_fmac_f32_e32 v74, v66, v66
  11120: v_mul_legacy_f32_e32 v75, v78, v75
  11124: v_fmac_f32_e32 v68, v64, v79
  11128: v_cndmask_b32_e64 v67, v67, -v67, s2
  11130: s_mov_b32 s2, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  11138: v_rsq_f32_e32 v59, v74
  1113c: v_fmac_f32_e32 v62, v65, v58
  11140: v_fmac_f32_e32 v68, v82, v75
  11144: v_mul_legacy_f32_e32 v63, v73, v77
  11148: v_mul_legacy_f32_e32 v58, v73, v81
  1114c: v_mul_legacy_f32_e32 v70, v73, v70
  11150: v_cndmask_b32_e64 v62, v62, -v62, vcc_lo
  11158: v_fma_f32 v65, 0xbb8edf71, |v68|, s2                 ; 0xbb8edf71=-0.004360132f
  11164: v_mul_legacy_f32_e32 v69, v72, v63
  11168: v_sub_f32_e64 v73, 1.0, |v68|
  11170: v_mul_legacy_f32_e32 v60, v59, v60
  11174: v_mul_legacy_f32_e32 v72, v59, v76
  11178: v_fma_f32 v65, v65, |v68|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  11184: v_fmac_f32_e32 v69, v79, v58
  11188: v_mul_legacy_f32_e32 v59, v59, v66
  1118c: v_mul_legacy_f32_e32 v63, v63, v60
  11190: v_mul_legacy_f32_e32 v60, v60, v83
  11194: v_fma_f32 v65, v65, |v68|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  111a0: v_fmac_f32_e32 v69, v75, v70
  111a4: v_sqrt_f32_e32 v66, v73
  111a8: v_fmac_f32_e32 v63, v58, v72
  111ac: v_fmac_f32_e32 v60, v72, v64
  111b0: v_fma_f32 v58, v65, |v68|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  111bc: v_fma_f32 v65, 0xbb8edf71, |v69|, s2                 ; 0xbb8edf71=-0.004360132f
  111c8: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v68             ; 0x80000000=-0f
  111d0: v_fmac_f32_e32 v63, v70, v59
  111d4: v_fmac_f32_e32 v60, v59, v82
  111d8: v_fma_f32 v58, v58, |v68|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  111e4: v_fma_f32 v65, v65, |v69|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  111f0: v_fma_mix_f32 v61, s11, v61, 0 op_sel_hi:[1,0,0]
  111f8: v_fma_f32 v64, 0xbb8edf71, |v63|, s2                 ; 0xbb8edf71=-0.004360132f
  11204: v_fma_f32 v73, 0xbb8edf71, |v60|, s2                 ; 0xbb8edf71=-0.004360132f
  11210: v_mul_legacy_f32_e32 v72, v58, v66
  11214: v_fma_f32 v65, v65, |v69|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  11220: v_fma_f32 v58, -v58, v66, 0x40490fdb                 ; 0x40490fdb=3.141593f
  1122c: v_fma_f32 v59, v64, |v63|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  11238: v_sub_f32_e64 v64, 1.0, |v69|
  11240: v_sub_f32_e64 v66, 1.0, |v63|
  11248: v_fma_f32 v65, v65, |v69|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  11254: v_fma_f32 v73, v73, |v60|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  11260: v_fma_f32 v59, v59, |v63|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  1126c: v_sqrt_f32_e32 v64, v64
  11270: v_cndmask_b32_e32 v58, v58, v72, vcc_lo
  11274: v_fma_f32 v65, v65, |v69|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  11280: v_fma_f32 v72, v73, |v60|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  1128c: v_fma_f32 v59, v59, |v63|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  11298: v_sqrt_f32_e32 v66, v66
  1129c: v_sub_f32_e64 v68, 1.0, |v60|
  112a4: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v69             ; 0x80000000=-0f
  112ac: v_fma_f32 v61, -v61, v61, 1.0 clamp
  112b4: v_fma_f32 v59, v59, |v63|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  112c0: v_mul_legacy_f32_e32 v73, v65, v64
  112c4: v_fma_f32 v64, -v65, v64, 0x40490fdb                 ; 0x40490fdb=3.141593f
  112d0: v_sqrt_f32_e32 v65, v68
  112d4: v_fma_f32 v68, v72, |v60|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  112e0: v_fma_mix_f32 v67, v67, s15, s15 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  112e8: v_mov_b32_e32 v80, 0x40400000                        ; 0x40400000=3f
  112f0: v_mul_legacy_f32_e32 v72, v59, v66
  112f4: v_fma_f32 v59, -v59, v66, 0x40490fdb                 ; 0x40490fdb=3.141593f
  11300: v_cndmask_b32_e32 v64, v64, v73, vcc_lo
  11304: v_add_f32_e32 v58, 0xc0c90fdb, v58                   ; 0xc0c90fdb=-6.283185f
  1130c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v63             ; 0x80000000=-0f
  11314: v_fma_f32 v66, v68, |v60|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  11320: v_fma_mix_f32 v62, v62, s22, s22 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  11328: v_mac_f32_e32 v80, -2.0, v67
  1132c: v_mul_legacy_f32_e32 v57, v57, v71
  11330: v_cndmask_b32_e32 v59, v59, v72, vcc_lo
  11334: v_add_f32_e32 v58, v58, v64
  11338: v_mul_legacy_f32_e32 v63, v66, v65
  1133c: v_fma_f32 v65, -v66, v65, 0x40490fdb                 ; 0x40490fdb=3.141593f
  11348: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v60             ; 0x80000000=-0f
  11350: v_mul_f32_e32 v61, v61, v67
  11354: v_add_f32_e32 v58, v58, v59
  11358: v_fma_f32 v70, v62, -2.0, 0x40400000                 ; 0x40400000=3f
  11364: v_mul_legacy_f32_e32 v57, v57, v80
  11368: v_cndmask_b32_e32 v60, v65, v63, vcc_lo
  1136c: v_mul_f32_e32 v59, v61, v62
  11370: v_mul_legacy_f32_e32 v57, v57, v70
  11374: v_add_f32_e32 v58, v58, v60
  11378: v_mul_f32_e32 v59, v59, v59
  1137c: v_max_f32_e32 v58, 0, v58
  11380: v_mul_legacy_f32_e32 v57, v57, v59
  11384: v_mul_legacy_f32_e32 v76, v57, v58
L_11388:
  11388: s_mov_b32 exec_lo, s3
  1138c: s_nop 0
L_11390:
  11390: s_add_u32 s14, s57, 16
  11394: s_buffer_load_dword s2, s[16:19], s14
  1139c: s_load_dwordx4 s[8:11], s[4:5], 0x360
  113a4: s_waitcnt lgkmcnt(0)
  113a8: s_and_b32 s2, s2, 0x1ff
  113b0: s_lshl_b32 s2, s2, 4
  113b4: s_buffer_load_dwordx4 s[8:11], s[8:11], s2
  113bc: s_waitcnt lgkmcnt(0)
  113c0: v_mul_legacy_f32_e64 v79, s8, s11
  113c8: v_mul_legacy_f32_e64 v78, s9, s11
  113d0: v_mul_legacy_f32_e64 v77, s10, s11
L_113d8:
  113d8: s_mov_b32 exec_lo, s24
  113dc: s_mov_b32 s2, exec_lo
  113e0: v_cmpx_lt_f32_e32 0, v76
  113e4: s_nop 0
  113e8: v_mul_legacy_f32_e32 v57, 0x3da2f983, v76            ; 0x3da2f983=0.07957747f
  113f0: v_fmac_f32_e32 v50, v57, v79
  113f4: v_fmac_f32_e32 v49, v57, v78
  113f8: v_fmac_f32_e32 v48, v57, v77
  113fc: s_nop 0
L_11400:
  11400: s_mov_b32 exec_lo, s56
  11404: s_xor_b32 s2, s47, s46
  11408: s_cmp_eq_u32 s46, s47
  1140c: s_cbranch_scc0 -794                                  ; -> L_107a8
L_11410:
  11410: s_add_i32 s62, s62, 1
  11414: s_cmp_eq_u32 s62, 8
  11418: s_cbranch_scc0 -843                                  ; -> L_106f0
L_1141c:
  1141c: s_mov_b32 exec_lo, s44
L_11420:
  11420: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  11428: s_waitcnt lgkmcnt(0)
  1142c: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  11434: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  1143c: s_load_dwordx4 s[20:23], s[4:5], 0x280
  11444: s_waitcnt lgkmcnt(0)
  11448: v_mul_legacy_f32_e32 v36, s8, v29
  1144c: v_mul_legacy_f32_e32 v37, s12, v29
  11450: v_mul_legacy_f32_e32 v38, s16, v29
  11454: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x244
  1145c: v_fmac_f32_e32 v36, s9, v28
  11460: v_fmac_f32_e32 v37, s13, v28
  11464: v_fmac_f32_e32 v38, s17, v28
  11468: v_mov_b32_e32 v28, 1.0
  1146c: v_fmac_f32_e32 v36, s10, v16
  11470: v_fmac_f32_e32 v37, s14, v16
  11474: v_fmac_f32_e32 v38, s18, v16
  11478: v_add_f32_e32 v29, s11, v36
  1147c: v_add_f32_e32 v51, s15, v37
  11480: v_mov_b32_e32 v36, 0
  11484: v_add_f32_e32 v52, s19, v38
  11488: v_fma_f32 v53, v29, 2.0, -1.0
  11490: v_fma_f32 v54, v51, 2.0, -1.0
  11498: v_mov_b32_e32 v37, v36
  1149c: v_mov_b32_e32 v38, v36
  114a0: v_cmp_gt_f32_e64 s6, |v53|, 1.0
  114a8: v_cmp_gt_f32_e64 s7, |v54|, 1.0
  114b0: v_and_b32_e32 v53, 0x7fffffff, v53
  114b8: v_and_b32_e32 v54, 0x7fffffff, v54
  114c0: s_or_b32 s6, s6, s7
  114c4: s_xor_b32 s6, s6, -1
  114c8: s_and_saveexec_b32 s6, s6
  114cc: s_cbranch_execz 19                                   ; -> L_1151c
  114d0: s_load_dwordx8 s[8:15], s[4:5], 0x860
  114d8: v_mov_b32_e32 v28, 1.0
  114dc: s_movk_i32 s16, 0x92
  114e0: s_mov_b32 s17, 0xc00000
  114e8: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  114f0: s_mov_b32 s19, 0
  114f4: s_waitcnt lgkmcnt(0)
  114f8: image_sample_l v[36:38], [v29,v51,v28], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  11504: v_max_f32_e32 v28, v53, v54
  11508: v_add_f32_e32 v28, 0xbf666666, v28                   ; 0xbf666666=-0.9f
  11510: v_mul_legacy_f32_e64 v28, 0x41200000, v28 clamp      ; 0x41200000=10f
L_1151c:
  1151c: s_mov_b32 exec_lo, s6
  11520: s_waitcnt vmcnt(0)
  11524: v_fma_f32 v29, v37, v52, -v36
  1152c: v_mul_legacy_f32_e64 v36, 0xb903126f, s50            ; 0xb903126f=-0.000125f
  11538: s_load_dwordx8 s[16:23], s[4:5], 0xa60
  11540: v_fmac_f32_e32 v26, v12, v12
  11544: v_sub_f32_e32 v15, v15, v16
  11548: v_max_f32_e32 v29, 0, v29
  1154c: v_log_f32_e32 v36, v36
  11550: s_movk_i32 s40, 0x92
  11554: s_mov_b32 s41, 0xc00000
  1155c: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  11564: s_mov_b32 s43, 0
  11568: v_rsq_f32_e32 v26, v26
  1156c: v_min_f32_e32 v29, v38, v29
  11570: v_max_f32_e32 v38, 0, v15
  11574: s_load_dwordx4 s[28:31], s[4:5], 0x280
  1157c: s_load_dwordx4 s[24:27], s[4:5], 0x340
  11584: v_mul_legacy_f32_e32 v36, 0x3e800000, v36            ; 0x3e800000=0.25f
  1158c: s_buffer_load_dwordx8 s[8:15], s[52:55], 0x740
  11594: v_mul_legacy_f32_e32 v29, 0xbfb8aa3b, v29            ; 0xbfb8aa3b=-1.442695f
  1159c: v_mul_legacy_f32_e32 v16, 0xbfb8aa3b, v40            ; 0xbfb8aa3b=-1.442695f
  115a4: v_rcp_f32_e32 v40, v40
  115a8: v_mul_legacy_f32_e32 v52, v26, v13
  115ac: v_mul_legacy_f32_e32 v53, v26, v14
  115b0: v_mul_legacy_f32_e32 v26, v26, v12
  115b4: s_waitcnt lgkmcnt(0)
  115b8: s_load_dwordx4 s[8:11], s[72:73], 32
  115c0: v_exp_f32_e32 v36, v36
  115c4: v_min_f32_e32 v21, 0x43160000, v21                   ; 0x43160000=150f
  115cc: v_sub_f32_e32 v54, 1.0, v12
  115d0: v_mul_legacy_f32_e32 v37, 0xbfb8aa3b, v27            ; 0xbfb8aa3b=-1.442695f
  115d8: v_mul_legacy_f32_e32 v51, 0xbfb8aa3b, v39            ; 0xbfb8aa3b=-1.442695f
  115e0: v_exp_f32_e32 v29, v29
  115e4: v_mul_legacy_f32_e32 v40, v25, v40
  115e8: s_buffer_load_dwordx4 s[28:31], s[28:31], 0xec
  115f0: image_sample_lz v[13:15], v36, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  115f8: v_rcp_f32_e32 v39, v39
  115fc: v_mul_legacy_f32_e64 v57, s12, 0.5
  11604: v_mul_legacy_f32_e64 v58, s13, 0.5
  1160c: v_fma_f32 v36, s12, s12, 1.0
  11614: v_fma_f32 v55, s13, s13, 1.0
  1161c: v_fma_f32 v56, s14, s14, 1.0
  11624: v_fma_f32 v62, v57, v57, 1.0
  1162c: v_fma_f32 v63, v58, v58, 1.0
  11634: v_mul_legacy_f32_e64 v59, s14, 0.5
  1163c: v_mul_legacy_f32_e64 v60, 0x3e800000, s12            ; 0x3e800000=0.25f
  11648: v_mul_legacy_f32_e64 v61, 0x3e800000, s13            ; 0x3e800000=0.25f
  11654: v_mul_legacy_f32_e64 v65, 0x3e800000, s14            ; 0x3e800000=0.25f
  11660: v_add_f32_e64 v29, v29, s3 clamp
  11668: v_fma_f32 v64, v59, v59, 1.0
  11670: v_fma_f32 v66, v60, v60, 1.0
  11678: v_fma_f32 v67, v61, v61, 1.0
  11680: v_fma_f32 v68, v65, v65, 1.0
  11688: v_fma_f32 v25, -s12, s12, 1.0
  11690: s_waitcnt lgkmcnt(0)
  11694: v_mul_legacy_f32_e32 v52, s29, v52
  11698: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x12c
  116a0: s_buffer_load_dword s3, s[24:27], 84
  116a8: v_rcp_f32_e32 v27, v27
  116ac: v_mul_legacy_f32_e32 v39, v18, v39
  116b0: v_fmac_f32_e32 v52, s28, v53
  116b4: v_max_f32_e64 v53, 0x38d1b717, s30                   ; 0x38d1b717=0.0001f
  116c0: v_readlane_b32 s6, v112, 0
  116c8: v_fmac_f32_e64 v52, s30, v26 mul:2
  116d0: v_rcp_f32_e32 v26, v53
  116d4: v_sub_f32_e32 v53, s2, v29
  116d8: v_mul_legacy_f32_e32 v19, v19, v27
  116dc: s_or_b32 s1, s1, s6
  116e0: v_fmac_f32_e64 v36, -v52, s12
  116e8: v_fmac_f32_e64 v55, -v52, s13
  116f0: v_fmac_f32_e64 v62, -v52, v57
  116f8: v_fmac_f32_e64 v63, -v52, v58
  11700: v_fmac_f32_e64 v56, -v52, s14
  11708: v_log_f32_e32 v36, v36
  1170c: v_fmac_f32_e64 v64, -v52, v59
  11714: v_fmac_f32_e64 v66, -v52, v60
  1171c: v_fmac_f32_e64 v67, -v52, v61
  11724: v_fmac_f32_e64 v68, -v52, v65
  1172c: v_log_f32_e32 v55, v55
  11730: v_fmac_f32_e32 v29, v53, v28
  11734: v_fma_f32 v53, -s13, s13, 1.0
  1173c: v_fma_f32 v57, -v57, v57, 1.0
  11744: v_fma_f32 v58, -v58, v58, 1.0
  1174c: v_log_f32_e32 v62, v62
  11750: v_mul_legacy_f32_e32 v36, 0x3fc00000, v36            ; 0x3fc00000=1.5f
  11758: v_fma_f32 v60, -v60, v60, 1.0
  11760: v_fma_f32 v61, -v61, v61, 1.0
  11768: v_mul_legacy_f32_e32 v29, v29, v44
  1176c: v_log_f32_e32 v63, v63
  11770: v_mul_legacy_f32_e32 v52, 0x3fc00000, v55            ; 0x3fc00000=1.5f
  11778: v_fma_f32 v59, -v59, v59, 1.0
  11780: s_xor_b32 s1, s1, -1
  11784: s_waitcnt lgkmcnt(0)
  11788: v_mul_legacy_f32_e32 v70, s9, v29
  1178c: v_log_f32_e32 v56, v56
  11790: v_mul_legacy_f32_e32 v62, 0x3fc00000, v62            ; 0x3fc00000=1.5f
  11798: v_exp_f32_e32 v36, v36
  1179c: v_mul_legacy_f32_e32 v63, 0x3fc00000, v63            ; 0x3fc00000=1.5f
  117a4: v_mul_legacy_f32_e32 v55, 0x3fc00000, v56            ; 0x3fc00000=1.5f
  117ac: v_log_f32_e32 v56, v66
  117b0: v_log_f32_e32 v66, v67
  117b4: v_log_f32_e32 v67, v68
  117b8: v_mul_legacy_f32_e32 v56, 0x3fc00000, v56            ; 0x3fc00000=1.5f
  117c0: v_fma_f32 v68, v17, v26, 1.0
  117c8: v_mul_legacy_f32_e32 v26, v38, v26
  117cc: v_exp_f32_e32 v52, v52
  117d0: v_mul_legacy_f32_e32 v66, 0x3fc00000, v66            ; 0x3fc00000=1.5f
  117d8: v_mul_legacy_f32_e32 v28, v68, v21
  117dc: v_log_f32_e32 v64, v64
  117e0: v_mul_legacy_f32_e32 v67, 0x3fc00000, v67            ; 0x3fc00000=1.5f
  117e8: v_exp_f32_e32 v62, v62
  117ec: v_exp_f32_e32 v63, v63
  117f0: v_mul_legacy_f32_e32 v64, 0x3fc00000, v64            ; 0x3fc00000=1.5f
  117f8: v_exp_f32_e32 v55, v55
  117fc: v_rcp_f32_e32 v52, v52
  11800: v_rcp_f32_e32 v36, v36
  11804: v_exp_f32_e32 v56, v56
  11808: v_mul_legacy_f32_e32 v52, v53, v52
  1180c: v_mul_legacy_f32_e32 v53, v16, v28
  11810: v_exp_f32_e32 v66, v66
  11814: v_mul_legacy_f32_e32 v25, v25, v36
  11818: v_fma_f32 v36, -s14, s14, 1.0
  11820: v_mul_legacy_f32_e32 v52, 0x3da2f983, v52            ; 0x3da2f983=0.07957747f
  11828: v_exp_f32_e32 v67, v67
  1182c: v_mul_legacy_f32_e32 v69, 0x3da2f983, v25            ; 0x3da2f983=0.07957747f
  11834: v_rcp_f32_e32 v62, v62
  11838: v_rcp_f32_e32 v63, v63
  1183c: v_exp_f32_e32 v64, v64
  11840: v_mul_legacy_f32_e32 v25, v57, v62
  11844: v_mul_legacy_f32_e32 v62, v21, v54
  11848: v_mul_legacy_f32_e32 v57, v37, v26
  1184c: v_rcp_f32_e32 v55, v55
  11850: v_mul_legacy_f32_e32 v58, v58, v63
  11854: v_fma_f32 v63, -v65, v65, 1.0
  1185c: v_mul_legacy_f32_e32 v65, s8, v29
  11860: v_mul_legacy_f32_e32 v29, s10, v29
  11864: v_rcp_f32_e32 v56, v56
  11868: v_fmac_f32_e32 v52, 0x3d22f983, v58                  ; 0x3d22f983=0.03978873f
  11870: v_mul_legacy_f32_e32 v58, v37, v62
  11874: v_fmac_f32_e32 v69, 0x3d22f983, v25                  ; 0x3d22f983=0.03978873f
  1187c: v_mul_legacy_f32_e32 v25, v16, v62
  11880: v_rcp_f32_e32 v66, v66
  11884: v_mul_legacy_f32_e32 v36, v36, v55
  11888: v_mul_legacy_f32_e32 v55, v37, v28
  1188c: v_mul_legacy_f32_e32 v28, v51, v28
  11890: v_mul_legacy_f32_e32 v29, s3, v29
  11894: v_rcp_f32_e32 v67, v67
  11898: v_mul_legacy_f32_e32 v56, v60, v56
  1189c: v_mul_legacy_f32_e32 v36, 0x3da2f983, v36            ; 0x3da2f983=0.07957747f
  118a4: v_rcp_f32_e32 v64, v64
  118a8: v_mul_legacy_f32_e32 v60, v61, v66
  118ac: v_mul_legacy_f32_e32 v66, v51, v21
  118b0: v_fmac_f32_e32 v69, 0x3ca2f983, v56                  ; 0x3ca2f983=0.01989437f
  118b8: v_exp_f32_e32 v44, v53
  118bc: v_mul_legacy_f32_e32 v61, v63, v67
  118c0: v_mul_legacy_f32_e32 v63, v37, v21
  118c4: v_mul_legacy_f32_e32 v37, v37, v38
  118c8: v_fmac_f32_e32 v52, 0x3ca2f983, v60                  ; 0x3ca2f983=0.01989437f
  118d0: v_exp_f32_e32 v53, v55
  118d4: v_mul_legacy_f32_e32 v55, v16, v26
  118d8: v_mul_legacy_f32_e32 v59, v59, v64
  118dc: v_mul_legacy_f32_e32 v26, v51, v26
  118e0: v_exp_f32_e32 v58, v58
  118e4: v_sub_f32_e32 v44, 1.0, v44
  118e8: v_fmac_f32_e32 v36, 0x3d22f983, v59                  ; 0x3d22f983=0.03978873f
  118f0: v_mul_legacy_f32_e32 v59, v51, v62
  118f4: v_exp_f32_e32 v28, v28
  118f8: v_sub_f32_e32 v53, 1.0, v53
  118fc: v_fmac_f32_e32 v36, 0x3ca2f983, v61                  ; 0x3ca2f983=0.01989437f
  11904: v_exp_f32_e32 v55, v55
  11908: v_sub_f32_e32 v58, 1.0, v58
  1190c: v_exp_f32_e32 v37, v37
  11910: v_sub_f32_e32 v28, 1.0, v28
  11914: v_exp_f32_e32 v64, v26
  11918: v_mul_legacy_f32_e32 v26, v16, v21
  1191c: v_mul_legacy_f32_e32 v16, v16, v38
  11920: v_mul_legacy_f32_e32 v38, v51, v38
  11924: v_mul_legacy_f32_e32 v44, v55, v44
  11928: v_exp_f32_e32 v57, v57
  1192c: v_mul_legacy_f32_e32 v37, v37, v58
  11930: v_mul_legacy_f32_e32 v58, s3, v65
  11934: v_mul_legacy_f32_e32 v55, s3, v70
  11938: v_exp_f32_e32 v51, v59
  1193c: v_mul_legacy_f32_e32 v28, v64, v28
  11940: v_rcp_f32_e32 v62, v68
  11944: v_mul_legacy_f32_e32 v53, v57, v53
  11948: v_exp_f32_e32 v67, v25
  1194c: v_sub_f32_e32 v51, 1.0, v51
  11950: v_exp_f32_e32 v21, v26
  11954: v_mul_legacy_f32_e64 v44, v44, v62 clamp
  1195c: v_mul_legacy_f32_e64 v28, v28, v62 clamp
  11964: v_exp_f32_e32 v25, v63
  11968: v_sub_f32_e32 v59, 1.0, v67
  1196c: v_exp_f32_e32 v16, v16
  11970: v_sub_f32_e64 v63, 1.0, v21 clamp
  11978: v_exp_f32_e32 v26, v66
  1197c: v_sub_f32_e64 v66, 1.0, v25 clamp
  11984: v_exp_f32_e32 v38, v38
  11988: v_mul_legacy_f32_e32 v16, v16, v59
  1198c: v_rcp_f32_e32 v54, v54
  11990: v_sub_f32_e64 v59, 1.0, v26 clamp
  11998: v_mul_legacy_f32_e64 v16, v16, v54 clamp
  119a0: s_waitcnt vmcnt(0)
  119a4: v_mul_legacy_f32_e32 v15, v29, v15
  119a8: v_mul_legacy_f32_e32 v13, v58, v13
  119ac: v_mul_legacy_f32_e32 v14, v55, v14
  119b0: v_mul_legacy_f32_e64 v29, v53, v62 clamp
  119b8: v_mul_legacy_f32_e32 v15, v15, v36
  119bc: v_mul_legacy_f32_e32 v13, v13, v69
  119c0: v_mul_legacy_f32_e32 v14, v14, v52
  119c4: v_mul_legacy_f32_e32 v36, v38, v51
  119c8: v_mul_legacy_f32_e32 v13, v13, v44
  119cc: v_mul_legacy_f32_e32 v44, v14, v29
  119d0: v_mul_legacy_f32_e32 v14, v15, v28
  119d4: v_mul_legacy_f32_e64 v15, v37, v54 clamp
  119dc: v_mul_legacy_f32_e64 v29, v36, v54 clamp
  119e4: v_fmac_f32_e32 v13, v63, v50
  119e8: v_fmac_f32_e32 v44, v66, v49
  119ec: v_fmac_f32_e32 v14, v59, v48
  119f0: v_fmac_f32_e32 v13, v16, v41
  119f4: v_fmac_f32_e32 v44, v15, v42
  119f8: v_fmac_f32_e32 v14, v29, v43
  119fc: v_mul_legacy_f32_e32 v27, v13, v40
  11a00: v_mul_legacy_f32_e32 v38, v44, v19
  11a04: v_mul_legacy_f32_e32 v19, v14, v39
  11a08: s_and_saveexec_b32 s1, s1
  11a0c: s_cbranch_execz 21                                   ; -> L_11a64
  11a10: v_mul_legacy_f32_e64 v13, v17, -v20
  11a18: v_fma_f32 v14, -v13, v13, 1.0
  11a20: v_fma_f32 v14, 0xbfa947ae, v14, 1.0                  ; 0xbfa947ae=-1.3225f
  11a2c: v_sqrt_f32_e32 v15, v14
  11a30: v_cmp_le_f32_e32 vcc_lo, 0, v14
  11a34: v_fmac_f32_e32 v15, 0x3f933333, v13                  ; 0x3f933333=1.15f
  11a3c: v_mul_legacy_f32_e32 v13, v15, v20
  11a40: v_fmac_f32_e32 v13, 0xbf933333, v12                  ; 0xbf933333=-1.15f
  11a48: v_cndmask_b32_e32 v12, 0, v13, vcc_lo
  11a4c: v_cmp_lg_f32_e32 vcc_lo, 0, v12
  11a50: v_cndmask_b32_e64 v12, 0, 1.0, vcc_lo
  11a58: v_mul_legacy_f32_e32 v21, v12, v21
  11a5c: v_mul_legacy_f32_e32 v25, v12, v25
  11a60: v_mul_legacy_f32_e32 v26, v12, v26
L_11a64:
  11a64: s_mov_b32 exec_lo, s1
  11a68: s_and_b32 vcc_lo, exec_lo, s0
  11a6c: s_cbranch_vccnz 24                                   ; -> L_11ad0
  11a70: v_mul_legacy_f32_e32 v12, v20, v17
  11a74: s_mov_b32 s1, 0x3f7ae148                             ; 0x3f7ae148=0.98f
  11a7c: v_max_f32_e32 v12, 0x38d1b717, v12                   ; 0x38d1b717=0.0001f
  11a84: v_sub_f32_e32 v12, 1.0, v12
  11a88: v_mul_legacy_f32_e32 v13, v12, v12
  11a8c: v_mul_legacy_f32_e32 v13, v13, v13
  11a90: v_mul_legacy_f32_e32 v12, v13, v12
  11a94: v_fma_f32 v16, v12, s1, 0x3ca3d70a                   ; 0x3ca3d70a=0.02f
  11aa0: v_fma_f32 v12, 0xbf7ae148, v12, s1                   ; 0xbf7ae148=-0.98f
  11aac: v_mul_legacy_f32_e32 v14, v16, v46
  11ab0: v_mul_legacy_f32_e32 v15, v16, v47
  11ab4: v_mul_legacy_f32_e32 v13, v16, v45
  11ab8: v_fmac_f32_e32 v14, v12, v19
  11abc: v_fmac_f32_e32 v15, v12, v38
  11ac0: v_fmac_f32_e32 v13, v12, v27
  11ac4: v_mov_b32_e32 v19, v14
  11ac8: v_mov_b32_e32 v38, v15
  11acc: v_mov_b32_e32 v27, v13
L_11ad0:
  11ad0: s_mov_b32 exec_lo, s64
  11ad4: v_fma_f32 v12, v21, v34, v27
  11adc: v_fma_f32 v13, v25, v35, v38
  11ae4: v_fma_f32 v15, v26, v30, v19
  11aec: v_fmac_f32_e32 v34, v27, v31
  11af0: v_fmac_f32_e32 v30, v19, v32
  11af4: v_fmac_f32_e32 v35, v38, v33
  11af8: v_mul_legacy_f32_e32 v16, v33, v24
  11afc: v_mul_legacy_f32_e32 v23, v31, v23
  11b00: v_cndmask_b32_e64 v12, v34, v12, s0
  11b08: v_cndmask_b32_e64 v29, v30, v15, s0
  11b10: v_cndmask_b32_e64 v19, v35, v13, s0
  11b18: v_mul_legacy_f32_e32 v15, v32, v22
  11b1c: v_fmac_f32_e32 v12, v23, v21
  11b20: v_fmac_f32_e32 v19, v16, v25
  11b24: v_fmac_f32_e32 v29, v15, v26
  11b28: v_mov_b32_e32 v23, v12
  11b2c: v_mov_b32_e32 v24, v19
  11b30: v_mov_b32_e32 v22, v29
L_11b34:
  11b34: s_mov_b32 exec_lo, s84
  11b38: s_and_b32 s1, s96, 64
  11b3c: s_cmp_eq_u32 s1, 0
  11b40: s_cbranch_scc1 9                                     ; -> L_11b68
  11b44: v_cmp_lg_f32_e32 vcc_lo, 0, v8
  11b48: v_cmp_lg_f32_e64 s1, 0, v9
  11b50: s_or_b32 s1, vcc_lo, s1
  11b54: v_cmp_lg_f32_e32 vcc_lo, 0, v7
  11b58: s_or_b32 vcc_lo, s1, vcc_lo
  11b5c: v_cndmask_b32_e32 v23, v23, v8, vcc_lo
  11b60: v_cndmask_b32_e32 v24, v24, v9, vcc_lo
  11b64: v_cndmask_b32_e32 v22, v22, v7, vcc_lo
L_11b68:
  11b68: v_readlane_b32 s86, v112, 1
L_11b70:
  11b70: s_andn2_b32 exec_lo, s86, exec_lo
  11b74: s_cbranch_execz 0x15c2                               ; -> L_17280
  11b78: s_load_dwordx4 s[8:11], s[4:5], 0x280
  11b80: s_load_dwordx4 s[12:15], s[4:5], 0xbc0
  11b88: v_cndmask_b32_e64 v18, 0, 1.0, s95
  11b90: v_subrev_f32_e32 v19, s48, v26
  11b94: v_subrev_f32_e32 v21, s49, v27
  11b98: v_cmp_gt_f32_e64 s1, 0, v12
  11ba0: s_waitcnt lgkmcnt(0)
  11ba4: s_buffer_load_dwordx2 s[74:75], s[12:15], 0x918
  11bac: s_buffer_load_dwordx4 s[52:55], s[12:15], 0x3e0
  11bb4: s_waitcnt lgkmcnt(0)
  11bb8: s_buffer_load_dword s55, s[8:11], 0x71c
  11bc0: v_add_f32_e32 v40, s74, v16
  11bc4: v_mul_legacy_f32_e32 v20, v40, v40
  11bc8: s_and_saveexec_b32 s32, s1
  11bcc: s_cbranch_execz 97                                   ; -> L_11d54
  11bd0: s_load_dwordx4 s[24:27], s[4:5], 0x2e0
  11bd8: s_load_dwordx8 s[8:15], s[4:5], 0x520
  11be0: s_load_dwordx4 s[16:19], s[4:5], 0x220
  11be8: s_load_dwordx4 s[20:23], s[4:5], 0x280
  11bf0: v_rcp_f32_e64 v23, -v12
  11bf8: v_max_f32_e32 v22, 0, v16
  11bfc: s_movk_i32 s28, 0x92
  11c00: s_mov_b32 s29, 0xc00000
  11c08: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  11c10: s_mov_b32 s31, 0
  11c14: v_mul_legacy_f32_e32 v24, v22, v23
  11c18: v_fma_f32 v23, v24, v14, v19
  11c20: s_waitcnt lgkmcnt(0)
  11c24: s_buffer_load_dwordx2 s[2:3], s[24:27], 0x6ec
  11c2c: s_buffer_load_dwordx2 s[6:7], s[24:27], 0x6e0
  11c34: v_fma_f32 v22, v24, v13, v21
  11c3c: s_waitcnt lgkmcnt(0)
  11c40: v_mov_b32_e32 v24, s3
  11c44: v_fma_f32 v23, s6, v23, s2
  11c4c: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x258
  11c54: v_fmac_f32_e32 v24, s7, v22
  11c58: image_sample_lz v[22:24], v[23:24], s[8:15], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  11c60: s_waitcnt lgkmcnt(0)
  11c64: v_subrev_f32_e32 v31, s3, v21
  11c68: v_subrev_f32_e32 v32, s2, v19
  11c6c: s_buffer_load_dword s2, s[16:19], 8
  11c74: v_fma_f32 v31, v31, v31, v20
  11c7c: v_fmac_f32_e32 v31, v32, v32
  11c80: v_sqrt_f32_e32 v31, v31
  11c84: v_subrev_f32_e32 v31, s74, v31
  11c88: v_subrev_f32_e32 v31, s52, v31
  11c8c: v_mul_legacy_f32_e64 v31, v31, s54 clamp
  11c94: v_cmp_ge_f32_e32 vcc_lo, 0, v31
  11c98: s_and_b32 vcc_lo, exec_lo, vcc_lo
  11c9c: s_waitcnt vmcnt(0), lgkmcnt(0)
  11ca0: v_mul_legacy_f32_e32 v22, s2, v22
  11ca4: v_mul_legacy_f32_e32 v23, s2, v23
  11ca8: v_mul_legacy_f32_e32 v24, s2, v24
  11cac: s_cbranch_vccnz 41                                   ; -> L_11d54
  11cb0: v_cubema_f32 v31, v14, v13, v12
  11cb8: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  11cc0: s_load_dwordx8 s[16:23], s[4:5], 0xa40
  11cc8: v_cubetc_f32 v32, v14, v13, v12
  11cd0: v_mov_b32_e32 v35, 0x3fc00000                        ; 0x3fc00000=1.5f
  11cd8: v_rcp_f32_e64 v38, |v31|
  11ce0: v_cubesc_f32 v33, v14, v13, v12
  11ce8: v_cubeid_f32 v36, v14, v13, v12
  11cf0: s_mov_b32 s27, 0
  11cf4: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  11cfc: s_mov_b32 s25, 0xc00000
  11d04: s_movk_i32 s24, 0x92
  11d08: v_mad_f32 v34, v33, v38, v35
  11d10: v_mac_f32_e32 v35, v32, v38
  11d14: s_waitcnt lgkmcnt(0)
  11d18: image_sample_lz v[31:33], v[34:36], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  11d20: image_sample_lz v[36:38], v[34:36], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  11d28: s_waitcnt vmcnt(1)
  11d2c: v_mul_legacy_f32_e32 v31, s2, v31
  11d30: v_mul_legacy_f32_e32 v32, s2, v32
  11d34: v_mul_legacy_f32_e32 v33, s2, v33
  11d38: s_waitcnt vmcnt(0)
  11d3c: v_fmac_f32_e32 v31, v36, v22
  11d40: v_fmac_f32_e32 v32, v37, v23
  11d44: v_fmac_f32_e32 v33, v38, v24
  11d48: v_mov_b32_e32 v22, v31
  11d4c: v_mov_b32_e32 v23, v32
  11d50: v_mov_b32_e32 v24, v33
L_11d54:
  11d54: s_andn2_b32 exec_lo, s32, exec_lo
  11d58: s_cbranch_execz 0x125                                ; -> L_121f0
  11d5c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  11d64: v_mul_legacy_f32_e32 v34, v26, v26
  11d68: v_fmac_f32_e32 v34, v27, v27
  11d6c: v_fmac_f32_e32 v34, v25, v25
  11d70: s_waitcnt lgkmcnt(0)
  11d74: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x258
  11d7c: s_waitcnt lgkmcnt(0)
  11d80: v_subrev_f32_e32 v22, s3, v21
  11d84: v_subrev_f32_e32 v23, s2, v19
  11d88: v_fma_f32 v22, v22, v22, v20
  11d90: v_fmac_f32_e32 v22, v23, v23
  11d94: v_mov_b32_e32 v23, 0
  11d98: v_sqrt_f32_e32 v22, v22
  11d9c: v_subrev_f32_e32 v22, s74, v22
  11da0: v_subrev_f32_e32 v22, s52, v22
  11da4: v_mul_legacy_f32_e64 v24, v22, s54 clamp
  11dac: v_sqrt_f32_e32 v22, v34
  11db0: v_cmp_lt_f32_e32 vcc_lo, 0, v24
  11db4: s_and_b32 vcc_lo, exec_lo, vcc_lo
  11db8: s_cbranch_vccnz 5                                    ; -> L_11dd0
  11dbc: v_add_f32_e32 v23, 0xc2c80000, v22                   ; 0xc2c80000=-100f
  11dc4: v_mul_legacy_f32_e64 v23, 0x3ca3d70a, v23 clamp      ; 0x3ca3d70a=0.02f
L_11dd0:
  11dd0: v_mov_b32_e32 v24, 0
  11dd4: v_cmp_ge_f32_e32 vcc_lo, 0, v23
  11dd8: v_mov_b32_e32 v31, v24
  11ddc: v_mov_b32_e32 v32, v24
  11de0: s_and_b32 vcc_lo, exec_lo, vcc_lo
  11de4: s_cbranch_vccnz 0xb3                                 ; -> L_120b4
  11de8: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  11df0: v_mov_b32_e32 v33, 0
  11df4: v_mov_b32_e32 v38, v33
  11df8: v_mov_b32_e32 v32, v33
  11dfc: s_waitcnt lgkmcnt(0)
  11e00: s_buffer_load_dwordx2 s[2:3], s[8:11], 0xadc
  11e08: s_waitcnt lgkmcnt(0)
  11e0c: v_cvt_f32_u32_e32 v24, s2
  11e10: v_rcp_iflag_f32_e32 v34, v24
  11e14: v_fma_f32 v34, v34, 0.5, 1.0
  11e1c: v_mul_legacy_f32_e32 v37, s3, v34
  11e20: v_cmp_gt_f32_e64 s6, |v26|, v37
  11e28: v_cmp_gt_f32_e64 s7, |v27|, v37
  11e30: s_or_b32 s6, s6, s7
  11e34: s_and_b32 vcc_lo, exec_lo, s6
  11e38: s_cbranch_vccnz 0x9b                                 ; -> L_120a8
  11e3c: v_rcp_f32_e32 v31, v24
  11e40: s_sub_i32 s6, 0, s2
  11e44: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  11e4c: s_mov_b32 s23, 0
  11e50: v_rcp_f32_e32 v32, s3
  11e54: v_mul_legacy_f32_e32 v31, 0x4f7ffffe, v31
  11e5c: v_fma_f32 v33, v19, v32, 1.0
  11e64: v_cvt_u32_f32_e32 v31, v31
  11e68: v_fma_f32 v44, v24, v33, -0.5
  11e70: v_readfirstlane_b32 s3, v31
  11e74: v_fma_f32 v31, v21, v32, 1.0
  11e7c: s_waitcnt lgkmcnt(0)
  11e80: s_buffer_load_dword s8, s[8:11], 0xb10
  11e88: v_sub_f32_e64 v33, v14, v13 div:2
  11e90: v_cvt_i32_f32_e32 v32, v44
  11e94: s_mul_i32 s6, s6, s3
  11e98: v_fma_f32 v24, v24, v31, -0.5
  11ea0: s_mul_hi_u32 s6, s3, s6
  11ea4: v_fract_f32_e32 v44, v44
  11ea8: v_readfirstlane_b32 s12, v32
  11eac: s_add_i32 s3, s3, s6
  11eb0: v_cvt_i32_f32_e32 v31, v24
  11eb4: v_add_f32_e64 v32, v13, v14 div:2
  11ebc: v_fract_f32_e32 v24, v24
  11ec0: s_mul_hi_u32 s6, s12, s3
  11ec4: s_mul_i32 s6, s6, s2
  11ec8: v_readfirstlane_b32 s7, v31
  11ecc: s_sub_i32 s6, s12, s6
  11ed0: v_add_f32_e64 v31, |v14|, v12
  11ed8: s_sub_i32 s13, s6, s2
  11edc: s_cmp_le_u32 s2, s6
  11ee0: s_mul_hi_u32 s14, s7, s3
  11ee4: s_cselect_b32 s6, s13, s6
  11ee8: s_mul_i32 s14, s14, s2
  11eec: s_sub_i32 s13, s6, s2
  11ef0: s_cmp_le_u32 s2, s6
  11ef4: v_add_f32_e64 v31, v31, |v13|
  11efc: s_cselect_b32 s6, s13, s6
  11f00: s_sub_i32 s13, s7, s14
  11f04: s_waitcnt lgkmcnt(0)
  11f08: v_cvt_f32_u32_e32 v34, s8
  11f0c: s_sub_i32 s14, s13, s2
  11f10: s_cmp_le_u32 s2, s13
  11f14: v_rcp_f32_e32 v31, v31
  11f18: s_cselect_b32 s9, s14, s13
  11f1c: s_mul_i32 s22, s8, s2
  11f20: s_sub_i32 s10, s9, s2
  11f24: s_cmp_le_u32 s2, s9
  11f28: v_add_f32_e32 v35, -0.5, v34
  11f2c: s_cselect_b32 s20, s10, s9
  11f30: s_add_i32 s12, s12, 1
  11f34: v_cvt_f32_i32_e32 v36, s6
  11f38: s_mul_hi_u32 s9, s12, s3
  11f3c: v_fma_f32 v33, v33, v31, 0.5
  11f44: s_mul_i32 s9, s9, s2
  11f48: v_fma_f32 v31, v32, v31, 0.5
  11f50: s_sub_i32 s9, s12, s9
  11f54: s_sub_i32 s10, s9, s2
  11f58: s_cmp_le_u32 s2, s9
  11f5c: v_mul_legacy_f32_e32 v32, v33, v34
  11f60: s_cselect_b32 s9, s10, s9
  11f64: v_mul_legacy_f32_e32 v38, v31, v34
  11f68: s_sub_i32 s10, s9, s2
  11f6c: s_cmp_le_u32 s2, s9
  11f70: v_cvt_f32_u32_e32 v33, s22
  11f74: s_cselect_b32 s21, s10, s9
  11f78: s_add_i32 s7, s7, 1
  11f7c: s_load_dwordx4 s[16:19], s[4:5], 0x220
  11f84: s_mul_hi_u32 s3, s7, s3
  11f88: s_load_dwordx8 s[8:15], s[4:5], 0x880
  11f90: s_mul_i32 s3, s3, s2
  11f94: v_med3_f32 v37, v32, 0.5, v35
  11f9c: s_sub_i32 s3, s7, s3
  11fa0: v_cvt_f32_i32_e32 v31, s20
  11fa4: v_med3_f32 v35, v38, 0.5, v35
  11fac: v_rcp_iflag_f32_e32 v38, v33
  11fb0: s_sub_i32 s6, s3, s2
  11fb4: s_cmp_le_u32 s2, s3
  11fb8: v_fma_f32 v31, v34, v31, v37
  11fc0: s_cselect_b32 s3, s6, s3
  11fc4: v_fma_f32 v32, v34, v36, v35
  11fcc: v_cvt_f32_i32_e32 v33, s21
  11fd0: s_sub_i32 s6, s3, s2
  11fd4: s_cmp_le_u32 s2, s3
  11fd8: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  11fe0: s_cselect_b32 s2, s6, s3
  11fe4: v_fmac_f32_e32 v35, v34, v33
  11fe8: v_cvt_f32_i32_e32 v39, s2
  11fec: v_mul_legacy_f32_e32 v45, v32, v38
  11ff0: v_mul_legacy_f32_e32 v46, v31, v38
  11ff4: s_mov_b32 s21, 0xc00000
  11ffc: s_movk_i32 s20, 0x92
  12000: v_mul_legacy_f32_e32 v43, v35, v38
  12004: v_fmac_f32_e32 v37, v34, v39
  12008: s_waitcnt lgkmcnt(0)
  1200c: image_sample_lz v[31:33], v[45:46], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  12014: s_buffer_load_dword s2, s[16:19], 8
  1201c: image_sample_lz v[34:36], [v43,v46], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  12028: v_mul_legacy_f32_e32 v46, v37, v38
  1202c: image_sample_lz v[37:39], v[45:46], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  12034: image_sample_lz v[41:43], [v43,v46], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  12040: v_sub_f32_e32 v45, 1.0, v24
  12044: v_sub_f32_e32 v46, 1.0, v44
  12048: v_mul_legacy_f32_e32 v47, v45, v46
  1204c: v_mul_legacy_f32_e32 v45, v45, v44
  12050: v_mul_legacy_f32_e32 v46, v46, v24
  12054: v_mul_legacy_f32_e32 v24, v24, v44
  12058: s_waitcnt vmcnt(3)
  1205c: v_mul_legacy_f32_e32 v33, v33, v47
  12060: v_mul_legacy_f32_e32 v32, v32, v47
  12064: v_mul_legacy_f32_e32 v47, v31, v47
  12068: s_waitcnt vmcnt(2)
  1206c: v_fmac_f32_e32 v33, v36, v45
  12070: v_fmac_f32_e32 v32, v35, v45
  12074: v_fmac_f32_e32 v47, v34, v45
  12078: s_waitcnt vmcnt(1)
  1207c: v_fmac_f32_e32 v33, v39, v46
  12080: v_fmac_f32_e32 v32, v38, v46
  12084: v_fmac_f32_e32 v47, v37, v46
  12088: s_waitcnt vmcnt(0)
  1208c: v_fmac_f32_e32 v33, v43, v24
  12090: v_fmac_f32_e32 v32, v42, v24
  12094: v_fmac_f32_e32 v47, v41, v24
  12098: s_waitcnt lgkmcnt(0)
  1209c: v_mul_legacy_f32_e32 v33, s2, v33
  120a0: v_mul_legacy_f32_e32 v38, s2, v32
  120a4: v_mul_legacy_f32_e32 v32, s2, v47
L_120a8:
  120a8: v_mul_legacy_f32_e32 v32, v32, v23
  120ac: v_mul_legacy_f32_e32 v31, v38, v23
  120b0: v_mul_legacy_f32_e32 v24, v33, v23
L_120b4:
  120b4: v_cmp_eq_f32_e32 vcc_lo, 0, v32
  120b8: v_cmp_eq_f32_e64 s2, 0, v31
  120c0: v_cmp_eq_f32_e64 s3, 0, v24
  120c8: s_and_b32 s2, vcc_lo, s2
  120cc: s_and_b32 s2, s2, s3
  120d0: v_cndmask_b32_e64 v23, v23, 0, s2
  120d8: s_mov_b32 s2, exec_lo
  120dc: v_cmpx_gt_f32_e32 1.0, v23
  120e0: s_cbranch_execz 39                                   ; -> L_12180
  120e4: s_load_dwordx4 s[16:19], s[4:5], 0x220
  120ec: s_load_dwordx8 s[8:15], s[4:5], 0xb40
  120f4: v_cubema_f32 v33, v14, v13, v12
  120fc: v_cubetc_f32 v34, v14, v13, v12
  12104: v_mov_b32_e32 v37, 0x3fc00000                        ; 0x3fc00000=1.5f
  1210c: v_cubesc_f32 v36, v14, v13, v12
  12114: v_cubeid_f32 v38, v14, v13, v12
  1211c: v_rcp_f32_e64 v35, |v33|
  12124: s_mov_b32 s23, 0
  12128: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  12130: s_mov_b32 s21, 0xc00000
  12138: s_movk_i32 s20, 0x92
  1213c: v_sub_f32_e32 v23, 1.0, v23
  12140: v_mad_f32 v36, v36, v35, v37
  12148: v_mac_f32_e32 v37, v34, v35
  1214c: s_waitcnt lgkmcnt(0)
  12150: s_buffer_load_dword s3, s[16:19], 8
  12158: image_sample_lz v[36:38], v[36:38], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  12160: s_waitcnt vmcnt(0)
  12164: v_mul_legacy_f32_e32 v33, v36, v23
  12168: v_mul_legacy_f32_e32 v34, v37, v23
  1216c: v_mul_legacy_f32_e32 v23, v38, v23
  12170: s_waitcnt lgkmcnt(0)
  12174: v_fmac_f32_e32 v32, s3, v33
  12178: v_fmac_f32_e32 v31, s3, v34
  1217c: v_fmac_f32_e32 v24, s3, v23
L_12180:
  12180: s_mov_b32 exec_lo, s2
  12184: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1218c: v_sub_f32_e64 v23, 1.0, s55
  12194: s_waitcnt lgkmcnt(0)
  12198: s_buffer_load_dword s3, s[8:11], 0x720
  121a0: s_buffer_load_dword s2, s[8:11], 0x728
  121a8: s_waitcnt lgkmcnt(0)
  121ac: v_rcp_f32_e32 v33, s3
  121b0: v_and_b32_e32 v34, 0x7fffffff, v33
  121b8: v_cmp_class_f32_e64 vcc_lo, v33, 0x204
  121c4: v_cndmask_b32_e32 v33, v33, v34, vcc_lo
  121c8: v_mul_legacy_f32_e64 v22, v33, v22 clamp
  121d0: v_fma_f32 v33, v22, v23, s55
  121d8: v_mul_legacy_f32_e32 v22, v33, v32
  121dc: v_mul_legacy_f32_e32 v23, v33, v31
  121e0: v_mul_legacy_f32_e32 v24, v33, v24
  121e4: v_mul_legacy_f32_e32 v22, s2, v22
  121e8: v_mul_legacy_f32_e32 v23, s2, v23
  121ec: v_mul_legacy_f32_e32 v24, s2, v24
L_121f0:
  121f0: s_mov_b32 exec_lo, s32
  121f4: s_load_dwordx4 s[8:11], s[72:73], 0x220
  121fc: s_waitcnt lgkmcnt(0)
  12200: s_buffer_load_dword s84, s[8:11], 84
  12208: s_waitcnt lgkmcnt(0)
  1220c: s_and_b32 s2, s84, 0x400020
  12214: s_cmp_eq_u32 s2, 0
  12218: s_cbranch_scc1 0x1262                                ; -> L_16ba4
  1221c: v_rcp_f32_e32 v31, v12
  12220: v_add_f32_e32 v32, s50, v15
  12224: v_cmp_lg_f32_e32 vcc_lo, 0, v12
  12228: v_add_f32_e64 v37, s75, s75
  12230: s_and_b32 s2, s84, 32
  12234: v_sub_f32_e32 v32, v32, v25
  12238: s_cmp_eq_u32 s2, 0
  1223c: v_cndmask_b32_e32 v31, 0, v31, vcc_lo
  12240: v_mul_legacy_f32_e32 v31, v32, v31
  12244: v_mov_b32_e32 v32, 0
  12248: v_max_f32_e32 v38, 0x38d1b717, v31                   ; 0x38d1b717=0.0001f
  12250: v_mov_b32_e32 v31, 1.0
  12254: v_mov_b32_e32 v35, v32
  12258: v_mov_b32_e32 v36, v32
  1225c: v_mov_b32_e32 v33, v31
  12260: v_mov_b32_e32 v34, v31
  12264: s_cbranch_scc1 0x7bf                                 ; -> L_14164
  12268: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  12270: v_mul_legacy_f32_e32 v31, v27, v27
  12274: s_and_b32 s2, s1, s0
  12278: v_fmac_f32_e32 v31, v26, v26
  1227c: v_fmac_f32_e32 v31, v25, v25
  12280: v_sqrt_f32_e32 v31, v31
  12284: s_waitcnt lgkmcnt(0)
  12288: s_buffer_load_dwordx4 s[8:11], s[8:11], 0xb70
  12290: s_waitcnt lgkmcnt(0)
  12294: v_fma_f32 v31, v31, s10, s11 clamp
  1229c: v_fma_f32 v32, v37, s8, s9 clamp
  122a4: v_mul_legacy_f32_e32 v39, v31, v32
  122a8: v_mov_b32_e32 v31, 1.0
  122ac: v_mov_b32_e32 v32, 0
  122b0: v_cmp_eq_f32_e32 vcc_lo, 0, v39
  122b4: v_mov_b32_e32 v34, v31
  122b8: v_mov_b32_e32 v36, v32
  122bc: v_mov_b32_e32 v35, v32
  122c0: v_mov_b32_e32 v33, v31
  122c4: s_or_b32 s2, s2, vcc_lo
  122c8: s_xor_b32 s2, s2, -1
  122cc: s_and_saveexec_b32 s75, s2
  122d0: s_cbranch_execz 0x792                                ; -> L_1411c
  122d4: s_andn2_b32 vcc_lo, exec_lo, s0
  122d8: s_cbranch_vccnz 5                                    ; -> L_122f0
  122dc: v_mov_b32_e32 v33, v37
  122e0: v_fmac_f32_e32 v25, v38, v12
  122e4: v_fmac_f32_e32 v27, v38, v13
  122e8: v_fmac_f32_e32 v26, v38, v14
  122ec: s_branch 2                                           ; -> L_122f8
L_122f0:
  122f0: v_cndmask_b32_e64 v33, v37, v38, s1
L_122f8:
  122f8: s_load_dwordx4 s[8:11], s[4:5], 0x280
  12300: v_mul_legacy_f32_e32 v47, v13, v13
  12304: v_add_f32_e64 v35, s52, s74
  1230c: v_fmac_f32_e32 v47, v14, v14
  12310: v_fmac_f32_e32 v47, v12, v12
  12314: v_mul_legacy_f32_e32 v43, 4.0, v47
  12318: v_cmp_eq_f32_e64 s2, 0, v47
  12320: s_waitcnt lgkmcnt(0)
  12324: s_buffer_load_dwordx2 s[6:7], s[8:11], 0x258
  1232c: s_waitcnt lgkmcnt(0)
  12330: v_subrev_f32_e32 v31, s7, v21
  12334: v_subrev_f32_e32 v32, s6, v19
  12338: v_fma_f32 v34, v31, v31, v20
  12340: v_mul_legacy_f32_e32 v31, v31, v13
  12344: v_fmac_f32_e32 v34, v32, v32
  12348: v_fmac_f32_e32 v31, v32, v14
  1234c: v_sqrt_f32_e32 v32, v34
  12350: v_fmac_f32_e64 v34, -v35, v35
  12358: v_fmac_f32_e64 v31, v40, v12 mul:2
  12360: v_mul_legacy_f32_e32 v34, v43, v34
  12364: v_subrev_f32_e32 v32, s74, v32
  12368: v_fma_f32 v36, v31, v31, -v34
  12370: v_subrev_f32_e32 v34, s52, v32
  12374: v_mov_b32_e32 v32, -1.0
  12378: v_cmp_gt_f32_e32 vcc_lo, 0, v36
  1237c: v_mul_legacy_f32_e64 v34, v34, s54 clamp
  12384: v_mov_b32_e32 v35, v32
  12388: s_or_b32 s3, s2, vcc_lo
  1238c: s_xor_b32 s3, s3, -1
  12390: s_and_saveexec_b32 s3, s3
  12394: v_sqrt_f32_e32 v32, v36
  12398: v_add_f32_e32 v35, v47, v47
  1239c: v_rcp_f32_e32 v36, v35
  123a0: v_sub_f32_e64 v35, -v31, v32
  123a8: v_sub_f32_e32 v31, v32, v31
  123ac: v_mul_legacy_f32_e32 v35, v35, v36
  123b0: v_mul_legacy_f32_e32 v32, v31, v36
  123b4: s_mov_b32 exec_lo, s3
  123b8: v_cmp_ge_f32_e32 vcc_lo, 0, v34
  123bc: v_cmp_lt_f32_e64 s3, 0, v34
  123c4: s_and_b32 vcc_lo, exec_lo, vcc_lo
  123c8: s_cbranch_vccnz 5                                    ; -> L_123e0
  123cc: v_min_f32_e32 v31, v35, v32
  123d0: v_cmp_gt_f32_e32 vcc_lo, 0, v31
  123d4: v_cndmask_b32_e32 v32, v31, v37, vcc_lo
  123d8: v_mov_b32_e32 v31, 0
  123dc: s_branch 2                                           ; -> L_123e8
L_123e0:
  123e0: v_max_f32_e32 v31, v35, v32
  123e4: v_mov_b32_e32 v32, v37
L_123e8:
  123e8: v_min_f32_e32 v34, v32, v33
  123ec: v_cndmask_b32_e64 v35, v31, v33, s3
  123f4: v_mov_b32_e32 v32, 0
  123f8: v_mov_b32_e32 v31, 1.0
  123fc: s_mov_b32 s85, exec_lo
  12400: v_cndmask_b32_e64 v40, 0, v34, s3
  12408: v_min_f32_e32 v41, v35, v33
  1240c: v_mov_b32_e32 v35, v32
  12410: v_mov_b32_e32 v33, v31
  12414: v_mov_b32_e32 v34, v31
  12418: v_mov_b32_e32 v36, v32
  1241c: v_cmpx_lt_f32_e32 v40, v41
  12420: s_cbranch_execz 0x73e                                ; -> L_1411c
  12424: v_subrev_f32_e32 v27, s49, v27
  12428: v_subrev_f32_e32 v31, s48, v26
  1242c: v_subrev_f32_e32 v25, s50, v25
  12430: v_add_f32_e64 v36, s53, s74
  12438: v_subrev_f32_e32 v26, s7, v27
  1243c: v_subrev_f32_e32 v32, s6, v31
  12440: v_add_f32_e32 v35, s74, v25
  12444: v_mul_legacy_f32_e32 v34, v26, v26
  12448: v_mul_legacy_f32_e32 v33, v26, v13
  1244c: v_fmac_f32_e32 v34, v32, v32
  12450: v_fmac_f32_e32 v33, v32, v14
  12454: v_fmac_f32_e32 v34, v35, v35
  12458: v_fmac_f32_e64 v33, v35, v12 mul:2
  12460: v_fmac_f32_e64 v34, -v36, v36
  12468: v_mul_legacy_f32_e32 v26, v43, v34
  1246c: v_fma_f32 v34, v33, v33, -v26
  12474: v_mov_b32_e32 v26, -1.0
  12478: v_cmp_gt_f32_e32 vcc_lo, 0, v34
  1247c: v_mov_b32_e32 v32, v26
  12480: s_or_b32 s3, s2, vcc_lo
  12484: s_xor_b32 s3, s3, -1
  12488: s_and_saveexec_b32 s3, s3
  1248c: v_sqrt_f32_e32 v26, v34
  12490: v_add_f32_e32 v32, v47, v47
  12494: v_rcp_f32_e32 v34, v32
  12498: v_sub_f32_e64 v32, -v33, v26
  124a0: v_sub_f32_e32 v35, v26, v33
  124a4: v_mul_legacy_f32_e32 v32, v32, v34
  124a8: v_mul_legacy_f32_e32 v26, v35, v34
  124ac: s_mov_b32 exec_lo, s3
  124b0: s_load_dwordx4 s[8:11], s[4:5], 0xb80
  124b8: v_mov_b32_e32 v33, -1.0
  124bc: v_mov_b32_e32 v34, v33
  124c0: s_waitcnt lgkmcnt(0)
  124c4: s_buffer_load_dwordx4 s[8:11], s[8:11], 32
  124cc: s_waitcnt lgkmcnt(0)
  124d0: v_fma_f32 v36, 0x3a83126f, v27, -s10                 ; 0x3a83126f=0.001f
  124dc: v_fma_f32 v45, 0x3a83126f, v25, -s11                 ; 0x3a83126f=0.001f
  124e8: v_fma_f32 v44, 0x3a83126f, v31, -s9                  ; 0x3a83126f=0.001f
  124f4: v_mul_legacy_f32_e32 v46, v36, v36
  124f8: v_add_f32_e32 v45, s8, v45
  124fc: v_mul_legacy_f32_e32 v35, v36, v13
  12500: v_fmac_f32_e32 v46, v44, v44
  12504: v_fmac_f32_e32 v35, v44, v14
  12508: v_fmac_f32_e32 v46, v45, v45
  1250c: v_fmac_f32_e64 v35, v45, v12 mul:2
  12514: v_fmac_f32_e64 v46, -s8, s8
  1251c: v_mul_legacy_f32_e32 v36, v43, v46
  12520: v_fma_f32 v36, v35, v35, -v36
  12528: v_cmp_gt_f32_e32 vcc_lo, 0, v36
  1252c: s_or_b32 s2, s2, vcc_lo
  12530: s_xor_b32 s2, s2, -1
  12534: s_and_saveexec_b32 s2, s2
  12538: v_sqrt_f32_e32 v33, v36
  1253c: v_add_f32_e32 v34, v47, v47
  12540: v_rcp_f32_e32 v36, v34
  12544: v_sub_f32_e64 v34, -v35, v33
  1254c: v_sub_f32_e32 v33, v33, v35
  12550: v_mul_legacy_f32_e32 v34, v34, v36
  12554: v_mul_legacy_f32_e32 v33, v33, v36
  12558: s_mov_b32 exec_lo, s2
  1255c: v_mul_legacy_f32_e32 v34, 0x447a0000, v34            ; 0x447a0000=1000f
  12564: v_mul_legacy_f32_e32 v35, 0x447a0000, v33            ; 0x447a0000=1000f
  1256c: v_cmp_lt_f32_e32 vcc_lo, 0, v34
  12570: v_cmp_lt_f32_e64 s2, 0, v35
  12578: s_and_b32 s2, vcc_lo, s2
  1257c: s_and_saveexec_b32 s2, s2
  12580: s_cbranch_execz 14                                   ; -> L_125bc
  12584: s_load_dwordx4 s[8:11], s[72:73], 0xe0
  1258c: s_mov_b32 s3, exec_lo
  12590: s_waitcnt lgkmcnt(0)
  12594: s_buffer_load_dword s8, s[8:11], 56
  1259c: s_waitcnt lgkmcnt(0)
  125a0: v_cmpx_lt_f32_e32 s8, v41
  125a4: v_min3_f32 v33, v41, v34, v35
  125ac: v_mov_b32_e32 v34, 0
  125b0: s_andn2_b32 exec_lo, s3, exec_lo
  125b4: v_mov_b32_e32 v34, 1
  125b8: s_mov_b32 exec_lo, s3
L_125bc:
  125bc: s_andn2_b32 exec_lo, s2, exec_lo
  125c0: v_mov_b32_e32 v34, 1
  125c4: s_mov_b32 exec_lo, s2
  125c8: s_mov_b32 s3, exec_lo
  125cc: v_cmpx_ne_u32_e32 0, v34
  125d0: v_max_f32_e32 v35, v32, v26
  125d4: v_cmp_lt_f32_e64 s2, 0, v26
  125dc: v_cmp_lt_f32_e32 vcc_lo, 0, v32
  125e0: v_min_f32_e32 v26, v41, v35
  125e4: s_or_b32 vcc_lo, vcc_lo, s2
  125e8: v_cndmask_b32_e32 v33, 0, v26, vcc_lo
  125ec: s_mov_b32 exec_lo, s3
  125f0: s_load_dwordx4 s[12:15], s[4:5], 0xb80
  125f8: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  12600: v_rsq_f32_e32 v35, v47
  12604: s_waitcnt lgkmcnt(0)
  12608: s_buffer_load_dwordx4 s[8:11], s[16:19], 0x490
  12610: s_buffer_load_dword s2, s[16:19], 0x808
  12618: s_buffer_load_dwordx4 s[36:39], s[12:15], 0xb4
  12620: s_buffer_load_dwordx4 s[32:35], s[12:15], 0xe0
  12628: s_waitcnt lgkmcnt(0)
  1262c: v_min_f32_e32 v32, s2, v33
  12630: s_mov_b32 s2, exec_lo
  12634: v_sub_f32_e32 v26, v32, v40
  12638: v_mul_legacy_f32_e32 v33, 0x3ba3d70a, v26            ; 0x3ba3d70a=0.005f
  12640: v_rndne_f32_e32 v33, v33
  12644: v_max_f32_e32 v33, 1.0, v33
  12648: v_rcp_f32_e32 v33, v33
  1264c: v_mul_legacy_f32_e32 v33, v26, v33
  12650: v_max_f32_e32 v26, 0x3c23d70a, v26                   ; 0x3c23d70a=0.01f
  12658: v_max_f32_e32 v33, 0x358637bd, v33                   ; 0x358637bd=1e-06f
  12660: v_min_f32_e32 v33, v33, v26
  12664: v_fma_f32 v26, 0.5, v33, v40
  1266c: v_min_f32_e32 v26, v26, v32
  12670: v_fma_f32 v58, v26, v13, v27
  12678: v_fma_f32 v57, v26, v14, v31
  12680: v_fma_f32 v34, v26, v12, v25
  12688: v_mul_legacy_f32_e32 v26, v35, v14
  1268c: v_subrev_f32_e32 v36, s7, v58
  12690: v_subrev_f32_e32 v47, s6, v57
  12694: v_add_f32_e32 v43, s74, v34
  12698: v_mul_legacy_f32_e32 v42, v36, v36
  1269c: v_mul_legacy_f32_e32 v36, v35, v13
  126a0: v_fmac_f32_e32 v42, v47, v47
  126a4: v_mul_legacy_f32_e32 v44, s9, v36
  126a8: v_mul_legacy_f32_e64 v36, s32, v40 clamp
  126b0: v_fmac_f32_e32 v42, v43, v43
  126b4: v_mul_legacy_f32_e32 v43, v35, v12
  126b8: v_fmac_f32_e32 v44, s8, v26
  126bc: v_sub_f32_e32 v26, s37, v36
  126c0: v_sqrt_f32_e32 v35, v42
  126c4: v_fmac_f32_e32 v44, s10, v43
  126c8: v_mul_legacy_f32_e32 v42, s38, v26
  126cc: v_med3_f32 v26, v44, -1.0, 1.0
  126d4: v_subrev_f32_e32 v45, s74, v35
  126d8: v_cmpx_gt_f32_e32 s37, v36
  126dc: v_add_f32_e32 v42, v42, v36
  126e0: v_mul_legacy_f32_e32 v36, s37, v36
  126e4: v_rcp_f32_e32 v42, v42
  126e8: v_mul_legacy_f32_e32 v42, v36, v42
  126ec: s_andn2_b32 exec_lo, s2, exec_lo
  126f0: v_sub_f32_e32 v43, 0x3f800008, v36                   ; 0x3f800008=1.000001f
  126f8: v_add_f32_e32 v36, -1.0, v36
  126fc: v_sub_f32_e32 v42, v43, v42
  12700: v_sub_f32_e64 v43, 1.0, s37
  12708: v_rcp_f32_e32 v42, v42
  1270c: v_mul_legacy_f32_e32 v36, v36, v43
  12710: v_fma_f32 v42, v36, v42, 1.0
  12718: s_mov_b32 exec_lo, s2
  1271c: v_mul_legacy_f32_e64 v36, 0x3983126f, v45 clamp      ; 0x3983126f=0.00025f
  12728: s_load_dwordx4 s[16:19], s[4:5], 0x2e0
  12730: s_load_dwordx8 s[8:15], s[4:5], 0x660
  12738: v_mov_b32_e32 v47, 0x3ec00000                        ; 0x3ec00000=0.375f
  12740: s_mov_b32 s23, 0
  12744: v_log_f32_e64 v36, v36 div:2
  1274c: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  12754: s_mov_b32 s21, 0xc00000
  1275c: s_movk_i32 s20, 0x92
  12760: v_mov_b32_e32 v43, 0x3f200000                        ; 0x3f200000=0.625f
  12768: v_fma_f32 v35, v35, s33, s34 clamp
  12770: v_max_f32_e64 v42, v42, v42 clamp
  12778: v_mov_b32_e32 v59, 0
  1277c: v_mov_b32_e32 v52, 1.0
  12780: s_mov_b32 s24, exec_lo
  12784: v_exp_f32_e32 v46, v36
  12788: v_add_f32_e64 v36, s36, -1.0
  12790: s_waitcnt vmcnt(0)
  12794: v_mov_b32_e32 v53, v59
  12798: v_fma_f32 v42, v36, v42, 1.0
  127a0: s_waitcnt lgkmcnt(0)
  127a4: s_buffer_load_dword s35, s[16:19], 0x6dc
  127ac: image_sample_lz v[48:50], [v46,v47], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  127b8: v_mov_b32_e32 v47, 0x3e000000                        ; 0x3e000000=0.125f
  127c0: image_sample_lz v[61:63], [v46,v47], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  127cc: image_sample_lz v[54:56], [v46,v43], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  127d8: v_nop
  127dc: s_load_dwordx4 s[8:11], s[4:5], 0xb80
  127e4: s_load_dwordx4 s[12:15], s[4:5], 0xbc0
  127ec: s_waitcnt lgkmcnt(0)
  127f0: s_buffer_load_dwordx2 s[76:77], s[12:15], 0x480
  127f8: s_buffer_load_dwordx2 s[80:81], s[8:11], 0xc0
  12800: s_waitcnt lgkmcnt(0)
  12804: v_sub_f32_e64 v44, s81, s80
  1280c: v_fma_f32 v35, v44, v35, s80
  12814: v_mul_legacy_f32_e32 v64, v35, v42
  12818: s_waitcnt vmcnt(2)
  1281c: v_mul_legacy_f32_e32 v46, v50, v64
  12820: v_mul_legacy_f32_e32 v47, v49, v64
  12824: v_mul_legacy_f32_e32 v48, v48, v64
  12828: v_mov_b32_e32 v49, v59
  1282c: v_mov_b32_e32 v50, v59
  12830: s_waitcnt vmcnt(1)
  12834: v_mul_legacy_f32_e32 v51, v63, v64
  12838: v_max3_f32 v60, v48, v47, v46
  12840: s_waitcnt vmcnt(0)
  12844: v_mul_legacy_f32_e32 v42, v56, v64
  12848: v_mul_legacy_f32_e32 v43, v55, v64
  1284c: v_mul_legacy_f32_e32 v35, v54, v64
  12850: v_mul_legacy_f32_e32 v54, v62, v64
  12854: v_mul_legacy_f32_e32 v55, v61, v64
  12858: v_mul_legacy_f32_e32 v56, s76, v60
  1285c: v_cmpx_gt_f32_e32 s35, v34
  12860: s_cbranch_execz 66                                   ; -> L_1296c
  12864: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  1286c: s_mov_b32 s23, 0
  12870: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  12878: v_mov_b32_e32 v59, 0
  1287c: v_mov_b32_e32 v53, v59
  12880: s_waitcnt lgkmcnt(0)
  12884: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x210
  1288c: s_buffer_load_dwordx2 s[20:21], s[16:19], 0x220
  12894: s_load_dwordx8 s[8:15], s[4:5], 0x5c0
  1289c: s_waitcnt lgkmcnt(0)
  128a0: v_sub_f32_e64 v49, 1.0, s21
  128a8: v_fma_f32 v50, s2, v57, s20
  128b0: s_mov_b32 s21, 0xc00000
  128b8: s_movk_i32 s20, 0x1b6
  128bc: v_fmac_f32_e64 v49, -s3, v58
  128c4: s_buffer_load_dword s3, s[16:19], 0xa7c
  128cc: s_buffer_load_dword s2, s[16:19], 0xb30
  128d4: image_sample_lz v[61:63], [v50,v49], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  128e0: s_waitcnt lgkmcnt(0)
  128e4: v_add_f32_e64 v49, 0x33d6bf95, s3                    ; 0x33d6bf95=1e-07f
  128f0: v_rcp_f32_e32 v49, v49
  128f4: s_waitcnt vmcnt(0)
  128f8: v_sub_f32_e32 v50, v61, v34
  128fc: v_mul_legacy_f32_e64 v49, v50, v49 clamp
  12904: v_subrev_f32_e32 v50, s2, v62
  12908: s_mov_b32 s2, exec_lo
  1290c: v_mul_legacy_f32_e32 v61, v49, v63
  12910: v_cmp_lt_f32_e32 vcc_lo, v34, v50
  12914: v_mov_b32_e32 v49, v59
  12918: v_mov_b32_e32 v50, v59
  1291c: v_cndmask_b32_e64 v52, 1.0, 0, vcc_lo
  12924: v_cmpx_lt_f32_e32 0, v61
  12928: s_cbranch_execz 16                                   ; -> L_1296c
  1292c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  12934: s_waitcnt lgkmcnt(0)
  12938: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  12940: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  12948: s_waitcnt lgkmcnt(0)
  1294c: v_mul_legacy_f32_e32 v49, s12, v61
  12950: v_mul_legacy_f32_e32 v50, s13, v61
  12954: v_mul_legacy_f32_e32 v53, s14, v61
  12958: v_fmac_f32_e32 v35, s8, v61
  1295c: v_fmac_f32_e32 v43, s9, v61
  12960: v_fmac_f32_e32 v42, s10, v61
  12964: v_max3_f32 v59, v49, v50, v53
L_1296c:
  1296c: s_mov_b32 exec_lo, s24
  12970: s_load_dwordx4 s[56:59], s[4:5], 0xbc0
  12978: v_rcp_f32_e32 v61, s52
  1297c: s_mov_b32 s24, 0
  12980: s_mov_b32 s25, 0xc00000
  12988: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  12990: s_mov_b32 s27, 0
  12994: s_mov_b32 s2, exec_lo
  12998: v_mad_legacy_f32 v61, -v45, v61, 1.0 clamp
  129a0: s_waitcnt lgkmcnt(0)
  129a4: s_buffer_load_dwordx4 s[40:43], s[56:59], 0x320
  129ac: s_buffer_load_dwordx2 s[82:83], s[56:59], 0x848
  129b4: s_buffer_load_dword s36, s[56:59], 0x3f0
  129bc: s_load_dwordx8 s[16:23], s[4:5], 0x640
  129c4: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x420
  129cc: s_buffer_load_dwordx4 s[64:67], s[56:59], 0x380
  129d4: s_waitcnt lgkmcnt(0)
  129d8: v_fma_f32 v62, s82, v61, v57
  129e0: v_fma_f32 v61, s83, v61, v58
  129e8: v_subrev_f32_e32 v63, s12, v45
  129ec: v_fma_f32 v62, v62, s36, 0.5
  129f4: v_fma_f32 v61, v61, s36, 0.5
  129fc: v_mad_legacy_f32 v63, -v63, s13, 1.0 clamp
  12a04: image_sample_lz v61, [v62,v61], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  12a10: v_subrev_f32_e32 v62, s8, v45
  12a14: v_mad_legacy_f32 v62, -v62, s9, 1.0 clamp
  12a1c: v_mul_legacy_f32_e32 v64, v62, v62
  12a20: v_mul_legacy_f32_e32 v62, v64, v62
  12a24: v_mul_legacy_f32_e32 v64, v63, v63
  12a28: v_mul_legacy_f32_e32 v62, s10, v62
  12a2c: v_mul_legacy_f32_e32 v63, v64, v63
  12a30: v_fmac_f32_e32 v62, s14, v63
  12a34: v_mul_legacy_f32_e32 v63, s40, v62
  12a38: v_mul_legacy_f32_e32 v64, s41, v62
  12a3c: v_mul_legacy_f32_e32 v65, s42, v62
  12a40: v_fmac_f32_e32 v49, s40, v62
  12a44: v_fmac_f32_e32 v50, s41, v62
  12a48: v_fmac_f32_e32 v53, s42, v62
  12a4c: v_fmac_f32_e32 v35, s64, v62
  12a50: v_max3_f32 v63, v63, v64, v65
  12a58: v_fmac_f32_e32 v43, s65, v62
  12a5c: v_fmac_f32_e32 v42, s66, v62
  12a60: v_mov_b32_e32 v62, 0
  12a64: v_add_f32_e32 v63, v63, v59
  12a68: s_waitcnt vmcnt(0)
  12a6c: v_cmpx_lg_f32_e32 0, v61
  12a70: s_cbranch_execz 20                                   ; -> L_12ac4
  12a74: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  12a7c: v_subrev_f32_e32 v45, s52, v45
  12a80: v_mul_legacy_f32_e64 v45, v45, s54 clamp
  12a88: s_waitcnt lgkmcnt(0)
  12a8c: s_buffer_load_dword s12, s[8:11], 0x83c
  12a94: s_buffer_load_dword s3, s[8:11], 0xa9c
  12a9c: s_waitcnt lgkmcnt(0)
  12aa0: v_add_f32_e64 v59, 0xbd4ccccd, s12                   ; 0xbd4ccccd=-0.05f
  12aac: v_sub_f32_e32 v45, v45, v59
  12ab0: v_mad_legacy_f32 v45, 0x41a00000, -v45, 1.0 clamp    ; 0x41a00000=20f
  12abc: v_mul_legacy_f32_e32 v45, v45, v61
  12ac0: v_mul_legacy_f32_e32 v62, s3, v45
L_12ac4:
  12ac4: s_mov_b32 exec_lo, s2
  12ac8: s_load_dwordx4 s[12:15], s[4:5], 0xba0
  12ad0: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  12ad8: v_add_f32_e32 v57, s48, v57
  12adc: v_add_f32_e32 v58, s49, v58
  12ae0: v_add_f32_e32 v59, s50, v34
  12ae4: s_waitcnt lgkmcnt(0)
  12ae8: s_buffer_load_dwordx2 s[78:79], s[12:15], 0x5a20
  12af0: s_buffer_load_dwordx4 s[44:47], s[8:11], 0x340
  12af8: s_buffer_load_dwordx4 s[60:63], s[8:11], 0x3a0
  12b00: s_waitcnt lgkmcnt(0)
  12b04: v_mul_legacy_f32_e64 v45, s79, 0.5
  12b0c: v_mul_legacy_f32_e32 v64, s46, v62
  12b10: v_mul_legacy_f32_e32 v65, s45, v62
  12b14: v_mul_legacy_f32_e32 v66, s44, v62
  12b18: v_fmac_f32_e32 v42, s62, v62
  12b1c: v_rcp_f32_e32 v61, v45
  12b20: v_fmac_f32_e32 v43, s61, v62
  12b24: v_fmac_f32_e32 v35, s60, v62
  12b28: v_max3_f32 v64, v66, v65, v64
  12b30: v_fmac_f32_e32 v53, s46, v62
  12b34: v_fmac_f32_e32 v50, s45, v62
  12b38: v_fmac_f32_e32 v49, s44, v62
  12b3c: v_add_f32_e32 v67, v63, v64
  12b40: v_mul_legacy_f32_e32 v65, v58, v61
  12b44: v_mul_legacy_f32_e32 v66, v57, v61
  12b48: v_mul_legacy_f32_e32 v61, v59, v61
  12b4c: v_add_f32_e32 v60, v67, v60
  12b50: v_fmac_f32_e32 v56, s77, v67
  12b54: v_fma_f32 v64, v65, 0.5, 0.5 clamp
  12b5c: v_fma_f32 v63, v66, 0.5, 0.5 clamp
  12b64: v_fma_f32 v65, v61, 0.5, 0.5 clamp
  12b6c: v_mov_b32_e32 v61, 0
  12b70: v_mov_b32_e32 v62, v60
  12b74: v_cmp_lt_f32_e32 vcc_lo, 0, v64
  12b78: v_cmp_lt_f32_e64 s2, 0, v63
  12b80: v_cmp_lt_f32_e64 s3, 0, v65
  12b88: s_and_b32 s2, s2, vcc_lo
  12b8c: s_and_b32 s2, s2, s3
  12b90: s_and_saveexec_b32 s39, s2
  12b94: s_cbranch_execz 0xf1                                 ; -> L_12f5c
  12b98: v_cmp_gt_f32_e32 vcc_lo, 1.0, v63
  12b9c: v_cmp_gt_f32_e64 s3, 1.0, v64
  12ba4: v_cmp_gt_f32_e64 s2, 1.0, v65
  12bac: v_mov_b32_e32 v61, 0
  12bb0: v_mov_b32_e32 v62, v60
  12bb4: s_and_b32 s3, vcc_lo, s3
  12bb8: s_and_b32 s2, s3, s2
  12bbc: s_and_saveexec_b32 s2, s2
  12bc0: s_cbranch_execz 0xe6                                 ; -> L_12f5c
  12bc4: v_mul_legacy_f32_e32 v61, s78, v63
  12bc8: v_mul_legacy_f32_e32 v62, s78, v64
  12bcc: v_mul_legacy_f32_e32 v63, s78, v65
  12bd0: v_add_f32_e64 v64, s78, -1.0
  12bd8: s_mov_b32 s67, 0
  12bdc: v_cvt_u32_f32_e32 v61, v61
  12be0: v_cvt_u32_f32_e32 v62, v62
  12be4: v_cvt_u32_f32_e32 v63, v63
  12be8: v_cvt_f32_u32_e32 v61, v61
  12bec: v_cvt_f32_u32_e32 v62, v62
  12bf0: v_cvt_f32_u32_e32 v63, v63
  12bf4: v_min_f32_e32 v61, v64, v61
  12bf8: v_min_f32_e32 v62, v64, v62
  12bfc: v_min_f32_e64 v65, v64, v63 mul:2
  12c04: v_cvt_u32_f32_e32 v63, v61
  12c08: v_cvt_u32_f32_e32 v64, v62
  12c0c: v_cvt_u32_f32_e32 v65, v65
  12c10: v_mov_b32_e32 v61, 0
  12c14: v_mov_b32_e32 v62, v60
L_12c18:
  12c18: s_load_dwordx8 s[8:15], s[4:5], 0x7e0
  12c20: v_add_nc_u32_e32 v66, s67, v65
  12c24: s_waitcnt lgkmcnt(0)
  12c28: image_load v66, [v63,v64,v66], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  12c34: s_or_saveexec_b32 s3, -1
  12c38: v_nop
  12c3c: s_and_b32 s8, s88, s3
  12c40: s_waitcnt vmcnt(0)
  12c44: v_cndmask_b32_e64 v2, 0, v66, s8
  12c4c: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  12c54: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  12c5c: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  12c64: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  12c6c: v_permlanex16_b32 v3, v2, 0, 0
  12c74: v_or_b32_e32 v2, v3, v2
  12c78: v_readlane_b32 s8, v2, 0
  12c80: s_mov_b32 exec_lo, s3
  12c84: s_cmp_eq_u32 s8, 0
  12c88: s_cbranch_scc1 0xb1                                  ; -> L_12f50
  12c8c: s_nop 0
  12c90: v_mov_b32_e32 v67, s8
  12c94: v_max3_f32 v66, 0, 0, 0
  12c9c: s_lshl_b32 s3, s67, 5
  12ca0: s_branch 3                                           ; -> L_12cb0
  12ca4: s_nop 0
L_12ca8:
  12ca8: v_mov_b32_e32 v67, s8
  12cac: s_nop 0
L_12cb0:
  12cb0: s_load_dwordx4 s[8:11], s[4:5], 0x180
  12cb8: v_readfirstlane_b32 s43, v67
  12cbc: s_load_dwordx4 s[68:71], s[4:5], 0xba0
  12cc4: s_ff1_i32_b32 s63, s43
  12cc8: s_add_i32 s47, s63, s3
  12ccc: s_lshl_b32 s12, s47, 1
  12cd0: s_mul_i32 s47, s47, 9
  12cd4: s_or_b32 s12, s12, 1
  12cd8: v_mov_b32_e32 v67, s12
  12cdc: s_waitcnt lgkmcnt(0)
  12ce0: buffer_load_format_xyz v[67:69], v67, s[8:11], 0 idxen
  12ce8: v_nop
  12cec: s_add_i32 s8, s47, 0x5a3
  12cf4: s_lshl_b32 s79, s8, 4
  12cf8: s_add_i32 s8, s47, 0x5a8
  12d00: s_buffer_load_dwordx8 s[24:31], s[68:71], s79
  12d08: s_lshl_b32 s8, s8, 4
  12d0c: s_buffer_load_dwordx16 s[8:23], s[68:71], s8
  12d14: s_waitcnt lgkmcnt(0)
  12d18: v_subrev_f32_e32 v72, s24, v57
  12d1c: v_subrev_f32_e32 v73, s25, v58
  12d20: v_subrev_f32_e32 v74, s26, v59
  12d24: v_mov_b32_e32 v76, s22
  12d28: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  12d30: v_mul_legacy_f32_e32 v71, s10, v72
  12d34: v_mul_legacy_f32_e32 v70, s9, v72
  12d38: v_mul_legacy_f32_e32 v72, s8, v72
  12d3c: s_and_b32 s8, s63, 31
  12d40: v_cndmask_b32_e32 v76, 0x38d1b717, v76, vcc_lo       ; 0x38d1b717=0.0001f
  12d48: v_fmac_f32_e32 v71, s14, v73
  12d4c: v_fmac_f32_e32 v70, s13, v73
  12d50: v_fmac_f32_e32 v72, s12, v73
  12d54: s_bfe_u32 s9, s31, 0x10002
  12d5c: v_fmac_f32_e32 v71, s18, v74
  12d60: v_fmac_f32_e32 v70, s17, v74
  12d64: v_fmac_f32_e32 v72, s16, v74
  12d68: s_lshl_b32 s16, 1, s8
  12d6c: s_cmp_lg_u32 s9, 1
  12d70: v_fma_f32 v75, s21, v71, 1.0
  12d78: v_fmac_f32_e64 v75, -s22, v70
  12d80: v_mul_legacy_f32_e32 v70, 4.0, v70
  12d84: v_mul_legacy_f32_e32 v77, v75, v75
  12d88: v_fmac_f32_e32 v77, v70, v76
  12d8c: v_add_f32_e32 v70, v76, v76
  12d90: v_sqrt_f32_e32 v76, v77
  12d94: v_rcp_f32_e32 v70, v70
  12d98: v_sub_f32_e32 v75, v76, v75
  12d9c: v_mul_legacy_f32_e32 v70, v75, v70
  12da0: v_fma_f32 v75, v70, s22, 1.0
  12da8: v_fma_f32 v76, v70, s23, 1.0
  12db0: v_rcp_f32_e32 v75, v75
  12db4: v_mul_legacy_f32_e32 v71, v71, v75
  12db8: v_fmac_f32_e32 v76, s20, v71
  12dbc: v_rcp_f32_e32 v73, v76
  12dc0: v_mul_legacy_f32_e32 v72, v72, v73
  12dc4: s_cbranch_scc1 14                                    ; -> L_12e00
  12dc8: v_cmp_lt_f32_e64 s8, |v72|, 1.0
  12dd0: v_cndmask_b32_e64 v73, 0, 1.0, s8
  12dd8: v_cmp_lt_f32_e64 s8, |v70|, 1.0
  12de0: v_cndmask_b32_e64 v72, 0, 1.0, s8
  12de8: v_cmp_lt_f32_e64 s8, |v71|, 1.0
  12df0: v_cndmask_b32_e64 v70, 0, 1.0, s8
  12df8: s_branch 11                                          ; -> L_12e28
  12dfc: s_nop 0
L_12e00:
  12e00: v_mul_legacy_f32_e32 v70, v70, v70
  12e04: v_fmac_f32_e32 v70, v71, v71
  12e08: v_fmac_f32_e32 v70, v72, v72
  12e0c: v_sqrt_f32_e32 v70, v70
  12e10: v_cmp_gt_f32_e32 vcc_lo, 1.0, v70
  12e14: v_cndmask_b32_e64 v70, 0, 1.0, vcc_lo
  12e1c: v_mov_b32_e32 v72, v70
  12e20: v_mov_b32_e32 v73, v70
  12e24: s_nop 0
L_12e28:
  12e28: s_addk_i32 s47, 0x5a7
  12e2c: s_buffer_load_dwordx8 s[8:15], s[68:71], s79
  12e34: s_waitcnt lgkmcnt(0)
  12e38: s_lshl_b32 s8, s47, 4
  12e3c: v_mul_legacy_f32_e32 v71, 0x3b808081, v73            ; 0x3b808081=0.003921569f
  12e44: s_or_b32 s13, s8, 12
  12e48: s_load_dwordx4 s[8:11], s[4:5], 0xba0
  12e50: v_mul_legacy_f32_e32 v71, v71, v72
  12e54: v_mul_legacy_f32_e32 v70, v71, v70
  12e58: v_fma_mix_f32 v72, v66, s12, 0 op_sel_hi:[0,1,0]
  12e60: v_fma_mix_f32 v73, v66, s14, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  12e68: s_waitcnt lgkmcnt(0)
  12e6c: s_buffer_load_dword s8, s[8:11], s13
  12e74: s_bfe_u32 s9, s15, 0x20000
  12e7c: s_waitcnt lgkmcnt(0)
  12e80: v_cvt_f32_ubyte0_e32 v71, s8
  12e84: s_bfe_u32 s8, s15, 0x50008
  12e8c: v_mul_legacy_f32_e32 v70, v70, v71
  12e90: s_waitcnt vmcnt(0)
  12e94: v_mul_legacy_f32_e32 v71, v70, v68
  12e98: v_cvt_f32_ubyte0_e32 v68, s8
  12e9c: v_mul_legacy_f32_e32 v67, v70, v67
  12ea0: v_mul_legacy_f32_e32 v69, v70, v69
  12ea4: s_xor_b32 s8, s16, s43
  12ea8: s_cmp_eq_u32 s9, 0
  12eac: s_cbranch_scc1 24                                    ; -> L_12f10
  12eb0: v_sub_f32_e32 v74, 1.0, v70
  12eb4: v_sub_f32_e32 v67, v67, v35
  12eb8: v_sub_f32_e32 v71, v71, v43
  12ebc: v_sub_f32_e32 v69, v69, v42
  12ec0: v_sub_f32_e32 v72, v72, v62
  12ec4: v_sub_f32_e32 v73, v73, v56
  12ec8: v_mul_legacy_f32_e32 v48, v74, v48
  12ecc: v_mul_legacy_f32_e32 v47, v74, v47
  12ed0: v_mul_legacy_f32_e32 v46, v74, v46
  12ed4: v_sub_f32_e32 v74, v66, v60
  12ed8: v_fmac_f32_e64 v49, -v70, v49
  12ee0: v_fmac_f32_e64 v50, -v70, v50
  12ee8: v_fmac_f32_e64 v53, -v70, v53
  12ef0: v_mul_legacy_f32_e32 v67, v67, v70
  12ef4: v_mul_legacy_f32_e32 v71, v71, v70
  12ef8: v_mul_legacy_f32_e32 v69, v69, v70
  12efc: v_mul_legacy_f32_e32 v72, v72, v70
  12f00: v_mul_legacy_f32_e32 v73, v73, v70
  12f04: v_mul_legacy_f32_e32 v74, v74, v70
  12f08: s_branch 3                                           ; -> L_12f18
  12f0c: s_nop 0
L_12f10:
  12f10: v_mov_b32_e32 v74, v66
  12f14: s_nop 0
L_12f18:
  12f18: v_add_f32_e32 v75, -1.0, v61
  12f1c: v_sub_f32_e32 v76, 1.0, v61
  12f20: v_add_f32_e32 v62, v62, v72
  12f24: v_add_f32_e32 v56, v56, v73
  12f28: v_add_f32_e32 v42, v42, v69
  12f2c: v_mul_legacy_f32_e32 v75, 0x3d042108, v75            ; 0x3d042108=0.03225806f
  12f34: v_add_f32_e32 v43, v43, v71
  12f38: v_add_f32_e32 v35, v35, v67
  12f3c: v_add_f32_e32 v60, v74, v60
  12f40: s_cmp_eq_u32 s43, s16
  12f44: v_fmac_f32_e32 v76, v75, v68
  12f48: v_fmac_f32_e32 v61, v76, v70
  12f4c: s_cbranch_scc0 -170                                  ; -> L_12ca8
L_12f50:
  12f50: s_add_i32 s67, s67, 1
  12f54: s_cmp_eq_u32 s67, 2
  12f58: s_cbranch_scc0 -209                                  ; -> L_12c18
L_12f5c:
  12f5c: s_mov_b32 exec_lo, s39
  12f60: v_cmp_lt_f32_e32 vcc_lo, 0, v60
  12f64: v_rcp_f32_e32 v60, v60
  12f68: s_mov_b32 s39, exec_lo
  12f6c: v_mul_legacy_f32_e32 v63, v60, v56
  12f70: v_mul_legacy_f32_e32 v62, v60, v62
  12f74: v_cndmask_b32_e32 v60, v56, v63, vcc_lo
  12f78: v_cndmask_b32_e32 v56, 1.0, v62, vcc_lo
  12f7c: v_mov_b32_e32 v62, 0
  12f80: v_mov_b32_e32 v63, v62
  12f84: v_mov_b32_e32 v64, v62
  12f88: v_cmpx_eq_f32_e32 0, v61
  12f8c: s_cbranch_execz 0xfe                                 ; -> L_13388
  12f90: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  12f98: s_waitcnt lgkmcnt(0)
  12f9c: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  12fa4: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  12fac: s_waitcnt lgkmcnt(0)
  12fb0: v_mul_legacy_f32_e32 v61, s8, v57
  12fb4: v_mul_legacy_f32_e32 v62, s12, v57
  12fb8: v_mul_legacy_f32_e32 v63, s16, v57
  12fbc: v_fmac_f32_e32 v61, s9, v58
  12fc0: v_fmac_f32_e32 v62, s13, v58
  12fc4: v_fmac_f32_e32 v63, s17, v58
  12fc8: v_fmac_f32_e32 v61, s10, v59
  12fcc: v_fmac_f32_e32 v62, s14, v59
  12fd0: v_fmac_f32_e32 v63, s18, v59
  12fd4: v_add_f32_e32 v61, s11, v61
  12fd8: v_add_f32_e32 v62, s15, v62
  12fdc: v_add_f32_e32 v59, s19, v63
  12fe0: v_fma_f32 v64, v61, 2.0, -1.0
  12fe8: v_fma_f32 v66, v62, 2.0, -1.0
  12ff0: v_cmp_gt_f32_e64 s2, |v64|, 1.0
  12ff8: v_cmp_gt_f32_e64 s3, |v66|, 1.0
  13000: v_and_b32_e32 v65, 0x7fffffff, v64
  13008: v_and_b32_e32 v66, 0x7fffffff, v66
  13010: s_or_b32 s2, s2, s3
  13014: s_and_saveexec_b32 s2, s2
  13018: v_mov_b32_e32 v62, 0
  1301c: v_mov_b32_e32 v61, 1.0
  13020: v_mov_b32_e32 v63, v62
  13024: v_mov_b32_e32 v64, v62
  13028: s_andn2_b32 exec_lo, s2, exec_lo
  1302c: s_cbranch_execz 19                                   ; -> L_1307c
  13030: s_load_dwordx8 s[8:15], s[4:5], 0x860
  13038: v_mov_b32_e32 v63, 1.0
  1303c: s_movk_i32 s16, 0x92
  13040: s_mov_b32 s17, 0xc00000
  13048: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  13050: s_mov_b32 s19, 0
  13054: s_waitcnt lgkmcnt(0)
  13058: image_sample_l v[62:64], [v61,v62,v63], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  13064: v_max_f32_e32 v61, v65, v66
  13068: v_add_f32_e32 v61, 0xbf666666, v61                   ; 0xbf666666=-0.9f
  13070: v_mul_legacy_f32_e64 v61, 0x41200000, v61 clamp      ; 0x41200000=10f
L_1307c:
  1307c: s_mov_b32 exec_lo, s2
  13080: s_load_dwordx4 s[8:11], s[4:5], 0x220
  13088: s_load_dwordx4 s[12:15], s[4:5], 0x280
  13090: v_mul_legacy_f32_e32 v65, 0x3903126f, v34            ; 0x3903126f=0.000125f
  13098: v_mov_b32_e32 v68, 0
  1309c: s_mov_b32 s71, 0
  130a0: s_mov_b32 s70, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  130a8: s_mov_b32 s69, 0xc00000
  130b0: v_log_f32_e32 v71, v65
  130b4: s_movk_i32 s68, 0x92
  130b8: v_cmp_class_f32_e64 s3, -2.0, 0x204
  130c4: s_waitcnt vmcnt(0)
  130c8: v_fma_f32 v59, v63, v59, -v62
  130d0: s_waitcnt lgkmcnt(0)
  130d4: s_buffer_load_dword s43, s[8:11], 8
  130dc: s_buffer_load_dwordx4 s[24:27], s[12:15], 0x7cc
  130e4: s_load_dwordx8 s[8:15], s[4:5], 0x680
  130ec: s_load_dwordx8 s[16:23], s[4:5], 0x620
  130f4: s_waitcnt lgkmcnt(0)
  130f8: v_fma_f32 v57, s26, v57, s24
  13100: v_fma_f32 v58, s26, v58, s25
  13108: s_load_dwordx8 s[24:31], s[4:5], 0xa60
  13110: image_sample_lz v[65:67], [v57,v58,v68], s[16:23], s[68:71] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  1311c: image_sample_lz v[68:70], [v57,v58,v68], s[8:15], s[68:71] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  13128: v_mul_legacy_f32_e32 v57, 0x3e800000, v71            ; 0x3e800000=0.25f
  13130: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  13138: s_load_dwordx4 s[12:15], s[72:73], 0x1e0
  13140: v_cndmask_b32_e64 v58, -2.0, 2.0, s3
  13148: v_exp_f32_e32 v57, v57
  1314c: s_waitcnt lgkmcnt(0)
  13150: image_sample_lz v[71:73], v57, s[24:31], s[68:71] dmask:0x7 dim:SQ_RSRC_IMG_1D
  13158: v_max3_f32 v57, v49, v50, v53
  13160: s_buffer_load_dword s23, s[8:11], 0x86c
  13168: s_buffer_load_dword s2, s[8:11], 0x948
  13170: s_buffer_load_dword s20, s[12:15], 60
  13178: s_buffer_load_dword s21, s[8:11], 0xa2c
  13180: s_buffer_load_dword s22, s[8:11], 0xa18
  13188: s_load_dwordx4 s[12:15], s[4:5], 0x2e0
  13190: s_load_dwordx4 s[16:19], s[4:5], 0x340
  13198: s_waitcnt lgkmcnt(0)
  1319c: v_mul_legacy_f32_e64 v34, s23, v34 clamp
  131a4: v_fma_f32 v57, s2, v57, -1.0
  131ac: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x444
  131b4: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x450
  131bc: v_mul_legacy_f32_e32 v48, s21, v48
  131c0: v_mul_legacy_f32_e32 v47, s21, v47
  131c4: v_mul_legacy_f32_e64 v57, v57, v58 clamp
  131cc: v_max_f32_e32 v58, 0, v59
  131d0: v_add_f32_e32 v59, v26, v26
  131d4: v_mul_legacy_f32_e32 v46, s21, v46
  131d8: s_cmp_eq_u32 s20, 0
  131dc: v_mul_legacy_f32_e32 v57, v57, v60
  131e0: v_min_f32_e32 v58, v64, v58
  131e4: v_fma_f32 v60, v57, v57, 1.0
  131ec: v_mul_legacy_f32_e32 v58, 0xbfb8aa3b, v58            ; 0xbfb8aa3b=-1.442695f
  131f4: v_fmac_f32_e64 v60, -v59, v57
  131fc: v_exp_f32_e32 v58, v58
  13200: v_fma_f32 v57, -v57, v57, 1.0
  13208: v_log_f32_e32 v59, v60
  1320c: s_waitcnt lgkmcnt(0)
  13210: v_add_f32_e64 v58, v58, s2 clamp
  13218: v_mul_legacy_f32_e32 v59, 0x3fc00000, v59            ; 0x3fc00000=1.5f
  13220: v_sub_f32_e32 v60, s3, v58
  13224: s_buffer_load_dword s2, s[12:15], 0x4c8
  1322c: s_buffer_load_dword s3, s[16:19], 0xf0
  13234: v_exp_f32_e32 v59, v59
  13238: v_fmac_f32_e32 v58, v60, v61
  1323c: v_rcp_f32_e32 v59, v59
  13240: v_mul_legacy_f32_e32 v57, v57, v59
  13244: v_mul_legacy_f32_e32 v57, 0x3da2f983, v57            ; 0x3da2f983=0.07957747f
  1324c: s_waitcnt vmcnt(1)
  13250: v_sub_f32_e32 v62, v67, v70
  13254: v_sub_f32_e32 v63, v66, v69
  13258: v_sub_f32_e32 v64, v65, v68
  1325c: v_mul_legacy_f32_e32 v65, 0x3f62dfcf, v70            ; 0x3f62dfcf=0.8862275f
  13264: v_mul_legacy_f32_e32 v66, v58, v52
  13268: v_mul_legacy_f32_e32 v62, 0x3f62dfcf, v62            ; 0x3f62dfcf=0.8862275f
  13270: v_mul_legacy_f32_e32 v61, 0x3f62dfcf, v63            ; 0x3f62dfcf=0.8862275f
  13278: v_mul_legacy_f32_e32 v60, 0x3f62dfcf, v64            ; 0x3f62dfcf=0.8862275f
  13280: v_mul_legacy_f32_e32 v63, 0x3f62dfcf, v68            ; 0x3f62dfcf=0.8862275f
  13288: v_mul_legacy_f32_e32 v64, 0x3f62dfcf, v69            ; 0x3f62dfcf=0.8862275f
  13290: v_mul_legacy_f32_e32 v62, s43, v62
  13294: v_mul_legacy_f32_e32 v65, s43, v65
  13298: v_mul_legacy_f32_e32 v61, s43, v61
  1329c: v_mul_legacy_f32_e32 v60, s43, v60
  132a0: v_mul_legacy_f32_e32 v64, s43, v64
  132a4: v_mul_legacy_f32_e32 v63, s43, v63
  132a8: v_add_f32_e32 v58, 0xbe800000, v58                   ; 0xbe800000=-0.25f
  132b0: v_fmac_f32_e32 v65, v62, v34
  132b4: v_mul_legacy_f32_e32 v67, s8, v66
  132b8: v_fmac_f32_e32 v64, v61, v34
  132bc: v_fmac_f32_e32 v63, v60, v34
  132c0: v_mul_legacy_f32_e32 v68, s9, v66
  132c4: v_mul_legacy_f32_e32 v66, s10, v66
  132c8: v_mul_legacy_f32_e64 v58, 0x3faaaaab, v58 clamp      ; 0x3faaaaab=1.333333f
  132d4: v_mul_legacy_f32_e32 v34, s22, v52
  132d8: s_waitcnt vmcnt(0)
  132dc: v_mul_legacy_f32_e32 v61, v67, v71
  132e0: v_mul_legacy_f32_e32 v60, v68, v72
  132e4: v_mul_legacy_f32_e32 v59, v66, v73
  132e8: v_mul_legacy_f32_e32 v62, v65, v56
  132ec: v_mul_legacy_f32_e32 v64, v64, v56
  132f0: v_mul_legacy_f32_e32 v63, v63, v56
  132f4: v_mul_legacy_f32_e32 v55, v55, v58
  132f8: v_mul_legacy_f32_e32 v54, v54, v58
  132fc: v_mul_legacy_f32_e32 v51, v51, v58
  13300: s_waitcnt lgkmcnt(0)
  13304: v_mul_legacy_f32_e32 v58, s3, v61
  13308: v_mul_legacy_f32_e32 v61, v63, v34
  1330c: v_mul_legacy_f32_e32 v63, v64, v34
  13310: v_mul_legacy_f32_e32 v60, s3, v60
  13314: v_mul_legacy_f32_e32 v34, v62, v34
  13318: v_mul_legacy_f32_e32 v59, s3, v59
  1331c: v_med3_f32 v51, v51, 0, s2
  13324: v_mul_legacy_f32_e32 v64, v48, v61
  13328: v_fma_f32 v60, v60, v57, v63
  13330: v_mul_legacy_f32_e32 v63, v47, v63
  13334: v_med3_f32 v54, v54, 0, s2
  1333c: v_med3_f32 v55, v55, 0, s2
  13344: v_fma_f32 v59, v59, v57, v34
  1334c: v_mul_legacy_f32_e32 v62, v46, v34
  13350: v_fma_f32 v57, v58, v57, v61
  13358: s_cselect_b32 s2, exec_lo, 0
  1335c: v_mul_legacy_f32_e32 v46, v55, v52
  13360: v_cndmask_b32_e64 v34, 1.0, v56, s2
  13368: v_mul_legacy_f32_e32 v47, v54, v52
  1336c: v_fmac_f32_e32 v64, v57, v49
  13370: v_fmac_f32_e32 v63, v60, v50
  13374: v_mul_legacy_f32_e32 v48, v51, v52
  13378: v_fmac_f32_e32 v62, v59, v53
  1337c: v_fmac_f32_e32 v64, v46, v34
  13380: v_fmac_f32_e32 v63, v47, v34
  13384: v_fmac_f32_e32 v62, v48, v34
L_13388:
  13388: s_mov_b32 exec_lo, s39
  1338c: v_mul_legacy_f32_e32 v33, 0xbfb8aa3b, v33            ; 0xbfb8aa3b=-1.442695f
  13394: v_max_f32_e32 v47, 0x358637bd, v35                   ; 0x358637bd=1e-06f
  1339c: v_sub_f32_e32 v41, v41, v40
  133a0: s_mov_b32 s53, exec_lo
  133a4: v_mul_legacy_f32_e32 v34, v33, v35
  133a8: v_mul_legacy_f32_e32 v46, v33, v43
  133ac: v_mul_legacy_f32_e32 v33, v33, v42
  133b0: v_max_f32_e32 v43, 0x358637bd, v43                   ; 0x358637bd=1e-06f
  133b8: v_max_f32_e32 v42, 0x358637bd, v42                   ; 0x358637bd=1e-06f
  133c0: v_exp_f32_e32 v35, v34
  133c4: v_exp_f32_e32 v34, v46
  133c8: v_exp_f32_e32 v33, v33
  133cc: v_rcp_f32_e32 v46, v47
  133d0: v_rcp_f32_e32 v48, v43
  133d4: v_sub_f32_e32 v43, 1.0, v34
  133d8: v_sub_f32_e32 v47, 1.0, v33
  133dc: v_rcp_f32_e32 v49, v42
  133e0: v_sub_f32_e32 v42, 1.0, v35
  133e4: v_mul_legacy_f32_e32 v51, v47, v62
  133e8: v_mul_legacy_f32_e32 v50, v43, v63
  133ec: v_add_f32_e32 v47, 0xc3480000, v41                   ; 0xc3480000=-200f
  133f4: v_mul_legacy_f32_e32 v42, v42, v64
  133f8: v_mul_legacy_f32_e32 v41, v51, v49
  133fc: v_mul_legacy_f32_e32 v43, v42, v46
  13400: v_mul_legacy_f32_e32 v42, v50, v48
  13404: v_add_f32_e32 v46, 0x43480000, v40                   ; 0x43480000=200f
  1340c: v_cmpx_lt_f32_e32 0, v47
  13410: s_cbranch_execz 0x335                                ; -> L_140e8
  13414: v_sub_f32_e32 v40, v32, v46
  13418: s_mov_b32 s2, exec_lo
  1341c: v_max_f32_e32 v40, 0x3c23d70a, v40                   ; 0x3c23d70a=0.01f
  13424: v_min_f32_e32 v40, v47, v40
  13428: v_fma_f32 v47, 0.5, v40, v46
  13430: v_mul_legacy_f32_e64 v46, s32, v46 clamp
  13438: v_min_f32_e32 v32, v47, v32
  1343c: v_fmac_f32_e32 v27, v32, v13
  13440: v_fmac_f32_e32 v31, v32, v14
  13444: v_fmac_f32_e32 v25, v32, v12
  13448: v_subrev_f32_e32 v47, s7, v27
  1344c: v_subrev_f32_e32 v32, s6, v31
  13450: v_add_f32_e32 v48, s74, v25
  13454: v_mul_legacy_f32_e32 v47, v47, v47
  13458: v_fmac_f32_e32 v47, v32, v32
  1345c: v_fmac_f32_e32 v47, v48, v48
  13460: v_sqrt_f32_e32 v32, v47
  13464: v_sub_f32_e32 v47, s37, v46
  13468: v_mul_legacy_f32_e32 v47, s38, v47
  1346c: v_subrev_f32_e32 v57, s74, v32
  13470: v_cmpx_gt_f32_e32 s37, v46
  13474: v_add_f32_e32 v47, v47, v46
  13478: v_mul_legacy_f32_e32 v46, s37, v46
  1347c: v_rcp_f32_e32 v47, v47
  13480: v_mul_legacy_f32_e32 v46, v46, v47
  13484: s_andn2_b32 exec_lo, s2, exec_lo
  13488: v_sub_f32_e32 v48, 0x3f800008, v46                   ; 0x3f800008=1.000001f
  13490: v_add_f32_e32 v46, -1.0, v46
  13494: v_sub_f32_e32 v47, v48, v47
  13498: v_sub_f32_e64 v48, 1.0, s37
  134a0: v_rcp_f32_e32 v47, v47
  134a4: v_mul_legacy_f32_e32 v46, v46, v48
  134a8: v_fma_f32 v46, v46, v47, 1.0
  134b0: s_mov_b32 exec_lo, s2
  134b4: v_mul_legacy_f32_e64 v47, 0x3983126f, v57 clamp      ; 0x3983126f=0.00025f
  134c0: s_load_dwordx8 s[8:15], s[4:5], 0x660
  134c8: s_mov_b32 s19, 0
  134cc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  134d4: s_mov_b32 s17, 0xc00000
  134dc: v_log_f32_e64 v47, v47 div:2
  134e4: s_movk_i32 s16, 0x92
  134e8: v_mov_b32_e32 v51, 0x3f200000                        ; 0x3f200000=0.625f
  134f0: v_mov_b32_e32 v52, 0x3e000000                        ; 0x3e000000=0.125f
  134f8: v_max_f32_e64 v46, v46, v46 clamp
  13500: v_fma_f32 v32, v32, s33, s34 clamp
  13508: v_mov_b32_e32 v59, 0
  1350c: v_mov_b32_e32 v55, 1.0
  13510: s_mov_b32 s24, exec_lo
  13514: v_fma_f32 v46, v36, v46, 1.0
  1351c: v_exp_f32_e32 v50, v47
  13520: v_mov_b32_e32 v47, 0x3ec00000                        ; 0x3ec00000=0.375f
  13528: v_fma_f32 v32, v44, v32, s80
  13530: s_waitcnt lgkmcnt(0)
  13534: image_sample_lz v[47:49], [v50,v47], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  13540: image_sample_lz v[60:62], [v50,v52], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1354c: image_sample_lz v[63:65], [v50,v51], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  13558: v_mul_legacy_f32_e32 v51, v32, v46
  1355c: v_mov_b32_e32 v46, v59
  13560: s_waitcnt vmcnt(2)
  13564: v_mul_legacy_f32_e32 v52, v49, v51
  13568: v_mul_legacy_f32_e32 v53, v48, v51
  1356c: v_mul_legacy_f32_e32 v54, v47, v51
  13570: v_mov_b32_e32 v47, v59
  13574: v_mov_b32_e32 v48, v59
  13578: s_waitcnt vmcnt(0)
  1357c: v_mul_legacy_f32_e32 v32, v65, v51
  13580: v_mul_legacy_f32_e32 v36, v64, v51
  13584: v_max3_f32 v58, v54, v53, v52
  1358c: v_mul_legacy_f32_e32 v44, v63, v51
  13590: v_mul_legacy_f32_e32 v49, v62, v51
  13594: v_mul_legacy_f32_e32 v50, v61, v51
  13598: v_mul_legacy_f32_e32 v51, v60, v51
  1359c: v_mul_legacy_f32_e32 v56, s76, v58
  135a0: v_cmpx_gt_f32_e32 s35, v25
  135a4: s_cbranch_execz 66                                   ; -> L_136b0
  135a8: s_load_dwordx4 s[16:19], s[4:5], 0xbc0
  135b0: s_mov_b32 s23, 0
  135b4: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  135bc: s_mov_b32 s21, 0xc00000
  135c4: s_movk_i32 s20, 0x1b6
  135c8: v_mov_b32_e32 v59, 0
  135cc: s_waitcnt lgkmcnt(0)
  135d0: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x210
  135d8: s_buffer_load_dwordx2 s[6:7], s[16:19], 0x220
  135e0: s_load_dwordx8 s[8:15], s[4:5], 0x5c0
  135e8: s_waitcnt lgkmcnt(0)
  135ec: v_sub_f32_e64 v47, 1.0, s7
  135f4: v_fma_f32 v46, s2, v31, s6
  135fc: v_fmac_f32_e64 v47, -s3, v27
  13604: s_buffer_load_dword s3, s[16:19], 0xa7c
  1360c: s_buffer_load_dword s2, s[16:19], 0xb30
  13614: image_sample_lz v[46:48], [v46,v47], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  13620: s_waitcnt lgkmcnt(0)
  13624: v_add_f32_e64 v55, 0x33d6bf95, s3                    ; 0x33d6bf95=1e-07f
  13630: v_rcp_f32_e32 v55, v55
  13634: s_waitcnt vmcnt(0)
  13638: v_sub_f32_e32 v46, v46, v25
  1363c: v_subrev_f32_e32 v47, s2, v47
  13640: s_mov_b32 s2, exec_lo
  13644: v_mul_legacy_f32_e64 v46, v46, v55 clamp
  1364c: v_cmp_lt_f32_e32 vcc_lo, v25, v47
  13650: v_mov_b32_e32 v47, v59
  13654: v_mul_legacy_f32_e32 v60, v46, v48
  13658: v_mov_b32_e32 v46, v59
  1365c: v_mov_b32_e32 v48, v59
  13660: v_cndmask_b32_e64 v55, 1.0, 0, vcc_lo
  13668: v_cmpx_lt_f32_e32 0, v60
  1366c: s_cbranch_execz 16                                   ; -> L_136b0
  13670: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  13678: s_waitcnt lgkmcnt(0)
  1367c: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  13684: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  1368c: s_waitcnt lgkmcnt(0)
  13690: v_mul_legacy_f32_e32 v46, s12, v60
  13694: v_mul_legacy_f32_e32 v47, s13, v60
  13698: v_mul_legacy_f32_e32 v48, s14, v60
  1369c: v_fmac_f32_e32 v44, s8, v60
  136a0: v_fmac_f32_e32 v36, s9, v60
  136a4: v_fmac_f32_e32 v32, s10, v60
  136a8: v_max3_f32 v59, v46, v47, v48
L_136b0:
  136b0: s_mov_b32 exec_lo, s24
  136b4: v_rcp_f32_e32 v60, s52
  136b8: s_load_dwordx8 s[8:15], s[4:5], 0x640
  136c0: s_mov_b32 s16, 0
  136c4: s_mov_b32 s17, 0xc00000
  136cc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  136d4: s_mov_b32 s19, 0
  136d8: s_mov_b32 s2, exec_lo
  136dc: v_mad_legacy_f32 v60, -v57, v60, 1.0 clamp
  136e4: v_fma_f32 v61, s82, v60, v31
  136ec: v_fma_f32 v60, s83, v60, v27
  136f4: v_fma_f32 v61, v61, s36, 0.5
  136fc: v_fma_f32 v60, v60, s36, 0.5
  13704: s_waitcnt lgkmcnt(0)
  13708: image_sample_lz v60, [v61,v60], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  13714: v_nop
  13718: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x420
  13720: s_waitcnt lgkmcnt(0)
  13724: v_subrev_f32_e32 v61, s8, v57
  13728: v_subrev_f32_e32 v62, s12, v57
  1372c: v_mad_legacy_f32 v61, -v61, s9, 1.0 clamp
  13734: v_mad_legacy_f32 v62, -v62, s13, 1.0 clamp
  1373c: v_mul_legacy_f32_e32 v63, v61, v61
  13740: v_mul_legacy_f32_e32 v61, v63, v61
  13744: v_mul_legacy_f32_e32 v63, v62, v62
  13748: v_mul_legacy_f32_e32 v61, s10, v61
  1374c: v_mul_legacy_f32_e32 v62, v63, v62
  13750: v_fmac_f32_e32 v61, s14, v62
  13754: v_mul_legacy_f32_e32 v62, s40, v61
  13758: v_mul_legacy_f32_e32 v63, s41, v61
  1375c: v_mul_legacy_f32_e32 v64, s42, v61
  13760: v_fmac_f32_e32 v46, s40, v61
  13764: v_fmac_f32_e32 v47, s41, v61
  13768: v_fmac_f32_e32 v48, s42, v61
  1376c: v_fmac_f32_e32 v44, s64, v61
  13770: v_max3_f32 v62, v62, v63, v64
  13778: v_fmac_f32_e32 v36, s65, v61
  1377c: v_fmac_f32_e32 v32, s66, v61
  13780: v_add_f32_e32 v61, v62, v59
  13784: v_mov_b32_e32 v59, 0
  13788: s_waitcnt vmcnt(0)
  1378c: v_cmpx_lg_f32_e32 0, v60
  13790: s_cbranch_execz 20                                   ; -> L_137e4
  13794: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  1379c: v_subrev_f32_e32 v57, s52, v57
  137a0: v_mul_legacy_f32_e64 v57, v57, s54 clamp
  137a8: s_waitcnt lgkmcnt(0)
  137ac: s_buffer_load_dword s6, s[8:11], 0x83c
  137b4: s_buffer_load_dword s3, s[8:11], 0xa9c
  137bc: s_waitcnt lgkmcnt(0)
  137c0: v_add_f32_e64 v59, 0xbd4ccccd, s6                    ; 0xbd4ccccd=-0.05f
  137cc: v_sub_f32_e32 v57, v57, v59
  137d0: v_mad_legacy_f32 v57, 0x41a00000, -v57, 1.0 clamp    ; 0x41a00000=20f
  137dc: v_mul_legacy_f32_e32 v57, v57, v60
  137e0: v_mul_legacy_f32_e32 v59, s3, v57
L_137e4:
  137e4: s_mov_b32 exec_lo, s2
  137e8: v_rcp_f32_e32 v57, v45
  137ec: v_mul_legacy_f32_e32 v60, s46, v59
  137f0: v_mul_legacy_f32_e32 v62, s45, v59
  137f4: v_mul_legacy_f32_e32 v63, s44, v59
  137f8: v_add_f32_e32 v31, s48, v31
  137fc: v_add_f32_e32 v27, s49, v27
  13800: v_add_f32_e32 v45, s50, v25
  13804: v_fmac_f32_e32 v32, s62, v59
  13808: v_max3_f32 v60, v63, v62, v60
  13810: v_fmac_f32_e32 v36, s61, v59
  13814: v_mul_legacy_f32_e32 v62, v27, v57
  13818: v_mul_legacy_f32_e32 v63, v31, v57
  1381c: v_mul_legacy_f32_e32 v57, v45, v57
  13820: v_add_f32_e32 v64, v61, v60
  13824: v_fmac_f32_e32 v44, s60, v59
  13828: v_fma_f32 v61, v62, 0.5, 0.5 clamp
  13830: v_fma_f32 v60, v63, 0.5, 0.5 clamp
  13838: v_fma_f32 v62, v57, 0.5, 0.5 clamp
  13840: v_add_f32_e32 v57, v64, v58
  13844: v_mov_b32_e32 v58, 0
  13848: v_cmp_lt_f32_e32 vcc_lo, 0, v61
  1384c: v_cmp_lt_f32_e64 s2, 0, v60
  13854: v_cmp_lt_f32_e64 s3, 0, v62
  1385c: v_fmac_f32_e32 v48, s46, v59
  13860: v_fmac_f32_e32 v47, s45, v59
  13864: v_fmac_f32_e32 v46, s44, v59
  13868: v_fmac_f32_e32 v56, s77, v64
  1386c: v_mov_b32_e32 v59, v57
  13870: s_and_b32 s2, s2, vcc_lo
  13874: s_and_b32 s2, s2, s3
  13878: s_and_saveexec_b32 s6, s2
  1387c: s_cbranch_execz 0xef                                 ; -> L_13c3c
  13880: v_cmp_gt_f32_e32 vcc_lo, 1.0, v60
  13884: v_cmp_gt_f32_e64 s3, 1.0, v61
  1388c: v_cmp_gt_f32_e64 s2, 1.0, v62
  13894: v_mov_b32_e32 v58, 0
  13898: v_mov_b32_e32 v59, v57
  1389c: s_and_b32 s3, vcc_lo, s3
  138a0: s_and_b32 s2, s3, s2
  138a4: s_and_saveexec_b32 s2, s2
  138a8: s_cbranch_execz 0xe4                                 ; -> L_13c3c
  138ac: v_mul_legacy_f32_e32 v58, s78, v60
  138b0: v_mul_legacy_f32_e32 v59, s78, v61
  138b4: v_mul_legacy_f32_e32 v60, s78, v62
  138b8: v_add_f32_e64 v61, s78, -1.0
  138c0: s_mov_b32 s39, 0
  138c4: v_cvt_u32_f32_e32 v58, v58
  138c8: v_cvt_u32_f32_e32 v59, v59
  138cc: v_cvt_u32_f32_e32 v60, v60
  138d0: v_cvt_f32_u32_e32 v58, v58
  138d4: v_cvt_f32_u32_e32 v59, v59
  138d8: v_cvt_f32_u32_e32 v60, v60
  138dc: v_min_f32_e32 v58, v61, v58
  138e0: v_min_f32_e32 v59, v61, v59
  138e4: v_min_f32_e64 v62, v61, v60 mul:2
  138ec: v_cvt_u32_f32_e32 v60, v58
  138f0: v_cvt_u32_f32_e32 v61, v59
  138f4: v_cvt_u32_f32_e32 v62, v62
  138f8: v_mov_b32_e32 v58, 0
  138fc: v_mov_b32_e32 v59, v57
L_13900:
  13900: s_load_dwordx8 s[8:15], s[4:5], 0x7e0
  13908: v_add_nc_u32_e32 v63, s39, v62
  1390c: s_waitcnt lgkmcnt(0)
  13910: image_load v63, [v60,v61,v63], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  1391c: s_or_saveexec_b32 s3, -1
  13920: s_and_b32 s7, s88, s3
  13924: s_waitcnt vmcnt(0)
  13928: v_cndmask_b32_e64 v2, 0, v63, s7
  13930: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  13938: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  13940: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  13948: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  13950: v_permlanex16_b32 v3, v2, 0, 0
  13958: v_or_b32_e32 v2, v3, v2
  1395c: v_readlane_b32 s7, v2, 0
  13964: s_mov_b32 exec_lo, s3
  13968: s_cmp_eq_u32 s7, 0
  1396c: s_cbranch_scc1 0xb0                                  ; -> L_13c30
  13970: v_mov_b32_e32 v64, s7
  13974: v_max3_f32 v63, 0, 0, 0
  1397c: s_lshl_b32 s3, s39, 5
  13980: s_branch 3                                           ; -> L_13990
  13984: s_nop 0
L_13988:
  13988: v_mov_b32_e32 v64, s8
  1398c: s_nop 0
L_13990:
  13990: s_load_dwordx4 s[8:11], s[4:5], 0x180
  13998: v_readfirstlane_b32 s7, v64
  1399c: s_load_dwordx4 s[32:35], s[4:5], 0xba0
  139a4: s_ff1_i32_b32 s38, s7
  139a8: s_add_i32 s36, s38, s3
  139ac: s_lshl_b32 s12, s36, 1
  139b0: s_mul_i32 s36, s36, 9
  139b4: s_or_b32 s12, s12, 1
  139b8: v_mov_b32_e32 v64, s12
  139bc: s_waitcnt lgkmcnt(0)
  139c0: buffer_load_format_xyz v[64:66], v64, s[8:11], 0 idxen
  139c8: v_nop
  139cc: s_add_i32 s8, s36, 0x5a3
  139d4: s_lshl_b32 s37, s8, 4
  139d8: s_add_i32 s8, s36, 0x5a8
  139e0: s_buffer_load_dwordx8 s[24:31], s[32:35], s37
  139e8: s_lshl_b32 s8, s8, 4
  139ec: s_buffer_load_dwordx16 s[8:23], s[32:35], s8
  139f4: s_waitcnt lgkmcnt(0)
  139f8: v_subrev_f32_e32 v69, s24, v31
  139fc: v_subrev_f32_e32 v70, s25, v27
  13a00: v_subrev_f32_e32 v71, s26, v45
  13a04: v_mov_b32_e32 v73, s22
  13a08: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  13a10: v_mul_legacy_f32_e32 v68, s10, v69
  13a14: v_mul_legacy_f32_e32 v67, s9, v69
  13a18: v_mul_legacy_f32_e32 v69, s8, v69
  13a1c: s_and_b32 s8, s38, 31
  13a20: v_cndmask_b32_e32 v73, 0x38d1b717, v73, vcc_lo       ; 0x38d1b717=0.0001f
  13a28: v_fmac_f32_e32 v68, s14, v70
  13a2c: v_fmac_f32_e32 v67, s13, v70
  13a30: v_fmac_f32_e32 v69, s12, v70
  13a34: s_bfe_u32 s9, s31, 0x10002
  13a3c: v_fmac_f32_e32 v68, s18, v71
  13a40: v_fmac_f32_e32 v67, s17, v71
  13a44: v_fmac_f32_e32 v69, s16, v71
  13a48: s_lshl_b32 s16, 1, s8
  13a4c: s_cmp_lg_u32 s9, 1
  13a50: v_fma_f32 v72, s21, v68, 1.0
  13a58: v_fmac_f32_e64 v72, -s22, v67
  13a60: v_mul_legacy_f32_e32 v67, 4.0, v67
  13a64: v_mul_legacy_f32_e32 v74, v72, v72
  13a68: v_fmac_f32_e32 v74, v67, v73
  13a6c: v_add_f32_e32 v67, v73, v73
  13a70: v_sqrt_f32_e32 v73, v74
  13a74: v_rcp_f32_e32 v67, v67
  13a78: v_sub_f32_e32 v72, v73, v72
  13a7c: v_mul_legacy_f32_e32 v67, v72, v67
  13a80: v_fma_f32 v72, v67, s22, 1.0
  13a88: v_fma_f32 v73, v67, s23, 1.0
  13a90: v_rcp_f32_e32 v72, v72
  13a94: v_mul_legacy_f32_e32 v68, v68, v72
  13a98: v_fmac_f32_e32 v73, s20, v68
  13a9c: v_rcp_f32_e32 v70, v73
  13aa0: v_mul_legacy_f32_e32 v69, v69, v70
  13aa4: s_cbranch_scc1 14                                    ; -> L_13ae0
  13aa8: v_cmp_lt_f32_e64 s8, |v69|, 1.0
  13ab0: v_cndmask_b32_e64 v70, 0, 1.0, s8
  13ab8: v_cmp_lt_f32_e64 s8, |v67|, 1.0
  13ac0: v_cndmask_b32_e64 v69, 0, 1.0, s8
  13ac8: v_cmp_lt_f32_e64 s8, |v68|, 1.0
  13ad0: v_cndmask_b32_e64 v67, 0, 1.0, s8
  13ad8: s_branch 11                                          ; -> L_13b08
  13adc: s_nop 0
L_13ae0:
  13ae0: v_mul_legacy_f32_e32 v67, v67, v67
  13ae4: v_fmac_f32_e32 v67, v68, v68
  13ae8: v_fmac_f32_e32 v67, v69, v69
  13aec: v_sqrt_f32_e32 v67, v67
  13af0: v_cmp_gt_f32_e32 vcc_lo, 1.0, v67
  13af4: v_cndmask_b32_e64 v67, 0, 1.0, vcc_lo
  13afc: v_mov_b32_e32 v69, v67
  13b00: v_mov_b32_e32 v70, v67
  13b04: s_nop 0
L_13b08:
  13b08: s_addk_i32 s36, 0x5a7
  13b0c: s_buffer_load_dwordx8 s[8:15], s[32:35], s37
  13b14: s_waitcnt lgkmcnt(0)
  13b18: s_lshl_b32 s8, s36, 4
  13b1c: v_mul_legacy_f32_e32 v68, 0x3b808081, v70            ; 0x3b808081=0.003921569f
  13b24: s_or_b32 s13, s8, 12
  13b28: s_load_dwordx4 s[8:11], s[4:5], 0xba0
  13b30: v_mul_legacy_f32_e32 v68, v68, v69
  13b34: v_mul_legacy_f32_e32 v67, v68, v67
  13b38: v_fma_mix_f32 v69, v63, s12, 0 op_sel_hi:[0,1,0]
  13b40: v_fma_mix_f32 v70, v63, s14, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  13b48: s_waitcnt lgkmcnt(0)
  13b4c: s_buffer_load_dword s8, s[8:11], s13
  13b54: s_bfe_u32 s9, s15, 0x20000
  13b5c: s_waitcnt lgkmcnt(0)
  13b60: v_cvt_f32_ubyte0_e32 v68, s8
  13b64: s_bfe_u32 s8, s15, 0x50008
  13b6c: v_mul_legacy_f32_e32 v67, v67, v68
  13b70: s_waitcnt vmcnt(0)
  13b74: v_mul_legacy_f32_e32 v68, v67, v65
  13b78: v_cvt_f32_ubyte0_e32 v65, s8
  13b7c: v_mul_legacy_f32_e32 v64, v67, v64
  13b80: v_mul_legacy_f32_e32 v66, v67, v66
  13b84: s_xor_b32 s8, s16, s7
  13b88: s_cmp_eq_u32 s9, 0
  13b8c: s_cbranch_scc1 24                                    ; -> L_13bf0
  13b90: v_sub_f32_e32 v71, 1.0, v67
  13b94: v_sub_f32_e32 v64, v64, v44
  13b98: v_sub_f32_e32 v68, v68, v36
  13b9c: v_sub_f32_e32 v66, v66, v32
  13ba0: v_sub_f32_e32 v69, v69, v59
  13ba4: v_sub_f32_e32 v70, v70, v56
  13ba8: v_mul_legacy_f32_e32 v54, v71, v54
  13bac: v_mul_legacy_f32_e32 v53, v71, v53
  13bb0: v_mul_legacy_f32_e32 v52, v71, v52
  13bb4: v_sub_f32_e32 v71, v63, v57
  13bb8: v_fmac_f32_e64 v46, -v67, v46
  13bc0: v_fmac_f32_e64 v47, -v67, v47
  13bc8: v_fmac_f32_e64 v48, -v67, v48
  13bd0: v_mul_legacy_f32_e32 v64, v64, v67
  13bd4: v_mul_legacy_f32_e32 v68, v68, v67
  13bd8: v_mul_legacy_f32_e32 v66, v66, v67
  13bdc: v_mul_legacy_f32_e32 v69, v69, v67
  13be0: v_mul_legacy_f32_e32 v70, v70, v67
  13be4: v_mul_legacy_f32_e32 v71, v71, v67
  13be8: s_branch 3                                           ; -> L_13bf8
  13bec: s_nop 0
L_13bf0:
  13bf0: v_mov_b32_e32 v71, v63
  13bf4: s_nop 0
L_13bf8:
  13bf8: v_add_f32_e32 v72, -1.0, v58
  13bfc: v_sub_f32_e32 v73, 1.0, v58
  13c00: v_add_f32_e32 v59, v59, v69
  13c04: v_add_f32_e32 v56, v56, v70
  13c08: v_add_f32_e32 v32, v32, v66
  13c0c: v_mul_legacy_f32_e32 v72, 0x3d042108, v72            ; 0x3d042108=0.03225806f
  13c14: v_add_f32_e32 v36, v36, v68
  13c18: v_add_f32_e32 v44, v44, v64
  13c1c: v_add_f32_e32 v57, v71, v57
  13c20: s_cmp_eq_u32 s7, s16
  13c24: v_fmac_f32_e32 v73, v72, v65
  13c28: v_fmac_f32_e32 v58, v73, v67
  13c2c: s_cbranch_scc0 -170                                  ; -> L_13988
L_13c30:
  13c30: s_add_i32 s39, s39, 1
  13c34: s_cmp_eq_u32 s39, 2
  13c38: s_cbranch_scc0 -207                                  ; -> L_13900
L_13c3c:
  13c3c: s_mov_b32 exec_lo, s6
  13c40: v_cmp_lt_f32_e32 vcc_lo, 0, v57
  13c44: v_rcp_f32_e32 v57, v57
  13c48: s_mov_b32 s6, exec_lo
  13c4c: v_mul_legacy_f32_e32 v60, v57, v56
  13c50: v_mul_legacy_f32_e32 v59, v57, v59
  13c54: v_cndmask_b32_e32 v57, v56, v60, vcc_lo
  13c58: v_cndmask_b32_e32 v56, 1.0, v59, vcc_lo
  13c5c: v_mov_b32_e32 v59, 0
  13c60: v_mov_b32_e32 v60, v59
  13c64: v_mov_b32_e32 v61, v59
  13c68: v_cmpx_eq_f32_e32 0, v58
  13c6c: s_cbranch_execz 0xfd                                 ; -> L_14064
  13c70: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  13c78: s_waitcnt lgkmcnt(0)
  13c7c: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  13c84: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  13c8c: s_waitcnt lgkmcnt(0)
  13c90: v_mul_legacy_f32_e32 v58, s8, v31
  13c94: v_mul_legacy_f32_e32 v60, s12, v31
  13c98: v_mul_legacy_f32_e32 v61, s16, v31
  13c9c: v_fmac_f32_e32 v58, s9, v27
  13ca0: v_fmac_f32_e32 v60, s13, v27
  13ca4: v_fmac_f32_e32 v61, s17, v27
  13ca8: v_fmac_f32_e32 v58, s10, v45
  13cac: v_fmac_f32_e32 v60, s14, v45
  13cb0: v_fmac_f32_e32 v61, s18, v45
  13cb4: v_add_f32_e32 v59, s11, v58
  13cb8: v_add_f32_e32 v60, s15, v60
  13cbc: v_add_f32_e32 v58, s19, v61
  13cc0: v_fma_f32 v62, v59, 2.0, -1.0
  13cc8: v_fma_f32 v63, v60, 2.0, -1.0
  13cd0: v_cmp_gt_f32_e64 s2, |v62|, 1.0
  13cd8: v_cmp_gt_f32_e64 s3, |v63|, 1.0
  13ce0: v_and_b32_e32 v45, 0x7fffffff, v62
  13ce8: v_and_b32_e32 v62, 0x7fffffff, v63
  13cf0: s_or_b32 s2, s2, s3
  13cf4: s_and_saveexec_b32 s2, s2
  13cf8: v_mov_b32_e32 v59, 0
  13cfc: v_mov_b32_e32 v45, 1.0
  13d00: v_mov_b32_e32 v60, v59
  13d04: v_mov_b32_e32 v61, v59
  13d08: s_andn2_b32 exec_lo, s2, exec_lo
  13d0c: s_cbranch_execz 19                                   ; -> L_13d5c
  13d10: s_load_dwordx8 s[8:15], s[4:5], 0x860
  13d18: v_mov_b32_e32 v61, 1.0
  13d1c: s_movk_i32 s16, 0x92
  13d20: s_mov_b32 s17, 0xc00000
  13d28: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  13d30: s_mov_b32 s19, 0
  13d34: v_max_f32_e32 v45, v45, v62
  13d38: v_add_f32_e32 v45, 0xbf666666, v45                   ; 0xbf666666=-0.9f
  13d40: v_mul_legacy_f32_e64 v45, 0x41200000, v45 clamp      ; 0x41200000=10f
  13d4c: s_waitcnt lgkmcnt(0)
  13d50: image_sample_l v[59:61], [v59,v60,v61], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_13d5c:
  13d5c: s_mov_b32 exec_lo, s2
  13d60: s_load_dwordx4 s[36:39], s[4:5], 0xbc0
  13d68: s_load_dwordx4 s[40:43], s[72:73], 0x1e0
  13d70: s_load_dwordx4 s[44:47], s[4:5], 0x220
  13d78: s_load_dwordx4 s[56:59], s[4:5], 0x280
  13d80: v_mul_legacy_f32_e32 v62, 0x3903126f, v25            ; 0x3903126f=0.000125f
  13d88: s_load_dwordx8 s[8:15], s[4:5], 0x680
  13d90: s_load_dwordx8 s[16:23], s[4:5], 0x620
  13d98: s_load_dwordx8 s[24:31], s[4:5], 0xa60
  13da0: s_waitcnt vmcnt(0)
  13da4: v_fma_f32 v58, v60, v58, -v59
  13dac: v_log_f32_e32 v62, v62
  13db0: v_add_f32_e32 v66, v26, v26
  13db4: s_movk_i32 s32, 0x92
  13db8: s_mov_b32 s33, 0xc00000
  13dc0: v_max_f32_e32 v58, 0, v58
  13dc4: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  13dcc: s_mov_b32 s35, 0
  13dd0: v_mov_b32_e32 v63, 0
  13dd4: v_cmp_class_f32_e64 s2, -2.0, 0x204
  13de0: v_min_f32_e32 v61, v61, v58
  13de4: v_mul_legacy_f32_e32 v26, 0x3e800000, v62            ; 0x3e800000=0.25f
  13dec: v_max3_f32 v64, v46, v47, v48
  13df4: s_load_dwordx4 s[60:63], s[4:5], 0x2e0
  13dfc: s_waitcnt lgkmcnt(0)
  13e00: s_buffer_load_dword s7, s[44:47], 8
  13e08: s_buffer_load_dwordx4 s[44:47], s[56:59], 0x7cc
  13e10: s_buffer_load_dword s56, s[36:39], 0x86c
  13e18: v_exp_f32_e32 v26, v26
  13e1c: s_buffer_load_dword s58, s[36:39], 0x948
  13e24: s_buffer_load_dword s57, s[36:39], 0xa18
  13e2c: s_waitcnt lgkmcnt(0)
  13e30: s_buffer_load_dword s47, s[36:39], 0xa2c
  13e38: s_buffer_load_dword s40, s[40:43], 60
  13e40: v_cndmask_b32_e64 v65, -2.0, 2.0, s2
  13e48: s_buffer_load_dwordx2 s[2:3], s[36:39], 0x444
  13e50: s_buffer_load_dwordx4 s[36:39], s[36:39], 0x450
  13e58: s_load_dwordx4 s[64:67], s[4:5], 0x340
  13e60: image_sample_lz v[58:60], v26, s[24:31], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_1D
  13e68: v_mul_legacy_f32_e32 v26, 0xbfb8aa3b, v61            ; 0xbfb8aa3b=-1.442695f
  13e70: v_exp_f32_e32 v67, v26
  13e74: s_buffer_load_dword s25, s[60:63], 0x4c8
  13e7c: v_fma_f32 v31, s46, v31, s44
  13e84: v_fma_f32 v61, s46, v27, s45
  13e8c: v_mul_legacy_f32_e64 v68, s56, v25 clamp
  13e94: v_fma_f32 v64, s58, v64, -1.0
  13e9c: v_mul_legacy_f32_e32 v69, s57, v55
  13ea0: s_waitcnt lgkmcnt(0)
  13ea4: v_mul_legacy_f32_e32 v54, s47, v54
  13ea8: image_sample_lz v[25:27], [v31,v61,v63], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  13eb4: image_sample_lz v[61:63], [v31,v61,v63], s[16:23], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  13ec0: v_mul_legacy_f32_e64 v31, v64, v65 clamp
  13ec8: v_mul_legacy_f32_e32 v53, s47, v53
  13ecc: s_buffer_load_dword s24, s[64:67], 0xf0
  13ed4: v_mul_legacy_f32_e32 v52, s47, v52
  13ed8: s_cmp_eq_u32 s40, 0
  13edc: v_mul_legacy_f32_e32 v31, v31, v57
  13ee0: v_add_f32_e64 v57, v67, s2 clamp
  13ee8: s_cselect_b32 s2, exec_lo, 0
  13eec: v_cndmask_b32_e64 v64, 1.0, v56, s2
  13ef4: v_fma_f32 v65, v31, v31, 1.0
  13efc: v_sub_f32_e32 v67, s3, v57
  13f00: v_fma_f32 v70, -v31, v31, 1.0
  13f08: v_fmac_f32_e64 v65, -v66, v31
  13f10: v_fmac_f32_e32 v57, v67, v45
  13f14: v_log_f32_e32 v31, v65
  13f18: v_mul_legacy_f32_e32 v45, v57, v55
  13f1c: v_add_f32_e32 v57, 0xbe800000, v57                   ; 0xbe800000=-0.25f
  13f24: v_mul_legacy_f32_e32 v65, s36, v45
  13f28: v_mul_legacy_f32_e64 v57, 0x3faaaaab, v57 clamp      ; 0x3faaaaab=1.333333f
  13f34: v_mul_legacy_f32_e32 v66, s37, v45
  13f38: v_mul_legacy_f32_e32 v45, s38, v45
  13f3c: v_mul_legacy_f32_e32 v31, 0x3fc00000, v31            ; 0x3fc00000=1.5f
  13f44: v_mul_legacy_f32_e32 v51, v51, v57
  13f48: v_mul_legacy_f32_e32 v50, v50, v57
  13f4c: v_mul_legacy_f32_e32 v49, v49, v57
  13f50: v_exp_f32_e32 v31, v31
  13f54: v_med3_f32 v51, v51, 0, s25
  13f5c: v_med3_f32 v50, v50, 0, s25
  13f64: v_med3_f32 v49, v49, 0, s25
  13f6c: v_mul_legacy_f32_e32 v51, v51, v55
  13f70: v_mul_legacy_f32_e32 v50, v50, v55
  13f74: v_mul_legacy_f32_e32 v49, v49, v55
  13f78: v_rcp_f32_e32 v31, v31
  13f7c: v_mul_legacy_f32_e32 v31, v70, v31
  13f80: v_mul_legacy_f32_e32 v31, 0x3da2f983, v31            ; 0x3da2f983=0.07957747f
  13f88: s_waitcnt vmcnt(2)
  13f8c: v_mul_legacy_f32_e32 v55, v65, v58
  13f90: v_mul_legacy_f32_e32 v57, v66, v59
  13f94: v_mul_legacy_f32_e32 v45, v45, v60
  13f98: s_waitcnt lgkmcnt(0)
  13f9c: v_mul_legacy_f32_e32 v55, s24, v55
  13fa0: v_mul_legacy_f32_e32 v57, s24, v57
  13fa4: v_mul_legacy_f32_e32 v45, s24, v45
  13fa8: s_waitcnt vmcnt(1)
  13fac: v_mul_legacy_f32_e32 v58, 0x3f62dfcf, v25            ; 0x3f62dfcf=0.8862275f
  13fb4: s_waitcnt vmcnt(0)
  13fb8: v_sub_f32_e32 v59, v62, v26
  13fbc: v_sub_f32_e32 v60, v63, v27
  13fc0: v_sub_f32_e32 v25, v61, v25
  13fc4: v_mul_legacy_f32_e32 v26, 0x3f62dfcf, v26            ; 0x3f62dfcf=0.8862275f
  13fcc: v_mul_legacy_f32_e32 v27, 0x3f62dfcf, v27            ; 0x3f62dfcf=0.8862275f
  13fd4: v_mul_legacy_f32_e32 v59, 0x3f62dfcf, v59            ; 0x3f62dfcf=0.8862275f
  13fdc: v_mul_legacy_f32_e32 v60, 0x3f62dfcf, v60            ; 0x3f62dfcf=0.8862275f
  13fe4: v_mul_legacy_f32_e32 v25, 0x3f62dfcf, v25            ; 0x3f62dfcf=0.8862275f
  13fec: v_mul_legacy_f32_e32 v58, s7, v58
  13ff0: v_mul_legacy_f32_e32 v26, s7, v26
  13ff4: v_mul_legacy_f32_e32 v59, s7, v59
  13ff8: v_mul_legacy_f32_e32 v27, s7, v27
  13ffc: v_mul_legacy_f32_e32 v25, s7, v25
  14000: v_mul_legacy_f32_e32 v60, s7, v60
  14004: v_fmac_f32_e32 v26, v59, v68
  14008: v_fmac_f32_e32 v58, v25, v68
  1400c: v_fmac_f32_e32 v27, v60, v68
  14010: v_mul_legacy_f32_e32 v26, v26, v56
  14014: v_mul_legacy_f32_e32 v25, v58, v56
  14018: v_mul_legacy_f32_e32 v27, v27, v56
  1401c: v_mul_legacy_f32_e32 v26, v26, v69
  14020: v_mul_legacy_f32_e32 v25, v25, v69
  14024: v_mul_legacy_f32_e32 v27, v27, v69
  14028: v_fma_f32 v56, v57, v31, v26
  14030: v_mul_legacy_f32_e32 v60, v53, v26
  14034: v_fma_f32 v55, v55, v31, v25
  1403c: v_mul_legacy_f32_e32 v61, v54, v25
  14040: v_mul_legacy_f32_e32 v59, v52, v27
  14044: v_fma_f32 v25, v45, v31, v27
  1404c: v_fmac_f32_e32 v60, v56, v47
  14050: v_fmac_f32_e32 v61, v55, v46
  14054: v_fmac_f32_e32 v59, v25, v48
  14058: v_fmac_f32_e32 v60, v50, v64
  1405c: v_fmac_f32_e32 v61, v51, v64
  14060: v_fmac_f32_e32 v59, v49, v64
L_14064:
  14064: s_mov_b32 exec_lo, s6
  14068: v_mul_legacy_f32_e32 v25, 0xbfb8aa3b, v40            ; 0xbfb8aa3b=-1.442695f
  14070: v_max_f32_e32 v31, 0x358637bd, v44                   ; 0x358637bd=1e-06f
  14078: v_mul_legacy_f32_e32 v27, v25, v36
  1407c: v_mul_legacy_f32_e32 v26, v25, v44
  14080: v_mul_legacy_f32_e32 v25, v25, v32
  14084: v_max_f32_e32 v36, 0x358637bd, v36                   ; 0x358637bd=1e-06f
  1408c: v_max_f32_e32 v32, 0x358637bd, v32                   ; 0x358637bd=1e-06f
  14094: v_exp_f32_e32 v27, v27
  14098: v_exp_f32_e32 v26, v26
  1409c: v_exp_f32_e32 v44, v25
  140a0: v_sub_f32_e32 v47, 1.0, v27
  140a4: v_sub_f32_e32 v40, 1.0, v26
  140a8: v_rcp_f32_e32 v31, v31
  140ac: v_mul_legacy_f32_e32 v47, v47, v60
  140b0: v_sub_f32_e32 v45, 1.0, v44
  140b4: v_rcp_f32_e32 v36, v36
  140b8: v_mul_legacy_f32_e32 v40, v40, v61
  140bc: v_mul_legacy_f32_e32 v45, v45, v59
  140c0: v_rcp_f32_e32 v32, v32
  140c4: v_mul_legacy_f32_e32 v46, v40, v31
  140c8: v_mul_legacy_f32_e32 v36, v47, v36
  140cc: v_fmac_f32_e32 v43, v46, v35
  140d0: v_mul_legacy_f32_e32 v35, v26, v35
  140d4: v_mul_legacy_f32_e32 v32, v45, v32
  140d8: v_fmac_f32_e32 v42, v36, v34
  140dc: v_mul_legacy_f32_e32 v34, v27, v34
  140e0: v_fmac_f32_e32 v41, v32, v33
  140e4: v_mul_legacy_f32_e32 v33, v44, v33
L_140e8:
  140e8: s_mov_b32 exec_lo, s53
  140ec: v_add_f32_e32 v25, -1.0, v35
  140f0: v_add_f32_e32 v26, -1.0, v34
  140f4: v_add_f32_e32 v46, -1.0, v33
  140f8: v_mul_legacy_f32_e32 v36, v43, v39
  140fc: v_mul_legacy_f32_e32 v35, v42, v39
  14100: v_fma_f32 v34, v25, v39, 1.0
  14108: v_fma_f32 v33, v26, v39, 1.0
  14110: v_fma_f32 v31, v46, v39, 1.0
  14118: v_mul_legacy_f32_e32 v32, v41, v39
L_1411c:
  1411c: s_mov_b32 exec_lo, s75
  14120: v_cmp_le_f32_e32 vcc_lo, 0x461c4000, v37             ; 0x461c4000=10000f
  14128: s_and_b32 vcc_lo, exec_lo, vcc_lo
  1412c: s_cbranch_vccnz 13                                   ; -> L_14164
  14130: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  14138: s_waitcnt lgkmcnt(0)
  1413c: s_buffer_load_dwordx2 s[2:3], s[8:11], 0xa10
  14144: s_waitcnt lgkmcnt(0)
  14148: v_fma_f32 v25, v37, s2, s3 clamp
  14150: v_max_f32_e32 v40, 0x3d4ccccd, v25                   ; 0x3d4ccccd=0.05f
  14158: v_mul_legacy_f32_e32 v34, v40, v34
  1415c: v_mul_legacy_f32_e32 v33, v40, v33
  14160: v_mul_legacy_f32_e32 v31, v40, v31
L_14164:
  14164: s_lshr_b32 s2, s84, 22
  14168: v_mov_b32_e32 v25, 0
  1416c: v_mov_b32_e32 v27, 1.0
  14170: s_and_b32 s2, 1, s2
  14174: s_cmp_eq_u32 s2, 1
  14178: v_mov_b32_e32 v44, v25
  1417c: v_mov_b32_e32 v39, v27
  14180: v_mov_b32_e32 v40, v27
  14184: v_mov_b32_e32 v41, v25
  14188: s_cselect_b32 s2, exec_lo, 0
  1418c: s_or_b32 s3, s1, s0
  14190: s_and_b32 s2, s3, s2
  14194: s_and_saveexec_b32 s53, s2
  14198: s_cbranch_execz 0xa24                                ; -> L_16a2c
  1419c: s_andn2_b32 vcc_lo, exec_lo, s0
  141a0: s_cbranch_vccnz 5                                    ; -> L_141b8
  141a4: v_min_f32_e32 v27, v37, v38
  141a8: v_cmp_lt_f32_e32 vcc_lo, 0, v12
  141ac: v_mov_b32_e32 v25, 0
  141b0: v_cndmask_b32_e32 v27, v37, v27, vcc_lo
  141b4: s_branch 8                                           ; -> L_141d8
L_141b8:
  141b8: v_sub_f32_e32 v25, v37, v38
  141bc: v_max_f32_e32 v25, 0x38d1b717, v25                   ; 0x38d1b717=0.0001f
  141c4: v_cndmask_b32_e64 v27, 0, v25, s1
  141cc: v_cndmask_b32_e64 v25, 0, v38, s1
  141d4: s_nop 0
L_141d8:
  141d8: s_load_dwordx4 s[56:59], s[4:5], 0xbc0
  141e0: v_fma_f32 v40, v25, v14, v19
  141e8: v_fma_f32 v39, v25, v13, v21
  141f0: v_fmac_f32_e32 v16, v25, v12
  141f4: s_waitcnt lgkmcnt(0)
  141f8: s_buffer_load_dwordx4 s[60:63], s[56:59], 0x730
  14200: s_buffer_load_dword s2, s[56:59], 0x73c
  14208: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x740
  14210: s_waitcnt lgkmcnt(0)
  14214: v_mov_b32_e32 v25, s62
  14218: v_mov_b32_e32 v37, s61
  1421c: v_mov_b32_e32 v46, s10
  14220: v_mov_b32_e32 v42, s9
  14224: v_mov_b32_e32 v47, s8
  14228: v_mov_b32_e32 v38, s60
  1422c: s_and_b32 s3, s2, 8
  14230: s_cmp_eq_u32 s3, 0
  14234: s_cbranch_scc1 0x65                                  ; -> L_143cc
  14238: s_load_dwordx4 s[8:11], s[4:5], 0xc00
  14240: s_movk_i32 s64, 0x92
  14244: s_mov_b32 s65, 0xc00000
  1424c: s_mov_b32 s66, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  14254: s_mov_b32 s67, 0
  14258: s_waitcnt lgkmcnt(0)
  1425c: s_buffer_load_dwordx8 s[8:15], s[8:11], null
  14264: s_load_dwordx8 s[24:31], s[4:5], 0x840
  1426c: s_load_dwordx8 s[16:23], s[4:5], 0x5e0
  14274: s_load_dwordx8 s[40:47], s[4:5], 0xaa0
  1427c: s_load_dwordx8 s[32:39], s[4:5], 0x580
  14284: s_waitcnt lgkmcnt(0)
  14288: v_rcp_f32_e32 v25, s14
  1428c: v_subrev_f32_e32 v47, s12, v40
  14290: v_subrev_f32_e32 v41, s13, v39
  14294: v_subrev_f32_e32 v43, s8, v40
  14298: v_subrev_f32_e32 v44, s9, v39
  1429c: v_rcp_f32_e32 v26, s15
  142a0: v_rcp_f32_e32 v37, s10
  142a4: v_mul_legacy_f32_e32 v25, v47, v25
  142a8: v_rcp_f32_e32 v38, s11
  142ac: v_fma_f32 v26, -v41, v26, 1.0
  142b4: v_mul_legacy_f32_e32 v37, v43, v37
  142b8: v_fma_f32 v38, -v44, v38, 1.0
  142c0: image_sample_lz v[41:44], v[25:26], s[24:31], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  142c8: image_sample_lz v[45:48], v[37:38], s[16:23], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  142d0: image_sample_lz v[49:52], v[25:26], s[40:47], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  142d8: s_waitcnt vmcnt(3)
  142dc: image_sample_lz v[53:56], v[37:38], s[32:39], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  142e4: v_mul_legacy_f32_e64 v25, s14, 0.5
  142ec: v_mul_legacy_f32_e64 v26, s15, 0.5
  142f4: v_fma_f32 v37, -0.5, s14, v40
  142fc: v_fma_f32 v38, -0.5, s15, v39
  14304: v_rcp_f32_e32 v25, v25
  14308: v_subrev_f32_e32 v37, s12, v37
  1430c: v_subrev_f32_e32 v38, s13, v38
  14310: v_rcp_f32_e32 v26, v26
  14314: v_mul_legacy_f32_e64 v25, |v37|, v25 clamp
  1431c: v_mul_legacy_f32_e64 v26, |v38|, v26 clamp
  14324: v_max_f32_e32 v25, v25, v26
  14328: v_add_f32_e32 v25, 0xbf4ccccd, v25                   ; 0xbf4ccccd=-0.8f
  14330: v_mul_legacy_f32_e64 v25, 0x40a00001, v25 clamp      ; 0x40a00001=5f
  1433c: v_madak_f32 v26, -2.0, v25, 0x40400000               ; 0x40400000=3f
  14344: v_mul_legacy_f32_e32 v25, v25, v25
  14348: v_mul_legacy_f32_e32 v25, v25, v26
  1434c: s_waitcnt vmcnt(2)
  14350: v_sub_f32_e32 v26, v45, v41
  14354: v_sub_f32_e32 v37, v46, v42
  14358: v_sub_f32_e32 v38, v47, v43
  1435c: v_sub_f32_e32 v45, v48, v44
  14360: s_waitcnt vmcnt(0)
  14364: v_sub_f32_e32 v46, v53, v49
  14368: v_sub_f32_e32 v47, v54, v50
  1436c: v_sub_f32_e32 v48, v55, v51
  14370: v_sub_f32_e32 v53, v56, v52
  14374: v_fma_f32 v26, v25, v26, v41
  1437c: v_fma_f32 v37, v25, v37, v42
  14384: v_fma_f32 v42, v25, v45, v44
  1438c: v_fma_f32 v41, v25, v38, v43
  14394: v_fma_f32 v43, v25, v46, v49
  1439c: v_fma_f32 v44, v25, v47, v50
  143a4: v_fma_f32 v45, v25, v53, v52
  143ac: v_fma_f32 v46, v25, v48, v51
  143b4: v_mul_legacy_f32_e32 v38, v26, v42
  143b8: v_mul_legacy_f32_e32 v37, v37, v42
  143bc: v_mul_legacy_f32_e32 v25, v41, v42
  143c0: v_mul_legacy_f32_e32 v47, v43, v45
  143c4: v_mul_legacy_f32_e32 v42, v44, v45
  143c8: v_mul_legacy_f32_e32 v46, v46, v45
L_143cc:
  143cc: s_and_b32 s3, s2, 40
  143d0: s_cmp_lg_u32 s3, 40
  143d4: s_cbranch_scc1 9                                     ; -> L_143fc
  143d8: s_buffer_load_dwordx4 s[8:11], s[56:59], 0x740
  143e0: v_mul_legacy_f32_e32 v38, s60, v38
  143e4: v_mul_legacy_f32_e32 v37, s61, v37
  143e8: v_mul_legacy_f32_e32 v25, s62, v25
  143ec: s_waitcnt lgkmcnt(0)
  143f0: v_mul_legacy_f32_e32 v47, s8, v47
  143f4: v_mul_legacy_f32_e32 v42, s9, v42
  143f8: v_mul_legacy_f32_e32 v46, s10, v46
L_143fc:
  143fc: s_and_b32 s2, s2, 16
  14400: s_cmp_eq_u32 s2, 0
  14404: s_cbranch_scc1 18                                    ; -> L_14450
  14408: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  14410: s_waitcnt lgkmcnt(0)
  14414: s_buffer_load_dwordx8 s[8:15], s[8:11], 0x700
  1441c: s_waitcnt lgkmcnt(0)
  14420: v_sub_f32_e32 v26, s8, v38
  14424: v_sub_f32_e32 v41, s9, v37
  14428: v_sub_f32_e32 v43, s10, v25
  1442c: v_sub_f32_e32 v44, s12, v47
  14430: v_sub_f32_e32 v45, s13, v42
  14434: v_sub_f32_e32 v48, s14, v46
  14438: v_fmac_f32_e32 v38, s11, v26
  1443c: v_fmac_f32_e32 v37, s11, v41
  14440: v_fmac_f32_e32 v25, s11, v43
  14444: v_fmac_f32_e32 v47, s11, v44
  14448: v_fmac_f32_e32 v42, s11, v45
  1444c: v_fmac_f32_e32 v46, s11, v48
L_14450:
  14450: v_cndmask_b32_e64 v26, 1.0, -1.0, s0
  14458: v_mov_b32_e32 v43, 0xbe99999a                        ; 0xbe99999a=-0.3f
  14460: v_mul_legacy_f32_e32 v41, v13, v13
  14464: s_mov_b32 s2, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  1446c: s_load_dwordx4 s[12:15], s[4:5], 0x280
  14474: v_mul_legacy_f32_e32 v44, v12, v26
  14478: v_mul_legacy_f32_e32 v45, -2.0, v26
  1447c: v_cndmask_b32_e64 v43, 0x3e99999a, v43, s0           ; 0x3e99999a=0.3f
  14488: v_fmac_f32_e32 v41, v14, v14
  1448c: v_max_f32_e32 v42, v42, v37
  14490: s_mov_b32 s3, exec_lo
  14494: v_fma_f32 v55, v45, v44, v12
  1449c: v_add_f32_e32 v44, s49, v39
  144a0: v_add_f32_e32 v45, s50, v16
  144a4: s_mov_b32 s6, exec_lo
  144a8: s_mov_b32 s16, 0
  144ac: v_add_f32_e32 v49, v55, v43
  144b0: v_mad_u32_u24 v56, 0xc083c5, v44, s2
  144bc: v_mad_u32_u24 v57, 0xc083c5, v45, s2
  144c8: v_fma_f32 v43, v49, v49, v41
  144d0: s_waitcnt lgkmcnt(0)
  144d4: s_buffer_load_dwordx4 s[8:11], s[12:15], 0x634
  144dc: v_rsq_f32_e32 v50, v43
  144e0: v_mul_legacy_f32_e32 v52, v50, v14
  144e4: v_mul_legacy_f32_e32 v48, v50, v13
  144e8: v_mul_legacy_f32_e32 v49, v50, v49
  144ec: v_max_f32_e64 v43, |v52|, |v48|
  144f4: s_waitcnt vmcnt(0)
  144f8: v_min_f32_e64 v53, |v52|, |v48|
  14500: v_cmp_lt_f32_e64 vcc_lo, |v52|, |v48|
  14508: v_add_f32_e32 v43, 0x1f800000, v43                   ; 0x1f800000=f16(0,0.0073242)
  14510: v_rcp_f32_e32 v51, v43
  14514: v_add_f32_e32 v43, s48, v40
  14518: v_mad_u32_u24 v54, 0xc083c5, v43, s2
  14524: s_mov_b32 s2, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  1452c: v_mul_legacy_f32_e32 v53, v53, v51
  14530: v_mad_u32_u24 v51, v56, v57, v54
  14538: v_fma_f32 v54, v53, s2, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  14544: v_mad_u32_u24 v56, v51, v57, v56
  1454c: v_lshrrev_b32_e32 v58, 12, v51
  14550: s_buffer_load_dword s2, s[12:15], 0x690
  14558: v_fmaak_f32 v54, v54, v53, 0x3db4962e                ; 0x3db4962e=0.08817707f
  14560: v_mad_u32_u24 v57, v51, v56, v57
  14568: v_lshrrev_b32_e32 v59, 12, v56
  1456c: v_xor_b32_e32 v51, v58, v51
  14570: v_fmaak_f32 v54, v54, v53, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  14578: v_lshrrev_b32_e32 v60, 12, v57
  1457c: v_fmaak_f32 v50, v54, v53, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  14584: v_xor_b32_e32 v54, v59, v56
  14588: v_xor_b32_e32 v56, v60, v57
  1458c: v_sub_f32_e64 v57, 1.0, |v49|
  14594: s_waitcnt lgkmcnt(0)
  14598: v_fma_f32 v59, s11, v43, s8
  145a0: v_fmaak_f32 v50, v50, v53, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  145a8: v_fma_f32 v60, s11, v44, s9
  145b0: v_mad_u32_u24 v51, v54, v56, v51
  145b8: v_sqrt_f32_e32 v57, v57
  145bc: v_fma_f32 v62, s2, v45, s10
  145c4: v_fmaak_f32 v58, v50, v53, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  145cc: v_fma_f32 v50, -v50, v53, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  145d8: v_mad_u32_u24 v53, v51, v56, v54
  145e0: v_cndmask_b32_e32 v50, v58, v50, vcc_lo
  145e4: v_mad_u32_u24 v54, v51, v53, v56
  145ec: v_and_b32_e32 v53, 0xffffff, v53
  145f4: v_cmp_gt_f32_e32 vcc_lo, 0, v49
  145f8: v_and_b32_e32 v58, 0x80000000, v52                   ; 0x80000000=-0f
  14600: v_fma_f32 v49, v57, -v50, v57
  14608: v_fma_f32 v56, -v50, v57, 1.0
  14610: v_and_b32_e32 v52, 0xffffff, v54
  14618: v_cvt_f32_u32_e32 v53, v53
  1461c: v_mul_legacy_f32_e32 v50, v50, v57
  14620: v_cndmask_b32_e32 v54, v49, v56, vcc_lo
  14624: v_cvt_f32_u32_e32 v61, v52
  14628: v_mul_legacy_f32_e32 v52, 0x33800000, v53            ; 0x33800000=f16(0,0.23438)
  14630: v_xor_b32_e32 v56, v54, v58
  14634: s_branch 20                                          ; -> L_14688
L_14638:
  14638: s_and_b32 exec_lo, s2, s6
  1463c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  14644: s_add_i32 s16, s16, 1
  14648: s_lshl_b32 s2, s16, 4
  1464c: s_add_i32 s7, s2, 0x634
  14654: s_addk_i32 s2, 0x690
  14658: s_waitcnt lgkmcnt(0)
  1465c: s_buffer_load_dwordx4 s[12:15], s[8:11], s7
  14664: s_buffer_load_dword s2, s[8:11], s2
  1466c: s_waitcnt lgkmcnt(0)
  14670: v_fma_f32 v59, s15, v43, s12
  14678: v_fma_f32 v60, s15, v44, s13
  14680: v_fma_f32 v62, s2, v45, s14
L_14688:
  14688: s_mov_b32 null, 0
  1468c: v_cmp_ge_f32_e64 s2, |v59|, 1.0
  14694: v_cmp_ge_f32_e64 s7, |v60|, 1.0
  1469c: v_cmp_ge_f32_e64 s8, |v62|, 1.0
  146a4: v_mov_b32_e32 v57, s16
  146a8: v_and_b32_e32 v53, 0x7fffffff, v59
  146b0: v_and_b32_e32 v54, 0x7fffffff, v60
  146b8: v_and_b32_e32 v58, 0x7fffffff, v62
  146c0: v_mov_b32_e32 v63, 0
  146c4: s_or_b32 s2, s2, s7
  146c8: s_or_b32 s2, s2, s8
  146cc: s_and_saveexec_b32 s2, s2
  146d0: s_cbranch_execz 11                                   ; -> L_14700
  146d4: s_nop 0
  146d8: s_load_dwordx4 s[8:11], s[4:5], 0x280
  146e0: s_waitcnt lgkmcnt(0)
  146e4: s_buffer_load_dword s7, s[8:11], 0x730
  146ec: s_waitcnt lgkmcnt(0)
  146f0: s_add_i32 s7, s7, -1
  146f4: s_cmp_gt_u32 s7, s16
  146f8: s_cselect_b32 s7, -1, 0
  146fc: v_mov_b32_e32 v63, s7
L_14700:
  14700: s_mov_b32 exec_lo, s2
  14704: v_cmp_eq_u32_e64 s2, -1, v63
  1470c: s_xor_b32 s2, s2, -1
  14710: s_and_saveexec_b32 s2, s2
  14714: s_nop 0
  14718: s_andn2_b32 s6, s6, exec_lo
  1471c: s_cbranch_scc1 -58                                   ; -> L_14638
  14720: s_mov_b32 exec_lo, s3
  14724: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1472c: v_fma_f32 v62, v62, 0.5, 0.5
  14734: v_mul_legacy_f32_e32 v61, 0x33800000, v61            ; 0x33800000=f16(0,0.23438)
  1473c: v_fma_f32 v60, v60, 0.5, 0.5
  14744: v_fma_f32 v59, v59, 0.5, 0.5
  1474c: v_and_b32_e32 v51, 0xffffff, v51
  14754: v_cvt_f32_u32_e32 v57, v57
  14758: v_sub_f32_e32 v49, 1.0, v49
  1475c: v_max3_f32 v53, v53, v54, v58
  14764: v_mov_b32_e32 v54, 0
  14768: v_cvt_f32_u32_e32 v51, v51
  1476c: v_and_b32_e32 v48, 0x80000000, v48                   ; 0x80000000=-0f
  14774: v_cndmask_b32_e32 v49, v50, v49, vcc_lo
  14778: v_max_f32_e32 v46, v46, v25
  1477c: v_max_f32_e32 v47, v47, v38
  14780: v_mul_legacy_f32_e32 v51, 0x33800000, v51            ; 0x33800000=f16(0,0.23438)
  14788: v_mov_b32_e32 v50, v54
  1478c: v_xor_b32_e32 v58, v49, v48
  14790: v_mov_b32_e32 v48, v54
  14794: v_mov_b32_e32 v49, v54
  14798: s_waitcnt lgkmcnt(0)
  1479c: s_buffer_load_dwordx2 s[28:29], s[8:11], 0x58c
  147a4: s_buffer_load_dword s8, s[8:11], 0x730
  147ac: v_mov_b32_e32 v72, v54
  147b0: s_mov_b32 s30, exec_lo
  147b4: s_waitcnt lgkmcnt(0)
  147b8: v_cvt_f32_u32_e32 v63, s29
  147bc: s_add_i32 s8, s8, -1
  147c0: v_fma_f32 v62, v63, v62, -0.5
  147c8: v_max_f32_e32 v66, 0, v62
  147cc: v_fract_f32_e32 v62, v66
  147d0: v_floor_f32_e32 v66, v66
  147d4: v_cmp_lt_f32_e64 s3, v61, v62
  147dc: v_cndmask_b32_e64 v61, 0, 1.0, s3
  147e4: v_cndmask_b32_e64 v63, 0, 1, s3
  147ec: v_sub_f32_e32 v61, v61, v62
  147f0: v_xor_b32_e32 v69, 1, v63
  147f4: v_mul_legacy_f32_e32 v61, v61, v26
  147f8: v_cmp_gt_f32_e64 s2, 0, v61
  14800: s_xor_b32 s6, s3, s2
  14804: v_cndmask_b32_e64 v61, 0, 1.0, s6
  1480c: v_cndmask_b32_e64 v64, 0, 1, s6
  14814: v_sub_f32_e32 v61, v61, v62
  14818: v_mul_legacy_f32_e32 v61, v61, v26
  1481c: v_cmp_gt_f32_e64 s3, 0, v61
  14824: v_cvt_f32_u32_e32 v61, s28
  14828: v_cndmask_b32_e64 v64, v64, v63, s3
  14830: v_fma_f32 v60, v61, v60, -0.5
  14838: v_fma_f32 v59, v61, v59, -0.5
  14840: v_cvt_f32_ubyte0_e32 v65, v64
  14844: v_max_f32_e32 v67, 0, v60
  14848: v_max_f32_e32 v68, 0, v59
  1484c: v_sub_f32_e32 v60, v65, v62
  14850: v_fract_f32_e32 v59, v67
  14854: v_mov_b32_e32 v65, v54
  14858: v_floor_f32_e32 v67, v67
  1485c: v_mul_legacy_f32_e32 v60, v60, v26
  14860: v_cmp_lt_f32_e64 s6, v52, v59
  14868: v_fract_f32_e32 v52, v68
  1486c: v_floor_f32_e32 v68, v68
  14870: v_cndmask_b32_e64 v59, 0, 1, s6
  14878: v_cmp_lt_f32_e64 s7, v51, v52
  14880: v_cmp_gt_f32_e64 s6, 0, v60
  14888: v_xor_b32_e32 v52, 1, v59
  1488c: v_cndmask_b32_e64 v70, 0, 1, s7
  14894: v_cndmask_b32_e64 v51, v64, v69, s6
  1489c: v_cndmask_b32_e64 v61, v59, v52, s2
  148a4: v_xor_b32_e32 v60, 1, v70
  148a8: v_cvt_f32_ubyte0_e32 v63, v51
  148ac: v_cndmask_b32_e64 v61, v61, v59, s2
  148b4: v_cndmask_b32_e64 v64, v70, v60, s2
  148bc: v_sub_f32_e32 v62, v63, v62
  148c0: v_cndmask_b32_e64 v61, v61, v52, s3
  148c8: v_cndmask_b32_e64 v63, v64, v70, s2
  148d0: v_mul_legacy_f32_e32 v62, v62, v26
  148d4: v_cvt_u32_f32_e32 v64, v57
  148d8: s_or_b32 s2, s6, s3
  148dc: v_cndmask_b32_e64 v73, v61, v59, s6
  148e4: v_cndmask_b32_e64 v71, v63, v60, s2
  148ec: v_cmp_gt_f32_e32 vcc_lo, 0, v62
  148f0: v_cmp_eq_u32_e64 s2, s8, v64
  148f8: v_mov_b32_e32 v59, 0
  148fc: v_mov_b32_e32 v61, v54
  14900: v_mov_b32_e32 v62, v54
  14904: v_mov_b32_e32 v63, v54
  14908: v_cndmask_b32_e64 v57, 0, v53, s2
  14910: v_mov_b32_e32 v60, v54
  14914: v_cndmask_b32_e32 v51, v51, v69, vcc_lo
  14918: v_cndmask_b32_e32 v52, v73, v52, vcc_lo
  1491c: v_cndmask_b32_e32 v53, v71, v70, vcc_lo
  14920: v_cmpx_gt_f32_e32 1.0, v57
  14924: s_cbranch_execz 0x13a                                ; -> L_14e10
  14928: v_cvt_i32_f32_e32 v48, v68
  1492c: v_cvt_i32_f32_e32 v49, v67
  14930: s_add_i32 s31, s28, -1
  14934: v_cvt_i32_f32_e32 v50, v66
  14938: s_load_dwordx4 s[12:15], s[4:5], 0x2c0
  14940: v_add_nc_u32_e32 v54, v53, v48
  14944: v_add_nc_u32_e32 v59, v52, v49
  14948: s_mul_i32 s2, s28, s28
  1494c: v_add_nc_u32_e32 v60, v51, v50
  14950: s_add_i32 s32, s29, -1
  14954: v_med3_i32 v54, v54, 0, s31
  1495c: v_med3_i32 v59, v59, 0, s31
  14964: s_mul_i32 s2, s2, s29
  14968: v_med3_i32 v60, v60, 0, s32
  14970: s_load_dwordx4 s[8:11], s[4:5], 0x420
  14978: v_mul_lo_u32 v61, s29, v54
  14980: v_mul_lo_u32 v63, s29, v59
  14988: v_mul_lo_u32 v54, s2, v64
  14990: v_mov_b32_e32 v62, 0
  14994: v_mov_b32_e32 v59, 0
  14998: v_mul_lo_u32 v61, v61, s28
  149a0: v_add_nc_u32_e32 v60, v63, v60
  149a4: v_mov_b32_e32 v65, v62
  149a8: v_mov_b32_e32 v67, v62
  149ac: v_mov_b32_e32 v69, v62
  149b0: v_mov_b32_e32 v70, v62
  149b4: v_mov_b32_e32 v66, v62
  149b8: v_mov_b32_e32 v68, v62
  149bc: v_add3_u32 v60, v60, v61, v54
  149c4: v_mov_b32_e32 v71, v62
  149c8: s_waitcnt lgkmcnt(0)
  149cc: buffer_load_format_x v64, v60, s[12:15], 0 idxen
  149d4: buffer_load_format_x v60, v60, s[8:11], 0 idxen
  149dc: s_waitcnt vmcnt(1)
  149e0: v_lshrrev_b32_e32 v61, 29, v64
  149e4: v_bfe_u32 v63, v64, 29, 1
  149ec: s_waitcnt vmcnt(0)
  149f0: v_cmp_gt_f32_e64 s2, 1.0, v60
  149f8: v_cmp_lt_f32_e64 s7, 0, v60
  14a00: v_cmp_eq_u32_e32 vcc_lo, -1, v64
  14a04: v_and_b32_e32 v61, 1, v61
  14a08: v_cmp_eq_u32_e64 s6, 0, v63
  14a10: v_and_b32_e32 v63, 0x1ffff, v64
  14a18: v_cndmask_b32_e64 v60, 0, 1.0, s7
  14a20: v_cmp_eq_u32_e64 s3, 1, v61
  14a28: s_and_b32 s2, s6, s2
  14a2c: v_cndmask_b32_e64 v61, 0, 1.0, s2
  14a34: s_or_b32 s2, vcc_lo, s3
  14a38: s_xor_b32 s2, s2, -1
  14a3c: s_and_saveexec_b32 s6, s2
  14a40: s_cbranch_execz 62                                   ; -> L_14b3c
  14a44: s_load_dwordx4 s[16:19], s[4:5], 0x100
  14a4c: s_load_dwordx4 s[20:23], s[4:5], 0x280
  14a54: s_load_dwordx4 s[24:27], s[4:5], 0x220
  14a5c: v_and_b32_e32 v62, 0x7f, v64
  14a64: v_lshrrev_b32_e32 v59, 7, v63
  14a68: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  14a70: v_fma_f32 v64, v56, 4.0, 4.0
  14a78: v_fma_f32 v65, v58, 4.0, 4.0
  14a80: v_mul_u32_u24_e32 v62, 10, v62
  14a84: v_mul_u32_u24_e32 v59, 10, v59
  14a88: v_or_b32_e32 v62, 1, v62
  14a8c: v_or_b32_e32 v59, 1, v59
  14a90: v_cvt_f32_u32_e32 v62, v62
  14a94: v_cvt_f32_u32_e32 v59, v59
  14a98: s_waitcnt lgkmcnt(0)
  14a9c: s_buffer_load_dword s7, s[24:27], 8
  14aa4: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x6d4
  14aac: v_add_f32_e32 v59, v65, v59
  14ab0: v_add_f32_e32 v62, v64, v62
  14ab4: buffer_load_dwordx2 v[64:65], v63, s[16:19], 0 idxen
  14abc: v_nop
  14ac0: s_mov_b32 s19, 0
  14ac4: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  14acc: s_mov_b32 s17, 0xc00000
  14ad4: s_movk_i32 s16, 0x92
  14ad8: s_waitcnt lgkmcnt(0)
  14adc: v_mul_legacy_f32_e32 v62, s2, v62
  14ae0: v_mul_legacy_f32_e32 v59, s3, v59
  14ae4: s_mov_b32 s2, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  14aec: image_sample_lz v[72:74], [v62,v59], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  14af8: v_mov_b32_e32 v59, v63
  14afc: v_mov_b32_e32 v62, 1.0
  14b00: s_waitcnt vmcnt(1)
  14b04: v_fma_mix_f32 v66, v65, s2, 0 op_sel_hi:[1,0,0]
  14b0c: v_fma_mix_f32 v67, v64, s2, 0 op_sel_hi:[1,0,0]
  14b14: v_fma_mix_f32 v64, v64, s2, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  14b1c: v_mov_b32_e32 v65, v60
  14b20: v_mul_legacy_f32_e32 v66, s7, v66
  14b24: v_mul_legacy_f32_e32 v71, s7, v67
  14b28: v_mul_legacy_f32_e32 v68, s7, v64
  14b2c: s_waitcnt vmcnt(0)
  14b30: v_mul_legacy_f32_e32 v67, s7, v74
  14b34: v_mul_legacy_f32_e32 v69, s7, v73
  14b38: v_mul_legacy_f32_e32 v70, s7, v72
L_14b3c:
  14b3c: s_mov_b32 exec_lo, s6
  14b40: s_mov_b32 s33, exec_lo
  14b44: v_cmpx_gt_f32_e32 0x3c23d70a, v62                    ; 0x3c23d70a=0.01f
  14b4c: s_cbranch_execz 0x9a                                 ; -> L_14db8
  14b50: v_fma_f32 v63, v56, 4.0, 4.0
  14b58: v_fma_f32 v64, v58, 4.0, 4.0
  14b60: s_mov_b32 s34, exec_lo
  14b64: s_mov_b32 s46, exec_lo
  14b68: s_mov_b32 s37, 0
  14b6c: s_branch 2                                           ; -> L_14b78
L_14b70:
  14b70: s_and_b32 exec_lo, s2, s46
  14b74: s_nop 0
L_14b78:
  14b78: s_lshr_b32 s7, s37, 2
  14b7c: s_bfe_u32 s8, s37, 0x10001
  14b84: s_and_b32 s6, s37, 1
  14b88: v_cmp_ne_u32_e32 vcc_lo, s7, v53
  14b8c: v_cmp_ne_u32_e64 s2, s8, v52
  14b94: v_cmp_ne_u32_e64 s3, s6, v51
  14b9c: s_or_b32 s2, vcc_lo, s2
  14ba0: s_or_b32 s2, s3, s2
  14ba4: s_and_saveexec_b32 s36, s2
  14ba8: s_cbranch_execz 0x79                                 ; -> L_14d90
  14bac: s_nop 0
  14bb0: v_add_nc_u32_e32 v59, s7, v48
  14bb4: v_add_nc_u32_e32 v60, s8, v49
  14bb8: v_add_nc_u32_e32 v61, s6, v50
  14bbc: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  14bc4: s_load_dwordx4 s[12:15], s[4:5], 0x420
  14bcc: v_med3_i32 v59, v59, 0, s31
  14bd4: v_med3_i32 v60, v60, 0, s31
  14bdc: v_med3_i32 v61, v61, 0, s32
  14be4: v_mov_b32_e32 v62, 0
  14be8: v_mul_lo_u32 v59, s29, v59
  14bf0: v_mul_lo_u32 v60, s29, v60
  14bf8: v_mov_b32_e32 v71, v62
  14bfc: v_mov_b32_e32 v68, v62
  14c00: v_mov_b32_e32 v66, v62
  14c04: v_mov_b32_e32 v70, v62
  14c08: v_mov_b32_e32 v69, v62
  14c0c: v_mul_lo_u32 v59, v59, s28
  14c14: v_add_nc_u32_e32 v60, v60, v61
  14c18: v_mov_b32_e32 v67, v62
  14c1c: v_mov_b32_e32 v65, v62
  14c20: v_add3_u32 v59, v60, v59, v54
  14c28: s_waitcnt lgkmcnt(0)
  14c2c: buffer_load_format_x v73, v59, s[8:11], 0 idxen
  14c34: buffer_load_format_x v59, v59, s[12:15], 0 idxen
  14c3c: s_waitcnt vmcnt(1)
  14c40: v_lshrrev_b32_e32 v60, 29, v73
  14c44: v_bfe_u32 v61, v73, 29, 1
  14c4c: s_waitcnt vmcnt(0)
  14c50: v_cmp_gt_f32_e64 s6, 1.0, v59
  14c58: v_cmp_lt_f32_e64 s3, 0, v59
  14c60: v_cmp_eq_u32_e32 vcc_lo, -1, v73
  14c64: v_and_b32_e32 v60, 1, v60
  14c68: v_cmp_eq_u32_e64 s7, 0, v61
  14c70: v_mov_b32_e32 v59, 0
  14c74: v_and_b32_e32 v72, 0x1ffff, v73
  14c7c: v_cmp_eq_u32_e64 s2, 1, v60
  14c84: s_and_b32 s6, s7, s6
  14c88: v_cndmask_b32_e64 v60, 0, 1.0, s3
  14c90: v_cndmask_b32_e64 v61, 0, 1.0, s6
  14c98: s_or_b32 s2, vcc_lo, s2
  14c9c: s_xor_b32 s2, s2, -1
  14ca0: s_and_saveexec_b32 s6, s2
  14ca4: s_cbranch_execz 58                                   ; -> L_14d90
  14ca8: s_load_dwordx4 s[16:19], s[4:5], 0x100
  14cb0: s_load_dwordx4 s[20:23], s[4:5], 0x280
  14cb8: s_load_dwordx4 s[24:27], s[4:5], 0x220
  14cc0: v_lshrrev_b32_e32 v59, 7, v72
  14cc4: v_and_b32_e32 v62, 0x7f, v73
  14ccc: s_load_dwordx8 s[8:15], s[4:5], 0x8a0
  14cd4: v_mul_u32_u24_e32 v59, 10, v59
  14cd8: v_mul_u32_u24_e32 v62, 10, v62
  14cdc: v_or_b32_e32 v59, 1, v59
  14ce0: v_or_b32_e32 v62, 1, v62
  14ce4: v_cvt_f32_u32_e32 v59, v59
  14ce8: v_cvt_f32_u32_e32 v62, v62
  14cec: s_waitcnt lgkmcnt(0)
  14cf0: buffer_load_dwordx2 v[65:66], v72, s[16:19], 0 idxen
  14cf8: v_nop
  14cfc: s_mov_b32 s19, 0
  14d00: s_buffer_load_dword s7, s[24:27], 8
  14d08: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x6d4
  14d10: v_add_f32_e32 v59, v64, v59
  14d14: v_add_f32_e32 v62, v63, v62
  14d18: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  14d20: s_mov_b32 s17, 0xc00000
  14d28: s_movk_i32 s16, 0x92
  14d2c: s_waitcnt lgkmcnt(0)
  14d30: v_mul_legacy_f32_e32 v62, s2, v62
  14d34: v_mul_legacy_f32_e32 v59, s3, v59
  14d38: s_mov_b32 s2, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  14d40: image_sample_lz v[73:75], [v62,v59], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  14d4c: v_mov_b32_e32 v59, v72
  14d50: v_mov_b32_e32 v62, 1.0
  14d54: s_waitcnt vmcnt(1)
  14d58: v_fma_mix_f32 v68, v65, s2, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  14d60: v_fma_mix_f32 v67, v65, s2, 0 op_sel_hi:[1,0,0]
  14d68: v_fma_mix_f32 v66, v66, s2, 0 op_sel_hi:[1,0,0]
  14d70: v_mov_b32_e32 v65, v60
  14d74: v_mul_legacy_f32_e32 v68, s7, v68
  14d78: v_mul_legacy_f32_e32 v71, s7, v67
  14d7c: v_mul_legacy_f32_e32 v66, s7, v66
  14d80: s_waitcnt vmcnt(0)
  14d84: v_mul_legacy_f32_e32 v67, s7, v75
  14d88: v_mul_legacy_f32_e32 v69, s7, v74
  14d8c: v_mul_legacy_f32_e32 v70, s7, v73
L_14d90:
  14d90: s_mov_b32 exec_lo, s36
  14d94: s_add_i32 s37, s37, 1
  14d98: v_cmp_le_f32_e32 vcc_lo, 0x3c23d70a, v62             ; 0x3c23d70a=0.01f
  14da0: s_cmp_gt_u32 s37, 7
  14da4: s_cselect_b32 s2, exec_lo, 0
  14da8: s_or_b32 s2, vcc_lo, s2
  14dac: s_and_saveexec_b32 s2, s2
  14db0: s_andn2_b32 s46, s46, exec_lo
  14db4: s_cbranch_scc1 -146                                  ; -> L_14b70
L_14db8:
  14db8: s_mov_b32 exec_lo, s33
  14dbc: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v62             ; 0x3c23d70a=0.01f
  14dc4: v_cndmask_b32_e64 v54, 0, 1.0, vcc_lo
  14dcc: v_cmp_lt_f32_e32 vcc_lo, 0x3c23d70a, v61             ; 0x3c23d70a=0.01f
  14dd4: v_mul_legacy_f32_e32 v48, v54, v71
  14dd8: v_mul_legacy_f32_e32 v49, v54, v68
  14ddc: v_mul_legacy_f32_e32 v50, v54, v66
  14de0: v_cndmask_b32_e64 v72, 0, 1.0, vcc_lo
  14de8: v_mul_legacy_f32_e32 v61, v54, v70
  14dec: v_mul_legacy_f32_e32 v62, v54, v69
  14df0: v_mul_legacy_f32_e32 v63, v54, v67
  14df4: v_mul_f32_e32 v48, 0x3d35914b, v48                   ; 0x3d35914b=0.04432802f
  14dfc: v_mul_legacy_f32_e32 v65, v72, v65
  14e00: v_mul_f32_e32 v49, 0x3d35914b, v49                   ; 0x3d35914b=0.04432802f
  14e08: v_mul_f32_e32 v50, 0x3d35914b, v50                   ; 0x3d35914b=0.04432802f
L_14e10:
  14e10: s_mov_b32 exec_lo, s30
  14e14: v_cmp_eq_f32_e32 vcc_lo, 0, v54
  14e18: s_mov_b32 s2, exec_lo
  14e1c: v_cndmask_b32_e32 v51, v65, v60, vcc_lo
  14e20: v_cmpx_eq_f32_e32 0, v72
  14e24: v_mov_b32_e32 v51, 0
  14e28: s_mov_b32 s3, exec_lo
  14e2c: v_cmpx_lt_f32_e32 1.0, v57
  14e30: v_add_f32_e32 v51, 0xbf733333, v57                   ; 0xbf733333=-0.95f
  14e38: v_mul_legacy_f32_e64 v51, 0x419ffffe, v51 clamp      ; 0x419ffffe=20f
  14e44: s_mov_b32 exec_lo, s2
  14e48: v_mov_b32_e32 v53, 0
  14e4c: s_and_b32 vcc_lo, exec_lo, s0
  14e50: v_mov_b32_e32 v54, v53
  14e54: v_mov_b32_e32 v52, v53
  14e58: s_cbranch_vccnz 0x1e4                                ; -> L_155ec
  14e5c: s_load_dwordx4 s[16:19], s[4:5], 0x280
  14e64: v_lshrrev_b32_e32 v52, 7, v59
  14e68: v_and_b32_e32 v54, 0x7f, v59
  14e70: s_load_dwordx8 s[8:15], s[4:5], 0x820
  14e78: v_fma_f32 v56, v56, 4.0, 4.0
  14e80: v_cmp_gt_f32_e32 vcc_lo, 1.0, v57
  14e84: v_lshlrev_b32_e32 v53, 1, v52
  14e88: v_lshl_add_u32 v52, v52, 3, v53
  14e90: v_mul_u32_u24_e32 v53, 10, v54
  14e94: v_fma_f32 v54, v58, 4.0, 4.0
  14e9c: v_or_b32_e32 v52, 1, v52
  14ea0: v_or_b32_e32 v53, 1, v53
  14ea4: s_waitcnt lgkmcnt(0)
  14ea8: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x6d4
  14eb0: v_cvt_f32_u32_e32 v52, v52
  14eb4: v_cvt_f32_u32_e32 v53, v53
  14eb8: s_mov_b32 s19, 0
  14ebc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  14ec4: s_mov_b32 s17, 0xc00000
  14ecc: v_add_f32_e32 v52, v54, v52
  14ed0: v_add_f32_e32 v53, v56, v53
  14ed4: s_movk_i32 s16, 0x92
  14ed8: s_waitcnt lgkmcnt(0)
  14edc: v_mul_legacy_f32_e32 v53, s2, v53
  14ee0: v_mul_legacy_f32_e32 v52, s3, v52
  14ee4: s_mov_b32 s2, exec_lo
  14ee8: image_sample_lz v52, [v53,v52], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  14ef4: v_mov_b32_e32 v53, 0
  14ef8: v_mov_b32_e32 v54, v53
  14efc: s_waitcnt vmcnt(0)
  14f00: v_add_f32_e32 v52, 0xc47a0000, v52                   ; 0xc47a0000=-1000f
  14f08: v_mul_legacy_f32_e64 v52, 0x3a83126f, v52 clamp      ; 0x3a83126f=0.001f
  14f14: v_cndmask_b32_e32 v56, 1.0, v52, vcc_lo
  14f18: v_mov_b32_e32 v52, v53
  14f1c: v_cmpx_gt_f32_e32 1.0, v56
  14f20: v_sub_f32_e32 v53, 1.0, v56
  14f24: v_mul_legacy_f32_e32 v52, v53, v61
  14f28: v_mul_legacy_f32_e32 v54, v53, v62
  14f2c: v_mul_legacy_f32_e32 v53, v53, v63
  14f30: s_mov_b32 exec_lo, s2
  14f34: s_mov_b32 s32, exec_lo
  14f38: v_cmpx_lt_f32_e32 0, v56
  14f3c: s_cbranch_execz 0x19e                                ; -> L_155b8
  14f40: v_add_f32_e32 v57, s74, v16
  14f44: s_mov_b32 s33, exec_lo
  14f48: v_mul_legacy_f32_e32 v57, v57, v57
  14f4c: v_cmpx_gt_f32_e32 0, v55
  14f50: s_cbranch_execz 94                                   ; -> L_150cc
  14f54: s_load_dwordx4 s[28:31], s[4:5], 0x2e0
  14f5c: s_load_dwordx8 s[8:15], s[4:5], 0x520
  14f64: s_load_dwordx4 s[16:19], s[4:5], 0x220
  14f6c: s_load_dwordx4 s[20:23], s[4:5], 0x280
  14f74: v_rcp_f32_e64 v59, -v55
  14f7c: v_max_f32_e32 v58, 0, v16
  14f80: s_movk_i32 s24, 0x92
  14f84: s_mov_b32 s25, 0xc00000
  14f8c: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  14f94: s_mov_b32 s27, 0
  14f98: v_mul_legacy_f32_e32 v58, v58, v59
  14f9c: v_fma_f32 v59, v58, v14, v40
  14fa4: s_waitcnt lgkmcnt(0)
  14fa8: s_buffer_load_dwordx2 s[2:3], s[28:31], 0x6ec
  14fb0: s_buffer_load_dwordx2 s[6:7], s[28:31], 0x6e0
  14fb8: v_fma_f32 v58, v58, v13, v39
  14fc0: s_waitcnt lgkmcnt(0)
  14fc4: v_mov_b32_e32 v60, s3
  14fc8: v_fma_f32 v59, s6, v59, s2
  14fd0: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x258
  14fd8: v_fmac_f32_e32 v60, s7, v58
  14fdc: image_sample_lz v[58:60], [v59,v60], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  14fe8: s_waitcnt lgkmcnt(0)
  14fec: v_subrev_f32_e32 v61, s3, v39
  14ff0: v_subrev_f32_e32 v62, s2, v40
  14ff4: s_buffer_load_dword s3, s[16:19], 8
  14ffc: s_mov_b32 s2, exec_lo
  15000: v_fmac_f32_e32 v57, v61, v61
  15004: v_fmac_f32_e32 v57, v62, v62
  15008: v_sqrt_f32_e32 v57, v57
  1500c: v_subrev_f32_e32 v57, s74, v57
  15010: v_subrev_f32_e32 v57, s52, v57
  15014: v_mul_legacy_f32_e64 v61, v57, s54 clamp
  1501c: s_waitcnt vmcnt(0), lgkmcnt(0)
  15020: v_mul_legacy_f32_e32 v57, s3, v58
  15024: v_mul_legacy_f32_e32 v58, s3, v59
  15028: v_mul_legacy_f32_e32 v59, s3, v60
  1502c: v_cmpx_lt_f32_e32 0, v61
  15030: s_cbranch_execz 37                                   ; -> L_150c8
  15034: v_cubema_f32 v60, v14, v13, v55
  1503c: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  15044: s_load_dwordx8 s[16:23], s[4:5], 0xa40
  1504c: v_cubetc_f32 v61, v14, v13, v55
  15054: v_cubesc_f32 v62, v14, v13, v55
  1505c: v_rcp_f32_e64 v60, |v60|
  15064: v_mov_b32_e32 v63, 0x3fc00000                        ; 0x3fc00000=1.5f
  1506c: v_cubeid_f32 v55, v14, v13, v55
  15074: v_mad_f32 v64, v62, v60, v63
  1507c: v_mac_f32_e32 v63, v61, v60
  15080: s_waitcnt lgkmcnt(0)
  15084: image_sample_lz v[60:62], [v64,v63,v55], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  15090: image_sample_lz v[63:65], [v64,v63,v55], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  1509c: s_waitcnt vmcnt(1)
  150a0: v_mul_legacy_f32_e32 v55, s3, v60
  150a4: v_mul_legacy_f32_e32 v60, s3, v61
  150a8: v_mul_legacy_f32_e32 v61, s3, v62
  150ac: s_waitcnt vmcnt(0)
  150b0: v_fmac_f32_e32 v55, v63, v57
  150b4: v_fmac_f32_e32 v60, v64, v58
  150b8: v_fmac_f32_e32 v61, v65, v59
  150bc: v_mov_b32_e32 v57, v55
  150c0: v_mov_b32_e32 v58, v60
  150c4: v_mov_b32_e32 v59, v61
L_150c8:
  150c8: s_mov_b32 exec_lo, s2
L_150cc:
  150cc: s_andn2_b32 exec_lo, s33, exec_lo
  150d0: s_cbranch_execz 0x135                                ; -> L_155a8
  150d4: s_load_dwordx4 s[8:11], s[4:5], 0x280
  150dc: s_waitcnt lgkmcnt(0)
  150e0: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x258
  150e8: s_waitcnt lgkmcnt(0)
  150ec: v_subrev_f32_e32 v58, s3, v39
  150f0: v_subrev_f32_e32 v59, s2, v40
  150f4: s_mov_b32 s2, exec_lo
  150f8: v_fmac_f32_e32 v57, v58, v58
  150fc: v_mul_legacy_f32_e32 v58, v44, v44
  15100: v_fmac_f32_e32 v57, v59, v59
  15104: v_fmac_f32_e32 v58, v43, v43
  15108: v_sqrt_f32_e32 v57, v57
  1510c: v_fmac_f32_e32 v58, v45, v45
  15110: v_subrev_f32_e32 v57, s74, v57
  15114: v_subrev_f32_e32 v59, s52, v57
  15118: v_sqrt_f32_e32 v57, v58
  1511c: v_mov_b32_e32 v58, 0
  15120: v_mul_legacy_f32_e64 v59, v59, s54 clamp
  15128: v_cmpx_ge_f32_e32 0, v59
  1512c: v_add_f32_e32 v58, 0xc2c80000, v57                   ; 0xc2c80000=-100f
  15134: v_mul_legacy_f32_e64 v58, 0x3ca3d70a, v58 clamp      ; 0x3ca3d70a=0.02f
  15140: s_mov_b32 exec_lo, s2
  15144: v_mov_b32_e32 v59, 0
  15148: s_mov_b32 s24, exec_lo
  1514c: v_mov_b32_e32 v60, v59
  15150: v_mov_b32_e32 v61, v59
  15154: v_cmpx_lt_f32_e32 0, v58
  15158: s_cbranch_execz 0xc2                                 ; -> L_15464
  1515c: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  15164: v_mov_b32_e32 v59, 0
  15168: v_mov_b32_e32 v62, v59
  1516c: v_mov_b32_e32 v61, v59
  15170: s_waitcnt lgkmcnt(0)
  15174: s_buffer_load_dwordx2 s[6:7], s[8:11], 0xadc
  1517c: s_waitcnt lgkmcnt(0)
  15180: v_cvt_f32_u32_e32 v60, s6
  15184: v_rcp_iflag_f32_e32 v63, v60
  15188: v_fma_f32 v63, v63, 0.5, 1.0
  15190: v_mul_legacy_f32_e32 v63, s7, v63
  15194: v_cmp_gt_f32_e64 s2, |v43|, v63
  1519c: v_cmp_gt_f32_e64 s3, |v44|, v63
  151a4: s_or_b32 s2, s2, s3
  151a8: s_xor_b32 s2, s2, -1
  151ac: s_and_saveexec_b32 s25, s2
  151b0: s_cbranch_execz 0xa8                                 ; -> L_15454
  151b4: v_rcp_f32_e32 v59, v60
  151b8: s_load_dwordx4 s[8:11], s[4:5], 0xbc0
  151c0: s_sub_i32 s3, 0, s6
  151c4: v_add_f32_e64 v67, |v14|, v55
  151cc: v_add_f32_e64 v68, v13, v14 div:2
  151d4: v_rcp_f32_e32 v61, s7
  151d8: s_mov_b32 s23, 0
  151dc: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  151e4: v_add_f32_e64 v67, v67, |v13|
  151ec: s_mov_b32 s21, 0xc00000
  151f4: v_mul_legacy_f32_e32 v59, 0x4f7ffffe, v59
  151fc: s_movk_i32 s20, 0x92
  15200: v_cvt_u32_f32_e32 v59, v59
  15204: v_fma_f32 v62, v40, v61, 1.0
  1520c: v_fma_f32 v61, v39, v61, 1.0
  15214: v_readfirstlane_b32 s2, v59
  15218: v_fma_f32 v72, v60, v62, -0.5
  15220: v_fma_f32 v71, v60, v61, -0.5
  15228: s_mul_i32 s3, s3, s2
  1522c: v_cvt_i32_f32_e32 v59, v72
  15230: v_cvt_i32_f32_e32 v60, v71
  15234: s_mul_hi_u32 s3, s2, s3
  15238: v_fract_f32_e32 v72, v72
  1523c: s_add_i32 s2, s2, s3
  15240: v_add_nc_u32_e32 v63, 1, v59
  15244: v_mul_hi_u32 v61, v60, s2
  1524c: v_mul_hi_u32 v62, v59, s2
  15254: v_add_nc_u32_e32 v65, 1, v60
  15258: s_waitcnt lgkmcnt(0)
  1525c: s_buffer_load_dword s3, s[8:11], 0xb10
  15264: v_mul_hi_u32 v64, v63, s2
  1526c: s_load_dwordx4 s[16:19], s[4:5], 0x220
  15274: s_load_dwordx8 s[8:15], s[4:5], 0x880
  1527c: v_mul_hi_u32 v66, v65, s2
  15284: v_mul_lo_u32 v61, v61, s6
  1528c: v_mul_lo_u32 v62, v62, s6
  15294: v_fract_f32_e32 v71, v71
  15298: v_sub_f32_e32 v74, 1.0, v72
  1529c: v_mul_lo_u32 v64, v64, s6
  152a4: v_sub_f32_e32 v73, 1.0, v71
  152a8: v_sub_nc_u32_e32 v60, v60, v61
  152ac: v_sub_nc_u32_e32 v59, v59, v62
  152b0: v_mul_lo_u32 v61, v66, s6
  152b8: v_rcp_f32_e32 v62, v67
  152bc: v_sub_nc_u32_e32 v63, v63, v64
  152c0: v_subrev_nc_u32_e32 v66, s6, v60
  152c4: v_cmp_le_u32_e32 vcc_lo, s6, v60
  152c8: v_subrev_nc_u32_e32 v64, s6, v59
  152cc: v_cmp_le_u32_e64 s2, s6, v59
  152d4: v_sub_f32_e64 v67, v14, v13 div:2
  152dc: v_sub_nc_u32_e32 v61, v65, v61
  152e0: v_cndmask_b32_e32 v60, v60, v66, vcc_lo
  152e4: v_cmp_le_u32_e32 vcc_lo, s6, v63
  152e8: v_cndmask_b32_e64 v59, v59, v64, s2
  152f0: v_subrev_nc_u32_e32 v64, s6, v63
  152f4: v_fma_f32 v65, v68, v62, 0.5
  152fc: s_waitcnt lgkmcnt(0)
  15300: v_cvt_f32_u32_e32 v66, s3
  15304: v_fma_f32 v62, v67, v62, 0.5
  1530c: s_mul_i32 s7, s3, s6
  15310: v_cndmask_b32_e32 v63, v63, v64, vcc_lo
  15314: v_subrev_nc_u32_e32 v64, s6, v61
  15318: v_cmp_le_u32_e64 s2, s6, v61
  15320: v_subrev_nc_u32_e32 v67, s6, v60
  15324: v_cmp_le_u32_e64 s3, s6, v60
  1532c: v_subrev_nc_u32_e32 v68, s6, v59
  15330: v_cmp_le_u32_e32 vcc_lo, s6, v59
  15334: v_cndmask_b32_e64 v61, v61, v64, s2
  1533c: v_mul_legacy_f32_e32 v62, v62, v66
  15340: v_cndmask_b32_e64 v60, v60, v67, s3
  15348: v_add_f32_e32 v70, -0.5, v66
  1534c: v_cndmask_b32_e32 v59, v59, v68, vcc_lo
  15350: v_mul_legacy_f32_e32 v65, v65, v66
  15354: v_cvt_f32_u32_e32 v69, s7
  15358: v_subrev_nc_u32_e32 v64, s6, v63
  1535c: v_cmp_le_u32_e32 vcc_lo, s6, v63
  15360: v_med3_f32 v67, v62, 0.5, v70
  15368: v_cvt_f32_i32_e32 v60, v60
  1536c: v_med3_f32 v65, v65, 0.5, v70
  15374: v_cvt_f32_i32_e32 v59, v59
  15378: v_cndmask_b32_e32 v62, v63, v64, vcc_lo
  1537c: v_rcp_iflag_f32_e32 v68, v69
  15380: v_subrev_nc_u32_e32 v63, s6, v61
  15384: v_cmp_le_u32_e32 vcc_lo, s6, v61
  15388: v_fma_f32 v59, v66, v59, v65
  15390: v_cvt_f32_i32_e32 v62, v62
  15394: v_fma_f32 v60, v66, v60, v67
  1539c: v_mul_legacy_f32_e32 v75, v73, v74
  153a0: v_cndmask_b32_e32 v61, v61, v63, vcc_lo
  153a4: s_buffer_load_dword s2, s[16:19], 8
  153ac: v_fmac_f32_e32 v65, v66, v62
  153b0: v_mul_legacy_f32_e32 v69, v59, v68
  153b4: v_mul_legacy_f32_e32 v62, v60, v68
  153b8: v_cvt_f32_i32_e32 v61, v61
  153bc: v_mul_legacy_f32_e32 v73, v73, v72
  153c0: v_mul_legacy_f32_e32 v70, v65, v68
  153c4: v_fmac_f32_e32 v67, v66, v61
  153c8: image_sample_lz v[59:61], [v69,v62], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  153d4: image_sample_lz v[62:64], [v70,v62], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  153e0: v_mul_legacy_f32_e32 v68, v67, v68
  153e4: image_sample_lz v[65:67], [v69,v68], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  153f0: image_sample_lz v[68:70], [v70,v68], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  153fc: s_waitcnt vmcnt(3)
  15400: v_mul_legacy_f32_e32 v61, v61, v75
  15404: v_mul_legacy_f32_e32 v60, v60, v75
  15408: v_mul_legacy_f32_e32 v75, v59, v75
  1540c: v_mul_legacy_f32_e32 v59, v74, v71
  15410: s_waitcnt vmcnt(2)
  15414: v_fmac_f32_e32 v61, v64, v73
  15418: v_fmac_f32_e32 v60, v63, v73
  1541c: v_fmac_f32_e32 v75, v62, v73
  15420: v_mul_legacy_f32_e32 v62, v71, v72
  15424: s_waitcnt vmcnt(1)
  15428: v_fmac_f32_e32 v61, v67, v59
  1542c: v_fmac_f32_e32 v60, v66, v59
  15430: v_fmac_f32_e32 v75, v65, v59
  15434: s_waitcnt vmcnt(0)
  15438: v_fmac_f32_e32 v61, v70, v62
  1543c: v_fmac_f32_e32 v60, v69, v62
  15440: v_fmac_f32_e32 v75, v68, v62
  15444: s_waitcnt lgkmcnt(0)
  15448: v_mul_legacy_f32_e32 v59, s2, v61
  1544c: v_mul_legacy_f32_e32 v62, s2, v60
  15450: v_mul_legacy_f32_e32 v61, s2, v75
L_15454:
  15454: s_mov_b32 exec_lo, s25
  15458: v_mul_legacy_f32_e32 v61, v61, v58
  1545c: v_mul_legacy_f32_e32 v60, v62, v58
  15460: v_mul_legacy_f32_e32 v59, v59, v58
L_15464:
  15464: s_mov_b32 exec_lo, s24
  15468: v_cmp_eq_f32_e32 vcc_lo, 0, v61
  1546c: v_cmp_eq_f32_e64 s2, 0, v60
  15474: v_cmp_eq_f32_e64 s3, 0, v59
  1547c: s_and_b32 s2, vcc_lo, s2
  15480: s_and_b32 s2, s2, s3
  15484: v_cndmask_b32_e64 v58, v58, 0, s2
  1548c: s_mov_b32 s2, exec_lo
  15490: v_cmpx_gt_f32_e32 1.0, v58
  15494: s_cbranch_execz 40                                   ; -> L_15538
  15498: v_cubema_f32 v62, v14, v13, v55
  154a0: s_load_dwordx4 s[16:19], s[4:5], 0x220
  154a8: s_load_dwordx8 s[8:15], s[4:5], 0xb40
  154b0: v_cubetc_f32 v63, v14, v13, v55
  154b8: v_cubesc_f32 v65, v14, v13, v55
  154c0: v_rcp_f32_e64 v62, |v62|
  154c8: v_mov_b32_e32 v64, 0x3fc00000                        ; 0x3fc00000=1.5f
  154d0: v_cubeid_f32 v55, v14, v13, v55
  154d8: s_mov_b32 s23, 0
  154dc: s_mov_b32 s22, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  154e4: s_mov_b32 s21, 0xc00000
  154ec: s_movk_i32 s20, 0x92
  154f0: v_mad_f32 v65, v65, v62, v64
  154f8: v_mac_f32_e32 v64, v63, v62
  154fc: s_waitcnt lgkmcnt(0)
  15500: s_buffer_load_dword s3, s[16:19], 8
  15508: image_sample_lz v[62:64], [v65,v64,v55], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  15514: v_sub_f32_e32 v55, 1.0, v58
  15518: s_waitcnt vmcnt(0)
  1551c: v_mul_legacy_f32_e32 v58, v62, v55
  15520: v_mul_legacy_f32_e32 v62, v63, v55
  15524: v_mul_legacy_f32_e32 v55, v64, v55
  15528: s_waitcnt lgkmcnt(0)
  1552c: v_fmac_f32_e32 v61, s3, v58
  15530: v_fmac_f32_e32 v60, s3, v62
  15534: v_fmac_f32_e32 v59, s3, v55
L_15538:
  15538: s_mov_b32 exec_lo, s2
  1553c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  15544: s_waitcnt lgkmcnt(0)
  15548: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x71c
  15550: s_buffer_load_dword s6, s[8:11], 0x728
  15558: s_waitcnt lgkmcnt(0)
  1555c: v_rcp_f32_e32 v55, s3
  15560: v_and_b32_e32 v58, 0x7fffffff, v55
  15568: v_cmp_class_f32_e64 vcc_lo, v55, 0x204
  15574: v_cndmask_b32_e32 v55, v55, v58, vcc_lo
  15578: v_sub_f32_e64 v58, 1.0, s2
  15580: v_mul_legacy_f32_e64 v55, v55, v57 clamp
  15588: v_fma_f32 v55, v55, v58, s2
  15590: v_mul_legacy_f32_e32 v57, v55, v61
  15594: v_mul_legacy_f32_e32 v58, v55, v60
  15598: v_mul_legacy_f32_e32 v55, v55, v59
  1559c: v_mul_legacy_f32_e32 v57, s6, v57
  155a0: v_mul_legacy_f32_e32 v58, s6, v58
  155a4: v_mul_legacy_f32_e32 v59, s6, v55
L_155a8:
  155a8: s_mov_b32 exec_lo, s33
  155ac: v_fmac_f32_e32 v52, v57, v56
  155b0: v_fmac_f32_e32 v54, v58, v56
  155b4: v_fmac_f32_e32 v53, v59, v56
L_155b8:
  155b8: s_mov_b32 exec_lo, s32
  155bc: v_mul_legacy_f32_e32 v55, v44, v44
  155c0: v_fmac_f32_e32 v55, v43, v43
  155c4: v_fmac_f32_e32 v55, v45, v45
  155c8: v_sqrt_f32_e32 v55, v55
  155cc: v_add_f32_e32 v55, 0xc1a00000, v55                   ; 0xc1a00000=-20f
  155d4: v_mul_legacy_f32_e64 v55, 0x3d4ccccd, v55 clamp      ; 0x3d4ccccd=0.05f
  155e0: v_mul_legacy_f32_e32 v52, v55, v52
  155e4: v_mul_legacy_f32_e32 v54, v55, v54
  155e8: v_mul_legacy_f32_e32 v53, v55, v53
L_155ec:
  155ec: v_mov_b32_e32 v55, 0
  155f0: s_andn2_b32 vcc_lo, exec_lo, s0
  155f4: v_mov_b32_e32 v56, v55
  155f8: v_mov_b32_e32 v57, v55
  155fc: s_cbranch_vccnz 0x35e                                ; -> L_16378
  15600: s_load_dwordx4 s[12:15], s[4:5], 0x280
  15608: s_waitcnt lgkmcnt(0)
  1560c: s_buffer_load_dwordx4 s[8:11], s[12:15], 0x6dc
  15614: s_buffer_load_dword s2, s[12:15], 0x6f8
  1561c: s_buffer_load_dword s3, s[12:15], 0x700
  15624: s_waitcnt lgkmcnt(0)
  15628: v_subrev_f32_e32 v57, s8, v43
  1562c: v_subrev_f32_e32 v56, s9, v44
  15630: v_subrev_f32_e32 v55, s10, v45
  15634: v_mul_legacy_f32_e64 v61, 0x3d000000, s2             ; 0x3d000000=0.03125f
  15640: s_mov_b32 s2, exec_lo
  15644: v_and_b32_e32 v58, 0x7fffffff, v57
  1564c: v_and_b32_e32 v59, 0x7fffffff, v56
  15654: v_and_b32_e32 v60, 0x7fffffff, v55
  1565c: v_max3_f32 v58, v58, v59, v60
  15664: v_mul_legacy_f32_e32 v59, v44, v44
  15668: v_mul_legacy_f32_e32 v58, s3, v58
  1566c: v_fmac_f32_e32 v59, v43, v43
  15670: v_log_f32_e32 v58, v58
  15674: v_fmac_f32_e32 v59, v45, v45
  15678: v_sqrt_f32_e32 v62, v59
  1567c: v_cvt_u32_f32_e32 v58, v58
  15680: v_lshlrev_b32_e64 v60, v58, 1
  15688: v_cvt_f32_u32_e32 v60, v60
  1568c: v_mul_legacy_f32_e32 v59, v61, v60
  15690: v_mov_b32_e32 v60, -1
  15694: v_cmpx_gt_u32_e32 6, v58
  15698: s_cbranch_execz 32                                   ; -> L_1571c
  1569c: s_load_dwordx4 s[8:11], s[4:5], 0x280
  156a4: v_rcp_f32_e32 v59, v59
  156a8: v_mul_legacy_f32_e32 v57, v57, v59
  156ac: v_mul_legacy_f32_e32 v56, v56, v59
  156b0: v_mul_legacy_f32_e32 v55, v55, v59
  156b4: v_fma_f32 v57, v57, 0.5, 0.5
  156bc: v_fma_f32 v56, v56, 0.5, 0.5
  156c4: v_fma_f32 v55, v55, 0.5, 0.5
  156cc: s_waitcnt lgkmcnt(0)
  156d0: s_buffer_load_dword s3, s[8:11], 0x6ec
  156d8: s_waitcnt lgkmcnt(0)
  156dc: v_cvt_f32_i32_e32 v60, s3
  156e0: v_mul_lo_u32 v58, s3, v58
  156e8: v_mul_legacy_f32_e32 v57, v60, v57
  156ec: v_mul_legacy_f32_e32 v56, v60, v56
  156f0: v_mul_legacy_f32_e32 v55, v60, v55
  156f4: v_cvt_u32_f32_e32 v57, v57
  156f8: v_cvt_u32_f32_e32 v56, v56
  156fc: v_cvt_u32_f32_e32 v55, v55
  15700: v_add_nc_u32_e32 v57, v58, v57
  15704: v_mul_lo_u32 v57, v57, s3
  1570c: v_add_nc_u32_e32 v56, v57, v56
  15710: v_mul_lo_u32 v56, v56, s3
  15718: v_add_nc_u32_e32 v60, v56, v55
L_1571c:
  1571c: s_mov_b32 exec_lo, s2
  15720: v_mov_b32_e32 v59, 0
  15724: v_cmp_ne_u32_e32 vcc_lo, -1, v60
  15728: v_lshlrev_b32_e32 v55, 3, v60
  1572c: v_mov_b32_e32 v60, v59
  15730: v_mov_b32_e32 v61, v59
  15734: v_cndmask_b32_e32 v58, -1, v55, vcc_lo
  15738: s_and_saveexec_b32 s2, vcc_lo
  1573c: s_cbranch_execz 15                                   ; -> L_1577c
  15740: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  15748: s_waitcnt lgkmcnt(0)
  1574c: buffer_load_format_x v55, v58, s[8:11], 0 idxen
  15754: s_waitcnt vmcnt(0)
  15758: v_and_b32_e32 v56, 0xffffff7f, v55
  15760: v_and_b32_e32 v60, 0xff, v55
  15768: v_and_b32_e32 v59, 0xffffff00, v55
  15770: v_cmp_ne_u32_e32 vcc_lo, 0, v56
  15774: v_cndmask_b32_e64 v61, 0, 1, vcc_lo
L_1577c:
  1577c: s_mov_b32 exec_lo, s2
  15780: v_mov_b32_e32 v55, 0
  15784: s_mov_b32 s24, exec_lo
  15788: v_mov_b32_e32 v56, v55
  1578c: v_mov_b32_e32 v57, v55
  15790: v_cmpx_ne_u32_e32 0, v61
  15794: s_cbranch_execz 0x2f7                                ; -> L_16374
  15798: v_mov_b32_e32 v55, 0
  1579c: v_mul_legacy_f32_e32 v61, 0x36a7c5ac, v62            ; 0x36a7c5ac=5e-06f
  157a4: v_mul_legacy_f32_e32 v62, 0x3ccccccd, v62            ; 0x3ccccccd=0.025f
  157ac: s_mov_b32 s31, 0
  157b0: v_mov_b32_e32 v56, v55
  157b4: v_mov_b32_e32 v57, v55
L_157b8:
  157b8: v_mov_b32_e32 v63, v59
  157bc: s_cmp_eq_u32 s31, 0
  157c0: s_cbranch_scc1 17                                    ; -> L_15808
  157c4: s_nop 0
  157c8: s_add_i32 s2, s31, -1
  157cc: v_mov_b32_e32 v63, 0
  157d0: s_and_b32 s2, s2, 31
  157d4: s_lshl_b32 s2, 1, s2
  157d8: v_and_b32_e32 v64, s2, v60
  157dc: s_mov_b32 s2, exec_lo
  157e0: v_cmpx_ne_u32_e32 0, v64
  157e4: s_cbranch_execz 6                                    ; -> L_15800
  157e8: s_load_dwordx4 s[8:11], s[4:5], 0x3e0
  157f0: v_add_nc_u32_e32 v63, s31, v58
  157f4: s_waitcnt lgkmcnt(0)
  157f8: buffer_load_format_x v63, v63, s[8:11], 0 idxen
L_15800:
  15800: s_mov_b32 exec_lo, s2
  15804: s_nop 0
L_15808:
  15808: s_or_saveexec_b32 s2, -1
  1580c: s_and_b32 s3, s88, s2
  15810: s_waitcnt vmcnt(0)
  15814: v_cndmask_b32_e64 v2, 0, v63, s3
  1581c: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  15824: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  1582c: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  15834: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1583c: v_permlanex16_b32 v3, v2, 0, 0
  15844: v_or_b32_e32 v2, v3, v2
  15848: v_readlane_b32 s3, v2, 0
  15850: s_mov_b32 exec_lo, s2
  15854: s_cmp_eq_u32 s3, 0
  15858: s_cbranch_scc1 0x2c3                                 ; -> L_16368
  1585c: s_nop 0
  15860: v_mov_b32_e32 v64, s3
  15864: s_lshl_b32 s25, s31, 5
  15868: s_add_i32 s25, s25, -8
  1586c: s_branch 2                                           ; -> L_15878
L_15870:
  15870: v_mov_b32_e32 v64, s2
  15874: s_nop 0
L_15878:
  15878: v_readfirstlane_b32 s26, v64
  1587c: s_mov_b32 s28, exec_lo
  15880: s_ff1_i32_b32 s2, s26
  15884: s_and_b32 s3, s2, 31
  15888: s_lshl_b32 s27, 1, s3
  1588c: v_and_b32_e32 v64, s27, v63
  15890: v_cmpx_ne_u32_e32 0, v64
  15894: s_cbranch_execz 0x150                                ; -> L_15dd8
  15898: s_load_dwordx4 s[16:19], s[4:5], 0x320
  158a0: s_add_i32 s2, s25, s2
  158a4: s_lshl_b32 s30, s2, 9
  158a8: s_or_b32 s46, s30, 32
  158ac: s_waitcnt lgkmcnt(0)
  158b0: s_buffer_load_dwordx8 s[8:15], s[16:19], s30
  158b8: s_buffer_load_dwordx4 s[16:19], s[16:19], s46
  158c0: s_waitcnt lgkmcnt(0)
  158c4: v_fma_mix_f32 v64, s13, s13, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  158cc: v_fma_mix_f32 v65, s16, s16, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  158d4: v_sub_f32_e32 v68, s9, v44
  158d8: v_sub_f32_e32 v70, s8, v43
  158dc: v_sub_f32_e32 v67, s10, v45
  158e0: v_fma_mix_f32 v64, s13, s13, v64 op_sel_hi:[1,1,0]
  158e8: v_fma_mix_f32 v65, s16, s16, v65 op_sel_hi:[1,1,0]
  158f0: v_mul_legacy_f32_e32 v77, v68, v68
  158f4: s_lshr_b32 s29, s19, 16
  158f8: v_cvt_f32_f16_e32 v75, s19
  158fc: v_fma_mix_f32 v64, s14, s14, v64 op_sel_hi:[1,1,0]
  15904: v_fma_mix_f32 v65, s17, s17, v65 op_sel_hi:[1,1,0]
  1590c: v_fmac_f32_e32 v77, v70, v70
  15910: v_cvt_f32_f16_e32 v74, s29
  15914: s_and_b32 s2, s14, 0x20000
  1591c: v_rsq_f32_e32 v64, v64
  15920: s_cmp_lg_u32 s2, 0
  15924: v_fmac_f32_e32 v77, v67, v67
  15928: v_rsq_f32_e32 v65, v65
  1592c: v_rsq_f32_e32 v66, v77
  15930: v_fma_mix_f32 v78, v64, s13, 0 op_sel_hi:[0,1,0]
  15938: v_fma_mix_f32 v79, v64, s13, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  15940: v_fma_mix_f32 v76, v64, s14, 0 op_sel_hi:[0,1,0]
  15948: v_fma_mix_f32 v73, v65, s16, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  15950: v_fma_mix_f32 v72, v65, s16, 0 op_sel_hi:[0,1,0]
  15958: v_fma_mix_f32 v71, v65, s17, 0 op_sel_hi:[0,1,0]
  15960: v_mul_legacy_f32_e32 v64, v73, v76
  15964: v_mul_legacy_f32_e32 v81, v72, v79
  15968: v_mul_legacy_f32_e32 v65, v71, v78
  1596c: v_mul_legacy_f32_e32 v82, v66, v70
  15970: v_mul_legacy_f32_e32 v83, v66, v68
  15974: v_mul_legacy_f32_e32 v80, v66, v67
  15978: v_fma_f32 v66, v71, v79, -v64
  15980: v_fma_f32 v69, v72, v76, -v65
  15988: v_fma_f32 v65, v73, v78, -v81
  15990: v_mov_b32_e32 v64, 0
  15994: s_cbranch_scc1 70                                    ; -> L_15ab0
  15998: s_lshr_b32 s2, s14, 20
  1599c: s_mov_b32 s3, 0x1000000
  159a4: s_and_b32 s2, 1, s2
  159a8: s_cmp_eq_u32 s2, 1
  159ac: s_cselect_b32 s2, 0, 1.0
  159b0: s_and_b32 s3, s14, s3
  159b4: v_mov_b32_e32 v64, s2
  159b8: s_cmp_eq_u32 s3, 0
  159bc: s_cbranch_scc1 48                                    ; -> L_15a80
  159c0: s_load_dwordx4 s[20:23], s[4:5], 0x320
  159c8: s_add_i32 s3, s30, 60
  159cc: v_mov_b32_e32 v64, 1.0
  159d0: s_mov_b32 s6, 0x1000000
  159d8: s_waitcnt lgkmcnt(0)
  159dc: s_buffer_load_dword s3, s[20:23], s3
  159e4: s_waitcnt lgkmcnt(0)
  159e8: s_cmp_lt_u32 s3, s6
  159ec: s_cbranch_scc1 28                                    ; -> L_15a60
  159f0: v_mov_b32_e32 v64, 1.0
  159f4: s_lshr_b32 s3, s3, 24
  159f8: s_mov_b32 s7, 0
  159fc: s_nop 0
L_15a00:
  15a00: s_load_dwordx4 s[20:23], s[4:5], 0x320
  15a08: s_lshl_b32 s6, s7, 5
  15a0c: s_add_i32 s7, s7, 1
  15a10: s_or_b32 s6, s6, 16
  15a14: s_addk_i32 s6, 0x90
  15a18: s_add_i32 s46, s30, s6
  15a1c: s_cmp_ge_u32 s7, s3
  15a20: s_waitcnt lgkmcnt(0)
  15a24: s_buffer_load_dwordx4 s[20:23], s[20:23], s46
  15a2c: s_waitcnt lgkmcnt(0)
  15a30: v_mul_legacy_f32_e64 v81, -v68, s21
  15a38: v_fmac_f32_e64 v81, -v70, s20
  15a40: v_fmac_f32_e64 v81, -v67, s22
  15a48: v_add_f32_e64 v81, v81, s23 clamp
  15a50: v_mul_legacy_f32_e32 v81, v81, v81
  15a54: v_mul_legacy_f32_e32 v64, v81, v64
  15a58: s_cbranch_scc0 -23                                   ; -> L_15a00
  15a5c: s_nop 0
L_15a60:
  15a60: s_lshr_b32 s3, s14, 27
  15a64: v_sub_f32_e32 v81, 1.0, v64
  15a68: s_and_b32 s3, 1, s3
  15a6c: s_cmp_eq_u32 s3, 1
  15a70: s_cselect_b32 s3, exec_lo, 0
  15a74: v_cndmask_b32_e64 v64, v64, v81, s3
  15a7c: v_mul_legacy_f32_e32 v64, s2, v64
L_15a80:
  15a80: v_max_f32_e32 v81, 0x38d1b717, v61                   ; 0x38d1b717=0.0001f
  15a88: s_lshr_b32 s2, s12, 17
  15a8c: s_and_b32 s2, 0x7fe0, s2
  15a94: v_rcp_f32_e32 v81, v81
  15a98: v_fma_mix_f32 v64, s2, v64, 0 op_sel_hi:[1,0,0]
  15aa0: v_fma_mix_f32 v81, v81, s19, 0 op_sel_hi:[0,1,0] clamp
  15aa8: v_mul_legacy_f32_e32 v64, v64, v81
  15aac: s_nop 0
L_15ab0:
  15ab0: v_mov_b32_e32 v84, 0
  15ab4: s_lshr_b32 s14, s14, 30
  15ab8: s_mov_b32 s13, exec_lo
  15abc: v_mov_b32_e32 v85, v84
  15ac0: v_mov_b32_e32 v86, v84
  15ac4: v_mov_b32_e32 v81, v84
  15ac8: v_cmpx_lg_f32_e32 0, v64
  15acc: s_cbranch_execz 0xb8                                 ; -> L_15db0
  15ad0: s_load_dwordx4 s[20:23], s[4:5], 0x320
  15ad8: s_add_i32 s2, s30, 56
  15adc: s_add_i32 s46, s30, 88
  15ae4: v_mul_legacy_f32_e32 v85, v68, v79
  15ae8: v_fma_mix_f32 v81, s19, s19, 0 op_sel_hi:[1,1,0]
  15af0: s_cmp_lg_u32 s14, 1
  15af4: v_fmac_f32_e32 v85, v70, v78
  15af8: v_fmac_f32_e32 v85, v67, v76
  15afc: s_waitcnt lgkmcnt(0)
  15b00: s_buffer_load_dwordx2 s[2:3], s[20:23], s2
  15b08: s_buffer_load_dwordx2 s[6:7], s[20:23], s46
  15b10: s_waitcnt lgkmcnt(0)
  15b14: v_cvt_f32_f16_e32 v84, s3
  15b18: s_cbranch_scc1 83                                    ; -> L_15c68
  15b1c: s_nop 0
  15b20: s_load_dwordx4 s[16:19], s[4:5], 0x320
  15b28: s_add_i32 s30, s30, 64
  15b2c: v_fma_f32 v71, -v79, -v85, -v68
  15b34: v_fma_mix_f32 v73, -v85, 1.0, -s7 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  15b3c: v_mul_legacy_f32_e32 v72, v79, v83
  15b40: v_fma_f32 v69, -v78, -v85, -v70
  15b48: v_fma_mix_f32 v65, s11, v77, 0 op_sel_hi:[1,0,0]
  15b50: v_mul_legacy_f32_e32 v71, v71, v71
  15b54: v_max_f32_e32 v73, 0, v73
  15b58: v_fma_f32 v72, v78, -v82, -v72
  15b60: v_fma_f32 v75, -v76, -v85, -v67
  15b68: v_fma_f32 v65, -v65, v65, 1.0 clamp
  15b70: v_fmac_f32_e32 v71, v69, v69
  15b74: v_fma_mix_f32 v69, v73, s7, 0 op_sel_hi:[0,1,0] clamp
  15b7c: v_fmac_f32_e64 v72, -v76, v80 clamp
  15b84: v_fma_f32 v66, v77, v84, s2 clamp
  15b8c: v_mul_legacy_f32_e32 v65, v65, v65
  15b90: v_fmac_f32_e32 v71, v75, v75
  15b94: v_fma_f32 v73, v69, -2.0, 0x40400000                 ; 0x40400000=3f
  15ba0: v_mul_legacy_f32_e32 v69, v69, v69
  15ba4: s_waitcnt lgkmcnt(0)
  15ba8: s_buffer_load_dwordx2 s[8:9], s[16:19], s30
  15bb0: v_fma_mix_f32 v72, v72, s15, s15 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  15bb8: v_mul_legacy_f32_e32 v64, v65, v64
  15bbc: v_mul_legacy_f32_e32 v64, v64, v66
  15bc0: v_mul_legacy_f32_e32 v64, v64, v72
  15bc4: s_waitcnt lgkmcnt(0)
  15bc8: v_cvt_f32_ubyte3_e32 v74, s8
  15bcc: v_fma_mix_f32 v75, s9, 1.0, -s9 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  15bd4: v_mul_legacy_f32_e32 v74, 0x3b808081, v74            ; 0x3b808081=0.003921569f
  15bdc: v_mul_legacy_f32_e32 v69, v69, v75
  15be0: v_fmac_f32_e32 v68, v74, v79
  15be4: v_fmac_f32_e32 v70, v74, v78
  15be8: v_fmac_f32_e32 v67, v74, v76
  15bec: v_fma_f32 v74, -v72, v72, 0x40400000                 ; 0x40400000=3f
  15bf8: v_fma_mix_f32 v69, v69, v73, s9 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  15c00: v_mul_legacy_f32_e32 v68, v68, v68
  15c04: v_fmac_f32_e64 v74, -v72, v72
  15c0c: v_fmac_f32_e32 v68, v70, v70
  15c10: v_sqrt_f32_e32 v70, v71
  15c14: v_mul_legacy_f32_e32 v71, v72, v72
  15c18: v_fmac_f32_e32 v68, v67, v67
  15c1c: v_add_f32_e32 v67, v81, v62
  15c20: v_mul_legacy_f32_e32 v71, v71, v71
  15c24: v_add_f32_e32 v65, v67, v68
  15c28: v_fma_f32 v67, v72, -v72, v72
  15c30: v_mul_legacy_f32_e64 v68, v69, v70 clamp
  15c38: v_rcp_f32_e32 v65, v65
  15c3c: v_fmac_f32_e32 v67, v71, v74
  15c40: v_mul_legacy_f32_e32 v66, v68, v68
  15c44: v_fma_f32 v68, v68, -2.0, 0x40400000                 ; 0x40400000=3f
  15c50: v_mul_legacy_f32_e32 v64, v64, v67
  15c54: v_fma_f32 v66, -v66, v68, 1.0
  15c5c: v_mul_legacy_f32_e32 v65, v81, v65
  15c60: s_branch 51                                          ; -> L_15d30
  15c64: s_nop 0
L_15c68:
  15c68: s_cmp_lg_u32 s14, 0
  15c6c: s_cbranch_scc0 50                                    ; -> L_15d38
  15c70: s_cmp_lg_u32 s14, 2
  15c74: s_cbranch_scc1 94                                    ; -> L_15df0
  15c78: v_mul_legacy_f32_e32 v65, 0.5, v74
  15c7c: v_fma_mix_f32 v66, s29, v79, 0 op_sel_hi:[1,0,0]
  15c84: v_fma_mix_f32 v67, s29, v78, 0 op_sel_hi:[1,0,0]
  15c8c: v_fma_mix_f32 v70, s29, v76, 0 op_sel_hi:[1,0,0]
  15c94: v_fma_f32 v68, v79, -v65, s9
  15c9c: v_mul_legacy_f32_e32 v69, v66, v66
  15ca0: v_fma_f32 v71, v78, -v65, s8
  15ca8: v_fma_f32 v65, v76, -v65, s10
  15cb0: v_sub_f32_e32 v72, v44, v68
  15cb4: v_fmac_f32_e32 v69, v67, v67
  15cb8: v_sub_f32_e32 v73, v43, v71
  15cbc: v_sub_f32_e32 v74, v45, v65
  15cc0: v_sub_f32_e32 v68, v68, v44
  15cc4: v_mul_legacy_f32_e32 v72, v72, v66
  15cc8: v_fmac_f32_e32 v69, v70, v70
  15ccc: v_sub_f32_e32 v71, v71, v43
  15cd0: v_sub_f32_e32 v65, v65, v45
  15cd4: v_fmac_f32_e32 v72, v73, v67
  15cd8: v_rcp_f32_e32 v69, v69
  15cdc: v_fmac_f32_e32 v72, v74, v70
  15ce0: v_mul_legacy_f32_e64 v69, v72, v69 clamp
  15ce8: v_fmac_f32_e32 v68, v69, v66
  15cec: v_fmac_f32_e32 v71, v69, v67
  15cf0: v_fmac_f32_e32 v65, v69, v70
  15cf4: v_mul_legacy_f32_e32 v66, v68, v68
  15cf8: v_fmac_f32_e32 v66, v71, v71
  15cfc: v_fmac_f32_e32 v66, v65, v65
  15d00: v_fma_mix_f32 v65, v66, s11, 0 op_sel_hi:[0,1,0]
  15d08: v_add_f32_e32 v67, v66, v62
  15d0c: v_fma_f32 v66, v84, v66, s2 clamp
  15d14: v_fma_f32 v65, -v65, v65, 1.0 clamp
  15d1c: v_rcp_f32_e32 v67, v67
  15d20: v_mul_legacy_f32_e32 v65, v65, v65
  15d24: v_mul_legacy_f32_e32 v64, v65, v64
  15d28: v_mul_legacy_f32_e32 v65, v81, v67
  15d2c: s_nop 0
L_15d30:
  15d30: v_mul_legacy_f32_e32 v64, v64, v66
  15d34: s_branch 12                                          ; -> L_15d68
L_15d38:
  15d38: v_fma_mix_f32 v65, s11, v77, 0 op_sel_hi:[1,0,0]
  15d40: v_add_f32_e32 v66, v77, v62
  15d44: v_fma_f32 v67, v77, v84, s2 clamp
  15d4c: v_fma_f32 v65, -v65, v65, 1.0 clamp
  15d54: v_rcp_f32_e32 v66, v66
  15d58: v_mul_legacy_f32_e32 v65, v65, v65
  15d5c: v_mul_legacy_f32_e32 v64, v65, v64
  15d60: v_mul_legacy_f32_e32 v65, v66, v81
  15d64: v_mul_legacy_f32_e32 v64, v64, v67
L_15d68:
  15d68: v_mul_legacy_f32_e32 v65, s6, v65
  15d6c: v_mul_legacy_f32_e32 v81, v65, v64
L_15d70:
  15d70: s_load_dwordx4 s[8:11], s[4:5], 0x360
  15d78: s_and_b32 s2, s12, 0x1ff
  15d80: s_lshl_b32 s2, s2, 4
  15d84: s_waitcnt lgkmcnt(0)
  15d88: s_buffer_load_dwordx4 s[8:11], s[8:11], s2
  15d90: s_waitcnt lgkmcnt(0)
  15d94: v_mul_legacy_f32_e64 v86, s8, s11
  15d9c: v_mul_legacy_f32_e64 v85, s9, s11
  15da4: v_mul_legacy_f32_e64 v84, s10, s11
  15dac: s_nop 0
L_15db0:
  15db0: s_mov_b32 exec_lo, s13
  15db4: s_mov_b32 s2, exec_lo
  15db8: v_cmpx_lt_f32_e32 0, v81
  15dbc: s_nop 0
  15dc0: v_mul_legacy_f32_e32 v64, 0x3da2f983, v81            ; 0x3da2f983=0.07957747f
  15dc8: v_fmac_f32_e32 v57, v64, v86
  15dcc: v_fmac_f32_e32 v56, v64, v85
  15dd0: v_fmac_f32_e32 v55, v64, v84
  15dd4: s_nop 0
L_15dd8:
  15dd8: s_mov_b32 exec_lo, s28
  15ddc: s_xor_b32 s2, s27, s26
  15de0: s_cmp_eq_u32 s26, s27
  15de4: s_cbranch_scc0 -350                                  ; -> L_15870
  15de8: s_branch 0x15f                                       ; -> L_16368
  15dec: s_nop 0
L_15df0:
  15df0: v_mov_b32_e32 v81, 0
  15df4: s_mov_b32 s3, exec_lo
  15df8: v_cmpx_gt_f32_e32 0x80000000, v85                    ; 0x80000000=-0f
  15e00: s_cbranch_execz 0x157                                ; -> L_16360
  15e04: s_nop 0
  15e08: v_mul_legacy_f32_e32 v76, v68, v73
  15e0c: v_mul_legacy_f32_e32 v79, v68, v69
  15e10: v_fma_mix_f32 v78, s11, v77, 0 op_sel_hi:[1,0,0]
  15e18: v_fma_f32 v77, v77, v84, s2 clamp
  15e20: v_fma_mix_f32 v81, v69, s29, 0 op_sel_hi:[0,1,0]
  15e28: v_fma_f32 v76, -v70, v72, -v76
  15e30: v_fma_f32 v79, -v70, v66, -v79
  15e38: v_fma_mix_f32 v80, v66, s29, 0 op_sel_hi:[0,1,0]
  15e40: v_fma_f32 v84, v75, -v73, v68
  15e48: v_fma_f32 v81, v73, v75, -v81
  15e50: v_fmac_f32_e64 v76, -v67, v71
  15e58: v_fmac_f32_e64 v79, -v67, v65
  15e60: v_fma_f32 v83, v75, -v72, v70
  15e68: v_fma_f32 v87, v73, v75, v68
  15e70: v_fmac_f32_e64 v84, -v69, v74
  15e78: v_cmp_le_f32_e64 s2, 0, v76
  15e80: v_fma_f32 v89, -v79, v69, -v68
  15e88: v_fma_f32 v91, -v79, v66, -v70
  15e90: v_fma_f32 v92, -v79, v65, -v67
  15e98: v_fma_mix_f32 v82, v65, s29, 0 op_sel_hi:[0,1,0]
  15ea0: v_cndmask_b32_e64 v90, -v75, v75, s2
  15ea8: v_fma_f32 v80, v72, v75, -v80
  15eb0: v_fma_f32 v85, v75, -v71, v67
  15eb8: v_fma_f32 v86, v72, v75, v70
  15ec0: v_fma_f32 v88, v71, v75, v67
  15ec8: v_fmac_f32_e64 v89, -v90, v73
  15ed0: v_fmac_f32_e64 v91, -v90, v72
  15ed8: v_fmac_f32_e64 v92, -v90, v71
  15ee0: v_add_f32_e32 v90, v81, v68
  15ee4: v_fma_f32 v75, v71, v75, -v82
  15eec: v_mul_legacy_f32_e32 v93, v89, v89
  15ef0: v_add_f32_e32 v82, v80, v70
  15ef4: v_fmac_f32_e64 v83, -v66, v74
  15efc: v_mul_legacy_f32_e32 v95, v84, v84
  15f00: v_mul_legacy_f32_e32 v97, v90, v90
  15f04: v_fmac_f32_e32 v93, v91, v91
  15f08: v_fmac_f32_e32 v87, v69, v74
  15f0c: v_cmp_le_f32_e32 vcc_lo, 0, v79
  15f10: v_fmac_f32_e64 v85, -v65, v74
  15f18: v_fmac_f32_e32 v95, v83, v83
  15f1c: v_fmac_f32_e32 v93, v92, v92
  15f20: v_fmac_f32_e32 v86, v66, v74
  15f24: v_mul_legacy_f32_e32 v79, v87, v87
  15f28: v_add_f32_e32 v94, v75, v67
  15f2c: v_fmac_f32_e32 v97, v82, v82
  15f30: v_rsq_f32_e32 v93, v93
  15f34: v_fmac_f32_e32 v88, v65, v74
  15f38: v_fmac_f32_e32 v79, v86, v86
  15f3c: v_fma_f32 v96, -v76, v73, -v68
  15f44: v_fmac_f32_e32 v95, v85, v85
  15f48: v_fmac_f32_e32 v97, v94, v94
  15f4c: v_sub_f32_e32 v80, v70, v80
  15f50: v_fma_f32 v70, -v76, v72, -v70
  15f58: v_fmac_f32_e32 v79, v88, v88
  15f5c: v_fma_f32 v76, -v76, v71, -v67
  15f64: v_mul_legacy_f32_e32 v89, v93, v89
  15f68: v_mul_legacy_f32_e32 v91, v93, v91
  15f6c: v_sub_f32_e32 v67, v67, v75
  15f70: v_rsq_f32_e32 v75, v79
  15f74: v_mul_legacy_f32_e32 v92, v93, v92
  15f78: v_mul_legacy_f32_e32 v73, v89, v73
  15f7c: v_sub_f32_e32 v68, v68, v81
  15f80: v_cndmask_b32_e64 v74, -v74, v74, vcc_lo
  15f88: v_rsq_f32_e32 v89, v95
  15f8c: v_mul_legacy_f32_e32 v64, s6, v64
  15f90: v_fmac_f32_e32 v73, v91, v72
  15f94: v_fma_f32 v78, -v78, v78, 1.0 clamp
  15f9c: v_fmac_f32_e64 v96, -v74, v69
  15fa4: v_rsq_f32_e32 v72, v97
  15fa8: v_mul_legacy_f32_e32 v88, v75, v88
  15fac: v_fmac_f32_e32 v73, v92, v71
  15fb0: v_mul_legacy_f32_e32 v86, v75, v86
  15fb4: v_fmac_f32_e64 v70, -v74, v66
  15fbc: v_mul_legacy_f32_e32 v71, v89, v83
  15fc0: v_mul_legacy_f32_e32 v83, v68, v68
  15fc4: v_mul_legacy_f32_e32 v81, v89, v85
  15fc8: v_fmac_f32_e64 v76, -v74, v65
  15fd0: v_mul_legacy_f32_e32 v74, v96, v96
  15fd4: v_mul_legacy_f32_e32 v79, v72, v94
  15fd8: v_fmac_f32_e32 v83, v80, v80
  15fdc: v_mul_legacy_f32_e32 v85, v72, v90
  15fe0: v_mul_legacy_f32_e32 v72, v72, v82
  15fe4: v_mul_legacy_f32_e32 v84, v89, v84
  15fe8: v_mul_legacy_f32_e32 v82, v79, v71
  15fec: v_fmac_f32_e32 v83, v67, v67
  15ff0: v_mul_legacy_f32_e32 v89, v85, v81
  15ff4: v_mul_legacy_f32_e32 v75, v75, v87
  15ff8: v_mul_legacy_f32_e32 v87, v88, v72
  15ffc: v_fma_f32 v82, v72, v81, -v82
  16004: v_rsq_f32_e32 v83, v83
  16008: v_fmac_f32_e32 v74, v70, v70
  1600c: v_mul_legacy_f32_e32 v90, v72, v84
  16010: v_mul_legacy_f32_e32 v92, v75, v79
  16014: v_fma_f32 v89, v79, v84, -v89
  1601c: v_mul_legacy_f32_e32 v91, v82, v82
  16020: v_fma_f32 v79, v86, v79, -v87
  16028: v_fmac_f32_e32 v74, v76, v76
  1602c: v_fma_f32 v90, v85, v71, -v90
  16034: v_fma_f32 v92, v88, v85, -v92
  1603c: v_fmac_f32_e32 v91, v89, v89
  16040: v_mul_legacy_f32_e32 v93, v79, v79
  16044: v_mul_legacy_f32_e32 v85, v86, v85
  16048: v_rsq_f32_e32 v74, v74
  1604c: v_mul_legacy_f32_e32 v67, v83, v67
  16050: v_fmac_f32_e32 v91, v90, v90
  16054: v_fmac_f32_e32 v93, v92, v92
  16058: v_fma_f32 v72, v75, v72, -v85
  16060: v_mul_legacy_f32_e32 v68, v83, v68
  16064: v_mul_legacy_f32_e32 v80, v83, v80
  16068: v_rsq_f32_e32 v91, v91
  1606c: v_mul_legacy_f32_e32 v83, v67, v86
  16070: v_fmac_f32_e32 v93, v72, v72
  16074: v_mul_legacy_f32_e32 v85, v74, v96
  16078: v_mul_legacy_f32_e32 v94, v68, v88
  1607c: v_mul_legacy_f32_e32 v95, v67, v84
  16080: v_fma_f32 v83, v80, v88, -v83
  16088: v_rsq_f32_e32 v88, v93
  1608c: v_mul_legacy_f32_e32 v93, v80, v81
  16090: v_mul_legacy_f32_e32 v69, v85, v69
  16094: v_mul_legacy_f32_e32 v85, v91, v89
  16098: v_fma_f32 v89, v67, v75, -v94
  160a0: v_mul_legacy_f32_e32 v75, v80, v75
  160a4: v_mul_legacy_f32_e32 v94, v83, v83
  160a8: v_fma_f32 v67, v67, v71, -v93
  160b0: v_fma_f32 v81, v68, v81, -v95
  160b8: v_mul_legacy_f32_e32 v82, v91, v82
  160bc: v_fma_f32 v75, v68, v86, -v75
  160c4: v_mul_legacy_f32_e32 v68, v68, v71
  160c8: v_fmac_f32_e32 v94, v89, v89
  160cc: v_mul_legacy_f32_e32 v71, v67, v67
  160d0: v_mul_legacy_f32_e32 v79, v88, v79
  160d4: v_mul_legacy_f32_e32 v70, v74, v70
  160d8: v_fma_f32 v68, v80, v84, -v68
  160e0: v_fmac_f32_e32 v94, v75, v75
  160e4: v_fmac_f32_e32 v71, v81, v81
  160e8: v_mul_legacy_f32_e32 v86, v88, v92
  160ec: v_mul_legacy_f32_e32 v80, v82, v79
  160f0: v_mul_legacy_f32_e32 v90, v91, v90
  160f4: v_rsq_f32_e32 v84, v94
  160f8: v_fmac_f32_e32 v71, v68, v68
  160fc: v_fmac_f32_e32 v69, v70, v66
  16100: v_mul_legacy_f32_e32 v72, v88, v72
  16104: v_fmac_f32_e32 v80, v85, v86
  16108: v_mul_legacy_f32_e32 v74, v74, v76
  1610c: v_rsq_f32_e32 v66, v71
  16110: v_cndmask_b32_e64 v73, v73, -v73, s2
  16118: s_mov_b32 s2, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  16120: v_fmac_f32_e32 v80, v90, v72
  16124: v_mul_legacy_f32_e32 v70, v84, v83
  16128: v_fmac_f32_e32 v69, v74, v65
  1612c: v_mul_legacy_f32_e32 v65, v84, v89
  16130: v_mul_legacy_f32_e32 v75, v84, v75
  16134: v_fma_f32 v71, 0xbb8edf71, |v80|, s2                 ; 0xbb8edf71=-0.004360132f
  16140: v_mul_legacy_f32_e32 v74, v79, v70
  16144: v_mul_legacy_f32_e32 v67, v66, v67
  16148: v_mul_legacy_f32_e32 v76, v66, v81
  1614c: v_sub_f32_e64 v79, 1.0, |v80|
  16154: v_fma_f32 v71, v71, |v80|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  16160: v_fmac_f32_e32 v74, v86, v65
  16164: v_mul_legacy_f32_e32 v70, v70, v67
  16168: v_mul_legacy_f32_e32 v67, v67, v82
  1616c: v_mul_legacy_f32_e32 v66, v66, v68
  16170: v_fma_f32 v71, v71, |v80|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  1617c: v_fmac_f32_e32 v74, v72, v75
  16180: v_fmac_f32_e32 v70, v65, v76
  16184: v_fmac_f32_e32 v67, v76, v85
  16188: v_sqrt_f32_e32 v68, v79
  1618c: v_fma_f32 v65, v71, |v80|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  16198: v_fma_f32 v71, 0xbb8edf71, |v74|, s2                 ; 0xbb8edf71=-0.004360132f
  161a4: v_fmac_f32_e32 v70, v75, v66
  161a8: v_fmac_f32_e32 v67, v66, v90
  161ac: v_cndmask_b32_e64 v69, v69, -v69, vcc_lo
  161b4: v_fma_f32 v65, v65, |v80|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  161c0: v_fma_f32 v71, v71, |v74|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  161cc: v_fma_f32 v75, 0xbb8edf71, |v70|, s2                 ; 0xbb8edf71=-0.004360132f
  161d8: v_fma_f32 v79, 0xbb8edf71, |v67|, s2                 ; 0xbb8edf71=-0.004360132f
  161e4: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v80             ; 0x80000000=-0f
  161ec: v_mul_legacy_f32_e32 v76, v65, v68
  161f0: v_fma_f32 v65, -v65, v68, 0x40490fdb                 ; 0x40490fdb=3.141593f
  161fc: v_fma_f32 v66, v75, |v70|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  16208: v_fma_f32 v71, v71, |v74|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  16214: v_sub_f32_e64 v68, 1.0, |v74|
  1621c: v_sub_f32_e64 v75, 1.0, |v70|
  16224: v_fma_f32 v79, v79, |v67|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  16230: v_fma_f32 v66, v66, |v70|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  1623c: v_fma_f32 v71, v71, |v74|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  16248: v_sqrt_f32_e32 v68, v68
  1624c: v_cndmask_b32_e32 v65, v65, v76, vcc_lo
  16250: v_sub_f32_e64 v76, 1.0, |v67|
  16258: v_fma_f32 v66, v66, |v70|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  16264: v_fma_f32 v71, v71, |v74|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  16270: v_sqrt_f32_e32 v75, v75
  16274: v_fma_f32 v79, v79, |v67|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  16280: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v74             ; 0x80000000=-0f
  16288: v_fma_f32 v66, v66, |v70|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  16294: v_fma_mix_f32 v73, v73, s15, s15 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  1629c: v_mul_legacy_f32_e32 v80, v71, v68
  162a0: v_fma_f32 v68, -v71, v68, 0x40490fdb                 ; 0x40490fdb=3.141593f
  162ac: v_sqrt_f32_e32 v71, v76
  162b0: v_fma_f32 v76, v79, |v67|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  162bc: v_mov_b32_e32 v87, 0x40400000                        ; 0x40400000=3f
  162c4: v_mul_legacy_f32_e32 v79, v66, v75
  162c8: v_cndmask_b32_e32 v68, v68, v80, vcc_lo
  162cc: v_add_f32_e32 v65, 0xc0c90fdb, v65                   ; 0xc0c90fdb=-6.283185f
  162d4: v_fma_f32 v66, -v66, v75, 0x40490fdb                 ; 0x40490fdb=3.141593f
  162e0: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v70             ; 0x80000000=-0f
  162e8: v_fma_f32 v74, v76, |v67|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  162f4: v_fma_mix_f32 v69, v69, s18, s18 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  162fc: v_add_f32_e32 v65, v65, v68
  16300: v_mac_f32_e32 v87, -2.0, v73
  16304: v_cndmask_b32_e32 v66, v66, v79, vcc_lo
  16308: v_mul_legacy_f32_e32 v64, v64, v77
  1630c: v_mul_legacy_f32_e32 v70, v74, v71
  16310: v_fma_f32 v71, -v74, v71, 0x40490fdb                 ; 0x40490fdb=3.141593f
  1631c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v67             ; 0x80000000=-0f
  16324: v_mul_f32_e32 v68, v78, v73
  16328: v_add_f32_e32 v65, v65, v66
  1632c: v_fma_f32 v72, v69, -2.0, 0x40400000                 ; 0x40400000=3f
  16338: v_mul_legacy_f32_e32 v64, v64, v87
  1633c: v_cndmask_b32_e32 v67, v71, v70, vcc_lo
  16340: v_mul_f32_e32 v66, v68, v69
  16344: v_mul_legacy_f32_e32 v64, v64, v72
  16348: v_add_f32_e32 v65, v65, v67
  1634c: v_mul_f32_e32 v66, v66, v66
  16350: v_max_f32_e32 v65, 0, v65
  16354: v_mul_legacy_f32_e32 v64, v64, v66
  16358: v_mul_legacy_f32_e32 v81, v64, v65
  1635c: s_nop 0
L_16360:
  16360: s_mov_b32 exec_lo, s3
  16364: s_branch -382                                        ; -> L_15d70
L_16368:
  16368: s_add_i32 s31, s31, 1
  1636c: s_cmp_eq_u32 s31, 8
  16370: s_cbranch_scc0 -751                                  ; -> L_157b8
L_16374:
  16374: s_mov_b32 exec_lo, s24
L_16378:
  16378: s_load_dwordx4 s[16:19], s[72:73], 0x1e0
  16380: s_waitcnt lgkmcnt(0)
  16384: s_buffer_load_dwordx8 s[8:15], s[16:19], 0x210
  1638c: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x230
  16394: s_load_dwordx4 s[20:23], s[4:5], 0x280
  1639c: s_waitcnt lgkmcnt(0)
  163a0: v_mul_legacy_f32_e32 v43, s8, v40
  163a4: v_mul_legacy_f32_e32 v44, s12, v40
  163a8: v_mul_legacy_f32_e32 v45, s16, v40
  163ac: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x244
  163b4: v_fmac_f32_e32 v43, s9, v39
  163b8: v_fmac_f32_e32 v44, s13, v39
  163bc: v_fmac_f32_e32 v45, s17, v39
  163c0: v_mov_b32_e32 v39, 1.0
  163c4: v_fmac_f32_e32 v43, s10, v16
  163c8: v_fmac_f32_e32 v44, s14, v16
  163cc: v_fmac_f32_e32 v45, s18, v16
  163d0: v_add_f32_e32 v40, s11, v43
  163d4: v_add_f32_e32 v58, s15, v44
  163d8: v_mov_b32_e32 v43, 0
  163dc: v_add_f32_e32 v59, s19, v45
  163e0: v_fma_f32 v60, v40, 2.0, -1.0
  163e8: v_fma_f32 v61, v58, 2.0, -1.0
  163f0: v_mov_b32_e32 v44, v43
  163f4: v_mov_b32_e32 v45, v43
  163f8: v_cmp_gt_f32_e64 s6, |v60|, 1.0
  16400: v_cmp_gt_f32_e64 s7, |v61|, 1.0
  16408: v_and_b32_e32 v60, 0x7fffffff, v60
  16410: v_and_b32_e32 v61, 0x7fffffff, v61
  16418: s_or_b32 s6, s6, s7
  1641c: s_xor_b32 s6, s6, -1
  16420: s_and_saveexec_b32 s6, s6
  16424: s_cbranch_execz 19                                   ; -> L_16474
  16428: s_load_dwordx8 s[8:15], s[4:5], 0x860
  16430: v_mov_b32_e32 v39, 1.0
  16434: s_movk_i32 s16, 0x92
  16438: s_mov_b32 s17, 0xc00000
  16440: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  16448: s_mov_b32 s19, 0
  1644c: s_waitcnt lgkmcnt(0)
  16450: image_sample_l v[43:45], [v40,v58,v39], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1645c: v_max_f32_e32 v39, v60, v61
  16460: v_add_f32_e32 v39, 0xbf666666, v39                   ; 0xbf666666=-0.9f
  16468: v_mul_legacy_f32_e64 v39, 0x41200000, v39 clamp      ; 0x41200000=10f
L_16474:
  16474: s_mov_b32 exec_lo, s6
  16478: s_waitcnt vmcnt(0)
  1647c: v_fma_f32 v40, v44, v59, -v43
  16484: v_mul_legacy_f32_e64 v43, 0xb903126f, s50            ; 0xb903126f=-0.000125f
  16490: s_load_dwordx8 s[16:23], s[4:5], 0xa60
  16498: s_movk_i32 s40, 0x92
  1649c: s_mov_b32 s41, 0xc00000
  164a4: v_max_f32_e32 v40, 0, v40
  164a8: v_log_f32_e32 v43, v43
  164ac: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  164b4: s_mov_b32 s43, 0
  164b8: s_load_dwordx4 s[28:31], s[4:5], 0x280
  164c0: v_min_f32_e32 v40, v45, v40
  164c4: v_fmac_f32_e32 v41, v12, v12
  164c8: s_load_dwordx4 s[24:27], s[4:5], 0x340
  164d0: s_buffer_load_dwordx8 s[8:15], s[56:59], 0x740
  164d8: v_mul_legacy_f32_e32 v58, 0xbfb8aa3b, v42            ; 0xbfb8aa3b=-1.442695f
  164e0: v_rcp_f32_e32 v42, v42
  164e4: v_mul_legacy_f32_e32 v43, 0x3e800000, v43            ; 0x3e800000=0.25f
  164ec: v_mul_legacy_f32_e32 v40, 0xbfb8aa3b, v40            ; 0xbfb8aa3b=-1.442695f
  164f4: v_sub_f32_e32 v15, v15, v16
  164f8: v_mul_legacy_f32_e32 v16, 0xbfb8aa3b, v47            ; 0xbfb8aa3b=-1.442695f
  16500: v_rsq_f32_e32 v41, v41
  16504: s_waitcnt lgkmcnt(0)
  16508: s_load_dwordx4 s[8:11], s[72:73], 32
  16510: v_min_f32_e32 v27, 0x43160000, v27                   ; 0x43160000=150f
  16518: v_max_f32_e32 v15, 0, v15
  1651c: v_sub_f32_e32 v62, 1.0, v12
  16520: v_exp_f32_e32 v43, v43
  16524: v_mul_legacy_f32_e32 v37, v37, v42
  16528: v_mul_legacy_f32_e32 v59, 0xbfb8aa3b, v46            ; 0xbfb8aa3b=-1.442695f
  16530: s_buffer_load_dwordx4 s[28:31], s[28:31], 0xec
  16538: v_mul_legacy_f32_e32 v60, v41, v13
  1653c: v_mul_legacy_f32_e32 v61, v41, v14
  16540: v_mul_legacy_f32_e32 v41, v41, v12
  16544: v_mul_legacy_f32_e64 v66, s12, 0.5
  1654c: v_mul_legacy_f32_e64 v67, s13, 0.5
  16554: image_sample_lz v[43:45], v43, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  1655c: v_fma_f32 v63, s12, s12, 1.0
  16564: v_fma_f32 v64, s13, s13, 1.0
  1656c: v_fma_f32 v65, s14, s14, 1.0
  16574: v_fma_f32 v71, v66, v66, 1.0
  1657c: v_fma_f32 v72, v67, v67, 1.0
  16584: v_mul_legacy_f32_e64 v68, s14, 0.5
  1658c: v_exp_f32_e32 v40, v40
  16590: v_mul_legacy_f32_e64 v69, 0x3e800000, s12            ; 0x3e800000=0.25f
  1659c: v_mul_legacy_f32_e64 v70, 0x3e800000, s13            ; 0x3e800000=0.25f
  165a8: v_mul_legacy_f32_e64 v74, 0x3e800000, s14            ; 0x3e800000=0.25f
  165b4: v_fma_f32 v73, v68, v68, 1.0
  165bc: v_rcp_f32_e32 v47, v47
  165c0: v_fma_f32 v75, v69, v69, 1.0
  165c8: s_waitcnt lgkmcnt(0)
  165cc: v_mul_legacy_f32_e32 v60, s29, v60
  165d0: v_fma_f32 v76, v70, v70, 1.0
  165d8: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x12c
  165e0: v_add_f32_e64 v40, v40, s3 clamp
  165e8: s_buffer_load_dword s6, s[24:27], 84
  165f0: v_fmac_f32_e32 v60, s28, v61
  165f4: v_fma_f32 v61, v74, v74, 1.0
  165fc: v_rcp_f32_e32 v46, v46
  16600: v_mul_legacy_f32_e32 v38, v38, v47
  16604: v_sub_f32_e32 v47, s2, v40
  16608: v_fmac_f32_e64 v60, s30, v41 mul:2
  16610: v_max_f32_e64 v41, 0x38d1b717, s30                   ; 0x38d1b717=0.0001f
  1661c: v_readlane_b32 s3, v112, 0
  16624: v_fmac_f32_e32 v40, v47, v39
  16628: v_fmac_f32_e64 v63, -v60, s12
  16630: v_fmac_f32_e64 v71, -v60, v66
  16638: v_fmac_f32_e64 v72, -v60, v67
  16640: v_fmac_f32_e64 v64, -v60, s13
  16648: v_fmac_f32_e64 v65, -v60, s14
  16650: v_log_f32_e32 v42, v63
  16654: v_fmac_f32_e64 v73, -v60, v68
  1665c: v_fmac_f32_e64 v61, -v60, v74
  16664: v_fmac_f32_e64 v75, -v60, v69
  1666c: v_fmac_f32_e64 v76, -v60, v70
  16674: v_log_f32_e32 v63, v64
  16678: v_fma_f32 v39, -s12, s12, 1.0
  16680: v_fma_f32 v66, -v66, v66, 1.0
  16688: v_fma_f32 v67, -v67, v67, 1.0
  16690: v_mul_legacy_f32_e32 v51, v40, v51
  16694: v_log_f32_e32 v64, v65
  16698: v_mul_legacy_f32_e32 v42, 0x3fc00000, v42            ; 0x3fc00000=1.5f
  166a0: v_fma_f32 v47, -s13, s13, 1.0
  166a8: v_fma_f32 v68, -v68, v68, 1.0
  166b0: v_fma_f32 v69, -v69, v69, 1.0
  166b8: v_log_f32_e32 v65, v71
  166bc: v_mul_legacy_f32_e32 v60, 0x3fc00000, v63            ; 0x3fc00000=1.5f
  166c4: v_fma_f32 v70, -v70, v70, 1.0
  166cc: s_waitcnt lgkmcnt(0)
  166d0: v_mul_legacy_f32_e32 v78, s8, v51
  166d4: v_mul_legacy_f32_e32 v46, v25, v46
  166d8: v_log_f32_e32 v71, v72
  166dc: v_mul_legacy_f32_e32 v63, 0x3fc00000, v64            ; 0x3fc00000=1.5f
  166e4: s_or_b32 s3, s1, s3
  166e8: s_xor_b32 s2, s3, -1
  166ec: v_log_f32_e32 v72, v73
  166f0: v_mul_legacy_f32_e32 v65, 0x3fc00000, v65            ; 0x3fc00000=1.5f
  166f8: v_exp_f32_e32 v42, v42
  166fc: v_mul_legacy_f32_e32 v71, 0x3fc00000, v71            ; 0x3fc00000=1.5f
  16704: v_exp_f32_e32 v65, v65
  16708: v_mul_legacy_f32_e32 v72, 0x3fc00000, v72            ; 0x3fc00000=1.5f
  16710: v_exp_f32_e32 v71, v71
  16714: v_rcp_f32_e32 v42, v42
  16718: v_rcp_f32_e32 v41, v41
  1671c: v_log_f32_e32 v64, v75
  16720: v_mul_legacy_f32_e32 v39, v39, v42
  16724: v_fma_f32 v42, -s14, s14, 1.0
  1672c: v_exp_f32_e32 v60, v60
  16730: v_fma_f32 v75, -v12, v41, 1.0
  16738: v_mul_legacy_f32_e32 v41, v15, v41
  1673c: v_mul_legacy_f32_e32 v77, 0x3da2f983, v39            ; 0x3da2f983=0.07957747f
  16744: v_exp_f32_e32 v72, v72
  16748: v_mul_legacy_f32_e32 v64, 0x3fc00000, v64            ; 0x3fc00000=1.5f
  16750: v_mul_legacy_f32_e32 v39, v58, v41
  16754: v_mul_legacy_f32_e32 v40, v16, v41
  16758: v_mul_legacy_f32_e32 v41, v59, v41
  1675c: v_rcp_f32_e32 v65, v65
  16760: v_rcp_f32_e32 v71, v71
  16764: v_log_f32_e32 v61, v61
  16768: v_mul_legacy_f32_e32 v65, v66, v65
  1676c: v_exp_f32_e32 v63, v63
  16770: v_mul_legacy_f32_e32 v66, v67, v71
  16774: v_mul_legacy_f32_e32 v67, v27, v62
  16778: v_fma_f32 v71, -v74, v74, 1.0
  16780: v_fmac_f32_e32 v77, 0x3d22f983, v65                  ; 0x3d22f983=0.03978873f
  16788: v_log_f32_e32 v73, v76
  1678c: v_mul_legacy_f32_e32 v61, 0x3fc00000, v61            ; 0x3fc00000=1.5f
  16794: v_mul_legacy_f32_e32 v76, v75, v27
  16798: v_mul_legacy_f32_e32 v79, v58, v67
  1679c: v_rcp_f32_e32 v60, v60
  167a0: v_rcp_f32_e32 v72, v72
  167a4: v_mul_legacy_f32_e32 v73, 0x3fc00000, v73            ; 0x3fc00000=1.5f
  167ac: v_exp_f32_e32 v64, v64
  167b0: v_mul_legacy_f32_e32 v47, v47, v60
  167b4: v_mul_legacy_f32_e32 v60, v16, v76
  167b8: v_rcp_f32_e32 v63, v63
  167bc: v_mul_legacy_f32_e32 v68, v68, v72
  167c0: v_mul_legacy_f32_e32 v47, 0x3da2f983, v47            ; 0x3da2f983=0.07957747f
  167c8: v_exp_f32_e32 v74, v39
  167cc: v_mul_legacy_f32_e32 v39, v16, v67
  167d0: v_mul_legacy_f32_e32 v67, v59, v67
  167d4: v_fmac_f32_e32 v47, 0x3d22f983, v66                  ; 0x3d22f983=0.03978873f
  167dc: v_exp_f32_e32 v61, v61
  167e0: v_mul_legacy_f32_e32 v42, v42, v63
  167e4: v_mul_legacy_f32_e32 v63, v58, v76
  167e8: v_mul_legacy_f32_e32 v76, v59, v76
  167ec: v_exp_f32_e32 v39, v39
  167f0: v_mul_legacy_f32_e32 v42, 0x3da2f983, v42            ; 0x3da2f983=0.07957747f
  167f8: v_exp_f32_e32 v72, v40
  167fc: v_mul_legacy_f32_e32 v40, v16, v27
  16800: v_mul_legacy_f32_e32 v16, v16, v15
  16804: v_fmac_f32_e32 v42, 0x3d22f983, v68                  ; 0x3d22f983=0.03978873f
  1680c: v_exp_f32_e32 v73, v73
  16810: v_sub_f32_e32 v39, 1.0, v39
  16814: v_rcp_f32_e32 v64, v64
  16818: v_exp_f32_e32 v16, v16
  1681c: v_rcp_f32_e32 v61, v61
  16820: v_mul_legacy_f32_e32 v64, v69, v64
  16824: v_mul_legacy_f32_e32 v69, v58, v27
  16828: v_mul_legacy_f32_e32 v58, v58, v15
  1682c: v_mul_legacy_f32_e32 v27, v59, v27
  16830: v_exp_f32_e32 v60, v60
  16834: v_mul_legacy_f32_e32 v16, v16, v39
  16838: v_mul_legacy_f32_e32 v15, v59, v15
  1683c: v_fmac_f32_e32 v77, 0x3ca2f983, v64                  ; 0x3ca2f983=0.01989437f
  16844: v_exp_f32_e32 v63, v63
  16848: v_mul_legacy_f32_e32 v61, v71, v61
  1684c: v_mul_legacy_f32_e32 v71, s9, v51
  16850: v_mul_legacy_f32_e32 v51, s10, v51
  16854: v_exp_f32_e32 v39, v79
  16858: v_sub_f32_e32 v59, 1.0, v60
  1685c: v_mul_legacy_f32_e32 v71, s6, v71
  16860: v_mul_legacy_f32_e32 v51, s6, v51
  16864: v_fmac_f32_e32 v42, 0x3ca2f983, v61                  ; 0x3ca2f983=0.01989437f
  1686c: v_rcp_f32_e32 v73, v73
  16870: v_mul_legacy_f32_e32 v59, v72, v59
  16874: v_exp_f32_e32 v76, v76
  16878: v_sub_f32_e32 v39, 1.0, v39
  1687c: v_exp_f32_e32 v58, v58
  16880: v_mul_legacy_f32_e32 v70, v70, v73
  16884: v_rcp_f32_e32 v60, v62
  16888: v_sub_f32_e32 v62, 1.0, v63
  1688c: v_fmac_f32_e32 v47, 0x3ca2f983, v70                  ; 0x3ca2f983=0.01989437f
  16894: v_exp_f32_e32 v41, v41
  16898: v_mul_legacy_f32_e32 v62, v74, v62
  1689c: v_mul_legacy_f32_e32 v74, s6, v78
  168a0: v_mul_legacy_f32_e32 v58, v58, v39
  168a4: v_exp_f32_e32 v63, v67
  168a8: v_mul_legacy_f32_e64 v16, v16, v60 clamp
  168b0: v_rcp_f32_e32 v73, v75
  168b4: v_sub_f32_e32 v75, 1.0, v76
  168b8: v_exp_f32_e32 v39, v69
  168bc: v_mul_legacy_f32_e32 v41, v41, v75
  168c0: v_sub_f32_e32 v63, 1.0, v63
  168c4: v_exp_f32_e32 v15, v15
  168c8: v_mul_legacy_f32_e64 v59, v59, v73 clamp
  168d0: v_mul_legacy_f32_e64 v41, v41, v73 clamp
  168d8: v_exp_f32_e32 v40, v40
  168dc: v_sub_f32_e64 v69, 1.0, v39 clamp
  168e4: v_exp_f32_e32 v27, v27
  168e8: v_mul_legacy_f32_e32 v15, v15, v63
  168ec: v_sub_f32_e64 v67, 1.0, v40 clamp
  168f4: v_mul_legacy_f32_e64 v15, v15, v60 clamp
  168fc: v_sub_f32_e64 v72, 1.0, v27 clamp
  16904: s_waitcnt vmcnt(0)
  16908: v_mul_legacy_f32_e32 v43, v74, v43
  1690c: v_mul_legacy_f32_e32 v44, v71, v44
  16910: v_mul_legacy_f32_e32 v45, v51, v45
  16914: v_mul_legacy_f32_e64 v51, v62, v73 clamp
  1691c: v_mul_legacy_f32_e32 v43, v43, v77
  16920: v_mul_legacy_f32_e32 v44, v44, v47
  16924: v_mul_legacy_f32_e32 v42, v45, v42
  16928: v_mul_legacy_f32_e32 v43, v43, v59
  1692c: v_mul_legacy_f32_e32 v47, v44, v51
  16930: v_mul_legacy_f32_e32 v45, v42, v41
  16934: v_mul_legacy_f32_e64 v42, v58, v60 clamp
  1693c: v_fmac_f32_e32 v43, v67, v57
  16940: v_fmac_f32_e32 v47, v69, v56
  16944: v_fmac_f32_e32 v45, v72, v55
  16948: v_fmac_f32_e32 v43, v48, v16
  1694c: v_fmac_f32_e32 v47, v49, v42
  16950: v_fmac_f32_e32 v45, v50, v15
  16954: v_mul_legacy_f32_e32 v41, v43, v38
  16958: v_mul_legacy_f32_e32 v44, v47, v37
  1695c: v_mul_legacy_f32_e32 v25, v45, v46
  16960: s_and_saveexec_b32 s2, s2
  16964: s_cbranch_execz 21                                   ; -> L_169bc
  16968: v_mul_legacy_f32_e64 v15, -v12, -v26
  16970: v_fma_f32 v16, -v15, v15, 1.0
  16978: v_fma_f32 v16, 0xbfa947ae, v16, 1.0                  ; 0xbfa947ae=-1.3225f
  16984: v_sqrt_f32_e32 v37, v16
  16988: v_cmp_le_f32_e32 vcc_lo, 0, v16
  1698c: v_fmac_f32_e32 v37, 0x3f933333, v15                  ; 0x3f933333=1.15f
  16994: v_mul_legacy_f32_e32 v15, v37, v26
  16998: v_fmac_f32_e32 v15, 0xbf933333, v12                  ; 0xbf933333=-1.15f
  169a0: v_cndmask_b32_e32 v15, 0, v15, vcc_lo
  169a4: v_cmp_lg_f32_e32 vcc_lo, 0, v15
  169a8: v_cndmask_b32_e64 v38, 0, 1.0, vcc_lo
  169b0: v_mul_legacy_f32_e32 v40, v38, v40
  169b4: v_mul_legacy_f32_e32 v39, v38, v39
  169b8: v_mul_legacy_f32_e32 v27, v38, v27
L_169bc:
  169bc: s_mov_b32 exec_lo, s2
  169c0: s_and_b32 vcc_lo, exec_lo, s0
  169c4: s_cbranch_vccnz 25                                   ; -> L_16a2c
  169c8: v_mul_legacy_f32_e64 v15, -v12, v26
  169d0: s_mov_b32 s2, 0x3f7ae148                             ; 0x3f7ae148=0.98f
  169d8: v_max_f32_e32 v15, 0x38d1b717, v15                   ; 0x38d1b717=0.0001f
  169e0: v_sub_f32_e32 v15, 1.0, v15
  169e4: v_mul_legacy_f32_e32 v16, v15, v15
  169e8: v_mul_legacy_f32_e32 v16, v16, v16
  169ec: v_mul_legacy_f32_e32 v15, v16, v15
  169f0: v_fma_f32 v43, v15, s2, 0x3ca3d70a                   ; 0x3ca3d70a=0.02f
  169fc: v_fma_f32 v15, 0xbf7ae148, v15, s2                   ; 0xbf7ae148=-0.98f
  16a08: v_mul_legacy_f32_e32 v26, v43, v53
  16a0c: v_mul_legacy_f32_e32 v37, v43, v54
  16a10: v_mul_legacy_f32_e32 v16, v43, v52
  16a14: v_fmac_f32_e32 v26, v15, v25
  16a18: v_fmac_f32_e32 v37, v15, v44
  16a1c: v_fmac_f32_e32 v16, v15, v41
  16a20: v_mov_b32_e32 v25, v26
  16a24: v_mov_b32_e32 v44, v37
  16a28: v_mov_b32_e32 v41, v16
L_16a2c:
  16a2c: s_mov_b32 exec_lo, s53
  16a30: v_fma_f32 v15, v40, v36, v41
  16a38: v_fma_f32 v16, v39, v35, v44
  16a40: v_fma_f32 v37, v27, v32, v25
  16a48: v_fmac_f32_e32 v32, v25, v31
  16a4c: v_fmac_f32_e32 v36, v41, v34
  16a50: v_fmac_f32_e32 v35, v44, v33
  16a54: v_mul_legacy_f32_e32 v25, v39, v33
  16a58: v_mul_legacy_f32_e32 v42, v27, v31
  16a5c: v_cndmask_b32_e64 v32, v32, v37, s0
  16a64: v_cndmask_b32_e64 v15, v36, v15, s0
  16a6c: v_cndmask_b32_e64 v26, v35, v16, s0
  16a74: v_mul_legacy_f32_e32 v16, v40, v34
  16a78: s_and_saveexec_b32 s0, s1
  16a7c: s_cbranch_execz 66                                   ; -> L_16b88
  16a80: s_load_dwordx4 s[8:11], s[4:5], 0x280
  16a88: s_waitcnt lgkmcnt(0)
  16a8c: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x258
  16a94: s_waitcnt lgkmcnt(0)
  16a98: v_subrev_f32_e32 v21, s3, v21
  16a9c: v_subrev_f32_e32 v19, s2, v19
  16aa0: v_fmac_f32_e32 v20, v21, v21
  16aa4: v_fmac_f32_e32 v20, v19, v19
  16aa8: v_sqrt_f32_e32 v19, v20
  16aac: v_subrev_f32_e32 v19, s74, v19
  16ab0: v_subrev_f32_e32 v19, s52, v19
  16ab4: v_mul_legacy_f32_e64 v19, v19, s54 clamp
  16abc: v_cmp_ge_f32_e32 vcc_lo, 0, v19
  16ac0: s_and_b32 vcc_lo, exec_lo, vcc_lo
  16ac4: s_cbranch_vccnz 48                                   ; -> L_16b88
  16ac8: v_cubema_f32 v19, v14, v13, v12
  16ad0: s_load_dwordx4 s[24:27], s[4:5], 0x220
  16ad8: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  16ae0: s_load_dwordx8 s[16:23], s[4:5], 0xa40
  16ae8: v_cubetc_f32 v20, v14, v13, v12
  16af0: v_rcp_f32_e64 v19, |v19|
  16af8: v_mov_b32_e32 v34, 0x3fc00000                        ; 0x3fc00000=1.5f
  16b00: v_cubesc_f32 v21, v14, v13, v12
  16b08: v_cubeid_f32 v35, v14, v13, v12
  16b10: s_mov_b32 s31, 0
  16b14: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  16b1c: s_mov_b32 s29, 0xc00000
  16b24: s_movk_i32 s28, 0x92
  16b28: v_mad_f32 v33, v21, v19, v34
  16b30: v_mac_f32_e32 v34, v20, v19
  16b34: s_waitcnt lgkmcnt(0)
  16b38: s_buffer_load_dword s2, s[24:27], 8
  16b40: image_sample_lz v[19:21], v[33:35], s[8:15], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  16b48: image_sample_lz v[33:35], v[33:35], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  16b50: s_waitcnt vmcnt(1), lgkmcnt(0)
  16b54: v_mul_legacy_f32_e32 v38, s2, v19
  16b58: v_mul_legacy_f32_e32 v20, s2, v20
  16b5c: v_mul_legacy_f32_e32 v21, s2, v21
  16b60: s_waitcnt vmcnt(0)
  16b64: v_mul_legacy_f32_e32 v42, v35, v42
  16b68: v_mul_legacy_f32_e32 v25, v34, v25
  16b6c: v_fmac_f32_e32 v38, v33, v15
  16b70: v_fmac_f32_e32 v20, v34, v26
  16b74: v_fmac_f32_e32 v21, v35, v32
  16b78: v_mul_legacy_f32_e32 v16, v33, v16
  16b7c: v_mov_b32_e32 v15, v38
  16b80: v_mov_b32_e32 v26, v20
  16b84: v_mov_b32_e32 v32, v21
L_16b88:
  16b88: s_mov_b32 exec_lo, s0
  16b8c: v_fmac_f32_e32 v32, v42, v24
  16b90: v_fmac_f32_e32 v26, v25, v23
  16b94: v_fmac_f32_e32 v15, v16, v22
  16b98: v_mov_b32_e32 v24, v32
  16b9c: v_mov_b32_e32 v23, v26
  16ba0: v_mov_b32_e32 v22, v15
L_16ba4:
  16ba4: s_load_dwordx4 s[8:11], s[72:73], 32
  16bac: s_waitcnt lgkmcnt(0)
  16bb0: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x148
  16bb8: v_readlane_b32 s0, v112, 0
  16bc0: s_and_b32 s0, s1, s0
  16bc4: s_waitcnt lgkmcnt(0)
  16bc8: v_add_f32_e64 v15, s8, -1.0
  16bd0: v_add_f32_e64 v16, s9, -1.0
  16bd8: v_add_f32_e64 v19, s10, -1.0
  16be0: v_fma_f32 v15, v15, v18, 1.0
  16be8: v_fma_f32 v16, v16, v18, 1.0
  16bf0: v_fma_f32 v19, v19, v18, 1.0
  16bf8: v_mul_legacy_f32_e32 v18, v15, v22
  16bfc: v_mul_legacy_f32_e32 v47, v16, v23
  16c00: v_mul_legacy_f32_e32 v15, v19, v24
  16c04: s_and_saveexec_b32 s28, s0
  16c08: s_cbranch_execz 0x196                                ; -> L_17264
  16c0c: v_sub_f32_e64 v22, 0x461c4000, s50                   ; 0x461c4000=10000f
  16c18: v_sub_f32_e64 v21, 0x461c4000, s48                   ; 0x461c4000=10000f
  16c24: v_sub_f32_e64 v34, 0x461c4000, s49                   ; 0x461c4000=10000f
  16c30: s_mov_b32 s29, exec_lo
  16c34: v_add_f32_e32 v19, s74, v22
  16c38: v_mul_legacy_f32_e32 v19, v19, v19
  16c3c: v_cmpx_lt_f32_e32 0x80000000, v12                    ; 0x80000000=-0f
  16c44: s_cbranch_execz 89                                   ; -> L_16dac
  16c48: s_load_dwordx4 s[24:27], s[4:5], 0x2e0
  16c50: s_load_dwordx8 s[8:15], s[4:5], 0x520
  16c58: s_load_dwordx4 s[16:19], s[4:5], 0x220
  16c60: s_load_dwordx4 s[20:23], s[4:5], 0x280
  16c68: v_rcp_f32_e32 v23, v12
  16c6c: v_max_f32_e32 v22, 0, v22
  16c70: s_movk_i32 s0, 0x92
  16c74: s_mov_b32 s1, 0xc00000
  16c7c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  16c84: s_mov_b32 s3, 0
  16c88: v_mul_legacy_f32_e32 v27, v22, v23
  16c8c: v_fma_f32 v23, v27, v14, v21
  16c94: s_waitcnt lgkmcnt(0)
  16c98: s_buffer_load_dwordx2 s[6:7], s[24:27], 0x6ec
  16ca0: s_buffer_load_dwordx2 s[24:25], s[24:27], 0x6e0
  16ca8: v_fma_f32 v22, v27, v13, v34
  16cb0: s_waitcnt lgkmcnt(0)
  16cb4: v_mov_b32_e32 v24, s7
  16cb8: v_fma_f32 v23, s24, v23, s6
  16cc0: s_buffer_load_dwordx2 s[6:7], s[20:23], 0x258
  16cc8: v_fmac_f32_e32 v24, s25, v22
  16ccc: image_sample_lz v[22:24], v[23:24], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  16cd4: s_waitcnt lgkmcnt(0)
  16cd8: v_subrev_f32_e32 v20, s7, v34
  16cdc: v_subrev_f32_e32 v21, s6, v21
  16ce0: s_buffer_load_dword s6, s[16:19], 8
  16ce8: v_fmac_f32_e32 v19, v20, v20
  16cec: v_fmac_f32_e32 v19, v21, v21
  16cf0: v_sqrt_f32_e32 v19, v19
  16cf4: v_subrev_f32_e32 v19, s74, v19
  16cf8: v_subrev_f32_e32 v19, s52, v19
  16cfc: v_mul_legacy_f32_e64 v19, v19, s54 clamp
  16d04: v_cmp_ge_f32_e32 vcc_lo, 0, v19
  16d08: s_and_b32 vcc_lo, exec_lo, vcc_lo
  16d0c: s_waitcnt vmcnt(0), lgkmcnt(0)
  16d10: v_mul_legacy_f32_e32 v19, s6, v22
  16d14: v_mul_legacy_f32_e32 v37, s6, v23
  16d18: v_mul_legacy_f32_e32 v21, s6, v24
  16d1c: s_cbranch_vccnz 35                                   ; -> L_16dac
  16d20: v_cubema_f32 v22, v14, v13, -v12
  16d28: s_load_dwordx8 s[8:15], s[4:5], 0x8e0
  16d30: s_load_dwordx8 s[40:47], s[4:5], 0xa40
  16d38: v_cubetc_f32 v23, v14, v13, -v12
  16d40: v_mov_b32_e32 v26, 0x3fc00000                        ; 0x3fc00000=1.5f
  16d48: v_rcp_f32_e64 v33, |v22|
  16d50: v_cubesc_f32 v24, v14, v13, -v12
  16d58: v_cubeid_f32 v27, v14, v13, -v12
  16d60: v_mad_f32 v25, v24, v33, v26
  16d68: v_mac_f32_e32 v26, v23, v33
  16d6c: s_waitcnt lgkmcnt(0)
  16d70: image_sample_lz v[22:24], v[25:27], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  16d78: image_sample_lz v[25:27], v[25:27], s[40:47], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  16d80: s_waitcnt vmcnt(1)
  16d84: v_mul_legacy_f32_e32 v14, s6, v22
  16d88: v_mul_legacy_f32_e32 v23, s6, v23
  16d8c: v_mul_legacy_f32_e32 v22, s6, v24
  16d90: s_waitcnt vmcnt(0)
  16d94: v_fmac_f32_e32 v14, v25, v19
  16d98: v_fmac_f32_e32 v23, v26, v37
  16d9c: v_fmac_f32_e32 v22, v27, v21
  16da0: v_mov_b32_e32 v19, v14
  16da4: v_mov_b32_e32 v37, v23
  16da8: v_mov_b32_e32 v21, v22
L_16dac:
  16dac: s_andn2_b32 exec_lo, s29, exec_lo
  16db0: s_cbranch_execz 0x119                                ; -> L_17218
  16db4: s_load_dwordx4 s[0:3], s[4:5], 0x280
  16dbc: s_waitcnt lgkmcnt(0)
  16dc0: s_buffer_load_dwordx2 s[0:1], s[0:3], 0x258
  16dc8: s_waitcnt lgkmcnt(0)
  16dcc: v_subrev_f32_e32 v26, s1, v34
  16dd0: v_subrev_f32_e32 v22, s0, v21
  16dd4: v_fmac_f32_e32 v19, v26, v26
  16dd8: v_fmac_f32_e32 v19, v22, v22
  16ddc: v_mov_b32_e32 v22, 0
  16de0: v_sqrt_f32_e32 v19, v19
  16de4: v_mov_b32_e32 v23, v22
  16de8: v_mov_b32_e32 v24, v22
  16dec: v_subrev_f32_e32 v19, s74, v19
  16df0: v_subrev_f32_e32 v19, s52, v19
  16df4: v_mul_legacy_f32_e64 v19, v19, s54 clamp
  16dfc: v_cmp_lt_f32_e32 vcc_lo, 0, v19
  16e00: v_cndmask_b32_e64 v19, 1.0, 0, vcc_lo
  16e08: v_cmp_ge_f32_e32 vcc_lo, 0, v19
  16e0c: s_and_b32 vcc_lo, exec_lo, vcc_lo
  16e10: s_cbranch_vccnz 0xb0                                 ; -> L_170d4
  16e14: s_load_dwordx4 s[0:3], s[4:5], 0xbc0
  16e1c: v_mov_b32_e32 v25, 0
  16e20: v_mov_b32_e32 v38, v25
  16e24: v_mov_b32_e32 v24, v25
  16e28: s_waitcnt lgkmcnt(0)
  16e2c: s_buffer_load_dwordx2 s[6:7], s[0:3], 0xadc
  16e34: s_waitcnt lgkmcnt(0)
  16e38: v_cvt_f32_u32_e32 v22, s6
  16e3c: v_rcp_iflag_f32_e32 v26, v22
  16e40: v_fma_f32 v26, v26, 0.5, 1.0
  16e48: v_mul_legacy_f32_e32 v26, s7, v26
  16e4c: v_cmp_gt_f32_e32 vcc_lo, 0x461c4000, v26             ; 0x461c4000=10000f
  16e54: s_and_b32 vcc_lo, exec_lo, vcc_lo
  16e58: s_cbranch_vccnz 0x9b                                 ; -> L_170c8
  16e5c: v_rcp_f32_e32 v23, v22
  16e60: s_sub_i32 s0, 0, s6
  16e64: v_rcp_f32_e32 v24, s7
  16e68: v_mul_legacy_f32_e32 v23, 0x4f7ffffe, v23
  16e70: v_fma_f32 v21, v21, v24, 1.0
  16e78: v_cvt_u32_f32_e32 v23, v23
  16e7c: v_fma_f32 v20, v34, v24, 1.0
  16e84: v_fma_f32 v26, v22, v21, -0.5
  16e8c: v_readfirstlane_b32 s7, v23
  16e90: v_fma_f32 v27, v22, v20, -0.5
  16e98: v_sub_f32_e64 v22, v14, v13 div:2
  16ea0: v_cvt_i32_f32_e32 v21, v26
  16ea4: s_mul_i32 s0, s0, s7
  16ea8: v_cvt_i32_f32_e32 v20, v27
  16eac: s_mul_hi_u32 s8, s7, s0
  16eb0: s_load_dwordx4 s[0:3], s[4:5], 0xbc0
  16eb8: v_readfirstlane_b32 s9, v21
  16ebc: s_add_i32 s7, s7, s8
  16ec0: v_add_f32_e64 v21, v13, v14 div:2
  16ec8: v_fract_f32_e32 v26, v26
  16ecc: v_fract_f32_e32 v27, v27
  16ed0: s_mul_hi_u32 s8, s9, s7
  16ed4: s_mul_i32 s8, s8, s6
  16ed8: v_sub_f32_e32 v38, 1.0, v26
  16edc: s_sub_i32 s10, s9, s8
  16ee0: v_readfirstlane_b32 s8, v20
  16ee4: s_sub_i32 s11, s10, s6
  16ee8: s_cmp_le_u32 s6, s10
  16eec: v_add_f32_e64 v20, |v14|, -v12
  16ef4: s_cselect_b32 s10, s11, s10
  16ef8: s_mul_hi_u32 s12, s8, s7
  16efc: s_sub_i32 s11, s10, s6
  16f00: s_cmp_le_u32 s6, s10
  16f04: s_mul_i32 s12, s12, s6
  16f08: s_cselect_b32 s16, s11, s10
  16f0c: s_sub_i32 s10, s8, s12
  16f10: s_waitcnt lgkmcnt(0)
  16f14: s_buffer_load_dword s0, s[0:3], 0xb10
  16f1c: s_sub_i32 s11, s10, s6
  16f20: s_cmp_le_u32 s6, s10
  16f24: v_add_f32_e64 v20, v20, |v13|
  16f2c: s_cselect_b32 s1, s11, s10
  16f30: v_cvt_f32_i32_e32 v34, s16
  16f34: s_sub_i32 s2, s1, s6
  16f38: s_cmp_le_u32 s6, s1
  16f3c: v_rcp_f32_e32 v20, v20
  16f40: s_cselect_b32 s17, s2, s1
  16f44: s_add_i32 s9, s9, 1
  16f48: s_mul_hi_u32 s1, s9, s7
  16f4c: s_mul_i32 s1, s1, s6
  16f50: s_sub_i32 s1, s9, s1
  16f54: s_sub_i32 s2, s1, s6
  16f58: s_cmp_le_u32 s6, s1
  16f5c: v_fma_f32 v22, v22, v20, 0.5
  16f64: s_cselect_b32 s1, s2, s1
  16f68: s_waitcnt lgkmcnt(0)
  16f6c: v_cvt_f32_u32_e32 v37, s0
  16f70: s_sub_i32 s2, s1, s6
  16f74: v_fma_f32 v20, v21, v20, 0.5
  16f7c: s_cmp_le_u32 s6, s1
  16f80: s_mul_i32 s20, s0, s6
  16f84: s_cselect_b32 s18, s2, s1
  16f88: s_add_i32 s19, s8, 1
  16f8c: s_load_dwordx4 s[0:3], s[4:5], 0x220
  16f94: s_mul_hi_u32 s7, s19, s7
  16f98: s_load_dwordx8 s[8:15], s[4:5], 0x880
  16fa0: v_mul_legacy_f32_e32 v35, v20, v37
  16fa4: v_mul_legacy_f32_e32 v21, v22, v37
  16fa8: v_add_f32_e32 v24, -0.5, v37
  16fac: v_cvt_f32_u32_e32 v22, s20
  16fb0: s_mul_i32 s7, s7, s6
  16fb4: v_cvt_f32_i32_e32 v20, s17
  16fb8: s_sub_i32 s7, s19, s7
  16fbc: v_med3_f32 v31, v21, 0.5, v24
  16fc4: v_med3_f32 v35, v35, 0.5, v24
  16fcc: v_rcp_iflag_f32_e32 v32, v22
  16fd0: s_sub_i32 s16, s7, s6
  16fd4: s_cmp_le_u32 s6, s7
  16fd8: v_fma_f32 v23, v37, v20, v31
  16fe0: s_cselect_b32 s7, s16, s7
  16fe4: v_fma_f32 v21, v37, v34, v35
  16fec: v_cvt_f32_i32_e32 v22, s18
  16ff0: s_sub_i32 s16, s7, s6
  16ff4: s_cmp_le_u32 s6, s7
  16ff8: s_mov_b32 s19, 0
  16ffc: s_cselect_b32 s6, s16, s7
  17000: v_fmac_f32_e32 v35, v37, v22
  17004: v_cvt_f32_i32_e32 v34, s6
  17008: v_mul_legacy_f32_e32 v33, v21, v32
  1700c: v_mul_legacy_f32_e32 v36, v23, v32
  17010: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  17018: s_mov_b32 s17, 0xc00000
  17020: s_movk_i32 s16, 0x92
  17024: v_fmac_f32_e32 v31, v37, v34
  17028: v_mul_legacy_f32_e32 v35, v35, v32
  1702c: s_waitcnt lgkmcnt(0)
  17030: image_sample_lz v[20:22], [v33,v36], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  1703c: v_sub_f32_e32 v37, 1.0, v27
  17040: s_buffer_load_dword s0, s[0:3], 8
  17048: v_mul_legacy_f32_e32 v34, v31, v32
  1704c: image_sample_lz v[23:25], v[35:36], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  17054: v_mul_legacy_f32_e32 v39, v37, v38
  17058: v_mul_legacy_f32_e32 v43, v37, v26
  1705c: image_sample_lz v[31:33], v[33:34], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  17064: image_sample_lz v[34:36], [v35,v34], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  17070: v_mul_legacy_f32_e32 v38, v38, v27
  17074: s_waitcnt vmcnt(3)
  17078: v_mul_legacy_f32_e32 v22, v22, v39
  1707c: v_mul_legacy_f32_e32 v21, v21, v39
  17080: v_mul_legacy_f32_e32 v20, v20, v39
  17084: s_waitcnt vmcnt(2)
  17088: v_fmac_f32_e32 v22, v25, v43
  1708c: v_fmac_f32_e32 v21, v24, v43
  17090: v_fmac_f32_e32 v20, v23, v43
  17094: v_mul_legacy_f32_e32 v23, v27, v26
  17098: s_waitcnt vmcnt(1)
  1709c: v_fmac_f32_e32 v22, v33, v38
  170a0: v_fmac_f32_e32 v21, v32, v38
  170a4: v_fmac_f32_e32 v20, v31, v38
  170a8: s_waitcnt vmcnt(0)
  170ac: v_fmac_f32_e32 v22, v36, v23
  170b0: v_fmac_f32_e32 v21, v35, v23
  170b4: v_fmac_f32_e32 v20, v34, v23
  170b8: s_waitcnt lgkmcnt(0)
  170bc: v_mul_legacy_f32_e32 v25, s0, v22
  170c0: v_mul_legacy_f32_e32 v38, s0, v21
  170c4: v_mul_legacy_f32_e32 v24, s0, v20
L_170c8:
  170c8: v_mul_legacy_f32_e32 v24, v24, v19
  170cc: v_mul_legacy_f32_e32 v23, v38, v19
  170d0: v_mul_legacy_f32_e32 v22, v25, v19
L_170d4:
  170d4: v_cmp_eq_f32_e32 vcc_lo, 0, v24
  170d8: s_mov_b32 null, 0
  170dc: v_cmp_eq_f32_e64 s0, 0, v23
  170e4: v_cmp_eq_f32_e64 s1, 0, v22
  170ec: s_mov_b32 s6, exec_lo
  170f0: s_and_b32 s0, vcc_lo, s0
  170f4: s_and_b32 s0, s0, s1
  170f8: v_cndmask_b32_e64 v19, v19, 0, s0
  17100: v_cmpx_gt_f32_e32 1.0, v19
  17104: s_cbranch_execz 39                                   ; -> L_171a4
  17108: s_load_dwordx4 s[0:3], s[4:5], 0x220
  17110: s_load_dwordx8 s[8:15], s[4:5], 0xb40
  17118: v_cubema_f32 v20, v14, v13, -v12
  17120: v_cubetc_f32 v21, v14, v13, -v12
  17128: v_mov_b32_e32 v32, 0x3fc00000                        ; 0x3fc00000=1.5f
  17130: v_cubesc_f32 v26, v14, v13, -v12
  17138: v_cubeid_f32 v33, v14, v13, -v12
  17140: v_rcp_f32_e64 v27, |v20|
  17148: s_mov_b32 s19, 0
  1714c: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  17154: s_mov_b32 s17, 0xc00000
  1715c: s_movk_i32 s16, 0x92
  17160: v_sub_f32_e32 v20, 1.0, v19
  17164: v_mad_f32 v31, v26, v27, v32
  1716c: v_mac_f32_e32 v32, v21, v27
  17170: s_waitcnt lgkmcnt(0)
  17174: s_buffer_load_dword s0, s[0:3], 8
  1717c: image_sample_lz v[25:27], v[31:33], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  17184: s_waitcnt vmcnt(0)
  17188: v_mul_legacy_f32_e32 v14, v25, v20
  1718c: v_mul_legacy_f32_e32 v26, v26, v20
  17190: v_mul_legacy_f32_e32 v13, v27, v20
  17194: s_waitcnt lgkmcnt(0)
  17198: v_fmac_f32_e32 v24, s0, v14
  1719c: v_fmac_f32_e32 v23, s0, v26
  171a0: v_fmac_f32_e32 v22, s0, v13
L_171a4:
  171a4: s_mov_b32 exec_lo, s6
  171a8: s_load_dwordx4 s[0:3], s[4:5], 0x280
  171b0: v_sub_f32_e64 v13, 1.0, s55
  171b8: s_waitcnt lgkmcnt(0)
  171bc: s_buffer_load_dword s6, s[0:3], 0x720
  171c4: s_buffer_load_dword s0, s[0:3], 0x728
  171cc: s_waitcnt lgkmcnt(0)
  171d0: v_rcp_f32_e32 v14, s6
  171d4: v_and_b32_e32 v19, 0x7fffffff, v14
  171dc: v_cmp_class_f32_e64 vcc_lo, v14, 0x204
  171e8: v_cndmask_b32_e32 v14, v14, v19, vcc_lo
  171ec: v_mul_legacy_f32_e64 v14, 0x46875104, v14 clamp      ; 0x46875104=17320.51f
  171f8: v_fma_f32 v13, v14, v13, s55
  17200: v_mul_legacy_f32_e32 v14, v13, v24
  17204: v_mul_legacy_f32_e32 v19, s0, v14
  17208: v_mul_legacy_f32_e32 v14, v13, v23
  1720c: v_mul_legacy_f32_e32 v13, v13, v22
  17210: v_mul_legacy_f32_e32 v37, s0, v14
  17214: v_mul_legacy_f32_e32 v21, s0, v13
L_17218:
  17218: s_mov_b32 exec_lo, s29
  1721c: v_med3_f32 v12, -v12, 0x38d1b717, 1.0                ; 0x38d1b717=0.0001f
  17228: s_mov_b32 s0, 0x3f7ae148                             ; 0x3f7ae148=0.98f
  17230: v_sub_f32_e32 v14, v37, v47
  17234: v_sub_f32_e32 v22, v21, v15
  17238: v_sub_f32_e32 v12, 1.0, v12
  1723c: v_mul_legacy_f32_e32 v13, v12, v12
  17240: v_mul_legacy_f32_e32 v13, v13, v13
  17244: v_mul_legacy_f32_e32 v12, v13, v12
  17248: v_sub_f32_e32 v13, v19, v18
  1724c: v_fma_f32 v12, v12, s0, 0x3ca3d70a                   ; 0x3ca3d70a=0.02f
  17258: v_fmac_f32_e32 v18, v12, v13
  1725c: v_fmac_f32_e32 v47, v12, v14
  17260: v_fmac_f32_e32 v15, v12, v22
L_17264:
  17264: s_mov_b32 exec_lo, s28
  17268: v_mul_legacy_f32_e32 v12, v17, v30
  1726c: v_mul_legacy_f32_e32 v13, v17, v29
  17270: v_mul_legacy_f32_e32 v14, v17, v28
  17274: v_mul_legacy_f32_e32 v23, v12, v18
  17278: v_mul_legacy_f32_e32 v24, v13, v47
  1727c: v_mul_legacy_f32_e32 v22, v14, v15
L_17280:
  17280: s_mov_b32 exec_lo, s92
  17284: s_and_b32 exec_lo, exec_lo, s88
  17288: s_load_dwordx4 s[8:11], s[4:5], 0x220
  17290: s_load_dwordx4 s[0:3], s[72:73], 0x220
  17298: v_lshl_add_u32 v0, v0, 2, v1
  172a0: v_lshlrev_b32_e32 v15, 2, v0
  172a4: v_lshl_add_u32 v15, v0, 3, v15
  172ac: v_lshlrev_b32_e32 v0, 2, v0
  172b0: s_waitcnt lgkmcnt(0)
  172b4: s_buffer_load_dword s6, s[8:11], 12
  172bc: s_buffer_load_dword s0, s[0:3], 0x138
  172c4: s_waitcnt lgkmcnt(0)
  172c8: v_mul_legacy_f32_e32 v13, s6, v24
  172cc: v_mul_legacy_f32_e32 v12, s6, v23
  172d0: v_mul_legacy_f32_e32 v14, s6, v22
  172d4: s_cmp_eq_u32 s0, 0
  172d8: v_mul_legacy_f32_e32 v1, 0x3f372474, v13             ; 0x3f372474=0.7154f
  172e0: ds_write2_b32 v15, v12, v13 offset0:32 offset1:33
  172e8: v_fmac_f32_e32 v1, 0x3e59999a, v12                   ; 0x3e59999a=0.2125f
  172f0: v_fmac_f32_e32 v1, 0x3d93a92a, v14                   ; 0x3d93a92a=0.0721f
  172f8: ds_write_b32 v15, v14 offset:136
  17300: ds_write_b32 v0, v1
  17308: s_waitcnt lgkmcnt(0)
  1730c: s_cbranch_scc1 46                                    ; -> L_173c8
  17310: s_load_dwordx4 s[0:3], s[4:5], 0x280
  17318: v_med3_f32 v15, v13, 0, 0x477f8000                   ; 0x477f8000=65408f
  17324: v_med3_f32 v1, v12, 0, 0x477f8000                    ; 0x477f8000=65408f
  17330: v_med3_f32 v13, v14, 0, 0x477f8000                   ; 0x477f8000=65408f
  1733c: s_load_dwordx8 s[8:15], s[72:73], 0x1c0
  17344: v_max3_f32 v12, 0x37800000, v1, v15                  ; 0x37800000=1.525879e-05f
  17350: v_max_f32_e32 v12, v12, v13
  17354: v_add_nc_u32_e32 v12, 0x7804000, v12
  1735c: s_waitcnt lgkmcnt(0)
  17360: s_buffer_load_dword s0, s[0:3], 0x588
  17368: v_and_b32_e32 v12, 0x7f800000, v12
  17370: v_add_f32_e32 v0, v12, v15
  17374: v_add_f32_e32 v1, v12, v1
  17378: v_add_f32_e32 v13, v12, v13
  1737c: v_lshl_add_u32 v12, v12, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  17388: v_lshlrev_b32_e32 v15, 9, v0
  1738c: v_and_b32_e32 v1, 0x1ff, v1
  17394: v_lshl_or_b32 v12, v13, 18, v12
  1739c: v_or3_b32 v12, v12, v15, v1
  173a4: s_waitcnt lgkmcnt(0)
  173a8: s_mul_i32 s1, s0, s90
  173ac: s_mul_i32 s0, s0, s91
  173b0: v_add_nc_u32_e32 v1, s1, v5
  173b4: v_add_nc_u32_e32 v0, s0, v4
  173b8: v_mov_b32_e32 v14, v12
  173bc: v_mov_b32_e32 v13, v12
  173c0: v_mov_b32_e32 v15, v12
  173c4: s_branch 14                                          ; -> L_17400
L_173c8:
  173c8: s_load_dwordx4 s[0:3], s[4:5], 0x280
  173d0: s_load_dwordx8 s[8:15], s[72:73], 0x1a0
  173d8: v_mov_b32_e32 v15, 0
  173dc: s_waitcnt lgkmcnt(0)
  173e0: s_buffer_load_dword s0, s[0:3], 0x588
  173e8: s_waitcnt lgkmcnt(0)
  173ec: s_mul_i32 s1, s0, s91
  173f0: s_mul_i32 s0, s0, s90
  173f4: v_add_nc_u32_e32 v0, s1, v4
  173f8: v_add_nc_u32_e32 v1, s0, v5
  173fc: s_nop 0
L_17400:
  17400: image_store v[12:15], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  17408: v_cmpx_eq_u32_e32 -1, v11
  1740c: s_cbranch_execz 32                                   ; -> L_17490
  17410: s_load_dwordx8 s[0:7], s[4:5], 0x760
  17418: v_mov_b32_e32 v0, 0
  1741c: v_cmp_ne_u32_e32 vcc_lo, s89, v10
  17420: s_waitcnt lgkmcnt(0)
  17424: image_load v14, v0, s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  1742c: s_waitcnt vmcnt(0)
  17430: v_mul_legacy_f32_e32 v1, v14, v9
  17434: v_mul_legacy_f32_e32 v4, v14, v8
  17438: v_mul_legacy_f32_e32 v0, v14, v7
  1743c: v_cndmask_b32_e64 v7, 0, 1, vcc_lo
  17444: v_mul_legacy_f32_e32 v1, 0x3f372474, v1              ; 0x3f372474=0.7154f
  1744c: v_fmac_f32_e32 v1, 0x3e59999a, v4                    ; 0x3e59999a=0.2125f
  17454: v_bfe_u32 v4, v6, 7, 1
  1745c: v_fmac_f32_e32 v1, 0x3d93a92a, v0                    ; 0x3d93a92a=0.0721f
  17464: v_cmp_lt_f32_e32 vcc_lo, 0x3e800000, v1              ; 0x3e800000=0.25f
  1746c: v_add_co_ci_u32_e32 v0, vcc_lo, v7, v4, vcc_lo
  17470: v_cmpx_ne_u32_e32 0, v0
  17474: s_cbranch_execz 6                                    ; -> L_17490
  17478: s_load_dwordx4 s[0:3], s[72:73], 0x180
  17480: v_mov_b32_e32 v1, s51
  17484: s_waitcnt lgkmcnt(0)
  17488: buffer_atomic_add v0, v1, s[0:3], 0 idxen
L_17490:
  17490: s_endpgm
  17494: s_endpgm

; === EMBEDDED CONSTANT POOL (32 bytes / 8 dwords) ===
;   +0000: 0x00000000 0x00000001 0x00000000 0x00000001  | f32:          0 1.4013e-45          0 1.4013e-45
;   +0010: 0x00000000 0x00000000 0x00000001 0x00000001  | f32:          0          0 1.4013e-45 1.4013e-45
