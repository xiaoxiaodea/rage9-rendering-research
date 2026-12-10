; ============================================================================
; SHADER: indirect_diffuse_lighting:CS_FinalGather_1_1_1_1_a1d0fa7d_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x3c74 (15116B, header) | INSNS: 2808 | BAD: 0 | CONST_POOL: 32B
; ----------------------------------------------------------------------------
; USED RESOURCES (44 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=17 sgpr=s0  tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   sampler root=immediate_sampler slot=12 sgpr=s0  tbl_off=0x000 (  0) reg= 15 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x060 ( 96) reg=217 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg= 92 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e0 (224) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x108 (264) reg=152 stride=56 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x118 (280) reg=149 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x170 (368) reg=151 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x180 (384) reg= 37 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x198 (408) reg= 95 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=153 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1c0 (448) reg=146 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d0 (464) reg=213 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x230 (560) reg=208 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x270 (624) reg=210 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x278 (632) reg=147 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2b0 (688) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2e0 (736) reg=286 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg= 60 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f8 (760) reg=211 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x320 (800) reg= 43 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x358 (856) reg=154 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x388 (904) reg=212 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x3d8 (984) reg= 11 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=389 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=391 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=387 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=397 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=378 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=370 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=246 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=376 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=375 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 38 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 40 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg= 36 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg= 32 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg= 34 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg=  3 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=325 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=353 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=360 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=346 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=387 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=397 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=378 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=370 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=391 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=389 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s96, s5
  0008: s_mov_b32 s97, 0
  000c: s_load_dwordx4 s[0:3], s[96:97], 32
  0014: s_load_dwordx4 s[24:27], s[96:97], 96
  001c: s_load_dwordx4 s[48:51], s[96:97], 0x240
  0024: s_waitcnt lgkmcnt(0)
  0028: s_buffer_load_dwordx4 s[72:75], s[24:27], 68
  0030: s_buffer_load_dwordx2 s[98:99], s[48:51], 0x1f4
  0038: s_waitcnt lgkmcnt(0)
  003c: v_cvt_u32_f32_e32 v2, s72
  0040: v_cvt_u32_f32_e32 v3, s73
  0044: s_cmp_lg_u32 s99, 0
  0048: s_cselect_b32 s5, 2, 6
  004c: v_readfirstlane_b32 s9, v2
  0050: v_readfirstlane_b32 s7, v3
  0054: s_cselect_b32 s8, 2, 3
  0058: s_lshr_b32 s8, s6, s8
  005c: s_add_i32 s9, s9, 15
  0060: s_add_i32 s7, s7, 15
  0064: s_lshr_b32 s9, s9, 4
  0068: s_lshr_b32 s7, s7, 4
  006c: s_mul_i32 s7, s7, s9
  0070: s_add_i32 s7, s7, s8
  0074: v_mov_b32_e32 v2, s7
  0078: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  0080: v_nop
  0084: s_lshl_b32 s0, s6, 3
  0088: s_and_b32 s1, s5, s6
  008c: s_and_b32 s0, s0, 8
  0090: v_lshl_add_u32 v1, s1, 1, v1
  0098: v_add_nc_u32_e32 v27, s0, v0
  009c: s_waitcnt vmcnt(0)
  00a0: v_readfirstlane_b32 s104, v2
  00a4: s_lshr_b32 s0, s104, 16
  00a8: s_cmp_eq_u32 s99, 0
  00ac: s_cbranch_scc1 6                                     ; -> L_00c8
  00b0: v_add_nc_u32_e32 v0, s104, v27
  00b4: v_lshlrev_b32_e32 v1, 1, v1
  00b8: v_and_b32_e32 v0, 1, v0
  00bc: v_add3_u32 v1, s0, v1, v0
  00c4: s_branch 2                                           ; -> L_00d0
L_00c8:
  00c8: v_add_nc_u32_e32 v1, s0, v1
  00cc: s_nop 0
L_00d0:
  00d0: s_buffer_load_dwordx4 s[60:63], s[48:51], 16
  00d8: s_and_b32 s0, s104, 0xffff
  00e0: v_cvt_f32_u32_e32 v4, v1
  00e4: v_add_nc_u32_e32 v0, s0, v27
  00e8: s_mov_b32 s5, 0
  00ec: v_cvt_f32_u32_e32 v2, v0
  00f0: s_waitcnt lgkmcnt(0)
  00f4: v_add_f32_e64 v3, s60, -1.0
  00fc: v_cmp_lt_f32_e32 vcc_lo, v3, v2
  0100: v_add_f32_e64 v3, s61, -1.0
  0108: v_cmp_lt_f32_e64 s0, v3, v4
  0110: s_or_b32 s0, vcc_lo, s0
  0114: s_xor_b32 s0, s0, -1
  0118: s_and_saveexec_b32 s0, s0
  011c: s_cbranch_execz 0xe79                                ; -> L_3b04
  0120: s_load_dwordx8 s[16:23], s[4:5], 0xac0
  0128: s_mov_b32 s0, exec_lo
  012c: s_waitcnt lgkmcnt(0)
  0130: image_load v3, v[0:1], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0138: s_waitcnt vmcnt(0)
  013c: v_cmpx_eq_f32_e32 0, v3
  0140: s_cbranch_execz 25                                   ; -> L_01a8
  0144: s_buffer_load_dword s1, s[48:51], 44
  014c: s_waitcnt lgkmcnt(0)
  0150: s_cmp_eq_u32 s1, 0
  0154: s_cbranch_scc1 10                                    ; -> L_0180
  0158: s_load_dwordx8 s[8:15], s[96:97], 0x1e0
  0160: v_mov_b32_e32 v2, 0
  0164: v_mov_b32_e32 v3, 0
  0168: v_mov_b32_e32 v4, 0
  016c: v_mov_b32_e32 v5, 0
  0170: s_waitcnt lgkmcnt(0)
  0174: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  017c: s_branch 10                                          ; -> L_01a8
L_0180:
  0180: s_load_dwordx8 s[8:15], s[96:97], 0x1c0
  0188: v_mov_b32_e32 v2, 0
  018c: v_mov_b32_e32 v3, 0
  0190: v_mov_b32_e32 v4, 0
  0194: v_mov_b32_e32 v5, 0
  0198: s_waitcnt lgkmcnt(0)
  019c: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01a4: s_nop 0
L_01a8:
  01a8: s_andn2_b32 exec_lo, s0, exec_lo
  01ac: s_cbranch_execz 0xe55                                ; -> L_3b04
  01b0: s_load_dwordx4 s[52:55], s[4:5], 0xf60
  01b8: v_add_f32_e32 v3, 0.5, v2
  01bc: v_add_f32_e32 v4, 0.5, v4
  01c0: v_mov_b32_e32 v6, 0
  01c4: v_mul_f32_e64 v2, v3, s62 clamp
  01cc: v_mul_f32_e64 v5, v4, s63 clamp
  01d4: s_waitcnt lgkmcnt(0)
  01d8: s_buffer_load_dwordx2 s[0:1], s[52:55], 0x9d8
  01e0: s_waitcnt lgkmcnt(0)
  01e4: s_cmp_eq_u32 s0, 0
  01e8: s_cselect_b32 s0, exec_lo, 0
  01ec: s_cmp_eq_u32 s1, 0
  01f0: s_cselect_b32 s1, exec_lo, 0
  01f4: s_or_b32 s0, s1, s0
  01f8: s_and_b32 vcc_lo, exec_lo, s0
  01fc: s_cbranch_vccnz 11                                   ; -> L_022c
  0200: s_load_dwordx8 s[8:15], s[4:5], 0x700
  0208: v_lshrrev_b32_e32 v6, 4, v0
  020c: v_lshrrev_b32_e32 v7, 4, v1
  0210: s_waitcnt lgkmcnt(0)
  0214: image_load v6, v[6:7], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  021c: s_waitcnt vmcnt(0)
  0220: v_cmp_ne_u32_e32 vcc_lo, 0, v6
  0224: v_cndmask_b32_e64 v6, 0, 1, vcc_lo
L_022c:
  022c: s_mov_b32 s60, exec_lo
  0230: v_cmpx_eq_u32_e32 0, v6
  0234: s_cbranch_execz 0xe20                                ; -> L_3ab8
  0238: v_mul_f32_e32 v20, s73, v5
  023c: v_mul_f32_e32 v24, s72, v2
  0240: s_buffer_load_dwordx8 s[8:15], s[24:27], 8
  0248: s_buffer_load_dwordx4 s[56:59], s[24:27], 40
  0250: s_buffer_load_dword s0, s[48:51], 0x144
  0258: v_cvt_u32_f32_e32 v18, v20
  025c: v_cvt_u32_f32_e32 v17, v24
  0260: v_add_f32_e64 v71, s75, s75
  0268: v_add_f32_e64 v70, s74, s74
  0270: v_cvt_f32_u32_e32 v15, v18
  0274: v_cvt_f32_u32_e32 v16, v17
  0278: v_add_f32_e32 v2, 0.5, v15
  027c: v_add_f32_e32 v5, 0.5, v16
  0280: v_fma_f32 v2, -v71, v2, 1.0
  0288: v_fma_f32 v5, v70, v5, -1.0
  0290: s_waitcnt lgkmcnt(0)
  0294: s_and_b32 s0, s0, 1
  0298: v_fma_f32 v7, s11, v2, s12
  02a0: v_fma_f32 v8, s14, v2, s15
  02a8: v_fma_f32 v12, v2, s57, s58
  02b0: s_cmp_eq_u32 s0, 0
  02b4: v_fmac_f32_e32 v7, s10, v5
  02b8: v_fmac_f32_e32 v8, s13, v5
  02bc: v_fmac_f32_e32 v12, s56, v5
  02c0: s_cselect_b32 s63, exec_lo, 0
  02c4: s_and_b32 vcc_lo, exec_lo, s63
  02c8: s_cbranch_vccz 3                                     ; -> L_02d8
  02cc: image_load v19, v[17:18], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  02d4: s_branch 8                                           ; -> L_02f8
L_02d8:
  02d8: s_load_dwordx8 s[24:31], s[4:5], 0xbc0
  02e0: s_waitcnt lgkmcnt(0)
  02e4: image_load v2, v[17:18], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  02ec: s_waitcnt vmcnt(0)
  02f0: v_and_b32_e32 v19, 0x7fffffff, v2
L_02f8:
  02f8: s_load_dwordx8 s[40:47], s[4:5], 0x740
  0300: s_load_dwordx8 s[24:31], s[4:5], 0x8c0
  0308: s_load_dwordx8 s[32:39], s[4:5], 0x9c0
  0310: v_mov_b32_e32 v11, 0
  0314: s_mov_b32 s1, exec_lo
  0318: s_waitcnt lgkmcnt(0)
  031c: image_load v10, v[17:18], s[40:47] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  0324: v_nop
  0328: s_load_dwordx8 s[40:47], s[4:5], 0xbe0
  0330: image_load v5, v[17:18], s[24:31] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  0338: image_load v9, v[17:18], s[32:39] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  0340: s_waitcnt lgkmcnt(0)
  0344: image_load v13, v[17:18], s[40:47] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  034c: v_nop
  0350: s_load_dwordx8 s[24:31], s[4:5], 0xe20
  0358: s_waitcnt vmcnt(3)
  035c: v_lshrrev_b32_e32 v6, 3, v10
  0360: s_waitcnt vmcnt(2)
  0364: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  036c: v_and_b32_e32 v6, 1, v6
  0370: v_cvt_u32_f32_e32 v5, v5
  0374: v_cmp_eq_u32_e64 s0, 1, v6
  037c: v_and_b32_e32 v14, 31, v5
  0380: v_cndmask_b32_e64 v6, 0, 1.0, s0
  0388: v_cmpx_ne_u32_e32 0, v14
  038c: s_cbranch_execz 0x81                                 ; -> L_0594
  0390: v_mov_b32_e32 v11, 1
  0394: s_mov_b32 s2, exec_lo
  0398: v_cmpx_ne_u32_e32 1, v14
  039c: s_cbranch_execz 0x7d                                 ; -> L_0594
  03a0: v_mov_b32_e32 v11, 4
  03a4: s_mov_b32 s3, exec_lo
  03a8: v_cmpx_ne_u32_e32 2, v14
  03ac: s_cbranch_execz 0x79                                 ; -> L_0594
  03b0: v_mov_b32_e32 v11, 2
  03b4: s_mov_b32 s6, exec_lo
  03b8: v_cmpx_ne_u32_e32 3, v14
  03bc: s_cbranch_execz 0x75                                 ; -> L_0594
  03c0: v_mov_b32_e32 v11, 64
  03c4: s_mov_b32 s7, exec_lo
  03c8: v_cmpx_ne_u32_e32 4, v14
  03cc: s_cbranch_execz 0x71                                 ; -> L_0594
  03d0: v_mov_b32_e32 v11, 16
  03d4: s_mov_b32 s32, exec_lo
  03d8: v_cmpx_ne_u32_e32 5, v14
  03dc: s_cbranch_execz 0x6d                                 ; -> L_0594
  03e0: v_mov_b32_e32 v11, 0x80
  03e8: s_mov_b32 s33, exec_lo
  03ec: v_cmpx_ne_u32_e32 6, v14
  03f0: s_cbranch_execz 0x68                                 ; -> L_0594
  03f4: v_mov_b32_e32 v11, 8
  03f8: s_mov_b32 s34, exec_lo
  03fc: v_cmpx_ne_u32_e32 7, v14
  0400: s_cbranch_execz 0x64                                 ; -> L_0594
  0404: v_mov_b32_e32 v11, 0x1000
  040c: s_mov_b32 s35, exec_lo
  0410: v_cmpx_ne_u32_e32 8, v14
  0414: s_cbranch_execz 95                                   ; -> L_0594
  0418: v_mov_b32_e32 v11, 0x200
  0420: s_mov_b32 s36, exec_lo
  0424: v_cmpx_ne_u32_e32 9, v14
  0428: s_cbranch_execz 90                                   ; -> L_0594
  042c: v_mov_b32_e32 v11, 0x4000
  0434: s_mov_b32 s37, exec_lo
  0438: v_cmpx_ne_u32_e32 10, v14
  043c: s_cbranch_execz 85                                   ; -> L_0594
  0440: v_mov_b32_e32 v11, 0x8000
  0448: s_mov_b32 s38, exec_lo
  044c: v_cmpx_ne_u32_e32 11, v14
  0450: s_cbranch_execz 80                                   ; -> L_0594
  0454: v_mov_b32_e32 v11, 0x18000
  045c: s_mov_b32 s39, exec_lo
  0460: v_cmpx_ne_u32_e32 12, v14
  0464: s_cbranch_execz 75                                   ; -> L_0594
  0468: v_mov_b32_e32 v11, 0x40000
  0470: s_mov_b32 s40, exec_lo
  0474: v_cmpx_ne_u32_e32 28, v14
  0478: s_cbranch_execz 70                                   ; -> L_0594
  047c: v_mov_b32_e32 v11, 0x2020
  0484: s_mov_b32 s41, exec_lo
  0488: v_cmpx_ne_u32_e32 29, v14
  048c: s_cbranch_execz 65                                   ; -> L_0594
  0490: v_mov_b32_e32 v11, 5
  0494: s_mov_b32 s42, exec_lo
  0498: v_cmpx_ne_u32_e32 13, v14
  049c: s_cbranch_execz 61                                   ; -> L_0594
  04a0: v_mov_b32_e32 v11, 0x8001
  04a8: s_mov_b32 s43, exec_lo
  04ac: v_cmpx_ne_u32_e32 14, v14
  04b0: s_cbranch_execz 56                                   ; -> L_0594
  04b4: v_mov_b32_e32 v11, 0x18001
  04bc: s_mov_b32 s44, exec_lo
  04c0: v_cmpx_ne_u32_e32 15, v14
  04c4: s_cbranch_execz 51                                   ; -> L_0594
  04c8: v_mov_b32_e32 v11, 3
  04cc: s_mov_b32 s45, exec_lo
  04d0: v_cmpx_ne_u32_e32 16, v14
  04d4: s_cbranch_execz 47                                   ; -> L_0594
  04d8: v_mov_b32_e32 v11, 0x1001
  04e0: s_mov_b32 s46, exec_lo
  04e4: v_cmpx_ne_u32_e32 17, v14
  04e8: s_cbranch_execz 42                                   ; -> L_0594
  04ec: v_mov_b32_e32 v11, 12
  04f0: s_mov_b32 s47, exec_lo
  04f4: v_cmpx_ne_u32_e32 18, v14
  04f8: s_cbranch_execz 38                                   ; -> L_0594
  04fc: v_mov_b32_e32 v11, 44
  0500: s_mov_b32 s64, exec_lo
  0504: v_cmpx_ne_u32_e32 19, v14
  0508: s_cbranch_execz 34                                   ; -> L_0594
  050c: v_mov_b32_e32 v11, 10
  0510: s_mov_b32 s65, exec_lo
  0514: v_cmpx_ne_u32_e32 20, v14
  0518: s_cbranch_execz 30                                   ; -> L_0594
  051c: v_mov_b32_e32 v11, 0x422
  0524: s_mov_b32 s66, exec_lo
  0528: v_cmpx_ne_u32_e32 21, v14
  052c: s_cbranch_execz 25                                   ; -> L_0594
  0530: v_mov_b32_e32 v11, 0x622
  0538: s_mov_b32 s67, exec_lo
  053c: v_cmpx_ne_u32_e32 22, v14
  0540: s_cbranch_execz 20                                   ; -> L_0594
  0544: v_mov_b32_e32 v11, 0x240
  054c: s_mov_b32 s68, exec_lo
  0550: v_cmpx_ne_u32_e32 23, v14
  0554: s_cbranch_execz 15                                   ; -> L_0594
  0558: v_mov_b32_e32 v11, 0x8040
  0560: s_mov_b32 s69, exec_lo
  0564: v_cmpx_ne_u32_e32 24, v14
  0568: v_mov_b32_e32 v11, 0x8200
  0570: s_mov_b32 s70, exec_lo
  0574: v_cmpx_ne_u32_e32 25, v14
  0578: v_cmp_eq_u32_e32 vcc_lo, 27, v14
  057c: v_cndmask_b32_e64 v5, 0, 0x21010, vcc_lo
  0588: v_cmp_ne_u32_e32 vcc_lo, 26, v14
  058c: v_cndmask_b32_e32 v11, 0x21000, v5, vcc_lo
L_0594:
  0594: s_mov_b32 exec_lo, s1
  0598: v_add_f32_e64 v30, s9, 1.0
  05a0: s_load_dwordx4 s[68:71], s[4:5], 0x3e0
  05a8: s_load_dwordx4 s[32:35], s[4:5], 0x660
  05b0: v_mov_b32_e32 v21, 0
  05b4: s_waitcnt vmcnt(1)
  05b8: v_mov_b32_e32 v25, v9
  05bc: v_sub_f32_e32 v2, v30, v19
  05c0: s_waitcnt vmcnt(0)
  05c4: v_sub_f32_e32 v42, 1.0, v13
  05c8: v_and_b32_e32 v19, 0x80, v11
  05d0: v_mov_b32_e32 v22, 0
  05d4: v_mov_b32_e32 v23, v21
  05d8: v_rcp_f32_e32 v2, v2
  05dc: v_mov_b32_e32 v26, v21
  05e0: s_mov_b32 s2, exec_lo
  05e4: v_mul_legacy_f32_e32 v5, s8, v2
  05e8: v_mul_legacy_f32_e32 v32, v5, v7
  05ec: v_mul_legacy_f32_e32 v34, v5, v8
  05f0: v_mul_legacy_f32_e32 v2, v5, v12
  05f4: v_cmpx_eq_u32_e32 0, v19
  05f8: s_cbranch_execz 0x12b                                ; -> L_0aa8
  05fc: s_waitcnt lgkmcnt(0)
  0600: s_nop 0
  0604: s_nop 0
  0608: image_load v[35:38], v[17:18], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0610: v_and_b32_e32 v17, 0x2400, v11
  0618: s_mov_b32 s3, exec_lo
  061c: v_cmpx_eq_u32_e32 0, v17
  0620: s_cbranch_execz 0xcb                                 ; -> L_0950
  0624: v_and_b32_e32 v15, 5, v11
  0628: s_mov_b32 s6, exec_lo
  062c: v_cmpx_eq_u32_e32 5, v15
  0630: s_cbranch_execz 6                                    ; -> L_064c
  0634: v_mov_b32_e32 v21, 0
  0638: v_mov_b32_e32 v22, 0
  063c: v_mov_b32_e32 v23, v21
  0640: v_mov_b32_e32 v26, v21
  0644: v_mov_b32_e32 v25, v21
  0648: s_waitcnt vmcnt(0)
L_064c:
  064c: s_andn2_b32 exec_lo, s6, exec_lo
  0650: s_cbranch_execz 0xbd                                 ; -> L_0948
  0654: v_and_b32_e32 v15, 0x8001, v11
  065c: s_mov_b32 s7, exec_lo
  0660: v_cmpx_eq_u32_e32 0x8001, v15
  0668: s_cbranch_execz 6                                    ; -> L_0684
  066c: v_mov_b32_e32 v21, 0
  0670: v_mov_b32_e32 v22, 0
  0674: v_mov_b32_e32 v23, v21
  0678: v_mov_b32_e32 v26, v21
  067c: v_mov_b32_e32 v25, v21
  0680: s_waitcnt vmcnt(0)
L_0684:
  0684: s_andn2_b32 exec_lo, s7, exec_lo
  0688: s_cbranch_execz 0xaf                                 ; -> L_0948
  068c: v_and_b32_e32 v15, 3, v11
  0690: s_mov_b32 s9, exec_lo
  0694: v_cmpx_eq_u32_e32 3, v15
  0698: s_cbranch_execz 6                                    ; -> L_06b4
  069c: v_mov_b32_e32 v21, 0
  06a0: v_mov_b32_e32 v22, 0
  06a4: v_mov_b32_e32 v23, v21
  06a8: v_mov_b32_e32 v26, v21
  06ac: v_mov_b32_e32 v25, v21
  06b0: s_waitcnt vmcnt(0)
L_06b4:
  06b4: s_andn2_b32 exec_lo, s9, exec_lo
  06b8: s_cbranch_execz 0xa3                                 ; -> L_0948
  06bc: v_and_b32_e32 v15, 0x1001, v11
  06c4: s_mov_b32 s24, exec_lo
  06c8: v_cmpx_eq_u32_e32 0x1001, v15
  06d0: s_cbranch_execz 6                                    ; -> L_06ec
  06d4: v_mov_b32_e32 v21, 0
  06d8: v_mov_b32_e32 v22, 0
  06dc: v_mov_b32_e32 v23, v21
  06e0: v_mov_b32_e32 v26, v21
  06e4: v_mov_b32_e32 v25, v21
  06e8: s_waitcnt vmcnt(0)
L_06ec:
  06ec: s_andn2_b32 exec_lo, s24, exec_lo
  06f0: s_cbranch_execz 0x95                                 ; -> L_0948
  06f4: v_and_b32_e32 v15, 12, v11
  06f8: s_mov_b32 s25, exec_lo
  06fc: v_cmpx_eq_u32_e32 12, v15
  0700: s_cbranch_execz 48                                   ; -> L_07c4
  0704: v_and_b32_e32 v14, 32, v11
  0708: s_mov_b32 s1, exec_lo
  070c: v_cmpx_eq_u32_e32 0, v14
  0710: s_cbranch_execz 5                                    ; -> L_0728
  0714: v_mov_b32_e32 v21, 0
  0718: v_mov_b32_e32 v22, 0
  071c: v_mov_b32_e32 v23, v21
  0720: v_mov_b32_e32 v26, v21
  0724: s_waitcnt vmcnt(0)
L_0728:
  0728: s_andn2_b32 exec_lo, s1, exec_lo
  072c: s_cbranch_execz 33                                   ; -> L_07b4
  0730: s_waitcnt vmcnt(0)
  0734: v_mul_legacy_f32_e32 v14, 0x437f0000, v37            ; 0x437f0000=255f
  073c: v_mul_legacy_f32_e32 v15, 0x437f0000, v38            ; 0x437f0000=255f
  0744: s_mov_b32 s26, exec_lo
  0748: v_cvt_u32_f32_e32 v14, v14
  074c: v_cvt_u32_f32_e32 v15, v15
  0750: v_lshl_add_u32 v14, v15, 8, v14
  0758: v_cmpx_lt_u32_e32 0x7fff, v14
  0760: s_cbranch_execz 4                                    ; -> L_0774
  0764: s_buffer_load_dword s27, s[68:71], 0x5e0
  076c: s_waitcnt lgkmcnt(0)
  0770: v_mov_b32_e32 v22, s27
L_0774:
  0774: s_andn2_b32 exec_lo, s26, exec_lo
  0778: s_cbranch_execz 4                                    ; -> L_078c
  077c: s_buffer_load_dword s27, s[68:71], 0x5e4
  0784: s_waitcnt lgkmcnt(0)
  0788: v_mov_b32_e32 v22, s27
L_078c:
  078c: s_mov_b32 exec_lo, s26
  0790: buffer_load_dwordx3 v[14:16], v22, s[32:35], 0 idxen offset:16
  0798: s_waitcnt vmcnt(0)
  079c: v_mul_legacy_f32_e32 v26, 0x3a83126f, v14            ; 0x3a83126f=0.001f
  07a4: v_mul_legacy_f32_e32 v23, 0x3a83126f, v15            ; 0x3a83126f=0.001f
  07ac: v_mul_legacy_f32_e32 v21, 0x3a83126f, v16            ; 0x3a83126f=0.001f
L_07b4:
  07b4: s_mov_b32 exec_lo, s1
  07b8: v_or_b32_e32 v14, 16, v11
  07bc: v_cmp_lt_f32_e32 vcc_lo, 0, v9
  07c0: v_cndmask_b32_e32 v14, v11, v14, vcc_lo
L_07c4:
  07c4: s_andn2_b32 exec_lo, s25, exec_lo
  07c8: s_cbranch_execz 93                                   ; -> L_0940
  07cc: v_and_b32_e32 v15, 10, v11
  07d0: s_mov_b32 s26, exec_lo
  07d4: v_cmpx_eq_u32_e32 10, v15
  07d8: v_or_b32_e32 v14, 16, v11
  07dc: v_cmp_lt_f32_e32 vcc_lo, 0, v9
  07e0: v_cndmask_b32_e32 v14, v11, v14, vcc_lo
  07e4: s_andn2_b32 exec_lo, s26, exec_lo
  07e8: s_cbranch_execz 80                                   ; -> L_092c
  07ec: v_and_b32_e32 v16, 0x8040, v11
  07f4: v_mov_b32_e32 v15, 0
  07f8: s_mov_b32 s27, exec_lo
  07fc: v_cmpx_ne_u32_e32 0x8040, v16
  0804: s_cbranch_execz 70                                   ; -> L_0920
  0808: v_and_b32_e32 v15, 0x1000, v11
  0810: s_mov_b32 s28, exec_lo
  0814: v_cmpx_eq_u32_e32 0, v15
  0818: s_cbranch_execz 41                                   ; -> L_08c0
  081c: v_and_b32_e32 v15, 16, v11
  0820: s_mov_b32 s29, exec_lo
  0824: v_cmpx_eq_u32_e32 0, v15
  0828: s_cbranch_execz 21                                   ; -> L_0880
  082c: v_and_b32_e32 v16, 0x4200, v11
  0834: v_mov_b32_e32 v15, 0
  0838: v_mov_b32_e32 v14, v11
  083c: s_mov_b32 s30, exec_lo
  0840: v_cmpx_eq_u32_e32 0, v16
  0844: s_cbranch_execz 13                                   ; -> L_087c
  0848: v_and_b32_e32 v14, 1, v11
  084c: s_mov_b32 s31, exec_lo
  0850: v_cmpx_eq_u32_e32 0, v14
  0854: v_cmp_ne_u32_e32 vcc_lo, 0, v11
  0858: v_cmp_lt_f32_e64 s1, 0, v9
  0860: v_or_b32_e32 v14, 16, v11
  0864: s_and_b32 vcc_lo, s1, vcc_lo
  0868: v_cndmask_b32_e32 v15, 0, v9, vcc_lo
  086c: v_cndmask_b32_e32 v14, v11, v14, vcc_lo
  0870: s_andn2_b32 exec_lo, s31, exec_lo
  0874: v_mov_b32_e32 v15, 0
  0878: v_mov_b32_e32 v14, v11
L_087c:
  087c: s_mov_b32 exec_lo, s30
L_0880:
  0880: s_andn2_b32 exec_lo, s29, exec_lo
  0884: s_cbranch_execz 13                                   ; -> L_08bc
  0888: s_mov_b32 s1, exec_lo
  088c: v_cmpx_eq_u32_e32 27, v14
  0890: v_mul_legacy_f32_e32 v14, 0x437f0000, v9             ; 0x437f0000=255f
  0898: v_cvt_u32_f32_e32 v14, v14
  089c: v_bfe_u32 v14, v14, 4, 4
  08a4: v_cvt_f32_ubyte0_e32 v14, v14
  08a8: v_mul_legacy_f32_e32 v25, 0x3d888889, v14            ; 0x3d888889=0.06666667f
  08b0: s_mov_b32 exec_lo, s1
  08b4: v_mov_b32_e32 v14, v11
  08b8: v_mov_b32_e32 v15, v25
L_08bc:
  08bc: s_mov_b32 exec_lo, s29
L_08c0:
  08c0: s_andn2_b32 exec_lo, s28, exec_lo
  08c4: s_cbranch_execz 20                                   ; -> L_0918
  08c8: v_and_b32_e32 v14, 0x20000, v11
  08d0: v_and_b32_e32 v15, 16, v11
  08d4: v_cmp_eq_u32_e64 s1, 0, v14
  08dc: v_cmp_eq_u32_e32 vcc_lo, 0, v15
  08e0: v_mov_b32_e32 v15, 0
  08e4: s_or_b32 s1, s1, vcc_lo
  08e8: s_xor_b32 s1, s1, -1
  08ec: s_and_saveexec_b32 s1, s1
  08f0: v_mul_legacy_f32_e32 v9, 0x437f0000, v9              ; 0x437f0000=255f
  08f8: v_cvt_u32_f32_e32 v9, v9
  08fc: v_bfe_u32 v9, v9, 4, 4
  0904: v_cvt_f32_ubyte0_e32 v9, v9
  0908: v_mul_legacy_f32_e32 v15, 0x3d888889, v9             ; 0x3d888889=0.06666667f
  0910: s_mov_b32 exec_lo, s1
  0914: v_mov_b32_e32 v14, v11
L_0918:
  0918: s_mov_b32 exec_lo, s28
  091c: v_mov_b32_e32 v11, v14
L_0920:
  0920: s_mov_b32 exec_lo, s27
  0924: v_mov_b32_e32 v14, v11
  0928: v_mov_b32_e32 v25, v15
L_092c:
  092c: s_mov_b32 exec_lo, s26
  0930: v_mov_b32_e32 v21, 0
  0934: v_mov_b32_e32 v22, 0
  0938: v_mov_b32_e32 v23, v21
  093c: v_mov_b32_e32 v26, v21
L_0940:
  0940: s_mov_b32 exec_lo, s25
  0944: v_mov_b32_e32 v11, v14
L_0948:
  0948: s_mov_b32 exec_lo, s6
  094c: s_waitcnt vmcnt(0)
L_0950:
  0950: s_andn2_b32 exec_lo, s3, exec_lo
  0954: s_cbranch_execz 84                                   ; -> L_0aa8
  0958: s_load_dwordx4 s[24:27], s[4:5], 0x180
  0960: v_fmac_f32_e32 v16, s72, v15
  0964: s_mov_b32 s1, exec_lo
  0968: v_cvt_u32_f32_e32 v14, v16
  096c: v_and_b32_e32 v16, 0x2000, v11
  0974: v_lshrrev_b32_e32 v15, 5, v14
  0978: v_lshlrev_b32_e64 v14, v14, 1
  0980: s_waitcnt lgkmcnt(0)
  0984: buffer_load_format_x v15, v15, s[24:27], 0 idxen
  098c: s_waitcnt vmcnt(0)
  0990: v_and_b32_e32 v14, v14, v15
  0994: v_cmpx_eq_u32_e32 0, v16
  0998: s_cbranch_execz 37                                   ; -> L_0a30
  099c: v_and_b32_e32 v15, 0x400, v11
  09a4: s_mov_b32 s6, exec_lo
  09a8: v_cmpx_eq_u32_e32 0, v15
  09ac: v_mov_b32_e32 v21, 0
  09b0: v_sub_f32_e32 v15, 1.0, v9
  09b4: v_mov_b32_e32 v22, 0
  09b8: v_mov_b32_e32 v23, v21
  09bc: v_mov_b32_e32 v26, v21
  09c0: s_andn2_b32 exec_lo, s6, exec_lo
  09c4: s_cbranch_execz 24                                   ; -> L_0a28
  09c8: s_buffer_load_dword s7, s[68:71], 0x5dc
  09d0: v_mul_legacy_f32_e32 v13, 0x437f0000, v36            ; 0x437f0000=255f
  09d8: v_sub_f32_e32 v42, 1.0, v9
  09dc: v_or_b32_e32 v11, 1, v11
  09e0: v_cvt_u32_f32_e32 v13, v13
  09e4: v_and_b32_e32 v13, 8, v13
  09e8: v_cmp_eq_u32_e32 vcc_lo, 0, v13
  09ec: s_waitcnt lgkmcnt(0)
  09f0: s_mul_i32 s9, s7, 48
  09f4: v_cndmask_b32_e32 v15, 0, v37, vcc_lo
  09f8: s_add_i32 s9, s9, 16
  09fc: v_mov_b32_e32 v22, s7
  0a00: s_buffer_load_dwordx4 s[24:27], s[32:35], s9
  0a08: v_sub_f32_e32 v9, 1.0, v15
  0a0c: v_mov_b32_e32 v15, v42
  0a10: v_mul_legacy_f32_e32 v9, 0x3a83126f, v9              ; 0x3a83126f=0.001f
  0a18: s_waitcnt lgkmcnt(0)
  0a1c: v_mul_legacy_f32_e32 v26, s24, v9
  0a20: v_mul_legacy_f32_e32 v23, s25, v9
  0a24: v_mul_legacy_f32_e32 v21, s26, v9
L_0a28:
  0a28: s_mov_b32 exec_lo, s6
  0a2c: v_mov_b32_e32 v25, 0
L_0a30:
  0a30: s_andn2_b32 exec_lo, s1, exec_lo
  0a34: s_cbranch_execz 18                                   ; -> L_0a80
  0a38: v_mul_legacy_f32_e32 v13, 0x437f0000, v35            ; 0x437f0000=255f
  0a40: v_sub_f32_e32 v42, 1.0, v9
  0a44: v_mov_b32_e32 v25, v38
  0a48: v_or_b32_e32 v11, 16, v11
  0a4c: v_cvt_u32_f32_e32 v13, v13
  0a50: v_mov_b32_e32 v15, v42
  0a54: v_and_b32_e32 v22, 0x7f, v13
  0a5c: buffer_load_dwordx3 v[16:18], v22, s[32:35], 0 idxen offset:16
  0a64: s_waitcnt vmcnt(0)
  0a68: v_mul_legacy_f32_e32 v21, 0x3a83126f, v18            ; 0x3a83126f=0.001f
  0a70: v_mul_legacy_f32_e32 v23, 0x3a83126f, v17            ; 0x3a83126f=0.001f
  0a78: v_mul_legacy_f32_e32 v26, 0x3a83126f, v16            ; 0x3a83126f=0.001f
L_0a80:
  0a80: s_mov_b32 exec_lo, s1
  0a84: v_lshrrev_b32_e32 v9, 10, v11
  0a88: v_and_or_b32 v14, v11, 0x400, v14
  0a94: v_and_b32_e32 v9, 1, v9
  0a98: v_cmp_eq_u32_e32 vcc_lo, 1, v9
  0a9c: v_cndmask_b32_e32 v15, v42, v15, vcc_lo
  0aa0: v_cmp_eq_u32_e32 vcc_lo, 0, v14
  0aa4: v_cndmask_b32_e32 v42, v15, v42, vcc_lo
L_0aa8:
  0aa8: s_mov_b32 exec_lo, s2
  0aac: s_waitcnt lgkmcnt(0)
  0ab0: s_load_dwordx4 s[24:27], s[96:97], 0x220
  0ab8: v_mul_legacy_f32_e32 v9, v8, v8
  0abc: v_and_b32_e32 v15, 32, v11
  0ac0: s_mov_b32 s6, exec_lo
  0ac4: v_fmac_f32_e32 v9, v7, v7
  0ac8: v_fmac_f32_e32 v9, v12, v12
  0acc: v_rsq_f32_e32 v14, v9
  0ad0: v_lshrrev_b32_e32 v9, 10, v11
  0ad4: s_waitcnt lgkmcnt(0)
  0ad8: s_buffer_load_dwordx4 s[24:27], s[24:27], 0xc0
  0ae0: v_and_b32_e32 v16, 1, v9
  0ae4: v_mul_legacy_f32_e32 v9, v14, v7
  0ae8: v_mul_legacy_f32_e32 v7, v14, v8
  0aec: v_mul_legacy_f32_e32 v8, v14, v12
  0af0: v_cmp_eq_u32_e32 vcc_lo, 1, v16
  0af4: s_waitcnt lgkmcnt(0)
  0af8: v_subrev_f32_e32 v17, s24, v32
  0afc: v_subrev_f32_e32 v18, s25, v34
  0b00: v_subrev_f32_e32 v19, s26, v2
  0b04: v_cmpx_eq_u32_e32 0, v15
  0b08: s_cbranch_execz 48                                   ; -> L_0bcc
  0b0c: v_mov_b32_e32 v28, 0
  0b10: v_and_b32_e32 v12, 0x80, v11
  0b18: s_mov_b32 s1, exec_lo
  0b1c: v_mov_b32_e32 v29, v28
  0b20: v_mov_b32_e32 v31, v28
  0b24: v_cmpx_eq_u32_e32 0, v12
  0b28: s_cbranch_execz 39                                   ; -> L_0bc8
  0b2c: v_mov_b32_e32 v12, 0
  0b30: v_lshrrev_b32_e32 v14, 4, v11
  0b34: s_mov_b32 s2, exec_lo
  0b38: v_mov_b32_e32 v28, v12
  0b3c: v_and_b32_e32 v14, 1, v14
  0b40: v_mov_b32_e32 v29, v12
  0b44: v_mov_b32_e32 v31, v12
  0b48: v_cmpx_eq_u32_e32 1, v14
  0b4c: s_cbranch_execz 28                                   ; -> L_0bc0
  0b50: v_mul_legacy_f32_e64 v12, v42, v25 clamp
  0b58: v_mov_b32_e32 v28, 0
  0b5c: s_mov_b32 s3, exec_lo
  0b60: v_mul_legacy_f32_e32 v14, 0x3e4ccccd, v12            ; 0x3e4ccccd=0.2f
  0b68: v_cmpx_lt_f32_e32 0, v14
  0b6c: v_max_f32_e32 v14, 0x38d1b717, v14                   ; 0x38d1b717=0.0001f
  0b74: v_add_f32_e64 v15, v12, v12 clamp
  0b7c: s_mov_b32 s7, 0x3dbb208e                             ; 0x3dbb208e=0.09137069f
  0b84: v_rcp_f32_e32 v14, v14
  0b88: v_mul_legacy_f32_e32 v15, v15, v15
  0b8c: v_fma_f32 v15, v15, s7, 0xbdc4f9d9                   ; 0xbdc4f9d9=-0.09617967f
  0b98: v_mul_legacy_f32_e32 v14, v14, v15
  0b9c: v_exp_f32_e32 v14, v14
  0ba0: v_mul_legacy_f32_e32 v15, 0x3e800000, v14            ; 0x3e800000=0.25f
  0ba8: v_fmaak_f32 v14, v14, v14, 0x40400000                ; 0x40400000=3f
  0bb0: v_mul_legacy_f32_e32 v28, v15, v14
  0bb4: s_mov_b32 exec_lo, s3
  0bb8: v_mov_b32_e32 v29, v28
  0bbc: v_mov_b32_e32 v31, v28
L_0bc0:
  0bc0: s_mov_b32 exec_lo, s2
  0bc4: v_mov_b32_e32 v25, v12
L_0bc8:
  0bc8: s_mov_b32 exec_lo, s1
L_0bcc:
  0bcc: s_andn2_b32 exec_lo, s6, exec_lo
  0bd0: s_cbranch_execz 62                                   ; -> L_0ccc
  0bd4: v_mov_b32_e32 v28, 0
  0bd8: v_cmp_lt_f32_e64 s1, 0, v26
  0be0: v_cmp_lt_f32_e64 s3, 0, v23
  0be8: v_cmp_lt_f32_e64 s2, 0, v21
  0bf0: v_mov_b32_e32 v29, v28
  0bf4: v_mov_b32_e32 v31, v28
  0bf8: s_or_b32 s1, s1, s3
  0bfc: s_or_b32 s1, s1, s2
  0c00: s_and_saveexec_b32 s1, s1
  0c04: s_cbranch_execz 49                                   ; -> L_0ccc
  0c08: buffer_load_dword v14, v22, s[32:35], 0 idxen offset:36
  0c10: buffer_load_dword v15, v22, s[32:35], 0 idxen offset:40
  0c18: buffer_load_dword v16, v22, s[32:35], 0 idxen offset:44
  0c20: v_sub_f32_e32 v12, 1.0, v25
  0c24: v_max_f32_e32 v22, 0x38d1b717, v26                   ; 0x38d1b717=0.0001f
  0c2c: v_max_f32_e32 v23, 0x38d1b717, v23                   ; 0x38d1b717=0.0001f
  0c34: v_max_f32_e32 v21, 0x38d1b717, v21                   ; 0x38d1b717=0.0001f
  0c3c: v_log_f32_e32 v12, v12
  0c40: v_rcp_f32_e32 v22, v22
  0c44: v_rcp_f32_e32 v23, v23
  0c48: v_rcp_f32_e32 v21, v21
  0c4c: s_waitcnt vmcnt(2)
  0c50: v_mul_legacy_f32_e32 v12, v14, v12
  0c54: s_waitcnt vmcnt(0)
  0c58: v_sub_f32_e32 v14, v16, v15
  0c5c: v_exp_f32_e32 v12, v12
  0c60: v_fmac_f32_e32 v15, v14, v12
  0c64: v_mul_legacy_f32_e32 v12, 0xbef6384f, v15            ; 0xbef6384f=-0.4808984f
  0c6c: v_mul_legacy_f32_e32 v14, v12, v22
  0c70: v_mul_legacy_f32_e32 v15, v12, v23
  0c74: v_mul_legacy_f32_e32 v12, v21, v12
  0c78: v_exp_f32_e32 v14, v14
  0c7c: v_exp_f32_e32 v15, v15
  0c80: v_exp_f32_e32 v12, v12
  0c84: v_mul_legacy_f32_e32 v16, 0x3e800000, v14            ; 0x3e800000=0.25f
  0c8c: v_fma_f32 v14, v14, v14, 0x40400000                  ; 0x40400000=3f
  0c98: v_mul_legacy_f32_e32 v21, 0x3e800000, v15            ; 0x3e800000=0.25f
  0ca0: v_fma_f32 v15, v15, v15, 0x40400000                  ; 0x40400000=3f
  0cac: v_mul_legacy_f32_e32 v31, v16, v14
  0cb0: v_mul_legacy_f32_e32 v22, 0x3e800000, v12            ; 0x3e800000=0.25f
  0cb8: v_fma_f32 v12, v12, v12, 0x40400000                  ; 0x40400000=3f
  0cc4: v_mul_legacy_f32_e32 v29, v21, v15
  0cc8: v_mul_legacy_f32_e32 v28, v22, v12
L_0ccc:
  0ccc: s_mov_b32 exec_lo, s6
  0cd0: s_load_dwordx4 s[64:67], s[4:5], 0x380
  0cd8: s_load_dwordx8 s[24:31], s[4:5], 0x680
  0ce0: s_load_dwordx8 s[40:47], s[96:97], 0xa0
  0ce8: v_cmp_gt_f32_e64 s1, 1.0, v42
  0cf0: v_and_b32_e32 v12, 0x7f7ff, v11
  0cf8: s_buffer_load_dwordx2 s[2:3], s[68:71], 0x6ec
  0d00: s_buffer_load_dword s7, s[68:71], 0x6d0
  0d08: s_buffer_load_dwordx4 s[88:91], s[68:71], 0x6dc
  0d10: s_and_b32 vcc_lo, s1, vcc_lo
  0d14: s_load_dwordx8 s[32:39], s[4:5], 0xd60
  0d1c: v_cndmask_b32_e32 v33, v11, v12, vcc_lo
  0d20: s_waitcnt vmcnt(0)
  0d24: v_and_b32_e32 v35, 7, v10
  0d28: v_and_b32_e32 v14, 3, v10
  0d2c: s_movk_i32 s84, 0x92
  0d30: s_mov_b32 s85, 0xc00000
  0d38: s_mov_b32 s86, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0d40: s_mov_b32 s87, 0
  0d44: v_and_b32_e32 v23, 0x40018, v33
  0d4c: v_and_b32_e32 v37, 0x2c00, v33
  0d54: v_cmp_eq_u32_e32 vcc_lo, 4, v35
  0d58: s_waitcnt lgkmcnt(0)
  0d5c: s_buffer_load_dwordx4 s[76:79], s[64:67], 0x798
  0d64: s_buffer_load_dwordx4 s[80:83], s[64:67], 0x7a8
  0d6c: image_load v[10:13], v[0:1], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0d74: s_buffer_load_dwordx4 s[92:95], s[64:67], 0x7b4
  0d7c: v_sub_f32_e32 v15, 1.0, v6
  0d80: v_mov_b32_e32 v40, s3
  0d84: v_cmp_ne_u32_e64 s3, 0, v37
  0d8c: v_fma_f32 v39, s89, v17, s2
  0d94: v_cmp_eq_u32_e64 s2, 0, v23
  0d9c: v_sub_f32_e64 v26, s88, s7
  0da4: v_fmac_f32_e32 v40, s90, v18
  0da8: v_subrev_f32_e32 v36, s7, v19
  0dac: s_buffer_load_dword s6, s[64:67], 0x7c4
  0db4: s_or_b32 s2, s3, s2
  0db8: v_mov_b32_e32 v22, 0
  0dbc: image_sample_lz v43, v[39:40], s[24:31], s[84:87] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0dc4: image_sample_lz v47, v[39:40], s[32:39], s[84:87] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0dcc: s_or_b32 s3, vcc_lo, s2
  0dd0: v_cmp_ne_u32_e64 s1, 1, v14
  0dd8: v_mov_b32_e32 v14, 0
  0ddc: s_waitcnt lgkmcnt(0)
  0de0: v_rcp_f32_e32 v21, s78
  0de4: v_fma_f32 v37, v5, s76, s77 clamp
  0dec: v_mov_b32_e32 v23, v22
  0df0: v_sub_f32_e64 v42, s92, s80
  0df8: v_sub_f32_e64 v40, s93, s81
  0e00: v_sub_f32_e64 v41, s94, s82
  0e08: v_sub_f32_e32 v15, v15, v37
  0e0c: v_readfirstlane_b32 s7, v21
  0e10: v_max_f32_e32 v15, 0, v15
  0e14: s_and_b32 s2, s7, 0x7fffffff
  0e1c: v_fma_f32 v21, v42, v15, s80
  0e24: v_mov_b32_e32 v37, s2
  0e28: v_fma_f32 v39, v40, v15, s81
  0e30: v_fma_f32 v15, v41, v15, s82
  0e38: v_sub_f32_e32 v40, 1.0, v21
  0e3c: v_add_f32_e32 v21, -1.0, v21
  0e40: v_sub_f32_e32 v41, 1.0, v39
  0e44: v_add_f32_e32 v38, -1.0, v39
  0e48: s_waitcnt vmcnt(2)
  0e4c: v_mul_legacy_f32_e32 v10, 0x437f0000, v10            ; 0x437f0000=255f
  0e54: v_mul_legacy_f32_e32 v11, 0x437f0000, v11            ; 0x437f0000=255f
  0e5c: v_mul_legacy_f32_e32 v12, 0x437f0000, v12            ; 0x437f0000=255f
  0e64: v_mul_legacy_f32_e32 v13, 0x437f0000, v13            ; 0x437f0000=255f
  0e6c: v_cvt_u32_f32_e32 v10, v10
  0e70: v_cvt_u32_f32_e32 v11, v11
  0e74: v_cvt_u32_f32_e32 v12, v12
  0e78: v_cvt_u32_f32_e32 v13, v13
  0e7c: v_lshl_or_b32 v10, v11, 8, v10
  0e84: s_waitcnt vmcnt(1)
  0e88: v_fmac_f32_e64 v36, -v26, v43
  0e90: v_and_b32_e32 v13, 0x7f, v13
  0e98: s_waitcnt vmcnt(0)
  0e9c: v_mul_legacy_f32_e64 v16, v47, s79 clamp
  0ea4: v_lshl_or_b32 v11, v12, 16, v10
  0eac: v_and_b32_e32 v10, 0xfff, v10
  0eb4: v_subrev_f32_e32 v36, s6, v36
  0eb8: v_cvt_f32_ubyte0_e32 v13, v13
  0ebc: v_bfe_u32 v11, v11, 12, 12
  0ec4: v_cvt_f32_u32_e32 v10, v10
  0ec8: v_fmac_f32_e64 v36, -s78, v47
  0ed0: v_mul_legacy_f32_e32 v13, 0x3c010204, v13            ; 0x3c010204=0.007874016f
  0ed8: v_cvt_f32_u32_e32 v11, v11
  0edc: v_fma_f32 v10, 0x3a000801, v10, -1.0                 ; 0x3a000801=0.0004884005f
  0ee8: v_fma_f32 v11, 0x3a000801, v11, -1.0                 ; 0x3a000801=0.0004884005f
  0ef4: v_sub_f32_e64 v12, 1.0, |v10|
  0efc: v_cmp_le_f32_e64 s2, 0, v11
  0f04: v_sub_f32_e64 v45, v12, |v11|
  0f0c: v_max_f32_e64 v12, -v45, -v45 clamp
  0f14: v_cndmask_b32_e64 v46, v12, -v12, s2
  0f1c: v_cmp_le_f32_e64 s2, 0, v10
  0f24: v_add_f32_e32 v42, v46, v11
  0f28: v_cndmask_b32_e64 v12, v12, -v12, s2
  0f30: v_cmp_class_f32_e64 s2, s7, 0x204
  0f3c: v_add_f32_e32 v12, v12, v10
  0f40: v_mul_legacy_f32_e32 v10, v42, v42
  0f44: v_cndmask_b32_e64 v26, s7, v37, s2
  0f4c: v_sub_f32_e32 v37, 1.0, v15
  0f50: s_xor_b32 s2, s3, -1
  0f54: v_fmac_f32_e32 v10, v12, v12
  0f58: v_mul_legacy_f32_e64 v43, v26, v36 clamp
  0f60: v_add_f32_e32 v26, -1.0, v15
  0f64: s_and_b32 s28, s2, s1
  0f68: v_fmac_f32_e32 v10, v45, v45
  0f6c: v_fmac_f32_e32 v21, v40, v43
  0f70: v_fmac_f32_e32 v38, v41, v43
  0f74: v_fmac_f32_e32 v26, v37, v43
  0f78: v_rsq_f32_e32 v39, v10
  0f7c: v_mul_legacy_f32_e32 v10, v13, v13
  0f80: v_fma_f32 v15, v21, v16, 1.0
  0f88: v_fma_f32 v21, v38, v16, 1.0
  0f90: v_fma_f32 v16, v26, v16, 1.0
  0f98: v_mov_b32_e32 v26, v22
  0f9c: v_max_f32_e32 v10, 0x3a83126f, v10                   ; 0x3a83126f=0.001f
  0fa4: v_mul_legacy_f32_e32 v13, v12, v39
  0fa8: v_mul_legacy_f32_e32 v12, v42, v39
  0fac: v_mul_legacy_f32_e32 v11, v39, v45
  0fb0: s_and_saveexec_b32 s2, s28
  0fb4: s_cbranch_execz 22                                   ; -> L_1010
  0fb8: v_mul_legacy_f32_e32 v26, 0x3f747643, v31            ; 0x3f747643=0.9549295f
  0fc0: v_mul_legacy_f32_e32 v23, 0x3f747643, v29            ; 0x3f747643=0.9549295f
  0fc8: v_mul_legacy_f32_e32 v22, 0x3f747643, v28            ; 0x3f747643=0.9549295f
  0fd0: v_mov_b32_e32 v14, -1
  0fd4: s_mov_b32 s3, exec_lo
  0fd8: v_cmpx_ne_u32_e32 3, v35
  0fdc: v_lshrrev_b32_e32 v14, 4, v33
  0fe0: v_and_b32_e32 v14, 1, v14
  0fe4: v_cmp_eq_u32_e64 s1, 1, v14
  0fec: s_and_b32 s1, vcc_lo, s1
  0ff0: v_cmp_lt_f32_e32 vcc_lo, 0, v10
  0ff4: s_and_b32 s1, s1, vcc_lo
  0ff8: v_cndmask_b32_e64 v14, 0, -1, s1
  1000: s_mov_b32 exec_lo, s3
  1004: v_cmp_eq_u32_e32 vcc_lo, -1, v14
  1008: v_cndmask_b32_e64 v14, 0, 1, vcc_lo
L_1010:
  1010: s_mov_b32 exec_lo, s2
  1014: s_buffer_load_dwordx2 s[6:7], s[48:51], 40
  101c: s_load_dwordx4 s[24:27], s[4:5], 0x600
  1024: v_add_nc_u32_e32 v27, s104, v27
  1028: v_lshlrev_b32_e32 v28, 7, v1
  102c: s_buffer_load_dword s1, s[48:51], 0x68
  1034: s_and_b32 vcc_lo, exec_lo, s63
  1038: v_and_b32_e32 v27, 0x7f, v27
  1040: v_and_b32_e32 v28, 0x3f80, v28
  1048: s_waitcnt lgkmcnt(0)
  104c: s_lshl_b32 s2, s6, 14
  1050: s_and_b32 s2, s2, 0x1c000
  1058: v_or3_b32 v27, v28, v27, s2
  1060: buffer_load_format_x v27, v27, s[24:27], 0 idxen
  1068: v_nop
  106c: s_buffer_load_dwordx4 s[24:27], s[64:67], 0x704
  1074: s_waitcnt lgkmcnt(0)
  1078: v_cvt_f32_u32_e32 v41, s26
  107c: s_waitcnt vmcnt(0)
  1080: v_cvt_f32_ubyte1_e32 v29, v27
  1084: v_cvt_f32_ubyte0_e32 v28, v27
  1088: v_cvt_f32_ubyte2_e32 v27, v27
  108c: v_add_f32_e32 v29, 0.5, v29
  1090: v_add_f32_e32 v28, 0.5, v28
  1094: v_add_f32_e32 v27, 0.5, v27
  1098: v_mul_f32_e32 v29, 0x3b800000, v29                   ; 0x3b800000=0.00390625f
  10a0: v_mul_f32_e32 v28, 0x3b800000, v28                   ; 0x3b800000=0.00390625f
  10a8: v_mul_f32_e32 v36, 0x3b800000, v27                   ; 0x3b800000=0.00390625f
  10b0: v_mad_f32 v29, v29, 2.0, -1.0
  10b8: v_mad_f32 v28, v28, 2.0, -1.0
  10c0: v_mul_f32_e32 v35, s1, v29
  10c4: v_mul_f32_e32 v39, s1, v28
  10c8: v_mad_f32 v27, v41, v35, v20
  10d0: v_mad_f32 v28, v41, v39, v24
  10d8: v_cvt_u32_f32_e32 v38, v27
  10dc: v_cvt_u32_f32_e32 v37, v28
  10e0: v_cvt_f32_u32_e32 v29, v38
  10e4: v_cvt_f32_u32_e32 v31, v37
  10e8: v_add_f32_e32 v29, 0.5, v29
  10ec: v_add_f32_e32 v31, 0.5, v31
  10f0: v_fma_f32 v29, -v71, v29, 1.0
  10f8: v_fma_f32 v33, v70, v31, -1.0
  1100: v_fma_f32 v42, s11, v29, s12
  1108: v_fma_f32 v43, s14, v29, s15
  1110: v_fma_f32 v44, v29, s57, s58
  1118: v_fmac_f32_e32 v42, s10, v33
  111c: v_fmac_f32_e32 v43, s13, v33
  1120: v_fmac_f32_e32 v44, s56, v33
  1124: s_cbranch_vccz 3                                     ; -> L_1134
  1128: image_load v45, v[37:38], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1130: s_branch 9                                           ; -> L_1158
L_1134:
  1134: s_load_dwordx8 s[16:23], s[4:5], 0xbc0
  113c: s_waitcnt lgkmcnt(0)
  1140: image_load v27, v[37:38], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1148: s_waitcnt vmcnt(0)
  114c: v_and_b32_e32 v45, 0x7fffffff, v27
  1154: s_nop 0
L_1158:
  1158: s_waitcnt vmcnt(0)
  115c: v_sub_f32_e32 v30, v30, v45
  1160: v_mul_legacy_f32_e32 v34, v34, v12
  1164: s_load_dwordx4 s[32:35], s[4:5], 0x460
  116c: s_mov_b32 s1, 0x3f400000                             ; 0x3f400000=0.75f
  1174: v_mov_b32_e32 v27, -1
  1178: v_rcp_f32_e32 v30, v30
  117c: v_fmac_f32_e32 v34, v32, v13
  1180: v_mov_b32_e32 v40, 0
  1184: s_mov_b32 s19, 0
  1188: v_mov_b32_e32 v37, v27
  118c: v_mov_b32_e32 v28, v27
  1190: v_fma_f32 v38, -v2, v11, -v34
  1198: v_mov_b32_e32 v29, v27
  119c: v_mov_b32_e32 v31, v27
  11a0: v_mov_b32_e32 v33, v27
  11a4: v_mul_legacy_f32_e32 v45, s8, v30
  11a8: v_mul_legacy_f32_e32 v32, v45, v44
  11ac: v_mul_legacy_f32_e32 v34, v45, v43
  11b0: v_mul_legacy_f32_e32 v30, v45, v42
  11b4: v_fma_f32 v47, v32, v11, v38
  11bc: v_mov_b32_e32 v32, v40
  11c0: v_fmac_f32_e32 v47, v34, v12
  11c4: v_mov_b32_e32 v34, v40
  11c8: v_fmac_f32_e32 v47, v30, v13
  11cc: v_rcp_f32_e32 v30, v5
  11d0: v_mul_legacy_f32_e64 v30, |v47|, v30
  11d8: v_rcp_f32_e32 v47, v41
  11dc: v_mul_legacy_f32_e32 v30, v30, v30
  11e0: v_mul_legacy_f32_e32 v30, 0xc61c4000, v30            ; 0xc61c4000=-10000f
  11e8: v_mul_legacy_f32_e32 v24, v24, v47
  11ec: v_mul_legacy_f32_e32 v20, v20, v47
  11f0: v_exp_f32_e32 v30, v30
  11f4: v_fma_f32 v30, v30, s1, 0x3e800000                   ; 0x3e800000=0.25f
  1200: v_fmac_f32_e32 v24, v30, v39
  1204: v_fmac_f32_e32 v20, v30, v35
  1208: v_mov_b32_e32 v39, v40
  120c: v_mov_b32_e32 v30, v40
  1210: v_mov_b32_e32 v35, v40
  1214: v_add_f32_e32 v43, -0.5, v24
  1218: v_add_f32_e32 v44, -0.5, v20
  121c: s_nop 0
L_1220:
  1220: s_mov_b32 s20, 0
  1224: s_nop 0
L_1228:
  1228: s_add_i32 s1, s24, -1
  122c: s_add_i32 s2, s25, -1
  1230: v_mov_b32_e32 v41, s1
  1234: v_mov_b32_e32 v42, s2
  1238: s_cmp_gt_i32 s98, 0
  123c: s_cselect_b32 s8, -1, 0
  1240: s_cmp_lt_i32 s98, 1
  1244: s_cbranch_scc1 0xd4                                  ; -> L_1598
  1248: v_cvt_i32_f32_e32 v45, v44
  124c: v_cvt_i32_f32_e32 v46, v43
  1250: s_mov_b32 s9, exec_lo
  1254: s_mov_b32 s30, exec_lo
  1258: s_mov_b32 s21, 0
  125c: v_add_nc_u32_e32 v45, s20, v45
  1260: v_add_nc_u32_e32 v46, s19, v46
  1264: v_med3_i32 v45, v45, 0, s2
  126c: v_med3_i32 v46, v46, 0, s1
  1274: v_mul_lo_u32 v45, s24, v45
  127c: v_add_nc_u32_e32 v45, v45, v46
L_1280:
  1280: s_mul_i32 s1, s24, s21
  1284: s_mul_i32 s1, s1, s25
  1288: v_add_nc_u32_e32 v49, s1, v45
  128c: s_mov_b32 s1, exec_lo
  1290: s_waitcnt lgkmcnt(0)
  1294: buffer_load_dwordx3 v[46:48], v49, s[32:35], 0 idxen
  129c: s_waitcnt vmcnt(0)
  12a0: v_cmpx_gt_f32_e32 0, v47
  12a4: s_nop 0
  12a8: s_andn2_b32 s30, s30, exec_lo
  12ac: s_cbranch_scc0 0xb8                                  ; -> L_1590
  12b0: s_and_b32 exec_lo, s1, s30
  12b4: v_bfe_u32 v50, v46, 13, 13
  12bc: v_and_b32_e32 v51, 0x1fff, v46
  12c4: v_cvt_f32_ubyte1_e32 v52, v48
  12c8: v_cvt_f32_ubyte0_e32 v53, v48
  12cc: v_cvt_f32_ubyte2_e32 v48, v48
  12d0: v_cvt_f32_u32_e32 v50, v50
  12d4: v_cvt_f32_u32_e32 v51, v51
  12d8: v_fma_f32 v52, 0x3c008081, v52, -1.0                 ; 0x3c008081=0.007843138f
  12e4: v_fma_f32 v53, 0x3c008081, v53, -1.0                 ; 0x3c008081=0.007843138f
  12f0: v_fma_f32 v48, 0x3c008081, v48, -1.0                 ; 0x3c008081=0.007843138f
  12fc: v_add_f32_e32 v50, 0.5, v50
  1300: v_add_f32_e32 v51, 0.5, v51
  1304: v_mul_legacy_f32_e32 v54, v52, v52
  1308: v_cvt_f32_u32_e32 v60, s25
  130c: v_rcp_f32_e32 v61, v5
  1310: v_mul_legacy_f32_e32 v50, s75, v50
  1314: v_mul_legacy_f32_e32 v51, s74, v51
  1318: v_fmac_f32_e32 v54, v53, v53
  131c: v_cvt_f32_u32_e32 v58, s24
  1320: v_fma_f32 v55, v50, -2.0, 1.0
  1328: v_fma_f32 v56, v51, 2.0, -1.0
  1330: v_fmac_f32_e32 v54, v48, v48
  1334: v_fma_f32 v50, v60, v50, -v20
  133c: v_fma_f32 v57, v55, s57, s58
  1344: v_fma_f32 v59, s14, v55, s15
  134c: v_rsq_f32_e32 v54, v54
  1350: v_fma_f32 v55, s11, v55, s12
  1358: v_fma_f32 v51, v58, v51, -v24
  1360: v_fmac_f32_e32 v57, s56, v56
  1364: v_fmac_f32_e32 v59, s13, v56
  1368: v_mul_legacy_f32_e64 v50, |v50|, |v50|
  1370: v_fmac_f32_e32 v55, s10, v56
  1374: s_mov_b32 s17, exec_lo
  1378: v_mul_legacy_f32_e32 v57, v57, v47
  137c: v_mul_legacy_f32_e32 v56, v59, v47
  1380: v_mul_legacy_f32_e32 v52, v54, v52
  1384: v_mul_legacy_f32_e32 v55, v55, v47
  1388: v_mul_legacy_f32_e32 v53, v54, v53
  138c: v_fma_f32 v57, v57, v11, v38
  1394: v_fmac_f32_e64 v50, |v51|, |v51|
  139c: v_mul_legacy_f32_e32 v52, v52, v12
  13a0: v_mul_legacy_f32_e32 v48, v48, v54
  13a4: v_sub_f32_e32 v47, v47, v5
  13a8: v_fmac_f32_e32 v57, v56, v12
  13ac: v_mul_legacy_f32_e32 v50, 0xc038aa3b, v50            ; 0xc038aa3b=-2.88539f
  13b4: v_fmac_f32_e32 v52, v53, v13
  13b8: v_max_f32_e32 v53, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  13c0: v_fmac_f32_e32 v57, v55, v13
  13c4: v_exp_f32_e32 v50, v50
  13c8: v_fmac_f32_e32 v52, v48, v11
  13cc: v_mul_legacy_f32_e64 v51, |v57|, v61
  13d4: v_max_f32_e32 v52, 0, v52
  13d8: v_mul_legacy_f32_e32 v48, v51, v51
  13dc: v_rcp_f32_e32 v51, v53
  13e0: v_add_f32_e64 v53, |v47|, 1.0
  13e8: v_mul_legacy_f32_e32 v54, v52, v52
  13ec: v_mul_legacy_f32_e32 v48, 0xc8f42400, v48            ; 0xc8f42400=-500000f
  13f4: v_rcp_f32_e32 v53, v53
  13f8: v_mul_legacy_f32_e32 v50, v54, v50
  13fc: v_mul_legacy_f32_e64 v47, |v47|, v51
  1404: v_exp_f32_e32 v48, v48
  1408: v_max_f32_e32 v51, 0.5, v52
  140c: v_mad_legacy_f32 v47, 0x3faaaaab, -v47, 1.0 clamp    ; 0x3faaaaab=1.333333f
  1418: v_mul_legacy_f32_e32 v48, v50, v48
  141c: v_mul_legacy_f32_e32 v50, v51, v53
  1420: v_mul_legacy_f32_e32 v47, v48, v47
  1424: v_cmp_gt_f32_e32 vcc_lo, v50, v39
  1428: v_max_f32_e32 v39, v50, v39
  142c: v_cndmask_b32_e32 v27, v27, v49, vcc_lo
  1430: v_cmpx_lt_f32_e32 0, v47
  1434: s_cbranch_execz 76                                   ; -> L_1568
  1438: v_add_nc_u32_e32 v48, v49, v36
  143c: s_mov_b32 s1, 0xc083c5
  1444: v_cmp_lt_f32_e32 vcc_lo, v34, v35
  1448: v_add_f32_e32 v40, v47, v40
  144c: s_mov_b32 s18, exec_lo
  1450: v_mad_u32_u24 v48, v48, s1, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  145c: v_cndmask_b32_e32 v51, v35, v34, vcc_lo
  1460: v_rcp_f32_e32 v53, v40
  1464: v_lshrrev_b32_e32 v50, 12, v48
  1468: v_xor_b32_e32 v48, v50, v48
  146c: v_mad_u32_u24 v48, v48, s1, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  1478: v_lshrrev_b32_e32 v50, 12, v48
  147c: v_xor_b32_e32 v48, v50, v48
  1480: v_cndmask_b32_e64 v50, 0, 1, vcc_lo
  1488: v_cmp_lt_f32_e32 vcc_lo, v32, v51
  148c: v_mad_u32_u24 v48, v48, s1, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  1498: v_cndmask_b32_e64 v50, v50, 2, vcc_lo
  14a0: v_lshrrev_b32_e32 v51, 12, v48
  14a4: v_and_b32_e32 v48, 0xffffff, v48
  14ac: v_cmp_eq_u32_e64 s1, 1, v50
  14b4: v_xor_b32_e32 v48, v48, v51
  14b8: v_cndmask_b32_e64 v52, v35, v34, s1
  14c0: v_cvt_f32_u32_e32 v48, v48
  14c4: v_cndmask_b32_e32 v51, v52, v32, vcc_lo
  14c8: v_cmp_lt_f32_e32 vcc_lo, v30, v51
  14cc: v_mul_legacy_f32_e32 v51, 0x33800000, v48            ; 0x33800000=f16(0,0.23438)
  14d4: v_cndmask_b32_e64 v48, v50, 3, vcc_lo
  14dc: v_rcp_f32_e32 v50, v47
  14e0: v_cmp_eq_u32_e64 s1, 1, v48
  14e8: v_log_f32_e32 v52, v51
  14ec: v_cmp_eq_u32_e64 s2, 2, v48
  14f4: v_cndmask_b32_e64 v54, v35, v34, s1
  14fc: v_mul_legacy_f32_e32 v50, v52, v50
  1500: v_mul_legacy_f32_e32 v52, v47, v53
  1504: v_cndmask_b32_e64 v53, v54, v32, s2
  150c: v_exp_f32_e32 v50, v50
  1510: v_cmp_lt_f32_e64 s3, v51, v52
  1518: v_cndmask_b32_e32 v53, v53, v30, vcc_lo
  151c: v_cndmask_b32_e64 v37, v37, v49, s3
  1524: v_cmpx_gt_f32_e32 v50, v53
  1528: v_cmp_eq_u32_e64 s3, 0, v48
  1530: v_cndmask_b32_e64 v31, v31, v49, s1
  1538: v_cndmask_b32_e64 v29, v29, v49, s2
  1540: v_cndmask_b32_e32 v28, v28, v49, vcc_lo
  1544: v_cndmask_b32_e64 v34, v34, v47, s1
  154c: v_cndmask_b32_e64 v33, v33, v49, s3
  1554: v_cndmask_b32_e64 v35, v35, v47, s3
  155c: v_cndmask_b32_e64 v32, v32, v47, s2
  1564: v_cndmask_b32_e32 v30, v30, v47, vcc_lo
L_1568:
  1568: s_mov_b32 exec_lo, s17
  156c: s_mov_b32 s1, exec_lo
  1570: v_cmpx_lt_i32_e32 -1, v46
  1574: s_nop 0
  1578: s_andn2_b32 s30, s30, exec_lo
  157c: s_cbranch_scc0 4                                     ; -> L_1590
  1580: s_and_b32 exec_lo, s1, s30
  1584: s_add_i32 s21, s21, 1
  1588: s_cmp_ge_i32 s21, s98
  158c: s_cbranch_scc0 -196                                  ; -> L_1280
L_1590:
  1590: s_mov_b32 exec_lo, s9
  1594: s_nop 0
L_1598:
  1598: s_add_i32 s20, s20, 1
  159c: s_cmp_eq_u32 s20, 2
  15a0: s_cbranch_scc0 -223                                  ; -> L_1228
  15a4: s_nop 0
  15a8: s_add_i32 s19, s19, 1
  15ac: s_cmp_eq_u32 s19, 2
  15b0: s_cbranch_scc0 -229                                  ; -> L_1220
  15b4: s_mov_b32 s9, exec_lo
  15b8: v_cmpx_eq_f32_e32 0, v40
  15bc: s_cbranch_execz 0x1c1                                ; -> L_1cc4
  15c0: v_floor_f32_e32 v40, v20
  15c4: v_sub_f32_e32 v43, 0.5, v20
  15c8: s_cmp_eq_u32 s8, -1
  15cc: v_cvt_i32_f32_e32 v45, v20
  15d0: s_cselect_b32 s1, 1, 0
  15d4: v_add_f32_e32 v44, v43, v40
  15d8: v_cvt_i32_f32_e32 v43, v24
  15dc: v_mov_b32_e32 v40, 0
  15e0: s_cmp_lg_u32 s1, 1
  15e4: s_cselect_b32 vcc_lo, exec_lo, 0
  15e8: s_cbranch_vccnz 0xd8                                 ; -> L_194c
  15ec: v_floor_f32_e32 v40, v24
  15f0: v_sub_f32_e32 v46, 0.5, v24
  15f4: v_med3_i32 v47, v45, 0, v42
  15fc: s_mov_b32 s16, exec_lo
  1600: s_mov_b32 s30, exec_lo
  1604: s_mov_b32 s20, 0
  1608: v_add_f32_e32 v40, v46, v40
  160c: v_cmp_gt_f32_e32 vcc_lo, 0, v40
  1610: v_cndmask_b32_e64 v46, 0, -1, vcc_lo
  1618: v_cmp_lt_f32_e32 vcc_lo, 0, v40
  161c: v_add_co_ci_u32_e32 v40, vcc_lo, v46, v43, vcc_lo
  1620: v_mul_lo_u32 v46, s24, v47
  1628: v_med3_i32 v40, v40, 0, v41
  1630: v_add_nc_u32_e32 v46, v46, v40
  1634: v_mov_b32_e32 v40, 0
L_1638:
  1638: s_mul_i32 s1, s24, s20
  163c: s_mul_i32 s1, s1, s25
  1640: v_add_nc_u32_e32 v50, s1, v46
  1644: s_mov_b32 s1, exec_lo
  1648: s_waitcnt lgkmcnt(0)
  164c: buffer_load_dwordx3 v[47:49], v50, s[32:35], 0 idxen
  1654: s_waitcnt vmcnt(0)
  1658: v_cmpx_gt_f32_e32 0, v48
  165c: s_nop 0
  1660: s_andn2_b32 s30, s30, exec_lo
  1664: s_cbranch_scc0 0xb8                                  ; -> L_1948
  1668: s_and_b32 exec_lo, s1, s30
  166c: v_bfe_u32 v51, v47, 13, 13
  1674: v_and_b32_e32 v52, 0x1fff, v47
  167c: v_cvt_f32_ubyte1_e32 v53, v49
  1680: v_cvt_f32_ubyte0_e32 v54, v49
  1684: v_cvt_f32_ubyte2_e32 v49, v49
  1688: v_cvt_f32_u32_e32 v51, v51
  168c: v_cvt_f32_u32_e32 v52, v52
  1690: v_fma_f32 v53, 0x3c008081, v53, -1.0                 ; 0x3c008081=0.007843138f
  169c: v_fma_f32 v54, 0x3c008081, v54, -1.0                 ; 0x3c008081=0.007843138f
  16a8: v_fma_f32 v49, 0x3c008081, v49, -1.0                 ; 0x3c008081=0.007843138f
  16b4: v_add_f32_e32 v51, 0.5, v51
  16b8: v_add_f32_e32 v52, 0.5, v52
  16bc: v_mul_legacy_f32_e32 v55, v53, v53
  16c0: v_cvt_f32_u32_e32 v61, s25
  16c4: v_rcp_f32_e32 v62, v5
  16c8: v_mul_legacy_f32_e32 v51, s75, v51
  16cc: v_mul_legacy_f32_e32 v52, s74, v52
  16d0: v_fmac_f32_e32 v55, v54, v54
  16d4: v_cvt_f32_u32_e32 v59, s24
  16d8: v_fma_f32 v56, v51, -2.0, 1.0
  16e0: v_fma_f32 v57, v52, 2.0, -1.0
  16e8: v_fmac_f32_e32 v55, v49, v49
  16ec: v_fma_f32 v51, v61, v51, -v20
  16f4: v_fma_f32 v58, v56, s57, s58
  16fc: v_fma_f32 v60, s14, v56, s15
  1704: v_rsq_f32_e32 v55, v55
  1708: v_fma_f32 v56, s11, v56, s12
  1710: v_fma_f32 v52, v59, v52, -v24
  1718: v_fmac_f32_e32 v58, s56, v57
  171c: v_fmac_f32_e32 v60, s13, v57
  1720: v_mul_legacy_f32_e64 v51, |v51|, |v51|
  1728: v_fmac_f32_e32 v56, s10, v57
  172c: s_mov_b32 s18, exec_lo
  1730: v_mul_legacy_f32_e32 v58, v58, v48
  1734: v_mul_legacy_f32_e32 v57, v60, v48
  1738: v_mul_legacy_f32_e32 v53, v55, v53
  173c: v_mul_legacy_f32_e32 v56, v56, v48
  1740: v_mul_legacy_f32_e32 v54, v55, v54
  1744: v_fma_f32 v58, v58, v11, v38
  174c: v_fmac_f32_e64 v51, |v52|, |v52|
  1754: v_mul_legacy_f32_e32 v53, v53, v12
  1758: v_mul_legacy_f32_e32 v49, v49, v55
  175c: v_sub_f32_e32 v48, v48, v5
  1760: v_fmac_f32_e32 v58, v57, v12
  1764: v_mul_legacy_f32_e32 v51, 0xc038aa3b, v51            ; 0xc038aa3b=-2.88539f
  176c: v_fmac_f32_e32 v53, v54, v13
  1770: v_max_f32_e32 v54, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  1778: v_fmac_f32_e32 v58, v56, v13
  177c: v_exp_f32_e32 v51, v51
  1780: v_fmac_f32_e32 v53, v49, v11
  1784: v_mul_legacy_f32_e64 v52, |v58|, v62
  178c: v_max_f32_e32 v53, 0, v53
  1790: v_mul_legacy_f32_e32 v49, v52, v52
  1794: v_rcp_f32_e32 v52, v54
  1798: v_add_f32_e64 v54, |v48|, 1.0
  17a0: v_mul_legacy_f32_e32 v55, v53, v53
  17a4: v_mul_legacy_f32_e32 v49, 0xc8f42400, v49            ; 0xc8f42400=-500000f
  17ac: v_rcp_f32_e32 v54, v54
  17b0: v_mul_legacy_f32_e32 v51, v55, v51
  17b4: v_mul_legacy_f32_e64 v48, |v48|, v52
  17bc: v_exp_f32_e32 v49, v49
  17c0: v_max_f32_e32 v52, 0.5, v53
  17c4: v_mad_legacy_f32 v48, 0x3faaaaab, -v48, 1.0 clamp    ; 0x3faaaaab=1.333333f
  17d0: v_mul_legacy_f32_e32 v49, v51, v49
  17d4: v_mul_legacy_f32_e32 v51, v52, v54
  17d8: v_mul_legacy_f32_e32 v48, v49, v48
  17dc: v_cmp_gt_f32_e32 vcc_lo, v51, v39
  17e0: v_max_f32_e32 v39, v51, v39
  17e4: v_cndmask_b32_e32 v27, v27, v50, vcc_lo
  17e8: v_cmpx_lt_f32_e32 0, v48
  17ec: s_cbranch_execz 76                                   ; -> L_1920
  17f0: v_add_nc_u32_e32 v49, v50, v36
  17f4: s_mov_b32 s1, 0xc083c5
  17fc: v_cmp_lt_f32_e32 vcc_lo, v34, v35
  1800: v_add_f32_e32 v40, v48, v40
  1804: s_mov_b32 s19, exec_lo
  1808: v_mad_u32_u24 v49, v49, s1, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  1814: v_cndmask_b32_e32 v52, v35, v34, vcc_lo
  1818: v_rcp_f32_e32 v54, v40
  181c: v_lshrrev_b32_e32 v51, 12, v49
  1820: v_xor_b32_e32 v49, v51, v49
  1824: v_mad_u32_u24 v49, v49, s1, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  1830: v_lshrrev_b32_e32 v51, 12, v49
  1834: v_xor_b32_e32 v49, v51, v49
  1838: v_cndmask_b32_e64 v51, 0, 1, vcc_lo
  1840: v_cmp_lt_f32_e32 vcc_lo, v32, v52
  1844: v_mad_u32_u24 v49, v49, s1, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  1850: v_cndmask_b32_e64 v51, v51, 2, vcc_lo
  1858: v_lshrrev_b32_e32 v52, 12, v49
  185c: v_and_b32_e32 v49, 0xffffff, v49
  1864: v_cmp_eq_u32_e64 s1, 1, v51
  186c: v_xor_b32_e32 v49, v49, v52
  1870: v_cndmask_b32_e64 v53, v35, v34, s1
  1878: v_cvt_f32_u32_e32 v49, v49
  187c: v_cndmask_b32_e32 v52, v53, v32, vcc_lo
  1880: v_cmp_lt_f32_e32 vcc_lo, v30, v52
  1884: v_mul_legacy_f32_e32 v52, 0x33800000, v49            ; 0x33800000=f16(0,0.23438)
  188c: v_cndmask_b32_e64 v49, v51, 3, vcc_lo
  1894: v_rcp_f32_e32 v51, v48
  1898: v_cmp_eq_u32_e64 s1, 1, v49
  18a0: v_log_f32_e32 v53, v52
  18a4: v_cmp_eq_u32_e64 s2, 2, v49
  18ac: v_cndmask_b32_e64 v55, v35, v34, s1
  18b4: v_mul_legacy_f32_e32 v51, v53, v51
  18b8: v_mul_legacy_f32_e32 v53, v48, v54
  18bc: v_cndmask_b32_e64 v54, v55, v32, s2
  18c4: v_exp_f32_e32 v51, v51
  18c8: v_cmp_lt_f32_e64 s3, v52, v53
  18d0: v_cndmask_b32_e32 v54, v54, v30, vcc_lo
  18d4: v_cndmask_b32_e64 v37, v37, v50, s3
  18dc: v_cmpx_gt_f32_e32 v51, v54
  18e0: v_cmp_eq_u32_e64 s3, 0, v49
  18e8: v_cndmask_b32_e64 v31, v31, v50, s1
  18f0: v_cndmask_b32_e64 v29, v29, v50, s2
  18f8: v_cndmask_b32_e32 v28, v28, v50, vcc_lo
  18fc: v_cndmask_b32_e64 v34, v34, v48, s1
  1904: v_cndmask_b32_e64 v33, v33, v50, s3
  190c: v_cndmask_b32_e64 v35, v35, v48, s3
  1914: v_cndmask_b32_e64 v32, v32, v48, s2
  191c: v_cndmask_b32_e32 v30, v30, v48, vcc_lo
L_1920:
  1920: s_mov_b32 exec_lo, s18
  1924: s_mov_b32 s1, exec_lo
  1928: v_cmpx_lt_i32_e32 -1, v47
  192c: s_nop 0
  1930: s_andn2_b32 s30, s30, exec_lo
  1934: s_cbranch_scc0 4                                     ; -> L_1948
  1938: s_and_b32 exec_lo, s1, s30
  193c: s_add_i32 s20, s20, 1
  1940: s_cmp_ge_i32 s20, s98
  1944: s_cbranch_scc0 -196                                  ; -> L_1638
L_1948:
  1948: s_mov_b32 exec_lo, s16
L_194c:
  194c: s_mov_b32 s16, exec_lo
  1950: v_cmpx_eq_f32_e32 0, v40
  1954: s_cbranch_execz 0xdb                                 ; -> L_1cc4
  1958: s_cmp_eq_u32 s8, -1
  195c: s_cselect_b32 s1, 1, 0
  1960: s_cmp_lg_u32 s1, 1
  1964: s_cselect_b32 vcc_lo, exec_lo, 0
  1968: s_cbranch_vccnz 0xd6                                 ; -> L_1cc4
  196c: v_cmp_gt_f32_e32 vcc_lo, 0, v44
  1970: v_med3_i32 v41, v43, 0, v41
  1978: s_mov_b32 s8, exec_lo
  197c: s_mov_b32 s30, exec_lo
  1980: s_mov_b32 s20, 0
  1984: v_cndmask_b32_e64 v40, 0, -1, vcc_lo
  198c: v_cmp_lt_f32_e32 vcc_lo, 0, v44
  1990: v_add_co_ci_u32_e32 v40, vcc_lo, v40, v45, vcc_lo
  1994: v_med3_i32 v40, v40, 0, v42
  199c: v_mul_lo_u32 v40, s24, v40
  19a4: v_add_nc_u32_e32 v41, v40, v41
  19a8: v_mov_b32_e32 v40, 0
  19ac: s_nop 0
L_19b0:
  19b0: s_mul_i32 s1, s24, s20
  19b4: s_mul_i32 s1, s1, s25
  19b8: v_add_nc_u32_e32 v45, s1, v41
  19bc: s_mov_b32 s1, exec_lo
  19c0: s_waitcnt lgkmcnt(0)
  19c4: buffer_load_dwordx3 v[42:44], v45, s[32:35], 0 idxen
  19cc: s_waitcnt vmcnt(0)
  19d0: v_cmpx_gt_f32_e32 0, v43
  19d4: s_nop 0
  19d8: s_andn2_b32 s30, s30, exec_lo
  19dc: s_cbranch_scc0 0xb8                                  ; -> L_1cc0
  19e0: s_and_b32 exec_lo, s1, s30
  19e4: v_bfe_u32 v46, v42, 13, 13
  19ec: v_and_b32_e32 v47, 0x1fff, v42
  19f4: v_cvt_f32_ubyte1_e32 v48, v44
  19f8: v_cvt_f32_ubyte0_e32 v49, v44
  19fc: v_cvt_f32_ubyte2_e32 v44, v44
  1a00: v_cvt_f32_u32_e32 v46, v46
  1a04: v_cvt_f32_u32_e32 v47, v47
  1a08: v_fma_f32 v48, 0x3c008081, v48, -1.0                 ; 0x3c008081=0.007843138f
  1a14: v_fma_f32 v49, 0x3c008081, v49, -1.0                 ; 0x3c008081=0.007843138f
  1a20: v_fma_f32 v44, 0x3c008081, v44, -1.0                 ; 0x3c008081=0.007843138f
  1a2c: v_add_f32_e32 v46, 0.5, v46
  1a30: v_add_f32_e32 v47, 0.5, v47
  1a34: v_mul_legacy_f32_e32 v50, v48, v48
  1a38: v_cvt_f32_u32_e32 v56, s25
  1a3c: v_cvt_f32_u32_e32 v54, s24
  1a40: v_mul_legacy_f32_e32 v46, s75, v46
  1a44: v_mul_legacy_f32_e32 v47, s74, v47
  1a48: v_fmac_f32_e32 v50, v49, v49
  1a4c: v_rcp_f32_e32 v57, v5
  1a50: s_mov_b32 s18, exec_lo
  1a54: v_fma_f32 v51, v46, -2.0, 1.0
  1a5c: v_fma_f32 v52, v47, 2.0, -1.0
  1a64: v_fmac_f32_e32 v50, v44, v44
  1a68: v_fma_f32 v46, v56, v46, -v20
  1a70: v_fma_f32 v47, v54, v47, -v24
  1a78: v_fma_f32 v53, v51, s57, s58
  1a80: v_fma_f32 v55, s14, v51, s15
  1a88: v_rsq_f32_e32 v50, v50
  1a8c: v_fma_f32 v51, s11, v51, s12
  1a94: v_mul_legacy_f32_e64 v46, |v46|, |v46|
  1a9c: v_fmac_f32_e32 v53, s56, v52
  1aa0: v_fmac_f32_e32 v55, s13, v52
  1aa4: v_fmac_f32_e32 v51, s10, v52
  1aa8: v_fmac_f32_e64 v46, |v47|, |v47|
  1ab0: v_mul_legacy_f32_e32 v53, v53, v43
  1ab4: v_mul_legacy_f32_e32 v52, v55, v43
  1ab8: v_mul_legacy_f32_e32 v48, v50, v48
  1abc: v_mul_legacy_f32_e32 v51, v51, v43
  1ac0: v_mul_legacy_f32_e32 v49, v50, v49
  1ac4: v_fma_f32 v53, v53, v11, v38
  1acc: v_mul_legacy_f32_e32 v44, v44, v50
  1ad0: v_mul_legacy_f32_e32 v48, v48, v12
  1ad4: v_mul_legacy_f32_e32 v46, 0xc038aa3b, v46            ; 0xc038aa3b=-2.88539f
  1adc: v_sub_f32_e32 v43, v43, v5
  1ae0: v_fmac_f32_e32 v53, v52, v12
  1ae4: v_fmac_f32_e32 v48, v49, v13
  1ae8: v_max_f32_e32 v49, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  1af0: v_exp_f32_e32 v46, v46
  1af4: v_fmac_f32_e32 v53, v51, v13
  1af8: v_fmac_f32_e32 v48, v44, v11
  1afc: v_mul_legacy_f32_e64 v47, |v53|, v57
  1b04: v_max_f32_e32 v48, 0, v48
  1b08: v_mul_legacy_f32_e32 v44, v47, v47
  1b0c: v_rcp_f32_e32 v47, v49
  1b10: v_add_f32_e64 v49, |v43|, 1.0
  1b18: v_mul_legacy_f32_e32 v50, v48, v48
  1b1c: v_mul_legacy_f32_e32 v44, 0xc8f42400, v44            ; 0xc8f42400=-500000f
  1b24: v_rcp_f32_e32 v49, v49
  1b28: v_mul_legacy_f32_e32 v46, v50, v46
  1b2c: v_mul_legacy_f32_e64 v43, |v43|, v47
  1b34: v_exp_f32_e32 v44, v44
  1b38: v_max_f32_e32 v47, 0.5, v48
  1b3c: v_mad_legacy_f32 v43, 0x3faaaaab, -v43, 1.0 clamp    ; 0x3faaaaab=1.333333f
  1b48: v_mul_legacy_f32_e32 v44, v46, v44
  1b4c: v_mul_legacy_f32_e32 v46, v47, v49
  1b50: v_mul_legacy_f32_e32 v43, v44, v43
  1b54: v_cmp_gt_f32_e32 vcc_lo, v46, v39
  1b58: v_max_f32_e32 v39, v46, v39
  1b5c: v_cndmask_b32_e32 v27, v27, v45, vcc_lo
  1b60: v_cmpx_lt_f32_e32 0, v43
  1b64: s_cbranch_execz 76                                   ; -> L_1c98
  1b68: v_add_nc_u32_e32 v44, v45, v36
  1b6c: s_mov_b32 s1, 0xc083c5
  1b74: v_cmp_lt_f32_e32 vcc_lo, v34, v35
  1b78: v_add_f32_e32 v40, v43, v40
  1b7c: s_mov_b32 s19, exec_lo
  1b80: v_mad_u32_u24 v44, v44, s1, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  1b8c: v_cndmask_b32_e32 v47, v35, v34, vcc_lo
  1b90: v_rcp_f32_e32 v49, v40
  1b94: v_lshrrev_b32_e32 v46, 12, v44
  1b98: v_xor_b32_e32 v44, v46, v44
  1b9c: v_mad_u32_u24 v44, v44, s1, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  1ba8: v_lshrrev_b32_e32 v46, 12, v44
  1bac: v_xor_b32_e32 v44, v46, v44
  1bb0: v_cndmask_b32_e64 v46, 0, 1, vcc_lo
  1bb8: v_cmp_lt_f32_e32 vcc_lo, v32, v47
  1bbc: v_mad_u32_u24 v44, v44, s1, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  1bc8: v_cndmask_b32_e64 v46, v46, 2, vcc_lo
  1bd0: v_lshrrev_b32_e32 v47, 12, v44
  1bd4: v_and_b32_e32 v44, 0xffffff, v44
  1bdc: v_cmp_eq_u32_e64 s1, 1, v46
  1be4: v_xor_b32_e32 v44, v44, v47
  1be8: v_cndmask_b32_e64 v48, v35, v34, s1
  1bf0: v_cvt_f32_u32_e32 v44, v44
  1bf4: v_cndmask_b32_e32 v47, v48, v32, vcc_lo
  1bf8: v_cmp_lt_f32_e32 vcc_lo, v30, v47
  1bfc: v_mul_legacy_f32_e32 v47, 0x33800000, v44            ; 0x33800000=f16(0,0.23438)
  1c04: v_cndmask_b32_e64 v44, v46, 3, vcc_lo
  1c0c: v_rcp_f32_e32 v46, v43
  1c10: v_cmp_eq_u32_e64 s1, 1, v44
  1c18: v_log_f32_e32 v48, v47
  1c1c: v_cmp_eq_u32_e64 s2, 2, v44
  1c24: v_cndmask_b32_e64 v50, v35, v34, s1
  1c2c: v_mul_legacy_f32_e32 v46, v48, v46
  1c30: v_mul_legacy_f32_e32 v48, v43, v49
  1c34: v_cndmask_b32_e64 v49, v50, v32, s2
  1c3c: v_exp_f32_e32 v46, v46
  1c40: v_cmp_lt_f32_e64 s3, v47, v48
  1c48: v_cndmask_b32_e32 v49, v49, v30, vcc_lo
  1c4c: v_cndmask_b32_e64 v37, v37, v45, s3
  1c54: v_cmpx_gt_f32_e32 v46, v49
  1c58: v_cmp_eq_u32_e64 s3, 0, v44
  1c60: v_cndmask_b32_e64 v31, v31, v45, s1
  1c68: v_cndmask_b32_e64 v29, v29, v45, s2
  1c70: v_cndmask_b32_e32 v28, v28, v45, vcc_lo
  1c74: v_cndmask_b32_e64 v34, v34, v43, s1
  1c7c: v_cndmask_b32_e64 v33, v33, v45, s3
  1c84: v_cndmask_b32_e64 v35, v35, v43, s3
  1c8c: v_cndmask_b32_e64 v32, v32, v43, s2
  1c94: v_cndmask_b32_e32 v30, v30, v43, vcc_lo
L_1c98:
  1c98: s_mov_b32 exec_lo, s18
  1c9c: s_mov_b32 s1, exec_lo
  1ca0: v_cmpx_lt_i32_e32 -1, v42
  1ca4: s_nop 0
  1ca8: s_andn2_b32 s30, s30, exec_lo
  1cac: s_cbranch_scc0 4                                     ; -> L_1cc0
  1cb0: s_and_b32 exec_lo, s1, s30
  1cb4: s_add_i32 s20, s20, 1
  1cb8: s_cmp_ge_i32 s20, s98
  1cbc: s_cbranch_scc0 -196                                  ; -> L_19b0
L_1cc0:
  1cc0: s_mov_b32 exec_lo, s8
L_1cc4:
  1cc4: s_mov_b32 exec_lo, s9
  1cc8: s_load_dwordx8 s[8:15], s[4:5], 0xc80
  1cd0: v_add_nc_u32_e32 v20, 1, v0
  1cd4: v_add_nc_u32_e32 v36, -1, v0
  1cd8: v_add_nc_u32_e32 v24, 1, v1
  1cdc: v_add_nc_u32_e32 v39, -1, v1
  1ce0: v_cmp_eq_f32_e64 s1, 0, v40
  1ce8: s_waitcnt lgkmcnt(0)
  1cec: image_load v[41:43], [v20,v1], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1cf8: image_load v[44:46], [v36,v1], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1d04: image_load v[47:49], [v0,v24], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1d10: image_load v[50:52], [v0,v39], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1d1c: image_load v[53:55], v[0:1], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1d24: v_nop
  1d28: s_mov_b32 s12, exec_lo
  1d2c: s_waitcnt vmcnt(4)
  1d30: v_fma_f32 v36, v42, 2.0, -1.0
  1d38: s_waitcnt vmcnt(3)
  1d3c: v_fma_f32 v38, v45, 2.0, -1.0
  1d44: v_fma_f32 v39, v41, 2.0, -1.0
  1d4c: v_fma_f32 v42, v43, 2.0, -1.0
  1d54: s_waitcnt vmcnt(2)
  1d58: v_fma_f32 v43, v48, 2.0, -1.0
  1d60: v_mul_legacy_f32_e32 v41, v12, v36
  1d64: v_fma_f32 v44, v44, 2.0, -1.0
  1d6c: v_mul_legacy_f32_e32 v45, v12, v38
  1d70: s_waitcnt vmcnt(1)
  1d74: v_fma_f32 v48, v51, 2.0, -1.0
  1d7c: v_fma_f32 v46, v46, 2.0, -1.0
  1d84: v_fmac_f32_e32 v41, v13, v39
  1d88: v_fma_f32 v47, v47, 2.0, -1.0
  1d90: v_fmac_f32_e32 v45, v13, v44
  1d94: v_mul_legacy_f32_e32 v51, v12, v43
  1d98: s_waitcnt vmcnt(0)
  1d9c: v_fma_f32 v53, v53, 2.0, -1.0
  1da4: v_fmac_f32_e32 v41, v11, v42
  1da8: v_fma_f32 v55, v55, 2.0, -1.0
  1db0: v_fmac_f32_e32 v45, v11, v46
  1db4: v_fmac_f32_e32 v51, v13, v47
  1db8: v_cmp_lt_f32_e32 vcc_lo, 0, v41
  1dbc: v_fma_f32 v41, v49, 2.0, -1.0
  1dc4: v_fma_f32 v49, v50, 2.0, -1.0
  1dcc: v_mul_legacy_f32_e32 v50, v12, v48
  1dd0: v_cndmask_b32_e64 v56, 0, 1.0, vcc_lo
  1dd8: v_cmp_lt_f32_e32 vcc_lo, 0, v45
  1ddc: v_fma_f32 v45, v52, 2.0, -1.0
  1de4: v_fmac_f32_e32 v50, v13, v49
  1de8: v_fmac_f32_e32 v51, v11, v41
  1dec: v_fma_f32 v52, v54, 2.0, -1.0
  1df4: v_cndmask_b32_e64 v54, 0, 1.0, vcc_lo
  1dfc: v_fma_f32 v57, 0x3f4ccccd, v56, 1.0                  ; 0x3f4ccccd=0.8f
  1e08: v_fmac_f32_e32 v50, v11, v45
  1e0c: v_cmp_lt_f32_e32 vcc_lo, 0, v51
  1e10: v_mul_legacy_f32_e32 v51, v36, v36
  1e14: v_mul_legacy_f32_e32 v58, v52, v52
  1e18: v_mul_legacy_f32_e32 v56, 0x3f4ccccd, v56            ; 0x3f4ccccd=0.8f
  1e20: v_fmac_f32_e32 v57, 0x3f4ccccd, v54                  ; 0x3f4ccccd=0.8f
  1e28: v_cndmask_b32_e64 v59, 0, 1.0, vcc_lo
  1e30: v_cmp_lt_f32_e32 vcc_lo, 0, v50
  1e34: v_fmac_f32_e32 v58, v53, v53
  1e38: v_fmac_f32_e32 v51, v39, v39
  1e3c: v_mul_legacy_f32_e32 v50, v38, v38
  1e40: v_fmac_f32_e32 v52, v56, v36
  1e44: v_mul_legacy_f32_e32 v36, 0x3f4ccccd, v54            ; 0x3f4ccccd=0.8f
  1e4c: v_cndmask_b32_e64 v60, 0, 1.0, vcc_lo
  1e54: v_fmac_f32_e32 v57, 0x3f4ccccd, v59                  ; 0x3f4ccccd=0.8f
  1e5c: v_fmac_f32_e32 v53, v56, v39
  1e60: v_fmac_f32_e32 v50, v44, v44
  1e64: v_mul_legacy_f32_e32 v54, v43, v43
  1e68: v_fmac_f32_e32 v51, v42, v42
  1e6c: v_fmac_f32_e32 v57, 0x3f4ccccd, v60                  ; 0x3f4ccccd=0.8f
  1e74: v_fmac_f32_e32 v58, v55, v55
  1e78: v_fmac_f32_e32 v52, v36, v38
  1e7c: v_mul_legacy_f32_e32 v38, 0x3f4ccccd, v59            ; 0x3f4ccccd=0.8f
  1e84: v_fmac_f32_e32 v53, v36, v44
  1e88: v_fmac_f32_e32 v55, v56, v42
  1e8c: v_fmac_f32_e32 v54, v47, v47
  1e90: v_mul_legacy_f32_e32 v39, v48, v48
  1e94: v_sqrt_f32_e32 v51, v51
  1e98: v_fmac_f32_e32 v50, v46, v46
  1e9c: v_fmac_f32_e32 v52, v38, v43
  1ea0: v_mul_legacy_f32_e32 v42, 0x3f4ccccd, v60            ; 0x3f4ccccd=0.8f
  1ea8: v_fmac_f32_e32 v39, v49, v49
  1eac: v_sqrt_f32_e32 v44, v58
  1eb0: v_fmac_f32_e32 v55, v36, v46
  1eb4: v_fmac_f32_e32 v53, v38, v47
  1eb8: v_fmac_f32_e32 v54, v41, v41
  1ebc: v_fmac_f32_e32 v52, v42, v48
  1ec0: v_rcp_f32_e32 v57, v57
  1ec4: v_fmac_f32_e32 v55, v38, v41
  1ec8: v_fmac_f32_e32 v39, v45, v45
  1ecc: v_fmac_f32_e32 v53, v42, v49
  1ed0: v_cmp_ne_u32_e32 vcc_lo, -1, v37
  1ed4: v_sqrt_f32_e32 v43, v50
  1ed8: v_fmac_f32_e32 v44, v56, v51
  1edc: v_fmac_f32_e32 v55, v42, v45
  1ee0: v_cndmask_b32_e32 v27, v27, v37, vcc_lo
  1ee4: v_sqrt_f32_e32 v47, v54
  1ee8: v_mul_legacy_f32_e32 v41, v52, v57
  1eec: v_mov_b32_e32 v37, v11
  1ef0: v_fmac_f32_e32 v44, v36, v43
  1ef4: v_sqrt_f32_e32 v39, v39
  1ef8: v_mul_legacy_f32_e32 v36, v53, v57
  1efc: v_mul_legacy_f32_e32 v43, v41, v41
  1f00: v_fmac_f32_e32 v44, v38, v47
  1f04: v_mul_legacy_f32_e32 v38, v55, v57
  1f08: v_fmac_f32_e32 v43, v36, v36
  1f0c: v_fmac_f32_e32 v44, v42, v39
  1f10: v_fmac_f32_e32 v43, v38, v38
  1f14: v_mul_legacy_f32_e32 v39, v44, v57
  1f18: v_rsq_f32_e32 v44, v43
  1f1c: v_mul_legacy_f32_e32 v41, v39, v41
  1f20: v_mul_legacy_f32_e32 v47, v39, v36
  1f24: v_mul_legacy_f32_e32 v38, v39, v38
  1f28: v_mov_b32_e32 v39, v12
  1f2c: v_mul_legacy_f32_e32 v43, v41, v44
  1f30: v_mul_legacy_f32_e32 v42, v47, v44
  1f34: v_mul_legacy_f32_e32 v46, v38, v44
  1f38: v_mov_b32_e32 v38, v13
  1f3c: v_mov_b32_e32 v44, -1.0
  1f40: v_mul_legacy_f32_e32 v36, v43, v43
  1f44: v_fmac_f32_e32 v36, v42, v42
  1f48: v_fmac_f32_e32 v36, v46, v46
  1f4c: v_sqrt_f32_e32 v36, v36
  1f50: v_mov_b32_e32 v40, v36
  1f54: v_cmpx_gt_f32_e32 1.0, v36
  1f58: s_cbranch_execz 80                                   ; -> L_209c
  1f5c: s_load_dwordx4 s[8:11], s[96:97], 0x220
  1f64: v_rcp_f32_e32 v37, v5
  1f68: s_waitcnt lgkmcnt(0)
  1f6c: s_buffer_load_dword s2, s[8:11], 84
  1f74: s_waitcnt lgkmcnt(0)
  1f78: v_mul_legacy_f32_e64 v38, 0x3d4ccccd, s2             ; 0x3d4ccccd=0.05f
  1f84: v_mul_legacy_f32_e32 v38, s73, v38
  1f88: v_mul_legacy_f32_e64 v37, v38, v37 clamp
  1f90: s_and_saveexec_b32 s0, s0
  1f94: s_cbranch_execz 4                                    ; -> L_1fa8
  1f98: s_buffer_load_dword s2, s[48:51], 0xe4
  1fa0: s_waitcnt lgkmcnt(0)
  1fa4: v_mov_b32_e32 v38, s2
L_1fa8:
  1fa8: s_andn2_b32 exec_lo, s0, exec_lo
  1fac: s_cbranch_execz 4                                    ; -> L_1fc0
  1fb0: s_buffer_load_dword s2, s[48:51], 0x1fc
  1fb8: s_waitcnt lgkmcnt(0)
  1fbc: v_mov_b32_e32 v38, s2
L_1fc0:
  1fc0: s_mov_b32 exec_lo, s0
  1fc4: s_buffer_load_dwordx2 s[2:3], s[48:51], 0xdc
  1fcc: v_log_f32_e32 v39, v36
  1fd0: s_waitcnt lgkmcnt(0)
  1fd4: v_subrev_f32_e32 v38, s3, v38
  1fd8: v_fma_f32 v37, v38, v37, s3
  1fe0: v_mul_legacy_f32_e32 v37, v37, v39
  1fe4: v_exp_f32_e32 v40, v37
  1fe8: v_mov_b32_e32 v37, s2
  1fec: s_and_saveexec_b32 s0, s28
  1ff0: s_cbranch_execz 9                                    ; -> L_2018
  1ff4: s_buffer_load_dword s3, s[48:51], 0xf8
  1ffc: v_add_f32_e64 v39, v25, v25 clamp
  2004: s_waitcnt lgkmcnt(0)
  2008: v_sub_f32_e64 v37, s3, s2
  2010: v_fma_f32 v37, v37, v39, s2
L_2018:
  2018: s_mov_b32 exec_lo, s0
  201c: v_add_f32_e32 v39, -1.0, v40
  2020: v_mov_b32_e32 v38, v13
  2024: s_mov_b32 s0, exec_lo
  2028: v_fma_f32 v25, v37, v39, 1.0
  2030: v_mov_b32_e32 v37, v11
  2034: v_mov_b32_e32 v39, v12
  2038: v_cmpx_lt_f32_e32 0, v25
  203c: s_cbranch_execz 20                                   ; -> L_2090
  2040: v_rcp_f32_e32 v37, v40
  2044: v_mul_legacy_f32_e32 v39, v43, v37
  2048: v_fma_f32 v38, v37, -v43, v12
  2050: v_mul_legacy_f32_e32 v43, v42, v37
  2054: v_fma_f32 v42, v37, -v42, v13
  205c: v_mul_legacy_f32_e32 v44, v46, v37
  2060: v_fma_f32 v47, v37, -v46, v11
  2068: v_fmac_f32_e32 v39, v38, v25
  206c: v_fmac_f32_e32 v43, v42, v25
  2070: v_fmac_f32_e32 v44, v47, v25
  2074: v_mul_legacy_f32_e32 v38, v39, v39
  2078: v_fmac_f32_e32 v38, v43, v43
  207c: v_fmac_f32_e32 v38, v44, v44
  2080: v_rsq_f32_e32 v37, v38
  2084: v_mul_legacy_f32_e32 v38, v37, v43
  2088: v_mul_legacy_f32_e32 v39, v39, v37
  208c: v_mul_legacy_f32_e32 v37, v44, v37
L_2090:
  2090: s_mov_b32 exec_lo, s0
  2094: v_sub_f32_e64 v44, 1.0, v25 clamp
L_209c:
  209c: s_mov_b32 exec_lo, s12
  20a0: v_mul_legacy_f32_e32 v43, v44, v44
  20a4: v_fma_f32 v49, -v44, v44, 1.0
  20ac: v_mul_legacy_f32_e32 v45, 0x40060a92, v38            ; 0x40060a92=2.094395f
  20b4: v_mul_legacy_f32_e32 v41, 0x40060a92, v39            ; 0x40060a92=2.094395f
  20bc: v_mul_legacy_f32_e32 v42, 0x40060a92, v37            ; 0x40060a92=2.094395f
  20c4: v_fma_f32 v25, -v43, v44, 1.0
  20cc: v_add_f32_e32 v44, v49, v49
  20d0: v_fma_f32 v43, -v43, v43, 1.0
  20d8: s_load_dwordx4 s[8:11], s[4:5], 0x420
  20e0: v_mul_legacy_f32_e32 v50, v37, v37
  20e4: v_mul_legacy_f32_e32 v47, 0x3efa2a1c, v25            ; 0x3efa2a1c=0.4886025f
  20ec: s_mov_b32 s0, 0x3f3e3d5e                             ; 0x3f3e3d5e=0.7431239f
  20f4: v_fma_f32 v46, 0x40400000, v43, -v44                 ; 0x40400000=3f
  2100: v_mul_legacy_f32_e32 v43, 0x3f5bab7e, v38            ; 0x3f5bab7e=0.8580855f
  2108: v_mov_b32_e32 v48, 0
  210c: v_mul_legacy_f32_e32 v25, v45, v47
  2110: v_mul_legacy_f32_e32 v41, v41, v47
  2114: v_mul_legacy_f32_e32 v42, v42, v47
  2118: v_mul_legacy_f32_e32 v44, v43, v37
  211c: v_mul_legacy_f32_e32 v47, 0x3f5bab7e, v39            ; 0x3f5bab7e=0.8580855f
  2124: v_mul_legacy_f32_e32 v43, v43, v39
  2128: v_fma_f32 v50, v50, s0, 0xbe7da728                   ; 0xbe7da728=-0.247708f
  2134: v_mul_legacy_f32_e32 v49, 0x3f62dfc6, v49            ; 0x3f62dfc6=0.886227f
  213c: v_mul_legacy_f32_e32 v45, v44, v46
  2140: v_mul_legacy_f32_e32 v44, v39, v39
  2144: v_mul_legacy_f32_e32 v47, v47, v37
  2148: v_mul_legacy_f32_e32 v43, v43, v46
  214c: v_mov_b32_e32 v51, v48
  2150: v_mov_b32_e32 v52, v48
  2154: v_fma_f32 v44, v38, v38, -v44
  215c: v_mul_legacy_f32_e32 v47, v47, v46
  2160: v_mov_b32_e32 v53, v35
  2164: s_mov_b32 s3, 0
  2168: v_mul_legacy_f32_e32 v44, 0x3edbab7e, v44            ; 0x3edbab7e=0.4290428f
  2170: v_mul_legacy_f32_e32 v44, v44, v46
  2174: v_mul_legacy_f32_e32 v46, v50, v46
  2178: v_mov_b32_e32 v50, v48
  217c: s_nop 0
L_2180:
  2180: s_mov_b32 s0, exec_lo
  2184: v_cmpx_lt_f32_e32 0, v53
  2188: s_cbranch_execz 99                                   ; -> L_2318
  218c: s_nop 0
  2190: s_cmp_eq_u32 s3, 2
  2194: s_cselect_b32 s2, exec_lo, 0
  2198: s_cmp_eq_u32 s3, 3
  219c: v_cndmask_b32_e64 v54, v33, v29, s2
  21a4: s_cselect_b32 s2, exec_lo, 0
  21a8: v_cndmask_b32_e64 v54, v54, v28, s2
  21b0: s_mov_b32 s2, exec_lo
  21b4: v_cmpx_ne_u32_e32 -1, v54
  21b8: s_cbranch_execz 87                                   ; -> L_2318
  21bc: s_nop 0
  21c0: s_waitcnt lgkmcnt(0)
  21c4: s_nop 0
  21c8: s_nop 0
  21cc: buffer_load_dwordx4 v[55:58], v54, s[8:11], 0 idxen
  21d4: buffer_load_dwordx4 v[59:62], v54, s[8:11], 0 idxen offset:16
  21dc: buffer_load_dwordx4 v[63:66], v54, s[8:11], 0 idxen offset:32
  21e4: buffer_load_dwordx2 v[67:68], v54, s[8:11], 0 idxen offset:48
  21ec: v_add_f32_e32 v48, v53, v48
  21f0: s_waitcnt vmcnt(3)
  21f4: v_fma_mix_f32 v54, v55, v49, 0 op_sel_hi:[1,0,0]
  21fc: v_fma_mix_f32 v55, v55, v49, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2204: v_fma_mix_f32 v69, v56, v49, 0 op_sel_hi:[1,0,0]
  220c: v_fma_mix_f32 v54, v56, v25, v54 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2214: v_fma_mix_f32 v55, v57, v41, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  221c: v_fma_mix_f32 v56, v58, v41, v69 op_sel_hi:[1,0,0]
  2224: v_fma_mix_f32 v54, v57, v41, v54 op_sel_hi:[1,0,0]
  222c: v_fma_mix_f32 v55, v58, v25, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2234: s_waitcnt vmcnt(2)
  2238: v_fma_mix_f32 v56, v60, v42, v56 op_sel_hi:[1,0,0]
  2240: v_fma_mix_f32 v54, v59, v42, v54 op_sel_hi:[1,0,0]
  2248: v_fma_mix_f32 v55, v59, v42, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2250: v_fma_mix_f32 v56, v60, v25, v56 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2258: v_fma_mix_f32 v54, v61, v45, v54 op_sel_hi:[1,0,0]
  2260: v_fma_mix_f32 v55, v61, v45, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2268: v_fma_mix_f32 v56, v62, v45, v56 op_sel_hi:[1,0,0]
  2270: v_fma_mix_f32 v54, v62, v44, v54 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2278: s_waitcnt vmcnt(1)
  227c: v_fma_mix_f32 v55, v63, v47, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2284: v_fma_mix_f32 v56, v64, v47, v56 op_sel_hi:[1,0,0]
  228c: v_fma_mix_f32 v54, v63, v47, v54 op_sel_hi:[1,0,0]
  2294: v_fma_mix_f32 v55, v64, v44, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  229c: v_fma_mix_f32 v56, v66, v43, v56 op_sel_hi:[1,0,0]
  22a4: v_fma_mix_f32 v54, v65, v43, v54 op_sel_hi:[1,0,0]
  22ac: v_fma_mix_f32 v55, v65, v43, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  22b4: v_fma_mix_f32 v56, v66, v44, v56 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  22bc: s_waitcnt vmcnt(0)
  22c0: v_fma_mix_f32 v54, v67, v46, v54 op_sel_hi:[1,0,0]
  22c8: v_fma_mix_f32 v55, v67, v46, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  22d0: v_fma_mix_f32 v56, v68, v46, v56 op_sel_hi:[1,0,0]
  22d8: v_max_f32_e32 v54, 0, v54
  22dc: v_max_f32_e32 v55, 0, v55
  22e0: v_max_f32_e32 v56, 0, v56
  22e4: v_sqrt_f32_e32 v57, v54
  22e8: v_cmp_lt_f32_e32 vcc_lo, 1.0, v54
  22ec: v_sqrt_f32_e32 v58, v55
  22f0: v_cndmask_b32_e32 v54, v54, v57, vcc_lo
  22f4: v_cmp_lt_f32_e32 vcc_lo, 1.0, v55
  22f8: v_sqrt_f32_e32 v59, v56
  22fc: v_fmac_f32_e32 v52, v54, v53
  2300: v_cndmask_b32_e32 v55, v55, v58, vcc_lo
  2304: v_cmp_lt_f32_e32 vcc_lo, 1.0, v56
  2308: v_fmac_f32_e32 v51, v55, v53
  230c: v_cndmask_b32_e32 v56, v56, v59, vcc_lo
  2310: v_fmac_f32_e32 v50, v56, v53
  2314: s_nop 0
L_2318:
  2318: s_mov_b32 exec_lo, s0
  231c: s_add_i32 s0, s3, 1
  2320: s_mov_b32 s2, exec_lo
  2324: s_cmp_eq_u32 s0, 2
  2328: s_cselect_b32 s3, exec_lo, 0
  232c: s_cmp_eq_u32 s0, 3
  2330: v_cndmask_b32_e64 v53, v34, v32, s3
  2338: s_cselect_b32 s12, exec_lo, 0
  233c: v_cndmask_b32_e64 v53, v53, v30, s12
  2344: v_cmpx_lt_f32_e32 0, v53
  2348: s_cbranch_execz 95                                   ; -> L_24c8
  234c: s_nop 0
  2350: v_cndmask_b32_e64 v54, v31, v29, s3
  2358: s_mov_b32 s3, exec_lo
  235c: v_cndmask_b32_e64 v54, v54, v28, s12
  2364: v_cmpx_ne_u32_e32 -1, v54
  2368: s_cbranch_execz 87                                   ; -> L_24c8
  236c: s_nop 0
  2370: s_waitcnt lgkmcnt(0)
  2374: s_nop 0
  2378: s_nop 0
  237c: buffer_load_dwordx4 v[55:58], v54, s[8:11], 0 idxen
  2384: buffer_load_dwordx4 v[59:62], v54, s[8:11], 0 idxen offset:16
  238c: buffer_load_dwordx4 v[63:66], v54, s[8:11], 0 idxen offset:32
  2394: buffer_load_dwordx2 v[67:68], v54, s[8:11], 0 idxen offset:48
  239c: v_add_f32_e32 v48, v53, v48
  23a0: s_waitcnt vmcnt(3)
  23a4: v_fma_mix_f32 v54, v55, v49, 0 op_sel_hi:[1,0,0]
  23ac: v_fma_mix_f32 v55, v55, v49, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  23b4: v_fma_mix_f32 v69, v56, v49, 0 op_sel_hi:[1,0,0]
  23bc: v_fma_mix_f32 v54, v56, v25, v54 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  23c4: v_fma_mix_f32 v55, v57, v41, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  23cc: v_fma_mix_f32 v56, v58, v41, v69 op_sel_hi:[1,0,0]
  23d4: v_fma_mix_f32 v54, v57, v41, v54 op_sel_hi:[1,0,0]
  23dc: v_fma_mix_f32 v55, v58, v25, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  23e4: s_waitcnt vmcnt(2)
  23e8: v_fma_mix_f32 v56, v60, v42, v56 op_sel_hi:[1,0,0]
  23f0: v_fma_mix_f32 v54, v59, v42, v54 op_sel_hi:[1,0,0]
  23f8: v_fma_mix_f32 v55, v59, v42, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2400: v_fma_mix_f32 v56, v60, v25, v56 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2408: v_fma_mix_f32 v54, v61, v45, v54 op_sel_hi:[1,0,0]
  2410: v_fma_mix_f32 v55, v61, v45, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2418: v_fma_mix_f32 v56, v62, v45, v56 op_sel_hi:[1,0,0]
  2420: v_fma_mix_f32 v54, v62, v44, v54 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2428: s_waitcnt vmcnt(1)
  242c: v_fma_mix_f32 v55, v63, v47, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2434: v_fma_mix_f32 v56, v64, v47, v56 op_sel_hi:[1,0,0]
  243c: v_fma_mix_f32 v54, v63, v47, v54 op_sel_hi:[1,0,0]
  2444: v_fma_mix_f32 v55, v64, v44, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  244c: v_fma_mix_f32 v56, v66, v43, v56 op_sel_hi:[1,0,0]
  2454: v_fma_mix_f32 v54, v65, v43, v54 op_sel_hi:[1,0,0]
  245c: v_fma_mix_f32 v55, v65, v43, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2464: v_fma_mix_f32 v56, v66, v44, v56 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  246c: s_waitcnt vmcnt(0)
  2470: v_fma_mix_f32 v54, v67, v46, v54 op_sel_hi:[1,0,0]
  2478: v_fma_mix_f32 v55, v67, v46, v55 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2480: v_fma_mix_f32 v56, v68, v46, v56 op_sel_hi:[1,0,0]
  2488: v_max_f32_e32 v54, 0, v54
  248c: v_max_f32_e32 v55, 0, v55
  2490: v_max_f32_e32 v56, 0, v56
  2494: v_sqrt_f32_e32 v57, v54
  2498: v_cmp_lt_f32_e32 vcc_lo, 1.0, v54
  249c: v_sqrt_f32_e32 v58, v55
  24a0: v_cndmask_b32_e32 v54, v54, v57, vcc_lo
  24a4: v_cmp_lt_f32_e32 vcc_lo, 1.0, v55
  24a8: v_sqrt_f32_e32 v59, v56
  24ac: v_fmac_f32_e32 v52, v54, v53
  24b0: v_cndmask_b32_e32 v55, v55, v58, vcc_lo
  24b4: v_cmp_lt_f32_e32 vcc_lo, 1.0, v56
  24b8: v_fmac_f32_e32 v51, v55, v53
  24bc: v_cndmask_b32_e32 v56, v56, v59, vcc_lo
  24c0: v_fmac_f32_e32 v50, v56, v53
  24c4: s_nop 0
L_24c8:
  24c8: s_mov_b32 exec_lo, s2
  24cc: s_add_i32 s3, s0, 1
  24d0: s_cmp_eq_u32 s3, 3
  24d4: s_cselect_b32 s0, exec_lo, 0
  24d8: s_cmp_eq_u32 s3, 4
  24dc: v_cndmask_b32_e64 v53, v32, v30, s0
  24e4: s_cbranch_scc0 -218                                  ; -> L_2180
  24e8: s_load_dwordx4 s[36:39], s[4:5], 0x2e0
  24f0: s_mov_b32 s0, exec_lo
  24f4: v_cmpx_lt_f32_e32 0, v48
  24f8: s_cbranch_execz 26                                   ; -> L_2564
  24fc: v_rcp_f32_e32 v25, v48
  2500: s_waitcnt lgkmcnt(0)
  2504: s_buffer_load_dword s2, s[36:39], null
  250c: v_mul_legacy_f32_e32 v41, v52, v25
  2510: v_mul_legacy_f32_e32 v42, v51, v25
  2514: v_mul_legacy_f32_e32 v47, v50, v25
  2518: v_mul_legacy_f32_e32 v43, v41, v41
  251c: v_cmp_lt_f32_e32 vcc_lo, 1.0, v41
  2520: v_mul_legacy_f32_e32 v44, v42, v42
  2524: v_mul_legacy_f32_e32 v45, v47, v47
  2528: v_cndmask_b32_e32 v41, v41, v43, vcc_lo
  252c: v_cmp_lt_f32_e32 vcc_lo, 1.0, v42
  2530: v_mul_legacy_f32_e32 v41, 0x3ea2f983, v41            ; 0x3ea2f983=0.3183099f
  2538: v_cndmask_b32_e32 v42, v42, v44, vcc_lo
  253c: v_cmp_lt_f32_e32 vcc_lo, 1.0, v47
  2540: v_mul_legacy_f32_e32 v42, 0x3ea2f983, v42            ; 0x3ea2f983=0.3183099f
  2548: v_cndmask_b32_e32 v25, v47, v45, vcc_lo
  254c: s_waitcnt lgkmcnt(0)
  2550: v_mul_legacy_f32_e32 v42, s2, v42
  2554: v_mul_legacy_f32_e32 v43, 0x3ea2f983, v25            ; 0x3ea2f983=0.3183099f
  255c: v_mul_legacy_f32_e32 v25, s2, v41
  2560: v_mul_legacy_f32_e32 v41, s2, v43
L_2564:
  2564: s_andn2_b32 exec_lo, s0, exec_lo
  2568: s_cbranch_execz 82                                   ; -> L_26b4
  256c: s_waitcnt lgkmcnt(0)
  2570: buffer_load_dwordx4 v[50:53], v27, s[8:11], 0 idxen
  2578: buffer_load_dwordx4 v[54:57], v27, s[8:11], 0 idxen offset:16
  2580: buffer_load_dwordx4 v[58:61], v27, s[8:11], 0 idxen offset:32
  2588: buffer_load_dwordx2 v[62:63], v27, s[8:11], 0 idxen offset:48
  2590: s_buffer_load_dword s2, s[36:39], null
  2598: s_waitcnt vmcnt(3)
  259c: v_fma_mix_f32 v48, v50, v49, 0 op_sel_hi:[1,0,0]
  25a4: v_fma_mix_f32 v50, v50, v49, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25ac: v_fma_mix_f32 v49, v51, v49, 0 op_sel_hi:[1,0,0]
  25b4: v_fma_mix_f32 v48, v51, v25, v48 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25bc: v_fma_mix_f32 v50, v52, v41, v50 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25c4: v_fma_mix_f32 v49, v53, v41, v49 op_sel_hi:[1,0,0]
  25cc: v_fma_mix_f32 v41, v52, v41, v48 op_sel_hi:[1,0,0]
  25d4: v_fma_mix_f32 v48, v53, v25, v50 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25dc: s_waitcnt vmcnt(2)
  25e0: v_fma_mix_f32 v49, v55, v42, v49 op_sel_hi:[1,0,0]
  25e8: v_fma_mix_f32 v41, v54, v42, v41 op_sel_hi:[1,0,0]
  25f0: v_fma_mix_f32 v42, v54, v42, v48 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  25f8: v_fma_mix_f32 v25, v55, v25, v49 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2600: v_fma_mix_f32 v41, v56, v45, v41 op_sel_hi:[1,0,0]
  2608: v_fma_mix_f32 v42, v56, v45, v42 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2610: v_fma_mix_f32 v25, v57, v45, v25 op_sel_hi:[1,0,0]
  2618: v_fma_mix_f32 v41, v57, v44, v41 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2620: s_waitcnt vmcnt(1)
  2624: v_fma_mix_f32 v42, v58, v47, v42 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  262c: v_fma_mix_f32 v25, v59, v47, v25 op_sel_hi:[1,0,0]
  2634: v_fma_mix_f32 v41, v58, v47, v41 op_sel_hi:[1,0,0]
  263c: v_fma_mix_f32 v42, v59, v44, v42 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2644: v_fma_mix_f32 v47, v61, v43, v25 op_sel_hi:[1,0,0]
  264c: v_fma_mix_f32 v41, v60, v43, v41 op_sel_hi:[1,0,0]
  2654: v_fma_mix_f32 v43, v60, v43, v42 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  265c: v_fma_mix_f32 v25, v61, v44, v47 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2664: s_waitcnt vmcnt(0)
  2668: v_fma_mix_f32 v41, v62, v46, v41 op_sel_hi:[1,0,0]
  2670: v_fma_mix_f32 v42, v62, v46, v43 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2678: v_fma_mix_f32 v25, v63, v46, v25 op_sel_hi:[1,0,0]
  2680: v_max_f32_e32 v41, 0, v41
  2684: v_max_f32_e32 v42, 0, v42
  2688: v_max_f32_e32 v25, 0, v25
  268c: v_mul_legacy_f32_e32 v41, 0x3ea2f983, v41            ; 0x3ea2f983=0.3183099f
  2694: v_mul_legacy_f32_e32 v42, 0x3ea2f983, v42            ; 0x3ea2f983=0.3183099f
  269c: v_mul_legacy_f32_e32 v43, 0x3ea2f983, v25            ; 0x3ea2f983=0.3183099f
  26a4: s_waitcnt lgkmcnt(0)
  26a8: v_mul_legacy_f32_e32 v25, s2, v41
  26ac: v_mul_legacy_f32_e32 v42, s2, v42
  26b0: v_mul_legacy_f32_e32 v41, s2, v43
L_26b4:
  26b4: s_mov_b32 exec_lo, s0
  26b8: s_and_saveexec_b32 s0, s28
  26bc: s_cbranch_execz 0x9d                                 ; -> L_2934
  26c0: s_waitcnt lgkmcnt(0)
  26c4: s_load_dwordx4 s[8:11], s[96:97], 0x80
  26cc: v_mov_b32_e32 v43, 0
  26d0: s_mov_b32 s2, exec_lo
  26d4: v_mov_b32_e32 v46, v43
  26d8: v_mov_b32_e32 v44, v43
  26dc: v_mov_b32_e32 v47, v43
  26e0: v_cmpx_lt_f32_e32 0, v35
  26e4: s_cbranch_execz 24                                   ; -> L_2748
  26e8: s_waitcnt lgkmcnt(0)
  26ec: s_nop 0
  26f0: s_nop 0
  26f4: buffer_load_format_x v33, v33, s[8:11], 0 idxen
  26fc: v_mov_b32_e32 v43, v35
  2700: s_waitcnt vmcnt(0)
  2704: v_lshrrev_b32_e32 v44, 27, v33
  2708: v_bfe_u32 v45, v33, 9, 9
  2710: v_subrev_nc_u32_e32 v44, 24, v44
  2714: v_cvt_f32_u32_e32 v45, v45
  2718: v_cvt_f32_i32_e32 v44, v44
  271c: v_exp_f32_e32 v44, v44
  2720: v_mul_legacy_f32_e32 v35, v44, v35
  2724: v_mul_legacy_f32_e32 v44, v35, v45
  2728: v_and_b32_e32 v45, 0x1ff, v33
  2730: v_bfe_u32 v33, v33, 18, 9
  2738: v_cvt_f32_u32_e32 v45, v45
  273c: v_cvt_f32_u32_e32 v33, v33
  2740: v_mul_legacy_f32_e32 v47, v35, v45
  2744: v_mul_legacy_f32_e32 v46, v35, v33
L_2748:
  2748: s_mov_b32 exec_lo, s2
  274c: s_mov_b32 s2, exec_lo
  2750: v_cmpx_lt_f32_e32 0, v34
  2754: s_cbranch_execz 24                                   ; -> L_27b8
  2758: s_waitcnt lgkmcnt(0)
  275c: s_nop 0
  2760: s_nop 0
  2764: buffer_load_format_x v31, v31, s[8:11], 0 idxen
  276c: v_add_f32_e32 v43, v34, v43
  2770: s_waitcnt vmcnt(0)
  2774: v_lshrrev_b32_e32 v33, 27, v31
  2778: v_bfe_u32 v35, v31, 9, 9
  2780: v_subrev_nc_u32_e32 v33, 24, v33
  2784: v_cvt_f32_u32_e32 v35, v35
  2788: v_cvt_f32_i32_e32 v33, v33
  278c: v_exp_f32_e32 v33, v33
  2790: v_mul_legacy_f32_e32 v33, v33, v34
  2794: v_and_b32_e32 v34, 0x1ff, v31
  279c: v_bfe_u32 v31, v31, 18, 9
  27a4: v_fmac_f32_e32 v44, v33, v35
  27a8: v_cvt_f32_u32_e32 v34, v34
  27ac: v_cvt_f32_u32_e32 v31, v31
  27b0: v_fmac_f32_e32 v47, v33, v34
  27b4: v_fmac_f32_e32 v46, v33, v31
L_27b8:
  27b8: s_mov_b32 exec_lo, s2
  27bc: s_mov_b32 s2, exec_lo
  27c0: v_cmpx_lt_f32_e32 0, v32
  27c4: s_cbranch_execz 24                                   ; -> L_2828
  27c8: s_waitcnt lgkmcnt(0)
  27cc: s_nop 0
  27d0: s_nop 0
  27d4: buffer_load_format_x v29, v29, s[8:11], 0 idxen
  27dc: v_add_f32_e32 v43, v32, v43
  27e0: s_waitcnt vmcnt(0)
  27e4: v_lshrrev_b32_e32 v31, 27, v29
  27e8: v_bfe_u32 v33, v29, 9, 9
  27f0: v_subrev_nc_u32_e32 v31, 24, v31
  27f4: v_cvt_f32_u32_e32 v33, v33
  27f8: v_cvt_f32_i32_e32 v31, v31
  27fc: v_exp_f32_e32 v31, v31
  2800: v_mul_legacy_f32_e32 v31, v31, v32
  2804: v_and_b32_e32 v32, 0x1ff, v29
  280c: v_bfe_u32 v29, v29, 18, 9
  2814: v_fmac_f32_e32 v44, v31, v33
  2818: v_cvt_f32_u32_e32 v32, v32
  281c: v_cvt_f32_u32_e32 v29, v29
  2820: v_fmac_f32_e32 v47, v31, v32
  2824: v_fmac_f32_e32 v46, v31, v29
L_2828:
  2828: s_mov_b32 exec_lo, s2
  282c: s_mov_b32 s2, exec_lo
  2830: v_cmpx_lt_f32_e32 0, v30
  2834: s_cbranch_execz 24                                   ; -> L_2898
  2838: s_waitcnt lgkmcnt(0)
  283c: s_nop 0
  2840: s_nop 0
  2844: buffer_load_format_x v28, v28, s[8:11], 0 idxen
  284c: v_add_f32_e32 v43, v30, v43
  2850: s_waitcnt vmcnt(0)
  2854: v_lshrrev_b32_e32 v29, 27, v28
  2858: v_bfe_u32 v31, v28, 9, 9
  2860: v_subrev_nc_u32_e32 v29, 24, v29
  2864: v_cvt_f32_u32_e32 v31, v31
  2868: v_cvt_f32_i32_e32 v29, v29
  286c: v_exp_f32_e32 v29, v29
  2870: v_mul_legacy_f32_e32 v29, v29, v30
  2874: v_and_b32_e32 v30, 0x1ff, v28
  287c: v_bfe_u32 v28, v28, 18, 9
  2884: v_fmac_f32_e32 v44, v29, v31
  2888: v_cvt_f32_u32_e32 v30, v30
  288c: v_cvt_f32_u32_e32 v28, v28
  2890: v_fmac_f32_e32 v47, v29, v30
  2894: v_fmac_f32_e32 v46, v29, v28
L_2898:
  2898: s_mov_b32 exec_lo, s2
  289c: s_mov_b32 s2, exec_lo
  28a0: v_cmpx_lt_f32_e32 0, v43
  28a4: v_rcp_f32_e32 v33, v43
  28a8: v_mul_legacy_f32_e32 v28, v47, v33
  28ac: v_mul_legacy_f32_e32 v29, v44, v33
  28b0: v_mul_legacy_f32_e32 v31, v46, v33
  28b4: s_andn2_b32 exec_lo, s2, exec_lo
  28b8: s_cbranch_execz 20                                   ; -> L_290c
  28bc: s_waitcnt lgkmcnt(0)
  28c0: buffer_load_format_x v28, v27, s[8:11], 0 idxen
  28c8: s_waitcnt vmcnt(0)
  28cc: v_lshrrev_b32_e32 v29, 27, v28
  28d0: v_and_b32_e32 v30, 0x1ff, v28
  28d8: v_subrev_nc_u32_e32 v29, 24, v29
  28dc: v_cvt_f32_u32_e32 v30, v30
  28e0: v_cvt_f32_i32_e32 v29, v29
  28e4: v_exp_f32_e32 v31, v29
  28e8: v_bfe_u32 v29, v28, 9, 9
  28f0: v_bfe_u32 v28, v28, 18, 9
  28f8: v_cvt_f32_u32_e32 v29, v29
  28fc: v_cvt_f32_u32_e32 v32, v28
  2900: v_mul_legacy_f32_e32 v28, v30, v31
  2904: v_mul_legacy_f32_e32 v29, v29, v31
  2908: v_mul_legacy_f32_e32 v31, v32, v31
L_290c:
  290c: s_mov_b32 exec_lo, s2
  2910: s_buffer_load_dword s2, s[36:39], null
  2918: v_mul_legacy_f32_e32 v26, v28, v26
  291c: v_mul_legacy_f32_e32 v23, v29, v23
  2920: v_mul_legacy_f32_e32 v22, v31, v22
  2924: s_waitcnt lgkmcnt(0)
  2928: v_fmac_f32_e32 v25, s2, v26
  292c: v_fmac_f32_e32 v42, s2, v23
  2930: v_fmac_f32_e32 v41, s2, v22
L_2934:
  2934: s_mov_b32 exec_lo, s0
  2938: s_buffer_load_dword s0, s[64:67], 0x744
  2940: s_waitcnt lgkmcnt(0)
  2944: s_buffer_load_dwordx4 s[8:11], s[48:51], 0x1a0
  294c: s_buffer_load_dword s2, s[48:51], 0x1d8
  2954: s_waitcnt lgkmcnt(0)
  2958: v_fma_f32 v23, v5, s10, s11 clamp
  2960: v_fma_f32 v33, v5, s8, s9 clamp
  2968: s_buffer_load_dwordx4 s[8:11], s[64:67], 0x7e0
  2970: v_sub_f32_e32 v23, v23, v33
  2974: v_fmac_f32_e32 v33, s2, v23
  2978: v_cmp_le_f32_e64 s2, s0, 0
  2980: v_mul_legacy_f32_e32 v23, v33, v6
  2984: s_and_b32 vcc_lo, exec_lo, s2
  2988: s_waitcnt lgkmcnt(0)
  298c: v_fmac_f32_e32 v25, s8, v23
  2990: v_fmac_f32_e32 v42, s9, v23
  2994: v_fmac_f32_e32 v41, s10, v23
  2998: s_cbranch_vccnz 88                                   ; -> L_2afc
  299c: s_buffer_load_dwordx2 s[2:3], s[48:51], 0x1b0
  29a4: s_buffer_load_dwordx4 s[16:19], s[68:71], 0x4fc
  29ac: s_buffer_load_dword s8, s[64:67], 0x74c
  29b4: s_waitcnt lgkmcnt(0)
  29b8: s_buffer_load_dword s19, s[52:55], 0x8ac
  29c0: s_buffer_load_dwordx4 s[20:23], s[52:55], 0x8b0
  29c8: v_sub_f32_e32 v22, 0x3dcccccd, v11                   ; 0x3dcccccd=0.1f
  29d0: v_max_f32_e64 v26, v22, v22 clamp
  29d8: v_sub_f32_e64 v23, 1.0, v22 clamp
  29e0: v_fma_f32 v6, v19, s2, s3 clamp
  29e8: s_waitcnt lgkmcnt(0)
  29ec: v_fma_f32 v29, s23, v18, s21
  29f4: v_log_f32_e32 v6, v6
  29f8: v_fma_f32 v28, s22, v17, s20
  2a00: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2a08: s_mov_b32 s21, 0xc00000
  2a10: s_movk_i32 s20, 0x1b6
  2a14: s_mov_b32 s23, 0
  2a18: v_mul_legacy_f32_e32 v6, s8, v6
  2a1c: s_load_dwordx8 s[8:15], s[4:5], 0xb80
  2a24: v_exp_f32_e32 v45, v6
  2a28: v_sub_f32_e64 v19, 1.0, v45 clamp
  2a30: v_fmac_f32_e32 v26, v23, v45
  2a34: v_mov_b32_e32 v23, 1.0
  2a38: v_mul_legacy_f32_e32 v30, s19, v19
  2a3c: v_mul_legacy_f32_e32 v19, v33, v40
  2a40: s_waitcnt lgkmcnt(0)
  2a44: image_sample_l v[28:30], v[28:30], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2a4c: v_nop
  2a50: s_buffer_load_dwordx4 s[8:11], s[52:55], 0x8d0
  2a58: s_buffer_load_dwordx4 s[12:15], s[52:55], 0xb44
  2a60: v_mul_legacy_f32_e32 v19, s0, v19
  2a64: s_waitcnt lgkmcnt(0)
  2a68: v_cmp_eq_f32_e64 s0, s10, -1.0
  2a70: v_mov_b32_e32 v33, s14
  2a74: s_and_b32 vcc_lo, exec_lo, s0
  2a78: s_waitcnt vmcnt(0)
  2a7c: v_fmac_f32_e32 v33, v30, v19
  2a80: v_fma_f32 v29, v29, v19, s13
  2a88: v_fma_f32 v19, v28, v19, s12
  2a90: v_mul_legacy_f32_e32 v31, s18, v33
  2a94: v_mul_legacy_f32_e32 v35, s16, v19
  2a98: v_mul_legacy_f32_e32 v19, s17, v29
  2a9c: v_mul_legacy_f32_e32 v6, v31, v26
  2aa0: v_mul_legacy_f32_e32 v22, v35, v26
  2aa4: v_mul_legacy_f32_e32 v29, v19, v26
  2aa8: s_cbranch_vccnz 17                                   ; -> L_2af0
  2aac: v_subrev_f32_e32 v18, s9, v18
  2ab0: v_subrev_f32_e32 v17, s8, v17
  2ab4: v_sub_f32_e64 v23, 1.0, s11
  2abc: v_mul_legacy_f32_e32 v18, v18, v18
  2ac0: v_fmac_f32_e32 v18, v17, v17
  2ac4: v_sqrt_f32_e32 v17, v18
  2ac8: v_rcp_f32_e32 v18, v23
  2acc: v_fma_f32 v17, s10, v17, -s11
  2ad4: v_mul_legacy_f32_e64 v17, v17, v18 clamp
  2adc: v_madak_f32 v18, -2.0, v17, 0x40400000               ; 0x40400000=3f
  2ae4: v_mul_legacy_f32_e32 v17, v17, v17
  2ae8: v_fmaak_f32 v23, v17, v18, 0x38d1b717                ; 0x38d1b717=0.0001f
L_2af0:
  2af0: v_fmac_f32_e32 v25, v22, v23
  2af4: v_fmac_f32_e32 v42, v29, v23
  2af8: v_fmac_f32_e32 v41, v6, v23
L_2afc:
  2afc: s_mov_b32 s2, 0x915f77f5                             ; 0x915f77f5=f16(32592,-0.00065565)
  2b04: v_mul_legacy_f32_e32 v6, v42, v21
  2b08: v_mul_lo_u32 v17, v1, s2
  2b10: s_mul_i32 s0, s6, s2
  2b14: v_mul_lo_u32 v18, v0, s2
  2b1c: s_add_i32 s0, s0, 0x3c6ef35f                         ; 0x3c6ef35f=0.01458439f
  2b24: s_buffer_load_dwordx2 s[2:3], s[48:51], null
  2b2c: s_load_dwordx8 s[8:15], s[96:97], 0xe0
  2b34: s_load_dwordx8 s[16:23], s[96:97], 0x120
  2b3c: s_load_dwordx8 s[24:31], s[96:97], 0xc0
  2b44: v_add_nc_u32_e32 v23, 0x3c6ef35f, v17                ; 0x3c6ef35f=0.01458439f
  2b4c: s_mov_b32 s41, 0
  2b50: v_mul_lo_u32 v19, v23, s0
  2b58: v_add3_u32 v18, v19, v18, 0x3c6ef35f                 ; 0x3c6ef35f=0.01458439f
  2b64: s_waitcnt lgkmcnt(0)
  2b68: v_mul_legacy_f32_e64 v26, s62, s2
  2b70: v_mul_lo_u32 v21, v18, s0
  2b78: v_lshrrev_b32_e32 v19, 16, v18
  2b7c: v_add_nc_u32_e32 v17, v21, v23
  2b80: v_mul_lo_u32 v21, v18, v17
  2b88: v_xor_b32_sdwa v17, v17, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  2b90: v_add_nc_u32_e32 v21, s0, v21
  2b94: v_xor_b32_sdwa v23, v21, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  2b9c: v_mul_lo_u32 v29, v17, v23
  2ba4: v_xad_u32 v22, v19, v18, v29
  2bac: v_mov_b32_e32 v19, 0
  2bb0: v_mul_lo_u32 v18, v22, v23
  2bb8: v_mov_b32_e32 v21, v19
  2bbc: v_add_nc_u32_e32 v23, v18, v17
  2bc0: v_mov_b32_e32 v18, v19
  2bc4: v_mov_b32_e32 v17, v19
L_2bc8:
  2bc8: v_cvt_f32_u32_e32 v28, s41
  2bcc: v_cvt_f32_u32_sdwa v29, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  2bd4: s_brev_b32 s0, s41
  2bd8: v_xor_b32_e32 v30, s0, v23
  2bdc: v_add_f32_e32 v28, 0.5, v28
  2be0: s_mov_b32 s0, exec_lo
  2be4: v_cvt_f32_u32_e32 v30, v30
  2be8: v_mul_legacy_f32_e32 v28, 0x3e800000, v28            ; 0x3e800000=0.25f
  2bf0: v_fmac_f32_e32 v28, 0x37800000, v29                  ; 0x37800000=1.525879e-05f
  2bf8: v_fract_f32_e32 v28, v28
  2bfc: v_fma_f32 v42, v28, 2.0, -1.0
  2c04: v_fma_f32 v28, 0x30000000, v30, -1.0                 ; 0x30000000=f16(0,0.125)
  2c10: v_mul_legacy_f32_e32 v30, 0x37800000, v29            ; 0x37800000=1.525879e-05f
  2c18: v_cmpx_gt_f32_e64 |v42|, |v28|
  2c20: v_rcp_f32_e32 v29, v42
  2c24: v_mul_legacy_f32_e32 v28, v28, v29
  2c28: v_mul_legacy_f32_e32 v29, 0x3f490fdb, v28            ; 0x3f490fdb=0.7853982f
  2c30: s_andn2_b32 exec_lo, s0, exec_lo
  2c34: s_nop 0
  2c38: v_rcp_f32_e32 v29, v28
  2c3c: s_mov_b32 s6, 0xbf490fdb                             ; 0xbf490fdb=-0.7853982f
  2c44: v_mul_legacy_f32_e32 v29, v42, v29
  2c48: v_mov_b32_e32 v42, v28
  2c4c: v_fma_f32 v29, v29, s6, 0x3fc90fdb                   ; 0x3fc90fdb=1.570796f
  2c58: s_mov_b32 exec_lo, s0
  2c5c: v_mul_legacy_f32_e32 v28, 0.15915494, v29
  2c60: s_mov_b32 s6, exec_lo
  2c64: v_trunc_f32_e32 v28, v28
  2c68: v_fma_f32 v28, v29, 0.15915494, -v28
  2c70: v_mul_legacy_f32_e32 v29, v26, v4
  2c74: v_cos_f32_e32 v31, v28
  2c78: v_sin_f32_e32 v35, v28
  2c7c: v_mul_legacy_f32_e32 v28, v26, v3
  2c80: v_mul_legacy_f32_e32 v32, v31, v42
  2c84: v_fma_f32 v33, v31, v42, v28
  2c8c: v_fma_f32 v34, v35, v42, v29
  2c94: v_cvt_i32_f32_e32 v33, v33
  2c98: v_mul_legacy_f32_e32 v31, v35, v42
  2c9c: v_cvt_i32_f32_e32 v34, v34
  2ca0: v_or_b32_e32 v40, v34, v33
  2ca4: v_cmpx_lt_i32_e32 -1, v40
  2ca8: s_cbranch_execz 57                                   ; -> L_2d90
  2cac: s_nop 0
  2cb0: v_cvt_i32_f32_e32 v35, s2
  2cb4: v_cvt_i32_f32_e32 v40, s3
  2cb8: v_cmp_le_i32_e32 vcc_lo, v35, v33
  2cbc: v_cmp_le_i32_e64 s0, v40, v34
  2cc4: s_or_b32 s0, vcc_lo, s0
  2cc8: s_xor_b32 s0, s0, -1
  2ccc: s_and_saveexec_b32 s0, s0
  2cd0: s_cbranch_execz 47                                   ; -> L_2d90
  2cd4: s_nop 0
  2cd8: image_load v35, v[33:34], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2ce0: s_mov_b32 s40, exec_lo
  2ce4: s_waitcnt vmcnt(0)
  2ce8: v_cmpx_lg_f32_e32 0, v35
  2cec: s_cbranch_execz 40                                   ; -> L_2d90
  2cf0: s_nop 0
  2cf4: s_nop 0
  2cf8: s_nop 0
  2cfc: image_load v[42:44], v[33:34], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2d04: image_load v[45:47], v[33:34], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2d0c: v_max_f32_e32 v33, 0x3a83126f, v35                   ; 0x3a83126f=0.001f
  2d14: v_fma_f32 v31, v31, v31, 1.0
  2d1c: v_rcp_f32_e32 v33, v33
  2d20: v_fmac_f32_e32 v31, v32, v32
  2d24: v_sub_f32_e32 v32, v35, v5
  2d28: v_rcp_f32_e32 v31, v31
  2d2c: v_mul_legacy_f32_e64 v32, |v32|, v33 clamp
  2d34: v_mad_legacy_f32 v32, 0x41200000, -v32, 1.0 clamp    ; 0x41200000=10f
  2d40: s_waitcnt vmcnt(1)
  2d44: v_fma_f32 v34, v43, 2.0, -1.0
  2d4c: v_fma_f32 v40, v42, 2.0, -1.0
  2d54: v_fma_f32 v44, v44, 2.0, -1.0
  2d5c: v_mul_legacy_f32_e32 v34, v12, v34
  2d60: v_fmac_f32_e32 v34, v13, v40
  2d64: v_fmac_f32_e32 v34, v11, v44
  2d68: v_max_f32_e32 v33, 0x38d1b717, v34                   ; 0x38d1b717=0.0001f
  2d70: v_mul_legacy_f32_e32 v34, v31, v32
  2d74: v_mul_legacy_f32_e32 v32, v33, v33
  2d78: v_mul_legacy_f32_e32 v40, v32, v34
  2d7c: v_fmac_f32_e32 v19, v32, v34
  2d80: s_waitcnt vmcnt(0)
  2d84: v_fmac_f32_e32 v17, v47, v40
  2d88: v_fmac_f32_e32 v18, v46, v40
  2d8c: v_fmac_f32_e32 v21, v45, v40
L_2d90:
  2d90: s_mov_b32 exec_lo, s6
  2d94: s_add_i32 s6, s41, 1
  2d98: s_mov_b32 s0, exec_lo
  2d9c: v_cvt_f32_u32_e32 v31, s6
  2da0: s_brev_b32 s40, s6
  2da4: v_xor_b32_e32 v32, s40, v23
  2da8: v_add_f32_e32 v31, 0.5, v31
  2dac: v_cvt_f32_u32_e32 v32, v32
  2db0: v_mul_legacy_f32_e32 v33, 0x3e800000, v31            ; 0x3e800000=0.25f
  2db8: v_fma_f32 v34, 0x30000000, v32, -1.0                 ; 0x30000000=f16(0,0.125)
  2dc4: v_add_f32_e32 v30, v33, v30
  2dc8: v_fract_f32_e32 v30, v30
  2dcc: v_fma_f32 v35, v30, 2.0, -1.0
  2dd4: v_cmpx_gt_f32_e64 |v35|, |v34|
  2ddc: s_nop 0
  2de0: v_rcp_f32_e32 v32, v35
  2de4: v_mul_legacy_f32_e32 v31, v34, v32
  2de8: v_mul_legacy_f32_e32 v32, 0x3f490fdb, v31            ; 0x3f490fdb=0.7853982f
  2df0: s_andn2_b32 exec_lo, s0, exec_lo
  2df4: s_nop 0
  2df8: v_rcp_f32_e32 v32, v34
  2dfc: s_mov_b32 s40, 0xbf490fdb                            ; 0xbf490fdb=-0.7853982f
  2e04: v_mul_legacy_f32_e32 v30, v35, v32
  2e08: v_mov_b32_e32 v35, v34
  2e0c: v_fma_f32 v32, v30, s40, 0x3fc90fdb                  ; 0x3fc90fdb=1.570796f
  2e18: s_mov_b32 exec_lo, s0
  2e1c: v_mul_legacy_f32_e32 v31, 0.15915494, v32
  2e20: s_mov_b32 s40, exec_lo
  2e24: v_trunc_f32_e32 v31, v31
  2e28: v_fma_f32 v31, v32, 0.15915494, -v31
  2e30: v_cos_f32_e32 v33, v31
  2e34: v_sin_f32_e32 v34, v31
  2e38: v_fmac_f32_e32 v28, v33, v35
  2e3c: v_fmac_f32_e32 v29, v34, v35
  2e40: v_cvt_i32_f32_e32 v31, v28
  2e44: v_mul_legacy_f32_e32 v28, v33, v35
  2e48: v_cvt_i32_f32_e32 v32, v29
  2e4c: v_mul_legacy_f32_e32 v29, v34, v35
  2e50: v_or_b32_e32 v33, v32, v31
  2e54: v_cmpx_lt_i32_e32 -1, v33
  2e58: s_cbranch_execz 57                                   ; -> L_2f40
  2e5c: s_nop 0
  2e60: v_cvt_i32_f32_e32 v30, s2
  2e64: v_cvt_i32_f32_e32 v33, s3
  2e68: v_cmp_le_i32_e32 vcc_lo, v30, v31
  2e6c: v_cmp_le_i32_e64 s0, v33, v32
  2e74: s_or_b32 s0, vcc_lo, s0
  2e78: s_xor_b32 s0, s0, -1
  2e7c: s_and_saveexec_b32 s0, s0
  2e80: s_cbranch_execz 47                                   ; -> L_2f40
  2e84: s_nop 0
  2e88: image_load v30, v[31:32], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2e90: s_mov_b32 s41, exec_lo
  2e94: s_waitcnt vmcnt(0)
  2e98: v_cmpx_lg_f32_e32 0, v30
  2e9c: s_cbranch_execz 40                                   ; -> L_2f40
  2ea0: s_nop 0
  2ea4: s_nop 0
  2ea8: s_nop 0
  2eac: image_load v[33:35], v[31:32], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2eb4: image_load v[42:44], v[31:32], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2ebc: v_max_f32_e32 v31, 0x3a83126f, v30                   ; 0x3a83126f=0.001f
  2ec4: v_fma_f32 v29, v29, v29, 1.0
  2ecc: v_rcp_f32_e32 v31, v31
  2ed0: v_fmac_f32_e32 v29, v28, v28
  2ed4: v_sub_f32_e32 v28, v30, v5
  2ed8: v_rcp_f32_e32 v29, v29
  2edc: v_mul_legacy_f32_e64 v28, |v28|, v31 clamp
  2ee4: v_mad_legacy_f32 v28, 0x41200000, -v28, 1.0 clamp    ; 0x41200000=10f
  2ef0: v_mul_legacy_f32_e32 v28, v29, v28
  2ef4: s_waitcnt vmcnt(1)
  2ef8: v_fma_f32 v34, v34, 2.0, -1.0
  2f00: v_fma_f32 v47, v33, 2.0, -1.0
  2f08: v_fma_f32 v30, v35, 2.0, -1.0
  2f10: v_mul_legacy_f32_e32 v32, v12, v34
  2f14: v_fmac_f32_e32 v32, v13, v47
  2f18: v_fmac_f32_e32 v32, v11, v30
  2f1c: v_max_f32_e32 v30, 0x38d1b717, v32                   ; 0x38d1b717=0.0001f
  2f24: v_mul_legacy_f32_e32 v29, v30, v30
  2f28: v_mul_legacy_f32_e32 v31, v29, v28
  2f2c: v_fmac_f32_e32 v19, v29, v28
  2f30: s_waitcnt vmcnt(0)
  2f34: v_fmac_f32_e32 v17, v44, v31
  2f38: v_fmac_f32_e32 v18, v43, v31
  2f3c: v_fmac_f32_e32 v21, v42, v31
L_2f40:
  2f40: s_mov_b32 exec_lo, s40
  2f44: s_add_i32 s41, s6, 1
  2f48: s_cmp_eq_u32 s41, 4
  2f4c: s_cbranch_scc0 -226                                  ; -> L_2bc8
  2f50: v_mul_legacy_f32_e32 v3, v25, v15
  2f54: v_mul_legacy_f32_e32 v4, v41, v16
  2f58: s_mov_b32 s0, exec_lo
  2f5c: v_cmpx_lt_f32_e32 0, v19
  2f60: s_cbranch_execz 10                                   ; -> L_2f8c
  2f64: s_buffer_load_dword s2, s[36:39], null
  2f6c: v_rcp_f32_e32 v3, v19
  2f70: v_mul_legacy_f32_e32 v6, v18, v3
  2f74: v_mul_legacy_f32_e32 v4, v21, v3
  2f78: v_mul_legacy_f32_e32 v15, v17, v3
  2f7c: s_waitcnt lgkmcnt(0)
  2f80: v_mul_legacy_f32_e32 v3, s2, v4
  2f84: v_mul_legacy_f32_e32 v6, s2, v6
  2f88: v_mul_legacy_f32_e32 v4, s2, v15
L_2f8c:
  2f8c: s_mov_b32 exec_lo, s0
  2f90: s_buffer_load_dword s0, s[36:39], 4
  2f98: s_cmp_eq_u32 s7, 0
  2f9c: s_waitcnt lgkmcnt(0)
  2fa0: v_mul_legacy_f32_e32 v16, s0, v6
  2fa4: v_mul_legacy_f32_e32 v15, s0, v3
  2fa8: v_mul_legacy_f32_e32 v17, s0, v4
  2fac: s_cbranch_scc1 36                                    ; -> L_3040
  2fb0: v_med3_f32 v3, v15, 0, 0x477f8000                    ; 0x477f8000=65408f
  2fbc: v_med3_f32 v4, v16, 0, 0x477f8000                    ; 0x477f8000=65408f
  2fc8: v_med3_f32 v6, v17, 0, 0x477f8000                    ; 0x477f8000=65408f
  2fd4: s_load_dwordx8 s[8:15], s[96:97], 0x1e0
  2fdc: v_max3_f32 v15, 0x37800000, v3, v4                   ; 0x37800000=1.525879e-05f
  2fe8: v_max_f32_e32 v15, v15, v6
  2fec: v_add_nc_u32_e32 v15, 0x7804000, v15
  2ff4: v_and_b32_e32 v17, 0x7f800000, v15
  2ffc: v_add_f32_e32 v4, v17, v4
  3000: v_add_f32_e32 v3, v17, v3
  3004: v_add_f32_e32 v6, v17, v6
  3008: v_lshl_add_u32 v16, v17, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  3014: v_lshlrev_b32_e32 v4, 9, v4
  3018: v_and_b32_e32 v3, 0x1ff, v3
  3020: v_lshl_or_b32 v6, v6, 18, v16
  3028: v_or3_b32 v15, v6, v4, v3
  3030: v_mov_b32_e32 v16, v15
  3034: v_mov_b32_e32 v17, v15
  3038: v_mov_b32_e32 v18, v15
  303c: s_branch 4                                           ; -> L_3050
L_3040:
  3040: s_load_dwordx8 s[8:15], s[96:97], 0x1c0
  3048: v_mov_b32_e32 v18, 0
  304c: s_nop 0
L_3050:
  3050: s_waitcnt lgkmcnt(0)
  3054: image_store v[15:18], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  305c: s_load_dwordx4 s[28:31], s[4:5], 0x5c0
  3064: v_nop
  3068: s_load_dwordx8 s[4:11], s[4:5], 0x9e0
  3070: s_load_dwordx8 s[12:19], s[96:97], 0x100
  3078: s_load_dwordx8 s[20:27], s[96:97], 0x160
  3080: s_buffer_load_dword s0, s[48:51], 0x80
  3088: v_mul_legacy_f32_e32 v19, v39, v36
  308c: v_mul_legacy_f32_e32 v15, v38, v36
  3090: v_mul_legacy_f32_e32 v16, v37, v36
  3094: v_cndmask_b32_e64 v22, 0, 0x80, s1
  30a0: s_mov_b32 s2, exec_lo
  30a4: v_mul_legacy_f32_e32 v18, v19, v12
  30a8: v_fmac_f32_e32 v18, v15, v13
  30ac: s_waitcnt lgkmcnt(0)
  30b0: buffer_load_format_xy v[3:4], v27, s[28:31], 0 idxen
  30b8: v_fmac_f32_e32 v18, v16, v11
  30bc: image_load v6, v[0:1], s[12:19] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  30c4: v_nop
  30c8: s_load_dwordx8 s[12:19], s[96:97], 0x180
  30d0: v_mov_b32_e32 v16, 0
  30d4: s_waitcnt vmcnt(1)
  30d8: v_cvt_f32_u32_e32 v3, v4
  30dc: s_waitcnt vmcnt(0)
  30e0: v_lshrrev_b32_e32 v17, 3, v6
  30e4: v_fma_f32 v3, 0xbb808081, v3, 1.0                    ; 0xbb808081=-0.003921569f
  30f0: v_and_b32_e32 v21, 1, v17
  30f4: v_mov_b32_e32 v17, 0
  30f8: v_log_f32_e32 v3, v3
  30fc: v_cmp_eq_u32_e32 vcc_lo, 1, v21
  3100: v_mul_legacy_f32_e32 v15, s0, v3
  3104: v_mul_legacy_f32_e64 v3, 0x3f969696, v18 clamp       ; 0x3f969696=1.176471f
  3110: v_mov_b32_e32 v18, 0
  3114: v_exp_f32_e32 v4, v15
  3118: v_mul_legacy_f32_e32 v15, 0x40e00000, v3             ; 0x40e00000=7f
  3120: v_cvt_u32_f32_e32 v15, v15
  3124: v_mul_legacy_f32_e32 v4, 0x41700000, v4              ; 0x41700000=15f
  312c: v_lshlrev_b32_e32 v15, 4, v15
  3130: v_cvt_u32_f32_e32 v4, v4
  3134: v_or3_b32 v15, v4, v22, v15
  313c: v_and_b32_e32 v4, 4, v6
  3140: image_store v[15:18], v[0:1], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3148: v_cmpx_eq_u32_e32 0, v4
  314c: s_cbranch_execz 7                                    ; -> L_316c
  3150: v_mov_b32_e32 v3, 0
  3154: v_mov_b32_e32 v4, 0
  3158: v_mov_b32_e32 v5, 0
  315c: v_mov_b32_e32 v6, 0
  3160: s_waitcnt lgkmcnt(0)
  3164: image_store v[3:6], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_316c:
  316c: s_andn2_b32 exec_lo, s2, exec_lo
  3170: s_cbranch_execz 0x131                                ; -> L_3638
  3174: s_load_dwordx8 s[20:27], s[96:97], 0x140
  317c: v_mul_legacy_f32_e32 v4, 0x3ca3d70a, v5              ; 0x3ca3d70a=0.02f
  3184: v_max_f32_e64 v3, v3, v3 clamp
  318c: s_mov_b32 s3, exec_lo
  3190: v_min_f32_e32 v4, 0x41200000, v4                     ; 0x41200000=10f
  3198: v_mul_f32_e32 v5, 0x3fb8aa3b, v4                     ; 0x3fb8aa3b=1.442695f
  31a0: v_fma_f32 v4, 0xbfb8aa3b, v4, 0                      ; 0xbfb8aa3b=-1.442695f
  31ac: v_exp_f32_e32 v5, v5
  31b0: s_waitcnt lgkmcnt(0)
  31b4: image_load v[15:18], v[0:1], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  31bc: v_exp_f32_e32 v4, v4
  31c0: v_add_f32_e32 v6, v5, v4
  31c4: v_sub_f32_e32 v4, v5, v4
  31c8: v_rcp_f32_e32 v6, v6
  31cc: v_mul_f32_e64 v4, v4, v6 clamp
  31d4: v_mul_legacy_f32_e32 v4, v4, v4
  31d8: s_waitcnt vmcnt(0)
  31dc: v_mul_legacy_f32_e32 v6, 0x437f0000, v15             ; 0x437f0000=255f
  31e4: v_mul_legacy_f32_e32 v5, 0x437f0000, v16             ; 0x437f0000=255f
  31ec: v_mul_legacy_f32_e32 v15, v18, v18
  31f0: v_cvt_u32_f32_e32 v6, v6
  31f4: v_cvt_u32_f32_e32 v5, v5
  31f8: v_lshl_or_b32 v6, v5, 8, v6
  3200: v_mul_legacy_f32_e32 v5, 0x437f0000, v17             ; 0x437f0000=255f
  3208: v_cvt_u32_f32_e32 v5, v5
  320c: v_lshl_or_b32 v16, v5, 16, v6
  3214: v_and_b32_e32 v6, 0xfff, v6
  321c: v_max_f32_e32 v5, 0x3a83126f, v15                    ; 0x3a83126f=0.001f
  3224: v_bfe_u32 v15, v16, 12, 12
  322c: v_cvt_f32_u32_e32 v6, v6
  3230: v_cvt_f32_u32_e32 v15, v15
  3234: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  3240: v_fma_f32 v15, 0x3a000801, v15, -1.0                 ; 0x3a000801=0.0004884005f
  324c: v_sub_f32_e64 v16, 1.0, |v6|
  3254: v_cmp_le_f32_e64 s0, 0, v15
  325c: v_sub_f32_e64 v17, v16, |v15|
  3264: v_max_f32_e64 v16, -v17, -v17 clamp
  326c: v_cndmask_b32_e64 v18, v16, -v16, s0
  3274: v_cmp_le_f32_e64 s0, 0, v6
  327c: v_add_f32_e32 v15, v18, v15
  3280: v_cndmask_b32_e64 v16, v16, -v16, s0
  3288: v_add_f32_e32 v19, v16, v6
  328c: v_mul_legacy_f32_e32 v16, v15, v15
  3290: v_fmac_f32_e32 v16, v19, v19
  3294: v_fmac_f32_e32 v16, v17, v17
  3298: v_rsq_f32_e32 v18, v16
  329c: v_mul_legacy_f32_e32 v34, v15, v18
  32a0: v_mul_legacy_f32_e32 v15, v19, v18
  32a4: v_mul_legacy_f32_e32 v6, v18, v17
  32a8: v_cmpx_eq_u32_e32 0, v14
  32ac: s_cbranch_execz 5                                    ; -> L_32c4
  32b0: s_buffer_load_dwordx2 s[0:1], s[48:51], 0xe8
  32b8: s_waitcnt lgkmcnt(0)
  32bc: v_mul_legacy_f32_e32 v4, s1, v4
  32c0: v_max_f32_e32 v4, s0, v4
L_32c4:
  32c4: s_andn2_b32 exec_lo, s3, exec_lo
  32c8: s_cbranch_execz 5                                    ; -> L_32e0
  32cc: s_buffer_load_dwordx2 s[0:1], s[48:51], 0xf0
  32d4: s_waitcnt lgkmcnt(0)
  32d8: v_mul_legacy_f32_e32 v4, s1, v4
  32dc: v_max_f32_e32 v4, s0, v4
L_32e0:
  32e0: s_mov_b32 exec_lo, s3
  32e4: v_lshrrev_b32_e32 v14, 5, v27
  32e8: v_lshlrev_b32_e32 v17, 3, v27
  32ec: s_mov_b32 s29, 0xc00000
  32f4: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  32fc: s_mov_b32 s31, 0
  3300: v_and_b32_e32 v14, 0x7fffff8, v14
  3308: v_and_b32_e32 v17, 0x7f8, v17
  3310: s_movk_i32 s28, 0x92
  3314: v_log_f32_e32 v3, v3
  3318: v_cvt_f32_u32_e32 v33, v14
  331c: buffer_load_dword v14, v27, s[32:35], 0 idxen offset:8
  3324: v_cvt_f32_u32_e32 v17, v17
  3328: v_mul_legacy_f32_e32 v3, v3, v4
  332c: s_waitcnt vmcnt(0)
  3330: v_cvt_f32_ubyte1_e32 v19, v14
  3334: v_cvt_f32_ubyte0_e32 v21, v14
  3338: v_cvt_f32_ubyte2_e32 v14, v14
  333c: v_fma_f32 v19, 0x3c008081, v19, -1.0                 ; 0x3c008081=0.007843138f
  3348: v_fma_f32 v21, 0x3c008081, v21, -1.0                 ; 0x3c008081=0.007843138f
  3354: v_fma_f32 v14, 0x3c008081, v14, -1.0                 ; 0x3c008081=0.007843138f
  3360: v_mul_legacy_f32_e32 v23, v19, v19
  3364: v_fmac_f32_e32 v23, v21, v21
  3368: v_fmac_f32_e32 v23, v14, v14
  336c: v_rsq_f32_e32 v28, v23
  3370: v_mul_legacy_f32_e32 v23, v14, v28
  3374: v_mul_legacy_f32_e32 v31, v28, v21
  3378: v_mul_legacy_f32_e32 v19, v28, v19
  337c: v_cmp_le_f32_e64 s0, 0, v23
  3384: v_cndmask_b32_e64 v25, -1.0, 1.0, s0
  338c: s_mov_b32 s0, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  3394: v_fma_f32 v14, v14, v28, v25
  339c: v_mul_legacy_f32_e32 v28, v7, v34
  33a0: v_mul_legacy_f32_e32 v21, v25, v31
  33a4: v_rcp_f32_e32 v14, v14
  33a8: v_fmac_f32_e32 v28, v9, v15
  33ac: v_fmac_f32_e64 v28, v8, v6 mul:2
  33b4: v_mul_legacy_f32_e32 v22, v19, v14
  33b8: v_mul_legacy_f32_e32 v39, v14, v31
  33bc: v_fma_f32 v16, v15, -v28, v9
  33c4: v_fma_f32 v15, v34, -v28, v7
  33cc: v_fma_f32 v6, v6, -v28, v8
  33d4: v_mul_legacy_f32_e32 v35, v22, v31
  33d8: v_fma_f32 v14, v39, v21, -1.0
  33e0: v_fma_f32 v22, v22, v19, -v25
  33e8: v_mul_legacy_f32_e32 v30, v25, v35
  33ec: v_mul_legacy_f32_e32 v25, v35, v16
  33f0: v_mul_legacy_f32_e32 v32, v14, v16
  33f4: v_mul_legacy_f32_e32 v16, v31, v16
  33f8: v_fmac_f32_e32 v25, v22, v15
  33fc: v_fmac_f32_e32 v32, v30, v15
  3400: v_fmac_f32_e32 v16, v19, v15
  3404: v_fmac_f32_e32 v25, v19, v6
  3408: v_fmac_f32_e32 v32, v21, v6
  340c: v_fmac_f32_e32 v16, v23, v6
  3410: v_max_f32_e64 v6, |v32|, |v25|
  3418: v_min_f32_e64 v15, |v32|, |v25|
  3420: v_sub_f32_e64 v19, 1.0, |v16|
  3428: v_cmp_lt_f32_e64 s1, |v32|, |v25|
  3430: v_and_b32_e32 v23, 0x80000000, v32                   ; 0x80000000=-0f
  3438: v_add_f32_e32 v6, 0x1f800000, v6                     ; 0x1f800000=f16(0,0.0073242)
  3440: v_sqrt_f32_e32 v19, v19
  3444: v_rcp_f32_e32 v6, v6
  3448: v_mul_legacy_f32_e32 v6, v15, v6
  344c: v_fma_f32 v15, v6, s0, 0x3d2ba368                    ; 0x3d2ba368=0.04190388f
  3458: v_cmp_gt_f32_e64 s0, 0, v16
  3460: v_fmaak_f32 v15, v15, v6, 0x3db4962e                 ; 0x3db4962e=0.08817707f
  3468: v_fmaak_f32 v15, v15, v6, 0xbe7d450e                 ; 0xbe7d450e=-0.2473337f
  3470: v_fmaak_f32 v15, v15, v6, 0x3bc9c25a                 ; 0x3bc9c25a=0.006157202f
  3478: v_fmaak_f32 v15, v15, v6, 0x3f22dfbe                 ; 0x3f22dfbe=0.6362265f
  3480: v_fmaak_f32 v16, v15, v6, 0x36887c4b                 ; 0x36887c4b=4.067585e-06f
  3488: v_fma_f32 v6, -v15, v6, 0x3f7fffbc                   ; 0x3f7fffbc=0.9999959f
  3494: v_and_b32_e32 v15, 0x80000000, v25                   ; 0x80000000=-0f
  349c: v_cndmask_b32_e64 v6, v16, v6, s1
  34a4: v_fma_f32 v16, v19, -v6, v19
  34ac: v_mul_legacy_f32_e32 v21, v6, v19
  34b0: v_fma_f32 v6, -v6, v19, 1.0
  34b8: v_sub_f32_e32 v22, 1.0, v16
  34bc: v_cndmask_b32_e64 v6, v16, v6, s0
  34c4: v_cndmask_b32_e64 v14, v21, v22, s0
  34cc: s_buffer_load_dword s0, s[48:51], 0x104
  34d4: v_xor_b32_e32 v6, v6, v23
  34d8: v_xor_b32_e32 v23, v14, v15
  34dc: v_add_f32_e32 v15, v23, v6
  34e0: v_sub_f32_e32 v6, v6, v23
  34e4: v_fma_f32 v18, v15, 0.5, 0.5
  34ec: v_fma_f32 v6, v6, 0.5, 0.5
  34f4: s_waitcnt lgkmcnt(0)
  34f8: v_fmaak_f32 v5, s0, v5, 0xbe000000                   ; 0xbe000000=-0.125f
  3500: s_buffer_load_dwordx2 s[0:1], s[64:67], 0x714
  3508: v_max_f32_e32 v5, 0, v5
  350c: v_fma_f32 v5, 0x41000000, v5, 1.0                    ; 0x41000000=8f
  3518: v_log_f32_e32 v5, v5
  351c: v_min_f32_e32 v5, 2.0, v5
  3520: v_floor_f32_e32 v14, v5
  3524: v_fract_f32_e32 v5, v5
  3528: v_min_f32_e32 v30, 0x40400000, v14                   ; 0x40400000=3f
  3530: v_cvt_u32_f32_e32 v15, v30
  3534: v_add_f32_e32 v16, 1.0, v30
  3538: v_lshrrev_b32_e64 v15, v15, 8
  3540: v_min_f32_e32 v31, 0x40400000, v16                   ; 0x40400000=3f
  3548: v_cvt_f32_u32_e32 v15, v15
  354c: v_mul_legacy_f32_e32 v22, v18, v15
  3550: v_add_f32_e32 v23, -0.5, v15
  3554: v_mul_legacy_f32_e32 v16, v6, v15
  3558: v_rcp_iflag_f32_e32 v15, v15
  355c: v_med3_f32 v22, v22, 0.5, v23
  3564: v_med3_f32 v16, v16, 0.5, v23
  356c: v_mul_legacy_f32_e32 v22, 0x41000000, v22            ; 0x41000000=8f
  3574: v_mul_legacy_f32_e32 v16, 0x41000000, v16            ; 0x41000000=8f
  357c: v_fma_f32 v22, v22, v15, v17
  3584: v_fma_f32 v15, v16, v15, v33
  358c: s_waitcnt lgkmcnt(0)
  3590: v_mul_legacy_f32_e32 v28, s0, v22
  3594: v_cvt_u32_f32_e32 v22, v31
  3598: v_mul_legacy_f32_e32 v29, s1, v15
  359c: v_lshrrev_b32_e64 v22, v22, 8
  35a4: image_sample_l v[14:16], v[28:30], s[4:11], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  35ac: v_cvt_f32_u32_e32 v25, v22
  35b0: v_mul_legacy_f32_e32 v19, v18, v25
  35b4: v_add_f32_e32 v21, -0.5, v25
  35b8: v_mul_legacy_f32_e32 v6, v6, v25
  35bc: v_rcp_iflag_f32_e32 v22, v25
  35c0: v_med3_f32 v19, v19, 0.5, v21
  35c8: v_med3_f32 v6, v6, 0.5, v21
  35d0: v_mul_legacy_f32_e32 v19, 0x41000000, v19            ; 0x41000000=8f
  35d8: v_fmac_f32_e32 v17, v19, v22
  35dc: v_mul_legacy_f32_e32 v19, 0x41000000, v6             ; 0x41000000=8f
  35e4: v_mul_legacy_f32_e32 v29, s0, v17
  35e8: v_fmac_f32_e32 v33, v19, v22
  35ec: v_mul_legacy_f32_e32 v30, s1, v33
  35f0: image_sample_l v[17:19], v[29:31], s[4:11], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  35f8: s_waitcnt vmcnt(0)
  35fc: v_sub_f32_e32 v6, v18, v15
  3600: v_sub_f32_e32 v23, v17, v14
  3604: v_fma_f32 v6, v6, v5, v15
  360c: v_sub_f32_e32 v15, v19, v16
  3610: v_fmac_f32_e32 v14, v23, v5
  3614: v_fma_f32 v5, v15, v5, v16
  361c: v_exp_f32_e32 v15, v3
  3620: v_mul_legacy_f32_e32 v4, v6, v15
  3624: v_mul_legacy_f32_e32 v3, v14, v15
  3628: v_mul_legacy_f32_e32 v5, v5, v15
  362c: v_mov_b32_e32 v6, 0
  3630: image_store v[3:6], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3638:
  3638: s_mov_b32 exec_lo, s2
  363c: s_waitcnt lgkmcnt(0)
  3640: v_nop
  3644: s_and_saveexec_b32 s14, vcc_lo
  3648: s_cbranch_execz 0xcc                                 ; -> L_397c
  364c: v_lshrrev_b32_e32 v3, 5, v27
  3650: v_lshlrev_b32_e32 v4, 3, v27
  3654: v_mul_legacy_f32_e32 v38, v7, v12
  3658: s_mov_b32 s0, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  3660: s_buffer_load_dwordx2 s[12:13], s[64:67], 0x714
  3668: v_and_b32_e32 v3, 0x7fffff8, v3
  3670: v_and_b32_e32 v4, 0x7f8, v4
  3678: v_fmac_f32_e32 v38, v9, v13
  367c: s_mov_b32 s1, 0xc00000
  3684: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  368c: v_cvt_f32_u32_e32 v6, v3
  3690: buffer_load_dword v3, v27, s[32:35], 0 idxen offset:8
  3698: v_cvt_f32_u32_e32 v14, v4
  369c: v_fmac_f32_e64 v38, v8, v11 mul:2
  36a4: s_mov_b32 s3, 0
  36a8: v_fmac_f32_e64 v9, -v38, v13
  36b0: v_fmac_f32_e64 v7, -v38, v12
  36b8: v_fmac_f32_e64 v8, -v38, v11
  36c0: s_waitcnt vmcnt(0)
  36c4: v_cvt_f32_ubyte1_e32 v4, v3
  36c8: v_cvt_f32_ubyte0_e32 v5, v3
  36cc: v_cvt_f32_ubyte2_e32 v3, v3
  36d0: v_fma_f32 v4, 0x3c008081, v4, -1.0                   ; 0x3c008081=0.007843138f
  36dc: v_fma_f32 v5, 0x3c008081, v5, -1.0                   ; 0x3c008081=0.007843138f
  36e8: v_fma_f32 v3, 0x3c008081, v3, -1.0                   ; 0x3c008081=0.007843138f
  36f4: v_mul_legacy_f32_e32 v18, v4, v4
  36f8: v_fmac_f32_e32 v18, v5, v5
  36fc: v_fmac_f32_e32 v18, v3, v3
  3700: v_rsq_f32_e32 v22, v18
  3704: v_mul_legacy_f32_e32 v19, v3, v22
  3708: v_mul_legacy_f32_e32 v34, v22, v5
  370c: v_mul_legacy_f32_e32 v26, v22, v4
  3710: v_cmp_le_f32_e32 vcc_lo, 0, v19
  3714: v_mul_legacy_f32_e32 v5, v34, v9
  3718: v_cndmask_b32_e64 v17, -1.0, 1.0, vcc_lo
  3720: v_fmac_f32_e32 v5, v26, v7
  3724: v_fma_f32 v3, v3, v22, v17
  372c: v_mul_legacy_f32_e32 v18, v17, v34
  3730: v_fmac_f32_e32 v5, v19, v8
  3734: v_rcp_f32_e32 v3, v3
  3738: v_cmp_gt_f32_e32 vcc_lo, 0, v5
  373c: v_mul_legacy_f32_e32 v15, v26, v3
  3740: v_mul_legacy_f32_e32 v3, v3, v34
  3744: v_mul_legacy_f32_e32 v23, v15, v34
  3748: v_fma_f32 v3, v3, v18, -1.0
  3750: v_fma_f32 v30, v15, v26, -v17
  3758: v_mul_legacy_f32_e32 v13, v23, v9
  375c: v_mul_legacy_f32_e32 v22, v17, v23
  3760: v_mul_legacy_f32_e32 v3, v3, v9
  3764: v_fmac_f32_e32 v13, v30, v7
  3768: v_fmac_f32_e32 v3, v22, v7
  376c: v_fmac_f32_e32 v13, v26, v8
  3770: v_fmac_f32_e32 v3, v18, v8
  3774: v_sub_f32_e64 v8, 1.0, |v5|
  377c: v_max_f32_e64 v4, |v3|, |v13|
  3784: v_min_f32_e64 v7, |v3|, |v13|
  378c: v_sqrt_f32_e32 v15, v8
  3790: v_add_f32_e32 v4, 0x1f800000, v4                     ; 0x1f800000=f16(0,0.0073242)
  3798: v_rcp_f32_e32 v4, v4
  379c: v_mul_legacy_f32_e32 v4, v7, v4
  37a0: v_fma_f32 v7, v4, s0, 0x3d2ba368                     ; 0x3d2ba368=0.04190388f
  37ac: v_cmp_lt_f32_e64 s0, |v3|, |v13|
  37b4: v_and_b32_e32 v3, 0x80000000, v3                     ; 0x80000000=-0f
  37bc: v_fmaak_f32 v7, v7, v4, 0x3db4962e                   ; 0x3db4962e=0.08817707f
  37c4: v_fmaak_f32 v7, v7, v4, 0xbe7d450e                   ; 0xbe7d450e=-0.2473337f
  37cc: v_fmaak_f32 v7, v7, v4, 0x3bc9c25a                   ; 0x3bc9c25a=0.006157202f
  37d4: v_fmaak_f32 v7, v7, v4, 0x3f22dfbe                   ; 0x3f22dfbe=0.6362265f
  37dc: v_fmaak_f32 v5, v7, v4, 0x36887c4b                   ; 0x36887c4b=4.067585e-06f
  37e4: v_fma_f32 v4, -v7, v4, 0x3f7fffbc                    ; 0x3f7fffbc=0.9999959f
  37f0: v_cndmask_b32_e64 v4, v5, v4, s0
  37f8: s_buffer_load_dword s0, s[48:51], 0x104
  3800: v_and_b32_e32 v5, 0x80000000, v13                    ; 0x80000000=-0f
  3808: v_fma_f32 v7, v15, -v4, v15
  3810: v_mul_legacy_f32_e32 v9, v4, v15
  3814: v_fma_f32 v4, -v4, v15, 1.0
  381c: v_sub_f32_e32 v11, 1.0, v7
  3820: v_cndmask_b32_e32 v4, v7, v4, vcc_lo
  3824: v_xor_b32_e32 v3, v4, v3
  3828: v_cndmask_b32_e32 v4, v9, v11, vcc_lo
  382c: s_waitcnt lgkmcnt(0)
  3830: v_fmaak_f32 v7, s0, v10, 0xbe000000                  ; 0xbe000000=-0.125f
  3838: s_movk_i32 s0, 0x92
  383c: v_xor_b32_e32 v4, v4, v5
  3840: v_add_f32_e32 v5, v4, v3
  3844: v_sub_f32_e32 v3, v3, v4
  3848: v_max_f32_e32 v4, 0, v7
  384c: v_fma_f32 v8, v5, 0.5, 0.5
  3854: v_fma_f32 v7, v3, 0.5, 0.5
  385c: v_fma_f32 v3, 0x41000000, v4, 1.0                    ; 0x41000000=8f
  3868: v_log_f32_e32 v3, v3
  386c: v_min_f32_e32 v3, 2.0, v3
  3870: v_floor_f32_e32 v4, v3
  3874: v_fract_f32_e32 v9, v3
  3878: v_min_f32_e32 v13, 0x40400000, v4                    ; 0x40400000=3f
  3880: v_cvt_u32_f32_e32 v3, v13
  3884: v_add_f32_e32 v5, 1.0, v13
  3888: v_lshrrev_b32_e64 v3, v3, 8
  3890: v_min_f32_e32 v15, 0x40400000, v5                    ; 0x40400000=3f
  3898: v_cvt_f32_u32_e32 v10, v3
  389c: v_mul_legacy_f32_e32 v5, v7, v10
  38a0: v_add_f32_e32 v12, -0.5, v10
  38a4: v_mul_legacy_f32_e32 v11, v8, v10
  38a8: v_rcp_iflag_f32_e32 v3, v10
  38ac: v_med3_f32 v5, v5, 0.5, v12
  38b4: v_med3_f32 v11, v11, 0.5, v12
  38bc: v_mul_legacy_f32_e32 v5, 0x41000000, v5              ; 0x41000000=8f
  38c4: v_mul_legacy_f32_e32 v17, 0x41000000, v11            ; 0x41000000=8f
  38cc: v_fma_f32 v11, v17, v3, v14
  38d4: v_fma_f32 v3, v5, v3, v6
  38dc: v_mul_legacy_f32_e32 v11, s12, v11
  38e0: v_mul_legacy_f32_e32 v12, s13, v3
  38e4: image_sample_l v[3:5], v[11:13], s[4:11], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  38ec: v_cvt_u32_f32_e32 v11, v15
  38f0: v_lshrrev_b32_e64 v11, v11, 8
  38f8: v_cvt_f32_u32_e32 v18, v11
  38fc: v_mul_legacy_f32_e32 v7, v7, v18
  3900: v_add_f32_e32 v10, -0.5, v18
  3904: v_mul_legacy_f32_e32 v8, v8, v18
  3908: v_rcp_iflag_f32_e32 v11, v18
  390c: v_med3_f32 v7, v7, 0.5, v10
  3914: v_med3_f32 v8, v8, 0.5, v10
  391c: v_mul_legacy_f32_e32 v17, 0x41000000, v7             ; 0x41000000=8f
  3924: v_mul_legacy_f32_e32 v8, 0x41000000, v8              ; 0x41000000=8f
  392c: v_fmac_f32_e32 v6, v17, v11
  3930: v_fmac_f32_e32 v14, v8, v11
  3934: v_mul_legacy_f32_e32 v13, s12, v14
  3938: v_mul_legacy_f32_e32 v14, s13, v6
  393c: image_sample_l v[6:8], v[13:15], s[4:11], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3944: v_nop
  3948: s_load_dwordx8 s[0:7], s[96:97], 0x1a0
  3950: s_waitcnt vmcnt(0)
  3954: v_sub_f32_e32 v7, v7, v4
  3958: v_sub_f32_e32 v10, v6, v3
  395c: v_mov_b32_e32 v6, 0
  3960: v_fmac_f32_e32 v4, v7, v9
  3964: v_sub_f32_e32 v7, v8, v5
  3968: v_fmac_f32_e32 v3, v10, v9
  396c: v_fmac_f32_e32 v5, v7, v9
  3970: s_waitcnt lgkmcnt(0)
  3974: image_store v[3:6], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_397c:
  397c: s_mov_b32 exec_lo, s14
  3980: v_or_b32_e32 v0, v0, v1
  3984: s_mov_b32 s12, exec_lo
  3988: v_and_b32_e32 v0, 1, v0
  398c: v_cmpx_eq_u32_e32 0, v0
  3990: s_cbranch_execz 72                                   ; -> L_3ab4
  3994: s_load_dwordx4 s[8:11], s[96:97], null
  399c: s_load_dwordx8 s[0:7], s[96:97], 0x200
  39a4: s_nop 0
  39a8: buffer_load_dwordx2 v[0:1], v27, s[32:35], 0 idxen
  39b0: s_buffer_load_dword s13, s[52:55], 0xacc
  39b8: v_lshrrev_b32_e32 v9, 1, v24
  39bc: s_waitcnt lgkmcnt(0)
  39c0: buffer_load_format_x v3, v27, s[8:11], 0 idxen
  39c8: v_rcp_f32_e32 v5, s13
  39cc: s_waitcnt vmcnt(1)
  39d0: v_and_b32_e32 v6, 0x1fff, v0
  39d8: v_bfe_u32 v0, v0, 13, 13
  39e0: v_cvt_f32_u32_e32 v6, v6
  39e4: v_cvt_f32_u32_e32 v0, v0
  39e8: v_add_f32_e32 v7, 0.5, v6
  39ec: v_add_f32_e32 v0, 0.5, v0
  39f0: v_fma_f32 v6, v70, v7, -1.0
  39f8: v_fma_f32 v0, -v71, v0, 1.0
  3a00: s_waitcnt vmcnt(0)
  3a04: v_and_b32_e32 v7, 63, v3
  3a08: v_bfe_u32 v8, v3, 6, 5
  3a10: v_bfe_u32 v3, v3, 11, 5
  3a18: v_fma_f32 v0, v0, s57, s58
  3a20: v_cvt_f32_ubyte0_e32 v7, v7
  3a24: v_cvt_f32_ubyte0_e32 v3, v3
  3a28: v_fmac_f32_e32 v0, s56, v6
  3a2c: v_cvt_f32_ubyte0_e32 v6, v8
  3a30: v_mul_legacy_f32_e64 v7, 0x3c820821, v7 clamp        ; 0x3c820821=0.01587302f
  3a3c: v_lshrrev_b32_e32 v8, 1, v20
  3a40: v_fmac_f32_e64 v2, -v0, v1
  3a48: v_mul_legacy_f32_e64 v0, 0x3d042108, v6 clamp        ; 0x3d042108=0.03225806f
  3a54: v_mul_legacy_f32_e64 v1, 0x3d042108, v3 clamp        ; 0x3d042108=0.03225806f
  3a60: v_fmac_f32_e32 v2, s13, v7
  3a64: v_mul_legacy_f32_e32 v0, 0x41f80000, v0              ; 0x41f80000=31f
  3a6c: v_mul_legacy_f32_e32 v1, 0x41f80000, v1              ; 0x41f80000=31f
  3a74: v_mul_legacy_f32_e64 v2, v2, v5 clamp
  3a7c: v_cvt_u32_f32_e32 v0, v0
  3a80: v_cvt_u32_f32_e32 v1, v1
  3a84: v_mul_legacy_f32_e32 v2, 0x427c0000, v2              ; 0x427c0000=63f
  3a8c: v_lshlrev_b32_e32 v0, 6, v0
  3a90: v_lshlrev_b32_e32 v1, 11, v1
  3a94: v_cvt_u32_f32_e32 v2, v2
  3a98: v_or3_b32 v0, v0, v2, v1
  3aa0: v_mov_b32_e32 v1, v0
  3aa4: v_mov_b32_e32 v2, v0
  3aa8: v_mov_b32_e32 v3, v0
  3aac: image_store v[0:3], v[8:9], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3ab4:
  3ab4: s_mov_b32 exec_lo, s12
L_3ab8:
  3ab8: s_andn2_b32 exec_lo, s60, exec_lo
  3abc: s_cbranch_execz 17                                   ; -> L_3b04
  3ac0: s_buffer_load_dword s0, s[48:51], 44
  3ac8: s_waitcnt lgkmcnt(0)
  3acc: s_cmp_eq_u32 s0, 0
  3ad0: s_cbranch_scc1 3                                     ; -> L_3ae0
  3ad4: s_load_dwordx8 s[0:7], s[96:97], 0x1e0
  3adc: s_branch 2                                           ; -> L_3ae8
L_3ae0:
  3ae0: s_load_dwordx8 s[0:7], s[96:97], 0x1c0
L_3ae8:
  3ae8: v_mov_b32_e32 v2, 0
  3aec: v_mov_b32_e32 v3, 0
  3af0: v_mov_b32_e32 v4, 0
  3af4: v_mov_b32_e32 v5, 0
  3af8: s_waitcnt lgkmcnt(0)
  3afc: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3b04:
  3b04: s_endpgm
  3b08: s_endpgm

; === EMBEDDED CONSTANT POOL (32 bytes / 8 dwords) ===
;   +0000: 0x00000001 0xffffffff 0x00000000 0x00000000  | f32: 1.4013e-45 NaN/Inf          0          0
;   +0010: 0x00000000 0x00000000 0x00000001 0xffffffff  | f32:          0          0 1.4013e-45 NaN/Inf
